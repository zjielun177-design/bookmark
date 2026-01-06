package com.bookmark.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bookmark.common.annotation.Excel;
import com.bookmark.common.core.domain.BaseEntity;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

/**
 * 收藏夹分组对象 bookmark_folder
 */
public class BookmarkFolder extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /** 分组ID */
    private Long folderId;

    /** 所属用户ID */
    private Long userId;

    /** 分组名称 */
    @Excel(name = "分组名称")
    @NotBlank(message = "分组名称不能为空")
    @Size(min = 1, max = 100, message = "分组名称长度不能超过100个字符")
    private String name;

    /** 父分组ID */
    private Long parentId;

    public void setFolderId(Long folderId) {
        this.folderId = folderId;
    }

    public Long getFolderId() {
        return folderId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public Long getUserId() {
        return userId;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setParentId(Long parentId) {
        this.parentId = parentId;
    }

    public Long getParentId() {
        return parentId;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("folderId", getFolderId())
                .append("userId", getUserId())
                .append("name", getName())
                .append("parentId", getParentId())
                .append("createTime", getCreateTime())
                .append("updateTime", getUpdateTime())
                .toString();
    }
}
