# 济宁市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 23 件**　共归档 23 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 984 / 984 个可计条号，其中 961 条涉及具体规则，另有 23 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [济宁市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132)

索引公布日 2023-01-10，施行日 2023-04-01。

> 第十四条　市、县（市、区）人民政府及其有关部门应当推进"证照分离"改革，持续精简涉企经营许可事项，依法采取直接取消审批、审批改为备案、实行告知承诺、优化审批服务等方式，对所有涉企经营许可事项进行分类管理，推行证照联办，为企业取得营业执照后开展相关经营活动提供便利。

[第 14 条 · 市县两级政府及有关部门对涉企经营许可的分类管理 · 查看 Lean 形式化](济宁市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县两级政府及有关部门对涉企经营许可的分类管理。以四种列明方式检验涉企经营许可的分类，证照联办为独立要求 -/
inductive LicenseTreatment where
  | cancelApproval | replaceWithFiling | notificationCommitment | improveApprovalService | other
  deriving DecidableEq

def listedLicenseTreatment (businessPermit : Bool) (treatment : LicenseTreatment) : Bool :=
  businessPermit && decide (treatment ≠ .other)

def classificationAndJointProcessing (allPermitsClassified jointProcessingPromoted : Bool) : Bool :=
  allPermitsClassified && jointProcessingPromoted

theorem filingIsListed : listedLicenseTreatment true .replaceWithFiling = true := by decide

example : classificationAndJointProcessing true true = true := by decide
example : classificationAndJointProcessing true false = false := by decide
example : listedLicenseTreatment true .other = false := by decide
```

</details>

> 第四十条　市、县（市、区）人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，创新监管理念，分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。

[第 40 条 · 市县两级政府及有关部门对新技术等的监管 · 查看 Lean 形式化](济宁市优化营商环境条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县两级政府及有关部门对新技术等的监管。结合分类规则和标准、发展空间及质量要求检验程序，并排除简单化禁止和不予监管 -/
def qualifiedNewSectorOversight (categorizedRules allowDevelopment ensureQualityAndSafety
    simpleBan noOversight : Bool) : Bool :=
  categorizedRules && allowDevelopment && ensureQualityAndSafety && !simpleBan && !noOversight

theorem simpleBanFails : qualifiedNewSectorOversight true true true true false = false := by decide

example : qualifiedNewSectorOversight true true true false false = true := by decide
example : qualifiedNewSectorOversight true true true false true = false := by decide
```

</details>

### [济宁市养犬管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9)

索引公布日 2019-06-05，施行日 2019-09-01。

> 第十条　任何单位和个人有权劝阻、监督、举报违反本条例的行为。
> 养犬管理相关职能部门应当公布受理举报的电话、信箱、电子邮箱等，接到举报后应当登记并及时处理，在十个工作日内将处理情况告知举报人。
> 受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。

[第 10 条 · 第二款处理情况告知期限 · 查看 Lean 形式化](济宁市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款处理情况告知期限。接到举报后应在十个工作日内告知举报人处理情况。 -/
def timelyReportNotice (received : Bool) (noticeWorkday : Option Nat) : Bool :=
  !received || (noticeWorkday.map (fun days => decide (days ≤ 10))).getD false

theorem reportNoticeOnTenthWorkday : timelyReportNotice true (some 10) = true := by decide

example : timelyReportNotice true (some 11) = false := by decide
example : timelyReportNotice true none = false := by decide
example : timelyReportNotice false none = true := by decide
```

</details>

> 第十九条　在重点管理区内，养犬登记、签注应当向公安机关交纳养犬管理服务费。养犬管理服务费的收取按照有关规定报省有关部门批准后执行。
> 盲人饲养导盲犬、肢体重度残疾人饲养辅助犬，免收养犬管理服务费。

[第 19 条 · 重点管理区登记、签注的服务费及免收 · 查看 Lean 形式化](济宁市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区登记、签注的服务费及免收。重点管理区办理登记或签注应交养犬管理服务费。盲人饲养导盲犬、肢体重度残疾人饲养辅助犬免收。 -/
def dogManagementFeeDue (keyArea registration endorsement blind guideDog
    severePhysicalDisability assistanceDog : Bool) : Bool :=
  keyArea && (registration || endorsement) &&
    !((blind && guideDog) || (severePhysicalDisability && assistanceDog))

theorem eligibleHandlersAreExempt (registration endorsement : Bool) :
    dogManagementFeeDue true registration endorsement true true false false = false ∧
    dogManagementFeeDue true registration endorsement false false true true = false := by
  cases registration <;> cases endorsement <;> decide

example : dogManagementFeeDue true false true true false false false = true := by decide
example : dogManagementFeeDue true true false false false true true = false := by decide
example : dogManagementFeeDue false true false false false false false = false := by decide
```

</details>

> 第二十八条　养犬人携犬乘坐电梯应当征得其他共同乘梯人同意，并避让共同乘梯人；养犬人携犬乘坐出租车的，应当征得出租车驾驶员同意，并为犬只佩戴嘴套，或者怀抱、装入犬袋犬笼。
> 携犬乘坐电梯或者进入人员密集场所的，应当为犬只佩戴嘴套，或者怀抱、装入犬袋犬笼。
> 违反第二款规定的，由经营管理者劝阻；不听劝阻的，由公安机关责令改正，处五十元罚款。

[第 28 条 · 第一款和第二款携犬乘梯、乘出租车及进入人员密集场所 · 查看 Lean 形式化](济宁市养犬管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第二款携犬乘梯、乘出租车及进入人员密集场所。携犬乘电梯须经共同乘梯人同意并避让，携犬乘出租车须经驾驶员同意。上述场景及人员密集场所须采取嘴套、怀抱、装入犬袋或犬笼之一。 -/
inductive DogTravelPlace where
  | elevator | taxi | crowdedPlace

def complyingWithDogTravel (place : DogTravelPlace)
    (ridersConsent ridersAvoided driverConsents muzzle held inBag inCrate : Bool) : Bool :=
  let restrained := muzzle || held || inBag || inCrate
  match place with
  | .elevator => ridersConsent && ridersAvoided && restrained
  | .taxi => driverConsents && restrained
  | .crowdedPlace => restrained

theorem elevatorConsentDoesNotSatisfyRestraint :
    complyingWithDogTravel .elevator true true false false false false false = false := by decide

example : complyingWithDogTravel .elevator true true false false false true false = true := by decide
example : complyingWithDogTravel .taxi false false false true false false false = false := by decide
example : complyingWithDogTravel .crowdedPlace false false false false false false true = true := by decide
```

</details>

> 第三十八条　犬只经营、诊疗机构发现犬只感染、疑似感染狂犬病或者其他传染病的，应当立即采取隔离等控制措施，并向农业农村部门报告，由农业农村部门依据有关规定处置，犬只经营、诊疗机构不得擅自处置。

[第 38 条 · 报告、部门处置权限及禁止擅自处置部分 · 查看 Lean 形式化](济宁市养犬管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告、部门处置权限及禁止擅自处置部分。犬只经营、诊疗机构发现犬只感染或疑似感染狂犬病或者其他传染病的，应向农业农村部门报告。该部门依据有关规定处置，相关机构不得擅自处置 -/
inductive Actor where
  | operator | clinic | agricultureDepartment | other
  deriving DecidableEq

inductive Finding where
  | infected | suspected | neither
  deriving DecidableEq

def reportingTrigger (actor : Actor) (finding : Finding) : Prop :=
  (actor = .operator ∨ actor = .clinic) ∧
    (finding = .infected ∨ finding = .suspected)

def reportRequired (actor : Actor) (finding : Finding) (recipient : Actor) : Prop :=
  reportingTrigger actor finding ∧ recipient = .agricultureDepartment

def departmentDisposal (actor : Actor) (followsApplicableRules : Prop) : Prop :=
  actor = .agricultureDepartment ∧ followsApplicableRules

def unauthorizedDisposalForbidden (actor : Actor) (finding : Finding)
    (authorized : Bool) : Prop :=
  reportingTrigger actor finding ∧ authorized = false

theorem suspectedCaseAtClinicRequiresReportingAndBarsUnauthorizedDisposal :
    reportRequired .clinic .suspected .agricultureDepartment ∧
    unauthorizedDisposalForbidden .clinic .suspected false := by
  unfold reportRequired unauthorizedDisposalForbidden reportingTrigger
  decide

example : reportRequired .operator .infected .agricultureDepartment := by
  unfold reportRequired reportingTrigger
  decide

example : ¬ reportRequired .clinic .suspected .other := by
  unfold reportRequired reportingTrigger
  decide

example : ¬ reportRequired .operator .neither .agricultureDepartment := by
  unfold reportRequired reportingTrigger
  decide

example : departmentDisposal .agricultureDepartment True := by
  unfold departmentDisposal
  decide

example : ¬ departmentDisposal .agricultureDepartment False := by
  unfold departmentDisposal
  decide

example : ¬ unauthorizedDisposalForbidden .operator .infected true := by
  unfold unauthorizedDisposalForbidden reportingTrigger
  decide
```

</details>

### [济宁市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb)

索引公布日 2022-01-26，施行日 2022-05-01。

> 第四条　农村人居环境治理实行党委领导、政府主导、部门联动、村民主体、社会参与的体制，坚持因地制宜、规划先行、分类指导、示范引领、建管并重、制度保障的原则。

[第 4 条 · 治理原则 · 查看 Lean 形式化](济宁市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。农村人居环境治理原则包括规划先行和建管并重。 -/
def planningAndManagement (planningFirst constructionAndManagement : Bool) : Bool :=
  planningFirst && constructionAndManagement

theorem planningAndManagement_condition (a b : Bool) : planningAndManagement a b = true ↔ a = true ∧ b = true := by cases a <;> cases b <;> decide

example : planningAndManagement true true = true := by decide
example : planningAndManagement true false = false := by decide
```

</details>

> 第二十六条　村民以及其他向农村生活污水治理设施排放污水的单位和个人，负责户内排放设施的建设和维护。

[第 26 条 · 户内排放设施 · 查看 Lean 形式化](济宁市农村人居环境治理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户内排放设施。村民和其他排向农村生活污水治理设施的单位、个人承担建设和维护责任。 -/
def indoorFacilityDuty (villager dischargesIntoFacility : Bool) : Bool :=
  villager || dischargesIntoFacility

theorem indoorFacilityDuty_condition (discharges : Bool) : indoorFacilityDuty true discharges = true := rfl

example : indoorFacilityDuty false true = true := by decide
example : indoorFacilityDuty false false = false := by decide
```

</details>

### [济宁市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710)

索引公布日 2016-03-30。

> 第八条　制定地方性法规，对上位法已经明确规定的内容，一般不作重复性规定。

[第 8 条 · 地方性法规制定中的一般规则 · 查看 Lean 形式化](济宁市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规制定中的一般规则。上位法已经明确规定的内容一般不重复规定 -/
def ordinaryAvoidanceApplies (explicitInSuperiorLaw draftRepeats : Bool) : Bool :=
  explicitInSuperiorLaw && draftRepeats

theorem clearDuplicateTriggersDefault : ordinaryAvoidanceApplies true true = true := by decide

example : ordinaryAvoidanceApplies true true = true := by decide
example : ordinaryAvoidanceApplies false true = false := by decide
```

</details>

### [济宁市古树名木保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0)

国家库镜像公布日 2019-06-05，施行日 2019-07-01。

> 第十六条　古树名木主管部门应当加强对古树名木养护技术规范的宣传和培训，指导养护人按照养护技术规范对古树名木进行养护，无偿提供技术服务。
> 古树名木主管部门应当加强对日常养护工作的巡查和监督检查，实行定期监测，组织对古树名木的专业养护和管理，对古树名木每年至少组织一次检查，发现病虫害或者其他生长异常情况时，应当及时救治和复壮。

[第 16 条 · 古树名木检查 · 查看 Lean 形式化](济宁市古树名木保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [济宁市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第三十九条　除依法不得公开的内容外，城市绿化、行政审批服务等部门应当将城市绿地系统规划、城市绿线、行政许可的条件和程序、监督检查情况、收费标准和依据等信息，向社会公开。

[第 39 条 · 城市绿化信息公开 · 查看 Lean 形式化](济宁市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化信息公开。城市绿化、行政审批服务等部门须公开条文列举的信息，依法不得公开的内容除外 -/
inductive ListedGreeningInformation where
  | greenSpaceSystemPlan
  | urbanGreenLine
  | licensingRequirementsAndProcedures
  | supervisionAndInspections
  | feeStandardsAndBasis

def greeningDisclosureRequired (legallyBarred : ListedGreeningInformation → Bool)
    (information : ListedGreeningInformation) : Bool :=
  !legallyBarred information

theorem statutoryExclusionOverridesDisclosureDuty (legallyBarred : ListedGreeningInformation → Bool)
    (information : ListedGreeningInformation) (barred : legallyBarred information = true) :
    greeningDisclosureRequired legallyBarred information = false := by
  simp [greeningDisclosureRequired, barred]

example : greeningDisclosureRequired (fun _ => false) .urbanGreenLine = true := by decide
example : greeningDisclosureRequired (fun _ => true) .licensingRequirementsAndProcedures = false := by decide
```

</details>

> 第四十八条　本条例规定的行政处罚，除法律、其他法规另有规定外，由城市绿化行政主管部门或者市、县（市、区）人民政府确定的其他执法部门实施。

[第 48 条 · 城市绿化行政处罚的实施机关 · 查看 Lean 形式化](济宁市城市绿化条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化行政处罚的实施机关。法律或其他法规另有规定时适用其规定，否则由城市绿化行政主管部门或市、县级人民政府指定的其他执法部门实施 -/
inductive GreeningPenaltyAuthority where
  | greeningAdministration
  | otherEnforcementDepartment (designatedByLocalGovernment : Bool)

def greeningDefaultPenaltyAuthority (otherLawOrRegulationApplies : Bool)
    (authority : GreeningPenaltyAuthority) : Bool :=
  !otherLawOrRegulationApplies &&
    match authority with
    | .greeningAdministration => true
    | .otherEnforcementDepartment designated => designated

theorem undesignatedDepartmentExcludedFromDefaultAuthority (otherLawOrRegulationApplies : Bool) :
    greeningDefaultPenaltyAuthority otherLawOrRegulationApplies (.otherEnforcementDepartment false) =
      false := by
  cases otherLawOrRegulationApplies <;> decide

example : greeningDefaultPenaltyAuthority false (.otherEnforcementDepartment true) = true := by decide
example : greeningDefaultPenaltyAuthority true .greeningAdministration = false := by decide
```

</details>

### [济宁市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第二十一条　市、县（市、区）人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。

[第 21 条 · 地方政府确定燃放管制的权限 · 查看 Lean 形式化](济宁市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府确定燃放管制的权限。市及县级人民政府可以结合辖区实际，确定限制或禁止燃放的时间、地点和种类 -/
inductive FireworksAuthority where
  | municipalGovernment
  | countyLevelGovernment
  | other
  deriving DecidableEq

def maySetFireworksRestrictions (authority : FireworksAuthority)
    (withinJurisdiction considersLocalConditions : Bool) : Bool :=
  (authority != .other) && withinJurisdiction && considersLocalConditions

theorem localGovernmentMaySetFireworksRestrictions (authority : FireworksAuthority) :
    maySetFireworksRestrictions authority true true = true ↔
      authority = .municipalGovernment ∨ authority = .countyLevelGovernment := by
  cases authority <;> decide

example : maySetFireworksRestrictions .countyLevelGovernment true true = true := by decide
example : maySetFireworksRestrictions .municipalGovernment false true = false := by decide
```

</details>

### [济宁市大运河岸线保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117)

索引公布日 2023-09-27，施行日 2024-01-01。

> 第一条　为了加强大运河岸线保护管理，提高大运河岸线利用的综合效益，保障经济、社会、生态和文化高质量发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国港口法》、《山东省港口条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](济宁市大运河岸线保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强岸线保护管理并提高综合利用效益是明示目的。 -/
inductive PolicyGoal where
  | shorelineProtection
  | combinedUseBenefits
  | qualityDevelopment
  | expandAdministrativeBoundaries

def statedPolicyGoal : PolicyGoal → Bool
  | .shorelineProtection => true
  | .combinedUseBenefits => true
  | .qualityDevelopment => true
  | .expandAdministrativeBoundaries => false

theorem statedPolicyGoalIncludes : statedPolicyGoal .combinedUseBenefits = true := by decide

example : statedPolicyGoal .combinedUseBenefits = true := by decide
example : statedPolicyGoal .expandAdministrativeBoundaries = false := by decide
```

</details>

> 第十二条　根据河道自然条件、岸线现状及岸线保护和利用要求，大运河岸线分为保护区、保留区、控制利用区和开发利用区，实施分区保护。

[第 12 条 · 岸线分区 · 查看 Lean 形式化](济宁市大运河岸线保护管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线分区。保护区、保留区、控制利用区、开发利用区实行分区保护。 -/
inductive ShorelineArea where
  | protection
  | reserve
  | controlledUse
  | development
  | unclassified

def zonedProtection : ShorelineArea → Bool
  | .protection => true
  | .reserve => true
  | .controlledUse => true
  | .development => true
  | .unclassified => false

theorem zonedProtectionIncludes : zonedProtection .reserve = true := by decide

example : zonedProtection .reserve = true := by decide
example : zonedProtection .unclassified = false := by decide
```

</details>

> 第十八条　饮用水水源保护区、水产种质资源保护区、自然保护区、风景名胜区等区域纳入大运河岸线分区保护区域的，法律、法规作出更为严格保护规定的，从其规定。

[第 18 条 · 更严格保护规定的适用 · 查看 Lean 形式化](济宁市大运河岸线保护管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 更严格保护规定的适用。区域纳入大运河岸线分区保护且法律法规有更严格规定时，从其规定。 -/
def stricterProtections (included stricterLegalRule : Bool) : Bool :=
  included && stricterLegalRule

theorem StricterProtectionsApplies : stricterProtections true true = true := by decide

example : stricterProtections true true = true := by decide
example : stricterProtections true false = false := by decide
```

</details>

> 第三十二条　加强大运河岸线智慧监管系统建设，建立跨行业、跨地区的岸线资源信息整合与共享机制，运用大数据、物联网等先进技术，实现岸线保护的实时监测监控、科学精准研判和远程调度管理。

[第 32 条 · 岸线资源信息共享机制 · 查看 Lean 形式化](济宁市大运河岸线保护管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线资源信息共享机制。建设跨行业且跨地区的岸线资源信息整合与共享机制。 -/
def informationSharingCoverage (crossIndustry crossRegion : Bool) : Bool :=
  crossIndustry && crossRegion

theorem InformationSharingCoverageApplies : informationSharingCoverage true true = true := by decide

example : informationSharingCoverage true true = true := by decide
example : informationSharingCoverage true false = false := by decide
```

</details>

### [济宁市客运出租汽车管理若干规定](https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480)

索引公布日 2024-07-25，施行日 2024-07-25。

> 第二条　本规定所称客运出租汽车包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。

[第 2 条 · 客运出租汽车的分类 · 查看 Lean 形式化](济宁市客运出租汽车管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运出租汽车的分类。客运出租汽车包括巡游出租汽车和网络预约出租汽车。 -/
inductive PassengerVehicle where
  | streetHailTaxi
  | appBookedTaxi
  | privateNoncommercialCar

def passengerTaxi : PassengerVehicle → Bool
  | .streetHailTaxi => true
  | .appBookedTaxi => true
  | .privateNoncommercialCar => false

theorem passengerTaxiIncludes : passengerTaxi .appBookedTaxi = true := by decide

example : passengerTaxi .appBookedTaxi = true := by decide
example : passengerTaxi .privateNoncommercialCar = false := by decide
```

</details>

### [济宁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996)

索引公布日 2019-07-29，施行日 2019-09-20。

> 第四条　市，县（市、区），济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区精神文明建设委员会统筹推进本辖区内的文明行为促进工作。
> 市，县（市、区），济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区精神文明建设工作机构负责文明行为促进工作的指导、协调、督促和检查。

[第 4 条 · 辖区职责 · 查看 Lean 形式化](济宁市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区职责。辖区精神文明建设委员会统筹推进，工作机构承担指导、协调、督促和检查。 -/
def localWorkAllocation (committeeCoordinates officeSupportsAndChecks : Bool) : Bool :=
  committeeCoordinates && officeSupportsAndChecks

theorem localWorkAllocation_condition (a b : Bool) : localWorkAllocation a b = true ↔ a = true ∧ b = true := by cases a <;> cases b <;> decide

example : localWorkAllocation true true = true := by decide
example : localWorkAllocation true false = false := by decide
```

</details>

> 第十条　公民应当自觉践行公共秩序文明行为规范，遵守下列规定：
> （一）遵守公共礼仪，在公共场所着装整洁得体，言谈举止文明，不喧哗，不说粗话脏话，文明观看文艺演出、体育比赛；
> （二）遇突发事件，服从现场指挥，配合应急处置，不聚集、围观；
> （三）购买商品、等候服务时依次排队，乘坐电梯时遵守安全规定，有序上下；
> （四）乘坐公共交通工具时先下后上，主动为老、幼、病、残、孕和怀抱婴儿的乘客让座；
> （五）露天表演、商业促销、广场舞、健步走、甩鞭、抖空竹、投掷飞镖等活动应当控制音量，不干扰他人正常生活，不危及他人人身和财产安全；
> （六）不占用、堵塞、封闭疏散通道、安全出口、消防通道、无障碍设施；
> （七）不侵占、挪用、污损按照规定配备的母婴室及其设施、设备；
> （八）其他公共秩序管理规定和文明行为规范。

[第 10 条 · 购买商品和等候服务 · 查看 Lean 形式化](济宁市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 购买商品和等候服务。购买商品或等候服务时应依次排队。 -/
def queueRequired (buying awaitingService : Bool) : Bool :=
  buying || awaitingService

theorem queueRequired_condition (waiting : Bool) : queueRequired true waiting = true := rfl

example : queueRequired false true = true := by decide
example : queueRequired false false = false := by decide
```

</details>

> 第十七条　公民应当文明就医，尊重医学规律和医务人员，不得侮辱、诽谤、威胁、殴打医务人员，不聚众闹事，维护正常医疗秩序，通过合法途径和程序处理医疗纠纷。

[第 17 条 · 医疗纠纷处理的程序要求 · 查看 Lean 形式化](济宁市文明行为促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗纠纷处理的程序要求。公民处理医疗纠纷应通过合法途径和程序。 -/
def disputeProcedureCompliant (lawfulChannel lawfulProcedure : Bool) : Bool :=
  lawfulChannel && lawfulProcedure

theorem disputeProcedureCompliant_condition : disputeProcedureCompliant true false = false := rfl

example : disputeProcedureCompliant true true = true := by decide
example : disputeProcedureCompliant true false = false := by decide
```

</details>

> 第四十九条　市、县（市、区）人民政府和济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会有关部门，乡镇人民政府、街道办事处，从热心公益的人员中聘请市民文明巡访员，协助做好文明行为宣传教育、公共秩序维护和不文明行为劝阻、制止、纠正等工作。

[第 49 条 · 文明巡访员选聘 · 查看 Lean 形式化](济宁市文明行为促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明巡访员选聘。所列部门、乡镇政府和街道办从热心公益人员中聘请市民文明巡访员。 -/
def visitorAppointmentConditions (listedAppointingAuthority publicServiceInterest : Bool) : Bool :=
  listedAppointingAuthority && publicServiceInterest

theorem visitorAppointmentConditions_condition : visitorAppointmentConditions true false = false := rfl

example : visitorAppointmentConditions true true = true := by decide
example : visitorAppointmentConditions true false = false := by decide
```

</details>

### [济宁市文物保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67)

索引公布日 2026-07-24，施行日 2026-09-01。

> 第七条　公民、法人和其他组织有依法保护文物的义务，有权检举、控告和制止盗掘、盗窃、走私、倒卖、破坏文物等违法行为。

[第 7 条 · 保护文物义务主体 · 查看 Lean 形式化](济宁市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护文物义务主体。公民、法人和其他组织依法承担文物保护义务。 -/
def relicProtectionDuty (citizen legalPerson otherOrganization : Bool) : Bool :=
  citizen || legalPerson || otherOrganization

theorem relicProtectionDuty_condition (a b : Bool) : relicProtectionDuty a b true = true := by cases a <;> cases b <;> rfl

example : relicProtectionDuty false true false = true := by decide
example : relicProtectionDuty false false false = false := by decide
```

</details>

> 第九条　市、县（市、区）人民政府文物行政部门选择与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹和代表性建筑，报本级人民政府核定公布为相应级别的文物保护单位；选择其中具有重大价值的，积极申报省级文物保护单位和全国重点文物保护单位。

[第 9 条 · 同级政府核定公布程序 · 查看 Lean 形式化](济宁市文物保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级政府核定公布程序。市、县文物行政部门选定符合条件的史迹和建筑，报本级政府核定公布。 -/
def localDesignationProcedure (selectedByCulturalRelicsDepartment submittedToSameLevelGovernment : Bool) : Bool :=
  selectedByCulturalRelicsDepartment && submittedToSameLevelGovernment

theorem localDesignationProcedure_condition : localDesignationProcedure true false = false := rfl

example : localDesignationProcedure true true = true := by decide
example : localDesignationProcedure false true = false := by decide
```

</details>

> 第十二条　在文物保护单位的保护范围内，禁止从事下列行为：
> （一）进行文物保护工程以外的其他建设工程；
> （二）进行爆破、钻探、挖掘等作业；
> （三）设置影响文物安全和历史风貌的设施、设备；
> （四）倾倒或者存放易燃、易爆、有毒有害、腐蚀性、放射性等危害文物安全的物品；
> （五）建设危害文物安全的农业设施，或者栽植危害文物安全的植物；
> （六）进行建窑、取土、采石、挖砂、开矿、排污、深翻土地、建造坟墓等危害文物安全的活动；
> （七）建设污染文物保护单位及其环境的设施；
> （八）进行可能影响文物保护单位安全及其环境的其他活动。
> 因特殊情况需要在文物保护单位的保护范围内进行前款第一项、第二项规定的建设工程或者作业的，应当依法履行相关审批手续。

[第 12 条 · 特殊情况的审批手续 · 查看 Lean 形式化](济宁市文物保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情况的审批手续。保护范围内因特殊情况需要开展第一项或者第二项所指工程或者作业时，应依法履行审批手续。 -/
def approvalMissing (withinProtectedBoundary speciallyNeeded coveredWorks approved : Bool) : Bool :=
  withinProtectedBoundary && speciallyNeeded && coveredWorks && !approved

theorem approvalMissing_condition : approvalMissing true true true false = true := rfl

example : approvalMissing true true true false = true := by decide
example : approvalMissing true true true true = false := by decide
```

</details>

> 第十三条　不可移动文物的所有人或者使用人应当加强用火、用电、用气等的消防安全管理，根据不可移动文物的特点，采取有针对性的消防安全措施，提高火灾预防和应急处置能力。

[第 13 条 · 消防安全管理义务主体 · 查看 Lean 形式化](济宁市文物保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防安全管理义务主体。不可移动文物的所有人或者使用人承担消防安全管理义务。 -/
def fireManagementDuty (immovableRelic owner user : Bool) : Bool :=
  immovableRelic && (owner || user)

theorem fireManagementDuty_condition : fireManagementDuty true false true = true := rfl

example : fireManagementDuty true true false = true := by decide
example : fireManagementDuty false true true = false := by decide
```

</details>

### [济宁市智慧城市促进条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d)

索引公布日 2017-01-18，施行日 2017-03-01。

> 第三十一条　鼓励和引导公共信息资源的社会化开发利用，逐步开放运营不涉密、不涉隐私的数据资源，面向社会引入专业建设方对数据进行分析挖掘。
> 5.  信息惠民

[第 31 条 · 公共信息资源开发利用及开放运营 · 查看 Lean 形式化](济宁市智慧城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共信息资源开发利用及开放运营。本条鼓励社会化开发公共信息资源和引入专业建设方分析数据，逐步开放运营不涉密且不涉隐私的数据资源 -/
def eligibleForGradualOpenOperation (classified involvesPrivacy : Bool) : Bool :=
  !classified && !involvesPrivacy

theorem openOperationExcludesProtectedData (classified involvesPrivacy : Bool) :
    eligibleForGradualOpenOperation classified involvesPrivacy = true ↔
      classified = false ∧ involvesPrivacy = false := by
  cases classified <;> cases involvesPrivacy <;> decide

example : eligibleForGradualOpenOperation false false = true := by decide
example : eligibleForGradualOpenOperation false true = false := by decide
```

</details>

### [济宁市水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第十一条　市、县（市、区）生态环境保护委员会应当统筹协调、研究决定水环境保护的下列重大事项：
> （一）重点河湖的水环境综合整治；
> （二）健全水生态环境保护责任、考核、奖惩等机制；
> （三）协调相关部门环境保护职责的调整；
> （四）协调区域再生水循环体系建设；
> （五）建立生态环境、城乡水务、应急、城市管理、公安等部门联动机制，强化突发水环境事件和重大水污染事故应急查证处置；
> （六）其他需要统筹协调各部门研究解决的水环境保护事项。

[第 11 条 · 第一至四项及第六项的委员会重大事项职责 · 查看 Lean 形式化](济宁市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至四项及第六项的委员会重大事项职责。市、县（市、区）生态环境保护委员会统筹协调、研究决定前四项事项及符合第六项条件的其他水环境保护事项。 -/
inductive WaterCommitteeMatter where
  | keyRiverLakeRemediation
  | responsibilityAssessmentAndIncentives
  | departmentalDutyAdjustment
  | regionalReclaimedWaterSystem
  | other (waterEnvironmentProtection needsInterdepartmentalCoordination : Bool)

def inWaterCommitteeRemit : WaterCommitteeMatter → Bool
  | .keyRiverLakeRemediation
  | .responsibilityAssessmentAndIncentives
  | .departmentalDutyAdjustment
  | .regionalReclaimedWaterSystem => true
  | .other waterEnvironmentProtection needsInterdepartmentalCoordination =>
      waterEnvironmentProtection && needsInterdepartmentalCoordination

theorem qualifyingOtherWaterMatterIsCovered :
    inWaterCommitteeRemit (.other true true) = true := by decide

example : inWaterCommitteeRemit .regionalReclaimedWaterSystem = true := by decide
example : inWaterCommitteeRemit (.other true false) = false := by decide
example : inWaterCommitteeRemit (.other false true) = false := by decide
```

</details>

> 第六十二条　鼓励、支持生态渔业养殖方式，发展不投饵滤食性、草食性鱼类增养殖，构建立体生态养殖系统。不得使用国家禁止使用的饵料、饲料、饲料添加剂、药物或者其他有毒有害物质。
> 鼓励、支持封闭式池塘养殖园区建设，统一处理渔业养殖尾水；采取进排水改造、生物净化、种植水生蔬菜花卉等措施，推进渔业养殖尾水资源化利用。

[第 62 条 · 第一款禁止使用国家禁用的投入品 · 查看 Lean 形式化](济宁市水环境保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款禁止使用国家禁用的投入品。渔业养殖中不得使用国家禁止使用的饵料、饲料、饲料添加剂、药物或者其他有毒有害物质。 -/
inductive FisheryInput where
  | bait | feed | feedAdditive | drug | other (toxicOrHarmful : Bool)

def prohibitedFisheryInputUse (input : FisheryInput)
    (usedInAquaculture bannedNationally : Bool) : Bool :=
  let covered := match input with
    | .other toxicOrHarmful => toxicOrHarmful
    | _ => true
  usedInAquaculture && bannedNationally && covered

theorem usingNationallyBannedFeedAdditiveIsProhibited :
    prohibitedFisheryInputUse .feedAdditive true true = true := by decide

example : prohibitedFisheryInputUse (.other true) true true = true := by decide
example : prohibitedFisheryInputUse .feed true false = false := by decide
example : prohibitedFisheryInputUse .bait false true = false := by decide
```

</details>

### [济宁市消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4)

索引公布日 2024-11-20，施行日 2025-03-01。

> 第三条　各级人民政府主要负责人是本行政区域消防安全第一责任人，对消防安全工作负领导责任；分管负责人对消防安全工作负直接领导责任。

[第 3 条 · 消防工作领导责任主体 · 查看 Lean 形式化](济宁市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防工作领导责任主体。人民政府主要负责人为第一责任人，分管负责人负直接领导责任。 -/
inductive GovernmentRole where
  | principal
  | responsibleDeputy

def firstResponsibleOfficer : GovernmentRole → Bool
  | .principal => true
  | .responsibleDeputy => false

theorem firstResponsibleOfficerIncludes : firstResponsibleOfficer .principal = true := by decide

example : firstResponsibleOfficer .principal = true := by decide
example : firstResponsibleOfficer .responsibleDeputy = false := by decide
```

</details>

> 第六条　开发区、工业园区等各类园区的管理机构依照本级人民政府赋予的职责，做好管理区域内的消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。

[第 6 条 · 园区管理机构直接履行监管职责 · 查看 Lean 形式化](济宁市消防条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区管理机构直接履行监管职责。对于直接履行消防监督管理职责的路径，须有授权并依法履行。 -/
def parkDirectSupervision (authorized lawfulExercise : Bool) : Bool :=
  authorized && lawfulExercise

theorem ParkDirectSupervisionApplies : parkDirectSupervision true true = true := by decide

example : parkDirectSupervision true true = true := by decide
example : parkDirectSupervision false true = false := by decide
```

</details>

> 第九条　消防救援机构、其他负有消防安全监督管理职责的部门，在工作中发现火灾隐患、消防违法行为等线索，没有法定处罚权的，应当依法移交有处罚权的监督管理部门。

[第 9 条 · 线索移交 · 查看 Lean 形式化](济宁市消防条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 线索移交。有关监管部门发现线索而无法定处罚权的，依法向有处罚权的部门移交。 -/
def leadReferral (supervisoryAgency foundLead hasPenaltyAuthority : Bool) : Bool :=
  supervisoryAgency && foundLead && !hasPenaltyAuthority

theorem LeadReferralApplies : leadReferral true true false = true := by decide

example : leadReferral true true false = true := by decide
example : leadReferral true true true = false := by decide
```

</details>

> 第十四条　市、县（市、区）人民政府消防救援机构应当将发生火灾可能性较大以及发生火灾可能造成重大人员伤亡或者财产损失的单位确定为本行政区域内的消防安全重点单位，并由应急管理部门报本级人民政府备案。

[第 14 条 · 重点单位认定后的备案 · 查看 Lean 形式化](济宁市消防条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点单位认定后的备案。对认定的消防安全重点单位，由应急管理部门报本级人民政府备案。 -/
def keyUnitFiling (emergencyManagementDepartment sameLevelGovernment : Bool) : Bool :=
  emergencyManagementDepartment && sameLevelGovernment

theorem KeyUnitFilingApplies : keyUnitFiling true true = true := by decide

example : keyUnitFiling true true = true := by decide
example : keyUnitFiling true false = false := by decide
```

</details>

> 第十六条　生产、经营、储存易燃易爆危险品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的专业人员承担处置工作，专项保存应急救援相关资料，配备专用灭火器材、储备专用灭火药剂并保持完好有效。
> 发生火灾事故时，生产、经营、储存易燃易爆危险品的消防安全重点单位应当立即启动应急救援预案，调派专业人员处置。

[第 16 条 · 应急救援相关资料专项保存 · 查看 Lean 形式化](济宁市消防条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急救援相关资料专项保存。生产、经营或储存条文所指危险品的重点单位，应专项保存应急救援相关资料。 -/
def specialRecordRetention (keyUnit withinArticleBusinessScope : Bool) : Bool :=
  keyUnit && withinArticleBusinessScope

theorem SpecialRecordRetentionApplies : specialRecordRetention true true = true := by decide

example : specialRecordRetention true true = true := by decide
example : specialRecordRetention false true = false := by decide
```

</details>

> 第十七条　不可移动文物、历史建筑的管理使用人应当建立健全火源、电源和易燃易爆危险品管理制度，并遵守下列消防安全要求：
> （一）按照消防安全规定设置禁止烟火的标志；
> （二）在宗教场所确需进行点灯、烧纸、焚香等宗教活动的，应当采取有效防火措施；
> （三）按照电气安全技术规程安装、使用电器设备，保证用电安全；
> （四）在保护范围内禁止存放易燃可燃物品；
> （五）按照消防安全规定安装避雷设施、设置消防车通道和消防供水设施，在收藏、陈列珍贵文物的重点要害部位安装自动报警与灭火设施；
> （六）保持保护范围内通道、出入口畅通，不得堵塞和占用；
> （七）法律、法规规定的其他职责。

[第 17 条 · 消防安全管理制度 · 查看 Lean 形式化](济宁市消防条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防安全管理制度。不可移动文物或历史建筑的管理使用人应建立健全条文规定的管理制度。 -/
def heritageManagementDuty (managesOrUses immovableRelic historicBuilding : Bool) : Bool :=
  managesOrUses && (immovableRelic || historicBuilding)

theorem HeritageManagementDutyApplies : heritageManagementDuty true false true = true := by decide

example : heritageManagementDuty true false true = true := by decide
example : heritageManagementDuty false true true = false := by decide
```

</details>

> 第十八条　化工园区应当加强易制爆、剧毒危险化学品储存场所的安全防范，依据相关标准建设消防站，配备危险化学品专业应急救援队伍和应急救援物资。

[第 18 条 · 专业应急救援队伍的配备责任 · 查看 Lean 形式化](济宁市消防条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业应急救援队伍的配备责任。化工园区应配备危险化学品专业应急救援队伍。 -/
def professionalTeamDuty (chemicalIndustrialPark professionalTeamProvided : Bool) : Bool :=
  !chemicalIndustrialPark || professionalTeamProvided

theorem ProfessionalTeamDutyApplies : professionalTeamDuty true true = true := by decide

example : professionalTeamDuty true true = true := by decide
example : professionalTeamDuty true false = false := by decide
```

</details>

> 第十九条　营运船舶应当配置、保养、更新消防器材、设备。
> 储存、装卸易燃易爆危险品的码头、仓库，应当按照消防规范设在相对独立的安全地带。对不符合消防规范的码头、仓库，应当进行改造或者关闭。
> 不得擅自在水上设置固定的储油、供油设施。

[第 19 条 · 不符合规范的码头仓库的处理 · 查看 Lean 形式化](济宁市消防条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合规范的码头仓库的处理。条文所指码头、仓库不符合消防规范的，应改造或者关闭。 -/
def noncompliantFacilityResponse (scopeFacility noncompliant renovated closed : Bool) : Bool :=
  !(scopeFacility && noncompliant) || renovated || closed

theorem NoncompliantFacilityResponseApplies : noncompliantFacilityResponse true true false true = true := by decide

example : noncompliantFacilityResponse true true false true = true := by decide
example : noncompliantFacilityResponse true true false false = false := by decide
```

</details>

> 第二十二条　个人应当履行下列消防安全义务：
> （一）遵守消防法律、法规、消防安全规定和所在单位制定的消防安全责任制度、操作规程；
> （二）不得埋压、圈占、损毁、挪用消防设施和器材，不得占用疏散通道和安全出口，不得在消防车通道停放车辆或者设置其他妨碍消防车通行的障碍物；
> （三）购买、使用合格的电动车辆及其蓄电池，不得加装、改装或者更换不符合国家标准的电动车辆蓄电池，不得违规停放电动车辆或者为其充电；
> （四）配合物业服务人做好消防安全管理工作，及时改正违法违规行为；
> （五）安全用火、用电、用气，购买、使用合格的电器产品和燃气用具，不得超负荷用电、安装不合规格的断路装置，不得擅自拆改燃气设施和燃气用具，严禁在设有禁火标志的场所吸烟、使用明火；
> （六）不得利用居住建筑生产、经营、储存易燃易爆危险品；
> （七）按规定接受消防安全教育培训，参加消防演练和消防公益宣传活动，对被监护人进行消防安全教育；
> （八）发现火灾立即报告火警，成年人应当参加有组织的灭火工作；
> （九）法律、法规规定的其他消防安全义务。
> 鼓励家庭配备家用消防安全器材，鼓励成年人参加消防志愿服务组织，开展消防志愿服务活动。

[第 22 条 · 配合物业和改正违规的个人义务 · 查看 Lean 形式化](济宁市消防条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配合物业和改正违规的个人义务。个人需配合物业服务人做好消防安全管理工作，并及时改正已发生的违法违规行为。 -/
def individualPropertyCooperation (cooperates hasViolation promptlyCorrects : Bool) : Bool :=
  cooperates && (!hasViolation || promptlyCorrects)

theorem IndividualPropertyCooperationApplies : individualPropertyCooperation true true true = true := by decide

example : individualPropertyCooperation true true true = true := by decide
example : individualPropertyCooperation true true false = false := by decide
```

</details>

> 第二十三条　报刊、广播、电视、互联网等新闻媒体应当开设消防安全教育栏目，制作节目，对公众开展公益性消防安全宣传教育。

[第 23 条 · 媒体宣传教育形式 · 查看 Lean 形式化](济宁市消防条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体宣传教育形式。新闻媒体应开设消防安全教育栏目并制作节目，对公众开展公益性宣传教育。 -/
def mediaEducationDelivery (dedicatedColumn producesPrograms publicInterestEducation : Bool) : Bool :=
  dedicatedColumn && producesPrograms && publicInterestEducation

theorem MediaEducationDeliveryApplies : mediaEducationDelivery true true true = true := by decide

example : mediaEducationDelivery true true true = true := by decide
example : mediaEducationDelivery true false true = false := by decide
```

</details>

> 第二十四条　住宅区共用消防设施保修期内的维修等费用，由建设单位承担；保修期满后的维修、更新和改造费用，纳入共用设施设备专项维修资金开支范围；没有专项维修资金或者专项维修资金不足的，消防设施维修、更新和改造费用由业主按照约定承担，没有约定或者约定不明确的，按照各自专有部分建筑面积所占比例承担。
> 共用消防设施存在严重故障需立即维修的，物业主管部门收到申请后，立即启动住宅专项维修资金应急使用程序。

[第 24 条 · 应急使用专项维修资金的启动 · 查看 Lean 形式化](济宁市消防条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急使用专项维修资金的启动。住宅区共用消防设施故障严重且需立即维修时，物业主管部门收到申请后立即启动专项维修资金应急使用程序。 -/
def emergencyRepairProcedure (seriousFault immediateRepair applicationReceived : Bool) : Bool :=
  seriousFault && immediateRepair && applicationReceived

theorem EmergencyRepairProcedureApplies : emergencyRepairProcedure true true true = true := by decide

example : emergencyRepairProcedure true true true = true := by decide
example : emergencyRepairProcedure true true false = false := by decide
```

</details>

> 第二十八条　为儿童提供早教、托管、校外培训等服务的场所，应当符合儿童活动场所的消防技术标准。
> 养老院、福利院及前款规定的场所应当按照消防技术标准配置消防设施、器材；对不需要设置自动消防设施的，应当加强物防、技防措施，在服务对象住宿和主要活动场所设置消防应急照明，配置灭火器、应急手电筒、自救呼吸器等灭火和逃生器材，推广安装简易喷淋装置、具有联网功能的独立式感烟火灾探测报警器。

[第 28 条 · 儿童活动场所标准适用 · 查看 Lean 形式化](济宁市消防条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 儿童活动场所标准适用。为儿童提供早教、托管或校外培训服务的场所应符合儿童活动场所消防技术标准。 -/
def childVenueStandard (servesChildren earlyEducation care extracurricularTraining : Bool) : Bool :=
  servesChildren && (earlyEducation || care || extracurricularTraining)

theorem ChildVenueStandardApplies : childVenueStandard true false true false = true := by decide

example : childVenueStandard true false true false = true := by decide
example : childVenueStandard false false true false = false := by decide
```

</details>

> 第二十九条　对城中村、老旧小区等区域进行更新改造，应当采取下列消防安全措施：
> （一）开辟消防车通道并保持畅通；
> （二）设置消防水源，配备轻便型消防车辆，配置消防水枪、水带和灭火器等消防设施、器材；
> （三）更新、改造老旧电气线路、燃气管道，并安装相关安全保护装置；
> （四）完善小区公共充电设施，推广应用充换电柜；
> （五）其他改善消防安全条件的措施。

[第 29 条 · 改造时消防通道义务 · 查看 Lean 形式化](济宁市消防条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改造时消防通道义务。城中村、老旧小区等区域更新改造时应开辟消防车通道并保持畅通。 -/
def renewalAccessDuty (designatedRenewal fireAccessCreated fireAccessClear : Bool) : Bool :=
  !designatedRenewal || (fireAccessCreated && fireAccessClear)

theorem RenewalAccessDutyApplies : renewalAccessDuty true true true = true := by decide

example : renewalAccessDuty true true true = true := by decide
example : renewalAccessDuty true true false = false := by decide
```

</details>

> 第三十一条　群租房出租人应当遵守下列消防安全要求：
> （一）建立健全消防安全制度，确定管理人员，落实消防安全管理责任；
> （二）设置消防应急照明，安装独立式火灾报警、简易喷淋等消防设施；
> （三）在醒目位置张贴消防安全提示和疏散示意图，配置灭火器、应急手电筒、自救呼吸器等灭火和逃生器材；
> （四）房屋内部的分隔采用不燃材料，安装电气线路安全保护装置；
> （五）窗户、阳台不得设置影响逃生和灭火救援的障碍物。
> 群租房出租人除遵守前款规定外，还应当遵守本条例第三十条第二款的规定。
> 本条例所称群租房，是指供他人集中居住，居室十间以上或者床位十张以上的出租房屋。

[第 31 条 · 群租房定义 · 查看 Lean 形式化](济宁市消防条例.lean#L212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群租房定义。供他人集中居住的出租房屋有至少十间居室或者至少十张床位时属于群租房。 -/
def groupRental (rentedForCollectiveResidence : Bool) (rooms beds : Nat) : Bool :=
  rentedForCollectiveResidence && (decide (10 ≤ rooms) || decide (10 ≤ beds))

theorem groupRentalAtTenRooms : groupRental true 10 0 = true := by decide

example : groupRental true 9 10 = true := by decide
example : groupRental true 9 9 = false := by decide
example : groupRental false 10 10 = false := by decide
```

</details>

> 第三十三条　下列区域存在火灾隐患的，应当由应急管理部门书面报告本级人民政府；本级人民政府应当及时制定整治方案，组织或者责成有关部门、单位、个人采取措施，予以整治：
> （一）存在住宿与生产、储存、经营等用途混合设置在同一连通空间，且相对集中、数量较多的区域；
> （二）存在擅自改变房屋使用性质、违法搭建等情形，且相对集中、数量较多的区域；
> （三）建（构）筑物密集、耐火等级低、公共消防设施不符合消防安全要求的城中村、老旧小区；
> （四）其他消防安全布局不符合消防安全要求的区域。

[第 33 条 · 火灾隐患书面报告 · 查看 Lean 形式化](济宁市消防条例.lean#L233)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火灾隐患书面报告。所列区域出现火灾隐患，由应急管理部门书面报告本级人民政府。 -/
def hazardWrittenReport (listedArea fireHazard : Bool) : Bool :=
  listedArea && fireHazard

theorem HazardWrittenReportApplies : hazardWrittenReport true true = true := by decide

example : hazardWrittenReport true true = true := by decide
example : hazardWrittenReport true false = false := by decide
```

</details>

> 第三十九条　违反本条例第十三条规定的，由消防救援机构责令限期改正；逾期不改正的，对其直接负责的主管人员和其他直接责任人员，由有关部门依法给予处分或者由消防救援机构处以警告。

[第 39 条 · 逾期不改正的后续处理 · 查看 Lean 形式化](济宁市消防条例.lean#L250)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不改正的后续处理。违反第十三条并逾期不改正时，对直接责任人员依法适用条文所列处分或者警告。 -/
def personalConsequenceStage (articleThirteenViolation correctionDeadlineExpired corrected directlyResponsible : Bool) : Bool :=
  articleThirteenViolation && correctionDeadlineExpired && !corrected && directlyResponsible

theorem PersonalConsequenceStageApplies : personalConsequenceStage true true false true = true := by decide

example : personalConsequenceStage true true false true = true := by decide
example : personalConsequenceStage true true true true = false := by decide
```

</details>

> 第四十条　消防救援机构根据工作需要，可以依法委托符合法定条件的组织，对消防违法行为依法实施行政处罚。

[第 40 条 · 行政处罚委托条件 · 查看 Lean 形式化](济宁市消防条例.lean#L263)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚委托条件。消防救援机构根据工作需要，得依法委托符合法定条件的组织实施行政处罚。 -/
def penaltyDelegation (operationalNeed qualifiedOrganization lawfulDelegation : Bool) : Bool :=
  operationalNeed && qualifiedOrganization && lawfulDelegation

theorem PenaltyDelegationApplies : penaltyDelegation true true true = true := by decide

example : penaltyDelegation true true true = true := by decide
example : penaltyDelegation true false true = false := by decide
```

</details>

### [济宁市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2)

索引公布日 2025-12-03，施行日 2026-03-01。

> 第一条　为了加强湿地保护，维护湿地生态功能及生物多样性，持续提升国际湿地城市建设品质，保障生态安全，促进生态文明建设，根据《中华人民共和国湿地保护法》、《山东省湿地保护条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](济宁市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强湿地保护、维护生态功能及生物多样性等是明示目的。 -/
inductive PolicyGoal where
  | protectWetlands
  | maintainEcologicalFunction
  | maintainBiodiversity
  | expandAdministrativeBoundaries

def statedPolicyGoal : PolicyGoal → Bool
  | .protectWetlands => true
  | .maintainEcologicalFunction => true
  | .maintainBiodiversity => true
  | .expandAdministrativeBoundaries => false

theorem statedPolicyGoalIncludes : statedPolicyGoal .maintainEcologicalFunction = true := by decide

example : statedPolicyGoal .maintainEcologicalFunction = true := by decide
example : statedPolicyGoal .expandAdministrativeBoundaries = false := by decide
```

</details>

> 第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，主要包括滩涂、沼泽地、河流水面、湖泊水面、水库水面、坑塘水面、沟渠及采煤塌陷区新生湿地等。但是，水田以及用于养殖的人工的水域和滩涂除外。

[第 3 条 · 湿地定义及明示排除 · 查看 Lean 形式化](济宁市湿地保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地定义及明示排除。具有显著生态功能且常年或季节性积水的地带或水域，排除水田和用于养殖的人工水域及滩涂。 -/
def wetlandDefinition (significantEcology yearRoundWater seasonalWater ricePaddy artificialAquacultureWaterOrFlat : Bool) : Bool :=
  significantEcology && (yearRoundWater || seasonalWater) && !ricePaddy && !artificialAquacultureWaterOrFlat

theorem WetlandDefinitionApplies : wetlandDefinition true false true false false = true := by decide

example : wetlandDefinition true false true false false = true := by decide
example : wetlandDefinition true true false true false = false := by decide
```

</details>

> 第十二条　市、县（市、区）人民政府自然资源主管部门会同生态环境、农业农村等部门推进湿地生态智慧监测体系建设，加强湿地动态监测，并定期开展湿地资源调查评价工作，对本行政区域内湿地类型、分布、面积、生物多样性、保护和利用等情况进行调查，将调查结果纳入全省湿地资源数据库，发布相关信息，实现数据共享。

[第 12 条 · 调查结果入库及公布 · 查看 Lean 形式化](济宁市湿地保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查结果入库及公布。调查结果纳入全省湿地资源数据库，并发布相关信息。 -/
def surveyResultHandling (enteredProvincialDatabase publishedRelatedInformation : Bool) : Bool :=
  enteredProvincialDatabase && publishedRelatedInformation

theorem SurveyResultHandlingApplies : surveyResultHandling true true = true := by decide

example : surveyResultHandling true true = true := by decide
example : surveyResultHandling true false = false := by decide
```

</details>

> 第十八条　禁止任何单位和个人从事下列破坏湿地及其生态功能的行为：
> （一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
> （二）擅自填埋自然湿地，擅自采砂、采矿、取土；
> （三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
> （四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
> （五）擅自向湿地引进和放生外来物种；
> （六）擅自占用、破坏人工湿地水质净化工程；
> （七）擅自移动、破坏保护标志、监测设备设施；
> （八）其他破坏湿地及其生态功能的行为。
> 禁止破坏鸟类和水生生物的生存环境。禁止在以水鸟为保护对象的自然保护地及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动。

[第 18 条 · 禁止擅自移动保护标志 · 查看 Lean 形式化](济宁市湿地保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止擅自移动保护标志。未经许可移动湿地保护标志属于明示禁止行为。 -/
def unauthorizedSignMovement (movedProtectionSign authorized : Bool) : Bool :=
  movedProtectionSign && !authorized

theorem UnauthorizedSignMovementApplies : unauthorizedSignMovement true false = true := by decide

example : unauthorizedSignMovement true false = true := by decide
example : unauthorizedSignMovement true true = false := by decide
```

</details>

> 第二十条　对具备恢复条件的原有湿地、退化湿地等，市、县（市、区）人民政府应当组织科学评估论证，采取污染治理、土地整治、地貌修复、野生动植物生境修复、植被恢复、生态补水、有害生物防治等措施，恢复湿地生态功能。
> 一般湿地修复完成后，由所在地县（市、区）人民政府自然资源主管部门组织初验，报经市人民政府自然资源主管部门验收合格后，依法向社会公开修复情况。

[第 20 条 · 一般湿地修复情况公开 · 查看 Lean 形式化](济宁市湿地保护条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般湿地修复情况公开。一般湿地修复完成后经所在地县级自然资源主管部门组织初验，市自然资源主管部门验收合格后依法公开。 -/
def restorationDisclosureStage (generalWetland repairCompleted countyPreacceptanceHeld cityAcceptancePassed : Bool) : Bool :=
  generalWetland && repairCompleted && countyPreacceptanceHeld && cityAcceptancePassed

theorem RestorationDisclosureStageApplies : restorationDisclosureStage true true true true = true := by decide

example : restorationDisclosureStage true true true true = true := by decide
example : restorationDisclosureStage true true true false = false := by decide
```

</details>

> 第二十一条　市、县（市、区）人民政府应当在重点污染防治河段、污水处理厂尾水排放口等区域，规划建设必要的人工湿地水质净化工程，并确定运行维护单位。运行维护单位应当建立水质监测、现场巡查等管理制度，明确操作流程，并规范设置有关标志。
> 本条例所称人工湿地水质净化工程，是指使用财政水污染防治资金，模拟自然湿地结构与功能，人为建造的利用植物、土壤、填料、微生物等联合作用，以净化水质为主要目标的生态处理工程。

[第 21 条 · 运行维护单位管理制度 · 查看 Lean 形式化](济宁市湿地保护条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运行维护单位管理制度。运行维护单位建立水质监测与现场巡查管理制度，明确操作流程并规范设置标志。 -/
def operatingUnitAdministration (monitoringSystem inspectionSystem explicitProcedures standardSignage : Bool) : Bool :=
  monitoringSystem && inspectionSystem && explicitProcedures && standardSignage

theorem OperatingUnitAdministrationApplies : operatingUnitAdministration true true true true = true := by decide

example : operatingUnitAdministration true true true true = true := by decide
example : operatingUnitAdministration true true true false = false := by decide
```

</details>

### [济宁市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9)

索引公布日 2020-07-25，施行日 2020-07-25。

> 第六条　广播、电视、报刊、网络等媒体单位和户外广告经营者、发布者应当开展依法燃放烟花爆竹和移风易俗的公益宣传。
> 学校应当对学生开展依法燃放烟花爆竹知识的教育。
> 居民委员会、村民委员会、物业服务企业应当配合有关部门、单位做好依法燃放烟花爆竹管理和宣传教育工作。

[第 6 条 · 公益宣传责任 · 查看 Lean 形式化](济宁市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益宣传责任。媒体单位和户外广告经营者、发布者承担公益宣传责任。 -/
def publicityDuty (mediaUnit outdoorAdvertisingOperator outdoorAdvertisingPublisher : Bool) : Bool :=
  mediaUnit || outdoorAdvertisingOperator || outdoorAdvertisingPublisher

theorem publicityDuty_condition : publicityDuty false false true = true := rfl

example : publicityDuty false true false = true := by decide
example : publicityDuty false false false = false := by decide
```

</details>

> 第九条　禁止以下列方式燃放烟花爆竹：
> （一）向人群、车辆、建筑物、地下管网、公共绿地抛掷；
> （二）从建筑物内向外抛掷；
> （三）妨碍行人、车辆安全通行；
> （四）其他危害公共安全和人身、财产安全的方式。

[第 9 条 · 妨碍交通的禁止情形 · 查看 Lean 形式化](济宁市烟花爆竹燃放管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍交通的禁止情形。条文涵盖妨碍行人或者车辆安全通行的情形。 -/
def trafficObstructionProhibited (pedestriansObstructed vehiclesObstructed : Bool) : Bool :=
  pedestriansObstructed || vehiclesObstructed

theorem trafficObstructionProhibited_condition : trafficObstructionProhibited false true = true := rfl

example : trafficObstructionProhibited true false = true := by decide
example : trafficObstructionProhibited false false = false := by decide
```

</details>

> 第十条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）高架路、过街天桥、立交桥、隧道；
> （四）建筑物的走廊、楼梯、屋顶、阳台、窗口；
> （五）仓库、停车场；
> （六）商场、集贸市场、娱乐场所等人员密集场所；
> （七）机关办公区域、医疗机构、教育机构、养老机构、公共文化场所、宗教活动场所；
> （八）易燃易爆物品生产、经营、储存单位；
> （九）输变电、燃气、燃油等设施安全保护区内；
> （十）公园、绿地、景区、山林、苗圃、草原、湿地等重点防火区；
> （十一）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 经营管理单位或者产权单位应当在前款规定的地点设置明显的禁止燃放警示标志，并做好防护工作。

[第 10 条 · 禁止燃放地点的警示标志职责 · 查看 Lean 形式化](济宁市烟花爆竹燃放管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止燃放地点的警示标志职责。经营管理单位或者产权单位应在本条规定的禁止燃放地点设置明显的警示标志。 -/
def warningSignDuty (prohibitedSite managingUnit owningUnit : Bool) : Bool :=
  prohibitedSite && (managingUnit || owningUnit)

theorem warningSignDuty_condition : warningSignDuty true false true = true := rfl

example : warningSignDuty true true false = true := by decide
example : warningSignDuty false true true = false := by decide
```

</details>

> 第十三条　县（市）人民政府根据本辖区实际，可以确定限制或者禁止燃放烟花爆竹的时间、地点和种类，并向社会公布。

[第 13 条 · 县市公布义务 · 查看 Lean 形式化](济宁市烟花爆竹燃放管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市公布义务。县（市）政府确定相关时间、地点或种类限制或者禁令后应向社会公布。 -/
def countyPublicationDuty (countyOrCountyCityGovernment madeDetermination : Bool) : Bool :=
  countyOrCountyCityGovernment && madeDetermination

theorem countyPublicationDuty_condition : countyPublicationDuty true false = false := rfl

example : countyPublicationDuty true true = true := by decide
example : countyPublicationDuty false true = false := by decide
```

</details>

> 第十七条　市、县（市、区）人民政府根据公共安全需要，可以对烟花爆竹购买者采取实名制登记等安全管理措施。
> 烟花爆竹批发企业应当健全烟花爆竹流向登记档案。
> 烟花爆竹批发企业和零售经营者应当在经营场所显著位置张贴依法燃放烟花爆竹的相关规定。

[第 17 条 · 经营场所张贴义务 · 查看 Lean 形式化](济宁市烟花爆竹燃放管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所张贴义务。烟花爆竹批发企业和零售经营者均须在经营场所显著位置张贴相关规定。 -/
def postingDuty (wholesaler retailer : Bool) : Bool :=
  wholesaler || retailer

theorem postingDuty_condition : postingDuty false true = true := rfl

example : postingDuty true false = true := by decide
example : postingDuty false false = false := by decide
```

</details>

> 第十九条　公安、应急管理等部门的工作人员，在对烟花爆竹燃放、经营等行为的监管工作中，滥用职权、玩忽职守、徇私舞弊的，依法追究相关责任。

[第 19 条 · 监管人员责任 · 查看 Lean 形式化](济宁市烟花爆竹燃放管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管人员责任。监管工作中滥用职权、玩忽职守、徇私舞弊依法追究责任。 -/
def supervisoryAccountability (inSupervisoryWork abuse neglect favoritism : Bool) : Bool :=
  inSupervisoryWork && (abuse || neglect || favoritism)

theorem supervisoryAccountability_condition (a f : Bool) : supervisoryAccountability true a true f = true := by cases a <;> rfl

example : supervisoryAccountability true false false true = true := by decide
example : supervisoryAccountability false true true true = false := by decide
```

</details>

### [济宁市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210)

索引公布日 2024-01-20，施行日 2024-05-01。

> 第十五条　房屋所有权人为业主。
> 尚未依法办理所有权登记，但因买卖、赠与、遗赠、继承、合法建造、人民法院及仲裁机构的法律文书或者人民政府的征收决定等旨在转移所有权的法律行为，已经合法占有该房屋的单位或者个人，在物业管理活动中享有法律、法规规定的业主权利，并承担相应的义务。
> 业主依法享有权利并履行义务，不得以放弃权利为由不履行义务。

[第 15 条 · 物业管理活动中业主资格和相应义务 · 查看 Lean 形式化](济宁市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理活动中业主资格和相应义务。所有权人享有业主权利并承担义务，未登记的主体还可依特定转移依据和合法占有取得物业管理中的权利义务 -/
def propertyManagementStatus (owner registered qualifyingTransfer lawfulPossession : Bool) : Bool :=
  owner || (!registered && qualifyingTransfer && lawfulPossession)

def propertyDutyApplies (owner registered qualifyingTransfer lawfulPossession : Bool) : Bool :=
  propertyManagementStatus owner registered qualifyingTransfer lawfulPossession

def nonperformanceBasedOnWaiverBarred (dutyApplies rightsWaived dutyPerformed : Bool) : Bool :=
  dutyApplies && rightsWaived && !dutyPerformed

theorem waiverDoesNotExcuseDuty :
    nonperformanceBasedOnWaiverBarred (propertyDutyApplies false false true true) true false = true := by decide

example : propertyManagementStatus true true false false = true := by decide
example : propertyManagementStatus false false true true = true := by decide
example : propertyManagementStatus false false true false = false := by decide
```

</details>

> 第二十二条　业主委员会是业主大会的执行机构，依照法律、法规的规定和业主大会的授权履行职责。

[第 22 条 · 业主委员会作为业主大会执行机构履行职责 · 查看 Lean 形式化](济宁市物业管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会作为业主大会执行机构履行职责。检验履职是否符合法律法规并在业主大会授权范围内 -/
def committeeExecutionConditions (conformsToLaw assemblyAuthorized : Bool) : Bool :=
  conformsToLaw && assemblyAuthorized

theorem authorizationRequired : committeeExecutionConditions true false = false := by decide

example : committeeExecutionConditions true true = true := by decide
example : committeeExecutionConditions false true = false := by decide
```

</details>

### [济宁市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec)

索引公布日 2022-12-21，施行日 2023-05-01。

> 第二十九条　特种设备安全监督管理部门负责电梯安全运行监控服务平台的日常运转维护、数据管理，开展下列电梯应急处置工作：
> （一）设置专用应急求助电话并保持畅通；
> （二）受理电梯困人求助，迅速指挥调度开展应急救援；
> （三）对电梯困人故障信息、应急处置和事故情况等及时进行分析研判。

[第 29 条 · 电梯监控服务平台管理和应急处置职责 · 查看 Lean 形式化](济宁市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯监控服务平台管理和应急处置职责。特种设备安全监督管理部门负责平台运维、数据管理、专线、求助受理与调度以及分析研判 -/
structure ElevatorPlatformDuties where
  dailyOperationsAndMaintenance : Bool
  dataManagement : Bool
  dedicatedHotlineAvailable : Bool
  trappedPassengerRequestsHandled : Bool
  rescuePromptlyCoordinated : Bool
  incidentsAndResponsePromptlyAnalyzed : Bool

def elevatorPlatformDutiesFulfilled (duties : ElevatorPlatformDuties) : Bool :=
  duties.dailyOperationsAndMaintenance && duties.dataManagement &&
    duties.dedicatedHotlineAvailable && duties.trappedPassengerRequestsHandled &&
    duties.rescuePromptlyCoordinated && duties.incidentsAndResponsePromptlyAnalyzed

theorem hotlineDoesNotReplaceHandlingRequests (duties : ElevatorPlatformDuties)
    (unhandled : duties.trappedPassengerRequestsHandled = false) :
    elevatorPlatformDutiesFulfilled duties = false := by
  simp [elevatorPlatformDutiesFulfilled, unhandled]

example : elevatorPlatformDutiesFulfilled ⟨true, true, true, true, true, true⟩ = true := by decide
example : elevatorPlatformDutiesFulfilled ⟨true, true, true, false, true, true⟩ = false := by decide
```

</details>

### [济宁市鱼台大米保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce)

索引公布日 2026-05-22，施行日 2026-07-01。

> 第七条　鼓励和支持鱼台大米生产经营者建设生态种植园，推广使用病虫害绿色防控技术，使用绿色包装，进行绿色、有机认证。

[第 7 条 · 鱼台大米生产经营者及列明事项 · 查看 Lean 形式化](济宁市鱼台大米保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鱼台大米生产经营者及列明事项。生态种植园、绿色包装和绿色或有机认证列为鼓励支持事项 -/
inductive RicePractice where
  | ecologicalGarden | greenPackaging | greenCertification | organicCertification | other
  deriving DecidableEq

def ricePracticeEncouraged (producerOrOperator : Bool) (practice : RicePractice) : Bool :=
  producerOrOperator && decide (practice ≠ .other)

theorem greenPackagingEncouraged : ricePracticeEncouraged true .greenPackaging = true := by decide

example : ricePracticeEncouraged true .organicCertification = true := by decide
example : ricePracticeEncouraged false .ecologicalGarden = false := by decide
```

</details>

### [济宁市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f)

索引公布日 2026-07-24。

> 第二十八条　本条例自2026年10月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [济宁市优化营商环境条例](原文/济宁市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务](行为规范001.lean#L27) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [14](济宁市优化营商环境条例.lean#L11) · [第 15 条 · 推进职责核对](条文补录2801.lean#L26) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 18 条 · 并列五项任务](条文补录1101.lean#L13) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 并列三项任务](条文补录1101.lean#L26) · [第 21 条 · 层级履行核对](条文补录4701.lean#L73) · [第 22 条 · 并列五项任务](条文补录1101.lean#L39) · [第 23 条 · 层级履行核对](条文补录4701.lean#L88) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 28 条 · 及时办理](条文补录1201.lean#L13) · [第 29 条 · 层级履行核对](条文补录4701.lean#L103) · [第 30 条 · 加强工作](条文补录1701.lean#L25) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 32 条 · 并列三项任务](条文补录1101.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L31) · [第 34 条 · 义务](行为规范001.lean#L35) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L39) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 38 条 · 并列公开核对](条文补录2301.lean#L12) · [第 39 条 · 实施事项](条文补录1701.lean#L38) · [40](济宁市优化营商环境条例.lean#L32) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 42 条 · 及时办理](条文补录1201.lean#L26) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 44 条 · 义务](行为规范001.lean#L43) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 46 条 · 分句条件义务](条文补录601.lean#L14) · [第 47 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 48 条 · 层级履行核对](条文补录4701.lean#L118) · [第 49 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 50 条 · 加强工作](条文补录1701.lean#L51) · [第 51 条 · 并列三项任务](条文补录1101.lean#L65) · [第 52 条 · 并列六项任务](条文补录1101.lean#L78) · [第 53 条 · 并列四项任务](条文补录1101.lean#L91) · [第 54 条 · 层级履行核对](条文补录4701.lean#L133) · [第 55 条 · 并列四项任务](条文补录1101.lean#L104) · [第 56 条 · 并列四项任务](条文补录1101.lean#L117) · [第 57 条 · 何时开始施行](条文补录001.lean#L14) |
| [济宁市养犬管理条例](原文/济宁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [10](济宁市养犬管理条例.lean#L11) · [第 11 条 · 期限余量](数值规则.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 义务中的两个备选分支](条文补录14806.lean#L12) · [第 14 条 · 全部条件](条文补录001.lean#L27) · [第 15 条 · 日数余量](条文补录001.lean#L45) · [第 16 条 · 日数余量](条文补录001.lean#L61) · [第 17 条 · 日数余量](条文补录001.lean#L76) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [19](济宁市养犬管理条例.lean#L27) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 数量上限](条文补录101.lean#L13) · [第 22 条 · 立即办理](条文补录1201.lean#L39) · [第 23 条 · 条件许可行为](条文补录901.lean#L12) · [第 24 条 · 罚款区间](条文补录001.lean#L90) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 26 条 · 罚款上限](条文补录101.lean#L25) · [第 27 条 · 罚款上限](条文补录101.lean#L44) · [28](济宁市养犬管理条例.lean#L47) · [第 29 条 · 罚款区间](条文补录001.lean#L104) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 周期办理](条文补录1201.lean#L52) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L50) · [第 34 条 · 日数余量](条文补录001.lean#L118) · [第 35 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 37 条 · 分项义务](条文补录301.lean#L30) · [38](济宁市养犬管理条例.lean#L82) · [第 39 条 · 罚款区间](条文补录001.lean#L132) · [第 40 条 · 条件义务](条文补录401.lean#L41) · [第 41 条 · 义务](行为规范001.lean#L54) · [第 42 条 · 义务](行为规范001.lean#L58) · [第 43 条 · 义务](行为规范001.lean#L62) · [第 44 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 46 条 · 法律法规转致](条文补录1001.lean#L13) · [第 47 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 48 条 · 何时开始施行](条文补录001.lean#L146) |
| [济宁市农村人居环境治理条例](原文/济宁市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [4](济宁市农村人居环境治理条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L69) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L130) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 直接负责事项](条文补录801.lean#L26) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 14 条 · 并列三项任务](条文补录1101.lean#L143) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 推进职责核对](条文补录2801.lean#L65) · [第 17 条 · 并列三项任务](条文补录1101.lean#L156) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 20 条 · 组织开展活动](条文补录1701.lean#L64) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 22 条 · 统筹推进职责核对](条文补录2801.lean#L78) · [第 23 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 24 条 · 主体许可行为](条文补录901.lean#L25) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [26](济宁市农村人居环境治理条例.lean#L24) · [第 27 条 · 义务](行为规范001.lean#L73) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 罚款区间](条文补录001.lean#L159) · [第 30 条 · 并列五项任务](条文补录1101.lean#L169) · [第 31 条 · 鼓励事项](条文补录1501.lean#L26) · [第 32 条 · 加强工作](条文补录1701.lean#L77) · [第 33 条 · 推进职责核对](条文补录2801.lean#L91) · [第 34 条 · 并列两项任务](条文补录1101.lean#L182) · [第 35 条 · 并列两项任务](条文补录1101.lean#L195) · [第 36 条 · 罚款区间](数值规则.lean#L30) · [第 37 条 · 罚款区间](条文补录001.lean#L173) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 39 条 · 规划方案核对](条文补录1401.lean#L13) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 41 条 · 办理程度核对](条文补录2501.lean#L26) · [第 42 条 · 分句条件义务](条文补录601.lean#L27) · [第 43 条 · 义务](行为规范001.lean#L77) · [第 44 条 · 义务](行为规范001.lean#L81) · [第 45 条 · 义务](行为规范001.lean#L85) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 47 条 · 罚款区间](条文补录001.lean#L187) · [第 48 条 · 责任转致核对](条文补录3301.lean#L26) · [第 49 条 · 何时开始施行](条文补录001.lean#L201) |
| [济宁市制定地方性法规条例](原文/济宁市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 规定要求核对](条文补录1401.lean#L26) · [第 4 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [8](济宁市制定地方性法规条例.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L104) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 20 条 · 过半数](条文补录101.lean#L60) · [第 21 条 · 决定审批主体](条文补录2201.lean#L12) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 28 条 · 派员职责核对](条文补录2801.lean#L117) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 30 条 · 条件义务](条文补录401.lean#L67) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 报告报送要求](条文补录2401.lean#L11) · [第 34 条 · 数量下限](条文补录101.lean#L73) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 36 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 38 条 · 过半数](条文补录101.lean#L84) · [第 39 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 40 条 · 可选办理方式](条文补录3101.lean#L68) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 43 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 45 条 · 决定审批主体](条文补录2201.lean#L25) · [第 46 条 · 过半数](条文补录101.lean#L99) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 48 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 50 条 · 办理程度核对](条文补录2501.lean#L39) · [第 51 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 52 条 · 并列行为核对](条文补录2301.lean#L26) · [第 53 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 54 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 56 条 · 期限余量](数值规则.lean#L44) · [第 57 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 59 条 · 登记备案要求](条文补录2401.lean#L24) · [第 60 条 · 主体许可行为](条文补录901.lean#L38) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [济宁市古树名木保护条例](原文/济宁市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L92) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L96) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 13 条 · 并列公开核对](条文补录2301.lean#L40) · [第 14 条 · 普遍禁止](条文补录701.lean#L14) · [第 15 条 · 制度运行与推行核对](条文补录14803.lean#L11) · [16](济宁市古树名木保护条例.lean#L12) · [第 17 条 · 禁止行为](条文补录001.lean#L214) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 列举情形之一](条文补录301.lean#L49) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 21 条 · 工作日数余量](条文补录001.lean#L231) · [第 22 条 · 工作日数余量](条文补录001.lean#L245) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 罚款区间](条文补录001.lean#L259) · [第 25 条 · 罚款区间](条文补录001.lean#L272) · [第 26 条 · 罚款区间](条文补录001.lean#L285) · [第 27 条 · 罚款区间](条文补录001.lean#L298) · [第 28 条 · 罚款区间](条文补录001.lean#L311) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 责任转致核对](条文补录3301.lean#L40) · [第 32 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 33 条 · 何时开始施行](条文补录001.lean#L327) |
| [济宁市城市绿化条例](原文/济宁市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 5 条 · 各级职责](条文补录701.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L103) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 8 条 · 及时办理](条文补录1201.lean#L65) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 比例下限](条文补录101.lean#L112) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 义务](行为规范001.lean#L107) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 17 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L111) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 23 条 · 日数余量](条文补录001.lean#L340) · [第 24 条 · 两项禁止](条文补录601.lean#L66) · [第 25 条 · 层级履行核对](条文补录4701.lean#L148) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 27 条 · 分项义务](条文补录301.lean#L69) · [第 28 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 29 条 · 义务](行为规范001.lean#L115) · [第 30 条 · 书面方式](条文补录1201.lean#L78) · [第 31 条 · 数量上限](条文补录101.lean#L126) · [第 32 条 · 数量下限](条文补录101.lean#L138) · [第 33 条 · 禁止行为](条文补录001.lean#L357) · [第 34 条 · 条件义务](条文补录401.lean#L106) · [第 35 条 · 及时办理](条文补录1201.lean#L91) · [第 36 条 · 工作日数余量](条文补录001.lean#L379) · [第 37 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 38 条 · 并列义务](条文补录401.lean#L119) · [39](济宁市城市绿化条例.lean#L11) · [第 40 条 · 日数余量](条文补录001.lean#L393) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L406) · [第 43 条 · 罚款区间](条文补录001.lean#L419) · [第 44 条 · 罚款区间](数值规则.lean#L59) · [第 45 条 · 倍数罚款](条文补录101.lean#L152) · [第 46 条 · 倍数罚款](条文补录101.lean#L168) · [第 47 条 · 罚款区间](条文补录001.lean#L432) · [48](济宁市城市绿化条例.lean#L35) · [第 49 条 · 法律法规转致](条文补录1001.lean#L52) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 51 条 · 何时开始施行](条文补录14201.lean#L31) |
| [济宁市大气污染防治条例](原文/济宁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 鼓励事项](条文补录1501.lean#L54) · [第 5 条 · 义务](行为规范001.lean#L161) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L165) · [第 9 条 · 依规办理核对](条文补录3801.lean#L12) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L169) · [第 12 条 · 义务](行为规范001.lean#L173) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 直接负责事项](条文补录801.lean#L86) · [第 15 条 · 义务](行为规范001.lean#L177) · [第 16 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 18 条 · 义务](行为规范001.lean#L181) · [第 19 条 · 义务](行为规范001.lean#L185) · [第 20 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [21](济宁市大气污染防治条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L189) · [第 23 条 · 并列主体禁令核对](条文补录5401.lean#L25) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 25 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 26 条 · 倍数罚款](条文补录101.lean#L234) · [第 27 条 · 罚款区间](条文补录001.lean#L676) · [第 28 条 · 罚款区间](条文补录001.lean#L691) · [第 29 条 · 罚款区间](数值规则.lean#L86) · [第 30 条 · 何时开始施行](条文补录14201.lean#L59) |
| [济宁市大运河岸线保护管理条例](原文/济宁市大运河岸线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117) | 36 | [1](济宁市大运河岸线保护管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L105) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 分项义务](条文补录301.lean#L122) · [第 6 条 · 义务](行为规范001.lean#L196) · [第 7 条 · 义务](行为规范001.lean#L200) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 9 条 · 义务](行为规范001.lean#L204) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [12](济宁市大运河岸线保护管理条例.lean#L33) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [18](济宁市大运河岸线保护管理条例.lean#L57) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 普遍禁止](条文补录701.lean#L79) · [第 21 条 · 统筹推进职责核对](条文补录2801.lean#L143) · [第 22 条 · 义务](行为规范001.lean#L208) · [第 23 条 · 规划方案核对](条文补录1401.lean#L52) · [第 24 条 · 推动职责核对](条文补录2801.lean#L156) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 26 条 · 征求职责核对](条文补录2801.lean#L169) · [第 27 条 · 直接负责事项](条文补录801.lean#L101) · [第 28 条 · 义务](行为规范001.lean#L212) · [第 29 条 · 义务](行为规范001.lean#L216) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L64) · [32](济宁市大运河岸线保护管理条例.lean#L70) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 34 条 · 责任转致核对](条文补录3301.lean#L54) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 36 条 · 何时开始施行](条文补录001.lean#L705) |
| [济宁市客运出租汽车管理若干规定](原文/济宁市客运出租汽车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480) | 10 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [2](济宁市客运出租汽车管理若干规定.lean#L11) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 4 条 · 并列行为核对](条文补录2301.lean#L82) · [第 5 条 · 分项义务](条文补录301.lean#L163) · [第 6 条 · 义务](行为规范001.lean#L230) · [第 7 条 · 任一情形](条文补录001.lean#L742) · [第 8 条 · 任一情形](条文补录001.lean#L764) · [第 9 条 · 罚款区间](数值规则.lean#L99) · [第 10 条 · 何时开始施行](条文补录14201.lean#L73) |
| [济宁市文明行为促进条例](原文/济宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [4](济宁市文明行为促进条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L237) · [第 8 条 · 义务](行为规范001.lean#L241) · [第 9 条 · 罚款区间](数值规则.lean#L113) · [10](济宁市文明行为促进条例.lean#L25) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 14 条 · 并列行为核对](条文补录2301.lean#L96) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L245) · [17](济宁市文明行为促进条例.lean#L46) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 19 条 · 义务](行为规范001.lean#L249) · [第 20 条 · 义务](行为规范001.lean#L253) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 22 条 · 义务与禁止](条文补录601.lean#L131) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 27 条 · 分句条件义务](条文补录601.lean#L144) · [第 28 条 · 鼓励事项](条文补录1501.lean#L68) · [第 29 条 · 明示途径核对](条文补录2701.lean#L51) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 33 条 · 鼓励事项](条文补录1501.lean#L96) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 35 条 · 办理依据核对](条文补录3801.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L257) · [第 37 条 · 义务](行为规范001.lean#L261) · [第 38 条 · 加强工作](条文补录1701.lean#L155) · [第 39 条 · 义务](行为规范001.lean#L265) · [第 40 条 · 义务](行为规范001.lean#L269) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 42 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 43 条 · 义务](行为规范001.lean#L273) · [第 44 条 · 加强工作](条文补录1701.lean#L168) · [第 45 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 46 条 · 义务](行为规范001.lean#L277) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 48 条 · 条件义务](条文补录401.lean#L184) · [49](济宁市文明行为促进条例.lean#L59) · [第 50 条 · 义务](行为规范001.lean#L281) · [第 51 条 · 责任转致核对](条文补录3301.lean#L68) · [第 52 条 · 何时开始施行](条文补录001.lean#L781) |
| [济宁市文物保护条例](原文/济宁市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L201) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [7](济宁市文物保护条例.lean#L11) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [9](济宁市文物保护条例.lean#L24) · [第 10 条 · 加强工作](条文补录1701.lean#L181) · [第 11 条 · 规定要求核对](条文补录1401.lean#L65) · [12](济宁市文物保护条例.lean#L37) · [13](济宁市文物保护条例.lean#L59) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 层级职责核对](条文补录4701.lean#L193) · [第 16 条 · 并列行为核对](条文补录2301.lean#L110) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 并列行为核对](条文补录2301.lean#L124) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 23 条 · 加强工作](条文补录1701.lean#L194) · [第 24 条 · 层级履行核对](条文补录4701.lean#L208) · [第 25 条 · 办理程度核对](条文补录2501.lean#L78) · [第 26 条 · 主体许可行为](条文补录901.lean#L64) · [第 27 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 28 条 · 层级履行核对](条文补录4701.lean#L223) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 33 条 · 何时开始施行](条文补录001.lean#L794) |
| [济宁市智慧城市促进条例](原文/济宁市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d) | 74 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 义务](行为规范001.lean#L288) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 属地管辖及办理职责核对](条文补录14804.lean#L11) · [第 7 条 · 列明范围的单向归入](条文补录19401.lean#L30) · [第 8 条 · 义务](行为规范001.lean#L292) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 12 条 · 并列公开核对](条文补录2301.lean#L138) · [第 13 条 · 义务](行为规范001.lean#L296) · [第 14 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 17 条 · 推进职责核对](条文补录2801.lean#L195) · [第 18 条 · 办理程度核对](条文补录2501.lean#L91) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 21 条 · 义务](行为规范001.lean#L300) · [第 22 条 · 义务](行为规范001.lean#L304) · [第 23 条 · 义务](行为规范001.lean#L308) · [第 24 条 · 义务](行为规范001.lean#L312) · [第 25 条 · 义务](行为规范001.lean#L316) · [第 26 条 · 义务](行为规范001.lean#L320) · [第 27 条 · 义务](行为规范001.lean#L324) · [第 28 条 · 义务](行为规范001.lean#L328) · [第 29 条 · 鼓励事项](条文补录1501.lean#L124) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L167) · [31](济宁市智慧城市促进条例.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L332) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 34 条 · 义务](行为规范001.lean#L336) · [第 35 条 · 义务](行为规范001.lean#L340) · [第 36 条 · 义务](行为规范001.lean#L344) · [第 37 条 · 义务](行为规范001.lean#L348) · [第 38 条 · 义务](行为规范001.lean#L352) · [第 39 条 · 义务](行为规范001.lean#L356) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 41 条 · 义务](行为规范001.lean#L360) · [第 42 条 · 鼓励事项](条文补录1501.lean#L138) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 44 条 · 义务](行为规范001.lean#L364) · [第 45 条 · 义务](行为规范001.lean#L368) · [第 46 条 · 义务](行为规范001.lean#L372) · [第 47 条 · 义务](行为规范001.lean#L376) · [第 48 条 · 义务](行为规范001.lean#L380) · [第 49 条 · 义务](行为规范001.lean#L384) · [第 50 条 · 并列两项任务](条文补录1101.lean#L260) · [第 51 条 · 机构身份与应办事项记录](条文补录14805.lean#L10) · [第 52 条 · 并列三项任务](条文补录1101.lean#L273) · [第 53 条 · 支持职责核对](条文补录2801.lean#L208) · [第 54 条 · 并列五项任务](条文补录1101.lean#L286) · [第 55 条 · 推动职责核对](条文补录2801.lean#L221) · [第 56 条 · 并列三项任务](条文补录1101.lean#L299) · [第 57 条 · 机构身份与应办事项记录](条文补录14805.lean#L28) · [第 58 条 · 义务](行为规范001.lean#L388) · [第 59 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 60 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 61 条 · 并列义务](条文补录401.lean#L197) · [第 62 条 · 并列三项任务](条文补录1101.lean#L312) · [第 63 条 · 义务](行为规范001.lean#L392) · [第 64 条 · 鼓励事项](条文补录1501.lean#L152) · [第 65 条 · 义务](行为规范001.lean#L396) · [第 66 条 · 义务](行为规范001.lean#L400) · [第 67 条 · 办理程度核对](条文补录2501.lean#L117) · [第 68 条 · 主体权利行使](条文补录901.lean#L77) · [第 69 条 · 罚款区间](数值规则.lean#L134) · [第 70 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 72 条 · 法律法规转致](条文补录1001.lean#L169) · [第 73 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 74 条 · 何时开始施行](条文补录14401.lean#L14) |
| [济宁市水环境保护条例](原文/济宁市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L218) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 义务](行为规范001.lean#L407) · [第 6 条 · 逐年办理](条文补录1201.lean#L117) · [第 7 条 · 义务](行为规范001.lean#L411) · [第 8 条 · 及时办理](条文补录1201.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L415) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [11](济宁市水环境保护条例.lean#L11) · [第 12 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 13 条 · 直接负责事项](条文补录801.lean#L146) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 16 条 · 明示办理主体与职责范围](条文补录27201.lean#L9) · [第 17 条 · 义务](行为规范001.lean#L419) · [第 18 条 · 明示办理主体与职责范围](条文补录27201.lean#L30) · [第 19 条 · 职责分工事项](条文补录801.lean#L161) · [第 20 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 22 条 · 条件义务](条文补录401.lean#L210) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 24 条 · 制定文件](条文补录1601.lean#L194) · [第 25 条 · 层级履行核对](条文补录4701.lean#L238) · [第 26 条 · 层级履行核对](条文补录4701.lean#L253) · [第 27 条 · 开展活动](条文补录1701.lean#L207) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 30 条 · 义务](行为规范001.lean#L423) · [第 31 条 · 明示途径核对](条文补录2701.lean#L64) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 34 条 · 并列义务](条文补录401.lean#L223) · [第 35 条 · 并列原则核对](条文补录1401.lean#L91) · [第 36 条 · 分句条件义务](条文补录601.lean#L157) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L130) · [第 39 条 · 层级履行核对](条文补录4701.lean#L268) · [第 40 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 41 条 · 层级履行核对](条文补录4701.lean#L283) · [第 42 条 · 及时办理](条文补录1201.lean#L143) · [第 43 条 · 普遍禁止](条文补录701.lean#L105) · [第 44 条 · 并列行为核对](条文补录2301.lean#L152) · [第 45 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 46 条 · 两项禁止](条文补录601.lean#L170) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 48 条 · 并列两项任务](条文补录1101.lean#L325) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 51 条 · 禁止](行为规范001.lean#L427) · [第 52 条 · 分句条件义务](条文补录601.lean#L183) · [第 53 条 · 条件义务](条文补录401.lean#L236) · [第 54 条 · 义务](行为规范001.lean#L431) · [第 55 条 · 并列两项任务](条文补录1101.lean#L338) · [第 56 条 · 并列三项任务](条文补录1101.lean#L351) · [第 57 条 · 层级履行核对](条文补录4701.lean#L298) · [第 58 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 59 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 60 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 61 条 · 条件禁止](条文补录401.lean#L249) · [62](济宁市水环境保护条例.lean#L44) · [第 63 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 64 条 · 条件义务](条文补录401.lean#L262) · [第 65 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 66 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 68 条 · 罚款区间](条文补录001.lean#L807) · [第 69 条 · 罚款区间](数值规则.lean#L147) · [第 70 条 · 罚款区间](条文补录001.lean#L820) · [第 71 条 · 何时开始施行](条文补录14201.lean#L90) |
| [济宁市消防条例](原文/济宁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [3](济宁市消防条例.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L234) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L41) · [6](济宁市消防条例.lean#L29) · [第 7 条 · 分项义务](条文补录301.lean#L256) · [第 8 条 · 分项义务](条文补录301.lean#L278) · [9](济宁市消防条例.lean#L42) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 11 条 · 决定审批主体](条文补录2201.lean#L51) · [第 12 条 · 义务](行为规范001.lean#L438) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [14](济宁市消防条例.lean#L55) · [第 15 条 · 分句条件义务](条文补录601.lean#L196) · [16](济宁市消防条例.lean#L68) · [17](济宁市消防条例.lean#L82) · [18](济宁市消防条例.lean#L102) · [19](济宁市消防条例.lean#L115) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 21 条 · 分项义务](条文补录301.lean#L301) · [22](济宁市消防条例.lean#L130) · [23](济宁市消防条例.lean#L153) · [24](济宁市消防条例.lean#L166) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 26 条 · 禁止行为](条文补录001.lean#L835) · [第 27 条 · 标准规范核对](条文补录1401.lean#L143) · [28](济宁市消防条例.lean#L180) · [29](济宁市消防条例.lean#L194) · [第 30 条 · 规定要求核对](条文补录1401.lean#L156) · [31](济宁市消防条例.lean#L212) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L209) · [33](济宁市消防条例.lean#L233) · [第 34 条 · 主体许可行为](条文补录901.lean#L103) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 36 条 · 并列义务](条文补录401.lean#L288) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [39](济宁市消防条例.lean#L250) · [40](济宁市消防条例.lean#L263) · [第 41 条 · 何时开始施行](条文补录001.lean#L852) |
| [济宁市湿地保护条例](原文/济宁市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2) | 31 | [1](济宁市湿地保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L324) · [3](济宁市湿地保护条例.lean#L33) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范001.lean#L445) · [第 8 条 · 鼓励事项](条文补录1501.lean#L180) · [第 9 条 · 义务](行为规范001.lean#L449) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 11 条 · 义务与禁止](条文补录601.lean#L222) · [12](济宁市湿地保护条例.lean#L46) · [第 13 条 · 限定方式与履行义务](条文补录13801.lean#L45) · [第 14 条 · 公告发布主体](条文补录2201.lean#L64) · [第 15 条 · 层级履行核对](条文补录4701.lean#L328) · [第 16 条 · 条件义务](条文补录401.lean#L314) · [第 17 条 · 数量上限](条文补录101.lean#L248) · [18](济宁市湿地保护条例.lean#L59) · [第 19 条 · 层级履行核对](条文补录4701.lean#L343) · [20](济宁市湿地保护条例.lean#L81) · [21](济宁市湿地保护条例.lean#L95) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 24 条 · 条件义务](条文补录401.lean#L327) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 26 条 · 期限余量](数值规则.lean#L160) · [第 27 条 · 分项义务](条文补录301.lean#L340) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 29 条 · 条件许可行为](条文补录901.lean#L116) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 31 条 · 何时开始施行](条文补录001.lean#L865) |
| [济宁市烟花爆竹燃放管理条例](原文/济宁市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 并列义务](条文补录401.lean#L340) · [6](济宁市烟花爆竹燃放管理条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L353) · [第 8 条 · 主体权利行使](条文补录901.lean#L129) · [9](济宁市烟花爆竹燃放管理条例.lean#L26) · [10](济宁市烟花爆竹燃放管理条例.lean#L43) · [第 11 条 · 备案报送与收件事实](条文补录14808.lean#L13) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L234) · [13](济宁市烟花爆竹燃放管理条例.lean#L68) · [第 14 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 15 条 · 罚款区间](数值规则.lean#L173) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [17](济宁市烟花爆竹燃放管理条例.lean#L81) · [第 18 条 · 罚款区间](条文补录001.lean#L878) · [19](济宁市烟花爆竹燃放管理条例.lean#L96) · [第 20 条 · 何时开始施行](条文补录14401.lean#L28) |
| [济宁市物业管理条例](原文/济宁市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L377) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L456) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 8 条 · 日数余量](条文补录001.lean#L891) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 分句条件义务](条文补录601.lean#L235) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 日数余量](条文补录001.lean#L908) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [15](济宁市物业管理条例.lean#L11) · [第 16 条 · 阶段义务](条文补录501.lean#L93) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 18 条 · 日数余量](条文补录001.lean#L922) · [第 19 条 · 期限余量](数值规则.lean#L187) · [第 20 条 · 列举情形之一](条文补录301.lean#L393) · [第 21 条 · 并列义务](条文补录401.lean#L366) · [22](济宁市物业管理条例.lean#L34) · [第 23 条 · 义务](行为规范001.lean#L460) · [第 24 条 · 日数余量](条文补录001.lean#L936) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 26 条 · 日数余量](条文补录001.lean#L952) · [第 27 条 · 日数余量](条文补录001.lean#L967) · [第 28 条 · 禁止行为](条文补录001.lean#L982) · [第 29 条 · 任一情形](条文补录001.lean#L1005) · [第 30 条 · 条件义务](条文补录401.lean#L379) · [第 31 条 · 日数余量](条文补录001.lean#L1022) · [第 32 条 · 规定要求核对](条文补录1401.lean#L182) · [第 33 条 · 任一情形](条文补录001.lean#L1036) · [第 34 条 · 数量下限](条文补录101.lean#L260) · [第 35 条 · 日数余量](条文补录001.lean#L1054) · [第 36 条 · 日数余量](条文补录001.lean#L1069) · [第 37 条 · 工作措施与目标分列核对](条文补录14807.lean#L12) · [第 38 条 · 条件义务](条文补录401.lean#L392) · [第 39 条 · 分项义务](条文补录301.lean#L413) · [第 40 条 · 禁止行为](条文补录001.lean#L1085) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 42 条 · 阶段义务](条文补录501.lean#L106) · [第 43 条 · 并列公开核对](条文补录2301.lean#L166) · [第 44 条 · 阶段义务](条文补录501.lean#L119) · [第 45 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 46 条 · 会同办理](条文补录1201.lean#L169) · [第 47 条 · 数量上限](条文补录101.lean#L275) · [第 48 条 · 鼓励事项](条文补录1501.lean#L194) · [第 49 条 · 分项禁止](条文补录301.lean#L436) · [第 50 条 · 条件义务](条文补录401.lean#L405) · [第 51 条 · 条件义务](条文补录401.lean#L418) · [第 52 条 · 触发事实下的禁令记录](条文补录12301.lean#L13) · [第 53 条 · 条件义务](条文补录401.lean#L431) · [第 54 条 · 条件义务](条文补录401.lean#L444) · [第 55 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 57 条 · 条件义务](条文补录401.lean#L457) · [第 58 条 · 及时办理](条文补录1201.lean#L182) · [第 59 条 · 并列时效核对](条文补录2301.lean#L180) · [第 60 条 · 分项义务](条文补录301.lean#L468) · [第 61 条 · 分项义务](条文补录301.lean#L492) · [第 62 条 · 分项义务](条文补录301.lean#L514) · [第 63 条 · 分项义务](条文补录301.lean#L545) · [第 64 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 65 条 · 罚款区间](条文补录001.lean#L1110) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 67 条 · 何时开始施行](条文补录001.lean#L1123) |
| [济宁市电梯安全条例](原文/济宁市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 并列两项任务](条文补录1101.lean#L364) · [第 6 条 · 数量下限](条文补录101.lean#L288) · [第 7 条 · 规定要求核对](条文补录1401.lean#L195) · [第 8 条 · 义务](行为规范001.lean#L467) · [第 9 条 · 清单义务适用](条文补录2001.lean#L55) · [第 10 条 · 日数余量](条文补录001.lean#L1136) · [第 11 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 12 条 · 日数余量](条文补录001.lean#L1151) · [第 13 条 · 日数余量](条文补录001.lean#L1164) · [第 14 条 · 分项禁止](条文补录301.lean#L566) · [第 15 条 · 直接禁止行为](条文补录14809.lean#L13) · [第 16 条 · 分项义务](条文补录301.lean#L593) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 19 条 · 工作日数余量](条文补录001.lean#L1189) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 23 条 · 义务](行为规范001.lean#L471) · [第 24 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 25 条 · 义务](行为规范001.lean#L475) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 27 条 · 义务](行为规范001.lean#L479) · [第 28 条 · 并列义务](条文补录401.lean#L470) · [29](济宁市电梯安全条例.lean#L11) · [第 30 条 · 立即办理](条文补录1201.lean#L195) · [第 31 条 · 立即办理](条文补录1201.lean#L208) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L164) · [第 33 条 · 罚款区间](条文补录001.lean#L1202) · [第 34 条 · 罚款区间](条文补录001.lean#L1215) · [第 35 条 · 罚款区间](条文补录001.lean#L1228) · [第 36 条 · 罚款区间](数值规则.lean#L201) · [第 37 条 · 罚款区间](条文补录001.lean#L1241) · [第 38 条 · 何时开始施行](条文补录001.lean#L1257) |
| [济宁市鱼台大米保护管理条例](原文/济宁市鱼台大米保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L631) · [第 3 条 · 义务](行为规范001.lean#L513) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 5 条 · 义务](行为规范001.lean#L517) · [第 6 条 · 义务](行为规范001.lean#L521) · [7](济宁市鱼台大米保护管理条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L169) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 11 条 · 并列义务](条文补录401.lean#L483) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 15 条 · 有外部责任规定时转引](条文补录10501.lean#L183) · [第 16 条 · 何时开始施行](条文补录001.lean#L1283) |
| [济宁市城镇容貌和环境卫生管理条例](原文/济宁市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 组织活动](条文补录1701.lean#L103) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 10 条 · 层级履行核对](条文补录4701.lean#L163) · [第 11 条 · 义务与禁止](条文补录601.lean#L79) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 13 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 14 条 · 办理管理主体](条文补录2201.lean#L38) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 并列义务](条文补录401.lean#L132) · [第 18 条 · 义务](行为规范001.lean#L122) · [第 19 条 · 义务](行为规范001.lean#L126) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 21 条 · 义务](行为规范001.lean#L130) · [第 22 条 · 条件义务](条文补录401.lean#L145) · [第 23 条 · 罚款区间](条文补录001.lean#L445) · [第 24 条 · 罚款上限](条文补录101.lean#L183) · [第 25 条 · 罚款区间](条文补录001.lean#L461) · [第 26 条 · 普遍禁止](条文补录701.lean#L53) · [第 27 条 · 罚款区间](条文补录001.lean#L476) · [第 28 条 · 罚款上限](条文补录101.lean#L195) · [第 29 条 · 罚款区间](条文补录001.lean#L490) · [第 30 条 · 罚款区间](条文补录001.lean#L504) · [第 31 条 · 罚款区间](条文补录001.lean#L518) · [第 32 条 · 罚款区间](条文补录001.lean#L533) · [第 33 条 · 条件许可行为](条文补录901.lean#L51) · [第 34 条 · 禁止](行为规范001.lean#L134) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L547) · [第 37 条 · 罚款区间](条文补录001.lean#L562) · [第 38 条 · 罚款区间](条文补录001.lean#L576) · [第 39 条 · 阶段义务](条文补录501.lean#L67) · [第 40 条 · 罚款区间](条文补录001.lean#L590) · [第 41 条 · 罚款区间](条文补录001.lean#L605) · [第 42 条 · 并列行为核对](条文补录2301.lean#L54) · [第 43 条 · 罚款上限](条文补录101.lean#L207) · [第 44 条 · 罚款区间](条文补录001.lean#L619) · [第 45 条 · 罚款上限](条文补录101.lean#L220) · [第 46 条 · 罚款区间](条文补录001.lean#L633) · [第 47 条 · 罚款区间](数值规则.lean#L72) · [第 48 条 · 标准规范核对](条文补录1401.lean#L39) · [第 49 条 · 禁止](行为规范001.lean#L138) · [第 50 条 · 并列义务](条文补录401.lean#L158) · [第 51 条 · 罚款区间](条文补录001.lean#L647) · [第 52 条 · 适用语境与履行义务](条文补录14810.lean#L11) · [第 53 条 · 义务](行为规范001.lean#L142) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 55 条 · 禁止](行为规范001.lean#L146) · [第 56 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 57 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 58 条 · 日数余量](条文补录001.lean#L662) · [第 59 条 · 义务](行为规范001.lean#L150) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 63 条 · 层级履行核对](条文补录4701.lean#L178) · [第 64 条 · 清单许可适用](条文补录2001.lean#L27) · [第 65 条 · 义务](行为规范001.lean#L154) · [第 66 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 67 条 · 法律法规转致](条文补录1001.lean#L104) · [第 68 条 · 何时开始施行](条文补录14201.lean#L45) |
| [济宁市大运河文化遗产保护条例](原文/济宁市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 指导职责核对](条文补录2801.lean#L182) · [第 12 条 · 并列三项任务](条文补录1101.lean#L208) · [第 13 条 · 加强工作](条文补录1701.lean#L116) · [第 14 条 · 并列四项任务](条文补录1101.lean#L221) · [第 15 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 禁止行为](条文补录001.lean#L718) · [第 18 条 · 并列两项任务](条文补录1101.lean#L234) · [第 19 条 · 并列五项任务](条文补录1101.lean#L247) · [第 20 条 · 组织开展活动](条文补录1701.lean#L129) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 义务](行为规范001.lean#L223) · [第 24 条 · 加强工作](条文补录1701.lean#L142) · [第 25 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L117) · [28](施行日期.lean#L1) |
| [济宁市泗河保护管理条例](原文/济宁市泗河保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 8 条 · 直接负责事项](条文补录801.lean#L176) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 条件义务](条文补录401.lean#L275) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 15 条 · 组织活动](条文补录1701.lean#L220) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 17 条 · 标准规范核对](条文补录1401.lean#L104) · [第 18 条 · 禁止](行为规范001.lean#L12) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L16) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 24 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 25 条 · 规定要求核对](条文补录1401.lean#L117) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 27 条 · 规划方案核对](条文补录1401.lean#L130) · [第 28 条 · 办理依据核对](条文补录3801.lean#L40) · [第 29 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 32 条 · 层级职责核对](条文补录4701.lean#L313) · [第 33 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 34 条 · 条件许可行为](条文补录901.lean#L90) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 36 条 · 明示途径核对](条文补录2701.lean#L77) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 41 条 · 何时开始施行](条文补录14201.lean#L104) |
| [济宁市节约用水条例](原文/济宁市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L615) · [第 3 条 · 并列两项任务](条文补录1101.lean#L377) · [第 4 条 · 层级履行核对](条文补录4701.lean#L358) · [第 5 条 · 并列三项任务](条文补录1101.lean#L390) · [第 6 条 · 并列两项任务](条文补录1101.lean#L403) · [第 7 条 · 直接负责事项](条文补录801.lean#L251) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L273) · [第 9 条 · 并列三项任务](条文补录1101.lean#L416) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L286) · [第 11 条 · 层级履行核对](条文补录4701.lean#L373) · [第 12 条 · 明示途径核对](条文补录2701.lean#L103) · [第 13 条 · 并列三项任务](条文补录1101.lean#L429) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 义务](行为规范001.lean#L486) · [第 16 条 · 推进职责核对](条文补录2801.lean#L299) · [第 17 条 · 义务](行为规范001.lean#L490) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L494) · [第 20 条 · 义务](行为规范001.lean#L498) · [第 21 条 · 义务](行为规范001.lean#L502) · [第 22 条 · 义务](行为规范001.lean#L506) · [第 23 条 · 周期办理](条文补录1201.lean#L221) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 25 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 26 条 · 层级履行核对](条文补录4701.lean#L388) · [第 27 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 28 条 · 何时开始施行](条文补录001.lean#L1270) |
