# 常德市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **307 条**，0 件条数待核。已开始 12 件，含 31 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [常德市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208)

按索引 2025-10-15 公布版本，2025-10-15 施行。

> 第二十七条　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等通过常德人大网向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 27 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](常德市人民代表大会及其常务委员会制定地方性法规条例.lean#L13)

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

### [常德市住宅小区物业服务监督若干规定](https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a)

索引公布日 2025-04-23。

> 第十二条　本规定自2025年6月1日起施行。

[第 12 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250601 day

theorem boundary : ¬ started 20250531 ∧ started 20250601 := by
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
| [常德市人民代表大会及其常务委员会制定地方性法规条例](原文/常德市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208) | 51 | [27](常德市人民代表大会及其常务委员会制定地方性法规条例.lean#L13) · [第 33 条 · 日数余量](条文补录001.lean#L14) · [第 34 条 · 日数余量](条文补录001.lean#L27) · [第 38 条 · 日数余量](条文补录001.lean#L42) · [第 50 条 · 日数余量](条文补录001.lean#L55) |
| [常德市住宅小区物业服务监督若干规定](原文/常德市住宅小区物业服务监督若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a) | 12 | [第 3 条 · 日数余量](条文补录001.lean#L70) · [第 11 条 · 罚款区间](条文补录001.lean#L86) · [12](施行日期.lean#L1) |
| [常德市住宅小区电动车充电安全管理规定](原文/常德市住宅小区电动车充电安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc) | 5 | [第 4 条 · 罚款区间](数值规则.lean#L11) |
| [常德市养犬管理条例](原文/常德市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904) | 22 | [第 6 条 · 日数余量](条文补录001.lean#L104) · [第 8 条 · 全部条件](条文补录001.lean#L118) · [第 9 条 · 日数余量](条文补录001.lean#L136) · [第 11 条 · 禁止行为](条文补录001.lean#L152) · [第 15 条 · 期限余量](数值规则.lean#L26) · [第 16 条 · 罚款区间](条文补录001.lean#L170) · [第 22 条 · 施行日](条文补录001.lean#L183) |
| [常德市农村村民住房建设管理条例](原文/常德市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382) | 37 | [第 9 条 · 工作日数余量](条文补录001.lean#L196) · [第 15 条 · 任一情形](条文补录001.lean#L210) · [第 18 条 · 期限余量](数值规则.lean#L40) · [第 22 条 · 工作日数余量](条文补录001.lean#L228) · [第 37 条 · 施行日](条文补录001.lean#L242) |
| [常德市城市河湖环境保护条例](原文/常德市城市河湖环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516) | 33 | [第 27 条 · 罚款区间](条文补录001.lean#L255) · [第 28 条 · 罚款区间](条文补录001.lean#L268) · [第 30 条 · 罚款区间](数值规则.lean#L53) |
| [常德市大气污染防治若干规定](原文/常德市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0) | 23 | [第 8 条 · 期限余量](数值规则.lean#L66) |
| [常德市平安建设网格化服务管理条例](原文/常德市平安建设网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814) | 10 | [第 10 条 · 施行日](条文补录001.lean#L282) |
| [常德市文明行为促进条例](原文/常德市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f) | 25 | [第 18 条 · 任一情形](条文补录001.lean#L295) · [第 19 条 · 罚款区间](条文补录001.lean#L312) · [第 21 条 · 罚款区间](数值规则.lean#L81) · [第 25 条 · 施行日](条文补录001.lean#L325) |
| [常德市生活垃圾管理条例](原文/常德市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce) | 35 | [第 30 条 · 罚款区间](条文补录001.lean#L338) · [第 31 条 · 罚款区间](数值规则.lean#L94) |
| [常德市西洞庭湖国际重要湿地保护条例](原文/常德市西洞庭湖国际重要湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f) | 23 | [第 19 条 · 任一情形](条文补录001.lean#L351) |
| [常德市饮用水水源保护条例](原文/常德市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee) | 12 | [第 5 条 · 禁止行为](条文补录001.lean#L369) · [第 6 条 · 禁止行为](条文补录001.lean#L385) · [第 11 条 · 罚款区间](数值规则.lean#L107) |
| [常德市促进合成生物制造产业发展若干规定](原文/常德市促进合成生物制造产业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f) | 19 | — |
