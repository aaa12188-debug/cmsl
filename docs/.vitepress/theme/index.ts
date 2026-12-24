import { h } from 'vue'
import DefaultTheme from 'vitepress/theme'
import type { Theme } from 'vitepress'
import ClusterDiagram from './components/ClusterDiagram.vue'
import ParallelDiagram from './components/ParallelDiagram.vue'
import HomeworkDiagram from './components/HomeworkDiagram.vue'
import NodeShareDiagram from './components/NodeShareDiagram.vue'
import ErrorFlow from './components/ErrorFlow.vue'
import LammpsFlow from './components/LammpsFlow.vue'
import OvitoLayers from './components/OvitoLayers.vue'
import PythonWhere from './components/PythonWhere.vue'
import HeroArt from './components/HeroArt.vue'
import './custom.css'

const diagrams = {
  ClusterDiagram, ParallelDiagram, HomeworkDiagram, NodeShareDiagram,
  ErrorFlow, LammpsFlow, OvitoLayers, PythonWhere
}

export default {
  extends: DefaultTheme,
  Layout: () => h(DefaultTheme.Layout, null, { 'home-hero-image': () => h(HeroArt) }),
  enhanceApp({ app }) {
    for (const [name, component] of Object.entries(diagrams)) app.component(name, component)
  }
} satisfies Theme
