package com.bookmark.web.controller.tool;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.bookmark.common.annotation.Anonymous;
import com.bookmark.common.core.domain.AjaxResult;
import com.bookmark.framework.web.service.SysMailService;
import com.bookmark.common.utils.DateUtils;
import com.bookmark.common.utils.ip.IpUtils;

/**
 * 邮件功能测试控制器
 * 
 * @author ruoyi
 */
@RestController
@RequestMapping("/tool/email")
public class EmailTestController
{
    @Autowired(required = false)
    private SysMailService mailService;

    /**
     * 测试邮件发送功能
     */
    @Anonymous
    @GetMapping("/test")
    public AjaxResult testEmail(@RequestParam String email)
    {
        try
        {
            if (mailService == null)
            {
                return AjaxResult.error("邮件服务未配置或未启用");
            }

            String loginIp = IpUtils.getIpAddr();
            String loginTime = DateUtils.getTime();
            
            mailService.sendLoginNotification(email, "测试用户", loginIp, loginTime);
            
            return AjaxResult.success("测试邮件发送成功，请检查邮箱");
        }
        catch (Exception e)
        {
            return AjaxResult.error("邮件发送失败：" + e.getMessage());
        }
    }

    /**
     * 检查邮件服务状态
     */
    @Anonymous
    @GetMapping("/status")
    public AjaxResult checkStatus()
    {
        AjaxResult result = AjaxResult.success();
        
        if (mailService == null)
        {
            result.put("mailService", "未配置");
            result.put("status", "邮件服务不可用");
        }
        else
        {
            result.put("mailService", "已配置");
            result.put("status", "邮件服务可用");
        }
        
        return result;
    }
}