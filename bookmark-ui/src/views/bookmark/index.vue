<template>
  <div class="app-container">
    <el-row :gutter="24">
      <!-- 左侧文件夹面板 -->
      <el-col :span="7" :xs="24">
        <div class="folder-panel">
          <!-- 文件夹操作区域 -->
          <div class="folder-header">
            <h3 class="panel-title">
              <i class="el-icon-folder"></i>
              文件夹
            </h3>
            <div class="folder-actions">
              <el-button
                type="danger"
                size="small"
                icon="el-icon-delete"
                @click="handleBatchDeleteFolders"
                :disabled="selectedFolderIds.length === 0"
                class="batch-delete-btn"
              >批量删除</el-button>
              <el-button
                type="primary"
                size="small"
                icon="el-icon-plus"
                @click="handleAddFolder"
                class="add-folder-btn"
              >新建</el-button>
            </div>
          </div>
          
          <!-- 搜索框 -->
          <div class="search-container">
            <el-input
              v-model="folderName"
              placeholder="搜索文件夹..."
              clearable
              size="small"
              prefix-icon="el-icon-search"
              class="folder-search"
            />
          </div>
          
          <!-- 文件夹树 -->
          <div class="folder-tree-container">
            <el-tree
              :data="folderOptions"
              :props="defaultProps"
              :expand-on-click-node="false"
              :filter-node-method="filterNode"
              draggable
              :allow-drag="allowDrag"
              :allow-drop="allowDrop"
              @node-drop="handleDrop"
              ref="tree"
              default-expand-all
              @node-click="handleNodeClick"
              @check-change="handleFolderCheckChange"
              show-checkbox
              node-key="folderId"
              class="folder-tree"
            >
              <span class="custom-tree-node" slot-scope="{ node, data }">
                <span class="node-label">
                  <i class="el-icon-folder-opened" v-if="data.children && data.children.length > 0"></i>
                  <i class="el-icon-folder" v-else></i>
                  {{ node.label }}
                </span>
                <span class="node-actions">
                  <el-tooltip content="添加子文件夹" placement="top">
                    <el-button
                      type="text"
                      size="mini"
                      icon="el-icon-plus"
                      @click.stop="() => append(data)"
                      class="action-btn"
                    ></el-button>
                  </el-tooltip>
                  <el-tooltip content="编辑文件夹" placement="top">
                    <el-button
                      type="text"
                      size="mini"
                      icon="el-icon-edit"
                      @click.stop="() => editFolder(data)"
                      class="action-btn"
                    ></el-button>
                  </el-tooltip>
                  <el-tooltip content="删除文件夹" placement="top">
                    <el-button
                      type="text"
                      size="mini"
                      icon="el-icon-delete"
                      @click.stop="() => remove(node, data)"
                      class="action-btn"
                    ></el-button>
                  </el-tooltip>
                </span>
              </span>
            </el-tree>
          </div>
        </div>
      </el-col>

      <!-- 右侧书签列表 -->
      <el-col :span="17" :xs="24">
        <div class="bookmark-panel">
          <!-- 顶部操作栏 -->
          <div class="bookmark-header">
            <div class="header-left">
              <h3 class="panel-title">
                <i class="el-icon-collection"></i>
                书签列表
                <span class="item-count" v-if="total > 0">({{ total }})</span>
              </h3>
            </div>
            <div class="header-right">
              <el-input
                v-model="queryParams.title"
                placeholder="搜索书签..."
                clearable
                size="small"
                prefix-icon="el-icon-search"
                @keyup.enter.native="handleQuery"
                class="bookmark-search"
              />
              <el-button
                type="success"
                size="small"
                icon="el-icon-download"
                @click="handleExport"
                class="export-btn"
              >导出</el-button>
              <el-button
                type="warning"
                size="small"
                icon="el-icon-upload2"
                @click="handleImport"
                class="import-btn"
              >导入</el-button>
              <el-button
                type="danger"
                size="small"
                icon="el-icon-delete"
                @click="handleBatchDelete"
                :disabled="ids.length === 0"
                class="batch-delete-btn"
              >批量删除</el-button>
              <el-button
                type="primary"
                icon="el-icon-plus"
                size="small"
                @click="handleAdd"
                class="add-bookmark-btn"
              >添加书签</el-button>
            </div>
          </div>

          <!-- 书签列表 -->
          <div class="bookmark-list" v-loading="loading">
            <!-- 全选操作 -->
            <div class="select-all-container" v-if="itemList.length > 0">
              <el-checkbox 
                v-model="selectAll" 
                @change="handleSelectAll"
                class="select-all-checkbox"
              >全选</el-checkbox>
              <span class="selected-count" v-if="ids.length > 0">
                已选择 {{ ids.length }} 项
              </span>
            </div>
            
            <div 
              class="bookmark-item" 
              v-for="item in itemList" 
              :key="item.itemId"
              :class="{ 'item-selected': item.checked }"
            >
              <div class="item-content">
                <div class="item-header">
                  <el-checkbox 
                    v-model="item.checked" 
                    @change="handleItemSelect(item)"
                    class="item-checkbox"
                  ></el-checkbox>
                  <div class="item-main">
                    <h4 class="item-title" @click="openUrl(item)">
                      <i class="el-icon-link"></i>
                      {{ item.title }}
                    </h4>
                    <div class="item-url" @click="openUrl(item)">
                      {{ item.url }}
                    </div>
                  </div>
                  <div class="item-actions">
                    <el-tooltip content="编辑书签" placement="top">
                      <el-button
                        size="mini"
                        type="text"
                        icon="el-icon-edit"
                        @click="handleUpdate(item)"
                        class="action-btn"
                      ></el-button>
                    </el-tooltip>
                    <el-tooltip content="删除书签" placement="top">
                      <el-button
                        size="mini"
                        type="text"
                        icon="el-icon-delete"
                        @click="handleDelete(item)"
                        class="action-btn"
                      ></el-button>
                    </el-tooltip>
                    <el-tooltip content="打开链接" placement="top">
                      <el-button
                        size="mini"
                        type="text"
                        icon="el-icon-top-right"
                        @click="openUrl(item)"
                        class="action-btn"
                      ></el-button>
                    </el-tooltip>
                  </div>
                </div>
                
                <div class="item-body" v-if="item.remark">
                  <div class="item-remark">
                    <i class="el-icon-document"></i>
                    <span>{{ item.remark }}</span>
                  </div>
                </div>
                
                <div class="item-footer">
                  <span class="item-time">
                    <i class="el-icon-time"></i>
                    {{ parseTime(item.createTime) }}
                  </span>
                </div>
              </div>
            </div>

            <!-- 空状态 -->
            <div class="empty-state" v-if="itemList.length === 0 && !loading">
              <div class="empty-icon">
                <i class="el-icon-collection-tag"></i>
              </div>
              <p class="empty-text">暂无书签</p>
              <p class="empty-desc">点击"添加书签"开始收藏您喜欢的网站</p>
            </div>
          </div>

          <!-- 分页 -->
          <div class="pagination-container" v-if="total > 0">
            <el-pagination
              @current-change="changePage"
              :current-page="queryParams.pageNum"
              :page-size="queryParams.pageSize"
              :total="total"
              layout="prev, pager, next, total"
              background
              small
            />
          </div>
        </div>
      </el-col>
    </el-row>

    <!-- 书签编辑对话框 -->
    <el-dialog 
      :title="title" 
      :visible.sync="open" 
      width="640px" 
      append-to-body
      class="bookmark-dialog"
    >
      <el-form ref="form" :model="form" :rules="rules" label-width="90px">
        <el-form-item label="标题" prop="title">
          <el-input 
            v-model="form.title" 
            placeholder="请输入书签标题"
            maxlength="200"
            show-word-limit
          />
        </el-form-item>
        <el-form-item label="网址" prop="url">
          <el-input 
            v-model="form.url" 
            placeholder="请输入网址（如：https://www.example.com）"
            maxlength="500"
            show-word-limit
            @blur="handleUrlBlur"
            @change="handleUrlChange"
          >
            <template slot="prepend">
              <el-button @click="validateUrl" size="small" type="primary">验证</el-button>
            </template>
          </el-input>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input 
            v-model="form.remark" 
            type="textarea" 
            placeholder="请输入备注信息（可选）"
            :rows="3"
            maxlength="500"
            show-word-limit
          />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="cancel" size="small">取 消</el-button>
        <el-button type="primary" @click="submitForm" size="small">确 定</el-button>
      </div>
    </el-dialog>

    <!-- 文件夹编辑对话框 -->
    <el-dialog 
      :title="folderTitle" 
      :visible.sync="folderOpen" 
      width="560px" 
      append-to-body
      class="folder-dialog"
    >
      <el-form ref="folderForm" :model="folderForm" :rules="folderRules" label-width="90px">
        <el-form-item label="文件夹名" prop="name">
          <el-input 
            v-model="folderForm.name" 
            placeholder="请输入文件夹名称"
            maxlength="50"
            show-word-limit
          />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="cancelFolder" size="small">取 消</el-button>
        <el-button type="primary" @click="submitFolderForm" size="small">确 定</el-button>
      </div>
    </el-dialog>

    <!-- 导入对话框 -->
    <el-dialog 
      title="导入书签" 
      :visible.sync="importOpen" 
      width="560px" 
      append-to-body
      class="import-dialog"
    >
      <div class="import-content">
        <div class="import-tips">
          <h4>导入说明：</h4>
          <ul>
            <li>支持.xlsx格式的Excel文件</li>
            <li>标题和网址为必填项</li>
            <li>文件夹名称如果不存在会自动创建</li>
            <li>建议先下载模板，按模板格式填写数据</li>
          </ul>
        </div>
        
        <div class="import-actions">
          <el-button 
            type="primary" 
            size="small" 
            icon="el-icon-download"
            @click="downloadTemplate"
          >下载模板</el-button>
        </div>
        
        <div class="upload-area">
          <el-upload
            ref="upload"
            :limit="1"
            accept=".xlsx"
            :headers="upload.headers"
            :action="upload.url"
            :disabled="upload.isUploading"
            :on-progress="handleFileUploadProgress"
            :on-success="handleFileSuccess"
            :auto-upload="false"
            drag
          >
            <i class="el-icon-upload"></i>
            <div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
            <div class="el-upload__tip" slot="tip">只能上传xlsx文件，且不超过10MB</div>
          </el-upload>
        </div>
      </div>
      <div slot="footer" class="dialog-footer">
        <el-button @click="cancelImport" size="small">取 消</el-button>
        <el-button 
          type="primary" 
          @click="submitImport" 
          size="small"
          :loading="upload.isUploading"
        >开始导入</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listFolder, treeFolder, getFolder, delFolder, delFolders, addFolder, updateFolder } from "@/api/bookmark/folder";
import { listItem, getItem, delItem, delItems, addItem, updateItem, getItemsByFolder, exportExcel, importExcel, downloadTemplate, fetchTitle } from "@/api/bookmark/item";
import { getToken } from "@/utils/auth";

export default {
  name: "Bookmark",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 选中的文件夹ID数组
      selectedFolderIds: [],
      // 全选状态
      selectAll: false,
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 收藏项表格数据
      itemList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 文件夹弹出层标题
      folderTitle: "",
      // 是否显示文件夹弹出层
      folderOpen: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 8,
        title: null,
        url: null,
        folderId: null
      },
      // 表单参数
      form: {},
      folderForm: {},
      // 表单校验
      rules: {
        title: [
          { required: true, message: "标题不能为空", trigger: "blur" },
          { min: 1, max: 200, message: "标题长度在 1 到 200 个字符", trigger: "blur" }
        ],
        url: [
          { required: true, message: "网址不能为空", trigger: "blur" },
          { min: 1, max: 500, message: "网址长度在 1 到 500 个字符", trigger: "blur" },
          { pattern: /^https?:\/\/.+/, message: "请输入有效的网址（以http://或https://开头）", trigger: "blur" }
        ]
      },
      folderRules: {
        name: [
          { required: true, message: "文件夹名称不能为空", trigger: "blur" }
        ]
      },
      folderName: '',
      folderOptions: [],
      defaultProps: {
        children: 'children',
        label: 'name'
      },
      // 导入相关
      importOpen: false,
      upload: {
        url: process.env.VUE_APP_BASE_API + '/bookmark/item/import',
        headers: { Authorization: 'Bearer ' + getToken() },
        isUploading: false,
        response: null
      },
      // URL输入防抖定时器
      urlChangeTimer: null
    };
  },
  created() {
    this.getList();
    this.getFolderTree();
  },
  methods: {
    /** 全选操作 */
    handleSelectAll(val) {
      this.itemList.forEach(item => {
        item.checked = val;
      });
      this.updateSelectedIds();
    },
    
    /** 更新选中的ID数组 */
    updateSelectedIds() {
      this.ids = this.itemList.filter(item => item.checked).map(item => item.itemId);
      this.single = this.ids.length !== 1;
      this.multiple = !this.ids.length;
    },

    handleItemSelect(item) {
      this.updateSelectedIds();
      // 检查是否全选
      this.selectAll = this.itemList.length > 0 && this.itemList.every(item => item.checked);
    },

    /** 文件夹选择变化 */
    handleFolderCheckChange(data, checked, indeterminate) {
      // 获取所有选中的文件夹ID
      const checkedNodes = this.$refs.tree.getCheckedNodes();
      this.selectedFolderIds = checkedNodes.map(node => node.folderId);
    },

    /** 查询收藏项列表 */
    getList() {
      this.loading = true;
      listItem(this.queryParams).then(response => {
        this.itemList = response.rows;
        this.total = response.total;
        // 重置选中状态
        this.itemList.forEach(item => {
          item.checked = false;
        });
        this.ids = [];
        this.selectAll = false;
        this.loading = false;
      });
    },
    /** 获取文件夹树 */
    getFolderTree() {
      treeFolder().then(response => {
        this.folderOptions = this.handleTree(response.data, "folderId", "parentId");
      });
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.itemId);
      this.single = selection.length != 1;
      this.multiple = !selection.length;
    },
    /** 新增按钮操作 */
    handleAdd() {
      if (!this.queryParams.folderId) {
        this.$modal.msgWarning("请先在左侧选择一个文件夹");
        return;
      }
      this.reset();
      this.open = true;
      this.title = "添加书签";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const itemId = row.itemId || this.ids;
      getItem(itemId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改书签";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.itemId != null) {
            updateItem(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addItem(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const itemIds = row.itemId || this.ids;
      this.$modal.confirm('是否确认删除书签编号为"' + itemIds + '"的数据项？').then(function() {
        return delItem(itemIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    
    /** 批量删除书签 */
    handleBatchDelete() {
      if (this.ids.length === 0) {
        this.$modal.msgWarning("请选择要删除的书签");
        return;
      }
      
      this.$modal.confirm(`是否确认删除选中的 ${this.ids.length} 个书签？`).then(() => {
        return delItems(this.ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("批量删除成功");
      }).catch(() => {});
    },
    
    /** 批量删除文件夹 */
    handleBatchDeleteFolders() {
      if (this.selectedFolderIds.length === 0) {
        this.$modal.msgWarning("请选择要删除的文件夹");
        return;
      }
      
      this.$modal.confirm(`是否确认删除选中的 ${this.selectedFolderIds.length} 个文件夹？删除文件夹将同时删除其下的所有子文件夹和书签！`).then(() => {
        return delFolders(this.selectedFolderIds);
      }).then(() => {
        this.getFolderTree();
        this.selectedFolderIds = [];
        this.$refs.tree.setCheckedKeys([]);
        this.$modal.msgSuccess("批量删除成功");
      }).catch(() => {});
    },
    
    /** 导出Excel */
    handleExport() {
      // 确保最新勾选同步
      this.updateSelectedIds();
      // 若有勾选，前端直接导出选中项
      if (this.ids && this.ids.length > 0) {
        this.$modal.confirm(`是否确认导出所选 ${this.ids.length} 个书签？`).then(() => {
          this.exportSelectedClient();
        }).catch(() => {});
        return;
      }
      const payload = { ...this.queryParams };
      if (this.selectedFolderIds && this.selectedFolderIds.length > 0) {
        payload.folderIds = this.selectedFolderIds;
      }
      const tip = payload.folderIds ? `是否确认导出所选 ${payload.folderIds.length} 个文件夹下的书签？` : '是否确认导出当前条件下的书签数据？';
      this.$modal.confirm(tip).then(() => {
        this.exportLoading = true;
        return exportExcel(payload);
      }).then(response => {
        this.download(response);
        this.exportLoading = false;
      }).catch(() => {
        this.exportLoading = false;
      });
    },
    // 前端导出已勾选项（CSV）
    exportSelectedClient() {
      const selected = this.itemList.filter(i => this.ids.includes(i.itemId));
      const headers = ['标题','网址','备注','创建时间'];
      const makeCell = v => (v == null ? '' : String(v)).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
      const tableRows = selected.map(i => `
        <tr>
          <td>${makeCell(i.title)}</td>
          <td>${makeCell(i.url)}</td>
          <td>${makeCell(i.remark)}</td>
          <td>${makeCell(i.createTime)}</td>
        </tr>`).join('');
      const headerRow = `<tr>${headers.map(h => `<th>${h}</th>`).join('')}</tr>`;
      const worksheet = `
        <html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40">
        <head>
          <meta charset="UTF-8" />
          <meta http-equiv="content-type" content="application/vnd.ms-excel; charset=UTF-8" />
          <!--[if gte mso 9]>
          <xml>
            <x:ExcelWorkbook>
              <x:ExcelWorksheets>
                <x:ExcelWorksheet>
                  <x:Name>书签</x:Name>
                  <x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions>
                </x:ExcelWorksheet>
              </x:ExcelWorksheets>
            </x:ExcelWorkbook>
          </xml>
          <![endif]-->
        </head>
        <body>
          <table border="1">${headerRow}${tableRows}</table>
        </body>
        </html>`;
      const blob = new Blob([worksheet], { type: 'application/vnd.ms-excel;charset=utf-8;' });
      const fileName = '选中书签_' + new Date().getTime() + '.xls';
      const link = document.createElement('a');
      link.download = fileName;
      link.style.display = 'none';
      link.href = URL.createObjectURL(blob);
      document.body.appendChild(link);
      link.click();
      URL.revokeObjectURL(link.href);
      document.body.removeChild(link);
    },
    
    /** 下载文件 */
    download(response) {
      // 检查响应类型
      if (response.type && response.type.includes('application/json')) {
        // 如果是JSON响应，说明有错误
        const reader = new FileReader();
        reader.onload = () => {
          try {
            const result = JSON.parse(reader.result);
            this.$modal.msgError(result.msg || '导出失败');
          } catch (e) {
            this.$modal.msgError('导出失败');
          }
        };
        reader.readAsText(response);
        return;
      }
      
      // 正常下载Excel文件
      const blob = new Blob([response], { 
        type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' 
      });
      const fileName = '书签数据_' + new Date().getTime() + '.xlsx';
      
      if ('download' in document.createElement('a')) {
        const link = document.createElement('a');
        link.download = fileName;
        link.style.display = 'none';
        link.href = URL.createObjectURL(blob);
        document.body.appendChild(link);
        link.click();
        URL.revokeObjectURL(link.href);
        document.body.removeChild(link);
      } else {
        navigator.msSaveBlob(blob, fileName);
      }
    },
    
    /** 在新窗口打开URL */
    openUrl(row) {
      window.open(row.url, '_blank');
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 取消文件夹按钮
    cancelFolder() {
      this.folderOpen = false;
      this.resetFolder();
    },
    // 表单重置
    reset() {
      this.form = {
        itemId: null,
        folderId: this.queryParams.folderId,
        title: null,
        url: null,
        remark: null
      };
      this.resetForm("form");
    },
    // 文件夹表单重置
    resetFolder() {
      this.folderForm = {
        folderId: null,
        name: null,
        parentId: 0
      };
      this.resetForm("folderForm");
    },
    /** 树节点过滤 */
    filterNode(value, data) {
      if (!value) return true;
      return data.name.indexOf(value) !== -1;
    },
    /** 树节点单击事件 */
    handleNodeClick(data) {
      this.queryParams.folderId = data.folderId;
      this.queryParams.pageNum = 1; // 重置页码
      this.getList();
    },
    /** 添加文件夹 */
    append(data) {
      this.resetFolder();
      this.folderForm.parentId = data.folderId;
      this.folderOpen = true;
      this.folderTitle = "添加子文件夹";
    },
    /** 编辑文件夹 */
    editFolder(data) {
      this.resetFolder();
      this.folderForm.folderId = data.folderId;
      this.folderForm.name = data.name;
      this.folderForm.parentId = data.parentId;
      this.folderOpen = true;
      this.folderTitle = "修改文件夹";
    },
    /** 新增根文件夹 */
    handleAddFolder() {
      this.resetFolder();
      this.folderOpen = true;
      this.folderTitle = "添加根文件夹";
    },
    /** 提交文件夹表单 */
    submitFolderForm() {
      this.$refs["folderForm"].validate(valid => {
        if (valid) {
          if (this.folderForm.folderId != null) {
            updateFolder(this.folderForm).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.folderOpen = false;
              this.getFolderTree();
            });
          } else {
            addFolder(this.folderForm).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.folderOpen = false;
              this.getFolderTree();
            });
          }
        }
      });
    },
    /** 删除文件夹 */
    remove(node, data) {
      this.$modal.confirm('确定删除该文件夹吗？删除文件夹将同时删除其下的所有子文件夹和书签！').then(() => {
        return delFolder(data.folderId);
      }).then(() => {
        this.getFolderTree();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 拖拽完成事件 */
    handleDrop(draggingNode, dropNode, dropType) {
      const draggedData = draggingNode.data;
      const dropData = dropNode.data;

      // 构造要更新的数据
      let updateData = {
        folderId: draggedData.folderId,
        parentId: draggedData.parentId
      };

      // 根据放置类型设置新的父节点
      if (dropType === "inner") {
        // 放入节点内部，成为其子节点
        updateData.parentId = dropData.folderId;
      } else {
        // 放在节点前后，成为其兄弟节点
        updateData.parentId = dropData.parentId;
      }

      // 更新父节点信息
      updateFolder(updateData).then(response => {
        this.$modal.msgSuccess("排序更新成功");
        this.getFolderTree();
      }).catch(() => {
        this.$modal.msgError("排序更新失败");
        this.getFolderTree(); // 重新加载以恢复原状
      });
    },
    /** 判断节点是否可以被拖拽 */
    allowDrag(draggingNode) {
      // 所有节点都可以被拖拽
      return true;
    },
    /** 判断节点是否可以被放置 */
    allowDrop(draggingNode, dropNode, type) {
      // 所有节点都可以放置在其他节点的前后或内部
      return true;
    },
    /** 验证URL有效性 */
    validateUrl() {
      if (!this.form.url) {
        this.$modal.msgWarning("请先输入网址");
        return;
      }

      // 简单的URL格式验证
      const urlPattern = /^https?:\/\/.+/;
      if (!urlPattern.test(this.form.url)) {
        this.$modal.msgError("请输入有效的网址（以http://或https://开头）");
        return;
      }

      // 如果标题为空，尝试自动获取
      if (!this.form.title) {
        this.autoFillTitle();
      } else {
        this.$modal.msgSuccess("网址格式验证通过");
      }
    },
    /** 处理URL输入框失去焦点事件 */
    handleUrlBlur() {
      if (this.form.url && !this.form.title) {
        this.autoFillTitle();
      }
    },

    /** 处理URL输入框内容变化事件 */
    handleUrlChange(value) {
      // 防抖处理，避免频繁调用
      if (this.urlChangeTimer) {
        clearTimeout(this.urlChangeTimer);
      }
      
      this.urlChangeTimer = setTimeout(() => {
        if (value && !this.form.title && this.isValidUrl(value)) {
          this.autoFillTitle();
        }
      }, 1000); // 1秒后自动获取标题
    },

    /** 验证URL格式 */
    isValidUrl(string) {
      try {
        new URL(string);
        return true;
      } catch (_) {
        return false;
      }
    },

    /** 自动填充标题 */
    async autoFillTitle() {
      if (!this.form.url) {
        return;
      }

      // 如果已经有标题了，就不自动获取
      if (this.form.title && this.form.title.trim()) {
        return;
      }

      try {
        // 显示加载状态
        const loading = this.$loading({
          target: this.$refs.form.$el,
          text: '正在获取网页标题...'
        });

        try {
          // 调用后端API获取网页标题
          const response = await fetchTitle(this.form.url);
          if (response.code === 200 && response.data) {
            this.form.title = response.data;
            this.$modal.msgSuccess("标题获取成功！");
          } else {
            throw new Error(response.msg || "无法获取网页标题");
          }
        } catch (apiError) {
          console.error('API获取标题失败:', apiError);
          // 如果API获取失败，使用域名作为备选方案
          const url = new URL(this.form.url);
          let title = url.hostname;

          // 移除 www. 前缀
          if (title.startsWith('www.')) {
            title = title.substring(4);
          }

          // 首字母大写
          title = title.charAt(0).toUpperCase() + title.slice(1);

          this.form.title = title;
          this.$modal.msgWarning("无法获取网页标题，已使用域名作为标题");
        } finally {
          loading.close();
        }
      } catch (error) {
        console.error('自动填充标题失败:', error);
        // 静默失败，不显示错误提示，避免打扰用户
      }
    },
    changePage(page) {
      this.queryParams.pageNum = page;
      this.getList();
    },
    // 导入相关方法
    handleImport() {
      this.importOpen = true;
      this.$nextTick(() => {
        this.$refs.upload.clearFiles(); // 清空上传列表
      });
    },
    downloadTemplate() {
      downloadTemplate().then(response => {
        this.download(response);
      }).catch(error => {
        this.$modal.msgError('下载模板失败：' + (error.message || '未知错误'));
      });
    },
    handleFileUploadProgress(event, file, fileList) {
      this.upload.isUploading = true;
    },
    handleFileSuccess(response, file, fileList) {
      this.upload.isUploading = false;
      this.upload.response = response;
      if (response.code === 200) {
        this.$modal.msgSuccess(response.msg || "导入成功！");
        this.importOpen = false;
        this.getList();
      } else {
        this.$modal.msgError(response.msg || "导入失败！");
      }
    },
    cancelImport() {
      this.importOpen = false;
      this.$refs.upload.clearFiles();
    },
    submitImport() {
      this.$refs.upload.submit();
    }
  },
  watch: {
    folderName(val) {
      this.$refs.tree.filter(val);
    }
  }
};
</script>

<style scoped>
.app-container {
  padding: 24px;
  background: #f5f7fa;
  min-height: calc(100vh - 90px);
}

/* 左侧文件夹面板 */
.folder-panel {
  background: #fff;
  border-radius: 10px;
  box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
  overflow: hidden;
  height: calc(100vh - 130px);
  display: flex;
  flex-direction: column;
}

.folder-header {
  padding: 18px 22px;
  border-bottom: 1px solid #ebeef5;
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: #409eff;
  color: white;
}

.panel-title {
  margin: 0;
  font-size: 18px;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 8px;
}

.folder-actions {
  display: flex;
  gap: 10px;
}

/* 统一按钮样式 */
.add-folder-btn,
.add-bookmark-btn,
.batch-delete-btn,
.export-btn,
.import-btn {
  height: 34px;
  padding: 0 14px;
  font-size: 13px;
  font-weight: 500;
  border-radius: 8px;
  border: none;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 6px;
}

.add-folder-btn { background: rgba(255,255,255,0.22); border: 1px solid rgba(255,255,255,0.32); color: #fff; }
.add-folder-btn:hover { background: rgba(255,255,255,0.3); transform: translateY(-1px); }
.add-bookmark-btn { background: rgba(255,255,255,0.22); border: 1px solid rgba(255,255,255,0.32); color: #fff; }
.add-bookmark-btn:hover { background: rgba(255,255,255,0.3); transform: translateY(-1px); }
.export-btn { background: rgba(103,194,58,0.22); border: 1px solid rgba(103,194,58,0.32); color: #fff; }
.export-btn:hover { background: rgba(103,194,58,0.3); transform: translateY(-1px); }
.import-btn { background: rgba(230,162,60,0.22); border: 1px solid rgba(230,162,60,0.32); color: #fff; }
.import-btn:hover { background: rgba(230,162,60,0.3); transform: translateY(-1px); }
.batch-delete-btn { background: rgba(245,108,108,0.22); border: 1px solid rgba(245,108,108,0.32); color: #fff; }
.batch-delete-btn:hover { background: rgba(245,108,108,0.3); transform: translateY(-1px); }
.batch-delete-btn:disabled { background: rgba(255,255,255,0.1); border-color: rgba(255,255,255,0.2); color: rgba(255,255,255,0.6); transform: none; }

.search-container { padding: 14px 20px; border-bottom: 1px solid #ebeef5; }
.folder-search { width: 100%; }
.folder-search /deep/ .el-input__inner { height: 34px; line-height: 34px; border-radius: 8px; }
.folder-search /deep/ .el-input__inner:focus { border-color: #409eff; box-shadow: 0 0 0 2px rgba(64,158,255,0.18); }

.folder-tree-container { flex: 1; overflow-y: auto; padding: 10px 0; }
.folder-tree { background: transparent; }
.folder-tree /deep/ .el-tree-node__content { height: 44px; border-radius: 6px; margin: 2px 8px; padding: 0 8px; }
.folder-tree /deep/ .el-tree-node__content:hover { background: #f0f9ff; }
.folder-tree /deep/ .el-tree-node.is-current > .el-tree-node__content { background: #409eff; color: white; }

.custom-tree-node { display: flex; align-items: center; justify-content: space-between; font-size: 14px; }
.node-label { display: flex; align-items: center; gap: 8px; flex: 1; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.node-label i { font-size: 15px; color: #409eff; }
.node-actions { display: flex; gap: 4px; opacity: 0; transition: all 0.2s ease; }
.custom-tree-node:hover .node-actions { opacity: 1; }
.action-btn { width: 30px; height: 30px; font-size: 15px !important; border-radius: 6px; }
.action-btn:hover { color: #409eff !important; background: rgba(64,158,255,0.1) !important; transform: scale(1.05); }

/* 右侧书签面板 */
.bookmark-panel { background: #fff; border-radius: 10px; box-shadow: 0 4px 18px rgba(0,0,0,0.08); overflow: hidden; height: calc(100vh - 130px); display: flex; flex-direction: column; }
.bookmark-header { padding: 18px 22px; border-bottom: 1px solid #ebeef5; display: flex; justify-content: space-between; align-items: center; background: #409eff; color: white; }
.header-left .panel-title { color: white; font-size: 18px; font-weight: 600; }
.item-count { font-size: 13px; opacity: 0.86; margin-left: 8px; }
.header-right { display: flex; align-items: center; gap: 12px; }
.bookmark-search { width: 260px; }
.bookmark-search /deep/ .el-input__inner { height: 34px; line-height: 34px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.3); background: rgba(255,255,255,0.12); color: #fff; }
.bookmark-search /deep/ .el-input__inner::placeholder { color: rgba(255,255,255,0.85); }
.bookmark-search /deep/ .el-input__inner:focus { background: rgba(255,255,255,0.22); border-color: rgba(255,255,255,0.5); }

/* 书签列表 */
.bookmark-list { flex: 1; overflow-y: auto; padding: 18px; }
.select-all-container { display: flex; align-items: center; justify-content: space-between; padding: 10px 0; margin-bottom: 14px; border-bottom: 1px solid #f0f0f0; }
.select-all-checkbox { font-weight: 500; }
.selected-count { font-size: 12px; color: #409eff; font-weight: 500; }

.bookmark-item { background: #fff; border: 1px solid #ebeef5; border-radius: 8px; margin-bottom: 14px; transition: all 0.2s ease; cursor: pointer; overflow: hidden; }
.bookmark-item:hover { transform: translateY(-1px); box-shadow: 0 4px 16px rgba(0,0,0,0.08); border-color: #409eff; }
.item-selected { border-color: #409eff; background: #f0f9ff; }
.item-content { padding: 18px; }
.item-header { display: flex; align-items: flex-start; gap: 12px; margin-bottom: 12px; }
.item-checkbox { margin-top: 2px; }
.item-main { flex: 1; min-width: 0; }
.item-title { font-size: 16px; font-weight: 600; color: #303133; margin: 0 0 6px 0; display: flex; align-items: center; gap: 8px; }
.item-title i { font-size: 14px; color: #409eff; }
.item-url { font-size: 12px; color: #909399; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.item-actions { display: flex; gap: 6px; opacity: 0; transition: all 0.2s ease; }
.bookmark-item:hover .item-actions { opacity: 1; }

.item-body { margin-bottom: 12px; }
.item-remark { display: flex; align-items: flex-start; gap: 6px; font-size: 12px; color: #606266; line-height: 1.5; background: #f8f9fa; padding: 8px 10px; border-radius: 6px; border-left: 3px solid #409eff; }
.item-remark i { color: #409eff; margin-top: 1px; }
.item-footer { display: flex; justify-content: flex-end; font-size: 12px; color: #909399; }
.item-time { display: flex; align-items: center; gap: 4px; }
.item-time i { font-size: 12px; }

/* 分页 */
.pagination-container { padding: 18px; border-top: 1px solid #ebeef5; display: flex; justify-content: center; }

/* 对话框样式 */
.bookmark-dialog /deep/ .el-dialog__header,
.folder-dialog /deep/ .el-dialog__header { background: #409eff; color: white; border-radius: 6px 6px 0 0; }
.bookmark-dialog /deep/ .el-dialog__title,
.folder-dialog /deep/ .el-dialog__title { color: white; }
.bookmark-dialog /deep/ .el-dialog__body,
.folder-dialog /deep/ .el-dialog__body { padding: 26px; }
.bookmark-dialog /deep/ .el-form-item__label,
.folder-dialog /deep/ .el-form-item__label { font-weight: 500; color: #303133; }
.bookmark-dialog /deep/ .el-input__inner,
.folder-dialog /deep/ .el-input__inner { height: 34px; line-height: 34px; border-radius: 6px; }
.bookmark-dialog /deep/ .el-textarea__inner,
.folder-dialog /deep/ .el-textarea__inner { border-radius: 6px; }

/* 响应式设计 */
@media screen and (max-width: 768px) {
  .app-container { padding: 12px; }
  .folder-panel, .bookmark-panel { height: auto; margin-bottom: 16px; }
  .bookmark-header { flex-direction: column; gap: 12px; align-items: stretch; }
  .header-right { flex-direction: column; gap: 8px; }
  .bookmark-search { width: 100%; }
  .bookmark-list { padding: 14px; }
  .item-header { flex-direction: column; gap: 8px; }
  .item-actions { opacity: 1; justify-content: flex-end; }
}

/* 滚动条美化 */
.folder-tree-container::-webkit-scrollbar,
.bookmark-list::-webkit-scrollbar { width: 6px; }
.folder-tree-container::-webkit-scrollbar-track,
.bookmark-list::-webkit-scrollbar-track { background: #f1f1f1; border-radius: 3px; }
.folder-tree-container::-webkit-scrollbar-thumb,
.bookmark-list::-webkit-scrollbar-thumb { background: #c1c1c1; border-radius: 3px; }
.folder-tree-container::-webkit-scrollbar-thumb:hover,
.bookmark-list::-webkit-scrollbar-thumb:hover { background: #a8a8a8; }
</style>

