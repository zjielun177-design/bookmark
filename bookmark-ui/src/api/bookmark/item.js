import request from '@/utils/request'

// 查询收藏项列表
export function listItem(query) {
  return request({
    url: '/bookmark/item/list',
    method: 'get',
    params: query
  })
}

// 查询收藏项详细
export function getItem(itemId) {
  return request({
    url: '/bookmark/item/' + itemId,
    method: 'get'
  })
}

// 新增收藏项
export function addItem(data) {
  return request({
    url: '/bookmark/item',
    method: 'post',
    data: data
  })
}

// 获取网页标题
export function fetchTitle(url) {
  return request({
    url: '/bookmark/item/title/fetch',
    method: 'get',
    params: { url }
  })
}

// 修改收藏项
export function updateItem(data) {
  return request({
    url: '/bookmark/item',
    method: 'put',
    data: data
  })
}

// 删除收藏项
export function delItem(itemId) {
  return request({
    url: '/bookmark/item/' + itemId,
    method: 'delete'
  })
}

// 批量删除收藏项
export function delItems(itemIds) {
  return request({
    url: '/bookmark/item/' + itemIds,
    method: 'delete'
  })
}

// 根据文件夹ID获取收藏项
export function getItemsByFolder(folderId) {
  return request({
    url: '/bookmark/item/folder/' + folderId,
    method: 'get'
  })
}

// 导出Excel
export function exportExcel(query) {
  return request({
    url: '/bookmark/item/export',
    method: 'post',
    data: query,
    responseType: 'blob'
  })
}

// 导入Excel
export function importExcel(file) {
  const formData = new FormData()
  formData.append('file', file)
  return request({
    url: '/bookmark/item/import',
    method: 'post',
    data: formData,
    headers: {
      'Content-Type': 'multipart/form-data'
    }
  })
}

// 下载导入模板
export function downloadTemplate() {
  return request({
    url: '/bookmark/item/importTemplate',
    method: 'get',
    responseType: 'blob'
  })
}
