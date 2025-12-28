package com.karrecy.admin.controller.pay;



import cn.dev33.satoken.annotation.SaIgnore;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;

/**
 * 支付回调相关接口
 */
@RestController
@RequestMapping("/notify")
@Slf4j
public class PayNotifyController {

    /**
     * 支付成功回调
     */
    @SaIgnore
    @PostMapping("/payNotify")
    public String paySuccessNotify(@RequestBody String notifyData, HttpServletRequest request) {
        log.info("支付回调已废弃");
        return "success";

    }

    /**
     * 退款成功回调
     */
    @SaIgnore
    @PostMapping("/refundNotify")
    public String refundNotify(@RequestBody String notifyData, HttpServletRequest request) {
        log.info("退款回调已废弃");
        return "success";

    }


}
