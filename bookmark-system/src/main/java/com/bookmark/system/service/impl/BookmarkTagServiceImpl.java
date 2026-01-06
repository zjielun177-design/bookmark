package com.bookmark.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bookmark.system.mapper.BookmarkTagMapper;
import com.bookmark.system.domain.BookmarkTag;
import com.bookmark.system.service.IBookmarkTagService;

/**
 * 标签Service业务层处理
 */
@Service
public class BookmarkTagServiceImpl implements IBookmarkTagService {
    @Autowired
    private BookmarkTagMapper bookmarkTagMapper;

    /**
     * 查询标签
     */
    @Override
    public BookmarkTag selectBookmarkTagById(Long tagId) {
        return bookmarkTagMapper.selectBookmarkTagById(tagId);
    }

    /**
     * 查询标签列表
     */
    @Override
    public List<BookmarkTag> selectBookmarkTagList(BookmarkTag bookmarkTag) {
        return bookmarkTagMapper.selectBookmarkTagList(bookmarkTag);
    }

    /**
     * 新增标签
     */
    @Override
    public int insertBookmarkTag(BookmarkTag bookmarkTag) {
        return bookmarkTagMapper.insertBookmarkTag(bookmarkTag);
    }

    /**
     * 修改标签
     */
    @Override
    public int updateBookmarkTag(BookmarkTag bookmarkTag) {
        return bookmarkTagMapper.updateBookmarkTag(bookmarkTag);
    }

    /**
     * 批量删除标签
     */
    @Override
    public int deleteBookmarkTagByIds(Long[] tagIds) {
        return bookmarkTagMapper.deleteBookmarkTagByIds(tagIds);
    }

    /**
     * 删除标签信息
     */
    @Override
    public int deleteBookmarkTagById(Long tagId) {
        return bookmarkTagMapper.deleteBookmarkTagById(tagId);
    }
}
