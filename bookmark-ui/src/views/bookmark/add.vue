<template>
  <div class="app-container">
    <el-card>
      <div slot="header" class="clearfix">
        <span>快速添加收藏</span>
      </div>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="文件夹" prop="folderId">
          <el-select v-model="form.folderId" placeholder="请选择文件夹" filterable style="width: 100%">
            <el-option
              v-for="f in flatFolders"
              :key="f.folderId"
              :label="f.name"
              :value="f.folderId"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="标题" prop="title">
          <el-input v-model="form.title" placeholder="请输入书签标题" />
        </el-form-item>
        <el-form-item label="网址" prop="url">
          <el-input v-model="form.url" placeholder="请输入网址（http(s)://）" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input type="textarea" :rows="3" v-model="form.remark" placeholder="可选" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="submit">保存</el-button>
          <el-button @click="reset">重置</el-button>
          <el-button type="text" @click="$router.push('/bookmark/index')">返回管理</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script>
import { addItem } from '@/api/bookmark/item'
import { treeFolder } from '@/api/bookmark/folder'

export default {
  name: 'BookmarkAdd',
  data() {
    return {
      form: {
        folderId: null,
        title: '',
        url: '',
        remark: ''
      },
      rules: {
        folderId: [{ required: true, message: '请选择文件夹', trigger: 'change' }],
        title: [
          { required: true, message: '标题不能为空', trigger: 'blur' },
          { min: 1, max: 200, message: '标题长度在 1 到 200 个字符', trigger: 'blur' }
        ],
        url: [
          { required: true, message: '网址不能为空', trigger: 'blur' },
          { pattern: /^https?:\/\/.+/, message: '请输入有效的网址（以http://或https://开头）', trigger: 'blur' }
        ]
      },
      folderOptions: [],
      flatFolders: []
    }
  },
  created() {
    this.loadFolders()
  },
  methods: {
    async loadFolders() {
      const res = await treeFolder()
      this.folderOptions = res.data || []
      this.flatFolders = this.flatten(this.folderOptions)
    },
    flatten(tree, list = []) {
      for (const node of tree) {
        list.push({ folderId: node.folderId, name: node.name })
        if (node.children && node.children.length) {
          this.flatten(node.children, list)
        }
      }
      return list
    },
    reset() {
      this.$refs.form.resetFields()
    },
    submit() {
      this.$refs.form.validate(valid => {
        if (!valid) return
        addItem(this.form).then(() => {
          this.$message.success('添加成功')
          this.reset()
        })
      })
    }
  }
}
</script>

<style scoped>
.app-container { padding: 20px; }
</style> 