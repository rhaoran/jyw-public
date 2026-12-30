import { existsSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'

const args = process.argv.slice(2)
const check = args.length === 1 && args[0] === '--check'
if (args.length && !check) throw new Error('用法：node scripts/sync-ai-rules.mjs [--check]')

const root = fileURLToPath(new URL('../', import.meta.url))
const read = path => readFileSync(path, 'utf8').replaceAll('\r\n', '\n')
const rules = read(join(root, 'AGENTS.md'))
const notice = '<!-- 自动生成，仅编辑仓库根 AGENTS.md。同步命令为 node scripts/sync-ai-rules.mjs -->\n\n'
const always = '---\nalwaysApply: true\n---\n\n'
const full = notice + rules

// 原生导入会展开正文。其余客户端直接分发正文，无需模型跟随 Markdown 链接。
const outputs = new Map([
  ['CLAUDE.md', '@AGENTS.md\n'],
  ['GEMINI.md', '@./AGENTS.md\n'],
  ['.github/copilot-instructions.md', full],
  ['.cursor/rules/jyw.mdc', always + full],
  ['.trae/rules/jyw.md', always + full],
  ['.lingma/rules/jyw.md', '---\ntrigger: always_on\n---\n\n' + full],
])

// 兼顾只打开单端目录的编辑器。保留公共章节及本端章节，避免注入其他端的命令。
const projects = ['ruoyi-vue-pro', 'yudao-ui-admin-vue3', 'yudao-ui-admin-uniapp']
const sections = rules.split(/(?=^## )/m).map(text => {
  const title = text.split('\n', 1)[0]
  return { text, project: projects.find(dir => title.endsWith(' · ' + dir)) }
})
for (const dir of projects) {
  const own = sections.filter(section => section.project === dir)
  if (own.length !== 1 || !own[0].text.trim().includes('\n')) {
    throw new Error(`AGENTS.md 必须有且仅有一个非空的“## … · ${dir}”章节`)
  }
  const local = sections.filter(s => !s.project || s.project === dir).map(s => s.text).join('')
  outputs.set(`${dir}/AGENTS.md`, notice + local.trimEnd() + '\n')
}

// TRAE 的规则总量包括可选的 AGENTS.md 和 CLAUDE.md。按 Windows 检出时的 CRLF 估算。
const traeRules = [rules, outputs.get('.trae/rules/jyw.md'), outputs.get('CLAUDE.md'),
  ...projects.map(dir => outputs.get(`${dir}/AGENTS.md`))]
const bytes = Buffer.byteLength(traeRules.join('').replaceAll('\n', '\r\n'))
if (bytes > 32 * 1024) throw new Error('请精简规则，TRAE 入口总量超过 32 KiB')

const stale = []
for (const [relative, expected] of outputs) {
  const path = join(root, relative)
  if (existsSync(path) && read(path) === expected) continue
  stale.push(relative)
  if (!check) {
    mkdirSync(dirname(path), { recursive: true })
    writeFileSync(path, expected)
  }
}

if (check && stale.length) {
  console.error('以下入口缺失或与 AGENTS.md 不一致，请运行 node scripts/sync-ai-rules.mjs')
  console.error(stale.join('\n'))
  process.exitCode = 1
} else {
  console.log(`已核对 ${outputs.size} 个 AI 规则入口，更新 ${stale.length} 个。`)
}
