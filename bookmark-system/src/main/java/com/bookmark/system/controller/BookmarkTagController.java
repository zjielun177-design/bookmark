package com.bookmark.system.controller;

import java.util.List;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.bookmark.common.annotation.Log;
import com.bookmark.common.core.controller.BaseController;
import com.bookmark.common.core.domain.AjaxResult;
import com.bookmark.common.enums.BusinessType;
import com.bookmark.system.domain.BookmarkTag;
import com.bookmark.system.service.IBookmarkTagService;
import com.bookmark.common.utils.poi.ExcelUtil;
import com.bookmark.common.core.page.TableDataInfo;

/**
 * 标签Controller
 */
@RestController
@RequestMapping("/bookmark/tag")
public class BookmarkTagController extends BaseController {
    @Autowired
    private IBookmarkTagService bookmarkTagService;

    /**
     * 查询标签列表
     */
    @PreAuthorize("@ss.hasPermi('bookmark:tag:list')")
    @GetMapping("/list")
    public TableDataInfo list(BookmarkTag bookmarkTag) {
        startPage();
        List<BookmarkTag> list = bookmarkTagService.selectBookmarkTagList(bookmarkTag);
        return getDataTable(list);
    }

    /**
     * 获取标签详细信息
     */
    @PreAuthorize("@ss.hasPermi('bookmark:tag:query')")
    @GetMapping(value = "/{tagId}")
    public AjaxResult getInfo(@PathVariable("tagId") Long tagId) {
        return success(bookmarkTagService.selectBookmarkTagById(tagId));
    }

    /**
     * 新增标签
     */
    @PreAuthorize("@ss.hasPermi('bookmark:tag:add')")
    @Log(title = "标签", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BookmarkTag bookmarkTag) {
        return toAjax(bookmarkTagService.insertBookmarkTag(bookmarkTag));
    }

    /**
     * 修改标签
     */
    @PreAuthorize("@ss.hasPermi('bookmark:tag:edit')")
    @Log(title = "标签", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BookmarkTag bookmarkTag) {
        return toAjax(bookmarkTagService.updateBookmarkTag(bookmarkTag));
    }

    /**
     * 删除标签
     */
    @PreAuthorize("@ss.hasPermi('bookmark:tag:remove')")
    @Log(title = "标签", businessType = BusinessType.DELETE)
    @DeleteMapping("/{tagIds}")
    public AjaxResult remove(@PathVariable Long[] tagIds) {
        return toAjax(bookmarkTagService.deleteBookmarkTagByIds(tagIds));
    }
}
