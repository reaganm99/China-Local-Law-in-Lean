# 大庆市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 475 / 475 个可计条号，其中 465 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [大庆市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第四十五条　经市人民代表大会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以依照本章规定的程序重新提出。

[第 45 条 · 市人民代表大会全体会议表决未通过的地方性法规案 · 查看 Lean 形式化](大庆市人民代表大会及其常务委员会立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会全体会议表决未通过的地方性法规案。提案人认为必须制定的，可以依照本章程序重新提出。 -/
def mayResubmitAfterPlenaryVote (rejectedByPlenaryVote proponentDeemsNecessary : Bool) : Prop :=
  rejectedByPlenaryVote = true ∧ proponentDeemsNecessary = true

theorem plenary_resubmission_eligible
    (proponentDeemsNecessary : Bool) (h : proponentDeemsNecessary = true) :
    mayResubmitAfterPlenaryVote true proponentDeemsNecessary := ⟨rfl, h⟩

example : mayResubmitAfterPlenaryVote true true := by
  unfold mayResubmitAfterPlenaryVote
  decide
example : ¬ mayResubmitAfterPlenaryVote true false := by
  unfold mayResubmitAfterPlenaryVote
  decide
example : ¬ mayResubmitAfterPlenaryVote false true := by
  unfold mayResubmitAfterPlenaryVote
  decide
```

</details>

> 第五十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案修改文稿向相关领域的市人民代表大会代表以及有关部门、组织、专家和基层立法联系点征求意见，并向社会公布征求意见，但经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日，但特殊情况的除外。

[第 59 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](大庆市人民代表大会及其常务委员会立法条例.lean#L13)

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

> 第七十四条　经常务委员会会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以依照本章规定的程序重新提出。

[第 74 条 · 市人大常委会会议表决未通过的地方性法规案 · 查看 Lean 形式化](大庆市人民代表大会及其常务委员会立法条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会会议表决未通过的地方性法规案。提案人认为必须制定的，可以依照本章程序重新提出。 -/
def mayResubmitAfterCommitteeVote (rejectedByCommitteeVote proponentDeemsNecessary : Bool) : Prop :=
  rejectedByCommitteeVote = true ∧ proponentDeemsNecessary = true

theorem committee_resubmission_eligible (rejectedByCommitteeVote : Bool) :
    mayResubmitAfterCommitteeVote rejectedByCommitteeVote true ↔
      rejectedByCommitteeVote = true := by
  simp [mayResubmitAfterCommitteeVote]

example : mayResubmitAfterCommitteeVote true true := by
  unfold mayResubmitAfterCommitteeVote
  decide
example : ¬ mayResubmitAfterCommitteeVote true false := by
  unfold mayResubmitAfterCommitteeVote
  decide
example : ¬ mayResubmitAfterCommitteeVote false true := by
  unfold mayResubmitAfterCommitteeVote
  decide
```

</details>

> 第八十条　地方性法规适用中，如果与部门规章对同一事项的规定不一致，不能确定如何适用时，执行机关应当向市人民代表大会常务委员会及时报告，由市人民代表大会常务委员会履行有关程序，依法报请国务院提出处理意见。

[第 80 条 · 地方性法规适用中与部门规章对同一事项的规定不一致，且不能确定如何适用的情形 · 查看 Lean 形式化](大庆市人民代表大会及其常务委员会立法条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规适用中与部门规章对同一事项的规定不一致，且不能确定如何适用的情形。执行机关须及时报告市人大常委会，由该常委会履行有关程序并依法报请国务院提出处理意见。 -/
def conflictReferralRequired
    (localRegulationInApplication sameMatter inconsistent applicationUndetermined : Bool) : Prop :=
  localRegulationInApplication = true ∧ sameMatter = true ∧ inconsistent = true ∧
    applicationUndetermined = true

theorem unresolved_conflict_triggers_referral (applicationUndetermined : Bool) :
    conflictReferralRequired true true true applicationUndetermined ↔
      applicationUndetermined = true := by
  simp [conflictReferralRequired]

example : conflictReferralRequired true true true true := by
  unfold conflictReferralRequired
  decide
example : ¬ conflictReferralRequired true true true false := by
  unfold conflictReferralRequired
  decide
example : ¬ conflictReferralRequired true false true true := by
  unfold conflictReferralRequired
  decide
```

</details>

### [大庆市安肇新河流域水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7)

索引公布日 2026-05-19，施行日 2026-09-01。

> 第十五条　下列企业事业单位和其他生产经营者应当取得排污许可证，并按照排污许可证的规定和要求排放水污染物：
> （一）直接或者间接向安肇新河流域水体排放工业废水、医疗污水的企业事业单位和其他生产经营者；
> （二）城镇污水集中处理设施的运营单位；
> （三）其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者。

[第 15 条 · 排污许可对象及其排放要求 · 查看 Lean 形式化](大庆市安肇新河流域水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可对象及其排放要求。用直接或间接排入流域水体与工业废水或医疗污水的组合识别第一项，并纳入其余两项许可对象。 -/
def basinPermitApplies
    (directToBasin indirectToBasin industrialWastewater medicalWastewater municipalOperator
      independentlyRegulated : Bool) : Bool :=
  ((directToBasin || indirectToBasin) && (industrialWastewater || medicalWastewater)) ||
    municipalOperator || independentlyRegulated

def basinPermitCompliant (applies hasPermit followsPermit : Bool) : Bool :=
  !applies || (hasPermit && followsPermit)

theorem basinDischargeRequiresPermit
    (direct indirect industrial medical operator regulated hasPermit followsPermit : Bool)
    (reachesBasin : (direct || indirect) = true)
    (listedEffluent : (industrial || medical) = true) :
    basinPermitCompliant (basinPermitApplies direct indirect industrial medical operator regulated)
      hasPermit followsPermit = (hasPermit && followsPermit) := by
  simp [basinPermitApplies, basinPermitCompliant, reachesBasin, listedEffluent]

example : basinPermitCompliant (basinPermitApplies false true true false false false) true true =
    true := by decide
example : basinPermitCompliant (basinPermitApplies false false false false true false) true false =
    false := by decide
```

</details>

> 第三十八条　本条例自2026年9月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [大庆市数据条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca)

索引公布日 2026-04-03，施行日 2026-05-01。

> 第四十七条　任何组织、个人有权对违法个人信息处理活动、非法处理或者非法交易数据等行为向有关部门投诉、举报，收到投诉、举报的部门应当依法及时处理，并将处理结果告知投诉、举报人。

[第 47 条 · 投诉举报处理程序 · 查看 Lean 形式化](大庆市数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理程序。有关部门收到该条所涉投诉或举报，应依法及时处理并告知投诉人或举报人处理结果 -/
def dataComplaintProcedureSatisfied
    (complaintReceived reportReceived promptLawfulHandling outcomeCommunicated : Bool) : Bool :=
  !(complaintReceived || reportReceived) || (promptLawfulHandling && outcomeCommunicated)

theorem complaintHandlingRequiresNotice :
    dataComplaintProcedureSatisfied true false true false = false := by decide

example : dataComplaintProcedureSatisfied false true true true = true := by decide
example : dataComplaintProcedureSatisfied false true false true = false := by decide
```

</details>

> 第五十条　公共管理和服务机构及其工作人员在数据流通交易、应用创新等先行先试工作中出现失误偏差，或者未能实现预期目标，但其工作符合国家和省确定的改革方向，决策程序符合规定，实施程序不违反法律法规的规定，且勤勉尽责、未谋取私利、未损害公共利益的，可以从轻、减轻处理或者免于追究责任。

[第 50 条 · 公共管理和服务机构及其工作人员先行先试的责任处理 · 查看 Lean 形式化](大庆市数据条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共管理和服务机构及其工作人员先行先试的责任处理。先行先试出现失误偏差或未达到预期目标时，满足改革方向、程序、尽责、私利及公共利益条件的，可以从轻、减轻或免予追责 -/
def mayReduceExperimentalResponsibility
    (mistake goalMissed reformAligned decisionCompliant implementationLawful
      diligent noPrivateGain noPublicHarm : Bool) : Bool :=
  (mistake || goalMissed) && reformAligned && decisionCompliant && implementationLawful &&
    diligent && noPrivateGain && noPublicHarm

theorem experimentalReliefRequiresNoPublicHarm (a b c d e f g : Bool) :
    mayReduceExperimentalResponsibility a b c d e f g false = false := by
  simp [mayReduceExperimentalResponsibility]

example : mayReduceExperimentalResponsibility false true true true true true true true = true := by decide
example : mayReduceExperimentalResponsibility true false true true true true false true = false := by decide
```

</details>

### [大庆市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c)

索引公布日 2023-05-10，施行日 2023-07-01。

> 第三十条　在维护公共卫生方面，重点治理下列不文明行为：
> （一）随意倾倒生活垃圾，违反垃圾分类规定；
> （二）随地吐痰、便溺，乱扔烟头、果皮、饮料瓶等废弃物；
> （三）在禁止吸烟场所或者区域内吸烟；
> （四）在树木、建筑物、构筑物、市政设施及地面上乱喷涂、乱刻画、乱张贴；
> （五）在道路及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者吊挂物品。

[第 30 条 · 禁烟场所及区域 · 查看 Lean 形式化](大庆市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所及区域。在禁止吸烟场所或者区域内吸烟属于公共卫生重点治理行为 -/
def smokingTarget (smoking prohibitedArea : Bool) : Bool :=
  smoking && prohibitedArea

theorem smokingInProhibitedArea : smokingTarget true true = true := by decide

example : smokingTarget true true = true := by decide
example : smokingTarget true false = false := by decide
example : smokingTarget false true = false := by decide
```

</details>

> 第四十三条　违反本条例规定实施不文明行为，依法应当给予行政处罚的，由相关行政执法部门依照有关法律、法规的规定，予以处罚。

[第 43 条 · 行政处罚适用前提 · 查看 Lean 形式化](大庆市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚适用前提。违反条例实施不文明行为且依法应当给予行政处罚时由相关执法部门依法处罚 -/
def penaltyRuleApplies (ordinanceViolation legallyPunishable : Bool) : Bool :=
  ordinanceViolation && legallyPunishable

theorem penaltyRequiresLegalGround (violation : Bool) :
    penaltyRuleApplies violation false = false := by
  cases violation <;> decide

example : penaltyRuleApplies true true = true := by decide
example : penaltyRuleApplies true false = false := by decide
```

</details>

### [大庆市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be)

索引公布日 2020-12-28，施行日 2021-03-01。

> 第十九条　住宅小区配建的停车场不能满足业主停车需求的，在不影响消防安全、行人和车辆通行等情况下，经业主依法共同决定，可以统筹利用业主共有场地，增设停车泊位。
> 住宅小区增设停车泊位的，城市管理、自然资源、住房和城乡建设、公安机关交通管理、消防救援等部门应当给予指导。

[第 19 条 · 住宅小区利用业主共有场地增设泊位 · 查看 Lean 形式化](大庆市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区利用业主共有场地增设泊位。配建停车场不足且不影响消防安全、行人和车辆通行等，并经业主依法共同决定时可以增设 -/
def mayAddSharedSpaces (existingInsufficient noAdverseImpact lawfulJointDecision : Bool) : Bool :=
  existingInsufficient && noAdverseImpact && lawfulJointDecision

theorem additionalSpacesRequireJointDecision (insufficient safe : Bool) :
    mayAddSharedSpaces insufficient safe false = false := by
  cases insufficient <;> cases safe <;> decide

example : mayAddSharedSpaces true true true = true := by decide
example : mayAddSharedSpaces true false true = false := by decide
```

</details>

> 第二十一条　举行大型活动或者遇有突发公共事件，公共停车场不能满足公众停车需求的，公安机关交通管理部门会同城市管理部门可以设置用于临时停车的区域。

[第 21 条 · 大型活动和突发公共事件的临时停车区域 · 查看 Lean 形式化](大庆市机动车停车场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型活动和突发公共事件的临时停车区域。举行大型活动或遇突发公共事件，且公共停车场不能满足公众停车需求时，公安交管部门会同城管部门可以设置临时停车区域 -/
def maySetTemporaryArea (majorEvent publicEmergency publicParkingInsufficient : Bool) : Bool :=
  (majorEvent || publicEmergency) && publicParkingInsufficient

theorem temporaryAreaRequiresShortfall (majorEvent emergency : Bool) :
    maySetTemporaryArea majorEvent emergency false = false := by
  cases majorEvent <;> cases emergency <;> decide

example : maySetTemporaryArea true false true = true := by decide
example : maySetTemporaryArea false true true = true := by decide
example : maySetTemporaryArea true true false = false := by decide
```

</details>

> 第四十三条　违反本条例第二十二条第二款规定，擅自施划设置路内停车泊位并收费的，由公安机关交通管理部门责令改正，没收违法所得，并处五千元罚款。
> 擅自施划设置路内停车泊位但未收费，或者擅自调整路内停车泊位的，由公安机关交通管理部门责令限期改正；逾期未改正的，按照擅自施划设置或者调整的停车泊位数，处每个泊位二百元罚款，最高不超过五千元。

[第 43 条 · 未收费擅自施划或擅自调整路内泊位逾期未改正的罚款金额 · 查看 Lean 形式化](大庆市机动车停车场管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未收费擅自施划或擅自调整路内泊位逾期未改正的罚款金额。上述情形逾期未改正时，每个泊位二百元，最高五千元 -/
def overdueParkingFine (spaces : Nat) : Nat :=
  min (200 * spaces) 5000

theorem parkingFineAtCap (spaces : Nat) (enough : 25 ≤ spaces) :
    overdueParkingFine spaces = 5000 := by
  unfold overdueParkingFine
  apply Nat.min_eq_right
  omega

example : overdueParkingFine 24 = 4800 := by decide
example : overdueParkingFine 26 = 5000 := by decide
```

</details>

### [大庆市查处道路非法客运条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322)

索引公布日 2023-11-08，施行日 2024-01-01。

> 第七条　禁止以私人小客车合乘的名义，从事班车客运经营或者巡游出租汽车客运经营。

[第 7 条 · 以私人小客车合乘名义从事两类客运经营 · 查看 Lean 形式化](大庆市查处道路非法客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以私人小客车合乘名义从事两类客运经营。以合乘名义从事班车客运或者巡游出租汽车客运经营受禁止。 -/
def carpoolBusinessProhibited (underCarpoolLabel shuttleBusiness cruisingTaxiBusiness : Bool) : Bool :=
  underCarpoolLabel && (shuttleBusiness || cruisingTaxiBusiness)

theorem carpoolLabelWithoutListedBusiness (shuttleBusiness cruisingTaxiBusiness : Bool)
    (shuttle : shuttleBusiness = false) (taxi : cruisingTaxiBusiness = false) :
    carpoolBusinessProhibited true shuttleBusiness cruisingTaxiBusiness = false := by
  simp [carpoolBusinessProhibited, shuttle, taxi]

example : carpoolBusinessProhibited true false true = true := by decide
example : carpoolBusinessProhibited false true false = false := by decide
```

</details>

> 第八条　禁止巡游出租汽车以外的其他车辆喷涂巡游出租汽车专用或者相类似的车身配色和图案标识，安装专用或者相类似的号牌、营运标识和设施设备，假冒巡游出租汽车。

[第 8 条 · 非巡游出租汽车以仿用标识或设备等方式假冒巡游出租汽车 · 查看 Lean 形式化](大庆市查处道路非法客运条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非巡游出租汽车以仿用标识或设备等方式假冒巡游出租汽车。车辆属于巡游出租汽车以外的其他车辆，并以仿用外观或安装标识、设备的方式假冒巡游出租汽车时，适用本条禁令。 -/
def taxiImitationProhibited (isCruisingTaxi matchingExterior matchingInstallation impersonates : Bool) : Bool :=
  !isCruisingTaxi && impersonates && (matchingExterior || matchingInstallation)

theorem cruisingTaxiOutsideArticle8 (matchingExterior matchingInstallation impersonates : Bool) :
    taxiImitationProhibited true matchingExterior matchingInstallation impersonates = false := by
  simp [taxiImitationProhibited]

example : taxiImitationProhibited false true false true = true := by decide
example : taxiImitationProhibited false true false false = false := by decide
```

</details>

### [大庆市残疾人社会保障条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b)

索引公布日 2026-05-18，施行日 2026-07-01。

> 第十六条　医疗保障部门应当按照国家和省有关规定，对下列人员给予医疗救助：
> （一）最低生活保障家庭中的残疾人；
> （二）最低生活保障边缘家庭中的残疾人；
> （三）纳入特困供养范围的残疾人；
> （四）刚性支出困难家庭中的残疾人；
> （五）其他符合医疗救助身份的残疾人。

[第 16 条 · 医疗保障部门依国家和省有关规定给予医疗救助的人员类别 · 查看 Lean 形式化](大庆市残疾人社会保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗保障部门依国家和省有关规定给予医疗救助的人员类别。残疾人满足低保、低保边缘、特困供养、刚性支出困难家庭或其他符合医疗救助身份中的一项，即属于本条列明的人员范围。 -/
def inMedicalAssistanceGroup
    (disabled minimumLiving marginalMinimum specialHardship rigidExpenseHardship otherEligible : Bool) : Bool :=
  disabled && (minimumLiving || marginalMinimum || specialHardship || rigidExpenseHardship || otherEligible)

theorem disabledPersonInHardshipHouseholdCovered (minimumLiving marginalMinimum specialHardship otherEligible : Bool) :
    inMedicalAssistanceGroup true minimumLiving marginalMinimum specialHardship true otherEligible = true := by
  simp [inMedicalAssistanceGroup, Bool.or_assoc]

example : inMedicalAssistanceGroup true false false false false true = true := by decide
example : inMedicalAssistanceGroup false true false false false false = false := by decide
```

</details>

### [大庆市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4)

索引公布日 2024-08-27，施行日 2024-10-01。

> 第十四条　市住房和城乡建设主管部门负责会同其他有关部门，依法制定海绵城市规划建设、运行维护相关技术导则，完善海绵城市建设的指标体系、设计要点、建设管理流程等。

[第 14 条 · 市住建主管部门的联合制定职责与完善事项 · 查看 Lean 形式化](大庆市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市住建主管部门的联合制定职责与完善事项。市住建主管部门负责会同有关部门依法制定涵盖规划建设和运行维护的导则，并完善列举事项。 -/
structure GuidelineWork where
  housingDepartmentLeads : Bool
  otherDepartmentsCoordinate : Bool
  lawfulPreparation : Bool
  coversPlanningAndConstruction : Bool
  coversOperationAndMaintenance : Bool
  improvesIndicators : Bool
  improvesDesignPoints : Bool
  improvesManagementProcess : Bool

def guidelineDutiesMet (w : GuidelineWork) : Bool :=
  w.housingDepartmentLeads && w.otherDepartmentsCoordinate && w.lawfulPreparation &&
  w.coversPlanningAndConstruction && w.coversOperationAndMaintenance &&
  w.improvesIndicators && w.improvesDesignPoints && w.improvesManagementProcess

theorem guidelines_need_department_coordination (w : GuidelineWork)
    (h : w.otherDepartmentsCoordinate = false) : guidelineDutiesMet w = false := by
  simp [guidelineDutiesMet, h]

example : guidelineDutiesMet ⟨true,true,true,true,true,true,true,true⟩ = true := by decide
example : guidelineDutiesMet ⟨true,true,true,true,false,true,true,true⟩ = false := by decide
```

</details>

> 第十八条　市、县（区）人民政府结合本地实际，统筹规划建设城市冬季冰雪集中堆放场地；根据需要，建设渗滤、外排、贮存、利用等设施，提高对冰雪融水的收集、净化、利用等能力。

[第 18 条 · 市、县（区）政府统筹安排集中堆放场地及按需建设配套设施 · 查看 Lean 形式化](大庆市海绵城市建设管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）政府统筹安排集中堆放场地及按需建设配套设施。统筹规划建设应结合本地实际，列举的融水设施在有需要时建设。 -/
inductive LocalGovernmentLevel where
  | city | county | district | other

def snowSiteDutyApplies : LocalGovernmentLevel → Bool
  | .city | .county | .district => true
  | .other => false

def snowSiteDutiesMet (usesLocalConditions plansAndBuildsSite needsFacilities
    buildsNeededFacilities : Bool) : Bool :=
  usesLocalConditions && plansAndBuildsSite && (!needsFacilities || buildsNeededFacilities)

theorem needed_meltwater_facilities_must_be_provided (localConditions plansSite : Bool) :
    snowSiteDutiesMet localConditions plansSite true false = false := by
  simp [snowSiteDutiesMet]

example : snowSiteDutyApplies .district = true := by decide
example : snowSiteDutyApplies .other = false := by decide
example : snowSiteDutiesMet true true false false = true := by decide
example : snowSiteDutiesMet true true true false = false := by decide
```

</details>

> 第十九条　建设项目相关单位，应当依法履行对建设工程的质量责任和义务，并按照下列要求落实海绵城市设施建设责任：
> （一）建设单位应当在编制项目建议书、可行性研究报告、设计招标文件时，明确海绵城市建设相关要求和内容；组织设计、施工、监理等单位，全面落实海绵城市规划设计要求和技术规范，对建设工程质量负责；在隐蔽建设或者易发生危险的海绵城市设施区域，设置必要的警示标识、监测预警装置；
> （二）设计单位应当按照海绵城市规划设计要求和技术规范，在开展规划方案设计、初步设计和施工图设计时，编制海绵城市专篇；
> （三）施工图设计文件审查机构应当按照海绵城市规划设计要求和技术规范，对海绵城市专篇进行审查；
> （四）施工单位应当按照施工图设计文件、海绵城市规划设计要求和技术规范组织施工；对海绵城市设施建筑材料、建筑构配件和设备进行检验；做好隐蔽建设的海绵城市设施的质量检查和记录；在海绵城市设施隐蔽前，通知建设单位、监理单位到场监督；
> （五）监理单位应当依照法律法规以及施工图设计文件、海绵城市规划设计要求和技术规范、建设工程承包合同、监理合同等实施监理。

[第 19 条 · 参建单位的工程质量、文件、审查、检验记录及监督职责 · 查看 Lean 形式化](大庆市海绵城市建设管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参建单位的工程质量、文件、审查、检验记录及监督职责。按单位匹配列举的职责，隐蔽设施须做质量检查和记录并在隐蔽前通知建设和监理单位；建设单位警示和监测装置仅作为履职事实。 -/
inductive ProjectRole where
  | developer | designer | drawingReviewer | contractor | supervisor

structure ProjectDuties where
  fulfillsLawfulQualityDuties : Bool
  requirementsInProposal : Bool
  requirementsInFeasibilityReport : Bool
  requirementsInTender : Bool
  organizesImplementation : Bool
  assumesProjectQualityResponsibility : Bool
  concealedOrHazardousArea : Bool
  warningAndMonitoringInPlace : Bool
  designFollowsRequirements : Bool
  schemeChapter : Bool
  preliminaryChapter : Bool
  drawingChapter : Bool
  reviewsChapterAgainstRequirements : Bool
  constructionFollowsDocumentsAndStandards : Bool
  inspectsMaterialsComponentsAndEquipment : Bool
  concealedConstruction : Bool
  checksAndRecordsConcealedQuality : Bool
  notifiesDeveloperBeforeConcealment : Bool
  notifiesSupervisorBeforeConcealment : Bool
  supervisionFollowsApplicableRequirements : Bool

def concealmentNoticeMet (d : ProjectDuties) : Bool :=
  d.notifiesDeveloperBeforeConcealment && d.notifiesSupervisorBeforeConcealment

def projectDutiesMet (role : ProjectRole) (d : ProjectDuties) : Bool :=
  d.fulfillsLawfulQualityDuties &&
    (match role with
    | .developer =>
      d.requirementsInProposal && d.requirementsInFeasibilityReport && d.requirementsInTender &&
      d.organizesImplementation && d.assumesProjectQualityResponsibility &&
      (!d.concealedOrHazardousArea || d.warningAndMonitoringInPlace)
    | .designer =>
      d.designFollowsRequirements && d.schemeChapter && d.preliminaryChapter && d.drawingChapter
    | .drawingReviewer => d.reviewsChapterAgainstRequirements
    | .contractor =>
      d.constructionFollowsDocumentsAndStandards && d.inspectsMaterialsComponentsAndEquipment &&
      (!d.concealedConstruction || (d.checksAndRecordsConcealedQuality && concealmentNoticeMet d))
    | .supervisor => d.supervisionFollowsApplicableRequirements)

theorem concealment_notice_requires_supervisor (d : ProjectDuties)
    (h : d.notifiesSupervisorBeforeConcealment = false) : concealmentNoticeMet d = false := by
  simp [concealmentNoticeMet, h]

def compliantConcealedWork : ProjectDuties :=
  ⟨true, true, true, true, true, true, true, true, true, true,
   true, true, true, true, true, true, true, true, true, true⟩

example : projectDutiesMet .contractor compliantConcealedWork = true := by decide
example : projectDutiesMet .contractor
    { compliantConcealedWork with notifiesSupervisorBeforeConcealment := false } = false := by decide
```

</details>

> 第三十五条　本条例下列用语的含义：
> （一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值；
> （二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、公园和绿地、排水设施、停车场中的下列设施：
> 1. 透水铺装、绿色屋顶、下沉式绿地、生物滞留设施、渗透塘、渗井等滞蓄渗透设施；
> 2. 湿塘、蓄水池、雨水罐等集蓄利用设施；
> 3. 调节塘、调节池等调节设施；
> 4. 植草沟、渗管、渗渠等转输设施；
> 5. 植被缓冲带、初期雨水弃流装置、人工土壤渗滤、雨水湿地等净化设施；
> 6. 冰雪融水的渗滤、外排、贮存、利用等设施；
> 7. 具有渗、滞、蓄、净、用、排等功能的其他设施。

[第 35 条 · 年径流总量控制率和海绵城市设施的定义 · 查看 Lean 形式化](大庆市海绵城市建设管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年径流总量控制率和海绵城市设施的定义。将控制年均雨量除以年均总雨量，零分母时不产生比值；按列举类别或具有所列功能的其他设施判定设施范围。 -/
def runoffVolumeControlRate (controlledAnnualMean totalAnnualMean : Rat) : Option Rat :=
  if totalAnnualMean = 0 then none else some (controlledAnnualMean / totalAnnualMean)

inductive FacilityKind where
  | urbanWaterSystem | retentionAndInfiltration | collectionAndReuse | regulation
  | conveyance | purification | snowmelt | other

structure RunoffFunctions where
  infiltrates : Bool
  retains : Bool
  stores : Bool
  purifies : Bool
  reuses : Bool
  discharges : Bool

def isSpongeCityFacility (kind : FacilityKind) (functions : RunoffFunctions) : Bool :=
  match kind with
  | .other =>
    functions.infiltrates || functions.retains || functions.stores ||
    functions.purifies || functions.reuses || functions.discharges
  | _ => true

theorem other_facility_with_discharge_is_covered (functions : RunoffFunctions)
    (h : functions.discharges = true) : isSpongeCityFacility .other functions = true := by
  simp [isSpongeCityFacility, h]

example : runoffVolumeControlRate 25 100 = some (1 / 4) := by decide +kernel
example : runoffVolumeControlRate 25 0 = none := by decide
example : isSpongeCityFacility .urbanWaterSystem ⟨false,false,false,false,false,false⟩ = true := by decide
example : isSpongeCityFacility .other ⟨false,false,false,false,false,false⟩ = false := by decide
```

</details>

### [大庆市物业服务和管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477)

索引公布日 2025-08-11，施行日 2025-11-01。

> 第十七条　管理规约应当对下列主要事项作出规定，对全体业主具有约束力：
> （一）物业的使用、维护和管理；
> （二）物业共用部位和共用设施设备的经营以及收益分配；
> （三）维修资金筹集、管理和使用；
> （四）业主应当履行的义务；
> （五）业主共同利益的维护；
> （六）业主共同管理权的行使；
> （七）违反管理规约应当承担的责任。

[第 17 条 · 管理规约主要事项 · 查看 Lean 形式化](大庆市物业服务和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理规约主要事项。管理规约应当覆盖条文所列七类主要事项 -/
def covenantCoversRequiredMatters
    (useAndMaintenance commonPropertyRevenue repairFunds ownerDuties
      commonInterests jointManagement breachLiability : Bool) : Bool :=
  useAndMaintenance && commonPropertyRevenue && repairFunds && ownerDuties &&
    commonInterests && jointManagement && breachLiability

theorem covenantRequiresBreachLiability (a b c d e f : Bool) :
    covenantCoversRequiredMatters a b c d e f false = false := by
  simp [covenantCoversRequiredMatters]

example : covenantCoversRequiredMatters true true true true true true true = true := by decide
example : covenantCoversRequiredMatters true false true true true true true = false := by decide
```

</details>

> 第二十二条　业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则之日起成立。

[第 22 条 · 首次业主大会会议表决通过管理规约和业主大会议事规则后的成立起点 · 查看 Lean 形式化](大庆市物业服务和管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次业主大会会议表决通过管理规约和业主大会议事规则后的成立起点。同一首次会议须表决通过两项文件，业主大会从该会议日期起成立。以自然数表示有序日期。 -/
def ownersAssemblyEstablished (meetingDay day : Nat)
    (approvedCovenant approvedProcedure : Bool) : Prop :=
  approvedCovenant = true ∧ approvedProcedure = true ∧ meetingDay ≤ day

theorem established_from_first_meeting_day (meetingDay day : Nat) :
    ownersAssemblyEstablished meetingDay day true true ↔ meetingDay ≤ day := by
  simp [ownersAssemblyEstablished]

example : ownersAssemblyEstablished 5 5 true true := by
  unfold ownersAssemblyEstablished
  decide
example : ¬ ownersAssemblyEstablished 5 4 true true := by
  unfold ownersAssemblyEstablished
  decide
example : ¬ ownersAssemblyEstablished 5 5 true false := by
  unfold ownersAssemblyEstablished
  decide
```

</details>

### [大庆市露天市场管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc)

索引公布日 2019-04-30，施行日 2019-06-01。

> 第九条　下列区域不得设置露天市场：
> （一）幼儿园、中小学校园门口道路两侧二百米范围内；
> （二）国家机关、医院、公共交通车站等公众聚集场所周边一百米范围内；
> （三）城市主干路、次干路，交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米范围内；
> （四）休闲广场、城市绿地；
> （五）法律、法规禁止的其他区域。

[第 9 条 · 第一项与第二项 · 查看 Lean 形式化](大庆市露天市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项与第二项。建模校园门口道路两侧与所列公众聚集场所周边的距离限制 -/
def marketSiteBarredByDistance (schoolRoadSide nearPublicVenue : Bool)
    (schoolDistanceM venueDistanceM : Nat) : Prop :=
  (schoolRoadSide = true ∧ schoolDistanceM ≤ 200) ∨
  (nearPublicVenue = true ∧ venueDistanceM ≤ 100)

theorem marketSiteBarredByEitherDistance (schoolDistanceM venueDistanceM : Nat) :
    (schoolDistanceM ≤ 200 → marketSiteBarredByDistance true false schoolDistanceM venueDistanceM) ∧
    (venueDistanceM ≤ 100 → marketSiteBarredByDistance false true schoolDistanceM venueDistanceM) :=
  ⟨fun hSchool => Or.inl ⟨rfl, hSchool⟩, fun hVenue => Or.inr ⟨rfl, hVenue⟩⟩

example : marketSiteBarredByDistance true false 200 101 := by
  unfold marketSiteBarredByDistance
  decide

example : marketSiteBarredByDistance false true 201 100 := by
  unfold marketSiteBarredByDistance
  decide

example : ¬ marketSiteBarredByDistance true true 201 101 := by
  unfold marketSiteBarredByDistance
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [大庆市人民代表大会及其常务委员会立法条例](原文/大庆市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6) | 101 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 13 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 16 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 17 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 可选决策程序](条文补录3101.lean#L12) · [第 20 条 · 主体权利行使](条文补录901.lean#L12) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L24) · [第 26 条 · 任一情形](条文补录001.lean#L14) · [第 27 条 · 明确事项核对](条文补录3001.lean#L25) · [第 28 条 · 及时办理](条文补录1201.lean#L13) · [第 29 条 · 办理程度核对](条文补录2501.lean#L13) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 31 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 33 条 · 可选办理方式](条文补录3101.lean#L26) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 37 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 38 条 · 派员职责核对](条文补录2801.lean#L13) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 43 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 44 条 · 过半数](条文补录101.lean#L13) · [45](大庆市人民代表大会及其常务委员会立法条例.lean#L44) · [第 46 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 48 条 · 条件许可行为](条文补录901.lean#L25) · [第 49 条 · 条件义务](条文补录401.lean#L41) · [第 50 条 · 决定审批主体](条文补录2201.lean#L12) · [第 51 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 52 条 · 并列行为核对](条文补录2301.lean#L12) · [第 53 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 54 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 55 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 56 条 · 阶段义务](条文补录501.lean#L15) · [第 57 条 · 派员职责核对](条文补录2801.lean#L26) · [第 58 条 · 条件许可行为](条文补录901.lean#L38) · [59](大庆市人民代表大会及其常务委员会立法条例.lean#L13) · [第 60 条 · 并列行为核对](条文补录2301.lean#L26) · [第 61 条 · 可选决策程序](条文补录3101.lean#L82) · [第 62 条 · 分项义务](条文补录301.lean#L14) · [第 63 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 64 条 · 条件义务](条文补录401.lean#L54) · [第 65 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 66 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 67 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 69 条 · 阶段义务](条文补录501.lean#L28) · [第 70 条 · 报告报送要求](条文补录2401.lean#L11) · [第 71 条 · 过半数](条文补录101.lean#L27) · [第 72 条 · 可选决策程序](条文补录3101.lean#L110) · [第 73 条 · 可选办理方式](条文补录3101.lean#L124) · [74](大庆市人民代表大会及其常务委员会立法条例.lean#L66) · [第 75 条 · 阶段义务](条文补录501.lean#L41) · [第 76 条 · 及时办理](条文补录1201.lean#L26) · [第 77 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 78 条 · 分项义务](条文补录301.lean#L35) · [第 79 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [80](大庆市人民代表大会及其常务委员会立法条例.lean#L89) · [第 81 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 82 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 83 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 84 条 · 制定编制主体](条文补录2201.lean#L25) · [第 85 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 86 条 · 过半数](条文补录101.lean#L40) · [第 87 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 88 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 89 条 · 工作日数余量](条文补录001.lean#L32) · [第 90 条 · 日数余量](条文补录001.lean#L45) · [第 91 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 92 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 93 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 94 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 95 条 · 主体许可行为](条文补录901.lean#L51) · [第 96 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 97 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 98 条 · 加强工作](条文补录1701.lean#L12) · [第 99 条 · 办理管理主体](条文补录2201.lean#L38) · [第 100 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 101 条 · 何时开始施行](条文补录14201.lean#L14) |
| [大庆市安肇新河流域水污染防治条例](原文/大庆市安肇新河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 7 条 · 阶段义务](条文补录501.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 书面方式](条文补录1201.lean#L39) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 义务](行为规范001.lean#L39) · [第 13 条 · 及时办理](条文补录1201.lean#L52) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [15](大庆市安肇新河流域水污染防治条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L43) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 组织活动](条文补录1701.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 周期办理](条文补录1201.lean#L65) · [第 24 条 · 推进职责核对](条文补录2801.lean#L52) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 26 条 · 加强工作](条文补录1701.lean#L38) · [第 27 条 · 并列两项任务](条文补录1101.lean#L13) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 29 条 · 周期办理](条文补录1201.lean#L78) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 31 条 · 分句条件义务](条文补录601.lean#L40) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 条件义务](条文补录401.lean#L67) · [第 34 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 35 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 36 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 37 条 · 已有规定转致核对](条文补录3301.lean#L26) · [38](施行日期.lean#L1) |
| [大庆市数据条例](原文/大庆市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 加强工作](条文补录1701.lean#L51) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L58) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 会同职责核对](条文补录2801.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L62) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 分句条件义务](条文补录601.lean#L53) · [第 13 条 · 工作日数余量](条文补录001.lean#L59) · [第 14 条 · 义务](行为规范001.lean#L66) · [第 15 条 · 义务](行为规范001.lean#L70) · [第 16 条 · 并列两项任务](条文补录1101.lean#L26) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 法律法规转致](条文补录1001.lean#L13) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 25 条 · 义务](行为规范001.lean#L74) · [第 26 条 · 期限余量](数值规则.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L78) · [第 28 条 · 义务](行为规范001.lean#L82) · [第 29 条 · 义务](行为规范001.lean#L86) · [第 30 条 · 义务](行为规范001.lean#L90) · [第 31 条 · 鼓励事项](条文补录1501.lean#L12) · [第 32 条 · 支持事项](条文补录1501.lean#L26) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 35 条 · 并列两项任务](条文补录1101.lean#L39) · [第 36 条 · 并列三项任务](条文补录1101.lean#L52) · [第 37 条 · 义务](行为规范001.lean#L94) · [第 38 条 · 义务](行为规范001.lean#L98) · [第 39 条 · 并列行为核对](条文补录2301.lean#L40) · [第 40 条 · 法律法规转致](条文补录1001.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L80) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 44 条 · 鼓励事项](条文补录1501.lean#L40) · [第 45 条 · 义务](行为规范001.lean#L102) · [第 46 条 · 支持事项](条文补录1501.lean#L54) · [47](大庆市数据条例.lean#L11) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L12) · [50](大庆市数据条例.lean#L26) · [第 51 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 52 条 · 何时开始施行](条文补录001.lean#L72) |
| [大庆市文明行为促进条例](原文/大庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L71) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L88) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 8 条 · 义务](行为规范001.lean#L109) · [第 9 条 · 义务](行为规范001.lean#L113) · [第 10 条 · 义务](行为规范001.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L121) · [第 12 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 13 条 · 分项义务](条文补录301.lean#L110) · [第 14 条 · 分项义务](条文补录301.lean#L131) · [第 15 条 · 分项义务](条文补录301.lean#L154) · [第 16 条 · 分项义务](条文补录301.lean#L181) · [第 17 条 · 分项义务](条文补录301.lean#L203) · [第 18 条 · 分项义务](条文补录301.lean#L223) · [第 19 条 · 分项义务](条文补录301.lean#L244) · [第 20 条 · 分项义务](条文补录301.lean#L264) · [第 21 条 · 分项义务](条文补录301.lean#L284) · [第 22 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 23 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L47) · [第 24 条 · 分项义务](条文补录301.lean#L306) · [第 25 条 · 分项义务](条文补录301.lean#L326) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 27 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [30](大庆市文明行为促进条例.lean#L11) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 34 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 35 条 · 并列四项任务](条文补录1101.lean#L65) · [第 36 条 · 并列两项任务](条文补录1101.lean#L78) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 38 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 39 条 · 主体权利行使](条文补录901.lean#L64) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 42 条 · 义务](行为规范001.lean#L125) · [43](大庆市文明行为促进条例.lean#L30) · [第 44 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 45 条 · 何时开始施行](条文补录001.lean#L85) |
| [大庆市机动车停车场管理条例](原文/大庆市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 9 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L30) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 12 条 · 转引依据与办理记录](条文补录14802.lean#L10) · [第 13 条 · 及时办理](条文补录1201.lean#L91) · [第 14 条 · 并列两项任务](条文补录1101.lean#L91) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L77) · [19](大庆市机动车停车场管理条例.lean#L11) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [21](大庆市机动车停车场管理条例.lean#L27) · [第 22 条 · 直接负责事项](条文补录801.lean#L86) · [第 23 条 · 分项义务](条文补录301.lean#L346) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 25 条 · 条件许可行为](条文补录901.lean#L77) · [第 26 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 27 条 · 条件义务](条文补录401.lean#L93) · [第 28 条 · 期限余量](数值规则.lean#L25) · [第 29 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 30 条 · 明列事项的承办核对](条文补录14801.lean#L12) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 32 条 · 分句条件义务](条文补录601.lean#L92) · [第 33 条 · 义务](行为规范001.lean#L132) · [第 34 条 · 义务](行为规范001.lean#L136) · [第 35 条 · 直接负责事项](条文补录801.lean#L101) · [第 36 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 38 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 39 条 · 规定要求核对](条文补录1401.lean#L13) · [第 40 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 41 条 · 法律法规转致](条文补录1001.lean#L39) · [第 42 条 · 限期指令核对](条文补录2601.lean#L12) · [43](大庆市机动车停车场管理条例.lean#L43) · [第 44 条 · 罚款区间](条文补录001.lean#L98) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L111) · [第 47 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L29) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 49 条 · 何时开始施行](条文补录001.lean#L131) |
| [大庆市查处道路非法客运条例](原文/大庆市查处道路非法客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L365) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [7](大庆市查处道路非法客运条例.lean#L11) · [8](大庆市查处道路非法客运条例.lean#L27) · [第 9 条 · 义务与禁止](条文补录601.lean#L105) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 11 条 · 任一情形](条文补录001.lean#L144) · [第 12 条 · 义务](行为规范001.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L147) · [第 14 条 · 直接负责事项](条文补录801.lean#L146) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 16 条 · 罚款区间](条文补录001.lean#L163) · [第 17 条 · 罚款区间](数值规则.lean#L44) · [第 18 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 19 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 20 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 21 条 · 何时开始施行](条文补录001.lean#L178) |
| [大庆市残疾人社会保障条例](原文/大庆市残疾人社会保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 10 条 · 主体许可行为](条文补录901.lean#L90) · [第 11 条 · 鼓励事项](条文补录1501.lean#L68) · [第 12 条 · 鼓励事项](条文补录1501.lean#L82) · [第 13 条 · 义务](行为规范001.lean#L154) · [第 14 条 · 数量上限](条文补录101.lean#L54) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [16](大庆市残疾人社会保障条例.lean#L11) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L158) · [第 19 条 · 并列三项任务](条文补录1101.lean#L104) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L162) · [第 24 条 · 条件许可行为](条文补录901.lean#L103) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 26 条 · 义务](行为规范001.lean#L166) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 29 条 · 征求职责核对](条文补录2801.lean#L91) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 31 条 · 法律法规转致](条文补录1001.lean#L52) · [第 32 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 33 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 34 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 35 条 · 何时开始施行](条文补录001.lean#L191) |
| [大庆市海绵城市建设管理条例](原文/大庆市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L382) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L117) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 7 条 · 并列三项任务](条文补录1101.lean#L130) · [第 8 条 · 并列两项任务](条文补录1101.lean#L143) · [第 9 条 · 义务](行为规范001.lean#L173) · [第 10 条 · 层级履行核对](条文补录4701.lean#L58) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L103) · [14](大庆市海绵城市建设管理条例.lean#L11) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [18](大庆市海绵城市建设管理条例.lean#L38) · [19](大庆市海绵城市建设管理条例.lean#L63) · [第 20 条 · 组织职责核对](条文补录2801.lean#L117) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 22 条 · 分句条件义务](条文补录601.lean#L131) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 24 条 · 分项义务](条文补录301.lean#L399) · [第 25 条 · 禁止行为](条文补录001.lean#L204) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 27 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 29 条 · 义务](行为规范001.lean#L177) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 罚款区间](数值规则.lean#L57) · [第 34 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [35](大庆市海绵城市建设管理条例.lean#L128) · [第 36 条 · 何时开始施行](条文补录001.lean#L220) |
| [大庆市物业服务和管理条例](原文/大庆市物业服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L421) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 分项义务](条文补录301.lean#L439) · [第 6 条 · 分项义务](条文补录301.lean#L466) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 8 条 · 分句条件义务](条文补录601.lean#L170) · [第 9 条 · 工作日数余量](条文补录001.lean#L233) · [第 10 条 · 分项义务](条文补录301.lean#L494) · [第 11 条 · 条件许可行为](条文补录901.lean#L116) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 13 条 · 日数余量](条文补录001.lean#L249) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 15 条 · 日数余量](条文补录001.lean#L264) · [第 16 条 · 过半数](条文补录101.lean#L65) · [17](大庆市物业服务和管理条例.lean#L11) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 19 条 · 规定要求核对](条文补录1401.lean#L26) · [第 20 条 · 期限余量](数值规则.lean#L70) · [第 21 条 · 明示途径核对](条文补录2701.lean#L38) · [22](大庆市物业服务和管理条例.lean#L46) · [第 23 条 · 数量上限](条文补录101.lean#L88) · [第 24 条 · 日数余量](条文补录001.lean#L280) · [第 25 条 · 日数余量](条文补录001.lean#L293) · [第 26 条 · 义务](行为规范001.lean#L184) · [第 27 条 · 义务](行为规范001.lean#L188) · [第 28 条 · 数量下限](条文补录101.lean#L101) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L192) · [第 31 条 · 分项禁止](条文补录301.lean#L518) · [第 32 条 · 数量下限](条文补录101.lean#L112) · [第 33 条 · 数量下限](条文补录101.lean#L124) · [第 34 条 · 分句条件义务](条文补录601.lean#L183) · [第 35 条 · 日数余量](条文补录001.lean#L315) · [第 36 条 · 条件许可行为](条文补录901.lean#L129) · [第 37 条 · 数量上限](条文补录101.lean#L137) · [第 38 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 39 条 · 分句条件义务](条文补录601.lean#L196) · [第 40 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 43 条 · 日数余量](条文补录001.lean#L330) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 45 条 · 日数余量](条文补录001.lean#L346) · [第 46 条 · 阶段义务](条文补录501.lean#L80) · [第 47 条 · 分项禁止](条文补录301.lean#L544) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 49 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 50 条 · 日数余量](条文补录001.lean#L369) · [第 51 条 · 全部条件](条文补录001.lean#L384) · [第 52 条 · 日数余量](条文补录001.lean#L406) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 54 条 · 分句条件义务](条文补录601.lean#L209) · [第 55 条 · 配合职责核对](条文补录2801.lean#L143) · [第 56 条 · 条件义务](条文补录401.lean#L119) · [第 57 条 · 分项义务](条文补录301.lean#L568) · [第 58 条 · 阶段义务](条文补录501.lean#L93) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 60 条 · 义务](行为规范001.lean#L196) · [第 61 条 · 并列义务](条文补录401.lean#L132) · [第 62 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 63 条 · 并列两项任务](条文补录1101.lean#L156) · [第 64 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 65 条 · 罚款区间](条文补录001.lean#L420) · [第 66 条 · 罚款区间](条文补录001.lean#L433) · [第 67 条 · 罚款区间](条文补录001.lean#L446) · [第 68 条 · 罚款区间](条文补录001.lean#L459) · [第 69 条 · 罚款区间](条文补录001.lean#L472) · [第 70 条 · 罚款区间](条文补录001.lean#L488) · [第 71 条 · 罚款区间](条文补录001.lean#L502) · [第 72 条 · 罚款区间](条文补录001.lean#L516) · [第 73 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 75 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 76 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 77 条 · 何时开始施行](条文补录14201.lean#L31) |
| [大庆市露天市场管理条例](原文/大庆市露天市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 层级职责核对](条文补录4701.lean#L73) · [第 6 条 · 分项义务](条文补录301.lean#L591) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 8 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [9](大庆市露天市场管理条例.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L614) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 12 条 · 义务](行为规范001.lean#L203) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 15 条 · 义务](行为规范001.lean#L207) · [第 16 条 · 罚款区间](条文补录001.lean#L532) · [第 17 条 · 罚款区间](数值规则.lean#L83) · [第 18 条 · 罚款区间](条文补录001.lean#L545) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 20 条 · 层级职责核对](条文补录4701.lean#L88) · [第 21 条 · 何时开始施行](条文补录14201.lean#L45) |
| [大庆市雷电灾害防御条例](原文/大庆市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181883217dd01885617bf2968ae) | 待核 | [原文第 25 行](原文/大庆市雷电灾害防御条例.md?plain=1#L25) · [节选 · 适用范围](条文节选.lean#L8) |
