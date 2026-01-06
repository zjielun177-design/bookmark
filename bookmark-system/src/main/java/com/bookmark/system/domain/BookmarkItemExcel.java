package com.bookmark.system.domain;

import com.alibaba.excel.annotation.ExcelProperty;
import com.alibaba.excel.annotation.format.DateTimeFormat;
import com.alibaba.excel.annotation.write.style.ColumnWidth;
import com.alibaba.excel.annotation.write.style.HeadRowHeight;
import com.alibaba.excel.annotation.write.style.HeadStyle;
import com.alibaba.excel.enums.poi.FillPatternTypeEnum;
import org.apache.poi.ss.usermodel.FillPatternType;

import java.util.Date;

/**
 * 书签Excel导入导出实体
 */
@HeadRowHeight(20)
@HeadStyle(fillPatternType = FillPatternTypeEnum.SOLID_FOREGROUND, fillForegroundColor = 22)
public class BookmarkItemExcel {
    
    /**
     * 标题
     */
    @ExcelProperty(value = "标题", index = 0)
    @ColumnWidth(30)
    private String title;
    
    /**
     * 网址
     */
    @ExcelProperty(value = "网址", index = 1)
    @ColumnWidth(50)
    private String url;
    
    /**
     * 备注
     */
    @ExcelProperty(value = "备注", index = 2)
    @ColumnWidth(40)
    private String remark;
    
    /**
     * 文件夹名称
     */
    @ExcelProperty(value = "文件夹", index = 3)
    @ColumnWidth(20)
    private String folderName;
    
    /**
     * 创建时间
     */
    @ExcelProperty(value = "创建时间", index = 4)
    @ColumnWidth(20)
    @DateTimeFormat("yyyy-MM-dd HH:mm:ss")
    private Date createTime;
    
    /**
     * 更新时间
     */
    @ExcelProperty(value = "更新时间", index = 5)
    @ColumnWidth(20)
    @DateTimeFormat("yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    public BookmarkItemExcel() {
    }

    public BookmarkItemExcel(String title, String url, String remark, String folderName, Date createTime, Date updateTime) {
        this.title = title;
        this.url = url;
        this.remark = remark;
        this.folderName = folderName;
        this.createTime = createTime;
        this.updateTime = updateTime;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public String getFolderName() {
        return folderName;
    }

    public void setFolderName(String folderName) {
        this.folderName = folderName;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }
} 