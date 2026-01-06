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
import com.bookmark.system.domain.BookmarkFolder;
import com.bookmark.system.service.IBookmarkFolderService;
import com.bookmark.common.core.page.TableDataInfo;
import com.bookmark.common.utils.SecurityUtils;

/**
 * 收藏夹分组Controller
 */
@RestController
@RequestMapping("/bookmark/folder")
public class BookmarkFolderController extends BaseController {
	@Autowired
	private IBookmarkFolderService bookmarkFolderService;

	/**
	 * 查询收藏夹分组列表
	 */
	@PreAuthorize("@ss.hasPermi('bookmark:folder:list')")
	@GetMapping("/list")
	public TableDataInfo list(BookmarkFolder bookmarkFolder) {
		startPage();
		// 管理员查看全部，普通用户仅查看自己的
		Long currentUserId = getUserId();
		if (!SecurityUtils.isAdmin(currentUserId)) {
			bookmarkFolder.setUserId(currentUserId);
		}
		List<BookmarkFolder> list = bookmarkFolderService.selectBookmarkFolderList(bookmarkFolder);
		return getDataTable(list);
	}

	/**
	 * 查询收藏夹分组树结构
	 */
	@PreAuthorize("@ss.hasPermi('bookmark:folder:list')")
	@GetMapping("/tree")
	public AjaxResult tree() {
		BookmarkFolder bookmarkFolder = new BookmarkFolder();
		Long currentUserId = getUserId();
		if (!SecurityUtils.isAdmin(currentUserId)) {
			bookmarkFolder.setUserId(currentUserId);
		}
		List<BookmarkFolder> list = bookmarkFolderService.selectBookmarkFolderList(bookmarkFolder);
		return success(list);
	}

	/**
	 * 获取收藏夹分组详细信息
	 */
	@PreAuthorize("@ss.hasPermi('bookmark:folder:query')")
	@GetMapping(value = "/{folderId}")
	public AjaxResult getInfo(@PathVariable("folderId") Long folderId) {
		return success(bookmarkFolderService.selectBookmarkFolderById(folderId));
	}

	/**
	 * 新增收藏夹分组
	 */
	@PreAuthorize("@ss.hasPermi('bookmark:folder:add')")
	@Log(title = "收藏夹分组", businessType = BusinessType.INSERT)
	@PostMapping
	public AjaxResult add(@RequestBody BookmarkFolder bookmarkFolder) {
		bookmarkFolder.setUserId(getUserId());
		return toAjax(bookmarkFolderService.insertBookmarkFolder(bookmarkFolder));
	}

	/**
	 * 修改收藏夹分组
	 */
	@PreAuthorize("@ss.hasPermi('bookmark:folder:edit')")
	@Log(title = "收藏夹分组", businessType = BusinessType.UPDATE)
	@PutMapping
	public AjaxResult edit(@RequestBody BookmarkFolder bookmarkFolder) {
		return toAjax(bookmarkFolderService.updateBookmarkFolder(bookmarkFolder));
	}

	/**
	 * 删除收藏夹分组
	 */
	@PreAuthorize("@ss.hasPermi('bookmark:folder:remove')")
	@Log(title = "收藏夹分组", businessType = BusinessType.DELETE)
	@DeleteMapping("/{folderIds}")
	public AjaxResult remove(@PathVariable Long[] folderIds) {
		return toAjax(bookmarkFolderService.deleteBookmarkFolderByIds(folderIds));
	}
}
