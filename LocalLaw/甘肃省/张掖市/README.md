# 张掖市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **512 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [张掖市城市管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0)

索引公布日 2026-10-20。

> 第三十六条　本条例自2026年10月31日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261031 day

theorem boundary : ¬ started 20261030 ∧ started 20261031 := by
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
| [张掖市城市管理条例](原文/张掖市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0) | 36 | [36](施行日期.lean#L1) |
| [张掖七彩丹霞保护条例](原文/张掖七彩丹霞保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714) | 27 | — |
| [张掖市农田防护林建设管理条例](原文/张掖市农田防护林建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740) | 33 | — |
| [张掖市和美乡村建设条例](原文/张掖市和美乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db) | 55 | — |
| [张掖市地下水管理条例](原文/张掖市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b) | 30 | — |
| [张掖市城市绿化管理条例](原文/张掖市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478) | 38 | — |
| [张掖市城市道路交通管理条例](原文/张掖市城市道路交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691) | 68 | — |
| [张掖市大气污染防治条例](原文/张掖市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362) | 69 | — |
| [张掖市文明行为促进条例](原文/张掖市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5) | 30 | — |
| [张掖市社会信用体系建设促进条例](原文/张掖市社会信用体系建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca) | 56 | — |
| [张掖市立法条例](原文/张掖市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725) | 70 | — |
