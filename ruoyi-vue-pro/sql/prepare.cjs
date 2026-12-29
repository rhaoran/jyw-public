// 用本机环境变量生成可导入的新库脚本。公开模板始终保持不变。
const fs = require('node:fs')
const path = require('node:path')
const { randomBytes } = require('node:crypto')

const db = process.argv[2] || 'mysql'
const supported = ['dm', 'highgo', 'kingbase', 'mysql', 'oceanbase', 'opengauss', 'oracle', 'postgresql', 'sqlserver']
if (!supported.includes(db)) throw new Error('请选择数据库 ' + supported.join(', '))

const file = db === 'dm' ? 'ruoyi-vue-pro-dm8' : 'ruoyi-vue-pro'
const input = path.join(__dirname, db, file + '.sql')
const output = path.join(__dirname, db, file + '.local.sql')
const hash = process.env.JYW_ADMIN_BCRYPT || ''
if (!/^\$2[aby]\$(?:0[4-9]|[12]\d|3[01])\$[./a-zA-Z0-9]{53}$/.test(hash)) {
  throw new Error('请通过 JYW_ADMIN_BCRYPT 提供管理员密码的 BCrypt 哈希')
}

function value(name) {
  if (name === 'JYW_ADMIN_BCRYPT') return hash
  const initial = name === 'JYW_INITIAL_PASSWORD'
  const raw = process.env[name] || randomBytes(initial ? 12 : 24).toString('base64url')
  // 只允许能直接写入所有数据库单引号字符串的字符。
  const rule = initial ? /^[A-Za-z0-9_-]{12,16}$/ : /^[A-Za-z0-9_-]{24,48}$/
  if (!rule.test(raw)) throw new Error(name + ' 的长度或字符不符合 README 要求')
  return raw
}

const template = fs.readFileSync(input, 'utf8')
const fields = new Set()
const sql = template.replace(/__(JYW_ADMIN_BCRYPT|JYW_INITIAL_PASSWORD|JYW_OAUTH_\d+_SECRET)__/g, (_, name) => {
  fields.add(name)
  return value(name)
})
if (fields.size !== 6 || /__JYW_/.test(sql)) throw new Error('SQL 模板不完整，请确认所选版本')
fs.writeFileSync(output, sql, { flag: 'wx', mode: 0o600 })
console.log('已生成 ' + output + '。仅限本机使用，请勿提交。')
