# 鹤壁市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **637 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [鹤壁市居家社区养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995)

索引公布日 2024-12-23。

> 第二十七条　本条例自2025年3月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250301 day

theorem boundary : ¬ started 20250228 ∧ started 20250301 := by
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
| [鹤壁市居家社区养老服务促进条例](原文/鹤壁市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995) | 27 | [27](施行日期.lean#L1) |
| [鹤壁市传统村落保护条例](原文/鹤壁市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62) | 24 | — |
| [鹤壁市公园管理条例](原文/鹤壁市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c) | 28 | — |
| [鹤壁市农村人居环境治理条例](原文/鹤壁市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444) | 29 | — |
| [鹤壁市卫河保护条例](原文/鹤壁市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405) | 44 | — |
| [鹤壁市地下水保护条例](原文/鹤壁市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e) | 29 | — |
| [鹤壁市地方立法条例](原文/鹤壁市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4) | 62 | — |
| [鹤壁市城市市容和环境卫生管理条例](原文/鹤壁市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413) | 51 | — |
| [鹤壁市城市生活垃圾分类管理条例](原文/鹤壁市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589) | 24 | — |
| [鹤壁市大气污染防治条例](原文/鹤壁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02) | 59 | — |
| [鹤壁市循环经济生态城市建设条例](原文/鹤壁市循环经济生态城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6) | 53 | — |
| [鹤壁市文明行为促进条例](原文/鹤壁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c) | 41 | — |
| [鹤壁市民营企业权益保护条例](原文/鹤壁市民营企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc) | 28 | — |
| [鹤壁市浚县古城保护条例](原文/鹤壁市浚县古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463) | 41 | — |
| [鹤壁市淇河保护条例](原文/鹤壁市淇河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281) | 31 | — |
| [鹤壁市电动自行车管理条例](原文/鹤壁市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a) | 21 | — |
| [鹤壁市社会治安综合治理条例](原文/鹤壁市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f) | 23 | — |
| [鹤壁市辛村遗址保护条例](原文/鹤壁市辛村遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19) | 22 | — |
