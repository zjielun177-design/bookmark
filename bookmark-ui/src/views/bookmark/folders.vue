<template>
  <div class="app-container">
    <el-row :gutter="20">
      <el-col :span="8" :xs="24">
        <el-card>
          <div slot="header" class="clearfix">
            <span>分组管理</span>
            <div style="float:right">
              <el-button type="primary" size="mini" icon="el-icon-plus" @click="handleAddRoot">新增根分组</el-button>
              <el-button type="danger" size="mini" icon="el-icon-delete" :disabled="selectedFolderIds.length===0" @click="handleBatchDelete">批量删除</el-button>
            </div>
          </div>
          <el-input v-model="keyword" placeholder="搜索文件夹..." clearable size="small" prefix-icon="el-icon-search" style="margin-bottom: 10px" />
          <el-tree
            ref="tree"
            :data="folderOptions"
            node-key="folderId"
            show-checkbox
            :props="{ children: 'children', label: 'name' }"
            default-expand-all
            :filter-node-method="filterNode"
            @check-change="handleCheckChange"
          >
            <span class="custom-tree-node" slot-scope="{ node, data }">
              <span>
                <i class="el-icon-folder" style="color:#409eff;margin-right:6px"></i>{{ node.label }}
              </span>
              <span>
                <el-button type="text" size="mini" icon="el-icon-plus" @click.stop="addChild(data)"></el-button>
                <el-button type="text" size="mini" icon="el-icon-edit" @click.stop="edit(data)"></el-button>
                <el-button type="text" size="mini" icon="el-icon-delete" @click.stop="removeOne(data)"></el-button>
              </span>
            </span>
          </el-tree>
        </el-card>
      </el-col>
      <el-col :span="16" :xs="24">
        <el-card>
          <div slot="header" class="clearfix">
            <span>{{ dialogTitle }}</span>
          </div>
          <el-form ref="form" :model="form" :rules="rules" label-width="80px">
            <el-form-item label="名称" prop="name">
              <el-input v-model="form.name" placeholder="请输入分组名称" />
            </el-form-item>
            <el-form-item label="父分组">
              <el-select v-model="form.parentId" placeholder="选择父分组(可为空)" clearable filterable style="width:100%">
                <el-option :key="0" :label="'无'" :value="0" />
                <el-option v-for="f in flatFolders" :key="f.folderId" :label="f.name" :value="f.folderId" />
              </el-select>
            </el-form-item>
            <el-form-item>
              <el-button type="primary" @click="submit">保存</el-button>
              <el-button @click="reset">重置</el-button>
              <el-button type="text" @click="$router.push('/bookmark/index')">返回管理</el-button>
            </el-form-item>
          </el-form>
        </el-card>
      </el-col>
    </el-row>

    <el-dialog :visible.sync="confirmOpen" width="420px" title="删除确认">
      <div>确认删除选中的 {{ selectedFolderIds.length }} 个分组吗？该操作会删除其子分组。</div>
      <div slot="footer">
        <el-button @click="confirmOpen=false">取 消</el-button>
        <el-button type="danger" @click="confirmBatch">删 除</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { treeFolder, addFolder, updateFolder, delFolder, delFolders } from '@/api/bookmark/folder'

export default {
  name: 'BookmarkFolders',
  data() {
    return {
      keyword: '',
      folderOptions: [],
      flatFolders: [],
      selectedFolderIds: [],
      form: { folderId: null, name: '', parentId: 0 },
      rules: { name: [{ required: true, message: '名称不能为空', trigger: 'blur' }] },
      dialogTitle: '分组详情',
      confirmOpen: false
    }
  },
  created() {
    this.reload()
  },
  watch: {
    keyword(val) { this.$refs.tree && this.$refs.tree.filter(val) }
  },
  methods: {
    async reload() {
      const res = await treeFolder()
      this.folderOptions = res.data || []
      this.flatFolders = this.flatten(this.folderOptions)
    },
    flatten(tree, list = [], prefix = '') {
      for (const node of tree) {
        const label = prefix ? `${prefix} / ${node.name}` : node.name
        list.push({ folderId: node.folderId, name: label })
        if (node.children && node.children.length) {
          this.flatten(node.children, list, label)
        }
      }
      return list
    },
    filterNode(value, data) {
      if (!value) return true
      return data.name.indexOf(value) !== -1
    },
    handleCheckChange(data, checked) {
      const nodes = this.$refs.tree.getCheckedNodes()
      this.selectedFolderIds = nodes.map(n => n.folderId)
    },
    handleAddRoot() {
      this.reset()
      this.dialogTitle = '新增根分组'
    },
    addChild(data) {
      this.reset()
      this.form.parentId = data.folderId
      this.dialogTitle = '新增子分组'
    },
    edit(data) {
      this.form = { folderId: data.folderId, name: data.name, parentId: data.parentId || 0 }
      this.dialogTitle = '编辑分组'
    },
    removeOne(data) {
      this.$confirm('确认删除该分组吗？删除将同步删除其子分组。', '提示', { type: 'warning' })
        .then(() => delFolder(data.folderId))
        .then(() => { this.$message.success('删除成功'); this.reload() })
        .catch(() => {})
    },
    handleBatchDelete() {
      if (this.selectedFolderIds.length === 0) return
      this.confirmOpen = true
    },
    confirmBatch() {
      delFolders(this.selectedFolderIds).then(() => {
        this.$message.success('批量删除成功')
        this.confirmOpen = false
        this.selectedFolderIds = []
        this.reload()
      })
    },
    reset() {
      this.form = { folderId: null, name: '', parentId: 0 }
      this.$nextTick(() => this.$refs.form && this.$refs.form.resetFields())
    },
    submit() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        const req = this.form.folderId ? updateFolder(this.form) : addFolder(this.form)
        req.then(() => { this.$message.success('保存成功'); this.reload() })
      })
    }
  }
}
</script>

<style scoped>
.app-container { padding: 24px; }
.custom-tree-node { display: flex; align-items: center; justify-content: space-between; width:100%; font-size: 14px; }
/deep/ .el-card__header { padding: 16px 20px; font-size: 16px; }
/deep/ .el-card__body { padding: 20px; }
/deep/ .el-tree-node__content { height: 44px; }
/deep/ .el-input__inner { height: 36px; line-height: 36px; }
/deep/ .el-form-item__label { font-size: 14px; }
</style> 