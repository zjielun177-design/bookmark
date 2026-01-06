package com.bookmark.system.service;

import java.util.List;
import com.bookmark.system.domain.BookmarkTag;

/**
 * 标签Service接口
 */
public interface IBookmarkTagService {
    /**
     * 查询标签
     */
    public BookmarkTag selectBookmarkTagById(Long tagId);

    /**
     * 查询标签列表
     */
    public List<BookmarkTag> selectBookmarkTagList(BookmarkTag bookmarkTag);

    /**
     * 新增标签
     */
    public int insertBookmarkTag(BookmarkTag bookmarkTag);

    /**
     * 修改标签
     */
    public int updateBookmarkTag(BookmarkTag bookmarkTag);

    /**
     * 批量删除标签
     */
    public int deleteBookmarkTagByIds(Long[] tagIds);

    /**
     * 删除标签信息
     */
    public int deleteBookmarkTagById(Long tagId);
}
