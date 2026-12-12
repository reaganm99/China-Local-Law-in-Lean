# 东营市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **852 条**，0 件条数待核。已开始 17 件，含 52 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [东营市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c)

按索引 2025-03-21 公布版本，2025-03-21 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](东营市制定地方性法规条例.lean#L13)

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

### [东营市城镇容貌和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579)

索引公布日 2026-07-23。

> 第五十二条　本条例自2026年8月15日起施行。

[第 52 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [东营市制定地方性法规条例](原文/东营市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c) | 74 | [42](东营市制定地方性法规条例.lean#L13) |
| [东营市优化营商环境条例](原文/东营市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef) | 45 | [第 8 条 · 工作日数余量](条文补录001.lean#L14) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 45 条 · 施行日](条文补录001.lean#L28) |
| [东营市全民健身条例](原文/东营市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46) | 57 | [第 16 条 · 期限余量](数值规则.lean#L24) · [第 57 条 · 施行日](条文补录001.lean#L41) |
| [东营市养犬管理条例](原文/东营市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016) | 42 | [第 7 条 · 工作日数余量](条文补录001.lean#L54) · [第 10 条 · 日数余量](条文补录001.lean#L69) · [第 14 条 · 期限余量](数值规则.lean#L38) · [第 15 条 · 日数余量](条文补录001.lean#L82) · [第 17 条 · 日数余量](条文补录001.lean#L97) · [第 18 条 · 日数余量](条文补录001.lean#L114) · [第 34 条 · 罚款区间](条文补录001.lean#L133) · [第 35 条 · 罚款区间](条文补录001.lean#L154) · [第 36 条 · 罚款区间](条文补录001.lean#L170) · [第 42 条 · 施行日](条文补录001.lean#L183) |
| [东营市危险废物管理条例](原文/东营市危险废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619) | 40 | [第 36 条 · 罚款区间](条文补录001.lean#L196) · [第 37 条 · 罚款区间](数值规则.lean#L52) |
| [东营市城乡规划条例](原文/东营市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005) | 53 | [第 16 条 · 日数余量](条文补录001.lean#L211) · [第 36 条 · 日数余量](条文补录001.lean#L226) · [第 45 条 · 期限余量](数值规则.lean#L65) · [第 49 条 · 罚款区间](条文补录001.lean#L241) · [第 50 条 · 罚款区间](条文补录001.lean#L254) |
| [东营市城市供水条例](原文/东营市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533) | 56 | [第 13 条 · 日数余量](条文补录001.lean#L267) · [第 20 条 · 禁止行为](条文补录001.lean#L282) · [第 23 条 · 工作日数余量](条文补录001.lean#L303) · [第 28 条 · 期限余量](数值规则.lean#L83) · [第 48 条 · 罚款区间](条文补录001.lean#L317) · [第 49 条 · 罚款区间](条文补录001.lean#L335) · [第 50 条 · 罚款区间](条文补录001.lean#L348) · [第 51 条 · 罚款区间](条文补录001.lean#L364) · [第 52 条 · 罚款区间](条文补录001.lean#L381) · [第 56 条 · 施行日](条文补录001.lean#L394) |
| [东营市城镇容貌和环境卫生管理条例](原文/东营市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579) | 52 | [第 26 条 · 日数余量](条文补录001.lean#L407) · [第 34 条 · 禁止行为](条文补录001.lean#L420) · [第 46 条 · 任一情形](条文补录001.lean#L440) · [第 47 条 · 任一情形](条文补录001.lean#L458) · [第 49 条 · 罚款区间](条文补录001.lean#L473) · [52](施行日期.lean#L1) |
| [东营市大气污染防治条例](原文/东营市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5) | 52 | [第 45 条 · 罚款区间](条文补录001.lean#L486) · [第 46 条 · 罚款区间](条文补录001.lean#L499) · [第 47 条 · 罚款区间](数值规则.lean#L97) · [第 49 条 · 罚款区间](条文补录001.lean#L517) |
| [东营市海上交通安全条例](原文/东营市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380) | 55 | [第 31 条 · 任一情形](条文补录001.lean#L530) · [第 48 条 · 罚款区间](条文补录001.lean#L547) · [第 49 条 · 罚款区间](数值规则.lean#L110) · [第 50 条 · 罚款区间](条文补录001.lean#L560) · [第 55 条 · 施行日](条文补录001.lean#L573) |
| [东营市海岸带保护条例](原文/东营市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L123) · [第 37 条 · 罚款区间](条文补录001.lean#L586) |
| [东营市湿地保护条例](原文/东营市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4) | 40 | [第 37 条 · 罚款区间](条文补录001.lean#L599) · [第 38 条 · 罚款区间](数值规则.lean#L136) · [第 40 条 · 施行日](条文补录001.lean#L612) |
| [东营市爱国卫生条例](原文/东营市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L149) · [第 42 条 · 施行日](条文补录001.lean#L625) |
| [东营市生活垃圾分类管理条例](原文/东营市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9) | 39 | [第 36 条 · 罚款区间](条文补录001.lean#L638) · [第 37 条 · 罚款区间](数值规则.lean#L162) · [第 38 条 · 罚款区间](条文补录001.lean#L651) |
| [东营市社会治理网格化服务管理条例](原文/东营市社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04) | 30 | [第 12 条 · 全部条件](条文补录001.lean#L664) · [第 30 条 · 施行日](条文补录001.lean#L682) |
| [东营市节水控水管理办法](原文/东营市节水控水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82) | 28 | [第 28 条 · 施行日](条文补录001.lean#L695) |
| [东营市黄河三角洲生态保护与修复条例](原文/东营市黄河三角洲生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc) | 63 | [第 61 条 · 罚款区间](数值规则.lean#L175) |
| [东营市文明行为促进条例](原文/东营市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe) | 45 | — |
