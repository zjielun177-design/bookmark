<template>
  <div class="bookmark-welcome">
    <!-- 顶部欢迎区域 -->
    <div class="welcome-header">
      <div class="welcome-content">
        <div class="welcome-text">
          <h1 class="welcome-title">
            <i class="el-icon-star-on"></i>
            欢迎使用网络收藏夹系统
          </h1>
          <p class="welcome-subtitle">高效管理您的网络收藏，让知识触手可及</p>
          <div class="welcome-actions">
            <el-button type="primary" size="large" icon="el-icon-plus" @click="goToAdd">
              开始收藏
            </el-button>
            <el-button size="large" icon="el-icon-view" @click="goToList">
              查看收藏
            </el-button>
          </div>
        </div>
        <div class="welcome-image">
          <i class="el-icon-folder-opened welcome-icon"></i>
        </div>
      </div>
    </div>

    <!-- 功能特色区域 -->
    <div class="features-section">
      <div class="container">
        <h2 class="section-title">功能特色</h2>
        <el-row :gutter="30">
          <el-col :xs="24" :sm="12" :lg="6">
            <div class="feature-card">
              <div class="feature-icon">
                <i class="el-icon-folder"></i>
              </div>
              <h3>分组管理</h3>
              <p>支持多层级分组，让您的收藏井然有序</p>
            </div>
          </el-col>
          <el-col :xs="24" :sm="12" :lg="6">
            <div class="feature-card">
              <div class="feature-icon">
                <i class="el-icon-search"></i>
              </div>
              <h3>快速搜索</h3>
              <p>强大的搜索功能，快速找到您需要的内容</p>
            </div>
          </el-col>
          <el-col :xs="24" :sm="12" :lg="6">
            <div class="feature-card">
              <div class="feature-icon">
                <i class="el-icon-lock"></i>
              </div>
              <h3>数据安全</h3>
              <p>用户数据完全隔离，保护您的隐私安全</p>
            </div>
          </el-col>
          <el-col :xs="24" :sm="12" :lg="6">
            <div class="feature-card">
              <div class="feature-icon">
                <i class="el-icon-mobile-phone"></i>
              </div>
              <h3>响应式设计</h3>
              <p>完美适配各种设备，随时随地管理收藏</p>
            </div>
          </el-col>
        </el-row>
      </div>
    </div>

    <!-- 统计数据区域 -->
    <div class="stats-section">
      <div class="container">
        <h2 class="section-title">我的收藏统计</h2>
        <el-row :gutter="30">
          <el-col :xs="12" :sm="6">
            <div class="stat-card">
              <div class="stat-number">{{ stats.totalFolders }}</div>
              <div class="stat-label">收藏分组</div>
            </div>
          </el-col>
          <el-col :xs="12" :sm="6">
            <div class="stat-card">
              <div class="stat-number">{{ stats.totalItems }}</div>
              <div class="stat-label">收藏项目</div>
            </div>
          </el-col>
          <el-col :xs="12" :sm="6">
            <div class="stat-card">
              <div class="stat-number">{{ stats.todayAdded }}</div>
              <div class="stat-label">今日新增</div>
            </div>
          </el-col>
          <el-col :xs="12" :sm="6">
            <div class="stat-card">
              <div class="stat-number">{{ stats.recentVisits }}</div>
              <div class="stat-label">最近访问(占位)</div>
            </div>
          </el-col>
        </el-row>
        <!-- 最近7天新增趋势（替换原柱形图） -->
        <div class="chart-panel">
          <div class="chart-title">最近7天新增趋势</div>
          <div ref="trendChart" class="chart-container"></div>
        </div>
        <!-- 分组Top N占比 -->
        <div class="chart-panel">
          <div class="chart-title">分组 Top {{ topN }} 占比</div>
          <div ref="topPieChart" class="chart-container"></div>
        </div>
      </div>
    </div>

    <!-- 快速操作区域 -->
    <div class="quick-actions">
      <div class="container">
        <h2 class="section-title">快速操作</h2>
        <el-row :gutter="20">
          <el-col :xs="24" :sm="12" :lg="8">
            <el-card class="action-card" @click.native="goToAdd">
              <div class="action-content">
                <i class="el-icon-plus action-icon"></i>
                <h3>添加收藏</h3>
                <p>快速添加新的网址到收藏夹</p>
              </div>
            </el-card>
          </el-col>
          <el-col :xs="24" :sm="12" :lg="8">
            <el-card class="action-card" @click.native="goToFolders">
              <div class="action-content">
                <i class="el-icon-folder-add action-icon"></i>
                <h3>创建分组</h3>
                <p>创建新的收藏分组来整理内容</p>
              </div>
            </el-card>
          </el-col>
          <el-col :xs="24" :sm="12" :lg="8">
            <el-card class="action-card" @click.native="goToList">
              <div class="action-content">
                <i class="el-icon-view action-icon"></i>
                <h3>浏览收藏</h3>
                <p>查看和管理您的所有收藏内容</p>
              </div>
            </el-card>
          </el-col>
        </el-row>
      </div>
    </div>

    <!-- 使用提示区域 -->
    <div class="tips-section">
      <div class="container">
        <h2 class="section-title">使用小贴士</h2>
        <el-row :gutter="20">
          <el-col :xs="24" :md="12">
            <div class="tip-item">
              <i class="el-icon-rank tip-icon"></i>
              <div class="tip-content">
                <h4>拖拽排序</h4>
                <p>您可以通过拖拽来重新排列收藏分组的顺序</p>
              </div>
            </div>
          </el-col>
          <el-col :xs="24" :md="12">
            <div class="tip-item">
              <i class="el-icon-magic-stick tip-icon"></i>
              <div class="tip-content">
                <h4>自动标题</h4>
                <p>输入网址后系统会自动获取网页标题，省时省力</p>
              </div>
            </div>
          </el-col>
          <el-col :xs="24" :md="12">
            <div class="tip-item">
              <i class="el-icon-key tip-icon"></i>
              <div class="tip-content">
                <h4>快捷键</h4>
                <p>使用 Ctrl+F 可以快速搜索您的收藏内容</p>
              </div>
            </div>
          </el-col>
          <el-col :xs="24" :md="12">
            <div class="tip-item">
              <i class="el-icon-share tip-icon"></i>
              <div class="tip-content">
                <h4>数据安全</h4>
                <p>您的收藏数据完全私有，只有您自己可以查看</p>
              </div>
            </div>
          </el-col>
        </el-row>
      </div>
    </div>
  </div>
</template>

<script>
import { listFolder, treeFolder } from "@/api/bookmark/folder"
import { listItem } from "@/api/bookmark/item"
import * as echarts from 'echarts'

export default {
  name: 'BookmarkWelcome',
  data() {
    return {
      stats: {
        totalFolders: 0,
        totalItems: 0,
        todayAdded: 0,
        recentVisits: 0
      },
      trendChart: null,
      pieChart: null,
      topN: 5,
      folderNameMap: {},
      trendLabels: [],
      trendCounts: [],
      refreshTimer: null
    }
  },
  created() {
    this.loadStats()
  },
  activated() {
    // 当页面被激活时（从其他页面返回），重新加载数据
    this.loadStats()
  },
  mounted() {
    this.$nextTick(() => {
      this.initTrendChart()
      this.initPieChart()
    })
    window.addEventListener('resize', this.handleResize)
    window.addEventListener('focus', this.handleWindowFocus)
    
    // 监听页面可见性变化
    document.addEventListener('visibilitychange', this.handleVisibilityChange)
    
    // 设置定时刷新，每10秒刷新一次数据（更频繁的更新）
    this.refreshTimer = setInterval(() => {
      this.loadStats()
    }, 10000)
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.handleResize)
    window.removeEventListener('focus', this.handleWindowFocus)
    document.removeEventListener('visibilitychange', this.handleVisibilityChange)
    
    // 清理定时器
    if (this.refreshTimer) {
      clearInterval(this.refreshTimer)
      this.refreshTimer = null
    }
    
    this.disposeTrendChart()
    this.disposePieChart()
  },
  methods: {
    // 跳转
    goToList() {
      this.$router.push('/bookmark/index')
    },
    goToAdd() {
      this.$router.push('/bookmark/add')
    },
    goToFolders() {
      this.$router.push('/bookmark/folders')
    },

    handleResize() {
      if (this.trendChart) this.trendChart.resize()
      if (this.pieChart) this.pieChart.resize()
    },
    
    handleWindowFocus() {
      // 当窗口获得焦点时，刷新数据
      console.log('窗口获得焦点，刷新数据')
      this.loadStats()
    },
    
    handleVisibilityChange() {
      // 当页面从隐藏变为可见时，刷新数据
      if (!document.hidden) {
        console.log('页面变为可见，刷新数据')
        this.loadStats()
      }
    },
    initTrendChart() {
      const el = this.$refs.trendChart
      if (!el) return
      if (!this.trendChart) {
        this.trendChart = echarts.init(el)
      }
      this.updateTrendChart()
    },
    disposeTrendChart() {
      if (this.trendChart) {
        this.trendChart.dispose()
        this.trendChart = null
      }
    },
    updateTrendChart() {
      if (!this.trendChart) return
      const option = {
        tooltip: { trigger: 'axis' },
        grid: { left: 24, right: 16, top: 24, bottom: 24, containLabel: true },
        xAxis: {
          type: 'category',
          boundaryGap: false,
          data: this.trendLabels
        },
        yAxis: { type: 'value', minInterval: 1 },
        series: [
          {
            name: '新增',
            type: 'line',
            smooth: true,
            data: this.trendCounts,
            areaStyle: {
              color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                { offset: 0, color: 'rgba(64,158,255,0.45)' },
                { offset: 1, color: 'rgba(64,158,255,0.05)' }
              ])
            },
            lineStyle: { color: '#409EFF' },
            itemStyle: { color: '#409EFF' }
          }
        ]
      }
      this.trendChart.setOption(option)
    },

    initPieChart() {
      const el = this.$refs.topPieChart
      if (!el) return
      if (!this.pieChart) {
        this.pieChart = echarts.init(el)
      }
      this.updatePieChart([])
    },
    disposePieChart() {
      if (this.pieChart) {
        this.pieChart.dispose()
        this.pieChart = null
      }
    },
    updatePieChart(data) {
      if (!this.pieChart) return
      const option = {
        tooltip: { trigger: 'item', formatter: '{b}: {c} ({d}%)' },
        legend: { bottom: 0, textStyle: { color: '#fff' } },
        series: [
          {
            name: '分组占比',
            type: 'pie',
            radius: ['35%', '60%'],
            center: ['50%', '45%'],
            avoidLabelOverlap: true,
            label: { color: '#fff' },
            data
          }
        ]
      }
      this.pieChart.setOption(option)
    },

    // 加载统计数据
    async loadStats() {
      try {
        // 基础统计（使用总数，不为图表再分页）
        const folderRes = await listFolder({ pageNum: 1, pageSize: 1 })
        this.stats.totalFolders = folderRes.total || 0
        const firstItemPage = await listItem({ pageNum: 1, pageSize: 1 })
        this.stats.totalItems = firstItemPage.total || 0

        // 今日新增：先归零，然后通过实际数据计算
        // 获取所有数据来手动计算今日新增
        const allItemsRes = await listItem({ 
          pageNum: 1, 
          pageSize: 2000 // 获取足够多的数据来统计今日新增
        })
        const allItems = allItemsRes.rows || []
        
        // 计算今日新增数量 - 修复时区问题
        const today = new Date()
        const year = today.getFullYear()
        const month = String(today.getMonth() + 1).padStart(2, '0')
        const day = String(today.getDate()).padStart(2, '0')
        const todayDateString = `${year}-${month}-${day}` // 本地时区的YYYY-MM-DD格式
        
        console.log('今天的日期字符串:', todayDateString)
        
        let todayCount = 0
        console.log('开始计算今日新增，总共有', allItems.length, '个收藏项')
        console.log('今天的日期字符串:', todayDateString)
        
        // 显示最新的几个收藏项
        const latestItems = allItems.slice(-5) // 最新的5个项目
        console.log('最新的5个收藏项:', latestItems.map(item => ({
          title: item.title,
          createTime: item.createTime,
          id: item.id
        })))
        
        allItems.forEach((item, index) => {
          if (item.createTime) {
            let itemDateString
            if (typeof item.createTime === 'string') {
              if (item.createTime.includes('T')) {
                itemDateString = item.createTime.split('T')[0]
              } else if (item.createTime.includes(' ')) {
                itemDateString = item.createTime.split(' ')[0]
              } else {
                itemDateString = item.createTime.slice(0, 10)
              }
            } else if (item.createTime instanceof Date) {
              const d = new Date(item.createTime)
              const year = d.getFullYear()
              const month = String(d.getMonth() + 1).padStart(2, '0')
              const day = String(d.getDate()).padStart(2, '0')
              itemDateString = `${year}-${month}-${day}`
            }
            
            console.log(`收藏项${index + 1}: ${item.title || '无标题'}, 创建时间: ${item.createTime}, 解析日期: ${itemDateString}`)
            
            if (itemDateString === todayDateString) {
              todayCount++
              console.log(`✓ 匹配今日新增: ${item.title || '无标题'}`)
            }
          } else {
            console.log(`收藏项${index + 1}: ${item.title || '无标题'}, 无创建时间`)
          }
        })
        
        console.log('今日新增统计完成，总数:', todayCount)
        
        // 显示真实的今日新增数量
        this.$set(this.stats, 'todayAdded', todayCount)
        console.log('今日新增数量:', todayCount)
        console.log('设置后的stats.todayAdded:', this.stats.todayAdded)
        
        // 强制触发Vue的重新渲染
        this.$forceUpdate()
        
        // 确保DOM更新
        this.$nextTick(() => {
          console.log('DOM更新后的stats.todayAdded:', this.stats.todayAdded)
        })
        
        // 最近访问：当前版本为占位值（非登录次数、非真实点击次数）
        this.stats.recentVisits = Math.min(this.stats.totalItems, 10)

        // 分组映射 + 获取较大样本用于TopN与趋势（最多2000条）
        const tree = await treeFolder()
        this.folderNameMap = this.buildFolderNameMap(tree.data || [])
        
        // 获取最近7天的数据用于趋势图
        const sevenDaysAgo = new Date()
        sevenDaysAgo.setDate(sevenDaysAgo.getDate() - 7)
        const trendItemsRes = await listItem({ 
          pageNum: 1, 
          pageSize: 2000,
          beginTime: sevenDaysAgo.toISOString()
        })
        const trendRows = trendItemsRes.rows || []
        
        // 获取所有数据用于TopN统计
        const take = Math.min(this.stats.totalItems || 0, 2000)
        const bigPage = await listItem({ pageNum: 1, pageSize: take })
        const allRows = bigPage.rows || []

        // 计算近7天趋势 - 使用相同的数据源确保一致性
        const { labels, counts } = this.computeLastNDaysTrend(allItems, 7)
        this.trendLabels = labels
        this.trendCounts = counts
        
        console.log('今日新增数量:', todayCount)
        console.log('全部收藏数量:', this.stats.totalItems)
        console.log('趋势数据 - 标签:', labels)
        console.log('趋势数据 - 数量:', counts)
        this.$nextTick(() => this.updateTrendChart())

        // 计算TopN占比
        const topData = this.computeTopNPie(allRows)
        this.updatePieChart(topData)
      } catch (error) {
        console.log('加载统计数据失败:', error)
      }
    },

    buildFolderNameMap(tree, map = {}) {
      tree.forEach(node => {
        map[node.folderId] = node.name
        if (node.children && node.children.length) {
          this.buildFolderNameMap(node.children, map)
        }
      })
      return map
    },

    computeLastNDaysTrend(items, n = 7) {
      const days = []
      const labels = []
      const today = new Date()
      
      // 生成最近n天的日期数组和显示标签 - 修复时区问题
      for (let i = n - 1; i >= 0; i--) {
        const d = new Date(today)
        d.setDate(today.getDate() - i)
        
        // 使用本地时区的日期格式
        const year = d.getFullYear()
        const month = String(d.getMonth() + 1).padStart(2, '0')
        const day = String(d.getDate()).padStart(2, '0')
        const ds = `${year}-${month}-${day}`
        days.push(ds)
        
        // 生成友好的日期标签
        const monthNum = d.getMonth() + 1
        const dateNum = d.getDate()
        labels.push(`${monthNum}/${dateNum}`)
      }
      
      console.log('计算趋势的日期范围:', days)
      console.log('传入的数据条数:', items.length)
      
      // 初始化计数器，所有日期默认为0
      const counter = Object.create(null)
      days.forEach(d => (counter[d] = 0))
      
      // 统计每天的新增数量
      items.forEach(it => {
        if (!it.createTime) {
          console.log('跳过无创建时间的项目:', it)
          return
        }
        
        // 处理不同的时间格式
        let ds
        if (typeof it.createTime === 'string') {
          // 如果是字符串，尝试多种格式
          if (it.createTime.includes('T')) {
            ds = it.createTime.split('T')[0]
          } else if (it.createTime.includes(' ')) {
            ds = it.createTime.split(' ')[0]
          } else {
            ds = it.createTime.slice(0, 10)
          }
        } else if (it.createTime instanceof Date) {
          ds = it.createTime.toISOString().slice(0, 10)
        } else {
          console.log('未知的时间格式:', it.createTime, typeof it.createTime)
          return
        }
        
        if (counter[ds] != null) {
          counter[ds]++
          console.log(`项目 ${it.title} 创建于 ${ds}, 计数: ${counter[ds]}`)
        }
      })
      
      // 始终返回完整的7天数据，没有数据的天数显示为0
      const counts = days.map(d => counter[d] || 0)
      const result = { labels: labels, counts: counts }
      
      console.log('最终趋势数据:', result)
      console.log('有数据的天数:', days.filter(d => counter[d] > 0))
      
      return result
    },

    computeTopNPie(items) {
      const countMap = {}
      items.forEach(it => {
        const fid = it.folderId || 0
        countMap[fid] = (countMap[fid] || 0) + 1
      })
      const data = Object.keys(countMap).map(fid => ({
        name: this.folderNameMap[fid] || (fid === '0' ? '未分组' : `分组${fid}`),
        value: countMap[fid]
      }))
      data.sort((a, b) => b.value - a.value)
      const top = data.slice(0, this.topN)
      const rest = data.slice(this.topN)
      const restSum = rest.reduce((s, x) => s + x.value, 0)
      if (restSum > 0) top.push({ name: '其他', value: restSum })
      return top
    }
  }
}
</script>

<style scoped lang="scss">
.bookmark-welcome {
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  
  .welcome-header {
    padding: 80px 0;
    color: white;
    
    .welcome-content {
      max-width: 1200px;
      margin: 0 auto;
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0 20px;
      
      .welcome-text {
        flex: 1;
        
        .welcome-title {
          font-size: 3.5rem;
          font-weight: bold;
          margin-bottom: 20px;
          
          i {
            color: #ffd700;
            margin-right: 15px;
          }
        }
        
        .welcome-subtitle {
          font-size: 1.3rem;
          margin-bottom: 40px;
          opacity: 0.9;
        }
        
        .welcome-actions {
          .el-button {
            margin-right: 20px;
            padding: 15px 30px;
            font-size: 16px;
          }
        }
      }
      
      .welcome-image {
        flex: 0 0 300px;
        text-align: center;
        
        .welcome-icon {
          font-size: 200px;
          color: rgba(255, 255, 255, 0.3);
        }
      }
    }
  }
  
  .features-section, .stats-section, .quick-actions, .tips-section {
    padding: 60px 0;
    background: white;
    
    .container {
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 20px;
    }
    
    .section-title {
      text-align: center;
      font-size: 2.5rem;
      margin-bottom: 50px;
      color: #333;
    }
  }
  
  .features-section {
    background: #f8f9fa;
    
    .feature-card {
      text-align: center;
      padding: 40px 20px;
      background: white;
      border-radius: 10px;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      transition: transform 0.3s ease;
      height: 100%;
      
      &:hover {
        transform: translateY(-5px);
      }
      
      .feature-icon {
        margin-bottom: 20px;
        
        i {
          font-size: 3rem;
          color: #667eea;
        }
      }
      
      h3 {
        font-size: 1.5rem;
        margin-bottom: 15px;
        color: #333;
      }
      
      p {
        color: #666;
        line-height: 1.6;
      }
    }
  }
  
  .stats-section {
    background: #667eea;
    color: white;
    
    .section-title {
      color: white;
    }
    
    .stat-card {
      text-align: center;
      padding: 30px;
      background: rgba(255, 255, 255, 0.1);
      border-radius: 10px;
      backdrop-filter: blur(10px);
      
      .stat-number {
        font-size: 3rem;
        font-weight: bold;
        margin-bottom: 10px;
      }
      
      .stat-label {
        font-size: 1.1rem;
        opacity: 0.9;
      }
    }

    .chart-panel {
      margin-top: 24px;
      background: rgba(255, 255, 255, 0.12);
      border-radius: 10px;
      padding: 12px;
    }
    .chart-container {
      width: 100%;
      height: 320px;
    }
    .chart-title {
      color: #fff;
      font-size: 16px;
      margin: 4px 8px 12px;
    }
  }
  
  .quick-actions {
    .action-card {
      cursor: pointer;
      transition: transform 0.3s ease;
      height: 100%;
      
      &:hover {
        transform: translateY(-5px);
      }
      
      .action-content {
        text-align: center;
        padding: 20px;
        
        .action-icon {
          font-size: 3rem;
          color: #667eea;
          margin-bottom: 20px;
        }
        
        h3 {
          font-size: 1.3rem;
          margin-bottom: 15px;
          color: #333;
        }
        
        p {
          color: #666;
          line-height: 1.6;
        }
      }
    }
  }
  
  .tips-section {
    background: #f8f9fa;
    
    .tip-item {
      display: flex;
      align-items: flex-start;
      padding: 20px;
      background: white;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      margin-bottom: 20px;
      
      .tip-icon {
        font-size: 2rem;
        color: #667eea;
        margin-right: 20px;
        margin-top: 5px;
      }
      
      .tip-content {
        flex: 1;
        
        h4 {
          font-size: 1.2rem;
          margin-bottom: 10px;
          color: #333;
        }
        
        p {
          color: #666;
          line-height: 1.6;
          margin: 0;
        }
      }
    }
  }
}

// 响应式设计
@media (max-width: 768px) {
  .bookmark-welcome {
    .welcome-header {
      padding: 40px 0;
      
      .welcome-content {
        flex-direction: column;
        text-align: center;
        
        .welcome-text {
          .welcome-title {
            font-size: 2.5rem;
          }
          
          .welcome-subtitle {
            font-size: 1.1rem;
          }
        }
        
        .welcome-image {
          margin-top: 30px;
          
          .welcome-icon {
            font-size: 120px;
          }
        }
      }
    }
    
    .section-title {
      font-size: 2rem !important;
    }
    
    .features-section, .stats-section, .quick-actions, .tips-section {
      padding: 40px 0;
    }
    
    .stats-section .chart-container {
      height: 260px;
    }
  }
}
</style>