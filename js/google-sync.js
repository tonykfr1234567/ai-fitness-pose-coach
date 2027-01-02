/**
 * Google 個人設定檔快速儲存／還原同步模組（v2.1 雙模式零憑證外洩設計）
 * - 模式 A（Google OAuth Drive 直存）：選填 Google OAuth Client ID（僅存本機 localStorage），
 *   透過 Google Identity Services 登入個人 Google 帳號，一鍵讀寫雲端硬碟 AI_Fitness_Coach_Profile.json。
 * - 模式 B（免設定 Client ID・手機 1 秒直存 Google 雲端硬碟 App）：
 *   優先呼叫 iOS WKWebView 原生分享列 / Android 原生下載 / 瀏覽器 navigator.share({ files })，
 *   於 iPhone／Android 分享列點一下「Google 雲端硬碟」即秒存；還原時直接選回該 JSON 檔。
 */

export const GOOGLE_SYNC_FILENAME = 'AI_Fitness_Coach_Profile.json';
const LS_GOOGLE_CLIENT_ID_KEY = 'ai_fitness_coach_google_client_id_v1';
const DRIVE_FILE_SCOPE = 'https://www.googleapis.com/auth/drive.file';
const GSI_SCRIPT_URL = 'https://accounts.google.com/gsi/client';

let gsiScriptPromise = null;
let cachedAccessToken = '';
let cachedTokenExpiresAt = 0;

function utf8ToBase64(text) {
  const bytes = new TextEncoder().encode(String(text ?? ''));
  let bin = '';
  for (let i = 0; i < bytes.length; i += 1) {
    bin += String.fromCharCode(bytes[i]);
  }
  return btoa(bin);
}

function getIosBridge() {
  const handler = typeof window !== 'undefined' ? window.webkit?.messageHandlers?.iosBridge : null;
  return handler && typeof handler.postMessage === 'function' ? handler : null;
}

export function getGoogleClientId() {
  try {
    return (localStorage.getItem(LS_GOOGLE_CLIENT_ID_KEY) || '').trim();
  } catch {
    return '';
  }
}

export function saveGoogleClientId(clientId = '') {
  const trimmed = String(clientId || '').trim();
  try {
    if (trimmed) {
      localStorage.setItem(LS_GOOGLE_CLIENT_ID_KEY, trimmed);
    } else {
      localStorage.removeItem(LS_GOOGLE_CLIENT_ID_KEY);
    }
  } catch {
    // 忽略儲存配額限制
  }
  cachedAccessToken = '';
  cachedTokenExpiresAt = 0;
  return trimmed;
}

/**
 * 打包個人設定檔與歷史體重／打卡摘要為輕量 JSON（不含 MB 級原圖以確保 1 秒完成雲端同步）
 */
export function buildSyncPayload({ profile = {}, checkins = [], baselineRecord = null } = {}) {
  const compactCheckins = (Array.isArray(checkins) ? checkins : []).slice(-120).map((chk, idx) => ({
    id: chk.id || `chk_${idx + 1}`,
    sessionIndex: Number(chk.sessionIndex) || idx + 1,
    timestamp: Number(chk.timestamp) || Date.now(),
    dateLabel: String(chk.dateLabel || ''),
    equipmentId: String(chk.equipmentId || ''),
    equipmentName: String(chk.equipmentName || ''),
    exerciseId: String(chk.exerciseId || ''),
    exerciseName: String(chk.exerciseName || ''),
    measuredWeightKg: Number(chk.measuredWeightKg) || Number(profile.weightKg) || 70,
    expectedTodayWeightKg: Number(chk.expectedTodayWeightKg) || Number(profile.weightKg) || 70,
    weightDiffKg: Number(chk.weightDiffKg) || 0,
    targetEndWeightKg: Number(chk.targetEndWeightKg) || Number(profile.weightKg) || 70,
    goalProgressPct: Number(chk.goalProgressPct) || 0,
    contourAlignmentPct: Number(chk.contourAlignmentPct) || 85,
    setCompletionPct: Number(chk.setCompletionPct) || 100,
    formPassPct: Number(chk.formPassPct) || 90,
    verdictTitle: String(chk.verdictTitle || ''),
    causeActionEffectText: String(chk.causeActionEffectText || '')
  }));

  return {
    schema: 'ai-fitness-pose-coach-profile',
    version: '2.1.0',
    exportedAt: new Date().toISOString(),
    profile: {
      heightCm: Number(profile.heightCm) || 176,
      weightKg: Number(profile.weightKg) || 75.0,
      goalType: String(profile.goalType || 'recomp'),
      intensityId: String(profile.intensityId || 'high'),
      sets: Number(profile.sets) || 4,
      reps: Number(profile.reps) || 10,
      weeklyDays: Number(profile.weeklyDays) || 4,
      targetWeeks: Number(profile.targetWeeks) || 8,
      equipmentId: String(profile.equipmentId || 'barbell_rack'),
      exerciseId: String(profile.exerciseId || 'barbell_squat')
    },
    baselineSummary: baselineRecord
      ? {
          weightKg: Number(baselineRecord.weightKg ?? profile.weightKg ?? 75),
          heightCm: Number(baselineRecord.heightCm ?? profile.heightCm ?? 176),
          targetEndWeightKg: Number(baselineRecord.targetEndWeightKg ?? profile.weightKg ?? 73.4),
          targetWeeks: Number(baselineRecord.targetWeeks ?? profile.targetWeeks ?? 8),
          updatedAt: Number(baselineRecord.updatedAt) || Date.now()
        }
      : null,
    checkins: compactCheckins
  };
}

/**
 * 解析並驗證從 Google 雲端硬碟或 JSON 檔還原的個人設定檔
 */
export function parseAndValidateSyncPayload(rawInput) {
  const obj = typeof rawInput === 'string' ? JSON.parse(rawInput) : rawInput;
  if (!obj || typeof obj !== 'object') {
    throw new Error('設定檔格式無效，請選擇 AI_Fitness_Coach_Profile.json');
  }
  const p = obj.profile;
  if (!p || typeof p !== 'object') {
    throw new Error('設定檔缺少個人身高體重與處方欄位');
  }

  const clampNum = (v, min, max, fallback) => {
    const n = Number(v);
    return Number.isFinite(n) ? Math.min(max, Math.max(min, n)) : fallback;
  };

  const sanitizedProfile = {
    heightCm: Math.round(clampNum(p.heightCm, 120, 230, 176)),
    weightKg: Number(clampNum(p.weightKg, 30, 230, 75.0).toFixed(1)),
    goalType: ['recomp', 'fat_loss', 'muscle_gain'].includes(p.goalType) ? p.goalType : 'recomp',
    intensityId: ['light', 'standard', 'high', 'extreme'].includes(p.intensityId) ? p.intensityId : 'high',
    sets: Math.round(clampNum(p.sets, 1, 15, 4)),
    reps: Math.round(clampNum(p.reps, 1, 50, 10)),
    weeklyDays: Math.round(clampNum(p.weeklyDays, 1, 7, 4)),
    targetWeeks: Math.round(clampNum(p.targetWeeks, 1, 52, 8)),
    equipmentId: typeof p.equipmentId === 'string' && p.equipmentId ? p.equipmentId : 'barbell_rack',
    exerciseId: typeof p.exerciseId === 'string' && p.exerciseId ? p.exerciseId : 'barbell_squat'
  };

  const checkins = Array.isArray(obj.checkins)
    ? obj.checkins
        .filter((c) => c && typeof c === 'object')
        .slice(-120)
        .map((c, idx) => ({
          id: String(c.id || `restored_${Date.now()}_${idx}`),
          sessionIndex: Math.max(1, Math.round(Number(c.sessionIndex) || idx + 1)),
          timestamp: Number(c.timestamp) || Date.now() + idx,
          dateLabel: String(c.dateLabel || ''),
          equipmentId: String(c.equipmentId || sanitizedProfile.equipmentId),
          equipmentName: String(c.equipmentName || '綜合訓練'),
          exerciseId: String(c.exerciseId || sanitizedProfile.exerciseId),
          exerciseName: String(c.exerciseName || '標準訓練'),
          measuredWeightKg: Number(clampNum(c.measuredWeightKg, 30, 230, sanitizedProfile.weightKg).toFixed(1)),
          expectedTodayWeightKg: Number(
            clampNum(c.expectedTodayWeightKg, 30, 230, sanitizedProfile.weightKg).toFixed(1)
          ),
          weightDiffKg: Number((Number(c.weightDiffKg) || 0).toFixed(1)),
          targetEndWeightKg: Number(
            clampNum(c.targetEndWeightKg, 30, 230, sanitizedProfile.weightKg).toFixed(1)
          ),
          goalProgressPct: clampNum(c.goalProgressPct, 0, 100, 0),
          contourAlignmentPct: clampNum(c.contourAlignmentPct, 0, 100, 85),
          setCompletionPct: clampNum(c.setCompletionPct, 0, 100, 100),
          formPassPct: clampNum(c.formPassPct, 0, 100, 90),
          verdictTitle: String(c.verdictTitle || '雲端還原打卡紀錄'),
          causeActionEffectText: String(c.causeActionEffectText || '')
        }))
    : [];

  return {
    version: String(obj.version || '2.1.0'),
    exportedAt: String(obj.exportedAt || ''),
    profile: sanitizedProfile,
    baselineSummary: obj.baselineSummary && typeof obj.baselineSummary === 'object' ? obj.baselineSummary : null,
    checkins
  };
}

function loadGsiScript() {
  if (typeof window === 'undefined' || typeof document === 'undefined') {
    return Promise.reject(new Error('非瀏覽器環境無法載入 Google 登入元件'));
  }
  if (window.google?.accounts?.oauth2) {
    return Promise.resolve();
  }
  if (gsiScriptPromise) return gsiScriptPromise;

  gsiScriptPromise = new Promise((resolve, reject) => {
    const existing = document.querySelector(`script[src="${GSI_SCRIPT_URL}"]`);
    if (existing) {
      existing.addEventListener('load', () => resolve(), { once: true });
      existing.addEventListener('error', () => reject(new Error('載入 Google 登入元件失敗')), { once: true });
      return;
    }
    const script = document.createElement('script');
    script.src = GSI_SCRIPT_URL;
    script.async = true;
    script.defer = true;
    script.onload = () => resolve();
    script.onerror = () => {
      gsiScriptPromise = null;
      reject(new Error('目前離線或無法連線 Google 登入服務'));
    };
    document.head.appendChild(script);
  });

  return gsiScriptPromise;
}

async function requestGoogleAccessToken(clientId) {
  if (cachedAccessToken && Date.now() < cachedTokenExpiresAt - 30000) {
    return cachedAccessToken;
  }
  await loadGsiScript();
  if (!window.google?.accounts?.oauth2?.initTokenClient) {
    throw new Error('Google Identity Services 尚未就緒');
  }

  return new Promise((resolve, reject) => {
    try {
      const tokenClient = window.google.accounts.oauth2.initTokenClient({
        client_id: clientId,
        scope: DRIVE_FILE_SCOPE,
        callback: (resp) => {
          if (resp?.error || !resp?.access_token) {
            reject(new Error(resp?.error_description || resp?.error || '未取得 Google 授權'));
            return;
          }
          cachedAccessToken = resp.access_token;
          cachedTokenExpiresAt = Date.now() + Math.max(60, Number(resp.expires_in) || 3500) * 1000;
          resolve(cachedAccessToken);
        }
      });
      tokenClient.requestAccessToken({ prompt: cachedAccessToken ? '' : 'consent' });
    } catch (err) {
      reject(err);
    }
  });
}

async function findExistingDriveProfileFile(accessToken) {
  const query = encodeURIComponent(`name='${GOOGLE_SYNC_FILENAME}' and trashed=false`);
  const resp = await fetch(
    `https://www.googleapis.com/drive/v3/files?q=${query}&spaces=drive&fields=files(id,name,modifiedTime)&orderBy=modifiedTime desc`,
    {
      headers: { Authorization: `Bearer ${accessToken}` }
    }
  );
  if (!resp.ok) {
    throw new Error(`查詢 Google 雲端硬碟失敗（HTTP ${resp.status}）`);
  }
  const data = await resp.json();
  return Array.isArray(data?.files) && data.files.length > 0 ? data.files[0] : null;
}

async function uploadToGoogleDriveOAuth(jsonText, clientId) {
  const accessToken = await requestGoogleAccessToken(clientId);
  const existing = await findExistingDriveProfileFile(accessToken);

  if (existing?.id) {
    const resp = await fetch(
      `https://www.googleapis.com/upload/drive/v3/files/${encodeURIComponent(existing.id)}?uploadType=media`,
      {
        method: 'PATCH',
        headers: {
          Authorization: `Bearer ${accessToken}`,
          'Content-Type': 'application/json; charset=UTF-8'
        },
        body: jsonText
      }
    );
    if (!resp.ok) throw new Error(`更新雲端檔案失敗（HTTP ${resp.status}）`);
    return { mode: 'google-oauth', fileId: existing.id, fileName: GOOGLE_SYNC_FILENAME };
  }

  const boundary = `fitness_sync_${Date.now()}`;
  const metadata = JSON.stringify({
    name: GOOGLE_SYNC_FILENAME,
    mimeType: 'application/json'
  });
  const multipartBody =
    `--${boundary}\r\n` +
    'Content-Type: application/json; charset=UTF-8\r\n\r\n' +
    `${metadata}\r\n` +
    `--${boundary}\r\n` +
    'Content-Type: application/json; charset=UTF-8\r\n\r\n' +
    `${jsonText}\r\n` +
    `--${boundary}--`;

  const resp = await fetch(
    'https://www.googleapis.com/upload/drive/v3/files?uploadType=multipart&fields=id,name',
    {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${accessToken}`,
        'Content-Type': `multipart/related; boundary=${boundary}`
      },
      body: multipartBody
    }
  );
  if (!resp.ok) throw new Error(`建立雲端檔案失敗（HTTP ${resp.status}）`);
  const created = await resp.json();
  return { mode: 'google-oauth', fileId: created?.id || '', fileName: GOOGLE_SYNC_FILENAME };
}

async function downloadFromGoogleDriveOAuth(clientId) {
  const accessToken = await requestGoogleAccessToken(clientId);
  const existing = await findExistingDriveProfileFile(accessToken);
  if (!existing?.id) {
    throw new Error(`Google 雲端硬碟中找不到 ${GOOGLE_SYNC_FILENAME}，請先點一次「☁️ 存到 Google」`);
  }
  const resp = await fetch(
    `https://www.googleapis.com/drive/v3/files/${encodeURIComponent(existing.id)}?alt=media`,
    {
      headers: { Authorization: `Bearer ${accessToken}` }
    }
  );
  if (!resp.ok) throw new Error(`下載雲端檔案失敗（HTTP ${resp.status}）`);
  const rawText = await resp.text();
  return {
    mode: 'google-oauth',
    payload: parseAndValidateSyncPayload(rawText)
  };
}

/**
 * 儲存個人設定檔到 Google：
 * - 若已填 Google OAuth Client ID → 模式 A 直存 Google Drive API（失敗則自動退回模式 B）
 * - 未填 Client ID → 模式 B：iOS 原生分享列 / Android 原生下載 / Web Share API 1 秒存進 Google 雲端硬碟 App
 */
export async function saveProfileToGoogle({ payload, clientId = getGoogleClientId() } = {}) {
  const jsonText = JSON.stringify(payload, null, 2);

  // 模式 A：Google OAuth Drive 直存
  if (clientId) {
    try {
      const res = await uploadToGoogleDriveOAuth(jsonText, clientId);
      return {
        ok: true,
        mode: 'google-oauth',
        fileName: res.fileName,
        message: `☁️ 已登入 Google 帳號並同步至雲端硬碟（${res.fileName}）！`
      };
    } catch (oauthErr) {
      // 若使用者離線或 OAuth 授權失敗，提示並退回模式 B 確保資料絕不遺失
      const fallbackRes = await saveProfileViaShareOrDownload(jsonText);
      return {
        ...fallbackRes,
        fallbackNotice: oauthErr?.message || ''
      };
    }
  }

  // 模式 B：免設定 Client ID，1 秒直存 Google 雲端硬碟 App
  return saveProfileViaShareOrDownload(jsonText);
}

async function saveProfileViaShareOrDownload(jsonText) {
  // 1. iOS WKWebView 原生分享列（點一下「Google 雲端硬碟」或「儲存到檔案」即秒存）
  const iosBridge = getIosBridge();
  if (iosBridge) {
    iosBridge.postMessage({
      action: 'saveBase64File',
      fileName: GOOGLE_SYNC_FILENAME,
      mimeType: 'application/json',
      base64: utf8ToBase64(jsonText)
    });
    return {
      ok: true,
      mode: 'ios-share-sheet',
      fileName: GOOGLE_SYNC_FILENAME,
      message: `☁️ 已開啟 iOS 分享選單（${GOOGLE_SYNC_FILENAME}），點選「Google 雲端硬碟」或「儲存到檔案」即完成備份！`
    };
  }

  // 2. Android APK 原生橋接
  if (typeof window !== 'undefined' && window.AndroidBridge && typeof window.AndroidBridge.saveBase64File === 'function') {
    window.AndroidBridge.saveBase64File(GOOGLE_SYNC_FILENAME, 'application/json', utf8ToBase64(jsonText));
    return {
      ok: true,
      mode: 'android-bridge',
      fileName: GOOGLE_SYNC_FILENAME,
      message: `☁️ 已儲存設定檔 ${GOOGLE_SYNC_FILENAME} 至手機下載資料夾，可隨時上傳或從 Google 雲端硬碟還原！`
    };
  }

  // 3. 手機 Safari / Chrome 原生檔案分享（navigator.share({ files }) 直接彈出 Google 雲端硬碟 App）
  try {
    if (typeof File !== 'undefined' && typeof navigator !== 'undefined' && typeof navigator.share === 'function') {
      const file = new File([jsonText], GOOGLE_SYNC_FILENAME, { type: 'application/json' });
      if (!navigator.canShare || navigator.canShare({ files: [file] })) {
        await navigator.share({
          title: '智慧健身姿勢教練 — 個人設定檔備份',
          text: '存到 Google 雲端硬碟，換手機也能 1 秒還原身高體重與訓練紀錄',
          files: [file]
        });
        return {
          ok: true,
          mode: 'web-share',
          fileName: GOOGLE_SYNC_FILENAME,
          message: `☁️ 已透過系統分享選單備份 ${GOOGLE_SYNC_FILENAME}！`
        };
      }
    }
  } catch (err) {
    if (err?.name === 'AbortError') {
      return { ok: false, cancelled: true, mode: 'web-share', message: '已取消分享備份。' };
    }
    // 其他不支援 files share 的桌面瀏覽器，繼續退回直接下載
  }

  // 4. 電腦瀏覽器直接下載 JSON 檔
  const blob = new Blob([jsonText], { type: 'application/json;charset=utf-8' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = GOOGLE_SYNC_FILENAME;
  document.body.appendChild(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1200);
  return {
    ok: true,
    mode: 'download',
    fileName: GOOGLE_SYNC_FILENAME,
    message: `☁️ 已匯出個人設定檔 ${GOOGLE_SYNC_FILENAME}，存進 Google 雲端硬碟即可跨裝置 1 秒還原！`
  };
}

/**
 * 從 Google 還原個人設定檔：
 * - 模式 A（有填 Client ID）：直接從 Google Drive 讀取 AI_Fitness_Coach_Profile.json
 * - 模式 B（免設定 Client ID）：開啟檔案選取器（iPhone／Android 可直接從「Google 雲端硬碟」選取）
 */
export async function restoreProfileFromGoogle({ clientId = getGoogleClientId(), fileInputEl = null } = {}) {
  if (clientId) {
    try {
      const res = await downloadFromGoogleDriveOAuth(clientId);
      return {
        ok: true,
        mode: 'google-oauth',
        payload: res.payload,
        message: `📥 已從 Google 雲端硬碟還原個人設定與 ${res.payload.checkins.length} 筆體重紀錄！`
      };
    } catch (oauthErr) {
      // 若尚未存過或離線，可由呼叫端提示或讓使用者手動選檔
      return {
        ok: false,
        mode: 'google-oauth',
        needsFilePicker: true,
        error: oauthErr?.message || '無法自動讀取 Google 雲端硬碟'
      };
    }
  }

  if (fileInputEl) {
    fileInputEl.value = '';
    fileInputEl.click();
    return { ok: true, mode: 'file-picker', pendingFile: true };
  }

  return { ok: false, mode: 'file-picker', error: '找不到檔案選擇元件' };
}

export function readSyncFileFromInput(file) {
  return new Promise((resolve, reject) => {
    if (!file) {
      reject(new Error('未選取設定檔'));
      return;
    }
    const reader = new FileReader();
    reader.onload = () => {
      try {
        const payload = parseAndValidateSyncPayload(String(reader.result || ''));
        resolve(payload);
      } catch (err) {
        reject(err);
      }
    };
    reader.onerror = () => reject(new Error('讀取設定檔失敗'));
    reader.readAsText(file, 'utf-8');
  });
}
