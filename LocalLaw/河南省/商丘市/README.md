# 商丘市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **550 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [商丘市黄河故道生态林保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53)

索引公布日 2026-08-19。

> 第十九条　本条例自2026年10月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [商丘市黄河故道生态林保护条例](原文/商丘市黄河故道生态林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53) | 19 | [19](施行日期.lean#L1) |
| [商丘古城保护条例](原文/商丘古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5) | 45 | — |
| [商丘市中小学校幼儿园规划建设条例](原文/商丘市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706) | 42 | — |
| [商丘市中心城区河道保护管理条例](原文/商丘市中心城区河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3) | 23 | — |
| [商丘市人大代表联络站工作条例](原文/商丘市人大代表联络站工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89) | 26 | — |
| [商丘市优化营商环境条例](原文/商丘市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1) | 37 | — |
| [商丘市农田机井沟渠管护条例](原文/商丘市农田机井沟渠管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049) | 22 | — |
| [商丘市城市供水条例](原文/商丘市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db) | 47 | — |
| [商丘市城市市容和环境卫生管理条例](原文/商丘市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090) | 50 | — |
| [商丘市城市扬尘污染防治条例](原文/商丘市城市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28) | 28 | — |
| [商丘市居民住宅区消防安全管理条例](原文/商丘市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943) | 31 | — |
| [商丘市市区饮用水水源保护条例](原文/商丘市市区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087) | 30 | — |
| [商丘市文明行为促进条例](原文/商丘市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15) | 39 | — |
| [商丘市气象灾害防御条例](原文/商丘市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102) | 28 | — |
| [商丘市淮海战役红色资源保护条例](原文/商丘市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71) | 47 | — |
| [商丘市黄河故道湿地保护条例](原文/商丘市黄河故道湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52) | 36 | — |
