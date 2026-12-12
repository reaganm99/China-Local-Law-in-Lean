# 肇庆市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 15 件合计 **638 条**，1 件条数待核。已开始 13 件，含 38 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [肇庆市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f)

按索引 2024-06-03 公布版本，2024-06-03 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
> 常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
> 征求意见的情况整理后，可以根据需要印发，作为常务委员会会议审议参阅资料。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](肇庆市制定地方性法规条例.lean#L13)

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

### [肇庆市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323)

索引公布日 2026-06-01。

> 第五十四条　本条例自2026年8月1日起施行。

[第 54 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [肇庆市制定地方性法规条例](原文/肇庆市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f) | 77 | [第 16 条 · 日数余量](条文补录001.lean#L86) · [第 17 条 · 日数余量](条文补录001.lean#L100) · [50](肇庆市制定地方性法规条例.lean#L13) · [第 61 条 · 日数余量](条文补录001.lean#L114) · [第 63 条 · 日数余量](条文补录001.lean#L129) · [第 71 条 · 日数余量](条文补录001.lean#L142) |
| [肇庆市优化营商环境条例](原文/肇庆市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e) | 39 | [第 31 条 · 期限余量](数值规则.lean#L11) |
| [肇庆市供电设施建设与保护条例](原文/肇庆市供电设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c) | 27 | [第 15 条 · 工作日数余量](条文补录001.lean#L14) · [第 16 条 · 期限余量](数值规则.lean#L26) · [第 27 条 · 施行日](条文补录001.lean#L30) |
| [肇庆市养老服务条例](原文/肇庆市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380) | 49 | [第 11 条 · 期限余量](数值规则.lean#L39) · [第 28 条 · 工作日数余量](条文补录001.lean#L43) · [第 49 条 · 施行日](条文补录001.lean#L60) |
| [肇庆市农村人居环境治理条例](原文/肇庆市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027) | 60 | [第 15 条 · 期限余量](数值规则.lean#L53) · [第 16 条 · 工作日数余量](条文补录001.lean#L73) |
| [肇庆市历史文化名城保护条例](原文/肇庆市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f) | 27 | [第 27 条 · 施行日](条文补录001.lean#L155) |
| [肇庆市城市市容和环境卫生管理条例](原文/肇庆市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66) | 43 | [第 22 条 · 禁止行为](条文补录001.lean#L168) · [第 29 条 · 日数余量](条文补录001.lean#L187) · [第 34 条 · 禁止行为](条文补录001.lean#L202) · [第 42 条 · 罚款区间](数值规则.lean#L67) |
| [肇庆市城市生活垃圾分类管理条例](原文/肇庆市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L85) · [第 43 条 · 罚款区间](条文补录001.lean#L219) · [第 44 条 · 罚款区间](条文补录001.lean#L232) |
| [肇庆市扬尘污染防治条例](原文/肇庆市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42) | 41 | [第 32 条 · 罚款区间](数值规则.lean#L98) · [第 33 条 · 罚款区间](条文补录001.lean#L245) · [第 34 条 · 罚款区间](条文补录001.lean#L258) · [第 35 条 · 罚款区间](条文补录001.lean#L272) · [第 36 条 · 罚款区间](条文补录001.lean#L285) · [第 37 条 · 罚款区间](条文补录001.lean#L298) · [第 38 条 · 罚款区间](条文补录001.lean#L311) · [第 39 条 · 罚款区间](条文补录001.lean#L324) |
| [肇庆市文明行为促进条例](原文/肇庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1) | 44 | [第 44 条 · 施行日](条文补录001.lean#L337) |
| [肇庆市星湖风景名胜区七星岩景区保护管理条例](原文/肇庆市星湖风景名胜区七星岩景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6) | 36 | [第 32 条 · 罚款区间](条文补录001.lean#L350) · [第 33 条 · 罚款区间](条文补录001.lean#L363) · [第 34 条 · 罚款区间](数值规则.lean#L111) · [第 36 条 · 施行日](条文补录001.lean#L376) |
| [肇庆市暴雨灾害防御条例](原文/肇庆市暴雨灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6) | 49 | [第 49 条 · 施行日](条文补录001.lean#L389) |
| [肇庆市燃气管理条例](原文/肇庆市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323) | 54 | [第 11 条 · 日数余量](条文补录001.lean#L402) · [第 17 条 · 日数余量](条文补录001.lean#L416) · [第 18 条 · 工作日数余量](条文补录001.lean#L432) · [第 27 条 · 任一情形](条文补录001.lean#L446) · [第 49 条 · 罚款区间](条文补录001.lean#L462) · [第 50 条 · 罚款区间](条文补录001.lean#L475) · [第 51 条 · 罚款区间](条文补录001.lean#L488) · [54](施行日期.lean#L1) |
| [肇庆古城墙保护条例](原文/肇庆古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830c6547454) | 待核 | — |
| [肇庆市农业水污染防治条例](原文/肇庆市农业水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb) | 23 | — |
| [肇庆市端砚石资源保护条例](原文/肇庆市端砚石资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928) | 23 | — |
