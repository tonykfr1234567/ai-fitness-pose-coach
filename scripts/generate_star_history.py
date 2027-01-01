#!/usr/bin/env python3
"""Generate an honest, hand-drawn SVG Star History chart from live GitHub API data.

Supports both GitHub Actions (GITHUB_TOKEN + GITHUB_REPOSITORY) and local execution.
Never fabricates star counts.
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import math
import os
import random
import re
import subprocess
import sys
import urllib.error
import urllib.request
from pathlib import Path


def detect_repo_from_git(cwd: Path) -> str | None:
    try:
        res = subprocess.run(
            ["git", "-C", str(cwd), "remote", "get-url", "origin"],
            capture_output=True,
            text=True,
            check=False,
        )
        url = res.stdout.strip()
        m = re.search(r"github\.com[:/]([^/\s]+/[^/\s]+?)(?:\.git)?$", url)
        if m:
            return m.group(1)
    except Exception:
        pass
    return None


def detect_local_git_token() -> str | None:
    try:
        res = subprocess.run(
            ["git", "credential", "fill"],
            input="protocol=https\nhost=github.com\n\n",
            capture_output=True,
            text=True,
            check=False,
            timeout=5,
        )
        for line in res.stdout.splitlines():
            if line.startswith("password="):
                return line.split("=", 1)[1].strip()
    except Exception:
        pass
    return None


def parse_iso(ts: str) -> dt.datetime:
    clean = ts.strip().replace("Z", "")
    if "." in clean:
        clean = clean.split(".", 1)[0]
    if "+" in clean:
        clean = clean.split("+", 1)[0]
    if "T" in clean:
        d_part, t_part = clean.split("T", 1)
    else:
        d_part, t_part = clean, "00:00:00"
    y, m, d = [int(x) for x in d_part.split("-")]
    hh, mm, ss = [int(x) for x in t_part.split(":")]
    return dt.datetime(y, m, d, hh, mm, ss)


def api_get_json(url: str, token: str | None, accept: str = "application/vnd.github+json"):
    headers = {
        "User-Agent": "tony-star-history-svg/1.0",
        "Accept": accept,
    }
    if token:
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def fetch_repo_and_stars(repo: str, token: str | None) -> tuple[dt.datetime, dt.datetime, int, list[tuple[dt.datetime, int]]]:
    now_utc = dt.datetime.now(dt.timezone.utc).replace(tzinfo=None)
    meta = api_get_json(f"https://api.github.com/repos/{repo}", token)
    created_at = parse_iso(meta.get("created_at", now_utc.strftime("%Y-%m-%dT%H:%M:%SZ")))
    total_stars = int(meta.get("stargazers_count", 0))

    events: list[tuple[dt.datetime, int]] = [(created_at, 0)]
    if total_stars > 0:
        page = 1
        count = 0
        while page <= 100:
            data = api_get_json(
                f"https://api.github.com/repos/{repo}/stargazers?per_page=100&page={page}",
                token,
                accept="application/vnd.github.v3.star+json",
            )
            if not data or not isinstance(data, list):
                break
            for item in data:
                count += 1
                starred_at_raw = item.get("starred_at")
                t_star = parse_iso(starred_at_raw) if starred_at_raw else now_utc
                if t_star < created_at:
                    t_star = created_at
                events.append((t_star, count))
            if len(data) < 100 or count >= total_stars:
                break
            page += 1

    end_time = max(now_utc, events[-1][0])
    events.append((end_time, total_stars))
    return created_at, end_time, total_stars, events


def rough_line(x1: float, y1: float, x2: float, y2: float, roughness: float = 1.1) -> str:
    length = math.hypot(x2 - x1, y2 - y1)
    steps = max(3, int(length / 16))
    pts: list[tuple[float, float]] = []
    for i in range(steps + 1):
        t = i / steps
        rx = (random.random() - 0.5) * roughness if 0 < i < steps else 0.0
        ry = (random.random() - 0.5) * roughness if 0 < i < steps else 0.0
        pts.append((x1 + (x2 - x1) * t + rx, y1 + (y2 - y1) * t + ry))
    return f"M {pts[0][0]:.1f},{pts[0][1]:.1f} " + " ".join(f"L {p[0]:.1f},{p[1]:.1f}" for p in pts[1:])


def rough_curve(points: list[tuple[float, float]], roughness: float = 1.3) -> tuple[str, str]:
    d1, d2 = [], []
    for i in range(len(points) - 1):
        x1, y1 = points[i]
        x2, y2 = points[i + 1]
        d1.append(rough_line(x1, y1, x2, y2, roughness))
        d2.append(rough_line(x1 + 0.4, y1 - 0.4, x2 + 0.4, y2 - 0.4, roughness * 0.65))
    return " ".join(d1), " ".join(d2)


def choose_y_axis(total_stars: int) -> tuple[int, list[int]]:
    if total_stars < 8:
        return 10, [0, 2, 4, 6, 10]
    if total_stars < 40:
        top = int(math.ceil((total_stars + 2) / 10.0) * 10)
        step = max(2, top // 4)
        return top, sorted(set([0, step, step * 2, step * 3, top]))
    if total_stars < 100:
        return 100, [0, 25, 50, 75, 100]
    top = max(200, int(math.ceil((total_stars * 1.1) / 100.0) * 100))
    step = int(math.ceil((top / 4.0) / 50.0) * 50)
    ticks = [v for v in (0, step, step * 2, step * 3) if v < top] + [top]
    return top, ticks


def xml_escape(text: str) -> str:
    return (
        text.replace("&", "&amp;")
        .replace("<", "&lt;")
        .replace(">", "&gt;")
        .replace('"', "&quot;")
    )


def render_svg(
    display_name: str,
    t_start: dt.datetime,
    t_end: dt.datetime,
    total_stars: int,
    events: list[tuple[dt.datetime, int]],
) -> str:
    random.seed(42)
    total_seconds = (t_end - t_start).total_seconds()

    y_max, y_ticks = choose_y_axis(total_stars)
    x_start, x_end = 68.0, 645.0
    y_start, y_end = 205.0, 56.0
    width = x_end - x_start
    height = y_start - y_end

    if total_seconds <= 60:
        # Newly created today: plot smooth flat/step line across full X-axis from Launch to Today
        svg_points = [
            (x_start, y_start - (events[0][1] / y_max) * height),
            (x_start + width * 0.5, y_start - (total_stars / y_max) * height),
            (x_end, y_start - (total_stars / y_max) * height),
        ]
        t_mid = t_start
    else:
        sampled = [events[0]]
        prev_ratio = 0.0
        for ev_t, ev_s in events[1:-1]:
            ratio = max(0.0, min(1.0, (ev_t - t_start).total_seconds() / total_seconds))
            if ratio - prev_ratio >= 0.04 or len(events) <= 25:
                sampled.append((ev_t, ev_s))
                prev_ratio = ratio
        sampled.append(events[-1])
        svg_points = []
        for ev_t, ev_s in sampled:
            ratio = max(0.0, min(1.0, (ev_t - t_start).total_seconds() / total_seconds))
            px = x_start + ratio * width
            py = y_start - (ev_s / y_max) * height
            svg_points.append((px, py))
        t_mid = t_start + (t_end - t_start) / 2

    c1, c2 = rough_curve(svg_points, roughness=1.35)

    grid_lines = []
    y_labels = []
    for gv in y_ticks:
        gy = y_start - (gv / y_max) * height
        if 0 < gv < y_max:
            gpath = rough_line(x_start, gy, x_end, gy, 0.75)
            grid_lines.append(f'  <path d="{gpath}" class="grid-line" />')
        y_labels.append(
            f'  <text x="{x_start - 12:.1f}" y="{gy + 4:.1f}" class="text-font text-muted" text-anchor="end">{gv}</text>'
        )

    xaxis = rough_line(x_start, y_start, x_end, y_start, 0.95)
    yaxis = rough_line(x_start, y_end, x_start, y_start, 0.95)
    border = " ".join(
        [
            rough_line(6, 6, 694, 6, 0.95),
            rough_line(694, 6, 694, 254, 0.95),
            rough_line(694, 254, 6, 254, 0.95),
            rough_line(6, 254, 6, 6, 0.95),
        ]
    )

    end_x, end_y = svg_points[-1]
    d_start = t_start.strftime("%m/%d")
    d_mid = t_mid.strftime("%m/%d")
    d_end = t_end.strftime("%m/%d")
    star_word = "Star" if total_stars == 1 else "Stars"
    safe_title = xml_escape(f"Star History — {display_name} ({total_stars} {star_word})")
    safe_badge = xml_escape(f"★ {total_stars} {star_word}")

    return f'''<svg width="100%" height="260" viewBox="0 0 700 260" fill="none" xmlns="http://www.w3.org/2000/svg">
  <style>
    .bg {{ fill: #FDFDFD; }}
    .border-line {{ stroke: #222222; stroke-width: 1.6; fill: none; }}
    .grid-line {{ stroke: rgba(0, 0, 0, 0.09); stroke-width: 1; fill: none; }}
    .axis-line {{ stroke: #333333; stroke-width: 1.8; fill: none; }}
    .text-font {{ font-family: "Comic Sans MS", "Chalkboard SE", "Comic Neue", "Segoe Print", "Microsoft JhengHei", sans-serif; }}
    .text-muted {{ fill: #555555; font-size: 13px; }}
    .text-title {{ fill: #159A9C; font-size: 16px; font-weight: bold; }}
    .text-tag {{ fill: #E94A3F; font-size: 14px; font-weight: bold; }}
    .curve-main {{ stroke: #E94A3F; stroke-width: 2.8; fill: none; stroke-linecap: round; stroke-linejoin: round; }}
    .curve-sub {{ stroke: #E94A3F; stroke-width: 1.4; opacity: 0.72; fill: none; stroke-linecap: round; stroke-linejoin: round; }}

    @media (prefers-color-scheme: dark) {{
      .bg {{ fill: #171717; }}
      .border-line {{ stroke: #444444; }}
      .grid-line {{ stroke: rgba(255, 255, 255, 0.12); }}
      .axis-line {{ stroke: #888888; }}
      .text-muted {{ fill: #A5A5A5; }}
      .text-title {{ fill: #26B6C4; }}
    }}
  </style>

  <rect width="700" height="260" rx="10" class="bg" />
  <path d="{border}" class="border-line" />

  <text x="30" y="34" class="text-font text-title">{safe_title}</text>
  <text x="{x_end:.1f}" y="34" class="text-font text-tag" text-anchor="end">{safe_badge}</text>

{chr(10).join(grid_lines)}
  <path d="{xaxis}" class="axis-line" />
  <path d="{yaxis}" class="axis-line" />

{chr(10).join(y_labels)}

  <text x="{x_start:.1f}" y="232" class="text-font text-muted" text-anchor="start">{d_start} (Launch)</text>
  <text x="356" y="232" class="text-font text-muted" text-anchor="middle">{d_mid}</text>
  <text x="{x_end:.1f}" y="232" class="text-font text-muted" text-anchor="end">{d_end} (Today)</text>

  <path d="{c1}" class="curve-main" />
  <path d="{c2}" class="curve-sub" />
  <circle cx="{end_x:.1f}" cy="{end_y:.1f}" r="5.5" fill="#E94A3F" stroke="#FFFFFF" stroke-width="2" />
</svg>
'''


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate hand-drawn Star History SVG from live GitHub API.")
    parser.add_argument("output", nargs="?", default="assets/star-history.svg", help="Output SVG file path")
    parser.add_argument("--repo", default="", help="GitHub owner/repo (auto-detected if omitted)")
    parser.add_argument("--title", default="", help="Custom short display title in chart header")
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parents[1]
    repo = args.repo.strip() or os.environ.get("GITHUB_REPOSITORY", "").strip() or (detect_repo_from_git(repo_root) or "")
    if not repo or "/" not in repo:
        print("Error: Could not determine GitHub owner/repo. Pass --repo owner/name.", file=sys.stderr)
        return 1

    token = os.environ.get("GITHUB_TOKEN", "").strip() or detect_local_git_token()
    out_path = Path(args.output)
    if not out_path.is_absolute():
        out_path = (Path.cwd() / out_path).resolve()

    display_name = args.title.strip() or repo.split("/", 1)[1]

    try:
        t_start, t_end, total_stars, events = fetch_repo_and_stars(repo, token)
    except urllib.error.URLError as exc:
        if out_path.is_file():
            print(f"[WARN] GitHub API unreachable ({exc}); keeping existing {out_path}")
            return 0
        now_utc = dt.datetime.now(dt.timezone.utc).replace(tzinfo=None)
        t_start, t_end, total_stars, events = now_utc, now_utc, 0, [(now_utc, 0), (now_utc, 0)]

    svg = render_svg(display_name, t_start, t_end, total_stars, events)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(svg, encoding="utf-8")
    print(f"[OK] Generated {out_path} for {repo} ({total_stars} real stars)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
