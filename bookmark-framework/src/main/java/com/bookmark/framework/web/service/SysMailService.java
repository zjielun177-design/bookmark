package com.bookmark.framework.web.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

/**
 * 邮件发送服务
 * 
 * @author ruoyi
 */
@Service
public class SysMailService
{
    private static final Logger log = LoggerFactory.getLogger(SysMailService.class);

    @Autowired(required = false)  // 设置为非必需，避免启动时报错
    private JavaMailSender mailSender;

    @Value("${spring.mail.username:}")
    private String from;

    @Value("${ruoyi.name:RuoYi}")
    private String systemName;

    /**
     * 发送登录通知邮件
     * 
     * @param toEmail 收件人邮箱
     * @param username 用户名
     * @param loginIp 登录IP
     * @param loginTime 登录时间
     */
    public void sendLoginNotification(String toEmail, String username, String loginIp, String loginTime)
    {
        log.info("开始发送登录通知邮件，收件人：{}，发件人：{}", toEmail, from);
        
        // 检查邮件发送器是否可用
        if (mailSender == null) {
            log.warn("邮件发送器未配置，跳过发送登录通知邮件");
            return;
        }
        
        if (from == null || from.trim().isEmpty()) {
            log.warn("发件人邮箱未配置，跳过发送登录通知邮件");
            return;
        }

        try
        {
            log.info("创建邮件消息，发件人：{}，收件人：{}", from, toEmail);
            
            SimpleMailMessage message = new SimpleMailMessage();
            message.setFrom(from);
            message.setTo(toEmail);
            message.setSubject(systemName + " - 登录通知");
            
            StringBuilder content = new StringBuilder();
            content.append("尊敬的用户 ").append(username).append("：\n\n");
            content.append("您的账户于 ").append(loginTime).append(" 成功登录系统。\n\n");
            content.append("登录信息：\n");
            content.append("登录IP：").append(loginIp).append("\n");
            content.append("登录时间：").append(loginTime).append("\n\n");
            content.append("如果这不是您本人的操作，请立即联系系统管理员。\n\n");
            content.append("此邮件由系统自动发送，请勿回复。\n\n");
            content.append("——————————————————————\n");
            content.append(systemName).append(" 系统");
            
            message.setText(content.toString());
            
            log.info("邮件内容已准备完成，开始发送...");
            mailSender.send(message);
            log.info("✅ 登录通知邮件发送成功！收件人：{}", toEmail);
        }
        catch (Exception e)
        {
            log.error("❌ 登录通知邮件发送失败！收件人：{}，详细错误：", toEmail, e);
            log.error("错误类型：{}，错误消息：{}", e.getClass().getSimpleName(), e.getMessage());
            if (e.getCause() != null) {
                log.error("根本原因：{}", e.getCause().getMessage());
            }
        }
    }
}