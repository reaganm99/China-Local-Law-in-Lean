# 阿坝藏族羌族自治州地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 6 件**　共归档 6 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 269 / 269 个可计条号，其中 263 条涉及具体规则，另有 6 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [阿坝藏族羌族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3)

索引公布日 2022-10-10，施行日 2023-01-01。

> 第十八条　自治州、县（市）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。对举报人、投诉人的身份信息等应当予以保密。
> 任何单位和个人有权举报、投诉不文明行为和不履行文明行为促进工作职责的单位及工作人员。

[第 18 条 · 有关部门的投诉举报受理与保密 · 查看 Lean 形式化](阿坝藏族羌族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门的投诉举报受理与保密。把受理、查处、身份信息保密作为并列条件 -/
def complaintHandling (accepted investigated confidential : Bool) : Bool :=
  accepted && investigated && confidential

theorem complaintHandlingRequiresConfidentiality :
    complaintHandling true true false = false := rfl

example : complaintHandling true true true = true := rfl
example : complaintHandling true false true = false := rfl
```

</details>

> 第二十四条　在宠物饲养方面，重点治理下列行为：
> （一）不按规定办证、领取宠物牌、注射疫苗；
> （二）携宠物乘坐电梯或者出入人员密集场所，不为宠物配戴嘴套、不将宠物装入宠物袋或宠物笼；
> （三）携带宠物出户，不使用牵引绳牵引，不主动避让路人，不及时清除宠物粪便；
> （四）宠物鸣叫影响他人正常工作和休息；
> （五）饲养犬只，在道路旁、村庄内不采用束犬链拴养，伤害他人及干扰他人生产生活；
> （六）遗弃饲养的宠物；
> （七）其他不按规定饲养宠物的不文明行为。

[第 24 条 · 宠物饲养重点治理行为 · 查看 Lean 形式化](阿坝藏族羌族自治州文明行为促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宠物饲养重点治理行为。无证无牌、携宠出户不牵引或不清理粪便、鸣叫扰民或遗弃等为重点治理行为 -/
def petCivilityEnforcementFocus (petKeeping missingRequiredRegistrationOrTag outdoorLeashOrWasteBreach disturbingNoise abandonment : Bool) : Bool :=
  petKeeping && (missingRequiredRegistrationOrTag || outdoorLeashOrWasteBreach || disturbingNoise || abandonment)

theorem petCivilityEnforcementFocusBoundary :
    petCivilityEnforcementFocus true true true true true = true ∧ petCivilityEnforcementFocus false true true true true = false := by decide

example : petCivilityEnforcementFocus true true true true true = true := by decide
example : petCivilityEnforcementFocus false true true true true = false := by decide
```

</details>

> 第二十七条　互联网租赁车辆运营者应当有序投放车辆，科学调度车辆，采用电子围栏等技术手段引导车辆租赁人规范停放车辆，及时清理违规停放、存在安全隐患和不能使用的车辆，维护车辆干净整洁。

[第 27 条 · 互联网租赁车辆的及时清理 · 查看 Lean 形式化](阿坝藏族羌族自治州文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网租赁车辆的及时清理。任一列举情形触发清理 -/
def rentalVehicleNeedsCleanup (improperlyParked hasSafetyHazard unusable : Bool) : Bool :=
  improperlyParked || hasSafetyHazard || unusable

theorem unusableRentalVehicleNeedsCleanup (improperlyParked hasSafetyHazard : Bool) :
    rentalVehicleNeedsCleanup improperlyParked hasSafetyHazard true = true := by
  cases improperlyParked <;> cases hasSafetyHazard <;> rfl

example : rentalVehicleNeedsCleanup false true false = true := rfl
example : rentalVehicleNeedsCleanup false false false = false := rfl
```

</details>

### [阿坝藏族羌族自治州文物保护条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e)

索引公布日 2020-06-22，施行日 2020-08-01。

> 第一条　为了加强阿坝藏族羌族自治州（以下简称自治州）行政区域内的文物保护工作,有序推进文物的合理利用，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省\<中华人民共和国文物保护法\>实施办法》《阿坝藏族羌族自治州自治条例》等有关法律法规，结合自治州实际，制定本条例。

[第 1 条 · 立法目的与辖域 · 查看 Lean 形式化](阿坝藏族羌族自治州文物保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的与辖域。加强州内文物保护及有序利用、传承历史文化，依据条示法律法规并结合自治州实际 -/
def abaHeritageLegislativePurpose (withinPrefecture strengthensHeritageProtection promotesOrderlyUse transmitsHistoryAndCulture : Bool) : Bool :=
  withinPrefecture && strengthensHeritageProtection && promotesOrderlyUse && transmitsHistoryAndCulture

theorem abaHeritageLegislativePurposeBoundary :
    abaHeritageLegislativePurpose true true true true = true ∧ abaHeritageLegislativePurpose true true true false = false := by decide

example : abaHeritageLegislativePurpose true true true true = true := by decide
example : abaHeritageLegislativePurpose true true true false = false := by decide
```

</details>

> 第二十一条　对尚未公布为文物保护单位的具有地方特色和历史价值的传统村寨、民居及建筑构件等，县（市）文物行政部门应当会同住房城乡建设部门，组织专家进行认定，对具有保护价值的实行统一挂牌管理。
> 建设工程的施工涉及到挂牌管理的传统村寨、民居及建筑构件的，建设单位应当事先征求县（市）文物行政部门和住房城乡建设部门的意见，确定保护措施。

[第 21 条 · 第二款施工前程序 · 查看 Lean 形式化](阿坝藏族羌族自治州文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款施工前程序。施工涉及挂牌对象时，建设单位须事先征求两部门意见并确定保护措施。 -/
def listedSitePreparation (affectsListed consultedCulture consultedHousing measuresSet : Bool) : Bool :=
  !affectsListed || (consultedCulture && consultedHousing && measuresSet)

theorem listedSiteNeedsHousingConsultation (culture measures : Bool) :
    listedSitePreparation true culture false measures = false := by
  cases culture <;> cases measures <;> decide

example : listedSitePreparation true true true true = true := by decide
example : listedSitePreparation true true true false = false := by decide
```

</details>

> 第二十二条　自治州、县（市）人民政府文物行政部门应当分别建立本行政区域内的馆藏文物档案。
> 博物馆、图书馆、展览馆、宗教活动场所等文物收藏单位应当配合文物行政部门对所管理的文物以及其他具有保护价值的壁画、雕刻彩塑、唐卡、石碑、经书、史料、法器、古具等器物进行认定，建立文物档案，健全保护管理制度，并报自治州、县（市）文物行政部门备案。
> 宗教活动场所作为文物收藏单位的，其文物档案和管理制度还应当向自治州、县（市）宗教事务部门备案。

[第 22 条 · 收藏单位备案与宗教活动场所追加备案 · 查看 Lean 形式化](阿坝藏族羌族自治州文物保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收藏单位备案与宗教活动场所追加备案。收藏单位须向州、县（市）文物行政部门备案。宗教活动场所作为收藏单位时，加报州、县（市）宗教事务部门。 -/
def collectionFilingComplete
    (religiousVenue prefectureCulture countyCulture prefectureAffairs countyAffairs : Bool) : Bool :=
  prefectureCulture && countyCulture &&
    (!religiousVenue || (prefectureAffairs && countyAffairs))

theorem religiousVenueNeedsCountyAffairsFiling (prefectureAffairs : Bool) :
    collectionFilingComplete true true true prefectureAffairs false = false := by
  cases prefectureAffairs <;> decide

example : collectionFilingComplete false true true false false = true := by decide
example : collectionFilingComplete true true true false true = false := by decide
```

</details>

### [阿坝藏族羌族自治州森林草原防灭火条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526)

索引公布日 2021-01-29，施行日 2021-02-01。

> 第三条　森林草原防灭火工作坚持人民至上、生命至上，预防为主、防灭结合、科学扑救、安全第一的方针，坚持政府领导、部门协作、分级负责、分级响应、属地管理、社会参与的原则。

[第 3 条 · 森林草原防灭火的治理原则 · 查看 Lean 形式化](阿坝藏族羌族自治州森林草原防灭火条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林草原防灭火的治理原则。政府领导、部门协作、分级负责响应、属地管理和社会参与 -/
def abaFireAdministrationPrinciples
    (governmentLeadership collaboration tieredDuties territorialManagement socialParticipation : Bool) : Bool :=
  governmentLeadership && collaboration && tieredDuties && territorialManagement && socialParticipation

theorem abaFireAdministrationPrinciplesBoundary :
    abaFireAdministrationPrinciples true true true false true = false := by decide

example : abaFireAdministrationPrinciples true true true true true = true := by decide
example : abaFireAdministrationPrinciples true true true true false = false := by decide
```

</details>

> 第五条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设纳入国民经济和社会发展规划及年度工作计划，将森林草原火灾预防、扑救、装备和队伍建设等防灭火经费列入本级预算。

[第 5 条 · 自治州、县（市）人民政府的规划和预算义务 · 查看 Lean 形式化](阿坝藏族羌族自治州森林草原防灭火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府的规划和预算义务。基础设施建设应列入发展规划和年度工作计划，防灭火经费应列入本级预算 -/
def planningAndBudget (developmentPlan annualPlan ownBudget : Bool) : Bool :=
  developmentPlan && annualPlan && ownBudget

theorem missingAnnualPlan (developmentPlan ownBudget : Bool) :
    planningAndBudget developmentPlan false ownBudget = false := by
  cases developmentPlan <;> rfl

example : planningAndBudget true true true = true := by decide
example : planningAndBudget true true false = false := by decide
```

</details>

> 第七条　自治州、县（市）人大常委会应当加强同级人民政府森林草原防灭火工作监督。乡（镇）人民政府应当每年向乡（镇）人民代表大会报告森林草原防灭火工作情况。

[第 7 条 · 乡（镇）人民政府年度报告 · 查看 Lean 形式化](阿坝藏族羌族自治州森林草原防灭火条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡（镇）人民政府年度报告。每年向乡（镇）人民代表大会报告工作情况 -/
def annualTownshipReport (everyYear toTownshipCongress : Bool) : Bool :=
  everyYear && toTownshipCongress

theorem incorrectReportRecipient (everyYear : Bool) :
    annualTownshipReport everyYear false = false := by
  cases everyYear <;> rfl

example : annualTownshipReport true true = true := by decide
example : annualTownshipReport false true = false := by decide
```

</details>

> 第十七条　每年11月为森林草原防火宣传月，防火期内每月第二周为森林草原防火宣传周，每年11月9日为森林草原防火宣传日。

[第 17 条 · 防火宣传的月份日期及周次 · 查看 Lean 形式化](阿坝藏族羌族自治州森林草原防灭火条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火宣传的月份日期及周次。十一月为宣传月，十一月九日为宣传日，防火期每月第二周为宣传周 -/
def abaFirePublicityWeek (duringFirePeriod : Bool) (weekOfMonth : Nat) : Bool :=
  duringFirePeriod && decide (weekOfMonth = 2)

def abaFirePublicityMonth (month : Nat) : Bool := decide (month = 11)

def abaFirePublicityDay (month day : Nat) : Bool := decide (month = 11 ∧ day = 9)

theorem abaFirePublicityWeekBoundary :
    abaFirePublicityWeek true 2 = true ∧ abaFirePublicityWeek true 3 = false := by decide

example : abaFirePublicityDay 11 9 = true := by decide
example : abaFirePublicityWeek false 2 = false := by decide
```

</details>

### [阿坝藏族羌族自治州立法条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff)

索引公布日 2018-06-11，施行日 2018-08-01。

> 第二条　自治州人民代表大会及其常务委员会制定、修改、废止地方性法规、自治条例、单行条例，自治州人民政府规章的备案审查，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](阿坝藏族羌族自治州立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。覆盖州人大及常委会的三类立法行为，以及州政府规章的备案审查。 -/
inductive AbaActor where
  | congress | standingCommittee | government
inductive AbaInstrument where
  | localRegulation | autonomyRegulation | separateRegulation | governmentRule
inductive AbaAction where
  | enact | amend | repeal | filingReview

def abaLegislationApplies : AbaActor → AbaInstrument → AbaAction → Bool
  | _, .governmentRule, .filingReview => true
  | .government, _, _ => false
  | _, .governmentRule, _ => false
  | _, _, .filingReview => false
  | _, _, _ => true

theorem governmentRuleReviewCovered (actor : AbaActor) :
    abaLegislationApplies actor .governmentRule .filingReview = true := by
  cases actor <;> rfl

example : abaLegislationApplies .standingCommittee .separateRegulation .repeal = true := by decide
example : abaLegislationApplies .government .autonomyRegulation .amend = false := by decide
```

</details>

> 第五条　自治州人民代表大会闭会期间，自治州人民代表大会常务委员会可以对自治州人民代表大会制定的地方性法规进行部分修改，但不得与其制定的原则相抵触。

[第 5 条 · 闭会期间部分修改 · 查看 Lean 形式化](阿坝藏族羌族自治州立法条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间部分修改。常委会在州人大闭会期间可以部分修改州人大制定的地方性法规，条件包括不抵触制定原则。 -/
def abaPartialAmendmentAllowed
    (congressInSession congressEnactedLocalRegulation isPartial conflictsWithPrinciples : Bool) : Bool :=
  !congressInSession && congressEnactedLocalRegulation && isPartial && !conflictsWithPrinciples

theorem conflictBarsPartialAmendment (inSession congressEnacted isPartial : Bool) :
    abaPartialAmendmentAllowed inSession congressEnacted isPartial true = false := by
  simp [abaPartialAmendmentAllowed]

example : abaPartialAmendmentAllowed false true true false = true := by decide
example : abaPartialAmendmentAllowed true true true false = false := by decide
```

</details>

> 第二十条　自治州人民代表大会闭会期间，向自治州人民代表大会提出地方性法规、自治条例和单行条例案，可以先向自治州人民代表大会常务委员会提出，经常务委员会会议审议后，决定提请自治州人民代表大会审议表决。

[第 20 条 · 闭会期间立法案先行提交程序 · 查看 Lean 形式化](阿坝藏族羌族自治州立法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间立法案先行提交程序。向州人大提出的三类条例案可在闭会时先交常委会，经常委会会议审议并决定后交州人大审议表决。 -/
def abaStandingCommitteeReferral
    (congressInSession coveredBill firstSubmittedToCommittee committeeDeliberated committeeDecidedToRefer : Bool)
    : Bool :=
  !congressInSession && coveredBill && firstSubmittedToCommittee &&
    committeeDeliberated && committeeDecidedToRefer

theorem deliberationRequiredForReferral (inSession covered submitted decided : Bool) :
    abaStandingCommitteeReferral inSession covered submitted false decided = false := by
  simp [abaStandingCommitteeReferral]

example : abaStandingCommitteeReferral false true true true true = true := by decide
example : abaStandingCommitteeReferral false true true true false = false := by decide
```

</details>

> 第四十九条　应当制定地方性法规，但条件尚不成熟的，因行政管理迫切需要，自治州人民政府可以先行制定规章。
> 前款规定的规章实施满两年，需要继续实施规章所规定的行政措施的，自治州人民政府应当及时向自治州人民代表大会或者常务委员会提出制定地方性法规的议案。未提出的，该规章所规定的行政措施自行失效。

[第 49 条 · 先行规章与行政措施失效 · 查看 Lean 形式化](阿坝藏族羌族自治州立法条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先行规章与行政措施失效。应制定地方性法规、条件未成熟且行政管理迫切时可先制定规章。该规章实施满两年且需继续实施行政措施时应及时提出立法案，未提出则该措施自行失效。 -/
def abaInterimRuleAllowed
    (localRegulationRequired conditionsMature administrationUrgent : Bool) : Bool :=
  localRegulationRequired && !conditionsMature && administrationUrgent

def abaInterimBillRequired
    (interimRuleUnderArticle twoYearsCompleted measureStillNeeded : Bool) : Bool :=
  interimRuleUnderArticle && twoYearsCompleted && measureStillNeeded

def abaInterimMeasureExpires
    (interimRuleUnderArticle twoYearsCompleted measureStillNeeded billSubmitted : Bool) : Bool :=
  abaInterimBillRequired interimRuleUnderArticle twoYearsCompleted measureStillNeeded && !billSubmitted

theorem unfiledMeasureExpiresAfterTwoYears :
    abaInterimMeasureExpires true true true false = true := by decide

example : abaInterimRuleAllowed true false true = true := by decide
example : abaInterimRuleAllowed true true true = false := by decide
example : abaInterimMeasureExpires true false true false = false := by decide
example : abaInterimMeasureExpires true true true true = false := by decide
```

</details>

> 第五十七条　自治州人民代表大会及其常务委员会制定、修改和废止地方性法规、自治条例、单行条例，应当在提请自治州人民代表大会或者常务委员会审议表决一个月前，将法规草案送省人民代表大会有关专门委员会和常务委员会有关工作机构征求意见。

[第 57 条 · 审议表决前向省人大有关机构征求意见 · 查看 Lean 形式化](阿坝藏族羌族自治州立法条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审议表决前向省人大有关机构征求意见。提请审议表决前须至少提前一个月把草案送省人大有关专门委员会和常委会有关工作机构征求意见。 -/
def abaProvincialConsultationCompliant
    (atLeastOneMonthBefore sentToSpecialCommittee sentToStandingCommitteeOffice forComments : Bool)
    : Bool :=
  atLeastOneMonthBefore && sentToSpecialCommittee && sentToStandingCommitteeOffice && forComments

theorem bothProvincialRecipientsRequired (inTime sentToSpecialCommittee forComments : Bool) :
    abaProvincialConsultationCompliant inTime sentToSpecialCommittee false forComments = false := by
  simp [abaProvincialConsultationCompliant]

example : abaProvincialConsultationCompliant true true true true = true := by decide
example : abaProvincialConsultationCompliant false true true true = false := by decide
```

</details>

### [阿坝藏族羌族自治州红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0)

索引公布日 2023-04-03，施行日 2023-06-01。

> 第十一条　自治州实行红色资源名录制度。
> 红色资源名录应当载明红色资源的名称、类型、产权归属、文化内涵、历史价值、保护责任人。对红色资源中的遗址、遗迹以及英雄烈士纪念设施和其他纪念设施等，还应当载明地理坐标、海拔高程、保护范围以及相应的界址地形图等内容。

[第 11 条 · 红色资源名录字段 · 查看 Lean 形式化](阿坝藏族羌族自治州红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源名录字段。名录须载明六项基本信息。遗址、遗迹及纪念设施等另须载明地理坐标、海拔、保护范围与界址地形图。 -/
structure RegisterFields where
  namePresent : Bool
  typePresent : Bool
  ownershipPresent : Bool
  culturalMeaningPresent : Bool
  historicalValuePresent : Bool
  custodianPresent : Bool
  coordinatesPresent : Bool
  altitudePresent : Bool
  protectionAreaPresent : Bool
  boundaryMapPresent : Bool

def registerEntryComplete (needsSiteDetails : Bool) (fields : RegisterFields) : Bool :=
  fields.namePresent && fields.typePresent && fields.ownershipPresent &&
    fields.culturalMeaningPresent && fields.historicalValuePresent && fields.custodianPresent &&
    (!needsSiteDetails || (fields.coordinatesPresent && fields.altitudePresent &&
      fields.protectionAreaPresent && fields.boundaryMapPresent))

theorem specialEntryWithoutBoundaryMapIncomplete (fields : RegisterFields)
    (missingMap : fields.boundaryMapPresent = false) :
    registerEntryComplete true fields = false := by
  simp [registerEntryComplete, missingMap]

example : registerEntryComplete true ⟨true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : registerEntryComplete true ⟨true, true, true, true, true, true, true, true, true, false⟩ = false := by decide
example : registerEntryComplete false ⟨true, true, true, true, true, true, false, false, false, false⟩ = true := by decide
```

</details>

> 第十六条　列入名录的不可移动红色资源，应当由核定公布的自治州、县（市）人民政府设置保护标识。保护标识应当在名录公布之日起六个月内设置。
> 列入名录的可移动红色资源应当登记建档、妥善管理。

[第 16 条 · 列入名录的不可移动红色资源保护标识 · 查看 Lean 形式化](阿坝藏族羌族自治州红色资源保护传承条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入名录的不可移动红色资源保护标识。核定公布的自治州或县（市）人民政府应在名录公布之日起六个月内设置保护标识。以依法计算的设置日期是否超过期限建模。 -/
def article16MarkerSatisfied (listed immovable setByPublishingGovernment withinSixMonths : Bool) : Bool :=
  !(listed && immovable) || (setByPublishingGovernment && withinSixMonths)

theorem lateMarkerFailsArticle16 (setByPublishingGovernment : Bool) :
    article16MarkerSatisfied true true setByPublishingGovernment false = false := by
  simp [article16MarkerSatisfied]

example : article16MarkerSatisfied true true true true = true := by decide
example : article16MarkerSatisfied true true false true = false := by decide
example : article16MarkerSatisfied true false false false = true := by decide
```

</details>

> 第四十七条　本条例自2023年6月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230601 day

theorem boundary : ¬ started 20230531 ∧ started 20230601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [阿坝藏族羌族自治州藏语言文字条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834)

国家库索引 2018-08-06 公布，2018-09-01 施行。

> 第二条　自治州辖区内除茂县和民族乡外藏语言文字的使用、管理适用本条例。

[第 2 条 · 藏语言文字使用管理的属地例外 · 查看 Lean 形式化](阿坝藏族羌族自治州藏语言文字条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 藏语言文字使用管理的属地例外。辖区内除茂县和民族乡外的藏语言文字使用管理适用条例 -/
def tibetanLanguageTerritorialScope (withinPrefecture inMaoCounty inEthnicTownship tibetanLanguageUse tibetanLanguageAdministration : Bool) : Bool :=
  withinPrefecture && !inMaoCounty && !inEthnicTownship && (tibetanLanguageUse || tibetanLanguageAdministration)

theorem tibetanLanguageTerritorialScopeBoundary :
    tibetanLanguageTerritorialScope true false false true true = true ∧ tibetanLanguageTerritorialScope true true false true true = false := by decide

example : tibetanLanguageTerritorialScope true false false true true = true := by decide
example : tibetanLanguageTerritorialScope true true false true true = false := by decide
```

</details>

> 第十三条　自治州自治条例、单行条例、地方性法规、规章以及重要文告、决议、决定、命令等的发布，应当同时规范使用藏文和国家通用文字。

[第 13 条 · 全条 · 查看 Lean 形式化](阿坝藏族羌族自治州藏语言文字条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入为第十三条所列文件在条例适用范围内的一次发布。第二条规定，藏语言文字
的使用、管理在自治州辖区内适用，茂县和民族乡除外。两个输入分别表示此次发布
是否规范使用相应文字。 -/
def meetsArticle13 (standardTibetan standardNationalScript : Bool) : Bool :=
  standardTibetan && standardNationalScript

theorem both_required (standardTibetan standardNationalScript : Bool) :
    meetsArticle13 standardTibetan standardNationalScript = true ↔
      standardTibetan = true ∧ standardNationalScript = true := by
  simp [meetsArticle13]

example : meetsArticle13 true false = false := by decide
example : meetsArticle13 false true = false := by decide
example : meetsArticle13 true true = true := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [阿坝藏族羌族自治州文明行为促进条例](原文/阿坝藏族羌族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录14020.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14016.lean#L10) · [第 5 条 · 适用语境与履行义务](条文补录14028.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录14016.lean#L27) · [第 7 条 · 适用语境与履行义务](条文补录14028.lean#L28) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 按项核对政策支持](条文补录14012.lean#L12) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 11 条 · 按项核对办理规定](条文补录14012.lean#L29) · [第 12 条 · 按项核对办理规定](条文补录14012.lean#L46) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 按项核对办理规定](条文补录14012.lean#L63) · [第 16 条 · 机构身份与应办事项记录](条文补录14018.lean#L10) · [第 17 条 · 机构身份与应办事项记录](条文补录14018.lean#L28) · [18](阿坝藏族羌族自治州文明行为促进条例.lean#L11) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [24](阿坝藏族羌族自治州文明行为促进条例.lean#L51) · [第 25 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 26 条 · 正向行为及其限定核对](条文补录14024.lean#L12) · [27](阿坝藏族羌族自治州文明行为促进条例.lean#L26) · [第 28 条 · 适用语境与履行义务](条文补录14028.lean#L45) · [第 29 条 · 适用语境与履行义务](条文补录14028.lean#L62) · [第 30 条 · 转引依据与办理记录](条文补录14014.lean#L10) · [第 31 条 · 两项措施逐项核对](条文补录14021.lean#L12) · [第 32 条 · 可选组织及规划](条文补录14008.lean#L12) · [第 33 条 · 适用语境与履行义务](条文补录14028.lean#L79) · [第 34 条 · 处理依据转引核对](条文补录14007.lean#L11) · [第 35 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 36 条 · 何时开始施行](条文补录14201.lean#L14) |
| [阿坝藏族羌族自治州文物保护条例](原文/阿坝藏族羌族自治州文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e) | 33 | [1](阿坝藏族羌族自治州文物保护条例.lean#L56) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L26) · [第 3 条 · 同句分段核对义务与禁止](条文补录14019.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14018.lean#L46) · [第 5 条 · 加强工作](条文补录14004.lean#L12) · [第 6 条 · 同句分段核对义务与禁止](条文补录14019.lean#L30) · [第 7 条 · 转引依据与办理记录](条文补录14014.lean#L26) · [第 8 条 · 同一义务下的连续要求记录](条文补录14003.lean#L11) · [第 9 条 · 并列主体义务核对](条文补录14023.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录14028.lean#L96) · [第 11 条 · 义务中的两项关联记录](条文补录14013.lean#L12) · [第 12 条 · 适用语境与履行义务](条文补录14028.lean#L113) · [第 13 条 · 指定主体共同办理的核对](条文补录14016.lean#L44) · [第 14 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 15 条 · 机构身份与可选事项记录](条文补录14018.lean#L64) · [第 16 条 · 适用语境与履行义务](条文补录14028.lean#L130) · [第 17 条 · 同一义务下的连续要求记录](条文补录14003.lean#L28) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14018.lean#L82) · [21](阿坝藏族羌族自治州文物保护条例.lean#L11) · [22](阿坝藏族羌族自治州文物保护条例.lean#L27) · [第 23 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 24 条 · 并列工作原则逐项记录](条文补录14022.lean#L12) · [第 25 条 · 适用语境与履行义务](条文补录14028.lean#L147) · [第 26 条 · 工作措施与目标分列核对](条文补录14021.lean#L31) · [第 27 条 · 适用语境与履行义务](条文补录14028.lean#L164) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 29 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 30 条 · 处理依据转引核对](条文补录14007.lean#L29) · [第 31 条 · 处分对象及认定核对](条文补录14007.lean#L47) · [第 32 条 · 刑事责任分支](条文补录14026.lean#L13) · [第 33 条 · 何时开始施行](条文补录14201.lean#L28) |
| [阿坝藏族羌族自治州森林草原防灭火条例](原文/阿坝藏族羌族自治州森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526) | 52 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](阿坝藏族羌族自治州森林草原防灭火条例.lean#L51) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [5](阿坝藏族羌族自治州森林草原防灭火条例.lean#L11) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [7](阿坝藏族羌族自治州森林草原防灭火条例.lean#L26) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 指定主体实际经办的核对](条文补录14016.lean#L61) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 11 条 · 首项核对明列职责](条文补录17501.lean#L54) · [第 12 条 · 机构身份与应办事项记录](条文补录14018.lean#L100) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 15 条 · 适用语境与选择办理](条文补录14028.lean#L181) · [第 16 条 · 可选办理方式](条文补录14008.lean#L26) · [17](阿坝藏族羌族自治州森林草原防灭火条例.lean#L66) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 20 条 · 义务中的两项关联记录](条文补录14013.lean#L29) · [第 21 条 · 适用语境与履行义务](条文补录14028.lean#L198) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 23 条 · 单项禁止记录核对](条文补录14801.lean#L12) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 25 条 · 经准许或通过后的事项时序](条文补录14025.lean#L12) · [第 26 条 · 适用语境与履行义务](条文补录14028.lean#L215) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 28 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 32 条 · 正向行为及其限定核对](条文补录14024.lean#L28) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 35 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 38 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 39 条 · 适用语境与履行义务](条文补录14028.lean#L232) · [第 40 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 42 条 · 制度实行的事项与前提](条文补录25201.lean#L12) · [第 43 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 45 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 46 条 · 处理依据转引核对](条文补录14007.lean#L65) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 49 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 50 条 · 责令事项及前提核对](条文补录14007.lean#L83) · [第 51 条 · 转引依据与办理记录](条文补录14014.lean#L42) · [第 52 条 · 何时开始施行](条文补录14201.lean#L42) |
| [阿坝藏族羌族自治州立法条例](原文/阿坝藏族羌族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](阿坝藏族羌族自治州立法条例.lean#L11) · [第 3 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L12) · [5](阿坝藏族羌族自治州立法条例.lean#L37) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 11 条 · 制定编制主体](条文补录2201.lean#L12) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L28) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [20](阿坝藏族羌族自治州立法条例.lean#L53) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 决定审批主体](条文补录2201.lean#L25) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 可选办理方式](条文补录3101.lean#L26) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 33 条 · 可选行为记录](条文补录9901.lean#L31) · [第 34 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [第 39 条 · 数量下限](条文补录101.lean#L26) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 41 条 · 文件送达要求](条文补录2401.lean#L37) · [第 42 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 43 条 · 决定审批主体](条文补录2201.lean#L38) · [第 44 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 45 条 · 可选办理方式](条文补录3101.lean#L40) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 47 条 · 主体许可行为](条文补录901.lean#L25) · [第 48 条 · 按项核对可选方式](条文补录9301.lean#L12) · [49](阿坝藏族羌族自治州立法条例.lean#L71) · [第 50 条 · 条件义务](条文补录401.lean#L80) · [第 51 条 · 期限余量](数值规则.lean#L11) · [第 52 条 · 分句条件义务](条文补录601.lean#L14) · [第 53 条 · 任一情形](条文补录001.lean#L14) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 55 条 · 条件许可行为](条文补录901.lean#L38) · [第 56 条 · 同案两步履行核对](条文补录6001.lean#L25) · [57](阿坝藏族羌族自治州立法条例.lean#L97) · [第 58 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 59 条 · 办理管理主体](条文补录2201.lean#L51) · [第 60 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 61 条 · 何时开始施行](条文补录001.lean#L33) |
| [阿坝藏族羌族自治州红色资源保护传承条例](原文/阿坝藏族羌族自治州红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 完整前件与适用依据分支](条文补录14006.lean#L11) · [第 3 条 · 并列工作原则逐项记录](条文补录14022.lean#L29) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L45) · [第 5 条 · 指定主体实际经办的核对](条文补录14016.lean#L78) · [第 6 条 · 机构身份与应办事项记录](条文补录14018.lean#L118) · [第 7 条 · 两项措施逐项核对](条文补录14021.lean#L50) · [第 8 条 · 机构身份与应办事项记录](条文补录14018.lean#L136) · [第 9 条 · 实际情况和需要核对](条文补录14002.lean#L11) · [第 10 条 · 指定主体实际经办的核对](条文补录14016.lean#L95) · [11](阿坝藏族羌族自治州红色资源保护传承条例.lean#L11) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 指定事件之后的办理记录](条文补录14011.lean#L10) · [第 14 条 · 指定事件之后的办理记录](条文补录14011.lean#L26) · [第 15 条 · 指定主体实际经办的核对](条文补录14016.lean#L112) · [16](阿坝藏族羌族自治州红色资源保护传承条例.lean#L44) · [第 17 条 · 同一义务下的连续要求记录](条文补录14003.lean#L62) · [第 18 条 · 完整前件与应办分支](条文补录14006.lean#L28) · [第 19 条 · 擅自行为禁止核对](条文补录14017.lean#L10) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 22 条 · 适用语境与履行义务](条文补录14028.lean#L249) · [第 23 条 · 指定主体实际经办的核对](条文补录14016.lean#L129) · [第 24 条 · 正向行为及其限定核对](条文补录14024.lean#L44) · [第 25 条 · 制度运行与推行核对](条文补录14015.lean#L11) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 27 条 · 适用语境与履行义务](条文补录14028.lean#L266) · [第 28 条 · 机构身份与应办事项记录](条文补录14018.lean#L154) · [第 29 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L12) · [第 30 条 · 适用语境与履行义务](条文补录14028.lean#L283) · [第 31 条 · 处理依据转引核对](条文补录14007.lean#L101) · [第 32 条 · 同一义务下的连续要求记录](条文补录14003.lean#L79) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 34 条 · 两项措施逐项核对](条文补录14021.lean#L69) · [第 35 条 · 同一义务下的连续要求记录](条文补录14003.lean#L96) · [第 36 条 · 同一义务下的连续要求记录](条文补录14003.lean#L113) · [第 37 条 · 工作措施与目标分列核对](条文补录14021.lean#L88) · [第 38 条 · 同一义务下的连续要求记录](条文补录14003.lean#L130) · [第 39 条 · 主语或事项与履行记录](条文补录14009.lean#L12) · [第 40 条 · 机构身份与应办事项记录](条文补录14018.lean#L172) · [第 41 条 · 机构身份与应办事项记录](条文补录14018.lean#L190) · [第 42 条 · 工作措施与目标分列核对](条文补录14021.lean#L107) · [第 43 条 · 机构身份与应办事项记录](条文补录14018.lean#L208) · [第 44 条 · 工作措施与目标分列核对](条文补录14021.lean#L126) · [第 45 条 · 工作措施与目标分列核对](条文补录14021.lean#L145) · [第 46 条 · 适用语境与履行义务](条文补录14028.lean#L300) · [47](施行日期.lean#L1) |
| [阿坝藏族羌族自治州藏语言文字条例](原文/阿坝藏族羌族自治州藏语言文字条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](阿坝藏族羌族自治州藏语言文字条例.lean#L41) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 阶段义务](条文补录501.lean#L28) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 10 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 直接负责事项](条文补录801.lean#L11) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [13](阿坝藏族羌族自治州藏语言文字条例.lean#L12) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 17 条 · 主体许可行为](条文补录901.lean#L51) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 20 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 23 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 并列两项任务](条文补录1101.lean#L13) · [第 27 条 · 加强工作](条文补录1701.lean#L12) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 30 条 · 办理程度核对](条文补录2501.lean#L52) · [第 31 条 · 义务](行为规范001.lean#L23) · [第 32 条 · 并列三项任务](条文补录1101.lean#L26) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 34 条 · 阶段义务](条文补录501.lean#L41) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 36 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 37 条 · 责令改正主体](条文补录2201.lean#L64) · [第 38 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 39 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 何时开始施行](条文补录14201.lean#L56) |
