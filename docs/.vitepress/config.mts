import { defineConfig } from 'vitepress'

const sidebar = [
  {
    text: '主線：必學操作',
    collapsed: false,
    items: [
      { text: '1. 基本概念與操作介面', link: '/linux/' },
      { text: '2. 丟 Job 與 .sh 腳本', link: '/linux/submit-job' },
      { text: '3. 查詢空閒子機（checknode）', link: '/linux/checknode' }
    ]
  },
  {
    text: 'LAMMPS',
    collapsed: false,
    items: [
      { text: '1. LAMMPS 是什麼？', link: '/lammps/' },
      { text: '2. in.lammps 裡面有什麼', link: '/lammps/input' }
    ]
  },
  {
    text: '支線：進階與除錯（參考用）',
    collapsed: true,
    items: [
      { text: 'Job 卡在 Q 狀態排查', link: '/linux/pbs-troubleshooting' },
      { text: 'GPU 與 CPU 監控', link: '/linux/gpu-cpu-monitoring' },
      { text: '檔案、空間、權限與程序除錯', link: '/linux/files-and-processes' }
    ]
  }
]

// 讓 .sh 完整範本裡的【1】～【6】可以點回上方對應的說明（#part-1 ～ #part-6）
const linkTemplateSections = {
  name: 'link-template-sections',
  line(node: any) {
    if (!(this as any).source.includes('LAMMPS 丟 Job 範本')) return
    const text = node.children.map((c: any) => c.children?.[0]?.value ?? '').join('')
    const match = text.match(/^# 【(\d)】/)
    if (!match) return
    node.children = [{
      type: 'element',
      tagName: 'a',
      properties: { href: `#part-${match[1]}`, class: 'template-link', title: '看這一段的說明' },
      children: node.children
    }]
  }
}

export default defineConfig({
  lang: 'zh-Hant',
  title: '實驗室知識庫',
  description: '實驗室主機使用、丟 Job 教學與常用排查手冊',
  lastUpdated: true,

  head: [
    ['meta', { name: 'theme-color', content: '#2563eb' }]
  ],

  markdown: {
    codeTransformers: [linkTemplateSections as any]
  },

  themeConfig: {
    nav: [
      { text: '首頁', link: '/' },
      { text: 'Linux', link: '/linux/' },
      { text: 'LAMMPS', link: '/lammps/' }
    ],

    // 兩個大項目共用同一份側邊選單
    sidebar,

    search: {
      provider: 'local',
      options: {
        translations: {
          button: {
            buttonText: '搜尋文件',
            buttonAriaLabel: '搜尋文件'
          },
          modal: {
            noResultsText: '找不到符合的結果',
            resetButtonTitle: '清除搜尋條件',
            footer: {
              selectText: '選擇',
              navigateText: '切換',
              closeText: '關閉'
            }
          }
        }
      }
    },

    outline: {
      level: [2, 3],
      label: '本頁目錄'
    },

    docFooter: {
      prev: '上一篇',
      next: '下一篇'
    },

    lastUpdated: {
      text: '最後更新於',
      formatOptions: {
        dateStyle: 'medium',
        timeStyle: 'short'
      }
    },

    sidebarMenuLabel: '選單',
    returnToTopLabel: '回到頂端',
    darkModeSwitchLabel: '切換深色模式',
    lightModeSwitchTitle: '切換至淺色模式',
    darkModeSwitchTitle: '切換至深色模式',
    langMenuLabel: '語言',
    notFound: {
      title: '找不到頁面',
      quote: '請確認網址是否正確，或使用上方搜尋功能查找指令。',
      linkLabel: '返回首頁',
      linkText: '返回首頁'
    },

    footer: {
      message: '實驗室內部操作手冊'
    }
  }
})
