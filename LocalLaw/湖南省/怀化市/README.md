# 怀化市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **409 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [怀化市殡葬管理服务若干规定](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8)

索引公布日 2026-01-29。

> 第九条　本规定自2026年3月1日起施行。

[第 9 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [怀化市殡葬管理服务若干规定](原文/怀化市殡葬管理服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8) | 9 | [9](施行日期.lean#L1) |
| [怀化国际陆港建设促进条例](原文/怀化国际陆港建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a) | 24 | — |
| [怀化市人民代表大会及其常务委员会立法条例](原文/怀化市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073) | 48 | — |
| [怀化市传统村落保护条例](原文/怀化市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566) | 26 | — |
| [怀化市住宅物业管理若干规定](原文/怀化市住宅物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921) | 12 | — |
| [怀化市促进快递业发展若干规定](原文/怀化市促进快递业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3) | 16 | — |
| [怀化市城市公园条例](原文/怀化市城市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7) | 38 | — |
| [怀化市城市市容和环境卫生管理条例](原文/怀化市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3) | 48 | — |
| [怀化市平安建设源头治理若干规定](原文/怀化市平安建设源头治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570) | 8 | — |
| [怀化市扬尘污染防治条例](原文/怀化市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b) | 34 | — |
| [怀化市文明行为促进条例](原文/怀化市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6) | 25 | — |
| [怀化市机动车停车条例](原文/怀化市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6) | 35 | — |
| [怀化市村庄规划和村民建房管理条例](原文/怀化市村庄规划和村民建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb) | 22 | — |
| [怀化市柑橘产业高质量发展若干规定](原文/怀化市柑橘产业高质量发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9) | 18 | — |
| [怀化市民族民间医药保护和促进条例](原文/怀化市民族民间医药保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c) | 22 | — |
| [怀化市革命文物保护利用若干规定](原文/怀化市革命文物保护利用若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445) | 12 | — |
| [怀化市鹤中一体化发展促进条例](原文/怀化市鹤中一体化发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1) | 12 | — |
