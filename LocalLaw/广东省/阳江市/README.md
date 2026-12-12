# 阳江市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **434 条**，0 件条数待核。已开始 12 件，含 22 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [阳江市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd)

按索引 2024-12-18 公布版本，2024-12-18 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](阳江市制定地方性法规条例.lean#L13)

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

### [阳江市春砂仁保护发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951)

索引公布日 2026-10-16。

> 第三十二条　本条例自2026年12月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [阳江市制定地方性法规条例](原文/阳江市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd) | 74 | [第 16 条 · 日数余量](条文补录001.lean#L69) · [50](阳江市制定地方性法规条例.lean#L13) · [第 62 条 · 日数余量](条文补录001.lean#L82) · [第 66 条 · 日数余量](条文补录001.lean#L95) |
| [阳江市优化营商环境条例](原文/阳江市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144) | 37 | [第 37 条 · 施行日](条文补录001.lean#L14) |
| [阳江市公园绿地管理条例](原文/阳江市公园绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37) | 35 | [第 32 条 · 罚款区间](条文补录001.lean#L27) · [第 33 条 · 罚款区间](数值规则.lean#L11) |
| [阳江市农村生活垃圾管理条例](原文/阳江市农村生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d) | 26 | [第 24 条 · 任一情形](条文补录001.lean#L41) · [第 26 条 · 施行日](条文补录001.lean#L56) |
| [阳江市城市生活垃圾分类管理条例](原文/阳江市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3) | 34 | [第 29 条 · 罚款区间](条文补录001.lean#L111) · [第 30 条 · 罚款区间](数值规则.lean#L25) · [第 31 条 · 罚款区间](条文补录001.lean#L124) · [第 34 条 · 施行日](条文补录001.lean#L137) |
| [阳江市扬尘污染防治条例](原文/阳江市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L38) · [第 28 条 · 罚款区间](条文补录001.lean#L150) · [第 29 条 · 罚款区间](条文补录001.lean#L163) · [第 31 条 · 罚款区间](条文补录001.lean#L176) · [第 32 条 · 施行日](条文补录001.lean#L193) |
| [阳江市文明行为促进条例](原文/阳江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e) | 36 | [第 36 条 · 施行日](条文补录001.lean#L206) |
| [阳江市春砂仁保护发展条例](原文/阳江市春砂仁保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951) | 32 | [第 27 条 · 罚款区间](条文补录001.lean#L219) · [32](施行日期.lean#L1) |
| [阳江市水产养殖尾水污染防治规定](原文/阳江市水产养殖尾水污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b) | 27 | [第 27 条 · 施行日](条文补录001.lean#L232) |
| [阳江市漠阳江流域水质保护条例](原文/阳江市漠阳江流域水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946) | 46 | [第 43 条 · 罚款区间](条文补录001.lean#L245) · [第 44 条 · 罚款区间](数值规则.lean#L51) · [第 46 条 · 施行日](条文补录001.lean#L258) |
| [阳江市畜禽养殖污染防治条例](原文/阳江市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L64) · [第 32 条 · 任一情形](条文补录001.lean#L271) · [第 33 条 · 罚款区间](条文补录001.lean#L289) · [第 35 条 · 施行日](条文补录001.lean#L304) |
| [阳江市石望铸钱遗址保护条例](原文/阳江市石望铸钱遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763) | 20 | [第 9 条 · 禁止行为](条文补录001.lean#L317) · [第 19 条 · 罚款区间](数值规则.lean#L77) · [第 20 条 · 施行日](条文补录001.lean#L340) |
