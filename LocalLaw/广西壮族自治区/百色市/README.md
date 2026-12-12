# 百色市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 14 件合计 **507 条**，1 件条数待核。已开始 14 件，含 51 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [百色市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc)

按索引 2025-12-09 公布版本，2025-12-09 施行。

> 第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。
> 向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](百色市立法条例.lean#L13)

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

### [百色市德保矮马遗传资源保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81)

索引公布日 2026-04-03。

> 第二十条　本条例自2026年5月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [百色市立法条例](原文/百色市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc) | 82 | [第 25 条 · 日数余量](条文补录001.lean#L634) · [48](百色市立法条例.lean#L13) · [第 58 条 · 日数余量](条文补录001.lean#L648) · [第 60 条 · 日数余量](条文补录001.lean#L662) · [第 71 条 · 日数余量](条文补录001.lean#L677) |
| [百色市万峰湖保护条例](原文/百色市万峰湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5) | 32 | [第 17 条 · 禁止行为](条文补录001.lean#L14) · [第 30 条 · 罚款区间](数值规则.lean#L11) · [第 32 条 · 施行日](条文补录001.lean#L35) |
| [百色市停车场管理条例](原文/百色市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83) | 42 | [第 37 条 · 罚款区间](条文补录001.lean#L48) · [第 38 条 · 罚款区间](数值规则.lean#L25) · [第 39 条 · 罚款区间](条文补录001.lean#L61) · [第 40 条 · 罚款区间](条文补录001.lean#L76) |
| [百色市农贸市场管理条例](原文/百色市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L91) · [第 28 条 · 罚款区间](条文补录001.lean#L104) |
| [百色市右江流域水环境保护条例](原文/百色市右江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df) | 43 | [第 27 条 · 禁止行为](条文补录001.lean#L117) · [第 37 条 · 罚款区间](条文补录001.lean#L136) · [第 38 条 · 罚款区间](条文补录001.lean#L149) · [第 39 条 · 罚款区间](数值规则.lean#L53) · [第 40 条 · 罚款区间](条文补录001.lean#L164) · [第 41 条 · 任一情形](条文补录001.lean#L177) |
| [百色市城市绿化条例](原文/百色市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a) | 36 | [第 13 条 · 期限余量](数值规则.lean#L66) · [第 29 条 · 禁止行为](条文补录001.lean#L194) · [第 31 条 · 罚款区间](条文补录001.lean#L212) · [第 32 条 · 罚款区间](条文补录001.lean#L225) · [第 33 条 · 罚款区间](条文补录001.lean#L238) · [第 34 条 · 罚款区间](条文补录001.lean#L251) · [第 36 条 · 施行日](条文补录001.lean#L266) |
| [百色市市容和环境卫生管理条例](原文/百色市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c) | 43 | [第 22 条 · 禁止行为](条文补录001.lean#L279) · [第 32 条 · 罚款区间](条文补录001.lean#L303) · [第 33 条 · 罚款区间](条文补录001.lean#L316) · [第 34 条 · 罚款区间](条文补录001.lean#L331) · [第 35 条 · 罚款区间](条文补录001.lean#L345) · [第 36 条 · 罚款区间](条文补录001.lean#L358) · [第 37 条 · 罚款区间](数值规则.lean#L80) · [第 38 条 · 罚款区间](条文补录001.lean#L371) · [第 39 条 · 罚款区间](条文补录001.lean#L385) · [第 40 条 · 罚款区间](条文补录001.lean#L398) |
| [百色市德保矮马遗传资源保护与利用条例](原文/百色市德保矮马遗传资源保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81) | 20 | [20](施行日期.lean#L1) |
| [百色市扬尘污染防治条例](原文/百色市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57) | 28 | [第 24 条 · 罚款区间](条文补录001.lean#L414) · [第 25 条 · 罚款区间](条文补录001.lean#L430) · [第 26 条 · 罚款区间](数值规则.lean#L93) |
| [百色市旧石器时代遗址保护条例](原文/百色市旧石器时代遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419) | 32 | [第 16 条 · 禁止行为](条文补录001.lean#L447) · [第 28 条 · 罚款区间](条文补录001.lean#L471) · [第 29 条 · 罚款区间](数值规则.lean#L106) · [第 30 条 · 罚款区间](条文补录001.lean#L484) · [第 31 条 · 任一情形](条文补录001.lean#L497) · [第 32 条 · 施行日](条文补录001.lean#L514) |
| [百色市海绵城市建设管理条例](原文/百色市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9) | 18 | [第 18 条 · 施行日](条文补录001.lean#L527) |
| [百色市澄碧河水库水质保护条例](原文/百色市澄碧河水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0) | 31 | [第 14 条 · 禁止行为](条文补录001.lean#L540) · [第 15 条 · 禁止行为](条文补录001.lean#L556) · [第 16 条 · 禁止行为](条文补录001.lean#L571) · [第 26 条 · 工作日数余量](条文补录001.lean#L587) · [第 27 条 · 任一情形](条文补录001.lean#L601) · [第 28 条 · 罚款区间](条文补录001.lean#L620) · [第 29 条 · 罚款区间](数值规则.lean#L119) |
| [百色市芒果产业发展条例](原文/百色市芒果产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad) | 39 | [第 39 条 · 施行日](条文补录001.lean#L691) |
| [百色市非物质文化遗产保护条例](原文/百色市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779) | 31 | [第 31 条 · 施行日](条文补录001.lean#L704) |
| [百色市百色起义文物保护条例](原文/百色市百色起义文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9e6ea2951) | 待核 | — |
