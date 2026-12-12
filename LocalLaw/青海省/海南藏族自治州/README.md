# 海南藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **6 件**。其中 6 件合计 **221 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [海南藏族自治州快递市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea)

索引公布日 2026-10-12。

> 第二十四条　本条例自2026年12月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [海南藏族自治州快递市场管理条例](原文/海南藏族自治州快递市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea) | 24 | [24](施行日期.lean#L1) |
| [海南藏族自治州不可降解塑料制品管理条例](原文/海南藏族自治州不可降解塑料制品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c) | 32 | — |
| [海南藏族自治州人民代表大会及其常务委员会立法条例](原文/海南藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9) | 65 | — |
| [海南藏族自治州促进清洁能源产业发展条例](原文/海南藏族自治州促进清洁能源产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323) | 34 | — |
| [海南藏族自治州城镇集中供热条例](原文/海南藏族自治州城镇集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c) | 38 | — |
| [海南藏族自治州水库库区管理条例](原文/海南藏族自治州水库库区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f) | 28 | — |
