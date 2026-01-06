package com.bookmark.system.controller;

import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;
import com.alibaba.excel.EasyExcel;
import com.bookmark.common.annotation.Log;
import com.bookmark.common.core.controller.BaseController;
import com.bookmark.common.core.domain.AjaxResult;
import com.bookmark.common.enums.BusinessType;
import com.bookmark.system.domain.BookmarkItem;
import com.bookmark.system.domain.BookmarkItemExcel;
import com.bookmark.system.service.IBookmarkItemService;
import com.bookmark.common.core.page.TableDataInfo;
import com.bookmark.common.utils.SecurityUtils;
import java.io.IOException;
import java.net.URL;
import java.net.URLConnection;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.regex.Pattern;
import java.util.regex.Matcher;

/**
 * 收藏项Controller
 */
@RestController
@RequestMapping("/bookmark/item")
public class BookmarkItemController extends BaseController {
    @Autowired
    private IBookmarkItemService bookmarkItemService;

    /**
     * 查询收藏项列表
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:list')")
    @GetMapping("/list")
    public TableDataInfo list(BookmarkItem bookmarkItem) {
        startPage();
		// 管理员查看全部，普通用户仅查看自己的
		Long currentUserId = getUserId();
		if (!SecurityUtils.isAdmin(currentUserId)) {
			bookmarkItem.setUserId(currentUserId);
		}
        List<BookmarkItem> list = bookmarkItemService.selectBookmarkItemList(bookmarkItem);
        return getDataTable(list);
    }

    /**
     * 获取收藏项详细信息
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:query')")
    @GetMapping(value = "/{itemId}")
    public AjaxResult getInfo(@PathVariable("itemId") Long itemId) {
        return success(bookmarkItemService.selectBookmarkItemById(itemId));
    }

    /**
     * 新增收藏项
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:add')")
    @Log(title = "收藏项", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BookmarkItem bookmarkItem) {
        bookmarkItem.setUserId(getUserId());
        // 设置创建时间和创建者
        bookmarkItem.setCreateTime(new Date());
        bookmarkItem.setCreateBy(getUsername());
        return toAjax(bookmarkItemService.insertBookmarkItem(bookmarkItem));
    }

    /**
     * 修改收藏项
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:edit')")
    @Log(title = "收藏项", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BookmarkItem bookmarkItem) {
        return toAjax(bookmarkItemService.updateBookmarkItem(bookmarkItem));
    }

    /**
     * 删除收藏项
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:remove')")
    @Log(title = "收藏项", businessType = BusinessType.DELETE)
    @DeleteMapping("/{itemIds}")
    public AjaxResult remove(@PathVariable Long[] itemIds) {
        return toAjax(bookmarkItemService.deleteBookmarkItemByIds(itemIds));
    }

    /**
     * 根据文件夹ID获取收藏项
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:list')")
    @GetMapping("/folder/{folderId}")
    public AjaxResult getByFolder(@PathVariable("folderId") Long folderId) {
        BookmarkItem bookmarkItem = new BookmarkItem();
		Long currentUserId = getUserId();
		if (!SecurityUtils.isAdmin(currentUserId)) {
			bookmarkItem.setUserId(currentUserId);
		}
        bookmarkItem.setFolderId(folderId);
        List<BookmarkItem> list = bookmarkItemService.selectBookmarkItemList(bookmarkItem);
        return success(list);
    }
    
    /**
	 * 导出Excel（支持按选中ID导出）
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:export')")
    @Log(title = "收藏项", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
	public void export(HttpServletResponse response,
					  @RequestBody(required = false) BookmarkItem bookmarkItem,
					  @RequestParam(value = "itemIds", required = false) Long[] itemIds) {
        try {
			if (bookmarkItem == null) {
				bookmarkItem = new BookmarkItem();
			}
			if (itemIds != null && itemIds.length > 0) {
				bookmarkItem.setItemIds(itemIds);
			}
			// 管理员导出全部，普通用户仅导出自己的
			Long currentUserId = getUserId();
			if (!SecurityUtils.isAdmin(currentUserId)) {
				bookmarkItem.setUserId(currentUserId);
			}
            List<BookmarkItemExcel> list = bookmarkItemService.exportExcel(bookmarkItem);
            
            response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            response.setCharacterEncoding("utf-8");
            String fileName = "书签数据_" + System.currentTimeMillis() + ".xlsx";
			response.setHeader("Content-disposition", "attachment;filename=" + java.net.URLEncoder.encode(fileName, "UTF-8"));
            
            EasyExcel.write(response.getOutputStream(), BookmarkItemExcel.class)
				.autoCloseStream(Boolean.FALSE)
				.sheet("书签")
                    .doWrite(list);
        } catch (Exception e) {
			throw new RuntimeException("导出失败", e);
        }
    }
    
    /**
     * 导入Excel
     */
    @PreAuthorize("@ss.hasPermi('bookmark:item:import')")
    @Log(title = "收藏项", businessType = BusinessType.IMPORT)
    @PostMapping("/import")
    public AjaxResult importData(@RequestParam("file") MultipartFile file) {
        String result = bookmarkItemService.importExcel(file);
        return success(result);
    }

    /**
     * 获取网页标题
     */
    @GetMapping("/title/fetch")
    public AjaxResult fetchTitle(@RequestParam String url) {
        try {
            String title = getWebPageTitle(url);
            if (title != null && !title.trim().isEmpty()) {
                return AjaxResult.success("获取成功", title);
            } else {
                return AjaxResult.error("无法获取网页标题");
            }
        } catch (Exception e) {
            return AjaxResult.error("获取网页标题失败: " + e.getMessage());
        }
    }

    /**
     * 获取网页标题的具体实现
     */
    private String getWebPageTitle(String urlString) throws IOException {
        try {
            URL url = new URL(urlString);
            URLConnection connection = url.openConnection();
            
            // 设置请求头，模拟浏览器访问
            connection.setRequestProperty("User-Agent", 
                "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36");
            connection.setConnectTimeout(5000); // 5秒连接超时
            connection.setReadTimeout(10000);   // 10秒读取超时
            
            BufferedReader reader = new BufferedReader(
                new InputStreamReader(connection.getInputStream(), "UTF-8"));
            
            String line;
            StringBuilder content = new StringBuilder();
            
            // 只读取前几KB的内容，通常title在页面头部
            int maxLines = 100;
            int lineCount = 0;
            
            while ((line = reader.readLine()) != null && lineCount < maxLines) {
                content.append(line).append("\n");
                lineCount++;
                
                // 如果已经找到title标签，可以提前结束
                if (line.toLowerCase().contains("</title>")) {
                    break;
                }
            }
            reader.close();
            
            // 使用正则表达式提取title
            Pattern pattern = Pattern.compile("<title[^>]*>(.*?)</title>", Pattern.CASE_INSENSITIVE | Pattern.DOTALL);
            Matcher matcher = pattern.matcher(content.toString());
            
            if (matcher.find()) {
                String title = matcher.group(1);
                // 清理HTML实体和多余的空白字符
                title = title.replaceAll("&nbsp;", " ")
                           .replaceAll("&amp;", "&")
                           .replaceAll("&lt;", "<")
                           .replaceAll("&gt;", ">")
                           .replaceAll("&quot;", "\"")
                           .replaceAll("&#39;", "'")
                           .replaceAll("\\s+", " ")
                           .trim();
                return title;
            }
            
            return null;
        } catch (Exception e) {
            throw new IOException("获取网页标题失败: " + e.getMessage());
        }
    }
}
