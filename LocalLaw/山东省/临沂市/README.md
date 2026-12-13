# 临沂市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 25 件**　共归档 25 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,160 / 1,160 个可计条号，其中 1,135 条涉及具体规则，另有 25 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [临沂商城国际化促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f)

索引公布日 2026-09-23，施行日 2026-11-25。

> 第四十三条　市、县（区）人民政府及其有关部门应当按照鼓励创新的原则，对临沂商城国际化发展中的新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。

[第 43 条 · 国际化发展中新领域的分类监管程序 · 查看 Lean 形式化](临沂商城国际化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国际化发展中新领域的分类监管程序。市、县（区）政府及其有关部门须按性质和特点分类制定并实行监管规则和标准，不得简单禁止或放任不管 -/
def classifiedOversightProcedureMet
    (coveredAuthorityAndSubject adoptedClassifiedRulesAndStandards
      appliedClassifiedRulesAndStandards simplyBans leavesUnregulated : Bool) : Bool :=
  !coveredAuthorityAndSubject ||
    (adoptedClassifiedRulesAndStandards && appliedClassifiedRulesAndStandards &&
      !simplyBans && !leavesUnregulated)

theorem prohibitionOrOmissionFailsReview
    (adopted applied bans unregulated : Bool)
    (h : bans = true ∨ unregulated = true) :
    classifiedOversightProcedureMet true adopted applied bans unregulated = false := by
  rcases h with h | h
  · simp [classifiedOversightProcedureMet, h]
  · simp [classifiedOversightProcedureMet, h]

example : classifiedOversightProcedureMet true true true false false = true := by decide
example : classifiedOversightProcedureMet true true false false false = false := by decide
example : classifiedOversightProcedureMet true true true true false = false := by decide
```

</details>

> 第四十六条　本条例自2026年11月25日起施行。

[第 46 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261125 day

theorem boundary : ¬ started 20261124 ∧ started 20261125 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [临沂市12345政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第三条　热线工作坚持以人民为中心，遵循党委领导、政府负责、部门协同、社会参与、问题导向、主动治理的原则。

[第 3 条 · 热线工作原则 · 查看 Lean 形式化](临沂市12345政务服务便民热线条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线工作原则。分别记录以人民为中心及六项应遵循原则，按所列要求的合取判断。 -/
structure HotlinePrinciples where
  peopleCentered : Bool
  partyLeadership : Bool
  governmentResponsibility : Bool
  departmentalCoordination : Bool
  publicParticipation : Bool
  problemOrientation : Bool
  proactiveGovernance : Bool

def followsHotlinePrinciples (p : HotlinePrinciples) : Prop :=
  p.peopleCentered = true ∧ p.partyLeadership = true ∧
  p.governmentResponsibility = true ∧ p.departmentalCoordination = true ∧
  p.publicParticipation = true ∧ p.problemOrientation = true ∧
  p.proactiveGovernance = true

theorem hotlinePrinciplesRequireCoordinationAndParticipation (p : HotlinePrinciples)
    (h : followsHotlinePrinciples p) :
    p.departmentalCoordination = true ∧ p.publicParticipation = true :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

example : followsHotlinePrinciples ⟨true, true, true, true, true, true, true⟩ := by
  unfold followsHotlinePrinciples
  decide

example : ¬ followsHotlinePrinciples ⟨true, true, true, true, false, true, true⟩ := by
  unfold followsHotlinePrinciples
  decide
```

</details>

> 第十一条　诉求人提出诉求不受非法干预、压制和打击报复，正常生活和生产经营活动不受非法干扰，涉及的个人隐私、个人信息、商业秘密等依法受到保护。

[第 11 条 · 诉求人保护 · 查看 Lean 形式化](临沂市12345政务服务便民热线条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诉求人保护。将提出诉求时的非法干预、压制与打击报复、正常生活及经营的非法干扰，以及涉诉隐私和秘密未受依法保护，作为分立的保护事项。 -/
structure RequesterProtection where
  illegalIntervention : Bool
  suppression : Bool
  retaliation : Bool
  illegalPersonalLifeDisruption : Bool
  illegalBusinessDisruption : Bool
  privacyProtectedByLaw : Bool
  personalInformationProtectedByLaw : Bool
  tradeSecretsProtectedByLaw : Bool

def requesterProtectionSatisfied (p : RequesterProtection) : Prop :=
  p.illegalIntervention = false ∧ p.suppression = false ∧ p.retaliation = false ∧
  p.illegalPersonalLifeDisruption = false ∧ p.illegalBusinessDisruption = false ∧
  p.privacyProtectedByLaw = true ∧ p.personalInformationProtectedByLaw = true ∧
  p.tradeSecretsProtectedByLaw = true

theorem requesterProtectionRulesOutRetaliation (p : RequesterProtection)
    (h : requesterProtectionSatisfied p) :
    p.retaliation = false ∧ p.personalInformationProtectedByLaw = true :=
  ⟨h.2.2.1, h.2.2.2.2.2.2.1⟩

example : requesterProtectionSatisfied ⟨false, false, false, false, false, true, true, true⟩ := by
  unfold requesterProtectionSatisfied
  decide

example : ¬ requesterProtectionSatisfied ⟨false, false, true, false, false, true, true, true⟩ := by
  unfold requesterProtectionSatisfied
  decide
```

</details>

> 第三十一条　经热线督办仍未解决的诉求，市、县（区）热线工作机构可以联合新闻媒体进行媒体监督。新闻媒体应当发挥舆论监督作用，将监督情况在“12345·临沂首发”客户端等进行公开。

[第 31 条 · 媒体监督的启动 · 查看 Lean 形式化](临沂市12345政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体监督的启动。热线督办后诉求仍未解决时，热线工作机构可以联合媒体监督。 -/
def mediaSupervisionPermitted (followedUp resolved : Bool) : Bool :=
  followedUp && !resolved

theorem maySuperviseWithMediaAfterUnresolvedFollowUp (followedUp resolved : Bool)
    (followUp : followedUp = true) (unresolved : resolved = false) :
    mediaSupervisionPermitted followedUp resolved = true := by
  simp [mediaSupervisionPermitted, followUp, unresolved]

example : mediaSupervisionPermitted true false = true := by decide
example : mediaSupervisionPermitted true true = false := by decide
```

</details>

> 第三十三条　对下列诉求办理事项，可以邀请人大代表、政协委员进行监督：
> （一）诉求反映量大、社会关注度高的；
> （二）群众满意率低、造成不良社会影响的；
> （三）屡次整改落实不力、反复治理未取得明显成效的；
> （四）其他需要进行监督的。

[第 33 条 · 邀请代表和委员监督 · 查看 Lean 形式化](临沂市12345政务服务便民热线条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邀请代表和委员监督。前三类各含两项条件，满足任一类或其他需要监督的情形时，可以邀请人大代表、政协委员监督。 -/
def representativeSupervisionPermitted
    (manyReports highAttention lowSatisfaction adverseImpact
      repeatedPoorRemediation repeatedIneffectiveGovernance otherNeed : Bool) : Bool :=
  (manyReports && highAttention) || (lowSatisfaction && adverseImpact) ||
    (repeatedPoorRemediation && repeatedIneffectiveGovernance) || otherNeed

theorem mayInviteAfterRepeatedIneffectiveRemediation
    (manyReports highAttention lowSatisfaction adverseImpact otherNeed : Bool) :
    representativeSupervisionPermitted manyReports highAttention lowSatisfaction
      adverseImpact true true otherNeed = true := by
  simp [representativeSupervisionPermitted]

example : representativeSupervisionPermitted true true false false false false false = true := by decide
example : representativeSupervisionPermitted true false true false true false false = false := by decide
```

</details>

### [临沂市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59)

索引公布日 2023-03-30，施行日 2023-05-01。

> 第三十条　任何单位和个人不得实施下列危害供热设施安全的行为：
> （一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施；
> （二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施；
> （三）擅自将自有用热设施与供热管网连接；
> （四）擅自开启或者关闭供热管道上的公共阀门；
> （五）利用供热管道或者支架悬挂物体；
> （六）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物；
> （七）在规定的供热设施安全间距范围内，爆破、挖坑、掘土或者打桩；
> （八）在规定的供热设施安全间距范围内，堆放垃圾、杂物、易燃易爆等危险物品，排放污水、腐蚀性液体或者气体；
> （九）其他危害供热设施安全的行为。

[第 30 条 · 第六项中的建筑物、构筑物建设和深根植物种植 · 查看 Lean 形式化](临沂市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项中的建筑物、构筑物建设和深根植物种植。上述行为发生在规定的供热设施安全间距范围内时，属于本项禁止范围 -/
inductive Art30LandUse where
  | constructBuilding
  | constructStructure
  | plantDeepRootedVegetation
  | other
  deriving DecidableEq

def art30RestrictedLandUse (withinSpacing : Bool) (activity : Art30LandUse) : Bool :=
  withinSpacing && match activity with
  | .constructBuilding | .constructStructure | .plantDeepRootedVegetation => true
  | .other => false

theorem art30_outsideSpacing (activity : Art30LandUse) :
    art30RestrictedLandUse false activity = false := by
  rfl

example : art30RestrictedLandUse true .constructStructure = true := by decide
example : art30RestrictedLandUse false .constructStructure = false := by decide
example : art30RestrictedLandUse true .plantDeepRootedVegetation = true := by decide
example : art30RestrictedLandUse true .other = false := by decide
```

</details>

### [临沂市健康乡村条例](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50)

索引公布日 2021-05-27，施行日 2021-07-01。

> 第四十一条　乡镇卫生院（社区卫生服务中心）、村卫生室应当对农村地区慢性非传染性疾病及其致病危险因素开展监测、调查和综合防控干预，及时发现高危人群，为患者和高危人群提供诊疗、早期干预、随访管理和健康教育等服务。

[第 41 条 · 卫生服务机构的健康教育职责 · 查看 Lean 形式化](临沂市健康乡村条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生服务机构的健康教育职责。乡镇卫生院（社区卫生服务中心）和村卫生室应为患者和高危人群提供健康教育服务 -/
def healthEducationDutyMet
    (isCoveredFacility educatesPatients educatesHighRiskGroup : Bool) : Bool :=
  !isCoveredFacility || (educatesPatients && educatesHighRiskGroup)

theorem bothGroupsNeedHealthEducation (educatesPatients educatesHighRiskGroup : Bool) :
    healthEducationDutyMet true educatesPatients educatesHighRiskGroup = true ↔
      educatesPatients = true ∧ educatesHighRiskGroup = true := by
  cases educatesPatients <;> cases educatesHighRiskGroup <;> simp [healthEducationDutyMet]

example : healthEducationDutyMet true true true = true := by decide
example : healthEducationDutyMet true true false = false := by decide
```

</details>

### [临沂市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688)

索引公布日 2021-12-03，施行日 2022-05-01。

> 第七条　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织和养老服务行业协会、老年人组织、慈善组织、志愿服务组织等社会组织，根据职责或者章程参与养老服务工作。

[第 7 条 · 群团组织及社会组织参与养老服务 · 查看 Lean 形式化](临沂市养老服务条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群团组织及社会组织参与养老服务。列举组织归入相应类别，并为条文中的等保留同类组织；本条参与规则以职责或者章程为依据。 -/
inductive ElderCareOrganization where
  | laborUnion | communistYouthLeague | womensFederation | disabledPersonsFederation
  | redCross | otherMassOrganization
  | elderCareIndustryAssociation | olderPersonsOrganization | charity
  | volunteerOrganization | otherSocialOrganization | outsideCategories
  deriving DecidableEq

def elderCareParticipationApplies (org : ElderCareOrganization)
    (withinDuties withinCharter : Bool) : Prop :=
  org ≠ .outsideCategories ∧ (withinDuties = true ∨ withinCharter = true)

theorem associationCharterSuffices :
    elderCareParticipationApplies .elderCareIndustryAssociation false true :=
  ⟨by decide, Or.inr rfl⟩

example : elderCareParticipationApplies .volunteerOrganization true false := by
  unfold elderCareParticipationApplies
  decide

example : ¬ elderCareParticipationApplies .charity false false := by
  unfold elderCareParticipationApplies
  decide

example : ¬ elderCareParticipationApplies .outsideCategories true true := by
  unfold elderCareParticipationApplies
  decide
```

</details>

> 第二十条　未经法定程序，任何组织和个人不得擅自改变养老服务设施建设用地用途或者依法规划建设、配置的养老服务设施使用性质。

[第 20 条 · 养老服务设施及建设用地用途变更 · 查看 Lean 形式化](临沂市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施及建设用地用途变更。未经法定程序，不得擅自改变养老服务设施建设用地用途或依法规划建设、配置的养老服务设施使用性质。 -/
def unauthorizedElderCareChange
    (landUseChanged plannedFacilityUseChanged statutoryProcedure : Bool) : Bool :=
  (landUseChanged || plannedFacilityUseChanged) && !statutoryProcedure

theorem statutoryProcedureExcludesUnauthorizedChange
    (landUseChanged plannedFacilityUseChanged : Bool) :
    unauthorizedElderCareChange landUseChanged plannedFacilityUseChanged true = false := by
  simp [unauthorizedElderCareChange]

example : unauthorizedElderCareChange false true false = true := by decide
example : unauthorizedElderCareChange true true true = false := by decide
```

</details>

> 第三十二条　县（区）人民政府民政部门应当会同乡镇人民政府、街道办事处制定社区养老服务设施统一利用方案，统筹利用社区养老服务资源，优化社区养老服务功能布局，推进"十五分钟"居家社区养老服务圈建设。

[第 32 条 · 社区养老服务设施统一利用方案 · 查看 Lean 形式化](临沂市养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区养老服务设施统一利用方案。县（区）民政部门应当会同乡镇人民政府、街道办事处制定统一利用方案。 -/
def jointCommunityCarePlanComplete
    (planPrepared townshipCollaboration streetOfficeCollaboration : Bool) : Bool :=
  planPrepared && townshipCollaboration && streetOfficeCollaboration

theorem jointPlanRequiresBothCollaborations (townshipCollaboration streetOfficeCollaboration : Bool) :
    jointCommunityCarePlanComplete true townshipCollaboration streetOfficeCollaboration =
      (townshipCollaboration && streetOfficeCollaboration) := rfl

example : jointCommunityCarePlanComplete true true true = true := by decide
example : jointCommunityCarePlanComplete true true false = false := by decide
```

</details>

### [临沂市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd)

索引公布日 2016-11-26。

> 第三条　制定和实施城乡规划，应当以人为本，落实创新、协调、绿色、开放、共享的发展理念，遵循下列原则：
> （一）坚持城乡统筹、合理布局、节约土地、集约发展，正确处理近期建设与长远发展的关系；
> （二）注重改善城乡生态环境，促进资源、能源节约和综合利用，保护耕地、森林、河流、湿地等自然资源；
> （三）先规划后建设、先地下后地上，优先发展基础设施和公共服务设施，科学开发和利用地下空间；
> （四）妥善保护历史文化遗产，保持沂蒙地方特色和传统风貌；
> （五）符合区域人口发展、国防建设、防灾减灾和公共卫生、公共安全需要。

[第 3 条 · 编制实施的一般原则 · 查看 Lean 形式化](临沂市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编制实施的一般原则。遵守先规划后建设、先地下后地上的顺序要求。 -/
def planningSequenceMet (planFirst undergroundFirst : Bool) : Bool :=
  planFirst && undergroundFirst

theorem planningSequenceMetExamples : planningSequenceMet true true = true ∧
    planningSequenceMet false true = false := by decide

example : planningSequenceMet true true = true := by decide
example : planningSequenceMet false true = false := by decide
```

</details>

> 第三十二条　建设单位或者个人取得建设用地规划许可证后，方可办理土地使用权权属证明手续。

[第 32 条 · 土地权属证明办理前置条件 · 查看 Lean 形式化](临沂市城乡规划条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地权属证明办理前置条件。取得建设用地规划许可证是办理权属证明手续的前置条件。 -/
def landTitlePlanningPrerequisite (permitIssued permitBeforeApplication : Bool) : Bool :=
  permitIssued && permitBeforeApplication

theorem landTitlePlanningPrerequisiteExamples : landTitlePlanningPrerequisite true true = true ∧
    landTitlePlanningPrerequisite true false = false := by decide

example : landTitlePlanningPrerequisite true true = true := by decide
example : landTitlePlanningPrerequisite true false = false := by decide
```

</details>

> 第三十七条　对区域交通影响较大的建设项目，市、县人民政府应当组织公安机关交通管理、城乡规划、住房城乡建设、交通运输等有关部门进行交通影响评价。对道路交通有重大不利影响又无法消除的重大建设项目，城乡规划主管部门不予批准。

[第 37 条 · 项目交通影响评价 · 查看 Lean 形式化](临沂市城乡规划条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目交通影响评价。项目对区域交通的影响较大时，市县人民政府须组织有关部门评价。 -/
def trafficReviewDuty (cityOrCounty majorRegionalImpact : Bool) : Bool :=
  cityOrCounty && majorRegionalImpact

theorem trafficReviewDutyExamples : trafficReviewDuty true true = true ∧
    trafficReviewDuty true false = false := by decide

example : trafficReviewDuty true true = true := by decide
example : trafficReviewDuty true false = false := by decide
```

</details>

> 第三十九条　建设单位或者个人取得建设工程规划许可证后，方可办理建设工程施工许可等手续。

[第 39 条 · 施工许可办理前置条件 · 查看 Lean 形式化](临沂市城乡规划条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工许可办理前置条件。取得建设工程规划许可证是办理工程施工许可等手续的前置条件。 -/
def constructionPlanningPrerequisite (permitIssued permitBeforeApplication : Bool) : Bool :=
  permitIssued && permitBeforeApplication

theorem constructionPlanningPrerequisiteExamples : constructionPlanningPrerequisite true true = true ∧
    constructionPlanningPrerequisite true false = false := by decide

example : constructionPlanningPrerequisite true true = true := by decide
example : constructionPlanningPrerequisite true false = false := by decide
```

</details>

> 第六十条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由有关主管部门责令停止建设；尚可采取改正措施消除对规划实施影响的，责令限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除对规划实施影响的，依法拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
> 前款所称无法采取改正措施消除影响应当依法拆除的情形，除《山东省城乡规划条例》规定的以外，还包括以下各项：
> （一）擅自占用河道建设经营性建筑物或者构筑物的；
> （二）侵占消防、救护、人防工程等紧急通道所属城乡公共空间或者公共服务设施用地的；
> （三）擅自在原有建筑上加建非公共使用功能建筑物、构筑物的；
> （四）对既有建筑物安全产生影响无法消除的。

[第 60 条 · 可改正情形的罚款幅度 · 查看 Lean 形式化](临沂市城乡规划条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可改正情形的罚款幅度。无证或违反许可证规定建设且可以改正消除影响的，罚款比例为百分之五至百分之十，包含两端。 -/
def correctableFineRate (unpermitted permitViolation correctable : Bool) (percent : Nat) : Bool :=
  (unpermitted || permitViolation) && correctable && decide (5 ≤ percent ∧ percent ≤ 10)

theorem correctableFineRateExamples : correctableFineRate true false true 5 = true ∧
    correctableFineRate true false true 11 = false := by decide

example : correctableFineRate true false true 5 = true := by decide
example : correctableFineRate true false true 11 = false := by decide
```

</details>

> 第六十二条　本条例自2017年3月1日起施行。

[第 62 条 · 何时开始施行 · 查看 Lean 形式化](临沂市城乡规划条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。采用年月日整数编码，核对施行日与其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def planningCommencement (day : Nat) : Bool :=
  decide (20170301 ≤ day)

theorem planningCommencementExamples : planningCommencement 20170301 = true ∧
    planningCommencement 20170228 = false := by decide

example : planningCommencement 20170301 = true := by decide
example : planningCommencement 20170228 = false := by decide
```

</details>

### [临沂市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第二十二条　在城乡居民住宅区等人口密集区域及医院、学校、幼儿园、养老机构等其他需要特殊保护的区域及其周边，现有化工、涂装、印刷、家具制造等产生含挥发性有机物废气的生产经营项目，应当逐步迁出或者升级改造。

[第 22 条 · 现有排放项目的迁出或改造 · 查看 Lean 形式化](临沂市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现有排放项目的迁出或改造。保护区域及其周边的现有生产经营项目，产生含挥发性有机物废气的，应当逐步迁出或升级改造。 -/
def existingProjectComplies (protectedVicinity existing emitsVoc
    phasedRelocation upgraded : Bool) : Bool :=
  !(protectedVicinity && existing && emitsVoc) || phasedRelocation || upgraded

theorem eitherMeasureSatisfiesExistingProjectDuty (phasedRelocation upgraded : Bool) :
    existingProjectComplies true true true phasedRelocation upgraded =
      (phasedRelocation || upgraded) := rfl

example : existingProjectComplies true true true false true = true := by decide
example : existingProjectComplies true true true false false = false := by decide
```

</details>

> 第三十六条　城市建成区内河道及河流沿线、道路沿线、临时闲置土地中的裸露地面及其他裸露地面，应当由下列单位或者个人采取绿化、遮盖或者透水铺装等方法防治扬尘污染：
> （一）国有土地由使用人或者管理人负责，没有使用人或者管理人的由市、县（区）人民政府确定的部门负责；
> （二）集体土地由所有人或者使用人负责。

[第 36 条 · 城市建成区裸露地面防尘责任主体 · 查看 Lean 形式化](临沂市大气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区裸露地面防尘责任主体。城市建成区国有裸地由使用人或者管理人负责，两者均无时由政府确定的部门负责。集体裸地由所有人或者使用人负责。 -/
inductive DustControlRole where
  | user | manager | owner | designatedDepartment

def dustControlDuty (builtUpArea bareGround stateOwned hasUser hasManager : Bool)
    (role : DustControlRole) : Bool :=
  builtUpArea && bareGround &&
    (match role with
     | .user => hasUser
     | .manager => stateOwned && hasManager
     | .owner => !stateOwned
     | .designatedDepartment => stateOwned && !hasUser && !hasManager)

theorem designatedDepartmentIsFallback (hasUser hasManager : Bool) :
    dustControlDuty true true true hasUser hasManager .designatedDepartment =
      (!hasUser && !hasManager) := rfl

example : dustControlDuty true true true false false .designatedDepartment = true := by decide
example : dustControlDuty true true true false true .designatedDepartment = false := by decide
example : dustControlDuty true true false false false .owner = true := by decide
```

</details>

### [临沂市文明乡村条例](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb)

索引公布日 2022-07-28，施行日 2022-10-01。

> 第三十五条　村民委员会应当积极组织村民参与"星级文明户""最美家庭""五好家庭""好婆婆""好媳妇""好青年"等文明创建和主题活动，推动形成见贤思齐、崇德向善的文明新风尚。

[第 35 条 · 组织村民参与文明创建和主题活动 · 查看 Lean 形式化](临沂市文明乡村条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织村民参与文明创建和主题活动。村民委员会应积极组织村民参与文明创建和主题活动 -/
def committeeParticipationDutyMet
    (isVillageCommittee organizesResidentParticipation : Bool) : Bool :=
  !isVillageCommittee || organizesResidentParticipation

theorem eventAloneDoesNotFulfillCommitteeDuty :
    committeeParticipationDutyMet true false = false := by decide

example : committeeParticipationDutyMet true true = true := by decide
example : committeeParticipationDutyMet false false = true := by decide
```

</details>

> 第四十条　各级人民政府应当建立和运用文化科技卫生"三下乡"等平台载体，组织开展赠送书籍、文艺汇演等活动，推动文化资源向农村倾斜。

[第 40 条 · 各级人民政府的农村文化活动职责 · 查看 Lean 形式化](临沂市文明乡村条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府的农村文化活动职责。人民政府应当建立和运用相关平台并组织开展文化活动 -/
def ruralCultureDutyMet
    (isGovernment establishedPlatform usesPlatform organizesActivities : Bool) : Bool :=
  !isGovernment || (establishedPlatform && usesPlatform && organizesActivities)

theorem establishedPlatformNeedsUseAndActivities (usesPlatform organizesActivities : Bool) :
    ruralCultureDutyMet true true usesPlatform organizesActivities = true ↔
      usesPlatform = true ∧ organizesActivities = true := by
  cases usesPlatform <;> cases organizesActivities <;> simp [ruralCultureDutyMet]

example : ruralCultureDutyMet true true true true = true := by decide
example : ruralCultureDutyMet true true false true = false := by decide
```

</details>

### [临沂市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第九条　鼓励下列行为：
> （一）见义勇为；
> （二）紧急救助；
> （三）无偿献血，捐献造血干细胞、遗体、人体器官（组织）；
> （四）慈善公益活动；
> （五）志愿服务活动。

[第 9 条 · 第四项和第五项 · 查看 Lean 形式化](临沂市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项和第五项。慈善公益和志愿服务列入鼓励事项 -/
def encouragedCivicActivity (charitablePublicBenefit volunteerService : Bool) : Bool :=
  charitablePublicBenefit || volunteerService

theorem volunteerServiceEncouraged :
    encouragedCivicActivity false true = true := by decide

example : encouragedCivicActivity true false = true := by decide
example : encouragedCivicActivity false false = false := by decide
```

</details>

> 第二十六条　市、县（区）人民政府及有关部门应当建立文明行为记录制度，对获得县级以上道德模范、优秀志愿者等称号，或者文明行为按照规定受到县级以上人民政府表彰的，记入个人档案或者个人信用记录，并录入公共信用信息平台，但是受表彰人员自愿放弃的除外。

[第 26 条 · 文明行为记录条件 · 查看 Lean 形式化](临沂市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为记录条件。获得县级以上相应称号或者按规定受到县级以上人民政府表彰者，除自愿放弃外，须记入个人档案或个人信用记录并录入公共信用信息平台 -/
def civicRecordComplies (qualifyingTitle qualifyingCommendation optedOut
    personalArchive personalCredit publicPlatform : Bool) : Bool :=
  !(qualifyingTitle || qualifyingCommendation) || optedOut ||
    ((personalArchive || personalCredit) && publicPlatform)

theorem personalRecordRequired :
    civicRecordComplies false true false false false true = false := by decide

example : civicRecordComplies true false false false true true = true := by decide
example : civicRecordComplies true false true false false false = true := by decide
example : civicRecordComplies true false false true false false = false := by decide
```

</details>

> 第三十二条　公安机关交通管理、交通运输等主管部门应当倡导文明出行，建设实时、全覆盖的道路监控系统，实现城市道路交通管理执法的常态化、规范化，依法制止交通不文明行为，及时查处交通违法行为。

[第 32 条 · 交通违法行为查处 · 查看 Lean 形式化](临沂市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通违法行为查处。主管部门对交通违法行为负及时查处义务 -/
def meetsTrafficEnforcementDuty (trafficViolation timelyInvestigationAndHandling : Bool) : Bool :=
  !trafficViolation || timelyInvestigationAndHandling

theorem untimelyTrafficEnforcement :
    meetsTrafficEnforcementDuty true false = false := by decide

example : meetsTrafficEnforcementDuty true true = true := by decide
example : meetsTrafficEnforcementDuty false false = true := by decide
```

</details>

> 第三十五条　公安机关应当依法制止和查处扰乱公共秩序、危害网络安全等违反治安管理的不文明行为。

[第 35 条 · 扰乱公共秩序的行为 · 查看 Lean 形式化](临沂市文明行为促进条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扰乱公共秩序的行为。对扰乱公共秩序且违反治安管理的不文明行为，公安机关负依法制止和查处义务 -/
def compliesWithPublicOrderDuty (qualifyingConduct lawfullyStopped lawfullyHandled : Bool) : Bool :=
  !qualifyingConduct || (lawfullyStopped && lawfullyHandled)

theorem publicOrderHandlingRequired :
    compliesWithPublicOrderDuty true true false = false := by decide

example : compliesWithPublicOrderDuty true true true = true := by decide
example : compliesWithPublicOrderDuty true false true = false := by decide
```

</details>

### [临沂市法治乡村条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8)

索引公布日 2021-12-03，施行日 2022-05-01。

> 第十条　市、县（区）人民政府有关部门和乡镇人民政府、街道办事处应当落实"谁执法谁普法"的普法责任制，制定普法责任清单，结合工作职能和特点，通过以案普法、以案释法和案例指导等方式，宣传与农民生产生活密切相关的法律、法规。

[第 10 条 · 普法责任制和责任清单 · 查看 Lean 形式化](临沂市法治乡村条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普法责任制和责任清单。市、县（区）政府有关部门、乡镇政府和街道办事处应落实谁执法谁普法责任制并制定普法责任清单 -/
def fulfillsLegalEducationResponsibility (responsibilitySystemImplemented listPrepared : Bool) : Bool :=
  responsibilitySystemImplemented && listPrepared

theorem responsibilityListRequired :
    fulfillsLegalEducationResponsibility true false = false := by decide

example : fulfillsLegalEducationResponsibility true true = true := by decide
example : fulfillsLegalEducationResponsibility false true = false := by decide
```

</details>

> 第四十五条　市、县（区）人民政府公安机关应当深化农村警务建设，开展农村治安防范工作指导，排查整治农村治安、交通安全隐患，防范和打击违法犯罪。

[第 45 条 · 农村交通安全隐患 · 查看 Lean 形式化](临沂市法治乡村条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村交通安全隐患。市、县（区）人民政府公安机关应排查整治农村交通安全隐患 -/
def meetsRuralTrafficHazardDuty (trafficHazardsChecked trafficHazardsRemediated : Bool) : Bool :=
  trafficHazardsChecked && trafficHazardsRemediated

theorem trafficHazardRemediationRequired :
    meetsRuralTrafficHazardDuty true false = false := by decide

example : meetsRuralTrafficHazardDuty true true = true := by decide
example : meetsRuralTrafficHazardDuty false true = false := by decide
```

</details>

### [临沂市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d)

索引公布日 2020-01-15，施行日 2020-01-15。

> 第一条　为了加强烟花爆竹燃放管理，减少环境污染，保障公共安全和人身财产安全，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的环境与安全 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境与安全。目的包括降低污染与保障公共及人身财产安全。 -/
def addressesCorePurposes (pollution publicSafety personalPropertySafety : Bool) : Bool :=
  pollution && publicSafety && personalPropertySafety

theorem addressesCorePurposesExamples : addressesCorePurposes true true true = true ∧
    addressesCorePurposes true false true = false := by decide

example : addressesCorePurposes true true true = true := by decide
example : addressesCorePurposes true false true = false := by decide
```

</details>

> 第三条　市、县（区）人民政府应当加强对烟花爆竹燃放管理工作的组织领导，统筹协调烟花爆竹燃放管理工作，并将烟花爆竹燃放管理相关经费列入财政预算。
> 乡镇人民政府、街道办事处应当宣传引导和督促本辖区单位和个人遵守本条例，配合有关部门做好烟花爆竹燃放的监督管理工作。

[第 3 条 · 市县级政府组织与经费 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县级政府组织与经费。市县级政府须组织领导、统筹协调并列入预算。 -/
def governmentManagementDutiesMet (leadership coordination budgeted : Bool) : Bool :=
  leadership && coordination && budgeted

theorem governmentManagementDutiesMetExamples : governmentManagementDutiesMet true true true = true ∧
    governmentManagementDutiesMet true true false = false := by decide

example : governmentManagementDutiesMet true true true = true := by decide
example : governmentManagementDutiesMet true true false = false := by decide
```

</details>

> 第五条　本市主城区长春路以南，烟汕线---温泉路---沃尔沃路一线以西，华夏路---罗程路---龙潭路---火炬路---湖北路向西延伸至京沪高速公路一线以北，京沪高速公路以东形成的闭合区域为禁止燃放烟花爆竹区域。禁止燃放烟花爆竹区域内全年禁止燃放烟花爆竹。
> 兰山区、罗庄区、河东区禁止燃放烟花爆竹区域以外的其他区域为限制燃放烟花爆竹区域。限制燃放烟花爆竹区域内，农历除夕、正月初一、正月十五全天允许燃放烟花爆竹，其他时间禁止燃放。
> 市、区人民政府可以根据实际需要，依法合理扩大禁止燃放烟花爆竹的区域，延长限制燃放烟花爆竹区域的禁止燃放时间，并向社会公布。

[第 5 条 · 调整后的公告 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调整后的公告。市区级政府扩大区域或者延长禁止时间时须公告。 -/
def adjustmentAnnouncementRequired (cityOrDistrict areaExpanded periodExtended : Bool) : Bool :=
  cityOrDistrict && (areaExpanded || periodExtended)

theorem adjustmentAnnouncementRequiredExamples : adjustmentAnnouncementRequired true false true = true ∧
    adjustmentAnnouncementRequired true false false = false := by decide

example : adjustmentAnnouncementRequired true false true = true := by decide
example : adjustmentAnnouncementRequired true false false = false := by decide
```

</details>

> 第六条　各县人民政府可以根据大气污染防治的需要和当地特点，划定并公布本行政区域禁止或者限制燃放烟花爆竹的区域、时段。

[第 6 条 · 县政府依法划定及公布 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县政府依法划定及公布。县政府根据防治需要和当地特点作出本行政区域的划定并公布。 -/
def countyDesignationConditionsMet (sameCounty pollutionNeed localConditions published : Bool) : Bool :=
  sameCounty && pollutionNeed && localConditions && published

theorem countyDesignationConditionsMetExamples : countyDesignationConditionsMet true true true true = true ∧
    countyDesignationConditionsMet true true true false = false := by decide

example : countyDesignationConditionsMet true true true true = true := by decide
example : countyDesignationConditionsMet true true true false = false := by decide
```

</details>

> 第七条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）高架路、过街天桥、立交桥、隧道、地下空间；
> （四）易燃易爆物品生产、经营、储存单位；
> （五）输变电、燃气、燃油等设施安全保护区内；
> （六）机关办公区域、医疗机构、教育机构、养老机构、公共文化场所、宗教活动场所；
> （七）山林、景区、湿地、烈士陵园等重点防火区；
> （八）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 除禁止燃放烟花爆竹区域外，县（区）人民政府应当在前款规定的地点组织设置统一的禁止燃放警示标志。

[第 7 条 · 警示标志设置 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标志设置。对禁燃区域外的条文所列地点，县区政府须组织设置统一标志。 -/
def warningSignRequired (listedSite withinProhibitedZone : Bool) : Bool :=
  listedSite && !withinProhibitedZone

theorem warningSignRequiredExamples : warningSignRequired true false = true ∧
    warningSignRequired true true = false := by decide

example : warningSignRequired true false = true := by decide
example : warningSignRequired true true = false := by decide
```

</details>

> 第十一条　在允许燃放烟花爆竹的区域、时间内，提倡下列行为：
> （一）少放或者不放烟花爆竹；
> （二）使用无污染、噪声小的烟花爆竹替代品；
> （三）定点燃放烟花爆竹。

[第 11 条 · 少放或者不放的倡导 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 少放或者不放的倡导。在允许区域和时间内倡导节制或不燃放。 -/
def restraintAdvocacyApplies (allowedArea allowedTime : Bool) : Bool :=
  allowedArea && allowedTime

theorem restraintAdvocacyAppliesExamples : restraintAdvocacyApplies true true = true ∧
    restraintAdvocacyApplies true false = false := by decide

example : restraintAdvocacyApplies true true = true := by decide
example : restraintAdvocacyApplies true false = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹的区域、地点和限制燃放烟花爆竹区域的禁止燃放时间内，从事庆典、婚庆、殡仪、宴席等服务的单位或者个人，不得为服务对象提供燃放烟花爆竹相关服务，并应当对违法燃放烟花爆竹的行为进行劝阻。

[第 14 条 · 服务从业者禁止提供相关服务 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务从业者禁止提供相关服务。在法定禁放区域、地点或者禁放时段内，从事所列服务的单位或个人不得提供相关服务。 -/
def providerRestrictionApplies (coveredProvider prohibitedArea prohibitedSite prohibitedPeriod : Bool) : Bool :=
  coveredProvider && (prohibitedArea || prohibitedSite || prohibitedPeriod)

theorem providerRestrictionAppliesExamples : providerRestrictionApplies true false false true = true ∧
    providerRestrictionApplies true false false false = false := by decide

example : providerRestrictionApplies true false false true = true := by decide
example : providerRestrictionApplies true false false false = false := by decide
```

</details>

> 第十五条　单位和个人发现有违反本条例违法行为的，有权向公安机关举报。经查证属实的，对举报人给予奖励。
> 举报奖励办法由市人民政府公安机关制定并向社会公布。

[第 15 条 · 举报奖励 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报奖励。向公安机关报告的违法行为经查证属实后，对举报人给予奖励。 -/
def reportRewardDue (reportedToPolice confirmed : Bool) : Bool :=
  reportedToPolice && confirmed

theorem reportRewardDueExamples : reportRewardDue true true = true ∧
    reportRewardDue true false = false := by decide

example : reportRewardDue true true = true := by decide
example : reportRewardDue true false = false := by decide
```

</details>

> 第二十条　本条例自公布之日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](临沂市烟花爆竹燃放管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。采用年月日整数编码，核对施行日与其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworksCommencement (day : Nat) : Bool :=
  decide (20200115 ≤ day)

theorem fireworksCommencementExamples : fireworksCommencement 20200115 = true ∧
    fireworksCommencement 20200114 = false := by decide

example : fireworksCommencement 20200115 = true := by decide
example : fireworksCommencement 20200114 = false := by decide
```

</details>

### [临沂市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490)

索引公布日 2024-07-25，施行日 2024-10-01。

> 第三条　本市物业管理纳入基层社会治理体系，坚持党委领导、政府主导、业主自治、多方参与的工作格局。

[第 3 条 · 物业管理工作格局 · 查看 Lean 形式化](临沂市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理工作格局。纳入基层社会治理并兼具党委领导、政府主导、业主自治、多方参与。 -/
def propertyGovernancePrinciples (localGovernance partyLead governmentLead ownerAutonomy participation : Bool) : Bool :=
  localGovernance && partyLead && governmentLead && ownerAutonomy && participation

theorem propertyGovernancePrinciplesExamples : propertyGovernancePrinciples true true true true true = true ∧
    propertyGovernancePrinciples true true true false true = false := by decide

example : propertyGovernancePrinciples true true true true true = true := by decide
example : propertyGovernancePrinciples true true true false true = false := by decide
```

</details>

> 第十八条　物业管理委员会由居民委员会、村民委员会、建设单位指派的代表以及业主组成，成员人数应当为七人以上的单数，其中业主所占比例不得低于总人数的二分之一。物业管理委员会主任由居民委员会、村民委员会的代表担任。

[第 18 条 · 成员人数与业主比例 · 查看 Lean 形式化](临沂市物业管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成员人数与业主比例。总人数须为不少于七人的奇数，业主人数不得低于总人数的一半。 -/
def committeeComposition (total owners : Nat) : Bool :=
  decide (7 ≤ total ∧ total % 2 = 1 ∧ owners ≤ total ∧ total ≤ 2 * owners)

theorem committeeCompositionExamples : committeeComposition 7 4 = true ∧
    committeeComposition 7 3 = false := by decide

example : committeeComposition 7 4 = true := by decide
example : committeeComposition 7 3 = false := by decide
```

</details>

> 第三十八条　市、县（区）人民政府相关部门和机构应当按照各自职责履行与物业管理有关的监督管理职责，做好下列工作：
> （一）发展改革部门负责制定和调整实行政府指导价的物业服务收费标准；
> （二）公安机关负责开展社区（村）警务工作，加强住宅小区内治安防范，对安防情况开展监督检查，查处危害公共安全、扰乱公共秩序的违法行为；
> （三）民政部门负责指导社区（村）加强居家养老服务设施和管理服务设施的维护管理；
> （四）自然资源和规划部门负责建设项目的批后规划管理，以及未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设行为的监督检查；
> （五）城市管理部门负责住宅小区内生活垃圾的收集、运输和处理的监督管理，查处违反绿化、城镇容貌和环境卫生等法律、法规的违法行为；
> （六）卫生健康部门负责住宅小区内传染病的防控指导和生活饮用水的卫生监督；
> （七）市场监督管理部门负责住宅小区内电梯等特种设备安全的监督检查，查处违反市场监督管理法律、法规的违法行为；
> （八）消防救援机构负责督促落实消防安全责任，查处影响消防设施和消防车通道使用等违反消防法律、法规的违法行为；
> （九）其他部门和机构在各自职责范围内做好有关工作。
> 市、县（区）人民政府应当根据法律、法规的制定、修改和废止情况，及时调整、明确涉及物业管理的执法主体和执法事项，并向社会公布。

[第 38 条 · 执法主体和事项的调整公告 · 查看 Lean 形式化](临沂市物业管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法主体和事项的调整公告。市县区政府根据规范变化及时调整明确执法主体及事项并向社会公布。 -/
def enforcementUpdateComplete (subjectsClarified mattersClarified publicNotice : Bool) : Bool :=
  subjectsClarified && mattersClarified && publicNotice

theorem enforcementUpdateCompleteExamples : enforcementUpdateComplete true true true = true ∧
    enforcementUpdateComplete true true false = false := by decide

example : enforcementUpdateComplete true true true = true := by decide
example : enforcementUpdateComplete true true false = false := by decide
```

</details>

### [临沂市献血条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275)

索引公布日 2019-02-12，施行日 2019-05-01。

> 第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，推动献血事业健康发展，根据《中华人民共和国献血法》《山东省实施〈中华人民共和国献血法〉办法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的权益及事业发展 · 查看 Lean 形式化](临沂市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的权益及事业发展。目的同时包括保障献血者和用血者身体健康及推动献血事业发展。 -/
def donationPurposeComponent (donorHealth recipientHealth development : Bool) : Bool :=
  donorHealth && recipientHealth && development

theorem donationPurposeComponentExamples : donationPurposeComponent true true true = true ∧
    donationPurposeComponent true true false = false := by decide

example : donationPurposeComponent true true true = true := by decide
example : donationPurposeComponent true true false = false := by decide
```

</details>

> 第二条　本市行政区域内的献血、采血、供血、用血及其相关活动，适用本条例。

[第 2 条 · 属地适用范围 · 查看 Lean 形式化](临沂市献血条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地适用范围。本市行政区域内的相关活动在条例适用范围内。 -/
def withinDonationScope (insideCity relatedActivity : Bool) : Bool :=
  insideCity && relatedActivity

theorem withinDonationScopeExamples : withinDonationScope true true = true ∧
    withinDonationScope false true = false := by decide

example : withinDonationScope true true = true := by decide
example : withinDonationScope false true = false := by decide
```

</details>

> 第四条　献血工作坚持政府主导、多方协同、社会参与、公民自愿的原则。

[第 4 条 · 献血工作基本原则 · 查看 Lean 形式化](临沂市献血条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血工作基本原则。政府主导、多方协同、社会参与和公民自愿并行。 -/
def donationPrinciplesPresent (government coordination participation voluntary : Bool) : Bool :=
  government && coordination && participation && voluntary

theorem donationPrinciplesPresentExamples : donationPrinciplesPresent true true true true = true ∧
    donationPrinciplesPresent true true true false = false := by decide

example : donationPrinciplesPresent true true true true = true := by decide
example : donationPrinciplesPresent true true true false = false := by decide
```

</details>

> 第七条　血站是采集、提供临床用血的机构，是不以营利为目的的公益性组织，负责血液的采集、储存、分离、检验和供应等工作，保障采血、供血安全。

[第 7 条 · 血站组织性质 · 查看 Lean 形式化](临沂市献血条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站组织性质。血站属于公益性非营利组织。 -/
def bloodStationStatus (publicBenefit forProfit : Bool) : Bool :=
  publicBenefit && !forProfit

theorem bloodStationStatusExamples : bloodStationStatus true false = true ∧
    bloodStationStatus true true = false := by decide

example : bloodStationStatus true false = true := by decide
example : bloodStationStatus true true = false := by decide
```

</details>

> 第十二条　血站应当设立开放日，向社会公众宣传血液采集、储存、分离、检验和供应等基本知识。

[第 12 条 · 向公众宣传的开放日 · 查看 Lean 形式化](临沂市献血条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向公众宣传的开放日。血站设立开放日并向公众宣传基本知识。 -/
def openDayDutyMet (openDay publicEducation : Bool) : Bool :=
  openDay && publicEducation

theorem openDayDutyMetExamples : openDayDutyMet true true = true ∧
    openDayDutyMet true false = false := by decide

example : openDayDutyMet true true = true := by decide
example : openDayDutyMet true false = false := by decide
```

</details>

> 第十五条　车站、机场、广场、公园、商业区、医疗场所和旅游景区等公共场所，公交车、出租车等公共交通工具，其经营管理单位，应当通过设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展献血公益性宣传。

[第 15 条 · 公益宣传的义务主体 · 查看 Lean 形式化](临沂市献血条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益宣传的义务主体。所列公共场所和公共交通工具的经营管理单位承担公益宣传义务。 -/
def operatorPublicityDuty (operator listedPlace listedTransit : Bool) : Bool :=
  operator && (listedPlace || listedTransit)

theorem operatorPublicityDutyExamples : operatorPublicityDuty true false true = true ∧
    operatorPublicityDuty false true true = false := by decide

example : operatorPublicityDuty true false true = true := by decide
example : operatorPublicityDuty false true true = false := by decide
```

</details>

> 第十六条　市、县（区）人民政府无偿献血委员会根据医疗临床用血情况，制定年度献血计划。县（区）人民政府、有关部门单位应当按照年度献血计划动员和组织适龄公民参加献血。

[第 16 条 · 依据年度计划动员组织 · 查看 Lean 形式化](临沂市献血条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依据年度计划动员组织。县区政府及有关部门单位按年度献血计划动员和组织适龄公民。 -/
def annualPlanMobilizationApplies (coveredAuthority inAnnualPlan eligibleAge : Bool) : Bool :=
  coveredAuthority && inAnnualPlan && eligibleAge

theorem annualPlanMobilizationAppliesExamples : annualPlanMobilizationApplies true true true = true ∧
    annualPlanMobilizationApplies true true false = false := by decide

example : annualPlanMobilizationApplies true true true = true := by decide
example : annualPlanMobilizationApplies true true false = false := by decide
```

</details>

> 第十八条　血站应当根据实际需要，设置固定献血屋（点），配备流动献血车，方便公民献血。

[第 18 条 · 献血服务设施配置 · 查看 Lean 形式化](临沂市献血条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血服务设施配置。血站根据实际需要设置固定点并配备流动车。 -/
def serviceFacilitiesSet (fixedSite mobileVehicle : Bool) : Bool :=
  fixedSite && mobileVehicle

theorem serviceFacilitiesSetExamples : serviceFacilitiesSet true true = true ∧
    serviceFacilitiesSet true false = false := by decide

example : serviceFacilitiesSet true true = true := by decide
example : serviceFacilitiesSet true false = false := by decide
```

</details>

> 第二十条　血站采集血液应当严格遵守有关操作规程和制度，采血应当由医务人员进行，并使用符合国家标准的一次性采血器材，用后必须销毁，确保献血者的身体健康。
> 血站对采集的血液应当进行检测；未经检测或者检测不合格的血液，不得向医疗机构提供。

[第 20 条 · 血站合规义务及供应禁止 · 查看 Lean 形式化](临沂市献血条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站合规义务及供应禁止。采血由医务人员依规进行并按一次性器材合规要求管理；提供给医疗机构的血液必须已检测且合格。模型核对职责和合规结果。 -/
def hospitalBloodSupplyEligible (tested passed : Bool) : Bool := tested && passed
def collectionGovernanceCompliant (followedProcedure conductedByMedicalStaff compliantSingleUseSupplies
    usedSuppliesDestroyed donorHealthProtected : Bool) : Bool :=
  followedProcedure && conductedByMedicalStaff && compliantSingleUseSupplies &&
    usedSuppliesDestroyed && donorHealthProtected
theorem hospitalBloodSupplyEligibilityIff (tested passed : Bool) :
    hospitalBloodSupplyEligible tested passed = true ↔ tested = true ∧ passed = true := by
  simp [hospitalBloodSupplyEligible, Bool.and_eq_true]
example : hospitalBloodSupplyEligible true true = true := by decide
example : hospitalBloodSupplyEligible false true = false := by decide
example : hospitalBloodSupplyEligible true false = false := by decide
example : collectionGovernanceCompliant true true true false true = false := by decide
```

</details>

> 第二十一条　无偿献血的血液应当用于临床，不得买卖。

[第 21 条 · 无偿献血不得买卖 · 查看 Lean 形式化](临沂市献血条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血不得买卖。以买卖为目的的无偿献血血液处置受到禁止。 -/
def bloodSaleProhibited (unpaidDonation commercialTransaction : Bool) : Bool :=
  unpaidDonation && commercialTransaction

theorem bloodSaleProhibitedExamples : bloodSaleProhibited true true = true ∧
    bloodSaleProhibited true false = false := by decide

example : bloodSaleProhibited true true = true := by decide
example : bloodSaleProhibited true false = false := by decide
```

</details>

> 第二十三条　医疗机构应当执行输血相关法律规定以及诊疗规范，严禁违规自采自供血液。

[第 23 条 · 机构遵守规范的行政义务 · 查看 Lean 形式化](临沂市献血条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构遵守规范的行政义务。医疗机构应执行输血法律规定及诊疗规范。 -/
def institutionalCompliance (followsLaw followsStandards : Bool) : Bool :=
  followsLaw && followsStandards

theorem institutionalComplianceExamples : institutionalCompliance true true = true ∧
    institutionalCompliance true false = false := by decide

example : institutionalCompliance true true = true := by decide
example : institutionalCompliance true false = false := by decide
```

</details>

> 第二十七条　对下列单位和个人，由市、县（区）人民政府和红十字会按照有关规定和献血工作需要给予表彰和奖励：
> （一）献血累计二千毫升以上的个人；
> （二）成功捐献造血干细胞的个人；
> （三）献血宣传、教育、动员以及执法工作成绩显著的单位和个人；
> （四）医疗临床用血新技术研究和推广成绩显著的单位和个人；
> （五）其他对献血事业做出突出贡献的单位和个人。

[第 27 条 · 宣传教育动员执法表彰事由 · 查看 Lean 形式化](临沂市献血条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育动员执法表彰事由。列举工作成绩显著，构成本条的一项表彰事由。 -/
def outreachAwardGround (listedWork outstanding : Bool) : Bool :=
  listedWork && outstanding

theorem outreachAwardGroundExamples : outreachAwardGround true true = true ∧
    outreachAwardGround true false = false := by decide

example : outreachAwardGround true true = true := by decide
example : outreachAwardGround true false = false := by decide
```

</details>

> 第二十九条　血站应当建立采供血信息公开制度，定期向社会公布下列信息：
> （一）采血量、供血量和血液库存量；
> （二）医疗临床用血费用报销情况；
> （三）固定献血屋（点）和流动献血车的服务时间、地址和联系方式；
> （四）投诉举报受理方式及其程序。

[第 29 条 · 定期公开服务及投诉信息 · 查看 Lean 形式化](临沂市献血条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期公开服务及投诉信息。定期公开固定和流动服务设施的联系资料，以及投诉举报渠道和程序。 -/
def disclosureComponentsMet (periodic serviceDetails complaintProcedure : Bool) : Bool :=
  periodic && serviceDetails && complaintProcedure

theorem disclosureComponentsMetExamples : disclosureComponentsMet true true true = true ∧
    disclosureComponentsMet true true false = false := by decide

example : disclosureComponentsMet true true true = true := by decide
example : disclosureComponentsMet true true false = false := by decide
```

</details>

> 第三十一条　血站应当建立血液管理信息化系统，加强信息化建设，实现血站与医疗机构之间的互联互通，优化采血、供血、用血和费用报销管理流程。
> 血液管理信息化系统应当向献血者开放，献血者可以通过系统查询自己的献血信息和录入本人及其配偶、父母、子女、兄弟姐妹、配偶父母、子女配偶的相关信息，录入的信息作为医疗临床用血费用报销的依据。
> 血站应当建立献血者资料库和稀有血型公民资料库。

[第 31 条 · 系统供献血者查询本人信息 · 查看 Lean 形式化](临沂市献血条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 系统供献血者查询本人信息。向献血者开放并允许其查询本人献血信息。 -/
def donorRecordAccess (donorAccess selfQuery : Bool) : Bool :=
  donorAccess && selfQuery

theorem donorRecordAccessExamples : donorRecordAccess true true = true ∧
    donorRecordAccess true false = false := by decide

example : donorRecordAccess true true = true := by decide
example : donorRecordAccess true false = false := by decide
```

</details>

> 第三十三条　献血者享有优先用血的权利。除医疗急救用血外，医疗机构应当优先保障献血者医疗临床用血。

[第 33 条 · 优先权中的急救例外 · 查看 Lean 形式化](临沂市献血条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先权中的急救例外。献血者的临床用血优先权以非医疗急救为适用条件。 -/
def donorPriorityApplies (donor clinical emergency : Bool) : Bool :=
  donor && clinical && !emergency

theorem donorPriorityAppliesExamples : donorPriorityApplies true true false = true ∧
    donorPriorityApplies true true true = false := by decide

example : donorPriorityApplies true true false = true := by decide
example : donorPriorityApplies true true true = false := by decide
```

</details>

> 第三十五条　献血者（造血干细胞捐献者）及其配偶、父母、子女、兄弟姐妹、配偶父母、子女配偶医疗临床用血后，符合本条例第三十四条规定的，可以按照下列规定办理免费用血手续：
> （一）献血者（造血干细胞捐献者）及其相关亲属医疗临床用血的，凭献血者（造血干细胞捐献者）和用血者的居民身份证或者其他有效身份证明、医疗机构出具的用血收费票据以及用血明细，在就诊的医疗机构办理报销手续，由血站负责与医疗机构进行费用结算；
> （二）献血者（造血干细胞捐献者）及其相关亲属医疗临床用血，未在就诊的医疗机构办理报销手续或者医疗机构不具备办理报销手续条件的，可以携带前项规定的凭证到血站报销；
> （三）献血者（造血干细胞捐献者）及其相关亲属在非本市医疗机构医疗临床用血，用血地血站与本市血站未建立联网结算，不具备办理报销手续条件的，可以携带第一项规定的凭证到本市血站报销；
> （四）医疗临床用血费用报销，实行个人信用承诺制，献血者（造血干细胞捐献者）及其相关亲属应当对其提供的材料和信息的真实性负责。

[第 35 条 · 本地报销的血站受理路径 · 查看 Lean 形式化](临沂市献血条例.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本地报销的血站受理路径。符合第三十四条且备齐凭证，未在就诊机构报销或者该机构不具备办理条件时，可到血站报销。 -/
def localBloodStationRoute (eligible documents reimbursed capable : Bool) : Bool :=
  eligible && documents && (!reimbursed || !capable)

theorem localBloodStationRouteExamples : localBloodStationRoute true true false true = true ∧
    localBloodStationRoute true true true true = false := by decide

example : localBloodStationRoute true true false true = true := by decide
example : localBloodStationRoute true true true true = false := by decide
```

</details>

> 第三十六条　在本市获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖以及符合申报上述奖项条件的个人，可以免费游览政府投资主办的公园、旅游景区、风景区等，到公立医疗机构就诊免交门诊诊查费，免费乘坐城市公共交通工具。
> 卫生主管部门应当会同财政、交通运输、旅游、红十字会等部门和单位，自本条例施行之日起三个月内，对前款规定的激励措施制定具体办法。

[第 36 条 · 园区及公共交通激励资格 · 查看 Lean 形式化](临沂市献血条例.lean#L236)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区及公共交通激励资格。在本市获列举奖项或符合其申报条件的个人享受条文所列激励。 -/
def awardBenefitsEligibility (localAward meetsApplicationCriteria : Bool) : Bool :=
  localAward || meetsApplicationCriteria

theorem awardBenefitsEligibilityExamples : awardBenefitsEligibility false true = true ∧
    awardBenefitsEligibility false false = false := by decide

example : awardBenefitsEligibility false true = true := by decide
example : awardBenefitsEligibility false false = false := by decide
```

</details>

### [临沂市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9)

国家库镜像公布日 2025-07-31，施行日 2025-10-01。

> 第三十条　电梯维护保养单位应当服从电梯安全应急处置平台的指挥调度。除不可抗力外，电梯维护保养单位接到电梯安全应急处置平台调度指令后，城区范围内应当在三十分钟内、其他区域在一小时内到达现场。
> 现场救援完成后，电梯维护保养单位应当及时向电梯安全应急处置平台报告救援情况。

[第 30 条 · 维护保养人员到场时限 · 查看 Lean 形式化](临沂市电梯安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false = some 1800 := by decide
example : deadline false false = some 3600 := by decide
example : deadline true true = none := by decide
```

</details>

### [临沂市蒙山保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第三条　蒙山保护范围包括自然保护区、风景名胜区和其他区域。
> 自然保护区为特殊保护管理区域，省人民政府批准的蒙山风景名胜区为重点保护区，自然保护区、风景名胜区以外的其他区域为一般保护区。

[第 3 条 · 保护分区 · 查看 Lean 形式化](临沂市蒙山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护分区。以已认定的自然保护区和经省人民政府批准的蒙山风景名胜区为界，两个区域之外属于一般保护区 -/
def isGeneralZone (natureReserve approvedScenicArea : Bool) : Bool :=
  !natureReserve && !approvedScenicArea

theorem reserveNotGeneral (approvedScenicArea : Bool) :
    isGeneralZone true approvedScenicArea = false := by rfl

example : isGeneralZone false false = true := by decide
example : isGeneralZone false true = false := by decide
```

</details>

> 第二十六条　蒙山保护范围内，严格限制使用剧毒、高毒、高残留农药，不得随意丢弃盛装农药的容器、包装物、过期报废农药和不可降解的农用薄膜，防止农业面源污染。

[第 26 条 · 农用薄膜处置 · 查看 Lean 形式化](临沂市蒙山保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农用薄膜处置。蒙山保护范围内不得随意丢弃不可降解农用薄膜 -/
def prohibitedFilmDiscard (inProtectionArea nondegradable indiscriminateDiscard : Bool) : Bool :=
  inProtectionArea && nondegradable && indiscriminateDiscard

theorem nondegradableFilmDiscard : prohibitedFilmDiscard true true true = true := by decide

example : prohibitedFilmDiscard true true true = true := by decide
example : prohibitedFilmDiscard true true false = false := by decide
```

</details>

> 第三十六条　重点保护区内交通、服务等经营单位和个人，应当在指定地点和划定范围进行经营活动，不得欺诈和误导游客，不得有围追兜售、强买强卖、非法揽客等扰乱景区秩序的行为。

[第 36 条 · 重点保护区经营地点 · 查看 Lean 形式化](临沂市蒙山保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区经营地点。重点保护区内交通、服务等经营单位和个人应在指定地点及划定范围内经营 -/
def satisfiesOperatingLocation (atDesignatedSite withinDelimitedArea : Bool) : Bool :=
  atDesignatedSite && withinDelimitedArea

theorem designatedLocationRequired (withinDelimitedArea : Bool) :
    satisfiesOperatingLocation false withinDelimitedArea = false := by rfl

example : satisfiesOperatingLocation true true = true := by decide
example : satisfiesOperatingLocation true false = false := by decide
```

</details>

> 第三十八条　风景名胜区主管部门应当对重点保护区的规划实施情况、资源保护状况等进行监督检查和评估，对发现的问题，应当及时纠正、处理。

[第 38 条 · 重点保护区监督检查后的处理 · 查看 Lean 形式化](临沂市蒙山保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区监督检查后的处理。风景名胜区主管部门应对发现的问题及时纠正、处理 -/
def satisfiesProblemResponse (problemFound timelyCorrection timelyHandling : Bool) : Bool :=
  !problemFound || (timelyCorrection && timelyHandling)

theorem processingAlsoRequired : satisfiesProblemResponse true true false = false := by decide

example : satisfiesProblemResponse true true true = true := by decide
example : satisfiesProblemResponse true false true = false := by decide
```

</details>

### [临沂市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第十六条　在地下水饮用水水源保护区、准保护区内，从事开发建设、生产经营和其他活动，应当采取防护措施，维持地下水合理水位，防止地下水体污染，并遵守下列规定：
> （一）人工回灌补给地下水，不得恶化地下水质；
> （二）农田灌溉水的水质，应当符合国家农田灌溉水质标准；
> （三）建设地下工程设施或者进行地下勘探、采矿等活动，应当采取防止地下水污染的措施；
> （四）对地下水饮用水水源保护区内停止使用的取水口，有关单位应当及时封闭；
> （五）禁止利用高压水井、渗井、渗坑、矿井、矿坑、裂隙和溶洞排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物；
> （六）禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物；
> （七）禁止输送污水的渠道、管道及输油管道通过一级保护区；
> （八）法律、法规的其他有关规定。

[第 16 条 · 第二项和第四项 · 查看 Lean 形式化](临沂市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项和第四项。保护区及准保护区内农田灌溉水质须符合国家标准，保护区内停止使用的取水口须由有关单位及时封闭 -/
def meetsGroundwaterMeasures (inProtectionArea inQuasiProtectionArea irrigating
    meetsIrrigationStandard intakeDisused timelyClosure : Bool) : Bool :=
  (!(inProtectionArea || inQuasiProtectionArea) || !irrigating || meetsIrrigationStandard) &&
  (!inProtectionArea || !intakeDisused || timelyClosure)

theorem groundwaterIrrigationAndIntake :
    meetsGroundwaterMeasures false true true false false false = false ∧
    meetsGroundwaterMeasures true false false false true false = false := by decide

example : meetsGroundwaterMeasures true false true true true true = true := by decide
example : meetsGroundwaterMeasures false true true false false false = false := by decide
```

</details>

> 第二十二条　对穿越饮用水水源保护区的主要公路、桥梁，交通运输等部门应当监督建设单位或者管理单位设置隔离防护设施和事故应急处置设施。

[第 22 条 · 跨越保护区道路和桥梁的设施监督 · 查看 Lean 形式化](临沂市饮用水水源地保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨越保护区道路和桥梁的设施监督。主管部门应监督穿越饮用水水源保护区的主要公路、桥梁的建设或者管理单位设置隔离防护和事故应急处置设施 -/
def meetsRoadFacilitySupervision (qualifyingCrossing separationFacilitySupervised
    emergencyFacilitySupervised : Bool) : Bool :=
  !qualifyingCrossing || (separationFacilitySupervised && emergencyFacilitySupervised)

theorem bothRoadFacilityTypesRequired :
    meetsRoadFacilitySupervision true true false = false := by decide

example : meetsRoadFacilitySupervision true true true = true := by decide
example : meetsRoadFacilitySupervision true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [临沂商城国际化促进条例](原文/临沂商城国际化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 7 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 会同办理](条文补录1201.lean#L13) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 并列三项任务](条文补录1101.lean#L26) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 层级履行核对](条文补录4701.lean#L58) · [第 20 条 · 支持职责核对](条文补录2801.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L12) · [第 22 条 · 并列两项任务](条文补录1101.lean#L39) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 层级履行核对](条文补录4701.lean#L73) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 层级履行核对](条文补录4701.lean#L88) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 31 条 · 义务](行为规范001.lean#L20) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 33 条 · 鼓励事项](条文补录1501.lean#L12) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 36 条 · 义务](行为规范001.lean#L24) · [第 37 条 · 层级履行核对](条文补录4701.lean#L103) · [第 38 条 · 义务](行为规范001.lean#L28) · [第 39 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 40 条 · 加强工作](条文补录1701.lean#L25) · [第 41 条 · 会同办理](条文补录1201.lean#L26) · [第 42 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [43](临沂商城国际化促进条例.lean#L11) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 45 条 · 义务](行为规范001.lean#L32) · [46](施行日期.lean#L1) |
| [临沂市12345政务服务便民热线条例](原文/临沂市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [3](临沂市12345政务服务便民热线条例.lean#L61) · [第 4 条 · 义务](行为规范001.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 并列两项任务](条文补录1101.lean#L52) · [第 8 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [11](临沂市12345政务服务便民热线条例.lean#L94) · [第 12 条 · 如实提供](条文补录1201.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L43) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 17 条 · 分项义务](条文补录301.lean#L30) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 23 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L51) · [第 25 条 · 层级履行核对](条文补录4701.lean#L118) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 27 条 · 村居委员会职责](条文补录701.lean#L27) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 30 条 · 列举情形之一](条文补录301.lean#L49) · [31](临沂市12345政务服务便民热线条例.lean#L11) · [第 32 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [33](临沂市12345政务服务便民热线条例.lean#L27) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 35 条 · 并列两项任务](条文补录1101.lean#L65) · [第 36 条 · 层级履行核对](条文补录4701.lean#L133) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 38 条 · 村居委员会职责](条文补录701.lean#L53) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 40 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 42 条 · 义务](行为规范001.lean#L55) · [第 43 条 · 责任转致核对](条文补录3301.lean#L12) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L14) |
| [临沂市供热条例](原文/临沂市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 6 条 · 义务](行为规范001.lean#L117) · [第 7 条 · 政策表述与资格](条文补录1901.lean#L139) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L26) · [第 10 条 · 标准规范核对](条文补录1401.lean#L13) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 制定编制主体](条文补录2201.lean#L12) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 15 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 18 条 · 会同办理](条文补录1201.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L121) · [第 20 条 · 条件义务](条文补录401.lean#L93) · [第 21 条 · 义务](行为规范001.lean#L125) · [第 22 条 · 义务](行为规范001.lean#L129) · [第 23 条 · 提前量](条文补录101.lean#L13) · [第 24 条 · 立即办理](条文补录1201.lean#L104) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件义务](条文补录401.lean#L106) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 29 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [30](临沂市供热条例.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L133) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 33 条 · 书面方式](条文补录1201.lean#L117) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L119) · [第 36 条 · 另有约定例外核对](条文补录8001.lean#L71) · [第 37 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 38 条 · 责任转致核对](条文补录3301.lean#L26) · [第 39 条 · 罚款区间](数值规则.lean#L26) · [第 40 条 · 罚款区间](条文补录001.lean#L58) · [第 41 条 · 罚款区间](条文补录001.lean#L71) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 43 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 44 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 45 条 · 何时开始施行](条文补录14202.lean#L28) |
| [临沂市健康乡村条例](原文/临沂市健康乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L104) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 10 条 · 层级履行核对](条文补录4701.lean#L193) · [第 11 条 · 并列三项任务](条文补录1101.lean#L169) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 13 条 · 义务](行为规范001.lean#L140) · [第 14 条 · 并列五项任务](条文补录1101.lean#L182) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 16 条 · 义务](行为规范001.lean#L144) · [第 17 条 · 义务](行为规范001.lean#L148) · [第 18 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L152) · [第 20 条 · 义务](行为规范001.lean#L156) · [第 21 条 · 义务](行为规范001.lean#L160) · [第 22 条 · 义务](行为规范001.lean#L164) · [第 23 条 · 义务](行为规范001.lean#L168) · [第 24 条 · 义务](行为规范001.lean#L172) · [第 25 条 · 义务](行为规范001.lean#L176) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 27 条 · 义务](行为规范001.lean#L180) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 29 条 · 义务](行为规范001.lean#L184) · [第 30 条 · 并列四项任务](条文补录1101.lean#L195) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 32 条 · 制定文件](条文补录1601.lean#L116) · [第 33 条 · 并列三项任务](条文补录1101.lean#L208) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 35 条 · 义务](行为规范001.lean#L188) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 37 条 · 指导职责核对](条文补录2801.lean#L52) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L192) · [41](临沂市健康乡村条例.lean#L11) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 43 条 · 义务](行为规范001.lean#L196) · [第 44 条 · 义务](行为规范001.lean#L200) · [第 45 条 · 明示途径核对](条文补录2701.lean#L25) · [第 46 条 · 并列三项任务](条文补录1101.lean#L221) · [第 47 条 · 并列两项任务](条文补录1101.lean#L234) · [第 48 条 · 并列三项任务](条文补录1101.lean#L247) · [第 49 条 · 义务](行为规范001.lean#L204) · [第 50 条 · 加强工作](条文补录1701.lean#L51) · [第 51 条 · 鼓励事项](条文补录1501.lean#L54) · [第 52 条 · 开展活动](条文补录1701.lean#L64) · [第 53 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 54 条 · 义务](行为规范001.lean#L208) · [第 55 条 · 责任转致核对](条文补录3301.lean#L40) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 57 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 59 条 · 何时开始施行](条文补录001.lean#L84) |
| [临沂市养老服务条例](原文/临沂市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L121) · [第 3 条 · 适应关系核对](条文补录2701.lean#L38) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 指定主体实际经办的核对](条文补录14203.lean#L27) · [第 6 条 · 村居委员会职责](条文补录701.lean#L170) · [7](临沂市养老服务条例.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L215) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L92) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L219) · [第 18 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [20](临沂市养老服务条例.lean#L11) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 23 条 · 并列三项任务](条文补录1101.lean#L260) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 28 条 · 鼓励事项](条文补录1501.lean#L82) · [第 29 条 · 义务](行为规范001.lean#L223) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 31 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [32](临沂市养老服务条例.lean#L28) · [第 33 条 · 可选办理方式](条文补录3101.lean#L26) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 36 条 · 义务](行为规范001.lean#L227) · [第 37 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 40 条 · 义务](行为规范001.lean#L231) · [第 41 条 · 义务](行为规范001.lean#L235) · [第 42 条 · 义务](行为规范001.lean#L239) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 44 条 · 并列义务](条文补录401.lean#L132) · [第 45 条 · 并列两项任务](条文补录1101.lean#L273) · [第 46 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L30) · [第 47 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 48 条 · 主体许可行为](条文补录901.lean#L25) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 50 条 · 义务](行为规范001.lean#L243) · [第 51 条 · 并列义务](条文补录401.lean#L145) · [第 52 条 · 支持事项](条文补录1501.lean#L96) · [第 53 条 · 义务](行为规范001.lean#L247) · [第 54 条 · 并列两项任务](条文补录1101.lean#L286) · [第 55 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 56 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 57 条 · 开展活动](条文补录1701.lean#L77) · [第 58 条 · 义务](行为规范001.lean#L251) · [第 59 条 · 组织活动](条文补录1701.lean#L90) · [第 60 条 · 推进职责核对](条文补录2801.lean#L78) · [第 61 条 · 并列两项任务](条文补录1101.lean#L299) · [第 62 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 63 条 · 义务](行为规范001.lean#L255) · [第 64 条 · 义务](行为规范001.lean#L259) · [第 65 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 66 条 · 义务](行为规范001.lean#L263) · [第 67 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 68 条 · 责任转致核对](条文补录3301.lean#L54) · [第 69 条 · 罚款区间](数值规则.lean#L41) · [第 70 条 · 罚款上限](条文补录101.lean#L25) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 72 条 · 何时开始施行](条文补录001.lean#L97) |
| [临沂市城乡规划条例](原文/临沂市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd) | 62 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [3](临沂市城乡规划条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 6 条 · 制定编制主体](条文补录2201.lean#L51) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 9 条 · 主体权利行使](条文补录901.lean#L51) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 组织实施主体](条文补录2201.lean#L64) · [第 12 条 · 组织实施主体](条文补录2201.lean#L77) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 规划方案核对](条文补录1401.lean#L26) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 17 条 · 义务](行为规范001.lean#L281) · [第 18 条 · 符合要求核对](条文补录3801.lean#L26) · [第 19 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 21 条 · 条件义务](条文补录401.lean#L210) · [第 22 条 · 条件义务](条文补录401.lean#L223) · [第 23 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 24 条 · 日数余量](条文补录001.lean#L152) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 27 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 28 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 29 条 · 数量上限](条文补录101.lean#L101) · [第 30 条 · 阶段义务](条文补录501.lean#L67) · [第 31 条 · 数量上限](条文补录101.lean#L113) · [32](临沂市城乡规划条例.lean#L30) · [第 33 条 · 并列行为核对](条文补录2301.lean#L54) · [第 34 条 · 并列行为核对](条文补录2301.lean#L68) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 36 条 · 条件义务](条文补录401.lean#L236) · [37](临沂市城乡规划条例.lean#L44) · [第 38 条 · 条件义务](条文补录401.lean#L249) · [39](临沂市城乡规划条例.lean#L58) · [第 40 条 · 数量上限](条文补录101.lean#L125) · [第 41 条 · 条件义务](条文补录401.lean#L262) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 43 条 · 义务](行为规范001.lean#L285) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 46 条 · 条件义务](条文补录401.lean#L275) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 48 条 · 限定方式与禁止行为](条文补录13801.lean#L62) · [第 49 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 50 条 · 并列两项任务](条文补录1101.lean#L325) · [第 51 条 · 周期办理](条文补录1201.lean#L143) · [第 52 条 · 并列两项任务](条文补录1101.lean#L338) · [第 53 条 · 阶段义务](条文补录501.lean#L80) · [第 54 条 · 义务](行为规范001.lean#L289) · [第 55 条 · 会同办理](条文补录1201.lean#L156) · [第 56 条 · 期限余量](数值规则.lean#L67) · [第 57 条 · 责任转致核对](条文补录3301.lean#L68) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L91) · [60](临沂市城乡规划条例.lean#L72) · [第 61 条 · 履职行为处分核对](条文补录3401.lean#L26) · [62](临沂市城乡规划条例.lean#L91) |
| [临沂市大气污染防治条例](原文/临沂市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L157) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 指定主体实际经办的核对](条文补录14203.lean#L44) · [第 6 条 · 明示途径核对](条文补录2701.lean#L64) · [第 7 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 并列两项任务](条文补录1101.lean#L364) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 11 条 · 层级履行核对](条文补录4701.lean#L208) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 13 条 · 义务](行为规范001.lean#L339) · [第 14 条 · 义务](行为规范001.lean#L343) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 16 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 17 条 · 组织职责核对](条文补录2801.lean#L130) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 20 条 · 层级履行核对](条文补录4701.lean#L223) · [第 21 条 · 义务](行为规范001.lean#L347) · [22](临沂市大气污染防治条例.lean#L11) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L351) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 27 条 · 层级履行核对](条文补录4701.lean#L238) · [第 28 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L130) · [第 30 条 · 义务](行为规范001.lean#L355) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [第 32 条 · 明确事项核对](条文补录3001.lean#L38) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 35 条 · 清单义务适用](条文补录2001.lean#L13) · [36](临沂市大气污染防治条例.lean#L27) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 40 条 · 责任转致核对](条文补录3301.lean#L96) · [第 41 条 · 罚款区间](数值规则.lean#L95) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 43 条 · 何时开始施行](条文补录14202.lean#L56) |
| [临沂市文明乡村条例](原文/临沂市文明乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L173) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L362) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 13 条 · 鼓励事项](条文补录1501.lean#L124) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 20 条 · 制定文件](条文补录1601.lean#L246) · [第 21 条 · 义务](行为规范001.lean#L366) · [第 22 条 · 加强工作](条文补录1701.lean#L116) · [第 23 条 · 政策表述与资格](条文补录1901.lean#L195) · [第 24 条 · 义务](行为规范001.lean#L370) · [第 25 条 · 义务](行为规范001.lean#L374) · [第 26 条 · 制定文件](条文补录1601.lean#L259) · [第 27 条 · 义务](行为规范001.lean#L378) · [第 28 条 · 义务](行为规范001.lean#L382) · [第 29 条 · 义务](行为规范001.lean#L386) · [第 30 条 · 义务](行为规范001.lean#L390) · [第 31 条 · 义务](行为规范001.lean#L394) · [第 32 条 · 义务](行为规范001.lean#L398) · [第 33 条 · 义务](行为规范001.lean#L402) · [第 34 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [35](临沂市文明乡村条例.lean#L11) · [第 36 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 37 条 · 义务](行为规范001.lean#L406) · [第 38 条 · 义务](行为规范001.lean#L410) · [第 39 条 · 义务](行为规范001.lean#L414) · [40](临沂市文明乡村条例.lean#L26) · [第 41 条 · 组织开展活动](条文补录1701.lean#L129) · [第 42 条 · 义务](行为规范001.lean#L418) · [第 43 条 · 义务](行为规范001.lean#L422) · [第 44 条 · 支持职责核对](条文补录2801.lean#L169) · [第 45 条 · 义务](行为规范001.lean#L426) · [第 46 条 · 并列两项任务](条文补录1101.lean#L377) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 48 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 49 条 · 并列两项任务](条文补录1101.lean#L390) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 51 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 53 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 54 条 · 明示途径核对](条文补录2701.lean#L77) · [第 55 条 · 何时开始施行](条文补录001.lean#L284) |
| [临沂市文明行为促进条例](原文/临沂市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L189) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 村居委员会职责](条文补录701.lean#L274) · [第 6 条 · 并列义务](条文补录401.lean#L301) · [第 7 条 · 义务](行为规范001.lean#L433) · [第 8 条 · 义务](行为规范001.lean#L437) · [9](临沂市文明行为促进条例.lean#L11) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 11 条 · 分项禁止](条文补录301.lean#L205) · [第 12 条 · 分项禁止](条文补录301.lean#L226) · [第 13 条 · 分项禁止](条文补录301.lean#L253) · [第 14 条 · 分项禁止](条文补录301.lean#L279) · [第 15 条 · 分项禁止](条文补录301.lean#L301) · [第 16 条 · 分项禁止](条文补录301.lean#L322) · [第 17 条 · 分项禁止](条文补录301.lean#L346) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 23 条 · 条件许可行为](条文补录901.lean#L64) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L223) · [26](临沂市文明行为促进条例.lean#L30) · [第 27 条 · 制定文件](条文补录1601.lean#L285) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 29 条 · 义务](行为规范001.lean#L441) · [第 30 条 · 义务](行为规范001.lean#L445) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L12) · [32](临沂市文明行为促进条例.lean#L47) · [第 33 条 · 义务](行为规范001.lean#L449) · [第 34 条 · 加强工作](条文补录1701.lean#L142) · [35](临沂市文明行为促进条例.lean#L61) · [第 36 条 · 乡镇和街道职责](条文补录701.lean#L287) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 39 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 40 条 · 分句条件义务](条文补录601.lean#L170) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 42 条 · 可选事项正反记录核对](条文补录9701.lean#L132) · [第 43 条 · 明示途径核对](条文补录2701.lean#L103) · [第 44 条 · 责任转致核对](条文补录3301.lean#L110) · [第 45 条 · 罚款区间](条文补录001.lean#L297) · [第 46 条 · 倍数罚款](条文补录101.lean#L137) · [第 47 条 · 罚款区间](数值规则.lean#L108) · [第 48 条 · 任一情形](条文补录001.lean#L310) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 50 条 · 何时开始施行](条文补录14401.lean#L14) |
| [临沂市法治乡村条例](原文/临沂市法治乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L388) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L300) · [第 6 条 · 义务](行为规范001.lean#L456) · [第 7 条 · 加强工作](条文补录1701.lean#L168) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 9 条 · 并列行为核对](条文补录2301.lean#L82) · [10](临沂市法治乡村条例.lean#L11) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 13 条 · 义务](行为规范001.lean#L460) · [第 14 条 · 义务](行为规范001.lean#L464) · [第 15 条 · 推动职责核对](条文补录2801.lean#L182) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 19 条 · 鼓励事项](条文补录1501.lean#L152) · [第 20 条 · 并列两项任务](条文补录1101.lean#L442) · [第 21 条 · 并列两项任务](条文补录1101.lean#L455) · [第 22 条 · 并列义务](条文补录401.lean#L314) · [第 23 条 · 条件义务](条文补录401.lean#L327) · [第 24 条 · 各级职责](条文补录701.lean#L339) · [第 25 条 · 并列三项任务](条文补录1101.lean#L468) · [第 26 条 · 并列两项任务](条文补录1101.lean#L481) · [第 27 条 · 并列四项任务](条文补录1101.lean#L494) · [第 28 条 · 分句条件义务](条文补录601.lean#L183) · [第 29 条 · 并列两项任务](条文补录1101.lean#L507) · [第 30 条 · 日数余量](条文补录001.lean#L340) · [第 31 条 · 期限余量](数值规则.lean#L121) · [第 32 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 33 条 · 义务与禁止](条文补录601.lean#L196) · [第 34 条 · 并列两项任务](条文补录1101.lean#L520) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 36 条 · 并列五项任务](条文补录1101.lean#L533) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 39 条 · 加强工作](条文补录1701.lean#L181) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L352) · [第 41 条 · 加强工作](条文补录1701.lean#L194) · [第 42 条 · 并列三项任务](条文补录1101.lean#L546) · [第 43 条 · 加强工作](条文补录1701.lean#L207) · [第 44 条 · 并列三项任务](条文补录1101.lean#L559) · [45](临沂市法治乡村条例.lean#L25) · [第 46 条 · 逐年办理](条文补录1201.lean#L260) · [第 47 条 · 何时开始施行](条文补录001.lean#L355) |
| [临沂市烟花爆竹燃放管理条例](原文/临沂市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d) | 20 | [1](临沂市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L463) · [3](临沂市烟花爆竹燃放管理条例.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [5](临沂市烟花爆竹燃放管理条例.lean#L40) · [6](临沂市烟花爆竹燃放管理条例.lean#L56) · [7](临沂市烟花爆竹燃放管理条例.lean#L70) · [第 8 条 · 阶段禁止](条文补录501.lean#L106) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 分项义务](条文补录301.lean#L480) · [11](临沂市烟花爆竹燃放管理条例.lean#L93) · [第 12 条 · 并列义务](条文补录401.lean#L366) · [第 13 条 · 村居委员会职责](条文补录701.lean#L365) · [14](临沂市烟花爆竹燃放管理条例.lean#L110) · [15](临沂市烟花爆竹燃放管理条例.lean#L124) · [第 16 条 · 罚款区间](条文补录001.lean#L381) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 18 条 · 罚款区间](数值规则.lean#L135) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L169) · [20](临沂市烟花爆竹燃放管理条例.lean#L139) |
| [临沂市物业管理条例](原文/临沂市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](临沂市物业管理条例.lean#L11) · [第 4 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 5 条 · 加强工作](条文补录1701.lean#L233) · [第 6 条 · 义务](行为规范001.lean#L478) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 8 条 · 日数余量](条文补录001.lean#L397) · [第 9 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 10 条 · 列举情形之一](条文补录301.lean#L500) · [第 11 条 · 并列义务](条文补录401.lean#L379) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 13 条 · 数量上限](条文补录101.lean#L151) · [第 14 条 · 分项义务](条文补录301.lean#L520) · [第 15 条 · 分项禁止](条文补录301.lean#L546) · [第 16 条 · 条件许可行为](条文补录901.lean#L77) · [第 17 条 · 任一情形](条文补录001.lean#L412) · [18](临沂市物业管理条例.lean#L25) · [第 19 条 · 制定编制主体](条文补录2201.lean#L103) · [第 20 条 · 并列行为核对](条文补录2301.lean#L96) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 22 条 · 并列义务](条文补录401.lean#L392) · [第 23 条 · 制定编制主体](条文补录2201.lean#L116) · [第 24 条 · 条件义务](条文补录401.lean#L405) · [第 25 条 · 分项义务](条文补录301.lean#L571) · [第 26 条 · 条件义务](条文补录401.lean#L418) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 28 条 · 数量下限](条文补录101.lean#L164) · [第 29 条 · 日数余量](条文补录001.lean#L428) · [第 30 条 · 数量上限](条文补录101.lean#L184) · [第 31 条 · 分项禁止](条文补录301.lean#L594) · [第 32 条 · 条件义务](条文补录401.lean#L431) · [第 33 条 · 条件禁止](条文补录401.lean#L444) · [第 34 条 · 两项禁止](条文补录601.lean#L222) · [第 35 条 · 列举情形之一](条文补录301.lean#L623) · [第 36 条 · 分项义务](条文补录301.lean#L648) · [第 37 条 · 分项义务](条文补录301.lean#L670) · [38](临沂市物业管理条例.lean#L39) · [第 39 条 · 分项义务](条文补录301.lean#L691) · [第 40 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 42 条 · 任一情形](条文补录001.lean#L443) · [第 43 条 · 罚款区间](数值规则.lean#L148) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 45 条 · 何时开始施行](条文补录001.lean#L459) |
| [临沂市献血条例](原文/临沂市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275) | 41 | [1](临沂市献血条例.lean#L11) · [2](临沂市献血条例.lean#L25) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [4](临沂市献血条例.lean#L39) · [第 5 条 · 指定主体实际经办的核对](条文补录14203.lean#L61) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [7](临沂市献血条例.lean#L53) · [第 8 条 · 鼓励事项](条文补录1501.lean#L166) · [第 9 条 · 鼓励事项](条文补录1501.lean#L180) · [第 10 条 · 鼓励事项](条文补录1501.lean#L194) · [第 11 条 · 办理程度核对](条文补录2501.lean#L156) · [12](临沂市献血条例.lean#L67) · [第 13 条 · 义务](行为规范001.lean#L485) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [15](临沂市献血条例.lean#L81) · [16](临沂市献血条例.lean#L95) · [第 17 条 · 义务](行为规范001.lean#L489) · [18](临沂市献血条例.lean#L109) · [第 19 条 · 可选办理方式](条文补录3101.lean#L124) · [20](临沂市献血条例.lean#L261) · [21](临沂市献血条例.lean#L123) · [第 22 条 · 义务](行为规范001.lean#L493) · [23](临沂市献血条例.lean#L137) · [第 24 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 25 条 · 会同办理](条文补录1201.lean#L299) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [27](临沂市献血条例.lean#L151) · [第 28 条 · 及时办理](条文补录1201.lean#L312) · [29](临沂市献血条例.lean#L170) · [第 30 条 · 普遍禁止](条文补录701.lean#L378) · [31](临沂市献血条例.lean#L188) · [第 32 条 · 同句分段核对义务与可选行为](条文补录14204.lean#L12) · [33](临沂市献血条例.lean#L204) · [第 34 条 · 条件许可行为](条文补录901.lean#L90) · [35](临沂市献血条例.lean#L218) · [36](临沂市献血条例.lean#L236) · [第 37 条 · 责任转致核对](条文补录3301.lean#L124) · [第 38 条 · 罚款区间](数值规则.lean#L163) · [第 39 条 · 倍数罚款](条文补录101.lean#L197) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 41 条 · 何时开始施行](条文补录001.lean#L472) |
| [临沂市电梯安全条例](原文/临沂市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L404) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 加强工作](条文补录1701.lean#L259) · [第 7 条 · 义务](行为规范001.lean#L543) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L547) · [第 10 条 · 义务](行为规范001.lean#L551) · [第 11 条 · 数量下限](条文补录101.lean#L211) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 14 条 · 鼓励事项](条文补录1501.lean#L222) · [第 15 条 · 支持事项](条文补录1501.lean#L236) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 17 条 · 分项义务](条文补录301.lean#L776) · [第 18 条 · 日数余量](条文补录001.lean#L512) · [第 19 条 · 日数余量](条文补录001.lean#L529) · [第 20 条 · 分项禁止](条文补录301.lean#L807) · [第 21 条 · 分项义务](条文补录301.lean#L836) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 23 条 · 任一情形](条文补录001.lean#L542) · [第 24 条 · 日数余量](条文补录001.lean#L559) · [第 25 条 · 列举情形之一](条文补录301.lean#L860) · [第 26 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 28 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 29 条 · 义务](行为规范001.lean#L555) · [30](临沂市电梯安全条例.lean#L13) · [第 31 条 · 罚款区间](条文补录001.lean#L575) · [第 32 条 · 罚款区间](条文补录001.lean#L588) · [第 33 条 · 罚款区间](条文补录001.lean#L601) · [第 34 条 · 何时开始施行](条文补录001.lean#L614) |
| [临沂市蒙山保护条例](原文/临沂市蒙山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](临沂市蒙山保护条例.lean#L11) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 5 条 · 并列原则核对](条文补录1401.lean#L130) · [第 6 条 · 义务](行为规范001.lean#L708) · [第 7 条 · 按分工核对职责与协同记录](条文补录12601.lean#L27) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 义务](行为规范001.lean#L712) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 11 条 · 分项义务](条文补录301.lean#L920) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L168) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 15 条 · 条件义务](条文补录401.lean#L496) · [第 16 条 · 规划方案核对](条文补录1401.lean#L143) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 18 条 · 及时办理](条文补录1201.lean#L390) · [第 19 条 · 征求职责核对](条文补录2801.lean#L234) · [第 20 条 · 分句条件义务](条文补录601.lean#L313) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 22 条 · 并列四项任务](条文补录1101.lean#L637) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 24 条 · 及时办理](条文补录1201.lean#L403) · [第 25 条 · 明示途径核对](条文补录2701.lean#L181) · [26](临沂市蒙山保护条例.lean#L26) · [第 27 条 · 直接禁止行为](条文补录14803.lean#L13) · [第 28 条 · 禁止行为](条文补录001.lean#L707) · [第 29 条 · 协调关系核对](条文补录2701.lean#L194) · [第 30 条 · 义务](行为规范001.lean#L716) · [第 31 条 · 义务](行为规范001.lean#L720) · [第 32 条 · 义务](行为规范001.lean#L724) · [第 33 条 · 义务](行为规范001.lean#L728) · [第 34 条 · 条件义务](条文补录401.lean#L509) · [第 35 条 · 义务](行为规范001.lean#L732) · [36](临沂市蒙山保护条例.lean#L39) · [第 37 条 · 期限余量](数值规则.lean#L215) · [38](临沂市蒙山保护条例.lean#L53) · [第 39 条 · 责任转致核对](条文补录3301.lean#L166) · [第 40 条 · 罚款区间](条文补录001.lean#L729) · [第 41 条 · 罚款区间](条文补录001.lean#L742) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 43 条 · 何时开始施行](条文补录14401.lean#L28) |
| [临沂市饮用水水源地保护条例](原文/临沂市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L943) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L456) · [第 6 条 · 义务](行为规范001.lean#L739) · [第 7 条 · 并列两项任务](条文补录1101.lean#L650) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 12 条 · 普遍禁止](条文补录701.lean#L469) · [第 13 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 14 条 · 分项禁止](条文补录301.lean#L961) · [第 15 条 · 分项禁止](条文补录301.lean#L987) · [16](临沂市饮用水水源地保护条例.lean#L11) · [第 17 条 · 禁止行为](条文补录001.lean#L755) · [第 18 条 · 义务](行为规范001.lean#L743) · [第 19 条 · 义务](行为规范001.lean#L747) · [第 20 条 · 并列三项任务](条文补录1101.lean#L663) · [第 21 条 · 分句条件义务](条文补录601.lean#L326) · [22](临沂市饮用水水源地保护条例.lean#L36) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 24 条 · 并列行为核对](条文补录2301.lean#L138) · [第 25 条 · 组织活动](条文补录1701.lean#L324) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 27 条 · 义务](行为规范001.lean#L751) · [第 28 条 · 并列时效核对](条文补录2301.lean#L152) · [第 29 条 · 层级履行核对](条文补录4701.lean#L328) · [第 30 条 · 责任转致核对](条文补录3301.lean#L180) · [第 31 条 · 罚款区间](数值规则.lean#L228) · [第 32 条 · 罚款区间](条文补录001.lean#L774) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 34 条 · 何时开始施行](条文补录14202.lean#L84) |
| [临沂市优化营商环境条例](原文/临沂市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L71) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L62) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 6 条 · 义务](行为规范001.lean#L66) · [第 7 条 · 并列四项任务](条文补录1101.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L70) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 10 条 · 各级职责](条文补录701.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L74) · [第 12 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 13 条 · 并列义务](条文补录401.lean#L41) · [第 14 条 · 工作日数余量](条文补录001.lean#L27) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 16 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 两项禁止](条文补录601.lean#L27) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L78) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 21 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 22 条 · 并列三项任务](条文补录1101.lean#L91) · [第 23 条 · 并列义务](条文补录401.lean#L54) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 鼓励事项](条文补录1501.lean#L26) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 27 条 · 并列三项任务](条文补录1101.lean#L104) · [第 28 条 · 并列六项任务](条文补录1101.lean#L117) · [第 29 条 · 社会公开](条文补录1201.lean#L65) · [第 30 条 · 及时办理](条文补录1201.lean#L78) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 33 条 · 并列四项任务](条文补录1101.lean#L130) · [第 34 条 · 义务](行为规范001.lean#L82) · [第 35 条 · 并列两项任务](条文补录1101.lean#L143) · [第 36 条 · 公示公开要求](条文补录2401.lean#L11) · [第 37 条 · 义务](行为规范001.lean#L86) · [第 38 条 · 工作日数余量](条文补录001.lean#L43) · [第 39 条 · 义务](行为规范001.lean#L90) · [第 40 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 41 条 · 义务](行为规范001.lean#L94) · [第 42 条 · 期限余量](数值规则.lean#L11) · [第 43 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 44 条 · 各级职责](条文补录701.lean#L92) · [第 45 条 · 层级履行核对](条文补录4701.lean#L148) · [第 46 条 · 层级履行核对](条文补录4701.lean#L163) · [第 47 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 48 条 · 条件义务](条文补录401.lean#L67) · [第 49 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 50 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 51 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 52 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 53 条 · 条件许可行为](条文补录901.lean#L12) · [第 54 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 55 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 56 条 · 组织职责核对](条文补录2801.lean#L26) · [第 57 条 · 并列两项任务](条文补录1101.lean#L156) · [第 58 条 · 并列义务](条文补录401.lean#L80) · [第 59 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 60 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 61 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 62 条 · 各级职责](条文补录701.lean#L105) · [第 63 条 · 义务](行为规范001.lean#L98) · [第 64 条 · 义务](行为规范001.lean#L102) · [第 65 条 · 分句条件义务](条文补录601.lean#L40) · [第 66 条 · 义务](行为规范001.lean#L106) · [第 67 条 · 义务](行为规范001.lean#L110) · [第 68 条 · 层级履行核对](条文补录4701.lean#L178) · [第 69 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 70 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 71 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 72 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 73 条 · 何时开始施行](条文补录14202.lean#L14) |
| [临沂市制定地方性法规条例](原文/临沂市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 7 条 · 可选行为记录](条文补录9901.lean#L31) · [第 8 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 12 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 13 条 · 派员职责核对](条文补录2801.lean#L91) · [第 14 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 16 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 17 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 19 条 · 过半数](条文补录101.lean#L36) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 26 条 · 派员职责核对](条文补录2801.lean#L104) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 条件义务](条文补录401.lean#L171) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [第 31 条 · 报告报送要求](条文补录2401.lean#L24) · [第 32 条 · 数量下限](条文补录101.lean#L49) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 事前授权分支核对](条文补录3701.lean#L110) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 过半数](条文补录101.lean#L60) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 可选办理方式](条文补录3101.lean#L110) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 41 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 43 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 44 条 · 择一事由和适用性核对](条文补录7901.lean#L31) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 46 条 · 决定审批主体](条文补录2201.lean#L25) · [第 47 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 48 条 · 过半数](条文补录101.lean#L75) · [第 49 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 50 条 · 办理程度核对](条文补录2501.lean#L78) · [第 51 条 · 行动时效性核对](条文补录2501.lean#L91) · [第 52 条 · 并列行为核对](条文补录2301.lean#L40) · [第 53 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 54 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 56 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 58 条 · 条件义务](条文补录401.lean#L184) · [第 59 条 · 主体许可行为](条文补录901.lean#L38) · [第 60 条 · 条件义务](条文补录401.lean#L197) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 62 条 · 何时开始施行](条文补录14202.lean#L42) |
| [临沂市单用途预付消费卡管理规定](原文/临沂市单用途预付消费卡管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 3 条 · 并列四项任务](条文补录1101.lean#L312) · [第 4 条 · 日数余量](条文补录001.lean#L110) · [第 5 条 · 分句条件义务](条文补录601.lean#L105) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 7 条 · 期限余量](数值规则.lean#L54) · [第 8 条 · 提前量](条文补录101.lean#L89) · [第 9 条 · 制定编制主体](条文补录2201.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L270) · [第 11 条 · 义务](行为规范001.lean#L274) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 14 条 · 罚款区间](条文补录001.lean#L125) · [第 15 条 · 何时开始施行](条文补录001.lean#L139) |
| [临沂市城镇容貌和环境卫生管理条例](原文/临沂市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 决定审批主体](条文补录2201.lean#L90) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 6 条 · 并列四项任务](条文补录1101.lean#L351) · [第 7 条 · 义务](行为规范001.lean#L296) · [第 8 条 · 鼓励事项](条文补录1501.lean#L110) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 11 条 · 指定主体实际经办的核对](条文补录14801.lean#L10) · [第 12 条 · 分项义务](条文补录301.lean#L138) · [第 13 条 · 义务](行为规范001.lean#L300) · [第 14 条 · 标准规范核对](条文补录1401.lean#L39) · [第 15 条 · 分句条件义务](条文补录601.lean#L118) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 期限余量](数值规则.lean#L81) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 20 条 · 阶段义务](条文补录501.lean#L93) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 22 条 · 禁止](行为规范001.lean#L304) · [第 23 条 · 禁止](行为规范001.lean#L308) · [第 24 条 · 分句条件义务](条文补录601.lean#L131) · [第 25 条 · 规定要求核对](条文补录1401.lean#L52) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 义务](行为规范001.lean#L312) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 32 条 · 两项禁止](条文补录601.lean#L144) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 35 条 · 义务](行为规范001.lean#L316) · [第 36 条 · 义务](行为规范001.lean#L320) · [第 37 条 · 义务](行为规范001.lean#L324) · [第 38 条 · 义务](行为规范001.lean#L328) · [第 39 条 · 义务](行为规范001.lean#L332) · [第 40 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 41 条 · 条件义务](条文补录401.lean#L288) · [第 42 条 · 责任转致核对](条文补录3301.lean#L82) · [第 43 条 · 罚款区间](条文补录001.lean#L167) · [第 44 条 · 罚款区间](条文补录001.lean#L180) · [第 45 条 · 罚款区间](条文补录001.lean#L193) · [第 46 条 · 罚款区间](条文补录001.lean#L206) · [第 47 条 · 罚款区间](条文补录001.lean#L219) · [第 48 条 · 罚款区间](条文补录001.lean#L232) · [第 49 条 · 罚款区间](条文补录001.lean#L245) · [第 50 条 · 罚款区间](条文补录001.lean#L258) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 52 条 · 何时开始施行](条文补录001.lean#L271) |
| [临沂市普惠金融服务乡村振兴促进条例](原文/临沂市普惠金融服务乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L371) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 并列三项任务](条文补录1101.lean#L403) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 10 条 · 鼓励事项](条文补录1501.lean#L138) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 19 条 · 会同办理](条文补录1201.lean#L234) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 21 条 · 并列三项任务](条文补录1101.lean#L416) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 24 条 · 并列两项任务](条文补录1101.lean#L429) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 26 条 · 何时开始施行](条文补录001.lean#L327) |
| [临沂市海绵城市建设管理条例](原文/临沂市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L404) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 加强工作](条文补录1701.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列两项任务](条文补录1101.lean#L572) · [第 7 条 · 并列三项任务](条文补录1101.lean#L585) · [第 8 条 · 层级履行核对](条文补录4701.lean#L253) · [第 9 条 · 并列两项任务](条文补录1101.lean#L598) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 12 条 · 会同办理](条文补录1201.lean#L273) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L116) · [第 14 条 · 义务](行为规范001.lean#L471) · [第 15 条 · 办理场合与履行记录](条文补录10701.lean#L156) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 19 条 · 办理要求中的列举方式核对](条文补录9001.lean#L41) · [第 20 条 · 条件禁止](条文补录401.lean#L340) · [第 21 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 22 条 · 事后授权分支核对](条文补录3701.lean#L166) · [第 23 条 · 条件义务](条文补录401.lean#L353) · [第 24 条 · 分项义务](条文补录301.lean#L422) · [第 25 条 · 分项禁止](条文补录301.lean#L443) · [第 26 条 · 周期办理](条文补录1201.lean#L286) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 28 条 · 何时开始施行](条文补录001.lean#L368) |
| [临沂市电力条例](原文/临沂市电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L715) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L500) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 8 条 · 并列两项任务](条文补录1101.lean#L611) · [第 9 条 · 会同办理](条文补录1201.lean#L325) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L208) · [第 11 条 · 两项禁止](条文补录601.lean#L235) · [第 12 条 · 制定编制主体](条文补录2201.lean#L129) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L248) · [第 17 条 · 并列公开核对](条文补录2301.lean#L110) · [第 18 条 · 加强工作](条文补录1701.lean#L246) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 20 条 · 义务](行为规范001.lean#L504) · [第 21 条 · 义务](行为规范001.lean#L508) · [第 22 条 · 义务](行为规范001.lean#L512) · [第 23 条 · 义务](行为规范001.lean#L516) · [第 24 条 · 义务](行为规范001.lean#L520) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 27 条 · 义务](行为规范001.lean#L524) · [第 28 条 · 分句条件义务](条文补录601.lean#L274) · [第 29 条 · 禁止](行为规范001.lean#L528) · [第 30 条 · 列举情形之一](条文补录301.lean#L731) · [第 31 条 · 条件义务](条文补录401.lean#L457) · [第 32 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 33 条 · 义务](行为规范001.lean#L532) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 35 条 · 分项禁止](条文补录301.lean#L754) · [第 36 条 · 规定要求核对](条文补录1401.lean#L91) · [第 37 条 · 义务](行为规范001.lean#L536) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 39 条 · 罚款区间](条文补录001.lean#L485) · [第 40 条 · 罚款区间](数值规则.lean#L176) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 42 条 · 何时开始施行](条文补录001.lean#L499) |
| [临沂市红色文化保护与传承条例](原文/临沂市红色文化保护与传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L417) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L562) · [第 11 条 · 义务](行为规范001.lean#L566) · [第 12 条 · 组织活动](条文补录1701.lean#L272) · [第 13 条 · 机构身份与应办事项记录](条文补录14802.lean#L28) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 16 条 · 日数余量](条文补录001.lean#L627) · [第 17 条 · 层级履行核对](条文补录4701.lean#L268) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L287) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 21 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 22 条 · 分项义务](条文补录301.lean#L883) · [第 23 条 · 并列原则核对](条文补录1401.lean#L104) · [第 24 条 · 条件许可行为](条文补录901.lean#L103) · [第 25 条 · 可选办理方式](条文补录3101.lean#L138) · [第 26 条 · 规划方案核对](条文补录1401.lean#L117) · [第 27 条 · 免费办理](条文补录1201.lean#L338) · [第 28 条 · 条件义务](条文补录401.lean#L470) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 33 条 · 义务](行为规范001.lean#L570) · [第 34 条 · 及时办理](条文补录1201.lean#L351) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 36 条 · 加强工作](条文补录1701.lean#L285) · [第 37 条 · 在字限定与同案行为核对](条文补录8101.lean#L86) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 40 条 · 组织职责核对](条文补录2801.lean#L221) · [第 41 条 · 组织开展活动](条文补录1701.lean#L298) · [第 42 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 46 条 · 义务](行为规范001.lean#L574) · [第 47 条 · 加强工作](条文补录1701.lean#L311) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 49 条 · 责任转致核对](条文补录3301.lean#L138) · [第 50 条 · 罚款区间](条文补录001.lean#L642) · [第 51 条 · 罚款区间](数值规则.lean#L189) · [第 52 条 · 罚款区间](条文补录001.lean#L655) · [第 53 条 · 罚款区间](条文补录001.lean#L668) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 56 条 · 何时开始施行](条文补录001.lean#L681) |
| [临沂市美丽乡村条例](原文/临沂市美丽乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L904) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 办理程度核对](条文补录2501.lean#L169) · [第 7 条 · 义务](行为规范001.lean#L581) · [第 8 条 · 义务](行为规范001.lean#L585) · [第 9 条 · 阶段义务](条文补录501.lean#L119) · [第 10 条 · 义务](行为规范001.lean#L589) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L430) · [第 13 条 · 义务](行为规范001.lean#L593) · [第 14 条 · 义务](行为规范001.lean#L597) · [第 15 条 · 义务](行为规范001.lean#L601) · [第 16 条 · 义务](行为规范001.lean#L605) · [第 17 条 · 义务](行为规范001.lean#L609) · [第 18 条 · 义务](行为规范001.lean#L613) · [第 19 条 · 并列三项任务](条文补录1101.lean#L624) · [第 20 条 · 义务](行为规范001.lean#L617) · [第 21 条 · 义务](行为规范001.lean#L621) · [第 22 条 · 义务](行为规范001.lean#L625) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 25 条 · 义务](行为规范001.lean#L629) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 27 条 · 义务](行为规范001.lean#L633) · [第 28 条 · 义务](行为规范001.lean#L637) · [第 29 条 · 义务](行为规范001.lean#L641) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 31 条 · 义务](行为规范001.lean#L645) · [第 32 条 · 办理程度核对](条文补录2501.lean#L182) · [第 33 条 · 义务](行为规范001.lean#L649) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L443) · [第 35 条 · 义务](行为规范001.lean#L653) · [第 36 条 · 并列义务](条文补录401.lean#L483) · [第 37 条 · 义务](行为规范001.lean#L657) · [第 38 条 · 条件下的义务与禁止](条文补录601.lean#L300) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 40 条 · 层级履行核对](条文补录4701.lean#L283) · [第 41 条 · 层级履行核对](条文补录4701.lean#L298) · [第 42 条 · 义务](行为规范001.lean#L661) · [第 43 条 · 义务](行为规范001.lean#L665) · [第 44 条 · 义务](行为规范001.lean#L669) · [第 45 条 · 义务](行为规范001.lean#L673) · [第 46 条 · 义务](行为规范001.lean#L677) · [第 47 条 · 义务](行为规范001.lean#L681) · [第 48 条 · 义务](行为规范001.lean#L685) · [第 49 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 50 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 51 条 · 义务](行为规范001.lean#L689) · [第 52 条 · 明示途径核对](条文补录2701.lean#L155) · [第 53 条 · 周期办理](条文补录1201.lean#L377) · [第 54 条 · 义务](行为规范001.lean#L693) · [第 55 条 · 义务](行为规范001.lean#L697) · [第 56 条 · 鼓励事项](条文补录1501.lean#L278) · [第 57 条 · 义务](行为规范001.lean#L701) · [第 58 条 · 层级履行核对](条文补录4701.lean#L313) · [第 59 条 · 责任转致核对](条文补录3301.lean#L152) · [第 60 条 · 罚款区间](条文补录001.lean#L694) · [第 61 条 · 罚款区间](数值规则.lean#L202) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 63 条 · 何时开始施行](条文补录14202.lean#L70) |
