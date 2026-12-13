# 泸州市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 661 / 661 个可计条号，其中 647 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [泸州市中心城区山体保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第八条　山体保护实行行政首长负责制和生态环境损害问责制。
> 市、区人民政府是山体保护工作的责任主体，其主要负责人是辖区内山体保护工作的责任人。

[第 8 条 · 市、区人民政府及主要负责人 · 查看 Lean 形式化](泸州市中心城区山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区人民政府及主要负责人。市、区政府承担山体保护工作主体责任，主要负责人承担辖区保护工作责任。 -/
inductive MountainActor where
  | cityGovernment | districtGovernment | cityPrincipal | districtPrincipal | other
  deriving DecidableEq

def mountainProtectionResponsible : MountainActor → Bool
  | .other => false
  | _ => true

def principalOf : MountainActor → MountainActor
  | .cityGovernment => .cityPrincipal
  | .districtGovernment => .districtPrincipal
  | _ => .other

theorem mountainResponsibilityIncludesPrincipal (actor : MountainActor)
    (h : actor = .cityGovernment ∨ actor = .districtGovernment) :
    mountainProtectionResponsible (principalOf actor) = true := by
  rcases h with rfl | rfl <;> rfl

example : mountainProtectionResponsible (principalOf .districtGovernment) = true := rfl
example : mountainProtectionResponsible .other = false := rfl
```

</details>

> 第九条　市人民政府自然资源和规划行政主管部门是中心城区山体保护的主管部门，负责对中心城区山体保护工作进行综合监督管理；对擅自改变山体土地用途性质或者超出批准范围占用山体的行为进行查处；履行本条例规定的其他职责。

[第 9 条 · 市自然资源和规划行政主管部门的查处事项 · 查看 Lean 形式化](泸州市中心城区山体保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市自然资源和规划行政主管部门的查处事项。擅自改变山体土地用途性质或者超出批准范围占用山体，任一情形均属于明列的查处事项。 -/
def mountainInvestigationDuty (unauthorizedLandUseChange excessOccupation : Bool) : Bool :=
  unauthorizedLandUseChange || excessOccupation

theorem excessOccupationTriggersInvestigation (changed : Bool) :
    mountainInvestigationDuty changed true = true := by
  cases changed <;> rfl

example : mountainInvestigationDuty true false = true := rfl
example : mountainInvestigationDuty false false = false := rfl
```

</details>

> 第二十四条　山体一级保护区范围内除可以规划建设消防、供水、电力、通信、气象、地震监测等公共基础设施，以及为保护山体所需的公共基础设施外，禁止其他建设行为。
> 山体二级保护区范围内除前款规定的设施外，可以规划建设对社会开放的游园及配套服务设施和农村村民必要的生产、生活设施，禁止其他建设行为。

[第 24 条 · 山体一级、二级保护区可规划建设的设施类别 · 查看 Lean 形式化](泸州市中心城区山体保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 山体一级、二级保护区可规划建设的设施类别。两级均可规划公共基础设施，二级另可规划开放游园及配套服务设施、村民必要生产生活设施。 -/
inductive MountainFacility where
  | listedPublicInfrastructure | protectionInfrastructure
  | openParkAndServices | essentialRuralFacilities | other
  deriving DecidableEq

def mountainConstructionCategoryAllowed (secondaryZone : Bool) : MountainFacility → Bool
  | .listedPublicInfrastructure | .protectionInfrastructure => true
  | .openParkAndServices | .essentialRuralFacilities => secondaryZone
  | .other => false

theorem primaryPermissionImpliesSecondary (facility : MountainFacility)
    (h : mountainConstructionCategoryAllowed false facility = true) :
    mountainConstructionCategoryAllowed true facility = true := by
  cases facility <;> simp_all [mountainConstructionCategoryAllowed]

example : mountainConstructionCategoryAllowed true .openParkAndServices = true := rfl
example : mountainConstructionCategoryAllowed false .openParkAndServices = false := rfl
```

</details>

> 第二十五条　山体保护范围内按照本条例第二十四条规定可以建设的建（构）筑物，在建筑风格、建筑色彩、建筑高度、建筑密度、容积率等方面应当符合相关规划要求。

[第 25 条 · 山体保护范围内可建设建构筑物的规划要求 · 查看 Lean 形式化](泸州市中心城区山体保护条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 山体保护范围内可建设建构筑物的规划要求。风格、色彩、高度、密度、容积率及其他适用方面均须符合规划。 -/
def mountainPlanningCompliance (style color height density floorAreaRatio other : Bool) : Bool :=
  style && color && height && density && floorAreaRatio && other

theorem heightFailurePrecludesMountainPlanningCompliance
    (style color density floorAreaRatio other : Bool) :
    mountainPlanningCompliance style color false density floorAreaRatio other = false := by
  simp [mountainPlanningCompliance]

example : mountainPlanningCompliance true true true true true true = true := rfl
example : mountainPlanningCompliance true true false true true true = false := rfl
```

</details>

### [泸州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d)

按索引 2025-04-04 公布版本，2025-04-04 施行。

> 第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](泸州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [泸州市加强基层社会治理网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64)

索引公布日 2024-08-19，施行日 2024-10-01。

> 第三条　基层社会治理网格化服务管理工作，坚持以人民为中心，遵循党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](泸州市加强基层社会治理网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。将以人民为中心和七项工作原则纳入同一核验 -/
structure GridPrinciples where
  peopleCentered : Bool
  partyLeadership : Bool
  governmentResponsibility : Bool
  democraticConsultation : Bool
  socialCoordination : Bool
  publicParticipation : Bool
  ruleOfLaw : Bool
  technologySupport : Bool
def gridPrinciplesMet (p : GridPrinciples) : Bool :=
  p.peopleCentered && p.partyLeadership && p.governmentResponsibility &&
  p.democraticConsultation && p.socialCoordination && p.publicParticipation &&
  p.ruleOfLaw && p.technologySupport
theorem public_participation_required (p : GridPrinciples) (h : p.publicParticipation = false) :
    gridPrinciplesMet p = false := by simp [gridPrinciplesMet, h]
example : gridPrinciplesMet ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : gridPrinciplesMet ⟨true, true, true, true, true, false, true, true⟩ = false := rfl
```

</details>

> 第五条　市、县（区）、乡镇（街道）、村（社区）负责网格化服务管理工作的机构（以下简称网格化工作机构），在同级党组织领导下，具体组织实施本辖区基层社会治理网格化服务管理相关工作。

[第 5 条 · 属地组织实施 · 查看 Lean 形式化](泸州市加强基层社会治理网格化服务管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地组织实施。各级网格化工作机构在同级党组织领导下组织实施本辖区工作 -/
inductive GridLevel where
  | city | countyOrDistrict | townshipOrSubdistrict | villageOrCommunity
  deriving DecidableEq
def gridOrganizesImplementation (agency leader : GridLevel) (inJurisdiction : Bool) : Prop :=
  agency = leader ∧ inJurisdiction = true
theorem local_implementation_requires_peer_leadership (agency leader : GridLevel) (localWork : Bool)
    (h : gridOrganizesImplementation agency leader localWork) : agency = leader := h.1
example : gridOrganizesImplementation .city .city true := ⟨rfl, rfl⟩
example : ¬ gridOrganizesImplementation .city .countyOrDistrict true := by
  unfold gridOrganizesImplementation
  decide
```

</details>

> 第六条　公安、民政、司法行政、人力资源社会保障、自然资源和规划、生态环境、农业农村、卫生健康、应急管理、城市管理、市场监管、信访、医疗保障、政务服务等有关部门（以下统称网格化联动部门），按照各自职责做好基层社会治理网格化服务管理工作。

[第 6 条 · 联动部门职责 · 查看 Lean 形式化](泸州市加强基层社会治理网格化服务管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联动部门职责。将条文所列部门确定为联动部门；对于等字涵盖的其他部门，以另经确定为有关部门为条件，并按各自职责划定任务 -/
inductive LinkedDepartment where
  | publicSecurity | civilAffairs | judicialAdministration | humanResourcesAndSocialSecurity
  | naturalResourcesAndPlanning | ecologicalEnvironment | agricultureAndRuralAffairs
  | health | emergencyManagement | cityManagement | marketRegulation
  | petitions | medicalInsurance | governmentServices
  | other (recognizedAsRelevant : Bool)
def gridDepartmentResponsible (department : LinkedDepartment) (withinRemit : Bool) : Bool :=
  let linked := match department with
    | .other relevant => relevant
    | _ => true
  linked && withinRemit
theorem civil_affairs_follows_its_remit (withinRemit : Bool) :
    gridDepartmentResponsible .civilAffairs withinRemit = withinRemit := rfl
example : gridDepartmentResponsible .governmentServices true = true := rfl
example : gridDepartmentResponsible (.other false) true = false := rfl
```

</details>

> 第十四条　网格化服务管理工作包括下列事项：
> （一）宣传党和国家方针政策、法律法规、文明创建及安全防范等知识；
> （二）协助职能部门依法采集、登记、核实网格内的标准地址、实有人口、房屋、单位等基础数据和动态信息；
> （三）收集掌握社情民意，实时上报网格内动态情况，反映群众诉求；
> （四）排查上报网格内社会治安、食品安全和生态环境保护等公共安全隐患，协助开展公共卫生等突发事件预防和处置、一般治安事件处置工作；
> （五）排查网格内民间纠纷和其他影响社会稳定的矛盾问题，协助有关调解组织和部门开展调解处理；
> （六）协助职能部门走访服务特殊人群和困难群体；
> （七）需要通过网格开展的其他工作事项。

[第 14 条 · 第五项纠纷调解协助 · 查看 Lean 形式化](泸州市加强基层社会治理网格化服务管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项纠纷调解协助。网格排查民间纠纷和其他影响社会稳定的矛盾问题，并协助有关调解组织和部门处理 -/
inductive MediationRecipient where
  | relevantMediationOrganization | relevantDepartment | unrelatedOrganization
def gridAssistsMediation (civilDispute otherStabilityConflict : Bool) : MediationRecipient → Bool
  | .relevantMediationOrganization | .relevantDepartment => civilDispute || otherStabilityConflict
  | .unrelatedOrganization => false
theorem civil_disputes_include_mediation_assistance :
    gridAssistsMediation true false .relevantMediationOrganization = true := rfl
example : gridAssistsMediation false true .relevantDepartment = true := rfl
example : gridAssistsMediation true false .unrelatedOrganization = false := rfl
```

</details>

> 第二十五条　网格化工作机构和网格化联动部门工作人员以及网格员在网格化服务管理中不履职或者不正确履职的，依法承担相应的法律责任。

[第 25 条 · 履职责任 · 查看 Lean 形式化](泸州市加强基层社会治理网格化服务管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职责任。机构和联动部门工作人员及网格员在服务管理中未履职或履职不正确时，依法承担相应责任 -/
inductive GridPerformance where
  | correct | omitted | incorrect
def gridResponsibilityApplies (coveredStaff inGridWork : Bool) : GridPerformance → Bool
  | .correct => false
  | .omitted | .incorrect => coveredStaff && inGridWork
theorem incorrect_performance_triggers_responsibility :
    gridResponsibilityApplies true true .incorrect = true := rfl
example : gridResponsibilityApplies true true .omitted = true := rfl
example : gridResponsibilityApplies true false .incorrect = false := rfl
```

</details>

### [泸州市历史风貌建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8)

索引公布日 2021-10-09，施行日 2021-11-01。

> 第七条　市人民政府应当设立历史风貌建筑保护专家委员会（以下简称"专家委员会"），负责历史风貌建筑保护的有关评审工作，对建设和管理中的重大事项实施论证，为保护委员会以及相关部门的决策提供咨询意见。
> 专家委员会由规划、建筑、园林、文物、历史、社会、经济和法律等方面的专家组成。

[第 7 条 · 专家委员会法定职责 · 查看 Lean 形式化](泸州市历史风貌建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会法定职责。专家委员会负责评审、重大事项论证和提供决策咨询。 -/
def expertFunctionsCovered (reviews deliberation advice : Bool) : Bool :=
  reviews && deliberation && advice

theorem expert_functions_require_deliberation (r a : Bool) : expertFunctionsCovered r false a = false := by
  simp [expertFunctionsCovered, *]

example : expertFunctionsCovered true true true = true := by decide
example : expertFunctionsCovered true false true = false := by decide
```

</details>

> 第十三条　具有较高的历史文化价值、突出的建筑艺术特征或者一定的科学文化价值，且不属于文物建筑的建（构）筑物，但符合下列条件之一的，可以认定为历史建筑：
> （一）能够反映泸州历史文化和民俗传统，具有特定时代特征和山水环境地域特色；
> （二）与重要政治、经济、文化、军事等历史事件或者历史名人相关联；
> （三）建筑形体、空间、色彩、细部和装饰等代表一定时期建筑设计风格和艺术特色；
> （四）建筑材料、建筑结构、施工工艺代表了一定历史时期建造科学和技术；
> （五）具有其他重大历史文化意义的码头、渡口、桥梁、作坊、商铺、厂房、仓库和宗教场所等；
> （六）在一定地域内具有标志性或者象征性，具有群体心理认同感；
> （七）具有其他价值和特征的。
> 符合前款规定，已经严重破损或者灭失但是具有重要历史文化价值的建（构）筑物，按照历史原貌修复重建的，也可以确定为历史建筑。

[第 13 条 · 第一款价值和身份门槛及列举条件 · 查看 Lean 形式化](泸州市历史风貌建筑保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款价值和身份门槛及列举条件。达到价值门槛、非文物建筑且符合至少一项列举条件时具备第一款认定条件。 -/
def historicBuildingEligible (qualifyingValue relicBuilding meetsListedCondition : Bool) : Bool :=
  qualifyingValue && !relicBuilding && meetsListedCondition

theorem relic_building_excluded (v c : Bool) : historicBuildingEligible v true c = false := by
  simp [historicBuildingEligible, *]

example : historicBuildingEligible true false true = true := by decide
example : historicBuildingEligible true true true = false := by decide
```

</details>

> 第十四条　不属于文物建筑，也未公布为历史建筑的建（构）筑物，但符合下列条件之一的，可以认定为传统风貌建筑：
> （一）对传统格局和历史风貌的形成具有价值和意义；
> （二）具有一定建成年代，能够反映历史风貌和地方特色。

[第 14 条 · 传统风貌建筑认定条件 · 查看 Lean 形式化](泸州市历史风貌建筑保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌建筑认定条件。非文物建筑、未公布为历史建筑且满足两类价值条件之一。 -/
def traditionalBuildingEligible (relic publishedHistoric patternValue ageAndLocalCharacter : Bool) : Bool :=
  !relic && !publishedHistoric && (patternValue || ageAndLocalCharacter)

theorem published_historic_building_excluded (r p a : Bool) : traditionalBuildingEligible r true p a = false := by
  simp [traditionalBuildingEligible, *]

example : traditionalBuildingEligible false false false true = true := by decide
example : traditionalBuildingEligible false true true true = false := by decide
```

</details>

> 第十五条　未被确定为历史文化街区，但符合下列条件的区域，可以认定为传统风貌建筑区：
> （一）彰显传统风貌特征的建筑集中成片，或者传统街巷保存较为完整；
> （二）空间格局、景观形态、建筑样式等能够较完整地体现地方某一历史时期地域文化特点。

[第 15 条 · 传统风貌建筑区认定条件 · 查看 Lean 形式化](泸州市历史风貌建筑保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌建筑区认定条件。非已确定历史文化街区并具备建筑或街巷条件，以及历史时期地域文化体现条件。 -/
def traditionalDistrictEligible (historicDistrict clusteredBuildings preservedStreets reflectsLocalPeriod : Bool) : Bool :=
  !historicDistrict && (clusteredBuildings || preservedStreets) && reflectsLocalPeriod

theorem preserved_streets_can_satisfy_first_condition : traditionalDistrictEligible false false true true = true := by
  simp [traditionalDistrictEligible, *]

example : traditionalDistrictEligible false true false true = true := by decide
example : traditionalDistrictEligible false false true false = false := by decide
```

</details>

> 第十六条　历史建筑和传统风貌建筑的认定，由市、县人民政府住房城乡建设主管部门在征求建（构）筑物所有权人、利害关系人以及社会公众意见后，会同同级城乡规划、文物等有关部门进行初审，经专家委员会评审后，报市、县人民政府确定。
> 对于具有重大历史文化价值，但所有权人对被认定为历史建筑、传统风貌建筑有异议的，市、县（区）人民政府可以在实施腾迁或者收购以后，按照前款规定的程序确定。

[第 16 条 · 第一款初审和报请确定程序 · 查看 Lean 形式化](泸州市历史风貌建筑保护条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款初审和报请确定程序。征求各方意见后会同有关部门初审，经专家评审后报政府确定。 -/
def maySubmitForDesignation (consultedAllGroups jointPreliminaryReview expertReview : Bool) : Bool :=
  consultedAllGroups && jointPreliminaryReview && expertReview

theorem designation_submission_requires_expert_review (c j : Bool) : maySubmitForDesignation c j false = false := by
  simp [maySubmitForDesignation, *]

example : maySubmitForDesignation true true true = true := by decide
example : maySubmitForDesignation true true false = false := by decide
```

</details>

> 第四十九条　市、县（区）人民政府应当根据保护图则、保护规划和合理利用的需要，完善历史风貌建筑和历史风貌建筑区周边道路、供水、排水、供电、环卫、消防和安防等设施。
> 前款规定的设施，因保护需要无法按照现行技术标准和规范建设管理的，相关部门应当制定适应保护需要的建设管理要求和保障方案。

[第 49 条 · 第二款建设管理要求和保障方案 · 查看 Lean 形式化](泸州市历史风貌建筑保护条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款建设管理要求和保障方案。因保护需要无法按现行技术标准和规范建设管理时，相关部门须制定适应保护需要的要求和方案。 -/
def adaptedRequirementsAndPlanRequired (preservationNeeds cannotFollowStandardsBecauseOfPreservation : Bool) : Bool :=
  preservationNeeds && cannotFollowStandardsBecauseOfPreservation

theorem current_standards_possible_no_special_trigger : adaptedRequirementsAndPlanRequired true false = false := by
  simp [adaptedRequirementsAndPlanRequired, *]

example : adaptedRequirementsAndPlanRequired true true = true := by decide
example : adaptedRequirementsAndPlanRequired true false = false := by decide
```

</details>

> 第五十九条　本条例下列用语的含义：
> （一）泸州历史城区，是指《泸州历史文化名城保护规划》确定的，位于泸州市江阳区中心半岛，原老城墙范围以内,北至沱江岸线,南至白招牌路和三星街的泸州大曲窖池南侧外墙,西至枇杷沟,东至长江岸线的区域。
> （二）文物建筑，是指已公布为各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物中的建（构）筑物。

[第 59 条 · 第二项文物建筑定义 · 查看 Lean 形式化](泸州市历史风貌建筑保护条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项文物建筑定义。已公布为文物保护单位或尚未核定公布的不可移动文物中的建构筑物属于文物建筑。 -/
def isCulturalRelicBuilding (builtStructure publishedProtectedUnit unpublishedImmovableRelic : Bool) : Bool :=
  builtStructure && (publishedProtectedUnit || unpublishedImmovableRelic)

theorem unpublished_immovable_relic_structure_included : isCulturalRelicBuilding true false true = true := by
  simp [isCulturalRelicBuilding, *]

example : isCulturalRelicBuilding true true false = true := by decide
example : isCulturalRelicBuilding true false false = false := by decide
```

</details>

### [泸州市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf)

索引公布日 2025-10-13，施行日 2026-01-01。

> 第六条　市场监督管理部门主管农贸市场的监督管理工作，牵头农贸市场管理综合协调，负责对农贸市场食品安全、交易秩序等进行监督管理。
> 商务部门负责编制农贸市场专项规划和建设规范，指导农贸市场规范化建设和改造提升工作。
> 公安机关负责农贸市场及其周边治安管理、道路交通安全监督管理工作。
> 农业农村部门负责农贸市场动物防疫条件的监督检查，农贸市场动物防疫工作的监督指导。
> 卫生健康部门负责农贸市场传染病预防控制、病媒生物防治、从业人员健康管理及健康教育的指导监督工作。
> 城市管理行政执法部门负责农贸市场及其周边市容和环境卫生监督管理工作。
> 住房城乡建设部门负责农贸市场房屋工程质量和安全的监督管理工作。
> 消防救援部门负责检查市场开办者、经营者落实消防安全责任情况，督促隐患整改，查处违法行为。
> 发展和改革、财政、自然资源和规划、生态环境、应急管理等有关部门按照各自职责，做好农贸市场建设和管理相关工作。

[第 6 条 · 商务部门职责 · 查看 Lean 形式化](泸州市城区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商务部门职责。商务部门编制专项规划和建设规范。 -/
def commerceDraftingCovered (specialPlan constructionStandards : Bool) : Bool :=
  specialPlan && constructionStandards

theorem commerce_without_standards_incomplete (p : Bool) : commerceDraftingCovered p false = false := by
  simp [commerceDraftingCovered, *]

example : commerceDraftingCovered true true = true := by decide
example : commerceDraftingCovered true false = false := by decide
```

</details>

> 第十四条　市场开办者应当依法建立健全农贸市场食品安全、经营秩序、消防安全、环境卫生、传染病防控、突发事件应急处置等管理制度，配备相应的工作人员，规范市场经营管理活动。

[第 14 条 · 市场开办者日常经营管理 · 查看 Lean 形式化](泸州市城区农贸市场管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者日常经营管理。开办者建立经营秩序制度并配备相应工作人员。 -/
def marketOrderArrangements (orderRules correspondingStaff : Bool) : Bool :=
  orderRules && correspondingStaff

theorem market_order_requires_staff : marketOrderArrangements true false = false := by
  simp [marketOrderArrangements, *]

example : marketOrderArrangements true true = true := by decide
example : marketOrderArrangements true false = false := by decide
```

</details>

> 第十七条　市场开办者应当履行下列管理服务责任：
> （一）在市场显著位置公示市场基本信息、管理制度以及公示食用农产品检验检测结果、监督检查结果、风险分级结果、不合格食用农产品处理情况等信息，设置诚信经营等公益广告和必要的应急逃生疏散标识；
> （二）按照产品种类合理设置交易区，设置分区标识，实行生熟、干湿分区销售；
> （三）在市场显著位置设置符合国家规定的复检计量器具，督促经营者明码标价、使用符合国家规定的计量器具；
> （四）设置病媒生物防范、杀灭设施，确保市场病媒生物密度控制在国家规定的范围内；
> （五）保持市场环境卫生整洁，按照规定设置垃圾分类投放收集容器以及其他环境卫生设施，清理农贸市场内生活垃圾、建筑垃圾、积水等，对公共厕所进行保洁；
> （六）查验食用农产品的合格证明、购货凭证等，对无合格证明或者购货凭证的食用农产品进行抽样检验或者快速检测合格后方可入场销售，个人销售其自产自销的少量食用农产品除外；
> （七）对农贸市场道路、消防、安全、给排水、供电、市容环境卫生等基础配套设施进行维护维修，保证正常使用；
> （八）劝阻制止占用公共区域经营、违规停放车辆等行为，保持通道畅通；
> （九）安装符合技术标准的视频监控等安防设备并确保正常运行。配置符合消防技术标准和规范的消防设施、器材，设置消防安全标志标识；
> （十）制定安全生产应急预案，定期开展生产安全、消防安全、公共卫生安全等事故隐患排查治理，组织安全应急演练；
> （十一）法律、法规规定的其他责任。

[第 17 条 · 第二项交易区管理 · 查看 Lean 形式化](泸州市城区农贸市场管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项交易区管理。按产品种类合理设置交易区、设置分区标识并实行生熟和干湿分区销售。 -/
def marketZoningComplete (byProduct signs rawCooked wetDry : Bool) : Bool :=
  byProduct && signs && rawCooked && wetDry

theorem market_zoning_requires_signs (r w : Bool) : marketZoningComplete true false r w = false := by
  simp [marketZoningComplete, *]

example : marketZoningComplete true true true true = true := by decide
example : marketZoningComplete true false true true = false := by decide
```

</details>

### [泸州市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c)

索引公布日 2019-08-20，施行日 2019-08-20。

> 第三条　泸州市市容和环境卫生管理实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](泸州市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。统一领导、分级负责、属地管理、公众参与、社会监督共同纳入原则核验 -/
structure AppearancePrinciples where
  unifiedLeadership : Bool
  tieredResponsibility : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool
def appearancePrinciplesMet (p : AppearancePrinciples) : Bool :=
  p.unifiedLeadership && p.tieredResponsibility && p.territorialManagement &&
  p.publicParticipation && p.socialOversight
theorem social_oversight_required (p : AppearancePrinciples) (h : p.socialOversight = false) :
    appearancePrinciplesMet p = false := by simp [appearancePrinciplesMet, h]
example : appearancePrinciplesMet ⟨true, true, true, true, true⟩ = true := rfl
example : appearancePrinciplesMet ⟨true, true, true, true, false⟩ = false := rfl
```

</details>

> 第十条　任何单位和个人有享受良好市容和环境卫生秩序的权利，有维护市容和环境卫生秩序的义务，对损害市容和环境卫生的行为有权进行劝导、制止和举报。
> 市、县（区）人民政府市容环境卫生行政主管部门应当公布举报方式，及时受理举报，依法处理，将处理结果告知举报人，并为举报人保密。

[第 10 条 · 举报及处理义务 · 查看 Lean 形式化](泸州市市容和环境卫生管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报及处理义务。针对损害市容环境卫生的行为，单位和个人有权劝导、制止与举报；受理机关应公布举报方式，及时受理并依法处理，告知结果及保密 -/
inductive PublicResponse where
  | dissuade | stop | report
def publicResponseAllowed (harmsCityAppearanceOrSanitation : Bool) : PublicResponse → Prop
  | .dissuade | .stop | .report => harmsCityAppearanceOrSanitation = true
def reportHandledAsRequired (channelsPublic acceptedPromptly processedLawfully
    resultCommunicated confidential : Bool) : Bool :=
  channelsPublic && acceptedPromptly && processedLawfully && resultCommunicated && confidential
theorem report_handling_requires_confidentiality (p a l n : Bool) :
    reportHandledAsRequired p a l n false = false := by simp [reportHandledAsRequired]
example : publicResponseAllowed true .report := rfl
example : ¬ publicResponseAllowed false .report := by unfold publicResponseAllowed; decide
example : reportHandledAsRequired true true true true true = true := rfl
```

</details>

> 第十三条　临街建筑物设置的防盗窗、防护网等防护设施不得超过建筑物外立面，其他区域设置的防盗窗、防护网等防护设施应当符合市容标准。

[第 13 条 · 防护设施市容条件 · 查看 Lean 形式化](泸州市市容和环境卫生管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防护设施市容条件。临街建筑物的防护设施不得超过外立面，其他区域设施应符合市容标准 -/
def protectiveFixtureComplies (streetFacing protrudes meetsAppearanceStandard : Bool) : Bool :=
  if streetFacing then !protrudes else meetsAppearanceStandard
theorem street_facade_limit_applies (meetsAppearanceStandard : Bool) :
    protectiveFixtureComplies true true meetsAppearanceStandard = false := rfl
example : protectiveFixtureComplies true false true = true := rfl
example : protectiveFixtureComplies false false false = false := rfl
```

</details>

> 第十八条　需要占用城市道路、广场等公共场地设置停车场、停车位的，由市、县人民政府市容环境卫生行政主管部门会同公安机关交通管理部门共同规划，统一设置，报经市、县人民政府批准后实施；禁止其他单位和个人擅自占用城市道路、广场等公共场地设置停车场、停车位。
> 经批准占用城市道路、广场等公共场地设置的停车场、停车位的管理人，应当规范停车行为，保持道路畅通、设施完好和场地整洁；在临街建筑退让红线区域内设置停车场、停车位的，按照本款的规定执行。
> 禁止在城市道路、广场等公共场地擅自设置隔离桩、隔离栏、地锁等隔离设施，但是经依法批准的除外。
> 鼓励临街单位在非工作日向社会开放停车场所。

[第 18 条 · 第一款公共场地设置停车场位 · 查看 Lean 形式化](泸州市市容和环境卫生管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公共场地设置停车场位。公共场地设置停车场位由相关主管部门共同规划、统一设置，报市、县人民政府批准后实施 -/
def publicParkingMayBeImplemented (jointlyPlanned uniformlyInstalled governmentApproved : Bool) : Bool :=
  jointlyPlanned && uniformlyInstalled && governmentApproved
theorem parking_requires_government_approval (p u : Bool) :
    publicParkingMayBeImplemented p u false = false := by simp [publicParkingMayBeImplemented]
example : publicParkingMayBeImplemented true true true = true := rfl
example : publicParkingMayBeImplemented true true false = false := rfl
```

</details>

> 第三十一条　农贸市场和其他专业市场所有权人或者管理人应当按照专业市场要求，制定管理区域内的市容和环境卫生管理制度，督促经营者遵守管理规定，保持市场内以及周边环境整洁、卫生。
> 活禽、活畜宰杀点应当固定设置，配备完善的污物（水）处置和消毒设施，实施隔离屠宰，具体办法由市人民政府制定。

[第 31 条 · 第一款市场管理 · 查看 Lean 形式化](泸州市市容和环境卫生管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市场管理。市场所有权人或管理人应依专业市场要求制定制度、督促经营者遵守规定，并保持市场内外卫生 -/
def marketDutiesMet (rulesMeetMarketRequirements supervisesOperators cleanInside
    cleanSurroundings : Bool) : Bool :=
  rulesMeetMarketRequirements && supervisesOperators && cleanInside && cleanSurroundings
theorem market_sanitation_covers_surroundings (r s : Bool) :
    marketDutiesMet r s true false = false := by simp [marketDutiesMet]
example : marketDutiesMet true true true true = true := rfl
example : marketDutiesMet true false true true = false := rfl
```

</details>

### [泸州市文化旅游发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47)

索引公布日 2024-10-12，施行日 2025-01-01。

> 第十八条　鼓励和支持发展旅游新业态、新模式：
> （一）依托红军长征四渡赤水博物馆、况场朱德旧居陈列馆、泸顺起义陈列馆等爱国主义教育基地，分水油纸伞、雨坛彩龙等非遗保护传习基地，美术馆、展览馆、科技馆等文化旅游场所开展研学活动；
> （二）利用三线建设工业遗产、白酒产业园区等资源，打造集展示、体验、休闲、娱乐等功能于一体的工业旅游消费新场景；
> （三）利用城市夜间景观、夜间消费场景等优势要素，合理布局夜间文化和旅游消费集聚区，发展夜间文化旅游经济；
> （四）培育体育旅游产业，开展山地运动、森林穿越等项目，打造具有影响力的体旅融合品牌、赛事和基地；
> （五）开展自驾游主题展览、比赛、节庆等活动，推广精品自驾车线路；
> （六）其他旅游新业态。

[第 18 条 · 依托文化旅游场所开展研学 · 查看 Lean 形式化](泸州市文化旅游发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依托文化旅游场所开展研学。第一项鼓励支持依托爱国主义教育基地、非遗保护传习基地或美术馆等文化旅游场所开展研学。 -/
def studyTourSupport (studyActivity patrioticBase heritageBase culturalVenue : Bool) : Bool :=
  studyActivity && (patrioticBase || heritageBase || culturalVenue)

theorem heritageBaseSufficesForStudyTourSupport (patrioticBase culturalVenue : Bool) :
    studyTourSupport true patrioticBase true culturalVenue = true := by
  simp [studyTourSupport]

example : studyTourSupport true false true false = true := rfl
example : studyTourSupport false true true true = false := rfl
```

</details>

### [泸州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13)

索引公布日 2020-10-12，施行日 2020-11-01。

> 第八条　对在文明行为促进工作中作出突出贡献的单位和公民，给予表扬和奖励。

[第 8 条 · 文明行为促进工作的表扬和奖励 · 查看 Lean 形式化](泸州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作的表扬和奖励。对在文明行为促进工作中作出突出贡献的单位及公民给予表扬和奖励。 -/
inductive CivicContributor where
  | organization | citizen | other
  deriving DecidableEq

def civicContributionRecognition (actor : CivicContributor) (outstanding : Bool) : Bool × Bool :=
  match actor with
  | .organization | .citizen => (outstanding, outstanding)
  | .other => (false, false)

theorem outstandingCitizenReceivesPraiseAndReward :
    civicContributionRecognition .citizen true = (true, true) := rfl

example : civicContributionRecognition .organization true = (true, true) := rfl
example : civicContributionRecognition .citizen false = (false, false) := rfl
```

</details>

> 第三十条　鼓励和支持公民参加无偿献血、自愿捐献遗体、人体器官（组织）和造血干细胞等医疗捐献活动，依法保护捐献者的合法权益。

[第 30 条 · 捐献者权益及鼓励范围 · 查看 Lean 形式化](泸州市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献者权益及鼓励范围。鼓励公民的无偿献血、自愿捐献条列人体材料或遗体的活动，并保护合法权益 -/
def donorRightsAndEncouragement (citizen bloodDonation unpaid voluntary listedNonBloodDonation : Bool) : Bool :=
  citizen && ((bloodDonation && unpaid) || (voluntary && listedNonBloodDonation))

theorem donorRightsAndEncouragementBoundary :
    donorRightsAndEncouragement true true true true true = true ∧ donorRightsAndEncouragement false true true true true = false := by decide

example : donorRightsAndEncouragement true true true true true = true := by decide
example : donorRightsAndEncouragement false true true true true = false := by decide
```

</details>

### [泸州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb)

索引公布日 2023-10-08，施行日 2024-01-01。

> 第六条　一个物业服务区域设立一个业主大会，并选举产生业主委员会。但是，只有一个业主的，或者业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
> 不能依法选举产生业主委员会的物业服务区域，专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当组建该物业服务区域的物业管理委员会。
> 应当由业主共同决定的事项，未经业主共同决定的，业主委员会或者物业管理委员会及其成员不得越权作出决定。越权作出侵害业主合法权益的决定无效。

[第 6 条 · 第二款物业管理委员会组建 · 查看 Lean 形式化](泸州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款物业管理委员会组建。不能依法选出业主委员会时，两项占比均达到百分之十且向主管机关提交书面申请，触发组建义务。 -/
def propertyCommitteeRequired
    (cannotElect writtenApplicationToAuthority : Bool) (areaPercent ownerPercent : Nat) : Bool :=
  cannotElect && writtenApplicationToAuthority &&
    decide (10 ≤ areaPercent) && decide (10 ≤ ownerPercent)

theorem property_committee_at_threshold :
    propertyCommitteeRequired true true 10 10 = true := by decide

example : propertyCommitteeRequired true true 20 10 = true := by decide
example : propertyCommitteeRequired true true 9 20 = false := by decide
example : propertyCommitteeRequired true false 20 20 = false := by decide
```

</details>

### [泸州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。

[第 3 条 · 生活垃圾的定义 · 查看 Lean 形式化](泸州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾的定义。须为固体废物，且来自日常生活、日常生活服务，或者由法律、行政法规规定视为生活垃圾 -/
def isHouseholdWaste (solid fromDailyLife fromDailyService deemedByLaw : Bool) : Bool :=
  solid && (fromDailyLife || fromDailyService || deemedByLaw)
theorem service_solid_waste_is_household_waste :
    isHouseholdWaste true false true false = true := rfl
example : isHouseholdWaste true false false true = true := rfl
example : isHouseholdWaste false true true true = false := rfl
```

</details>

> 第四条　生活垃圾分类管理工作坚持党委领导、政府推动、全民参与、绿色低碳、城乡统筹、因地制宜、循序渐进的原则。

[第 4 条 · 分类管理原则 · 查看 Lean 形式化](泸州市生活垃圾分类管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类管理原则。分类管理并列采用党委领导、政府推动、全民参与、绿色低碳、城乡统筹、因地制宜和循序渐进原则 -/
structure WastePrinciples where
  partyLeadership : Bool
  governmentPromotion : Bool
  publicParticipation : Bool
  greenLowCarbon : Bool
  urbanRuralCoordination : Bool
  localAdaptation : Bool
  gradualImplementation : Bool
def wastePrinciplesMet (p : WastePrinciples) : Bool :=
  p.partyLeadership && p.governmentPromotion && p.publicParticipation &&
  p.greenLowCarbon && p.urbanRuralCoordination && p.localAdaptation && p.gradualImplementation
theorem urban_rural_coordination_required (p : WastePrinciples) (h : p.urbanRuralCoordination = false) :
    wastePrinciplesMet p = false := by simp [wastePrinciplesMet, h]
example : wastePrinciplesMet ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : wastePrinciplesMet ⟨true, true, true, true, false, true, true⟩ = false := rfl
```

</details>

> 第十条　生活垃圾分为可回收物、有害垃圾、厨余垃圾、其他垃圾，具体按照下列要求分类：
> （一）可回收物，是指适宜回收和资源化利用的垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等；
> （二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害且应当进行专门处理的垃圾，包括废弃的电池、灯管、家用化学品等；
> （三）厨余垃圾，是指容易腐烂的食物残渣、瓜果皮核等含有有机质的垃圾，包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等；
> （四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾以外的其他生活垃圾，包括受污染的纸巾、烟蒂、灰土等。

[第 10 条 · 生活垃圾分类 · 查看 Lean 形式化](泸州市生活垃圾分类管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类。按四类的定义条件核验，其他垃圾为前三类以外的生活垃圾 -/
inductive WasteClass where
  | recyclable | hazardous | kitchen | residual
def meetsWasteClass (household fitForRecycling hazardous requiresSpecialHandling
    perishableOrganic : Bool) : WasteClass → Bool
  | .recyclable => household && fitForRecycling
  | .hazardous => household && hazardous && requiresSpecialHandling
  | .kitchen => household && perishableOrganic
  | .residual =>
      household && !(fitForRecycling || (hazardous && requiresSpecialHandling) || perishableOrganic)
theorem hazardous_waste_excluded_from_residual (r k : Bool) :
    meetsWasteClass true r true true k .residual = false := by simp [meetsWasteClass]
example : meetsWasteClass true false false false false .residual = true := rfl
example : meetsWasteClass true true false false false .residual = false := rfl
```

</details>

> 第十三条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
> （一）国家机关、企业事业单位、群团组织以及其他社会组织委托物业服务人负责办公和生产经营场所环境卫生管理的，受委托的物业服务人为管理责任人；自行负责办公和生产经营场所环境卫生管理的，自行管理的单位为管理责任人。
> （二）住宅小区委托物业服务人负责环境卫生管理的，受委托的物业服务人为管理责任人；业主自行管理环境卫生的，业主委员会为管理责任人，未成立业主委员会的，村（居）民委员会为管理责任人。
> （三）道路、广场、公园、公共绿地等公共场所管理单位或者其委托的环境卫生管理单位为管理责任人。
> （四）车站、机场、码头以及旅游、文化、体育、娱乐、商业等公共场所经营管理单位或者其委托的环境卫生管理单位为管理责任人。
> 按照前款规定不能确定管理责任人的，由所在地县（区）人民政府环境卫生主管部门会同乡（镇）人民政府、街道办事处确定。

[第 13 条 · 管理责任人 · 查看 Lean 形式化](泸州市生活垃圾分类管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理责任人。按场所和委托方式确定责任人，住宅自管且无业委会时由村居委会承担；无法确定时进入县区主管部门会同属地政府或街道的确定程序 -/
inductive WasteManagementSite where
  | organization (propertyProviderEntrusted : Bool)
  | housing (propertyProviderEntrusted hasOwnersCommittee : Bool)
  | publicSpace (sanitationProviderEntrusted : Bool)
  | publicVenue (sanitationProviderEntrusted : Bool)
  | undetermined
inductive WasteManager where
  | propertyProvider | organization | ownersCommittee | villageOrResidentsCommittee
  | publicSpaceManager | publicVenueOperator | sanitationProvider | jointLocalDesignation
  deriving DecidableEq
def wasteManagerFor : WasteManagementSite → WasteManager
  | .organization true | .housing true _ => .propertyProvider
  | .organization false => .organization
  | .housing false true => .ownersCommittee
  | .housing false false => .villageOrResidentsCommittee
  | .publicSpace true | .publicVenue true => .sanitationProvider
  | .publicSpace false => .publicSpaceManager
  | .publicVenue false => .publicVenueOperator
  | .undetermined => .jointLocalDesignation
theorem self_managed_housing_defaults_to_local_committee :
    wasteManagerFor (.housing false false) = .villageOrResidentsCommittee := rfl
example : wasteManagerFor (.housing true true) = .propertyProvider := rfl
example : wasteManagerFor (.housing false true) ≠ .villageOrResidentsCommittee := by decide
```

</details>

> 第二十一条　生活垃圾应当按照下列规定分类处理：
> （一）可回收物交由再生资源回收利用企业或者资源综合利用企业进行循环利用或者再生利用；
> （二）有害垃圾采用无害化方式处理，其中，属于危险废物的，交由具有危险废物处置经营许可证的单位进行无害化处理；
> （三）厨余垃圾采用生化处理、脱水后焚烧等方式进行资源化利用、无害化处理；
> （四）其他垃圾由具有相应资质条件的处理单位采用焚烧等方式实施无害化处理。

[第 21 条 · 第一项可回收物接收单位 · 查看 Lean 形式化](泸州市生活垃圾分类管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项可回收物接收单位。可回收物交由再生资源回收利用企业或资源综合利用企业进行循环或再生利用 -/
inductive RecyclingRecipient where
  | recyclingEnterprise | integratedResourceEnterprise | other
inductive RecyclingUse where
  | circular | regenerative | other
def recyclableTransferComplies : RecyclingRecipient → RecyclingUse → Bool
  | .recyclingEnterprise, .circular | .recyclingEnterprise, .regenerative
  | .integratedResourceEnterprise, .circular | .integratedResourceEnterprise, .regenerative => true
  | _, _ => false
theorem integrated_resource_enterprises_can_receive_recyclables :
    recyclableTransferComplies .integratedResourceEnterprise .circular = true := rfl
example : recyclableTransferComplies .recyclingEnterprise .regenerative = true := rfl
example : recyclableTransferComplies .other .circular = false := rfl
```

</details>

### [泸州市白酒历史文化遗产保护和发展条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37)

索引公布日 2018-10-12，施行日 2018-12-01。

> 第三条　本条例所称白酒历史文化遗产是指与泸州白酒传统酿造技艺相关，具有历史、文学、艺术和科学价值，能够反映和体现泸州特色的各类物质和非物质文化表现形式。

[第 3 条 · 白酒历史文化遗产定义 · 查看 Lean 形式化](泸州市白酒历史文化遗产保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 白酒历史文化遗产定义。以传统技艺关联、价值和地方特色为认定条件。 -/
def isBaijiuHeritage (related recognizedValue showsLocalCharacter : Bool) : Bool :=
  related && recognizedValue && showsLocalCharacter

theorem unrelated_not_baijiu_heritage (v c : Bool) : isBaijiuHeritage false v c = false := by
  simp [isBaijiuHeritage, *]

example : isBaijiuHeritage true true true = true := by decide
example : isBaijiuHeritage false true true = false := by decide
```

</details>

### [泸州市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38)

索引公布日 2026-10-09，施行日 2026-12-03。

> 第三十二条　机关、学校、社区、乡村、企业、单位等根据实际情况，在每年“七一”前后集中开展红色主题活动，在清明节、国庆节、烈士纪念日等时间节点，运用红色资源组织开展主题活动或者纪念活动。

[第 32 条 · 相关主体运用红色资源组织主题和纪念活动的时间安排 · 查看 Lean 形式化](泸州市红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关主体运用红色资源组织主题和纪念活动的时间安排。根据实际情况在七一前后集中开展红色主题活动，并在清明节等时间节点运用红色资源组织主题或纪念活动。 -/
inductive RedActivityTime where
  | aroundJulyFirst | otherCommemorativeDate | otherDate
  deriving DecidableEq

def redActivityFulfillsArrangement (time : RedActivityTime)
    (concentratedRedTheme usesRedResources themeOrCommemoration : Bool) : Bool :=
  match time with
  | .aroundJulyFirst => concentratedRedTheme
  | .otherCommemorativeDate => usesRedResources && themeOrCommemoration
  | .otherDate => false

theorem julyCommemorationDoesNotMeetThemeArrangement (usesResources : Bool) :
    redActivityFulfillsArrangement .aroundJulyFirst false usesResources true = false := rfl

example : redActivityFulfillsArrangement .otherCommemorativeDate false true true = true := rfl
example : redActivityFulfillsArrangement .otherCommemorativeDate false false true = false := rfl
```

</details>

> 第四十五条　本条例自2026年12月3日起施行。

[第 45 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261203 day

theorem boundary : ¬ started 20261202 ∧ started 20261203 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [泸州市违法建设治理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5)

施行日 2017-05-01。

> 第一条　为了有效治理违法建设，维护城乡规划建设秩序，消除安全隐患，提高城乡人居环境质量，根据《中华人民共和国城乡规划法》《四川省城乡规划条例》和《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》等法律、法规，结合泸州市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明治理违法建设、维护规划建设秩序、消除安全隐患和改善人居环境四项立法目的 -/
inductive ConstructionPurpose where
  | addressUnauthorizedWorks | preservePlanningOrder | removeSafetyHazards
  | improveLivingEnvironment | increaseRevenue
def statedConstructionPurpose : ConstructionPurpose → Bool
  | .increaseRevenue => false
  | _ => true
theorem revenue_not_stated_purpose : statedConstructionPurpose .increaseRevenue = false := rfl
example : statedConstructionPurpose .improveLivingEnvironment = true := rfl
example : statedConstructionPurpose .increaseRevenue ≠ true := by decide
```

</details>

> 第三条　本条例所称违法建设，是指违反城乡规划有关法律、法规规定的下列情形：
> （一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
> （二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
> （三）未经批准进行临时建设或者未按照批准内容进行临时建设的；
> （四）临时建（构）筑物超过批准期限不拆除的；
> （五）其他违反城乡规划管理规定的。
> 违法建（构）筑物违反城乡规划的事实持续存在的，属于违法建设的继续状态。

[第 3 条 · 违法建设的定义 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建设的定义。分别核验工程和乡村建设的相应许可证与内容、临时建设审批、逾期未拆和其他规划违法；违反规划的事实继续存在时认定为继续状态 -/
inductive PlanningCase where
  | permanentProject (hasPermit complies : Bool)
  | villageProject (hasPermit complies : Bool)
  | temporaryProject (hasApproval complies : Bool)
  | temporaryStructure (pastDeadline removed : Bool)
  | other (violatesPlanningRules : Bool)
def isUnauthorizedConstruction : PlanningCase → Bool
  | .permanentProject permit complies | .villageProject permit complies
  | .temporaryProject permit complies => !permit || !complies
  | .temporaryStructure overdue removed => overdue && !removed
  | .other violation => violation
def continuingUnauthorizedConstruction (work : PlanningCase) (violationPersists : Bool) : Bool :=
  isUnauthorizedConstruction work && violationPersists
theorem overdue_temporary_structure_is_unauthorized :
    isUnauthorizedConstruction (.temporaryStructure true false) = true := rfl
example : continuingUnauthorizedConstruction (.villageProject false true) true = true := rfl
example : isUnauthorizedConstruction (.temporaryStructure true true) = false := rfl
```

</details>

> 第十二条　市、县（区）人民政府有关部门应当按照下列分工，履行违法建设治理工作职责：
> （一）住房和城乡建设行政主管部门对未依法领取建设工程规划许可证的建设工程，不得核发施工许可证；对附有违法建设的建设工程，不得通过综合竣工验收备案；对出租房屋严格登记备案审查，发现违法的建（构）筑物出租的，及时移交查处机关；对物业服务企业履行违法建设治理协助义务实行信用记分管理；
> （二）城乡规划行政主管部门应当将安全防范设施建设设计要求纳入规划条件，对城乡规划实施情况进行监督检查，严格建设工程验线和规划核实，对附有违法建设的建设工程，不得通过规划核实；
> （三）不动产登记机构对经查处机关依法认定附有违法建设的不动产，应当限制办理变更、转移、抵押登记手续；
> （四）工商行政管理部门负责查处房地产开发企业、房地产权利人、房地产中介服务机构等在广告中出现可以擅自改变房屋结构、使用面积等虚假的宣传；
> （五）公安机关负责查处在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为，依法追究法律责任；
> （六）查处机关应当将违法建设查处认定结果书面通报相关部门，工商行政管理、食品药品监管、税务、文化、安全生产监督、公安、消防、人民防空等部门对以违法建设作为生产、经营场所的单位和个人，不得为其办理相关证照、登记或者备案手续。

[第 12 条 · 第一项施工许可及第三项登记 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项施工许可及第三项登记。无工程规划许可证不得核发施工许可证；经查处机关依法认定附有违法建设的不动产限制三类登记 -/
inductive RegistrationAction where
  | amendment | transfer | mortgage | initial
def constructionPermitBarred (hasPlanningPermit : Bool) : Bool := !hasPlanningPermit
def registrationRestricted (officialFinding : Bool) : RegistrationAction → Bool
  | .amendment | .transfer | .mortgage => officialFinding
  | .initial => false
theorem recognized_violation_restricts_mortgage : registrationRestricted true .mortgage = true := rfl
example : constructionPermitBarred false = true := rfl
example : registrationRestricted true .initial = false := rfl
```

</details>

> 第十七条　查处机关调查、处理违法建设时，可以采取下列措施：
> （一）书面责令当事人停止建设或者限期改正；
> （二）当事人拒不停止建设的，依法扣押施工工具、查封施工现场；仍不停止建设的，立即拆除继续建设部分的违法建（构）筑物；
> （三）将违法建设书面告知供水、供电、供气企业，并抄告违法行为人；
> （四）不动产附有违法建（构）筑物的，函告不动产登记机构，依法对不动产限制办理变更、转移、抵押登记手续，违法建（构）筑物依法查处并整改完毕的，函告不动产登记机构解除限制；
> （五）在违法建（构）筑物所在地公示违法建设基本信息。

[第 17 条 · 第四项登记函告 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项登记函告。附有违法建构筑物时函告限制变更、转移和抵押登记，依法查处并整改完毕后函告解除 -/
inductive RegistryNotice where
  | none | restrict | lift
  deriving DecidableEq
def registryNotice (hasUnauthorizedStructure handledLawfully rectified : Bool) : RegistryNotice :=
  if !hasUnauthorizedStructure then .none
  else if handledLawfully && rectified then .lift
  else .restrict
theorem pending_rectification_keeps_restriction :
    registryNotice true true false = .restrict := rfl
example : registryNotice true true true = .lift := rfl
example : registryNotice true false true ≠ .lift := by decide
```

</details>

> 第十九条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的行为，除属于本条例第十八条规定的情形以外，均属无法采取改正措施消除影响规划实施的情形。

[第 19 条 · 无法改正的判定 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无法改正的判定。工程无规划许可证或未遵守其规定，且不属于第十八条例外时，归入无法采取改正措施消除影响的情形 -/
def incurableUnderArticle19 (hasPermit complies article18Applies : Bool) : Bool :=
  (!hasPermit || !complies) && !article18Applies
theorem article18_exception_excludes_incurability (hasPermit complies : Bool) :
    incurableUnderArticle19 hasPermit complies true = false := by
  cases hasPermit <;> cases complies <;> rfl
example : incurableUnderArticle19 true false false = true := rfl
example : incurableUnderArticle19 true true false = false := rfl
```

</details>

> 第二十条　拆除未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的建（构）筑物，可能影响相邻建筑安全、损害无过错利害关系人合法权益或者对公共利益造成重大损害的等，属于不能拆除的情形。

[第 20 条 · 违法建设不能拆除的认定 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建设不能拆除的认定。无规划许可证或不按许可证建设，且拆除可能产生列举损害的属于不能拆除 -/
def demolitionBarred (unpermittedOrNonconforming adjacentRisk innocentPartyHarm publicInterestMajorHarm : Bool) : Bool :=
  unpermittedOrNonconforming && (adjacentRisk || innocentPartyHarm || publicInterestMajorHarm)

theorem demolitionInnocentPartyException :
    demolitionBarred true false true false = true := by decide

example : demolitionBarred true false false true = true := by decide
example : demolitionBarred true false false false = false := by decide
```

</details>

> 第三十三条　属于本条例第二十条规定的情形，应当依法没收实物或违法收入，可以并处建设工程造价百分之十以下的罚款。

[第 33 条 · 不能拆除时没收及可选罚款 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不能拆除时没收及可选罚款。第二十条情形依法没收实物或违法收入，可并处不超过工程造价百分之十的罚款 -/
def discretionaryConstructionFineWithinLimit (article20Applies : Bool) (cost fine : Nat) : Bool :=
  article20Applies && decide (0 < fine ∧ 10 * fine ≤ cost)

theorem constructionFineAtTenPercent :
    discretionaryConstructionFineWithinLimit true 1000 100 = true ∧
    discretionaryConstructionFineWithinLimit true 1000 101 = false := by decide

example : discretionaryConstructionFineWithinLimit true 1000 50 = true := by decide
example : discretionaryConstructionFineWithinLimit false 1000 50 = false := by decide
```

</details>

> 第四十一条　本条例自2017年5月1日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](泸州市违法建设治理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条例自2017年5月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def luzhouConstructionEffective (yyyymmdd : Nat) : Bool :=
  decide (20170501 ≤ yyyymmdd)

theorem luzhouConstructionEffectiveBoundary :
    luzhouConstructionEffective 20170501 = true ∧ luzhouConstructionEffective 20170430 = false := by decide

example : luzhouConstructionEffective 20170502 = true := by decide
example : luzhouConstructionEffective 20170429 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [泸州市中心城区山体保护条例](原文/泸州市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 组织开展活动](条文补录1701.lean#L12) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [8](泸州市中心城区山体保护条例.lean#L11) · [9](泸州市中心城区山体保护条例.lean#L38) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 数量下限](条文补录101.lean#L13) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 17 条 · 限定方式与禁止行为](条文补录14402.lean#L11) · [第 18 条 · 任一情形](条文补录001.lean#L14) · [第 19 条 · 并列义务](条文补录401.lean#L15) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 22 条 · 普遍禁止](条文补录701.lean#L14) · [第 23 条 · 禁止行为](条文补录001.lean#L30) · [24](泸州市中心城区山体保护条例.lean#L53) · [25](泸州市中心城区山体保护条例.lean#L77) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 27 条 · 层级履行核对](条文补录4701.lean#L13) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L28) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 32 条 · 并列两项任务](条文补录1101.lean#L13) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 34 条 · 阶段义务](条文补录501.lean#L15) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 36 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 37 条 · 义务](行为规范001.lean#L16) · [第 38 条 · 责任转致核对](条文补录3301.lean#L12) · [第 39 条 · 罚款上限](条文补录101.lean#L29) · [第 40 条 · 倍数罚款](条文补录101.lean#L40) · [第 41 条 · 任一情形](条文补录001.lean#L51) · [第 42 条 · 何时开始施行](条文补录14401.lean#L14) |
| [泸州市人民代表大会及其常务委员会立法条例](原文/泸州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 11 条 · 阶段义务](条文补录501.lean#L28) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 社会公开](条文补录1201.lean#L13) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 听取职责核对](条文补录2801.lean#L13) · [第 18 条 · 公示公开要求](条文补录2401.lean#L11) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 21 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 24 条 · 义务](行为规范001.lean#L27) · [第 25 条 · 条件义务](条文补录401.lean#L41) · [第 26 条 · 数量下限](条文补录101.lean#L54) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 并列行为核对](条文补录2301.lean#L26) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 31 条 · 条件义务](条文补录401.lean#L67) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 33 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 37 条 · 并列行为核对](条文补录2301.lean#L40) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 39 条 · 过半数](条文补录101.lean#L66) · [第 40 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L80) · [第 42 条 · 日数余量](条文补录001.lean#L68) · [第 43 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 45 条 · 明确事项核对](条文补录3001.lean#L12) · [第 46 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 48 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 49 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 50 条 · 条件义务](条文补录401.lean#L93) · [第 51 条 · 阶段义务](条文补录501.lean#L41) · [第 52 条 · 报告报送要求](条文补录2401.lean#L24) · [53](泸州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 54 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 55 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 56 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 57 条 · 过半数](条文补录101.lean#L79) · [第 58 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 59 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 60 条 · 可选决策程序](条文补录3101.lean#L68) · [第 61 条 · 可选办理方式](条文补录3101.lean#L82) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 63 条 · 日数余量](条文补录001.lean#L84) · [第 64 条 · 明确事项核对](条文补录3001.lean#L25) · [第 65 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 66 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 67 条 · 日数余量](条文补录001.lean#L97) · [第 68 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 69 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 70 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 71 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 72 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 73 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 74 条 · 直接负责事项](条文补录801.lean#L11) · [第 75 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 76 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 77 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 78 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 79 条 · 标准规范核对](条文补录1401.lean#L13) · [第 80 条 · 条件义务](条文补录401.lean#L106) · [第 81 条 · 主体许可行为](条文补录901.lean#L12) · [第 82 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 83 条 · 主体许可行为](条文补录901.lean#L25) · [第 84 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 85 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 86 条 · 何时开始施行](条文补录14201.lean#L14) |
| [泸州市加强基层社会治理网格化服务管理条例](原文/泸州市加强基层社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](泸州市加强基层社会治理网格化服务管理条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [5](泸州市加强基层社会治理网格化服务管理条例.lean#L34) · [6](泸州市加强基层社会治理网格化服务管理条例.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L38) · [第 11 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [14](泸州市加强基层社会治理网格化服务管理条例.lean#L72) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L119) · [第 17 条 · 禁止行为](条文补录001.lean#L110) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L42) · [第 21 条 · 并列三项任务](条文补录1101.lean#L39) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 加强工作](条文补录1701.lean#L25) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L26) · [25](泸州市加强基层社会治理网格化服务管理条例.lean#L94) · [第 26 条 · 何时开始施行](条文补录001.lean#L127) |
| [泸州市历史风貌建筑保护条例](原文/泸州市历史风貌建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [7](泸州市历史风貌建筑保护条例.lean#L11) · [第 8 条 · 并列三项任务](条文补录1101.lean#L65) · [第 9 条 · 周期办理](条文补录1201.lean#L26) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L49) · [第 12 条 · 适用语境与选择办理](条文补录14402.lean#L28) · [13](泸州市历史风貌建筑保护条例.lean#L26) · [14](泸州市历史风貌建筑保护条例.lean#L48) · [15](泸州市历史风貌建筑保护条例.lean#L64) · [16](泸州市历史风貌建筑保护条例.lean#L80) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L53) · [第 19 条 · 组织实施主体](条文补录2201.lean#L12) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 22 条 · 义务](行为规范001.lean#L57) · [第 23 条 · 条件义务](条文补录401.lean#L132) · [第 24 条 · 条件禁止](条文补录401.lean#L145) · [第 25 条 · 义务](行为规范001.lean#L61) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 28 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 29 条 · 清单义务适用](条文补录2001.lean#L27) · [第 30 条 · 分项义务](条文补录301.lean#L35) · [第 31 条 · 期限余量](数值规则.lean#L11) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 34 条 · 工作日数余量](条文补录001.lean#L140) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 37 条 · 义务](行为规范001.lean#L65) · [第 38 条 · 条件许可行为](条文补录901.lean#L38) · [第 39 条 · 条件义务](条文补录401.lean#L158) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 41 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 42 条 · 分句条件义务](条文补录601.lean#L14) · [第 43 条 · 禁止行为](条文补录001.lean#L158) · [第 44 条 · 适用语境与禁止行为](条文补录14402.lean#L45) · [第 45 条 · 分项义务](条文补录301.lean#L57) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 47 条 · 制定编制主体](条文补录2201.lean#L25) · [第 48 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [49](泸州市历史风貌建筑保护条例.lean#L95) · [第 50 条 · 并列义务](条文补录401.lean#L171) · [第 51 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 52 条 · 责任转致核对](条文补录3301.lean#L54) · [第 53 条 · 罚款区间](条文补录001.lean#L180) · [第 54 条 · 罚款区间](条文补录001.lean#L193) · [第 55 条 · 罚款区间](条文补录001.lean#L206) · [第 56 条 · 罚款区间](条文补录001.lean#L219) · [第 57 条 · 罚款区间](条文补录001.lean#L232) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L11) · [59](泸州市历史风貌建筑保护条例.lean#L110) · [第 60 条 · 何时开始施行](条文补录001.lean#L247) |
| [泸州市城区农贸市场管理条例](原文/泸州市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 5 条 · 层级职责核对](条文补录4701.lean#L28) · [6](泸州市城区农贸市场管理条例.lean#L11) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L184) · [第 9 条 · 义务](行为规范001.lean#L72) · [第 10 条 · 条件禁止](条文补录401.lean#L197) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 13 条 · 普遍禁止](条文补录701.lean#L40) · [14](泸州市城区农贸市场管理条例.lean#L33) · [第 15 条 · 会同办理](条文补录1201.lean#L39) · [第 16 条 · 并列行为核对](条文补录2301.lean#L54) · [17](泸州市城区农贸市场管理条例.lean#L47) · [第 18 条 · 数量下限](条文补录101.lean#L92) · [第 19 条 · 义务](行为规范001.lean#L76) · [第 20 条 · 提前量](条文补录101.lean#L109) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 23 条 · 并列两项任务](条文补录1101.lean#L78) · [第 24 条 · 鼓励事项](条文补录1501.lean#L40) · [第 25 条 · 法律法规转致](条文补录1001.lean#L13) · [第 26 条 · 罚款区间](条文补录001.lean#L260) · [第 27 条 · 罚款区间](条文补录001.lean#L273) · [第 28 条 · 罚款区间](数值规则.lean#L25) · [第 29 条 · 倍数罚款](条文补录101.lean#L121) · [第 30 条 · 罚款区间](条文补录001.lean#L286) · [第 31 条 · 罚款区间](条文补录001.lean#L301) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 33 条 · 何时开始施行](条文补录001.lean#L315) |
| [泸州市市容和环境卫生管理条例](原文/泸州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [3](泸州市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L87) · [第 7 条 · 义务](行为规范001.lean#L91) · [第 8 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [10](泸州市市容和环境卫生管理条例.lean#L30) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 12 条 · 标准规范核对](条文补录1401.lean#L26) · [13](泸州市市容和环境卫生管理条例.lean#L49) · [第 14 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L210) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L10) · [18](泸州市市容和环境卫生管理条例.lean#L61) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L95) · [第 22 条 · 必经手续要求](条文补录3501.lean#L27) · [第 23 条 · 日数余量](条文补录001.lean#L328) · [第 24 条 · 并列行为核对](条文补录2301.lean#L68) · [第 25 条 · 标准规范核对](条文补录1401.lean#L39) · [第 26 条 · 鼓励事项](条文补录1501.lean#L54) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 28 条 · 会同办理](条文补录1201.lean#L52) · [第 29 条 · 可选行为记录](条文补录9901.lean#L12) · [第 30 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [31](泸州市市容和环境卫生管理条例.lean#L76) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 34 条 · 规划方案核对](条文补录1401.lean#L52) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 36 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 37 条 · 报批后两项程序核对](条文补录4501.lean#L38) · [第 38 条 · 禁止行为](条文补录001.lean#L341) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 42 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 43 条 · 分句条件义务](条文补录601.lean#L53) · [第 44 条 · 当时授权分支核对](条文补录3701.lean#L54) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 46 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 47 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 48 条 · 法律法规转致](条文补录1001.lean#L39) · [第 49 条 · 罚款区间](条文补录001.lean#L359) · [第 50 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 51 条 · 罚款区间](条文补录001.lean#L372) · [第 52 条 · 罚款区间](条文补录001.lean#L385) · [第 53 条 · 罚款区间](条文补录001.lean#L398) · [第 54 条 · 罚款区间](条文补录001.lean#L411) · [第 55 条 · 罚款区间](条文补录001.lean#L424) · [第 56 条 · 罚款区间](条文补录001.lean#L439) · [第 57 条 · 罚款区间](条文补录001.lean#L453) · [第 58 条 · 罚款区间](条文补录001.lean#L466) · [第 59 条 · 罚款区间](数值规则.lean#L38) · [第 60 条 · 罚款区间](条文补录001.lean#L479) · [第 61 条 · 罚款区间](条文补录001.lean#L492) · [第 62 条 · 罚款区间](条文补录001.lean#L507) · [第 63 条 · 罚款区间](条文补录001.lean#L520) · [第 64 条 · 罚款区间](条文补录001.lean#L533) · [第 65 条 · 罚款区间](条文补录001.lean#L546) · [第 66 条 · 罚款区间](条文补录001.lean#L559) · [第 67 条 · 罚款区间](条文补录001.lean#L572) · [第 68 条 · 罚款区间](条文补录001.lean#L585) · [第 69 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 70 条 · 罚款区间](条文补录001.lean#L601) · [第 71 条 · 罚款区间](条文补录001.lean#L614) · [第 72 条 · 罚款区间](条文补录001.lean#L627) · [第 73 条 · 分句条件义务](条文补录601.lean#L79) · [第 74 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 75 条 · 义务](行为规范001.lean#L99) · [第 76 条 · 何时开始施行](条文补录15002.lean#L14) |
| [泸州市文化旅游发展促进条例](原文/泸州市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 并列两项任务](条文补录1101.lean#L91) · [第 12 条 · 规定要求核对](条文补录1401.lean#L65) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 并列三项任务](条文补录1101.lean#L104) · [第 15 条 · 加强工作](条文补录1701.lean#L77) · [第 16 条 · 统筹推进职责核对](条文补录2801.lean#L39) · [第 17 条 · 制定文件](条文补录1601.lean#L90) · [18](泸州市文化旅游发展促进条例.lean#L11) · [第 19 条 · 并列两项任务](条文补录1101.lean#L117) · [第 20 条 · 并列三项任务](条文补录1101.lean#L130) · [第 21 条 · 加强工作](条文补录1701.lean#L90) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L106) · [第 26 条 · 鼓励事项](条文补录1501.lean#L96) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 29 条 · 并列三项任务](条文补录1101.lean#L143) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 32 条 · 责任转致核对](条文补录3301.lean#L68) · [第 33 条 · 何时开始施行](条文补录001.lean#L640) |
| [泸州市文明行为促进条例](原文/泸州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 首项明确行为的行使权利](条文补录18401.lean#L45) · [8](泸州市文明行为促进条例.lean#L11) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 加强工作](条文补录1701.lean#L103) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 14 条 · 义务](行为规范001.lean#L113) · [第 15 条 · 义务](行为规范001.lean#L117) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 17 条 · 办理依据核对](条文补录3801.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L121) · [第 19 条 · 会同职责核对](条文补录2801.lean#L52) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 办理程度核对](条文补录2501.lean#L39) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 24 条 · 义务](行为规范001.lean#L125) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 27 条 · 义务](行为规范001.lean#L129) · [第 28 条 · 鼓励事项](条文补录1501.lean#L110) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [30](泸州市文明行为促进条例.lean#L41) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 32 条 · 分句条件义务](条文补录601.lean#L92) · [第 33 条 · 义务](行为规范001.lean#L133) · [第 34 条 · 分项义务](条文补录301.lean#L79) · [第 35 条 · 分项义务](条文补录301.lean#L101) · [第 36 条 · 分项义务](条文补录301.lean#L123) · [第 37 条 · 分项义务](条文补录301.lean#L143) · [第 38 条 · 分项义务](条文补录301.lean#L163) · [第 39 条 · 分项义务](条文补录301.lean#L185) · [第 40 条 · 数量上限](条文补录101.lean#L135) · [第 41 条 · 分项义务](条文补录301.lean#L207) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 43 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 44 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 45 条 · 任一情形](条文补录001.lean#L653) · [第 46 条 · 罚款区间](数值规则.lean#L51) · [第 47 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 48 条 · 何时开始施行](条文补录14201.lean#L31) |
| [泸州市物业管理条例](原文/泸州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [6](泸州市物业管理条例.lean#L11) · [第 7 条 · 主体许可行为](条文补录901.lean#L51) · [第 8 条 · 数量下限](条文补录101.lean#L155) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 10 条 · 日数余量](条文补录001.lean#L669) · [第 11 条 · 期限余量](数值规则.lean#L83) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 13 条 · 义务](行为规范001.lean#L175) · [第 14 条 · 数量下限](条文补录101.lean#L167) · [第 15 条 · 日数余量](条文补录001.lean#L684) · [第 16 条 · 制定文件](条文补录1601.lean#L194) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 日数余量](条文补录001.lean#L705) · [第 19 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 20 条 · 并列三项任务](条文补录1101.lean#L156) · [第 21 条 · 数量上限](条文补录101.lean#L179) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 25 条 · 鼓励支持职责核对](条文补录2801.lean#L78) · [第 26 条 · 分句条件义务](条文补录601.lean#L131) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 28 条 · 条件义务](条文补录401.lean#L236) · [第 29 条 · 分句条件义务](条文补录601.lean#L144) · [第 30 条 · 并列义务](条文补录401.lean#L249) · [第 31 条 · 分项义务](条文补录301.lean#L227) · [第 32 条 · 义务](行为规范001.lean#L179) · [第 33 条 · 义务](行为规范001.lean#L183) · [第 34 条 · 义务](行为规范001.lean#L187) · [第 35 条 · 法律法规转致](条文补录1001.lean#L65) · [第 36 条 · 罚款区间](条文补录001.lean#L720) · [第 37 条 · 罚款区间](条文补录001.lean#L734) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 何时开始施行](条文补录001.lean#L748) |
| [泸州市生活垃圾分类管理条例](原文/泸州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [3](泸州市生活垃圾分类管理条例.lean#L11) · [4](泸州市生活垃圾分类管理条例.lean#L23) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 并列两项任务](条文补录1101.lean#L169) · [第 9 条 · 组织开展活动](条文补录1701.lean#L129) · [10](泸州市生活垃圾分类管理条例.lean#L44) · [第 11 条 · 义务](行为规范001.lean#L194) · [第 12 条 · 分项义务](条文补录301.lean#L253) · [13](泸州市生活垃圾分类管理条例.lean#L67) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L198) · [第 16 条 · 义务](行为规范001.lean#L202) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 分项义务](条文补录301.lean#L273) · [第 20 条 · 数量上限](条文补录101.lean#L192) · [21](泸州市生活垃圾分类管理条例.lean#L101) · [第 22 条 · 分项义务](条文补录301.lean#L295) · [第 23 条 · 会同办理](条文补录1201.lean#L78) · [第 24 条 · 义务](行为规范001.lean#L206) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 27 条 · 并列两项任务](条文补录1101.lean#L182) · [第 28 条 · 鼓励事项](条文补录1501.lean#L138) · [第 29 条 · 层级履行核对](条文补录4701.lean#L58) · [第 30 条 · 并列两项任务](条文补录1101.lean#L195) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 32 条 · 会同办理](条文补录1201.lean#L91) · [第 33 条 · 主体权利行使](条文补录901.lean#L64) · [第 34 条 · 责任转致核对](条文补录3301.lean#L110) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 罚款区间](条文补录001.lean#L761) · [第 37 条 · 罚款区间](数值规则.lean#L97) · [第 38 条 · 罚款区间](条文补录001.lean#L774) · [第 39 条 · 罚款区间](条文补录001.lean#L791) · [第 40 条 · 罚款区间](条文补录001.lean#L804) · [第 41 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 42 条 · 何时开始施行](条文补录14201.lean#L59) |
| [泸州市白酒历史文化遗产保护和发展条例](原文/泸州市白酒历史文化遗产保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [3](泸州市白酒历史文化遗产保护和发展条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L213) · [第 8 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 11 条 · 鼓励事项](条文补录1501.lean#L152) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 13 条 · 数量下限](条文补录101.lean#L208) · [第 14 条 · 分句条件禁止](条文补录601.lean#L157) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 16 条 · 并列义务](条文补录401.lean#L262) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 18 条 · 必经手续要求](条文补录3501.lean#L41) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 并列两项任务](条文补录1101.lean#L208) · [第 22 条 · 主体许可行为](条文补录901.lean#L77) · [第 23 条 · 并列行为核对](条文补录2301.lean#L96) · [第 24 条 · 义务](行为规范001.lean#L217) · [第 25 条 · 清单权利适用](条文补录2001.lean#L55) · [第 26 条 · 清单义务适用](条文补录2001.lean#L69) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 可选事项正反记录核对](条文补录9701.lean#L212) · [第 29 条 · 列举情形之一](条文补录301.lean#L317) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 31 条 · 征求职责核对](条文补录2801.lean#L91) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 33 条 · 义务](行为规范001.lean#L221) · [第 34 条 · 政策表述与资格](条文补录1901.lean#L83) · [第 35 条 · 义务](行为规范001.lean#L225) · [第 36 条 · 层级履行核对](条文补录4701.lean#L73) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 39 条 · 办理程度核对](条文补录2501.lean#L52) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 43 条 · 法律法规转致](条文补录1001.lean#L104) · [第 44 条 · 罚款上限](条文补录101.lean#L225) · [第 45 条 · 罚款区间](条文补录001.lean#L820) · [第 46 条 · 罚款区间](数值规则.lean#L110) · [第 47 条 · 罚款区间](条文补录001.lean#L834) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 52 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 53 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 54 条 · 何时开始施行](条文补录001.lean#L847) |
| [泸州市红色资源保护传承条例](原文/泸州市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 6 条 · 层级职责核对](条文补录4701.lean#L88) · [第 7 条 · 职责分工事项](条文补录801.lean#L131) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L221) · [第 10 条 · 登记备案要求](条文补录2401.lean#L50) · [第 11 条 · 组织实施主体](条文补录2201.lean#L51) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 数量下限](条文补录101.lean#L236) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 15 条 · 登记备案要求](条文补录2401.lean#L63) · [第 16 条 · 义务](行为规范001.lean#L232) · [第 17 条 · 统筹协调职责核对](条文补录2801.lean#L104) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 禁止行为](条文补录001.lean#L860) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 21 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 23 条 · 并列三项任务](条文补录1101.lean#L234) · [第 24 条 · 制度运行与推行核对](条文补录15003.lean#L11) · [第 25 条 · 层级履行核对](条文补录4701.lean#L103) · [第 26 条 · 分句条件义务](条文补录601.lean#L170) · [第 27 条 · 鼓励事项](条文补录1501.lean#L180) · [第 28 条 · 加强工作](条文补录1701.lean#L142) · [第 29 条 · 层级履行核对](条文补录4701.lean#L118) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 31 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [32](泸州市红色资源保护传承条例.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L236) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 35 条 · 分句条件义务](条文补录601.lean#L183) · [第 36 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 39 条 · 并列三项任务](条文补录1101.lean#L247) · [第 40 条 · 层级履行核对](条文补录4701.lean#L133) · [第 41 条 · 法律法规转致](条文补录1001.lean#L117) · [第 42 条 · 罚款区间](条文补录001.lean#L878) · [第 43 条 · 罚款区间](条文补录001.lean#L894) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L130) · [45](施行日期.lean#L1) |
| [泸州市违法建设治理条例](原文/泸州市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5) | 42 | [1](泸州市违法建设治理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [3](泸州市违法建设治理条例.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 职责分工事项](条文补录801.lean#L161) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 9 条 · 加强工作](条文补录1701.lean#L155) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 11 条 · 义务](行为规范001.lean#L243) · [12](泸州市违法建设治理条例.lean#L55) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 14 条 · 分项禁止](条文补录301.lean#L336) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 16 条 · 义务](行为规范001.lean#L247) · [17](泸州市违法建设治理条例.lean#L76) · [第 18 条 · 任一情形](条文补录001.lean#L909) · [19](泸州市违法建设治理条例.lean#L98) · [20](泸州市违法建设治理条例.lean#L121) · [第 21 条 · 依规办理核对](条文补录3801.lean#L54) · [第 22 条 · 期限余量](数值规则.lean#L123) · [第 23 条 · 工作日数余量](条文补录001.lean#L924) · [第 24 条 · 数量下限](条文补录101.lean#L251) · [第 25 条 · 阶段义务](条文补录501.lean#L93) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 27 条 · 适用语境与履行义务](条文补录15005.lean#L11) · [第 28 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 30 条 · 责令事项及前提核对](条文补录15001.lean#L11) · [第 31 条 · 处罚条件及认定核对](条文补录15001.lean#L29) · [第 32 条 · 处罚条件及认定核对](条文补录15001.lean#L47) · [33](泸州市违法建设治理条例.lean#L135) · [第 34 条 · 罚款区间](条文补录001.lean#L938) · [第 35 条 · 罚款区间](条文补录001.lean#L951) · [第 36 条 · 罚款区间](条文补录001.lean#L965) · [第 37 条 · 罚款区间](条文补录001.lean#L978) · [第 38 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 39 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 40 条 · 条件许可行为](条文补录901.lean#L90) · [41](泸州市违法建设治理条例.lean#L150) · [第 42 条 · 机构身份与可选事项记录](条文补录15004.lean#L10) |
| [泸州市海绵城市建设管理条例](原文/泸州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L140) · [第 7 条 · 义务](行为规范001.lean#L144) · [第 8 条 · 义务](行为规范001.lean#L148) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 12 条 · 义务](行为规范001.lean#L152) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 分句条件义务](条文补录601.lean#L105) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 16 条 · 义务](行为规范001.lean#L156) · [第 17 条 · 组织活动](条文补录1701.lean#L116) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 19 条 · 制定编制主体](条文补录2201.lean#L38) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 21 条 · 普遍禁止](条文补录701.lean#L79) · [第 22 条 · 禁止](行为规范001.lean#L160) · [第 23 条 · 权利行使正反记录核对](条文补录9701.lean#L192) · [第 24 条 · 义务](行为规范001.lean#L164) · [第 25 条 · 普遍禁止](条文补录701.lean#L92) · [第 26 条 · 登记备案要求](条文补录2401.lean#L37) · [第 27 条 · 义务](行为规范001.lean#L168) · [第 28 条 · 责任转致核对](条文补录3301.lean#L96) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 30 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 31 条 · 罚款区间](数值规则.lean#L68) · [第 32 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 34 条 · 何时开始施行](条文补录14201.lean#L45) |
