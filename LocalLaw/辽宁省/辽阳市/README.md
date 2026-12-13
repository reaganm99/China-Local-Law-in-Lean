# 辽阳市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 489 / 489 个可计条号，其中 477 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [辽阳市不可移动文物保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d)

索引公布日 2019-05-15，施行日 2019-05-15。

> 第二十八条　不可移动文物的利用应当确保文物安全，与人民群众的生产生活相协调，防止不当利用、过度开发。

[第 28 条 · 不可移动文物利用要求 · 查看 Lean 形式化](辽阳市不可移动文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动文物利用要求。利用不可移动文物应兼顾文物安全和生产生活协调，并防止不当利用和过度开发。 -/
def acceptableRelicUse (safe compatible improper overdeveloped : Bool) : Bool :=
  safe && compatible && !improper && !overdeveloped

theorem properUseRequiresBothSafeguards (improper overdeveloped : Bool) :
    acceptableRelicUse true true improper overdeveloped = true ↔
      improper = false ∧ overdeveloped = false := by
  simp [acceptableRelicUse]

example : acceptableRelicUse true true false false = true := by decide
example : acceptableRelicUse true true false true = false := by decide
```

</details>

### [辽阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c)

索引公布日 2025-10-22，施行日 2026-01-01。

> 第十四条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分修改和补充，但不得同该法规的基本原则相抵触。

[第 14 条 · 闭会期间常委会的修改补充权限 · 查看 Lean 形式化](辽阳市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间常委会的修改补充权限。闭会期间可对市人大制定的地方性法规作部分修改和补充，且不得抵触基本原则 -/
def partialAmendmentAuthorized
    (assemblyInRecess enactedByAssembly isPartial conflictsWithBasicPrinciples : Bool) :
    Bool :=
  assemblyInRecess && enactedByAssembly && isPartial && !conflictsWithBasicPrinciples

theorem conflictBarsPartialAmendment (inRecess byAssembly partialOnly : Bool) :
    partialAmendmentAuthorized inRecess byAssembly partialOnly true = false := by
  cases inRecess <;> cases byAssembly <;> cases partialOnly <;> decide

example : partialAmendmentAuthorized true true true false = true := by decide
example : partialAmendmentAuthorized false true true false = false := by decide
```

</details>

> 第十八条　常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的十五日前将法规草案及有关资料发给代表，并可以适时组织代表研读讨论，征求代表的意见。

[第 18 条 · 常委会决定提请市人大会议审议时的一般分发规则 · 查看 Lean 形式化](辽阳市人民代表大会及其常务委员会立法条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会决定提请市人大会议审议时的一般分发规则。以会议举行日为基准，一般至少提前十五日向代表发给草案及有关资料 -/
def ordinaryDraftDistributionMet
    (daysBeforeMeeting : Nat) (draftSent relatedMaterialsSent : Bool) : Bool :=
  decide (15 ≤ daysBeforeMeeting) && draftSent && relatedMaterialsSent

theorem fifteenDaysWithBothMaterials :
    ordinaryDraftDistributionMet 15 true true = true := by decide

example : ordinaryDraftDistributionMet 16 true true = true := by decide
example : ordinaryDraftDistributionMet 14 true true = false := by decide
example : ordinaryDraftDistributionMet 15 true false = false := by decide
```

</details>

> 第七十条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 70 条 · 重新提出与市人大审议机关要求 · 查看 Lean 形式化](辽阳市人民代表大会及其常务委员会立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新提出与市人大审议机关要求。全体会议表决未通过且提案人认为必须制定时，可以依照法定程序重新提出。市人大未通过的，应提请市人大审议决定 -/
inductive RejectedBy where
  | assembly | standingCommittee
  deriving DecidableEq

def rejectedBillMayBeResubmitted (failedPlenaryVote proponentSeesNecessity
    statutoryProcedureFollowed : Bool) : Bool :=
  failedPlenaryVote && proponentSeesNecessity && statutoryProcedureFollowed

def assemblyReviewRequiredOnResubmission (resubmitted : Bool)
    (rejectedBy : RejectedBy) : Bool :=
  resubmitted && decide (rejectedBy = .assembly)

theorem assemblyRejectionRequiresAssemblyReview (lawfullyResubmitted : Bool) :
    assemblyReviewRequiredOnResubmission lawfullyResubmitted .assembly =
      lawfullyResubmitted := by
  cases lawfullyResubmitted <;> decide

example : assemblyReviewRequiredOnResubmission true .assembly = true := by decide
example : assemblyReviewRequiredOnResubmission false .assembly = false := by decide
example : assemblyReviewRequiredOnResubmission true .standingCommittee = false := by decide
example : rejectedBillMayBeResubmitted true true false = false := by decide
```

</details>

### [辽阳市优化营商环境条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185)

索引公布日 2018-02-01，施行日 2018-02-01。

> 第九条　各类市场主体有权获取与其生产经营和生活相关的政府信息，政府有关部门应当依法提供，除法律另有规定外，不得收取任何费用。

[第 9 条 · 相关政府信息提供的收费例外 · 查看 Lean 形式化](辽阳市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关政府信息提供的收费例外。有关部门依法向市场主体提供相关政府信息，除法律另有规定外不得收费 -/
def businessInformationFeeProhibited
    (marketParticipant relevantInformation legallyDisclosable lawProvidesOtherwise : Bool) :
    Bool :=
  marketParticipant && relevantInformation && legallyDisclosable && !lawProvidesOtherwise

theorem coveredDisclosureWithoutExceptionIsFree (lawProvidesOtherwise : Bool) :
    businessInformationFeeProhibited true true true lawProvidesOtherwise =
      !lawProvidesOtherwise := by
  cases lawProvidesOtherwise <;> decide

example : businessInformationFeeProhibited true true true false = true := by decide
example : businessInformationFeeProhibited true true true true = false := by decide
```

</details>

> 第二十三条　各级政府机关和有关部门、单位的工作人员违反本条例规定，受到通报批评、停职检查、调离工作岗位责任追究的，取消当年评先评优资格;受到引咎辞职、责令辞职、免职责任追究的，年度考核评为不称职，一年内不得重新担任与其原任职务相当的领导职务。

[第 23 条 · 工作人员两类责任追究后果 · 查看 Lean 形式化](辽阳市优化营商环境条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员两类责任追究后果。通报批评、停职检查和调离岗位对应取消当年评先评优资格，引咎辞职、责令辞职和免职对应年度考核不称职及一年内限制重新任同等领导职务 -/
inductive StaffAccountability where
  | publicCriticism | suspensionForReview | reassignment
  | voluntaryResignation | orderedResignation | removal | other

inductive StaffConsequence where
  | losesAnnualRecognitionEligibility | unsatisfactoryAnnualAssessment
  | equivalentLeadershipBarForOneYear
  deriving DecidableEq

def staffConsequences (measure : StaffAccountability) : List StaffConsequence :=
  match measure with
  | .publicCriticism | .suspensionForReview | .reassignment =>
    [.losesAnnualRecognitionEligibility]
  | .voluntaryResignation | .orderedResignation | .removal =>
    [.unsatisfactoryAnnualAssessment, .equivalentLeadershipBarForOneYear]
  | .other => []

theorem orderedResignationAppliesBothConsequences :
    .unsatisfactoryAnnualAssessment ∈ staffConsequences .orderedResignation ∧
      .equivalentLeadershipBarForOneYear ∈ staffConsequences .orderedResignation := by
  decide

example : staffConsequences .publicCriticism = [.losesAnnualRecognitionEligibility] := by decide
example : .equivalentLeadershipBarForOneYear ∉ staffConsequences .reassignment := by decide
```

</details>

### [辽阳市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e)

索引公布日 2021-12-06，施行日 2021-12-06。

> 第二十条　在历史文化名城、历史文化名镇、历史文化名村保护范围内，禁止以下活动：
> （一）开山、开矿、采石等破坏传统格局和历史风貌的活动；
> （二）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
> （三）占用保护规划确定保留的道路、河湖水系、园林绿地等。

[第 20 条 · 第三项占用保护规划确定保留的用地 · 查看 Lean 形式化](辽阳市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项占用保护规划确定保留的用地。在历史文化名城、名镇或名村保护范围内，禁止占用保护规划确定保留的道路、河湖水系、园林绿地等。 -/
def prohibitedReservedSiteOccupation (withinProtectedArea reservedByPlan occupied : Bool) :
    Bool :=
  withinProtectedArea && reservedByPlan && occupied

theorem reservedSiteOccupationProhibited (withinProtectedArea reservedByPlan : Bool) :
    prohibitedReservedSiteOccupation withinProtectedArea reservedByPlan true = true ↔
      withinProtectedArea = true ∧ reservedByPlan = true := by
  simp [prohibitedReservedSiteOccupation]

example : prohibitedReservedSiteOccupation true true true = true := by decide
example : prohibitedReservedSiteOccupation true false true = false := by decide
example : prohibitedReservedSiteOccupation false true true = false := by decide
```

</details>

### [辽阳市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c)

索引公布日 2016-11-22，施行日 2016-11-22。

> 第二十六条　属于下列范围的建(构)筑物，可以免于申请办理建设工程规划许可证，但应当根据市容环卫标准和相关部门的要求进行建设：
> (1) 不增加建筑面积、建筑总高度、建筑层数，不涉及修改外立面、建筑主体、承重结构和变更使用性质的建筑工程，但拆除重建的除外；
> (2) 农用棚架、施工工棚、施工围墙；
> (3) 施工用房及其他不涉及土建施工的临时性用房；
> (4) 下列建筑物外部附属构筑物、构件：
> 1、为安装安全防护设施、竖向管道、幕墙清洁吊塔、空调等而建造的构筑物、支架；
> 2、用于安装、衔接市政管网设施的地下构筑物以及化粪池、污水处理池等附属设施；
> 3、用于安装灯光、旗杆、音像等设施的基座、建筑构件等；
> 4、用于安装无线电发射设施(塔、铁架、斜拉杆等)而建造的构筑物；
> 5、不增加建筑面积、不影响城市景观和他人物权的用于绿化种植、生长需要的构筑物；
> 6、体育跑道、无基础看台。\
> 市城乡规划主管部门应当定期根据建设领域的发展，对以上规定的免予申请办理建设工程规划许可证的范围进行调整，报经市人民政府批准后向社会公布。

[第 26 条 · 建设工程规划许可证免办理范围及定期调整程序；节选建模，略去第四项第一目中的安全防护设施 · 查看 Lean 形式化](辽阳市城乡规划条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程规划许可证免办理范围及定期调整程序；节选建模，略去第四项第一目中的安全防护设施。免申请的建设仍须符合市容环卫标准和相关部门要求；调整须根据建设领域发展定期进行，经市政府批准后公布。 -/
structure UnchangedWorks where
  areaIncreases : Bool
  heightIncreases : Bool
  storiesIncrease : Bool
  facadeChanges : Bool
  mainBodyChanges : Bool
  loadBearingChanges : Bool
  useChanges : Bool
  demolitionAndRebuilding : Bool

def unchangedWorksQualify (work : UnchangedWorks) : Bool :=
  !(work.areaIncreases || work.heightIncreases || work.storiesIncrease ||
    work.facadeChanges || work.mainBodyChanges || work.loadBearingChanges ||
    work.useChanges || work.demolitionAndRebuilding)

inductive Adjunct where
  | verticalPipeMount | curtainWallCleaningMount | airConditionerMount
  | undergroundMunicipalNetworkStructure | septicTank | wastewaterTreatmentTank
  | lightingBase | flagpoleBase | audiovisualMount | radioTransmitterMount
  | planting (areaIncreases landscapeAffected propertyRightsAffected : Bool)
  | sportsTrack | bleachers (hasFoundation : Bool)

def adjunctQualifies : Adjunct → Bool
  | .planting area landscape rights => !(area || landscape || rights)
  | .bleachers hasFoundation => !hasFoundation
  | _ => true

inductive Works where
  | changesToBuilding (work : UnchangedWorks)
  | agriculturalFrame | constructionShed | constructionFence | constructionPremises
  | otherTemporaryPremises (requiresCivilWorks : Bool)
  | externalAdjunct (adjunct : Adjunct)
  | other

def qualifiesForApplicationExemption : Works → Bool
  | .changesToBuilding work => unchangedWorksQualify work
  | .otherTemporaryPremises requiresCivilWorks => !requiresCivilWorks
  | .externalAdjunct adjunct => adjunctQualifies adjunct
  | .other => false
  | _ => true

def exemptConstructionMeetsRequirements (work : Works)
    (sanitationStandards departmentRequirements : Bool) : Bool :=
  qualifiesForApplicationExemption work && sanitationStandards && departmentRequirements

def adjustmentFollowsProcedure
    (periodic reflectsDevelopment approvedBeforePublication published : Bool) : Bool :=
  periodic && reflectsDevelopment && approvedBeforePublication && published

theorem rebuildingExcludedFromUnchangedWorks (work : UnchangedWorks) :
    qualifiesForApplicationExemption
      (.changesToBuilding { work with demolitionAndRebuilding := true }) = false := by
  simp [qualifiesForApplicationExemption, unchangedWorksQualify]

example : exemptConstructionMeetsRequirements
    (.externalAdjunct (.planting false false false)) true true = true := by decide
example : qualifiesForApplicationExemption
    (.externalAdjunct (.planting false false true)) = false := by decide
example : exemptConstructionMeetsRequirements .constructionFence true false = false := by decide
example : adjustmentFollowsProcedure true true false true = false := by decide
```

</details>

> 第二十七条　下列市政工程可以免于单独申请办理建设工程规划许可证，但应当根据相关部门的要求进行建设：
> (1) 经城乡规划主管部门审定的修建性详细规划方案或者建设工程设计方案总平面图的公园内部道路、园林小道、小桥(涵)、游园等；
> (2) 道路和桥梁的整饰工程或者小区内道路；
> (3) 城市交通管理设备、交通护栏等道路交通设施安装、维修、加固以及交通标志标线设置、翻新更换等不涉及道路规划红线修改变更的市政工程；
> (4) 路灯、路标、路牌、路树、公交车站(亭)、自助式公用电话亭、垃圾回收箱、路边小品等道路元素。

[第 27 条 · 市政工程单独申请建设工程规划许可证豁免 · 查看 Lean 形式化](辽阳市城乡规划条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政工程单独申请建设工程规划许可证豁免。区分经审定的图件所列设施、道路整饰及小区内道路、无红线修改的道路交通类市政工程，以及道路元素；建设仍依部门要求。 -/
inductive MunicipalWork where
  | siteFeature (listedInReviewedDetailedPlan listedInReviewedDesignSitePlan : Bool)
  | roadOrBridgeRefurbishment
  | roadWithinResidentialCompound
  | roadTrafficFacilityWork (changesPlanningRedLine : Bool)
  | roadElement
  | other

def exemptSeparateApplication : MunicipalWork → Bool
  | .siteFeature detailed design => detailed || design
  | .roadTrafficFacilityWork changesRedLine => !changesRedLine
  | .other => false
  | _ => true

def meetsExemptConstructionRequirements (work : MunicipalWork)
    (meetsDepartmentRequirements : Bool) : Bool :=
  exemptSeparateApplication work && meetsDepartmentRequirements

theorem exemptionDoesNotWaiveDepartmentRequirements (work : MunicipalWork) :
    meetsExemptConstructionRequirements work false = false := by
  simp [meetsExemptConstructionRequirements]

example : exemptSeparateApplication (.siteFeature false true) = true := by decide
example : exemptSeparateApplication (.siteFeature false false) = false := by decide
example : exemptSeparateApplication (.roadTrafficFacilityWork true) = false := by decide
example : meetsExemptConstructionRequirements .roadElement true = true := by decide
```

</details>

> 第四十二条　有下列情形之一的，建设单位（个人）应当在限定时限内自行拆除临时建设工程并清理现场：
> (1) 临时建设工程使用期限届满；
> (2) 建设临时工程的事由消失；
> (3) 因城乡规划管理、建设或者公共利益需要，城乡规划主管部门作出提前拆除的决定。

[第 42 条 · 临时建设工程自行拆除和清理 · 查看 Lean 形式化](辽阳市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时建设工程自行拆除和清理。使用期届满、建设事由消失或主管部门因法定需要决定提前拆除，任一情形触发义务 -/
def temporaryRemovalAndCleanupRequired
    (expired reasonEnded statutoryNeed authorityOrderedEarlyRemoval : Bool) : Bool :=
  expired || reasonEnded || (statutoryNeed && authorityOrderedEarlyRemoval)

theorem earlyRemovalDecisionTriggersDuty
    (expired reasonEnded : Bool) :
    temporaryRemovalAndCleanupRequired expired reasonEnded true true = true := by
  cases expired <;> cases reasonEnded <;> decide

example : temporaryRemovalAndCleanupRequired false false true true = true := by decide
example : temporaryRemovalAndCleanupRequired false false true false = false := by decide
```

</details>

> 第四十九条　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业以及农村村民住宅建设的，建设单位（个人）应当按照《辽宁省实施\<中华人民共和国城乡规划法\>办法》的相关规定，申请办理乡村建设规划许可证。

[第 49 条 · 乡村建设规划许可申请 · 查看 Lean 形式化](辽阳市城乡规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村建设规划许可申请。在乡、村庄规划区内进行列举的建设须按照相关规定申请乡村建设规划许可证 -/
inductive RuralProject where
  | townshipEnterprise | publicFacility | publicWelfare | villagerDwelling | other

def ruralPlanningPermitRequired (inTownshipOrVillagePlanningArea : Bool)
    (project : RuralProject) : Bool :=
  inTownshipOrVillagePlanningArea && match project with
  | .townshipEnterprise | .publicFacility | .publicWelfare | .villagerDwelling => true
  | .other => false

theorem ruralDwellingDependsOnPlanningArea (inArea : Bool) :
    ruralPlanningPermitRequired inArea .villagerDwelling = inArea := by
  cases inArea <;> decide

example : ruralPlanningPermitRequired true .publicWelfare = true := by decide
example : ruralPlanningPermitRequired false .townshipEnterprise = false := by decide
```

</details>

> 第六十一条　违反本条例规定，应当给予处罚的其他行为，依照《中华人民共和国城乡规划法》、《辽宁省实施\<中华人民共和国城乡规划法\>办法》等相关法律、法规、规章的规定处罚。

[第 61 条 · 应予处罚的其他违法行为之处罚依据 · 查看 Lean 形式化](辽阳市城乡规划条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应予处罚的其他违法行为之处罚依据。同时属于违反本条例的其他行为且应予处罚时，转引城乡规划法、辽宁省实施办法等相关法律法规规章。 -/
inductive PunishmentBasis where
  | applicablePlanningLawsRegulationsAndRules
  deriving DecidableEq

def punishmentBasis (violatesOrdinance otherConduct punishable : Bool) :
    Option PunishmentBasis :=
  if violatesOrdinance && otherConduct && punishable then
    some .applicablePlanningLawsRegulationsAndRules
  else
    none

theorem noReferralWithoutPunishability (violatesOrdinance otherConduct : Bool) :
    punishmentBasis violatesOrdinance otherConduct false = none := by
  simp [punishmentBasis]

example : punishmentBasis true true true =
    some .applicablePlanningLawsRegulationsAndRules := by decide
example : punishmentBasis true false true = none := by decide
example : punishmentBasis false true true = none := by decide
```

</details>

### [辽阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214)

索引公布日 2018-02-01，施行日 2018-02-01。

> 第二十八条　居住区内的公共设施应当规范设置，保持整洁完好。不得在墙面、楼道、邮箱、报栏、电线杆、变电箱等设施上乱张贴、涂写、刻画。
> 违反前款规定的，责令限期改正、采取补救措施，处一百元以上一千元以下罚款。
> 3.  环境卫生管理

[第 28 条 · 居住区内设施上的乱张贴、涂写、刻画 · 查看 Lean 形式化](辽阳市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住区内设施上的乱张贴、涂写、刻画。在居住区内设施上实施所列行为的，责令限期改正、采取补救措施，并处一百元以上一千元以下罚款。 -/
def fineForResidentialFacilityMarking
    (inResidentialArea onFacility listedConduct : Bool) (amount : Nat) : Prop :=
  inResidentialArea = true ∧ onFacility = true ∧ listedConduct = true ∧
    100 ≤ amount ∧ amount ≤ 1000

theorem fineRangeForResidentialFacilityMarking
    (inResidentialArea onFacility listedConduct : Bool) (amount : Nat)
    (residential : inResidentialArea = true) (facility : onFacility = true)
    (conduct : listedConduct = true) :
    fineForResidentialFacilityMarking inResidentialArea onFacility listedConduct amount ↔
      100 ≤ amount ∧ amount ≤ 1000 := by
  simp [fineForResidentialFacilityMarking, residential, facility, conduct]

example : fineForResidentialFacilityMarking true true true 1000 := by
  unfold fineForResidentialFacilityMarking
  decide

example : ¬ fineForResidentialFacilityMarking true true true 1001 := by
  unfold fineForResidentialFacilityMarking
  decide

example : ¬ fineForResidentialFacilityMarking false true true 100 := by
  unfold fineForResidentialFacilityMarking
  decide
```

</details>

### [辽阳市学前教育条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5)

国家库镜像公布日 2019-05-15，施行日 2019-05-15。

> 第十七条　幼儿园应当按照幼儿园教职工配备标准配备保育教育人员。
> 幼儿园教职工应当具备国家和省、市规定的任职条件或者取得相应的职业资格。
> 幼儿园教职工应当经具备资质的医疗卫生机构健康检查，取得健康合格证后，方可上岗。
> 幼儿园教职工每年应当至少进行一次健康检查。

[第 17 条 · 教职工年度健康检查 · 查看 Lean 形式化](辽阳市学前教育条例.lean#L12)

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

### [辽阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083)

索引公布日 2017-12-20，施行日 2017-12-20。

> 第十五条　鼓励无偿献血和自愿捐献造血干细胞、遗体或者遗体器官。对捐献者及其配偶和直系亲属在临床用血、造血干细胞移植等方面，依法给予优先或者优惠待遇。

[第 15 条 · 鼓励捐献与待遇 · 查看 Lean 形式化](辽阳市文明行为促进条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励捐献与待遇。鼓励无偿献血及自愿捐献所列对象，捐献者、配偶、直系亲属在所列事项依法获得优先或优惠。 -/
inductive DonationCategory where
  | blood | hematopoieticStemCells | body | deceasedDonorOrgan | other
  deriving DecidableEq
inductive RelativeCategory where
  | donor | spouse | linealRelative | other
  deriving DecidableEq
inductive CareDomain where
  | clinicalBloodUse | stemCellTransplant | similarCoveredMatter | unrelated
  deriving DecidableEq
def encouragesLiaoyangDonation (category : DonationCategory) (unpaid voluntary : Bool) : Bool :=
  match category with
  | .blood => unpaid
  | .hematopoieticStemCells | .body | .deceasedDonorOrgan => voluntary
  | .other => false
def donationPreferenceEligibility (category : DonationCategory) (relation : RelativeCategory) (domain : CareDomain)
    (unpaid voluntary legallyProvided : Bool) : Bool :=
  encouragesLiaoyangDonation category unpaid voluntary && (relation != .other) &&
    (domain != .unrelated) && legallyProvided
theorem liaoyangSpouseTreatmentIff (legallyProvided : Bool) :
    donationPreferenceEligibility .blood .spouse .clinicalBloodUse true true legallyProvided = true ↔
    legallyProvided = true := by rfl
example : encouragesLiaoyangDonation .deceasedDonorOrgan false true = true := by decide
example : encouragesLiaoyangDonation .deceasedDonorOrgan true false = false := by decide
example : donationPreferenceEligibility .blood .other .clinicalBloodUse true true true = false := by decide
```

</details>

> 第三十三条　以辱骂、威胁、推搡或者公然侮辱等方式打击报复劝阻人、投诉人、举报人的，尚未构成违反治安管理行为的，责令改正，处警告或者二百元以下罚款。
> 法律、法规对前款规定的不文明行为已有处罚规定的，前款处罚由相关行政执法部门实施；法律、法规没有处罚规定的，前款处罚由公安机关实施。
> 行政执法部门应当将按照本条例规定作出的处罚决定，作为当事人个人信用信息予以记录。

[第 33 条 · 第一、二款所规定的打击报复处理 · 查看 Lean 形式化](辽阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款所规定的打击报复处理。对条文所列人员实施条文所称打击报复且尚未构成违反治安管理行为时，责令改正，并处警告或二百元以下罚款；法律、法规已有处罚规定时由相关行政执法部门执行，否则由公安机关执行。 -/
inductive RetaliationPenalty where
  | warning
  | fine (yuan : Nat)

def penaltyWithinLimit : RetaliationPenalty → Bool
  | .warning => true
  | .fine yuan => yuan <= 200

def policeRetaliationOrder (targetProtected retaliation constitutedPublicOrderViolation
    priorPenaltyRule : Bool) (penalty : RetaliationPenalty) : Bool :=
  targetProtected && retaliation && !constitutedPublicOrderViolation &&
    !priorPenaltyRule && penaltyWithinLimit penalty

theorem retaliationWithoutPriorPenaltyRule (yuan : Nat) :
    policeRetaliationOrder true true false false (.fine yuan) = true ↔ yuan ≤ 200 := by
  simp [policeRetaliationOrder, penaltyWithinLimit]

example : policeRetaliationOrder true true false false (.fine 200) = true := by decide
example : policeRetaliationOrder true true false false (.fine 201) = false := by decide
example : policeRetaliationOrder true true false true .warning = false := by decide
```

</details>

### [辽阳市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9)

索引公布日 2025-04-24，施行日 2025-05-01。

> 第十条　市、县（市、区）人民政府应当依托辽阳历史文化名城优势，发掘利用辽阳白塔、燕州城山城、东京城等历史文化遗存，推进长城国家文化公园建设；依托雷锋纪念馆、李兆麟故居、白乙化故居等本地红色资源，开发红色旅游精品项目，推动爱国主义教育和红色基因传承；依托汤河镇、前杜村、太子岛村等国家级、省级乡村旅游重点村镇，开发“乡村四时好风光”旅游线路，促进乡村旅游提质增效。

[第 10 条 · 市、县（市、区）人民政府依托乡村旅游重点村镇开发旅游线路 · 查看 Lean 形式化](辽阳市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府依托乡村旅游重点村镇开发旅游线路。市、县（市、区）人民政府应当依托国家级、省级乡村旅游重点村镇开发“乡村四时好风光”旅游线路。 -/
def ruralRouteDevelopmentDuty (coveredGovernment national provincial : Bool) : Prop :=
  coveredGovernment = true ∧ (national = true ∨ provincial = true)

theorem ruralRouteDutyAtEitherDesignationLevel
    (coveredGovernment national provincial : Bool)
    (government : coveredGovernment = true) :
    ruralRouteDevelopmentDuty coveredGovernment national provincial ↔
      (national = true ∨ provincial = true) := by
  simp [ruralRouteDevelopmentDuty, government]

example : ruralRouteDevelopmentDuty true false true := by
  unfold ruralRouteDevelopmentDuty
  decide

example : ruralRouteDevelopmentDuty true true false := by
  unfold ruralRouteDevelopmentDuty
  decide

example : ¬ ruralRouteDevelopmentDuty true false false := by
  unfold ruralRouteDevelopmentDuty
  decide
```

</details>

> 第三十条　本条例自2025年5月1日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [辽阳市汤河水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056)

索引公布日 2023-10-12，施行日 2023-10-12。

> 第七条　实行水源保护区制度。
> 水源保护区划分为一级保护区、二级保护区。在饮用水水源保护区外围划定准保护区。
> 一级保护区、二级保护区及准保护区的具体范围按省人民政府批准划定方案为准，并由市人民政府向社会公告。

[第 7 条 · 第三款划定范围与公告程序 · 查看 Lean 形式化](辽阳市汤河水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款划定范围与公告程序。一级保护区、二级保护区和准保护区均以省人民政府批准的划定方案确定具体范围，并由市人民政府向社会公告。 -/
inductive WaterZone where
  | primary
  | secondary
  | peripheral

structure Delimitation where
  scopeMatchesProvincialApproval : WaterZone → Bool
  cityAnnouncedPublicly : WaterZone → Bool

def delimitationComplete (record : Delimitation) (zone : WaterZone) : Bool :=
  record.scopeMatchesProvincialApproval zone && record.cityAnnouncedPublicly zone

theorem approvedScopeAndCityNotice (record : Delimitation) (zone : WaterZone) :
    delimitationComplete record zone = true ↔
      record.scopeMatchesProvincialApproval zone = true ∧
      record.cityAnnouncedPublicly zone = true := by
  simp [delimitationComplete]

example : delimitationComplete ⟨fun _ => true, fun _ => true⟩ .primary = true := by decide
example : delimitationComplete ⟨fun _ => true, fun _ => false⟩ .peripheral = false := by decide
```

</details>

### [辽阳市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc)

索引公布日 2021-12-06，施行日 2022-05-01。

> 第二十二条　本市生活垃圾分类投放实行管理责任人制度。管理责任人按下列规定确定：
> （一）住宅小区。实行物业服务的住宅小区，物业服务企业为管理责任人；单位自管的，自管单位为管理责任人；未实行物业服务的住宅小区，居民委员会为管理责任人；
> （二）农村居住区，村民委员会为管理责任人；
> （三）国家机关、企事业单位以及其他组织的办公和经营场所。实行物业服务的，物业服务企业为管理责任人；未实行物业服务的，本单位为管理责任人；
> （四）集贸市场、商场、餐饮、酒店以及娱乐等经营性场所，经营管理者为管理责任人；
> （五）火车站、长途客运站、公交场站，文化场馆、体育场馆、公园、旅游景点等公共场所，经营管理单位为管理责任人；
> （六）建设工程的施工现场，施工单位为管理责任人；
> （七）公路、城市道路及其人行过街天桥、地下过街通道等附属设施，住房和城乡建设部门为管理责任人。
> 按照上述规定不能确定生活垃圾分类投放管理责任人的，由所在地乡（镇）人民政府、街道办事处作为管理责任人或者由其指定管理责任人并公布。

[第 22 条 · 办公经营场所及无法确定责任人时的处理 · 查看 Lean 形式化](辽阳市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办公经营场所及无法确定责任人时的处理。机关、企事业单位等办公经营场所按物业服务区分责任人，逐项适用规定后仍无法确定时适用属地兜底 -/
inductive OfficeWasteManager where
  | propertyServiceCompany | occupyingOrganization
  deriving DecidableEq

def officeWasteManager (hasPropertyService : Bool) : OfficeWasteManager :=
  if hasPropertyService then .propertyServiceCompany else .occupyingOrganization

def wasteFallbackSatisfied (listedManagerIdentifiable localBodyManages
    localBodyDesignates designationPublished : Bool) : Bool :=
  !listedManagerIdentifiable &&
    (localBodyManages || (localBodyDesignates && designationPublished))

theorem fallbackDesignationRequiresPublication (published : Bool) :
    wasteFallbackSatisfied false false true published = published := by
  cases published <;> decide

example : officeWasteManager true = .propertyServiceCompany := by decide
example : officeWasteManager false = .occupyingOrganization := by decide
example : wasteFallbackSatisfied false false true true = true := by decide
example : wasteFallbackSatisfied false false true false = false := by decide
```

</details>

> 第三十六条　对违反生活垃圾分类管理规定的行为，任何单位和个人可以向住房和城乡建设等相关部门投诉或者举报，相关部门应当及时处理，并将处理结果向投诉人、举报人反馈。

[第 36 条 · 投诉举报的处理及结果反馈 · 查看 Lean 形式化](辽阳市生活垃圾分类管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报的处理及结果反馈。对违反生活垃圾分类规定的行为，收到投诉或者举报的相关部门应及时处理并向该投诉人或举报人反馈结果 -/
def wasteComplaintDutiesMet (timelyHandling resultSentToComplainantOrReporter : Bool) :
    Bool :=
  timelyHandling && resultSentToComplainantOrReporter

theorem timelyHandlingAloneInsufficient :
    wasteComplaintDutiesMet true false = false := by decide

example : wasteComplaintDutiesMet true true = true := by decide
example : wasteComplaintDutiesMet false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [辽阳市不可移动文物保护条例](原文/辽阳市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 8 条 · 制定编制主体](条文补录2201.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 禁止行为](条文补录001.lean#L14) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 明确事项核对](条文补录3001.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L20) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 21 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 22 条 · 组织活动](条文补录1701.lean#L12) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 立即办理](条文补录1201.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L24) · [第 27 条 · 条件义务](条文补录401.lean#L54) · [28](辽阳市不可移动文物保护条例.lean#L11) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 31 条 · 鼓励事项](条文补录1501.lean#L12) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 35 条 · 补充转引与本地空缺记录](条文补录13501.lean#L10) · [第 36 条 · 何时开始施行](条文补录14202.lean#L14) |
| [辽阳市人民代表大会及其常务委员会立法条例](原文/辽阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 13 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [14](辽阳市人民代表大会及其常务委员会立法条例.lean#L11) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [18](辽阳市人民代表大会及其常务委员会立法条例.lean#L28) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 32 条 · 阶段义务](条文补录501.lean#L15) · [第 33 条 · 条件许可行为](条文补录901.lean#L25) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 35 条 · 派员职责核对](条文补录2801.lean#L26) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 37 条 · 分句条件义务](条文补录601.lean#L27) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 报告报送要求](条文补录2401.lean#L11) · [第 40 条 · 数量下限](条文补录101.lean#L26) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L37) · [第 45 条 · 可选决策程序](条文补录3101.lean#L82) · [第 46 条 · 可选办理方式](条文补录3101.lean#L96) · [第 47 条 · 条件许可行为](条文补录901.lean#L38) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 50 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 52 条 · 决定审批主体](条文补录2201.lean#L25) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 54 条 · 过半数](条文补录101.lean#L52) · [第 55 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 56 条 · 决定审批主体](条文补录2201.lean#L38) · [第 57 条 · 报告报送要求](条文补录2401.lean#L24) · [第 58 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 59 条 · 公示公开要求](条文补录2401.lean#L37) · [第 60 条 · 阶段义务](条文补录501.lean#L41) · [第 61 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 62 条 · 任一情形](条文补录001.lean#L32) · [第 63 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 64 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 65 条 · 报告报送要求](条文补录2401.lean#L50) · [第 66 条 · 条件许可行为](条文补录901.lean#L51) · [第 67 条 · 并列行为核对](条文补录2301.lean#L12) · [第 68 条 · 征求职责核对](条文补录2801.lean#L39) · [第 69 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [70](辽阳市人民代表大会及其常务委员会立法条例.lean#L44) · [第 71 条 · 条件义务](条文补录401.lean#L80) · [第 72 条 · 条件许可行为](条文补录901.lean#L64) · [第 73 条 · 列举情形之一](条文补录301.lean#L14) · [第 74 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 75 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 76 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 77 条 · 明确事项核对](条文补录3001.lean#L25) · [第 78 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 79 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 80 条 · 何时开始施行](条文补录14202.lean#L31) |
| [辽阳市优化营商环境条例](原文/辽阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 及时办理](条文补录1201.lean#L26) · [9](辽阳市优化营商环境条例.lean#L11) · [第 10 条 · 制定文件](条文补录1601.lean#L12) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 13 条 · 义务](行为规范001.lean#L35) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 15 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 17 条 · 禁止行为](条文补录001.lean#L49) · [第 18 条 · 并列两项任务](条文补录1101.lean#L26) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 22 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [23](辽阳市优化营商环境条例.lean#L29) · [第 24 条 · 何时开始施行](条文补录001.lean#L70) |
| [辽阳市历史文化名城保护条例](原文/辽阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 并列义务](条文补录401.lean#L93) · [第 6 条 · 制定编制主体](条文补录2201.lean#L51) · [第 7 条 · 组织开展活动](条文补录1701.lean#L25) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 9 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L42) · [第 11 条 · 日数余量](条文补录001.lean#L83) · [第 12 条 · 直接负责事项](条文补录801.lean#L56) · [第 13 条 · 明确事项核对](条文补录3001.lean#L38) · [第 14 条 · 日数余量](条文补录001.lean#L98) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 日数余量](条文补录001.lean#L117) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 清单义务适用](条文补录2001.lean#L27) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [20](辽阳市历史文化名城保护条例.lean#L11) · [第 21 条 · 列举前两项禁止核对](条文补录6101.lean#L45) · [第 22 条 · 普遍禁止](条文补录701.lean#L14) · [第 23 条 · 清单义务适用](条文补录2001.lean#L41) · [第 24 条 · 义务](行为规范001.lean#L46) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 27 条 · 主体许可行为](条文补录901.lean#L77) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L138) · [第 30 条 · 同版引项前件](条文补录10201.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L151) · [第 32 条 · 罚款区间](数值规则.lean#L25) · [第 33 条 · 罚款区间](条文补录001.lean#L164) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 35 条 · 任一情形](条文补录001.lean#L177) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 37 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 38 条 · 何时开始施行](条文补录14202.lean#L45) |
| [辽阳市城乡规划条例](原文/辽阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c) | 64 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 阶段义务](条文补录501.lean#L54) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 9 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 12 条 · 组织职责核对](条文补录2801.lean#L52) · [第 13 条 · 列举情形之一](条文补录301.lean#L68) · [第 14 条 · 日数余量](条文补录001.lean#L194) · [第 15 条 · 义务](行为规范001.lean#L53) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 工作日数余量](条文补录001.lean#L208) · [第 19 条 · 征求职责核对](条文补录2801.lean#L65) · [第 20 条 · 报告报送要求](条文补录2401.lean#L63) · [第 21 条 · 工作日数余量](条文补录001.lean#L222) · [第 22 条 · 数量上限](条文补录101.lean#L65) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 24 条 · 工作日数余量](条文补录001.lean#L241) · [第 25 条 · 数量上限](条文补录101.lean#L76) · [26](辽阳市城乡规划条例.lean#L62) · [27](辽阳市城乡规划条例.lean#L139) · [第 28 条 · 工作日数余量](条文补录001.lean#L260) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [第 30 条 · 工作日数余量](条文补录001.lean#L274) · [第 31 条 · 工作日数余量](条文补录001.lean#L288) · [第 32 条 · 数量上限](条文补录101.lean#L87) · [第 33 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 36 条 · 事后授权分支核对](条文补录3701.lean#L68) · [第 37 条 · 工作日数余量](条文补录001.lean#L307) · [第 38 条 · 工作日数余量](条文补录001.lean#L322) · [第 39 条 · 比例上限](条文补录101.lean#L99) · [第 40 条 · 期限余量](数值规则.lean#L38) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L78) · [42](辽阳市城乡规划条例.lean#L11) · [第 43 条 · 分句条件义务](条文补录601.lean#L53) · [第 44 条 · 工作日数余量](条文补录001.lean#L338) · [第 45 条 · 工作日数余量](条文补录001.lean#L361) · [第 46 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 47 条 · 工作日数余量](条文补录001.lean#L375) · [第 48 条 · 依指定依据办理](条文补录1201.lean#L39) · [49](辽阳市城乡规划条例.lean#L31) · [第 50 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 51 条 · 条件义务](条文补录401.lean#L132) · [第 52 条 · 义务](行为规范001.lean#L57) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 54 条 · 并列行为核对](条文补录2301.lean#L26) · [第 55 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 56 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 58 条 · 数量下限](条文补录101.lean#L112) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L52) · [61](辽阳市城乡规划条例.lean#L175) · [第 62 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 63 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 64 条 · 何时开始施行](条文补录14202.lean#L62) |
| [辽阳市城市市容和环境卫生管理条例](原文/辽阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 会同办理](条文补录1201.lean#L52) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 并列三项任务](条文补录1101.lean#L39) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 义务与禁止](条文补录601.lean#L79) · [第 10 条 · 罚款区间](条文补录001.lean#L405) · [第 11 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 12 条 · 罚款区间](条文补录001.lean#L429) · [第 13 条 · 罚款区间](条文补录001.lean#L449) · [第 14 条 · 罚款区间](条文补录001.lean#L464) · [第 15 条 · 罚款区间](条文补录001.lean#L481) · [第 16 条 · 罚款区间](条文补录001.lean#L496) · [第 17 条 · 罚款区间](数值规则.lean#L52) · [第 18 条 · 罚款区间](条文补录001.lean#L515) · [第 19 条 · 罚款区间](条文补录001.lean#L529) · [第 20 条 · 罚款区间](条文补录001.lean#L544) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 22 条 · 周期办理](条文补录1201.lean#L65) · [第 23 条 · 罚款区间](条文补录001.lean#L558) · [第 24 条 · 标准规范核对](条文补录1401.lean#L39) · [第 25 条 · 罚款区间](条文补录001.lean#L575) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 27 条 · 罚款区间](条文补录001.lean#L589) · [28](辽阳市城市市容和环境卫生管理条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L64) · [第 30 条 · 罚款区间](条文补录001.lean#L604) · [第 31 条 · 罚款区间](条文补录001.lean#L623) · [第 32 条 · 罚款区间](条文补录001.lean#L638) · [第 33 条 · 罚款区间](条文补录001.lean#L652) · [第 34 条 · 罚款区间](条文补录001.lean#L666) · [第 35 条 · 罚款区间](条文补录001.lean#L681) · [第 36 条 · 义务](行为规范001.lean#L68) · [第 37 条 · 义务](行为规范001.lean#L72) · [第 38 条 · 条件义务](条文补录401.lean#L145) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 40 条 · 罚款区间](条文补录001.lean#L703) · [第 41 条 · 何时开始施行](条文补录001.lean#L723) |
| [辽阳市学前教育条例](原文/辽阳市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 比例下限](条文补录101.lean#L123) · [第 7 条 · 普遍禁止](条文补录701.lean#L40) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 阶段义务](条文补录501.lean#L67) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 12 条 · 并列公开核对](条文补录2301.lean#L40) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L64) · [17](辽阳市学前教育条例.lean#L12) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 19 条 · 支持职责核对](条文补录2801.lean#L91) · [第 20 条 · 参加职责核对](条文补录2801.lean#L104) · [第 21 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 22 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 23 条 · 补充转引与本地空缺记录](条文补录13501.lean#L26) · [第 24 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 25 条 · 何时开始施行](条文补录14202.lean#L79) |
| [辽阳市文明行为促进条例](原文/辽阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L112) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L79) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 10 条 · 分句条件义务](条文补录601.lean#L92) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [15](辽阳市文明行为促进条例.lean#L49) · [第 16 条 · 可选办理方式](条文补录3101.lean#L124) · [第 17 条 · 可选办理方式](条文补录3101.lean#L138) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 20 条 · 条件许可行为](条文补录901.lean#L90) · [第 21 条 · 结合因素核对](条文补录3801.lean#L40) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 23 条 · 并列义务](条文补录401.lean#L158) · [第 24 条 · 义务](行为规范001.lean#L83) · [第 25 条 · 义务](行为规范001.lean#L87) · [第 26 条 · 义务](行为规范001.lean#L91) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L95) · [第 30 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 31 条 · 制定编制主体](条文补录2201.lean#L64) · [第 32 条 · 任一情形](条文补录001.lean#L736) · [33](辽阳市文明行为促进条例.lean#L11) · [第 34 条 · 法律法规转致](条文补录1001.lean#L65) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 37 条 · 何时开始施行](条文补录001.lean#L760) |
| [辽阳市旅游促进条例](原文/辽阳市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L128) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 规划方案核对](条文补录1401.lean#L52) · [第 8 条 · 办理程度核对](条文补录2501.lean#L65) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L116) · [10](辽阳市旅游促进条例.lean#L11) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 12 条 · 义务](行为规范001.lean#L102) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 17 条 · 鼓励事项](条文补录1501.lean#L68) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 20 条 · 及时办理](条文补录1201.lean#L78) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 加强工作](条文补录1701.lean#L38) · [第 23 条 · 公示公开要求](条文补录2401.lean#L76) · [第 24 条 · 条件禁止](条文补录401.lean#L171) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 条件禁止](条文补录401.lean#L197) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 28 条 · 责令事项核对](条文补录2601.lean#L12) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L11) · [30](施行日期.lean#L1) |
| [辽阳市汤河水库饮用水水源保护条例](原文/辽阳市汤河水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L132) · [7](辽阳市汤河水库饮用水水源保护条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L136) · [第 9 条 · 分项禁止](条文补录301.lean#L144) · [第 10 条 · 分项禁止](条文补录301.lean#L167) · [第 11 条 · 分项禁止](条文补录301.lean#L193) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L140) · [第 14 条 · 义务](行为规范001.lean#L144) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 19 条 · 并列义务](条文补录401.lean#L210) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 21 条 · 义务](行为规范001.lean#L148) · [第 22 条 · 编制文件](条文补录1601.lean#L246) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 24 条 · 立即办理](条文补录1201.lean#L91) · [第 25 条 · 分句条件义务](条文补录601.lean#L170) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L786) · [第 28 条 · 罚款区间](条文补录001.lean#L803) · [第 29 条 · 罚款区间](数值规则.lean#L66) · [第 30 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 31 条 · 何时开始施行](条文补录14202.lean#L96) |
| [辽阳市生活垃圾分类管理条例](原文/辽阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L221) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L25) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 村居委员会职责](条文补录701.lean#L92) · [第 9 条 · 层级履行核对](条文补录4701.lean#L73) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L169) · [第 12 条 · 标准规范核对](条文补录1401.lean#L91) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 义务](行为规范001.lean#L155) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 18 条 · 义务](行为规范001.lean#L159) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 20 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [22](辽阳市生活垃圾分类管理条例.lean#L11) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 24 条 · 义务](行为规范001.lean#L163) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 义务](行为规范001.lean#L167) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 28 条 · 义务](行为规范001.lean#L171) · [第 29 条 · 分项义务](条文补录301.lean#L237) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 31 条 · 分项义务](条文补录301.lean#L258) · [第 32 条 · 分句条件义务](条文补录601.lean#L196) · [第 33 条 · 义务](行为规范001.lean#L175) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 35 条 · 义务](行为规范001.lean#L179) · [36](辽阳市生活垃圾分类管理条例.lean#L45) · [第 37 条 · 条件义务](条文补录401.lean#L223) · [第 38 条 · 罚款区间](数值规则.lean#L81) · [第 39 条 · 罚款区间](条文补录001.lean#L819) · [第 40 条 · 责令事项核对](条文补录2601.lean#L26) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 43 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L832) |
| [辽阳市民营经济发展促进条例](原文/辽阳市民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 各级职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 9 条 · 实施事项](条文补录1701.lean#L51) · [第 10 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 11 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 12 条 · 并列五项任务](条文补录1101.lean#L65) · [第 13 条 · 并列两项任务](条文补录1101.lean#L78) · [第 14 条 · 引导职责核对](条文补录2801.lean#L117) · [第 15 条 · 制定文件](条文补录1601.lean#L168) · [第 16 条 · 义务](行为规范001.lean#L113) · [第 17 条 · 义务](行为规范001.lean#L117) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 19 条 · 开展活动](条文补录1701.lean#L64) · [第 20 条 · 支持事项](条文补录1501.lean#L82) · [第 21 条 · 支持职责核对](条文补录2801.lean#L130) · [第 22 条 · 鼓励事项](条文补录1501.lean#L96) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 25 条 · 并列两项任务](条文补录1101.lean#L91) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 27 条 · 办理程度核对](条文补录2501.lean#L78) · [第 28 条 · 义务](行为规范001.lean#L121) · [第 29 条 · 义务与禁止](条文补录601.lean#L105) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 31 条 · 禁止](行为规范001.lean#L125) · [第 32 条 · 义务与禁止](条文补录601.lean#L118) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L207) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 35 条 · 层级履行核对](条文补录4701.lean#L58) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 39 条 · 何时开始施行](条文补录001.lean#L773) |
