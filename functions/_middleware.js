export async function onRequest(context) {
  const { request, env, next } = context
  const expectedPassword = env.SITE_PASSWORD

  // 若尚未設定環境變數，直接放行（避免設定前鎖死）
  if (!expectedPassword) {
    return next()
  }

  const authHeader = request.headers.get('Authorization')
  if (authHeader && authHeader.startsWith('Basic ')) {
    const encoded = authHeader.slice(6).trim()
    try {
      const decoded = atob(encoded)
      const sepIndex = decoded.indexOf(':')
      const password = sepIndex >= 0 ? decoded.slice(sepIndex + 1) : ''
      if (password === expectedPassword) {
        return next()
      }
    } catch {
      // ignore invalid base64
    }
  }

  return new Response('需要輸入密碼才能瀏覽此實驗室知識庫', {
    status: 401,
    headers: {
      'WWW-Authenticate': 'Basic realm="Lab Wiki", charset="UTF-8"',
      'Content-Type': 'text/plain; charset=UTF-8'
    }
  })
}
