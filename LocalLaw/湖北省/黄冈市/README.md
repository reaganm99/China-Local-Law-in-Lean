# 黄冈市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **532 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [黄冈市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29)

索引公布日 2025-12-12。

> 第三十一条　本条例自2026年3月12日起施行。

[第 31 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260312 day

theorem boundary : ¬ started 20260311 ∧ started 20260312 := by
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
| [黄冈市古树名木保护条例](原文/黄冈市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29) | 31 | [31](施行日期.lean#L1) |
| [黄冈市人民代表大会及其常务委员会立法条例](原文/黄冈市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562) | 66 | — |
| [黄冈市住宅小区物业服务和管理条例](原文/黄冈市住宅小区物业服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e) | 46 | — |
| [黄冈市养犬管理条例](原文/黄冈市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557) | 29 | — |
| [黄冈市养老服务促进条例](原文/黄冈市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711) | 64 | — |
| [黄冈市城市公共交通条例](原文/黄冈市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6) | 49 | — |
| [黄冈市城市市容和环境卫生管理条例](原文/黄冈市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153) | 38 | — |
| [黄冈市文明行为促进条例](原文/黄冈市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a) | 45 | — |
| [黄冈市既有住宅加装电梯条例](原文/黄冈市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0) | 32 | — |
| [黄冈市畜禽养殖污染防治条例](原文/黄冈市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308) | 36 | — |
| [黄冈市白莲河库区水环境保护条例](原文/黄冈市白莲河库区水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb) | 36 | — |
| [黄冈市违法建设治理条例](原文/黄冈市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958) | 31 | — |
| [黄冈市革命遗址遗迹保护条例](原文/黄冈市革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709) | 29 | — |
