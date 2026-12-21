# 问题详情对象接口草案

建议导入名为 `error_problem`。以下为讨论用伪签名，未承诺 K ABI。

```text
make_problem(status, type_uri, title, detail, out_json, meta) -> i64
make_problem_with_instance(status, type_uri, title, detail, instance, out_json, meta) -> i64
is_client_error(status) -> bool
is_server_error(status) -> bool
content_type() -> const u8[:]
default_title(status) -> const u8[:]
problem_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 结构化错误，首个夹具使用「为问题详情对象构造最小有效结构化错误，调用 make_problem。对照组覆盖单层和三层嵌套失败」 |
| 成功 | 返回可追溯诊断，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少位置时仍能读取原始原因 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
