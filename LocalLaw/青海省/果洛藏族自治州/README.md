# 果洛藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **3 件**。其中 3 件合计 **155 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [果洛藏族自治州全域无垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee)

索引公布日 2026-08-20。

> 第三十七条　本条例自2026年9月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [果洛藏族自治州人民代表大会及其常务委员会立法条例](原文/果洛藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6) | 68 | [第 58 条 · 期限余量](数值规则.lean#L11) |
| [果洛藏族自治州全域无垃圾管理条例](原文/果洛藏族自治州全域无垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee) | 37 | [37](施行日期.lean#L1) |
| [果洛藏族自治州促进藏医药发展条例](原文/果洛藏族自治州促进藏医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f) | 50 | — |
