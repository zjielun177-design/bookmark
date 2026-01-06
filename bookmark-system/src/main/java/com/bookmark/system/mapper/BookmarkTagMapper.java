package com.bookmark.system.mapper;

import java.util.List;
import com.bookmark.system.domain.BookmarkTag;

/**
 * 标签Mapper接口
 */
public interface BookmarkTagMapper {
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
     * 删除标签
     */
    public int deleteBookmarkTagById(Long tagId);

    /**
     * 批量删除标签
     */
    public int deleteBookmarkTagByIds(Long[] tagIds);
}
