# 保定市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 989 / 989 个可计条号，其中 967 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [保定国家高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第十五条　高新区出让国有土地使用权的各项收入，除国家另有规定外，应当作为高新区产业发展和基础设施建设资金，实行专项管理。

[第 15 条 · 出让收入用途和管理 · 查看 Lean 形式化](保定国家高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出让收入用途和管理。高新区国有土地使用权出让收入在国家无另行规定时，用于产业发展和基础设施建设并实行专项管理 -/
def landRevenueRule (isZoneStateLandRevenue nationalException : Bool) : Bool :=
  isZoneStateLandRevenue && !nationalException

theorem landRevenueRuleApplies :
    landRevenueRule true false = true ∧ landRevenueRule true true = false := by
  decide

example : landRevenueRule true false = true := by decide
example : landRevenueRule true true = false := by decide
example : landRevenueRule false false = false := by decide
```

</details>

> 第三十七条　高新区应当建立创新容错机制，对改革创新、先行先试未取得预期效果但符合程序规定、勤勉尽责、未谋取私利等情形的，可以依法从轻、减轻或者免除责任。

[第 37 条 · 创新容错列举情形 · 查看 Lean 形式化](保定国家高新技术产业开发区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新容错列举情形。以改革创新或先行先试未达预期且程序合规、勤勉尽责、未谋取私利为例，依法可以从轻、减轻或免除责任 -/
def listedToleranceCase (reformOrPilot missedOutcome complied diligent noPrivateGain : Bool) :
    Bool :=
  reformOrPilot && missedOutcome && complied && diligent && noPrivateGain

theorem listedToleranceSufficient :
    listedToleranceCase true true true true true = true := by
  decide

example : listedToleranceCase true true true true true = true := by decide
example : listedToleranceCase true true false true true = false := by decide
example : listedToleranceCase true true true true false = false := by decide
```

</details>

### [保定市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472)

索引公布日 2019-04-02，施行日 2019-07-01。

> 第五条　任何单位和个人有权对违反本条例规定的行为进行投诉和举报，教育、自然资源和规划、住房和城乡建设等有关部门应当及时受理，依法调查，并将调查处理结果告知当事人。
> 接受投诉和举报的部门应当对当事人的相关信息予以保密，保护当事人的合法权益。

[第 5 条 · 投诉举报受理及保护 · 查看 Lean 形式化](保定市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报受理及保护。接到针对违反条例规定行为的投诉或举报，有关部门应及时受理、依法调查、告知调查处理结果并对当事人相关信息保密，保护其合法权益 -/
def complaintCompliance
    (received concernsViolation timely acceptedLawfulInvestigation notified confidential rightsProtected : Bool) : Bool :=
  !(received && concernsViolation) ||
    (timely && acceptedLawfulInvestigation && notified && confidential && rightsProtected)

theorem complaintCompliance_requiresConfidentiality
    (timely investigated notified rightsProtected : Bool) :
    complaintCompliance true true timely investigated notified false rightsProtected = false := by
  simp [complaintCompliance]

example : complaintCompliance true true true true true true true = true := by decide
example : complaintCompliance true true true true false true true = false := by decide
```

</details>

> 第三十四条　配套建设中小学校、幼儿园的居民住宅项目联合竣工验收时，配套建设的中小学校、幼儿园不符合规划条件、设计方案、相关标准和规范要求的，有关部门应当分别提出书面整改意见，限期整改，整改达标后，再办理竣工验收手续。

[第 34 条 · 配套学校幼儿园的联合竣工验收 · 查看 Lean 形式化](保定市中小学校幼儿园规划建设条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套学校幼儿园的联合竣工验收。配建学校或幼儿园不符合验收所列要求时，有关部门分别提出书面整改意见并限期整改，达到整改标准后再办理手续 -/
def acceptanceCanProceed
    (jointAcceptanceWithSchoolOrKindergarten meetsRequirements writtenOpinions
      rectificationDeadline rectifiedToStandard : Bool) : Bool :=
  !jointAcceptanceWithSchoolOrKindergarten || meetsRequirements ||
    (writtenOpinions && rectificationDeadline && rectifiedToStandard)

theorem acceptance_requiresRectification (writtenOpinions rectificationDeadline : Bool) :
    acceptanceCanProceed true false writtenOpinions rectificationDeadline false = false := by
  simp [acceptanceCanProceed]

example : acceptanceCanProceed true false true true true = true := by decide
example : acceptanceCanProceed true false false true true = false := by decide
```

</details>

### [保定市促进先进制造业发展若干规定](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c)

索引公布日 2023-12-04，施行日 2023-12-12。

> 第二十三条　市、县级人民政府制定对先进制造业企业利益、权利义务、正常生产经营有重大影响的政策，应当事先征求相关企业的意见，对可能增加企业成本、影响企业正常生产经营的政策调整，应当合理设置缓冲过渡期。
> 对国家和省“免申即享”的惠企政策，市、县级人民政府相关部门应当及时、准确直达企业。

[第 23 条 · 第一款 · 查看 Lean 形式化](保定市促进先进制造业发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。市、县级政府制定重大影响政策时事先征求相关企业意见，风险同时涉及成本和正常经营的政策调整应设合理过渡期 -/
def policySafeguards (majorImpact isAdjustment mayIncreaseCosts mayAffectOperations : Bool) :
    Bool × Bool :=
  (majorImpact, isAdjustment && mayIncreaseCosts && mayAffectOperations)

theorem majorRiskyPolicyRequiresBothSafeguards :
    policySafeguards true true true true = (true, true) := by decide

example : policySafeguards true false true true = (true, false) := by decide
example : policySafeguards false true true true = (false, true) := by decide
example : policySafeguards true true true false = (true, false) := by decide
```

</details>

> 第二十五条　市、县级人民政府、部门及其工作人员在先进制造业促进工作中因先行先试，未达到预期效果，但符合法律、法规以及国家和省的政策规定、未牟取不正当利益、未损害公共利益和他人合法权益等情形的，可以依法从轻、减轻或者免除责任。
> 高等学校、科研机构、国有企业、事业单位在先进制造业促进工作中，未达到预期效果或者因成果转化后续价值发生变化造成损失，其负责人已经履行应尽职责、未牟取不正当利益的，负责人不承担相关责任。

[第 25 条 · 第一款 · 查看 Lean 形式化](保定市促进先进制造业发展若干规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。先行先试未达预期时，合规、无不正当获益且未损害公共利益与他人合法权益等条件可支持依法从轻、减轻或免除责任 -/
def listedPilotConditions (pilot unmetExpectations compliant improperGain publicHarm rightsHarm : Bool) :
    Bool :=
  pilot && unmetExpectations && compliant && !improperGain && !publicHarm && !rightsHarm

theorem improperGainBarsPilotEligibility
    (pilot unmetExpectations compliant publicHarm rightsHarm : Bool) :
    listedPilotConditions pilot unmetExpectations compliant true publicHarm rightsHarm = false := by
  simp [listedPilotConditions]

example : listedPilotConditions true true true false false false = true := by decide
example : listedPilotConditions true true true false false true = false := by decide
```

</details>

### [保定市全民健身条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4)

索引公布日 2024-04-01，施行日 2024-05-01。

> 第二十四条　新建居民住宅区应当依照法律法规和国家规定的标准配套建设全民健身设施，并与居民住宅区主体工程同步规划、同步设计、同步建设、同步验收、同步交付，禁止挪用或者侵占。
> 改建、扩建居民住宅区应当按照国家、省和本市有关规划、规定配套建设全民健身设施。

[第 24 条 · 第一款新建住宅区配套全民健身设施 · 查看 Lean 形式化](保定市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款新建住宅区配套全民健身设施。依规配套、五环节同步且无挪用或侵占 -/
def newResidentialFacilitiesCompliant
    (builtToStandards planned designed constructed accepted delivered
     diverted occupied : Bool) : Bool :=
  builtToStandards && planned && designed && constructed && accepted && delivered &&
    !diverted && !occupied

theorem newResidentialFacilitiesRequireJointAcceptance (accepted : Bool) :
    newResidentialFacilitiesCompliant true true true true accepted true false false =
      accepted := by
  cases accepted <;> rfl

example : newResidentialFacilitiesCompliant true true true true true true false false =
    true := by decide
example : newResidentialFacilitiesCompliant true true true true false true false false =
    false := by decide
example : newResidentialFacilitiesCompliant true true true true true true true false =
    false := by decide
```

</details>

> 第二十六条　全民健身设施管理维护责任单位按照下列规定确定：
> （一）政府投资建设的，由政府或者体育行政部门确定的单位负责；
> （二）社会力量投资建设的，由产权人或者由其确定的单位负责；
> （三）利用体育彩票公益金等资金建设的，由受资助单位负责；
> （四）居民住宅区配套建设的，按照土地使用权出让合同约定和相关法律法规等规定予以确定；
> （五）学校配套建设的，由学校或者由其确定的单位负责；
> （六）国家机关、企业事业单位和其他组织内部建设的，由产权人或者由其确定的单位负责；
> （七）捐赠的，由受捐赠单位负责。
> 依照前款规定无法确定管理维护责任单位的，由县级人民政府体育行政部门会同全民健身设施所在地乡镇人民政府、街道办事处确定相应单位负责管理与维护。

[第 26 条 · 第二款责任单位无法依第一款确定时的程序 · 查看 Lean 形式化](保定市全民健身条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款责任单位无法依第一款确定时的程序。由县级体育行政部门会同设施所在地乡镇或街道确定 -/
def fallbackDesignationRequired (identifiedUnderListedRules : Bool) : Bool :=
  !identifiedUnderListedRules

def fallbackDesignationCompliant
    (identifiedUnderListedRules countySportsDepartment siteTownshipOrSubdistrict : Bool) :
    Bool :=
  fallbackDesignationRequired identifiedUnderListedRules && countySportsDepartment &&
    siteTownshipOrSubdistrict

theorem fallbackDesignationRequiresLocalParticipation (countySportsDepartment : Bool) :
    fallbackDesignationCompliant false countySportsDepartment false = false := by
  cases countySportsDepartment <;> rfl

example : fallbackDesignationCompliant false true true = true := by decide
example : fallbackDesignationCompliant true true true = false := by decide
example : fallbackDesignationCompliant false true false = false := by decide
```

</details>

### [保定市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399)

2021年7月8日通过，2021年9月29日河北省人大常委会批准，2021年10月12日公布。

> 第八条　城市管理综合行政执法部门在养犬管理工作中，负责指导和监督公园、广场等公共场所设置犬只禁入标识，查处破坏城市市容和环境卫生的违法养犬行为。

[第 8 条 · 城管执法职责 · 查看 Lean 形式化](保定市养犬管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城管执法职责。对公园、广场等公共场所指导监督设置犬只禁入标识，对破坏市容或环境卫生的违法养犬行为予以查处。 -/
inductive SignDuty where
  | guideInstallation | superviseInstallation
  deriving DecidableEq

def signOversight (publicPlace : Bool) : List SignDuty :=
  if publicPlace then [.guideInstallation, .superviseInstallation] else []
def investigates (unlawful harmsAppearance harmsSanitation : Bool) : Bool :=
  unlawful && (harmsAppearance || harmsSanitation)

theorem noInvestigationWithoutViolation (appearance sanitation : Bool) :
    investigates false appearance sanitation = false := rfl

example : signOversight true = [.guideInstallation, .superviseInstallation] ∧ investigates true false true = true := by decide
example : signOversight false = [] ∧ investigates true false false = false := by decide
```

</details>

> 第十九条　本行政区域内实行养犬登记制度，养犬人应当在犬只取得犬狂犬病免疫证明后十日内，向县级公安机关申请办理养犬登记，养犬登记应当按期年检。

[第 19 条 · 全文 · 查看 Lean 形式化](保定市养犬管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsRegistrationRequirements (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) : Prop :=
  daysSinceCertificate ≤ 10 ∧ appliedToCountyPolice = true ∧ inspectedOnTime = true

theorem late_application_precludes_compliance (daysSinceCertificate : Nat)
    (appliedToCountyPolice inspectedOnTime : Bool) (late : 10 < daysSinceCertificate) :
    ¬ meetsRegistrationRequirements daysSinceCertificate appliedToCountyPolice inspectedOnTime := by
  intro meets
  exact Nat.not_lt_of_ge meets.1 late

example : meetsRegistrationRequirements 10 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 11 true true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 false true := by
  unfold meetsRegistrationRequirements
  decide
example : ¬ meetsRegistrationRequirements 10 true false := by
  unfold meetsRegistrationRequirements
  decide
```

</details>

> 第二十五条　重点管理区内个人养犬的，每户限养两只。接受临时寄养的犬只超过十五日的视同养犬。
> 母犬繁殖的幼犬超出前款规定饲养数量的犬只，养犬人应当在幼犬出生后的三个月之内自行妥善处理。

[第 25 条 · 重点管理区个人家庭养犬 · 查看 Lean 形式化](保定市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区个人家庭养犬。每户最多两只，临时寄养超过十五日计入。繁殖幼犬造成超额时，应于出生后三个月内自行妥善处理。 -/
def dogsCount (owned : Nat) (fosterDays : List Nat) : Nat :=
  owned + (fosterDays.filter (fun days => decide (15 < days))).length

def withinHouseholdLimit (owned : Nat) (fosterDays : List Nat) : Bool :=
  decide (dogsCount owned fosterDays ≤ 2)

def puppyDispositionCompliant (owned newborns : Nat) (fosterDays : List Nat)
    (daysSinceBirth daysUntilThreeMonthDeadline : Nat) (properlyHandled : Bool) : Bool :=
  let count := dogsCount owned fosterDays
  decide (count + newborns ≤ 2 ∨ newborns = 0) ||
    (properlyHandled && decide (daysSinceBirth ≤ daysUntilThreeMonthDeadline))

theorem fosteringThreshold :
    withinHouseholdLimit 2 [15] = true ∧ withinHouseholdLimit 2 [16] = false := by decide

example : withinHouseholdLimit 1 [15, 16] = true := by decide
example : puppyDispositionCompliant 1 2 [] 90 90 true = true := by decide
example : puppyDispositionCompliant 1 2 [] 91 90 true = false := by decide
example : puppyDispositionCompliant 1 2 [] 90 90 false = false := by decide
```

</details>

> 第五十条　无证无照从事犬只经营的，由农业农村和市场监督管理部门依据《中华人民共和国动物防疫法》《无证无照经营查处办法》等相关法律法规予以处罚。

[第 50 条 · 无证无照犬只经营的处罚职责 · 查看 Lean 形式化](保定市养犬管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无证无照犬只经营的处罚职责。依条文的无证无照情形，农业农村和市场监督管理部门依法处理。该模型仅列处罚触发条件及主管部门。 -/
inductive BusinessAuthority where
  | agricultureAndRuralAffairs
  | marketRegulation
  deriving DecidableEq

def businessEnforcement (operates hasPermit hasLicense : Bool) : List BusinessAuthority :=
  if operates && !hasPermit && !hasLicense then
    [.agricultureAndRuralAffairs, .marketRegulation]
  else []

theorem bothAuthoritiesForUnlicensedOperation :
    businessEnforcement true false false =
      [.agricultureAndRuralAffairs, .marketRegulation] := rfl

example : businessEnforcement false false false = [] := by decide
example : businessEnforcement true true true = [] := by decide
```

</details>

> 第五十五条　本条例实施前已经依法办理的犬只免疫和养犬登记继续有效，但纳入犬只禁养名录的除外。

[第 55 条 · 既有手续的效力衔接 · 查看 Lean 形式化](保定市养犬管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有手续的效力衔接。条例实施前依法办理的犬只免疫和养犬登记原则上继续有效，纳入禁养名录除外。仅处理手续效力。 -/
def priorProcedureContinues (completedBefore lawful listed : Bool) : Bool :=
  completedBefore && lawful && !listed

theorem prohibitedListingBarsContinuation (prior lawful : Bool) :
    priorProcedureContinues prior lawful true = false := by
  cases prior <;> cases lawful <;> rfl

example : priorProcedureContinues true true false = true := by decide
example : priorProcedureContinues false true false = false := by decide
```

</details>

### [保定市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965)

索引公布日 2023-09-25，施行日 2023-12-08。

> 第三十四条　重点保护保定古城“靴城四关错十字、市阁莲漪直隶署”的传统空间格局。

[第 34 条 · 传统空间格局 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统空间格局。古城重点保护原文所列的传统空间格局，涵盖其靴城四关错十字以及市阁、莲漪、直隶署。 -/
def oldCityPriorityProtection (protectsBootCityFourGatesOffsetCross protectsCityPavilionLianyiAndZhiliOfficeLayout : Bool) : Bool :=
  protectsBootCityFourGatesOffsetCross && protectsCityPavilionLianyiAndZhiliOfficeLayout

theorem oldCityPriorityProtectionIff (protectsBootCityFourGatesOffsetCross protectsCityPavilionLianyiAndZhiliOfficeLayout : Bool) :
    oldCityPriorityProtection protectsBootCityFourGatesOffsetCross protectsCityPavilionLianyiAndZhiliOfficeLayout = true ↔ protectsBootCityFourGatesOffsetCross = true ∧ protectsCityPavilionLianyiAndZhiliOfficeLayout = true := by
  simp [oldCityPriorityProtection, Bool.and_eq_true]

example : oldCityPriorityProtection true true = true := by decide
example : oldCityPriorityProtection false true = false := by decide
example : oldCityPriorityProtection true false = false := by decide
```

</details>

> 第三十五条　修缮古城墙，控制护城河、府河、长城南大街等沿线绿地，串联现有公园绿地，保持古城独特的“靴形”城垣轮廓形制。

[第 35 条 · 城垣轮廓 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城垣轮廓。应修缮城墙、管控沿线绿地、连通现有公园绿地并保持靴形城垣轮廓。 -/
def oldCityWallPreservation (repairsOldCityWall controlsMoatFuRiverAndSouthChangchengAvenueGreenery linksExistingParkGreenSpaces preservesBootShapedOutline : Bool) : Bool :=
  repairsOldCityWall && controlsMoatFuRiverAndSouthChangchengAvenueGreenery && linksExistingParkGreenSpaces && preservesBootShapedOutline

theorem oldCityWallPreservationIff (repairsOldCityWall controlsMoatFuRiverAndSouthChangchengAvenueGreenery linksExistingParkGreenSpaces preservesBootShapedOutline : Bool) :
    oldCityWallPreservation repairsOldCityWall controlsMoatFuRiverAndSouthChangchengAvenueGreenery linksExistingParkGreenSpaces preservesBootShapedOutline = true ↔ repairsOldCityWall = true ∧ controlsMoatFuRiverAndSouthChangchengAvenueGreenery = true ∧ linksExistingParkGreenSpaces = true ∧ preservesBootShapedOutline = true := by
  simp [oldCityWallPreservation, Bool.and_eq_true, and_assoc]

example : oldCityWallPreservation true true true true = true := by decide
example : oldCityWallPreservation false true true true = false := by decide
example : oldCityWallPreservation true false true true = false := by decide
example : oldCityWallPreservation true true false true = false := by decide
example : oldCityWallPreservation true true true false = false := by decide
```

</details>

> 第三十六条　保护以东大街、西大街、莲池南大街（东大街以南段）、北大街为代表的古城内历史街巷。维修、改善、整治沿街建筑物及构筑物，保持与周边文物保护单位、历史建筑风貌相协调。

[第 36 条 · 历史街巷及沿街建筑 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史街巷及沿街建筑。保护古城历史街巷，维修改善整治沿街建筑物、构筑物并与周边文物保护单位、历史建筑风貌协调。 -/
def historicStreetsProtection (protectsHistoricStreets repairsImprovesAndRenovatesStreetStructures harmonizesWithNearbyProtectedRelics harmonizesWithNearbyHistoricBuildings : Bool) : Bool :=
  protectsHistoricStreets && repairsImprovesAndRenovatesStreetStructures && harmonizesWithNearbyProtectedRelics && harmonizesWithNearbyHistoricBuildings

theorem historicStreetsProtectionIff (protectsHistoricStreets repairsImprovesAndRenovatesStreetStructures harmonizesWithNearbyProtectedRelics harmonizesWithNearbyHistoricBuildings : Bool) :
    historicStreetsProtection protectsHistoricStreets repairsImprovesAndRenovatesStreetStructures harmonizesWithNearbyProtectedRelics harmonizesWithNearbyHistoricBuildings = true ↔ protectsHistoricStreets = true ∧ repairsImprovesAndRenovatesStreetStructures = true ∧ harmonizesWithNearbyProtectedRelics = true ∧ harmonizesWithNearbyHistoricBuildings = true := by
  simp [historicStreetsProtection, Bool.and_eq_true, and_assoc]

example : historicStreetsProtection true true true true = true := by decide
example : historicStreetsProtection false true true true = false := by decide
example : historicStreetsProtection true false true true = false := by decide
example : historicStreetsProtection true true false true = false := by decide
example : historicStreetsProtection true true true false = false := by decide
```

</details>

> 第三十八条　划定总督署—西大街、东大街—北大街、淮军公所—清河道署等历史文化街区的核心保护范围和建设控制地带。保护和延续街区的传统格局、历史风貌及与其相互依存的自然景观和环境。

[第 38 条 · 历史文化街区 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化街区。划定历史文化街区核心保护范围和建设控制地带，保护和延续传统格局、历史风貌及相互依存的自然景观和环境。 -/
def historicDistrictPreservation (designatesCoreProtectionArea designatesConstructionControlZone preservesTraditionalLayout preservesHistoricCharacter preservesRelatedLandscapeAndEnvironment : Bool) : Bool :=
  designatesCoreProtectionArea && designatesConstructionControlZone && preservesTraditionalLayout && preservesHistoricCharacter && preservesRelatedLandscapeAndEnvironment

theorem historicDistrictPreservationIff (designatesCoreProtectionArea designatesConstructionControlZone preservesTraditionalLayout preservesHistoricCharacter preservesRelatedLandscapeAndEnvironment : Bool) :
    historicDistrictPreservation designatesCoreProtectionArea designatesConstructionControlZone preservesTraditionalLayout preservesHistoricCharacter preservesRelatedLandscapeAndEnvironment = true ↔ designatesCoreProtectionArea = true ∧ designatesConstructionControlZone = true ∧ preservesTraditionalLayout = true ∧ preservesHistoricCharacter = true ∧ preservesRelatedLandscapeAndEnvironment = true := by
  simp [historicDistrictPreservation, Bool.and_eq_true, and_assoc]

example : historicDistrictPreservation true true true true true = true := by decide
example : historicDistrictPreservation false true true true true = false := by decide
example : historicDistrictPreservation true false true true true = false := by decide
example : historicDistrictPreservation true true false true true = false := by decide
example : historicDistrictPreservation true true true false true = false := by decide
example : historicDistrictPreservation true true true true false = false := by decide
```

</details>

> 第四十一条　适度疏解影响古城风貌与历史文化氛围的大型商业综合体、批发市场、工厂、大型体育场、中小学校等，依法改造影响古城风貌的建筑物、构筑物，拆除违法建筑物、构筑物。

[第 41 条 · 疏解、改造与拆除 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疏解、改造与拆除。适度疏解影响古城风貌与历史文化氛围的大型设施，依法改造影响古城风貌的建筑构筑物，拆除违法建筑构筑物。 -/
def oldCityInterventions (listedLargeFacility harmsCityscape harmsHistoricAtmosphere isStructure
    unlawfulStructure : Bool) : Bool × Bool × Bool :=
  (listedLargeFacility && harmsCityscape && harmsHistoricAtmosphere,
   isStructure && harmsCityscape,
   isStructure && unlawfulStructure)

theorem historicCityAlterationRemedy (listedLargeFacility harmsHistoricAtmosphere : Bool) :
    (oldCityInterventions listedLargeFacility true harmsHistoricAtmosphere true false).2 = (true, false) := by
  rfl

example : oldCityInterventions true true true true true = (true, true, true) := by decide
example : oldCityInterventions true false false true false = (false, false, false) := by decide
```

</details>

> 第四十五条　设置主题旅游环线，串联古城内历史文化资源，整体引导历史城区文化旅游发展。

[第 45 条 · 主题旅游环线 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主题旅游环线。设置主题旅游环线，应串联古城历史文化资源，整体引导历史城区文化旅游发展。 -/
def themedHistoricTourismRoute (establishesThemedLoop linksHistoricAndCulturalResources guidesDistrictTourismOverall : Bool) : Bool :=
  establishesThemedLoop && linksHistoricAndCulturalResources && guidesDistrictTourismOverall

theorem themedHistoricTourismRouteIff (establishesThemedLoop linksHistoricAndCulturalResources guidesDistrictTourismOverall : Bool) :
    themedHistoricTourismRoute establishesThemedLoop linksHistoricAndCulturalResources guidesDistrictTourismOverall = true ↔ establishesThemedLoop = true ∧ linksHistoricAndCulturalResources = true ∧ guidesDistrictTourismOverall = true := by
  simp [themedHistoricTourismRoute, Bool.and_eq_true, and_assoc]

example : themedHistoricTourismRoute true true true = true := by decide
example : themedHistoricTourismRoute false true true = false := by decide
example : themedHistoricTourismRoute true false true = false := by decide
example : themedHistoricTourismRoute true true false = false := by decide
```

</details>

> 第四十九条　鼓励单位和个人在保护对象保护范围内，以下列方式利用历史文化资源：
> （一）设立特色博物馆、陈列馆、纪念馆等；
> （二）开展民间艺术表演活动、拍摄影视作品等；
> （三）设置非物质文化遗产代表性传承人工作室、传习所等，研究和传承非物质文化遗产；
> （四）开放符合条件的历史建筑作为公共场所；
> （五）制作、展示、推广传统手工艺品；
> （六）建立教育体验基地；
> （七）其他公益性保护利用活动。

[第 49 条 · 保护范围内的历史建筑开放 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的历史建筑开放。鼓励单位和个人将符合条件的历史建筑开放作为公共场所 -/
def encouragesPublicOpening (withinProtectedScope eligibleHistoricBuilding : Bool) : Bool :=
  withinProtectedScope && eligibleHistoricBuilding

theorem publicOpeningRequiresScopeAndEligibility (scope eligible : Bool) :
    encouragesPublicOpening scope eligible = true ↔ scope = true ∧ eligible = true := by
  cases scope <;> cases eligible <;> decide

example : encouragesPublicOpening true true = true := rfl
example : encouragesPublicOpening true false = false := rfl
```

</details>

> 第五十七条　违反本条例规定，在历史城区、历史文化街区、名镇、名村、传统村落、历史文化风貌区和历史建筑保护范围内擅自进行新建、改建、扩建活动的，由负责行使城乡规划处罚权的部门、乡（镇）人民政府责令停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，并处建设工程造价百分之十以下的罚款。

[第 57 条 · 能消除规划影响的罚款 · 查看 Lean 形式化](保定市历史文化名城保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 能消除规划影响的罚款。擅自建设尚可采取改正措施消除规划影响时，罚款为工程造价百分之五至百分之十 -/
def correctableFine (constructionCost fine : Nat) : Prop :=
  5 * constructionCost ≤ 100 * fine ∧ 100 * fine ≤ 10 * constructionCost

theorem correctableFineIncludesBothEndpoints (costUnit : Nat) :
    correctableFine (100 * costUnit) (5 * costUnit) ∧
      correctableFine (100 * costUnit) (10 * costUnit) := by
  unfold correctableFine
  omega

example : correctableFine 1000 80 := by unfold correctableFine; decide
example : ¬ correctableFine 1000 101 := by unfold correctableFine; decide
```

</details>

### [保定市城市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0)

索引公布日 2020-12-07，施行日 2021-02-01。

> 第十一条　经法定审批程序，新建城市公共汽车客运设施用地的地上地下空间，可以按照市场化原则实施土地综合开发;现有城市公共汽车客运设施用地，在符合规划并且不改变用途的前提下，原土地使用者可以实施立体开发。开发收益应当专项用于城市公共汽车客运基础设施建设和弥补运营亏损。

[第 11 条 · 第二分句，现有客运设施用地的立体开发 · 查看 Lean 形式化](保定市城市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二分句，现有客运设施用地的立体开发。原土地使用者实施立体开发，须符合规划且不改变用途。 -/
def existingSiteDevelopmentAllowed (originalUser planConformant changesUse : Bool) : Bool :=
  originalUser && planConformant && !changesUse

theorem existingSiteChangeOfUseBarsDevelopment (originalUser planConformant : Bool) :
    existingSiteDevelopmentAllowed originalUser planConformant true = false := by
  cases originalUser <;> cases planConformant <;> rfl

example : existingSiteDevelopmentAllowed true true false = true := rfl
example : existingSiteDevelopmentAllowed false true false = false := rfl
```

</details>

> 第三十九条　公共汽车发生故障、事故或者其他原因无法正常行驶时，驾驶员和乘务员应当向乘客说明原因，并组织乘客免费转乘同线路的其他运营车辆，后续运营车辆的驾驶员和乘务员不得无故拒载或超载，并及时报告运营企业。

[第 39 条 · 首句，车辆无法正常行驶时的告知及转乘 · 查看 Lean 形式化](保定市城市公共汽车客运条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句，车辆无法正常行驶时的告知及转乘。公共汽车不能正常行驶时，驾驶员和乘务员须说明原因，并组织免费转乘同线路的其他运营车辆。 -/
def interruptedServiceTransferComplies
    (canProceed explained arranged otherOperatingVehicle sameRoute free : Bool) : Bool :=
  canProceed || (explained && arranged && otherOperatingVehicle && sameRoute && free)

theorem interruptedServicePaidTransferInsufficient
    (explained arranged otherOperatingVehicle sameRoute : Bool) :
    interruptedServiceTransferComplies false explained arranged otherOperatingVehicle
      sameRoute false = false := by
  simp [interruptedServiceTransferComplies]

example : interruptedServiceTransferComplies false true true true true true = true := rfl
example : interruptedServiceTransferComplies false true true true false true = false := rfl
```

</details>

### [保定市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92)

索引公布日 2022-04-08，施行日 2022-06-01。

> 第十四条　下列区域城市绿线的调整，不得减少绿线范围内的绿地面积：
> （一）综合公园、专类公园等公园绿地；
> （二）重要的防护绿地；
> （三）城市风貌保护区、饮用水源地保护区、湿地以及其他对本市生态环境保护有重要意义的绿地；
> （四）法律法规规定的其他区域。

[第 14 条 · 列举区域的绿线调整面积限制 · 查看 Lean 形式化](保定市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举区域的绿线调整面积限制。公园绿地等列举区域调整绿线时，调整后绿地面积不得小于调整前面积 -/
def greenLineAreaRestriction (listedArea : Bool) (before after : Nat) : Prop :=
  listedArea = true → before ≤ after

theorem equalAreaSatisfiesRestriction (before : Nat) :
    greenLineAreaRestriction true before before := by
  intro _
  exact Nat.le_refl before

example : greenLineAreaRestriction true 10 12 := by
  intro _
  decide

example : ¬ greenLineAreaRestriction true 10 9 := by
  intro restricted
  exact (by decide : ¬ (10 ≤ 9)) (restricted rfl)
```

</details>

> 第十五条　下列事项在报请批准前，应当经市、县（市）国土空间规划委员会审议：
> （一）编制或者修改城市绿地系统规划；
> （二）划定或者调整城市绿线；
> （三）改变城市绿地性质；
> （四）绿地面积达不到规定标准而确需建设的建设项目；
> （五）重要的城市园林绿化工程设计方案；
> （六）涉及城市园林绿化的其他重大事项。
> 对前款规定的事项，有关机关在依法作出审批或者批准决定前，应当按照规定组织专家论证并向社会公示，听取公众意见。

[第 15 条 · 所列事项的报批及审批程序 · 查看 Lean 形式化](保定市城市园林绿化条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列事项的报批及审批程序。报请批准前须经规划委员会审议，决定前须组织专家论证并公示听取公众意见 -/
def greenPlanningApprovalProcedure
    (committeeBeforeSubmission expertsBeforeDecision publishedBeforeDecision
      heardPublicBeforeDecision : Bool) : Bool :=
  committeeBeforeSubmission && expertsBeforeDecision && publishedBeforeDecision &&
    heardPublicBeforeDecision

theorem missingCommitteeReviewFails :
    greenPlanningApprovalProcedure false true true true = false := by decide

example : greenPlanningApprovalProcedure true true true true = true := by decide
example : greenPlanningApprovalProcedure true true false true = false := by decide
```

</details>

### [保定市城市市容和环境卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第二条　本条例适用于本市行政区域内城市建成区、县级人民政府所在地建成区以及市、县级人民政府划定并公布的其他实行城市化管理区域的市容和环境卫生管理活动。
> 建制镇城区，可以参照本条例执行。

[第 2 条 · 本市市容环卫管理活动的直接适用区域 · 查看 Lean 形式化](保定市城市市容和环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市市容环卫管理活动的直接适用区域。城市建成区、县级政府所在地建成区，以及经市或县政府划定并公布的其他城市化管理区域均纳入直接适用范围 -/
def directlyApplies
    (inMunicipality sanitationActivity cityBuiltUp countySeatBuiltUp urbanManaged designated published : Bool) :
    Prop :=
  inMunicipality = true ∧ sanitationActivity = true ∧
    (cityBuiltUp = true ∨ countySeatBuiltUp = true ∨
      (urbanManaged = true ∧ designated = true ∧ published = true))

theorem designationWithoutPublicationInsufficient :
    ¬ directlyApplies true true false false true true false := by
  unfold directlyApplies
  decide

example : directlyApplies true true false false true true true :=
  ⟨rfl, rfl, Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩
example : ¬ directlyApplies true false true false false false false := by
  unfold directlyApplies
  decide
```

</details>

> 第十六条　城市道路、公园、公共广场等公共场所照明设施的设置应当符合城市容貌标准和环境保护要求，按照规划要求建设。公共场所照明设施的设置单位或者管理单位应当加强照明设施的维护管理，做到整洁美观、使用安全、节能环保，并按照规定时间科学合理开闭照明设施。

[第 16 条 · 城市公共场所照明设施设置条件 · 查看 Lean 形式化](保定市城市市容和环境卫生条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共场所照明设施设置条件。设置应符合城市容貌标准、环境保护要求并按规划建设 -/
def publicLightingInstallationSatisfied (appearance environment planning : Bool) : Prop :=
  appearance = true ∧ environment = true ∧ planning = true

theorem planningAloneInsufficient (appearance environment : Bool)
    (h : appearance = false ∨ environment = false) :
    ¬ publicLightingInstallationSatisfied appearance environment true := by
  intro installation
  rcases h with ha | he
  · cases ha.symm.trans installation.1
  · cases he.symm.trans installation.2.1

example : publicLightingInstallationSatisfied true true true := ⟨rfl, rfl, rfl⟩
example : ¬ publicLightingInstallationSatisfied true false true :=
  planningAloneInsufficient true false (Or.inr rfl)
```

</details>

### [保定市城市更新条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314)

索引公布日 2024-12-05，施行日 2024-12-30。

> 第十一条　市、县级人民政府城市更新主管部门会同有关部门编制城市更新单元策划方案，报本级人民政府批准。
> 城市更新单元策划方案以城市更新规划为指引，综合考虑未来发展定位、存量更新资源、公共要素配置、空间布局等因素，确定更新总量控制、规划调整建议、更新项目划定等相关内容。
> 城市更新单元作为具备城市更新价值相对成片的区域，可以包含一个或者多个更新项目。

[第 11 条 · 第三款更新项目数量 · 查看 Lean 形式化](保定市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款更新项目数量。一个城市更新单元可以包含一个或者多个更新项目 -/
def updateUnitProjectCountAllowed (projects : Nat) : Prop :=
  1 ≤ projects

theorem addingAnUpdateProjectPreservesPositiveCount (projects : Nat)
    (h : updateUnitProjectCountAllowed projects) :
    updateUnitProjectCountAllowed (projects + 1) := by
  unfold updateUnitProjectCountAllowed at *
  omega

example : updateUnitProjectCountAllowed 2 := by
  unfold updateUnitProjectCountAllowed
  decide

example : ¬ updateUnitProjectCountAllowed 0 := by
  unfold updateUnitProjectCountAllowed
  decide
```

</details>

> 第二十六条　在城市更新活动中，应当按照海绵城市、韧性城市建设要求，提高城市防涝、防洪、防疫、防灾和应急避险等能力。

[第 26 条 · 更新能力建设 · 查看 Lean 形式化](保定市城市更新条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 更新能力建设。城市更新依照海绵城市、韧性城市建设要求，提高防涝、防洪、防疫、防灾及应急避险等能力。 -/
def urbanRenewalCapacity (spongeCityRequirements resilientCityRequirements improvesWaterloggingPrevention improvesFloodPrevention improvesEpidemicPrevention improvesDisasterPrevention improvesEmergencyAvoidance : Bool) : Bool :=
  spongeCityRequirements && resilientCityRequirements && improvesWaterloggingPrevention && improvesFloodPrevention && improvesEpidemicPrevention && improvesDisasterPrevention && improvesEmergencyAvoidance

theorem urbanRenewalCapacityIff (spongeCityRequirements resilientCityRequirements improvesWaterloggingPrevention improvesFloodPrevention improvesEpidemicPrevention improvesDisasterPrevention improvesEmergencyAvoidance : Bool) :
    urbanRenewalCapacity spongeCityRequirements resilientCityRequirements improvesWaterloggingPrevention improvesFloodPrevention improvesEpidemicPrevention improvesDisasterPrevention improvesEmergencyAvoidance = true ↔ spongeCityRequirements = true ∧ resilientCityRequirements = true ∧ improvesWaterloggingPrevention = true ∧ improvesFloodPrevention = true ∧ improvesEpidemicPrevention = true ∧ improvesDisasterPrevention = true ∧ improvesEmergencyAvoidance = true := by
  simp [urbanRenewalCapacity, Bool.and_eq_true, and_assoc]

example : urbanRenewalCapacity true true true true true true true = true := by decide
example : urbanRenewalCapacity false true true true true true true = false := by decide
example : urbanRenewalCapacity true false true true true true true = false := by decide
example : urbanRenewalCapacity true true false true true true true = false := by decide
example : urbanRenewalCapacity true true true false true true true = false := by decide
example : urbanRenewalCapacity true true true true false true true = false := by decide
example : urbanRenewalCapacity true true true true true false true = false := by decide
example : urbanRenewalCapacity true true true true true true false = false := by decide
```

</details>

> 第三十四条　在符合规划且不改变用地主体的条件下，利用存量房产、土地资源用于发展国家、本省和本市支持的新产业、新业态的，在纳入城市更新年度实施计划后，可享受按原用途、原权利类型使用土地的五年过渡期政策。
> 对改造项目中已批未用边角地、夹心地、插花地等三亩以下的零星土地，可与周边用地整合实施。在符合国土空间规划且不影响风貌的前提下，改造项目可增加用地功能的兼容性。

[第 34 条 · 第一款五年过渡期资格 · 查看 Lean 形式化](保定市城市更新条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款五年过渡期资格。符合规划且用地主体不变，利用存量房产或土地资源发展受支持的新产业新业态并纳入年度实施计划时，可以享受五年过渡期 -/
def fiveYearTransitionEligible (planningCompliant sameLandUser usesExistingResources
    supportedNewIndustryOrFormat inAnnualPlan : Bool) : Bool :=
  planningCompliant && sameLandUser && usesExistingResources &&
    supportedNewIndustryOrFormat && inAnnualPlan

theorem transitionRequiresAnnualPlan (planning sameUser existing supported : Bool) :
    fiveYearTransitionEligible planning sameUser existing supported false = false := by
  simp [fiveYearTransitionEligible]

example : fiveYearTransitionEligible true true true true true = true := by decide
example : fiveYearTransitionEligible true false true true true = false := by decide
```

</details>

### [保定市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3)

索引公布日 2026-10-09，施行日 2026-10-09。

> 第十三条　新建、改建、扩建排放大气污染物的建设项目除遵守国家、本省有关建设项目环境保护管理的规定外，还应当符合本市产业规划和生态功能区划的相关规定。
> 向大气排放污染物的，应当符合大气污染物排放标准，遵守重点大气污染物排放总量控制指标。

[第 13 条 · 两款中的建设项目管理和排放条件 · 查看 Lean 形式化](保定市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款中的建设项目管理和排放条件。新建、改建、扩建排放大气污染物的建设项目同时遵守国家、省建设项目环保管理规定及保定市产业规划与生态功能区划。向大气排放污染物的，还须符合排放标准和重点大气污染物总量控制指标。 -/
inductive ProjectChange where
  | newConstruction | alteration | expansion | other
  deriving DecidableEq

structure AirProject where
  change : ProjectChange
  isPollutantEmittingProject : Bool
  emitsAirPollutants : Bool
  satisfiesNationalProjectRules : Bool
  satisfiesProvincialProjectRules : Bool
  satisfiesCityIndustrialPlan : Bool
  satisfiesEcologicalZoning : Bool
  satisfiesEmissionStandards : Bool
  satisfiesKeyPollutantTotalControls : Bool

def satisfiesProjectRules (p : AirProject) : Prop :=
  (p.change ≠ .other ∧ p.isPollutantEmittingProject = true →
    p.satisfiesNationalProjectRules = true ∧ p.satisfiesProvincialProjectRules = true ∧
      p.satisfiesCityIndustrialPlan = true ∧ p.satisfiesEcologicalZoning = true) ∧
  (p.emitsAirPollutants = true →
    p.satisfiesEmissionStandards = true ∧ p.satisfiesKeyPollutantTotalControls = true)

theorem coveredExpansionMustSatisfyBothParagraphs (p : AirProject)
    (h : satisfiesProjectRules p) (expanded : p.change = .expansion)
    (covered : p.isPollutantEmittingProject = true) (emits : p.emitsAirPollutants = true) :
    (p.satisfiesNationalProjectRules = true ∧ p.satisfiesProvincialProjectRules = true ∧
      p.satisfiesCityIndustrialPlan = true ∧ p.satisfiesEcologicalZoning = true) ∧
    (p.satisfiesEmissionStandards = true ∧ p.satisfiesKeyPollutantTotalControls = true) := by
  have relevantChange : p.change ≠ .other := by simp [expanded]
  exact ⟨h.1 ⟨relevantChange, covered⟩, h.2 emits⟩

example : satisfiesProjectRules ⟨.expansion, true, true, true, true, true, true, true, true⟩ := by
  unfold satisfiesProjectRules
  decide

example : ¬ satisfiesProjectRules ⟨.expansion, true, true, true, true, true, false, true, true⟩ := by
  unfold satisfiesProjectRules
  decide

example : ¬ satisfiesProjectRules ⟨.other, true, true, true, true, true, true, true, false⟩ := by
  unfold satisfiesProjectRules
  decide
```

</details>

> 第四十二条　承接北京、天津相关产业转移时，对区域大气环境质量有重大影响的建设项目应当进行会商；建立执法协作机制，开展联合执法、跨区域执法、交叉执法，共同打击违法排污行为。

[第 42 条 · 第一分句中的项目会商 · 查看 Lean 形式化](保定市大气污染防治条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一分句中的项目会商。承接北京或者天津相关产业转移时，对区域大气环境质量有重大影响的建设项目须会商。 -/
inductive TransferOrigin where
  | beijing | tianjin | other
  deriving DecidableEq

def mustConsultOnTransferredProject (origin : TransferOrigin)
    (acceptsRelevantIndustryTransfer isConstructionProject materiallyAffectsRegionalAir : Bool) : Prop :=
  (origin = .beijing ∨ origin = .tianjin) ∧ acceptsRelevantIndustryTransfer = true ∧
    isConstructionProject = true ∧ materiallyAffectsRegionalAir = true

theorem consultationRequiresTransferAndMajorImpact
    (origin : TransferOrigin) (acceptsTransfer project majorImpact : Bool)
    (h : mustConsultOnTransferredProject origin acceptsTransfer project majorImpact) :
    (origin = .beijing ∨ origin = .tianjin) ∧ acceptsTransfer = true ∧ majorImpact = true :=
  ⟨h.1, h.2.1, h.2.2.2⟩

example : mustConsultOnTransferredProject .tianjin true true true := by
  unfold mustConsultOnTransferredProject
  decide

example : ¬ mustConsultOnTransferredProject .beijing true true false := by
  unfold mustConsultOnTransferredProject
  decide

example : ¬ mustConsultOnTransferredProject .other true true true := by
  unfold mustConsultOnTransferredProject
  decide
```

</details>

### [保定市定窑文化保护传承利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42)

索引公布日 2024-10-10，施行日 2024-11-01。

> 第十条　下列与定窑文化相关的资源，由市人民政府文化和旅游主管部门直接列入保护名录草案，报市人民政府核准公布：
> （一）已经公布的不可移动文物；
> （二）已经认定的可移动文物；
> （三）已经公布为历史建筑的建筑物、构筑物；
> （四）已经公布为工业遗产的窑址、厂址、矿场等工业文化遗存；
> （五）已经公布的非物质文化遗产代表性项目及其代表性传承人、工艺美术大师；
> （六）法律、法规规定需要保护的其他定窑文化资源。

[第 10 条 · 直接列入保护名录草案 · 查看 Lean 形式化](保定市定窑文化保护传承利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接列入保护名录草案。与定窑文化相关且属于法定六类之一的资源，由市文旅部门直接列入名录草案，报市政府核准公布 -/
def directDraftListing
    (related publishedImmovable recognizedMovable publishedHistoricBuilding
      publishedIndustrialHeritage publishedIntangibleEntryOrBearerOrMaster
      otherwiseProtectedByLaw : Bool) : Bool :=
  related && (publishedImmovable || recognizedMovable || publishedHistoricBuilding ||
    publishedIndustrialHeritage || publishedIntangibleEntryOrBearerOrMaster ||
    otherwiseProtectedByLaw)

theorem publishedImmovableRelicRequiresDingKilnLink
    (related movable building industrial intangible other : Bool) :
    directDraftListing related true movable building industrial intangible other = related := by
  simp [directDraftListing]

example : directDraftListing true false true false false false false = true := by decide
example : directDraftListing true false false false false false false = false := by decide
example : directDraftListing false true false false false false false = false := by decide
```

</details>

> 第十三条　定窑文化资源保护名录实行动态管理。已列入保护名录的定窑文化资源，有下列情形之一的，应当退出保护名录：
> （一）定窑文化资源灭失或者丧失保护价值的；
> （二）非物质文化遗产代表性传承人、技艺代表人、工艺美术大师被依法取消资格的；
> （三）其他应当退出保护名录的情形。
> 有上述情形之一的，由定窑文化资源所在地县级人民政府文化和旅游主管部门核实，经市人民政府文化和旅游主管部门审查，报请市人民政府核准后退出保护名录，并向社会公布。

[第 13 条 · 退出保护名录并公布 · 查看 Lean 形式化](保定市定窑文化保护传承利用条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退出保护名录并公布。已列入名录的资源有灭失、丧失保护价值、有关人员资格依法取消或其他应退出情形之一时应退出。退出手续须经县级文旅部门核实、市级文旅部门审查和市政府核准，退出后向社会公布 -/
def requiresRemoval
    (listed destroyed lostValue qualificationLegallyCancelled otherGround : Bool) : Bool :=
  listed && (destroyed || lostValue || qualificationLegallyCancelled || otherGround)

def mayRemoveAndPublish
    (listed destroyed lostValue qualificationLegallyCancelled otherGround
      countyVerification cityReview cityApproval : Bool) : Bool :=
  requiresRemoval listed destroyed lostValue qualificationLegallyCancelled otherGround &&
    countyVerification && cityReview && cityApproval

theorem destroyedResourceStillRequiresCityApproval :
    mayRemoveAndPublish true true false false false true true false = false := by
  decide

example : mayRemoveAndPublish true false false true false true true true = true := by decide
example : mayRemoveAndPublish false true false false false true true true = false := by decide
example : mayRemoveAndPublish true false true false false false true true = false := by decide
```

</details>

### [保定市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf)

索引公布日 2018-03-29，施行日 2018-07-01。

> 第十四条　工业遗存的所有权人、管理人或者使用人可以向文物行政主管部门申报工业遗产，其他单位或者个人可以向文物行政主管部门推荐工业遗产。

[第 14 条 · 申报与推荐主体 · 查看 Lean 形式化](保定市工业遗产保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报与推荐主体。工业遗存的所有权人、管理人或使用人可以申报，其他单位或个人可以推荐 -/
inductive SiteRole where
  | owner
  | manager
  | user
  | other
  deriving DecidableEq

def canApply (role : SiteRole) : Bool :=
  match role with
  | .owner | .manager | .user => true
  | .other => false

def canRecommend (role : SiteRole) : Bool :=
  decide (role = .other)

theorem managerCanApplyAndOthersCanRecommend :
    canApply .manager = true ∧ canRecommend .other = true := by decide

example : canApply .user = true := by decide
example : canApply .other = false := by decide
```

</details>

> 第十六条　符合下列条件之一的工业遗存，市人民政府可以直接认定为市级工业遗产：
> （一）建国后"一五"及"二五"期间建设的国有重点工业企业；
> （二）文革期间建设的具有较大影响力的国有工业企业；
> （三）改革开放以来建设的非常具有代表性的国有工业企业。

[第 16 条 · 市级工业遗产直接认定权限 · 查看 Lean 形式化](保定市工业遗产保护与利用条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级工业遗产直接认定权限。工业遗存符合三个时期各自的国有企业条件之一时，市政府可以直接认定。 -/
inductive ConstructionPeriod where
  | firstFiveYearPlan | secondFiveYearPlan | culturalRevolution | reformEra | other

def directRecognitionAllowed (period : ConstructionPeriod)
    (stateOwned key influential representative : Bool) : Bool :=
  stateOwned && match period with
  | .firstFiveYearPlan | .secondFiveYearPlan => key
  | .culturalRevolution => influential
  | .reformEra => representative
  | .other => false

theorem anyQualifyingPeriodSuffices :
    directRecognitionAllowed .firstFiveYearPlan true true false false = true ∧
    directRecognitionAllowed .secondFiveYearPlan true true false false = true ∧
    directRecognitionAllowed .culturalRevolution true false true false = true ∧
    directRecognitionAllowed .reformEra true false false true = true := by decide

example : directRecognitionAllowed .reformEra true false false true = true := by decide
example : directRecognitionAllowed .secondFiveYearPlan false true true true = false := by decide
```

</details>

> 第十九条　工业遗产集中成片，具有一定规模，工业风貌保存完整，能反映出某一历史时期或某种产业类型的典型风貌特色，有较高历史价值的区域，由市人民政府列为工业遗产保护区，进行整体保护与利用。

[第 19 条 · 工业遗产保护区划定 · 查看 Lean 形式化](保定市工业遗产保护与利用条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产保护区划定。对集中成片、规模达标、风貌完整、能反映典型特色且历史价值较高的区域，由市政府列为保护区并整体保护利用。 -/
def protectedAreaDesignation (clustered sufficientScale intact
    typicalPeriod typicalIndustry highHistoricalValue : Bool) : Bool :=
  intact && clustered && sufficientScale && (typicalPeriod || typicalIndustry) &&
    highHistoricalValue

theorem incompleteCharacterBarsDesignation (cluster scale period industry value : Bool) :
    protectedAreaDesignation cluster scale false period industry value = false := rfl

example : protectedAreaDesignation true true true false true true = true := by decide
example : protectedAreaDesignation true true true false false true = false := by decide
```

</details>

> 第二十九条　不可移动的工业遗产权属变更的，工业遗产所有权人应当将变更情况书面报告市文物行政主管部门。

[第 29 条 · 不可移动工业遗产的权属变更 · 查看 Lean 形式化](保定市工业遗产保护与利用条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动工业遗产的权属变更。不可移动工业遗产权属变更时，所有权人应向市文物行政主管部门书面报告 -/
def ownerMustReportInWritingToCityAuthority (immovable ownershipChanged : Bool) : Bool :=
  immovable && ownershipChanged

theorem changedImmovableOwnershipRequiresReport (immovable ownershipChanged : Bool)
    (hImmovable : immovable = true) (hChange : ownershipChanged = true) :
    ownerMustReportInWritingToCityAuthority immovable ownershipChanged = true := by
  simp [ownerMustReportInWritingToCityAuthority, hImmovable, hChange]

example : ownerMustReportInWritingToCityAuthority true true = true := by decide
example : ownerMustReportInWritingToCityAuthority false true = false := by decide
example : ownerMustReportInWritingToCityAuthority true false = false := by decide
```

</details>

### [保定市快递业促进条例](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a)

索引公布日 2022-08-01，施行日 2022-10-01。

> 第二十五条　经营快递业务的企业应当自觉遵守快递服务标准，在营业场所公示或者以其他方式向社会公布其服务种类、服务地域、服务时限、营业时间、资费标准、快件查询、损失赔偿、投诉处理等服务承诺事项。服务承诺事项发生变更的，应当及时发布服务提示公告。

[第 25 条 · 服务承诺公开及变更公告 · 查看 Lean 形式化](保定市快递业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务承诺公开及变更公告。营业场所公示和其他向社会公布方式均可满足公开义务，服务承诺变更时须及时发布提示公告 -/
def expressCommitmentDisclosure (atPremises otherwisePublic changed timelyNotice : Bool) : Bool :=
  (atPremises || otherwisePublic) && (!changed || timelyNotice)

theorem onSiteDisclosureCannotReplaceChangeNotice (atPremises otherwisePublic : Bool) :
    expressCommitmentDisclosure atPremises otherwisePublic true false = false := by
  simp [expressCommitmentDisclosure]

example : expressCommitmentDisclosure false true true true = true := by decide
example : expressCommitmentDisclosure false false false false = false := by decide
```

</details>

> 第三十四条　快件延误、丢失、损毁或者内件短少的，对保价的快件，应当按照经营快递业务的企业与寄件人约定的保价规则确定赔偿责任；对未保价的快件，依照民事法律的有关规定确定赔偿责任。
> 鼓励保险公司开发快件损失赔偿责任险种，鼓励经营快递业务的企业投保。

[第 34 条 · 第一款赔偿责任依据 · 查看 Lean 形式化](保定市快递业促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款赔偿责任依据。快件延误、丢失、损毁或者内件短少时，保价快件适用约定保价规则，未保价快件依民事法律有关规定确定赔偿责任 -/
inductive ParcelClaimEvent where
  | delay | loss | damage | contentsShort
  deriving DecidableEq

inductive ParcelLiabilityBasis where
  | agreedDeclaredValueRules | civilLaw
  deriving DecidableEq

def parcelLiabilityBasis (event : Option ParcelClaimEvent) (insured : Bool) :
    Option ParcelLiabilityBasis :=
  event.map fun _ => if insured then .agreedDeclaredValueRules else .civilLaw

theorem insuredAndUninsuredBasesDiffer (event : ParcelClaimEvent) :
    parcelLiabilityBasis (some event) true ≠ parcelLiabilityBasis (some event) false := by
  simp [parcelLiabilityBasis]

example : parcelLiabilityBasis (some .delay) true = some .agreedDeclaredValueRules := by decide
example : parcelLiabilityBasis (some .contentsShort) false = some .civilLaw := by decide
example : parcelLiabilityBasis none true = none := by decide
```

</details>

> 第三十七条　经营快递业务的企业应当遵守国家关于禁止寄递或者限制寄递物品的规定，建立并严格执行实名收寄、收寄验视、安全检查等安全制度。

[第 37 条 · 管理义务 · 查看 Lean 形式化](保定市快递业促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理义务。快递经营企业须遵守国家禁限寄规定并执行实名收寄、验视和安全检查制度。 -/
def courierCompliance37 (courierEnterprise prohibitedOrRestrictedItemsRules realNameSystem acceptanceInspectionSystem securitySystem : Bool) : Bool := courierEnterprise && prohibitedOrRestrictedItemsRules && realNameSystem && acceptanceInspectionSystem && securitySystem
theorem courierCompliance37Positive : courierCompliance37 true true true true true = true := rfl
example : courierCompliance37 true true true true true = true := rfl
example : courierCompliance37 true true false true true = false := rfl
```

</details>

> 第四十五条　国家安全机关、公安机关为维护国家安全和侦查犯罪活动，需要依法开展执法活动的，经营快递业务的企业应当提供技术支持和协助。

[第 45 条 · 适用主体和条件 · 查看 Lean 形式化](保定市快递业促进条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用主体和条件。国家安全或公安机关为法定目的依法执法需要时，快递企业负协助义务。 -/
def courierLawfulAssistance45 (courierEnterprise stateSecurityAgency policeAgency nationalSecurity crimeInvestigation lawfulEnforcementNeeded : Bool) : Bool := courierEnterprise && (stateSecurityAgency || policeAgency) && (nationalSecurity || crimeInvestigation) && lawfulEnforcementNeeded
theorem courierLawfulAssistance45Positive : courierLawfulAssistance45 true false true false true true = true := rfl
example : courierLawfulAssistance45 true false true false true true = true := rfl
example : courierLawfulAssistance45 true false true false true false = false := rfl
```

</details>

### [保定市接诉即办工作条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600)

索引公布日 2022-10-08，施行日 2022-11-01。

> 第九条　本市积极参与建立京津冀热线联动机制，对与群众生活密切相关的诉求提供服务。

[第 9 条 · 热线联动与服务范围 · 查看 Lean 形式化](保定市接诉即办工作条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线联动与服务范围。本市积极参与建立京津冀热线联动机制，对与群众生活密切相关的诉求提供服务。 -/
def hotlineDuties (closelyRelatedToDailyLife : Bool) : Bool × Bool :=
  (true, closelyRelatedToDailyLife)

theorem relatedClaimGetsService : hotlineDuties true = (true, true) := rfl

example : (hotlineDuties true).2 = true := by decide
example : (hotlineDuties false).2 = false := by decide
```

</details>

> 第十六条　市热线工作机构应当根据诉求情况分类处理并如实记录：
> （一）能够即时答复的，即时答复诉求人；
> （二）不能即时答复且属于受理范围的，即时派发诉求工单至承办单位；
> （三）不属于受理范围的，应当告知诉求人并说明理由；
> （四）不属于政务服务事项范围的诉求，转交有关部门办理；
> （五）应当通过110、119、120、122等紧急热线处理的事项，即时转至相应紧急热线。

[第 16 条 · 第（二）项即时派单 · 查看 Lean 形式化](保定市接诉即办工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项即时派单。不能即时答复且属于受理范围时，即时派发诉求工单至承办单位 -/
def immediateDispatch (canAnswerImmediately withinAcceptanceScope : Bool) : Bool :=
  !canAnswerImmediately && withinAcceptanceScope

theorem dispatchRequiresBothConditions (canAnswerImmediately withinAcceptanceScope : Bool)
    (dispatch : immediateDispatch canAnswerImmediately withinAcceptanceScope = true) :
    canAnswerImmediately = false ∧ withinAcceptanceScope = true := by
  cases canAnswerImmediately <;> cases withinAcceptanceScope <;>
    simp_all [immediateDispatch]

example : immediateDispatch false true = true := by decide
example : immediateDispatch true true = false := by decide
example : immediateDispatch false false = false := by decide
```

</details>

> 第二十六条　诉求人对办理情况或者办理结果不满意的，由承办单位按照下列规定进行处理：
> （一）存在应办未办情况的，补充办理；
> （二）由于超出法律法规规定、受到政策等客观条件限制、诉求人期望过高等原因导致差评的，承办单位应当向诉求人耐心解释、积极引导、争取理解。

[第 26 条 · 承办单位补充办理与解释职责 · 查看 Lean 形式化](保定市接诉即办工作条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承办单位补充办理与解释职责。不满意且存在应办未办情况时补充办理，有列明类型原因导致差评时应解释、引导并争取理解 -/
def dissatisfactionResponse (dissatisfied overdueObligation qualifyingCauseOfPoorReview : Bool) :
    Bool × Bool :=
  (dissatisfied && overdueObligation, dissatisfied && qualifyingCauseOfPoorReview)

theorem explanationDoesNotDependOnOmission (overdueObligation : Bool) :
    dissatisfactionResponse true overdueObligation true = (overdueObligation, true) := by
  cases overdueObligation <;> decide

example : dissatisfactionResponse true false true = (false, true) := by decide
example : dissatisfactionResponse true true false = (true, false) := by decide
example : dissatisfactionResponse false true false = (false, false) := by decide
```

</details>

### [保定市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259)

索引公布日 2024-04-01，施行日 2024-05-01。

> 第十七条　在维护校园文明方面，应当遵守下列文明行为规范：
> （一）学校坚持立德树人，培养优良校风、教风、学风，促进师生文明行为习惯养成。维护校园安全，有效防范学生欺凌和校园暴力；
> （二）教师树立良好师德师风，爱岗敬业，关心爱护学生，不违反规定补课；
> （三）学生勤奋学习，尊敬师长，团结同学，不扰乱教育教学秩序；
> （四）其他校园建设的文明行为规范。

[第 17 条 · 按校园角色分配义务 · 查看 Lean 形式化](保定市文明行为促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按校园角色分配义务。学校负责立德树人、三风建设、促进行为养成并维护安全、防范欺凌和暴力；教师须守师德、敬业关爱学生、避免违规补课；学生须勤学、尊师、团结同学并维护教学秩序；另须遵守其他校园文明规范。 -/
inductive CampusRole where
  | school | teacher | student

def campusCivilConduct (role : CampusRole) (commonCampusRules schoolMoralEducation schoolEthos
    buildsCivilHabits ensuresCampusSafety preventsBullyingAndViolence teacherEthics
    teacherDedication teacherCare unlawfulExtraClasses studentDiligence respectsTeachers
    studentSolidarity disruptsTeaching : Bool) : Bool :=
  commonCampusRules && match role with
  | .school => schoolMoralEducation && schoolEthos && buildsCivilHabits &&
      ensuresCampusSafety && preventsBullyingAndViolence
  | .teacher => teacherEthics && teacherDedication && teacherCare && !unlawfulExtraClasses
  | .student => studentDiligence && respectsTeachers && studentSolidarity && !disruptsTeaching

theorem teacherExtraClassRestriction (teacherEthics teacherDedication teacherCare : Bool) :
    campusCivilConduct .teacher true false false false false false teacherEthics
      teacherDedication teacherCare true false false false false = false := by
  simp [campusCivilConduct]

example : campusCivilConduct .teacher true false false false false false true true true false false false false false = true := by decide
example : campusCivilConduct .teacher true false false false false false true true true true false false false false = false := by decide
example : campusCivilConduct .school true true true true true false true true true false true true true false = false := by decide
```

</details>

> 第二十二条　本市各级人民政府及其有关部门，市、县级精神文明建设委员会及其办事机构，应当深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动全过程，推动文明行为促进工作。

[第 22 条 · 精神文明创建全过程 · 查看 Lean 形式化](保定市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 精神文明创建全过程。创建活动须把社会公德、职业道德、家庭美德、个人品德建设都贯穿全过程 -/
def creationCoversVirtues (publicVirtue professional family personal : Bool) : Bool :=
  publicVirtue && professional && family && personal

theorem familyVirtueRequired (publicVirtue professional personal : Bool) :
    creationCoversVirtues publicVirtue professional false personal = false := by
  simp [creationCoversVirtues]

example : creationCoversVirtues true true true true = true := by decide
example : creationCoversVirtues true false true true = false := by decide
```

</details>

> 第四十二条　违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；初次违法且危害后果轻微并及时改正的，可以不予行政处罚；实施不文明行为，拒不改正或者多次违反的，依法从重处罚。

[第 42 条 · 初次违法的可不予处罚情形 · 查看 Lean 形式化](保定市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初次违法的可不予处罚情形。在本条例所指违法行为范围内，初次违法、危害后果轻微且及时改正时，可不予行政处罚 -/
def mayForgoPenaltyForFirstViolation (first minor timelyCorrection : Bool) : Bool :=
  first && minor && timelyCorrection

theorem firstViolationRequiresAllConditions (first minor timelyCorrection : Bool) :
    mayForgoPenaltyForFirstViolation first minor timelyCorrection = true ↔
      first = true ∧ minor = true ∧ timelyCorrection = true := by
  cases first <;> cases minor <;> cases timelyCorrection <;>
    simp [mayForgoPenaltyForFirstViolation]

example : mayForgoPenaltyForFirstViolation true true true = true := by decide
example : mayForgoPenaltyForFirstViolation true true false = false := by decide
```

</details>

### [保定市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b)

索引公布日 2020-04-08，施行日 2020-07-01。

> 第二十七条　在大中型拦河闸坝上下游各一百五十米范围内不得进行爆破、捕鱼、兴修建筑物、装机抽水、停泊船只等损害工程安全的活动。

[第 27 条 · 中大型闸坝工程保护范围 · 查看 Lean 形式化](保定市河道管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中大型闸坝工程保护范围。禁止在大中型拦河闸坝上下游各一百五十米范围内实施列举等损害工程安全的活动。模型只核对范围和活动的禁止，不描述活动的执行。 -/
inductive DamClass where
  | small | medium | large
  deriving DecidableEq

inductive NearbyActivity where
  | blasting | fishing | building | installedPumping | mooring | otherSafetyDamaging | unrelated
  deriving DecidableEq

def riverDamActivityProhibited (dam : DamClass) (distanceUpstreamOrDownstream : Nat)
    (activity : NearbyActivity) : Bool :=
  (dam != .small) && decide (distanceUpstreamOrDownstream ≤ 150) && (activity != .unrelated)

theorem riverDamSafetyLimit (distance : Nat) :
    riverDamActivityProhibited .medium distance .fishing = true ↔ distance ≤ 150 := by
  simp [riverDamActivityProhibited]

example : riverDamActivityProhibited .large 150 .mooring = true := by decide
example : riverDamActivityProhibited .large 151 .mooring = false := by decide
example : riverDamActivityProhibited .small 100 .fishing = false := by decide
```

</details>

> 第三十一条　河道实行河（湖）长制管理。市、县级、乡（镇）设立总河（湖）长，河道分级分段设立河（湖）长。总河（湖）长、河（湖）长名单向社会公布。

[第 31 条 · 河（湖）长设置与名单公开 · 查看 Lean 形式化](保定市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河（湖）长设置与名单公开。市、县级、乡镇设立总河（湖）长，河道分级分段设立河（湖）长，两类名单均向社会公布 -/
def riverChiefImplementation
    (city county township gradedAndSegmented generalListPublished chiefListPublished : Bool) :
    Bool :=
  city && county && township && gradedAndSegmented && generalListPublished && chiefListPublished

theorem eitherMissingListPreventsCompliance
    (city county township graded generalList chiefList : Bool)
    (missing : generalList = false ∨ chiefList = false) :
    riverChiefImplementation city county township graded generalList chiefList = false := by
  rcases missing with missingGeneral | missingChief
  · simp [riverChiefImplementation, missingGeneral]
  · simp [riverChiefImplementation, missingChief]

example : riverChiefImplementation true true true true true true = true := by decide
example : riverChiefImplementation true true true true false true = false := by decide
example : riverChiefImplementation true true true true true false = false := by decide
```

</details>

> 第三十二条　总河（湖）长对本行政区域内河湖管理保护工作负总责，河（湖）长对分管的河湖管理保护工作负直接责任。

[第 32 条 · 河湖长责任 · 查看 Lean 形式化](保定市河道管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长责任。总河湖长在本行政区域负总责，河湖长对分管河湖负直接责任。 -/
inductive RiverChiefRole where
  | chief | assignedChief

inductive RiverResponsibility where
  | overall | direct | outsideRole
  deriving DecidableEq

def riverChiefResponsibility (role : RiverChiefRole) (insideJurisdiction assignedRiver : Bool) :
    RiverResponsibility :=
  match role with
  | .chief => if insideJurisdiction then .overall else .outsideRole
  | .assignedChief => if assignedRiver then .direct else .outsideRole

theorem riverChiefResponsibilityBoundary (insideJurisdiction assignedRiver : Bool) :
    (riverChiefResponsibility .chief insideJurisdiction assignedRiver = .overall ↔ insideJurisdiction = true) ∧
    (riverChiefResponsibility .assignedChief insideJurisdiction assignedRiver = .direct ↔ assignedRiver = true) := by
  cases insideJurisdiction <;> cases assignedRiver <;> decide

example : riverChiefResponsibility .chief true false = .overall := by decide
example : riverChiefResponsibility .assignedChief true false = .outsideRole := by decide
```

</details>

> 第三十八条　违反本条例规定，在河道管理范围内种植阻碍行洪的林木或者高秆作物的，由市、县级人民政府水行政主管部门责令其纠正违法行为，采取补救措施，种植面积在一百平方米以内的，可以并处五百元罚款；超过一百平方米的，可以按照每一百平方米五百元并处罚款，最高罚款不得超过五万元。

[第 38 条 · 河道管理范围内违法种植的并处罚款，限面积为整百平方米且大于零的情形 · 查看 Lean 形式化](保定市河道管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内违法种植的并处罚款，限面积为整百平方米且大于零的情形。可以并处罚款，每一百平方米五百元，最高五万元 -/
def optionalPlantingFineForWholeHundreds (insideManagementArea obstructsFloodFlow : Bool)
    (areaHundreds : Nat) : Option Nat :=
  if insideManagementArea && obstructsFloodFlow && (areaHundreds != 0) then
    some (min (areaHundreds * 500) 50000)
  else
    none

theorem plantingFineReachesCapAboveTenThousand (areaHundreds : Nat)
    (above : 100 < areaHundreds) :
    optionalPlantingFineForWholeHundreds true true areaHundreds = some 50000 := by
  have positive : areaHundreds ≠ 0 := by omega
  have capped : 50000 ≤ areaHundreds * 500 := by omega
  simp [optionalPlantingFineForWholeHundreds, positive, Nat.min_eq_right capped]

example : optionalPlantingFineForWholeHundreds true true 1 = some 500 := by decide
example : optionalPlantingFineForWholeHundreds true true 101 = some 50000 := by decide
example : optionalPlantingFineForWholeHundreds false true 101 = none := by decide
```

</details>

### [保定市清西陵保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae)

索引公布日 2020-10-10，施行日 2021-01-01。

> 第六条　清西陵文物保护规划应当纳入国民经济和社会发展规划以及国土空间总体规划、林地保护利用规划、旅游业发展规划，实行统一管理。

[第 6 条 · 清西陵文物保护规划的纳入及管理要求 · 查看 Lean 形式化](保定市清西陵保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清西陵文物保护规划的纳入及管理要求。文物保护规划须纳入四类列明规划，并实行统一管理。 -/
def heritagePlanMeetsRequirements
    (inDevelopment inSpatial inForest inTourism unified : Bool) : Bool :=
  inDevelopment && inSpatial && inForest && inTourism && unified

theorem allPlansStillRequireUnifiedManagement :
    heritagePlanMeetsRequirements true true true true false = false := rfl

example : heritagePlanMeetsRequirements true true true true true = true := rfl
example : heritagePlanMeetsRequirements true true false true true = false := rfl
```

</details>

> 第十二条　清西陵陵区内下列文物以及与陵寝相关的环境要素，应当重点保护和管理：
> （一）陵寝、墓葬、梁格庄行宫、永福寺、泰陵内务府衙署、火焰牌楼、赵公祠以及各陵所属的建筑物、构筑物；
> （二）与陵寝相关的实物、文献资料；
> （三）古树名木以及风景林木；
> （四）陵寝所属的宝山、砂山、案山、朝山、靠山及其自然生态环境；
> （五）其他与清西陵相关的地下文物、遗址、人文遗迹。

[第 12 条 · 陵区内纳入重点保护和管理的对象 · 查看 Lean 形式化](保定市清西陵保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 陵区内纳入重点保护和管理的对象。在陵区内，列明的建筑构筑物、相关实物文献、古树名木及风景林木、陵寝所属山体和自然生态环境、相关地下文物遗址及人文遗迹应重点保护和管理。 -/
inductive HeritageElement where
  | listedSiteOrStructure
  | objectOrDocument (tombRelated : Bool)
  | listedTreeOrScenicWoodland
  | hillOrEcology (belongsToTomb : Bool)
  | undergroundRelicSiteOrTrace (westernTombsRelated : Bool)
  | other

def requiresKeyProtection (inPrecinct : Bool) (element : HeritageElement) : Bool :=
  inPrecinct &&
    match element with
    | .listedSiteOrStructure | .listedTreeOrScenicWoodland => true
    | .objectOrDocument related | .hillOrEcology related
    | .undergroundRelicSiteOrTrace related => related
    | .other => false

theorem relatedDocumentsInPrecinctAreProtected :
    requiresKeyProtection true (.objectOrDocument true) = true := rfl

example : requiresKeyProtection true .listedTreeOrScenicWoodland = true := rfl
example : requiresKeyProtection true (.objectOrDocument false) = false := rfl
example : requiresKeyProtection false .listedSiteOrStructure = false := rfl
```

</details>

### [保定市白洋淀上游生态环境保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b)

索引公布日 2019-03-27，施行日 2019-07-01。

> 第十三条　市、县级、乡（镇）、村建立河长制，分级分段分区组织领导本区域内河流、水库的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。
> 市、县级、乡（镇）河长负责组织对相应河流下一级河长实施考核。

[第 13 条 · 河长考核职责 · 查看 Lean 形式化](保定市白洋淀上游生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长考核职责。市、县级、乡（镇）河长负责组织对相应河流下一级河长实施考核 -/
inductive RiverChiefLevel where
  | city | county | township | village

def organizesAssessment (level : RiverChiefLevel) (sameRiver immediateSubordinate : Bool) : Bool :=
  match level with
  | .village => false
  | .city | .county | .township => sameRiver && immediateSubordinate

theorem townshipAssessmentScope (sameRiver immediateSubordinate : Bool) :
    organizesAssessment .township sameRiver immediateSubordinate = true ↔
      sameRiver = true ∧ immediateSubordinate = true := by
  cases sameRiver <;> cases immediateSubordinate <;> decide

example : organizesAssessment .county true true = true := by decide
example : organizesAssessment .village true true = false := by decide
```

</details>

> 第二十条　市、县级人民政府生态环境主管部门对固定污染源实施全过程管理和多污染物协同控制；纳入排污许可管理名录的企业事业单位和其他生产经营者，应当在排放污染物前取得排污许可证。

[第 20 条 · 排污许可时序 · 查看 Lean 形式化](保定市白洋淀上游生态环境保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可时序。纳入排污许可管理名录的企业事业单位和其他生产经营者应在排放污染物前取得许可证 -/
def meetsPermitTiming (listed : Bool) (permitTime : Option Nat) (dischargeTime : Nat) : Prop :=
  listed = true → ∃ issued, permitTime = some issued ∧ issued < dischargeTime

theorem listedDischargeRequiresEarlierPermit (issued discharge : Nat) :
    meetsPermitTiming true (some issued) discharge ↔ issued < discharge := by
  simp [meetsPermitTiming]

example : meetsPermitTiming true (some 3) 4 := by
  exact listedDischargeRequiresEarlierPermit 3 4 |>.mpr (by decide)
example : ¬ meetsPermitTiming true (some 4) 4 := by
  simp [listedDischargeRequiresEarlierPermit]
```

</details>

### [保定市白石山景区管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467)

索引公布日 2021-10-12，施行日 2022-01-01。

> 第十二条　对白石山景区旅游资源应当采取下列保护措施：
> （一）对地质遗迹、历史遗址、碑碣石刻以及长城等文物古迹，建立档案、划定保护范围、设立标志，并落实避雷、防火、防洪、防震、防蛀、防腐、防盗等措施；
> （二）保护植被，加强绿化，维护生态平衡，落实环境保护、护林防火和病虫害防治措施；
> （三）对古树名木登记造册，落实保护复壮措施；
> （四）保护野生动植物及其栖息生长环境；
> （五）加强对地表水和地下水的管理，防止水体污染。

[第 12 条 · 旅游资源行政保护措施 · 查看 Lean 形式化](保定市白石山景区管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游资源行政保护措施。按资源类型形成保护事项清单。文物档案、范围和标志，植被保护，古树登记和保护复壮，野生动植物与栖息地保护，地表水和地下水管理均列入。 -/
inductive TourismResource where
  | culturalSite | vegetation | notableTree | wildlife | surfaceWater | groundwater

inductive ConservationDuty where
  | archive | delimit | mark | protectSite | protectVegetation | green | ecologicalBalance
  | environmentalProtection | forestFirePrevention | pestManagement | register
  | treeConservation | protectSpecies | protectHabitat | manageWater | preventPollution
  deriving DecidableEq

def conservationDuties : TourismResource → List ConservationDuty
  | .culturalSite => [.archive, .delimit, .mark, .protectSite]
  | .vegetation => [.protectVegetation, .green, .ecologicalBalance,
      .environmentalProtection, .forestFirePrevention, .pestManagement]
  | .notableTree => [.register, .treeConservation]
  | .wildlife => [.protectSpecies, .protectHabitat]
  | .surfaceWater | .groundwater => [.manageWater, .preventPollution]

theorem notableTreesRequireBothMeasures :
    conservationDuties .notableTree = [.register, .treeConservation] := rfl

example : .protectHabitat ∈ conservationDuties .wildlife := by decide
example : .register ∉ conservationDuties .groundwater := by decide
```

</details>

> 第十三条　在白石山景区内进行下列活动，应当依照有关法律法规的规定报有关主管部门批准：
> （一）设置、张贴商业广告；
> （二）举办大型游乐、演艺等活动；
> （三）从事影视拍摄等影响生态和景观的活动；
> （四）采伐树木、采集药材和动植物标本；
> （五）改变水资源、水环境自然状态的活动；
> （六）其他影响生态和景观的活动。

[第 13 条 · 第十三条景区内活动报批 · 查看 Lean 形式化](保定市白石山景区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条景区内活动报批。在景区内开展条文所列任一类活动，须依有关法律法规报主管部门批准。 -/
def requiresScenicAreaApproval
    (inside commercialAdvertising largeEntertainment filmingAffectingEcologyOrLandscape
      harvestingOrCollecting changingWaterConditions otherEcologyOrLandscapeImpact : Bool) : Bool :=
  inside && (commercialAdvertising || largeEntertainment || filmingAffectingEcologyOrLandscape ||
    harvestingOrCollecting || changingWaterConditions || otherEcologyOrLandscapeImpact)

theorem outsideScenicAreaDoesNotTriggerApproval
    (commercialAdvertising largeEntertainment filmingAffectingEcologyOrLandscape
      harvestingOrCollecting changingWaterConditions otherEcologyOrLandscapeImpact : Bool) :
    requiresScenicAreaApproval false commercialAdvertising largeEntertainment
      filmingAffectingEcologyOrLandscape harvestingOrCollecting changingWaterConditions
      otherEcologyOrLandscapeImpact = false := by
  rfl

example : requiresScenicAreaApproval true false true false false false false = true := by decide
example : requiresScenicAreaApproval true false false false false false false = false := by decide
```

</details>

> 第十六条　涞源白石山管理机构在景区危险区域应当设置安全防护设施和警示牌，并定期进行检测和维护，及时排除危岩险石等不安全隐患。

[第 16 条 · 景区危险区域管理职责 · 查看 Lean 形式化](保定市白石山景区管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区危险区域管理职责。涞源白石山管理机构在危险区域负有设施设置、警示、定期检测维护和及时排除隐患的职责。仅表达职责范围。 -/
inductive ScenicAreaDuty where
  | provideFacilities | postWarnings | inspectPeriodically | maintainPeriodically
  | removeHazardsPromptly
  deriving DecidableEq

def scenicManagementDuties (dangerousArea : Bool) : List ScenicAreaDuty :=
  if dangerousArea then
    [.provideFacilities, .postWarnings, .inspectPeriodically,
      .maintainPeriodically, .removeHazardsPromptly]
  else []

theorem dangerousAreaTriggersDuties :
    scenicManagementDuties true = [.provideFacilities, .postWarnings,
      .inspectPeriodically, .maintainPeriodically, .removeHazardsPromptly] := rfl

example : .postWarnings ∈ scenicManagementDuties true := by decide
example : .postWarnings ∉ scenicManagementDuties false := by decide
```

</details>

> 第二十条　进入白石山景区的车辆，应当服从管理，按照指定线路行驶，在规定地点停放。

[第 20 条 · 第二十条景区车辆行驶与停放 · 查看 Lean 形式化](保定市白石山景区管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条景区车辆行驶与停放。进入景区的车辆须服从管理、沿指定线路行驶并在规定地点停放。 -/
def meetsScenicAreaVehicleRequirements
    (entered obeyedManagement usedDesignatedRoute parkedAtDesignatedPlace : Bool) : Bool :=
  !entered || (obeyedManagement && usedDesignatedRoute && parkedAtDesignatedPlace)

theorem routeComplianceStillRequiresDesignatedParking (parkedAtDesignatedPlace : Bool)
    (compliance : meetsScenicAreaVehicleRequirements true true true parkedAtDesignatedPlace = true) :
    parkedAtDesignatedPlace = true := by
  simpa [meetsScenicAreaVehicleRequirements] using compliance

example : meetsScenicAreaVehicleRequirements true true true true = true := by decide
example : meetsScenicAreaVehicleRequirements true true true false = false := by decide
```

</details>

### [保定市禁牧条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada)

索引公布日 2020-04-08，施行日 2020-07-01。

> 第六条　任何单位和个人对违反本条例规定的行为均有权投诉和举报，市、县级人民政府自然资源主管部门或者乡（镇）人民政府应当及时处理，并将调查处理结果告知当事人。
> 对投诉和举报人的相关信息应当保密，保护其合法权益。

[第 6 条 · 投诉举报权及个人信息保护 · 查看 Lean 形式化](保定市禁牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报权及个人信息保护。单位或个人可就违反条例的行为投诉或举报，条文规定的受理机关须及时处理、告知当事人调查处理结果，并对投诉举报人相关信息保密 -/
inductive GrazingSubmission where
  | complaint
  | report
  | other
  deriving DecidableEq

inductive GrazingReceiver where
  | cityOrCountyNaturalResources
  | townshipGovernment
  | other
  deriving DecidableEq

def hasGrazingSubmissionRight (violation : Bool) (submission : GrazingSubmission) : Bool :=
  violation && (decide (submission = .complaint) || decide (submission = .report))

def mustHandleNotifyAndProtect (violation : Bool) (submission : GrazingSubmission)
    (receiver : GrazingReceiver) : Bool :=
  hasGrazingSubmissionRight violation submission &&
    (decide (receiver = .cityOrCountyNaturalResources) ||
      decide (receiver = .townshipGovernment))

theorem complaintAndReportTriggerSameDuties (receiver : GrazingReceiver)
    (h : receiver = .cityOrCountyNaturalResources ∨ receiver = .townshipGovernment) :
    mustHandleNotifyAndProtect true .complaint receiver = true ∧
    mustHandleNotifyAndProtect true .report receiver = true := by
  rcases h with rfl | rfl <;> decide

example : mustHandleNotifyAndProtect true .report .townshipGovernment = true := by decide
example : mustHandleNotifyAndProtect true .report .other = false := by decide
```

</details>

> 第十六条　被列入禁牧范围的土地的所有权人、使用权人及经营权人，均应当服从人民政府的禁牧决定、配合人民政府的禁牧措施。

[第 16 条 · 禁牧土地权利人的义务 · 查看 Lean 形式化](保定市禁牧条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧土地权利人的义务。纳入禁牧范围土地的所有权人、使用权人和经营权人均须服从禁牧决定并配合禁牧措施 -/
inductive LandRight where
  | ownership
  | use
  | operation
  | other
  deriving DecidableEq

def mustComplyAndCooperate (withinGrazingBan : Bool) (right : LandRight) : Bool :=
  withinGrazingBan &&
    (decide (right = .ownership) || decide (right = .use) || decide (right = .operation))

theorem allLandRightHoldersMustComply :
    mustComplyAndCooperate true .ownership = true ∧
    mustComplyAndCooperate true .use = true ∧
    mustComplyAndCooperate true .operation = true := by decide

example : mustComplyAndCooperate true .operation = true := by decide
example : mustComplyAndCooperate false .ownership = false := by decide
```

</details>

### [保定市职业教育产教融合促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第十条　职业学校和企业开展合作，应当通过平等协商，签订合作协议。

[第 10 条 · 职业学校和企业合作的程序 · 查看 Lean 形式化](保定市职业教育产教融合促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业学校和企业合作的程序。开展合作时须通过平等协商签订合作协议。 -/
def cooperationProcedureComplies (cooperating equalConsultation agreementSigned : Bool) : Bool :=
  !cooperating || (equalConsultation && agreementSigned)

theorem cooperationNeedsBothProceduralSteps (equalConsultation agreementSigned : Bool) :
    cooperationProcedureComplies true equalConsultation agreementSigned = true ↔
      equalConsultation = true ∧ agreementSigned = true := by
  cases equalConsultation <;> cases agreementSigned <;> decide

example : cooperationProcedureComplies true true true = true := by decide
example : cooperationProcedureComplies true false true = false := by decide
example : cooperationProcedureComplies true true false = false := by decide
```

</details>

> 第三十三条　职业学校与机关、事业单位、社会团体等机构开展职业教育产教融合活动，其他层次类型的高等学校开展职业教育产教融合活动，除法律法规另有规定外，可以参照本条例有关规定执行。

[第 33 条 · 产教融合活动参照执行的范围和例外 · 查看 Lean 形式化](保定市职业教育产教融合促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产教融合活动参照执行的范围和例外。职业学校与所列机构开展活动或者其他层次类型高校开展活动时，除法律法规另有规定外，可以参照本条例。 -/
def integrationMayApplyByReference (vocationalSchoolInstitutionActivity
    otherHigherEducationActivity otherLegalProvision : Bool) : Bool :=
  (vocationalSchoolInstitutionActivity || otherHigherEducationActivity) && !otherLegalProvision

theorem otherLegalProvisionOverridesReference (institutionActivity higherEducationActivity : Bool) :
    integrationMayApplyByReference institutionActivity higherEducationActivity true = false := by
  cases institutionActivity <;> cases higherEducationActivity <;> decide

example : integrationMayApplyByReference true false false = true := by decide
example : integrationMayApplyByReference false true false = true := by decide
example : integrationMayApplyByReference true true true = false := by decide
example : integrationMayApplyByReference false false false = false := by decide
```

</details>

> 第三十四条　本条例自2026年1月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [保定国家高新技术产业开发区条例](原文/保定国家高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 层级权限核对](条文补录4701.lean#L13) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 12 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [15](保定国家高新技术产业开发区条例.lean#L11) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 25 条 · 制定文件](条文补录1601.lean#L25) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 28 条 · 会同办理](条文补录1201.lean#L13) · [第 29 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 30 条 · 鼓励事项](条文补录1501.lean#L12) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 32 条 · 支持事项](条文补录1501.lean#L26) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 34 条 · 可选行为记录](条文补录9901.lean#L12) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L52) · [37](保定国家高新技术产业开发区条例.lean#L27) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 40 条 · 何时开始施行](条文补录001.lean#L14) |
| [保定市中小学校幼儿园规划建设条例](原文/保定市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [5](保定市中小学校幼儿园规划建设条例.lean#L11) · [第 6 条 · 分句条件义务](条文补录601.lean#L14) · [第 7 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 9 条 · 数量下限](条文补录101.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 会同职责核对](条文补录2801.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L19) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 16 条 · 支持事项](条文补录1501.lean#L40) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 规定要求核对](条文补录1401.lean#L26) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 28 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L27) · [34](保定市中小学校幼儿园规划建设条例.lean#L30) · [第 35 条 · 期限余量](数值规则.lean#L11) · [第 36 条 · 办理管理主体](条文补录2201.lean#L12) · [第 37 条 · 加强工作](条文补录1701.lean#L12) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 39 条 · 制定编制主体](条文补录2201.lean#L25) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 41 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 42 条 · 责令事项核对](条文补录2601.lean#L12) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L27) |
| [保定市促进先进制造业发展若干规定](原文/保定市促进先进制造业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L34) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 11 条 · 并列四项任务](条文补录1101.lean#L13) · [第 12 条 · 并列四项任务](条文补录1101.lean#L26) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 并列两项任务](条文补录1101.lean#L52) · [第 18 条 · 并列四项任务](条文补录1101.lean#L65) · [第 19 条 · 并列两项任务](条文补录1101.lean#L78) · [第 20 条 · 并列两项任务](条文补录1101.lean#L91) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L54) · [23](保定市促进先进制造业发展若干规定.lean#L11) · [第 24 条 · 并列义务](条文补录401.lean#L54) · [25](保定市促进先进制造业发展若干规定.lean#L28) · [第 26 条 · 何时开始施行](条文补录001.lean#L40) |
| [保定市全民健身条例](原文/保定市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 各级职责](条文补录701.lean#L27) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 并列四项任务](条文补录1101.lean#L104) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 鼓励事项](条文补录1501.lean#L68) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 数量下限](条文补录101.lean#L25) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 鼓励事项](条文补录1501.lean#L82) · [第 17 条 · 普遍禁止](条文补录701.lean#L53) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 22 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 23 条 · 规定要求核对](条文补录1401.lean#L52) · [24](保定市全民健身条例.lean#L11) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [26](保定市全民健身条例.lean#L35) · [第 27 条 · 分项义务](条文补录301.lean#L46) · [第 28 条 · 条件许可行为](条文补录901.lean#L12) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 条件义务](条文补录401.lean#L67) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 义务](行为规范001.lean#L61) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 35 条 · 义务](行为规范001.lean#L65) · [第 36 条 · 义务](行为规范001.lean#L69) · [第 37 条 · 加强工作](条文补录1701.lean#L51) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 40 条 · 鼓励事项](条文补录1501.lean#L110) · [第 41 条 · 义务](行为规范001.lean#L73) · [第 42 条 · 层级履行核对](条文补录4701.lean#L88) · [第 43 条 · 责任转致核对](条文补录3301.lean#L12) · [第 44 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 49 条 · 何时开始施行](条文补录001.lean#L53) |
| [保定市养犬管理条例](原文/保定市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399) | 56 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L117) · [第 5 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 6 条 · 分项义务](条文补录301.lean#L68) · [第 7 条 · 分项义务](条文补录301.lean#L93) · [8](保定市养犬管理条例.lean#L51) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 10 条 · 日数余量](条文补录001.lean#L66) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 并列三项任务](条文补录1101.lean#L130) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 14 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 日数余量](条文补录001.lean#L79) · [第 17 条 · 全部条件](条文补录001.lean#L95) · [第 18 条 · 全部条件](条文补录001.lean#L110) · [19](保定市养犬管理条例.lean#L15) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L80) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [25](保定市养犬管理条例.lean#L71) · [第 26 条 · 分句条件义务](条文补录601.lean#L40) · [第 27 条 · 分句条件义务](条文补录601.lean#L53) · [第 28 条 · 会同分工核对](条文补录4401.lean#L28) · [第 29 条 · 义务](行为规范001.lean#L84) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 31 条 · 分项义务](条文补录301.lean#L115) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 34 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 35 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 36 条 · 分句条件义务](条文补录601.lean#L66) · [第 37 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 39 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 40 条 · 义务](行为规范001.lean#L88) · [第 41 条 · 日数余量](条文补录001.lean#L127) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 43 条 · 分项义务](条文补录301.lean#L141) · [第 44 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 46 条 · 罚款区间](条文补录001.lean#L144) · [第 47 条 · 罚款区间](条文补录001.lean#L172) · [第 48 条 · 罚款区间](条文补录001.lean#L187) · [第 49 条 · 罚款区间](条文补录001.lean#L203) · [50](保定市养犬管理条例.lean#L97) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 52 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 53 条 · 日数余量](条文补录001.lean#L219) · [第 54 条 · 明示条件下不受特定限制](条文补录23201.lean#L8) · [55](保定市养犬管理条例.lean#L119) · [第 56 条 · 何时开始施行](条文补录14201.lean#L14) |
| [保定市历史文化名城保护条例](原文/保定市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 6 条 · 依规办理核对](条文补录3801.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L53) · [第 11 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 12 条 · 及时办理](条文补录1201.lean#L26) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 14 条 · 期限余量](数值规则.lean#L27) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 17 条 · 办理程度核对](条文补录2501.lean#L26) · [第 18 条 · 普遍禁止](条文补录701.lean#L66) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 21 条 · 并列时效核对](条文补录2301.lean#L12) · [第 22 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 23 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 24 条 · 层级履行核对](条文补录4701.lean#L103) · [第 25 条 · 可选行为记录](条文补录9901.lean#L31) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 27 条 · 普遍禁止](条文补录701.lean#L79) · [第 28 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 29 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 30 条 · 会同分工核对](条文补录4401.lean#L44) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 33 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [34](保定市历史文化名城保护条例.lean#L60) · [35](保定市历史文化名城保护条例.lean#L76) · [36](保定市历史文化名城保护条例.lean#L94) · [第 37 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [38](保定市历史文化名城保护条例.lean#L112) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [41](保定市历史文化名城保护条例.lean#L131) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 44 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [45](保定市历史文化名城保护条例.lean#L149) · [第 46 条 · 加强工作](条文补录1701.lean#L64) · [第 47 条 · 层级履行核对](条文补录4701.lean#L118) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L69) · [49](保定市历史文化名城保护条例.lean#L11) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 51 条 · 逐项权限核对](条文补录4301.lean#L28) · [第 52 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 53 条 · 法律法规转致](条文补录1001.lean#L65) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 55 条 · 罚款区间](条文补录001.lean#L232) · [第 56 条 · 罚款区间](条文补录001.lean#L245) · [57](保定市历史文化名城保护条例.lean#L33) · [第 58 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 60 条 · 何时开始施行](条文补录001.lean#L258) |
| [保定市城市公共汽车客运条例](原文/保定市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0) | 64 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 5 条 · 机构身份与职责记录](条文补录14803.lean#L10) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 8 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [11](保定市城市公共汽车客运条例.lean#L11) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 14 条 · 推进职责核对](条文补录2801.lean#L117) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 22 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 23 条 · 层级履行核对](条文补录4701.lean#L133) · [第 24 条 · 两项禁止分句核对](条文补录4901.lean#L12) · [第 25 条 · 全部条件](条文补录001.lean#L271) · [第 26 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 提前量](条文补录101.lean#L40) · [第 28 条 · 制定编制主体](条文补录2201.lean#L38) · [第 29 条 · 义务](行为规范001.lean#L95) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 31 条 · 层级履行核对](条文补录4701.lean#L148) · [第 32 条 · 义务](行为规范001.lean#L99) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 35 条 · 清单义务适用](条文补录2001.lean#L27) · [第 36 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L103) · [第 38 条 · 清单义务适用](条文补录2001.lean#L41) · [39](保定市城市公共汽车客运条例.lean#L26) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 41 条 · 清单义务适用](条文补录2001.lean#L55) · [第 42 条 · 任一情形](条文补录001.lean#L291) · [第 43 条 · 义务](行为规范001.lean#L107) · [第 44 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 45 条 · 义务](行为规范001.lean#L111) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 47 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 48 条 · 会同办理](条文补录1201.lean#L39) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 50 条 · 分项禁止](条文补录301.lean#L179) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 52 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 54 条 · 工作日数余量](条文补录001.lean#L307) · [第 55 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 56 条 · 罚款区间](条文补录001.lean#L321) · [第 57 条 · 罚款区间](条文补录001.lean#L334) · [第 58 条 · 罚款区间](数值规则.lean#L42) · [第 59 条 · 罚款区间](条文补录001.lean#L347) · [第 60 条 · 罚款区间](条文补录001.lean#L364) · [第 61 条 · 罚款上限](条文补录101.lean#L54) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 63 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 64 条 · 何时开始施行](条文补录14201.lean#L28) |
| [保定市城市园林绿化条例](原文/保定市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 9 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [14](保定市城市园林绿化条例.lean#L11) · [15](保定市城市园林绿化条例.lean#L36) · [第 16 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 17 条 · 数量下限](条文补录101.lean#L70) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 20 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 23 条 · 义务](行为规范001.lean#L118) · [第 24 条 · 鼓励事项](条文补录1501.lean#L124) · [第 25 条 · 主体许可行为](条文补录901.lean#L25) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 30 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 32 条 · 统筹职责核对](条文补录2801.lean#L130) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 34 条 · 办理程度核对](条文补录2501.lean#L39) · [第 35 条 · 实施事项](条文补录1701.lean#L90) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 39 条 · 义务](行为规范001.lean#L122) · [第 40 条 · 分项义务](条文补录301.lean#L201) · [第 41 条 · 义务](行为规范001.lean#L126) · [第 42 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 43 条 · 禁止](行为规范001.lean#L130) · [第 44 条 · 条件许可行为](条文补录901.lean#L38) · [第 45 条 · 禁止](行为规范001.lean#L134) · [第 46 条 · 工作日数余量](条文补录001.lean#L379) · [第 47 条 · 禁止](行为规范001.lean#L138) · [第 48 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 49 条 · 组织活动](条文补录1701.lean#L103) · [第 50 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 51 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 52 条 · 条件义务](条文补录401.lean#L106) · [第 53 条 · 义务](行为规范001.lean#L142) · [第 54 条 · 办理程度核对](条文补录2501.lean#L52) · [第 55 条 · 责任转致核对](条文补录3301.lean#L40) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 57 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 58 条 · 罚款区间](数值规则.lean#L55) · [第 59 条 · 罚款区间](条文补录001.lean#L393) · [第 60 条 · 倍数罚款](条文补录101.lean#L88) · [第 61 条 · 倍数罚款](条文补录101.lean#L103) · [第 62 条 · 罚款区间](条文补录001.lean#L406) · [第 63 条 · 倍数罚款](条文补录101.lean#L118) · [第 64 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 65 条 · 何时开始施行](条文补录001.lean#L425) |
| [保定市城市市容和环境卫生条例](原文/保定市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1) | 59 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [2](保定市城市市容和环境卫生条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 加强工作](条文补录1701.lean#L116) · [第 7 条 · 主体权利行使](条文补录901.lean#L51) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 11 条 · 决定审批主体](条文补录2201.lean#L51) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 13 条 · 义务](行为规范001.lean#L149) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 决定审批主体](条文补录2201.lean#L64) · [16](保定市城市市容和环境卫生条例.lean#L35) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 并列两项任务](条文补录1101.lean#L156) · [第 19 条 · 条件义务](条文补录401.lean#L119) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 分项义务](条文补录301.lean#L222) · [第 22 条 · 禁止行为](条文补录001.lean#L438) · [第 23 条 · 分项义务](条文补录301.lean#L242) · [第 24 条 · 立即办理](条文补录1201.lean#L52) · [第 25 条 · 分项义务](条文补录301.lean#L261) · [第 26 条 · 分句条件义务](条文补录601.lean#L92) · [第 27 条 · 层级履行核对](条文补录4701.lean#L163) · [第 28 条 · 义务](行为规范001.lean#L153) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 30 条 · 义务](行为规范001.lean#L157) · [第 31 条 · 并列两项任务](条文补录1101.lean#L169) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 34 条 · 条件义务](条文补录401.lean#L132) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 36 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 37 条 · 及时办理](条文补录1201.lean#L65) · [第 38 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 39 条 · 并列时效核对](条文补录2301.lean#L40) · [第 40 条 · 并列行为核对](条文补录2301.lean#L54) · [第 41 条 · 禁止行为](条文补录001.lean#L455) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 43 条 · 罚款区间](条文补录001.lean#L476) · [第 44 条 · 罚款区间](条文补录001.lean#L489) · [第 45 条 · 罚款区间](条文补录001.lean#L503) · [第 46 条 · 罚款区间](条文补录001.lean#L516) · [第 47 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 48 条 · 罚款区间](条文补录001.lean#L529) · [第 49 条 · 罚款区间](条文补录001.lean#L542) · [第 50 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 51 条 · 罚款区间](条文补录001.lean#L555) · [第 52 条 · 罚款区间](条文补录001.lean#L568) · [第 53 条 · 罚款区间](条文补录001.lean#L582) · [第 54 条 · 罚款区间](数值规则.lean#L68) · [第 55 条 · 罚款区间](条文补录001.lean#L596) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 57 条 · 法律法规转致](条文补录1001.lean#L117) · [第 58 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 59 条 · 何时开始施行](条文补录001.lean#L611) |
| [保定市城市更新条例](原文/保定市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L286) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 义务](行为规范001.lean#L164) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 制定编制主体](条文补录2201.lean#L77) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 9 条 · 并列三项任务](条文补录1101.lean#L182) · [第 10 条 · 规划方案核对](条文补录1401.lean#L91) · [11](保定市城市更新条例.lean#L11) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 13 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 14 条 · 逐项权利行使核对](条文补录7901.lean#L32) · [第 15 条 · 分项义务](条文补录301.lean#L310) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 17 条 · 明确事项核对](条文补录3001.lean#L25) · [第 18 条 · 组织职责核对](条文补录2801.lean#L156) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 23 条 · 可选办理方式](条文补录3101.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L145) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L124) · [26](保定市城市更新条例.lean#L63) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 28 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 加强工作](条文补录1701.lean#L129) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 31 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 32 条 · 义务](行为规范001.lean#L168) · [第 33 条 · 鼓励事项](条文补录1501.lean#L138) · [34](保定市城市更新条例.lean#L35) · [第 35 条 · 数量上限](条文补录101.lean#L132) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 38 条 · 条件与行为同案核对](条文补录14802.lean#L11) · [第 39 条 · 办理程度核对](条文补录2501.lean#L78) · [第 40 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 责任转致核对](条文补录3301.lean#L54) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 44 条 · 何时开始施行](条文补录001.lean#L624) |
| [保定市大气污染防治条例](原文/保定市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3) | 48 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L329) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L175) · [第 7 条 · 加强工作](条文补录1701.lean#L142) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 条件义务](条文补录401.lean#L171) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 11 条 · 加强工作](条文补录1701.lean#L155) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [13](保定市大气污染防治条例.lean#L11) · [第 14 条 · 层级履行核对](条文补录4701.lean#L178) · [第 15 条 · 分句条件禁止](条文补录601.lean#L105) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L138) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 18 条 · 及时办理](条文补录1201.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L179) · [第 20 条 · 机构身份与应办事项记录](条文补录14803.lean#L28) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 层级履行核对](条文补录4701.lean#L193) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 分句条件禁止](条文补录601.lean#L118) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 28 条 · 并列义务](条文补录401.lean#L184) · [第 29 条 · 加强工作](条文补录1701.lean#L168) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 33 条 · 并列两项任务](条文补录1101.lean#L195) · [第 34 条 · 层级权限核对](条文补录4701.lean#L208) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 37 条 · 标准规范核对](条文补录1401.lean#L104) · [第 38 条 · 并列义务](条文补录401.lean#L197) · [第 39 条 · 规定要求核对](条文补录1401.lean#L117) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [42](保定市大气污染防治条例.lean#L60) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 44 条 · 罚款区间](条文补录001.lean#L637) · [第 45 条 · 罚款区间](条文补录001.lean#L651) · [第 46 条 · 罚款区间](数值规则.lean#L81) · [第 47 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 48 条 · 何时开始施行](条文补录14201.lean#L42) |
| [保定市定窑文化保护传承利用条例](原文/保定市定窑文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L345) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L186) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L190) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L194) · [10](保定市定窑文化保护传承利用条例.lean#L11) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 12 条 · 数量下限](条文补录101.lean#L144) · [13](保定市定窑文化保护传承利用条例.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L198) · [第 15 条 · 义务](行为规范001.lean#L202) · [第 16 条 · 义务](行为规范001.lean#L206) · [第 17 条 · 义务](行为规范001.lean#L210) · [第 18 条 · 义务](行为规范001.lean#L214) · [第 19 条 · 层级履行核对](条文补录4701.lean#L223) · [第 20 条 · 义务](行为规范001.lean#L218) · [第 21 条 · 义务](行为规范001.lean#L222) · [第 22 条 · 义务](行为规范001.lean#L226) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 24 条 · 义务](行为规范001.lean#L230) · [第 25 条 · 义务](行为规范001.lean#L234) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 27 条 · 义务](行为规范001.lean#L238) · [第 28 条 · 义务](行为规范001.lean#L242) · [第 29 条 · 义务](行为规范001.lean#L246) · [第 30 条 · 义务](行为规范001.lean#L250) · [第 31 条 · 义务](行为规范001.lean#L254) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 36 条 · 何时开始施行](条文补录001.lean#L666) |
| [保定市工业遗产保护与利用条例](原文/保定市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 普遍义务](条文补录701.lean#L105) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L261) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 9 条 · 办理程度核对](条文补录2501.lean#L91) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L265) · [第 12 条 · 义务](行为规范001.lean#L269) · [第 13 条 · 履行时间限定核对](条文补录6201.lean#L26) · [14](保定市工业遗产保护与利用条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L273) · [16](保定市工业遗产保护与利用条例.lean#L64) · [第 17 条 · 列举条件择一核对](条文补录4201.lean#L109) · [第 18 条 · 公示公开要求](条文补录2401.lean#L11) · [19](保定市工业遗产保护与利用条例.lean#L92) · [第 20 条 · 义务](行为规范001.lean#L277) · [第 21 条 · 义务](行为规范001.lean#L281) · [第 22 条 · 并列义务](条文补录401.lean#L210) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 24 条 · 阶段义务](条文补录501.lean#L28) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 28 条 · 禁止行为](条文补录001.lean#L679) · [29](保定市工业遗产保护与利用条例.lean#L37) · [第 30 条 · 征求职责核对](条文补录2801.lean#L169) · [第 31 条 · 及时办理](条文补录1201.lean#L117) · [第 32 条 · 义务](行为规范001.lean#L285) · [第 33 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 34 条 · 条件义务](条文补录401.lean#L223) · [第 35 条 · 鼓励事项](条文补录1501.lean#L152) · [第 36 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 39 条 · 罚款区间](条文补录001.lean#L697) · [第 40 条 · 罚款区间](条文补录001.lean#L713) · [第 41 条 · 罚款区间](条文补录001.lean#L726) · [第 42 条 · 罚款区间](数值规则.lean#L94) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 45 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 47 条 · 何时开始施行](条文补录001.lean#L739) |
| [保定市快递业促进条例](原文/保定市快递业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 义务](行为规范001.lean#L292) · [第 9 条 · 义务](行为规范001.lean#L296) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 12 条 · 加强工作](条文补录1701.lean#L181) · [第 13 条 · 义务](行为规范001.lean#L300) · [第 14 条 · 同句分段核对义务与义务](条文补录14804.lean#L12) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 分句条件禁止](条文补录601.lean#L144) · [第 18 条 · 日数余量](条文补录001.lean#L752) · [第 19 条 · 条件与行为同案核对](条文补录14802.lean#L26) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 22 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L272) · [25](保定市快递业促进条例.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L157) · [第 27 条 · 阶段义务](条文补录501.lean#L41) · [第 28 条 · 分句条件义务](条文补录601.lean#L170) · [第 29 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 30 条 · 数量下限](条文补录101.lean#L161) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 32 条 · 任一情形](条文补录001.lean#L767) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [34](保定市快递业促进条例.lean#L26) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 36 条 · 期限余量](数值规则.lean#L107) · [37](保定市快递业促进条例.lean#L62) · [第 38 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 39 条 · 周期办理](条文补录1201.lean#L130) · [第 40 条 · 分句条件义务](条文补录601.lean#L196) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 42 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 43 条 · 普遍禁止](条文补录701.lean#L118) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [45](保定市快递业促进条例.lean#L72) · [第 46 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 47 条 · 义务](行为规范001.lean#L304) · [第 48 条 · 罚款区间](条文补录001.lean#L783) · [第 49 条 · 罚款区间](条文补录001.lean#L796) · [第 50 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 51 条 · 罚款区间](条文补录001.lean#L809) · [第 52 条 · 罚款区间](条文补录001.lean#L822) · [第 53 条 · 罚款区间](条文补录001.lean#L835) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 55 条 · 罚款区间](条文补录001.lean#L851) · [第 56 条 · 责令事项核对](条文补录2601.lean#L26) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 59 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 60 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 61 条 · 何时开始施行](条文补录001.lean#L864) |
| [保定市接诉即办工作条例](原文/保定市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 并列两项任务](条文补录1101.lean#L221) · [第 5 条 · 义务](行为规范001.lean#L311) · [第 6 条 · 分项义务](条文补录301.lean#L377) · [第 7 条 · 分项义务](条文补录301.lean#L397) · [第 8 条 · 层级履行核对](条文补录4701.lean#L238) · [9](保定市接诉即办工作条例.lean#L63) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 11 条 · 逐项权限核对](条文补录4301.lean#L60) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 13 条 · 完整引文语境下的行使权利](条文补录17801.lean#L29) · [第 14 条 · 如实提供](条文补录1201.lean#L143) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [16](保定市接诉即办工作条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L315) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 19 条 · 数量上限](条文补录101.lean#L174) · [第 20 条 · 义务](行为规范001.lean#L319) · [第 21 条 · 分句条件义务](条文补录601.lean#L209) · [第 22 条 · 分项义务](条文补录301.lean#L417) · [第 23 条 · 及时办理](条文补录1201.lean#L156) · [第 24 条 · 任一情形](条文补录001.lean#L877) · [第 25 条 · 义务](行为规范001.lean#L323) · [26](保定市接诉即办工作条例.lean#L34) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L327) · [第 29 条 · 义务](行为规范001.lean#L331) · [第 30 条 · 义务](行为规范001.lean#L335) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 32 条 · 义务](行为规范001.lean#L339) · [第 33 条 · 层级履行核对](条文补录4701.lean#L253) · [第 34 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 35 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 36 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 37 条 · 义务](行为规范001.lean#L343) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 41 条 · 制度建立和完善分项核对](条文补录14202.lean#L11) · [第 42 条 · 责任转致核对](条文补录3301.lean#L82) · [第 43 条 · 何时开始施行](条文补录001.lean#L896) |
| [保定市文明行为促进条例](原文/保定市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L435) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L350) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 10 条 · 分项义务](条文补录301.lean#L452) · [第 11 条 · 前件合读与禁止行为](条文补录15301.lean#L245) · [第 12 条 · 分项义务](条文补录301.lean#L476) · [第 13 条 · 分项义务](条文补录301.lean#L497) · [第 14 条 · 分项义务](条文补录301.lean#L517) · [第 15 条 · 分项义务](条文补录301.lean#L537) · [第 16 条 · 分项义务](条文补录301.lean#L557) · [17](保定市文明行为促进条例.lean#L53) · [第 18 条 · 分项义务](条文补录301.lean#L577) · [第 19 条 · 分项义务](条文补录301.lean#L598) · [第 20 条 · 分项义务](条文补录301.lean#L620) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [22](保定市文明行为促进条例.lean#L11) · [第 23 条 · 层级履行核对](条文补录4701.lean#L268) · [第 24 条 · 鼓励事项](条文补录1501.lean#L180) · [第 25 条 · 并列三项任务](条文补录1101.lean#L234) · [第 26 条 · 及时办理](条文补录1201.lean#L169) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 28 条 · 义务](行为规范001.lean#L354) · [第 29 条 · 办理程度核对](条文补录2501.lean#L117) · [第 30 条 · 会同职责核对](条文补录2801.lean#L182) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 32 条 · 分句条件义务](条文补录601.lean#L222) · [第 33 条 · 义务](行为规范001.lean#L358) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 36 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [42](保定市文明行为促进条例.lean#L26) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 44 条 · 何时开始施行](条文补录001.lean#L909) |
| [保定市河道管理条例](原文/保定市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 加强工作](条文补录1701.lean#L194) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 8 条 · 义务](行为规范001.lean#L365) · [第 9 条 · 规划方案核对](条文补录1401.lean#L143) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 14 条 · 分项义务](条文补录301.lean#L644) · [第 15 条 · 办理管理主体](条文补录2201.lean#L90) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 18 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 推进职责核对](条文补录2801.lean#L195) · [第 23 条 · 义务限定核对·实施方](条文补录10001.lean#L75) · [第 24 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 25 条 · 组织实施主体](条文补录2201.lean#L103) · [第 26 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [27](保定市河道管理条例.lean#L66) · [第 28 条 · 义务](行为规范001.lean#L369) · [第 29 条 · 义务](行为规范001.lean#L373) · [第 30 条 · 规定要求核对](条文补录1401.lean#L156) · [31](保定市河道管理条例.lean#L11) · [32](保定市河道管理条例.lean#L91) · [第 33 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 34 条 · 鼓励事项](条文补录1501.lean#L194) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 36 条 · 罚款区间](条文补录001.lean#L922) · [第 37 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L62) · [38](保定市河道管理条例.lean#L33) · [第 39 条 · 罚款区间](条文补录001.lean#L935) · [第 40 条 · 罚款区间](条文补录001.lean#L948) · [第 41 条 · 罚款区间](数值规则.lean#L120) · [第 42 条 · 罚款区间](条文补录001.lean#L961) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 44 条 · 何时开始施行](条文补录001.lean#L974) |
| [保定市清西陵保护条例](原文/保定市清西陵保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 决定审批主体](条文补录2201.lean#L116) · [6](保定市清西陵保护条例.lean#L11) · [第 7 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L380) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [12](保定市清西陵保护条例.lean#L26) · [第 13 条 · 普遍禁止](条文补录701.lean#L157) · [第 14 条 · 义务](行为规范001.lean#L384) · [第 15 条 · 义务](行为规范001.lean#L388) · [第 16 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 18 条 · 分项禁止](条文补录301.lean#L662) · [第 19 条 · 禁止行为](条文补录001.lean#L987) · [第 20 条 · 禁止行为](条文补录001.lean#L1005) · [第 21 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 23 条 · 罚款区间](数值规则.lean#L133) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 26 条 · 何时开始施行](条文补录14201.lean#L56) |
| [保定市白洋淀上游生态环境保护条例](原文/保定市白洋淀上游生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L246) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 7 条 · 加强工作](条文补录1701.lean#L207) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L283) · [第 10 条 · 办理管理主体](条文补录2201.lean#L129) · [第 11 条 · 并列义务](条文补录401.lean#L236) · [第 12 条 · 推进职责核对](条文补录2801.lean#L208) · [13](保定市白洋淀上游生态环境保护条例.lean#L11) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 15 条 · 并列三项任务](条文补录1101.lean#L247) · [第 16 条 · 并列两项任务](条文补录1101.lean#L260) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 18 条 · 层级履行核对](条文补录4701.lean#L298) · [第 19 条 · 层级职责核对](条文补录4701.lean#L313) · [20](保定市白洋淀上游生态环境保护条例.lean#L33) · [第 21 条 · 禁止行为](条文补录001.lean#L1020) · [第 22 条 · 并列两项任务](条文补录1101.lean#L273) · [第 23 条 · 层级职责核对](条文补录4701.lean#L328) · [第 24 条 · 直接负责事项](条文补录801.lean#L191) · [第 25 条 · 鼓励事项](条文补录1501.lean#L208) · [第 26 条 · 并列四项任务](条文补录1101.lean#L286) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 28 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 29 条 · 指导职责核对](条文补录2801.lean#L221) · [第 30 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 31 条 · 会同办理](条文补录1201.lean#L182) · [第 32 条 · 直接负责事项](条文补录801.lean#L206) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 34 条 · 层级履行核对](条文补录4701.lean#L343) · [第 35 条 · 并列义务](条文补录401.lean#L249) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 37 条 · 义务](行为规范001.lean#L395) · [第 38 条 · 鼓励事项](条文补录1501.lean#L222) · [第 39 条 · 义务](行为规范001.lean#L399) · [第 40 条 · 义务](行为规范001.lean#L403) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 42 条 · 罚款区间](条文补录001.lean#L1043) · [第 43 条 · 罚款区间](条文补录001.lean#L1059) · [第 44 条 · 罚款区间](数值规则.lean#L146) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 46 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 48 条 · 何时开始施行](条文补录001.lean#L1077) |
| [保定市白石山景区管理条例](原文/保定市白石山景区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 义务](行为规范001.lean#L410) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L414) · [第 7 条 · 主体权利行使](条文补录901.lean#L64) · [第 8 条 · 规划方案核对](条文补录1401.lean#L169) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [12](保定市白石山景区管理条例.lean#L66) · [13](保定市白石山景区管理条例.lean#L11) · [第 14 条 · 禁止行为](条文补录001.lean#L1090) · [第 15 条 · 义务](行为规范001.lean#L418) · [16](保定市白石山景区管理条例.lean#L99) · [第 17 条 · 义务](行为规范001.lean#L422) · [第 18 条 · 并列两项任务](条文补录1101.lean#L299) · [第 19 条 · 标准规范核对](条文补录1401.lean#L182) · [20](保定市白石山景区管理条例.lean#L39) · [第 21 条 · 分句条件义务](条文补录601.lean#L235) · [第 22 条 · 制定文件](条文补录1601.lean#L337) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 24 条 · 罚款区间](数值规则.lean#L159) · [第 25 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 26 条 · 何时开始施行](条文补录14201.lean#L70) |
| [保定市禁牧条例](原文/保定市禁牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 地域和事项](条文补录301.lean#L691) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 办理管理主体](条文补录2201.lean#L142) · [6](保定市禁牧条例.lean#L11) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 8 条 · 义务](行为规范001.lean#L429) · [第 9 条 · 结合关系核对](条文补录2701.lean#L64) · [第 10 条 · 数量下限](条文补录101.lean#L189) · [第 11 条 · 制定文件](条文补录1601.lean#L350) · [第 12 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 13 条 · 加强工作](条文补录1701.lean#L220) · [第 14 条 · 义务](行为规范001.lean#L433) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [16](保定市禁牧条例.lean#L47) · [第 17 条 · 义务](行为规范001.lean#L437) · [第 18 条 · 鼓励事项](条文补录1501.lean#L236) · [第 19 条 · 罚款区间](条文补录001.lean#L1114) · [第 20 条 · 罚款区间](数值规则.lean#L175) · [第 21 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 25 条 · 何时开始施行](条文补录001.lean#L1128) |
| [保定市职业教育产教融合促进条例](原文/保定市职业教育产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [第 2 条 · 地域和事项](条文补录301.lean#L708) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 分项义务](条文补录301.lean#L725) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 7 条 · 义务](行为规范001.lean#L444) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [10](保定市职业教育产教融合促进条例.lean#L11) · [第 11 条 · 层级履行核对](条文补录4701.lean#L358) · [第 12 条 · 分句条件义务](条文补录601.lean#L248) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L448) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 18 条 · 鼓励事项](条文补录1501.lean#L250) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 20 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 22 条 · 并列两项任务](条文补录1101.lean#L312) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 24 条 · 义务](行为规范001.lean#L452) · [第 25 条 · 鼓励事项](条文补录1501.lean#L264) · [第 26 条 · 层级履行核对](条文补录4701.lean#L373) · [第 27 条 · 义务](行为规范001.lean#L456) · [第 28 条 · 并列义务](条文补录401.lean#L262) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 32 条 · 责任转致核对](条文补录3301.lean#L152) · [33](保定市职业教育产教融合促进条例.lean#L28) · [34](施行日期.lean#L1) |
