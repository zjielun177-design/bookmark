package com.bookmark.system.service.impl;

import java.util.ArrayList;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.bookmark.system.mapper.BookmarkFolderMapper;
import com.bookmark.system.mapper.BookmarkItemMapper;
import com.bookmark.system.domain.BookmarkFolder;
import com.bookmark.system.service.IBookmarkFolderService;

/**
 * 收藏夹分组Service业务层处理
 */
@Service
public class BookmarkFolderServiceImpl implements IBookmarkFolderService {
    @Autowired
    private BookmarkFolderMapper bookmarkFolderMapper;
    
    @Autowired
    private BookmarkItemMapper bookmarkItemMapper;

    /**
     * 查询收藏夹分组
     */
    @Override
    public BookmarkFolder selectBookmarkFolderById(Long folderId) {
        return bookmarkFolderMapper.selectBookmarkFolderById(folderId);
    }

    /**
     * 查询收藏夹分组列表
     */
    @Override
    public List<BookmarkFolder> selectBookmarkFolderList(BookmarkFolder bookmarkFolder) {
        return bookmarkFolderMapper.selectBookmarkFolderList(bookmarkFolder);
    }

    /**
     * 新增收藏夹分组
     */
    @Override
    public int insertBookmarkFolder(BookmarkFolder bookmarkFolder) {
        return bookmarkFolderMapper.insertBookmarkFolder(bookmarkFolder);
    }

    /**
     * 修改收藏夹分组
     */
    @Override
    public int updateBookmarkFolder(BookmarkFolder bookmarkFolder) {
        return bookmarkFolderMapper.updateBookmarkFolder(bookmarkFolder);
    }

    /**
     * 批量删除收藏夹分组
     */
    @Override
    @Transactional
    public int deleteBookmarkFolderByIds(Long[] folderIds) {
        int result = 0;
        for (Long folderId : folderIds) {
            result += deleteBookmarkFolderById(folderId);
        }
        return result;
    }

    /**
     * 删除收藏夹分组信息（递归删除子文件夹和书签）
     */
    @Override
    @Transactional
    public int deleteBookmarkFolderById(Long folderId) {
        // 1. 递归获取所有子文件夹ID
        List<Long> allFolderIds = new ArrayList<>();
        allFolderIds.add(folderId);
        getAllChildFolderIds(folderId, allFolderIds);
        
        // 2. 删除所有子文件夹下的书签
        for (Long childFolderId : allFolderIds) {
            bookmarkItemMapper.deleteBookmarkItemByFolderId(childFolderId);
        }
        
        // 3. 删除所有子文件夹（从叶子节点开始删除）
        int result = 0;
        for (int i = allFolderIds.size() - 1; i >= 0; i--) {
            result += bookmarkFolderMapper.deleteBookmarkFolderById(allFolderIds.get(i));
        }
        
        return result;
    }
    
    /**
     * 递归获取所有子文件夹ID
     */
    private void getAllChildFolderIds(Long parentId, List<Long> folderIds) {
        BookmarkFolder query = new BookmarkFolder();
        query.setParentId(parentId);
        List<BookmarkFolder> children = bookmarkFolderMapper.selectBookmarkFolderList(query);
        
        for (BookmarkFolder child : children) {
            folderIds.add(child.getFolderId());
            getAllChildFolderIds(child.getFolderId(), folderIds);
        }
    }
}
