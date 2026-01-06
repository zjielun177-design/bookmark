package com.bookmark.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bookmark.common.annotation.Excel;
import com.bookmark.common.core.domain.BaseEntity;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

/**
 * 收藏项对象 bookmark_item
 */
public class BookmarkItem extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /** 收藏项ID */
    private Long itemId;

    /** 所属用户ID */
    private Long userId;

    /** 所属分组ID */
    private Long folderId;

    /** 标题 */
    @Excel(name = "标题")
    @NotBlank(message = "标题不能为空")
    @Size(min = 1, max = 200, message = "标题长度不能超过200个字符")
    private String title;

    /** 网址 */
    @Excel(name = "网址")
    @NotBlank(message = "网址不能为空")
    @Size(min = 1, max = 500, message = "网址长度不能超过500个字符")
    private String url;

    /** 注释 */
    @Excel(name = "注释")
    @Size(max = 500, message = "注释长度不能超过500个字符")
    private String remark;

    /** 选中导出用的ID集合（非表字段） */
    private Long[] itemIds;

    /** 选中的文件夹ID集合（非表字段） */
    private Long[] folderIds;

    public void setItemId(Long itemId) {
        this.itemId = itemId;
    }

    public Long getItemId() {
        return itemId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public Long getUserId() {
        return userId;
    }

    public void setFolderId(Long folderId) {
        this.folderId = folderId;
    }

    public Long getFolderId() {
        return folderId;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getUrl() {
        return url;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public String getRemark() {
        return remark;
    }

    public Long[] getItemIds() {
        return itemIds;
    }

    public void setItemIds(Long[] itemIds) {
        this.itemIds = itemIds;
    }

    public Long[] getFolderIds() {
        return folderIds;
    }

    public void setFolderIds(Long[] folderIds) {
        this.folderIds = folderIds;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("itemId", getItemId())
                .append("userId", getUserId())
                .append("folderId", getFolderId())
                .append("title", getTitle())
                .append("url", getUrl())
                .append("remark", getRemark())
                .append("createTime", getCreateTime())
                .append("updateTime", getUpdateTime())
                .toString();
    }
}
