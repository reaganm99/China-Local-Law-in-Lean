# 廊坊市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **580 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [廊坊市养老机构管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993)

索引公布日 2026-03-30。

> 第四十六条　本条例自2026年5月1日起施行。

[第 46 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [廊坊市养老机构管理条例](原文/廊坊市养老机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993) | 46 | [46](施行日期.lean#L1) |
| [廊坊市公共卫生服务促进条例](原文/廊坊市公共卫生服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5) | 70 | — |
| [廊坊市养犬管理条例](原文/廊坊市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a) | 34 | — |
| [廊坊市农村人居环境治理条例](原文/廊坊市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463) | 44 | — |
| [廊坊市农村公路条例](原文/廊坊市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00) | 49 | — |
| [廊坊市加强大气污染防治若干规定](原文/廊坊市加强大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2) | 23 | — |
| [廊坊市国土绿化条例](原文/廊坊市国土绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb) | 33 | — |
| [廊坊市市容和环境卫生条例](原文/廊坊市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6) | 47 | — |
| [廊坊市志愿服务促进条例](原文/廊坊市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2) | 42 | — |
| [廊坊市快递市场管理条例](原文/廊坊市快递市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f) | 47 | — |
| [廊坊市教育设施规划建设管理条例](原文/廊坊市教育设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16) | 27 | — |
| [廊坊市文明行为促进条例](原文/廊坊市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073) | 40 | — |
| [廊坊市院前医疗急救服务条例](原文/廊坊市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9) | 56 | — |
| [廊坊市餐厨废弃物管理条例](原文/廊坊市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67) | 22 | — |
