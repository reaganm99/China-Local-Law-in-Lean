# 唐山市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 45 件**　共归档 45 件，其中 4 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,743 / 1,743 个可计条号，其中 1,702 条涉及具体规则，另有 41 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [唐山市12345政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185)

索引公布日 2025-09-30，施行日 2026-01-01。

> 第十六条　诉求事项属于咨询且根据热线知识库信息可以即时答复的，热线工作人员应当直接答复诉求人或者联动驻场人员、政策专员等方式予以专业解答。

[第 16 条 · 热线即时答复方式 · 查看 Lean 形式化](唐山市12345政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线即时答复方式。咨询事项能依据知识库即时答复时，工作人员须直接答复或联动相关人员专业解答 -/
def immediateAnswerDutyMet (isInquiry knowledgeBaseEnablesImmediateAnswer
    answeredDirectly coordinatedProfessionalAnswer : Bool) : Bool :=
  !(isInquiry && knowledgeBaseEnablesImmediateAnswer) ||
    answeredDirectly || coordinatedProfessionalAnswer

theorem eligibleInquiryWithoutAnswerFails :
    immediateAnswerDutyMet true true false false = false := by decide

example : immediateAnswerDutyMet true true true false = true := by decide

example : immediateAnswerDutyMet true true false true = true := by decide

example : immediateAnswerDutyMet false true false false = true := by decide
```

</details>

> 第二十二条　建立完善12345热线平台与网格化服务管理平台对接直通模式，对权责明确、管辖清晰的诉求事项，可以直接派发诉求工单专属网格员，提高诉求工单流转时效。

[第 22 条 · 直通模式向专属网格员派发工单 · 查看 Lean 形式化](唐山市12345政务服务便民热线条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直通模式向专属网格员派发工单。权责明确并且管辖清晰时，可以直接派发 -/
def directGridDispatchAllowed (dutiesClear jurisdictionClear : Bool) : Bool :=
  dutiesClear && jurisdictionClear

theorem unclearJurisdictionPrecludesDirectDispatch (dutiesClear : Bool) :
    directGridDispatchAllowed dutiesClear false = false := by
  simp [directGridDispatchAllowed]

example : directGridDispatchAllowed true true = true := by decide

example : directGridDispatchAllowed false true = false := by decide
```

</details>

> 第三十五条　开发12345热线平台的政策推送和信息订阅服务功能，向企业和群众精准推送相关政策文件、政策解读等实用信息，提供增值化服务。

[第 35 条 · 热线政策推送功能 · 查看 Lean 形式化](唐山市12345政务服务便民热线条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线政策推送功能。开发政策推送和订阅，向企业群众推送政策文件及解读等实用信息。 -/
def governmentHotlineValueAddedServices (policyPush informationSubscription reachesBusinesses reachesResidents targetedPracticalInformation policyDocumentsAndExplanations : Bool) : Bool :=
  policyPush && informationSubscription && reachesBusinesses && reachesResidents && targetedPracticalInformation && policyDocumentsAndExplanations

theorem governmentHotlineValueAddedServicesIff (policyPush informationSubscription reachesBusinesses reachesResidents targetedPracticalInformation policyDocumentsAndExplanations : Bool) :
    governmentHotlineValueAddedServices policyPush informationSubscription reachesBusinesses reachesResidents targetedPracticalInformation policyDocumentsAndExplanations = true ↔ policyPush = true ∧ informationSubscription = true ∧ reachesBusinesses = true ∧ reachesResidents = true ∧ targetedPracticalInformation = true ∧ policyDocumentsAndExplanations = true := by
  simp [governmentHotlineValueAddedServices, Bool.and_eq_true, and_assoc]

example : governmentHotlineValueAddedServices true true true true true true = true := by decide
example : governmentHotlineValueAddedServices false true true true true true = false := by decide
example : governmentHotlineValueAddedServices true false true true true true = false := by decide
example : governmentHotlineValueAddedServices true true false true true true = false := by decide
example : governmentHotlineValueAddedServices true true true false true true = false := by decide
example : governmentHotlineValueAddedServices true true true true false true = false := by decide
example : governmentHotlineValueAddedServices true true true true true false = false := by decide
```

</details>

### [唐山市中国北方瓷都振兴促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb)

索引公布日 2024-09-29，施行日 2024-11-01。

> 第十条　市、县级人民政府对陶瓷文化资源实行名录保护。下列与唐山陶瓷文化相关的资源应当列入名录：
> （一）已经公布为文物保护单位及文物保护点的不可移动文物；
> （二）已经认定的可移动文物；
> （三）已经列入非物质文化遗产名录的代表性项目及其代表性传承人；
> （四）已经公布的历史建筑；
> （五）已经公布的工业遗产；
> （六）其他需要保护的陶瓷文化资源。

[第 10 条 · 陶瓷文化资源名录的列入条件 · 查看 Lean 形式化](唐山市中国北方瓷都振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 陶瓷文化资源名录的列入条件。资源须与唐山陶瓷文化相关，并属于所列六类资源之一 -/
def ceramicResourceListingRequired (related protectedImmovable recognizedMovable
    intangibleListed publishedHistoric publishedIndustrial otherNeedsProtection : Bool) : Prop :=
  related = true ∧ (protectedImmovable = true ∨ recognizedMovable = true ∨
    intangibleListed = true ∨ publishedHistoric = true ∨
    publishedIndustrial = true ∨ otherNeedsProtection = true)

theorem published_industrial_heritage_requires_listing
    (protectedImmovable recognizedMovable intangibleListed publishedHistoric
      otherNeedsProtection : Bool) :
    ceramicResourceListingRequired true protectedImmovable recognizedMovable
      intangibleListed publishedHistoric true otherNeedsProtection := by
  exact ⟨rfl, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩

example : ceramicResourceListingRequired true false false false false true false := by
  unfold ceramicResourceListingRequired
  decide

example : ¬ ceramicResourceListingRequired false false false false false true false := by
  unfold ceramicResourceListingRequired
  decide

example : ¬ ceramicResourceListingRequired true false false false false false false := by
  unfold ceramicResourceListingRequired
  decide
```

</details>

> 第三十六条　国家机关及其工作人员在陶瓷产业振兴促进工作中，因缺乏经验、先行先试出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻或者免予追责：
> （一）符合国家和省确定的改革方向的；
> （二）未违反法律、法规禁止性规定的；
> （三）决策程序符合法律、法规规定的；
> （四）勤勉尽责、未谋取私利的；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生的。

[第 36 条 · 陶瓷产业振兴促进工作中失误错误的追责条件 · 查看 Lean 形式化](唐山市中国北方瓷都振兴促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 陶瓷产业振兴促进工作中失误错误的追责条件。因缺乏经验、先行先试出现失误错误时，列举的五项条件均须具备，其中补救条件可由法条列举的任一方式满足 -/
def eligibleForLiabilityRelief (coveredMistake aligned noProhibitedAct lawfulProcedure
    diligent noPrivateGain recoveredLoss removedAdverseEffect preventedHarm : Bool) : Prop :=
  coveredMistake = true ∧ aligned = true ∧ noProhibitedAct = true ∧
    lawfulProcedure = true ∧ diligent = true ∧ noPrivateGain = true ∧
    (recoveredLoss = true ∨ removedAdverseEffect = true ∨ preventedHarm = true)

theorem preventing_harm_satisfies_remedial_condition
    (recoveredLoss removedAdverseEffect : Bool) :
    eligibleForLiabilityRelief true true true true true true
      recoveredLoss removedAdverseEffect true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, Or.inr (Or.inr rfl)⟩

example : eligibleForLiabilityRelief true true true true true true false true false := by
  unfold eligibleForLiabilityRelief
  decide

example : ¬ eligibleForLiabilityRelief true true true false true true true false false := by
  unfold eligibleForLiabilityRelief
  decide

example : ¬ eligibleForLiabilityRelief true true true true true true false false false := by
  unfold eligibleForLiabilityRelief
  decide
```

</details>

### [唐山市优化营商环境若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754)

索引公布日 2024-11-29，施行日 2025-03-01。

> 第三条　本市积极融入和服务京津冀协同发展战略，加强与相关地区共建市场一体化监管机制，在市场准入、政务服务“同事同标”等方面开展跨区域合作，扩大政务服务跨区域通办范围，加快推动经营主体生产经营高频办理的许可证件、资质资格跨区域互认通用。

[第 3 条 · 跨区域互认推进对象 · 查看 Lean 形式化](唐山市优化营商环境若干规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域互认推进对象。推动经营主体生产经营高频办理的许可证件、资质资格跨区域互认通用 -/
def recognitionFocus (frequent business permit qualification : Bool) : Bool :=
  frequent && business && (permit || qualification)

theorem frequentQualificationIncluded : recognitionFocus true true false true = true := by decide

example : recognitionFocus true true false true = true := by decide
example : recognitionFocus false true true false = false := by decide
```

</details>

> 第十一条　市、县级人民政府及其有关部门应当公布惠企政策目录清单，建立完善优惠政策免予申报的工作机制，通过政府部门信息共享等方式，对符合条件的经营主体实行优惠政策免予申报、直接享受；确需经营主体提出申请的优惠政策，应当合理设置并公开申请条件，简化申报手续，推行全程网上办理，实现一次申报、快速兑现。
> 市、县级人民政府及其有关部门应当通过河北惠企利民政策通平台，为符合条件的经营主体主动精准推送惠企政策，并给予指导帮助。

[第 11 条 · 符合条件的经营主体享受惠企政策 · 查看 Lean 形式化](唐山市优化营商环境若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合条件的经营主体享受惠企政策。符合条件时须精准推送政策并给予指导帮助，按是否确需申请区分直接享受与简化申请两种办理要求。 -/
def enterprisePolicyMet
    (eligible applicationNecessary directAccess streamlinedApplication platformPushAndGuidance : Bool) : Bool :=
  !eligible || ((if applicationNecessary then streamlinedApplication else directAccess) &&
    platformPushAndGuidance)

theorem eligibleWithoutApplicationGetsBoth
    (directAccess streamlinedApplication platformPushAndGuidance : Bool) :
    enterprisePolicyMet true false directAccess streamlinedApplication platformPushAndGuidance =
      (directAccess && platformPushAndGuidance) := rfl

example : enterprisePolicyMet true false true false true = true := by decide
example : enterprisePolicyMet true false false true true = false := by decide
example : enterprisePolicyMet true true false true true = true := by decide
```

</details>

> 第十六条　鼓励和支持经营主体与高等学校、科研机构等合作，支持国家级实验室、省级实验室、工程研究中心、协同创新中心等科技创新平台在唐山布局，共建一批具有唐山特色的科技研发平台、中试平台、产业化平台，形成产学研深度融合的创新基础设施体系。

[第 16 条 · 政产学研合作支持 · 查看 Lean 形式化](唐山市优化营商环境若干规定.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政产学研合作支持。鼓励并支持经营主体与高等学校、科研机构等合作，此处列举明确的两类伙伴 -/
def listedCooperation (business university research : Bool) : Bool :=
  business && (university || research)

theorem researchPartnerSupported : listedCooperation true false true = true := by decide

example : listedCooperation true false true = true := by decide
example : listedCooperation false true true = false := by decide
```

</details>

> 第二十八条　国家机关及其工作人员在优化营商环境改革创新工作中，因缺乏经验、先行先试出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻或者免予追责：
> （一）符合国家和省确定的改革方向；
> （二）未违反法律、法规禁止性规定；
> （三）决策程序符合法律、法规规定；
> （四）勤勉尽责、未谋取私利；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 28 条 · 营商环境改革创新容错条件 · 查看 Lean 形式化](唐山市优化营商环境若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营商环境改革创新容错条件。将先行先试中因缺乏经验出现失误和列举的五项条件合取，其中补救条件可由三类行为之一满足。 -/
def reformLeniencyEligible
    (coveredMistake aligned consistentlyLawful lawfulProcedure diligent noPrivateGain
      recoveredLoss removedImpact preventedHarm : Bool) : Bool :=
  coveredMistake && aligned && consistentlyLawful && lawfulProcedure && diligent && noPrivateGain &&
    (recoveredLoss || removedImpact || preventedHarm)

theorem preventingHarmSatisfiesRemedialCondition (recoveredLoss removedImpact : Bool) :
    reformLeniencyEligible true true true true true true recoveredLoss removedImpact true = true := by
  cases recoveredLoss <;> cases removedImpact <;> decide

example : reformLeniencyEligible true true true true true true false false true = true := by decide
example : reformLeniencyEligible true true true true true true false false false = false := by decide
example : reformLeniencyEligible true true true true true false true true true = false := by decide
```

</details>

### [唐山市促进企业科技进步条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72)

国家库快照版本 4028abcc612777930161281c4f795d72。

> 第六条　市、县（市）区人民政府应当将科技三项费用列入同级财政预算，每年拨付的比例不低于本级财政总支出的百分之一，并逐步增加，其增长比例应当高于同级财政经常性收入的增长。
> 市级一般预算安排的科技投入增长幅度应当高于当年地方财政经常性收入增长幅度两个百分点以上。

[第 6 条 · 年度科技经费预算与拨付 · 查看 Lean 形式化](唐山市促进企业科技进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度科技经费预算与拨付。预算纳入科技三项费用且实际拨付至少占总支出百分之一，逐步增加并超过同级经常性收入增长；市级一般预算科技投入增长至少高出当年地方财政经常性收入增长两个百分点 -/
def technologyBudgetCompliant (inBudget increases isMunicipal : Bool)
    (funds total : Nat) (fundGrowth revenueGrowth generalTechGrowth : Int) : Bool :=
  inBudget && decide (total ≤ 100 * funds) && increases &&
    decide (revenueGrowth < fundGrowth) &&
    (!isMunicipal || decide (revenueGrowth + 2 ≤ generalTechGrowth))

theorem technologyBudgetBoundaries :
    technologyBudgetCompliant true true true 1 100 4 3 5 = true ∧
    technologyBudgetCompliant true true true 1 100 3 3 5 = false := by
  decide

example : technologyBudgetCompliant true true true 1 100 4 3 4 = false := rfl
example : technologyBudgetCompliant true true false 1 100 4 3 4 = true := rfl
```

</details>

> 第十七条　企业为验证、补充相关数据，确定完善技术规范或者解决产业化、商品化规模生产关键技术而进行中间试验的，关键设备、测试设备可以加速提取折旧费，具体的折旧年限和折旧方法应当符合国家有关规定并由企业股东大会、经理（厂长）会议批准，同时报财税主管部门备案。

[第 17 条 · 中间试验设备的加速折旧 · 查看 Lean 形式化](唐山市促进企业科技进步条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中间试验设备的加速折旧。合目的中间试验的关键设备或测试设备可加速折旧，年限与方法均须合规并经企业内部批准，同时向财税主管部门备案 -/
def acceleratedDepreciation (intermediate validatesOrCompletesData refinesStandards
    resolvesScaleTechnology keyEquipment testEquipment compliantTerm compliantMethod
    internalApproval filed : Bool) : Bool :=
  intermediate && (validatesOrCompletesData || refinesStandards || resolvesScaleTechnology) &&
    (keyEquipment || testEquipment) && compliantTerm && compliantMethod && internalApproval && filed

theorem eligibleDepreciationRequiresFiling
    (trial data standards scale key test term method approval : Bool) :
    acceleratedDepreciation trial data standards scale key test term method approval false = false := by
  simp [acceleratedDepreciation]

example : acceleratedDepreciation true false true false false true true true true true = true := rfl
example : acceleratedDepreciation true true false false true false true false true true = false := rfl
```

</details>

### [唐山市全域旅游促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b)

索引公布日 2019-04-01，施行日 2019-07-01。

> 第二十二条　对符合国家和省旅游产业政策，经营期在十年以上，且投资额较大、带动作用强的旅游开发项目、景区基础设施建设项目，所在地县级人民政府可以按适当比例给予贷款贴息支持或者采取以奖代补等形式给予资金扶持。

[第 22 条 · 旅游项目资金扶持 · 查看 Lean 形式化](唐山市全域旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游项目资金扶持。对两类项目按国家及省产业政策、经营期、投资额和带动作用判断地方政府可给予扶持的条件，定性要件由个案事实输入 -/
inductive TourismProjectKind where
  | tourismDevelopment
  | scenicInfrastructure
  | other

def coveredTourismProject : TourismProjectKind → Bool
  | .tourismDevelopment | .scenicInfrastructure => true
  | .other => false

def qualifiesForDiscretionarySupport (kind : TourismProjectKind) (operatingYears : Nat)
    (nationalPolicy provincialPolicy substantialInvestment strongSpillover : Bool) : Bool :=
  coveredTourismProject kind && decide (10 ≤ operatingYears) &&
    nationalPolicy && provincialPolicy && substantialInvestment && strongSpillover

theorem tenYearsMeetsSupportDurationThreshold (kind : TourismProjectKind)
    (covered : coveredTourismProject kind = true) :
    qualifiesForDiscretionarySupport kind 10 true true true true = true := by
  simp [qualifiesForDiscretionarySupport, covered]

example : qualifiesForDiscretionarySupport .tourismDevelopment 10 true true true true = true := by decide
example : qualifiesForDiscretionarySupport .scenicInfrastructure 9 true true true true = false := by decide
example : qualifiesForDiscretionarySupport .scenicInfrastructure 12 true false true true = false := by decide
```

</details>

> 第二十八条　旅游从业人员的工资标准不得低于本市的最低工资标准。旅游企业应当按照劳动合同、劳动保障等法律、法规的规定，与员工签订劳动合同并为其缴纳各项社会保险。

[第 28 条 · 旅游从业人员劳动权益 · 查看 Lean 形式化](唐山市全域旅游促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游从业人员劳动权益。对旅游企业与其员工建模工资不低于本市最低标准、签订劳动合同以及缴纳各项社会保险三项并列要求 -/
def meetsTourismEmploymentRequirements (wage cityMinimum : Nat)
    (contractSigned allSocialInsurancePaid : Bool) : Bool :=
  decide (cityMinimum ≤ wage) && contractSigned && allSocialInsurancePaid

theorem adequateWageAndContractDoNotReplaceInsurance (wage cityMinimum : Nat)
    (adequate : cityMinimum ≤ wage) :
    meetsTourismEmploymentRequirements wage cityMinimum true false = false := by
  simp [meetsTourismEmploymentRequirements, adequate]

example : meetsTourismEmploymentRequirements 2200 2200 true true = true := by decide
example : meetsTourismEmploymentRequirements 2199 2200 true true = false := by decide
example : meetsTourismEmploymentRequirements 2300 2200 true false = false := by decide
```

</details>

> 第五十四条　景区及周边不符合全域旅游发展规划和景区规划、破坏旅游环境和景观的设施，由所在地县级以上人民政府限期拆除、迁移或者改建。

[第 54 条 · 不合规划设施处置 · 查看 Lean 形式化](唐山市全域旅游促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不合规划设施处置。景区及周边有不符合相关规划并破坏旅游环境和景观的设施，由所在地县级以上政府限期拆除、迁移或改建。 -/
def tourismFacilityRemedy (insideOrAroundScenicSite inconsistentWithApplicableTourismPlans harmsTourismEnvironmentAndLandscape localCountyOrHigherGovernment orderedRemovalRelocationOrRetrofitByDeadline : Bool) : Bool :=
  !(insideOrAroundScenicSite && inconsistentWithApplicableTourismPlans && harmsTourismEnvironmentAndLandscape) || (localCountyOrHigherGovernment && orderedRemovalRelocationOrRetrofitByDeadline)
theorem tourismFacilityRemedyRequired (localCountyOrHigherGovernment orderedRemovalRelocationOrRetrofitByDeadline : Bool) :
    tourismFacilityRemedy true true true localCountyOrHigherGovernment orderedRemovalRelocationOrRetrofitByDeadline = true ↔ localCountyOrHigherGovernment = true ∧ orderedRemovalRelocationOrRetrofitByDeadline = true := by
  simp [tourismFacilityRemedy, Bool.and_eq_true]
example : tourismFacilityRemedy true true true true true = true := by decide
example : tourismFacilityRemedy true true true false true = false := by decide
```

</details>

### [唐山市全民健身条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb)

索引公布日 2006-04-03，施行日 2006-07-01。

> 第八条　每年六月十日所在的周为本市“全民健身周”，在健身周内，市、县（市）区应当开展全民健身宣传教育并结合本地实际举办相关健身活动。

[第 8 条 · 全民健身周 · 查看 Lean 形式化](唐山市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全民健身周。六月十日所在周，市、县（市）区应同时开展宣传教育并举办符合当地实际的健身活动。 -/
def FitnessWeekCompliant (inFitnessWeek localAuthority education localActivity : Bool) : Prop :=
  inFitnessWeek = true ∧ localAuthority = true →
    education = true ∧ localActivity = true

theorem educationAloneInsufficientDuringFitnessWeek :
    ¬ FitnessWeekCompliant true true true false := by
  intro compliant
  exact Bool.noConfusion (compliant ⟨rfl, rfl⟩).2

example : FitnessWeekCompliant true true true true := by
  unfold FitnessWeekCompliant
  decide

example : ¬ FitnessWeekCompliant true true false true := by
  unfold FitnessWeekCompliant
  decide
```

</details>

> 第十一条　市级综合性运动会每四年举办一次，县（市）区综合性运动会每两年举办一次。
> 工人、农民、少数民族、青少年、残疾人等特定人群的市级综合性运动会应当每四年举办一次。
> 乡镇和街道可以根据本地情况不定期举办多种形式的运动会。

[第 11 条 · 综合性运动会定期举办 · 查看 Lean 形式化](唐山市全民健身条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合性运动会定期举办。市级综合性运动会及特定人群市级综合性运动会的周期均为四年，县（市）区综合性运动会的周期为两年。 -/
inductive GamesCategory where
  | city | cityForSpecificGroups | county

def GamesPeriodMatches (category : GamesCategory) (years : Nat) : Prop :=
  match category with
  | .city | .cityForSpecificGroups => years = 4
  | .county => years = 2

theorem cityAndCountyPeriodsDiffer (years : Nat) :
    ¬ (GamesPeriodMatches .city years ∧ GamesPeriodMatches .county years) := by
  intro periods
  have cityPeriod : years = 4 := periods.1
  have countyPeriod : years = 2 := periods.2
  have distinctPeriods : (4 : Nat) ≠ 2 := by decide
  exact distinctPeriods (cityPeriod.symm.trans countyPeriod)

example : GamesPeriodMatches .cityForSpecificGroups 4 := by
  unfold GamesPeriodMatches
  decide

example : ¬ GamesPeriodMatches .county 4 := by
  unfold GamesPeriodMatches
  decide
```

</details>

### [唐山市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第四条　本市养犬实行分区管理。市、县（市、区）、建制镇人民政府所在地的城区以及实行城市化管理的区域为重点管理区，其他区域为一般管理区。一般管理区内人口聚集的特殊区域可以按照重点管理区进行管理。
> 实行养犬重点管理的具体区域范围，由县级公安机关、镇（乡）人民政府向社会公布。

[第 4 条 · 养犬分区管理 · 查看 Lean 形式化](唐山市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬分区管理。政府所在地的城区或实行城市化管理的区域属于重点管理区；一般管理区内人口聚集的特殊区域可以按重点管理区管理 -/
def isKeyDogManagementArea (urbanSeat urbanizedManagement : Bool) : Bool :=
  urbanSeat || urbanizedManagement

def mayApplyKeyDogManagement (urbanSeat urbanizedManagement crowdedSpecialArea : Bool) : Bool :=
  isKeyDogManagementArea urbanSeat urbanizedManagement || crowdedSpecialArea

theorem crowdedSpecialAreaAllowsKeyManagement :
    isKeyDogManagementArea false false = false ∧
      mayApplyKeyDogManagement false false true = true := by decide

example : isKeyDogManagementArea false true = true := by decide
example : mayApplyKeyDogManagement false false true = true := by decide
example : mayApplyKeyDogManagement false false false = false := by decide
```

</details>

> 第三十三条　外埠来本市举办犬类销售、展览、演出等活动的，所携犬只应当具有合法有效的动物检疫合格证明。

[第 33 条 · 外埠犬类活动检疫证明 · 查看 Lean 形式化](唐山市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外埠犬类活动检疫证明。外埠到本市举办犬类活动者携带犬只须具有合法有效的检疫合格证明。 -/
def visitingDogEventCompliance (fromOutsideCity holdsCoveredEvent dogAccompaniesEvent validLawfulQuarantineCertificate : Bool) : Bool :=
  !(fromOutsideCity && holdsCoveredEvent && dogAccompaniesEvent) || (validLawfulQuarantineCertificate)
theorem visitingDogEventComplianceRequired (validLawfulQuarantineCertificate : Bool) :
    visitingDogEventCompliance true true true validLawfulQuarantineCertificate = true ↔ validLawfulQuarantineCertificate = true := by
  simp [visitingDogEventCompliance]
example : visitingDogEventCompliance true true true true = true := by decide
example : visitingDogEventCompliance true true true false = false := by decide
```

</details>

> 第三十四条　因养犬干扰他人正常生活发生纠纷的，当事人可以自行协商解决或者向基层调解组织申请调解，也可以依法向人民法院提起民事诉讼，请求停止侵害、排除妨碍、消除影响或者赔偿损失。

[第 34 条 · 养犬纠纷的处理途径 · 查看 Lean 形式化](唐山市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬纠纷的处理途径。因养犬干扰他人正常生活发生纠纷的，当事人可自行协商、向基层调解组织申请调解或依法起诉 -/
inductive DogDisputeRoute where
  | negotiation
  | grassrootsMediation
  | lawfulCivilSuit

def mayUseDogDisputeRoute (dogDisturbance causedDispute : Bool) :
    DogDisputeRoute → Bool
  | .negotiation | .grassrootsMediation | .lawfulCivilSuit =>
    dogDisturbance && causedDispute

theorem civilSuitDoesNotRequireMediation (dogDisturbance causedDispute : Bool) :
    mayUseDogDisputeRoute dogDisturbance causedDispute .lawfulCivilSuit =
      (dogDisturbance && causedDispute) := rfl

example : mayUseDogDisputeRoute true true .grassrootsMediation = true := by decide
example : mayUseDogDisputeRoute true false .lawfulCivilSuit = false := by decide
```

</details>

> 第三十七条　养犬人违反本条例第八条、第十八条第一款、第二十条、第二十三条、第二十四条、第二十五条第四项、第五项、第三十三条等规定，涉及动物免疫、检疫等行为的，由农业农村部门依据《中华人民共和国动物防疫法》予以处罚；从事犬只养殖、动物诊疗未建立登记档案或者不如实记录信息的，由农业农村部门依据《中华人民共和国动物防疫法》《中华人民共和国畜牧法》的相关规定进行处罚。

[第 37 条 · 养犬违法处罚依据 · 查看 Lean 形式化](唐山市养犬管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬违法处罚依据。动物免疫、检疫等所列违法由农业农村部门依防疫法处罚；未建档或不实记录依防疫法与畜牧法相关规定。 -/
def dogRecordPenaltyBasis (breedingOrVeterinaryWork missingArchive inaccurateRecord : Bool) : Bool :=
  breedingOrVeterinaryWork && (missingArchive || inaccurateRecord)
def dogQuarantinePenaltyBasis (listedViolation concernsImmunizationOrQuarantine : Bool) : Bool :=
  listedViolation && concernsImmunizationOrQuarantine
theorem dogRecordkeepingEnforcement (missingArchive inaccurateRecord : Bool) :
    dogRecordPenaltyBasis true missingArchive inaccurateRecord = true ↔
    missingArchive = true ∨ inaccurateRecord = true := by
  simp [dogRecordPenaltyBasis, Bool.or_eq_true]
example : dogRecordPenaltyBasis true false true = true := by decide
example : dogRecordPenaltyBasis true false false = false := by decide
example : dogQuarantinePenaltyBasis true false = false := by decide
```

</details>

### [唐山市农村公路条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605)

索引公布日 2023-12-05，施行日 2024-01-01。

> 第八条　县道发展规划由县级人民政府交通运输主管部门会同有关部门编制，经本级人民政府批准后，向市人民政府交通运输主管部门备案。
> 乡道、村道发展规划由县级人民政府交通运输主管部门会同有关部门及乡镇人民政府编制，报县级人民政府批准，并向市人民政府交通运输主管部门备案。

[第 8 条 · 发展规划 · 查看 Lean 形式化](唐山市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展规划。按道路等级区分参与编制的主体，三类规划均须县级政府批准后向市级交通运输主管部门备案 -/
inductive RoadLevel where
  | county | township | village

def developmentPlanProcedure (level : RoadLevel) (countyTransportDraft
    consultedDepartments townshipCoDraft countyApproved filedAfterApproval : Bool) : Bool :=
  countyTransportDraft && consultedDepartments && countyApproved && filedAfterApproval &&
    (match level with
    | .county => true
    | .township | .village => townshipCoDraft)

theorem localPlansRequireTownshipParticipation (level : RoadLevel)
    (localRoad : level = .township ∨ level = .village) :
    developmentPlanProcedure level true true false true true = false := by
  rcases localRoad with h | h <;> subst level <;> rfl

example : developmentPlanProcedure .county true true false true true = true := rfl
example : developmentPlanProcedure .village true true true true false = false := rfl
```

</details>

> 第九条　经批准的县道、乡道、村道发展规划需要修改的，修改方案由原编制机关征求有关部门意见后，报原审批机关批准。

[第 9 条 · 规划修改 · 查看 Lean 形式化](唐山市农村公路条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划修改。已获批规划需修改时，由原编制机关征求有关部门意见，再报原审批机关批准 -/
def meetsRevisionProcedure (approvedPlan needsRevision originalDrafter
    consultationBeforeSubmission originalApproverApproved : Bool) : Bool :=
  !(approvedPlan && needsRevision) ||
    (originalDrafter && consultationBeforeSubmission && originalApproverApproved)

theorem revisionRequiresOriginalDrafter (consulted approved : Bool) :
    meetsRevisionProcedure true true false consulted approved = false := rfl

example : meetsRevisionProcedure true true true true true = true := rfl
example : meetsRevisionProcedure true true true false true = false := rfl
example : meetsRevisionProcedure false true false false false = true := rfl
```

</details>

### [唐山市农村集体资产管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98)

索引公布日 2010-10-08，施行日 2010-10-08。

> 第五条　农村集体资产属于该集体经济组织的全体成员集体所有。农村集体经济组织成员对本组织的资产有经营、监督、管理的权利和保护的义务。

[第 5 条 · 集体资产成员权与保护义务 · 查看 Lean 形式化](唐山市农村集体资产管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体资产成员权与保护义务。本组织全体成员集体所有农村集体资产，成员有经营监督管理权并负有保护义务 -/
def rightsAndProtectionDutyOfMember (ruralCollectiveAsset memberOfOwningCollective : Bool) : Bool :=
  ruralCollectiveAsset && memberOfOwningCollective

theorem rightsAndProtectionDutyOfMemberBoundary :
    rightsAndProtectionDutyOfMember true true = true ∧ rightsAndProtectionDutyOfMember true false = false := by decide

example : rightsAndProtectionDutyOfMember true true = true := by decide
example : rightsAndProtectionDutyOfMember true false = false := by decide
```

</details>

> 第九条　农村集体资产所有权的权属纠纷，由当事人协商解决。协商不成的，由当地人民政府协调处理，也可以直接向人民法院提起诉讼，但法律、法规另有规定的除外。

[第 9 条 · 农村集体资产所有权纠纷的一般处理程序 · 查看 Lean 形式化](唐山市农村集体资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体资产所有权纠纷的一般处理程序。当事人通过协商解决，协商不成可由当地人民政府协调处理或直接诉讼，法律、法规另有规定的除外。 -/
inductive AssetDisputeRoute where
  | localGovernmentCoordination
  | directLitigation

def assetDisputeRouteAvailable (negotiationFailed specialRule : Bool)
    (_route : AssetDisputeRoute) : Prop :=
  negotiationFailed = true ∧ specialRule = false

theorem disputeOptionsAfterNegotiationFails (negotiationFailed specialRule : Bool)
    (hFailed : negotiationFailed = true) (hGeneral : specialRule = false) :
    assetDisputeRouteAvailable negotiationFailed specialRule .localGovernmentCoordination ∧
    assetDisputeRouteAvailable negotiationFailed specialRule .directLitigation :=
  ⟨⟨hFailed, hGeneral⟩, ⟨hFailed, hGeneral⟩⟩

example : assetDisputeRouteAvailable true false .directLitigation := by
  unfold assetDisputeRouteAvailable
  decide

example : ¬ assetDisputeRouteAvailable true true .localGovernmentCoordination := by
  unfold assetDisputeRouteAvailable
  decide
```

</details>

> 第三十三条　农村集体经济组织实行集体资产公开制度。承包费、租金、征收、征用土地补偿费、干部补贴、兴办公益事业收费、上级拨付的补贴及其他资产的收支情况，应当以公开栏的形式逐笔如实公布，资产权属变更等重要事项应当随时公布。

[第 33 条 · 农村集体资产公开 · 查看 Lean 形式化](唐山市农村集体资产管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体资产公开。资产收支以公开栏形式逐笔如实公布，资产权属变更等重要事项应当随时公布。 -/
def assetDisclosureCompliant (byPublicBoard itemized accurate importantMatter
    disclosedAsArising : Bool) : Prop :=
  byPublicBoard = true ∧ itemized = true ∧ accurate = true ∧
    (importantMatter = true → disclosedAsArising = true)

theorem importantAssetMatterDisclosure (board itemized accurate timely : Bool)
    (h : assetDisclosureCompliant board itemized accurate true timely) :
    board = true ∧ itemized = true ∧ accurate = true ∧ timely = true :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2 rfl⟩

example : assetDisclosureCompliant true true true true true := by
  unfold assetDisclosureCompliant
  decide

example : ¬ assetDisclosureCompliant true true true true false := by
  unfold assetDisclosureCompliant
  decide

example : ¬ assetDisclosureCompliant true false true false false := by
  unfold assetDisclosureCompliant
  decide
```

</details>

### [唐山市出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0)

索引公布日 2026-07-24，施行日 2026-11-01。

> 第十七条　从事网约车经营的，申请人应当向市交通运输主管部门提出申请，并符合下列条件：
> （一）具有企业法人资格；
> （二）具备符合规定的线上线下服务条件；
> （三）在服务所在地有相应服务机构及服务能力；
> （四）有健全的经营管理、安全生产管理、服务质量保障和投诉举报处理等制度；
> （五）法律、法规和部门规章规定的其他条件。
> 外商投资网约车经营的，除符合上述条件外，还应当符合外商投资相关法律、法规的规定。

[第 17 条 · 网约车经营许可实体条件 · 查看 Lean 形式化](唐山市出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网约车经营许可实体条件。五项一般条件须同时满足，外商投资经营另须符合外商投资规定 -/
def rideHailingConditionsMet (legalPerson services localPresence management otherConditions
    foreignInvested foreignCompliance : Bool) : Bool :=
  legalPerson && services && localPresence && management && otherConditions &&
    (!foreignInvested || foreignCompliance)

theorem foreignInvestmentNeedsCompliance (legalPerson services localPresence management
    otherConditions foreignCompliance : Bool)
    (met : rideHailingConditionsMet legalPerson services localPresence management
      otherConditions true foreignCompliance = true) : foreignCompliance = true := by
  simp [rideHailingConditionsMet, and_assoc] at met
  exact met.2.2.2.2.2

example : rideHailingConditionsMet true true true true true false false = true := by decide
example : rideHailingConditionsMet true true true true true true false = false := by decide
example : rideHailingConditionsMet true true false true true true true = false := by decide
```

</details>

> 第二十四条　网约车自行驶证初始登记起，使用年限达到八年或者行驶里程达到六十万公里的，网络预约出租汽车运输证自动失效，车辆应当退出经营。

[第 24 条 · 网约车运输证自动失效与退出经营 · 查看 Lean 形式化](唐山市出租汽车管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网约车运输证自动失效与退出经营。自初始登记起达到八年或六十万公里即触发失效及退出 -/
def automaticExpiryAndExit (yearsSinceFirstRegistration kilometers : Nat) : Prop :=
  8 ≤ yearsSinceFirstRegistration ∨ 600000 ≤ kilometers

theorem belowBothLimitsToAvoidExit (yearsSinceFirstRegistration kilometers : Nat) :
    ¬ automaticExpiryAndExit yearsSinceFirstRegistration kilometers ↔
      yearsSinceFirstRegistration < 8 ∧ kilometers < 600000 := by
  simp [automaticExpiryAndExit, not_or, Nat.not_le]

example : automaticExpiryAndExit 8 599999 := by
  unfold automaticExpiryAndExit
  decide

example : automaticExpiryAndExit 7 600000 := by
  unfold automaticExpiryAndExit
  decide

example : ¬ automaticExpiryAndExit 7 599999 := by
  unfold automaticExpiryAndExit
  decide
```

</details>

> 第二十九条　在机场、车站、码头、商场、医院、旅游景区、旅游集散地等大型公共场所，由市、县级人民政府规划建设有明显标志的出租汽车专用通道或者候客区域，并负责设施养护、环境卫生、营运秩序、安全生产等。

[第 29 条 · 大型公共地点出租车区 · 查看 Lean 形式化](唐山市出租汽车管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型公共地点出租车区。市县政府在大型公共场所规划建设明显标志专用通道或候客区，并负责养护卫生、秩序安全。 -/
def publicTaxiStandAdministration (coveredMajorPublicVenue municipalOrCountyGovernmentPlansAndBuilds markedLaneOrWaitingArea facilityMaintenance environmentalSanitation operatingOrder workSafety : Bool) : Bool :=
  !(coveredMajorPublicVenue) || (municipalOrCountyGovernmentPlansAndBuilds && markedLaneOrWaitingArea && facilityMaintenance && environmentalSanitation && operatingOrder && workSafety)
theorem publicTaxiStandAdministrationRequired (municipalOrCountyGovernmentPlansAndBuilds markedLaneOrWaitingArea facilityMaintenance environmentalSanitation operatingOrder workSafety : Bool) :
    publicTaxiStandAdministration true municipalOrCountyGovernmentPlansAndBuilds markedLaneOrWaitingArea facilityMaintenance environmentalSanitation operatingOrder workSafety = true ↔ municipalOrCountyGovernmentPlansAndBuilds = true ∧ markedLaneOrWaitingArea = true ∧ facilityMaintenance = true ∧ environmentalSanitation = true ∧ operatingOrder = true ∧ workSafety = true := by
  simp [publicTaxiStandAdministration, Bool.and_eq_true, and_assoc]
example : publicTaxiStandAdministration true true true true true true true = true := by decide
example : publicTaxiStandAdministration true false true true true true true = false := by decide
```

</details>

> 第五十条　本条例自2026年11月1日起施行。

[第 50 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [唐山市地名管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232)

索引公布日 2026-05-29，施行日 2026-09-01。

> 第十条　地名的命名、更名按照下列规定办理：
> （一）行政区划的命名、更名，按照国家有关规定批准。
> （二）村民委员会、居民委员会所在地和自然村的命名、更名，由所在地乡镇人民政府、街道办事处提出申请，报县级人民政府批准。
> （三）城市公园、自然保护地的命名、更名，按照国家有关规定批准。
> （四）不属于《地名管理条例》第十二条第一项规定情形的山、河、海湾、岛礁、滩涂、洼地等自然地理实体的命名、更名，由所在地乡镇人民政府、街道办事处提出申请，报县级人民政府批准；跨县（市、区）行政区域的，由所在地县级人民政府联合提出申请，报市人民政府批准。
> （五）县（市、区）行政区域内的道、路、街、巷、桥梁等的命名、更名，由所在地乡镇人民政府、街道办事处提出申请，报县级人民政府批准；位于路南区、路北区的城镇道、路、街、巷、桥梁等的命名、更名，由所在区人民政府提出申请，报市人民政府批准；跨县（市、区）行政区域的，由所在地县级人民政府联合提出申请，报市人民政府批准。
> （六）穿越城镇建成区的国道、省道等公路，可以根据管理工作需要单独命名、更名。
> （七）具有重要地理方位意义的住宅区、楼宇的命名、更名，由县级人民政府确定的行政主管部门征求民政部门意见后批准；位于路南区、路北区的，由市行政审批部门征求市民政部门意见后批准。
> （八）具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施的命名、更名，应当根据情况征求所在地相关县级以上人民政府的意见，由有关主管部门批准。

[第 10 条 · 第四项自然地理实体命名和更名 · 查看 Lean 形式化](唐山市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项自然地理实体命名和更名。在第四项适用范围内，跨县由所在地县级政府联合申请并报市政府批准，县内由所在地乡镇政府或街道办事处申请并报县级政府批准 -/
inductive FeatureNamingApplicant where
  | localTownOrSubdistrict
  | countiesJointly
  deriving DecidableEq

inductive FeatureNamingApprover where
  | countyGovernment
  | cityGovernment
  deriving DecidableEq

def validFeatureNamingRoute (crossCounty : Bool) (applicant : FeatureNamingApplicant)
    (approver : FeatureNamingApprover) : Prop :=
  if crossCounty then
    applicant = .countiesJointly ∧ approver = .cityGovernment
  else
    applicant = .localTownOrSubdistrict ∧ approver = .countyGovernment

theorem crossCountyUsesCityApproval (applicant : FeatureNamingApplicant)
    (approver : FeatureNamingApprover)
    (h : validFeatureNamingRoute true applicant approver) :
    applicant = .countiesJointly ∧ approver = .cityGovernment := by
  simpa [validFeatureNamingRoute] using h

example : validFeatureNamingRoute true .countiesJointly .cityGovernment := by
  unfold validFeatureNamingRoute
  decide
example : ¬ validFeatureNamingRoute true .localTownOrSubdistrict .countyGovernment := by
  unfold validFeatureNamingRoute
  decide
```

</details>

> 第十四条　下列活动与事项涉及地名时，必须使用标准地名：
> （一）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；
> （二）辞书等工具类以及教材教辅等学习类公开出版物；
> （三）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；
> （四）向社会公开的地图；
> （五）地名标志、交通标志、广告牌匾等标识；
> （六）机关、团体、公共企业事业单位的各种文件；
> （七）法律、法规规定应当使用标准地名的其他情形。

[第 14 条 · 涉及地名的地图及法律法规另有规定的情形 · 查看 Lean 形式化](唐山市地名管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及地名的地图及法律法规另有规定的情形。向社会公开的地图涉及地名时须用标准地名，法律法规另有使用要求时也适用 -/
def mapRequiresStandardNames (mentionsPlace publiclyAccessible otherwiseRequired : Bool) : Bool :=
  mentionsPlace && (publiclyAccessible || otherwiseRequired)

theorem publicMapRequiresStandardNames :
    mapRequiresStandardNames true true false = true := by decide

example : mapRequiresStandardNames true false true = true := by decide
example : mapRequiresStandardNames true false false = false := by decide
example : mapRequiresStandardNames false true false = false := by decide
```

</details>

### [唐山市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32)

索引公布日 2025-06-03，施行日 2025-06-03。

> 第二十七条　列入市人大会议议程的法规议案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规议案的审议即行终止。

[第 27 条 · 市人大议程内法规议案撤回 · 查看 Lean 形式化](唐山市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大议程内法规议案撤回。议案列入市人大会议议程后，在交付表决前由提案人提出撤回，说明理由，经主席团同意并向大会报告的，终止审议。 -/
def deliberationTerminatesOnWithdrawal
    (onAgenda beforeVote proposedWithdrawal reasonsExplained
      presidiumConsented reportedToAssembly : Bool) : Bool :=
  onAgenda && beforeVote && proposedWithdrawal && reasonsExplained &&
    presidiumConsented && reportedToAssembly

theorem permissionAloneDoesNotTerminateDeliberation
    (onAgenda beforeVote proposedWithdrawal reasonsExplained : Bool) :
    deliberationTerminatesOnWithdrawal
      onAgenda beforeVote proposedWithdrawal reasonsExplained true false = false := by
  simp [deliberationTerminatesOnWithdrawal]

example : deliberationTerminatesOnWithdrawal true true true true true true = true := by decide
example : deliberationTerminatesOnWithdrawal true false true true true true = false := by decide
```

</details>

> 第三十八条　列入常委会会议议程的法规议案经两次常委会会议审议后，需要对有关重大问题进一步研究论证的，经主任会议决定，可以经三次常委会会议审议后再交付表决，其审议程序按照第二次审议程序办理。

[第 38 条 · 常委会法规议案的第三次审议 · 查看 Lean 形式化](唐山市地方立法条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会法规议案的第三次审议。列入常委会会议议程的法规议案经两次会议审议，对重大问题需进一步研究论证且经主任会议决定时，可先作第三次审议再交付表决，第三次审议按第二次审议程序办理。 -/
def thirdReadingAvailable
    (onAgenda majorIssueNeedsFurtherStudy directorMeetingDecided : Bool)
    (completedReadings : Nat) : Bool :=
  onAgenda && decide (completedReadings = 2) &&
    majorIssueNeedsFurtherStudy && directorMeetingDecided

def usesSecondReadingProcedureForThirdReading
    (onAgenda majorIssueNeedsFurtherStudy directorMeetingDecided : Bool)
    (completedReadings : Nat) : Bool :=
  thirdReadingAvailable onAgenda majorIssueNeedsFurtherStudy
    directorMeetingDecided completedReadings

theorem thirdReadingRequiresDirectorMeetingDecision (onAgenda needsStudy : Bool) :
    thirdReadingAvailable onAgenda needsStudy false 2 = false := by
  simp [thirdReadingAvailable]

example : usesSecondReadingProcedureForThirdReading true true true 2 = true := by decide
example : thirdReadingAvailable true true true 1 = false := by decide
```

</details>

### [唐山市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2)

施行日 2013-10-01。

> 第五十九条　村民在乡、村庄规划区内自己原有的宅基地上建设住宅的，应当符合乡规划、村庄规划，不得超出原有宅基地四至范围，不得妨碍相邻权利人的合法权益，并经本村村民委员会或者村民代表会议同意。

[第 59 条 · 原有宅基地建房条件 · 查看 Lean 形式化](唐山市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原有宅基地建房条件。在乡、村庄规划区内于原有宅基地建住宅，须符合相应规划、不越界、不妨碍相邻权利，且村委会或村民代表会议同意 -/
def homesteadHousingComplies
    (fitsPlan withinBoundary respectsNeighborRights committeeAgrees representativesAgree : Bool) :
    Bool :=
  withinBoundary && fitsPlan && respectsNeighborRights &&
    (committeeAgrees || representativesAgree)

theorem exceedingHomesteadBoundaryFails
    (fitsPlan respectsNeighborRights committeeAgrees representativesAgree : Bool) :
    homesteadHousingComplies fitsPlan false respectsNeighborRights
      committeeAgrees representativesAgree = false := by
  rfl

example : homesteadHousingComplies true true true false true = true := by decide
example : homesteadHousingComplies true true true false false = false := by decide
```

</details>

> 第七十一条　监督检查城乡规划实施情况和处理结果，除涉及国家秘密、商业秘密、个人隐私的以外，公众可以查阅。

[第 71 条 · 公众查阅的例外 · 查看 Lean 形式化](唐山市城乡规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众查阅的例外。城乡规划实施的监督检查情况和处理结果可公开查阅，涉及国家秘密、商业秘密或个人隐私的除外 -/
def publicInspectionAllowed (stateSecret tradeSecret personalPrivacy : Bool) : Bool :=
  !(stateSecret || tradeSecret || personalPrivacy)

theorem tradeSecretBarsPublicInspection (stateSecret personalPrivacy : Bool) :
    publicInspectionAllowed stateSecret true personalPrivacy = false := by
  cases stateSecret <;> cases personalPrivacy <;> decide

example : publicInspectionAllowed false false false = true := by decide
example : publicInspectionAllowed false false true = false := by decide
```

</details>

### [唐山市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1)

2020年6月7日通过，2020年9月24日河北省人大常委会批准，2020年9月28日公布。

> 第十二条　新建、改建、扩建的城市供水设施，在投入使用或者与城市公共供水管网系统连接通水前，应当进行清洗消毒，并经具有相应资质的水质检测机构检测合格后，方可投入使用。

[第 12 条 · 全文 · 查看 Lean 形式化](唐山市城市供水用水管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsPrerequisites (cleanedAndDisinfected qualifiedTestPassed : Bool) : Prop :=
  cleanedAndDisinfected = true ∧ qualifiedTestPassed = true

theorem missing_qualified_pass_precludes_readiness (cleanedAndDisinfected : Bool) :
    ¬ meetsPrerequisites cleanedAndDisinfected false := by
  intro meets
  cases meets.2

example : meetsPrerequisites true true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites false true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites true false := by unfold meetsPrerequisites; decide
```

</details>

> 第四十条　本条例所称二次供水是指将集中式供水系统的生活饮用水经贮存、加压或者通过水处理设备采用过滤、吸附、软化、消毒等措施再处理后，由管道输送给用户的供水方式。

[第 40 条 · 二次供水定义 · 查看 Lean 形式化](唐山市城市供水用水管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水定义。集中式供水的生活饮用水经贮存、加压或使用设备再次处理，并经管道输送用户。 -/
def secondaryWaterSupply (centralDrinkingWater stored pressurized retreated pipedToUsers : Bool) : Bool :=
  centralDrinkingWater && (stored || pressurized || retreated) && pipedToUsers
theorem secondaryWaterSupplyIff (centralDrinkingWater stored pressurized retreated pipedToUsers : Bool) :
    secondaryWaterSupply centralDrinkingWater stored pressurized retreated pipedToUsers = true ↔
    centralDrinkingWater = true ∧ (stored = true ∨ pressurized = true ∨ retreated = true) ∧
    pipedToUsers = true := by
  simp [secondaryWaterSupply, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]
example : secondaryWaterSupply true false true false true = true := by decide
example : secondaryWaterSupply true false true false false = false := by decide
```

</details>

### [唐山市城市市容和环境卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788)

索引公布日 2025-12-01，施行日 2025-12-01。

> 第二条　本市行政区域内县级以上人民政府所在地的城区市容和环境卫生管理活动，适用本条例。
> 市政府派出机构所辖区域的城市市容和环境卫生管理活动参照本条例执行。
> 建制镇城区，可以参照本条例执行。

[第 2 条 · 三类区域的市容和环境卫生管理活动 · 查看 Lean 形式化](唐山市城市市容和环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类区域的市容和环境卫生管理活动。本市县级以上政府所在地城区直接适用；市政府派出机构所辖区域参照执行；建制镇城区可以参照 -/
inductive ManagementArea where
  | countyLevelOrHigherSeat | cityAgencyJurisdiction | designatedTown
  deriving DecidableEq

inductive ApplicationRule where
  | direct | byReference | optionalReference
  deriving DecidableEq

def applicationRule : ManagementArea → ApplicationRule
  | .countyLevelOrHigherSeat => .direct
  | .cityAgencyJurisdiction => .byReference
  | .designatedTown => .optionalReference

theorem distinctApplicationRules :
    applicationRule .countyLevelOrHigherSeat = .direct ∧
    applicationRule .cityAgencyJurisdiction = .byReference ∧
    applicationRule .designatedTown = .optionalReference := by decide

example : applicationRule .designatedTown = .optionalReference := by decide
example : applicationRule .cityAgencyJurisdiction ≠ .optionalReference := by decide
```

</details>

> 第三十条　垃圾和粪便处理，逐步采用先进技术和科学管理办法，消灭废弃物中的病菌、病毒、寄生虫卵，防止蚊蝇孳生和鼠类繁殖。综合利用时防止产生二次污染。

[第 30 条 · 垃圾粪便综合利用责任 · 查看 Lean 形式化](唐山市城市市容和环境卫生条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾粪便综合利用责任。处理须逐步采用先进管理实现卫生目标，综合利用时防止二次污染。 -/
def municipalWasteReuseCompliance (comprehensiveReuse secondaryPollutionPrevented : Bool) : Bool :=
  !(comprehensiveReuse) || (secondaryPollutionPrevented)
theorem municipalWasteReuseComplianceRequired (secondaryPollutionPrevented : Bool) :
    municipalWasteReuseCompliance true secondaryPollutionPrevented = true ↔ secondaryPollutionPrevented = true := by
  simp [municipalWasteReuseCompliance]
example : municipalWasteReuseCompliance true true = true := by decide
example : municipalWasteReuseCompliance true false = false := by decide
```

</details>

> 第三十七条　土地出让前，自然资源和规划主管部门应当按照详细规划，在规划条件中注明应当设置的环境卫生设施。
> 新建、改建、扩建项目，由开发建设单位按照标准配套建设环境卫生设施。

[第 37 条 · 新建、改建、扩建项目的配建设施 · 查看 Lean 形式化](唐山市城市市容和环境卫生条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建项目的配建设施。开发建设单位应按标准配套建设环境卫生设施 -/
inductive ProjectKind where
  | newConstruction | renovation | expansion | other
  deriving DecidableEq

def requiresStandardFacilities : ProjectKind → Bool
  | .newConstruction | .renovation | .expansion => true
  | .other => false

theorem listedProjectsRequireFacilities (project : ProjectKind)
    (listed : project ≠ .other) : requiresStandardFacilities project = true := by
  cases project <;> simp_all [requiresStandardFacilities]

example : requiresStandardFacilities .expansion = true := by decide
example : requiresStandardFacilities .other = false := by decide
```

</details>

### [唐山市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1)

索引公布日 2023-12-05，施行日 2024-01-01。

> 第三十四条　单位或者个人违反本条例有关规定的，由县级以上人民政府城市绿化行政主管部门予以处罚。
> 建制镇规划区内的单位或者个人，违反本条例有关规定的，可以由建制镇人民政府予以处罚。

[第 34 条 · 第二款 · 查看 Lean 形式化](唐山市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。单位或者个人在建制镇规划区内违反本条例有关规定的，可以由建制镇人民政府处罚 -/
def townMayPenalize (inTownPlanningArea violatesRegulation : Bool) : Bool :=
  inTownPlanningArea && violatesRegulation

theorem townPowerRequiresPlanningArea (violatesRegulation : Bool) :
    townMayPenalize false violatesRegulation = false := by
  simp [townMayPenalize]

example : townMayPenalize true true = true := by decide
example : townMayPenalize true false = false := by decide
```

</details>

> 第三十七条　违反本条例第十七条规定的，责令限期改正；城市绿化工程设计委托不具有相应资质的单位设计的，对项目建设单位处该绿化工程设计费百分之五以上百分之十以下的罚款。

[第 37 条 · 分号后的罚款规定 · 查看 Lean 形式化](唐山市城市绿化管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分号后的罚款规定。委托无相应资质单位设计城市绿化工程的，对项目建设单位处设计费百分之五以上百分之十以下罚款 -/
def designFineAuthorized (entrustedUnqualifiedFirm : Bool)
    (designFee fine : Nat) : Prop :=
  entrustedUnqualifiedFirm = true ∧ 5 * designFee ≤ 100 * fine ∧
    100 * fine ≤ 10 * designFee

theorem fineAtLowerBound (designFee fine : Nat)
    (h : 100 * fine = 5 * designFee) :
    designFineAuthorized true designFee fine := by
  refine ⟨rfl, Nat.le_of_eq h.symm, ?_⟩
  rw [h]
  exact Nat.mul_le_mul_right designFee (by decide)

example : designFineAuthorized true 1000 100 := by
  unfold designFineAuthorized
  decide

example : ¬ designFineAuthorized true 1000 101 := by
  unfold designFineAuthorized
  decide
```

</details>

### [唐山市大气污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e)

索引公布日 2021-04-06，施行日 2021-04-06。

> 第七条　在本市注册登记或者本市区域外转入登记的机动车，应当符合机动车大气污染物排放标准。对不属于国家规定排放污染免检范围的新购置机动车，办理注册登记前，应当进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记手续。
> 对本市新注册登记或者转入的重型柴油车、重型燃气车应当按照规定安装远程排放管理车载终端，并与市生态环境主管部门联网。未按照规定安装远程排放管理车载终端并联网的，由生态环境主管部门责令改正，并处每辆车五千元罚款。
> 任何单位和个人不得擅自干扰远程排放管理车载终端的功能或者删除、修改远程排放管理车载终端中存储、处理、传输的数据，违反本规定的，由生态环境主管部门责令改正，并处每辆车五千元罚款。

[第 7 条 · 第一款新购机动车首次登记的排放检验 · 查看 Lean 形式化](唐山市大气污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款新购机动车首次登记的排放检验。本市办理注册登记前，非国家免检范围的新购机动车须排放检验，不合格的不得办理登记。 -/
def preRegistrationTestRequired (newlyPurchased nationallyExempt : Bool) : Bool :=
  newlyPurchased && !nationallyExempt

def refuseForFailedTest (newlyPurchased nationallyExempt failedTest : Bool) : Bool :=
  preRegistrationTestRequired newlyPurchased nationallyExempt && failedTest

theorem exemptionChangesInspectionRefusal :
    refuseForFailedTest true false true = true ∧ refuseForFailedTest true true true = false := by
  decide

example : refuseForFailedTest true false false = false := by decide
example : preRegistrationTestRequired true false = true := by decide
```

</details>

> 第十七条　各县（市、区）、开发区（管理区）生态环境分局依据法律、法规、规章的规定，对本行政区域内生态环境违法行为实施行政处罚。

[第 17 条 · 生态环境分局行政处罚权限 · 查看 Lean 形式化](唐山市大气污染防治若干规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境分局行政处罚权限。县市区及开发区管理区生态环境分局对辖区生态环境违法行为依法处罚 -/
def localEnvironmentalPenaltyCompetence (coveredEnvironmentalBranch withinTerritory environmentalViolation legalBasisForPenalty : Bool) : Bool :=
  coveredEnvironmentalBranch && withinTerritory && environmentalViolation && legalBasisForPenalty

theorem localEnvironmentalPenaltyCompetenceBoundary :
    localEnvironmentalPenaltyCompetence true true true true = true ∧ localEnvironmentalPenaltyCompetence true true true false = false := by decide

example : localEnvironmentalPenaltyCompetence true true true true = true := by decide
example : localEnvironmentalPenaltyCompetence true true true false = false := by decide
```

</details>

> 第十八条　生态环境主管部门在依法查处违法行为过程中，发现违法事实涉及的金额、违法事实的情节、违法事实造成的后果等，符合刑法及相关司法解释规定的刑事立案追诉标准，依法需要追究相关人员刑事责任的，应当向公安机关移送，不得以行政处罚代替移送。
> 在向公安机关移送涉嫌犯罪案件前已经作出的警告、罚款、责令停产停业，暂扣或者吊销许可证、营业执照等行政处罚决定的，不停止执行。

[第 18 条 · 第二款移送前行政处罚决定的继续执行 · 查看 Lean 形式化](唐山市大气污染防治若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款移送前行政处罚决定的继续执行。在移送涉嫌犯罪案件前已经作出的本款所列行政处罚决定，不因案件移送停止执行。 -/
def continuesUnderReferralRule (referred issuedBeforeReferral listedSanction : Bool) : Bool :=
  referred && issuedBeforeReferral && listedSanction

theorem referralPreservesPriorListedSanction :
    continuesUnderReferralRule true true true = true ∧
    continuesUnderReferralRule true false true = false := by
  decide

example : continuesUnderReferralRule true true false = false := by decide
example : continuesUnderReferralRule false true true = false := by decide
```

</details>

### [唐山市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee)

索引公布日 2020-09-28，施行日 2021-01-01。

> 第十一条　工业文化遗存的所有权人、管理人或者使用人可以向工业和信息化主管部门申报工业遗产。

[第 11 条 · 工业遗产申报主体 · 查看 Lean 形式化](唐山市工业遗产保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产申报主体。工业文化遗存的所有权人、管理人或者使用人可以向工业和信息化主管部门申报工业遗产 -/
def mayApplyForHeritage (owner manager user : Bool) : Bool :=
  owner || manager || user

theorem userMayApplyWithoutOwnershipOrManagement {user : Bool}
    (eligible : mayApplyForHeritage false false user = true) :
    user = true := by
  simpa [mayApplyForHeritage] using eligible

example : mayApplyForHeritage false false true = true := by decide
example : mayApplyForHeritage false false false = false := by decide
```

</details>

> 第十四条　工业遗产集中成片、具有一定规模、工业风貌保存完整、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域，可以由市人民政府列为工业遗产保护区，进行整体保护与利用。

[第 14 条 · 工业遗产保护区的区域条件 · 查看 Lean 形式化](唐山市工业遗产保护与利用条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产保护区的区域条件。工业遗产集中成片、具有一定规模、工业风貌保存完整、能反映典型工业风貌特色且有较高历史价值时，市人民政府可以将区域列为保护区 -/
def meetsHeritageAreaCriteria
    (clustered sufficientScale intact representative historicalValue : Bool) : Bool :=
  clustered && sufficientScale && intact && representative && historicalValue

theorem historicalValueCompletesAreaCriteria (historicalValue : Bool) :
    meetsHeritageAreaCriteria true true true true historicalValue = historicalValue := by
  rfl

example : meetsHeritageAreaCriteria true true true true true = true := by decide
example : meetsHeritageAreaCriteria true true false true true = false := by decide
```

</details>

### [唐山市市政工程设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782)

索引公布日 2025-12-01，施行日 2025-12-01。

> 第三十一条　从事工业、建筑、餐饮、医疗等活动的单位或者个体工商户向城镇排水设施排水的，应当持有关排水资料、图纸和自然资源和规划部门的批准文件，到行政审批部门办理污水排入排水管网许可，并按照有关规定交纳污水处理费等费用。行政审批部门应当将办理信息推送至市政工程设施主管部门。

[第 31 条 · 规定范围内的排水户办理许可和缴费 · 查看 Lean 形式化](唐山市市政工程设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定范围内的排水户办理许可和缴费。排水户须持排水资料、图纸和规划批准文件向行政审批部门办理许可，并按规定缴费 -/
def dischargeAdministration (covered materials drawings planningApproval permit fees : Bool) : Bool :=
  !covered || (materials && drawings && planningApproval && permit && fees)

theorem missingPlanningApprovalPreventsCompliance (materials drawings permit fees : Bool) :
    dischargeAdministration true materials drawings false permit fees = false := by
  simp [dischargeAdministration]

example : dischargeAdministration true true true true true true = true := by decide
example : dischargeAdministration true true false true true true = false := by decide
```

</details>

> 第三十三条　使用城市排水、防洪设施的单位或者个人，因使用不当或者水质超标造成城市排水、防洪设施损坏或者堵塞的，维修费用由责任者承担。

[第 33 条 · 设施使用者承担维修费用的触发条件 · 查看 Lean 形式化](唐山市市政工程设施管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施使用者承担维修费用的触发条件。设施使用不当或水质超标，且该行为造成设施损坏或堵塞时，由责任者承担维修费用 -/
def bearsRepairCost (facilityUser misuse excessQuality causation damage blockage : Bool) : Bool :=
  facilityUser && (misuse || excessQuality) && causation && (damage || blockage)

theorem noResultPrecludesRepairCost (user misuse excessQuality causation : Bool) :
    bearsRepairCost user misuse excessQuality causation false false = false := by
  simp [bearsRepairCost]

example : bearsRepairCost true false true true false true = true := by decide
example : bearsRepairCost true true false false true false = false := by decide
```

</details>

### [唐山市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f)

施行日 2010-09-15。

> 第八条　志愿者应当具备相应的民事行为能力，参加与其年龄、智力、身体、技能等状况相适应的志愿服务活动。

[第 8 条 · 志愿服务参与条件 · 查看 Lean 形式化](唐山市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务参与条件。志愿者应具备相应民事行为能力，参加与年龄、智力、身体、技能等状况相适应的志愿服务活动 -/
structure VolunteerFit where
  requisiteCivilCapacity : Bool
  ageSuitable : Bool
  cognitionSuitable : Bool
  physicallySuitable : Bool
  skillsSuitable : Bool
  otherCircumstancesSuitable : Bool

def satisfiesParticipationConditions (fit : VolunteerFit) : Bool :=
  fit.requisiteCivilCapacity && fit.ageSuitable && fit.cognitionSuitable &&
    fit.physicallySuitable && fit.skillsSuitable && fit.otherCircumstancesSuitable

theorem unsuitableSkillsFailParticipationConditions (fit : VolunteerFit)
    (h : fit.skillsSuitable = false) : satisfiesParticipationConditions fit = false := by
  simp [satisfiesParticipationConditions, h]

example : satisfiesParticipationConditions ⟨true, true, true, true, true, true⟩ = true := by decide
example : satisfiesParticipationConditions ⟨false, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第三十二条　志愿者根据志愿服务组织的安排，在开展服务期间，造成服务对象或者第三人损害的，有关的志愿服务组织应当依照法律规定承担相应的民事责任，但志愿服务组织与服务对象另有约定的除外。
> 志愿者有故意或者重大过失的，志愿服务组织承担民事责任后有权向志愿者追偿。

[第 32 条 · 民事责任及追偿 · 查看 Lean 形式化](唐山市志愿服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事责任及追偿。按志愿服务组织安排开展服务期间致服务对象或第三人损害的，除组织与服务对象另有约定外，组织依法承担相应民事责任；志愿者有故意或重大过失的，组织承担责任后有权追偿 -/
def triggersOrganizationLiability
    (arrangedByOrganization duringService harmsRecipient harmsThirdParty
      separateAgreementWithRecipient : Bool) : Bool :=
  arrangedByOrganization && duringService && (harmsRecipient || harmsThirdParty) &&
    !separateAgreementWithRecipient

def maySeekRecourse (organizationBoreCivilLiability intent grossNegligence : Bool) : Bool :=
  organizationBoreCivilLiability && (intent || grossNegligence)

theorem grossNegligenceAllowsRecourseAfterLiability (intent : Bool) :
    maySeekRecourse true intent true = true := by
  simp [maySeekRecourse]

example : triggersOrganizationLiability true true false true false = true := by decide
example : triggersOrganizationLiability true true true false true = false := by decide
example : maySeekRecourse true false true = true := by decide
example : maySeekRecourse false true true = false := by decide
```

</details>

### [唐山市截瘫疗养院保护利用条例](https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001)

索引公布日 2022-03-30，施行日 2022-05-01。

> 第十二条　任何公民、法人、其他组织都有依法保护截瘫疗养院的义务，有权对破坏截瘫疗养院的各类违法行为进行劝阻、举报。

[第 12 条 · 对破坏截瘫疗养院的违法行为的劝阻、举报权 · 查看 Lean 形式化](唐山市截瘫疗养院保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对破坏截瘫疗养院的违法行为的劝阻、举报权。公民、法人、其他组织均可劝阻和举报符合该条的行为 -/
inductive ProtectionParty where
  | citizen
  | legalPerson
  | otherOrganization
  | outsideListedGroups

inductive ProtectionResponse where
  | discourage
  | report

def protectionResponseAllowed (party : ProtectionParty) (_response : ProtectionResponse)
    (damagesSite unlawful : Bool) : Bool :=
  match party with
  | .citizen | .legalPerson | .otherOrganization => damagesSite && unlawful
  | .outsideListedGroups => false

theorem all_listed_parties_may_discourage_and_report (party : ProtectionParty)
    (listed : party ≠ .outsideListedGroups) :
    protectionResponseAllowed party .discourage true true = true ∧
    protectionResponseAllowed party .report true true = true := by
  cases party <;> simp_all [protectionResponseAllowed]

example : protectionResponseAllowed .otherOrganization .report true true = true := by decide
example : protectionResponseAllowed .citizen .discourage true false = false := by decide
```

</details>

> 第十八条　对擅自损坏、迁移或者拆除截瘫疗养院建筑物的，或者擅自改变其内部主要结构、布局和装饰，以及外部主要造型、饰面材料和色彩等特有风貌的，或者在其建筑上刻划、涂污的，由市自然资源和规划部门依照《历史文化名城名镇名村保护条例》的规定进行处罚。

[第 18 条 · 市自然资源和规划部门处罚的列举行为 · 查看 Lean 形式化](唐山市截瘫疗养院保护利用条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市自然资源和规划部门处罚的列举行为。擅自损坏、迁移、拆除、改变特有风貌，以及在建筑上刻划、涂污，适用该条规定的处罚机关 -/
inductive BuildingConduct where
  | damage
  | relocate
  | demolish
  | alterDistinctiveFeatures
  | carveOrDeface

inductive HeritagePenaltyAuthority where
  | municipalNaturalResourcesAndPlanning
  deriving DecidableEq

def heritagePenaltyAuthority (conduct : BuildingConduct) (unauthorized : Bool) :
    Option HeritagePenaltyAuthority :=
  match conduct with
  | .carveOrDeface => some .municipalNaturalResourcesAndPlanning
  | .damage | .relocate | .demolish | .alterDistinctiveFeatures =>
      if unauthorized then some .municipalNaturalResourcesAndPlanning else none

theorem graffiti_triggers_without_unauthorized_flag (unauthorized : Bool) :
    heritagePenaltyAuthority .carveOrDeface unauthorized =
      some .municipalNaturalResourcesAndPlanning := rfl

example : heritagePenaltyAuthority .relocate true =
    some .municipalNaturalResourcesAndPlanning := by decide
example : heritagePenaltyAuthority .alterDistinctiveFeatures false = none := by decide
```

</details>

### [唐山市房地产交易管理条例](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538)

索引公布日 2021-04-06，施行日 2021-04-06。

> 第八条　下列房地产不得转让：
> （一）以出让方式取得土地使用权，未支付全部土地使用权出让金的；
> （二）司法机关、行政机关依法裁定、决定查封或者以其他形式限制房地产权利的；
> （三）依法收回土地使用权的；
> （四）共有房地产，未经其他共有人书面同意的；
> （五）权属有争议的；
> （六）未依法登记的；
> （七）不符合交易条件的保障性住房；
> （八）法律、法规规定禁止转让的其他情形。

[第 8 条 · 第一项和第四项转让限制 · 查看 Lean 形式化](唐山市房地产交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项和第四项转让限制。出让取得的土地使用权须缴清出让金，共有房地产须取得其他共有人书面同意 -/
def transferBarUnderItemsOneAndFour
    (landUseRightGranted premiumPaidInFull coOwned writtenConsent : Bool) : Bool :=
  (landUseRightGranted && !premiumPaidInFull) || (coOwned && !writtenConsent)

theorem payment_does_not_cure_missing_consent (landUseRightGranted : Bool) :
    transferBarUnderItemsOneAndFour landUseRightGranted true true false = true := by
  simp [transferBarUnderItemsOneAndFour]

example : transferBarUnderItemsOneAndFour true false false false = true := by decide
example : transferBarUnderItemsOneAndFour true true true true = false := by decide
```

</details>

> 第十三条　商品房销售包括预售和现售，鼓励和推行现售。

[第 13 条 · 商品房销售方式与现售鼓励 · 查看 Lean 形式化](唐山市房地产交易管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品房销售方式与现售鼓励。商品房销售包括预售和现售，条文鼓励推行现售 -/
def commercialHousingSale (commercialHousing presale completedHousingSale : Bool) : Bool :=
  commercialHousing && (presale || completedHousingSale)

theorem commercialHousingSaleBoundary :
    commercialHousingSale true true true = true ∧ commercialHousingSale false true true = false := by decide

example : commercialHousingSale true true true = true := by decide
example : commercialHousingSale false true true = false := by decide
```

</details>

> 第三十九条　出租住房的，应当以原设计的房间为最小出租单位，人均租住建筑面积不得低于所在地人民政府规定的最低标准，厨房、卫生间、阳台和地下储藏室不得出租供人员居住。

[第 39 条 · 住房出租单元、面积和用途条件 · 查看 Lean 形式化](唐山市房地产交易管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住房出租单元、面积和用途条件。以原设计房间为最小单位，人均面积达到地方最低标准，排除厨房、卫生间、阳台和地下储藏室供人居住 -/
inductive RentalSpace where
  | other | kitchen | bathroom | balcony | undergroundStorage

def residentialUseAllowed : RentalSpace → Bool
  | .other => true
  | _ => false

def meetsHousingRentalConditions
    (preservesOriginalRooms : Bool) (areaPerPerson minimumArea : Nat)
    (space : RentalSpace) : Bool :=
  preservesOriginalRooms && decide (minimumArea ≤ areaPerPerson) &&
    residentialUseAllowed space

theorem minimum_area_is_inclusive (minimumArea : Nat) :
    meetsHousingRentalConditions true minimumArea minimumArea .other = true := by
  simp [meetsHousingRentalConditions, residentialUseAllowed]

example : meetsHousingRentalConditions true 10 10 .other = true := by decide
example : meetsHousingRentalConditions true 9 10 .other = false := by decide
example : meetsHousingRentalConditions true 12 10 .balcony = false := by decide
example : meetsHousingRentalConditions false 12 10 .other = false := by decide
```

</details>

### [唐山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9)

索引公布日 2021-04-06，施行日 2021-04-06。

> 第二十条　乡（镇）人民政府、街道办事处和居民委员会、村民委员会应当将文明行为促进工作纳入各自工作日程，制定文明行为公约或者文明行为规范，推动基层精神文明建设。

[第 20 条 · 基层主体的工作日程和文明行为规范 · 查看 Lean 形式化](唐山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层主体的工作日程和文明行为规范。乡镇政府、街道办事处、居委会和村委会均应纳入工作日程并制定公约或行为规范。 -/
inductive GrassrootsActor where
  | townshipGovernment | subdistrictOffice | residentsCommittee | villagersCommittee | other

def grassrootsRequirementsMet (actor : GrassrootsActor)
    (onAgenda conventionAdopted codeAdopted : Bool) : Bool :=
  match actor with
  | .townshipGovernment | .subdistrictOffice | .residentsCommittee | .villagersCommittee =>
      onAgenda && (conventionAdopted || codeAdopted)
  | .other => true

theorem adoptingBothDoesNotReplaceAgenda (actor : GrassrootsActor)
    (covered : actor ≠ .other) :
    grassrootsRequirementsMet actor false true true = false := by
  cases actor <;> simp_all [grassrootsRequirementsMet]

example : grassrootsRequirementsMet .villagersCommittee true false true = true := by decide
example : grassrootsRequirementsMet .residentsCommittee true false false = false := by decide
```

</details>

> 第四十一条　违反本条例规定实施不文明行为的，按照本条例的规定予以处罚；本条例没有明确具体处罚规定，其他法律、法规已有规定的，从其规定。
> 行政执法部门作出的处罚决定，作为当事人个人信用信息予以记录。
> 实施本条例规定的不文明行为且拒不执行处罚决定的，有关行政执法部门可以将处罚决定告知违法行为人所在单位或者社区。

[第 41 条 · 处罚依据与告知条件 · 查看 Lean 形式化](唐山市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚依据与告知条件。本条例有具体处罚时优先适用，否则依已有其他法律法规；行政执法处罚决定记入个人信用信息，对规定的不文明行为且拒不执行处罚决定可告知所在单位或社区。 -/
inductive PenaltyBasis where
  | localRegulation | otherLaw
  deriving DecidableEq

def applicablePenaltyBasis (specifiedMisconduct specificLocalPenalty otherRule : Bool) :
    Option PenaltyBasis :=
  if !specifiedMisconduct then none
  else if specificLocalPenalty then some .localRegulation
  else if otherRule then some .otherLaw
  else none

def creditRecordRequired (administrativePenaltyDecision : Bool) : Bool :=
  administrativePenaltyDecision

def mayNotifyEmployerOrCommunity
    (specifiedMisconduct refusesPenaltyDecision : Bool) : Bool :=
  specifiedMisconduct && refusesPenaltyDecision

theorem specificLocalPenaltyTakesPriority (otherRule : Bool) :
    applicablePenaltyBasis true true otherRule = some .localRegulation := rfl

example : applicablePenaltyBasis true false true = some .otherLaw := by decide
example : applicablePenaltyBasis true false false = none := by decide
example : mayNotifyEmployerOrCommunity true true = true := by decide
example : mayNotifyEmployerOrCommunity true false = false := by decide
```

</details>

### [唐山市文物保护管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294)

索引公布日 2012-04-05，施行日 2012-04-05。

> 第五条　鼓励国内外团体、组织和个人资助我市发展文物事业。但不得接受境外人士附带有损我国利益条件的捐赠。

[第 5 条 · 境外人士附条件捐赠 · 查看 Lean 形式化](唐山市文物保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 境外人士附条件捐赠。捐赠同时来自境外人士且附带有损我国利益的条件时，触发本条的禁止接受规则。 -/
def donationBarred (foreignDonor harmfulCondition : Bool) : Bool :=
  foreignDonor && harmfulCondition

theorem foreignDonationWithoutHarmNotBarred :
    donationBarred true false = false := by rfl

example : donationBarred true true = true := by decide
example : donationBarred false true = false := by decide
```

</details>

> 第十二条　施工单位或者个人施工中，发现文物应当及时向当地文化行政管理部门报告，并负责保护文物和现场。出土的所有文物应当交文化行政管理部门，任何单位和个人不得占有、藏匿、买卖或者赠送。

[第 12 条 · 施工中发现文物及出土文物交接 · 查看 Lean 形式化](唐山市文物保护管理办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工中发现文物及出土文物交接。对施工中发现文物的情形，检查及时报告并保护文物及现场，另对出土文物要求全部移交。 -/
def constructionDiscoveryRequirements
    (timelyReport protectsRelic protectsSite excavated allTransferred : Bool) : Bool :=
  timelyReport && protectsRelic && protectsSite && (!excavated || allTransferred)

theorem siteProtectionRequiredAfterDiscovery (excavated allTransferred : Bool) :
    constructionDiscoveryRequirements true true false excavated allTransferred = false := by
  rfl

example : constructionDiscoveryRequirements true true true true true = true := by decide
example : constructionDiscoveryRequirements true true true true false = false := by decide
```

</details>

> 第十七条　国内外电影、电视摄制单位利用文物作为场景拍摄影、视片，必须提前一个月提出申请，并附具体拍摄计划。经市文化行政管理部门审核同意，报省文物行政管理部门批准后，与文物保管机构签订协议，拍摄时，不得超越批准范围，不得把文物作为影、视片的道具。

[第 17 条 · 利用文物作为影视拍摄场景 · 查看 Lean 形式化](唐山市文物保护管理办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用文物作为影视拍摄场景。检查提前至少一月申请、提交具体拍摄计划、市级审核同意、省级批准、签订协议以及拍摄范围和用途限制。 -/
def relicFilmingRequirements (monthsAhead : Nat)
    (hasPlan cityAssent provincialApproval agreement withinScope relicUsedAsProp : Bool) : Bool :=
  decide (1 ≤ monthsAhead) && hasPlan && cityAssent && provincialApproval &&
    agreement && withinScope && !relicUsedAsProp

theorem usingRelicAsPropFailsFilmingRequirements (monthsAhead : Nat) :
    relicFilmingRequirements monthsAhead true true true true true true = false := by
  unfold relicFilmingRequirements
  simp

example : relicFilmingRequirements 1 true true true true true false = true := by decide
example : relicFilmingRequirements 0 true true true true true false = false := by decide
```

</details>

### [唐山市档案工作管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18)

索引公布日 1998-11-18。

> 第三条　本办法所称档案，是指单位和个人在政治、军事、经济、科学、技术、教育、文化、宗教等活动中直接形成的对国家和社会具有保存价值的各种文字、数字、符号、图表、声像等形式的历史记录。

[第 3 条 · 档案定义 · 查看 Lean 形式化](唐山市档案工作管理办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案定义。档案须为单位或个人活动中直接形成且对国家和社会具有保存价值的历史记录 -/
def archiveRecord (unit individual direct valuable historical : Bool) : Bool :=
  (unit || individual) && direct && valuable && historical

theorem valuablePersonalRecordQualifies : archiveRecord false true true true true = true := by decide

example : archiveRecord false true true true true = true := by decide
example : archiveRecord true false false true true = false := by decide
```

</details>

> 第十一条　国家机关、社会团体、国有企业、事业单位和国有控股企业形成的档案归国家所有。
> 非国家所有组织的档案归该组织所有，国家另有规定的除外。
> 公民在非职务活动中形成的档案或者通过继承、受赠等合法方式获得的档案归个人所有。

[第 11 条 · 非国家所有组织形成的档案 · 查看 Lean 形式化](唐山市档案工作管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国家所有组织形成的档案。非国家所有组织形成的档案原则上归该组织所有，国家另有规定时适用例外 -/
def organizationOwnershipDefault (nonStateOrganization formedArchive specialRule : Bool) : Bool :=
  nonStateOrganization && formedArchive && !specialRule

theorem specialRuleDefeatsOrganizationDefault :
    organizationOwnershipDefault true true true = false := rfl

example : organizationOwnershipDefault true true false = true := rfl
example : organizationOwnershipDefault true false false = false := rfl
```

</details>

> 第十四条　集体所有和个人所有的对国家和社会具有保存价值或者应当保密的档案，因档案所有者保管条件恶劣，可能导致损毁的，经档案行政管理部门批准，可以由综合档案馆代为保存。

[第 14 条 · 综合档案馆代保存集体或个人档案 · 查看 Lean 形式化](唐山市档案工作管理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合档案馆代保存集体或个人档案。档案须具有保存价值或应当保密，并因保管条件恶劣可能损毁，且经档案行政管理部门批准，综合档案馆才可代为保存 -/
def substituteCustody (collectiveOrPrivate valuable confidential poorStorage damageRisk approved : Bool) : Bool :=
  collectiveOrPrivate && (valuable || confidential) && poorStorage && damageRisk && approved

theorem confidentialArchiveMayBeDeposited :
    substituteCustody true false true true true true = true := rfl

example : substituteCustody true true false true true true = true := rfl
example : substituteCustody true true true true true false = false := rfl
```

</details>

> 第二十三条　中外合资企业、中外合作企业对中方原有档案的利用，由双方在协议（合同）中约定。

[第 23 条 · 中方原有档案利用 · 查看 Lean 形式化](唐山市档案工作管理办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中方原有档案利用。中外合资或中外合作企业利用中方原有档案时，由双方在协议或合同中约定 -/
def bilateralAgreementRequired (joint cooperative existingChineseArchives : Bool) : Bool :=
  (joint || cooperative) && existingChineseArchives

theorem cooperativeUseByAgreement : bilateralAgreementRequired false true true = true := by decide

example : bilateralAgreementRequired false true true = true := by decide
example : bilateralAgreementRequired true false false = false := by decide
```

</details>

### [唐山市水利工程管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647)

索引公布日 2012-04-05，施行日 2012-04-05。

> 第二十一条　国家或者集体所有的小型水利工程，按照所有权和使用权相分离的原则，可以依法有偿转让或租赁、承包。

[第 21 条 · 小型水利工程的使用权安排 · 查看 Lean 形式化](唐山市水利工程管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型水利工程的使用权安排。在所有权和使用权分离原则下，国家或集体所有的小型水利工程可以依法有偿转让、租赁或承包。 -/
inductive WaterArrangement where
  | compensatedTransfer
  | lease
  | contract
  deriving DecidableEq

def waterArrangementAllowed (small stateOwned collectivelyOwned lawful separatesRights : Bool)
    (_arrangement : WaterArrangement) : Prop :=
  small = true ∧ (stateOwned = true ∨ collectivelyOwned = true) ∧
    lawful = true ∧ separatesRights = true

theorem water_arrangement_requires_eligible_owner_and_scale
    (small stateOwned collectivelyOwned lawful separatesRights : Bool) (arrangement : WaterArrangement)
    (h : waterArrangementAllowed small stateOwned collectivelyOwned lawful separatesRights arrangement) :
    small = true ∧ (stateOwned = true ∨ collectivelyOwned = true) :=
  ⟨h.1, h.2.1⟩

example : waterArrangementAllowed true false true true true .lease := by
  unfold waterArrangementAllowed
  decide
example : ¬ waterArrangementAllowed true false false true true .contract := by
  unfold waterArrangementAllowed
  decide
```

</details>

> 第三十条　当事人对行政处罚决定不服的，可依法申请复议，或者提起诉讼。逾期不申请复议或者不向人民法院起诉、又不履行处罚决定的，由作出处罚决定的机关申请人民法院执行。

[第 30 条 · 行政救济和执行 · 查看 Lean 形式化](唐山市水利工程管理办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政救济和执行。对行政处罚不服可依法申请复议或提起诉讼。逾期未寻求救济且未履行时，由作出处罚决定的机关申请法院执行。 -/
def waterEnforcementApplies (deadlinePassed reviewFiled suitFiled complied : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !complied

theorem compliance_blocks_water_enforcement (deadlinePassed reviewFiled suitFiled : Bool) :
    waterEnforcementApplies deadlinePassed reviewFiled suitFiled true = false := by
  simp [waterEnforcementApplies]

example : waterEnforcementApplies true false false false = true := by decide
example : waterEnforcementApplies false false false false = false := by decide
```

</details>

### [唐山市消防车通道管理规定](https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b)

索引公布日 2024-07-29，施行日 2024-11-09。

> 第四条　消防救援机构负责督促、指导建筑物的管理使用单位或者住宅区的物业服务人在其管理区域内划设消防车通道标志、标线和设置警示牌，并定期维护，保证鲜明醒目。
> 建立健全消防车通道违法行为举报投诉制度，公布举报投诉方式。依法查处消防车通道相关违法行为，需要查询停放于消防车通道上机动车所有人身份信息和联系方式的，公安机关交通管理部门应当及时提供。
> 对给予警告、罚款、行政拘留等行政处罚的单位和个人，依法将行政处罚中反映信用主体信用状况的信息记入企业信用档案和个人诚信记录，并报送至社会信用信息平台。

[第 4 条 · 第四条第二款第一句 · 查看 Lean 形式化](唐山市消防车通道管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条第二款第一句。消防救援机构建立健全举报投诉制度，并公布举报投诉方式。 -/
def reportingDutyMet (systemEstablished publicationMade : Bool) : Bool :=
  systemEstablished && publicationMade

theorem reportingDutyRequiresSystemAndPublication (systemEstablished publicationMade : Bool)
    (met : reportingDutyMet systemEstablished publicationMade = true) :
    systemEstablished = true ∧ publicationMade = true := by
  exact Bool.and_eq_true_iff.mp met

example : reportingDutyMet true true = true := rfl
example : reportingDutyMet false true = false := rfl
example : reportingDutyMet true false = false := rfl
```

</details>

> 第九条　消防救援机构对下列占用、堵塞、封闭消防车通道，妨碍消防车通行的行为，依照《中华人民共和国消防法》的规定予以处罚：
> （一）在消防车通道上停车或者堆放货物、杂物、垃圾等；
> （二）在消防车通道上设置停车位、构筑物、固定隔离桩等障碍物；
> （三）永久封闭消防车通道，或者采取封闭式管理的消防车通道出入口，在火灾扑救和应急救援时不能立即打开；
> （四）在居民小区、城中村出入口消防车通道上设置路障；
> （五）其他占用、堵塞、封闭消防车通道，妨碍消防车通行的行为。

[第 9 条 · 第九条处罚转致 · 查看 Lean 形式化](唐山市消防车通道管理规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条处罚转致。将行为是否属于本条列举情形及是否妨碍消防车通行作为认定前提；两项俱备时，由消防救援机构依照消防法处罚。 -/
def fireLawPenaltyReferral (listedConduct impedesPassage : Bool) : Bool :=
  listedConduct && impedesPassage

theorem listedConductRequiresImpediment (impedesPassage : Bool)
    (referred : fireLawPenaltyReferral true impedesPassage = true) :
    impedesPassage = true := by
  exact referred

example : fireLawPenaltyReferral true true = true := rfl
example : fireLawPenaltyReferral true false = false := rfl
example : fireLawPenaltyReferral false true = false := rfl
```

</details>

### [唐山市港口条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce)

索引公布日 2019-12-06，施行日 2020-01-01。

> 第八条　市海洋口岸和港航行政管理部门负责组织编制港口总体规划。编制港口总体规划应当根据经济社会发展的需要，贯彻“一港双城”战略部署，体现港口可持续发展原则，发挥港口的龙头带动作用，与国土空间规划相衔接，依法保护和合理利用岸线资源，留足港口建设用地，建设世界一流综合贸易大港，实现港产城融合发展。
> 编制港口总体规划应当组织专家论证，征求发展和改革、自然资源和规划、交通运输、铁路、水利、海事等管理部门（机构）、军事机关的意见，并依法进行环境影响评价。

[第 8 条 · 第二款专家论证和环境影响评价 · 查看 Lean 形式化](唐山市港口条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款专家论证和环境影响评价。编制港口总体规划时必须组织专家论证并依法进行环境影响评价，此处仅检查这两项 -/
def completesExpertAndEnvironmentalSteps
    (expertReview lawfulEnvironmentalAssessment : Bool) : Bool :=
  expertReview && lawfulEnvironmentalAssessment

theorem twoPlanningStepsIncludeEnvironmentalReview (expertReview : Bool) :
    completesExpertAndEnvironmentalSteps expertReview false = false := by
  cases expertReview <;> rfl

example : completesExpertAndEnvironmentalSteps true true = true := by decide
example : completesExpertAndEnvironmentalSteps false true = false := by decide
```

</details>

> 第十七条　港口建设项目的安全设施、环境保护设施和职业病防护设施，应当与主体工程同时设计、同时施工、同时投入使用。

[第 17 条 · 港口建设附属设施的同步建设义务 · 查看 Lean 形式化](唐山市港口条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口建设附属设施的同步建设义务。所列附属设施应当与主体工程同时设计、施工和投入使用 -/
def portProjectParallelObligations (portConstructionProject coveredAncillaryFacility simultaneousDesign simultaneousConstruction simultaneousUse : Bool) : Bool :=
  portConstructionProject && coveredAncillaryFacility && simultaneousDesign && simultaneousConstruction && simultaneousUse

theorem portProjectParallelObligationsBoundary :
    portProjectParallelObligations true true true true true = true ∧ portProjectParallelObligations true true true true false = false := by decide

example : portProjectParallelObligations true true true true true = true := by decide
example : portProjectParallelObligations true true true true false = false := by decide
```

</details>

> 第四十一条　港口投资人或者经营人违反本条例规定的行为，《中华人民共和国港口法》及其他有关法律、法规已有法律责任规定的，从其规定。

[第 41 条 · 既有责任规定的适用 · 查看 Lean 形式化](唐山市港口条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有责任规定的适用。港口投资人或者经营人违反本条例且其他有关法律、法规已有法律责任规定时从其规定 -/
def followsExistingLiability
    (portInvestor portOperator violatesRegulation existingLiability : Bool) : Bool :=
  (portInvestor || portOperator) && violatesRegulation && existingLiability

theorem existingLiabilityAppliesToOperatorViolation (portInvestor : Bool) :
    followsExistingLiability portInvestor true true true = true := by
  cases portInvestor <;> rfl

example : followsExistingLiability true false true true = true := by decide
example : followsExistingLiability false true true false = false := by decide
```

</details>

### [唐山市爱国卫生与健康促进条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070)

索引公布日 2024-07-29，施行日 2024-11-01。

> 第六条　每年四月全国爱国卫生月期间，本市集中组织开展环境卫生整治、病媒生物预防控制、健康知识和技能普及等爱国卫生与健康促进活动。
> 对在爱国卫生与健康促进工作中成绩显著的单位和个人，应当依据国家和省、市有关规定给予表彰和奖励。

[第 6 条 · 第二款表彰和奖励 · 查看 Lean 形式化](唐山市爱国卫生与健康促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款表彰和奖励。单位和个人在规定工作中成绩显著的，应依国家和省、市有关规定予以表彰和奖励。 -/
inductive RecognitionRecipient where
  | organization
  | individual
  | other
  deriving DecidableEq

def recognitionRequired (recipient : RecognitionRecipient) (distinguished : Bool) : Bool :=
  distinguished && (decide (recipient = .organization) || decide (recipient = .individual))

theorem recognitionRequiresDistinguishedResults (recipient : RecognitionRecipient) :
    recognitionRequired recipient false = false := by
  simp [recognitionRequired]

example : recognitionRequired .individual true = true := by decide
example : recognitionRequired .organization false = false := by decide
```

</details>

> 第十五条　推动农村卫生户厕、城乡公共厕所和学校、旅游景点、农贸市场、医疗卫生机构、交通场站等重点场所厕所的改造建设，强化运营维护管理和厕所粪污治理，促进人民群众健康文明习惯养成和生活品质提升。
> 公共厕所改造建设应当按照国家有关标准科学设置男女厕位比例。

[第 15 条 · 第二款公共厕所改造建设的厕位比例 · 查看 Lean 形式化](唐山市爱国卫生与健康促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公共厕所改造建设的厕位比例。公共厕所改造建设应按国家有关标准设置男女厕位比例。 -/
def ratioStandardApplies (publicRestroom construction renovation : Bool) : Bool :=
  publicRestroom && (construction || renovation)

theorem eitherPublicRestroomProjectTriggersStandard (construction renovation : Bool) :
    ratioStandardApplies true construction renovation = (construction || renovation) := by
  simp [ratioStandardApplies]

example : ratioStandardApplies true false true = true := by decide
example : ratioStandardApplies false false true = false := by decide
```

</details>

> 第二十一条　加快推进健康村（社区）、健康单位、健康学校、健康家庭等健康细胞建设，全面推进健康乡镇、健康县区、健康城市建设，针对本地居民突出的健康问题，在健康生活、健康环境、健康服务等方面实施重点健康治理项目，开展健康干预行动。

[第 21 条 · 地方健康促进 · 查看 Lean 形式化](唐山市爱国卫生与健康促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方健康促进。推进健康单元和各级地域建设，围绕本地突出健康问题开展生活环境服务治理及干预。 -/
def localHealthPromotion (buildsHealthyCommunityOrganizationsSchoolsAndFamilies buildsHealthyTownshipsCountiesAndCity targetsLocalProminentHealthIssues coversHealthyLivingEnvironmentAndServices implementsInterventions : Bool) : Bool :=
  buildsHealthyCommunityOrganizationsSchoolsAndFamilies && buildsHealthyTownshipsCountiesAndCity && targetsLocalProminentHealthIssues && coversHealthyLivingEnvironmentAndServices && implementsInterventions

theorem localHealthPromotionIff (buildsHealthyCommunityOrganizationsSchoolsAndFamilies buildsHealthyTownshipsCountiesAndCity targetsLocalProminentHealthIssues coversHealthyLivingEnvironmentAndServices implementsInterventions : Bool) :
    localHealthPromotion buildsHealthyCommunityOrganizationsSchoolsAndFamilies buildsHealthyTownshipsCountiesAndCity targetsLocalProminentHealthIssues coversHealthyLivingEnvironmentAndServices implementsInterventions = true ↔ buildsHealthyCommunityOrganizationsSchoolsAndFamilies = true ∧ buildsHealthyTownshipsCountiesAndCity = true ∧ targetsLocalProminentHealthIssues = true ∧ coversHealthyLivingEnvironmentAndServices = true ∧ implementsInterventions = true := by
  simp [localHealthPromotion, Bool.and_eq_true, and_assoc]

example : localHealthPromotion true true true true true = true := by decide
example : localHealthPromotion false true true true true = false := by decide
example : localHealthPromotion true false true true true = false := by decide
example : localHealthPromotion true true false true true = false := by decide
example : localHealthPromotion true true true false true = false := by decide
example : localHealthPromotion true true true true false = false := by decide
```

</details>

### [唐山市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4)

索引公布日 2025-12-01，施行日 2026-03-01。

> 第五十一条　倡导物业服务合同双方当事人实行“点单式”服务，协商约定差异化物业服务事项及收费标准，满足业主多样化的需求，提高物业服务的针对性和有效性。
> 业主和物业服务人在签订物业服务合同时，对空置房收费有约定的从其约定；未约定的，按照公平原则，经业主与物业服务人协商一致，可以适当降低空置房业主的物业服务费。

[第 51 条 · 空置房物业服务收费 · 查看 Lean 形式化](唐山市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 空置房物业服务收费。有约定的从其约定；未约定时，符合公平原则且协商一致方可适当降低 -/
inductive VacancyFeeTreatment where
  | followAgreement
  | reductionPermitted
  | noReductionUnderThisRule
  deriving DecidableEq

def vacancyFeeTreatment (hasAgreement fair mutualConsent : Bool) : VacancyFeeTreatment :=
  if hasAgreement then .followAgreement
  else if fair && mutualConsent then .reductionPermitted
  else .noReductionUnderThisRule

theorem agreedFeeTakesPriority (fair mutualConsent : Bool) :
    vacancyFeeTreatment true fair mutualConsent = .followAgreement := by rfl

example : vacancyFeeTreatment false true true = .reductionPermitted := by decide
example : vacancyFeeTreatment false true false = .noReductionUnderThisRule := by decide
example : vacancyFeeTreatment false false true = .noReductionUnderThisRule := by decide
```

</details>

> 第六十条　发生下列情形的，物业服务人应当退出物业管理区域，并按照第五十八条规定履行交接义务：
> （一）经人民法院判决或者仲裁机构裁决物业服务人应当退出的；
> （二）物业服务人营业执照被依法吊销的；
> （三）依法不得继续从事物业服务活动的其他情形。

[第 60 条 · 物业服务人的退出与交接 · 查看 Lean 形式化](唐山市物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人的退出与交接。法院判决或仲裁裁决应当退出、依法吊销营业执照、其他依法不得继续从事服务的任一情形触发退出和交接 -/
def exitAndHandoverRequired (courtOrdersExit arbitrationOrdersExit
    licenseLawfullyRevoked otherwiseLegallyBarred : Bool) : Bool :=
  courtOrdersExit || arbitrationOrdersExit || licenseLawfullyRevoked || otherwiseLegallyBarred

theorem licenseRevocationRequiresExitAndHandover :
    exitAndHandoverRequired false false true false = true := by decide

example : exitAndHandoverRequired false true false false = true := by decide
example : exitAndHandoverRequired false false false true = true := by decide
example : exitAndHandoverRequired false false false false = false := by decide
```

</details>

> 第七十一条　建立健全住宅专项维修资金以及商品住宅、已售公有住房住宅专项维修资金补建、续交管理制度，遵循专户存储、专款专用、所有权人决策、政府监督的原则，保证建筑物保修期届满后共用部位、共用设施设备的维修和更新、改造。

[第 71 条 · 维修资金治理 · 查看 Lean 形式化](唐山市物业管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维修资金治理。建立专修资金和补建续交制度，遵守专户专用、业主决策、政府监督，保证质保期后共用部分维修更新改造。 -/
def housingRepairFundGovernance (establishesRepairFunds setsBackfillAndRenewalRules separateAccount earmarkedPurpose ownersDecide governmentSupervises postWarrantyCommonAreaMaintenanceAndRenewal : Bool) : Bool :=
  establishesRepairFunds && setsBackfillAndRenewalRules && separateAccount && earmarkedPurpose && ownersDecide && governmentSupervises && postWarrantyCommonAreaMaintenanceAndRenewal

theorem housingRepairFundGovernanceIff (establishesRepairFunds setsBackfillAndRenewalRules separateAccount earmarkedPurpose ownersDecide governmentSupervises postWarrantyCommonAreaMaintenanceAndRenewal : Bool) :
    housingRepairFundGovernance establishesRepairFunds setsBackfillAndRenewalRules separateAccount earmarkedPurpose ownersDecide governmentSupervises postWarrantyCommonAreaMaintenanceAndRenewal = true ↔ establishesRepairFunds = true ∧ setsBackfillAndRenewalRules = true ∧ separateAccount = true ∧ earmarkedPurpose = true ∧ ownersDecide = true ∧ governmentSupervises = true ∧ postWarrantyCommonAreaMaintenanceAndRenewal = true := by
  simp [housingRepairFundGovernance, Bool.and_eq_true, and_assoc]

example : housingRepairFundGovernance true true true true true true true = true := by decide
example : housingRepairFundGovernance false true true true true true true = false := by decide
example : housingRepairFundGovernance true false true true true true true = false := by decide
example : housingRepairFundGovernance true true false true true true true = false := by decide
example : housingRepairFundGovernance true true true false true true true = false := by decide
example : housingRepairFundGovernance true true true true false true true = false := by decide
example : housingRepairFundGovernance true true true true true false true = false := by decide
example : housingRepairFundGovernance true true true true true true false = false := by decide
```

</details>

### [唐山市献血用血条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d)

索引公布日 2010-10-08，施行日 2010-10-08。

> 第三条　凡在本市行政区域内从事献血、采供血和用血活动的单位和个人均应遵守本条例。
> 现役军人献血的动员和组织按照国家有关规定执行。

[第 3 条 · 本市条例适用范围 · 查看 Lean 形式化](唐山市献血用血条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市条例适用范围。在本市开展献血、采供血或用血活动的单位与个人均应遵守条例 -/
def localOrdinanceApplies (inCity coveredActivity unit individual : Bool) : Bool :=
  inCity && coveredActivity && (unit || individual)

theorem localIndividualCovered : localOrdinanceApplies true true false true = true := by decide

example : localOrdinanceApplies true true false true = true := by decide
example : localOrdinanceApplies false true true false = false := by decide
```

</details>

> 第八条　禁止单位或者个人从事下列活动：
> （一）非法组织他人出卖血液；
> （二）雇用他人冒名顶替献血；
> （三）伪造、涂改、出租、买卖、转借无偿献血证；
> （四）法律法规禁止的其他活动。

[第 8 条 · 活动禁令 · 查看 Lean 形式化](唐山市献血用血条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动禁令。非法组织卖血、雇人冒名献血、违法处理无偿献血证以及其他法定禁止活动均禁止 -/
def donationFraudProhibited (organizedSale hiredImpersonation certificateMisuse otherwiseProhibited : Bool) : Bool :=
  organizedSale || hiredImpersonation || certificateMisuse || otherwiseProhibited

theorem hiredImpersonationProhibited : donationFraudProhibited false true false false = true := by decide

example : donationFraudProhibited false true false false = true := by decide
example : donationFraudProhibited false false false false = false := by decide
```

</details>

> 第十条　采供血机构应当在规定的范围从事采供血活动，可以根据需要设立布局合理的采血点或者流动采血车。
> 各有关行政部门应当为依法设置的采供血机构采集血液提供便利。

[第 10 条 · 行政部门提供便利 · 查看 Lean 形式化](唐山市献血用血条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政部门提供便利。有关行政部门应为依法设置的采供血机构提供行政便利 -/
def facilitationRequired (relevantDepartment lawfullyEstablished : Bool) : Bool :=
  relevantDepartment && lawfullyEstablished

theorem lawfulInstitutionReceivesFacilitation : facilitationRequired true true = true := by decide

example : facilitationRequired true true = true := by decide
example : facilitationRequired true false = false := by decide
```

</details>

> 第十三条　采供血机构对献血者每次采集全血的数量为二百毫升至四百毫升，两次采集全血的间隔不得少于六个月。
> 机采血小板（一个单位）的，每次间隔不少于一个月。机采血小板后再献全血的，间隔应当不少于一个月。
> 禁止对献血者超量或者在间隔期内采集血液。

[第 13 条 · 第三款 · 查看 Lean 形式化](唐山市献血用血条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。采供血机构不得对献血者超量或者在法定间隔期内采集血液。 -/
def bloodCollectionProhibited13
    (bloodCollectionInstitution collectsFromDonor exceedsLegalQuantity withinLegalInterval : Bool) : Bool :=
  bloodCollectionInstitution && collectsFromDonor && (exceedsLegalQuantity || withinLegalInterval)

theorem intervalAloneTriggersCollectionBan13 :
    bloodCollectionProhibited13 true true false true = true := rfl
example : bloodCollectionProhibited13 true true true false = true := rfl
example : bloodCollectionProhibited13 true true false false = false := rfl
example : bloodCollectionProhibited13 true false true true = false := rfl
```

</details>

> 第十六条　献血者所献血液应当用于临床，不得买卖，采供血机构或者医疗机构不得将无偿捐献的血液出售给单采血浆站或者血液制品生产单位。

[第 16 条 · 无偿捐献血液交易禁令 · 查看 Lean 形式化](唐山市献血用血条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿捐献血液交易禁令。捐献的血液不得买卖，此处仅处理交易禁令 -/
def bloodTradeProhibited (donated traded : Bool) : Bool :=
  donated && traded

theorem donatedBloodSaleProhibited : bloodTradeProhibited true true = true := by decide

example : bloodTradeProhibited true true = true := by decide
example : bloodTradeProhibited true false = false := by decide
```

</details>

> 第十七条　在采供血机构无法及时提供血液且患者生命安全受到严重威胁的紧急情况下，实施救治的医疗机构可以临时采集血液，并按照《河北省实施\<中华人民共和国献血法\>办法》的规定在十日内逐级报省卫生行政主管部门备案。
> 医疗机构临时采集血液应当遵守采血操作规程和制度。

[第 17 条 · 逐级备案期限 · 查看 Lean 形式化](唐山市献血用血条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逐级备案期限。发生该条所指情形时须在十日内逐级报省卫生行政主管部门备案，此处只校验备案期限与路径 -/
def emergencyFilingMeetsConditions (elapsedDays : Nat) (throughLevels toProvincialAuthority : Bool) : Bool :=
  decide (elapsedDays ≤ 10) && throughLevels && toProvincialAuthority

theorem tenthDayFilingTimely : emergencyFilingMeetsConditions 10 true true = true := by decide

example : emergencyFilingMeetsConditions 10 true true = true := by decide
example : emergencyFilingMeetsConditions 11 true true = false := by decide
```

</details>

> 第十八条　医疗机构应当制定临床用血计划，遵循科学、合理的用血原则，积极推行成分输血和自身输血,不得浪费、滥用血液。

[第 18 条 · 计划制定及资源管理 · 查看 Lean 形式化](唐山市献血用血条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划制定及资源管理。医疗机构须制定用血计划且不得浪费或滥用，此处仅处理计划及管理义务 -/
def useManagementMeetsConditions (hasPlan wastes misuses : Bool) : Bool :=
  hasPlan && !wastes && !misuses

theorem planAndNoWasteMeetsConditions : useManagementMeetsConditions true false false = true := by decide

example : useManagementMeetsConditions true false false = true := by decide
example : useManagementMeetsConditions true true false = false := by decide
```

</details>

> 第十九条　本市实行公民储血制度。公民在本市献血后，享受以下待遇：
> （一）献血不足一千毫升的，本人临床用血时按献血量的三倍免费，其配偶、直系亲属临床用血时按献血量等量免费；
> （二）献血达到一千毫升的，本人临床用血终生免费，其配偶和直系亲属临床用血时按献血量等量免费。

[第 19 条 · 本市献血后的费用待遇 · 查看 Lean 形式化](唐山市献血用血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市献血后的费用待遇。本人未达到一千毫升时免费额度为捐献量三倍，达到一千毫升时终身免费；配偶和直系亲属均按捐献量等量免费 -/
inductive BenefitClaimant where
  | donor | spouse | directRelative | other

inductive FeeBenefit where
  | none | volume (amount : Nat) | lifetime
  deriving DecidableEq

def donationFeeBenefit (donatedInCity : Bool) (donated : Nat) :
    BenefitClaimant → FeeBenefit
  | claimant =>
    if donatedInCity then
      match claimant with
      | .donor => if 1000 ≤ donated then .lifetime else .volume (3 * donated)
      | .spouse | .directRelative => .volume donated
      | .other => .none
    else .none

theorem familyBenefitEqualsDonation (donated : Nat) :
    donationFeeBenefit true donated .spouse = .volume donated ∧
    donationFeeBenefit true donated .directRelative = .volume donated := by
  constructor <;> rfl

example : donationFeeBenefit true 1000 .donor = .lifetime := by decide
example : donationFeeBenefit true 999 .donor ≠ .lifetime := by decide
example : donationFeeBenefit true 999 .donor = .volume 2997 := by decide
```

</details>

> 第二十条　公民一次捐献一个机采单位血小板或者一次捐献一百单位骨髓干细胞，按献八百毫升全血计算，享受第十九条规定待遇。

[第 20 条 · 待遇折算 · 查看 Lean 形式化](唐山市献血用血条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 待遇折算。符合本条列明的两类一次性捐献条件之一时，按八百毫升全血口径计算第十九条待遇，此数仅是待遇折算 -/
def donationBenefitCredit (qualifyingPlateletDonation qualifyingMarrowDonation : Bool) : Option Nat :=
  if qualifyingPlateletDonation || qualifyingMarrowDonation then some 800 else none

theorem qualifyingDonationGetsCredit : donationBenefitCredit false true = some 800 := by decide

example : donationBenefitCredit false true = some 800 := by decide
example : donationBenefitCredit false false = none := by decide
```

</details>

> 第二十二条　采供血机构与医疗机构建立结算关系的，献血者临床用血可以凭本人身份证、无偿献血证直接享受免费待遇；采供血机构与医疗机构没有建立结算关系的，献血者用血后，凭本人身份证、无偿献血证和医疗机构出具的相关证明，到采供血机构报销临床用血费用。
> 献血者的配偶、直系亲属临床用血的，按前款规定办理，并出具关于双方婚姻关系或者直系亲属关系的有效证件，或者由当地派出所出具关于双方婚姻关系或者直系亲属关系的证明。

[第 22 条 · 免费待遇结算及费用报销凭证 · 查看 Lean 形式化](唐山市献血用血条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费待遇结算及费用报销凭证。有结算关系时可凭身份证和无偿献血证直接享受待遇；无结算关系时另凭医疗机构相关证明事后报销；配偶及直系亲属须另具有效关系证件或当地派出所关系证明 -/
def benefitDocumentsAccepted (hasSettlement identityCard donationCertificate
    institutionProof familyClaim validRelationshipDocument localPoliceProof : Bool) : Bool :=
  identityCard && donationCertificate && (hasSettlement || institutionProof) &&
    (!familyClaim || validRelationshipDocument || localPoliceProof)

theorem reimbursementRequiresInstitutionalProof
    (identityCard donationCertificate familyClaim relationship police : Bool)
    (accepted : benefitDocumentsAccepted false identityCard donationCertificate false
      familyClaim relationship police = true) : False := by
  simp [benefitDocumentsAccepted] at accepted

example : benefitDocumentsAccepted true true true false true false true = true := by decide
example : benefitDocumentsAccepted false true true false true true false = false := by decide
example : benefitDocumentsAccepted false true true true true false false = false := by decide
```

</details>

> 第二十四条　医疗机构应当使用依法设立的采供血机构供应的血液，但符合第十七条规定情况临时采集血液的除外。

[第 24 条 · 机构供给来源规则 · 查看 Lean 形式化](唐山市献血用血条例.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构供给来源规则。医疗机构一般须使用依法设立机构提供的血液，符合第十七条的情形适用该条例外，此处仅处理来源规则 -/
def bloodSourceAllowed (lawfulSupplier statutoryException : Bool) : Bool :=
  lawfulSupplier || statutoryException

theorem lawfulSourceAccepted : bloodSourceAllowed true false = true := by decide

example : bloodSourceAllowed true false = true := by decide
example : bloodSourceAllowed false false = false := by decide
```

</details>

> 第三十三条　医疗机构违反本条例第二十六条规定，超出规定标准收取血液费用的，由价格行政主管部门按照有关法律、法规规定给予处罚。

[第 33 条 · 超标准收费与主管机关 · 查看 Lean 形式化](唐山市献血用血条例.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超标准收费与主管机关。医疗机构违反第二十六条超出规定标准收费的，由价格行政主管部门依法处罚 -/
def priceAuthoritySanctionTriggered (medicalInstitution exceedsStandard : Bool) : Bool :=
  medicalInstitution && exceedsStandard

theorem excessChargeTriggersPriceAuthority : priceAuthoritySanctionTriggered true true = true := by decide

example : priceAuthoritySanctionTriggered true true = true := by decide
example : priceAuthoritySanctionTriggered true false = false := by decide
```

</details>

### [唐山市生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d)

索引公布日 2022-11-30，施行日 2023-03-01。

> 第十二条　落实生态保护红线制度，在生态保护红线区域内实施严格的保护措施，禁止建设污染环境、破坏生态的项目。

[第 12 条 · 生态保护红线内的建设禁令 · 查看 Lean 形式化](唐山市生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护红线内的建设禁令。在生态保护红线区域内禁止建设污染环境或破坏生态的项目 -/
def redlineConstructionProhibited (insideRedline pollutes damagesEcology : Bool) : Bool :=
  insideRedline && (pollutes || damagesEcology)

theorem redlineEitherHarmProhibits (pollutes damagesEcology : Bool)
    (harm : pollutes = true ∨ damagesEcology = true) :
    redlineConstructionProhibited true pollutes damagesEcology = true := by
  rcases harm with h | h
  · simp [redlineConstructionProhibited, h]
  · simp [redlineConstructionProhibited, h]

example : redlineConstructionProhibited true false true = true := by decide
example : redlineConstructionProhibited true false false = false := by decide
example : redlineConstructionProhibited false true true = false := by decide
```

</details>

> 第五十三条　市、县级人民政府应当在本条例实施后六个月内制定生态环境保护责任清单，依法明确各部门的生态环境保护监督管理职责，予以公示。

[第 53 条 · 责任清单制定与公示 · 查看 Lean 形式化](唐山市生态环境保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任清单制定与公示。市、县级人民政府在施行后六个月内制定责任清单，依法明确各部门监管职责并予公示 -/
def responsibilityListComplies (monthsToAdoption : Nat)
    (lawfulAllocation publiclyPosted : Bool) : Bool :=
  decide (monthsToAdoption ≤ 6) && lawfulAllocation && publiclyPosted

theorem listRequiresPublication (monthsToAdoption : Nat) (lawfulAllocation : Bool) :
    responsibilityListComplies monthsToAdoption lawfulAllocation false = false := by
  simp [responsibilityListComplies]

example : responsibilityListComplies 6 true true = true := by decide
example : responsibilityListComplies 7 true true = false := by decide
example : responsibilityListComplies 5 true false = false := by decide
```

</details>

### [唐山市社会信用建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74)

索引公布日 2023-12-01，施行日 2024-03-01。

> 第三十五条　加强与人民群众生命财产安全直接相关领域的信用监管。对生态环境、食品药品、工程质量、安全生产、养老托幼、城市运行安全等领域的严重违法失信行为，依法严格实施联合惩戒。

[第 35 条 · 严重失信联合惩戒 · 查看 Lean 形式化](唐山市社会信用建设促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重失信联合惩戒。涉及生命财产安全的相关领域加强监管；在所列领域发生严重违法失信时依法严格实施联合惩戒。 -/
def seriousCreditViolationResponse (relatedCoveredField seriousUnlawfulDishonesty jointSanctionsAppliedLawfully : Bool) : Bool :=
  !(relatedCoveredField && seriousUnlawfulDishonesty) || (jointSanctionsAppliedLawfully)
theorem seriousCreditViolationResponseRequired (jointSanctionsAppliedLawfully : Bool) :
    seriousCreditViolationResponse true true jointSanctionsAppliedLawfully = true ↔ jointSanctionsAppliedLawfully = true := by
  simp [seriousCreditViolationResponse]
example : seriousCreditViolationResponse true true true = true := by decide
example : seriousCreditViolationResponse true true false = false := by decide
```

</details>

> 第三十六条　市场主体在办理适用信用承诺制的行政许可事项时作出的公开承诺，其履行情况应当纳入信用记录并作为事中事后监督管理的重要依据。

[第 36 条 · 市场主体公开信用承诺的履行情况 · 查看 Lean 形式化](唐山市社会信用建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场主体公开信用承诺的履行情况。市场主体办理适用信用承诺制的行政许可时作出的公开承诺，其履行情况须纳入信用记录并作为事中事后监督管理的重要依据 -/
def publicPledgeCompliance
    (creditPledgeLicensing publicPledge recorded oversightBasis : Bool) : Bool :=
  !(creditPledgeLicensing && publicPledge) || (recorded && oversightBasis)

theorem publicPledgeRecording_requiresOversightUse (recorded : Bool) :
    publicPledgeCompliance true true recorded false = false := by
  simp [publicPledgeCompliance]

example : publicPledgeCompliance true true true true = true := by decide
example : publicPledgeCompliance true true false true = false := by decide
```

</details>

> 第五十条　失信行为情节轻微、信用主体及时纠正且未造成危害后果的，不予实施失信惩戒。失信行为是初次实施且危害后果轻微、信用主体及时纠正的，可以不予实施失信惩戒。

[第 50 条 · 不予实施失信惩戒的两种情形 · 查看 Lean 形式化](唐山市社会信用建设促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不予实施失信惩戒的两种情形。情节轻微、及时纠正且无危害后果的，必须不予惩戒。初次实施、危害后果轻微且及时纠正的，可以不予惩戒 -/
def mandatoryExemption (minorConduct correctedPromptly noHarm : Bool) : Bool :=
  minorConduct && correctedPromptly && noHarm

def discretionaryExemption (firstOffense minorHarm correctedPromptly : Bool) : Bool :=
  firstOffense && minorHarm && correctedPromptly

theorem bothExemptions_requireTimelyCorrection
    (minorConduct noHarm firstOffense minorHarm : Bool) :
    mandatoryExemption minorConduct false noHarm = false ∧
      discretionaryExemption firstOffense minorHarm false = false := by
  simp [mandatoryExemption, discretionaryExemption]

example : mandatoryExemption true true true = true := by decide
example : mandatoryExemption true true false = false := by decide
example : discretionaryExemption true true true = true := by decide
example : discretionaryExemption false true true = false := by decide
```

</details>

### [唐山市职工工资集体协商条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d)

索引公布日 2022-09-29，施行日 2022-09-29。

> 第十四条　协商双方均可以书面委托本单位以外的专业人员作为协商代表，受委托的协商代表不得担任首席代表，人数不得超过本方代表的三分之一。

[第 14 条 · 外部专业人员担任协商代表 · 查看 Lean 形式化](唐山市职工工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外部专业人员担任协商代表。应书面委托，受委托者不得任首席，人数不得超过本方代表的三分之一 -/
def externalDelegatesAllowed (written hasDelegatedChief : Bool) (externalCount totalCount : Nat) :
    Bool :=
  written && !hasDelegatedChief && decide (3 * externalCount ≤ totalCount)

theorem sevenRepresentativesAllowAtMostTwoDelegates (externalCount : Nat) :
    externalDelegatesAllowed true false externalCount 7 = true ↔ externalCount ≤ 2 := by
  simp only [externalDelegatesAllowed, Bool.not_false, Bool.true_and, decide_eq_true_eq]
  omega

example : externalDelegatesAllowed true false 2 6 = true := by decide
example : externalDelegatesAllowed true false 2 5 = false := by decide
example : externalDelegatesAllowed true true 1 6 = false := by decide
```

</details>

> 第二十二条　职工方协商代表履行职责期间，企业不得单方解除其劳动合同，但《中华人民共和国劳动合同法》第三十六条、第三十九条规定的情形除外。
> 职工方协商代表履行职责期间，企业无正当理由不得调整其工作岗位，确因工作需要变更工作岗位的，应当事先征得本人和企业工会或者上级工会同意。
> 职工方协商代表履行职责期间，劳动合同期满的，劳动合同期限自动延长至履行职责终止。

[第 22 条 · 第二款 · 查看 Lean 形式化](唐山市职工工资集体协商条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。职工方协商代表履职期间，确因工作需要变更岗位应事先取得本人同意及企业工会或上级工会同意 -/
def representativeTransferAllowed (workNeed employeeConsent enterpriseUnionConsent higherUnionConsent : Bool) :
    Bool :=
  workNeed && employeeConsent && (enterpriseUnionConsent || higherUnionConsent)

theorem unionConsentCannotReplaceRepresentativeConsent
    (enterpriseUnionConsent higherUnionConsent : Bool) :
    representativeTransferAllowed true false enterpriseUnionConsent higherUnionConsent = false := by
  simp [representativeTransferAllowed]

example : representativeTransferAllowed true true false true = true := by decide
example : representativeTransferAllowed true true true false = true := by decide
example : representativeTransferAllowed true true false false = false := by decide
```

</details>

### [唐山市节约用水若干规定](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214)

索引公布日 2024-04-01，施行日 2024-05-01。

> 第十八条　支持培育节水服务产业，提高节水服务产业市场化、专业化、规范化水平，鼓励在煤炭、火力发电、钢铁、化工、造纸等高耗水工业推行合同节水管理，降低用水消耗。
> 建立健全用水权市场化交易相关制度，完善用水交易机制，鼓励通过自主交易、平台交易和政府回购等方式依法开展流域内、地区间、行业间、用水单位间用水权交易，调节优化用水需求，促进水资源节约保护、优化配置。

[第 18 条 · 第二款明列的用水权交易方式和范围 · 查看 Lean 形式化](唐山市节约用水若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款明列的用水权交易方式和范围。依法开展且属于明列交易方式及范围时，符合本条明示鼓励情形 -/
def listedWaterTradingEncouraged
    (lawful voluntary platform repurchase withinBasin betweenRegions
     betweenIndustries betweenUsers : Bool) : Bool :=
  lawful && (voluntary || platform || repurchase) &&
    (withinBasin || betweenRegions || betweenIndustries || betweenUsers)

theorem listedWaterTradingEncouragementRequiresLegality
    (voluntary platform repurchase withinBasin betweenRegions betweenIndustries
     betweenUsers : Bool) :
    listedWaterTradingEncouraged false voluntary platform repurchase withinBasin
      betweenRegions betweenIndustries betweenUsers = false := rfl

example : listedWaterTradingEncouraged true false true false false true false false =
    true := by decide
example : listedWaterTradingEncouraged false false true false false true false false =
    false := by decide
example : listedWaterTradingEncouraged true false false false false true false false =
    false := by decide
```

</details>

> 第十九条　市、县级人民政府各有关部门及其工作人员应当依法履行节约用水监督管理职责，坚持严格规范公正文明执法，发现违法行为依法进行查处，严厉打击非法取用以及污染地下水等行为，未依法履行节约用水监督管理职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，依法依规给予处分；构成犯罪的，依法追究刑事责任。
> 被监督检查单位或者个人应当配合节约用水监督检查，如实提供有关资料和情况，不得拒绝、拖延或者谎报情况，不得妨碍监督检查人员依法履行职责。阻碍依法履行职责的，依照《中华人民共和国治安管理处罚法》有关规定处罚；构成犯罪的，依法追究刑事责任。

[第 19 条 · 第二款受监督检查单位或个人的配合义务 · 查看 Lean 形式化](唐山市节约用水若干规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款受监督检查单位或个人的配合义务。须配合并如实提供资料和情况，不得拒绝、拖延、谎报或妨碍依法履职 -/
def waterInspectionCooperationCompliant
    (cooperated truthful refused delayed misrepresented obstructed : Bool) : Bool :=
  cooperated && truthful && !refused && !delayed && !misrepresented && !obstructed

theorem waterInspectionCooperationProhibitsDelay (delayed : Bool) :
    waterInspectionCooperationCompliant true true false delayed false false =
      !delayed := by
  cases delayed <;> rfl

example : waterInspectionCooperationCompliant true true false false false false =
    true := by decide
example : waterInspectionCooperationCompliant true true false true false false =
    false := by decide
example : waterInspectionCooperationCompliant true true false false false true =
    false := by decide
```

</details>

### [唐山市邮政条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40)

索引公布日 2025-06-03，施行日 2025-06-03。

> 第十九条　快递企业投递快件，应当告知收件人当面验收；收件人不能当面验收的，可以指定代收人验收。收件人或者收件人指定的代收人不能当面验收快件的，经营快递业务的企业应当与用户另行约定投递方式和确认收到快件方式。快递企业未经用户同意，不得代为确认收到快件或者将快件投递到智能快件箱、快递服务站等快递末端服务设施。
> 快件外包装完好的，收件人或指定代收人可以签字确认或者采用其他易于辨认、保存的明示方式确认收到快件。投递的快件注明为易碎品及外包装出现明显破损的，企业应当告知收件人先验收内件再签收。企业与寄件人另有约定的除外。

[第 19 条 · 未经同意的确认和末端投递 · 查看 Lean 形式化](唐山市邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经同意的确认和末端投递。快递企业未经用户同意不得代为确认收到快件或将快件投递到末端服务设施 -/
inductive DeliveryAction where
  | confirmReceiptOnBehalf
  | deliverToTerminalFacility
  deriving DecidableEq

def deliveryActionProhibited (consent : Bool) (_action : DeliveryAction) : Bool :=
  !consent

theorem noConsentProhibitsBothDeliveryActions :
    deliveryActionProhibited false .confirmReceiptOnBehalf = true ∧
      deliveryActionProhibited false .deliverToTerminalFacility = true := by decide

example : deliveryActionProhibited false .deliverToTerminalFacility = true := rfl
example : deliveryActionProhibited true .confirmReceiptOnBehalf = false := rfl
```

</details>

> 第二十五条　本条例第十条、第十一条关于邮政企业安全生产和收寄实名制度、收寄验视制度的规定，适用于快递企业。

[第 25 条 · 快递企业义务扩展 · 查看 Lean 形式化](唐山市邮政条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 快递企业义务扩展。邮政企业安全生产、实名收寄和验视规定适用于快递企业。 -/
inductive PostalRule where
  | workSafety | realNameAcceptance | acceptanceInspection | other
  deriving DecidableEq
def postalRuleExtendsToExpress (expressEnterprise : Bool) (rule : PostalRule) : Bool :=
  expressEnterprise && (rule != .other)
theorem expressEnterpriseRuleExtension :
    postalRuleExtendsToExpress true .workSafety = true ∧
    postalRuleExtendsToExpress true .realNameAcceptance = true ∧
    postalRuleExtendsToExpress true .acceptanceInspection = true := by decide
example : postalRuleExtendsToExpress true .workSafety = true := by decide
example : postalRuleExtendsToExpress true .other = false := by decide
```

</details>

> 第三十一条　未经邮政管理部门批准，邮政企业停止办理或者限制办理普遍服务业务，或者撤销提供邮政普遍服务的邮政营业场所的，依照《中华人民共和国邮政法》第六十八条予以处罚。

[第 31 条 · 未经批准改变普遍服务 · 查看 Lean 形式化](唐山市邮政条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经批准改变普遍服务。未经邮政管理部门批准，停止或限制普遍服务业务或撤销提供普遍服务的营业场所的，依邮政法第六十八条处罚 -/
def triggersUniversalServicePenalty (approved stopped restricted closed : Bool) : Bool :=
  !approved && (stopped || restricted || closed)

theorem unapprovedRestrictionOrClosureTriggersPenalty (restricted closed : Bool)
    (h : restricted = true ∨ closed = true) :
    triggersUniversalServicePenalty false false restricted closed = true := by
  rcases h with rfl | rfl
  · rfl
  · cases restricted <;> rfl

example : triggersUniversalServicePenalty false false true false = true := rfl
example : triggersUniversalServicePenalty true true false true = false := rfl
```

</details>

### [唐山市防灾减灾救灾条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31)

索引公布日 2021-04-06，施行日 2021-07-01。

> 第三条　防灾减灾救灾工作贯彻以人民为中心的发展思想，坚持以防为主、防抗救相结合，坚持常态减灾和非常态救灾相统一，努力实现从注重灾后救助向注重灾前预防转变，从应对单一灾种向综合减灾转变，从减少灾害损失向减轻灾害风险转变，全面提升全社会抵御自然灾害的综合防范能力。

[第 3 条 · 防灾减灾救灾工作原则 · 查看 Lean 形式化](唐山市防灾减灾救灾条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防灾减灾救灾工作原则。以人民为中心，以预防为主，结合防抗救，统筹常态减灾和非常态救灾，并把灾前预防、综合减灾和风险减轻作为转变方向 -/
def disasterWorkPrinciples (peopleCentered preventionFirst integratedResponse coordinatedModes beforeDisaster multipleHazards riskReduction : Bool) : Bool :=
  peopleCentered && preventionFirst && integratedResponse && coordinatedModes && beforeDisaster && multipleHazards && riskReduction

theorem allGuidingPrinciplesMeetModel : disasterWorkPrinciples true true true true true true true = true := by decide

example : disasterWorkPrinciples true true true true true true true = true := by decide
example : disasterWorkPrinciples true true true true false true true = false := by decide
```

</details>

> 第二十条　应急救援队伍应当配备必要的应急救援装备和物资，并定期组织培训。
> 应急救援人员应当具备必要的专业知识、技能、身体素质和心理素质。
> 各级人民政府及其有关部门、有关单位和社会应急救援队伍应当为专业应急救援人员购买人身意外伤害保险，配备必要的防护装备和器材，减少应急救援人员的人身风险。

[第 20 条 · 第三款，专业应急救援人员的人身意外伤害保险 · 查看 Lean 形式化](唐山市防灾减灾救灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款，专业应急救援人员的人身意外伤害保险。各级人民政府及其有关部门、有关单位和社会应急救援队伍应为专业应急救援人员购买人身意外伤害保险。 -/
inductive RescueInsuringBody where
  | government
  | governmentDepartment
  | relevantUnit
  | socialRescueTeam
  | other

def rescueInsuranceComplies
    (body : RescueInsuringBody) (professional insured : Bool) : Bool :=
  match body with
  | .other => true
  | _ => !professional || insured

theorem professionalRescuerInsuranceRequired :
    rescueInsuranceComplies .government true false = false ∧
    rescueInsuranceComplies .socialRescueTeam true false = false :=
  ⟨rfl, rfl⟩

example : rescueInsuranceComplies .relevantUnit true true = true := rfl
example : rescueInsuranceComplies .governmentDepartment true false = false := rfl
```

</details>

> 第三十三条　自然灾害预警信息应当包括自然灾害类别、预警级别、可能影响范围、警示事项、应当采取的措施、发布机关等。

[第 33 条 · 列举的预警信息字段 · 查看 Lean 形式化](唐山市防灾减灾救灾条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的预警信息字段。自然灾害预警信息应包括类别、级别、可能影响范围、警示事项、应当采取的措施及发布机关。 -/
def warningIncludesListedFields
    (category level extent cautions measures issuer : Bool) : Bool :=
  category && level && extent && cautions && measures && issuer

theorem warningMissingIssuerInsufficient (category level extent cautions measures : Bool) :
    warningIncludesListedFields category level extent cautions measures false = false := by
  simp [warningIncludesListedFields]

example : warningIncludesListedFields true true true true true true = true := rfl
example : warningIncludesListedFields true true false true true true = false := rfl
```

</details>

### [唐山市防震减灾条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917)

索引公布日 2025-06-03，施行日 2025-06-03。

> 第二十七条　市、县（市、区）人民政府发展改革、自然资源和规划、住房城乡建设等负责项目审批的部门，对未确定或者不符合抗震设防要求的建设工程，不予办理相关手续。
> 市、县（市、区）人民政府住房城乡建设主管部门和其他有关监督管理部门应当对建设工程抗震设防要求执行情况予以监督检查。

[第 27 条 · 第一款项目审批 · 查看 Lean 形式化](唐山市防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款项目审批。抗震设防要求未确定或工程不符合要求，审批部门不予办理相关手续 -/
def refusalRequired (requirementsSet compliant : Bool) : Bool :=
  !requirementsSet || !compliant

theorem noncompliance_requires_refusal (requirementsSet : Bool) :
    refusalRequired requirementsSet false = true := by
  cases requirementsSet <;> rfl

example : refusalRequired false true = true := rfl
example : refusalRequired true true = false := rfl
```

</details>

> 第四十一条　公民参加合法的、有组织的地震应急救援工作或者协助维护社会秩序期间，其所在单位应当保障其工资待遇和福利不变，其所属的志愿者组织应当为其志愿行为提供合法有效的证明。
> 市、县（市、区）人民政府应当对在地震应急救援工作中伤亡的救援人员依法给予抚恤。
> 地震灾区的县（市、区）级人民政府应当对救援队和医疗队开展紧急救援活动予以支持和配合。

[第 41 条 · 第一款所在单位的工资福利保障 · 查看 Lean 形式化](唐山市防震减灾条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所在单位的工资福利保障。公民在参加合法且有组织的地震应急救援工作或协助维护社会秩序期间，由所在单位保障工资待遇和福利不变 -/
def employmentProtection (duringParticipation lawfulRescue organizedRescue aidsOrder : Bool) : Bool :=
  duringParticipation && ((lawfulRescue && organizedRescue) || aidsOrder)

theorem lawful_unorganized_rescue_alone (duringParticipation : Bool) :
    employmentProtection duringParticipation true false false = false := by
  cases duringParticipation <;> rfl

example : employmentProtection true true true false = true := rfl
example : employmentProtection true false false true = true := rfl
example : employmentProtection false true true false = false := rfl
```

</details>

### [唐山市集中式饮用水水源地保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903)

索引公布日 2025-06-03，施行日 2025-06-03。

> 第四条　市、县级人民政府统筹做好本行政区域内集中式饮用水水源地的保护管理工作，将其纳入国民经济和社会发展规划、国土空间规划和水资源综合规划，建立健全部门联动和重大事项会商机制，加大投入，将保护经费纳入本级财政预算。
> 乡镇人民政府、街道办事处依法组织开展本辖区内集中式饮用水水源地的保护管理工作。

[第 4 条 · 市县两级规划与财政预算 · 查看 Lean 形式化](唐山市集中式饮用水水源地保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县两级规划与财政预算。将集中式饮用水水源地保护管理纳入三类规划，并将保护经费纳入本级财政预算 -/
def plansAndBudget (development spatial water budget : Bool) : Bool :=
  development && spatial && water && budget

theorem budgetIncluded {development spatial water budget : Bool}
    (h : plansAndBudget development spatial water budget = true) :
    budget = true := by
  cases budget <;> simp [plansAndBudget] at h ⊢

example : plansAndBudget true true true true = true := by decide
example : plansAndBudget true true true false = false := by decide
```

</details>

> 第三十条　违反本条例规定，造成饮用水水源污染或者生态破坏的，应当依法承担损害赔偿责任，赔偿费用包括：消除污染、修复生态环境、修复期间服务功能的损失、生态环境功能永久性损害造成的损失以及生态环境损害赔偿调查、鉴定评估等费用。
> 市、县级人民政府及其有关部门应当建立饮用水水源损害赔偿磋商工作机制，研究制定磋商规则，明确磋商主体、程序、司法确认和保障措施等。
> 因饮用水水源污染、生态破坏受到损害的单位和个人，有权依法要求污染者承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事责任。

[第 30 条 · 饮用水水源损害赔偿责任 · 查看 Lean 形式化](唐山市集中式饮用水水源地保护管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源损害赔偿责任。违反条例并造成饮用水水源污染或者生态破坏的，触发依法承担损害赔偿责任的条件 -/
def compensationLiability (violation pollution ecologicalDamage : Bool) : Bool :=
  violation && (pollution || ecologicalDamage)

theorem ecologicalDamageTriggersLiability (pollution : Bool) :
    compensationLiability true pollution true = true := by
  cases pollution <;> decide

example : compensationLiability true false true = true := by decide
example : compensationLiability false true true = false := by decide
```

</details>

### [唐山市预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f)

索引公布日 2023-09-22，施行日 2023-12-30。

> 第二十二条　学校对于有不良行为的未成年学生应当按照《中华人民共和国预防未成年人犯罪法》第三十一条规定采取管理教育措施。
> 未成年学生的不良行为构成违规违纪的，学校予以教育惩戒。对违规违纪情节严重，或者经多次教育惩戒仍不改正的，可以依照有关规定给予处分。学校给予处分的，应当向未成年学生及其父母或者其他监护人说明理由，并听取其陈述和申辩。对处分不服的，未成年学生及其父母或者其他监护人可以向教育部门申诉。撤销处分的，学校应当及时清除学生个人档案中的处分记录。

[第 22 条 · 第二款处分及程序保障 · 查看 Lean 形式化](唐山市预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款处分及程序保障。违规违纪情节严重，或者经多次教育惩戒仍不改正的，可以依规定给予处分；作出处分时，应说明理由并听取陈述和申辩；撤销处分时应及时清除档案记录。 -/
def Article22DisciplineGround
    (violation serious repeatedlyEducated persists : Bool) : Bool :=
  violation && (serious || (repeatedlyEducated && persists))

def Article22ProceduralSafeguards
    (disciplineImposed reasonsToStudentAndGuardian heardStatementAndDefense
      disciplineRevoked recordPromptlyRemoved : Prop) : Prop :=
  (disciplineImposed → reasonsToStudentAndGuardian ∧ heardStatementAndDefense) ∧
  (disciplineRevoked → recordPromptlyRemoved)

theorem disciplineRequiresElevatedGround (violation persists : Bool) :
    Article22DisciplineGround violation false false persists = false := by
  cases violation <;> rfl

example : Article22DisciplineGround true false true true = true := by decide
example : Article22DisciplineGround true false true false = false := by decide
```

</details>

> 第三十四条　对没有完成义务教育的未成年人，专门学校应当保证其继续接受义务教育。专门学校的未成年学生的学籍保留在原学校，符合毕业条件的，原学校应当颁发毕业证书。
> 结束专门学校、专门班级学习的未成年人，在升学、就业等方面与其他未成年人享有同等权利，任何单位和个人不得歧视。
> 对未成年人在专门学校、专门班级学习的相关信息应当予以保密，任何单位和个人不得泄露，但法律、行政法规另有规定的除外。

[第 34 条 · 第三款学习信息保密及例外 · 查看 Lean 形式化](唐山市预防未成年人犯罪条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款学习信息保密及例外。未成年人在专门学校或专门班级学习的相关信息应予保密，任何单位和个人不得泄露，但法律、行政法规另有规定的除外。 -/
def Article34DisclosureBar
    (relatedStudyInformation specialSchool specialClass lawException
      administrativeRegulationException : Bool) : Bool :=
  relatedStudyInformation && (specialSchool || specialClass) &&
    !(lawException || administrativeRegulationException)

theorem specialClassInformationProtected (specialSchool : Bool) :
    Article34DisclosureBar true specialSchool true false false = true := by
  cases specialSchool <;> rfl

example : Article34DisclosureBar true true false false false = true := by decide
example : Article34DisclosureBar true false true false true = false := by decide
```

</details>

### [清东陵保护管理办法](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c)

索引公布日 2025-12-01，施行日 2025-12-01。

> 第四条　清东陵陵区的范围：东以风水墙地基走向向东延伸五十米为界；南以烟墩山、象山、天台山分水线为界；西以黄花山分水线为界；北以昌瑞山分水线为界。
> 清东陵陵区分为保护范围和建设控制地带。
> 保护范围是指实施重点保护的各陵寝建筑物、构筑物、文物古迹遗址边沿向外延伸一定距离的区域，含各陵所属的宝山、砂山、案山、朝山、靠山等每个独立的山体及山体外坡脚向外延伸一定距离的区域。具体边界依据清东陵文物保护规划标定。
> 建设控制地带是对建设项目加以限制的保护范围以外的陵区。具体边界依据清东陵文物保护规划标定。

[第 4 条 · 第一款东界 · 查看 Lean 形式化](清东陵保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款东界。仅对位于风水墙地基走向以东、沿向东延伸方向的点建模。以向东距离米数表示东界 -/
def eastBoundaryDistance : Nat := 50

def beyondEastBoundary (eastMeters : Nat) : Prop :=
  eastBoundaryDistance < eastMeters

theorem eastBoundaryAtFifty :
    ¬ beyondEastBoundary 50 ∧ ∀ d : Nat, 50 < d → beyondEastBoundary d := by
  constructor
  · unfold beyondEastBoundary
    decide
  · intro d h
    exact h

example : beyondEastBoundary 51 := by
  unfold beyondEastBoundary
  decide
example : ¬ beyondEastBoundary 49 := by
  unfold beyondEastBoundary
  decide
```

</details>

> 第十条　有下列事迹的单位或者个人，由各级人民政府及其文物行政主管部门或者唐山清东陵保护区管理委员会给予表彰奖励：
> （一）长期从事清东陵文物保护工作成绩突出的；
> （二）在清东陵文物和科学保护技术的研究、应用中成绩突出的；
> （三）对损毁、破坏、盗窃文物或者破坏环境风貌等违法犯罪行为进行举报、劝阻、制止的；
> （四）在自然灾害和突发事件中抢救保护清东陵文物有功的；
> （五）将清东陵文物捐献给国家，或者在清东陵文物回归国家的过程中成绩突出的。

[第 10 条 · 第一、第二、第五项表彰奖励事迹 · 查看 Lean 形式化](清东陵保护管理办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、第二、第五项表彰奖励事迹。选取长期保护且成绩突出、研究应用且成绩突出、捐献给国家或者促成回归且成绩突出四类事迹 -/
def selectedRecognitionGrounds
    (longTermProtection protectionDistinction researchOrApplication researchDistinction
     donatedToState contributedToReturn returnDistinction : Bool) : Bool :=
  (longTermProtection && protectionDistinction) ||
  (researchOrApplication && researchDistinction) ||
  donatedToState ||
  (contributedToReturn && returnDistinction)

theorem donationQualifiesForRecognition (p pd r rd c cd : Bool) :
    selectedRecognitionGrounds p pd r rd true c cd = true := by
  simp [selectedRecognitionGrounds]

example : selectedRecognitionGrounds true true false false false false false = true := by decide
example : selectedRecognitionGrounds true false false false false true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [唐山市12345政务服务便民热线条例](原文/唐山市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L12) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L27) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 正向行为及其限定核对](条文补录14811.lean#L12) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L12) · [16](唐山市12345政务服务便民热线条例.lean#L11) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 分句条件禁止](条文补录601.lean#L14) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [22](唐山市12345政务服务便民热线条例.lean#L30) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 24 条 · 工作日数余量](条文补录001.lean#L14) · [第 25 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 26 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 27 条 · 及时办理](条文补录1201.lean#L13) · [第 28 条 · 并列行为核对](条文补录2301.lean#L12) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 31 条 · 及时办理](条文补录1201.lean#L26) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 33 条 · 期限余量](数值规则.lean#L11) · [第 34 条 · 层级履行核对](条文补录4701.lean#L13) · [35](唐山市12345政务服务便民热线条例.lean#L56) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 37 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 38 条 · 分句条件义务](条文补录601.lean#L40) · [第 39 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 40 条 · 加强工作](条文补录1701.lean#L12) · [第 41 条 · 加强工作](条文补录1701.lean#L25) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 43 条 · 及时办理](条文补录1201.lean#L39) · [第 44 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 45 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 49 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 50 条 · 可选行为记录](条文补录9901.lean#L12) · [第 51 条 · 何时开始施行](条文补录001.lean#L28) |
| [唐山市中国北方瓷都振兴促进条例](原文/唐山市中国北方瓷都振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 办理程度核对](条文补录2501.lean#L26) · [10](唐山市中国北方瓷都振兴促进条例.lean#L11) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 条件禁止](条文补录401.lean#L28) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L38) · [第 15 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 16 条 · 层级履行核对](条文补录4701.lean#L43) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 18 条 · 鼓励事项](条文补录1501.lean#L12) · [第 19 条 · 并列四项任务](条文补录1101.lean#L13) · [第 20 条 · 并列两项任务](条文补录1101.lean#L26) · [第 21 条 · 并列五项任务](条文补录1101.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L42) · [第 23 条 · 并列两项任务](条文补录1101.lean#L52) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 层级履行核对](条文补录4701.lean#L73) · [第 28 条 · 推动职责核对](条文补录2801.lean#L13) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 30 条 · 层级履行核对](条文补录4701.lean#L88) · [第 31 条 · 支持事项](条文补录1501.lean#L26) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 33 条 · 并列三项任务](条文补录1101.lean#L65) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [36](唐山市中国北方瓷都振兴促进条例.lean#L47) · [第 37 条 · 何时开始施行](条文补录001.lean#L41) |
| [唐山市优化营商环境若干规定](原文/唐山市优化营商环境若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 义务](行为规范001.lean#L49) · [3](唐山市优化营商环境若干规定.lean#L65) · [第 4 条 · 并列三项任务](条文补录1101.lean#L78) · [第 5 条 · 期限余量](数值规则.lean#L24) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 7 条 · 分句条件禁止](条文补录601.lean#L53) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 9 条 · 并列义务](条文补录401.lean#L41) · [第 10 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [11](唐山市优化营商环境若干规定.lean#L11) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 鼓励事项](条文补录1501.lean#L40) · [16](唐山市优化营商环境若干规定.lean#L78) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 18 条 · 条件禁止](条文补录401.lean#L54) · [第 19 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 26 条 · 并列两项任务](条文补录1101.lean#L91) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [28](唐山市优化营商环境若干规定.lean#L31) · [第 29 条 · 何时开始施行](条文补录001.lean#L54) |
| [唐山市促进企业科技进步条例](原文/唐山市促进企业科技进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L67) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [6](唐山市促进企业科技进步条例.lean#L11) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 8 条 · 层级职责核对](条文补录4701.lean#L118) · [第 9 条 · 层级履行核对](条文补录4701.lean#L133) · [第 10 条 · 条件许可行为](条文补录901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 各级职责](条文补录701.lean#L27) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 义务](行为规范001.lean#L56) · [第 15 条 · 比例下限](条文补录101.lean#L13) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L12) · [17](唐山市促进企业科技进步条例.lean#L31) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 20 条 · 可选办理方式](条文补录3101.lean#L12) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 24 条 · 比例下限](条文补录101.lean#L27) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 26 条 · 周期办理](条文补录1201.lean#L52) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 28 条 · 条件许可行为](条文补录901.lean#L25) · [第 29 条 · 罚款区间](条文补录001.lean#L67) · [第 30 条 · 罚款区间](数值规则.lean#L38) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 34 条 · 何时开始施行](条文补录14201.lean#L14) |
| [唐山市全域旅游促进条例](原文/唐山市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b) | 66 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L48) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 层级履行核对](条文补录4701.lean#L148) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 会同办理](条文补录1201.lean#L65) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 义务](行为规范001.lean#L63) · [第 11 条 · 规定要求核对](条文补录1401.lean#L26) · [第 12 条 · 条件义务](条文补录401.lean#L93) · [第 13 条 · 分句条件义务](条文补录601.lean#L66) · [第 14 条 · 层级履行核对](条文补录4701.lean#L163) · [第 15 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 21 条 · 主体许可行为](条文补录901.lean#L51) · [22](唐山市全域旅游促进条例.lean#L11) · [第 23 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 24 条 · 加强工作](条文补录1701.lean#L77) · [第 25 条 · 鼓励事项](条文补录1501.lean#L68) · [第 26 条 · 办理程度核对](条文补录2501.lean#L39) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L167) · [28](唐山市全域旅游促进条例.lean#L39) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 31 条 · 直接负责事项](条文补录801.lean#L41) · [第 32 条 · 层级履行核对](条文补录4701.lean#L178) · [第 33 条 · 并列四项任务](条文补录1101.lean#L104) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 37 条 · 义务](行为规范001.lean#L67) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 39 条 · 分句条件义务](条文补录601.lean#L92) · [第 40 条 · 鼓励事项](条文补录1501.lean#L82) · [第 41 条 · 条件义务](条文补录401.lean#L106) · [第 42 条 · 并列两项任务](条文补录1101.lean#L117) · [第 43 条 · 义务](行为规范001.lean#L71) · [第 44 条 · 主体许可行为](条文补录901.lean#L64) · [第 45 条 · 层级职责核对](条文补录4701.lean#L193) · [第 46 条 · 期限余量](数值规则.lean#L51) · [第 47 条 · 条件义务](条文补录401.lean#L119) · [第 48 条 · 义务](行为规范001.lean#L75) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 50 条 · 主体权利行使](条文补录901.lean#L77) · [第 51 条 · 分项义务](条文补录301.lean#L65) · [第 52 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 53 条 · 分项义务](条文补录301.lean#L88) · [54](唐山市全域旅游促进条例.lean#L67) · [第 55 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 56 条 · 罚款区间](条文补录001.lean#L80) · [第 57 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 58 条 · 罚款区间](条文补录001.lean#L94) · [第 59 条 · 罚款区间](条文补录001.lean#L107) · [第 60 条 · 罚款区间](条文补录001.lean#L120) · [第 61 条 · 罚款上限](条文补录101.lean#L41) · [第 62 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 64 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 65 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 66 条 · 何时开始施行](条文补录14201.lean#L28) |
| [唐山市全民健身条例](原文/唐山市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L113) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 并列义务](条文补录401.lean#L132) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [8](唐山市全民健身条例.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [11](唐山市全民健身条例.lean#L33) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L82) · [第 14 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 15 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 16 条 · 规定要求核对](条文补录1401.lean#L39) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 19 条 · 普遍禁止](条文补录701.lean#L40) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 21 条 · 两项禁止](条文补录601.lean#L118) · [第 22 条 · 条件义务](条文补录401.lean#L145) · [第 23 条 · 标准规范核对](条文补录1401.lean#L52) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 25 条 · 可选办理方式](条文补录3101.lean#L54) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 27 条 · 禁止](行为规范001.lean#L86) · [第 28 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 29 条 · 倍数罚款](条文补录101.lean#L52) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 33 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 34 条 · 条件许可行为](条文补录901.lean#L90) · [第 35 条 · 何时开始施行](条文补录001.lean#L134) |
| [唐山市养犬管理条例](原文/唐山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6) | 43 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [4](唐山市养犬管理条例.lean#L11) · [第 5 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 6 条 · 协助职责核对](条文补录2801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L93) · [第 8 条 · 日数余量](条文补录001.lean#L147) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 10 条 · 日数余量](条文补录001.lean#L162) · [第 11 条 · 全部条件](条文补录001.lean#L180) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 工作日数余量](条文补录001.lean#L196) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 义务](行为规范001.lean#L97) · [第 16 条 · 日数余量](条文补录001.lean#L211) · [第 17 条 · 村居委员会职责](条文补录701.lean#L53) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 20 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 21 条 · 层级权限核对](条文补录4701.lean#L223) · [第 22 条 · 分项义务](条文补录301.lean#L129) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 24 条 · 期限余量](数值规则.lean#L66) · [第 25 条 · 分项义务](条文补录301.lean#L156) · [第 26 条 · 并列义务](条文补录401.lean#L171) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 28 条 · 立即办理](条文补录1201.lean#L104) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 31 条 · 日数余量](条文补录001.lean#L229) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [33](唐山市养犬管理条例.lean#L63) · [34](唐山市养犬管理条例.lean#L31) · [第 35 条 · 罚款区间](条文补录001.lean#L245) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [37](唐山市养犬管理条例.lean#L76) · [第 38 条 · 罚款区间](条文补录001.lean#L266) · [第 39 条 · 罚款上限](条文补录101.lean#L66) · [第 40 条 · 罚款区间](条文补录001.lean#L285) · [第 41 条 · 罚款区间](条文补录001.lean#L299) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 43 条 · 何时开始施行](条文补录14201.lean#L42) |
| [唐山市农村公路条例](原文/唐山市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L176) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 并列两项任务](条文补录1101.lean#L130) · [第 6 条 · 义务](行为规范001.lean#L104) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [8](唐山市农村公路条例.lean#L11) · [9](唐山市农村公路条例.lean#L35) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 11 条 · 数量下限](条文补录101.lean#L79) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L210) · [第 17 条 · 层级职责核对](条文补录4701.lean#L238) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 21 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 23 条 · 同一记录可选事项核对](条文补录6701.lean#L91) · [第 24 条 · 义务](行为规范001.lean#L108) · [第 25 条 · 义务](行为规范001.lean#L112) · [第 26 条 · 阶段义务](条文补录501.lean#L41) · [第 27 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L116) · [第 30 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 31 条 · 义务](行为规范001.lean#L120) · [第 32 条 · 禁止行为](条文补录001.lean#L312) · [第 33 条 · 义务](行为规范001.lean#L124) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 36 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 38 条 · 法律法规转致](条文补录1001.lean#L65) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 40 条 · 何时开始施行](条文补录14201.lean#L56) |
| [唐山市农村集体资产管理条例](原文/唐山市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L192) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L52) · [5](唐山市农村集体资产管理条例.lean#L75) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [9](唐山市农村集体资产管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L131) · [第 11 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [第 13 条 · 条件义务](条文补录401.lean#L236) · [第 14 条 · 并列依据核对](条文补录2301.lean#L26) · [第 15 条 · 可选行为记录](条文补录9901.lean#L31) · [第 16 条 · 主体许可行为](条文补录901.lean#L103) · [第 17 条 · 日数余量](条文补录001.lean#L334) · [第 18 条 · 义务](行为规范001.lean#L135) · [第 19 条 · 义务](行为规范001.lean#L139) · [第 20 条 · 明确事项核对](条文补录3001.lean#L12) · [第 21 条 · 任一情形](条文补录001.lean#L354) · [第 22 条 · 义务](行为规范001.lean#L143) · [第 23 条 · 义务](行为规范001.lean#L147) · [第 24 条 · 义务](行为规范001.lean#L151) · [第 25 条 · 义务](行为规范001.lean#L155) · [第 26 条 · 日数余量](条文补录001.lean#L372) · [第 27 条 · 义务](行为规范001.lean#L159) · [第 28 条 · 义务](行为规范001.lean#L163) · [第 29 条 · 义务](行为规范001.lean#L167) · [第 30 条 · 义务](行为规范001.lean#L171) · [第 31 条 · 义务](行为规范001.lean#L175) · [第 32 条 · 义务](行为规范001.lean#L179) · [33](唐山市农村集体资产管理条例.lean#L38) · [第 34 条 · 日数余量](条文补录001.lean#L386) · [第 35 条 · 罚款区间](数值规则.lean#L80) · [第 36 条 · 条件许可行为](条文补录901.lean#L116) · [第 37 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L70) |
| [唐山市出租汽车管理条例](原文/唐山市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L208) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 8 条 · 数量上限](条文补录101.lean#L90) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 10 条 · 日数余量](条文补录001.lean#L399) · [第 11 条 · 日数余量](条文补录001.lean#L413) · [第 12 条 · 任一情形](条文补录001.lean#L427) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 14 条 · 登记备案要求](条文补录2401.lean#L11) · [第 15 条 · 数量下限](条文补录101.lean#L103) · [第 16 条 · 分项义务](条文补录301.lean#L225) · [17](唐山市出租汽车管理条例.lean#L11) · [第 18 条 · 日数余量](条文补录001.lean#L444) · [第 19 条 · 日数余量](条文补录001.lean#L457) · [第 20 条 · 提前量](条文补录101.lean#L115) · [第 21 条 · 列举情形之一](条文补录301.lean#L246) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [24](唐山市出租汽车管理条例.lean#L38) · [第 25 条 · 条件许可行为](条文补录901.lean#L129) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 鼓励事项](条文补录1501.lean#L96) · [第 28 条 · 组织实施主体](条文补录2201.lean#L12) · [29](唐山市出租汽车管理条例.lean#L73) · [第 30 条 · 可选办理方式](条文补录3101.lean#L68) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 分项义务](条文补录301.lean#L266) · [第 33 条 · 分项义务](条文补录301.lean#L288) · [第 34 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 35 条 · 分句条件义务](条文补录601.lean#L131) · [第 36 条 · 分项义务](条文补录301.lean#L312) · [第 37 条 · 义务](行为规范001.lean#L186) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 41 条 · 并列四项任务](条文补录1101.lean#L143) · [第 42 条 · 日数余量](条文补录001.lean#L470) · [第 43 条 · 制定编制主体](条文补录2201.lean#L25) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 45 条 · 罚款区间](条文补录001.lean#L483) · [第 46 条 · 罚款区间](条文补录001.lean#L496) · [第 47 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 48 条 · 罚款区间](条文补录001.lean#L520) · [第 49 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [50](施行日期.lean#L1) |
| [唐山市地名管理条例](原文/唐山市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L334) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 4 条 · 并列三项任务](条文补录1101.lean#L156) · [第 5 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 6 条 · 分句条件义务](条文补录601.lean#L144) · [第 7 条 · 分项义务](条文补录301.lean#L350) · [第 8 条 · 分项义务](条文补录301.lean#L371) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L26) · [10](唐山市地名管理条例.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L534) · [第 12 条 · 期限余量](数值规则.lean#L100) · [第 13 条 · 符合要求核对](条文补录3801.lean#L12) · [14](唐山市地名管理条例.lean#L54) · [第 15 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 16 条 · 规定要求核对](条文补录1401.lean#L91) · [第 17 条 · 办理管理主体](条文补录2201.lean#L38) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 19 条 · 禁止](行为规范001.lean#L193) · [第 20 条 · 鼓励事项](条文补录1501.lean#L110) · [第 21 条 · 加强工作](条文补录1701.lean#L90) · [第 22 条 · 并列公开核对](条文补录2301.lean#L40) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 24 条 · 罚款区间](条文补录001.lean#L551) · [第 25 条 · 罚款区间](条文补录001.lean#L564) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 27 条 · 何时开始施行](条文补录001.lean#L577) |
| [唐山市地方立法条例](原文/唐山市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 5 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 7 条 · 条件义务](条文补录401.lean#L262) · [第 8 条 · 办理管理主体](条文补录2201.lean#L51) · [第 9 条 · 主体许可行为](条文补录901.lean#L142) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 11 条 · 并列行为核对](条文补录2301.lean#L54) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 13 条 · 制定编制主体](条文补录2201.lean#L64) · [第 14 条 · 及时办理](条文补录1201.lean#L117) · [第 15 条 · 条件与规范方向核对](条文补录14805.lean#L11) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 条件义务](条文补录401.lean#L275) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 24 条 · 派员职责核对](条文补录2801.lean#L39) · [第 25 条 · 过半数](条文补录101.lean#L126) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [27](唐山市地方立法条例.lean#L11) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 29 条 · 过半数](条文补录101.lean#L140) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 31 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 32 条 · 条件许可行为](条文补录901.lean#L155) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 34 条 · 并列行为核对](条文补录2301.lean#L68) · [第 35 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 36 条 · 并列义务](条文补录401.lean#L301) · [第 37 条 · 分句条件义务](条文补录601.lean#L157) · [38](唐山市地方立法条例.lean#L31) · [第 39 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 40 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 41 条 · 过半数](条文补录101.lean#L153) · [第 42 条 · 可选决策程序](条文补录3101.lean#L124) · [第 43 条 · 可选办理方式](条文补录3101.lean#L138) · [第 44 条 · 期限余量](数值规则.lean#L114) · [第 45 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 46 条 · 日数余量](条文补录001.lean#L590) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 48 条 · 主体许可行为](条文补录901.lean#L168) · [第 49 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 50 条 · 过半数](条文补录101.lean#L168) · [第 51 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 52 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 53 条 · 日数余量](条文补录001.lean#L605) · [第 54 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 55 条 · 条件义务](条文补录401.lean#L314) · [第 56 条 · 列举情形之一](条文补录301.lean#L397) · [第 57 条 · 任一情形](条文补录001.lean#L619) · [第 58 条 · 并列行为核对](条文补录2301.lean#L82) · [第 59 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 60 条 · 何时开始施行](条文补录14201.lean#L84) |
| [唐山市城乡规划条例](原文/唐山市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2) | 85 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 决定审批主体](条文补录2201.lean#L77) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 编制文件](条文补录1601.lean#L103) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L200) · [第 9 条 · 义务](行为规范001.lean#L204) · [第 10 条 · 义务](行为规范001.lean#L208) · [第 11 条 · 分句条件义务](条文补录601.lean#L170) · [第 12 条 · 义务](行为规范001.lean#L212) · [第 13 条 · 及时办理](条文补录1201.lean#L130) · [第 14 条 · 组织实施主体](条文补录2201.lean#L90) · [第 15 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 16 条 · 列举情形之一](条文补录301.lean#L418) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 21 条 · 规划方案核对](条文补录1401.lean#L117) · [第 22 条 · 数量下限](条文补录101.lean#L183) · [第 23 条 · 并列行为核对](条文补录2301.lean#L96) · [第 24 条 · 必经手续要求](条文补录3501.lean#L27) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 26 条 · 义务](行为规范001.lean#L216) · [第 27 条 · 义务](行为规范001.lean#L220) · [第 28 条 · 条件义务](条文补录401.lean#L327) · [第 29 条 · 义务](行为规范001.lean#L224) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 32 条 · 规定要求核对](条文补录1401.lean#L130) · [第 33 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 34 条 · 分句条件禁止](条文补录601.lean#L183) · [第 35 条 · 条件义务](条文补录401.lean#L340) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 39 条 · 条件义务](条文补录401.lean#L353) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 41 条 · 分项义务](条文补录301.lean#L439) · [第 42 条 · 期限余量](数值规则.lean#L128) · [第 43 条 · 条件义务](条文补录401.lean#L366) · [第 44 条 · 阶段义务](条文补录501.lean#L80) · [第 45 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 46 条 · 禁止](行为规范001.lean#L228) · [第 47 条 · 任一情形](条文补录001.lean#L637) · [第 48 条 · 工作日数余量](条文补录001.lean#L653) · [第 49 条 · 工作日数余量](条文补录001.lean#L672) · [第 50 条 · 条件义务](条文补录401.lean#L379) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 53 条 · 数量下限](条文补录101.lean#L195) · [第 54 条 · 工作日数余量](条文补录001.lean#L692) · [第 55 条 · 工作日数余量](条文补录001.lean#L710) · [第 56 条 · 工作日数余量](条文补录001.lean#L727) · [第 57 条 · 工作日数余量](条文补录001.lean#L744) · [第 58 条 · 分句条件义务](条文补录601.lean#L196) · [59](唐山市城乡规划条例.lean#L11) · [第 60 条 · 工作日数余量](条文补录001.lean#L760) · [第 61 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 62 条 · 逐项履行和适用性核对](条文补录7901.lean#L47) · [第 63 条 · 并列行为核对](条文补录2301.lean#L110) · [第 64 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 65 条 · 工作日数余量](条文补录001.lean#L774) · [第 66 条 · 任一情形](条文补录001.lean#L787) · [第 67 条 · 数量上限](条文补录101.lean#L208) · [第 68 条 · 并列义务](条文补录401.lean#L392) · [第 69 条 · 条件义务](条文补录401.lean#L405) · [第 70 条 · 义务与禁止](条文补录601.lean#L209) · [71](唐山市城乡规划条例.lean#L31) · [第 72 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 73 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 74 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 75 条 · 责令事项核对](条文补录2601.lean#L12) · [第 76 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 77 条 · 条件许可行为](条文补录901.lean#L181) · [第 78 条 · 主体许可行为](条文补录901.lean#L194) · [第 79 条 · 可选行为及其限定核对](条文补录14811.lean#L28) · [第 80 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 81 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 82 条 · 法律法规转致](条文补录1001.lean#L104) · [第 83 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 84 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 85 条 · 何时开始施行](条文补录14201.lean#L98) |
| [唐山市城市供水用水管理条例](原文/唐山市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L460) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列三项任务](条文补录1101.lean#L169) · [第 7 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 8 条 · 条件义务](条文补录401.lean#L418) · [第 9 条 · 标准规范核对](条文补录1401.lean#L143) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L235) · [12](唐山市城市供水用水管理条例.lean#L15) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 15 条 · 条件义务](条文补录401.lean#L431) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 征求职责核对](条文补录2801.lean#L91) · [第 18 条 · 分句条件义务](条文补录601.lean#L222) · [第 19 条 · 分项义务](条文补录301.lean#L476) · [第 20 条 · 全部条件](条文补录001.lean#L807) · [第 21 条 · 全部条件](条文补录001.lean#L825) · [第 22 条 · 工作日数余量](条文补录001.lean#L845) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 提前量](条文补录101.lean#L221) · [第 25 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L494) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 28 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 29 条 · 分句条件义务](条文补录601.lean#L235) · [第 30 条 · 日数余量](条文补录001.lean#L863) · [第 31 条 · 义务](行为规范001.lean#L239) · [第 32 条 · 条件许可行为](条文补录901.lean#L207) · [第 33 条 · 前件和对应事项之同时办理](条文补录19501.lean#L44) · [第 34 条 · 义务](行为规范001.lean#L243) · [第 35 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 36 条 · 义务](行为规范001.lean#L247) · [第 37 条 · 办理管理主体](条文补录2201.lean#L103) · [第 38 条 · 阶段义务](条文补录501.lean#L106) · [第 39 条 · 提前量](条文补录101.lean#L235) · [40](唐山市城市供水用水管理条例.lean#L40) · [第 41 条 · 并列原则核对](条文补录1401.lean#L156) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 43 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 44 条 · 分句条件义务](条文补录601.lean#L248) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 46 条 · 签署事项核对](条文补录3001.lean#L25) · [第 47 条 · 义务](行为规范001.lean#L251) · [第 48 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 49 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 50 条 · 罚款区间](条文补录001.lean#L878) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 52 条 · 责令事项核对](条文补录2601.lean#L26) · [第 53 条 · 罚款区间](条文补录001.lean#L891) · [第 54 条 · 罚款区间](条文补录001.lean#L905) · [第 55 条 · 罚款区间](条文补录001.lean#L919) · [第 56 条 · 罚款区间](条文补录001.lean#L937) · [第 57 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 58 条 · 罚款区间](条文补录001.lean#L950) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 61 条 · 何时开始施行](条文补录14201.lean#L112) |
| [唐山市城市市容和环境卫生条例](原文/唐山市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [2](唐山市城市市容和环境卫生条例.lean#L11) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 7 条 · 义务与禁止](条文补录601.lean#L261) · [第 8 条 · 义务](行为规范001.lean#L258) · [第 9 条 · 各级职责](条文补录701.lean#L66) · [第 10 条 · 义务](行为规范001.lean#L262) · [第 11 条 · 办理管理主体](条文补录2201.lean#L116) · [第 12 条 · 罚款区间](条文补录001.lean#L969) · [第 13 条 · 罚款区间](条文补录001.lean#L992) · [第 14 条 · 罚款区间](条文补录001.lean#L1008) · [第 15 条 · 罚款区间](数值规则.lean#L142) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L444) · [第 19 条 · 条件义务](条文补录401.lean#L457) · [第 20 条 · 罚款区间](条文补录001.lean#L1024) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 22 条 · 罚款区间](条文补录001.lean#L1054) · [第 23 条 · 罚款区间](条文补录001.lean#L1068) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 27 条 · 义务](行为规范001.lean#L266) · [第 28 条 · 罚款区间](条文补录001.lean#L1082) · [第 29 条 · 普遍禁止](条文补录701.lean#L79) · [30](唐山市城市市容和环境卫生条例.lean#L70) · [第 31 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 32 条 · 参照事件与行动次序核对](条文补录8201.lean#L41) · [第 33 条 · 罚款区间](条文补录001.lean#L1105) · [第 34 条 · 罚款区间](条文补录001.lean#L1120) · [第 35 条 · 罚款区间](条文补录001.lean#L1133) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L103) · [37](唐山市城市市容和环境卫生条例.lean#L39) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 39 条 · 义务](行为规范001.lean#L270) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 41 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 42 条 · 何时开始施行](条文补录14201.lean#L126) |
| [唐山市城市绿化管理条例](原文/唐山市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L54) · [第 5 条 · 并列三项任务](条文补录1101.lean#L182) · [第 6 条 · 并列两项任务](条文补录1101.lean#L195) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 9 条 · 条件义务](条文补录401.lean#L470) · [第 10 条 · 义务](行为规范001.lean#L277) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 数量下限](条文补录101.lean#L248) · [第 13 条 · 条件义务](条文补录401.lean#L483) · [第 14 条 · 条件义务](条文补录401.lean#L496) · [第 15 条 · 规划方案核对](条文补录1401.lean#L169) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 并列行为核对](条文补录2301.lean#L138) · [第 18 条 · 条件义务](条文补录401.lean#L522) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 20 条 · 日数余量](条文补录001.lean#L1148) · [第 21 条 · 条件义务](条文补录401.lean#L535) · [第 22 条 · 工作日数余量](条文补录001.lean#L1161) · [第 23 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 24 条 · 普遍禁止](条文补录701.lean#L92) · [第 25 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 26 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 27 条 · 并列义务](条文补录401.lean#L548) · [第 28 条 · 义务](行为规范001.lean#L281) · [第 29 条 · 加强工作](条文补录1701.lean#L103) · [第 30 条 · 期限余量](数值规则.lean#L155) · [第 31 条 · 义务](行为规范001.lean#L285) · [第 32 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 33 条 · 逐项权利核对](条文补录4301.lean#L28) · [34](唐山市城市绿化管理条例.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L1175) · [第 36 条 · 罚款区间](条文补录001.lean#L1188) · [37](唐山市城市绿化管理条例.lean#L27) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 39 条 · 倍数罚款](条文补录101.lean#L264) · [第 40 条 · 同版引条前件](条文补录10201.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L1201) · [第 42 条 · 罚款区间](条文补录001.lean#L1221) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 44 条 · 何时开始施行](条文补录14201.lean#L140) |
| [唐山市大气污染防治若干规定](原文/唐山市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列义务](条文补录401.lean#L561) · [第 4 条 · 罚款区间](条文补录001.lean#L1234) · [第 5 条 · 罚款区间](条文补录001.lean#L1254) · [第 6 条 · 罚款区间](条文补录001.lean#L1268) · [7](唐山市大气污染防治若干规定.lean#L11) · [第 8 条 · 罚款区间](条文补录001.lean#L1281) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 10 条 · 罚款区间](条文补录001.lean#L1297) · [第 11 条 · 罚款区间](条文补录001.lean#L1312) · [第 12 条 · 罚款区间](条文补录001.lean#L1326) · [第 13 条 · 罚款区间](数值规则.lean#L169) · [第 14 条 · 罚款区间](条文补录001.lean#L1339) · [第 15 条 · 罚款区间](条文补录001.lean#L1352) · [第 16 条 · 罚款区间](条文补录001.lean#L1367) · [17](唐山市大气污染防治若干规定.lean#L58) · [18](唐山市大气污染防治若干规定.lean#L31) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 20 条 · 何时开始施行](条文补录14201.lean#L157) |
| [唐山市工业遗产保护与利用条例](原文/唐山市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 层级履行核对](条文补录4701.lean#L253) · [第 8 条 · 主体权利行使](条文补录901.lean#L220) · [第 9 条 · 并列义务](条文补录401.lean#L574) · [第 10 条 · 直接负责事项](条文补录801.lean#L146) · [11](唐山市工业遗产保护与利用条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L292) · [第 13 条 · 列举条件择一核对](条文补录4201.lean#L109) · [14](唐山市工业遗产保护与利用条例.lean#L27) · [第 15 条 · 及时办理](条文补录1201.lean#L143) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 17 条 · 公告发布主体](条文补录2201.lean#L129) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 19 条 · 工作日数余量](条文补录001.lean#L1381) · [第 20 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 21 条 · 义务](行为规范001.lean#L296) · [第 22 条 · 加强工作](条文补录1701.lean#L116) · [第 23 条 · 鼓励事项](条文补录1501.lean#L124) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 27 条 · 鼓励事项](条文补录1501.lean#L138) · [第 28 条 · 鼓励事项](条文补录1501.lean#L152) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 30 条 · 限期指令核对](条文补录2601.lean#L40) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 32 条 · 罚款区间](条文补录001.lean#L1397) · [第 33 条 · 罚款区间](条文补录001.lean#L1413) · [第 34 条 · 罚款区间](数值规则.lean#L182) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 36 条 · 何时开始施行](条文补录001.lean#L1426) |
| [唐山市市政工程设施管理条例](原文/唐山市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L264) · [第 2 条 · 地域和事项](条文补录301.lean#L515) · [第 3 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 4 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 5 条 · 原则适用核对](条文补录3801.lean#L26) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 9 条 · 办理程度核对](条文补录2501.lean#L91) · [第 10 条 · 阶段义务](条文补录501.lean#L119) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 12 条 · 条件义务](条文补录401.lean#L587) · [第 13 条 · 办理程度核对](条文补录2501.lean#L104) · [第 14 条 · 禁止行为](条文补录001.lean#L1439) · [第 15 条 · 分句条件义务](条文补录601.lean#L287) · [第 16 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 17 条 · 分项义务](条文补录301.lean#L531) · [第 18 条 · 阶段义务](条文补录501.lean#L132) · [第 19 条 · 分句条件义务](条文补录601.lean#L300) · [第 20 条 · 条件义务](条文补录401.lean#L600) · [第 21 条 · 义务](行为规范001.lean#L303) · [第 22 条 · 禁止行为](条文补录001.lean#L1457) · [第 23 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 24 条 · 分句条件义务](条文补录601.lean#L313) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 26 条 · 办理程度核对](条文补录2501.lean#L117) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 28 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 29 条 · 分项义务](条文补录301.lean#L551) · [第 30 条 · 分项义务](条文补录301.lean#L571) · [31](唐山市市政工程设施管理条例.lean#L11) · [第 32 条 · 禁止行为](条文补录001.lean#L1475) · [33](唐山市市政工程设施管理条例.lean#L26) · [第 34 条 · 禁止行为](条文补录001.lean#L1495) · [第 35 条 · 条件义务](条文补录401.lean#L613) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 38 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 39 条 · 罚款上限](条文补录101.lean#L278) · [第 40 条 · 限期指令核对](条文补录2601.lean#L54) · [第 41 条 · 罚款上限](条文补录101.lean#L289) · [第 42 条 · 罚款上限](条文补录101.lean#L301) · [第 43 条 · 罚款区间](条文补录001.lean#L1511) · [第 44 条 · 罚款区间](条文补录001.lean#L1524) · [第 45 条 · 罚款区间](数值规则.lean#L195) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 48 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 49 条 · 何时开始施行](条文补录14201.lean#L171) |
| [唐山市志愿服务条例](原文/唐山市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f) | 37 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 7 条 · 制定编制主体](条文补录2201.lean#L142) · [8](唐山市志愿服务条例.lean#L11) · [第 9 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 主体许可行为](条文补录901.lean#L233) · [第 15 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 18 条 · 工作措施与目标分列核对](条文补录15001.lean#L12) · [第 19 条 · 两项禁止](条文补录601.lean#L339) · [第 20 条 · 社会公开](条文补录1201.lean#L156) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 分句条件义务](条文补录601.lean#L352) · [第 23 条 · 签署事项核对](条文补录3001.lean#L38) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 25 条 · 禁止](行为规范001.lean#L310) · [第 26 条 · 义务](行为规范001.lean#L314) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 30 条 · 义务](行为规范001.lean#L318) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [32](唐山市志愿服务条例.lean#L35) · [第 33 条 · 条件义务](条文补录401.lean#L626) · [第 34 条 · 条件权利行使](条文补录901.lean#L246) · [第 35 条 · 分句条件义务](条文补录601.lean#L365) · [第 36 条 · 按参照援引核对办理](条文补录9401.lean#L107) · [第 37 条 · 何时开始施行](条文补录001.lean#L1538) |
| [唐山市截瘫疗养院保护利用条例](原文/唐山市截瘫疗养院保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14804.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范001.lean#L325) · [第 5 条 · 义务](行为规范001.lean#L329) · [第 6 条 · 义务](行为规范001.lean#L333) · [第 7 条 · 条件义务](条文补录401.lean#L639) · [第 8 条 · 条件义务](条文补录401.lean#L652) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 10 条 · 周期办理](条文补录1201.lean#L169) · [第 11 条 · 加强工作](条文补录1701.lean#L129) · [12](唐山市截瘫疗养院保护利用条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L337) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L195) · [18](唐山市截瘫疗养院保护利用条例.lean#L41) · [第 19 条 · 罚款区间](数值规则.lean#L208) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 21 条 · 何时开始施行](条文补录14201.lean#L185) |
| [唐山市房地产交易管理条例](原文/唐山市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 制定编制主体](条文补录2201.lean#L155) · [第 6 条 · 加强工作](条文补录1701.lean#L142) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [8](唐山市房地产交易管理条例.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L665) · [第 10 条 · 分项义务](条文补录301.lean#L592) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L54) · [13](唐山市房地产交易管理条例.lean#L72) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 分句条件义务](条文补录601.lean#L378) · [第 16 条 · 工作日数余量](条文补录001.lean#L1551) · [第 17 条 · 义务](行为规范001.lean#L344) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 19 条 · 登记备案要求](条文补录2401.lean#L24) · [第 20 条 · 分项义务](条文补录301.lean#L612) · [第 21 条 · 日数余量](条文补录001.lean#L1575) · [第 22 条 · 禁止行为](条文补录001.lean#L1589) · [第 23 条 · 条件许可行为](条文补录901.lean#L259) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 25 条 · 义务](行为规范001.lean#L348) · [第 26 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 27 条 · 选项和义务分句分别核对](条文补录10301.lean#L76) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 30 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 31 条 · 可选行为记录](条文补录9901.lean#L69) · [第 32 条 · 分项义务](条文补录301.lean#L635) · [第 33 条 · 条件义务](条文补录401.lean#L678) · [第 34 条 · 另有约定援引核对](条文补录8001.lean#L56) · [第 35 条 · 并列行为核对](条文补录2301.lean#L152) · [第 36 条 · 日数余量](条文补录001.lean#L1609) · [第 37 条 · 任一情形](条文补录001.lean#L1624) · [第 38 条 · 分项义务](条文补录301.lean#L657) · [39](唐山市房地产交易管理条例.lean#L35) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 42 条 · 并列行为核对](条文补录2301.lean#L166) · [第 43 条 · 日数余量](条文补录001.lean#L1642) · [第 44 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 45 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 46 条 · 阶段义务](条文补录501.lean#L145) · [第 47 条 · 禁止行为](条文补录001.lean#L1659) · [第 48 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 49 条 · 义务](行为规范001.lean#L352) · [第 50 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 51 条 · 罚款区间](条文补录001.lean#L1682) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 53 条 · 罚款区间](条文补录001.lean#L1695) · [第 54 条 · 罚款区间](条文补录001.lean#L1708) · [第 55 条 · 罚款区间](数值规则.lean#L221) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 57 条 · 罚款区间](条文补录001.lean#L1725) · [第 58 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 59 条 · 按参照援引核对办理](条文补录9401.lean#L126) · [第 60 条 · 何时开始施行](条文补录14201.lean#L199) |
| [唐山市文明行为促进条例](原文/唐山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 并列四项任务](条文补录1101.lean#L208) · [第 5 条 · 义务](行为规范001.lean#L359) · [第 6 条 · 参照事件与行动次序核对](条文补录14807.lean#L11) · [第 7 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 10 条 · 义务](行为规范001.lean#L363) · [第 11 条 · 加强工作](条文补录1701.lean#L155) · [第 12 条 · 义务](行为规范001.lean#L367) · [第 13 条 · 义务](行为规范001.lean#L371) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 17 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 18 条 · 义务](行为规范001.lean#L375) · [第 19 条 · 制定文件](条文补录1601.lean#L220) · [20](唐山市文明行为促进条例.lean#L11) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 22 条 · 义务](行为规范001.lean#L379) · [第 23 条 · 条件权利行使](条文补录901.lean#L272) · [第 24 条 · 鼓励事项](条文补录1501.lean#L180) · [第 25 条 · 并列两项任务](条文补录1101.lean#L221) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 28 条 · 限定方式与履行义务](条文补录13801.lean#L79) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 31 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 32 条 · 鼓励事项](条文补录1501.lean#L208) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 34 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 37 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 39 条 · 并列行为核对](条文补录2301.lean#L180) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [41](唐山市文明行为促进条例.lean#L34) · [第 42 条 · 罚款区间](条文补录001.lean#L1740) · [第 43 条 · 罚款区间](条文补录001.lean#L1753) · [第 44 条 · 罚款区间](条文补录001.lean#L1768) · [第 45 条 · 罚款区间](数值规则.lean#L234) · [第 46 条 · 罚款区间](条文补录001.lean#L1783) · [第 47 条 · 法律法规转致](条文补录1001.lean#L221) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 49 条 · 何时开始施行](条文补录14201.lean#L213) |
| [唐山市文物保护管理办法](原文/唐山市文物保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L285) · [5](唐山市文物保护管理办法.lean#L11) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 层级履行核对](条文补录4701.lean#L268) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 9 条 · 单项禁止记录核对](条文补录14802.lean#L12) · [第 10 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L417) · [12](唐山市文物保护管理办法.lean#L25) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 14 条 · 加强工作](条文补录1701.lean#L168) · [第 15 条 · 可选行为记录](条文补录9901.lean#L88) · [第 16 条 · 分句条件义务](条文补录601.lean#L430) · [17](唐山市文物保护管理办法.lean#L41) · [第 18 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 19 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 22 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 23 条 · 何时开始施行](条文补录14201.lean#L227) |
| [唐山市档案工作管理办法](原文/唐山市档案工作管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L300) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [3](唐山市档案工作管理办法.lean#L51) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 5 条 · 并列行为核对](条文补录2301.lean#L194) · [第 6 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 7 条 · 任一情形](条文补录001.lean#L1797) · [第 8 条 · 阶段义务](条文补录501.lean#L158) · [第 9 条 · 分句条件义务](条文补录601.lean#L443) · [第 10 条 · 阶段义务](条文补录501.lean#L171) · [11](唐山市档案工作管理办法.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L285) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [14](唐山市档案工作管理办法.lean#L27) · [第 15 条 · 禁止](行为规范001.lean#L386) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 17 条 · 周期办理](条文补录1201.lean#L182) · [第 18 条 · 主体许可行为](条文补录901.lean#L298) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L132) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 21 条 · 阶段禁止](条文补录501.lean#L184) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [23](唐山市档案工作管理办法.lean#L64) · [第 24 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 25 条 · 任一情形](条文补录001.lean#L1815) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 28 条 · 条件许可行为](条文补录901.lean#L311) · [第 29 条 · 何时开始施行](条文补录14201.lean#L244) |
| [唐山市水利工程管理办法](原文/唐山市水利工程管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L318) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L191) · [第 4 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 6 条 · 义务](行为规范001.lean#L393) · [第 7 条 · 并列原则核对](条文补录1401.lean#L221) · [第 8 条 · 主体权利行使](条文补录901.lean#L324) · [第 9 条 · 阶段义务](条文补录501.lean#L197) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L138) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 16 条 · 结合情形核对](条文补录2701.lean#L64) · [第 17 条 · 禁止行为](条文补录001.lean#L1833) · [第 18 条 · 分项禁止](条文补录301.lean#L676) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L41) · [21](唐山市水利工程管理办法.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L397) · [第 23 条 · 普遍禁止](条文补录701.lean#L105) · [第 24 条 · 罚款区间](条文补录001.lean#L1854) · [第 25 条 · 罚款区间](数值规则.lean#L247) · [第 26 条 · 罚款区间](条文补录001.lean#L1867) · [第 27 条 · 分句条件义务](条文补录601.lean#L456) · [第 28 条 · 罚款区间](条文补录001.lean#L1885) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L286) · [30](唐山市水利工程管理办法.lean#L40) · [第 31 条 · 主体许可行为](条文补录901.lean#L337) · [第 32 条 · 何时开始施行](条文补录14201.lean#L261) |
| [唐山市消防车通道管理规定](原文/唐山市消防车通道管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b) | 14 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L696) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [4](唐山市消防车通道管理规定.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L713) · [第 6 条 · 义务](行为规范001.lean#L404) · [第 7 条 · 分句条件义务](条文补录601.lean#L469) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [9](唐山市消防车通道管理规定.lean#L30) · [第 10 条 · 罚款区间](数值规则.lean#L260) · [第 11 条 · 逐项分工核对](条文补录4301.lean#L92) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 14 条 · 何时开始施行](条文补录001.lean#L1900) |
| [唐山市港口条例](原文/唐山市港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 5 条 · 义务](行为规范001.lean#L411) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L363) · [8](唐山市港口条例.lean#L11) · [第 9 条 · 规划方案核对](条文补录1401.lean#L234) · [第 10 条 · 征求职责核对](条文补录2801.lean#L104) · [第 11 条 · 阶段义务](条文补录501.lean#L210) · [第 12 条 · 事前履责分支核对](条文补录3701.lean#L166) · [第 13 条 · 条件义务](条文补录401.lean#L691) · [第 14 条 · 工作日数余量](条文补录001.lean#L1913) · [第 15 条 · 数量上限](条文补录101.lean#L312) · [第 16 条 · 并列行为核对](条文补录2301.lean#L208) · [17](唐山市港口条例.lean#L54) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 21 条 · 日数余量](条文补录001.lean#L1931) · [第 22 条 · 并列义务](条文补录401.lean#L704) · [第 23 条 · 义务](行为规范001.lean#L415) · [第 24 条 · 义务](行为规范001.lean#L419) · [第 25 条 · 加强工作](条文补录1701.lean#L181) · [第 26 条 · 义务](行为规范001.lean#L423) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 29 条 · 义务](行为规范001.lean#L427) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 33 条 · 制定文件](条文补录1601.lean#L311) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 35 条 · 阶段义务](条文补录501.lean#L223) · [第 36 条 · 义务](行为规范001.lean#L431) · [第 37 条 · 义务](行为规范001.lean#L435) · [第 38 条 · 分句条件义务](条文补录601.lean#L482) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 40 条 · 义务](行为规范001.lean#L439) · [41](唐山市港口条例.lean#L28) · [第 42 条 · 罚款区间](条文补录001.lean#L1945) · [第 43 条 · 罚款区间](数值规则.lean#L279) · [第 44 条 · 罚款区间](条文补录001.lean#L1958) · [第 45 条 · 列举行为行政处分核对](条文补录3401.lean#L54) · [第 46 条 · 何时开始施行](条文补录14201.lean#L278) |
| [唐山市爱国卫生与健康促进条例](原文/唐山市爱国卫生与健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 义务](行为规范001.lean#L446) · [第 5 条 · 义务](行为规范001.lean#L450) · [6](唐山市爱国卫生与健康促进条例.lean#L11) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 8 条 · 分项义务](条文补录301.lean#L735) · [第 9 条 · 村居委员会职责](条文补录701.lean#L131) · [第 10 条 · 义务](行为规范001.lean#L454) · [第 11 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L458) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [15](唐山市爱国卫生与健康促进条例.lean#L33) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 18 条 · 义务](行为规范001.lean#L462) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [21](唐山市爱国卫生与健康促进条例.lean#L59) · [第 22 条 · 推进职责核对](条文补录2801.lean#L130) · [第 23 条 · 加强工作](条文补录1701.lean#L194) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 25 条 · 标准规范核对](条文补录1401.lean#L247) · [第 26 条 · 义务](行为规范001.lean#L466) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 28 条 · 罚款区间](条文补录001.lean#L1972) · [第 29 条 · 罚款区间](数值规则.lean#L292) · [第 30 条 · 罚款区间](条文补录001.lean#L1985) · [第 31 条 · 法律法规转致](条文补录1001.lean#L325) · [第 32 条 · 何时开始施行](条文补录14201.lean#L292) |
| [唐山市物业管理条例](原文/唐山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4) | 89 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L354) · [第 2 条 · 地域和事项](条文补录301.lean#L756) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 并列两项任务](条文补录1101.lean#L234) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 10 条 · 义务](行为规范001.lean#L473) · [第 11 条 · 义务](行为规范001.lean#L477) · [第 12 条 · 条件许可行为](条文补录901.lean#L350) · [第 13 条 · 加强工作](条文补录1701.lean#L207) · [第 14 条 · 日数余量](条文补录001.lean#L1998) · [第 15 条 · 数量上限](条文补录101.lean#L324) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 17 条 · 义务](行为规范001.lean#L481) · [第 18 条 · 办理管理主体](条文补录2201.lean#L168) · [第 19 条 · 日数余量](条文补录001.lean#L2012) · [第 20 条 · 义务](行为规范001.lean#L485) · [第 21 条 · 分项义务](条文补录301.lean#L772) · [第 22 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L108) · [第 25 条 · 分项义务](条文补录301.lean#L790) · [第 26 条 · 层级履行核对](条文补录4701.lean#L283) · [第 27 条 · 条件许可行为](条文补录901.lean#L363) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 29 条 · 日数余量](条文补录001.lean#L2031) · [第 30 条 · 日数余量](条文补录001.lean#L2048) · [第 31 条 · 义务](行为规范001.lean#L489) · [第 32 条 · 日数余量](条文补录001.lean#L2065) · [第 33 条 · 按项核对审议与决定事项](条文补录9301.lean#L80) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 35 条 · 数量上限](条文补录101.lean#L336) · [第 36 条 · 分项义务](条文补录301.lean#L815) · [第 37 条 · 日数余量](条文补录001.lean#L2081) · [第 38 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 39 条 · 分句条件义务](条文补录601.lean#L508) · [第 40 条 · 日数余量](条文补录001.lean#L2100) · [第 41 条 · 日数余量](条文补录001.lean#L2115) · [第 42 条 · 义务](行为规范001.lean#L493) · [第 43 条 · 触发事实下的义务记录](条文补录14806.lean#L13) · [第 44 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 45 条 · 日数余量](条文补录001.lean#L2131) · [第 46 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 47 条 · 分项义务](条文补录301.lean#L844) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 49 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 50 条 · 并列时效核对](条文补录2301.lean#L222) · [51](唐山市物业管理条例.lean#L11) · [第 52 条 · 条件义务](条文补录401.lean#L717) · [第 53 条 · 条件义务](条文补录401.lean#L730) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 55 条 · 数量下限](条文补录101.lean#L349) · [第 56 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 58 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 59 条 · 分项禁止](条文补录301.lean#L869) · [60](唐山市物业管理条例.lean#L35) · [第 61 条 · 条件许可行为](条文补录901.lean#L376) · [第 62 条 · 任一情形](条文补录001.lean#L2147) · [第 63 条 · 规定要求核对](条文补录1401.lean#L273) · [第 64 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 65 条 · 条件义务](条文补录401.lean#L743) · [第 66 条 · 条件许可行为](条文补录901.lean#L389) · [第 67 条 · 可选办理方式](条文补录3101.lean#L208) · [第 68 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 69 条 · 同句分段核对禁止与义务](条文补录14809.lean#L12) · [第 70 条 · 行动合法性核对](条文补录2501.lean#L169) · [71](唐山市物业管理条例.lean#L64) · [第 72 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 73 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 74 条 · 期限余量](数值规则.lean#L305) · [第 75 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 76 条 · 罚款上限](条文补录101.lean#L362) · [第 77 条 · 罚款区间](条文补录001.lean#L2167) · [第 78 条 · 罚款区间](条文补录001.lean#L2180) · [第 79 条 · 罚款区间](条文补录001.lean#L2193) · [第 80 条 · 罚款区间](条文补录001.lean#L2206) · [第 81 条 · 罚款区间](条文补录001.lean#L2219) · [第 82 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 83 条 · 罚款区间](条文补录001.lean#L2232) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 85 条 · 罚款区间](条文补录001.lean#L2245) · [第 86 条 · 罚款区间](条文补录001.lean#L2258) · [第 87 条 · 条件许可行为](条文补录901.lean#L402) · [第 88 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 89 条 · 何时开始施行](条文补录14201.lean#L306) |
| [唐山市献血用血条例](原文/唐山市献血用血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d) | 37 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 制度运行与推行核对](条文补录14202.lean#L11) · [3](唐山市献血用血条例.lean#L75) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [8](唐山市献血用血条例.lean#L89) · [第 9 条 · 义务](行为规范001.lean#L500) · [10](唐山市献血用血条例.lean#L106) · [第 11 条 · 义务](行为规范001.lean#L504) · [第 12 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [13](唐山市献血用血条例.lean#L209) · [第 14 条 · 办理程度核对](条文补录2501.lean#L182) · [第 15 条 · 禁止](行为规范001.lean#L508) · [16](唐山市献血用血条例.lean#L120) · [17](唐山市献血用血条例.lean#L133) · [18](唐山市献血用血条例.lean#L147) · [19](唐山市献血用血条例.lean#L11) · [20](唐山市献血用血条例.lean#L160) · [第 21 条 · 单项政策用词核对](条文补录14810.lean#L10) · [22](唐山市献血用血条例.lean#L44) · [第 23 条 · 义务](行为规范001.lean#L512) · [24](唐山市献血用血条例.lean#L173) · [第 25 条 · 义务](行为规范001.lean#L516) · [第 26 条 · 阶段义务](条文补录501.lean#L236) · [第 27 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 28 条 · 罚款区间](数值规则.lean#L318) · [第 29 条 · 罚款上限](条文补录101.lean#L373) · [第 30 条 · 责令事项核对](条文补录2601.lean#L68) · [第 31 条 · 罚款上限](条文补录101.lean#L384) · [第 32 条 · 分句条件义务](条文补录601.lean#L521) · [33](唐山市献血用血条例.lean#L186) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 35 条 · 条件许可行为](条文补录901.lean#L415) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L68) · [第 37 条 · 何时开始施行](条文补录14201.lean#L320) |
| [唐山市生态环境保护条例](原文/唐山市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L372) · [第 2 条 · 地域和事项](条文补录301.lean#L891) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 5 条 · 义务](行为规范001.lean#L523) · [第 6 条 · 义务](行为规范001.lean#L527) · [第 7 条 · 并列四项任务](条文补录1101.lean#L247) · [第 8 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 11 条 · 义务](行为规范001.lean#L531) · [12](唐山市生态环境保护条例.lean#L11) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 15 条 · 义务](行为规范001.lean#L535) · [第 16 条 · 制定文件](条文补录1601.lean#L337) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 18 条 · 加强工作](条文补录1701.lean#L220) · [第 19 条 · 层级履行核对](条文补录4701.lean#L298) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 25 条 · 义务](行为规范001.lean#L539) · [第 26 条 · 办理程度核对](条文补录2501.lean#L195) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 28 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 29 条 · 禁止行为](条文补录001.lean#L2277) · [第 30 条 · 层级履行核对](条文补录4701.lean#L313) · [第 31 条 · 列举情形之一](条文补录301.lean#L907) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 33 条 · 义务](行为规范001.lean#L543) · [第 34 条 · 阶段义务](条文补录501.lean#L249) · [第 35 条 · 禁止](行为规范001.lean#L547) · [第 36 条 · 层级履行核对](条文补录4701.lean#L328) · [第 37 条 · 义务](行为规范001.lean#L551) · [第 38 条 · 登记备案要求](条文补录2401.lean#L37) · [第 39 条 · 规定要求核对](条文补录1401.lean#L286) · [第 40 条 · 并列义务](条文补录401.lean#L756) · [第 41 条 · 公示公开要求](条文补录2401.lean#L50) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 43 条 · 义务](行为规范001.lean#L555) · [第 44 条 · 主体许可行为](条文补录901.lean#L428) · [第 45 条 · 条件权利行使](条文补录901.lean#L441) · [第 46 条 · 义务](行为规范001.lean#L559) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 48 条 · 倍数罚款](条文补录101.lean#L395) · [第 49 条 · 罚款区间](数值规则.lean#L331) · [第 50 条 · 罚款区间](条文补录001.lean#L2295) · [第 51 条 · 罚款区间](条文补录001.lean#L2308) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L71) · [53](唐山市生态环境保护条例.lean#L30) · [第 54 条 · 何时开始施行](条文补录001.lean#L2321) |
| [唐山市社会信用建设促进条例](原文/唐山市社会信用建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L390) · [第 2 条 · 地域和事项](条文补录301.lean#L926) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 加强工作](条文补录1701.lean#L233) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 9 条 · 义务](行为规范001.lean#L566) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 11 条 · 义务](行为规范001.lean#L570) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 13 条 · 政策表述与资格](条文补录1901.lean#L419) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 15 条 · 义务](行为规范001.lean#L574) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 18 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 19 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 20 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 21 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 23 条 · 阶段义务](条文补录501.lean#L262) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 26 条 · 工作日数余量](条文补录001.lean#L2334) · [第 27 条 · 层级履行核对](条文补录4701.lean#L343) · [第 28 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 29 条 · 鼓励事项](条文补录1501.lean#L236) · [第 30 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 32 条 · 禁令中的两个并列分支](条文补录11801.lean#L12) · [第 33 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [35](唐山市社会信用建设促进条例.lean#L59) · [36](唐山市社会信用建设促进条例.lean#L11) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 39 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 42 条 · 规定要求核对](条文补录1401.lean#L312) · [第 43 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 44 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 45 条 · 阶段义务](条文补录501.lean#L275) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 47 条 · 期限余量](数值规则.lean#L344) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 49 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [50](唐山市社会信用建设促进条例.lean#L27) · [第 51 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 54 条 · 法律法规转致](条文补录1001.lean#L390) · [第 55 条 · 何时开始施行](条文补录001.lean#L2352) |
| [唐山市职工工资集体协商条例](原文/唐山市职工工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 地域和事项](条文补录301.lean#L943) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 4 条 · 条件许可行为](条文补录901.lean#L454) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 7 条 · 义务](行为规范001.lean#L581) · [第 8 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 11 条 · 同一记录可选事项核对](条文补录6701.lean#L251) · [第 12 条 · 数量上限](条文补录101.lean#L409) · [第 13 条 · 分句条件义务](条文补录601.lean#L560) · [14](唐山市职工工资集体协商条例.lean#L11) · [第 15 条 · 工作日数余量](条文补录001.lean#L2365) · [第 16 条 · 决定审批主体](条文补录2201.lean#L181) · [第 17 条 · 可选行为记录](条文补录9901.lean#L107) · [第 18 条 · 日数余量](条文补录001.lean#L2380) · [第 19 条 · 分项义务](条文补录301.lean#L960) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 21 条 · 义务](行为规范001.lean#L585) · [22](唐山市职工工资集体协商条例.lean#L29) · [第 23 条 · 日数余量](条文补录001.lean#L2393) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 25 条 · 报告报送要求](条文补录2401.lean#L63) · [第 26 条 · 如实提供](条文补录1201.lean#L208) · [第 27 条 · 明示途径核对](条文补录2701.lean#L77) · [第 28 条 · 日数余量](条文补录001.lean#L2407) · [第 29 条 · 比例下限](条文补录101.lean#L421) · [第 30 条 · 数量上限](条文补录101.lean#L436) · [第 31 条 · 日数余量](条文补录001.lean#L2420) · [第 32 条 · 日数余量](条文补录001.lean#L2438) · [第 33 条 · 日数余量](条文补录001.lean#L2457) · [第 34 条 · 任一情形](条文补录001.lean#L2471) · [第 35 条 · 义务](行为规范001.lean#L589) · [第 36 条 · 条件许可行为](条文补录901.lean#L467) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 38 条 · 会同职责核对](条文补录2801.lean#L156) · [第 39 条 · 期限余量](数值规则.lean#L359) · [第 40 条 · 条件许可行为](条文补录901.lean#L480) · [第 41 条 · 罚款区间](条文补录001.lean#L2490) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 44 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 45 条 · 何时开始施行](条文补录14201.lean#L334) |
| [唐山市节约用水若干规定](原文/唐山市节约用水若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L426) · [第 2 条 · 地域和事项](条文补录301.lean#L981) · [第 3 条 · 加强工作](条文补录1701.lean#L246) · [第 4 条 · 村居委员会职责](条文补录701.lean#L157) · [第 5 条 · 罚款区间](条文补录001.lean#L2513) · [第 6 条 · 会同办理](条文补录1201.lean#L221) · [第 7 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 8 条 · 并列两项任务](条文补录1101.lean#L260) · [第 9 条 · 罚款区间](条文补录001.lean#L2532) · [第 10 条 · 加强工作](条文补录1701.lean#L259) · [第 11 条 · 罚款区间](条文补录001.lean#L2546) · [第 12 条 · 罚款区间](数值规则.lean#L372) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 14 条 · 加强工作](条文补录1701.lean#L272) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L288) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 17 条 · 罚款区间](条文补录001.lean#L2561) · [18](唐山市节约用水若干规定.lean#L11) · [19](唐山市节约用水若干规定.lean#L36) · [第 20 条 · 何时开始施行](条文补录14201.lean#L348) |
| [唐山市邮政条例](原文/唐山市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L444) · [第 2 条 · 地域和事项](条文补录301.lean#L997) · [第 3 条 · 直接负责事项](条文补录801.lean#L266) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 并列五项任务](条文补录1101.lean#L273) · [第 6 条 · 标准规范核对](条文补录1401.lean#L325) · [第 7 条 · 日数余量](条文补录001.lean#L2575) · [第 8 条 · 期限余量](数值规则.lean#L386) · [第 9 条 · 义务](行为规范001.lean#L596) · [第 10 条 · 义务](行为规范001.lean#L600) · [第 11 条 · 规定要求核对](条文补录1401.lean#L338) · [第 12 条 · 分项禁止](条文补录301.lean#L1013) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 14 条 · 日数余量](条文补录001.lean#L2589) · [第 15 条 · 数量下限](条文补录101.lean#L447) · [第 16 条 · 条件义务](条文补录401.lean#L769) · [第 17 条 · 条件义务](条文补录401.lean#L782) · [第 18 条 · 义务](行为规范001.lean#L604) · [19](唐山市邮政条例.lean#L11) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 22 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L608) · [第 24 条 · 分项禁止](条文补录301.lean#L1035) · [25](唐山市邮政条例.lean#L60) · [第 26 条 · 义务](行为规范001.lean#L612) · [第 27 条 · 数量下限](条文补录101.lean#L458) · [第 28 条 · 日数余量](条文补录001.lean#L2604) · [第 29 条 · 义务](行为规范001.lean#L616) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L403) · [31](唐山市邮政条例.lean#L32) · [第 32 条 · 罚款区间](条文补录001.lean#L2619) · [第 33 条 · 罚款区间](条文补录001.lean#L2632) · [第 34 条 · 罚款区间](条文补录001.lean#L2646) · [第 35 条 · 罚款区间](条文补录001.lean#L2659) · [第 36 条 · 罚款上限](条文补录101.lean#L475) · [第 37 条 · 罚款区间](条文补录002.lean#L14) · [第 38 条 · 罚款区间](条文补录002.lean#L30) · [第 39 条 · 限期指令核对](条文补录2601.lean#L82) · [第 40 条 · 罚款区间](条文补录002.lean#L43) · [第 41 条 · 何时开始施行](条文补录14201.lean#L362) |
| [唐山市防灾减灾救灾条例](原文/唐山市防灾减灾救灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31) | 51 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L1056) · [3](唐山市防灾减灾救灾条例.lean#L65) · [第 4 条 · 层级履行核对](条文补录4701.lean#L358) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 6 条 · 职责分工事项](条文补录801.lean#L281) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 组织活动](条文补录1701.lean#L285) · [第 11 条 · 并列两项任务](条文补录1101.lean#L286) · [第 12 条 · 义务](行为规范001.lean#L623) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 14 条 · 任一情形](条文补录002.lean#L56) · [第 15 条 · 并列两项任务](条文补录1101.lean#L299) · [第 16 条 · 规定要求核对](条文补录1401.lean#L351) · [第 17 条 · 并列两项任务](条文补录1101.lean#L312) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L489) · [20](唐山市防灾减灾救灾条例.lean#L11) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 22 条 · 并列三项任务](条文补录1101.lean#L325) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 24 条 · 层级履行核对](条文补录4701.lean#L373) · [第 25 条 · 数量下限](条文补录101.lean#L486) · [第 26 条 · 鼓励事项](条文补录1501.lean#L250) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 29 条 · 层级履行核对](条文补录4701.lean#L388) · [第 30 条 · 义务](行为规范001.lean#L627) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L222) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L142) · [33](唐山市防灾减灾救灾条例.lean#L39) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 36 条 · 组织活动](条文补录1701.lean#L298) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 38 条 · 首项核对可选方式](条文补录17501.lean#L75) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 40 条 · 及时办理](条文补录1201.lean#L247) · [第 41 条 · 条件义务](条文补录401.lean#L795) · [第 42 条 · 分句条件义务](条文补录601.lean#L599) · [第 43 条 · 组织开展职责核对](条文补录2801.lean#L169) · [第 44 条 · 条件义务](条文补录401.lean#L808) · [第 45 条 · 结合情形核对](条文补录2701.lean#L103) · [第 46 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 47 条 · 责任转致核对](条文补录3301.lean#L26) · [第 48 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L83) · [第 49 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 51 条 · 何时开始施行](条文补录14201.lean#L376) |
| [唐山市防震减灾条例](原文/唐山市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917) | 53 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L1073) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 层级履行核对](条文补录4701.lean#L403) · [第 9 条 · 并列义务](条文补录401.lean#L821) · [第 10 条 · 义务](行为规范001.lean#L634) · [第 11 条 · 明示途径核对](条文补录2701.lean#L116) · [第 12 条 · 办理依据核对](条文补录3801.lean#L54) · [第 13 条 · 阶段义务](条文补录501.lean#L301) · [第 14 条 · 分句条件禁止](条文补录601.lean#L612) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 17 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 18 条 · 阶段义务](条文补录501.lean#L314) · [第 19 条 · 两项禁止](条文补录601.lean#L625) · [第 20 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 21 条 · 规划方案核对](条文补录1401.lean#L364) · [第 22 条 · 直接负责事项](条文补录801.lean#L311) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 25 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 26 条 · 义务](行为规范001.lean#L638) · [27](唐山市防震减灾条例.lean#L11) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 29 条 · 层级履行核对](条文补录4701.lean#L418) · [第 30 条 · 办理程度核对](条文补录2501.lean#L234) · [第 31 条 · 层级履行核对](条文补录4701.lean#L433) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 33 条 · 报请办理环节与受文机关](条文补录29201.lean#L26) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 37 条 · 层级履行核对](条文补录4701.lean#L448) · [第 38 条 · 事后履责分支核对](条文补录3701.lean#L208) · [第 39 条 · 阶段义务](条文补录501.lean#L327) · [第 40 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [41](唐山市防震减灾条例.lean#L27) · [第 42 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 44 条 · 加强工作](条文补录1701.lean#L311) · [第 45 条 · 周期办理](条文补录1201.lean#L273) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 47 条 · 任一情形](条文补录002.lean#L76) · [第 48 条 · 罚款区间](条文补录002.lean#L93) · [第 49 条 · 罚款区间](数值规则.lean#L399) · [第 50 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L101) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 52 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 53 条 · 何时开始施行](条文补录14201.lean#L390) |
| [唐山市集中式饮用水水源地保护管理条例](原文/唐山市集中式饮用水水源地保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 并列原则核对](条文补录1401.lean#L377) · [4](唐山市集中式饮用水水源地保护管理条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 7 条 · 义务](行为规范001.lean#L645) · [第 8 条 · 制定编制主体](条文补录2201.lean#L194) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 10 条 · 层级履行核对](条文补录4701.lean#L463) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 12 条 · 层级履行核对](条文补录4701.lean#L478) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L247) · [第 14 条 · 分句条件义务](条文补录601.lean#L638) · [第 15 条 · 条件义务](条文补录401.lean#L834) · [第 16 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 17 条 · 分项义务](条文补录301.lean#L1089) · [第 18 条 · 分项义务](条文补录301.lean#L1109) · [第 19 条 · 分项义务](条文补录301.lean#L1134) · [第 20 条 · 分项义务](条文补录301.lean#L1153) · [第 21 条 · 分项义务](条文补录301.lean#L1173) · [第 22 条 · 层级履行核对](条文补录4701.lean#L493) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 25 条 · 阶段义务](条文补录501.lean#L340) · [第 26 条 · 加强工作](条文补录1701.lean#L324) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 28 条 · 分句条件义务](条文补录601.lean#L664) · [第 29 条 · 责任转致核对](条文补录3301.lean#L40) · [30](唐山市集中式饮用水水源地保护管理条例.lean#L28) · [第 31 条 · 罚款区间](条文补录002.lean#L109) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 33 条 · 罚款区间](条文补录002.lean#L122) · [第 34 条 · 罚款区间](条文补录002.lean#L138) · [第 35 条 · 罚款区间](数值规则.lean#L417) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 37 条 · 何时开始施行](条文补录14201.lean#L404) |
| [唐山市预防未成年人犯罪条例](原文/唐山市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f) | 51 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 未满周岁](条文补录101.lean#L505) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 5 条 · 分项义务](条文补录301.lean#L1193) · [第 6 条 · 分项义务](条文补录301.lean#L1214) · [第 7 条 · 分项义务](条文补录301.lean#L1234) · [第 8 条 · 及时办理](条文补录1201.lean#L286) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 11 条 · 办理要求中的列举方式核对](条文补录9001.lean#L41) · [第 12 条 · 可选办理方式](条文补录3101.lean#L236) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 14 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L1253) · [第 16 条 · 列举情形之一](条文补录301.lean#L1276) · [第 17 条 · 分项义务](条文补录301.lean#L1296) · [第 18 条 · 结合特定情况办理](条文补录1801.lean#L168) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 20 条 · 义务与禁止](条文补录601.lean#L677) · [第 21 条 · 同句分段核对可选行为与义务](条文补录14809.lean#L30) · [22](唐山市预防未成年人犯罪条例.lean#L11) · [第 23 条 · 及时办理](条文补录1201.lean#L299) · [第 24 条 · 村居委员会职责](条文补录701.lean#L235) · [第 25 条 · 分句条件义务](条文补录601.lean#L690) · [第 26 条 · 条件义务](条文补录401.lean#L847) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 28 条 · 义务](行为规范001.lean#L652) · [第 29 条 · 条件许可行为](条文补录901.lean#L493) · [第 30 条 · 鼓励事项](条文补录1501.lean#L264) · [第 31 条 · 层级履行核对](条文补录4701.lean#L508) · [第 32 条 · 机构身份与应办事项记录](条文补录14808.lean#L10) · [第 33 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [34](唐山市预防未成年人犯罪条例.lean#L34) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 36 条 · 适用语境与选择办理](条文补录13801.lean#L164) · [第 37 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L131) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 40 条 · 年满周岁](条文补录101.lean#L517) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 48 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 51 条 · 何时开始施行](条文补录002.lean#L155) |
| [清东陵保护管理办法](原文/清东陵保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L68) · [4](清东陵保护管理办法.lean#L11) · [第 5 条 · 普遍禁止](条文补录701.lean#L248) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 7 条 · 直接负责事项](条文补录801.lean#L341) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L12) · [10](清东陵保护管理办法.lean#L39) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L28) · [第 15 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 18 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 19 条 · 何时开始施行](条文补录14201.lean#L418) |
| [唐山市人民代表大会常务委员会关于修改部分地方性法规的决定](原文/唐山市人民代表大会常务委员会关于修改部分地方性法规的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c86aa3820) | 待核 | [原文第 128 行](原文/唐山市人民代表大会常务委员会关于修改部分地方性法规的决定.md?plain=1#L128) · [节选 · 自公布之日起算](条文节选.lean#L8) |
| [唐山市人民代表大会常务委员会关于修改部分法规的决定](原文/唐山市人民代表大会常务委员会关于修改部分法规的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c90503824) | 待核 | [原文第 44 行](原文/唐山市人民代表大会常务委员会关于修改部分法规的决定.md?plain=1#L44) · [节选 · 自公布之日起算](条文节选.lean#L28) |
| [唐山市人民代表大会常务委员会关于废止地方性法规中若干行政许可规定的决定](原文/唐山市人民代表大会常务委员会关于废止地方性法规中若干行政许可规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f64e53fba49e6) | 待核 | [原文第 29 行](原文/唐山市人民代表大会常务委员会关于废止地方性法规中若干行政许可规定的决定.md?plain=1#L29) · [节选 · 农药经营许可废止涉及的条号](条文节选.lean#L48) |
| [唐山市人民代表大会常务委员会关于第二批废止地方性法规中若干行政许可规定的决定](原文/唐山市人民代表大会常务委员会关于第二批废止地方性法规中若干行政许可规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f64c4cd034974) | 待核 | [原文第 27 行](原文/唐山市人民代表大会常务委员会关于第二批废止地方性法规中若干行政许可规定的决定.md?plain=1#L27) · [节选 · 废止的审批规定](条文节选.lean#L68) |
