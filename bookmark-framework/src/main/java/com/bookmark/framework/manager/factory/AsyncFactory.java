package com.bookmark.framework.manager.factory;

import java.util.TimerTask;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import com.bookmark.common.constant.Constants;
import com.bookmark.common.utils.LogUtils;
import com.bookmark.common.utils.ServletUtils;
import com.bookmark.common.utils.StringUtils;
import com.bookmark.common.utils.ip.AddressUtils;
import com.bookmark.common.utils.ip.IpUtils;
import com.bookmark.common.utils.spring.SpringUtils;
import com.bookmark.system.domain.SysLogininfor;
import com.bookmark.system.domain.SysOperLog;
import com.bookmark.system.service.ISysLogininforService;
import com.bookmark.system.service.ISysOperLogService;
import com.bookmark.framework.web.service.SysMailService;
import com.bookmark.common.core.domain.entity.SysUser;
import com.bookmark.system.service.ISysUserService;
import eu.bitwalker.useragentutils.UserAgent;

/**
 * 异步工厂（产生任务用）
 * 
 * @author ruoyi
 */
public class AsyncFactory
{
    private static final Logger sys_user_logger = LoggerFactory.getLogger("sys-user");

    /**
     * 记录登录信息
     * 
     * @param username 用户名
     * @param status 状态
     * @param message 消息
     * @param args 列表
     * @return 任务task
     */
    public static TimerTask recordLogininfor(final String username, final String status, final String message,
            final Object... args)
    {
        final UserAgent userAgent = UserAgent.parseUserAgentString(ServletUtils.getRequest().getHeader("User-Agent"));
        final String ip = IpUtils.getIpAddr();
        return new TimerTask()
        {
            @Override
            public void run()
            {
                String address = AddressUtils.getRealAddressByIP(ip);
                StringBuilder s = new StringBuilder();
                s.append(LogUtils.getBlock(ip));
                s.append(address);
                s.append(LogUtils.getBlock(username));
                s.append(LogUtils.getBlock(status));
                s.append(LogUtils.getBlock(message));
                // 打印信息到日志
                sys_user_logger.info(s.toString(), args);
                // 获取客户端操作系统
                String os = userAgent.getOperatingSystem().getName();
                // 获取客户端浏览器
                String browser = userAgent.getBrowser().getName();
                // 封装对象
                SysLogininfor logininfor = new SysLogininfor();
                logininfor.setUserName(username);
                logininfor.setIpaddr(ip);
                logininfor.setLoginLocation(address);
                logininfor.setBrowser(browser);
                logininfor.setOs(os);
                logininfor.setMsg(message);
                // 日志状态
                if (StringUtils.equalsAny(status, Constants.LOGIN_SUCCESS, Constants.LOGOUT, Constants.REGISTER))
                {
                    logininfor.setStatus(Constants.SUCCESS);
                }
                else if (Constants.LOGIN_FAIL.equals(status))
                {
                    logininfor.setStatus(Constants.FAIL);
                }
                // 插入数据
                SpringUtils.getBean(ISysLogininforService.class).insertLogininfor(logininfor);
            }
        };
    }

    /**
     * 操作日志记录
     * 
     * @param operLog 操作日志信息
     * @return 任务task
     */
    public static TimerTask recordOper(final SysOperLog operLog)
    {
        return new TimerTask()
        {
            @Override
            public void run()
            {
                // 远程查询操作地点
                operLog.setOperLocation(AddressUtils.getRealAddressByIP(operLog.getOperIp()));
                SpringUtils.getBean(ISysOperLogService.class).insertOperlog(operLog);
            }
        };
    }

    /**
     * 发送登录通知邮件
     * 
     * @param username 用户名
     * @param loginIp 登录IP
     * @param loginTime 登录时间
     * @return 任务task
     */
    public static TimerTask sendLoginNotificationEmail(final String username, final String loginIp, final String loginTime)
    {
        return new TimerTask()
        {
            @Override
            public void run()
            {
                try
                {
                    sys_user_logger.info("🚀 开始处理登录邮件通知任务，用户：{}", username);
                    
                    // 获取用户信息
                    ISysUserService userService = SpringUtils.getBean(ISysUserService.class);
                    SysUser user = userService.selectUserByUserName(username);
                    
                    if (user == null) {
                        sys_user_logger.warn("❌ 用户不存在，无法发送登录通知邮件，用户名：{}", username);
                        return;
                    }
                    
                    sys_user_logger.info("✅ 找到用户信息，用户ID：{}，邮箱：{}", user.getUserId(), user.getEmail());
                    
                    if (StringUtils.isEmpty(user.getEmail())) {
                        sys_user_logger.warn("⚠️ 用户邮箱为空，跳过发送登录通知邮件，用户：{}", username);
                        return;
                    }
                    
                    sys_user_logger.info("📧 准备发送登录通知邮件，收件人：{}，登录IP：{}，登录时间：{}", 
                                       user.getEmail(), loginIp, loginTime);
                    
                    // 发送邮件
                    SysMailService mailService = SpringUtils.getBean(SysMailService.class);
                    if (mailService == null) {
                        sys_user_logger.error("❌ 邮件服务未配置，无法发送登录通知");
                        return;
                    }
                    
                    mailService.sendLoginNotification(user.getEmail(), username, loginIp, loginTime);
                    sys_user_logger.info("🎉 登录邮件通知任务处理完成，用户：{}", username);
                }
                catch (Exception e)
                {
                    sys_user_logger.error("❌ 发送登录通知邮件失败，用户：{}，详细错误：", username, e);
                }
            }
        };
    }

}
