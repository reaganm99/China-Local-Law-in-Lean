# 伊春市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **7 件**。其中 7 件合计 **280 条**，0 件条数待核。已开始 4 件，含 3 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [伊春市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf)

索引公布日 2026-07-31。

> 第二十二条　本条例自2026年8月15日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [伊春市人民代表大会及其常务委员会立法条例](原文/伊春市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0) | 81 | [第 61 条 · 期限余量](数值规则.lean#L11) |
| [伊春市城乡规划条例](原文/伊春市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d) | 61 | [第 50 条 · 期限余量](数值规则.lean#L25) |
| [伊春市城市绿化条例](原文/伊春市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L39) |
| [伊春市餐厨废弃物管理条例](原文/伊春市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf) | 22 | [22](施行日期.lean#L1) |
| [伊春市废弃食用菌包污染环境防治条例](原文/伊春市废弃食用菌包污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97) | 22 | — |
| [伊春市文明行为促进条例](原文/伊春市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f) | 33 | — |
| [伊春市红松保护条例](原文/伊春市红松保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3) | 19 | — |
