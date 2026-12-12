# 临汾市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 23 件合计 **907 条**，0 件条数待核。已开始 23 件，含 295 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [临汾市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b)

按索引 2024-04-15 公布版本，2024-04-15 施行。

> 第五十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在临汾人大网等主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](临汾市地方立法条例.lean#L13)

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

### [临汾市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5)

索引公布日 2026-08-08，施行日 2026-08-08。

> 第二条　本条例适用于本市行政区域内集中式饮用水水源的保护和监督管理。
> 本条例所称集中式饮用水水源，是指通过输水管网集中提供饮用水，且供水人口在一千人以上的取水地，包括现用、备用的饮用水水源。

[第 2 条 · 集中式饮用水水源认定 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水水源认定。市域内通过输水管网集中供水且服务至少一千人的取水地，现用和备用均可纳入。 -/
inductive SourceStatus where
  | current | backup | neither

def coveredSource (inCity pipedSupply : Bool) (population : Nat)
    (status : SourceStatus) : Bool :=
  inCity && pipedSupply && decide (1000 ≤ population) &&
    (match status with
    | .current | .backup => true
    | .neither => false)

theorem backupSourceAtPopulationThreshold :
    coveredSource true true 1000 .backup = true := by decide

example : coveredSource true true 1200 .current = true := by decide
example : coveredSource true true 999 .backup = false := by decide
example : coveredSource true false 1200 .current = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府对本行政区域的饮用水水源保护负责，将饮用水水源保护纳入国民经济和社会发展规划、国土空间规划、生态生态环境规划、水生态生态环境规划、相关专项规划。
> 市、县（市、区）人民政府应当建立饮用水水源保护投入和生态补偿机制，将饮用水水源保护经费纳入本级财政预算。

[第 4 条 · 保护经费与机制 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护经费与机制。市、县级人民政府应建立保护投入和生态补偿机制，并将保护经费纳入本级财政预算。 -/
def financingDutiesMet (investmentMechanism compensationMechanism
    includedInLocalBudget : Bool) : Bool :=
  investmentMechanism && compensationMechanism && includedInLocalBudget

theorem mechanismsRequireBudgetProvision :
    financingDutiesMet true true false = false := rfl

example : financingDutiesMet true true true = true := rfl
example : financingDutiesMet true false true = false := rfl
```

</details>

> 第十二条　划定饮用水水源保护区，应当进行充分论证，并公开征求所在地有关单位和村（居）民代表的意见。

[第 12 条 · 保护区划定程序 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区划定程序。划定应充分论证，并公开征求所在地有关单位和村居代表的意见。 -/
def designationProcedureMet (fullyReviewed publicConsultationWithUnits
    publicConsultationWithRepresentatives : Bool) : Bool :=
  fullyReviewed && publicConsultationWithUnits && publicConsultationWithRepresentatives

theorem consultationRequiresResidentRepresentatives :
    designationProcedureMet true true false = false := rfl

example : designationProcedureMet true true true = true := rfl
example : designationProcedureMet false true true = false := rfl
```

</details>

> 第二十三条　在饮用水水源保护区划定前已经依法批准设置的建设项目，因饮用水水源保护区划定或者保护区范围调整需要拆除或者关闭，导致所有者或者经营者的合法权益受到损害的，有关人民政府应当依法予以补偿。

[第 23 条 · 既有项目的补偿条件 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有项目的补偿条件。保护区划定前已依法批准设置的项目，因划定或范围调整需要拆除或关闭并致所有者或经营者合法权益受损时，有关政府应依法补偿。 -/
def compensationRequired (lawfullyApprovedBeforeDesignation dueToDesignation
    dueToBoundaryAdjustment demolitionRequired closureRequired
    ownerRightsHarmed operatorRightsHarmed : Bool) : Bool :=
  lawfullyApprovedBeforeDesignation && (dueToDesignation || dueToBoundaryAdjustment) &&
    (demolitionRequired || closureRequired) && (ownerRightsHarmed || operatorRightsHarmed)

theorem eitherAffectedPartyCanTriggerCompensation (owner operator : Bool) :
    compensationRequired true true false true false owner operator =
      (owner || operator) := rfl

example : compensationRequired true false true false true false true = true := rfl
example : compensationRequired false true false true false true false = false := rfl
example : compensationRequired true true false false true false false = false := rfl
```

</details>

### [临汾市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9)

索引公布日 2026-04-20。

> 第三十六条　本条例自2026年7月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [临汾市地方立法条例](原文/临汾市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b) | 85 | [第 9 条 · 义务](行为规范001.lean#L110) · [第 10 条 · 义务](行为规范001.lean#L114) · [第 17 条 · 义务](行为规范001.lean#L118) · [第 18 条 · 直接负责事项](条文补录801.lean#L41) · [第 20 条 · 分句条件义务](条文补录601.lean#L105) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 29 条 · 主体许可行为](条文补录901.lean#L51) · [第 36 条 · 过半数](条文补录101.lean#L98) · [第 37 条 · 条件许可行为](条文补录901.lean#L64) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 44 条 · 条件义务](条文补录401.lean#L119) · [第 51 条 · 分句条件义务](条文补录601.lean#L131) · [第 52 条 · 条件义务](条文补录401.lean#L132) · [53](临汾市地方立法条例.lean#L13) · [第 59 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 61 条 · 过半数](条文补录101.lean#L111) · [第 63 条 · 日数余量](条文补录001.lean#L70) · [第 65 条 · 日数余量](条文补录001.lean#L83) · [第 66 条 · 条件义务](条文补录401.lean#L145) · [第 69 条 · 任一情形](条文补录001.lean#L98) · [第 73 条 · 日数余量](条文补录001.lean#L113) · [第 81 条 · 义务](行为规范001.lean#L122) · [第 82 条 · 直接负责事项](条文补录801.lean#L56) · [第 84 条 · 义务](行为规范001.lean#L126) |
| [临汾市饮用水水源保护条例](原文/临汾市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5) | 40 | [2](临汾市饮用水水源保护条例.lean#L11) · [4](临汾市饮用水水源保护条例.lean#L34) · [第 6 条 · 村居委员会职责](条文补录701.lean#L157) · [第 7 条 · 并列三项任务](条文补录1101.lean#L286) · [12](临汾市饮用水水源保护条例.lean#L50) · [第 14 条 · 普遍禁止](条文补录701.lean#L170) · [第 15 条 · 并列两项任务](条文补录1101.lean#L299) · [第 16 条 · 并列义务](条文补录401.lean#L314) · [23](临汾市饮用水水源保护条例.lean#L65) · [第 29 条 · 阶段义务](条文补录501.lean#L41) · [第 30 条 · 并列两项任务](条文补录1101.lean#L312) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [第 34 条 · 县级以上职责](条文补录701.lean#L183) · [第 35 条 · 并列两项任务](条文补录1101.lean#L325) |
| [临汾市人民代表大会议事规则](原文/临汾市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9) | 67 | [第 5 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 比例下限](条文补录101.lean#L13) · [第 15 条 · 过半数](条文补录101.lean#L29) · [第 18 条 · 过半数](条文补录101.lean#L45) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 数量下限](条文补录101.lean#L64) · [第 32 条 · 条件许可行为](条文补录901.lean#L12) · [第 36 条 · 数量上限](条文补录101.lean#L76) · [第 45 条 · 数量下限](条文补录101.lean#L87) · [第 53 条 · 条件许可行为](条文补录901.lean#L25) · [第 55 条 · 条件义务](条文补录401.lean#L28) · [第 56 条 · 条件义务](条文补录401.lean#L41) · [第 60 条 · 分句条件义务](条文补录601.lean#L14) |
| [临汾市体育设施建设和管理办法](原文/临汾市体育设施建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8) | 25 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L85) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 17 条 · 分项义务](条文补录301.lean#L30) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 20 条 · 条件义务](条文补录401.lean#L93) · [第 21 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 25 条 · 施行日](条文补录001.lean#L14) |
| [临汾市农村环境卫生综合治理促进条例](原文/临汾市农村环境卫生综合治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934) | 51 | [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 各级职责](条文补录701.lean#L14) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 义务](行为规范001.lean#L23) · [第 18 条 · 分项义务](条文补录301.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L27) · [第 23 条 · 义务](行为规范001.lean#L31) · [第 30 条 · 并列两项任务](条文补录1101.lean#L39) · [第 42 条 · 义务](行为规范001.lean#L35) · [第 44 条 · 义务](行为规范001.lean#L39) · [第 45 条 · 分句条件义务](条文补录601.lean#L53) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L39) |
| [临汾市农村自建房屋质量管理办法](原文/临汾市农村自建房屋质量管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L73) · [第 9 条 · 义务](行为规范001.lean#L92) · [第 13 条 · 分句条件义务](条文补录601.lean#L66) · [第 15 条 · 分句条件义务](条文补录601.lean#L79) · [第 19 条 · 条件禁止](条文补录401.lean#L106) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 26 条 · 罚款区间](条文补录001.lean#L27) · [第 28 条 · 施行日](条文补录001.lean#L44) |
| [临汾市国家湿地公园保护条例](原文/临汾市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337) | 16 | [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L99) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L103) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 16 条 · 施行日](条文补录001.lean#L57) |
| [临汾市城市养犬管理条例](原文/临汾市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d) | 31 | [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 8 条 · 并列义务](条文补录401.lean#L158) · [第 9 条 · 期限余量](数值规则.lean#L37) · [第 13 条 · 日数余量](条文补录001.lean#L127) · [第 15 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 18 条 · 分项义务](条文补录301.lean#L105) · [第 20 条 · 分项义务](条文补录301.lean#L124) · [第 27 条 · 任一情形](条文补录001.lean#L142) · [第 28 条 · 任一情形](条文补录001.lean#L158) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 31 条 · 施行日](条文补录001.lean#L175) |
| [临汾市城市建筑垃圾管理条例](原文/临汾市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf) | 42 | [第 5 条 · 义务](行为规范001.lean#L133) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 9 条 · 义务](行为规范001.lean#L137) · [第 11 条 · 义务](行为规范001.lean#L141) · [第 14 条 · 禁止](行为规范001.lean#L145) · [第 16 条 · 分项义务](条文补录301.lean#L145) · [第 17 条 · 工作日数余量](条文补录001.lean#L188) · [第 18 条 · 义务](行为规范001.lean#L149) · [第 19 条 · 义务](行为规范001.lean#L153) · [第 21 条 · 工作日数余量](条文补录001.lean#L203) · [第 22 条 · 全部条件](条文补录001.lean#L216) · [第 23 条 · 分项义务](条文补录301.lean#L165) · [第 24 条 · 义务](行为规范001.lean#L157) · [第 25 条 · 义务](行为规范001.lean#L161) · [第 26 条 · 义务](行为规范001.lean#L165) · [第 27 条 · 义务](行为规范001.lean#L169) · [第 29 条 · 期限余量](数值规则.lean#L52) · [第 31 条 · 禁止](行为规范001.lean#L173) · [第 32 条 · 全部条件](条文补录001.lean#L233) · [第 36 条 · 罚款区间](条文补录001.lean#L254) · [第 37 条 · 任一情形](条文补录001.lean#L267) · [第 38 条 · 罚款区间](条文补录001.lean#L284) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [临汾市城市生活垃圾分类管理条例](原文/临汾市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9) | 36 | [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L180) · [第 18 条 · 分项义务](条文补录301.lean#L187) · [第 19 条 · 并列三项任务](条文补录1101.lean#L91) · [第 20 条 · 并列三项任务](条文补录1101.lean#L104) · [第 21 条 · 义务](行为规范001.lean#L184) · [第 25 条 · 义务](行为规范001.lean#L188) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 29 条 · 主体权利行使](条文补录901.lean#L77) · [第 31 条 · 罚款区间](条文补录001.lean#L297) · [第 32 条 · 罚款区间](条文补录001.lean#L310) · [第 33 条 · 罚款区间](条文补录001.lean#L323) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [36](施行日期.lean#L1) |
| [临汾市大气污染防治条例](原文/临汾市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d) | 73 | [第 2 条 · 地域和事项](条文补录301.lean#L208) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 7 条 · 义务](行为规范001.lean#L195) · [第 8 条 · 并列两项任务](条文补录1101.lean#L117) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 15 条 · 日数余量](条文补录001.lean#L336) · [第 22 条 · 并列两项任务](条文补录1101.lean#L130) · [第 26 条 · 主体许可行为](条文补录901.lean#L90) · [第 32 条 · 条件义务](条文补录401.lean#L197) · [第 43 条 · 义务](行为规范001.lean#L199) · [第 47 条 · 并列两项任务](条文补录1101.lean#L143) · [第 62 条 · 罚款区间](条文补录001.lean#L350) · [第 65 条 · 罚款区间](条文补录001.lean#L363) · [第 66 条 · 罚款区间](条文补录001.lean#L376) · [第 67 条 · 罚款区间](条文补录001.lean#L389) · [第 68 条 · 罚款区间](条文补录001.lean#L402) · [第 69 条 · 罚款区间](条文补录001.lean#L415) · [第 70 条 · 罚款区间](条文补录001.lean#L428) · [第 71 条 · 罚款区间](条文补录001.lean#L441) · [第 72 条 · 罚款区间](数值规则.lean#L66) |
| [临汾市岩溶泉域水资源保护条例](原文/临汾市岩溶泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa) | 26 | [第 9 条 · 义务](行为规范001.lean#L206) · [第 26 条 · 施行日](条文补录001.lean#L454) |
| [临汾市建筑工程施工扬尘污染防治规定](原文/临汾市建筑工程施工扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 9 条 · 县级以上职责](条文补录701.lean#L79) · [第 16 条 · 禁止](行为规范001.lean#L213) · [第 17 条 · 义务](行为规范001.lean#L217) · [第 18 条 · 任一情形](条文补录001.lean#L467) · [第 19 条 · 罚款区间](条文补录001.lean#L483) · [第 20 条 · 罚款区间](数值规则.lean#L79) |
| [临汾市文明行为促进条例](原文/临汾市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 9 条 · 义务](行为规范001.lean#L224) · [第 10 条 · 义务](行为规范001.lean#L228) · [第 16 条 · 义务](行为规范001.lean#L232) · [第 17 条 · 义务](行为规范001.lean#L236) · [第 18 条 · 义务与禁止](条文补录601.lean#L183) · [第 20 条 · 义务与禁止](条文补录601.lean#L196) · [第 21 条 · 义务](行为规范001.lean#L240) · [第 22 条 · 义务](行为规范001.lean#L244) · [第 25 条 · 并列义务](条文补录401.lean#L210) · [第 30 条 · 条件义务](条文补录401.lean#L223) · [第 44 条 · 任一情形](条文补录001.lean#L496) · [第 45 条 · 任一情形](条文补录001.lean#L512) · [第 46 条 · 罚款区间](数值规则.lean#L92) · [第 47 条 · 罚款上限](条文补录101.lean#L125) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L130) |
| [临汾市文物建筑消防安全管理条例](原文/临汾市文物建筑消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328) | 49 | [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 10 条 · 直接负责事项](条文补录801.lean#L116) · [第 12 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 义务](行为规范001.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L58) · [第 20 条 · 义务](行为规范001.lean#L62) · [第 25 条 · 分项义务](条文补录301.lean#L256) · [第 33 条 · 分项义务](条文补录301.lean#L278) · [第 37 条 · 义务](行为规范001.lean#L66) · [第 38 条 · 职责分工事项](条文补录801.lean#L131) · [第 39 条 · 义务](行为规范001.lean#L70) · [第 40 条 · 义务](行为规范001.lean#L74) · [第 43 条 · 义务](行为规范001.lean#L78) · [第 46 条 · 罚款上限](条文补录101.lean#L136) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L143) |
| [临汾市旅游资源保护和开发办法](原文/临汾市旅游资源保护和开发办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L303) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 13 条 · 分句条件禁止](条文补录601.lean#L209) · [第 18 条 · 期限余量](数值规则.lean#L105) · [第 22 条 · 并列义务](条文补录401.lean#L236) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L169) |
| [临汾市晋西太德塬生态保护条例](原文/临汾市晋西太德塬生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15) | 50 | [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 条件禁止](条文补录401.lean#L249) · [第 13 条 · 并列两项任务](条文补录1101.lean#L156) · [第 14 条 · 条件义务](条文补录401.lean#L262) · [第 16 条 · 并列两项任务](条文补录1101.lean#L169) · [第 17 条 · 义务](行为规范001.lean#L255) · [第 18 条 · 并列两项任务](条文补录1101.lean#L182) · [第 19 条 · 并列三项任务](条文补录1101.lean#L195) · [第 22 条 · 并列三项任务](条文补录1101.lean#L208) · [第 23 条 · 义务](行为规范001.lean#L259) · [第 25 条 · 并列两项任务](条文补录1101.lean#L221) · [第 26 条 · 义务](行为规范001.lean#L263) · [第 27 条 · 并列两项任务](条文补录1101.lean#L234) · [第 28 条 · 义务](行为规范001.lean#L267) · [第 30 条 · 义务](行为规范001.lean#L271) · [第 32 条 · 义务](行为规范001.lean#L275) · [第 33 条 · 义务](行为规范001.lean#L279) · [第 35 条 · 并列四项任务](条文补录1101.lean#L247) · [第 38 条 · 义务](行为规范001.lean#L283) · [第 39 条 · 义务](行为规范001.lean#L287) · [第 41 条 · 义务](行为规范001.lean#L291) · [第 42 条 · 义务](行为规范001.lean#L295) · [第 48 条 · 罚款上限](条文补录101.lean#L147) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 50 条 · 施行日](条文补录001.lean#L528) |
| [临汾市海绵城市建设管理条例](原文/临汾市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d) | 29 | [第 5 条 · 义务](行为规范001.lean#L302) · [第 18 条 · 义务](行为规范001.lean#L306) · [第 19 条 · 义务](行为规范001.lean#L310) · [第 20 条 · 义务](行为规范001.lean#L314) · [第 21 条 · 义务](行为规范001.lean#L318) · [第 24 条 · 义务](行为规范001.lean#L322) · [第 29 条 · 施行日](条文补录001.lean#L541) |
| [临汾市燃煤污染防治规定](原文/临汾市燃煤污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 8 条 · 义务](行为规范001.lean#L329) · [第 12 条 · 义务](行为规范001.lean#L333) · [第 13 条 · 义务](行为规范001.lean#L337) · [第 14 条 · 条件义务](条文补录401.lean#L275) · [第 16 条 · 义务](行为规范001.lean#L341) · [第 19 条 · 并列三项任务](条文补录1101.lean#L260) · [第 28 条 · 罚款区间](数值规则.lean#L119) · [第 29 条 · 罚款区间](条文补录001.lean#L554) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L208) |
| [临汾市电动自行车管理条例](原文/临汾市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L335) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范001.lean#L348) · [第 10 条 · 分项义务](条文补录301.lean#L352) · [第 11 条 · 分项义务](条文补录301.lean#L372) · [第 16 条 · 日数余量](条文补录001.lean#L567) · [第 17 条 · 分句条件义务](条文补录601.lean#L222) · [第 18 条 · 禁止行为](条文补录001.lean#L583) · [第 19 条 · 日数余量](条文补录001.lean#L600) · [第 20 条 · 期限余量](数值规则.lean#L132) · [第 21 条 · 列举情形之一](条文补录301.lean#L391) · [第 22 条 · 义务](行为规范001.lean#L352) · [第 23 条 · 年满周岁](条文补录101.lean#L158) · [第 25 条 · 年满周岁](条文补录101.lean#L169) · [第 27 条 · 禁止行为](条文补录001.lean#L614) · [第 28 条 · 条件下的两项禁止](条文补录601.lean#L235) · [第 30 条 · 条件义务](条文补录401.lean#L288) · [第 32 条 · 分项禁止](条文补录301.lean#L410) · [第 35 条 · 义务](行为规范001.lean#L356) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 47 条 · 施行日](条文补录001.lean#L631) |
| [临汾市禁止燃放烟花爆竹规定](原文/临汾市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e) | 16 | [第 3 条 · 地域和事项](条文补录301.lean#L432) · [第 13 条 · 罚款区间](数值规则.lean#L145) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L234) |
| [临汾市红色文化资源保护传承条例](原文/临汾市红色文化资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8) | 32 | [第 5 条 · 村居委员会职责](条文补录701.lean#L131) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 10 条 · 普遍禁止](条文补录701.lean#L144) · [第 15 条 · 分项义务](条文补录301.lean#L448) · [第 20 条 · 条件义务](条文补录401.lean#L301) · [第 22 条 · 并列两项任务](条文补录1101.lean#L273) · [第 29 条 · 罚款区间](数值规则.lean#L159) · [第 30 条 · 罚款区间](条文补录001.lean#L644) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 32 条 · 施行日](条文补录001.lean#L659) |
| [临汾市非物质文化遗产保护管理办法](原文/临汾市非物质文化遗产保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032) | 26 | [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 22 条 · 法律法规转致](条文补录1001.lean#L260) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 26 条 · 施行日](条文补录001.lean#L672) |
