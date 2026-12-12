# 鸡西市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **297 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [鸡西市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d)

索引公布日 2024-08-28。

> 第三十七条　本条例自2024年10月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241001 day

theorem boundary : ¬ started 20240930 ∧ started 20241001 := by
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
| [鸡西市养犬管理条例](原文/鸡西市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d) | 37 | [37](施行日期.lean#L1) |
| [鸡西市人民代表大会及其常务委员会立法条例](原文/鸡西市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e) | 71 | — |
| [鸡西市城市二次供水管理条例](原文/鸡西市城市二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b) | 29 | — |
| [鸡西市城市公园管理条例](原文/鸡西市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5) | 36 | — |
| [鸡西市城市市容和环境卫生管理条例](原文/鸡西市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1) | 44 | — |
| [鸡西市文明祭祀条例](原文/鸡西市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379) | 16 | — |
| [鸡西市文明行为促进条例](原文/鸡西市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc) | 17 | — |
| [鸡西市煤矸石污染环境防治和综合利用条例](原文/鸡西市煤矸石污染环境防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8) | 29 | — |
| [鸡西市防御雷电灾害管理条例](原文/鸡西市防御雷电灾害管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef) | 18 | — |
