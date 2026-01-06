package com.bookmark.system.excel;

import com.alibaba.excel.context.AnalysisContext;
import com.alibaba.excel.event.AnalysisEventListener;
import com.bookmark.common.utils.SecurityUtils;
import com.bookmark.system.domain.BookmarkFolder;
import com.bookmark.system.domain.BookmarkItem;
import com.bookmark.system.domain.BookmarkItemExcel;
import com.bookmark.system.service.IBookmarkFolderService;
import com.bookmark.system.service.IBookmarkItemService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * 书签Excel导入监听器
 */
@Component
public class BookmarkItemExcelListener extends AnalysisEventListener<BookmarkItemExcel> {
    
    private static final Logger log = LoggerFactory.getLogger(BookmarkItemExcelListener.class);
    
    /**
     * 每隔5条存储数据库，实际使用中可以100条，然后清理list，方便内存回收
     */
    private static final int BATCH_COUNT = 100;
    
    private List<BookmarkItemExcel> list = new ArrayList<>();
    
    @Autowired
    private IBookmarkItemService bookmarkItemService;
    
    @Autowired
    private IBookmarkFolderService bookmarkFolderService;
    
    /**
     * 文件夹名称到ID的映射缓存
     */
    private Map<String, Long> folderNameToIdMap = new ConcurrentHashMap<>();
    
    /**
     * 导入结果统计
     */
    private int successCount = 0;
    private int failCount = 0;
    private List<String> errorMessages = new ArrayList<>();

    @Override
    public void invoke(BookmarkItemExcel data, AnalysisContext context) {
        list.add(data);
        // 达到BATCH_COUNT了，需要去存储一次数据库，防止数据几万条数据在内存，容易OOM
        if (list.size() >= BATCH_COUNT) {
            saveData();
            // 存储完成清理list
            list.clear();
        }
    }

    @Override
    public void doAfterAllAnalysed(AnalysisContext context) {
        // 这里也要保存数据，确保最后遗留的数据也存储到数据库
        saveData();
        log.info("所有数据解析完成！成功导入：{}条，失败：{}条", successCount, failCount);
    }

    /**
     * 加上存储数据库
     */
    private void saveData() {
        log.info("{}条数据，开始存储数据库！", list.size());
        
        for (BookmarkItemExcel excelData : list) {
            try {
                BookmarkItem item = convertToBookmarkItem(excelData);
                if (item != null) {
                    bookmarkItemService.insertBookmarkItem(item);
                    successCount++;
                } else {
                    failCount++;
                    errorMessages.add("第" + (successCount + failCount) + "行：数据转换失败");
                }
            } catch (Exception e) {
                failCount++;
                errorMessages.add("第" + (successCount + failCount) + "行：" + e.getMessage());
                log.error("导入书签失败：{}", e.getMessage(), e);
            }
        }
        
        log.info("存储数据库成功！");
    }
    
    /**
     * 将Excel数据转换为BookmarkItem
     */
    private BookmarkItem convertToBookmarkItem(BookmarkItemExcel excelData) {
        if (excelData.getTitle() == null || excelData.getTitle().trim().isEmpty()) {
            return null;
        }
        
        if (excelData.getUrl() == null || excelData.getUrl().trim().isEmpty()) {
            return null;
        }
        
        BookmarkItem item = new BookmarkItem();
        item.setTitle(excelData.getTitle().trim());
        item.setUrl(excelData.getUrl().trim());
        item.setRemark(excelData.getRemark() != null ? excelData.getRemark().trim() : null);
        item.setUserId(SecurityUtils.getUserId());
        
        // 处理文件夹
        Long folderId = getFolderIdByName(excelData.getFolderName());
        item.setFolderId(folderId != null ? folderId : 0L); // 默认根文件夹
        
        // 设置时间
        Date now = new Date();
        item.setCreateTime(excelData.getCreateTime() != null ? excelData.getCreateTime() : now);
        item.setUpdateTime(now);
        
        return item;
    }
    
    /**
     * 根据文件夹名称获取文件夹ID
     */
    private Long getFolderIdByName(String folderName) {
        if (folderName == null || folderName.trim().isEmpty()) {
            return 0L; // 根文件夹
        }
        
        String trimmedName = folderName.trim();
        
        // 先从缓存中查找
        if (folderNameToIdMap.containsKey(trimmedName)) {
            return folderNameToIdMap.get(trimmedName);
        }
        
        // 从数据库中查找
        BookmarkFolder query = new BookmarkFolder();
        query.setName(trimmedName);
        query.setUserId(SecurityUtils.getUserId());
        
        List<BookmarkFolder> folders = bookmarkFolderService.selectBookmarkFolderList(query);
        if (!folders.isEmpty()) {
            Long folderId = folders.get(0).getFolderId();
            folderNameToIdMap.put(trimmedName, folderId);
            return folderId;
        }
        
        // 如果文件夹不存在，创建新文件夹
        try {
            BookmarkFolder newFolder = new BookmarkFolder();
            newFolder.setName(trimmedName);
            newFolder.setParentId(0L);
            newFolder.setUserId(SecurityUtils.getUserId());
            newFolder.setCreateTime(new Date());
            newFolder.setUpdateTime(new Date());
            
            bookmarkFolderService.insertBookmarkFolder(newFolder);
            folderNameToIdMap.put(trimmedName, newFolder.getFolderId());
            return newFolder.getFolderId();
        } catch (Exception e) {
            log.error("创建文件夹失败：{}", e.getMessage(), e);
            return 0L; // 创建失败，使用根文件夹
        }
    }
    
    /**
     * 获取导入结果
     */
    public Map<String, Object> getImportResult() {
        Map<String, Object> result = new ConcurrentHashMap<>();
        result.put("successCount", successCount);
        result.put("failCount", failCount);
        result.put("errorMessages", errorMessages);
        return result;
    }
    
    /**
     * 重置统计
     */
    public void reset() {
        successCount = 0;
        failCount = 0;
        errorMessages.clear();
        folderNameToIdMap.clear();
    }
} 