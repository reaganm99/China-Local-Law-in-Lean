# 昌都市地方性法规

[返回西藏自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 9 件合计 **364 条**，1 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [昌都市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784)

索引公布日 2026-07-31。

> 第三十七条　本条例自2026年10月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [昌都市红色资源保护传承条例](原文/昌都市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784) | 37 | [37](施行日期.lean#L1) |
| [昌都市人民代表大会常务委员会讨论决定重大事项的规定](原文/昌都市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a6d4e0770831) | 待核 | — |
| [昌都市地方立法条例](原文/昌都市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1) | 65 | — |
| [昌都市城市绿化条例](原文/昌都市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787) | 33 | — |
| [昌都市市容环境卫生管理条例](原文/昌都市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b) | 69 | — |
| [昌都市文明行为促进条例](原文/昌都市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3) | 36 | — |
| [昌都市河道采砂管理条例](原文/昌都市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9) | 34 | — |
| [昌都市爱国卫生管理条例](原文/昌都市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b) | 34 | — |
| [昌都市芒康盐井古盐田保护条例](原文/昌都市芒康盐井古盐田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477) | 23 | — |
| [昌都市饮用水水源地保护条例](原文/昌都市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f) | 33 | — |
