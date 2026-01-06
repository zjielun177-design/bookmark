package com.bookmark.system.mapper;

import java.util.List;
import com.bookmark.system.domain.BookmarkFolder;

/**
 * 收藏夹分组Mapper接口
 */
public interface BookmarkFolderMapper {
    /**
     * 查询收藏夹分组
     */
    public BookmarkFolder selectBookmarkFolderById(Long folderId);

    /**
     * 查询收藏夹分组列表
     */
    public List<BookmarkFolder> selectBookmarkFolderList(BookmarkFolder bookmarkFolder);

    /**
     * 新增收藏夹分组
     */
    public int insertBookmarkFolder(BookmarkFolder bookmarkFolder);

    /**
     * 修改收藏夹分组
     */
    public int updateBookmarkFolder(BookmarkFolder bookmarkFolder);

    /**
     * 删除收藏夹分组
     */
    public int deleteBookmarkFolderById(Long folderId);

    /**
     * 批量删除收藏夹分组
     */
    public int deleteBookmarkFolderByIds(Long[] folderIds);
}
