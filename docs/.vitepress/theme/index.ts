import DefaultTheme from 'vitepress/theme'
import type { Theme } from 'vitepress'
import ClusterDiagram from './components/ClusterDiagram.vue'
import ParallelDiagram from './components/ParallelDiagram.vue'
import HomeworkDiagram from './components/HomeworkDiagram.vue'
import NodeShareDiagram from './components/NodeShareDiagram.vue'
import ErrorFlow from './components/ErrorFlow.vue'
import LammpsFlow from './components/LammpsFlow.vue'
import OvitoLayers from './components/OvitoLayers.vue'
import SiteLayout from './components/SiteLayout.vue'
import HomePage from './components/HomePage.vue'
import './custom.css'
import './headings.css'

const diagrams = {
  ClusterDiagram, ParallelDiagram, HomeworkDiagram, NodeShareDiagram,
  ErrorFlow, LammpsFlow, OvitoLayers, HomePage
}

export default {
  extends: DefaultTheme,
  Layout: SiteLayout,
  enhanceApp({ app }) {
    for (const [name, component] of Object.entries(diagrams)) app.component(name, component)
  }
} satisfies Theme
