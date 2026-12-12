# 榆林市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **524 条**，0 件条数待核。已开始 13 件，含 39 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [榆林市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743)

按索引 2024-06-04 公布版本，2024-06-04 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](榆林市地方立法条例.lean#L13)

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

### [榆林市陕北民歌保护传承发展条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d)

索引公布日 2025-12-02。

> 第三十二条　本条例自2026年1月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [榆林市地方立法条例](原文/榆林市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743) | 82 | [32](榆林市地方立法条例.lean#L13) · [第 73 条 · 任一情形](条文补录001.lean#L14) · [第 74 条 · 日数余量](条文补录001.lean#L31) · [第 75 条 · 日数余量](条文补录001.lean#L44) |
| [榆林市城镇环境卫生管理条例](原文/榆林市城镇环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda) | 41 | [第 15 条 · 罚款区间](条文补录001.lean#L57) · [第 17 条 · 罚款区间](条文补录001.lean#L71) · [第 26 条 · 禁止行为](条文补录001.lean#L84) · [第 31 条 · 罚款区间](条文补录001.lean#L105) · [第 33 条 · 罚款区间](数值规则.lean#L11) |
| [榆林市城镇生活饮用水二次供水管理条例](原文/榆林市城镇生活饮用水二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303) | 30 | [第 22 条 · 罚款区间](条文补录001.lean#L118) · [第 23 条 · 罚款区间](条文补录001.lean#L131) · [第 24 条 · 罚款区间](条文补录001.lean#L145) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 27 条 · 罚款区间](条文补录001.lean#L158) · [第 30 条 · 施行日](条文补录001.lean#L172) |
| [榆林市扬尘污染防治条例](原文/榆林市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9) | 33 | [第 24 条 · 罚款区间](条文补录001.lean#L185) · [第 25 条 · 罚款区间](条文补录001.lean#L198) · [第 26 条 · 罚款区间](条文补录001.lean#L211) · [第 27 条 · 罚款区间](条文补录001.lean#L224) · [第 28 条 · 罚款区间](条文补录001.lean#L240) · [第 29 条 · 罚款区间](条文补录001.lean#L253) · [第 30 条 · 罚款区间](数值规则.lean#L37) · [第 33 条 · 施行日](条文补录001.lean#L270) |
| [榆林市文明行为促进条例](原文/榆林市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7) | 37 | [第 37 条 · 施行日](条文补录001.lean#L283) |
| [榆林市无定河流域水污染防治条例](原文/榆林市无定河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7) | 70 | [第 57 条 · 罚款区间](条文补录001.lean#L296) · [第 58 条 · 罚款区间](条文补录001.lean#L312) · [第 59 条 · 罚款区间](条文补录001.lean#L325) · [第 60 条 · 罚款区间](条文补录001.lean#L338) · [第 61 条 · 罚款区间](条文补录001.lean#L351) · [第 62 条 · 罚款区间](条文补录001.lean#L374) · [第 63 条 · 罚款区间](数值规则.lean#L50) · [第 64 条 · 罚款区间](条文补录001.lean#L387) · [第 65 条 · 罚款区间](条文补录001.lean#L401) · [第 66 条 · 罚款区间](条文补录001.lean#L414) · [第 67 条 · 罚款区间](条文补录001.lean#L427) |
| [榆林市机动车停车管理条例](原文/榆林市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e) | 40 | [第 21 条 · 任一情形](条文补录001.lean#L444) · [第 36 条 · 罚款区间](数值规则.lean#L63) · [第 40 条 · 施行日](条文补录001.lean#L463) |
| [榆林市气象灾害防御重点单位气象安全管理规定](原文/榆林市气象灾害防御重点单位气象安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935) | 22 | [第 22 条 · 施行日](条文补录001.lean#L476) |
| [榆林市生活垃圾分类管理办法](原文/榆林市生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L80) · [第 27 条 · 罚款区间](条文补录001.lean#L489) · [第 30 条 · 施行日](条文补录001.lean#L509) |
| [榆林市红碱淖国家级自然保护区条例](原文/榆林市红碱淖国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5) | 28 | [第 28 条 · 施行日](条文补录001.lean#L522) |
| [榆林市统万城遗址保护条例](原文/榆林市统万城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990) | 35 | [第 35 条 · 施行日](条文补录001.lean#L535) |
| [榆林市节约用水条例](原文/榆林市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957) | 44 | [第 15 条 · 日数余量](条文补录001.lean#L548) · [第 16 条 · 期限余量](数值规则.lean#L93) · [第 40 条 · 罚款区间](条文补录001.lean#L563) |
| [榆林市陕北民歌保护传承发展条例](原文/榆林市陕北民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d) | 32 | [32](施行日期.lean#L1) |
