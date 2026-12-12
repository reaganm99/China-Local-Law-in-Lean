# 哈密市地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **430 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [哈密市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6)

索引公布日 2025-12-12。

> 第三十七条　本条例自2026年1月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [哈密市养犬管理条例](原文/哈密市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f) | 51 | [第 16 条 · 期限余量](数值规则.lean#L11) |
| [哈密市制定地方性法规条例](原文/哈密市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c) | 66 | [第 45 条 · 期限余量](数值规则.lean#L25) |
| [哈密市历史文化遗产保护条例](原文/哈密市历史文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82) | 30 | [第 8 条 · 期限余量](数值规则.lean#L38) |
| [哈密市城市供热用热管理条例](原文/哈密市城市供热用热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L52) |
| [哈密市城市更新条例](原文/哈密市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6) | 37 | [37](施行日期.lean#L1) |
| [哈密市戈壁生态环境保护条例](原文/哈密市戈壁生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L65) |
| [哈密市文明行为促进条例](原文/哈密市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L78) |
| [哈密市水资源保护条例](原文/哈密市水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6) | 43 | [第 41 条 · 罚款区间](数值规则.lean#L91) |
| [哈密市居家养老服务条例](原文/哈密市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9) | 34 | — |
| [哈密市百里风区公路极端天气防范应对规定](原文/哈密市百里风区公路极端天气防范应对规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6) | 19 | — |
| [哈密市经营主体政务服务条例](原文/哈密市经营主体政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9) | 33 | — |
| [哈密河国家湿地公园保护条例](原文/哈密河国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92) | 23 | — |
