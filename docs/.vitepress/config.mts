import { defineConfig } from 'vitepress'

const sidebar = [
  {
    text: '主線：必學操作',
    collapsed: false,
    items: [
      { text: '1. 基本概念與操作介面', link: '/linux/' },
      { text: '2. 丟 Job 與 .sh 腳本', link: '/linux/submit-job' },
      { text: '3. 常用指令速查表', link: '/linux/commands' },
      { text: '4. 查詢空閒子機（checknode）', link: '/linux/checknode' },
      { text: '5. 用子機跑 Python', link: '/linux/python-job' }
    ]
  },
  {
    text: '安裝設定（各做一次）',
    collapsed: false,
    items: [
      { text: '建立帳號', link: '/setup/account' },
      { text: '安裝 Python', link: '/setup/python' }
    ]
  },
  {
    text: 'LAMMPS',
    collapsed: false,
    items: [
      { text: '1. LAMMPS 是什麼？', link: '/lammps/' },
      { text: '2. in.lammps 裡面有什麼', link: '/lammps/input' },
      { text: '3. 怎麼建立 system.data', link: '/lammps/system-data' },
      { text: '4. 用 OVITO 看系統和軌跡', link: '/lammps/ovito' }
    ]
  },
  {
    text: '支線：進階與除錯（參考用）',
    collapsed: true,
    items: [
      { text: 'GPU 與 CPU 監控', link: '/linux/gpu-cpu-monitoring' },
      { text: '查誰佔滿 /home 容量', link: '/linux/storage' },
      { text: '搬移檔案與修改擁有者', link: '/linux/move-and-owner' },
      { text: '刪不掉檔案或資料夾', link: '/linux/delete-files' },
      { text: '查看與清除指令紀錄', link: '/linux/history' }
    ]
  }
]

// 讓 .sh 範本裡的【n】可以點，連到對應的說明；沒有列在這裡的就不加連結
const templateLinks: Record<string, string> = {
  1: '#part-1',
  2: '#part-2',
  3: '#part-3',
  4: '#part-4',
  5: '/lammps/input.html',
  6: '/lammps/#gpu-cpu'
}

const linkTemplateSections = {
  name: 'link-template-sections',
  line(node: any) {
    if (!(this as any).source.includes('LAMMPS 丟 Job 範本')) return
    const text = node.children.map((c: any) => c.children?.[0]?.value ?? '').join('')
    const match = text.match(/^# 【(\d)】/)
    if (!match || !templateLinks[match[1]]) return
    node.children = [{
      type: 'element',
      tagName: 'a',
      properties: { href: templateLinks[match[1]], class: 'template-link', title: '看這一段的說明' },
      children: node.children
    }]
  }
}

export default defineConfig({
  lang: 'zh-Hant',
  title: 'CMSL 實驗室知識庫',
  description: '電腦分子模擬實驗室（CMSL）主機使用、丟 Job 教學與常用排查手冊',
  lastUpdated: true,

  head: [
    ['meta', { name: 'theme-color', content: '#2563eb' }],
    // 記住左側選單上次是打開還是收起，在畫面出現前先套用，避免閃一下
    ['script', {}, `try{if(localStorage.getItem('cmsl-sidebar-hidden')==='1')document.documentElement.classList.add('sidebar-hidden')}catch(e){}`]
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

    // 所有大項目共用同一份側邊選單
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
      message: '電腦分子模擬實驗室（CMSL）內部操作手冊'
    }
  }
})
