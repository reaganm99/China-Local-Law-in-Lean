# 山南市地方性法规

[返回西藏自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 565 / 565 个可计条号，其中 550 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [山南市城乡社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a)

索引公布日 2023-04-03，施行日 2023-05-01。

> 第四条　城乡社区治理建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体制和自治、法治、德治相结合的社会治理体系，提高社会治理社会化、法治化、智能化、专业化水平。

[第 4 条 · 自治、法治、德治相结合的治理体系 · 查看 Lean 形式化](山南市城乡社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治、法治、德治相结合的治理体系。检验城乡社区治理体系是否同时包含自治、法治与德治。 -/
def article4CombinedGovernance (autonomy ruleOfLaw virtue : Bool) : Bool :=
  autonomy && ruleOfLaw && virtue

theorem governanceRequiresRuleOfLaw (autonomy virtue : Bool) :
    article4CombinedGovernance autonomy false virtue = false := by
  cases autonomy <;> rfl

example : article4CombinedGovernance true true true = true := rfl
example : article4CombinedGovernance false true true = false := rfl
```

</details>

> 第十二条　市、县（区）人民政府应当坚持和发展新时代“枫桥经验”，整合应急管理、网络理政、公共安全等方面资源，加强乡（镇）人民政府、街道办事处综治中心规范化建设，健全完善矛盾纠纷一站式、多元化解决机制，实现社区安全稳定问题和风险隐患的分级排查、呼叫响应、协同整治。
> 司法行政等有关部门指导乡（镇）人民政府、街道办事处建立人民调解组织网络，引导人民调解员、基层法律工作者、社会工作者等专业人员，开展物业、土地、家庭、邻里纠纷和信访投诉等领域的矛盾纠纷排查和化解活动。

[第 12 条 · 人民调解组织网络的指导 · 查看 Lean 形式化](山南市城乡社区治理促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解组织网络的指导。司法行政等有关部门指导乡镇人民政府和街道办事处建立人民调解组织网络。 -/
def article12ReceivesMediationNetworkGuidance (townshipGovernment subdistrictOffice : Bool) : Bool :=
  townshipGovernment || subdistrictOffice

theorem bothLocalBodiesReceiveGuidance :
    article12ReceivesMediationNetworkGuidance true false = true ∧
    article12ReceivesMediationNetworkGuidance false true = true := by decide

example : article12ReceivesMediationNetworkGuidance false true = true := rfl
example : article12ReceivesMediationNetworkGuidance false false = false := rfl
```

</details>

> 第十三条　市、县（区）人民政府、乡（镇）人民政府、街道办事处依法管理宗教事务，加强社会流动从事民俗宗教服务人员的管理，教育引导村（居）民自觉抵制利用宗教进行危害国家安全、破坏民族团结、扰乱社会秩序等违法犯罪活动。

[第 13 条 · 依法管理宗教事务的机关 · 查看 Lean 形式化](山南市城乡社区治理促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法管理宗教事务的机关。按本条枚举识别承担宗教事务管理职责的机关。 -/
def article13ReligiousAffairsAuthority (cityGovernment countyOrDistrictGovernment townshipGovernment subdistrictOffice : Bool) : Bool :=
  cityGovernment || countyOrDistrictGovernment || townshipGovernment || subdistrictOffice

theorem subdistrictOfficeIsListed :
    article13ReligiousAffairsAuthority false false false true = true := rfl

example : article13ReligiousAffairsAuthority false false true false = true := rfl
example : article13ReligiousAffairsAuthority false false false false = false := rfl
```

</details>

> 第十九条　县（区）人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会、驻社区单位和物业服务人应当共建互补，加强城乡社区环境综合治理，做好公共绿地、卫生保洁、污染防治和垃圾分类处理等工作，美化城乡社区人居环境。

[第 19 条 · 城乡社区环境综合治理事项 · 查看 Lean 形式化](山南市城乡社区治理促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡社区环境综合治理事项。检验公共绿地、卫生保洁、污染防治及垃圾分类处理是否均已覆盖。 -/
def article19EnvironmentalWork (greenSpace sanitation pollutionControl wasteSorting : Bool) : Bool :=
  greenSpace && sanitation && pollutionControl && wasteSorting

theorem environmentalWorkRequiresWasteSorting (greenSpace sanitation pollutionControl : Bool) :
    article19EnvironmentalWork greenSpace sanitation pollutionControl false = false := by
  cases greenSpace <;> cases sanitation <;> cases pollutionControl <;> rfl

example : article19EnvironmentalWork true true true true = true := rfl
example : article19EnvironmentalWork true true true false = false := rfl
```

</details>

> 第二十三条　市、县（区）人民政府应当推进社区就业服务、社会保障服务、救助服务、公共卫生服务、文化教育体育服务、公益法律服务、流动人口管理服务、治安服务以及环境绿化服务等基本公共服务体系建设，完善线上线下服务机制，拓展村（居）民服务网点和服务业态，促进基本公共服务均等化。

[第 23 条 · 基本公共服务渠道 · 查看 Lean 形式化](山南市城乡社区治理促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本公共服务渠道。完善线上线下服务机制要求覆盖两个渠道。 -/
def article23BothServiceChannels (online offline : Bool) : Bool :=
  online && offline

theorem onlineAloneDoesNotCoverBothChannels :
    article23BothServiceChannels true false = false := rfl

example : article23BothServiceChannels true true = true := rfl
example : article23BothServiceChannels false true = false := rfl
```

</details>

> 第二十四条　市、县（区）人民政府应当加快城乡社区供水、供电、供气、道路交通、环保、物流、文化、体育等基础设施和公共服务设施建设，办好就业、教育、社保、医疗、养老、托幼、住房等民生实事。

[第 24 条 · 基础设施建设职责 · 查看 Lean 形式化](山南市城乡社区治理促进条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础设施建设职责。对供水、供电、供气和道路交通四类建设事项，检验市、县（区）政府是否为推进建设的职责主体。 -/
inductive Article24Infrastructure where
  | water | electricity | gas | road | other

def article24InfrastructureDuty (cityGovernment countyOrDistrictGovernment : Bool)
    (facility : Article24Infrastructure) : Bool :=
  (cityGovernment || countyOrDistrictGovernment) &&
    (match facility with
     | .water | .electricity | .gas | .road => true
     | .other => false)

theorem countyGovernmentHasWaterInfrastructureDuty :
    article24InfrastructureDuty false true .water = true := rfl

example : article24InfrastructureDuty true false .road = true := rfl
example : article24InfrastructureDuty false false .electricity = false := rfl
```

</details>

### [山南市城乡绿化条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88)

索引公布日 2020-06-11，施行日 2020-09-01。

> 第一条　为了加强本市绿化工作，保护和改善生态环境，推动生态文明建设，根据《中华人民共和国森林法》《中华人民共和国防沙治沙法》《城市绿化条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的环境与生态文明 · 查看 Lean 形式化](山南市城乡绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境与生态文明。综合检验保护环境、改善环境和推动生态文明建设三项目标。 -/
def article1EnvironmentalGoals (protects improves advances : Bool) : Bool :=
  protects && improves && advances

theorem noImprovementMeansIncomplete (protects advances : Bool) :
    article1EnvironmentalGoals protects false advances = false := by
  cases protects <;> rfl

example : article1EnvironmentalGoals true true true = true := rfl
example : article1EnvironmentalGoals false true true = false := rfl
```

</details>

> 第三条　绿化工作坚持生态优先、绿色发展，以人为本、因地制宜，科学规划、城乡统筹，政府组织、全民参与的原则，鼓励社会力量参与绿化事业，加强绿化养护和管理，提高绿化科技水平，促进绿化事业可持续发展。

[第 3 条 · 绿化工作组织与参与原则 · 查看 Lean 形式化](山南市城乡绿化条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化工作组织与参与原则。组织与参与原则同时要求政府组织和全民参与。 -/
def article3OrganizationAndParticipation (governmentOrganizes publicParticipates : Bool) : Bool :=
  governmentOrganizes && publicParticipates

theorem governmentAloneDoesNotSuffice :
    article3OrganizationAndParticipation true false = false := rfl

example : article3OrganizationAndParticipation true true = true := rfl
example : article3OrganizationAndParticipation false true = false := rfl
```

</details>

> 第三十三条　市、县（区）人民政府绿化相关部门应当建立有害生物预警、预防控制体系，编制有害生物灾害事件应急预案，做好绿化植物的防疫和有害生物的监测、预报和防治工作，保证生态安全。

[第 33 条 · 应急预案编制的行政主体 · 查看 Lean 形式化](山南市城乡绿化条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案编制的行政主体。识别负有编制该类应急预案义务的市、县（区）人民政府绿化相关部门。 -/
def article33PlanningDuty (cityLevel countyOrDistrictLevel greeningDepartment : Bool) : Bool :=
  (cityLevel || countyOrDistrictLevel) && greeningDepartment

theorem bothGovernmentLevelsCanOwePlanning :
    article33PlanningDuty true false true = true ∧
    article33PlanningDuty false true true = true := by decide

example : article33PlanningDuty false true true = true := rfl
example : article33PlanningDuty true false false = false := rfl
```

</details>

### [山南市城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb)

索引公布日 2025-07-25，施行日 2025-09-01。

> 第八条　本市城市规划工作由市人民政府统一领导，建立市、县（区、市）国土空间规划协调机制，对国土空间总体规划、详细规划和相关专项规划以及涉及的重大事项进行论证、协调。

[第 8 条 · 市县国土空间规划协调事项 · 查看 Lean 形式化](山南市城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县国土空间规划协调事项。国土空间总体规划、详细规划、相关专项规划及涉及的重大事项都纳入论证和协调。 -/
inductive PlanningMatter where
  | generalPlan | detailedPlan | specialPlan | majorIssue

def planningReviewAndCoordination : PlanningMatter → Bool → Bool × Bool
  | .generalPlan, _ | .detailedPlan, _ => (true, true)
  | .specialPlan, true | .majorIssue, true => (true, true)
  | .specialPlan, false | .majorIssue, false => (false, false)

theorem relatedSpecialPlanRequiresReviewAndCoordination :
    planningReviewAndCoordination .specialPlan true = (true, true) := rfl

example : planningReviewAndCoordination .detailedPlan false = (true, true) := rfl
example : planningReviewAndCoordination .majorIssue false ≠ (true, true) := by decide
```

</details>

### [山南市实施河长制湖长制条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339)

索引公布日 2019-08-01，施行日 2019-09-01。

> 第十二条　按照流域统一管理原则，上级河（湖）长对责任水域的下一级河（湖）长工作予以指导、监督，对目标任务完成情况进行考核。

[第 12 条 · 责任水域的上下级河（湖）长工作关系 · 查看 Lean 形式化](山南市实施河长制湖长制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任水域的上下级河（湖）长工作关系。流域统一管理下，上级河（湖）长指导、监督责任水域的下一级河（湖）长工作，并考核目标任务完成情况。 -/
structure RiverChiefDuties where
  guideWork : Bool
  superviseWork : Bool
  assessTargetCompletion : Bool
  deriving DecidableEq

def dutiesForSubordinateChief
    (inResponsibleWater isNextLowerLevel : Bool) : RiverChiefDuties :=
  let applies := inResponsibleWater && isNextLowerLevel
  ⟨applies, applies, applies⟩

theorem allDutiesApplyToResponsibleWater
    (inResponsibleWater isNextLowerLevel : Bool)
    (hWater : inResponsibleWater = true) (hLevel : isNextLowerLevel = true) :
    dutiesForSubordinateChief inResponsibleWater isNextLowerLevel =
      ⟨true, true, true⟩ := by
  simp [dutiesForSubordinateChief, hWater, hLevel]

example : dutiesForSubordinateChief true true = ⟨true, true, true⟩ := rfl
example : dutiesForSubordinateChief false true = ⟨false, false, false⟩ := rfl
example : dutiesForSubordinateChief true false = ⟨false, false, false⟩ := rfl
```

</details>

### [山南市文化旅游融合发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d)

索引公布日 2025-09-26，施行日 2025-11-01。

> 第十一条　新建、改建、扩建文化旅游项目、公共文化设施和旅游基础设施，应当严格遵守有关法律、法规的规定，符合资源、生态保护和文物安全的要求，尊重和维护当地传统文化和习俗，合理利用文化旅游资源，维护资源的区域整体性、文化代表性和地域特殊性，并考虑军事设施保护的需要。
> 任何单位和个人都有保护文化旅游资源和设施的义务。

[第 11 条 · 文化旅游保护义务及建设通用要求 · 查看 Lean 形式化](山南市文化旅游融合发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化旅游保护义务及建设通用要求。单位和个人均应保护文化旅游资源和设施。建设项目应符合生态保护要求并维护当地传统文化和习俗。 -/
inductive ProtectionSubject where
  | organization | individual | outsideScope
inductive ConstructionWork where
  | newBuild | modification | expansion

def resourceAndFacilityDuty : ProtectionSubject → Bool × Bool
  | .organization | .individual => (true, true)
  | .outsideScope => (false, false)

def constructionProtectionRequirements (_ : ConstructionWork) : Bool × Bool :=
  (true, true)

theorem individualProtectionAndConstructionRequirements (work : ConstructionWork) :
    resourceAndFacilityDuty .individual = (true, true) ∧
      constructionProtectionRequirements work = (true, true) := ⟨rfl, rfl⟩

example : resourceAndFacilityDuty .organization = (true, true) := rfl
example : resourceAndFacilityDuty .outsideScope ≠ (true, true) := by decide
```

</details>

> 第四十条　本条例自2025年11月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [山南市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652)

索引公布日 2020-09-28，施行日 2020-11-01。

> 第二十四条　民政部门应当及时有效救助流浪乞讨人员，公安机关、城市管理等相关主管部门发现流浪乞讨人员，应当及时告知其到救助管理机构接受救助或护送其至救助管理机构。

[第 24 条 · 流浪乞讨人员的救助和引导职责 · 查看 Lean 形式化](山南市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流浪乞讨人员的救助和引导职责。民政部门应及时有效救助。相关主管部门发现流浪乞讨人员，应及时告知其到救助管理机构接受救助或护送其前往。 -/
def meetsCivilAffairsDuty (timely effective : Bool) : Bool :=
  timely && effective

def meetsDiscoveryDuty
    (foundPerson timelyNoticeToSeekAgencyAid timelyEscortToAgency : Bool) : Bool :=
  !foundPerson || timelyNoticeToSeekAgencyAid || timelyEscortToAgency

theorem timelyEscortSatisfiesDiscoveryDuty (timelyNotice : Bool) :
    meetsDiscoveryDuty true timelyNotice true = true := by
  cases timelyNotice <;> rfl

example : meetsCivilAffairsDuty true true = true := rfl
example : meetsCivilAffairsDuty true false = false := rfl
example : meetsDiscoveryDuty true true false = true := rfl
example : meetsDiscoveryDuty true false false = false := rfl
example : meetsDiscoveryDuty false false false = true := rfl
```

</details>

> 第三十二条　违反本条例第十八条规定，在公共区域或者公共设施上涂写、刻画、张贴小广告，燃放烟花爆竹，向江河、湖泊、水库等自然水体和景观水体丢弃废弃物或者实施污染水体的其他行为，在禁止区域焚烧垃圾以及其他产生有毒有害烟尘和恶臭气体的物质，非法食用、买卖野生动物及其制品的，依照《城市市容和环境卫生管理条例》《烟花爆竹安全管理条例》《中华人民共和国水污染防治法》《中华人民共和国大气污染防治法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》等法律、法规的规定处理。

[第 32 条 · 违反第十八条的市容与环境行为之转致处理 · 查看 Lean 形式化](山南市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十八条的市容与环境行为之转致处理。就公共区域或者公共设施上的涂写、刻画、张贴小广告，向自然或景观水体弃置废弃物或者实施其他污染行为，以及在禁止区域焚烧垃圾等产生有毒有害烟尘和恶臭气体的物质，建模本条对有关法律法规的转致处理。 -/
def refersPublicDefacementToApplicableLaw
    (violatesArticleEighteen inPublicArea onPublicFacility
      writesOnSurface carvesOnSurface postsSmallAdvertisement : Bool) : Bool :=
  violatesArticleEighteen && (inPublicArea || onPublicFacility) &&
    (writesOnSurface || carvesOnSurface || postsSmallAdvertisement)

theorem postingOnPublicFacilityRefersToApplicableLaw
    (inPublicArea writesOnSurface carvesOnSurface : Bool) :
    refersPublicDefacementToApplicableLaw true inPublicArea true
      writesOnSurface carvesOnSurface true = true := by
  simp [refersPublicDefacementToApplicableLaw]

example : refersPublicDefacementToApplicableLaw true true false true false false = true := rfl
example : refersPublicDefacementToApplicableLaw true false false false false true = false := rfl
example : refersPublicDefacementToApplicableLaw false true false false true false = false := rfl

def refersWaterPollutionToApplicableLaw
    (violatesArticleEighteen inNaturalWater inLandscapeWater
      discardsWaste otherwisePollutesWater : Bool) : Bool :=
  violatesArticleEighteen && (inNaturalWater || inLandscapeWater) &&
    (discardsWaste || otherwisePollutesWater)

def refersProhibitedBurningToApplicableLaw
    (violatesArticleEighteen inProhibitedArea
      burnsGarbage burnsOtherCoveredMaterial : Bool) : Bool :=
  violatesArticleEighteen && inProhibitedArea &&
    (burnsGarbage || burnsOtherCoveredMaterial)

theorem wasteInNaturalWaterRefersToApplicableLaw (otherPollution : Bool) :
    refersWaterPollutionToApplicableLaw true true false true otherPollution = true := rfl

example : refersWaterPollutionToApplicableLaw true false true false true = true := rfl
example : refersWaterPollutionToApplicableLaw true false false true false = false := rfl
example : refersProhibitedBurningToApplicableLaw true true true false = true := rfl
example : refersProhibitedBurningToApplicableLaw true false true false = false := rfl
```

</details>

### [山南市沙棘林保护条例](https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5)

索引公布日 2023-04-03，施行日 2023-05-01。

> 第一条　为了保护沙棘林资源，保护生物多样性，维护生态平衡，促进经济社会高质量发展和国家生态文明高地建设，根据《中华人民共和国森林法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 沙棘林保护的生态目的 · 查看 Lean 形式化](山南市沙棘林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沙棘林保护的生态目的。检验立法所列沙棘林资源、生物多样性和生态平衡三项目标。 -/
def article1EcologicalPurposes (forestResources biodiversity ecologicalBalance : Bool) : Bool :=
  forestResources && biodiversity && ecologicalBalance

theorem noEcologicalBalanceMeansIncomplete (forestResources biodiversity : Bool) :
    article1EcologicalPurposes forestResources biodiversity false = false := by
  cases forestResources <;> cases biodiversity <;> rfl

example : article1EcologicalPurposes true true true = true := rfl
example : article1EcologicalPurposes true false true = false := rfl
```

</details>

> 第九条　市、县（区）人民政府在不破坏地表植被、不影响生物多样性保护前提下，可以在沙棘林适度开展自然科普、森林康养、生态旅游和果实利用等活动。

[第 9 条 · 市、县（区）人民政府适度开展生态旅游的条件 · 查看 Lean 形式化](山南市沙棘林保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府适度开展生态旅游的条件。在沙棘林适度开展生态旅游以不破坏地表植被和不影响生物多样性保护为前提。 -/
def article9EcotourismPermitted (eligibleGovernment inForest moderate damagesVegetation affectsProtection : Bool) : Bool :=
  eligibleGovernment && inForest && moderate && !damagesVegetation && !affectsProtection

theorem biodiversityImpactBlocksTourism (eligibleGovernment inForest moderate damagesVegetation : Bool) :
    article9EcotourismPermitted eligibleGovernment inForest moderate damagesVegetation true = false := by
  cases eligibleGovernment <;> cases inForest <;> cases moderate <;> cases damagesVegetation <;> rfl

example : article9EcotourismPermitted true true true false false = true := rfl
example : article9EcotourismPermitted true true true true false = false := rfl
```

</details>

> 第十条　禁止在沙棘林保护范围内实施下列行为:
> （一）毁林开垦、采石、采砂、采土以及其他毁坏林木和林地的行为；
> （二）擅自采伐、移植、转让买卖沙棘林古树；
> （三）在幼林地内砍柴、毁苗、放牧；
> （四）毁林采种和违反操作技术规程掘根、剥树皮、过度修枝等毁林行为；
> （五）排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成沙棘林林地污染的清淤底泥、尾矿、矿渣等；
> （六）森林防火期内在森林防火区野外用火；
> （七）擅自移动或者毁坏沙棘林保护设施和保护标志。

[第 10 条 · 保护设施和保护标志 · 查看 Lean 形式化](山南市沙棘林保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护设施和保护标志。在保护范围内，禁止擅自移动或者毁坏保护设施和保护标志。 -/
def article10ProtectedInfrastructureBan (inScope protectionInfrastructureOrMarker unauthorized moving destroying : Bool) : Bool :=
  inScope && protectionInfrastructureOrMarker && unauthorized && (moving || destroying)

theorem eitherUnauthorizedActTriggersBan :
    article10ProtectedInfrastructureBan true true true true false = true ∧
    article10ProtectedInfrastructureBan true true true false true = true := by decide

example : article10ProtectedInfrastructureBan true true true false true = true := rfl
example : article10ProtectedInfrastructureBan false true true true false = false := rfl
```

</details>

### [山南市砂石料开采管理条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd)

索引公布日 2020-09-28，施行日 2020-11-01。

> 第四条　砂石料矿产资源属于国家所有，不因其所依附的土地所有权或者使用权而改变。

[第 4 条 · 砂石料矿产资源所有权 · 查看 Lean 形式化](山南市砂石料开采管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 砂石料矿产资源所有权。土地所有权或使用权变动不影响砂石料矿产资源的国家所有权。 -/
inductive MineralOwner where
  | state | landholder
  deriving DecidableEq

inductive LandRightChange where
  | ownership | use

def resourceOwnerAfter (_ : LandRightChange) : MineralOwner :=
  .state

theorem stateOwnershipUnaffected (change : LandRightChange) :
    resourceOwnerAfter change = .state := rfl

example : resourceOwnerAfter .ownership = .state := rfl
example : resourceOwnerAfter .use ≠ .landholder := by decide
```

</details>

> 第四十一条　以暴力、威胁等方法阻碍从事砂石料矿产资源开采监督管理工作的国家工作人员依法执行公务的，依法追究刑事责任；虽未使用暴力、威胁等方法，但拒绝、阻碍从事砂石料矿产资源开采监督管理工作的国家工作人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。

[第 41 条 · 妨碍履职的两种处理分支 · 查看 Lean 形式化](山南市砂石料开采管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍履职的两种处理分支。仅判断本条所列处理分支。人员资格、砂石料开采监管职责和依法执行公务作为前提，拒绝或阻碍行为及所用方法由外部核实。具体责任须由有权机关认定。 -/
inductive OversightRoute where
  | outsideScope | criminalReview | publicOrderReview
  deriving DecidableEq

def oversightReview (lawfulOversight obstructed coerciveMeans : Bool) : OversightRoute :=
  if lawfulOversight && obstructed then
    if coerciveMeans then .criminalReview else .publicOrderReview
  else .outsideScope

theorem administrativeBranch (s o m : Bool) :
    oversightReview s o m = .publicOrderReview ↔ s = true ∧ o = true ∧ m = false := by
  cases s <;> cases o <;> cases m <;> decide

example : oversightReview true true false = .publicOrderReview := rfl
example : oversightReview true true true = .criminalReview := rfl
example : oversightReview false true false = .outsideScope := rfl
example : oversightReview true false false = .outsideScope := rfl
```

</details>

### [山南市立法条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a)

按索引 2019-03-27 公布版本，2019-05-01 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
> 常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](山南市立法条例.lean#L13)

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

### [山南市红色文化资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab)

索引公布日 2021-08-04，施行日 2021-08-18。

> 第三条　本条例所称红色文化资源，按照表现形式分为红色文化物质资源和红色文化精神资源。
> 红色文化物质资源是指山南各族人民在中国共产党团结带领下，进行革命、建设、改革进程中，在本市行政区域内留存下来的遗址、遗迹、实物和有关纪念设施等。主要包括：
> （一）与重要事件和重大战斗有关的遗址、遗迹和代表性实物；
> （二）具有重要影响的人物和烈士事迹发生地、墓地或者纪念碑；
> （三）具有历史意义和代表历史见证的旧址、故居；
> （四）其他与红色文化相关的具有代表性的遗址、遗迹、实物和纪念设施。
> 红色文化精神资源是指中国共产党团结带领山南各族人民进行革命、建设、改革进程中凝炼而成的与红色文化相关的具有先进性和代表性的文艺作品、人物事迹、革命精神、光荣传统和爱国守边精神等。

[第 3 条 · 红色文化物质资源的形成背景、留存范围与表现形式 · 查看 Lean 形式化](山南市红色文化资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化物质资源的形成背景、留存范围与表现形式。按本市区域留存、形成背景及法定物质表现形式检验候选资源。 -/
def article3MaterialResource (retainedInCity qualifyingHistory materialForm : Bool) : Bool :=
  retainedInCity && qualifyingHistory && materialForm

theorem materialResourceRequiresLocalRetention (qualifyingHistory materialForm : Bool) :
    article3MaterialResource false qualifyingHistory materialForm = false := rfl

example : article3MaterialResource true true true = true := rfl
example : article3MaterialResource true false true = false := rfl
```

</details>

### [山南市羊卓雍错保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e)

索引公布日 2019-08-01，施行日 2019-09-01。

> 第六条　羊卓雍错保护实行湖长制，由各级湖长对其责任水域的管理、保护、治理予以监督和协调，督促或者建议政府及相关主管部门履行职责，解决责任水域突出问题。

[第 6 条 · 湖长职责的责任水域 · 查看 Lean 形式化](山南市羊卓雍错保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖长职责的责任水域。湖长在责任水域对管理、保护、治理进行监督和协调。 -/
inductive WatersMatter where
  | management | protection | remediation

def waterDuties (withinAssignment : Bool) (_ : WatersMatter) : Bool × Bool :=
  if withinAssignment then (true, true) else (false, false)

theorem assignedWaterRequiresOversightAndCoordination (matter : WatersMatter) :
    waterDuties true matter = (true, true) := rfl

example : waterDuties true .protection = (true, true) := rfl
example : waterDuties false .management ≠ (true, true) := by decide
```

</details>

> 第十一条　羊卓雍错水域及主要入湖河流的水体水质按照不低于国家《地表水环境质量标准》Ⅱ类标准的目标采取保护和污染防治措施。

[第 11 条 · 地表水保护目标 · 查看 Lean 形式化](山南市羊卓雍错保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地表水保护目标。羊卓雍错和主要入湖河流的目标为Ⅱ类或更优，水质类别数字越小表示质量越高。 -/
def meetsWaterQualityTarget (qualityClass : Nat) : Bool :=
  decide (1 ≤ qualityClass ∧ qualityClass ≤ 2)

theorem classTwoMeetsTarget : meetsWaterQualityTarget 2 = true := by decide

example : meetsWaterQualityTarget 1 = true := by decide
example : meetsWaterQualityTarget 3 = false := by decide
```

</details>

> 第三十八条　本条例中“以上”“以下”均含本数。

[第 38 条 · 以上与以下的边界 · 查看 Lean 形式化](山南市羊卓雍错保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以上与以下的边界。以上和以下均含基准数。 -/
def atOrAbove (value threshold : Nat) : Bool := decide (threshold ≤ value)
def atOrBelow (value threshold : Nat) : Bool := decide (value ≤ threshold)

theorem thresholdIncludedInBoth (threshold : Nat) :
    atOrAbove threshold threshold = true ∧ atOrBelow threshold threshold = true := by
  simp [atOrAbove, atOrBelow]

example : atOrAbove 5 5 = true := by decide
example : atOrBelow 6 5 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [山南市城乡社区治理促进条例](原文/山南市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [4](山南市城乡社区治理促进条例.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 义务](行为规范001.lean#L46) · [12](山南市城乡社区治理促进条例.lean#L26) · [13](山南市城乡社区治理促进条例.lean#L42) · [第 14 条 · 并列四项任务](条文补录1101.lean#L13) · [第 15 条 · 各级职责](条文补录701.lean#L27) · [第 16 条 · 并列四项任务](条文补录1101.lean#L26) · [第 17 条 · 并列四项任务](条文补录1101.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L50) · [19](山南市城乡社区治理促进条例.lean#L56) · [第 20 条 · 义务](行为规范001.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L58) · [第 22 条 · 义务](行为规范001.lean#L62) · [23](山南市城乡社区治理促进条例.lean#L71) · [24](山南市城乡社区治理促进条例.lean#L85) · [第 25 条 · 并列三项任务](条文补录1101.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L66) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L70) · [第 29 条 · 及时办理](条文补录1201.lean#L13) · [第 30 条 · 法律法规转致](条文补录1001.lean#L39) · [第 31 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 33 条 · 何时开始施行](条文补录001.lean#L40) |
| [山南市城乡绿化条例](原文/山南市城乡绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88) | 48 | [1](山南市城乡绿化条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [3](山南市城乡绿化条例.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 7 条 · 各级职责](条文补录701.lean#L53) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 组织实施主体](条文补录2201.lean#L12) · [第 11 条 · 加强工作](条文补录1701.lean#L38) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 并列两项任务](条文补录1101.lean#L65) · [第 15 条 · 标准规范核对](条文补录1401.lean#L13) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 17 条 · 标准规范核对](条文补录1401.lean#L26) · [第 18 条 · 加强工作](条文补录1701.lean#L51) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 鼓励事项](条文补录1501.lean#L40) · [第 21 条 · 数量下限](条文补录101.lean#L28) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 必经手续要求](条文补录3501.lean#L13) · [第 24 条 · 并列行为核对](条文补录2301.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L77) · [第 26 条 · 条件义务](条文补录401.lean#L15) · [第 27 条 · 普遍禁止](条文补录701.lean#L66) · [第 28 条 · 禁止行为](条文补录001.lean#L53) · [第 29 条 · 办理程度核对](条文补录2501.lean#L13) · [第 30 条 · 鼓励事项](条文补录1501.lean#L54) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 32 条 · 健全或完善事项](条文补录1601.lean#L38) · [33](山南市城乡绿化条例.lean#L40) · [第 34 条 · 义务](行为规范001.lean#L81) · [第 35 条 · 规定要求核对](条文补录1401.lean#L39) · [第 36 条 · 义务](行为规范001.lean#L85) · [第 37 条 · 条件义务](条文补录401.lean#L28) · [第 38 条 · 责令事项核对](条文补录2601.lean#L12) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 41 条 · 罚款区间](数值规则.lean#L24) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 43 条 · 倍数罚款](条文补录101.lean#L40) · [第 44 条 · 倍数罚款](条文补录101.lean#L54) · [第 45 条 · 倍数罚款](条文补录101.lean#L68) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 48 条 · 何时开始施行](条文补录001.lean#L74) |
| [山南市城市建设管理条例](原文/山南市城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L92) · [8](山南市城市建设管理条例.lean#L11) · [第 9 条 · 组织实施主体](条文补录2201.lean#L25) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 及时办理](条文补录1201.lean#L26) · [第 13 条 · 数量上限](条文补录101.lean#L82) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 15 条 · 分项义务](条文补录301.lean#L47) · [第 16 条 · 禁止行为](条文补录001.lean#L87) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 禁止](行为规范001.lean#L96) · [第 19 条 · 标准规范核对](条文补录1401.lean#L52) · [第 20 条 · 标准规范核对](条文补录1401.lean#L65) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 普遍禁止](条文补录701.lean#L79) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 24 条 · 禁止](行为规范001.lean#L100) · [第 25 条 · 组织实施主体](条文补录2201.lean#L38) · [第 26 条 · 分项义务](条文补录301.lean#L69) · [第 27 条 · 普遍义务](条文补录701.lean#L92) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 30 条 · 并列两项任务](条文补录1101.lean#L91) · [第 31 条 · 义务](行为规范001.lean#L104) · [第 32 条 · 义务](行为规范001.lean#L108) · [第 33 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 34 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 35 条 · 并列三项任务](条文补录1101.lean#L104) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 37 条 · 分句条件义务](条文补录601.lean#L27) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 39 条 · 分项义务](条文补录301.lean#L89) · [第 40 条 · 加强工作](条文补录1701.lean#L77) · [第 41 条 · 禁止行为](条文补录001.lean#L106) · [第 42 条 · 明确事项核对](条文补录3001.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L112) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 45 条 · 罚款区间](条文补录001.lean#L126) · [第 46 条 · 罚款区间](条文补录001.lean#L140) · [第 47 条 · 罚款区间](数值规则.lean#L43) · [第 48 条 · 罚款区间](条文补录001.lean#L153) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 50 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 51 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 52 条 · 何时开始施行](条文补录001.lean#L166) |
| [山南市实施河长制湖长制条例](原文/山南市实施河长制湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 6 条 · 分项义务](条文补录301.lean#L108) · [第 7 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 8 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 11 条 · 如实提供](条文补录1201.lean#L52) · [12](山南市实施河长制湖长制条例.lean#L11) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 14 条 · 分项义务](条文补录301.lean#L129) · [第 15 条 · 义务](行为规范001.lean#L119) · [第 16 条 · 周期办理](条文补录1201.lean#L65) · [第 17 条 · 义务](行为规范001.lean#L123) · [第 18 条 · 义务](行为规范001.lean#L127) · [第 19 条 · 义务](行为规范001.lean#L131) · [第 20 条 · 义务](行为规范001.lean#L135) · [第 21 条 · 义务](行为规范001.lean#L139) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 各级职责](条文补录701.lean#L105) · [第 25 条 · 按项核对择一事由](条文补录9301.lean#L12) · [第 26 条 · 任一情形](条文补录001.lean#L179) · [第 27 条 · 公示公开要求](条文补录2401.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L196) |
| [山南市文化旅游融合发展促进条例](原文/山南市文化旅游融合发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L152) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 10 条 · 会同办理](条文补录1201.lean#L78) · [11](山南市文化旅游融合发展促进条例.lean#L11) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 鼓励事项](条文补录1501.lean#L82) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 并列两项任务](条文补录1101.lean#L117) · [第 16 条 · 加强工作](条文补录1701.lean#L103) · [第 17 条 · 层级履行核对](条文补录4701.lean#L28) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 层级履行核对](条文补录4701.lean#L73) · [第 22 条 · 统筹推进职责核对](条文补录2801.lean#L13) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 24 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 26 条 · 并列三项任务](条文补录1101.lean#L130) · [第 27 条 · 并列三项任务](条文补录1101.lean#L143) · [第 28 条 · 并列三项任务](条文补录1101.lean#L156) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 30 条 · 会同办理](条文补录1201.lean#L104) · [第 31 条 · 加强工作](条文补录1701.lean#L116) · [第 32 条 · 并列行为核对](条文补录2301.lean#L26) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 35 条 · 禁止行为](条文补录001.lean#L209) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L12) · [40](施行日期.lean#L1) |
| [山南市文明行为促进条例](原文/山南市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L168) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 6 条 · 鼓励事项](条文补录1501.lean#L96) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L146) · [第 11 条 · 义务](行为规范001.lean#L150) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 20 条 · 办理程度核对](条文补录2501.lean#L65) · [第 21 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 22 条 · 组织开展活动](条文补录1701.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L154) · [24](山南市文明行为促进条例.lean#L11) · [第 25 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 26 条 · 并列两项任务](条文补录1101.lean#L169) · [第 27 条 · 支持职责核对](条文补录2801.lean#L39) · [第 28 条 · 条件许可行为](条文补录901.lean#L12) · [第 29 条 · 并列四项任务](条文补录1101.lean#L182) · [第 30 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 31 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [32](山南市文明行为促进条例.lean#L33) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 35 条 · 何时开始施行](条文补录001.lean#L230) |
| [山南市沙棘林保护条例](原文/山南市沙棘林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5) | 14 | [1](山南市沙棘林保护条例.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 并列行为核对](条文补录2301.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 分项义务](条文补录301.lean#L184) · [9](山南市沙棘林保护条例.lean#L26) · [10](山南市沙棘林保护条例.lean#L41) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 12 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 13 条 · 倍数罚款](条文补录101.lean#L95) · [第 14 条 · 何时开始施行](条文补录001.lean#L243) |
| [山南市砂石料开采管理条例](原文/山南市砂石料开采管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [4](山南市砂石料开采管理条例.lean#L11) · [第 5 条 · 并列原则核对](条文补录1401.lean#L78) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 规划方案核对](条文补录1401.lean#L91) · [第 8 条 · 决定审批主体](条文补录2201.lean#L51) · [第 9 条 · 全部条件](条文补录001.lean#L256) · [第 10 条 · 全部条件](条文补录001.lean#L273) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 13 条 · 任一情形](条文补录001.lean#L289) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 15 条 · 办理管理主体](条文补录2201.lean#L64) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 19 条 · 期限余量](数值规则.lean#L56) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 分项义务](条文补录301.lean#L207) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 24 条 · 日数余量](条文补录001.lean#L306) · [第 25 条 · 分项义务](条文补录301.lean#L228) · [第 26 条 · 日数余量](条文补录001.lean#L321) · [第 27 条 · 普遍禁止](条文补录701.lean#L131) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 30 条 · 条件义务](条文补录401.lean#L54) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 义务](行为规范001.lean#L161) · [第 33 条 · 适用语境与行使权利](条文补录14402.lean#L28) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 35 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 36 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 37 条 · 罚款上限](条文补录101.lean#L110) · [第 38 条 · 罚款上限](条文补录101.lean#L121) · [第 39 条 · 罚款上限](条文补录101.lean#L133) · [第 40 条 · 罚款上限](条文补录101.lean#L144) · [41](山南市砂石料开采管理条例.lean#L32) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 43 条 · 法律法规转致](条文补录1001.lean#L91) · [第 44 条 · 何时开始施行](条文补录001.lean#L336) |
| [山南市立法条例](原文/山南市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 5 条 · 可选办理事项与权限核对](条文补录9801.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L168) · [第 7 条 · 义务](行为规范001.lean#L172) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 13 条 · 直接负责事项](条文补录801.lean#L101) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 20 条 · 派员职责核对](条文补录2801.lean#L65) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 24 条 · 书面方式](条文补录1201.lean#L156) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 26 条 · 过半数](条文补录101.lean#L155) · [第 27 条 · 条件许可行为](条文补录901.lean#L25) · [第 28 条 · 条件义务](条文补录401.lean#L67) · [第 29 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L38) · [第 32 条 · 过半数](条文补录101.lean#L168) · [第 33 条 · 派员职责核对](条文补录2801.lean#L78) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 35 条 · 条件义务](条文补录401.lean#L80) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 37 条 · 阶段义务](条文补录501.lean#L41) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [39](山南市立法条例.lean#L13) · [第 40 条 · 报告报送要求](条文补录2401.lean#L24) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 44 条 · 过半数](条文补录101.lean#L184) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 46 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 47 条 · 可选办理方式](条文补录3101.lean#L54) · [第 48 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 49 条 · 决定审批主体](条文补录2201.lean#L77) · [第 50 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 52 条 · 阶段义务](条文补录501.lean#L54) · [第 53 条 · 条件义务](条文补录401.lean#L93) · [第 54 条 · 适用语境与履行义务](条文补录14804.lean#L11) · [第 55 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 56 条 · 任一情形](条文补录001.lean#L349) · [第 57 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 58 条 · 主体许可行为](条文补录901.lean#L51) · [第 59 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 60 条 · 全体过半数核对](条文补录14802.lean#L12) · [第 61 条 · 并列行为核对](条文补录2301.lean#L54) · [第 62 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 63 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 64 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 65 条 · 条件义务](条文补录401.lean#L106) · [第 66 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 67 条 · 条件义务](条文补录401.lean#L119) · [第 68 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 69 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 70 条 · 登记备案要求](条文补录2401.lean#L37) · [第 71 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 72 条 · 明确事项核对](条文补录3001.lean#L25) · [第 73 条 · 主体许可行为](条文补录901.lean#L64) · [第 74 条 · 主体许可行为](条文补录901.lean#L77) · [第 75 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L9) · [第 76 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 77 条 · 日数余量](条文补录001.lean#L365) · [第 78 条 · 通知告知要求](条文补录2401.lean#L50) · [第 79 条 · 制定编制主体](条文补录2201.lean#L90) · [第 80 条 · 何时开始施行](条文补录001.lean#L379) |
| [山南市红色文化资源保护利用条例](原文/山南市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L249) · [3](山南市红色文化资源保护利用条例.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 7 条 · 村居委员会职责](条文补录701.lean#L144) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L103) · [第 10 条 · 加强工作](条文补录1701.lean#L142) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 会同办理](条文补录1201.lean#L169) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 16 条 · 及时办理](条文补录1201.lean#L182) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 19 条 · 立即办理](条文补录1201.lean#L195) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 22 条 · 分项义务](条文补录301.lean#L265) · [第 23 条 · 分项禁止](条文补录301.lean#L285) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 层级履行核对](条文补录4701.lean#L118) · [第 26 条 · 会同办理](条文补录1201.lean#L208) · [第 27 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 28 条 · 及时办理](条文补录1201.lean#L221) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 34 条 · 罚款区间](条文补录001.lean#L392) · [第 35 条 · 罚款区间](数值规则.lean#L71) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 39 条 · 何时开始施行](条文补录001.lean#L409) |
| [山南市羊卓雍错保护条例](原文/山南市羊卓雍错保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [6](山南市羊卓雍错保护条例.lean#L11) · [第 7 条 · 职责分工事项](条文补录801.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L179) · [第 9 条 · 办理程度核对](条文补录2501.lean#L91) · [第 10 条 · 禁止行为](条文补录001.lean#L422) · [11](山南市羊卓雍错保护条例.lean#L28) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 13 条 · 层级履行核对](条文补录4701.lean#L133) · [第 14 条 · 层级履行核对](条文补录4701.lean#L148) · [第 15 条 · 层级履行核对](条文补录4701.lean#L163) · [第 16 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 17 条 · 及时办理](条文补录1201.lean#L234) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 19 条 · 禁止行为](条文补录001.lean#L441) · [第 20 条 · 并列三项任务](条文补录1101.lean#L195) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 23 条 · 禁止行为](条文补录001.lean#L459) · [第 24 条 · 加强工作](条文补录1701.lean#L155) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 28 条 · 分句条件义务](条文补录601.lean#L105) · [第 29 条 · 各级职责](条文补录701.lean#L157) · [第 30 条 · 罚款区间](条文补录001.lean#L475) · [第 31 条 · 罚款区间](条文补录001.lean#L488) · [第 32 条 · 罚款区间](条文补录001.lean#L501) · [第 33 条 · 罚款区间](条文补录001.lean#L514) · [第 34 条 · 罚款区间](数值规则.lean#L84) · [第 35 条 · 罚款区间](条文补录001.lean#L527) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 37 条 · 已有规定转致核对](条文补录3301.lean#L82) · [38](山南市羊卓雍错保护条例.lean#L41) · [第 39 条 · 何时开始施行](条文补录001.lean#L543) |
| [山南市农牧区人居环境治理条例](原文/山南市农牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 直接负责事项](条文补录801.lean#L26) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 普遍禁止](条文补录701.lean#L14) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L24) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 20 条 · 法律法规转致](条文补录1001.lean#L13) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 22 条 · 何时开始施行](条文补录001.lean#L14) |
| [山南市发挥村规民约和居民公约基层治理作用若干规定](原文/山南市发挥村规民约和居民公约基层治理作用若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 3 条 · 过半数](条文补录101.lean#L13) · [第 4 条 · 期限余量](数值规则.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L35) · [第 9 条 · 义务](行为规范001.lean#L39) · [第 10 条 · 分句条件义务](条文补录601.lean#L14) · [第 11 条 · 何时开始施行](条文补录001.lean#L27) |
| [山南市雅鲁藏布江保护条例](原文/山南市雅鲁藏布江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 鼓励事项](条文补录1501.lean#L124) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 明示途径核对](条文补录2701.lean#L38) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 规划方案核对](条文补录1401.lean#L117) · [第 12 条 · 并列两项任务](条文补录1101.lean#L208) · [第 13 条 · 义务](行为规范001.lean#L186) · [第 14 条 · 加强工作](条文补录1701.lean#L181) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 16 条 · 组织活动](条文补录1701.lean#L194) · [第 17 条 · 办理程度核对](条文补录2501.lean#L117) · [第 18 条 · 并列两项任务](条文补录1101.lean#L221) · [第 19 条 · 办理程度核对](条文补录2501.lean#L130) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 22 条 · 加强工作](条文补录1701.lean#L207) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 24 条 · 明示途径核对](条文补录2701.lean#L51) · [第 25 条 · 加强工作](条文补录1701.lean#L220) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 27 条 · 并列三项任务](条文补录1101.lean#L234) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 29 条 · 并列三项任务](条文补录1101.lean#L247) · [第 30 条 · 适用语境与履行义务](条文补录14402.lean#L45) · [第 31 条 · 同句分段核对义务与禁止](条文补录14803.lean#L12) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 33 条 · 办理程度核对](条文补录2501.lean#L143) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 35 条 · 并列行为核对](条文补录2301.lean#L68) · [第 36 条 · 并列三项任务](条文补录1101.lean#L260) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 38 条 · 并列三项任务](条文补录1101.lean#L273) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 41 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 42 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 44 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 46 条 · 法律法规转致](条文补录1001.lean#L143) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 48 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 49 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 50 条 · 何时开始施行](条文补录001.lean#L556) |
| [山南市饮用水水源地保护条例](原文/山南市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L308) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 职责分工事项](条文补录801.lean#L161) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 并列两项任务](条文补录1101.lean#L286) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L178) · [第 14 条 · 禁止行为](条文补录001.lean#L569) · [第 15 条 · 分项禁止](条文补录301.lean#L324) · [第 16 条 · 分项禁止](条文补录301.lean#L348) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 18 条 · 并列三项任务](条文补录1101.lean#L299) · [第 19 条 · 组织活动](条文补录1701.lean#L233) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 21 条 · 义务](行为规范001.lean#L193) · [第 22 条 · 义务](行为规范001.lean#L197) · [第 23 条 · 义务](行为规范001.lean#L201) · [第 24 条 · 义务](行为规范001.lean#L205) · [第 25 条 · 义务](行为规范001.lean#L209) · [第 26 条 · 义务](行为规范001.lean#L213) · [第 27 条 · 组织活动](条文补录1701.lean#L246) · [第 28 条 · 组织职责核对](条文补录2801.lean#L104) · [第 29 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 30 条 · 何时开始施行](条文补录001.lean#L585) |
