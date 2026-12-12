# 玉林市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **567 条**，0 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [玉林市立法条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f)

按索引 2025-08-09 公布版本，2025-08-09 施行。

> 第五十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在玉林人大网、新闻媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于三十日。
> 向社会公开征求意见的情况，由常务委员会法制工作机构收集并研究处理。

[第 51 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](玉林市立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [玉林市文化和旅游融合发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d)

索引公布日 2026-06-09。

> 第三十四条　本条例自2026年10月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [玉林市立法条例](原文/玉林市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f) | 86 | [51](玉林市立法条例.lean#L13) |
| [玉林市九洲江流域水质保护条例](原文/玉林市九洲江流域水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78) | 55 | [第 49 条 · 罚款区间](数值规则.lean#L11) |
| [玉林市传统村落保护条例](原文/玉林市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c) | 46 | [第 17 条 · 期限余量](数值规则.lean#L24) |
| [玉林市北流河流域生态环境保护条例](原文/玉林市北流河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L37) |
| [玉林市南流江流域水环境保护条例](原文/玉林市南流江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L51) |
| [玉林市城市市容和环境卫生管理条例](原文/玉林市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb) | 66 | [第 60 条 · 罚款区间](数值规则.lean#L64) |
| [玉林市城市绿化条例](原文/玉林市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L77) |
| [玉林市文化和旅游融合发展促进条例](原文/玉林市文化和旅游融合发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d) | 34 | [34](施行日期.lean#L1) |
| [玉林市法治乡村建设促进条例](原文/玉林市法治乡村建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196) | 22 | [第 10 条 · 期限余量](数值规则.lean#L90) |
| [玉林市禁止生产销售使用含磷洗涤用品条例](原文/玉林市禁止生产销售使用含磷洗涤用品条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8) | 18 | [第 14 条 · 罚款区间](数值规则.lean#L105) |
| [玉林市秸秆露天禁烧和综合利用管理条例](原文/玉林市秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L121) |
| [玉林市绩效管理条例](原文/玉林市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1) | 34 | [第 14 条 · 期限余量](数值规则.lean#L134) |
| [玉林市苏烟水库饮用水水源保护条例](原文/玉林市苏烟水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L148) |
| [玉林市销售燃放烟花爆竹管理条例](原文/玉林市销售燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L161) |
| [玉林市优化营商环境规定](原文/玉林市优化营商环境规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81) | 19 | — |
