# 许昌市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **552 条**，0 件条数待核。已开始 14 件，含 49 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [许昌市政务服务条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42)

2025-10-20公布，自2026-01-01施行。

> 第三十一条　除法律、法规另有规定外，政务服务部门办理政务服务事项不得收取任何费用。依法需要收取费用的，政务服务部门应当公开收费依据和标准，提供现金、银行卡、电子支付等多元化支付方式，并出具合法收费凭证。

[第 31 条 · 全条 · 查看 Lean 形式化](许昌市政务服务条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 对适用本条的政务服务，charge 表示实际收费。
-- 其余命题分别表示法律或法规规定需要收费、收费依据和标准均已公开、
-- 已提供多元支付方式、已出具合法收费凭证。
def meetsFeeRule (charge legalBasis published multiplePayments lawfulReceipt : Prop) : Prop :=
  charge → legalBasis ∧ published ∧ multiplePayments ∧ lawfulReceipt

theorem chargeRequiresLegalBasis
    {charge legalBasis published multiplePayments lawfulReceipt : Prop}
    (compliant : meetsFeeRule charge legalBasis published multiplePayments lawfulReceipt)
    (charged : charge) : legalBasis :=
  (compliant charged).1

example : meetsFeeRule False False False False False := by simp [meetsFeeRule]
example : meetsFeeRule True True True True True := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True True True True False := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True False True True True :=
  fun compliant => chargeRequiresLegalBasis compliant True.intro
```

</details>

### [许昌市电动车停放充电消防安全规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529)

索引公布日 2026-08-17。

> 第十九条　本规定自2026年10月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [许昌市政务服务条例](原文/许昌市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42) | 42 | [31](许昌市政务服务条例.lean#L12) · [第 42 条 · 施行日](条文补录001.lean#L487) |
| [许昌市中心城区河湖水系保护条例](原文/许昌市中心城区河湖水系保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2) | 46 | [第 38 条 · 禁止行为](条文补录001.lean#L14) · [第 40 条 · 罚款区间](条文补录001.lean#L37) · [第 41 条 · 罚款区间](条文补录001.lean#L53) · [第 42 条 · 罚款区间](数值规则.lean#L11) · [第 43 条 · 罚款区间](条文补录001.lean#L72) |
| [许昌市城乡规划条例](原文/许昌市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837) | 52 | [第 15 条 · 日数余量](条文补录001.lean#L87) · [第 33 条 · 期限余量](数值规则.lean#L24) · [第 43 条 · 任一情形](条文补录001.lean#L101) |
| [许昌市城市市容和环境卫生管理条例](原文/许昌市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473) | 54 | [第 26 条 · 禁止行为](条文补录001.lean#L117) · [第 39 条 · 罚款区间](条文补录001.lean#L139) · [第 40 条 · 罚款区间](条文补录001.lean#L154) · [第 41 条 · 罚款区间](条文补录001.lean#L168) · [第 42 条 · 罚款区间](条文补录001.lean#L181) · [第 43 条 · 罚款区间](条文补录001.lean#L194) · [第 44 条 · 罚款区间](条文补录001.lean#L207) · [第 45 条 · 罚款区间](条文补录001.lean#L221) · [第 46 条 · 罚款区间](条文补录001.lean#L234) · [第 48 条 · 罚款区间](条文补录001.lean#L247) · [第 49 条 · 任一情形](条文补录001.lean#L260) · [第 50 条 · 罚款区间](数值规则.lean#L44) · [第 51 条 · 罚款区间](条文补录001.lean#L275) · [第 52 条 · 工作日数余量](条文补录001.lean#L288) |
| [许昌市城市建筑垃圾管理条例](原文/许昌市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646) | 30 | [第 12 条 · 日数余量](条文补录001.lean#L301) · [第 14 条 · 日数余量](条文补录001.lean#L317) · [第 25 条 · 罚款区间](条文补录001.lean#L337) · [第 26 条 · 罚款区间](数值规则.lean#L57) |
| [许昌市城市绿化条例](原文/许昌市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671) | 37 | [第 24 条 · 日数余量](条文补录001.lean#L350) · [第 27 条 · 禁止行为](条文补录001.lean#L371) · [第 30 条 · 罚款区间](条文补录001.lean#L389) · [第 31 条 · 罚款区间](条文补录001.lean#L402) · [第 32 条 · 罚款区间](数值规则.lean#L70) · [第 33 条 · 罚款区间](条文补录001.lean#L415) · [第 34 条 · 罚款区间](条文补录001.lean#L432) |
| [许昌市居民住宅区消防安全管理条例](原文/许昌市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L83) · [第 39 条 · 罚款区间](条文补录001.lean#L448) · [第 40 条 · 罚款区间](条文补录001.lean#L461) · [第 42 条 · 施行日](条文补录001.lean#L474) |
| [许昌市文明行为促进条例](原文/许昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L96) |
| [许昌市电动车停放充电消防安全规定](原文/许昌市电动车停放充电消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529) | 19 | [第 17 条 · 罚款区间](条文补录001.lean#L500) · [19](施行日期.lean#L1) |
| [许昌市科技创新促进条例](原文/许昌市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6) | 27 | [第 25 条 · 任一情形](条文补录001.lean#L514) · [第 27 条 · 施行日](条文补录001.lean#L535) |
| [许昌市贾鲁河保护条例](原文/许昌市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L114) |
| [许昌市钧瓷文化保护和发展条例](原文/许昌市钧瓷文化保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L128) · [第 37 条 · 施行日](条文补录001.lean#L548) |
| [许昌市集中供热条例](原文/许昌市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9) | 42 | [第 8 条 · 工作日数余量](条文补录001.lean#L561) · [第 33 条 · 禁止行为](条文补录001.lean#L574) · [第 40 条 · 罚款区间](数值规则.lean#L141) · [第 42 条 · 施行日](条文补录001.lean#L594) |
| [许昌市餐厨垃圾管理条例](原文/许昌市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768) | 28 | [第 18 条 · 禁止行为](条文补录001.lean#L607) · [第 22 条 · 罚款区间](条文补录001.lean#L626) · [第 23 条 · 罚款区间](数值规则.lean#L154) · [第 24 条 · 罚款区间](条文补录001.lean#L639) |
| [许昌市机动车和非道路移动机械排气污染防治条例](原文/许昌市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8) | 29 | — |
