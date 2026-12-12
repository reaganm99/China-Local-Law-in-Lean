# 临沧市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **389 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [临沧市网络餐饮服务食品安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6)

索引公布日 2025-09-28。

> 第十五条　本规定自2026年1月1日起施行。

[第 15 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [临沧市网络餐饮服务食品安全管理规定](原文/临沧市网络餐饮服务食品安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6) | 15 | [15](施行日期.lean#L1) |
| [临沧市人民代表大会及其常务委员会立法条例](原文/临沧市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005) | 58 | — |
| [临沧市南汀河保护管理条例](原文/临沧市南汀河保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e) | 50 | — |
| [临沧市古茶树保护条例](原文/临沧市古茶树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221) | 30 | — |
| [临沧市城乡清洁条例](原文/临沧市城乡清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b) | 47 | — |
| [临沧市城市绿化管理条例](原文/临沧市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c) | 38 | — |
| [临沧市文明行为促进条例](原文/临沧市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766) | 37 | — |
| [临沧市河道采砂管理条例](原文/临沧市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421) | 25 | — |
| [临沧市爱国卫生工作条例](原文/临沧市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a) | 33 | — |
| [临沧市集中式饮用水水源地保护条例](原文/临沧市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a) | 31 | — |
| [临沧市鲁史古镇保护条例](原文/临沧市鲁史古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1) | 25 | — |
