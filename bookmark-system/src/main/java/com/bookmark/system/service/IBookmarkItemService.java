package com.bookmark.system.service;

import java.util.List;
import com.bookmark.system.domain.BookmarkItem;
import com.bookmark.system.domain.BookmarkItemExcel;
import org.springframework.web.multipart.MultipartFile;

/**
 * 收藏项Service接口
 */
public interface IBookmarkItemService {
    /**
     * 查询收藏项
     */
    public BookmarkItem selectBookmarkItemById(Long itemId);

    /**
     * 查询收藏项列表
     */
    public List<BookmarkItem> selectBookmarkItemList(BookmarkItem bookmarkItem);

    /**
     * 新增收藏项
     */
    public int insertBookmarkItem(BookmarkItem bookmarkItem);

    /**
     * 修改收藏项
     */
    public int updateBookmarkItem(BookmarkItem bookmarkItem);

    /**
     * 批量删除收藏项
     */
    public int deleteBookmarkItemByIds(Long[] itemIds);

    /**
     * 删除收藏项信息
     */
    public int deleteBookmarkItemById(Long itemId);

    /**
     * 根据文件夹ID查询收藏项
     */
    public List<BookmarkItem> selectBookmarkItemByFolderId(Long folderId);
    
    /**
     * 导出Excel
     */
    public List<BookmarkItemExcel> exportExcel(BookmarkItem bookmarkItem);
    
    /**
     * 导入Excel
     */
    public String importExcel(MultipartFile file);
}
