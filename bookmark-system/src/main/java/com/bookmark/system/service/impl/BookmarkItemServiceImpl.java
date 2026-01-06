package com.bookmark.system.service.impl;

import java.util.List;
import java.util.ArrayList;
import java.util.Date;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import com.alibaba.excel.EasyExcel;
import com.alibaba.excel.context.AnalysisContext;
import com.bookmark.common.utils.SecurityUtils;
import com.bookmark.system.domain.BookmarkFolder;
import com.bookmark.system.domain.BookmarkItem;
import com.bookmark.system.domain.BookmarkItemExcel;
import com.bookmark.system.excel.BookmarkItemExcelListener;
import com.bookmark.system.mapper.BookmarkItemMapper;
import com.bookmark.system.service.IBookmarkItemService;
import com.bookmark.system.service.IBookmarkFolderService;

/**
 * 收藏项Service业务层处理
 */
@Service
public class BookmarkItemServiceImpl implements IBookmarkItemService {
    @Autowired
    private BookmarkItemMapper bookmarkItemMapper;
    
    @Autowired
    private IBookmarkFolderService bookmarkFolderService;
    
    @Autowired
    private BookmarkItemExcelListener excelListener;

    /**
     * 查询收藏项
     */
    @Override
    public BookmarkItem selectBookmarkItemById(Long itemId) {
        return bookmarkItemMapper.selectBookmarkItemById(itemId);
    }

    /**
     * 查询收藏项列表
     */
    @Override
    public List<BookmarkItem> selectBookmarkItemList(BookmarkItem bookmarkItem) {
        return bookmarkItemMapper.selectBookmarkItemList(bookmarkItem);
    }

    /**
     * 新增收藏项
     */
    @Override
    public int insertBookmarkItem(BookmarkItem bookmarkItem) {
        return bookmarkItemMapper.insertBookmarkItem(bookmarkItem);
    }

    /**
     * 修改收藏项
     */
    @Override
    public int updateBookmarkItem(BookmarkItem bookmarkItem) {
        return bookmarkItemMapper.updateBookmarkItem(bookmarkItem);
    }

    /**
     * 批量删除收藏项
     */
    @Override
    public int deleteBookmarkItemByIds(Long[] itemIds) {
        return bookmarkItemMapper.deleteBookmarkItemByIds(itemIds);
    }

    /**
     * 删除收藏项信息
     */
    @Override
    public int deleteBookmarkItemById(Long itemId) {
        return bookmarkItemMapper.deleteBookmarkItemById(itemId);
    }

    /**
     * 根据文件夹ID查询收藏项
     */
    @Override
    public List<BookmarkItem> selectBookmarkItemByFolderId(Long folderId) {
        return bookmarkItemMapper.selectBookmarkItemByFolderId(folderId);
    }
    
    /**
     * 导出Excel
     */
    @Override
    public List<BookmarkItemExcel> exportExcel(BookmarkItem bookmarkItem) {
        List<BookmarkItemExcel> excelList = new ArrayList<>();
        
        // 查询数据
        List<BookmarkItem> itemList = bookmarkItemMapper.selectBookmarkItemList(bookmarkItem);
        
        for (BookmarkItem item : itemList) {
            BookmarkItemExcel excel = new BookmarkItemExcel();
            excel.setTitle(item.getTitle());
            excel.setUrl(item.getUrl());
            excel.setRemark(item.getRemark());
            excel.setCreateTime(item.getCreateTime());
            excel.setUpdateTime(item.getUpdateTime());
            
            // 获取文件夹名称
            if (item.getFolderId() != null && item.getFolderId() > 0) {
                BookmarkFolder folder = bookmarkFolderService.selectBookmarkFolderById(item.getFolderId());
                if (folder != null) {
                    excel.setFolderName(folder.getName());
                } else {
                    excel.setFolderName("未知文件夹");
                }
            } else {
                excel.setFolderName("根文件夹");
            }
            
            excelList.add(excel);
        }
        
        return excelList;
    }
    
    /**
     * 导入Excel
     */
    @Override
    public String importExcel(MultipartFile file) {
        try {
            // 重置监听器状态
            excelListener.reset();
            
            // 读取Excel
            EasyExcel.read(file.getInputStream(), BookmarkItemExcel.class, excelListener).sheet().doRead();
            
            // 获取导入结果
            java.util.Map<String, Object> result = excelListener.getImportResult();
            int successCount = (Integer) result.get("successCount");
            int failCount = (Integer) result.get("failCount");
            @SuppressWarnings("unchecked")
            List<String> errorMessages = (List<String>) result.get("errorMessages");
            
            StringBuilder message = new StringBuilder();
            message.append("导入完成！成功导入：").append(successCount).append("条");
            if (failCount > 0) {
                message.append("，失败：").append(failCount).append("条");
                if (errorMessages.size() > 0) {
                    message.append("\n错误详情：");
                    for (int i = 0; i < Math.min(errorMessages.size(), 10); i++) {
                        message.append("\n").append(errorMessages.get(i));
                    }
                    if (errorMessages.size() > 10) {
                        message.append("\n... 还有").append(errorMessages.size() - 10).append("条错误信息");
                    }
                }
            }
            
            return message.toString();
        } catch (Exception e) {
            return "导入失败：" + e.getMessage();
        }
    }
}
