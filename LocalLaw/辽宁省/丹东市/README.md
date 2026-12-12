# 丹东市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 13 件合计 **637 条**，2 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [丹东市草莓产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005)

索引公布日 2026-02-25。

> 第四十五条　本条例自2026年3月1日起施行。

[第 45 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [丹东市草莓产业发展促进条例](原文/丹东市草莓产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005) | 45 | [45](施行日期.lean#L1) |
| [丹东市人民代表大会及其常务委员会立法条例](原文/丹东市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16) | 80 | — |
| [丹东市人民代表大会议事规则](原文/丹东市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399) | 70 | — |
| [丹东市养老服务条例](原文/丹东市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c) | 72 | — |
| [丹东市农村垃圾管理条例](原文/丹东市农村垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8) | 36 | — |
| [丹东市地热水资源保护管理条例](原文/丹东市地热水资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401759769139861a6) | 待核 | — |
| [丹东市城乡规划条例](原文/丹东市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79) | 61 | — |
| [丹东市城市供热条例](原文/丹东市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e) | 53 | — |
| [丹东市城市市容和环境卫生管理条例](原文/丹东市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c8ff270185c90053a70025) | 待核 | — |
| [丹东市文明行为促进条例](原文/丹东市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814) | 46 | — |
| [丹东市机动车停放条例](原文/丹东市机动车停放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02) | 31 | — |
| [丹东市气象灾害防御与气候资源保护开发利用条例](原文/丹东市气象灾害防御与气候资源保护开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c) | 34 | — |
| [丹东市河道管理条例](原文/丹东市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6) | 51 | — |
| [丹东市红色资源保护利用条例](原文/丹东市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0) | 33 | — |
| [丹东鸭绿江口湿地国家级自然保护区管理条例](原文/丹东鸭绿江口湿地国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e) | 25 | — |
