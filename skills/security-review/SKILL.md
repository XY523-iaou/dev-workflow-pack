---
name: security-review
description: "Use before committing code that involves auth, user input, database, API calls, crypto, or payments. Scan for vulnerabilities, detect secret leaks. | 提交前使用，扫描安全漏洞和密钥泄露。"
---

# 🛡️ 安全审查

## 概述

在代码进入共享分支之前进行系统安全扫描。重点关注 OWASP Top 10 和常见密钥管理问题。

## 核心原则

**提交之前，安全检查先行。** 密钥一旦推送到远程仓库就已经泄露了。

## 强制安全检查

在提交代码之前，确认：
- [ ] 无硬编码密钥（API 密钥、密码、令牌）
- [ ] 所有用户输入已验证
- [ ] SQL 注入防护（参数化查询）
- [ ] XSS 防护（净化 HTML / 不使用 dangerouslySetInnerHTML）
- [ ] CSRF 保护启用
- [ ] 认证/授权已验证
- [ ] 所有端点有速率限制
- [ ] 错误消息不泄露敏感数据

## 安全审查触发条件

**以下情况必须进行安全审查：**

- 认证或授权代码
- 用户输入处理
- 数据库查询
- 文件系统操作
- 外部 API 调用
- 加密操作
- 支付或金融代码

## 密钥管理

```
❌ 错误: const API_KEY = "sk-abc123..."
✅ 正确: const API_KEY = process.env.API_KEY
```

- 永远不要在源代码中硬编码密钥
- 始终使用环境变量或密钥管理器
- 启动时验证所需的密钥是否存在
- 轮换任何可能已被暴露的密钥

## CSP 配置 (Web)

```text
Content-Security-Policy:
  default-src 'self';
  script-src 'self' 'nonce-{RANDOM}';
  style-src 'self' 'unsafe-inline';
  img-src 'self' data: https:;
  font-src 'self';
  connect-src 'self' https://*.example.com;
  frame-src 'none';
  object-src 'none';
  base-uri 'self';
```

## 安全响应协议

如果发现安全问题：
1. **立即停止**当前工作
2. **评估影响范围**
3. **修复关键问题**再继续
4. **轮换已暴露的密钥**
5. **审查整个代码库**中的类似问题

## 常见漏洞速查

| 漏洞类型 | 检查要点 |
|---------|---------|
| 注入 | 参数化查询、输入净化 |
| 认证失效 | 会话管理、密码强度 |
| 敏感数据暴露 | 加密、传输安全 |
| XXE | XML 解析器配置 |
| 访问控制失效 | 权限检查、CORS |
| 安全配置错误 | 默认配置、补丁 |
| XSS | 输出编码、CSP |
| 不安全的反序列化 | 输入验证 |
