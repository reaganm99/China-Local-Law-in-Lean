# 云浮市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 13 件合计 **538 条**，2 件条数待核。已开始 12 件，含 36 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [云浮市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6)

按索引 2024-11-01 公布版本，2024-11-01 施行。

> 第四十四条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用书面征求意见、座谈会、论证会、听证会等多种形式。
> 常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](云浮市制定地方性法规条例.lean#L13)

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

### [云浮市暴雨灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132)

索引公布日 2026-04-15。

> 第四十条　本条例自2026年4月15日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260415 day

theorem boundary : ¬ started 20260414 ∧ started 20260415 := by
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
| [云浮市制定地方性法规条例](原文/云浮市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6) | 75 | [44](云浮市制定地方性法规条例.lean#L13) · [第 55 条 · 日数余量](条文补录001.lean#L27) · [第 60 条 · 日数余量](条文补录001.lean#L40) |
| [云浮市全民阅读促进条例](原文/云浮市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241) | 28 | [第 28 条 · 施行日](条文补录001.lean#L14) |
| [云浮市城市市容和环境卫生管理条例](原文/云浮市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d) | 39 | [第 14 条 · 罚款区间](条文补录001.lean#L53) · [第 15 条 · 罚款区间](条文补录001.lean#L68) · [第 17 条 · 罚款区间](条文补录001.lean#L83) · [第 18 条 · 罚款区间](条文补录001.lean#L97) · [第 19 条 · 罚款区间](条文补录001.lean#L112) · [第 21 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 罚款区间](条文补录001.lean#L130) · [第 25 条 · 罚款区间](条文补录001.lean#L144) · [第 29 条 · 罚款区间](条文补录001.lean#L160) · [第 32 条 · 罚款区间](条文补录001.lean#L174) · [第 34 条 · 罚款区间](条文补录001.lean#L190) · [第 36 条 · 罚款区间](条文补录001.lean#L205) · [第 37 条 · 罚款区间](条文补录001.lean#L219) · [第 39 条 · 施行日](条文补录001.lean#L239) |
| [云浮市工业园区高质量发展促进条例](原文/云浮市工业园区高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c) | 34 | [第 34 条 · 施行日](条文补录001.lean#L252) |
| [云浮市排水与污水处理条例](原文/云浮市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423) | 56 | [第 23 条 · 日数余量](条文补录001.lean#L265) · [第 28 条 · 任一情形](条文补录001.lean#L279) · [第 51 条 · 罚款区间](条文补录001.lean#L296) · [第 52 条 · 罚款区间](条文补录001.lean#L309) · [第 53 条 · 罚款区间](数值规则.lean#L28) |
| [云浮市文明行为促进条例](原文/云浮市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L41) · [第 34 条 · 施行日](条文补录001.lean#L322) |
| [云浮市暴雨灾害防御条例](原文/云浮市暴雨灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132) | 40 | [40](施行日期.lean#L1) |
| [云浮市村庄规划建设管理条例](原文/云浮市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094) | 57 | [第 18 条 · 期限余量](数值规则.lean#L54) · [第 22 条 · 禁止行为](条文补录001.lean#L335) · [第 35 条 · 任一情形](条文补录001.lean#L353) · [第 57 条 · 施行日](条文补录001.lean#L373) |
| [云浮市畜禽养殖污染防治条例](原文/云浮市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a) | 34 | [第 29 条 · 罚款区间](数值规则.lean#L68) · [第 31 条 · 任一情形](条文补录001.lean#L386) |
| [云浮市石材生产加工污染防治条例](原文/云浮市石材生产加工污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993) | 41 | [第 31 条 · 罚款区间](条文补录001.lean#L405) · [第 32 条 · 罚款区间](条文补录001.lean#L418) · [第 33 条 · 罚款区间](条文补录001.lean#L431) · [第 34 条 · 罚款区间](条文补录001.lean#L444) · [第 36 条 · 罚款区间](条文补录001.lean#L457) · [第 37 条 · 罚款区间](数值规则.lean#L81) · [第 38 条 · 罚款区间](条文补录001.lean#L471) · [第 39 条 · 罚款区间](条文补录001.lean#L484) |
| [云浮市磨刀山遗址保护条例](原文/云浮市磨刀山遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L94) |
| [云浮市郁南无核黄皮产业促进条例](原文/云浮市郁南无核黄皮产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a) | 34 | [第 34 条 · 施行日](条文补录001.lean#L497) |
| [云浮市优化营商环境条例](原文/云浮市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186df5eea8d6f71) | 待核 | — |
| [云浮市生活垃圾分类管理条例](原文/云浮市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948) | 36 | — |
| [云浮市革命遗址保护条例](原文/云浮市革命遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818895672101889896a21504cf) | 待核 | — |
