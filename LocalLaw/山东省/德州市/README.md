# 德州市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **20 件**。其中 20 件合计 **812 条**，0 件条数待核。已开始 19 件，含 38 条规则和 15 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [德州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691)

按索引 2026-09-29 公布版本，2026-09-29 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等通过德州人大官方网站等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](德州市制定地方性法规条例.lean#L13)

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

### [德州市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f)

索引公布日 2026-05-21。

> 第二十九条　本条例自2026年8月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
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
| [德州市制定地方性法规条例](原文/德州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691) | 73 | [42](德州市制定地方性法规条例.lean#L13) · [第 60 条 · 日数余量](条文补录001.lean#L215) |
| [德州市乐陵金丝小枣保护与发展条例](原文/德州市乐陵金丝小枣保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 41 条 · 施行日](条文补录001.lean#L14) |
| [德州市优化营商环境条例](原文/德州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044) | 49 | [第 49 条 · 施行日](条文补录001.lean#L27) |
| [德州市供热条例](原文/德州市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c) | 62 | [第 15 条 · 日数余量](条文补录001.lean#L40) · [第 56 条 · 罚款区间](数值规则.lean#L26) · [第 57 条 · 罚款区间](条文补录001.lean#L54) · [第 58 条 · 罚款区间](条文补录001.lean#L67) · [第 59 条 · 罚款区间](条文补录001.lean#L80) · [第 62 条 · 施行日](条文补录001.lean#L93) |
| [德州市全民健身条例](原文/德州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e) | 44 | [第 16 条 · 期限余量](数值规则.lean#L39) · [第 44 条 · 施行日](条文补录001.lean#L106) |
| [德州市养犬管理条例](原文/德州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f) | 44 | [第 11 条 · 日数余量](条文补录001.lean#L119) · [第 13 条 · 期限余量](数值规则.lean#L53) · [第 16 条 · 工作日数余量](条文补录001.lean#L136) · [第 18 条 · 任一情形](条文补录001.lean#L150) · [第 39 条 · 罚款区间](条文补录001.lean#L167) · [第 40 条 · 罚款区间](条文补录001.lean#L185) · [第 44 条 · 施行日](条文补录001.lean#L202) |
| [德州市养老服务条例](原文/德州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1) | 72 | [第 68 条 · 罚款区间](数值规则.lean#L67) |
| [德州市反餐饮浪费条例](原文/德州市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L80) · [第 20 条 · 施行日](条文补录001.lean#L228) |
| [德州市城乡供水条例](原文/德州市城乡供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L95) · [第 45 条 · 施行日](条文补录001.lean#L241) |
| [德州市城市绿化条例](原文/德州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052) | 26 | [第 24 条 · 罚款区间](条文补录001.lean#L254) · [第 25 条 · 罚款区间](数值规则.lean#L108) · [第 26 条 · 施行日](条文补录001.lean#L267) |
| [德州市大运河文化遗产保护传承利用条例](原文/德州市大运河文化遗产保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba) | 36 | [第 36 条 · 施行日](条文补录001.lean#L280) |
| [德州市引黄干渠保护条例](原文/德州市引黄干渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a) | 24 | [第 20 条 · 罚款区间](条文补录001.lean#L293) · [第 21 条 · 罚款区间](数值规则.lean#L121) · [第 24 条 · 施行日](条文补录001.lean#L309) |
| [德州市扒鸡保护与发展条例](原文/德州市扒鸡保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e) | 26 | [第 10 条 · 禁止行为](条文补录001.lean#L322) · [第 26 条 · 施行日](条文补录001.lean#L344) |
| [德州市扬尘污染防治条例](原文/德州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef) | 44 | [第 37 条 · 罚款区间](条文补录001.lean#L357) · [第 38 条 · 罚款区间](条文补录001.lean#L370) · [第 39 条 · 罚款区间](条文补录001.lean#L384) · [第 40 条 · 罚款区间](条文补录001.lean#L397) · [第 41 条 · 罚款区间](数值规则.lean#L134) · [第 42 条 · 罚款区间](条文补录001.lean#L410) |
| [德州市文明行为促进条例](原文/德州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f) | 41 | [第 41 条 · 施行日](条文补录001.lean#L423) |
| [德州市文物保护条例](原文/德州市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff) | 41 | [第 17 条 · 禁止行为](条文补录001.lean#L436) · [第 21 条 · 日数余量](条文补录001.lean#L457) · [第 35 条 · 日数余量](条文补录001.lean#L475) · [第 39 条 · 罚款区间](数值规则.lean#L147) |
| [德州市烟花爆竹燃放管理条例](原文/德州市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d) | 23 | [第 19 条 · 罚款区间](条文补录001.lean#L489) · [第 20 条 · 罚款区间](条文补录001.lean#L503) · [第 21 条 · 罚款区间](数值规则.lean#L160) · [第 23 条 · 施行日](条文补录001.lean#L516) |
| [德州市燃气管理条例](原文/德州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f) | 29 | [第 9 条 · 工作日数余量](条文补录001.lean#L529) · [第 28 条 · 罚款区间](条文补录001.lean#L545) · [29](施行日期.lean#L1) |
| [德州市粮食生产促进条例](原文/德州市粮食生产促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba) | 46 | [第 46 条 · 施行日](条文补录001.lean#L560) |
| [德州市生活垃圾分类管理条例](原文/德州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4) | 26 | — |
