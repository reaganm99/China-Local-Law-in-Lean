# 萍乡市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 12 件合计 **399 条**，2 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [萍乡市企业科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6)

索引公布日 2025-12-02。

> 第二十四条　本条例自2026年1月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [萍乡市企业科技创新促进条例](原文/萍乡市企业科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6) | 24 | [24](施行日期.lean#L1) |
| [江西武功山风景名胜区——萍乡武功山景区条例](原文/江西武功山风景名胜区——萍乡武功山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fc5c2310651) | 待核 | — |
| [萍乡市城市公园和广场管理条例](原文/萍乡市城市公园和广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653f9423644b4) | 待核 | — |
| [萍乡市城市市容和环境卫生管理条例](原文/萍乡市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad) | 51 | — |
| [萍乡市大气污染协同防治条例](原文/萍乡市大气污染协同防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa) | 20 | — |
| [萍乡市山口岩水库饮用水水源保护条例](原文/萍乡市山口岩水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0) | 29 | — |
| [萍乡市文明行为促进条例](原文/萍乡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480) | 32 | — |
| [萍乡市烟花爆竹燃放管理条例](原文/萍乡市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150) | 17 | — |
| [萍乡市燃气管理条例](原文/萍乡市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413) | 55 | — |
| [萍乡市爱国卫生工作条例](原文/萍乡市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1) | 22 | — |
| [萍乡市电动车管理条例](原文/萍乡市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b) | 32 | — |
| [萍乡市立法条例](原文/萍乡市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36) | 71 | — |
| [萍乡市萍水河—渌水流域协同保护条例](原文/萍乡市萍水河—渌水流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287) | 16 | — |
| [萍乡市雷电灾害防御条例](原文/萍乡市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c) | 30 | — |
