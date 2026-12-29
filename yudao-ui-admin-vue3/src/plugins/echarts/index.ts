import * as echarts from 'echarts/core'

import { BarChart, GaugeChart, LineChart, PieChart } from 'echarts/charts'

import {
  AriaComponent,
  DatasetComponent,
  DataZoomComponent,
  GridComponent,
  LegendComponent,
  TitleComponent,
  ToolboxComponent,
  TooltipComponent,
  VisualMapComponent
} from 'echarts/components'

import { CanvasRenderer } from 'echarts/renderers'

echarts.use([
  LegendComponent,
  TitleComponent,
  TooltipComponent,
  ToolboxComponent,
  DatasetComponent,
  DataZoomComponent,
  GridComponent,
  AriaComponent,
  VisualMapComponent,
  BarChart,
  LineChart,
  PieChart,
  GaugeChart,
  CanvasRenderer
])

export default echarts
