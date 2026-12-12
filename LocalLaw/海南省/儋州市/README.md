# 儋州市地方性法规

[返回海南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **4 件**。其中 4 件合计 **149 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [儋州市优化营商环境若干规定](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4)

索引公布日 2025-10-11。

> 第三十四条　本规定自2025年11月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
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
| [儋州市优化营商环境若干规定](原文/儋州市优化营商环境若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4) | 34 | [34](施行日期.lean#L1) |
| [儋州市制定地方性法规条例](原文/儋州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7) | 66 | [第 52 条 · 期限余量](数值规则.lean#L11) |
| [儋州市东坡文化资源保护利用规定](原文/儋州市东坡文化资源保护利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb) | 21 | — |
| [儋州市矿山生态修复规定](原文/儋州市矿山生态修复规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2) | 28 | — |
