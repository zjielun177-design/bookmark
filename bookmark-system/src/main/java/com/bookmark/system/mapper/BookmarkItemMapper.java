package com.bookmark.system.mapper;

import java.util.List;
import com.bookmark.system.domain.BookmarkItem;

/**
 * 收藏项Mapper接口
 */
public interface BookmarkItemMapper {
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
     * 删除收藏项
     */
    public int deleteBookmarkItemById(Long itemId);

    /**
     * 批量删除收藏项
     */
    public int deleteBookmarkItemByIds(Long[] itemIds);

    /**
     * 根据文件夹ID查询收藏项
     */
    public List<BookmarkItem> selectBookmarkItemByFolderId(Long folderId);
    
    /**
     * 根据文件夹ID删除收藏项
     */
    public int deleteBookmarkItemByFolderId(Long folderId);
}
