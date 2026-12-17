# 毕节市地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 20 件**　共归档 20 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 711 / 711 个可计条号，其中 692 条涉及具体规则，另有 19 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [毕节市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64)

索引公布日 2025-12-08，施行日 2026-01-01。

> 第四条　充分发挥毕节资源、人力和政策优势，主动融入长江经济带、粤港澳大湾区、成渝地区双城经济圈，推动基础设施互联互通、产业互补、市场融合、资源共享，全面提升集聚承载和辐射带动能力，促进全方位高质量发展。

[第 4 条 · 区域协作与发展 · 查看 Lean 形式化](毕节市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协作与发展。面向条文列名的区域，以基础设施互联互通、产业互补、市场融合和资源共享为协作方向。 -/
def listedRegionalCooperation (region direction : Nat) : Bool :=
  -- 区域依次为长江经济带、粤港澳大湾区、成渝地区双城经济圈。
  -- 方向依次为基础设施互联互通、产业互补、市场融合、资源共享。
  ((region == 1) || (region == 2) || (region == 3)) &&
    ((direction == 1) || (direction == 2) || (direction == 3) || (direction == 4))

theorem greaterBayAreaResourceSharingListed : listedRegionalCooperation 2 4 = true := rfl

example : listedRegionalCooperation 3 1 = true := rfl
example : listedRegionalCooperation 4 1 = false := rfl
```

</details>

### [毕节市体育设施建设和管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec)

索引公布日 2024-11-20，施行日 2025-01-01。

> 第二十六条　高危险性体育项目设施的建设和管理按照国家有关规定执行。

[第 26 条 · 高危险性体育项目设施的建设和管理 · 查看 Lean 形式化](毕节市体育设施建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高危险性体育项目设施的建设和管理。该类设施在建设和管理两方面均按国家有关规定执行。 -/
inductive FacilityActivity where
  | construction
  | management
  | use

def article26RefersToNationalRules
    (highRiskSportFacility : Bool) (activity : FacilityActivity) : Bool :=
  match activity with
  | .construction | .management => highRiskSportFacility
  | .use => false

theorem highRiskFacilityConstructionAndManagementFollowNationalRules :
    article26RefersToNationalRules true .construction = true ∧
    article26RefersToNationalRules true .management = true :=
  ⟨rfl, rfl⟩

example : article26RefersToNationalRules true .management = true := rfl
example : article26RefersToNationalRules false .construction = false := rfl
example : article26RefersToNationalRules true .use = false := rfl
```

</details>

### [毕节市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](毕节市地方立法条例.lean#L13)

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

### [毕节市城市公园和广场管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1)

索引公布日 2025-10-15，施行日 2026-01-01。

> 第三条　本条例所称城市公园，是指城市内具备园林景观和服务设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和应急避难等功能，向公众开放的场所，包括利用公园绿地建设的公园和其他纳入城市公园名录的公园。
> 本条例所称城市广场，是指城市内具有一定绿地规模、配置一定公共设施和景观设施，供公众游憩或者进行纪念、集会、应急避难等公共活动的开放性空间。

[第 3 条 · 城市公园与广场定义 · 查看 Lean 形式化](毕节市城市公园和广场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公园与广场定义。公园须在城市内向公众开放，具备园林景观、服务设施和所列功能，并以公园绿地建设或另纳入名录。 -/
def isUrbanPark (city publicAccess landscape facilities functions parkGreenSpace listed : Bool) : Bool := city && publicAccess && landscape && facilities && functions && (parkGreenSpace || listed)
theorem isUrbanParkRule : isUrbanPark true true true true true false true = true := by decide
example : isUrbanPark true true true true true false true = true := by decide
example : isUrbanPark true true true false true true false = false := by decide
```

</details>

> 第二十二条　城市公园和广场内禁止车辆进入停车场以外的区域，但下列车辆除外：
> （一）残疾人轮椅车、儿童车等专用的非机动车；
> （二）城市公园和广场内专用观光车辆；
> （三）执行任务的公安、城市管理、消防、救护、抢险等特种车辆以及电力、水务、通信、养护、施工等作业车辆；
> （四）设有绿道的城市公园和广场允许通行的非机动车。
> 除执行紧急任务的车辆外，准许进入城市公园和广场的车辆，应当按照规定的速度和路线行驶，在指定的地点停放。

[第 22 条 · 停车场外车辆通行 · 查看 Lean 形式化](毕节市城市公园和广场管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场外车辆通行。停车场外须属于专用非机动车、专用观光车辆、执行任务或作业的所列车辆、或获准在有绿道区域通行的非机动车。 -/
def parkVehicleEntry (parkingArea specialNonMotor sightseeing assignedVehicle greenwayAllowed : Bool) : Bool := parkingArea || specialNonMotor || sightseeing || assignedVehicle || greenwayAllowed
theorem parkVehicleEntryRule : parkVehicleEntry false false true false false = true := by decide
example : parkVehicleEntry false false true false false = true := by decide
example : parkVehicleEntry false false false false false = false := by decide
```

</details>

> 第二十七条　本条例自2026年1月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [毕节市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第七条　鼓励和支持城市园林绿化科学研究，加强植物物种保育，加大对珍稀、濒危植物的保护，促进植物品种优良化和生态资源多样化，推广城市园林绿化绿色防控技术，推进城市园林绿化科技成果转化应用。

[第 7 条 · 园林绿化科研与成果应用 · 查看 Lean 形式化](毕节市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园林绿化科研与成果应用。将城市园林绿化科学研究、科技成果转化应用分别建模为条文明确支持或推进的事项。 -/
def listedGardenResearchMeasure (urbanLandscaping research applicationOfResults : Bool) : Bool :=
  urbanLandscaping && (research || applicationOfResults)

theorem applicationOfResearchResultsListed : listedGardenResearchMeasure true false true = true := rfl

example : listedGardenResearchMeasure true true false = true := rfl
example : listedGardenResearchMeasure false true true = false := rfl
```

</details>

> 第二十四条　城市园林绿地养护和管理责任按照下列规定确定：
> （一）公园绿地、广场绿地、防护绿地和道路绿地等公共绿地由城市园林绿化主管部门负责；
> （二）机关、团体、企事业单位附属绿地和自建的防护绿地由本单位负责；
> （三）居住区内依法属于业主所有的绿地，由业主或者业主委托的物业服务企业负责；
> （四）生产绿地由其经营单位负责；
> （五）建设工程范围内保留的绿地，在建设期间由建设单位负责；
> （六）责任不明确的绿地由城市园林绿化主管部门负责；
> （七）法律、法规对城市园林绿地保护和管理责任另有规定的，从其规定。

[第 24 条 · 城市园林绿地养护和管理责任 · 查看 Lean 形式化](毕节市城市园林绿化条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市园林绿地养护和管理责任。法律法规另有规定时从其规定。通常情形按绿地分类分配责任，责任不明确时由城市园林绿化主管部门负责。 -/
inductive GreenSpace where
  | publicSpace | affiliatedOrSelfBuiltProtective | ownerHeldResidential
  | production | retainedDuringConstruction | unclear

inductive GreenSpaceManager where
  | greeningDepartment | affiliatedEntity | owner | entrustedPropertyService
  | operator | constructionEntity | accordingToOtherLaw
  deriving DecidableEq

def greenSpaceManager (otherLaw entrusted : Bool) (space : GreenSpace) : GreenSpaceManager :=
  if otherLaw then .accordingToOtherLaw
  else
    match space with
    | .publicSpace | .unclear => .greeningDepartment
    | .affiliatedOrSelfBuiltProtective => .affiliatedEntity
    | .ownerHeldResidential => if entrusted then .entrustedPropertyService else .owner
    | .production => .operator
    | .retainedDuringConstruction => .constructionEntity

theorem unclearResponsibilityFallsToGreeningDepartment (entrusted : Bool) :
    greenSpaceManager false entrusted .unclear = .greeningDepartment := rfl

example : greenSpaceManager false true .ownerHeldResidential = .entrustedPropertyService := rfl
example : greenSpaceManager true false .publicSpace ≠ .greeningDepartment := by decide
```

</details>

### [毕节市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十一条　倡导不食用狗、猫等未列入国家畜禽遗传资源目录的动物。

[第 11 条 · 饮食倡导 · 查看 Lean 形式化](毕节市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮食倡导。对未列入国家畜禽遗传资源目录的动物倡导不食用 -/
def discouragesConsumption (inNationalCatalogue : Bool) : Bool :=
  !inNationalCatalogue

theorem outside_catalogue_guidance :
    discouragesConsumption false = true := rfl

example : discouragesConsumption false = true := rfl
example : discouragesConsumption true = false := rfl
```

</details>

> 第十二条　培育、传承和弘扬以敬老爱幼、助残、家庭和睦、邻里互助为主要内容的家庭美德。
> 关爱空巢老人、留守儿童、困境儿童、残疾人。

[第 12 条 · 家庭美德与关爱对象 · 查看 Lean 形式化](毕节市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭美德与关爱对象。列举主要家庭美德和重点关爱群体 -/
inductive CommunityConcern where
  | respectForOlderPeopleAndChildren | disabilityAssistance | familyHarmony | neighborSupport
  | emptyNestOlderPeople | leftBehindChildren | childrenInDifficulty | peopleWithDisabilities
  | other

def promotesFamilyVirtue : CommunityConcern → Bool
  | .respectForOlderPeopleAndChildren | .disabilityAssistance | .familyHarmony | .neighborSupport => true
  | _ => false

def namesCareGroup : CommunityConcern → Bool
  | .emptyNestOlderPeople | .leftBehindChildren | .childrenInDifficulty | .peopleWithDisabilities => true
  | _ => false

theorem neighbor_support_and_left_behind_children :
    promotesFamilyVirtue .neighborSupport = true ∧ namesCareGroup .leftBehindChildren = true :=
  ⟨rfl, rfl⟩

example : namesCareGroup .peopleWithDisabilities = true := rfl
example : promotesFamilyVirtue .other = false := rfl
```

</details>

> 第十三条　在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩。
> 患有传染病时，配合相关检验、隔离治疗等措施，如实提供有关情况。
> 在车站、机场、医疗机构、学校、大型商场、娱乐场所等公共场所以及其他人员密集场所自觉佩戴口罩等防护用品。

[第 13 条 · 患者的配合及如实说明义务 · 查看 Lean 形式化](毕节市文明行为促进条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 患者的配合及如实说明义务。患有传染病时须配合相关依法实施的措施，并如实提供有关情况 -/
def infectiousDiseaseTruthfulCooperation (infectiousDiseasePatient applicableMeasures cooperation truthfulInformation : Bool) : Bool :=
  infectiousDiseasePatient && applicableMeasures && cooperation && truthfulInformation

theorem infectiousDiseaseTruthfulCooperationBoundary :
    infectiousDiseaseTruthfulCooperation true true true true = true ∧ infectiousDiseaseTruthfulCooperation true true true false = false := by decide

example : infectiousDiseaseTruthfulCooperation true true true true = true := by decide
example : infectiousDiseaseTruthfulCooperation true true true false = false := by decide
```

</details>

> 第十六条　定期开展环境卫生集中整治，村民委员会、居民委员会辖区内的国家机关、企业事业单位、社会团体、其他组织和个人积极参与环境卫生集中整治。

[第 16 条 · 环境卫生集中整治 · 查看 Lean 形式化](毕节市文明行为促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生集中整治。定期开展集中整治并由村委会或居委会辖区内所列主体积极参与 -/
inductive CleanupArea where
  | villageCommittee | residentsCommittee | other

inductive CleanupParticipant where
  | publicBody | enterpriseOrInstitution | socialGroup | otherOrganization | individual

def expectedToJoinCleanup (_ : CleanupParticipant) : CleanupArea → Bool
  | .villageCommittee | .residentsCommittee => true
  | .other => false

def meetsCleanupRule (regularlyOrganized allLocalParticipantsEngaged : Bool) : Bool :=
  regularlyOrganized && allLocalParticipantsEngaged

theorem resident_area_individual_participates :
    expectedToJoinCleanup .individual .residentsCommittee = true := rfl

example : meetsCleanupRule true true = true := rfl
example : meetsCleanupRule false true = false := rfl
```

</details>

> 第二十六条　重点治理在医疗机构焚烧纸钱、搭设灵堂、摆放花圈挽幛、悬挂横幅、违规停放遗体，以及其他扰乱医疗机构正常诊疗服务的行为。

[第 26 条 · 医疗机构秩序治理 · 查看 Lean 形式化](毕节市文明行为促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗机构秩序治理。识别列举的非诊疗行为和其他扰乱正常诊疗服务的行为 -/
inductive InstitutionConduct where
  | burningPaperMoney | settingUpMemorial | placingWreathsOrFuneralBanners
  | hangingBanners | improperlyKeepingBody | other

def priorityForOrderGovernance
    (atMedicalInstitution disruptsNormalService : Bool) (conduct : InstitutionConduct) : Bool :=
  match conduct with
  | .other => disruptsNormalService
  | _ => atMedicalInstitution

theorem institution_banner_is_governance_priority :
    priorityForOrderGovernance true false .hangingBanners = true := rfl

example : priorityForOrderGovernance true true .other = true := rfl
example : priorityForOrderGovernance true false .other = false := rfl
```

</details>

### [毕节市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74)

索引公布日 2023-10-13，施行日 2023-12-01。

> 第六条　县级以上人民政府通过特许经营、财政补贴、政府购买服务等多种方式，鼓励社会资本参与海绵城市建设和运营管理。

[第 6 条 · 社会资本参与 · 查看 Lean 形式化](毕节市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会资本参与。县级以上人民政府可通过特许经营、财政补贴、政府购买服务等方式鼓励社会资本参与建设或运营管理。 -/
def listedParticipationSupport (countyOrAbove privateCapital : Bool) (method activity : Nat) : Bool :=
  -- 方式依次为特许经营、财政补贴、政府购买服务，活动依次为建设、运营管理。
  countyOrAbove && privateCapital &&
    ((method == 1) || (method == 2) || (method == 3)) &&
    ((activity == 1) || (activity == 2))

theorem purchaseOfOperationServicesListed : listedParticipationSupport true true 3 2 = true := rfl

example : listedParticipationSupport true true 2 1 = true := rfl
example : listedParticipationSupport false true 3 2 = false := rfl
```

</details>

> 第二十八条　建设、勘察、设计、施工、监理、工程质量检测等单位违反本条例规定，依照有关法律、法规的规定由县级以上人民政府住房城乡建设主管部门记入建筑市场信用记录。

[第 28 条 · 建筑市场信用记录 · 查看 Lean 形式化](毕节市海绵城市建设管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场信用记录。涉及条文覆盖的单位违反条例，县级以上住房城乡建设主管部门依有关法律法规记入建筑市场信用记录。 -/
def recordBuildingMarketCredit
    (coveredEntity violation competentDepartment legalBasis : Bool) : Bool :=
  violation && coveredEntity && competentDepartment && legalBasis

theorem noEntryUnderArticleWithoutViolation (entity department basis : Bool) :
    recordBuildingMarketCredit entity false department basis = false := rfl

example : recordBuildingMarketCredit true true true true = true := rfl
example : recordBuildingMarketCredit true true true false = false := rfl
```

</details>

### [毕节市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3)

索引公布日 2024-11-20，施行日 2025-01-01。

> 第十五条　依法取得建筑物专有部分所有权的人为业主。
> 基于与建设单位之间的商品房买卖民事法律行为，已经合法占有建筑物专有部分，但尚未依法办理所有权登记的人，在物业管理活动中享有业主权利，承担业主义务。

[第 15 条 · 物业管理中的业主资格 · 查看 Lean 形式化](毕节市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理中的业主资格。区分依法取得专有部分所有权与基于商品房买卖合法占有但未登记的路径 -/
def treatedAsOwnerInManagement
    (lawfulExclusiveOwnership saleWithDeveloper lawfulPossession registered : Bool) : Bool :=
  lawfulExclusiveOwnership || (saleWithDeveloper && lawfulPossession && !registered)

theorem lawful_buyer_has_owner_rights_and_duties :
    treatedAsOwnerInManagement false true true false = true := rfl

example : treatedAsOwnerInManagement true false false true = true := rfl
example : treatedAsOwnerInManagement false true false false = false := rfl
```

</details>

> 第二十八条　物业服务人应当在物业管理区域内采取动态巡查、安装监控设备、设置警示标识等安全保障措施，防止从建筑物中抛掷物品或者从建筑物上坠落的物品造成他人损害。

[第 28 条 · 物业管理区域内警示标识 · 查看 Lean 形式化](毕节市物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域内警示标识。将物业服务人在物业管理区域内设置警示标识表达为本条列举的措施之一 -/
def hasListedWarningSignMeasure
    (isPropertyServiceProvider withinManagementArea warningSignInstalled : Bool) : Bool :=
  isPropertyServiceProvider && withinManagementArea && warningSignInstalled

theorem property_manager_signage_is_listed_measure :
    hasListedWarningSignMeasure true true true = true := rfl

example : hasListedWarningSignMeasure true true true = true := rfl
example : hasListedWarningSignMeasure true false true = false := rfl
```

</details>

### [毕节市献血条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8)

索引公布日 2021-12-09，施行日 2022-01-10。

> 第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，弘扬社会主义核心价值观，根据《中华人民共和国献血法》《贵州省献血条例》及有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](毕节市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。并列编码临床用血供需与安全、健康保障、人道主义和核心价值观。 -/
def donationObjectives (supply safety health humanitarian values : Bool) : Bool := supply && safety && health && humanitarian && values
theorem donationObjectivesRule : donationObjectives true true true true true = true := by decide
example : donationObjectives true true true true true = true := by decide
example : donationObjectives true false true true true = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内献血、采血、供血、用血、输血等活动及其管理工作。

[第 2 条 · 地域和事项适用 · 查看 Lean 形式化](毕节市献血条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项适用。在市域内且属于列举活动或其管理时适用条例。 -/
def donationScope (withinCity listedActivity relatedManagement : Bool) : Bool := withinCity && (listedActivity || relatedManagement)
theorem donationScopeRule : donationScope true false true = true := by decide
example : donationScope true false true = true := by decide
example : donationScope false true true = false := by decide
```

</details>

> 第八条　市、县级人民政府卫生行政主管部门监督管理本行政区域内的献血工作，确保血液质量及用血安全。
> 市、县级人民政府的献血办公室具体负责本行政区域内献血计划的实施及献血的组织、动员等日常管理工作。
> 各级红十字会依法参与、推动献血工作。

[第 8 条 · 行政主管职责 · 查看 Lean 形式化](毕节市献血条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政主管职责。市或县级献血办公室负责计划实施、组织动员的日常管理。 -/
def donationOfficeDuty (cityOffice countyOffice dailyManagement : Bool) : Bool := (cityOffice || countyOffice) && dailyManagement
theorem donationOfficeDutyRule : donationOfficeDuty false true true = true := by decide
example : donationOfficeDuty false true true = true := by decide
example : donationOfficeDuty true false false = false := by decide
```

</details>

> 第九条　国家机关、军队、社会团体、企业事业单位、村（居）民委员会，应当动员和组织本单位或者本居住区的健康适龄公民无偿献血。
> 现役军人献血的动员和组织办法，按照军队有关规定执行。

[第 9 条 · 组织动员 · 查看 Lean 形式化](毕节市献血条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织动员。列举单位动员和组织本单位或本居住区健康适龄公民，现役军人适用军队规定。 -/
def ordinaryMobilization (listedUnit affiliated healthyEligible activeDuty : Bool) : Bool := listedUnit && affiliated && healthyEligible && !activeDuty
theorem ordinaryMobilizationRule : ordinaryMobilization true true true false = true := by decide
example : ordinaryMobilization true true true false = true := by decide
example : ordinaryMobilization true true true true = false := by decide
```

</details>

> 第十三条　献血者献全血每次采集血液量一般为200毫升、300毫升，最多不得超过400毫升，两次采集间隔期不少于6个月。
> 捐献造血干细胞者，一次按捐献全血400毫升计算。
> 成分血的献血量、献血间隔时间按照国家有关规定执行。

[第 13 条 · 行政折算规则 · 查看 Lean 形式化](毕节市献血条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政折算规则。捐献造血干细胞的一次按捐献全血四百毫升计算 -/
def equivalentWholeBloodCredit (stemCellDonationCount : Nat) : Nat :=
  400 * stemCellDonationCount

theorem stemCellDonationAccountingBoundary :
    equivalentWholeBloodCredit 1 = 400 ∧ equivalentWholeBloodCredit 0 = 0 := by decide

example : equivalentWholeBloodCredit 2 = 800 := by decide
example : equivalentWholeBloodCredit 1 ≠ 399 := by decide
```

</details>

> 第十五条　享受优惠用血者临床用血后，凭无偿献血证、造血干细胞捐献者荣誉证书、献血者和用血者有效身份证件、亲属关系有效证明及医院收费票据、用血清单、居民基本医疗保险住院结算单、住院费用清单等在用血医疗机构或采供血机构办理报销临床用血费用。

[第 15 条 · 临床用血费用报销办理机关 · 查看 Lean 形式化](毕节市献血条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床用血费用报销办理机关。已临床用血的优惠用血者持所需材料可在用血医疗机构或采供血机构办理。 -/
def reimbursementVenue (eligible used documents usingInstitution bloodInstitution : Bool) : Bool := eligible && used && documents && (usingInstitution || bloodInstitution)
theorem reimbursementVenueRule : reimbursementVenue true true true false true = true := by decide
example : reimbursementVenue true true true false true = true := by decide
example : reimbursementVenue true true false true false = false := by decide
```

</details>

> 第十六条　临床用血费用主要用于血液采集、储存、分离、检验等工作，结余部分可以用于血站建设、采供血设备、耗材购置费用。

[第 16 条 · 结余费用用途 · 查看 Lean 形式化](毕节市献血条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 结余费用用途。结余可以用于血站建设、采供血设备或耗材购置。 -/
def surplusUse (surplus construction equipment consumables : Bool) : Bool := surplus && (construction || equipment || consumables)
theorem surplusUseRule : surplusUse true false true false = true := by decide
example : surplusUse true false true false = true := by decide
example : surplusUse false true true true = false := by decide
```

</details>

> 第十八条　医疗机构应当制定临床用血计划，制定年度用血计划，建立用血申请、审批、评价和公示制度，定期开展对医务人员的相关培训，加强临床用血管理，不得浪费和滥用血液。
> 医疗机构应当使用由卫生行政主管部门指定的血站提供的血液，结合临床用血需要自行储存适量血液，做到科学、合理、计划用血，积极推行成分输血，指导择期手术的患者自身储血，不得浪费和滥用血液。
> 医疗机构之间临床用血可以按照规定在保障安全基础上相互调节余缺，流转情况报市中心血站备案。

[第 18 条 · 用血流转备案 · 查看 Lean 形式化](毕节市献血条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用血流转备案。医疗机构之间发生临床用血流转，应报市中心血站备案。 -/
def transferFiling (clinicalTransfer centralBloodStation : Bool) : Bool := clinicalTransfer && centralBloodStation
theorem transferFilingRule : transferFiling true true = true := by decide
example : transferFiling true true = true := by decide
example : transferFiling true false = false := by decide
```

</details>

> 第十九条　符合下列情形之一的，县级以上人民政府、红十字会可以按照国家和省的有关规定给予表彰和奖励：
> （一）公民无偿献血量累计1000毫升以上或者捐献造血干细胞一次以上的；
> （二）在献血宣传、教育、组织动员以及采供血、临床用血工作中成绩显著的单位和个人；
> （三）对献血事业捐赠或者作出特殊贡献的单位和个人；
> （四）以其他形式为推动无偿献血事业作出突出贡献的。

[第 19 条 · 表彰适格情形 · 查看 Lean 形式化](毕节市献血条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰适格情形。抽象表示四项表彰事由中的任一项，具体表彰仍依有关规定。 -/
def awardGround (donorCriteria notableWork specialContribution otherOutstanding : Bool) : Bool := donorCriteria || notableWork || specialContribution || otherOutstanding
theorem awardGroundRule : awardGround false false false true = true := by decide
example : awardGround false false false true = true := by decide
example : awardGround false false false false = false := by decide
```

</details>

> 第二十条　献血者献血后，中心血站、中心血库应当依法颁发《无偿献血证》或建立献血者《电子献血证》，发给献血宣传品。
> 公民无偿献血、捐献造血干细胞的，每次可以享受3天休假，有关单位可以给予误餐、交通费等补贴，具体标准由市人民政府制定。

[第 20 条 · 献血证明及宣传品 · 查看 Lean 形式化](毕节市献血条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血证明及宣传品。献血后应颁发纸质证明或建立电子证明，并发给宣传品。 -/
def certificateAction (paper electronic materials : Bool) : Bool := (paper || electronic) && materials
theorem certificateActionRule : certificateAction false true true = true := by decide
example : certificateAction false true true = true := by decide
example : certificateAction true false false = false := by decide
```

</details>

> 第二十一条　在本市获得市级及以上无偿献血奉献奖、无偿捐献造血干细胞奖、无偿献血志愿服务奖的个人，可以凭相关证件在本市辖区内免费游览旅游景区等场所，到公立医疗机构就诊免交挂号费，免费乘坐城市公交。

[第 21 条 · 获奖个人优待地域与凭证 · 查看 Lean 形式化](毕节市献血条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获奖个人优待地域与凭证。在本市获得符合种类和级别的奖励者可持证在本市享受列举待遇。 -/
def localAwardBenefit (awardInCity eligibleAward credentials benefitInCity : Bool) : Bool := awardInCity && eligibleAward && credentials && benefitInCity
theorem localAwardBenefitRule : localAwardBenefit true true true true = true := by decide
example : localAwardBenefit true true true true = true := by decide
example : localAwardBenefit true true true false = false := by decide
```

</details>

> 第二十二条　本市大中专院校学生参加无偿献血或者成功捐献造血干细胞的，由市人民政府制定奖励办法给予奖励。

[第 22 条 · 大中专院校学生奖励 · 查看 Lean 形式化](毕节市献血条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大中专院校学生奖励。本市大中专院校学生参加无偿献血或成功捐献造血干细胞者适用市政府制定的奖励办法。 -/
def studentReward (localStudent donation successfulStemCellDonation : Bool) : Bool := localStudent && (donation || successfulStemCellDonation)
theorem studentRewardRule : studentReward true false true = true := by decide
example : studentReward true false true = true := by decide
example : studentReward false true false = false := by decide
```

</details>

> 第二十四条　使用虚假证明文件骗取无偿献血奖励和优惠待遇的，由原批准机关撤销相关荣誉、收回证书，追回其所获奖励及相关经济利益，并依法追究相关单位和个人的责任。

[第 24 条 · 骗取奖励和优待 · 查看 Lean 形式化](毕节市献血条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骗取奖励和优待。使用虚假证明骗取奖励、优待时由原批准机关负责撤销与追回。 -/
def fraudRecovery (falseDocuments obtainedBenefit originalAuthority : Bool) : Bool := falseDocuments && obtainedBenefit && originalAuthority
theorem fraudRecoveryRule : fraudRecovery true true true = true := by decide
example : fraudRecovery true true true = true := by decide
example : fraudRecovery true true false = false := by decide
```

</details>

> 第二十五条　相关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 25 条 · 行政处分 · 查看 Lean 形式化](毕节市献血条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分。存在所列失职行为且尚不构成犯罪时，对直接责任人员依法处分。 -/
def donationDiscipline (misconduct criminal direct : Bool) : Bool := misconduct && !criminal && direct
theorem donationDisciplineRule : donationDiscipline true false true = true := by decide
example : donationDiscipline true false true = true := by decide
example : donationDiscipline true true true = false := by decide
```

</details>

### [毕节市百里杜鹃风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第三条　风景名胜区坚持科学规划、统一管理，保护优先、绿色发展，尊重自然、永续利用的原则。

[第 3 条 · 风景区管理原则 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区管理原则。科学规划、统一管理、保护优先、绿色发展、尊重自然与永续利用并列。 -/
def scenicPrinciples (planning unified priority green nature sustained : Bool) : Bool := planning && unified && priority && green && nature && sustained
theorem scenicPrinciplesRule : scenicPrinciples true true true true true true = true := by decide
example : scenicPrinciples true true true true true true = true := by decide
example : scenicPrinciples true true false true true true = false := by decide
```

</details>

> 第四条　风景名胜区实行分区保护管理，划分为一级保护区、二级保护区、三级保护区。一级保护区：野生杜鹃群落集中，植被及自然生态系统保存完好，景观景点丰富的区域。二级保护区：一级保护区外野生杜鹃群落相对集中，植被保存完好，景观景点较丰富的区域。三级保护区：一级和二级保护区以外的区域。
> 前款规定区域的具体范围由市人民政府根据《百里杜鹃风景名胜区总体规划》划定并公布。

[第 4 条 · 保护区划定公布 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区划定公布。市政府依总体规划划定并公布三区具体范围。 -/
def zonePublication (cityGovernment followsPlan delineated published : Bool) : Bool := cityGovernment && followsPlan && delineated && published
theorem zonePublicationRule : zonePublication true true true true = true := by decide
example : zonePublication true true true true = true := by decide
example : zonePublication true true true false = false := by decide
```

</details>

> 第十六条　管委会设立风景名胜资源保护专项资金。
> 风景名胜资源保护专项资金通过门票收入、财政拨款、社会捐助、风景名胜资源有偿使用等渠道筹集。

[第 16 条 · 专项资金筹集 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金筹集。门票、拨款、社会捐助、资源有偿使用及其他渠道可用于筹集专项资金。 -/
def fundSource (ticket appropriation donations paidUse otherSource : Bool) : Bool := ticket || appropriation || donations || paidUse || otherSource
theorem fundSourceRule : fundSource false true false false false = true := by decide
example : fundSource false true false false false = true := by decide
example : fundSource false false false false false = false := by decide
```

</details>

> 第十九条　管委会应当建立健全风景名胜区保护制度，采取下列保护措施：
> （一）以界碑、标牌等方式设置风景名胜区范围保护标志，标明界区；
> （二）对杜鹃等古树、名木、珍稀树木进行调查、鉴定、分类、定级、登记、编号，建立档案，设立标志；
> （三）加强动植物病虫害防治和保护工作，禁止引入有害外来物种，维护生态平衡；
> （四）对天坑溶洞、奇峰异石、草原、石雕石刻等建立档案，设立标志；
> （五）对一级保护区景点实行定期封闭、轮流开放；
> （六）法律、法规规定的其他保护措施。

[第 19 条 · 范围标识 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围标识。管委会须通过界碑、标牌等方式设置保护标志标明界区。 -/
def boundaryMarking (boundaryStone sign otherMarker indicatesBoundary : Bool) : Bool := (boundaryStone || sign || otherMarker) && indicatesBoundary
theorem boundaryMarkingRule : boundaryMarking false true false true = true := by decide
example : boundaryMarking false true false true = true := by decide
example : boundaryMarking true false false false = false := by decide
```

</details>

> 第二十一条　二级保护区内，除遵守本条例第二十条规定外，禁止建设畜禽、水产养殖场所，敞养、放养畜禽；限制非游览性的机动交通工具进入；限制建设与风景名胜资源保护、参观游览无关的建筑物、构筑物及设施。

[第 21 条 · 二级保护区机动车进入 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二级保护区机动车进入。二级保护区适用非游览性机动交通工具进入限制。 -/
def vehicleEntryRestriction (secondLevel motorized sightseeing : Bool) : Bool := secondLevel && motorized && !sightseeing
theorem vehicleEntryRestrictionRule : vehicleEntryRestriction true true false = true := by decide
example : vehicleEntryRestriction true true false = true := by decide
example : vehicleEntryRestriction true true true = false := by decide
```

</details>

> 第二十五条　管委会应当开展生物多样性调查，编制风景名胜区生物物种名录，加强杜鹃及其他生物物种资源保护，倡导和鼓励社会资本参与生物物种资源培育研究。

[第 25 条 · 物种名录编制 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物种名录编制。名录编制属于管委会在景区开展的保护职责。 -/
def speciesInventoryDuty (committee scenicArea inventory : Bool) : Bool := committee && scenicArea && inventory
theorem speciesInventoryDutyRule : speciesInventoryDuty true true true = true := by decide
example : speciesInventoryDuty true true true = true := by decide
example : speciesInventoryDuty false true true = false := by decide
```

</details>

> 第二十六条　需要进入特定区域从事科研活动的单位和个人，应当经管委会批准同意后，并由管委会派专人陪同方可进入。
> 因教学、科研需要在风景名胜区内采集物种标本或者繁殖材料的，应当经管委会批准后，按照规定在指定地点限量采集。

[第 26 条 · 科研进入特定区域的审批 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研进入特定区域的审批。科研人员进入特定区域须经管委会批准，并由管委会派专人陪同。 -/
def researchAdmission (approved accompanied : Bool) : Bool := approved && accompanied
theorem researchAdmissionRule : researchAdmission true true = true := by decide
example : researchAdmission true true = true := by decide
example : researchAdmission true false = false := by decide
```

</details>

> 第三十六条　管委会领导干部实行自然资源资产和生态环境离任审计制度。造成自然资源严重损失和生态环境严重破坏的，实行终身责任追究。

[第 36 条 · 离任审计与终身责任 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离任审计与终身责任。离任审计适用于管委会领导干部。 -/
def departureAudit (committeeLeader leavingOffice : Bool) : Bool := committeeLeader && leavingOffice
theorem departureAuditRule : departureAudit true true = true := by decide
example : departureAudit true true = true := by decide
example : departureAudit false true = false := by decide
```

</details>

> 第四十一条　伪造、变造、倒卖风景名胜区门票的，由管委会责令停止违法行为，没收违法所得，并由公安机关依法予以处罚。

[第 41 条 · 门票违法行政处理 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门票违法行政处理。伪造、变造或倒卖门票，由管委会责令停止并没收违法所得，同时由公安机关依法处罚。 -/
def ticketEnforcement (forged altered resold : Bool) : Bool := forged || altered || resold
theorem ticketEnforcementRule : ticketEnforcement false true false = true := by decide
example : ticketEnforcement false true false = true := by decide
example : ticketEnforcement false false false = false := by decide
```

</details>

> 第四十二条　对风景名胜区负有监督管理职责的单位及其工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 42 条 · 行政处分 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分。存在所列失职行为且尚不构成犯罪时，对直接责任人员依法处分。 -/
def scenicDiscipline (misconduct criminal direct : Bool) : Bool := misconduct && !criminal && direct
theorem scenicDisciplineRule : scenicDiscipline true false true = true := by decide
example : scenicDiscipline true false true = true := by decide
example : scenicDiscipline true true true = false := by decide
```

</details>

> 第四十四条　本条例自2018年12月1日起施行。

[第 44 条 · 何时开始施行 · 查看 Lean 形式化](毕节市百里杜鹃风景名胜区条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日整数表示日期，施行起点为2018年12月1日。 -/
def scenicCommencement (date : Nat) : Bool := decide (20181201 ≤ date)
theorem scenicCommencementRule : scenicCommencement 20181201 = true := by decide
example : scenicCommencement 20181201 = true := by decide
example : scenicCommencement 20181130 = false := by decide
```

</details>

### [毕节市织金古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二十四条　织金县人民政府应当定期发布织金古城内鼓励类、限制类和禁止类的经营项目目录，引导织金古城业态合理布局，给予鼓励类项目相应的政策扶持或资金支持。

[第 24 条 · 经营目录发布和鼓励类支持 · 查看 Lean 形式化](毕节市织金古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营目录发布和鼓励类支持。织金县人民政府定期发布三类经营项目目录并引导业态布局，鼓励类享受政策扶持或资金支持 -/
inductive ProjectClass where
  | encouraged | restricted | prohibited

def meetsDirectoryDuty
    (regularPublication encouragesListed restrictionsListed prohibitionsListed guidesLayout : Bool) : Bool :=
  regularPublication && encouragesListed && restrictionsListed && prohibitionsListed && guidesLayout

def meetsProjectSupportDuty
    (projectClass : ProjectClass) (policySupport fundingSupport : Bool) : Bool :=
  match projectClass with
  | .encouraged => policySupport || fundingSupport
  | .restricted | .prohibited => true

theorem encouraged_projects_require_one_form_of_support (policy funding : Bool) :
    meetsProjectSupportDuty .encouraged policy funding = true ↔
      policy = true ∨ funding = true := by
  cases policy <;> cases funding <;> decide

example : meetsProjectSupportDuty .encouraged false true = true := rfl
example : meetsProjectSupportDuty .encouraged false false = false := rfl
```

</details>

### [毕节市院前医疗急救条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96)

索引公布日 2023-08-21，施行日 2023-10-01。

> 第一条　为了加强和规范院前医疗急救活动，提高院前医疗急救的能力和水平，保障公民的生命安全和身体健康，根据有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。编码规范急救活动、提升急救能力水平、保障生命安全和身体健康的并列目的。 -/
def emergencyObjectives (regulation capability life health : Bool) : Bool := regulation && capability && life && health
theorem emergencyObjectivesRule : emergencyObjectives true true true true = true := by decide
example : emergencyObjectives true true true true = true := by decide
example : emergencyObjectives true true true false = false := by decide
```

</details>

> 第三条　院前医疗急救应当坚持生命至上的原则，坚持就近、就急、就专科和尊重患者及家属意愿的原则，建立政府主导、统筹规划、统一管理、社会协同的机制。

[第 3 条 · 急救治理机制 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救治理机制。政府主导、统筹规划、统一管理和社会协同并列。 -/
def emergencyGovernance (government planning unified social : Bool) : Bool := government && planning && unified && social
theorem emergencyGovernanceRule : emergencyGovernance true true true true = true := by decide
example : emergencyGovernance true true true true = true := by decide
example : emergencyGovernance true false true true = false := by decide
```

</details>

> 第十二条　院前医疗急救以急救中心为主体，与急救网络医疗机构组成院前医疗急救网络共同实施。
> 急救中心接到急救呼叫电话，应当在接听完呼叫信息后1分钟内，按照急救原则向急救网络医疗机构发出调度指令。
> 急救中心应当配备经过专业培训的调度员，在院前医疗急救人员到达前，适时对患者或者现场其他人员给予必要的远程急救指导。

[第 12 条 · 调度时限 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调度时限。从接听完呼叫信息起到发出调度指令不得超过一分钟。 -/
def dispatchDeadline (elapsedSeconds : Nat) : Bool := decide (elapsedSeconds ≤ 60)
theorem dispatchDeadlineRule : dispatchDeadline 60 = true := by decide
example : dispatchDeadline 60 = true := by decide
example : dispatchDeadline 61 = false := by decide
```

</details>

> 第十五条　患者或者其家属要求送往其指定医疗机构的，院前医疗急救人员应当告知可能存在的风险。患者或者其家属仍然坚持的，院前医疗急救人员可以将患者送往其指定的医疗机构，并向急救中心报告，急救中心应当记录并保存相关信息。但是，有下列情形之一的，仍应当执行调度指令：
> （一）患者伤病情危急或者有生命危险；
> （二）患者或者其家属指定的医疗机构不具备相应的救治条件或者能力；
> （三）患者或者其家属指定的医疗机构与急救现场路程距离较远，可能影响急救效果；
> （四）因应对突发事件由政府统一指定医疗机构；
> （五）依法需要对患者实施隔离治疗；
> （六）法律、法规规定的其他情形。

[第 15 条 · 记录职责 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 记录职责。在可按指定机构送达并向急救中心报告的分支，急救中心须记录并保存相关信息。 -/
def dispatchRecords (recorded preserved : Bool) : Bool := recorded && preserved
theorem dispatchRecordsRule : dispatchRecords true true = true := by decide
example : dispatchRecords true true = true := by decide
example : dispatchRecords true false = false := by decide
```

</details>

> 第十七条　急救网络医疗机构应当按照院内急诊分级救治规定，根据患者伤病情紧急和严重程度决定救治先后次序，并按照先救治、后收费的原则对患者进行规范化救治，不得拒绝、推诿或者拖延。

[第 17 条 · 费用次序 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用次序。急救网络医疗机构遵守先救治、后收费原则。 -/
def chargeOrder (treatmentOrder chargeOrder : Nat) : Bool := decide (treatmentOrder < chargeOrder)
theorem chargeOrderRule : chargeOrder 1 2 = true := by decide
example : chargeOrder 1 2 = true := by decide
example : chargeOrder 2 1 = false := by decide
```

</details>

> 第十八条　急救中心、急救网络医疗机构对身份不明或者身份明确但无力支付院前医疗急救费用的急重危伤病患者实施救治后，可以按照有关规定申请从市疾病应急救助基金中支付相应费用。

[第 18 条 · 基金申请 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基金申请。所列主体完成救治后，针对身份不明或身份明确但无力支付的急重危伤病患者，可依规定申请支付。 -/
def fundApplication (eligibleApplicant treated severe identityKnown cannotPay : Bool) : Bool := eligibleApplicant && treated && severe && (!identityKnown || cannotPay)
theorem fundApplicationRule : fundApplication true true true false false = true := by decide
example : fundApplication true true true false false = true := by decide
example : fundApplication true true true true false = false := by decide
```

</details>

> 第二十条　县级以上人民政府应当将由财政资金投入的下列事项所需经费列入本级财政预算：
> （一）急救中心及其指挥调度系统的建设和运行；
> （二）公立急救网络医疗机构的建设和运营；
> （三）院前急救车辆及车载设备、器械的配置、维护和更新；
> （四）常规急救药品和创伤急救、传染病防控、中毒等急救物资的储备；
> （五）院前医疗急救知识与技能的宣传教育、培训、考核和评估；
> （六）重大社会活动院前医疗急救保障和突发事件紧急医学救援；
> （七）其他院前医疗急救事项。
> 县级以上人民政府可以根据院前医疗急救体系建设需要向社会购买院前医疗急救服务。

[第 20 条 · 本级财政预算 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级财政预算。县级以上政府应将所列财政资金投入事项纳入本级财政预算。 -/
def budgetRequired (eligibleGovernment listedItem publiclyFunded : Bool) : Bool := eligibleGovernment && listedItem && publiclyFunded
theorem budgetRequiredRule : budgetRequired true true true = true := by decide
example : budgetRequired true true true = true := by decide
example : budgetRequired true true false = false := by decide
```

</details>

> 第二十二条　急救车辆执行院前医疗急救任务时，享有下列权利：
> （一）依法使用警报器、标志灯具；
> （二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
> （三）在禁停区域、路段临时停放；
> （四）优先使用应急车道、消防通道；优先通过收费公路、桥梁；
> （五）免交停车费；
> （六）法律、法规规定的其他权利。
> 急救车辆执行院前医疗急救任务时，其他车辆和行人应当让行，不得阻碍其通行；有条件让行而不让行的，急救中心、急救网络医疗机构可以将阻碍急救车辆通行的视频记录等资料交由公安机关依法处理；因让行或者参与救护患者导致违反交通规则的，公安机关核实后不作违法行为处理。

[第 22 条 · 应急车辆停车费 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急车辆停车费。执行院前医疗急救任务的急救车辆享有免交停车费的权利。 -/
def parkingFeeExemption (emergencyVehicle onTask : Bool) : Bool := emergencyVehicle && onTask
theorem parkingFeeExemptionRule : parkingFeeExemption true true = true := by decide
example : parkingFeeExemption true true = true := by decide
example : parkingFeeExemption true false = false := by decide
```

</details>

> 第二十六条　有关单位及其工作人员在院前医疗急救工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 26 条 · 行政处分 · 查看 Lean 形式化](毕节市院前医疗急救条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分。存在所列失职行为且尚不构成犯罪时，对直接责任人员依法处分。 -/
def emergencyDiscipline (misconduct criminal direct : Bool) : Bool := misconduct && !criminal && direct
theorem emergencyDisciplineRule : emergencyDiscipline true false true = true := by decide
example : emergencyDiscipline true false true = true := by decide
example : emergencyDiscipline true true true = false := by decide
```

</details>

### [毕节市韭菜坪景区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十六条　景区经营管理者应当做好下列安全防范工作：
> （一）做好标牌标识统一工作，设置标志和路标、安全警示、文明旅游等标牌；
> （二）根据景区游客容量，提前规划游览路线，禁止超过允许容量接纳游客和在没有安全保障的区域开展游览活动；
> （三）制定并公布景区安全管理制度和突发事件应急预案；
> （四）尚未开发的溶洞、石芽等景区景点，应当设立标志，未经批准，禁止进入；
> （五）法律、法规规定的其他行为。

[第 16 条 · 景区标牌与游览容量 · 查看 Lean 形式化](毕节市韭菜坪景区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区标牌与游览容量。建模标牌统一及设置一般路标和文明旅游标牌，并建模按容量事先规划游览路线和禁止超额接纳 -/
def meetsOrdinarySignageDuties (unifiedSigns routeSigns civilTourismSigns : Bool) : Bool :=
  unifiedSigns && routeSigns && civilTourismSigns

def meetsCapacityAndPlanning (routePlannedInAdvance : Bool) (visitors permitted : Nat) : Prop :=
  routePlannedInAdvance = true ∧ visitors ≤ permitted

theorem visitors_may_reach_but_not_exceed_capacity (permitted : Nat) :
    meetsCapacityAndPlanning true permitted permitted ∧
      ¬ meetsCapacityAndPlanning true (permitted + 1) permitted := by
  refine ⟨⟨rfl, Nat.le_refl _⟩, ?_⟩
  intro h
  exact Nat.not_succ_le_self permitted h.2

example : meetsCapacityAndPlanning true 10 10 := ⟨rfl, Nat.le_refl _⟩
example : ¬ meetsCapacityAndPlanning true 11 10 := by
  unfold meetsCapacityAndPlanning
  decide
```

</details>

### [毕节市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第三条　本条例所称餐厨垃圾，是指除居民家庭生活以外从事餐饮服务、集体供餐、食品加工等活动的餐厨垃圾产生者在生产和经营过程中产生的食物残余、食品加工废料、废弃食用油脂、过期食品等。
> 餐厨垃圾产生者包括餐馆、饭店、食堂、酒店、宾馆、食品经营和食品生产企业及其他从事餐饮服务、集体供餐、食品加工等活动的单位和个人。
> 废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物。

[第 3 条 · 餐厨垃圾定义 · 查看 Lean 形式化](毕节市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾定义。餐饮服务、集体供餐、食品加工等活动的生产经营过程中产生的特定废弃物属于餐厨垃圾，排除居民家庭生活。 -/
def isCateringWaste (household coveredActivity businessWaste listedWasteKind : Bool) : Bool :=
  !household && coveredActivity && businessWaste && listedWasteKind

theorem householdWasteExcluded (activity business waste : Bool) :
    isCateringWaste true activity business waste = false := rfl

example : isCateringWaste false true true true = true := rfl
example : isCateringWaste true true true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [毕节市优化营商环境条例](原文/毕节市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [4](毕节市优化营商环境条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L59) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L63) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L67) · [第 10 条 · 义务](行为规范001.lean#L71) · [第 11 条 · 各级职责](条文补录701.lean#L14) · [第 12 条 · 义务与禁止](条文补录601.lean#L14) · [第 13 条 · 义务](行为规范001.lean#L75) · [第 14 条 · 义务](行为规范001.lean#L79) · [第 15 条 · 义务](行为规范001.lean#L83) · [第 16 条 · 义务](行为规范001.lean#L87) · [第 17 条 · 义务](行为规范001.lean#L91) · [第 18 条 · 义务](行为规范001.lean#L95) · [第 19 条 · 义务](行为规范001.lean#L99) · [第 20 条 · 义务](行为规范001.lean#L103) · [第 21 条 · 义务](行为规范001.lean#L107) · [第 22 条 · 义务](行为规范001.lean#L111) · [第 23 条 · 县级以上职责](条文补录701.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L115) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 26 条 · 义务](行为规范001.lean#L119) · [第 27 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 28 条 · 规定要求核对](条文补录1401.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L123) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 31 条 · 法律法规转致](条文补录1001.lean#L26) · [第 32 条 · 何时开始施行](条文补录001.lean#L41) |
| [毕节市体育设施建设和管理条例](原文/毕节市体育设施建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L130) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L134) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 办理管理主体](条文补录2201.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 16 条 · 义务](行为规范001.lean#L142) · [第 17 条 · 数量上限](条文补录101.lean#L27) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L146) · [第 20 条 · 鼓励事项](条文补录1501.lean#L40) · [第 21 条 · 可选办理方式](条文补录3101.lean#L12) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 23 条 · 条件义务](条文补录401.lean#L15) · [第 24 条 · 罚款区间](数值规则.lean#L24) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [26](毕节市体育设施建设和管理条例.lean#L11) · [第 27 条 · 法律法规转致](条文补录1001.lean#L39) · [第 28 条 · 何时开始施行](条文补录001.lean#L54) |
| [毕节市地方立法条例](原文/毕节市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L41) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 社会公开](条文补录1201.lean#L26) · [第 10 条 · 条件许可行为](条文补录901.lean#L12) · [第 11 条 · 办理程度核对](条文补录2501.lean#L13) · [第 12 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 13 条 · 决定审批主体](条文补录2201.lean#L38) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L164) · [第 16 条 · 条件义务](条文补录401.lean#L41) · [第 17 条 · 清单义务适用](条文补录2001.lean#L55) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 过半数](条文补录101.lean#L53) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 并列行为核对](条文补录2301.lean#L12) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 29 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L54) · [第 31 条 · 并列行为核对](条文补录2301.lean#L26) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 34 条 · 阶段义务](条文补录501.lean#L28) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 37 条 · 条件许可行为](条文补录901.lean#L25) · [38](毕节市地方立法条例.lean#L13) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 40 条 · 分句条件义务](条文补录601.lean#L27) · [第 41 条 · 条件义务](条文补录401.lean#L67) · [第 42 条 · 报告报送要求](条文补录2401.lean#L37) · [第 43 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 44 条 · 可选办理方式](条文补录3101.lean#L54) · [第 45 条 · 过半数](条文补录101.lean#L66) · [第 46 条 · 并列行为核对](条文补录2301.lean#L40) · [第 47 条 · 可选决策程序](条文补录3101.lean#L68) · [第 48 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 50 条 · 过半数](条文补录101.lean#L82) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 52 条 · 并列行为核对](条文补录2301.lean#L54) · [第 53 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 55 条 · 及时办理](条文补录1201.lean#L39) · [第 56 条 · 条件义务](条文补录401.lean#L80) · [第 57 条 · 报告报送要求](条文补录2401.lean#L50) · [第 58 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 59 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 60 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 61 条 · 日数余量](条文补录001.lean#L94) · [第 62 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 63 条 · 决定审批主体](条文补录2201.lean#L51) · [第 64 条 · 任一情形](条文补录001.lean#L107) · [第 65 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 66 条 · 何时开始施行](条文补录14201.lean#L28) |
| [毕节市城市公园和广场管理条例](原文/毕节市城市公园和广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](毕节市城市公园和广场管理条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L218) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L222) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 义务](行为规范001.lean#L226) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 鼓励事项](条文补录1501.lean#L68) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 并列行为核对](条文补录2301.lean#L68) · [第 14 条 · 分项义务](条文补录301.lean#L64) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 16 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L230) · [第 18 条 · 并列时效核对](条文补录2301.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L234) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L69) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [22](毕节市城市公园和广场管理条例.lean#L22) · [第 23 条 · 禁止行为](条文补录001.lean#L192) · [第 24 条 · 义务](行为规范001.lean#L238) · [第 25 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 26 条 · 法律法规转致](条文补录1001.lean#L78) · [27](施行日期.lean#L1) |
| [毕节市城市园林绿化条例](原文/毕节市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L87) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 义务](行为规范001.lean#L245) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L77) · [7](毕节市城市园林绿化条例.lean#L11) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L249) · [第 10 条 · 制定编制主体](条文补录2201.lean#L64) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 禁止](行为规范001.lean#L253) · [第 13 条 · 义务](行为规范001.lean#L257) · [第 14 条 · 义务](行为规范001.lean#L261) · [第 15 条 · 义务](行为规范001.lean#L265) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 比例下限](条文补录101.lean#L107) · [第 18 条 · 数量下限](条文补录101.lean#L125) · [第 19 条 · 义务限定核对·行为方式](条文补录10001.lean#L54) · [第 20 条 · 阶段义务](条文补录501.lean#L80) · [第 21 条 · 并列依据核对](条文补录2301.lean#L96) · [第 22 条 · 义务](行为规范001.lean#L269) · [第 23 条 · 义务](行为规范001.lean#L273) · [24](毕节市城市园林绿化条例.lean#L24) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 提前量](条文补录101.lean#L144) · [第 27 条 · 义务](行为规范001.lean#L277) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 29 条 · 禁止](行为规范001.lean#L281) · [第 30 条 · 禁止行为](条文补录001.lean#L211) · [第 31 条 · 县级以上职责](条文补录701.lean#L40) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 33 条 · 罚款区间](数值规则.lean#L68) · [第 34 条 · 罚款区间](条文补录001.lean#L233) · [第 35 条 · 倍数罚款](条文补录101.lean#L158) · [第 36 条 · 罚款区间](条文补录001.lean#L247) · [第 37 条 · 任一情形](条文补录001.lean#L263) · [第 38 条 · 法律法规转致](条文补录1001.lean#L91) · [第 39 条 · 参照依据与可比性记录](条文补录14802.lean#L10) · [第 40 条 · 何时开始施行](条文补录14201.lean#L45) |
| [毕节市文明行为促进条例](原文/毕节市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 符合关系核对](条文补录2701.lean#L51) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 并列义务](条文补录401.lean#L132) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 8 条 · 义务](行为规范001.lean#L335) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [11](毕节市文明行为促进条例.lean#L11) · [12](毕节市文明行为促进条例.lean#L25) · [13](毕节市文明行为促进条例.lean#L106) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [16](毕节市文明行为促进条例.lean#L51) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 鼓励事项](条文补录1501.lean#L96) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [26](毕节市文明行为促进条例.lean#L75) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 29 条 · 义务](行为规范001.lean#L339) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 31 条 · 义务](行为规范001.lean#L343) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 33 条 · 义务](行为规范001.lean#L347) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 36 条 · 支持事项](条文补录1501.lean#L138) · [第 37 条 · 条件义务](条文补录401.lean#L145) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 39 条 · 罚款区间](数值规则.lean#L81) · [第 40 条 · 罚款区间](条文补录001.lean#L317) · [第 41 条 · 罚款区间](条文补录001.lean#L330) · [第 42 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 43 条 · 法律法规转致](条文补录1001.lean#L117) · [第 44 条 · 何时开始施行](条文补录14402.lean#L14) |
| [毕节市海绵城市建设管理条例](原文/毕节市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L354) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](毕节市海绵城市建设管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L358) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 9 条 · 义务](行为规范001.lean#L362) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 11 条 · 义务](行为规范001.lean#L366) · [第 12 条 · 义务](行为规范001.lean#L370) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 15 条 · 义务](行为规范001.lean#L374) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L378) · [第 18 条 · 期限余量](数值规则.lean#L94) · [第 19 条 · 义务](行为规范001.lean#L382) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 21 条 · 普遍禁止](条文补录701.lean#L92) · [第 22 条 · 禁止](行为规范001.lean#L386) · [第 23 条 · 行使条件与完整事项](条文补录2101.lean#L90) · [第 24 条 · 义务](行为规范001.lean#L390) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 26 条 · 义务](行为规范001.lean#L394) · [第 27 条 · 县级以上职责](条文补录701.lean#L105) · [28](毕节市海绵城市建设管理条例.lean#L27) · [第 29 条 · 罚款区间](条文补录001.lean#L343) · [第 30 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 何时开始施行](条文补录001.lean#L356) |
| [毕节市物业管理条例](原文/毕节市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L153) · [第 3 条 · 义务](行为规范001.lean#L401) · [第 4 条 · 分项义务](条文补录301.lean#L169) · [第 5 条 · 分项义务](条文补录301.lean#L195) · [第 6 条 · 义务](行为规范001.lean#L405) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 11 条 · 分项禁止](条文补录301.lean#L218) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 14 条 · 分项禁止](条文补录301.lean#L240) · [15](毕节市物业管理条例.lean#L11) · [第 16 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 17 条 · 清单义务适用](条文补录2001.lean#L69) · [第 18 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 21 条 · 日数余量](条文补录001.lean#L369) · [第 22 条 · 任一情形](条文补录001.lean#L390) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 24 条 · 日数余量](条文补录001.lean#L407) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 26 条 · 期限余量](数值规则.lean#L108) · [第 27 条 · 日数余量](条文补录001.lean#L422) · [28](毕节市物业管理条例.lean#L27) · [第 29 条 · 禁止行为](条文补录001.lean#L444) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 32 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 33 条 · 条件禁止](条文补录401.lean#L158) · [第 34 条 · 同句分段核对可选行为与禁止](条文补录14804.lean#L12) · [第 35 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 36 条 · 罚款区间](条文补录001.lean#L465) · [第 37 条 · 罚款区间](条文补录001.lean#L478) · [第 38 条 · 任一情形](条文补录001.lean#L491) · [第 39 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 40 条 · 法律法规转致](条文补录1001.lean#L143) · [第 41 条 · 何时开始施行](条文补录001.lean#L509) |
| [毕节市献血条例](原文/毕节市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8) | 26 | [1](毕节市献血条例.lean#L11) · [2](毕节市献血条例.lean#L21) · [第 3 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 4 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L152) · [8](毕节市献血条例.lean#L31) · [9](毕节市献血条例.lean#L43) · [第 10 条 · 鼓励事项](条文补录1501.lean#L166) · [第 11 条 · 义务](行为规范001.lean#L412) · [第 12 条 · 免费办理](条文补录1201.lean#L65) · [13](毕节市献血条例.lean#L161) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [15](毕节市献血条例.lean#L54) · [16](毕节市献血条例.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L416) · [18](毕节市献血条例.lean#L74) · [19](毕节市献血条例.lean#L86) · [20](毕节市献血条例.lean#L100) · [21](毕节市献血条例.lean#L111) · [22](毕节市献血条例.lean#L121) · [第 23 条 · 义务](行为规范001.lean#L420) · [24](毕节市献血条例.lean#L131) · [25](毕节市献血条例.lean#L141) · [第 26 条 · 何时开始施行](条文补录001.lean#L522) |
| [毕节市百里杜鹃风景名胜区条例](原文/毕节市百里杜鹃风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 规定要求核对](条文补录1401.lean#L39) · [3](毕节市百里杜鹃风景名胜区条例.lean#L11) · [4](毕节市百里杜鹃风景名胜区条例.lean#L21) · [第 5 条 · 并列三项任务](条文补录1101.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L427) · [第 7 条 · 职责分工事项](条文补录801.lean#L116) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 分句条件义务](条文补录601.lean#L79) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L119) · [第 15 条 · 协调关系核对](条文补录2701.lean#L77) · [16](毕节市百里杜鹃风景名胜区条例.lean#L32) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L116) · [19](毕节市百里杜鹃风景名胜区条例.lean#L43) · [第 20 条 · 禁止行为](条文补录001.lean#L535) · [21](毕节市百里杜鹃风景名胜区条例.lean#L59) · [第 22 条 · 禁令和义务分句分别核对](条文补录10301.lean#L44) · [第 23 条 · 规划方案核对](条文补录1401.lean#L52) · [第 24 条 · 规定要求核对](条文补录1401.lean#L65) · [25](毕节市百里杜鹃风景名胜区条例.lean#L69) · [26](毕节市百里杜鹃风景名胜区条例.lean#L79) · [第 27 条 · 并列行为核对](条文补录2301.lean#L138) · [第 28 条 · 并列依据核对](条文补录2301.lean#L152) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 30 条 · 分项义务](条文补录301.lean#L266) · [第 31 条 · 办理程度核对](条文补录2501.lean#L65) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L26) · [36](毕节市百里杜鹃风景名胜区条例.lean#L90) · [第 37 条 · 罚款区间](条文补录001.lean#L560) · [第 38 条 · 罚款区间](数值规则.lean#L122) · [第 39 条 · 罚款区间](条文补录001.lean#L579) · [第 40 条 · 罚款区间](条文补录001.lean#L592) · [41](毕节市百里杜鹃风景名胜区条例.lean#L100) · [42](毕节市百里杜鹃风景名胜区条例.lean#L110) · [第 43 条 · 法律法规转致](条文补录1001.lean#L156) · [44](毕节市百里杜鹃风景名胜区条例.lean#L120) |
| [毕节市织金古城保护条例](原文/毕节市织金古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L434) · [第 6 条 · 鼓励事项](条文补录1501.lean#L180) · [第 7 条 · 义务](行为规范001.lean#L438) · [第 8 条 · 组织职责核对](条文补录2801.lean#L78) · [第 9 条 · 规划方案核对](条文补录1401.lean#L91) · [第 10 条 · 义务](行为规范001.lean#L442) · [第 11 条 · 义务](行为规范001.lean#L446) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L450) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L454) · [第 17 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 18 条 · 禁止行为](条文补录001.lean#L605) · [第 19 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 21 条 · 义务](行为规范001.lean#L458) · [第 22 条 · 义务](行为规范001.lean#L462) · [第 23 条 · 义务](行为规范001.lean#L466) · [24](毕节市织金古城保护条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L470) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 27 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 28 条 · 义务](行为规范001.lean#L474) · [第 29 条 · 义务](行为规范001.lean#L478) · [第 30 条 · 会同办理](条文补录1201.lean#L78) · [第 31 条 · 义务](行为规范001.lean#L482) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L171) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 36 条 · 罚款区间](数值规则.lean#L135) · [第 37 条 · 罚款区间](条文补录001.lean#L627) · [第 38 条 · 罚款区间](条文补录001.lean#L646) · [第 39 条 · 处分对象及认定核对](条文补录13701.lean#L119) · [第 40 条 · 法律法规转致](条文补录1001.lean#L169) · [第 41 条 · 何时开始施行](条文补录14201.lean#L59) |
| [毕节市院前医疗急救条例](原文/毕节市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96) | 28 | [1](毕节市院前医疗急救条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [3](毕节市院前医疗急救条例.lean#L21) · [第 4 条 · 义务](行为规范001.lean#L489) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L493) · [第 7 条 · 工作日数余量](条文补录001.lean#L660) · [第 8 条 · 义务](行为规范001.lean#L497) · [第 9 条 · 制定编制主体](条文补录2201.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L501) · [第 11 条 · 数量下限](条文补录101.lean#L172) · [12](毕节市院前医疗急救条例.lean#L31) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L92) · [15](毕节市院前医疗急救条例.lean#L43) · [第 16 条 · 阶段义务](条文补录501.lean#L145) · [17](毕节市院前医疗急救条例.lean#L59) · [18](毕节市院前医疗急救条例.lean#L69) · [第 19 条 · 义务](行为规范001.lean#L505) · [20](毕节市院前医疗急救条例.lean#L79) · [第 21 条 · 义务](行为规范001.lean#L509) · [22](毕节市院前医疗急救条例.lean#L97) · [第 23 条 · 禁止行为](条文补录001.lean#L674) · [第 24 条 · 罚款区间](数值规则.lean#L148) · [第 25 条 · 罚款区间](条文补录001.lean#L693) · [26](毕节市院前医疗急救条例.lean#L114) · [第 27 条 · 法律法规转致](条文补录1001.lean#L182) · [第 28 条 · 何时开始施行](条文补录001.lean#L708) |
| [毕节市韭菜坪景区保护条例](原文/毕节市韭菜坪景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范001.lean#L516) · [第 5 条 · 义务](行为规范001.lean#L520) · [第 6 条 · 职责分工事项](条文补录801.lean#L161) · [第 7 条 · 义务](行为规范001.lean#L524) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 组织实施主体](条文补录2201.lean#L90) · [第 11 条 · 条件义务](条文补录401.lean#L184) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 13 条 · 及时办理](条文补录1201.lean#L91) · [第 14 条 · 分句条件义务](条文补录601.lean#L105) · [第 15 条 · 义务](行为规范001.lean#L528) · [16](毕节市韭菜坪景区保护条例.lean#L11) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 18 条 · 须事先取得批准](条文补录1301.lean#L39) · [第 19 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 23 条 · 义务](行为规范001.lean#L532) · [第 24 条 · 禁止行为](条文补录001.lean#L721) · [第 25 条 · 义务](行为规范001.lean#L536) · [第 26 条 · 义务](行为规范001.lean#L540) · [第 27 条 · 义务](行为规范001.lean#L544) · [第 28 条 · 义务](行为规范001.lean#L548) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 30 条 · 义务](行为规范001.lean#L552) · [第 31 条 · 罚款区间](数值规则.lean#L164) · [第 32 条 · 处分对象及认定核对](条文补录13701.lean#L137) · [第 33 条 · 法律法规转致](条文补录1001.lean#L195) · [第 34 条 · 何时开始施行](条文补录14201.lean#L73) |
| [毕节市餐厨垃圾管理条例](原文/毕节市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](毕节市餐厨垃圾管理条例.lean#L11) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L559) · [第 6 条 · 义务](行为规范001.lean#L563) · [第 7 条 · 普遍禁止](条文补录701.lean#L118) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 9 条 · 数量下限](条文补录101.lean#L184) · [第 10 条 · 分项义务](条文补录301.lean#L307) · [第 11 条 · 分项义务](条文补录301.lean#L325) · [第 12 条 · 分项义务](条文补录301.lean#L345) · [第 13 条 · 提前量](条文补录101.lean#L198) · [第 14 条 · 禁止行为](条文补录001.lean#L745) · [第 15 条 · 并列行为核对](条文补录2301.lean#L166) · [第 16 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 17 条 · 义务](行为规范001.lean#L567) · [第 18 条 · 可选行为记录](条文补录9901.lean#L12) · [第 19 条 · 罚款区间](数值规则.lean#L180) · [第 20 条 · 罚款区间](条文补录001.lean#L762) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L155) · [第 22 条 · 法律法规转致](条文补录1001.lean#L208) · [第 23 条 · 何时开始施行](条文补录14201.lean#L87) |
| [毕节市乡村环境卫生管理条例](原文/毕节市乡村环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 协调关系核对](条文补录2701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 义务](行为规范001.lean#L20) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L24) · [第 9 条 · 决定审批主体](条文补录2201.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L32) · [第 12 条 · 义务](行为规范001.lean#L36) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 15 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L44) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 义务](行为规范001.lean#L48) · [第 23 条 · 公示公开要求](条文补录2401.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L52) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L14) · [第 28 条 · 罚款区间](条文补录001.lean#L27) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 倍数罚款](条文补录101.lean#L13) · [第 31 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 32 条 · 法律法规转致](条文补录1001.lean#L13) · [第 33 条 · 何时开始施行](条文补录14201.lean#L14) |
| [毕节市供热用热管理条例](原文/毕节市供热用热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 鼓励事项](条文补录1501.lean#L54) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L28) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 9 条 · 登记备案要求](条文补录2401.lean#L24) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L153) · [第 12 条 · 阶段禁止](条文补录501.lean#L15) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 14 条 · 提前量](条文补录101.lean#L40) · [第 15 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 16 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L30) · [第 17 条 · 义务](行为规范001.lean#L157) · [第 18 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 22 条 · 罚款区间](条文补录001.lean#L67) · [第 23 条 · 罚款区间](数值规则.lean#L37) · [第 24 条 · 法律法规转致](条文补录1001.lean#L52) · [第 25 条 · 何时开始施行](条文补录001.lean#L81) |
| [毕节市城乡规划条例](原文/毕节市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686) | 54 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L47) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 条件禁止](条文补录401.lean#L93) · [第 9 条 · 义务](行为规范001.lean#L171) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L175) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 14 条 · 编制文件](条文补录1601.lean#L25) · [第 15 条 · 数量下限](条文补录101.lean#L96) · [第 16 条 · 义务](行为规范001.lean#L179) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L183) · [第 19 条 · 义务](行为规范001.lean#L187) · [第 20 条 · 义务](行为规范001.lean#L191) · [第 21 条 · 义务](行为规范001.lean#L195) · [第 22 条 · 限定方式与履行义务](条文补录13801.lean#L62) · [第 23 条 · 标准规范核对](条文补录1401.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 26 条 · 编制文件](条文补录1601.lean#L38) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 28 条 · 指导职责核对](条文补录2801.lean#L39) · [第 29 条 · 条件义务](条文补录401.lean#L119) · [第 30 条 · 期限余量](数值规则.lean#L50) · [第 31 条 · 义务](行为规范001.lean#L199) · [第 32 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 33 条 · 阶段禁止](条文补录501.lean#L41) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L203) · [第 39 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 40 条 · 制定文件](条文补录1601.lean#L51) · [第 41 条 · 义务](行为规范001.lean#L207) · [第 42 条 · 义务](行为规范001.lean#L211) · [第 43 条 · 书面方式](条文补录1201.lean#L52) · [第 44 条 · 日数余量](条文补录001.lean#L125) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 47 条 · 分句条件义务](条文补录601.lean#L40) · [第 48 条 · 罚款区间](条文补录001.lean#L139) · [第 49 条 · 罚款区间](条文补录001.lean#L152) · [第 50 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 51 条 · 罚款区间](条文补录001.lean#L166) · [第 52 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 53 条 · 法律法规转致](条文补录1001.lean#L65) · [第 54 条 · 何时开始施行](条文补录001.lean#L179) |
| [毕节市多元化解纠纷条例](原文/毕节市多元化解纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L288) · [第 6 条 · 村居委员会职责](条文补录701.lean#L53) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L292) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 义务](行为规范001.lean#L296) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 12 条 · 义务](行为规范001.lean#L300) · [第 13 条 · 义务](行为规范001.lean#L304) · [第 14 条 · 义务](行为规范001.lean#L308) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 阶段义务](条文补录501.lean#L93) · [第 18 条 · 义务](行为规范001.lean#L312) · [第 19 条 · 并列三项任务](条文补录1101.lean#L13) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L316) · [第 22 条 · 义务](行为规范001.lean#L320) · [第 23 条 · 义务](行为规范001.lean#L324) · [第 24 条 · 并列行为核对](条文补录2301.lean#L110) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 28 条 · 并列四项任务](条文补录1101.lean#L26) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 30 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L328) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 33 条 · 任一情形](条文补录001.lean#L282) · [第 34 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 35 条 · 法律法规转致](条文补录1001.lean#L104) · [第 36 条 · 何时开始施行](条文补录001.lean#L304) |
| [毕节市饮用水水源保护条例](原文/毕节市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L366) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 县级以上职责](条文补录701.lean#L131) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L574) · [第 7 条 · 及时办理](条文补录1201.lean#L117) · [第 8 条 · 各级职责](条文补录701.lean#L144) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 10 条 · 县级以上职责](条文补录701.lean#L157) · [第 11 条 · 办理管理主体](条文补录2201.lean#L103) · [第 12 条 · 义务](行为规范001.lean#L578) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 14 条 · 义务](行为规范001.lean#L582) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L586) · [第 19 条 · 义务](行为规范001.lean#L590) · [第 20 条 · 标准规范核对](条文补录1401.lean#L130) · [第 21 条 · 义务](行为规范001.lean#L594) · [第 22 条 · 义务](行为规范001.lean#L598) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 24 条 · 义务](行为规范001.lean#L602) · [第 25 条 · 义务](行为规范001.lean#L606) · [第 26 条 · 各级职责](条文补录701.lean#L170) · [第 27 条 · 各级职责](条文补录701.lean#L183) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 30 条 · 阶段义务](条文补录501.lean#L171) · [第 31 条 · 禁止行为](条文补录001.lean#L777) · [第 32 条 · 分项禁止](条文补录301.lean#L383) · [第 33 条 · 禁止行为](条文补录001.lean#L799) · [第 34 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 35 条 · 明示途径核对](条文补录2701.lean#L90) · [第 36 条 · 并列依据核对](条文补录2301.lean#L180) · [第 37 条 · 立即办理](条文补录1201.lean#L130) · [第 38 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 39 条 · 义务](行为规范001.lean#L610) · [第 40 条 · 义务](行为规范001.lean#L614) · [第 41 条 · 分项义务](条文补录301.lean#L413) · [第 42 条 · 分项义务](条文补录301.lean#L433) · [第 43 条 · 分项义务](条文补录301.lean#L457) · [第 44 条 · 层级履行核对](条文补录4701.lean#L13) · [第 45 条 · 首项核对明列职责](条文补录17501.lean#L12) · [第 46 条 · 分项义务](条文补录301.lean#L480) · [第 47 条 · 义务](行为规范001.lean#L618) · [第 48 条 · 义务](行为规范001.lean#L622) · [第 49 条 · 罚款区间](条文补录001.lean#L816) · [第 50 条 · 罚款区间](数值规则.lean#L193) · [第 51 条 · 罚款区间](条文补录001.lean#L830) · [第 52 条 · 罚款区间](条文补录001.lean#L848) · [第 53 条 · 罚款区间](条文补录001.lean#L869) · [第 54 条 · 罚款区间](条文补录001.lean#L883) · [第 55 条 · 任一情形](条文补录001.lean#L896) · [第 56 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 57 条 · 何时开始施行](条文补录14201.lean#L101) |
| [毕节市居家养老服务条例](原文/毕节市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01848aa51a4e78b5) | 待核 | [原文第 43 行](原文/毕节市居家养老服务条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L8) |
