# 双鸭山市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 8 件合计 **308 条**，1 件条数待核。已开始 5 件，含 4 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [双鸭山市煤矸石污染环境防治和综合利用条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76)

索引公布日 2025-11-27。

> 第二十九条　本条例自2025年12月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [双鸭山城市综合管理条例](原文/双鸭山城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a) | 55 | [第 52 条 · 罚款区间](数值规则.lean#L11) |
| [双鸭山市人民代表大会及其常务委员会立法条例](原文/双鸭山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d) | 75 | [第 71 条 · 期限余量](数值规则.lean#L24) |
| [双鸭山市住宅物业管理条例](原文/双鸭山市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831) | 43 | [第 27 条 · 期限余量](数值规则.lean#L38) |
| [双鸭山市煤矸石污染环境防治和综合利用条例](原文/双鸭山市煤矸石污染环境防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76) | 29 | [29](施行日期.lean#L1) |
| [双鸭山市餐厨垃圾管理条例](原文/双鸭山市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L53) |
| [双鸭山市中心城区停车管理条例](原文/双鸭山市中心城区停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38) | 28 | — |
| [双鸭山市中心城区山体绿线保护管理条例](原文/双鸭山市中心城区山体绿线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101637161a5172fa7) | 待核 | — |
| [双鸭山市文明行为促进条例](原文/双鸭山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08) | 34 | — |
| [双鸭山市赫哲族鱼皮技艺保护条例](原文/双鸭山市赫哲族鱼皮技艺保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2) | 24 | — |
