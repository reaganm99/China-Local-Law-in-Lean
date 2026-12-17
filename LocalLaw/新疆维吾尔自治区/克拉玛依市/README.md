# 克拉玛依市地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 496 / 496 个可计条号，其中 480 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [克拉玛依市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc)

索引公布日 2023-04-25，施行日 2023-04-25。

> 第三条　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。

[第 3 条 · 联系人民、听取意见并受监督 · 查看 Lean 形式化](克拉玛依市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联系人民、听取意见并受监督。市人大议事实践应保持联系、听取意见建议并接受人民监督 -/
def publicEngagementRequirementsMet (maintainsContact hearsViews acceptsOversight : Bool) : Bool :=
  maintainsContact && hearsViews && acceptsOversight
theorem contactViewsAndOversightMeetRequirements (maintainsContact hearsViews acceptsOversight : Bool) (h1 : maintainsContact = true) (h2 : hearsViews = true) (h3 : acceptsOversight = true) :
    publicEngagementRequirementsMet maintainsContact hearsViews acceptsOversight := by
  simp [publicEngagementRequirementsMet, *]
example : publicEngagementRequirementsMet true true true = true := by decide
example : publicEngagementRequirementsMet true true false = false := by decide
```

</details>

> 第四条　市人民代表大会议事活动，实行民主集中制原则，充分发扬民主，集体行使职权。

[第 4 条 · 民主集中制原则的两项表述 · 查看 Lean 形式化](克拉玛依市人民代表大会议事规则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民主集中制原则的两项表述。市人大议事应充分发扬民主并集体行使职权 -/
def deliberationPrincipleMet (democracyPromoted powersExercisedCollectively : Bool) : Bool :=
  democracyPromoted && powersExercisedCollectively
theorem democraticCollectiveDeliberationMeetsPrinciple (democracyPromoted powersExercisedCollectively : Bool) (h1 : democracyPromoted = true) (h2 : powersExercisedCollectively = true) :
    deliberationPrincipleMet democracyPromoted powersExercisedCollectively := by
  simp [deliberationPrincipleMet, *]
example : deliberationPrincipleMet true true = true := by decide
example : deliberationPrincipleMet true false = false := by decide
```

</details>

> 第十四条　主席团第一次会议第一阶段会议由常务委员会主任召集并主持，推选主席团常务主席若干人；第二阶段会议由推选出的主席团常务主席主持，推选主席团成员若干人分别担任每次全体会议的执行主席，并决定下列事项：
> （一）会议日程；
> （二）副秘书长的人选；
> （三）表决议案的办法；
> （四）代表提出议案的截止时间；
> （五）其他需要决定的事项。

[第 14 条 · 主席团第一次会议两阶段的主持人 · 查看 Lean 形式化](克拉玛依市人民代表大会议事规则.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团第一次会议两阶段的主持人。第一阶段由常委会主任主持，第二阶段由推选出的主席团常务主席主持 -/
inductive FirstPresidiumStage where
  | first | second
inductive MeetingChair where
  | standingCommitteeDirector | electedPresidiumExecutiveChairs
  deriving DecidableEq
def firstPresidiumMeetingChair : FirstPresidiumStage → MeetingChair
  | .first => .standingCommitteeDirector
  | .second => .electedPresidiumExecutiveChairs
theorem secondStageChairedByPresidiumExecutiveChairs :
    firstPresidiumMeetingChair .second = .electedPresidiumExecutiveChairs := rfl
example : firstPresidiumMeetingChair .first = .standingCommitteeDirector := by decide
example : firstPresidiumMeetingChair .second ≠ .standingCommitteeDirector := by decide
```

</details>

> 第十六条　市人民代表大会会议设立秘书处，由秘书长和副秘书长组成，副秘书长协助秘书长工作。秘书处在秘书长领导下，办理主席团交付的事项，处理会议日常事务工作。秘书处设立有关工作机构，负责会议的有关具体工作。

[第 16 条 · 秘书处办理的事项 · 查看 Lean 形式化](克拉玛依市人民代表大会议事规则.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秘书处办理的事项。秘书处办理主席团交付事项并处理日常会议事务 -/
inductive ConferenceMatter where
  | presidiumAssignment | routineBusiness | approvalOfBudgetAdjustment
  deriving DecidableEq
def secretariatHandles : ConferenceMatter → Bool
  | .presidiumAssignment | .routineBusiness => true
  | .approvalOfBudgetAdjustment => false
theorem secretariatHandlesRoutineConferenceBusiness : secretariatHandles .routineBusiness = true := rfl
example : secretariatHandles .presidiumAssignment = true := by decide
example : secretariatHandles .approvalOfBudgetAdjustment ≠ true := by decide
```

</details>

> 第三十七条　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请常务委员会审查和批准。

[第 37 条 · 将部分调整方案提请常委会 · 查看 Lean 形式化](克拉玛依市人民代表大会议事规则.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 将部分调整方案提请常委会。市人大批准计划或预算后，执行中必须部分调整时，市政府提请常委会审查批准 -/
def mustSubmitAdjustmentToStandingCommittee (approvedByAssembly partialAdjustmentNecessaryDuringExecution : Bool) : Bool :=
  approvedByAssembly && partialAdjustmentNecessaryDuringExecution
theorem necessaryPartialAdjustmentTriggersSubmission (approvedByAssembly partialAdjustmentNecessaryDuringExecution : Bool) (hApproval : approvedByAssembly = true) (hAdjustment : partialAdjustmentNecessaryDuringExecution = true) :
    mustSubmitAdjustmentToStandingCommittee approvedByAssembly partialAdjustmentNecessaryDuringExecution := by
  simp [mustSubmitAdjustmentToStandingCommittee, *]
example : mustSubmitAdjustmentToStandingCommittee true true = true := by decide
example : mustSubmitAdjustmentToStandingCommittee true false = false := by decide
```

</details>

### [克拉玛依市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d)

索引公布日 2026-08-07，施行日 2026-08-07。

> 第二条　本市行政区域内的养犬行为以及相关经营和管理活动，适用本条例。
> 军事机关、公安机关、应急管理部门、科研机构，以及成品油、危险品存储单位等因特定工作需要饲养犬只的，按照有关规定执行。

[第 2 条 · 第一款 · 查看 Lean 形式化](克拉玛依市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。本市行政区域内与养犬有关的饲养、经营和管理活动适用条例 -/
def withinDogRegulationScope (inCity dogRelated : Bool) : Bool :=
  inCity && dogRelated
theorem cityDogActivityInScope (inCity dogRelated : Bool) (hCity : inCity = true) (hActivity : dogRelated = true) :
    withinDogRegulationScope inCity dogRelated := by
  simp [withinDogRegulationScope, *]
example : withinDogRegulationScope true true = true := by decide
example : withinDogRegulationScope false true = false := by decide
```

</details>

> 第三条　本市养犬管理实行政府部门监管、养犬人自律、社会各方参与相结合的原则。

[第 3 条 · 监管、自律、参与相结合 · 查看 Lean 形式化](克拉玛依市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管、自律、参与相结合。养犬管理采政府部门监管、养犬人自律和社会各方参与相结合的原则 -/
def dogManagementCombination (oversight ownerDiscipline participation : Bool) : Bool :=
  oversight && ownerDiscipline && participation
theorem allThreeMeetManagementPrinciple (oversight ownerDiscipline participation : Bool) (h1 : oversight = true) (h2 : ownerDiscipline = true) (h3 : participation = true) :
    dogManagementCombination oversight ownerDiscipline participation := by
  simp [dogManagementCombination, *]
example : dogManagementCombination true true true = true := by decide
example : dogManagementCombination true false true = false := by decide
```

</details>

> 第五条　市住房和城乡建设部门主管本市养犬管理工作，组织实施本条例。区城市管理部门负责本行政区域内的犬只登记、收容，流浪犬治理等工作，查处养犬相关违法行为。
> 公安机关负责捕杀狂犬，依法处理犬只扰民，放任犬只恐吓他人、驱使犬只伤害他人，出售、饲养烈性犬等违法行为，协助做好流浪犬治理工作。
> 农业农村部门负责犬只诊疗、防疫的监督管理，指导死亡犬只无害化处理，查处违反犬只强制免疫规定的行为。
> 市场监管部门负责犬只经营主体设立、变更和注销登记，对犬只经营活动实施监督管理。
> 发展改革、财政、卫生健康等部门按照各自职责，共同做好养犬管理工作。

[第 5 条 · 区城市管理部门的职责 · 查看 Lean 形式化](克拉玛依市养犬管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区城市管理部门的职责。区城市管理部门办理本行政区域内犬只登记、收容和流浪犬治理 -/
inductive DogManagementFunction where
  | registration | sheltering | strayDogManagement | businessEntityRegistration
  deriving DecidableEq
def districtUrbanManagementHandles : DogManagementFunction → Bool
  | .registration | .sheltering | .strayDogManagement => true
  | .businessEntityRegistration => false
theorem districtDepartmentHandlesDogRegistration : districtUrbanManagementHandles .registration = true := rfl
example : districtUrbanManagementHandles .sheltering = true := by decide
example : districtUrbanManagementHandles .businessEntityRegistration ≠ true := by decide
```

</details>

> 第十二条　本市实行犬只狂犬病强制免疫制度。区农业农村部门应当公布辖区内动物疫病预防控制机构或者依法确定的动物诊疗机构作为狂犬病免疫接种点。
> 养犬人应当携带犬龄满三个月的犬只到狂犬病免疫点接种狂犬病疫苗，取得犬只狂犬病免疫证明。免疫有效期满前三十日内，养犬人应当对犬只再次进行免疫。
> 犬只狂犬病免疫证明应当有犬只照片，并载明养犬人姓名或者名称、联系方式、养犬地点、犬只品种及出生日期等信息。
> 犬只在接种狂犬病疫苗时，无电子身份标识的，应当植入电子身份标识，电子身份标识载明的信息应当与免疫证明内容一致。

[第 12 条 · 第三款免疫证明的照片和列明信息 · 查看 Lean 形式化](克拉玛依市养犬管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款免疫证明的照片和列明信息。犬只狂犬病免疫证明应附犬只照片并列明养犬人姓名或名称、联系方式、养犬地点、犬只品种及出生日期 -/
def certificateListedDetailsSatisfied (hasDogPhoto hasKeeperName hasContact
    hasKeepingLocation hasBreed hasBirthDate : Bool) : Bool :=
  hasDogPhoto && hasKeeperName && hasContact && hasKeepingLocation && hasBreed && hasBirthDate
theorem photoMissingFailsCertificateCheck
    (hasKeeperName hasContact hasKeepingLocation hasBreed hasBirthDate : Bool) :
    certificateListedDetailsSatisfied false hasKeeperName hasContact hasKeepingLocation
      hasBreed hasBirthDate = false := by
  simp [certificateListedDetailsSatisfied]
example : certificateListedDetailsSatisfied true true true true true true = true := by decide
example : certificateListedDetailsSatisfied true true true false true true = false := by decide
```

</details>

> 第二十一条　下列区域除设有为犬只提供服务的场所外，禁止携带犬只进入：
> （一）机关、团体、企事业单位的办公场所；
> （二）学校、幼儿园及其他少年儿童活动场所；
> （三）医院、诊所等医疗场所，但动物诊疗机构除外；
> （四）金融、通讯、市场、商场（超市）、饭店等经营场所；
> （五）体育场（馆）、科技馆、博物馆、展览馆、影剧院、图书馆等文体活动场所；
> （六）公共交通工具和候车室、候机室；
> （七）文物保护单位、养老机构及宗教活动场所；
> （八）区人民政府划定的其他公共场所。
> 宾馆，旅游景区、公园、广场等公共户外休闲场所禁止携带犬只进入的，应当设置明显的禁入标志。
> 盲人携带导盲犬、残疾人携带扶助犬的，以及出租车驾驶人同意养犬人或者养犬关系人携带犬只搭乘的，不受前款规定限制。

[第 21 条 · 第二款禁入标志 · 查看 Lean 形式化](克拉玛依市养犬管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款禁入标志。宾馆和所列公共户外休闲场所禁止携犬进入时应设明显禁入标志 -/
def prominentDogEntrySignRequired (specifiedPlace entryProhibited : Bool) : Bool :=
  specifiedPlace && entryProhibited
theorem prohibitedEntryAtSpecifiedPlaceRequiresSign (specifiedPlace entryProhibited : Bool) (hPlace : specifiedPlace = true) (hBan : entryProhibited = true) :
    prominentDogEntrySignRequired specifiedPlace entryProhibited := by
  simp [prominentDogEntrySignRequired, *]
example : prominentDogEntrySignRequired true true = true := by decide
example : prominentDogEntrySignRequired true false = false := by decide
```

</details>

### [克拉玛依市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1)

按索引 2024-06-20 公布版本，2024-06-20 施行。

> 第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 28 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](克拉玛依市制定地方性法规条例.lean#L13)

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

### [克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6)

索引公布日 2025-11-10，施行日 2025-11-10。

> 第二十条　人大街道工委的工作受本辖区内的人大代表和人民群众的监督。

[第 20 条 · 人大街道工委工作监督 · 查看 Lean 形式化](克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大街道工委工作监督。本辖区的人大代表和人民群众均属于条文规定的监督主体 -/
def streetCommitteeSupervisor (inDistrict deputy memberOfPublic : Bool) : Bool :=
  inDistrict && (deputy || memberOfPublic)

theorem districtResidentsMaySupervise (deputy : Bool) :
    streetCommitteeSupervisor true deputy true = true := by
  cases deputy <;> rfl

example : streetCommitteeSupervisor true false true = true := rfl
example : streetCommitteeSupervisor false true true = false := rfl
```

</details>

### [克拉玛依市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83)

索引公布日 2020-05-28，施行日 2020-05-28。

> 第五条　设立市城乡规划管理委员会,负责审议、协调城乡规划制定、修改和实施中的重大事项，为规划决策提供参考依据。

[第 5 条 · 规划委员会审议协调事项 · 查看 Lean 形式化](克拉玛依市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划委员会审议协调事项。规划委员会审议协调规划制定、修改和实施中的重大事项 -/
inductive PlanningStage where
  | formulation | amendment | implementation
  deriving DecidableEq
def planningCommitteeReviewsMajorMatterAt : PlanningStage → Bool
  | .formulation | .amendment | .implementation => true
theorem committeeReviewsMajorImplementationMatter : planningCommitteeReviewsMajorMatterAt .implementation = true := rfl
example : planningCommitteeReviewsMajorMatterAt .formulation = true := by decide
example : planningCommitteeReviewsMajorMatterAt .amendment ≠ false := by decide
```

</details>

> 第二十二条　以出让方式提供国有土地使用权的建设项目，在国有土地使用权出让前，市自然资源主管部门应当依据控制性详细规划提出规划条件，作为国有土地使用权出让合同的组成部分。规划条件未纳入出让合同的，该合同无效。市自然资源主管部门和土地使用权的受让方均不得擅自变更规划条件。
> 规划条件应当明确出让地块的位置、范围、面积、使用性质、容积率、建筑密度、建筑高度、公共服务设施和市政基础设施等规划要求及附图。

[第 22 条 · 出让前提出规划条件 · 查看 Lean 形式化](克拉玛依市城乡规划条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出让前提出规划条件。以出让方式提供国有土地使用权的项目，市自然资源主管部门应在出让前依据控规提出规划条件 -/
def preGrantPlanningConditionsRequired (constructionProject stateLandUseRightByGrant : Bool) : Bool :=
  constructionProject && stateLandUseRightByGrant
theorem stateLandGrantProjectRequiresPlanningConditions (constructionProject stateLandUseRightByGrant : Bool) (h1 : constructionProject = true) (h2 : stateLandUseRightByGrant = true) :
    preGrantPlanningConditionsRequired constructionProject stateLandUseRightByGrant := by
  simp [preGrantPlanningConditionsRequired, *]
example : preGrantPlanningConditionsRequired true true = true := by decide
example : preGrantPlanningConditionsRequired true false = false := by decide
```

</details>

> 第三十五条　下列情形为无法采取改正措施消除对规划实施的影响的情形：
> （一）占用城市道路、广场、绿地、河湖水域、地下工程或者压占永久性测量标志的；
> （二）违反控制性详细规划强制性内容的；
> （三）占用文物保护、电力设施保护范围内进行建设的；
> （四）其他无法采取改正措施消除对规划实施的影响的。
> 下列情形为不能拆除的情形：
> （一）拆除违法建设工程将给公共利益造成损失的;
> （二）拆除违法建设工程可能影响相邻建筑安全的;
> （三）拆除违法建设工程损害无过错利害关系人合法权益的;
> （四）其他不能拆除的情形。

[第 35 条 · 第一款所列无法改正情形 · 查看 Lean 形式化](克拉玛依市城乡规划条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列无法改正情形。占用城市道路等及违反控规强制性内容等无法以改正消除影响 -/
inductive PlanningCorrectionCategory where
  | listedLandOccupation | mandatoryPlanViolation | listedProtectedAreaConstruction | otherImpactNotRemovable | impactRemovable
  deriving DecidableEq
def cannotRemovePlanningImpactByCorrection : PlanningCorrectionCategory → Bool
  | .listedLandOccupation | .mandatoryPlanViolation | .listedProtectedAreaConstruction
  | .otherImpactNotRemovable => true
  | .impactRemovable => false
theorem mandatoryPlanViolationCountsAsNotCorrectable : cannotRemovePlanningImpactByCorrection .mandatoryPlanViolation = true := rfl
example : cannotRemovePlanningImpactByCorrection .listedLandOccupation = true := by decide
example : cannotRemovePlanningImpactByCorrection .impactRemovable ≠ true := by decide
```

</details>

### [克拉玛依市城区路面防滑规定](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c)

索引公布日 2023-10-17，施行日 2024-03-01。

> 第七条　本规定于2024年3月1日起施行。

[第 7 条 · 何时开始施行 · 查看 Lean 形式化](克拉玛依市城区路面防滑规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以公历日期的 YYYYMMDD 编码比较原文所定的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def roadSlipRuleStarted (dateCode : Nat) : Prop :=
  20240301 ≤ dateCode

theorem roadSlipRuleStartDate (dateCode : Nat) (h : 20240301 ≤ dateCode) :
    roadSlipRuleStarted dateCode := h

example : roadSlipRuleStarted 20240301 := by
  unfold roadSlipRuleStarted
  decide

example : ¬ roadSlipRuleStarted 20240229 := by
  unfold roadSlipRuleStarted
  decide
```

</details>

### [克拉玛依市城市公园广场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e)

索引公布日 2024-10-08，施行日 2025-01-01。

> 第九条　公园广场主要入口处应当设置游园示意图、简介、游园须知、禁止行为警示牌，路口应当设置指示标牌，水体等危险区域应当设置安全警示标志，健身、游乐等设施应当设置安全提示标志。

[第 9 条 · 公园广场标示设置 · 查看 Lean 形式化](克拉玛依市城市公园广场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园广场标示设置。分别核对主要入口的四类标示、路口指示牌、危险区域警示标志及设施安全提示标志 -/
structure ParkSignSite where
  mainEntrance : Bool := false
  junction : Bool := false
  hazardousArea : Bool := false
  facility : Bool := false
  map : Bool := false
  introduction : Bool := false
  visitorInstructions : Bool := false
  prohibitedConductSign : Bool := false
  directionSign : Bool := false
  hazardWarning : Bool := false
  facilityNotice : Bool := false

def parkSiteSignsCompliant (site : ParkSignSite) : Bool :=
  (!site.mainEntrance ||
    (site.map && site.introduction && site.visitorInstructions && site.prohibitedConductSign)) &&
  (!site.junction || site.directionSign) &&
  (!site.hazardousArea || site.hazardWarning) &&
  (!site.facility || site.facilityNotice)

theorem facilityRequiresSafetyNotice (site : ParkSignSite)
    (hFacility : site.facility = true) (hNotice : site.facilityNotice = false) :
    parkSiteSignsCompliant site = false := by
  simp [parkSiteSignsCompliant, hFacility, hNotice]

example : parkSiteSignsCompliant
    { mainEntrance := true, junction := true, hazardousArea := true, facility := true,
      map := true, introduction := true, visitorInstructions := true,
      prohibitedConductSign := true, directionSign := true, hazardWarning := true,
      facilityNotice := true } = true := rfl

example : parkSiteSignsCompliant
    { mainEntrance := true, map := true, introduction := true,
      prohibitedConductSign := true } = false := rfl
```

</details>

### [克拉玛依市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af)

索引公布日 2023-10-17，施行日 2023-12-01。

> 第二十七条　违反本条例实施不文明行为，当事人自愿参加社会服务的，可以依法从轻、减轻或者不予行政处罚。

[第 27 条 · 自愿社会服务的行政处罚裁量 · 查看 Lean 形式化](克拉玛依市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿社会服务的行政处罚裁量。违反条例实施不文明行为且自愿参加社会服务时，可以在符合法律条件的情况下从轻、减轻或者不予处罚 -/
def article27DiscretionAvailable
    (violatedOrdinance participatedVoluntarily permittedByLaw : Bool) : Bool :=
  violatedOrdinance && participatedVoluntarily && permittedByLaw

theorem noArticle27DiscretionWithoutVoluntaryService
    (violatedOrdinance permittedByLaw : Bool) :
    article27DiscretionAvailable violatedOrdinance false permittedByLaw = false := by
  cases violatedOrdinance <;> cases permittedByLaw <;> rfl

example : article27DiscretionAvailable true true true = true := rfl
example : article27DiscretionAvailable true true false = false := rfl
```

</details>

### [克拉玛依市石油工业遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d)

索引公布日 2019-09-27，施行日 2020-06-01。

> 第六条　市人民政府成立石油工业遗产保护专家委员会，为石油工业遗产普查、认定、调整、撤销、保护和利用等工作提供咨询。

[第 6 条 · 专家委员会的咨询事项 · 查看 Lean 形式化](克拉玛依市石油工业遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会的咨询事项。专家委员会就普查、认定、调整、撤销、保护和利用提供咨询 -/
inductive IndustrialHeritageMatter where
  | survey | designation | adjustment | revocation | protection | use | taxCollection
  deriving DecidableEq
def expertCommitteeConsultationCovers : IndustrialHeritageMatter → Bool
  | .survey | .designation | .adjustment | .revocation | .protection | .use => true
  | .taxCollection => false
theorem heritageDesignationCoveredByConsultation : expertCommitteeConsultationCovers .designation = true := rfl
example : expertCommitteeConsultationCovers .survey = true := by decide
example : expertCommitteeConsultationCovers .taxCollection ≠ true := by decide
```

</details>

> 第七条　石油工业遗产的所有权人为石油工业遗产保护责任人； 石油工业遗产的所有权人通过书面形式将保护责任转移给管理人的，管理人为保护责任人。

[第 7 条 · 所有权人与管理人的责任归属 · 查看 Lean 形式化](克拉玛依市石油工业遗产保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权人与管理人的责任归属。所有权人承担保护责任，书面转移给管理人后由管理人承担 -/
inductive HeritageResponsibleParty where
  | owner | manager
  deriving DecidableEq
def heritageResponsibleParty (transferredToManagerInWriting : Bool) : HeritageResponsibleParty :=
  if transferredToManagerInWriting then .manager else .owner
theorem writtenTransferAssignsManagerResponsibility :
    heritageResponsibleParty true = .manager := rfl
example : heritageResponsibleParty true = .manager := by decide
example : heritageResponsibleParty false ≠ .manager := by decide
```

</details>

> 第十三条　申报石油工业遗产时，石油工业遗产的所有权人应当根据实际情况提供以下材料：
> （一）遗产产权证明或者其他权属证明；
> （二）图片、图纸、档案、影像资料；
> （三）其他可以证明遗产价值的材料。

[第 13 条 · 第一项权属材料 · 查看 Lean 形式化](克拉玛依市石油工业遗产保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项权属材料。产权证明与其他权属证明均属于第一项所列材料 -/
def includesOwnershipEvidence (titleCertificate otherTitleEvidence : Bool) : Bool :=
  titleCertificate || otherTitleEvidence
theorem otherTitleProofMeetsOwnershipEvidenceCategory (titleCertificate : Bool) :
    includesOwnershipEvidence titleCertificate true = true := by
  simp [includesOwnershipEvidence]
example : includesOwnershipEvidence true false = true := by decide
example : includesOwnershipEvidence false false = false := by decide
```

</details>

> 第十五条　下列石油工业遗存，可以认定为石油工业遗产：
> （一）与克拉玛依石油工业发展有关的油井、炼油装置、厂房、仓库、办公楼、住房、文化活动场所等不可移动的石油工业遗存；
> （二）与克拉玛依石油工业发展有关的生产设备、生产和运输工具、办公和生活用具、企业档案及石油工业产品样品等可移动的石油工业遗存；
> （三）在克拉玛依石油工业发展中产生重大影响的历史人物或者作出突出贡献的杰出人物的旧居、相关实物及事迹资料等石油工业遗存；
> （四）生产技术、工艺知识、商标、商号、管理制度、企业文化等非物质形态的石油工业信息，以及与之相关的实物和场所等石油工业遗存；
> （五）其他与克拉玛依石油工业发展密切相关的石油工业遗存。

[第 15 条 · 第一项不可移动遗存 · 查看 Lean 形式化](克拉玛依市石油工业遗产保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项不可移动遗存。与克拉玛依石油工业发展有关的不可移动遗存可以认定为石油工业遗产 -/
def eligibleImmovablePetroleumHeritage (immovablePetroleumRemains relatedToKaramayPetroleumDevelopment : Bool) : Bool :=
  immovablePetroleumRemains && relatedToKaramayPetroleumDevelopment
theorem relatedImmovableRemainsEligible (immovablePetroleumRemains relatedToKaramayPetroleumDevelopment : Bool) (h1 : immovablePetroleumRemains = true) (h2 : relatedToKaramayPetroleumDevelopment = true) :
    eligibleImmovablePetroleumHeritage immovablePetroleumRemains relatedToKaramayPetroleumDevelopment := by
  simp [eligibleImmovablePetroleumHeritage, *]
example : eligibleImmovablePetroleumHeritage true true = true := by decide
example : eligibleImmovablePetroleumHeritage true false = false := by decide
```

</details>

> 第二十三条　在不可移动的石油工业遗产保护范围内，实施与石油工业遗产保护相关的工程建设、爆破、钻探、挖掘等作业，或者开展旅游、展览等经营活动，应当符合相关专项规划，不得危害石油工业遗产安全、破坏其历史风貌。
> 前款规定的保护范围内，禁止进行与石油工业遗产保护工作无关的工程建设或者爆破、钻探、挖掘等作业。

[第 23 条 · 保护范围内旅游和展览经营活动的规划要求 · 查看 Lean 形式化](克拉玛依市石油工业遗产保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内旅游和展览经营活动的规划要求。不可移动石油工业遗产保护范围内开展旅游、展览等经营活动应符合相关专项规划 -/
def commercialHeritageUseRequiresPlanCompliance (insideImmovableHeritageProtectionArea coveredCommercialActivity : Bool) : Bool :=
  insideImmovableHeritageProtectionArea && coveredCommercialActivity
theorem coveredBusinessInProtectionAreaRequiresPlanCompliance (insideImmovableHeritageProtectionArea coveredCommercialActivity : Bool) (h1 : insideImmovableHeritageProtectionArea = true) (h2 : coveredCommercialActivity = true) :
    commercialHeritageUseRequiresPlanCompliance insideImmovableHeritageProtectionArea coveredCommercialActivity := by
  simp [commercialHeritageUseRequiresPlanCompliance, *]
example : commercialHeritageUseRequiresPlanCompliance true true = true := by decide
example : commercialHeritageUseRequiresPlanCompliance false true = false := by decide
```

</details>

### [克拉玛依市智慧城市促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054)

索引公布日 2026-04-09。

> 第三十五条　本条例自2026年6月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [克拉玛依市人民代表大会议事规则](原文/克拉玛依市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [3](克拉玛依市人民代表大会议事规则.lean#L11) · [4](克拉玛依市人民代表大会议事规则.lean#L24) · [第 5 条 · 可选决策程序](条文补录3101.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 比例下限](条文补录101.lean#L13) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 可选行为记录](条文补录9901.lean#L31) · [第 12 条 · 过半数](条文补录101.lean#L26) · [第 13 条 · 过半数](条文补录101.lean#L41) · [14](克拉玛依市人民代表大会议事规则.lean#L37) · [第 15 条 · 过半数](条文补录101.lean#L66) · [16](克拉玛依市人民代表大会议事规则.lean#L60) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 20 条 · 决定审批主体](条文补录2201.lean#L12) · [第 21 条 · 及时办理](条文补录1201.lean#L13) · [第 22 条 · 办理程度核对](条文补录2501.lean#L13) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 25 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 31 条 · 分句条件义务](条文补录601.lean#L14) · [第 32 条 · 并列义务](条文补录401.lean#L15) · [第 33 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 34 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 35 条 · 条件许可行为](条文补录901.lean#L12) · [第 36 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [37](克拉玛依市人民代表大会议事规则.lean#L75) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 39 条 · 制定文件](条文补录1601.lean#L12) · [第 40 条 · 主体许可行为](条文补录901.lean#L25) · [第 41 条 · 如实提供](条文补录1201.lean#L26) · [第 42 条 · 分句条件义务](条文补录601.lean#L27) · [第 43 条 · 决定审批主体](条文补录2201.lean#L25) · [第 44 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 46 条 · 阶段义务](条文补录501.lean#L15) · [第 47 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 48 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 50 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 51 条 · 条件义务](条文补录401.lean#L28) · [第 52 条 · 可选行为记录](条文补录9901.lean#L50) · [第 53 条 · 联名路径比例下限](条文补录11001.lean#L13) · [第 54 条 · 条件义务](条文补录401.lean#L41) · [第 55 条 · 义务](行为规范001.lean#L12) · [第 56 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 57 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 59 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 61 条 · 过半数](条文补录101.lean#L85) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [克拉玛依市养犬管理条例](原文/克拉玛依市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](克拉玛依市养犬管理条例.lean#L11) · [3](克拉玛依市养犬管理条例.lean#L25) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [5](克拉玛依市养犬管理条例.lean#L38) · [第 6 条 · 配合职责核对](条文补录2801.lean#L13) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 主体权利行使](条文补录901.lean#L38) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 选项和禁令分句分别核对](条文补录14803.lean#L12) · [12](克拉玛依市养犬管理条例.lean#L57) · [第 13 条 · 日数余量](条文补录001.lean#L14) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L19) · [第 17 条 · 义务](行为规范001.lean#L23) · [第 18 条 · 义务](行为规范001.lean#L27) · [第 19 条 · 禁止行为](条文补录001.lean#L29) · [第 20 条 · 数量上限](条文补录101.lean#L98) · [21](克拉玛依市养犬管理条例.lean#L76) · [第 22 条 · 加强工作](条文补录1701.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 25 条 · 主体许可行为](条文补录901.lean#L51) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L53) · [第 28 条 · 罚款区间](条文补录001.lean#L66) · [第 29 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 32 条 · 何时开始施行](条文补录14201.lean#L31) |
| [克拉玛依市制定地方性法规条例](原文/克拉玛依市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 7 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 9 条 · 义务](行为规范001.lean#L49) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 13 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L26) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 16 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 17 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 19 条 · 过半数](条文补录101.lean#L114) · [第 20 条 · 条件义务](条文补录401.lean#L67) · [第 21 条 · 分句条件义务](条文补录601.lean#L40) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 报告报送要求](条文补录2401.lean#L11) · [第 24 条 · 派员职责核对](条文补录2801.lean#L39) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 报告报送要求](条文补录2401.lean#L24) · [28](克拉玛依市制定地方性法规条例.lean#L13) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 30 条 · 并列行为核对](条文补录2301.lean#L12) · [第 31 条 · 过半数](条文补录101.lean#L127) · [第 32 条 · 可选决策程序](条文补录3101.lean#L82) · [第 33 条 · 可选办理方式](条文补录3101.lean#L96) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 过半数](条文补录101.lean#L143) · [第 37 条 · 条件义务](条文补录401.lean#L80) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 40 条 · 直接负责事项](条文补录801.lean#L11) · [第 41 条 · 组织实施主体](条文补录2201.lean#L38) · [第 42 条 · 公示公开要求](条文补录2401.lean#L37) · [第 43 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 44 条 · 条件义务](条文补录401.lean#L93) · [第 45 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 46 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 47 条 · 日数余量](条文补录001.lean#L102) · [第 48 条 · 及时办理](条文补录1201.lean#L52) · [第 49 条 · 登记备案要求](条文补录2401.lean#L50) · [第 50 条 · 义务](行为规范001.lean#L53) · [第 51 条 · 条件义务](条文补录401.lean#L106) · [第 52 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 53 条 · 何时开始施行](条文补录14201.lean#L45) |
| [克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例](原文/克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 5 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 6 条 · 条件义务](条文补录401.lean#L119) · [第 7 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 8 条 · 条件许可行为](条文补录901.lean#L64) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 10 条 · 制定编制主体](条文补录2201.lean#L51) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 13 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 14 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 16 条 · 分句条件义务](条文补录601.lean#L53) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 18 条 · 周期办理](条文补录1201.lean#L65) · [第 19 条 · 邀请职责核对](条文补录2801.lean#L65) · [20](克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 22 条 · 何时开始施行](条文补录14201.lean#L62) |
| [克拉玛依市城乡规划条例](原文/克拉玛依市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [5](克拉玛依市城乡规划条例.lean#L11) · [第 6 条 · 组织实施主体](条文补录2201.lean#L64) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 会同办理](条文补录1201.lean#L78) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 10 条 · 规划方案核对](条文补录1401.lean#L52) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 13 条 · 规划方案核对](条文补录1401.lean#L65) · [第 14 条 · 规划方案核对](条文补录1401.lean#L78) · [第 15 条 · 义务](行为规范001.lean#L60) · [第 16 条 · 并列义务](条文补录401.lean#L132) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 20 条 · 日数余量](条文补录001.lean#L116) · [第 21 条 · 期限余量](数值规则.lean#L26) · [22](克拉玛依市城乡规划条例.lean#L25) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 分句条件义务](条文补录601.lean#L79) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 28 条 · 工作日数余量](条文补录001.lean#L129) · [第 29 条 · 并列义务](条文补录401.lean#L145) · [第 30 条 · 并列两项任务](条文补录1101.lean#L39) · [第 31 条 · 义务](行为规范001.lean#L64) · [第 32 条 · 义务](行为规范001.lean#L68) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 34 条 · 条件义务](条文补录401.lean#L158) · [35](克拉玛依市城乡规划条例.lean#L39) · [第 36 条 · 限期指令核对](条文补录2601.lean#L12) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 何时开始施行](条文补录14201.lean#L76) |
| [克拉玛依市城区路面防滑规定](原文/克拉玛依市城区路面防滑规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c) | 7 | [第 1 条 · 地域和事项](条文补录301.lean#L93) · [第 2 条 · 加强工作](条文补录1701.lean#L25) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 4 条 · 依规办理核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L82) · [第 6 条 · 罚款区间](数值规则.lean#L41) · [7](克拉玛依市城区路面防滑规定.lean#L11) |
| [克拉玛依市城市公园广场管理条例](原文/克拉玛依市城市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L12) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L111) · [9](克拉玛依市城市公园广场管理条例.lean#L11) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 并列时效核对](条文补录2301.lean#L26) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录18001.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 条件许可行为](条文补录901.lean#L77) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 义务](行为规范001.lean#L89) · [第 19 条 · 法律法规转致](条文补录1001.lean#L65) · [第 20 条 · 何时开始施行](条文补录001.lean#L155) |
| [克拉玛依市文明行为促进条例](原文/克拉玛依市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L169) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 8 条 · 首项核对办理要求](条文补录18002.lean#L12) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 11 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 12 条 · 首项核对办理要求](条文补录18002.lean#L33) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 15 条 · 分项义务](条文补录301.lean#L186) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 17 条 · 分项义务](条文补录301.lean#L208) · [第 18 条 · 首项核对政策支持](条文补录18002.lean#L54) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 20 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 21 条 · 鼓励事项](条文补录1501.lean#L26) · [第 22 条 · 首项核对列明范围](条文补录18002.lean#L75) · [第 23 条 · 并列行为核对](条文补录2301.lean#L54) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L104) · [27](克拉玛依市文明行为促进条例.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L288) |
| [克拉玛依市石油工业遗产保护条例](原文/克拉玛依市石油工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](克拉玛依市石油工业遗产保护条例.lean#L11) · [7](克拉玛依市石油工业遗产保护条例.lean#L26) · [第 8 条 · 主体许可行为](条文补录901.lean#L116) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 10 条 · 会同办理](条文补录1201.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L164) · [第 12 条 · 报告报送要求](条文补录2401.lean#L63) · [13](克拉玛依市石油工业遗产保护条例.lean#L41) · [第 14 条 · 列举条件择一核对](条文补录4201.lean#L11) · [15](克拉玛依市石油工业遗产保护条例.lean#L57) · [第 16 条 · 义务](行为规范001.lean#L168) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 会同办理](条文补录1201.lean#L169) · [第 19 条 · 义务](行为规范001.lean#L172) · [第 20 条 · 并列三项任务](条文补录1101.lean#L143) · [第 21 条 · 义务](行为规范001.lean#L176) · [第 22 条 · 行动时效性核对](条文补录2501.lean#L65) · [23](克拉玛依市石油工业遗产保护条例.lean#L75) · [第 24 条 · 分项禁止](条文补录301.lean#L228) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 28 条 · 同一记录可选事项核对](条文补录6701.lean#L91) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 30 条 · 并列两项任务](条文补录1101.lean#L156) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 32 条 · 任一情形](条文补录001.lean#L301) · [第 33 条 · 罚款区间](条文补录001.lean#L319) · [第 34 条 · 罚款区间](条文补录001.lean#L333) · [第 35 条 · 罚款区间](数值规则.lean#L97) · [第 36 条 · 何时开始施行](条文补录001.lean#L351) |
| [克拉玛依市农贸市场管理条例](原文/克拉玛依市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域及另有规定](条文补录301.lean#L34) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 并列五项任务](条文补录1101.lean#L13) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 8 条 · 分项义务](条文补录301.lean#L52) · [第 9 条 · 标准规范核对](条文补录1401.lean#L13) · [第 10 条 · 会同办理](条文补录1201.lean#L39) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 分项义务](条文补录301.lean#L72) · [第 13 条 · 义务](行为规范001.lean#L34) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L38) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 义务](行为规范001.lean#L42) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 20 条 · 法律法规转致](条文补录1001.lean#L39) · [第 21 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 何时开始施行](条文补录001.lean#L89) |
| [克拉玛依市城区蚊虫治理规定](原文/克拉玛依市城区蚊虫治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40) | 7 | [第 1 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 2 条 · 职责分工事项](条文补录801.lean#L41) · [第 3 条 · 及时办理](条文补录1201.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L75) · [第 5 条 · 阶段义务](条文补录501.lean#L67) · [第 6 条 · 规定要求核对](条文补录1401.lean#L91) · [第 7 条 · 何时开始施行](条文补录001.lean#L142) |
| [克拉玛依市城市绿化条例](原文/克拉玛依市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 主体许可行为](条文补录901.lean#L90) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 8 条 · 义务](行为规范001.lean#L96) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L197) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 及时办理](条文补录1201.lean#L117) · [第 14 条 · 工作日数余量](条文补录001.lean#L168) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 办理管理主体](条文补录2201.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L100) · [第 19 条 · 分项义务](条文补录301.lean#L131) · [第 20 条 · 禁止](行为规范001.lean#L104) · [第 21 条 · 并列三项任务](条文补录1101.lean#L52) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 23 条 · 任一情形](条文补录001.lean#L182) · [第 24 条 · 决定审批主体](条文补录2201.lean#L90) · [第 25 条 · 条件义务](条文补录401.lean#L223) · [第 26 条 · 禁止行为](条文补录001.lean#L201) · [第 27 条 · 义务](行为规范001.lean#L108) · [第 28 条 · 义务](行为规范001.lean#L112) · [第 29 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 30 条 · 罚款区间](数值规则.lean#L58) · [第 31 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 32 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 33 条 · 何时开始施行](条文补录001.lean#L223) |
| [克拉玛依市城市道路交通秩序管理条例](原文/克拉玛依市城市道路交通秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L152) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 层级履行核对](条文补录4701.lean#L28) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 组织活动](条文补录1701.lean#L38) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 加强工作](条文补录1701.lean#L51) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 分句条件义务](条文补录601.lean#L92) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 15 条 · 相邻行为分别核对禁止与可选行为](条文补录17701.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L119) · [第 17 条 · 提前量](条文补录101.lean#L158) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 24 条 · 罚款区间](数值规则.lean#L71) · [第 25 条 · 同版引条前件](条文补录10201.lean#L12) · [第 26 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 何时开始施行](条文补录001.lean#L236) |
| [克拉玛依市大气污染防治条例](原文/克拉玛依市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 主体许可行为](条文补录901.lean#L103) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L126) · [第 10 条 · 标准规范核对](条文补录1401.lean#L104) · [第 11 条 · 义务](行为规范001.lean#L130) · [第 12 条 · 数量下限](条文补录101.lean#L170) · [第 13 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 14 条 · 层级履行核对](条文补录4701.lean#L43) · [第 15 条 · 义务](行为规范001.lean#L134) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 20 条 · 及时办理](条文补录1201.lean#L143) · [第 21 条 · 义务](行为规范001.lean#L138) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 26 条 · 两项措施逐项核对](条文补录14802.lean#L31) · [第 27 条 · 罚款区间](条文补录001.lean#L249) · [第 28 条 · 责令事项核对](条文补录2601.lean#L26) · [第 29 条 · 罚款区间](数值规则.lean#L84) · [第 30 条 · 罚款区间](条文补录001.lean#L262) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 33 条 · 何时开始施行](条文补录001.lean#L275) |
| [克拉玛依市智慧城市促进条例](原文/克拉玛依市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 并列四项任务](条文补录1101.lean#L65) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L145) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 10 条 · 义务](行为规范001.lean#L149) · [第 11 条 · 并列两项任务](条文补录1101.lean#L78) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 13 条 · 鼓励事项](条文补录1501.lean#L40) · [第 14 条 · 并列两项任务](条文补录1101.lean#L91) · [第 15 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 推动职责核对](条文补录2801.lean#L104) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 21 条 · 层级履行核对](条文补录4701.lean#L58) · [第 22 条 · 义务](行为规范001.lean#L153) · [第 23 条 · 推动职责核对](条文补录2801.lean#L117) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 25 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 26 条 · 层级履行核对](条文补录4701.lean#L73) · [第 27 条 · 并列两项任务](条文补录1101.lean#L104) · [第 28 条 · 并列两项任务](条文补录1101.lean#L117) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 31 条 · 办理程度核对](条文补录2501.lean#L52) · [第 32 条 · 义务](行为规范001.lean#L157) · [第 33 条 · 并列三项任务](条文补录1101.lean#L130) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [35](施行日期.lean#L1) |
| [克拉玛依市社会信用条例](原文/克拉玛依市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 加强工作](条文补录1701.lean#L77) · [第 7 条 · 并列四项任务](条文补录1101.lean#L169) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 9 条 · 征求职责核对](条文补录2801.lean#L130) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 并列三项任务](条文补录1101.lean#L182) · [第 17 条 · 按项核对可选方式](条文补录9301.lean#L97) · [第 18 条 · 可选行为记录](条文补录9901.lean#L69) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 20 条 · 分句条件义务](条文补录601.lean#L118) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 22 条 · 清单许可适用](条文补录2001.lean#L27) · [第 23 条 · 征求职责核对](条文补录2801.lean#L143) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 30 条 · 分句条件禁止](条文补录601.lean#L131) · [第 31 条 · 禁止行为](条文补录001.lean#L364) · [第 32 条 · 禁止行为](条文补录001.lean#L387) · [第 33 条 · 数量上限](条文补录101.lean#L184) · [第 34 条 · 工作日数余量](条文补录001.lean#L406) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 36 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 罚款区间](数值规则.lean#L110) · [第 39 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 40 条 · 何时开始施行](条文补录001.lean#L427) |
| [克拉玛依市大风灾害防御条例](原文/克拉玛依市大风灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701678d2f1fc51ca4) | 待核 | [原文第 44 行](原文/克拉玛依市大风灾害防御条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L8) |
