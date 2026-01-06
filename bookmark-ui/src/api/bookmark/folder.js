import request from '@/utils/request'

// 查询收藏夹分组列表
export function listFolder(query) {
  return request({
    url: '/bookmark/folder/list',
    method: 'get',
    params: query
  })
}

// 查询收藏夹分组详细
export function getFolder(folderId) {
  return request({
    url: '/bookmark/folder/' + folderId,
    method: 'get'
  })
}

// 新增收藏夹分组
export function addFolder(data) {
  return request({
    url: '/bookmark/folder',
    method: 'post',
    data: data
  })
}

// 修改收藏夹分组
export function updateFolder(data) {
  return request({
    url: '/bookmark/folder',
    method: 'put',
    data: data
  })
}

// 删除收藏夹分组
export function delFolder(folderId) {
  return request({
    url: '/bookmark/folder/' + folderId,
    method: 'delete'
  })
}

// 批量删除收藏夹分组
export function delFolders(folderIds) {
  return request({
    url: '/bookmark/folder/' + folderIds,
    method: 'delete'
  })
}

// 获取文件夹树形结构
export function treeFolder() {
  return request({
    url: '/bookmark/folder/tree',
    method: 'get'
  })
}
