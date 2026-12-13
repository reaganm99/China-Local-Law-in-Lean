# 晋城市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,047 / 1,047 个可计条号，其中 1,023 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [晋城市全域旅游促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0)

索引公布日 2024-04-25，施行日 2024-05-01。

> 第三条　发展全域旅游应当坚持政府引导、社会参与、全域统筹、产业融合、共建共享、创新示范的原则，发挥资源优势，突出地方特色，实现社会效益、经济效益和生态效益相统一。

[第 3 条 · 全域旅游发展原则 · 查看 Lean 形式化](晋城市全域旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全域旅游发展原则。核对六项原则和三类效益的统筹 -/
def tourismDevelopmentAligned
    (governmentGuidance socialParticipation regionalCoordination industryIntegration
      jointDevelopmentAndSharing innovationDemonstration usesResourceStrengths
      localCharacter socialBenefits economicBenefits ecologicalBenefits
      harmonizesBenefits : Bool) : Prop :=
  governmentGuidance = true ∧ socialParticipation = true ∧
    regionalCoordination = true ∧ industryIntegration = true ∧
    jointDevelopmentAndSharing = true ∧ innovationDemonstration = true ∧
    usesResourceStrengths = true ∧ localCharacter = true ∧ socialBenefits = true ∧
    economicBenefits = true ∧ ecologicalBenefits = true ∧ harmonizesBenefits = true

theorem developmentIncludesEcologyAndSharing
    {guidance participation coordination integration sharing innovation resources
      regionalCharacter social economic ecology harmony : Bool}
    (h : tourismDevelopmentAligned guidance participation coordination integration
      sharing innovation resources regionalCharacter social economic ecology harmony) :
    ecology = true ∧ sharing = true := by
  unfold tourismDevelopmentAligned at h
  exact ⟨h.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.1⟩

example : tourismDevelopmentAligned true true true true true true
    true true true true true true := by
  unfold tourismDevelopmentAligned
  decide

example : ¬ tourismDevelopmentAligned true true true true true true
    true true true true false true := by
  unfold tourismDevelopmentAligned
  decide
```

</details>

> 第三十五条　市、县（市、区）人民政府文化和旅游主管部门应当会同公安、交通运输等部门在通往景区景点的道路设置旅游指示标识，并根据需要及时更新、增补。
> 设置旅游指示标识应当位置科学、布局合理、指向清晰，符合相关标准和规范。

[第 35 条 · 通往景区景点道路的旅游指示标识 · 查看 Lean 形式化](晋城市全域旅游促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通往景区景点道路的旅游指示标识。核对标识的位置、布局、指向、规范及按需及时更新增补 -/
def touristSignsCompliant
    (suitableLocation reasonableLayout clearDirection meetsStandards
      needsUpdateOrAddition timelyUpdateOrAddition : Bool) : Prop :=
  suitableLocation = true ∧ reasonableLayout = true ∧
    clearDirection = true ∧ meetsStandards = true ∧
    (needsUpdateOrAddition = true → timelyUpdateOrAddition = true)

theorem touristSignsRequireNeededUpdates
    {location layout direction standards needs timely : Bool}
    (h : touristSignsCompliant location layout direction standards needs timely)
    (needed : needs = true) : timely = true :=
  h.2.2.2.2 needed

example : touristSignsCompliant true true true true false false := by
  unfold touristSignsCompliant
  decide

example : ¬ touristSignsCompliant true true true true true false := by
  unfold touristSignsCompliant
  decide
```

</details>

### [晋城市全民健身场地设施条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4)

索引公布日 2026-04-21，施行日 2026-06-01。

> 第八条　市、县（市、区）人民政府及其有关部门应当定期梳理更新可以用于建设全民健身场地设施的城市空闲地、边角地、公园绿地、城市路桥附属用地、厂房、建筑屋顶等空间资源，以及可以复合利用的城市其他设施资源，制定并向社会公布可以用于建设健身场地设施的非体育用地、非体育建筑目录或者指引。

[第 8 条 · 资源梳理和目录公布 · 查看 Lean 形式化](晋城市全民健身场地设施条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源梳理和目录公布。记录定期更新、制定和向社会公布目录或指引 -/
def resourceInventoryComplete (updatedPeriodically adopted published : Bool) : Bool :=
  updatedPeriodically && adopted && published

theorem unpublished_resource_inventory_incomplete (updated adopted : Bool) :
    resourceInventoryComplete updated adopted false = false := by
  simp [resourceInventoryComplete]

example : resourceInventoryComplete true true true = true := by decide
example : resourceInventoryComplete false true true = false := by decide
```

</details>

> 第十六条　公共体育场地设施应当免费或者低收费向公众开放。管理维护责任单位在提供服务过程中确有服务成本开支的，可以适当收取成本费用，但是应当对未成年人、老年人、残疾人等群体实行减免，收费收入应当专项用于公共体育场地设施的日常维修、保养和管理，不得挪作他用。具体收费标准应当报经价格行政主管部门批准。

[第 16 条 · 低收费开放 · 查看 Lean 形式化](晋城市全民健身场地设施条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低收费开放。开放采用低收费时须核对实际成本、适当收费、减免、收入专用及标准获批 -/
structure OpeningFee where
  actualServiceCost : Bool
  appropriateCostCharge : Bool
  protectedGroupsReceiveRelief : Bool
  earmarkedForMaintenanceAndManagement : Bool
  priceAuthorityApproved : Bool

def lowFeeOpeningMeetsChargeConditions (fee : OpeningFee) : Bool :=
  fee.actualServiceCost && fee.appropriateCostCharge &&
    fee.protectedGroupsReceiveRelief && fee.earmarkedForMaintenanceAndManagement &&
    fee.priceAuthorityApproved

theorem unapproved_fee_fails (fee : OpeningFee)
    (h : fee.priceAuthorityApproved = false) :
    lowFeeOpeningMeetsChargeConditions fee = false := by
  simp [lowFeeOpeningMeetsChargeConditions, h]

example : lowFeeOpeningMeetsChargeConditions ⟨true, true, true, true, true⟩ = true := by
  decide
example : lowFeeOpeningMeetsChargeConditions ⟨true, true, false, true, true⟩ = false := by
  decide
```

</details>

### [晋城市公共交通条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7)

索引公布日 2017-12-12，施行日 2018-10-01。

> 第二十七条　在符合城市道路建设标准线路行驶的公共汽车按平米数核定载客人数。
> 在不符合城市道路建设标准线路行驶的公共汽车按座位数核定载客人数。按座位数核定载客人数的直达公交，可以进入高速公路行驶。

[第 27 条 · 公共汽车载客人数核定与直达公交高速通行 · 查看 Lean 形式化](晋城市公共交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共汽车载客人数核定与直达公交高速通行。符合城市道路建设标准的线路按面积核定，其他线路按座位数核定。 -/
def usesSeatCount (roadMeetsStandard : Bool) : Bool := !roadMeetsStandard

def expresswayPermission (roadMeetsStandard directBus : Bool) : Bool :=
  usesSeatCount roadMeetsStandard && directBus

theorem substandardDirectBusMayEnterExpressway :
    expresswayPermission false true = true := by decide

example : expresswayPermission false true = true := by decide
example : expresswayPermission false false = false := by decide
example : expresswayPermission true true = false := by decide
```

</details>

> 第四十三条　违反本条例第十八条第二款规定，在公共交通站点沿道路前后三十米内停放非公共汽车，由公安机关交通管理部门指出违法行为，并予以口头警告、令其立即驶离或挪移；机动车驾驶人不在现场或者虽在现场但拒不执行的，处二百元罚款，并可以将占道车辆拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点放置。

[第 43 条 · 公交站点附近违法停车的二百元罚款 · 查看 Lean 形式化](晋城市公共交通条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交站点附近违法停车的二百元罚款。在站点沿道路前后三十米内违法停放非公共汽车时，驾驶人离场或在场拒不执行的，处二百元罚款。 -/
def parkingFine (distance : Nat) (nonBus violation present refuses : Bool) : Nat :=
  if distance ≤ 30 ∧ nonBus = true ∧ violation = true ∧
      (present = false ∨ refuses = true) then 200 else 0

theorem absentDriverFine (distance : Nat) (near : distance ≤ 30) :
    parkingFine distance true true false false = 200 := by
  simp [parkingFine, near]

example : parkingFine 30 true true false false = 200 := by decide
example : parkingFine 31 true true false false = 0 := by decide
example : parkingFine 10 true true true false = 0 := by decide
```

</details>

### [晋城市养老服务条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727)

索引公布日 2020-12-03，施行日 2021-05-01。

> 第十二条　养老服务设施应当按照国家、省、市规定的建设标准和技术规范进行建设，并符合无障碍环境、消防安全、环境保护、卫生防疫等要求。

[第 12 条 · 养老服务设施建设的明列要求 · 查看 Lean 形式化](晋城市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施建设的明列要求。建设须遵守国家、省、市的建设标准和技术规范，并符合无障碍环境、消防安全、环境保护及卫生防疫要求。 -/
def listedConstructionRequirements
    (national provincial municipal accessible fireSafe environmental sanitary : Bool) : Bool :=
  national && provincial && municipal && accessible && fireSafe && environmental && sanitary

theorem accessibility_required (national provincial municipal fireSafe environmental sanitary : Bool) :
    listedConstructionRequirements national provincial municipal false fireSafe environmental sanitary = false := by
  simp [listedConstructionRequirements]

example : listedConstructionRequirements true true true true true true true = true := by decide
example : listedConstructionRequirements true true false true true true true = false := by decide
```

</details>

> 第二十条　居家和社区养老服务组织应当配备与服务项目相适应的设施设备、场所和工作人员；制定服务细则，明确服务项目、服务内容以及收费标准等，并在显著位置公示，接受相关行政主管部门、服务对象和社会公众监督。

[第 20 条 · 居家和社区养老服务组织的配备、公示及监督要求 · 查看 Lean 形式化](晋城市养老服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家和社区养老服务组织的配备、公示及监督要求。组织须按服务项目配备设施设备、场所和工作人员，制定明确项目、内容及收费标准的服务细则并显著公示，接受条文所列各方监督。 -/
def listedOrganizationRequirements
    (equipment premises staff rules services content fees prominent regulator clients publicOversight : Bool) :
    Bool :=
  equipment && premises && staff && rules && services && content && fees &&
    prominent && regulator && clients && publicOversight

theorem prominent_notice_required :
    listedOrganizationRequirements true true true true true true true false true true true = false := by
  decide

example : listedOrganizationRequirements true true true true true true true true true true true = true := by decide
example : listedOrganizationRequirements true true true true true true true true true false true = false := by decide
```

</details>

> 第二十三条　鼓励、引导和规范企业和社会组织建设智慧居家养老服务平台，提供紧急呼叫、远程健康监护、紧急援助、居家安防、家政预约、助餐助浴、辅助出行、代缴代购等服务项目。

[第 23 条 · 智慧居家养老平台的建设主体及部分服务 · 查看 Lean 形式化](晋城市养老服务条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧居家养老平台的建设主体及部分服务。体现对企业和社会组织建设平台及其家政、助餐助浴、辅助出行、代缴代购服务的鼓励、引导和规范。 -/
inductive PlatformBuilder where
  | enterprise | socialOrganization | other
  deriving DecidableEq

inductive HomeService where
  | housekeeping | mealAndBathAssistance | mobilityAssistance | paymentAndPurchase
  | other
  deriving DecidableEq

def listedPlatformService (builder : PlatformBuilder) (service : HomeService) : Bool :=
  decide (builder ≠ .other) && decide (service ≠ .other)

theorem enterpriseHousekeepingCovered :
    listedPlatformService .enterprise .housekeeping = true := by decide

example : listedPlatformService .socialOrganization .mobilityAssistance = true := by decide
example : listedPlatformService .other .housekeeping = false := by decide
```

</details>

### [晋城市农村自建房管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385)

索引公布日 2022-01-17，施行日 2022-05-01。

> 第十一条　县（市、区）、乡（镇）国土空间规划和村庄规划应当对农村自建房建设实行区域分类管控：
> （一）适建区域可以办理宅基地用地审批、乡村建设规划许可；
> （二）限建区域不得新增村庄建设用地，允许原拆原建和利用村内闲置宅基地；
> （三）禁建区域不得新建、改建、扩建、翻建。

[第 11 条 · 限建区域的宅基地建设方式 · 查看 Lean 形式化](晋城市农村自建房管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限建区域的宅基地建设方式。限建区域不得新增村庄建设用地，条文明示允许原拆原建和使用村内闲置宅基地。 -/
def restrictedZoneModeAllowed (addsVillageConstructionLand rebuildsOnOriginalSite usesIdleVillageHomestead : Bool) : Bool :=
  !addsVillageConstructionLand && (rebuildsOnOriginalSite || usesIdleVillageHomestead)

theorem restrictedZoneRejectsNewLand (rebuildsOnOriginalSite usesIdleVillageHomestead : Bool) :
    restrictedZoneModeAllowed true rebuildsOnOriginalSite usesIdleVillageHomestead = false := by
  rfl

example : restrictedZoneModeAllowed false false true = true := rfl
example : restrictedZoneModeAllowed false false false = false := rfl
```

</details>

> 第二十一条　依法成立的具有农村自建房建设资质的建筑设计、施工、监理单位，可以在本市行政区域内依法承揽农村自建房的设计、施工、监理项目。
> 具有住房城乡建设领域相关行业执业资格的专业技术人员以及经培训合格的农村建筑工匠，可以在本市行政区域内依法承揽农村自建房的设计、监理项目。
> 承揽农村自建房建设业务的单位和个人应当严格执行国家相关标准、规范和操作规程等，对承揽的房屋工程质量终身负责。

[第 21 条 · 本市行政区域内设计、施工、监理项目的承揽主体资格 · 查看 Lean 形式化](晋城市农村自建房管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内设计、施工、监理项目的承揽主体资格。依法成立且有农村自建房建设资质的单位可依法承揽三类项目。具备相关执业资格的专业技术人员和经培训合格的农村建筑工匠可依法承揽设计、监理项目。 -/
inductive HouseProject where
  | design | construction | supervision

inductive HouseContractor where
  | organization (lawfullyEstablished qualified : Bool)
  | individual (qualifiedProfessional trainedRuralCraftsperson : Bool)

def meetsContractorConditions (inCity : Bool) (contractor : HouseContractor) (project : HouseProject) : Bool :=
  inCity && match contractor, project with
    | .organization established qualified, _ => established && qualified
    | .individual _ _, .construction => false
    | .individual professional craftsperson, _ => professional || craftsperson

theorem individualDoesNotQualifyForConstruction
    (professional craftsperson : Bool) :
    meetsContractorConditions true (.individual professional craftsperson) .construction = false := by
  rfl

example : meetsContractorConditions true (.individual false true) .supervision = true := rfl
example : meetsContractorConditions true (.organization false true) .construction = false := rfl
example : meetsContractorConditions false (.organization true true) .design = false := rfl
```

</details>

> 第三十条　县（市、区)人民政府应当建立农村自建房用作经营场所的预警、监管、查处工作机制,并将其纳入社会治安综合治理范畴。

[第 30 条 · 农村自建经营房的县级管理责任 · 查看 Lean 形式化](晋城市农村自建房管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村自建经营房的县级管理责任。县级政府应建立预警、监管、查处工作机制并纳入社会治安综合治理。 -/
def countyRequirementsMet
    (ruralSelfBuilt businessUse warning oversight enforcement integratedGovernance : Bool) : Bool :=
  !(ruralSelfBuilt && businessUse) || (warning && oversight && enforcement && integratedGovernance)

theorem businessPremisesRequireAllFour (w o e g : Bool) :
    countyRequirementsMet true true w o e g = (w && o && e && g) := rfl

example : countyRequirementsMet true true true true true true = true := by decide
example : countyRequirementsMet true true true true false true = false := by decide
```

</details>

### [晋城市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6)

按索引 2024-08-08 公布版本，2024-08-08 施行。

> 第三条　本条例所称地方性法规（以下简称法规），是指按照法定职权和程序，由市人民代表大会及其常务委员会制定并经省人民代表大会常务委员会批准的条例、规定、办法等规范性文件。
> 本条例所称地方政府规章（以下简称规章），是指按照法定职权和程序，由市人民政府根据法律、行政法规、本级和上级人民代表大会及其常务委员会制定的法规制定的实施细则、规定、规则、办法等规范性文件。

[第 3 条 · 地方性法规和地方政府规章 · 查看 Lean 形式化](晋城市地方立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规和地方政府规章。区分制定主体，并分别体现省人大常委会批准和上位法依据。 -/
inductive Issuer where
  | cityCongress | cityStandingCommittee | cityGovernment | other
  deriving DecidableEq

inductive Basis where
  | statute | administrativeRegulation | competentPeopleCongressRegulation | other
  deriving DecidableEq

def localRegulation (issuer : Issuer) (lawful approved normative : Bool) : Bool :=
  lawful && normative && approved &&
    (decide (issuer = .cityCongress) || decide (issuer = .cityStandingCommittee))

def governmentRule (issuer : Issuer) (basis : Basis) (lawful normative : Bool) : Bool :=
  lawful && normative && decide (issuer = .cityGovernment) && decide (basis ≠ .other)

theorem localRegulationRequiresApproval (issuer : Issuer) (lawful normative : Bool) :
    localRegulation issuer lawful false normative = false := by
  cases lawful <;> cases normative <;> rfl

example : localRegulation .cityStandingCommittee true true true = true := by decide
example : localRegulation .cityGovernment true true true = false := by decide
example : governmentRule .cityGovernment .statute true true = true := by decide
example : governmentRule .cityGovernment .other true true = false := by decide
```

</details>

> 第三十八条　经市人民代表大会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，应当按照本章规定的程序重新提出。

[第 38 条 · 未获全体会议通过的法规案 · 查看 Lean 形式化](晋城市地方立法条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获全体会议通过的法规案。市人大全体会议表决未通过，且提案人认为必须制定时，应按本章程序重新提出。 -/
def mustReintroduceUnderChapter (failedPlenaryVote proposerDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary

theorem failedBillMustBeReintroduced (failedPlenaryVote proposerDeemsNecessary : Bool)
    (vote : failedPlenaryVote = true) (necessity : proposerDeemsNecessary = true) :
    mustReintroduceUnderChapter failedPlenaryVote proposerDeemsNecessary = true := by
  simp [mustReintroduceUnderChapter, vote, necessity]

example : mustReintroduceUnderChapter true true = true := by decide
example : mustReintroduceUnderChapter true false = false := by decide
```

</details>

> 第五十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在晋城人大网、《太行日报》、“晋城在线”和其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 54 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](晋城市地方立法条例.lean#L13)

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

### [晋城市城市供水管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47)

索引公布日 2024-01-30，施行日 2024-05-01。

> 第七条　市、县（市、区）人民政府应当加强城市公共供水和应急备用水源建设，实现区域统筹、多源互补。
> 城市供水应当优化水资源配置，优先使用地表水，严格保护地下水，鼓励使用再生水、雨水等非常规水。
> 城市公共供水管网覆盖范围内，原取用地下水作为自备水源的，除确需保留的热备水源或者不可替代水源外，应当限期关闭并依法注销其取水许可证。

[第 7 条 · 公共供水管网内原有自备地下水水源 · 查看 Lean 形式化](晋城市城市供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水管网内原有自备地下水水源。原有自备水源在管网覆盖内，且不属确需保留的热备或不可替代水源时，应限期关闭并依法注销取水许可。 -/
def requiresClosureAndCancellation (covered existing necessaryHotStandby irreplaceable : Bool) : Bool :=
  covered && existing && !(necessaryHotStandby || irreplaceable)

theorem groundwaterClosureConditions (covered existing standby irreplaceable : Bool) :
    requiresClosureAndCancellation covered existing standby irreplaceable = true ↔
      covered = true ∧ existing = true ∧ standby = false ∧ irreplaceable = false := by
  cases covered <;> cases existing <;> cases standby <;> cases irreplaceable <;> decide

example : requiresClosureAndCancellation true true false false = true := by decide
example : requiresClosureAndCancellation true true false true = false := by decide
```

</details>

> 第四十条　居民二次供水设施应当独立设置，不得与消防、非饮用水等设施混用，并设置防倒流污染措施以及其他安全措施。

[第 40 条 · 居民二次供水设施的设置 · 查看 Lean 形式化](晋城市城市供水管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民二次供水设施的设置。设施应独立设置，不与消防、非饮用水等设施混用，并具备防倒流污染措施和其他安全措施。 -/
def secondarySupplyComplies (independent mixed backflowProtection otherSafety : Bool) : Bool :=
  independent && !mixed && backflowProtection && otherSafety

theorem secondarySupplyConditions (independent mixed backflowProtection otherSafety : Bool) :
    secondarySupplyComplies independent mixed backflowProtection otherSafety = true ↔
      independent = true ∧ mixed = false ∧ backflowProtection = true ∧ otherSafety = true := by
  cases independent <;> cases mixed <;> cases backflowProtection <;> cases otherSafety <;> decide

example : secondarySupplyComplies true false true true = true := by decide
example : secondarySupplyComplies true true true true = false := by decide
```

</details>

### [晋城市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a)

索引公布日 2019-12-06，施行日 2020-01-01。

> 第三条　城市绿化应当坚持政府主导、科学规划、公众参与、因地制宜、建管并重的原则，注重生态效益、植物搭配和景观美化，突出地域历史文化特色。

[第 3 条 · 公众参与与因地制宜 · 查看 Lean 形式化](晋城市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众参与与因地制宜。城市绿化同时坚持公众参与与因地制宜。 -/
def participatoryAndLocallyAdapted (publicParticipation localAdaptation : Bool) : Bool :=
  publicParticipation && localAdaptation

theorem participationAloneInsufficient :
    participatoryAndLocallyAdapted true false = false := rfl

example : participatoryAndLocallyAdapted true true = true := rfl
example : participatoryAndLocallyAdapted false true = false := rfl
```

</details>

> 第十四条　城市在规划和建设时，应当按照下列规定预留公园用地。
> 每十平方公里规划至少一处占地面积十二万平方米以上的综合性公园绿地。
> 按照三百米服务半径，规划至少一处二千至五千平方米的公园绿地；五百米服务半径，规划至少一处五千平方米以上的公园绿地。

[第 14 条 · 三百米服务半径内单处公园绿地的面积 · 查看 Lean 形式化](晋城市城市绿化条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三百米服务半径内单处公园绿地的面积。三百米服务半径内至少规划一处面积为二千至五千平方米的公园绿地。 -/
def hasNearbyPark (areasWithin300m : List Nat) : Prop :=
  ∃ area ∈ areasWithin300m, 2000 ≤ area ∧ area ≤ 5000

theorem nearbyParkAreaBounds {area : Nat}
    (h : hasNearbyPark [area]) : 2000 ≤ area ∧ area ≤ 5000 := by
  simpa [hasNearbyPark] using h

example : hasNearbyPark [2000, 5200] := by
  exact ⟨2000, by simp, by decide, by decide⟩

example : ¬ hasNearbyPark [1999, 5001] := by
  simp [hasNearbyPark]
```

</details>

### [晋城市基层医疗卫生服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb)

索引公布日 2025-04-03，施行日 2025-06-01。

> 第三十六条　鼓励二级以上医院与县（市、区）级医院、基层医疗卫生机构组建医疗联合体，鼓励区域内专科医院与基层医疗卫生机构建立专科联盟合作体系。

[第 36 条 · 第一项组建医疗联合体 · 查看 Lean 形式化](晋城市基层医疗卫生服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项组建医疗联合体。按医院等级及两类合作机构判断鼓励情形 -/
def encouragedMedicalUnion (hospitalLevel : Nat) (hasCountyHospital hasPrimaryInstitution : Bool) : Bool :=
  decide (2 ≤ hospitalLevel) && hasCountyHospital && hasPrimaryInstitution

theorem levelOneOutsideUnionEncouragement (hasCountyHospital hasPrimaryInstitution : Bool) :
    encouragedMedicalUnion 1 hasCountyHospital hasPrimaryInstitution = false := by
  rfl

example : encouragedMedicalUnion 2 true true = true := by decide
example : encouragedMedicalUnion 3 false true = false := by decide
```

</details>

> 第四十三条　鼓励公民、法人和其他组织对基层医疗卫生工作进行社会监督。任何组织和个人对违反本条例规定的行为，有权向市、县（市、区）人民政府卫生健康主管部门和其他有关部门投诉、举报。
> 市、县（市、区）人民政府卫生健康主管部门应当加强基层医疗卫生服务投诉举报平台建设，拓宽投诉举报渠道，依法及时核查和处理，主动向举报人反馈相关处理情况或者处理意见，并对举报人的个人信息保密。

[第 43 条 · 第二款举报处理 · 查看 Lean 形式化](晋城市基层医疗卫生服务促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款举报处理。处理包括及时依法核处、反馈处理情况或者意见及对个人信息保密 -/
def adequateReportHandling (timelyLawfulHandling feedbackOnStatus feedbackOnOpinion confidential : Bool) : Bool :=
  timelyLawfulHandling && (feedbackOnStatus || feedbackOnOpinion) && confidential

theorem missingFeedbackFailsReportHandling (handled confidential : Bool) :
    adequateReportHandling handled false false confidential = false := by
  cases handled <;> rfl

example : adequateReportHandling true false true true = true := by decide
example : adequateReportHandling true true false false = false := by decide
```

</details>

### [晋城市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337)

索引公布日 2020-06-19，施行日 2020-06-19。

> 第二十三条　市、县（市、区）建成区内的裸露地面和城乡结合部暂不开发的裸露土地，宜绿化的，应当实施绿化；不宜绿化的，应当实施固化、硬化或者透水铺装，消除裸露地面扬尘污染。
> 绿化、固化、硬化或者透水铺装的责任人按照下列规定确定：国有土地由使用人或者管理人负责；集体土地由所有人或者使用人负责；没有使用人或者管理人的国有土地，由市、县（市、区）人民政府确定的部门负责。

[第 23 条 · 适用范围内裸露土地的扬尘防治方式 · 查看 Lean 形式化](晋城市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围内裸露土地的扬尘防治方式。适宜绿化的应绿化，不宜绿化的应固化、硬化或透水铺装。 -/
def bareGroundTreatment (suitable planted stabilized hardened permeable : Bool) : Bool :=
  if suitable then planted else stabilized || hardened || permeable

theorem alternativeTreatmentRequired {suitable planted stabilized hardened permeable : Bool}
    (h : bareGroundTreatment suitable planted stabilized hardened permeable = true)
    (unsuitable : suitable = false) : stabilized || hardened || permeable = true := by
  simpa [bareGroundTreatment, unsuitable] using h

example : bareGroundTreatment false false false false true = true := by decide
example : bareGroundTreatment true false true true true = false := by decide
```

</details>

> 第二十五条　市、县（市、区）人民政府应当划定并公布禁煤区，禁煤区范围内除煤电、集中供热和原料用煤企业外，禁止向禁煤区运输或者在禁煤区内储存、销售、燃用散煤或者煤制品。

[第 25 条 · 禁煤区内散煤或煤制品交易及使用相关禁令 · 查看 Lean 形式化](晋城市大气污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁煤区内散煤或煤制品交易及使用相关禁令。向禁煤区运输或在区内储存、销售、燃用散煤或煤制品，煤电、集中供热和原料用煤企业除外。 -/
def coalRestriction (listedFuel listedZoneActivity coalPower centralHeating feedstock : Bool) : Bool :=
  listedFuel && listedZoneActivity && !(coalPower || centralHeating || feedstock)

theorem heatingEnterpriseException (listedFuel listedZoneActivity coalPower feedstock : Bool) :
    coalRestriction listedFuel listedZoneActivity coalPower true feedstock = false := by
  simp [coalRestriction]

example : coalRestriction true true false false false = true := by decide
example : coalRestriction true true false false true = false := by decide
```

</details>

### [晋城市太行古堡群保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33)

索引公布日 2018-12-05，施行日 2019-01-01。

> 第十二条　鼓励古堡所有权人以古堡入股，企业或者个人采用出资、租用等方式，参与古堡的开发利用，并依法享有收益权。

[第 12 条 · 出资参与和收益权 · 查看 Lean 形式化](晋城市太行古堡群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出资参与和收益权。只建模古堡所有权人以古堡入股及企业或个人以出资、租用参与开发利用的列举方式，并保留依法享有收益权的条件。 -/
inductive DevelopmentMeans where
  | castleShare | capital | lease | other

def listedDevelopment (ownerOfCastle enterprise individual participates : Bool)
    (means : DevelopmentMeans) : Bool :=
  participates && (match means with
    | .castleShare => ownerOfCastle
    | .capital | .lease => enterprise || individual
    | .other => false)

def listedReturn (ownerOfCastle enterprise individual participates lawful : Bool)
    (means : DevelopmentMeans) : Bool :=
  listedDevelopment ownerOfCastle enterprise individual participates means && lawful

theorem investmentOrLeaseReturns (owner enterprise individual : Bool) (means : DevelopmentMeans)
    (party : (enterprise || individual) = true)
    (route : means = .capital ∨ means = .lease) :
    listedReturn owner enterprise individual true true means = true := by
  rcases route with rfl | rfl <;> simp [listedReturn, listedDevelopment, party]

example : listedReturn true false false true true .castleShare = true := rfl
example : listedReturn false true false true false .lease = false := rfl
```

</details>

> 第十三条　鼓励在古堡开展下列经营项目和活动：
> （一）文化宣传展览；
> （二）传统手工作坊、民间工艺及旅游产品制作；
> （三）民俗客栈、饭店；
> （四）传统娱乐业及民间艺术表演活动；
> （五）民间工艺品依法收藏、交易、展示活动；
> （六）其他符合法律法规的活动。

[第 13 条 · 在古堡开展的活动 · 查看 Lean 形式化](晋城市太行古堡群保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在古堡开展的活动。区分本条列举的一般活动、须依法开展的民间工艺品活动以及其他符合法律法规的活动。 -/
inductive CastleActivity where
  | exhibition | traditionalMaking | innOrRestaurant | traditionalPerformance
  | folkCraftCollectionTradeDisplay | other

def encouragedCastleActivity (inCastle lawful : Bool) (activity : CastleActivity) : Bool :=
  inCastle && (match activity with
    | .folkCraftCollectionTradeDisplay | .other => lawful
    | _ => true)

theorem conditionedActivityRequiresLawfulness (inCastle lawful : Bool) (activity : CastleActivity)
    (kind : activity = .folkCraftCollectionTradeDisplay ∨ activity = .other)
    (encouraged : encouragedCastleActivity inCastle lawful activity = true) : lawful = true := by
  rcases kind with rfl | rfl <;>
    cases inCastle <;> cases lawful <;> simp_all [encouragedCastleActivity]

example : encouragedCastleActivity true true .other = true := rfl
example : encouragedCastleActivity true false .folkCraftCollectionTradeDisplay = false := rfl
example : encouragedCastleActivity false true .exhibition = false := rfl
```

</details>

### [晋城市延河泉域和三姑泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0)

索引公布日 2022-12-13，施行日 2023-05-01。

> 第十一条　延河泉域重点保护区范围：
> 延河泉水出露处保护区：以泉口为中心，周围一平方公里范围的河谷及山地。
> 下河泉保护区：沿沁河河谷，北起润城、刘善村北，向南沿沁河河谷经河头、下河、东庄北至阳城水轮泵站西边河谷；沿芦苇河河谷向上游经八甲口、上孔至美泉南的河谷中。

[第 11 条 · 延河泉域重点保护区 · 查看 Lean 形式化](晋城市延河泉域和三姑泉域水资源保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 延河泉域重点保护区。使用条文地貌与河谷边界作为输入，单独处理以延河泉口为中心的一平方公里范围。 -/
structure YanheLocation where
  inOneSquareKilometerAroundOutlet : Bool
  valleyAtOutlet : Bool
  mountainAtOutlet : Bool
  qinValleyRunchengLiushanNorthToWestOfYangchengPumpStation : Bool
  luweiValleyUpstreamViaBajiakouAndShangkongToSouthOfMeiquan : Bool

def yanheKeyZone (p : YanheLocation) : Bool :=
  (p.inOneSquareKilometerAroundOutlet && (p.valleyAtOutlet || p.mountainAtOutlet)) ||
    p.qinValleyRunchengLiushanNorthToWestOfYangchengPumpStation ||
    p.luweiValleyUpstreamViaBajiakouAndShangkongToSouthOfMeiquan

theorem outletMountainsAreProtected (p : YanheLocation)
    (inside : p.inOneSquareKilometerAroundOutlet = true)
    (mountain : p.mountainAtOutlet = true) : yanheKeyZone p = true := by
  simp [yanheKeyZone, inside, mountain]

example : yanheKeyZone ⟨false, false, false, true, false⟩ = true := by decide
example : yanheKeyZone ⟨true, false, false, false, false⟩ = false := by decide
```

</details>

> 第十二条　三姑泉域重点保护区范围：
> 郭壁泉重点保护区：沿丹河北起河东村，南至苇滩，包括两岸五百米及五七一六厂。
> 三姑泉重点保护区：北起南背村南五百米，西至双窑村东及怀峪村一带，南至省界。
> 高平丹河渗漏段重点保护区：北起南王庄，南至韩庄，西至太焦铁路以西三百米，东至丹河现代河道东五百米。
> 白水河灰岩渗漏段重点保护区：北起晋城市区以南二零八国道，自北而南沿白水河至甘寺，包括东、西两岸各五百米。

[第 12 条 · 三姑泉域重点保护区 · 查看 Lean 形式化](晋城市延河泉域和三姑泉域水资源保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三姑泉域重点保护区。按四处保护区分别表示文中地理边界，以米计量河岸距离。 -/
structure SanguLocation where
  danRiverHedongToWeitan : Bool
  danRiverBankDistance : Nat
  inFactory5716 : Bool
  insideSanguVillageAndProvincialBounds : Bool
  betweenNanwangzhuangAndHanzhuang : Bool
  insideTaijiaoWest300AndModernDanEast500 : Bool
  baishuiFromNationalHighway208ToGansi : Bool
  baishuiBankDistance : Nat

def sanguKeyZone (p : SanguLocation) : Bool :=
  (p.danRiverHedongToWeitan && decide (p.danRiverBankDistance ≤ 500)) ||
    p.inFactory5716 || p.insideSanguVillageAndProvincialBounds ||
    (p.betweenNanwangzhuangAndHanzhuang && p.insideTaijiaoWest300AndModernDanEast500) ||
    (p.baishuiFromNationalHighway208ToGansi && decide (p.baishuiBankDistance ≤ 500))

theorem baishuiIncludesFiveHundredMeters (p : SanguLocation)
    (reach : p.baishuiFromNationalHighway208ToGansi = true)
    (distance : p.baishuiBankDistance = 500) : sanguKeyZone p = true := by
  simp [sanguKeyZone, reach, distance]

example : sanguKeyZone ⟨false, 900, true, false, false, false, false, 900⟩ = true := by decide
example : sanguKeyZone ⟨false, 900, false, false, false, false, true, 501⟩ = false := by decide
```

</details>

> 第二十二条　在泉域保护范围内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向当地县（市、区）人民政府水行政主管部门备案。勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位和个人不得擅自将勘探孔变更为水源井。
> 水行政主管部门协助自然资源主管部门对泉域内地质勘探进行监督。

[第 22 条 · 泉域保护范围内水文地质勘探的许可、备案及勘探后封孔 · 查看 Lean 形式化](晋城市延河泉域和三姑泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 泉域保护范围内水文地质勘探的许可、备案及勘探后封孔。须持自然资源主管部门颁发的勘查许可证并向当地县级水行政主管部门备案；勘探结束后，对无需保留的钻孔须限期封闭 -/
def explorationFormalities (holdsLicense filedWithLocalWaterAuthority : Bool) : Bool :=
  holdsLicense && filedWithLocalWaterAuthority

def closureRequired (explorationEnded retainedForMonitoringOrExperiments : Bool) : Bool :=
  explorationEnded && !retainedForMonitoringOrExperiments

theorem completedExplorationRequiresClosure
    (holdsLicense filedWithLocalWaterAuthority : Bool)
    (h : explorationFormalities holdsLicense filedWithLocalWaterAuthority = true) :
    holdsLicense = true ∧ filedWithLocalWaterAuthority = true ∧
      closureRequired true false = true := by
  cases holdsLicense <;> cases filedWithLocalWaterAuthority <;>
    simp_all [explorationFormalities, closureRequired]

example : explorationFormalities true true = true ∧ closureRequired true false = true := by decide
example : explorationFormalities true false = false ∧ closureRequired true true = false := by decide
```

</details>

### [晋城市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f)

索引公布日 2018-09-30，施行日 2018-10-01。

> 第十八条　市、县（市、区）人民政府及其有关部门应当科学规划,合理布局,建设完善市政、交通、生活、环卫、公共文化、休闲娱乐等有关设施。
> 前款规定设施的经营管理单位应当加强日常检查,保证设施完好、整洁有序。

[第 18 条 · 第二款所列经营管理义务 · 查看 Lean 形式化](晋城市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列经营管理义务。经营管理者对第一款所列设施承担日常检查及维持设施完好、整洁有序的义务。 -/
def meetsFacilityManagementDuties (routineInspection intact cleanOrderly : Bool) : Bool :=
  routineInspection && intact && cleanOrderly

theorem missingRoutineInspection (intact cleanOrderly : Bool) :
    meetsFacilityManagementDuties false intact cleanOrderly = false := rfl

example : meetsFacilityManagementDuties true true true = true := rfl
example : meetsFacilityManagementDuties true true false = false := rfl
```

</details>

> 第二十八条　街道、社区可以从热心公益的人员中聘请文明行为协管员、监督员，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作。

[第 28 条 · 街道、社区聘请协管员或监督员的人选范围 · 查看 Lean 形式化](晋城市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道、社区聘请协管员或监督员的人选范围。街道和社区可以从热心公益的人员中聘请文明行为协管员、监督员。 -/
inductive AppointingBody where
  | street
  | community
  | other

def canAppointCivilityWorker (body : AppointingBody) (publicSpirited : Bool) : Bool :=
  match body with
  | .street | .community => publicSpirited
  | .other => false

theorem communityAndStreetCandidate (publicSpirited : Bool) :
    canAppointCivilityWorker .community publicSpirited = publicSpirited ∧
    canAppointCivilityWorker .street publicSpirited = publicSpirited := ⟨rfl, rfl⟩

example : canAppointCivilityWorker .community true = true := rfl
example : canAppointCivilityWorker .street false = false := rfl
example : canAppointCivilityWorker .other true = false := rfl
```

</details>

### [晋城市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4)

索引公布日 2022-07-25，施行日 2023-01-01。

> 第三十六条　机动车应当在规定地点停放。在非禁止停车的路段临时停放车辆时，应当紧靠道路右侧，不得妨碍其他车辆、行人通行，且驾驶人不得离开车辆，上下人员或者装卸物品后立即驶离。

[第 36 条 · 第二句 · 查看 Lean 形式化](晋城市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。将适用路段与靠右、不妨碍通行、驾驶人未离车及作业结束后立即驶离的要求一并检验 -/
def temporaryStopConforms (nonProhibitedSegment : Prop)
    (keepsRight blocksOtherVehicles blocksPedestrians driverLeaves departsImmediatelyAfterTask : Bool) : Prop :=
  nonProhibitedSegment ∧ keepsRight = true ∧ blocksOtherVehicles = false ∧
    blocksPedestrians = false ∧ driverLeaves = false ∧ departsImmediatelyAfterTask = true

theorem temporaryStopRequiresDriverAndDeparture {segment right vehicles pedestrians leaves departs}
    (h : temporaryStopConforms segment right vehicles pedestrians leaves departs) :
    leaves = false ∧ departs = true :=
  h.2.2.2.2

example : temporaryStopConforms True true false false false true := by
  exact ⟨True.intro, rfl, rfl, rfl, rfl, rfl⟩

example : ¬ temporaryStopConforms True true false true false true := by
  intro h
  cases h.2.2.2.1
```

</details>

> 第三十九条　任何单位和个人不得在道路临时停车泊位上设置地桩、地锁等障碍，或者以其他方式阻碍、影响道路临时停车泊位的使用，但因市政公用设施日常维护或者大修改造等需要影响泊位使用的除外。

[第 39 条 · 全条 · 查看 Lean 形式化](晋城市机动车停车条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。道路临时停车泊位受阻时，检验是否有条文列明的市政公用设施维护或大修改造需要 -/
def prohibitedObstructionOfRoadSpace (roadSpace obstructs maintenanceNeed overhaulNeed : Bool) : Prop :=
  roadSpace = true ∧ obstructs = true ∧ maintenanceNeed = false ∧ overhaulNeed = false

theorem obstructionWithoutListedMaintenance {maintenance overhaul : Bool}
    (hMaintenance : maintenance = false) (hOverhaul : overhaul = false) :
    prohibitedObstructionOfRoadSpace true true maintenance overhaul :=
  ⟨rfl, rfl, hMaintenance, hOverhaul⟩

example : prohibitedObstructionOfRoadSpace true true false false := by
  unfold prohibitedObstructionOfRoadSpace
  decide

example : ¬ prohibitedObstructionOfRoadSpace true true true false := by
  unfold prohibitedObstructionOfRoadSpace
  decide
```

</details>

### [晋城市村庄规划建设条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9)

索引公布日 2019-12-06，施行日 2020-01-01。

> 第十条　村庄规划的规划期限一般为十五年，自规划批准之日起计算。

[第 10 条 · 普通规划期限 · 查看 Lean 形式化](晋城市村庄规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通规划期限。通常期限为十五年，自规划批准时起算 -/
def ordinaryPlanElapsed (approvalYear observationYear : Nat) : Bool :=
  decide (approvalYear + 15 ≤ observationYear)

theorem ordinaryPlanMaturesAtFifteen (approvalYear : Nat) :
    ordinaryPlanElapsed approvalYear (approvalYear + 15) = true := by
  simp [ordinaryPlanElapsed]

example : ordinaryPlanElapsed 2020 2035 = true := by decide
example : ordinaryPlanElapsed 2020 2034 = false := by decide
```

</details>

> 第二十九条　鼓励和支持各类金融机构创新服务模式，为农业农村发展提供金融支持。

[第 29 条 · 金融服务鼓励 · 查看 Lean 形式化](晋城市村庄规划建设条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 金融服务鼓励。鼓励各类金融机构创新服务模式以支持农业农村发展 -/
def withinRuralFinanceEncouragement
    (financialInstitution innovativeService supportsAgriculturalAndRuralDevelopment : Bool) :
    Bool :=
  financialInstitution && innovativeService && supportsAgriculturalAndRuralDevelopment

theorem innovativeRuralFinanceEncouraged :
    withinRuralFinanceEncouragement true true true = true := by decide

example : withinRuralFinanceEncouragement true true true = true := by decide
example : withinRuralFinanceEncouragement true false true = false := by decide
example : withinRuralFinanceEncouragement true true false = false := by decide
```

</details>

### [晋城市民宿促进与管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b)

索引公布日 2025-04-03，施行日 2025-05-01。

> 第十七条　市、县（市、区）人民政府在民宿经营证照办理中应当严格落实“属地申报、证照联办、告知承诺制”等工作要求，优化证照办理流程，主动上门为民宿经营者提供便捷、规范的证照办理服务。

[第 17 条 · 民宿经营证照办理 · 查看 Lean 形式化](晋城市民宿促进与管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民宿经营证照办理。分别核对属地申报、证照联办、告知承诺、流程优化和主动上门服务 -/
def licensingStepsMet (localFiling jointLicensing noticeAndCommitment
    improvedProcess proactiveOnsiteService : Bool) : Bool :=
  localFiling && jointLicensing && noticeAndCommitment &&
    improvedProcess && proactiveOnsiteService

theorem onsite_service_required (onsite : Bool) :
    licensingStepsMet true true true true onsite = onsite := rfl

example : licensingStepsMet true true true true true = true := rfl
example : licensingStepsMet true true true true false = false := rfl
```

</details>

> 第二十六条　民宿经营者应当加强卫生管理，保持环境卫生整洁，公共用品用具要一客一换一消毒，一次性用品用具要一客一换；直接为顾客服务的人员应当持有效健康证明。

[第 26 条 · 民宿用品用具更换要求 · 查看 Lean 形式化](晋城市民宿促进与管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民宿用品用具更换要求。公共用品用具逐客更换并消毒，一次性用品用具逐客更换 -/
def guestSupplyHygiene (sharedReplaced sharedDisinfected disposableReplaced : Bool) : Bool :=
  sharedReplaced && sharedDisinfected && disposableReplaced

theorem shared_items_also_need_disinfection (disinfected : Bool) :
    guestSupplyHygiene true disinfected true = disinfected := by
  cases disinfected <;> rfl

example : guestSupplyHygiene true true true = true := rfl
example : guestSupplyHygiene true false true = false := rfl
```

</details>

### [晋城市沁河流域生态保护与修复条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780)

索引公布日 2024-10-14，施行日 2024-10-14。

> 第三十二条　市、县（市、区）生态环境主管部门应当加强农业面源污染治理工作的监督管理。市、县（市、区）农业农村主管部门应当指导农产品产地环境管理和农业清洁生产，积极推广测土配方施肥等技术以及低毒低残留农药，组织开展病虫害绿色防控，实施农药、化肥减量工程。

[第 32 条 · 农业面源污染治理分工 · 查看 Lean 形式化](晋城市沁河流域生态保护与修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业面源污染治理分工。生态环境主管部门负责监督管理，农业农村主管部门承担产地环境管理和农业清洁生产指导以及推广、绿色防控和减量职责。 -/
def agriculturalPollutionDuties
    (supervision guidance promotion greenControl reduction : Bool) : Bool :=
  supervision && guidance && promotion && greenControl && reduction

theorem agriculturalPollutionDutiesIncludeSupervision (g p c r : Bool) :
    agriculturalPollutionDuties false g p c r = false := by
  rfl

example : agriculturalPollutionDuties true true true true true = true := by decide
example : agriculturalPollutionDuties true true true true false = false := by decide
```

</details>

> 第四十九条　市、县（市、区）人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，报告内容应当包括沁河流域生态保护与修复的相关情况，并向社会公开。

[第 49 条 · 年度环境报告范围 · 查看 Lean 形式化](晋城市沁河流域生态保护与修复条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度环境报告范围。市、县（市、区）政府向本级人大或其常委会作年度环境报告时，应包括沁河流域生态保护与修复相关情况并向社会公开。 -/
def annualQinReport (toCongress toStandingCommittee includesQin publicReport : Bool) : Bool :=
  (toCongress || toStandingCommittee) && includesQin && publicReport

theorem annualReportToStandingCommittee (includesQin publicReport : Bool) :
    annualQinReport false true includesQin publicReport = (includesQin && publicReport) := by
  cases includesQin <;> rfl

example : annualQinReport false true true true = true := by decide
example : annualQinReport true false true false = false := by decide
```

</details>

### [晋城市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1)

索引公布日 2023-12-06，施行日 2024-05-01。

> 第二十条　新建、改建、扩建工程项目应当按照下列规定同步配套建设海绵城市设施：
> （一）道路与广场建设应当增强绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等扩大使用透水铺装，推行道路与广场雨水的收集、净化和利用；
> （二）公园和绿地建设应当采取雨水花园、下沉式绿地、小微湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间；
> （三）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用、微地形等措施，提高建筑与小区雨水的积存和滞蓄能力；
> （四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管的建设和改造应当控制渗漏和合流制污水溢流污染；
> （五）城市坑塘、河湖、湿地等水体的整治应当注重恢复和保护水系的自然连通，采取控源截污、清淤疏浚、生态修复等措施，恢复河流的自我净化、自我修复功能，构建城市良性水循环系统，改善水环境质量；
> （六）海绵城市建设的其他要求。

[第 20 条 · 第二项中新建、改建、扩建工程的公园和绿地建设 · 查看 Lean 形式化](晋城市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项中新建、改建、扩建工程的公园和绿地建设。公园和绿地建设须同步配套建设海绵城市设施，采取低影响开发措施并为滞蓄周边区域雨水提供空间 -/
inductive ProjectWork where
  | newBuild | renovation | expansion | other
  deriving DecidableEq

def parkRequirements (work : ProjectWork)
    (isParkOrGreenSpace simultaneous lowImpact retentionSpace : Bool) : Bool :=
  match work with
  | .newBuild | .renovation | .expansion =>
      !isParkOrGreenSpace || (simultaneous && lowImpact && retentionSpace)
  | .other => true

theorem renovatedParkRequirements (simultaneous lowImpact retentionSpace : Bool) :
    parkRequirements .renovation true simultaneous lowImpact retentionSpace = true ↔
    simultaneous = true ∧ lowImpact = true ∧ retentionSpace = true := by
  cases simultaneous <;> cases lowImpact <;> cases retentionSpace <;> decide

example : parkRequirements .newBuild true true true true = true := by decide
example : parkRequirements .expansion true true true false = false := by decide
```

</details>

> 第二十一条　海绵城市建设设施设备在国家规定及合同约定的保修期限和保修范围内的，由建设单位或者合同约定的单位负责运行维护和管理；超过保修期限和保修范围的或未有明确合同约定的，按照下列规定进行运行维护和管理：
> （一）城市公共绿地、道路、广场、水系、排水管网、停车场等市政公用基础设施项目的海绵设施设备由相关主管部门或者其委托的单位负责运行维护和管理；
> （二）公共建筑、住宅小区、工业厂区等项目的海绵设施设备，由所有权人或者其委托的物业服务单位负责运行维护和管理；
> （三）通过政府和社会资本合作、政府购买服务等模式建设的海绵城市设施设备，按照合同约定进行运行维护和管理；
> （四）运行维护责任人不明确的，按照“谁使用、谁维护”的原则对海绵城市建设设施设备进行运行维护和管理。

[第 21 条 · 第一项的市政公用基础设施项目 · 查看 Lean 形式化](晋城市海绵城市建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的市政公用基础设施项目。已确定适用保修期及保修范围以外或合同未明确时的责任规则时，由相关主管部门或其委托单位负责 -/
def municipalMaintenanceAssignment
    (fallbackApplies isMunicipalPublicInfrastructure
      assignedToDepartment assignedToDelegate : Bool) : Bool :=
  !(fallbackApplies && isMunicipalPublicInfrastructure) ||
    assignedToDepartment || assignedToDelegate

theorem missingMunicipalMaintenanceAssignment
    (fallbackApplies isMunicipalPublicInfrastructure : Bool) :
    municipalMaintenanceAssignment fallbackApplies isMunicipalPublicInfrastructure false false =
        false ↔ fallbackApplies = true ∧ isMunicipalPublicInfrastructure = true := by
  cases fallbackApplies <;> cases isMunicipalPublicInfrastructure <;> decide

example : municipalMaintenanceAssignment true true false true = true := by decide
example : municipalMaintenanceAssignment true true false false = false := by decide
```

</details>

> 第二十二条　海绵城市设施运行和维护单位应当建立健全管理机制，按照下列要求确保海绵城市设施设备功能稳定、长效运行：
> （一）对海绵城市重要设施设备进行标识、登记造册；
> （二）对海绵城市设施设备进行巡查、清理、养护和维修，并制定应急处置预案；
> （三）对运行维护人员开展教育和培训；
> （四）法律法规规定的其他责任

[第 22 条 · 第一项的重要设施设备标识和登记造册 · 查看 Lean 形式化](晋城市海绵城市建设管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的重要设施设备标识和登记造册。运行维护单位须为重要设施设备同时落实标识和登记造册 -/
def equipmentRecording (important marked registered : Bool) : Bool :=
  !important || (marked && registered)

theorem markedImportantEquipmentNeedsRegistration (registered : Bool) :
    equipmentRecording true true registered = registered := by
  rfl

example : equipmentRecording true true true = true := by decide
example : equipmentRecording true true false = false := by decide
```

</details>

### [晋城市湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275)

索引公布日 2023-08-11，施行日 2024-01-01。

> 第十条　在河道管理范围内规划建设湿地公园的，应当经过水行政主管部门同意，其工程设施应当符合防洪标准、岸线规划和其他技术要求，不得危害堤防安全、影响河势稳定、妨碍行洪畅通。
> 规划建设湿地公园应当统筹考虑河流上下游、左右岸，维护河流的系统性，维持湿地生物多样性以及湿地生态系统结构与功能的完整性。

[第 10 条 · 河道管理范围内的水行政同意 · 查看 Lean 形式化](晋城市湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内的水行政同意。在河道管理范围内须同时满足同意、工程标准与河道保护条件 -/
def riverScopeConditions (approval floodStandard shorelinePlan technicalRequirements
    leveeSafe riverStable floodPassageClear : Bool) : Bool :=
  approval && floodStandard && shorelinePlan && technicalRequirements &&
    leveeSafe && riverStable && floodPassageClear

theorem river_scope_requires_water_approval (approval : Bool) :
    riverScopeConditions approval true true true true true true = approval := by
  cases approval <;> rfl

example : riverScopeConditions true true true true true true true = true := rfl
example : riverScopeConditions true true true true true false true = false := rfl
```

</details>

> 第二十二条　除国家另有规定外，湿地公园内禁止下列行为：
> （一）开（围）垦、填埋或者排干湿地；
> （二）截断湿地水源；
> （三）挖沙、采矿；
> （四）倾倒有毒有害物质、废弃物、垃圾；
> （五）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合主体功能定位的建设项目和开发活动；
> （六）破坏野生动物栖息地和迁徙通道、鱼类洄游通道，滥采滥捕野生动植物；
> （七）引入外来物种；
> （八）擅自放牧、捕捞、取土、取水、排污、放生；
> （九）其他破坏湿地及其生态功能的活动。

[第 22 条 · 园内挖沙采矿及国家另有规定的例外 · 查看 Lean 形式化](晋城市湿地公园保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园内挖沙采矿及国家另有规定的例外。园内挖沙或采矿触发本条第三项禁令，受国家另有规定的例外约束 -/
def extractionBanned (inPark sandDigging mining nationalException : Bool) : Bool :=
  inPark && (sandDigging || mining) && !nationalException

theorem national_exception_prevents_extraction_ban (inPark sandDigging mining : Bool) :
    extractionBanned inPark sandDigging mining true = false := by
  simp [extractionBanned]

example : extractionBanned true false true false = true := rfl
example : extractionBanned true true false true = false := rfl
```

</details>

### [晋城市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739)

索引公布日 2022-12-13，施行日 2023-05-01。

> 第十三条　业主委员会委员及候补委员的候选人通过下列方式产生：
> （一）社区（村）党组织推荐；
> （二）居（村）民委员会推荐；
> （三）业主自荐或者联名推荐。
> 业主大会筹备组应当从前款规定方式推荐的人选中确定正式候选人名单，报街道办事处、乡（镇）人民政府审核。
> 鼓励和支持业主中的党员、人大代表、政协委员、公职人员、网格员、楼栋长积极参选业主委员会委员、候补委员。

[第 13 条 · 正式候选人名单来源及审核 · 查看 Lean 形式化](晋城市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正式候选人名单来源及审核。核对推荐方式及名单是否报审核。 -/
def candidateProcess (party community selfNomination joint submitted : Bool) : Bool :=
  (party || community || selfNomination || joint) && submitted

theorem selfNominationWithSubmission (party community joint : Bool) :
    candidateProcess party community true joint true = true := by
  simp [candidateProcess]

example : candidateProcess false false false true true = true := by decide
example : candidateProcess true false false false false = false := by decide
```

</details>

> 第十六条　业主委员会由业主大会选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主的监督。
> 业主委员会委员人数为五至十五人的单数，任期为三至五年，具体由业主大会决定，任期届满自行终止，可以连选连任。

[第 16 条 · 委员人数及任期 · 查看 Lean 形式化](晋城市物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员人数及任期。委员人数须为五至十五的单数，任期须为三至五年。 -/
def committeeLimits (members years : Nat) : Bool :=
  decide (5 ≤ members ∧ members ≤ 15 ∧ members % 2 = 1 ∧ 3 ≤ years ∧ years ≤ 5)

theorem evenMembershipFails (members years : Nat) (even : members % 2 = 0) :
    committeeLimits members years = false := by
  simp [committeeLimits, even]

example : committeeLimits 15 5 = true := by decide
example : committeeLimits 11 6 = false := by decide
example : committeeLimits 14 3 = false := by decide
```

</details>

### [晋城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08)

索引公布日 2020-12-03，施行日 2021-10-01。

> 第四条　生活垃圾按照可回收物、有害垃圾、厨余垃圾、其他垃圾进行分类。大件垃圾和装修垃圾单独分类。
> 农村地区的生活垃圾分类标准可以由县（市、区）人民政府根据本地实际适当调整。

[第 4 条 · 生活垃圾分类标准 · 查看 Lean 形式化](晋城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类标准。生活垃圾分为四类，大件垃圾和装修垃圾单独分类。县级政府可根据本地实际适当调整农村地区的标准。 -/
def localAdjustmentAllowed (rural countyGovernment basedOnLocalConditions : Bool) : Bool :=
  rural && countyGovernment && basedOnLocalConditions

theorem nonRuralAreasExcludeAdjustment (countyGovernment basedOnLocalConditions : Bool) :
    localAdjustmentAllowed false countyGovernment basedOnLocalConditions = false := by rfl

example : localAdjustmentAllowed true true true = true := by decide
example : localAdjustmentAllowed true false true = false := by decide
```

</details>

> 第三十四条　不得将不同种类生活垃圾混合投放。
> 不得将建筑垃圾、工业固体废物、医疗废物、危险废物等混入生活垃圾进行投放。
> 大件垃圾、装修垃圾不得投放至生活垃圾收集容器内。
> 动物的尸骸按照有关动物防疫法律、法规的规定处理，不得投放至生活垃圾收集容器内。

[第 34 条 · 混合投放及收集容器禁投情形 · 查看 Lean 形式化](晋城市生活垃圾分类管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 混合投放及收集容器禁投情形。分类后的生活垃圾不得混投。大件垃圾、装修垃圾和动物尸骸不得投放至生活垃圾收集容器。 -/
def prohibitedDisposal (mixedHouseholdKinds extraneousWasteMixedIn householdContainer
    bulkyWaste renovationWaste animalRemains : Bool) : Bool :=
  mixedHouseholdKinds || extraneousWasteMixedIn ||
    (householdContainer && (bulkyWaste || renovationWaste || animalRemains))

theorem renovationWasteAloneProhibitedInCollectionContainer :
    prohibitedDisposal false false true false true false = true := by decide

example : prohibitedDisposal true false false false false false = true := by decide
example : prohibitedDisposal false false false false true false = false := by decide
```

</details>

### [晋城市电动汽车充电基础设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb)

索引公布日 2026-04-21，施行日 2026-06-01。

> 第十五条　公用和专用充电基础设施所有权人，应当对投入运营和使用的充电设施，在市级监测服务平台办理信息登记。自用充电设施所有权人，可自行或委托维护管理单位在市级监测服务平台进行信息登记。
> 充电基础设施运营期间，所有权人或者运营主体发生变更或者有改扩建等情形的，应当30日内进行变更登记。
> 充电基础设施终止运营和使用的，充电基础设施所有权人应当在30日内向供电企业办理销户手续，及时拆除设施设备，并将拆除信息在市级充电基础设施监测服务平台进行填报。

[第 15 条 · 第二款运营期间的变更登记 · 查看 Lean 形式化](晋城市电动汽车充电基础设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款运营期间的变更登记。对所有权人、运营主体变更和改扩建等触发情形，变更登记须在三十日内办理 -/
def changeRegistrationOverdue (inOperation ownerChanged operatorChanged rebuiltOrExpanded
    otherQualifyingChange : Bool) (daysUntilRegistration : Nat) : Bool :=
  inOperation && (ownerChanged || operatorChanged || rebuiltOrExpanded || otherQualifyingChange) &&
    decide (30 < daysUntilRegistration)

theorem expansionRegistrationDeadline :
    changeRegistrationOverdue true false false true false 30 = false ∧
    changeRegistrationOverdue true false false true false 31 = true := by decide

example : changeRegistrationOverdue true false true false false 31 = true := by decide
example : changeRegistrationOverdue true false false false false 31 = false := by decide
```

</details>

> 第二十六条　充电基础设施运营企业和居民个人依法在居民住宅区建设充电基础设施的，物业服务人应当支持和配合，无正当理由不得阻挠或者妨碍，不得索取不正当利益。

[第 26 条 · 住宅区依法建设充电基础设施时的物业服务义务 · 查看 Lean 形式化](晋城市电动汽车充电基础设施管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区依法建设充电基础设施时的物业服务义务。适用场景下物业服务人须支持配合，不得无正当理由阻挠或妨碍，亦不得索取不正当利益 -/
def propertyServiceViolates (lawfulResidentialBuild eligibleBuilder supportsAndCooperates
    obstructsOrImpedes justified improperBenefit : Bool) : Bool :=
  lawfulResidentialBuild && eligibleBuilder &&
    (!supportsAndCooperates || (obstructsOrImpedes && !justified) || improperBenefit)

theorem improperBenefitStillViolates :
    propertyServiceViolates true true true false false true = true := by decide

example : propertyServiceViolates true true true true false false = true := by decide
example : propertyServiceViolates true true true true true false = false := by decide
example : propertyServiceViolates true true true false false false = false := by decide
```

</details>

> 第三十条　本条例自2026年6月1日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [晋城市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6)

索引公布日 2020-08-10，施行日 2020-12-01。

> 第十三条　电动车应当在取得本市、县(市)公安机关交通管理部门核发的有效号牌、行驶证后，方可上道路行驶。
> 公共电动自行车和互联网租赁电动自行车应当由运营企业办理号牌和行驶证后方可投入运营。

[第 13 条 · 公共及互联网租赁电动自行车投入运营 · 查看 Lean 形式化](晋城市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共及互联网租赁电动自行车投入运营。运营企业须办理号牌和行驶证 -/
def meetsSharedBikeOperationDocumentRule (operatorObtainedPlate operatorObtainedPermit : Bool) :
    Bool :=
  operatorObtainedPlate && operatorObtainedPermit

theorem plate_alone_insufficient_for_shared_operation :
    meetsSharedBikeOperationDocumentRule true false = false := by decide

example : meetsSharedBikeOperationDocumentRule true true = true := by decide
example : meetsSharedBikeOperationDocumentRule false true = false := by decide
```

</details>

> 第二十三条　驾驶电动自行车（公共电动自行车、互联网租赁电动自行车除外）上道路行驶，应当携带行驶证；驾驶其他电动车上道路行驶，应当携带行驶证、驾驶证。

[第 23 条 · 道路驾驶时随车携带证件 · 查看 Lean 形式化](晋城市电动车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路驾驶时随车携带证件。普通电动自行车应携带行驶证，公共及互联网租赁电动自行车排除在该项要求外，其他电动车应携带行驶证与驾驶证 -/
inductive RoadVehicleType where
  | ordinaryElectricBicycle
  | publicElectricBicycle
  | onlineRentalElectricBicycle
  | otherElectricVehicle

def meetsRoadDocumentRule (vehicle : RoadVehicleType) (vehiclePermit drivingLicence : Bool) :
    Bool :=
  match vehicle with
  | .ordinaryElectricBicycle => vehiclePermit
  | .publicElectricBicycle | .onlineRentalElectricBicycle => true
  | .otherElectricVehicle => vehiclePermit && drivingLicence

theorem other_vehicle_needs_driving_licence (permit : Bool) :
    meetsRoadDocumentRule .otherElectricVehicle permit false = false := by
  cases permit <;> decide

example : meetsRoadDocumentRule .ordinaryElectricBicycle true false = true := by decide
example : meetsRoadDocumentRule .onlineRentalElectricBicycle false false = true := by decide
example : meetsRoadDocumentRule .otherElectricVehicle false true = false := by decide
```

</details>

> 第四十九条　本条例所称电动自行车属于非机动车;电动普通摩托车、电动轻便摩托车、电动三轮汽车属于机动车;四轮低速电动汽车按照同类型机动车管理。

[第 49 条 · 车辆分类和管理 · 查看 Lean 形式化](晋城市电动车管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆分类和管理。电动自行车为非机动车，电动普通摩托、轻便电摩及电动三轮汽车为机动车，低速四轮电动汽车按照同类型机动车管理。 -/
inductive ElectricVehicleKind where
  | bicycle | motorcycle | moped | threeWheelCar | lowSpeedFourWheelCar
  deriving DecidableEq
inductive ElectricVehicleManagement where
  | nonMotor | motor | byComparableMotorVehicle
  deriving DecidableEq
def electricVehicleManagement : ElectricVehicleKind → ElectricVehicleManagement
  | .bicycle => .nonMotor
  | .motorcycle | .moped | .threeWheelCar => .motor
  | .lowSpeedFourWheelCar => .byComparableMotorVehicle
theorem nonMotorElectricVehicleIff (kind : ElectricVehicleKind) :
    electricVehicleManagement kind = .nonMotor ↔ kind = .bicycle := by
  cases kind <;> decide
example : electricVehicleManagement .lowSpeedFourWheelCar = .byComparableMotorVehicle := by decide
example : electricVehicleManagement .moped ≠ .nonMotor := by decide
```

</details>

### [晋城市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a)

索引公布日 2023-12-06，施行日 2024-05-01。

> 第十七条　电梯使用单位是指实际行使电梯使用管理权的单位。符合下列情形之一的为电梯使用单位：
> （一）新安装未移交所有权人的，项目建设单位是使用单位；
> （二）单一产权且自行管理的，电梯所有权人是使用单位；
> （三）委托物业服务企业等市场主体管理的，受委托方是使用单位；
> （四）出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
> （五）属于共有产权的，共有人须委托物业服务企业、维护保养单位或者专业公司等市场主体管理电梯，受委托方是使用单位。
> 除上述情形之外无法确定使用单位的，由电梯所在地乡镇人民政府、街道办事处协调确定使用单位，或者由电梯所在地乡镇人民政府、街道办事处承担使用单位责任。

[第 17 条 · 出租情形的使用单位 · 查看 Lean 形式化](晋城市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租情形的使用单位。出租房屋内安装电梯或出租电梯，且无法律另行规定及当事人另行约定时，适用出租单位规则 -/
def DefaultLessorAsUser (inLeasedPremises elevatorLeased otherLaw otherAgreement : Bool) : Prop :=
  (inLeasedPremises = true ∨ elevatorLeased = true) ∧ otherLaw = false ∧ otherAgreement = false

theorem rentalDefaultYieldsToAgreement (premises elevator law : Bool) :
    ¬ DefaultLessorAsUser premises elevator law true := by
  intro h
  cases h.2.2

example : DefaultLessorAsUser false true false false := by
  unfold DefaultLessorAsUser
  decide
example : ¬ (DefaultLessorAsUser true false true false) := by
  unfold DefaultLessorAsUser
  decide
```

</details>

> 第二十一条　电梯所有权人应当承担电梯日常管理、维护保养、改造、修理、更新等费用；另有约定的除外。
> 电梯所有权人已缴纳住宅专项维修资金的，电梯改造、修理、更新费用可以按照规定申请使用住宅专项维修资金。未建立住宅专项维修资金或者资金余额不足的，应当由所在地乡（镇）人民政府、街道办事处组织相关业主按照其专有部分占建筑物单元总面积的比例承担费用。
> 经电梯所有权人共同决定，住宅小区电梯投放商业广告的收入可以优先用于电梯修理、维护保养和保险等支出。

[第 21 条 · 住宅专项维修资金缺位或不足的业主费用分担 · 查看 Lean 形式化](晋城市电梯安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅专项维修资金缺位或不足的业主费用分担。未设立住宅专项维修资金或余额不足时，由属地乡镇政府或街道办事处组织按专有面积比例分担相关费用 -/
def OrganizedOwnerAllocation (fundEstablished : Bool) (fundBalance coveredExpense : Nat) : Prop :=
  fundEstablished = false ∨ fundBalance < coveredExpense

theorem absenceOfFundTriggersAllocation (balance expense : Nat) :
    OrganizedOwnerAllocation false balance expense := Or.inl rfl

example : OrganizedOwnerAllocation true 99 100 := by
  unfold OrganizedOwnerAllocation
  decide
example : ¬ (OrganizedOwnerAllocation true 100 100) := by
  unfold OrganizedOwnerAllocation
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [晋城市全域旅游促进条例](原文/晋城市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](晋城市全域旅游促进条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 并列义务](条文补录401.lean#L15) · [第 10 条 · 征求职责核对](条文补录2801.lean#L13) · [第 11 条 · 并列义务](条文补录401.lean#L28) · [第 12 条 · 明示途径核对](条文补录2701.lean#L12) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 鼓励支持职责核对](条文补录2801.lean#L26) · [第 15 条 · 制定文件](条文补录1601.lean#L12) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 22 条 · 并列两项任务](条文补录1101.lean#L26) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 26 条 · 并列两项任务](条文补录1101.lean#L39) · [第 27 条 · 并列三项任务](条文补录1101.lean#L52) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 32 条 · 鼓励事项](条文补录1501.lean#L54) · [第 33 条 · 并列三项任务](条文补录1101.lean#L65) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [35](晋城市全域旅游促进条例.lean#L46) · [第 36 条 · 并列两项任务](条文补录1101.lean#L78) · [第 37 条 · 并列三项任务](条文补录1101.lean#L91) · [第 38 条 · 加强工作](条文补录1701.lean#L12) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 41 条 · 义务](行为规范001.lean#L20) · [第 42 条 · 及时办理](条文补录1201.lean#L13) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 44 条 · 何时开始施行](条文补录001.lean#L14) |
| [晋城市全民健身场地设施条例](原文/晋城市全民健身场地设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 分句条件义务](条文补录601.lean#L14) · [8](晋城市全民健身场地设施条例.lean#L11) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 义务](行为规范001.lean#L27) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 层级履行核对](条文补录4701.lean#L28) · [第 13 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 数量上限](条文补录101.lean#L13) · [16](晋城市全民健身场地设施条例.lean#L26) · [第 17 条 · 分句条件义务](条文补录601.lean#L40) · [第 18 条 · 主体许可行为](条文补录901.lean#L12) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 义务](行为规范001.lean#L31) · [第 21 条 · 按项核对办理规定](条文补录14202.lean#L12) · [第 22 条 · 分项义务](条文补录301.lean#L46) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 24 条 · 规划方案核对](条文补录1401.lean#L13) · [第 25 条 · 何时开始施行](条文补录001.lean#L27) |
| [晋城市公共交通条例](原文/晋城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L68) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 17 条 · 可选办理方式](条文补录3101.lean#L12) · [第 18 条 · 禁止](行为规范001.lean#L38) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 20 条 · 并列三项任务](条文补录1101.lean#L104) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L42) · [第 24 条 · 分项义务](条文补录301.lean#L84) · [第 25 条 · 直接负责事项](条文补录801.lean#L56) · [第 26 条 · 分句条件义务](条文补录601.lean#L66) · [27](晋城市公共交通条例.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L46) · [第 29 条 · 提前量](条文补录101.lean#L24) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L50) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 35 条 · 会同分工核对](条文补录4401.lean#L12) · [第 36 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 37 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 38 条 · 并列三项任务](条文补录1101.lean#L117) · [第 39 条 · 义务](行为规范001.lean#L54) · [第 40 条 · 期限余量](数值规则.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L58) · [第 42 条 · 义务](行为规范001.lean#L62) · [43](晋城市公共交通条例.lean#L29) · [第 44 条 · 同版引款前件](条文补录10201.lean#L12) · [第 45 条 · 罚款区间](条文补录001.lean#L40) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 47 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 48 条 · 何时开始施行](条文补录14201.lean#L14) |
| [晋城市养老服务条例](原文/晋城市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 适应关系核对](条文补录2701.lean#L38) · [第 4 条 · 并列两项任务](条文补录1101.lean#L130) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 10 条 · 会同办理](条文补录1201.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L79) · [12](晋城市养老服务条例.lean#L11) · [第 13 条 · 鼓励事项](条文补录1501.lean#L96) · [第 14 条 · 标准规范核对](条文补录1401.lean#L26) · [第 15 条 · 两项禁止](条文补录601.lean#L92) · [第 16 条 · 数量上限](条文补录101.lean#L36) · [第 17 条 · 并列两项任务](条文补录1101.lean#L143) · [第 18 条 · 直接负责事项](条文补录801.lean#L86) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [20](晋城市养老服务条例.lean#L27) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 22 条 · 并列三项任务](条文补录1101.lean#L156) · [23](晋城市养老服务条例.lean#L55) · [第 24 条 · 义务](行为规范001.lean#L69) · [第 25 条 · 义务](行为规范001.lean#L73) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L77) · [第 28 条 · 义务](行为规范001.lean#L81) · [第 29 条 · 条件许可行为](条文补录901.lean#L25) · [第 30 条 · 义务](行为规范001.lean#L85) · [第 31 条 · 数量下限](条文补录101.lean#L48) · [第 32 条 · 禁止](行为规范001.lean#L89) · [第 33 条 · 义务](行为规范001.lean#L93) · [第 34 条 · 提前量](条文补录101.lean#L61) · [第 35 条 · 周期办理](条文补录1201.lean#L39) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 37 条 · 鼓励事项](条文补录1501.lean#L110) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 39 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 40 条 · 办理程度核对](条文补录2501.lean#L13) · [第 41 条 · 层级履行核对](条文补录4701.lean#L58) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 43 条 · 比例下限](条文补录101.lean#L74) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 45 条 · 层级履行核对](条文补录4701.lean#L73) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 47 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 48 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 49 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 50 条 · 鼓励事项](条文补录1501.lean#L138) · [第 51 条 · 并列两项任务](条文补录1101.lean#L169) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 53 条 · 并列两项任务](条文补录1101.lean#L182) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 55 条 · 义务](行为规范001.lean#L97) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 57 条 · 责任转致核对](条文补录3301.lean#L12) · [第 58 条 · 责令事项核对](条文补录2601.lean#L12) · [第 59 条 · 罚款上限](条文补录101.lean#L88) · [第 60 条 · 罚款区间](数值规则.lean#L25) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 62 条 · 分项释义同一对象核对](条文补录14204.lean#L11) · [第 63 条 · 何时开始施行](条文补录001.lean#L54) |
| [晋城市农村自建房管理条例](原文/晋城市农村自建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务履行逐份记录核对](条文补录14203.lean#L12) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 主体权利行使](条文补录901.lean#L38) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L64) · [11](晋城市农村自建房管理条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L105) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L118) · [第 16 条 · 分句条件义务](条文补录601.lean#L131) · [第 17 条 · 规划方案核对](条文补录1401.lean#L39) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 19 条 · 义务](行为规范001.lean#L104) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [21](晋城市农村自建房管理条例.lean#L29) · [第 22 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 23 条 · 期限余量](数值规则.lean#L38) · [第 24 条 · 禁止](行为规范001.lean#L108) · [第 25 条 · 日数余量](条文补录001.lean#L67) · [第 26 条 · 可选行为记录](条文补录9901.lean#L12) · [第 27 条 · 主体许可行为](条文补录901.lean#L51) · [第 28 条 · 条件禁止](条文补录401.lean#L54) · [第 29 条 · 并列行为核对](条文补录2301.lean#L12) · [30](晋城市农村自建房管理条例.lean#L68) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 32 条 · 会同职责核对](条文补录2801.lean#L65) · [第 33 条 · 主体许可行为](条文补录901.lean#L64) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 35 条 · 义务与禁止](条文补录601.lean#L144) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 39 条 · 责任转致核对](条文补录3301.lean#L26) · [第 40 条 · 任一情形](条文补录001.lean#L81) · [第 41 条 · 罚款区间](条文补录001.lean#L97) · [第 42 条 · 罚款区间](条文补录001.lean#L110) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 44 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 45 条 · 何时开始施行](条文补录001.lean#L127) |
| [晋城市地方立法条例](原文/晋城市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [3](晋城市地方立法条例.lean#L43) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 8 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L115) · [第 10 条 · 义务](行为规范001.lean#L119) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 13 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 15 条 · 条件义务](条文补录401.lean#L67) · [第 16 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L123) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 直接负责事项](条文补录801.lean#L131) · [第 20 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 22 条 · 分句条件义务](条文补录601.lean#L157) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 25 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 26 条 · 义务](行为规范001.lean#L127) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 30 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 31 条 · 主体许可行为](条文补录901.lean#L77) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 35 条 · 并列行为核对](条文补录2301.lean#L26) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 37 条 · 过半数](条文补录101.lean#L109) · [38](晋城市地方立法条例.lean#L73) · [第 39 条 · 条件许可行为](条文补录901.lean#L90) · [第 40 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 41 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 42 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 43 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L80) · [第 47 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 48 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 49 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 51 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 52 条 · 派员职责核对](条文补录2801.lean#L78) · [第 53 条 · 条件义务](条文补录401.lean#L93) · [54](晋城市地方立法条例.lean#L13) · [第 55 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 56 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 57 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 58 条 · 可选决策程序](条文补录3101.lean#L68) · [第 59 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 61 条 · 可选办理方式](条文补录3101.lean#L82) · [第 62 条 · 过半数](条文补录101.lean#L122) · [第 63 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 64 条 · 主体许可行为](条文补录901.lean#L103) · [第 65 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 66 条 · 日数余量](条文补录001.lean#L140) · [第 67 条 · 日数余量](条文补录001.lean#L153) · [第 68 条 · 及时办理](条文补录1201.lean#L52) · [第 69 条 · 登记备案要求](条文补录2401.lean#L11) · [第 70 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 71 条 · 列举情形之一](条文补录301.lean#L125) · [第 72 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 73 条 · 过半数](条文补录101.lean#L137) · [第 74 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 75 条 · 条件禁止](条文补录401.lean#L106) · [第 76 条 · 条件义务](条文补录401.lean#L119) · [第 77 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 78 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 79 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 80 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 81 条 · 何时开始施行](条文补录14201.lean#L28) |
| [晋城市城市供水管理条例](原文/晋城市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L142) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 组织开展活动](条文补录1701.lean#L25) · [7](晋城市城市供水管理条例.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 10 条 · 并列义务](条文补录401.lean#L132) · [第 11 条 · 义务](行为规范001.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L142) · [第 13 条 · 条件禁止](条文补录401.lean#L145) · [第 14 条 · 征求职责核对](条文补录2801.lean#L91) · [第 15 条 · 制定编制主体](条文补录2201.lean#L12) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 须事先取得批准](条文补录1301.lean#L39) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L146) · [第 20 条 · 义务](行为规范001.lean#L150) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L154) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 24 条 · 义务](行为规范001.lean#L158) · [第 25 条 · 日数余量](条文补录001.lean#L166) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 27 条 · 提前量](条文补录101.lean#L151) · [第 28 条 · 义务](行为规范001.lean#L162) · [第 29 条 · 条件义务](条文补录401.lean#L158) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 31 条 · 工作日数余量](条文补录001.lean#L181) · [第 32 条 · 组织活动](条文补录1701.lean#L38) · [第 33 条 · 义务](行为规范001.lean#L166) · [第 34 条 · 立即办理](条文补录1201.lean#L65) · [第 35 条 · 阶段义务](条文补录501.lean#L67) · [第 36 条 · 条件义务](条文补录401.lean#L171) · [第 37 条 · 禁止行为](条文补录001.lean#L194) · [第 38 条 · 条件义务](条文补录401.lean#L184) · [第 39 条 · 并列行为核对](条文补录2301.lean#L40) · [40](晋城市城市供水管理条例.lean#L29) · [第 41 条 · 条件义务](条文补录401.lean#L197) · [第 42 条 · 鼓励事项](条文补录1501.lean#L152) · [第 43 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 44 条 · 义务](行为规范001.lean#L170) · [第 45 条 · 义务](行为规范001.lean#L174) · [第 46 条 · 立即办理](条文补录1201.lean#L78) · [第 47 条 · 义务](行为规范001.lean#L178) · [第 48 条 · 责任转致核对](条文补录3301.lean#L40) · [第 49 条 · 罚款区间](数值规则.lean#L51) · [第 50 条 · 任一情形](条文补录001.lean#L212) · [第 51 条 · 罚款区间](条文补录001.lean#L228) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 54 条 · 何时开始施行](条文补录001.lean#L245) |
| [晋城市城市绿化条例](原文/晋城市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](晋城市城市绿化条例.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L158) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 鼓励事项](条文补录1501.lean#L166) · [第 7 条 · 周期办理](条文补录1201.lean#L91) · [第 8 条 · 组织活动](条文补录1701.lean#L51) · [第 9 条 · 比例下限](条文补录101.lean#L164) · [第 10 条 · 制定文件](条文补录1601.lean#L194) · [第 11 条 · 层级履行核对](条文补录4701.lean#L88) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [14](晋城市城市绿化条例.lean#L25) · [第 15 条 · 制定文件](条文补录1601.lean#L207) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 17 条 · 数量下限](条文补录101.lean#L177) · [第 18 条 · 制定编制主体](条文补录2201.lean#L25) · [第 19 条 · 日数余量](条文补录001.lean#L258) · [第 20 条 · 禁止](行为规范001.lean#L185) · [第 21 条 · 办理管理主体](条文补录2201.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L189) · [第 23 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 禁止](行为规范001.lean#L193) · [第 25 条 · 条件许可行为](条文补录901.lean#L116) · [第 26 条 · 列举情形之一](条文补录301.lean#L179) · [第 27 条 · 禁止行为](条文补录001.lean#L272) · [第 28 条 · 义务](行为规范001.lean#L197) · [第 29 条 · 义务](行为规范001.lean#L201) · [第 30 条 · 及时办理](条文补录1201.lean#L104) · [第 31 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 32 条 · 工作日数余量](条文补录001.lean#L296) · [第 33 条 · 责任转致核对](条文补录3301.lean#L54) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L310) · [第 36 条 · 罚款区间](条文补录001.lean#L324) · [第 37 条 · 罚款区间](数值规则.lean#L64) · [第 38 条 · 罚款区间](条文补录001.lean#L337) · [第 39 条 · 罚款区间](条文补录001.lean#L350) · [第 40 条 · 罚款区间](条文补录001.lean#L363) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 43 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 44 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 45 条 · 列明范围的单向归入](条文补录19401.lean#L30) · [第 46 条 · 何时开始施行](条文补录001.lean#L381) |
| [晋城市基层医疗卫生服务促进条例](原文/晋城市基层医疗卫生服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb) | 44 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L199) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 7 条 · 支持职责核对](条文补录2801.lean#L104) · [第 8 条 · 义务](行为规范001.lean#L208) · [第 9 条 · 主体许可行为](条文补录901.lean#L129) · [第 10 条 · 并列三项任务](条文补录1101.lean#L195) · [第 11 条 · 制定文件](条文补录1601.lean#L220) · [第 12 条 · 层级履行核对](条文补录4701.lean#L103) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 17 条 · 并列义务](条文补录401.lean#L223) · [第 18 条 · 义务](行为规范001.lean#L212) · [第 19 条 · 并列两项任务](条文补录1101.lean#L208) · [第 20 条 · 加强工作](条文补录1701.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L216) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 义务](行为规范001.lean#L224) · [第 24 条 · 并列两项任务](条文补录1101.lean#L221) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L228) · [第 27 条 · 义务](行为规范001.lean#L232) · [第 28 条 · 义务](行为规范001.lean#L236) · [第 29 条 · 义务](行为规范001.lean#L240) · [第 30 条 · 义务](行为规范001.lean#L244) · [第 31 条 · 义务](行为规范001.lean#L248) · [第 32 条 · 义务](行为规范001.lean#L252) · [第 33 条 · 义务](行为规范001.lean#L256) · [第 34 条 · 义务](行为规范001.lean#L260) · [第 35 条 · 并列三项任务](条文补录1101.lean#L234) · [36](晋城市基层医疗卫生服务促进条例.lean#L11) · [第 37 条 · 并列两项任务](条文补录1101.lean#L247) · [第 38 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 40 条 · 并列两项任务](条文补录1101.lean#L260) · [第 41 条 · 加强工作](条文补录1701.lean#L90) · [第 42 条 · 加强工作](条文补录1701.lean#L103) · [43](晋城市基层医疗卫生服务促进条例.lean#L26) · [第 44 条 · 何时开始施行](条文补录001.lean#L394) |
| [晋城市大气污染防治条例](原文/晋城市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L216) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 鼓励事项](条文补录1501.lean#L180) · [第 7 条 · 义务](行为规范001.lean#L267) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L271) · [第 11 条 · 层级履行核对](条文补录4701.lean#L118) · [第 12 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 14 条 · 制定文件](条文补录1601.lean#L259) · [第 15 条 · 义务](行为规范001.lean#L275) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 17 条 · 制定文件](条文补录1601.lean#L272) · [第 18 条 · 层级权限核对](条文补录4701.lean#L133) · [第 19 条 · 主体许可行为](条文补录901.lean#L142) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 21 条 · 加强工作](条文补录1701.lean#L116) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [23](晋城市大气污染防治条例.lean#L11) · [第 24 条 · 制定文件](条文补录1601.lean#L298) · [25](晋城市大气污染防治条例.lean#L28) · [第 26 条 · 加强工作](条文补录1701.lean#L129) · [第 27 条 · 层级履行核对](条文补录4701.lean#L148) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L41) · [第 30 条 · 并列两项任务](条文补录1101.lean#L273) · [第 31 条 · 义务](行为规范001.lean#L279) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 罚款区间](数值规则.lean#L77) · [第 34 条 · 罚款区间](条文补录001.lean#L407) · [第 35 条 · 罚款区间](条文补录001.lean#L421) · [第 36 条 · 罚款区间](条文补录001.lean#L434) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L447) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 何时开始施行](条文补录14201.lean#L45) |
| [晋城市太行古堡群保护条例](原文/晋城市太行古堡群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 7 条 · 加强工作](条文补录1701.lean#L142) · [第 8 条 · 层级履行核对](条文补录4701.lean#L163) · [第 9 条 · 义务](行为规范001.lean#L286) · [第 10 条 · 规划方案核对](条文补录1401.lean#L52) · [第 11 条 · 并列两项任务](条文补录1101.lean#L286) · [12](晋城市太行古堡群保护条例.lean#L11) · [13](晋城市太行古堡群保护条例.lean#L39) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 16 条 · 并列义务](条文补录401.lean#L236) · [第 17 条 · 义务](行为规范001.lean#L290) · [第 18 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 20 条 · 禁止行为](条文补录001.lean#L461) · [第 21 条 · 并列依据核对](条文补录2301.lean#L68) · [第 22 条 · 法律法规转致](条文补录1001.lean#L91) · [第 23 条 · 罚款上限](条文补录101.lean#L194) · [第 24 条 · 罚款上限](条文补录101.lean#L205) · [第 25 条 · 罚款区间](数值规则.lean#L90) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 28 条 · 何时开始施行](条文补录001.lean#L485) |
| [晋城市延河泉域和三姑泉域水资源保护条例](原文/晋城市延河泉域和三姑泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [第 4 条 · 列明范围的单向归入](条文补录19401.lean#L74) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 7 条 · 直接负责事项](条文补录801.lean#L191) · [第 8 条 · 义务](行为规范001.lean#L297) · [第 9 条 · 层级履行核对](条文补录4701.lean#L178) · [第 10 条 · 条件义务](条文补录401.lean#L249) · [11](晋城市延河泉域和三姑泉域水资源保护条例.lean#L44) · [12](晋城市延河泉域和三姑泉域水资源保护条例.lean#L71) · [第 13 条 · 分项义务](条文补录301.lean#L232) · [第 14 条 · 分项禁止](条文补录301.lean#L253) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 17 条 · 条件义务](条文补录401.lean#L262) · [第 18 条 · 条件义务](条文补录401.lean#L275) · [第 19 条 · 任一情形](条文补录001.lean#L498) · [第 20 条 · 任一情形](条文补录001.lean#L519) · [第 21 条 · 任一情形](条文补录001.lean#L538) · [22](晋城市延河泉域和三姑泉域水资源保护条例.lean#L11) · [第 23 条 · 责任转致核对](条文补录3301.lean#L68) · [第 24 条 · 责令事项核对](条文补录2601.lean#L26) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 26 条 · 何时开始施行](条文补录14201.lean#L59) |
| [晋城市文明行为促进条例](原文/晋城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L276) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L194) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 10 条 · 分项禁止](条文补录301.lean#L292) · [第 11 条 · 分项禁止](条文补录301.lean#L317) · [第 12 条 · 分项禁止](条文补录301.lean#L343) · [第 13 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L72) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 17 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L30) · [18](晋城市文明行为促进条例.lean#L11) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 20 条 · 义务](行为规范001.lean#L304) · [第 21 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 22 条 · 义务](行为规范001.lean#L308) · [第 23 条 · 义务](行为规范001.lean#L312) · [第 24 条 · 鼓励事项](条文补录1501.lean#L208) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 26 条 · 社会公开](条文补录1201.lean#L117) · [第 27 条 · 主体权利行使](条文补录901.lean#L155) · [28](晋城市文明行为促进条例.lean#L26) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 30 条 · 法律法规转致](条文补录1001.lean#L130) · [第 31 条 · 罚款区间](条文补录001.lean#L555) · [第 32 条 · 罚款区间](数值规则.lean#L103) · [第 33 条 · 罚款区间](条文补录001.lean#L568) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 36 条 · 机构身份与可选事项记录](条文补录13401.lean#L28) · [第 37 条 · 何时开始施行](条文补录001.lean#L581) |
| [晋城市机动车停车条例](原文/晋城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 机构身份与职责记录](条文补录15001.lean#L10) · [第 7 条 · 层级履行核对](条文补录4701.lean#L193) · [第 8 条 · 组织活动](条文补录1701.lean#L168) · [第 9 条 · 义务](行为规范001.lean#L319) · [第 10 条 · 义务](行为规范001.lean#L323) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L327) · [第 13 条 · 层级履行核对](条文补录4701.lean#L208) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 16 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 分句条件义务](条文补录601.lean#L209) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 21 条 · 义务](行为规范001.lean#L331) · [第 22 条 · 条件许可行为](条文补录901.lean#L168) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 24 条 · 禁止](行为规范001.lean#L335) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 27 条 · 期限余量](数值规则.lean#L116) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 29 条 · 义务](行为规范001.lean#L339) · [第 30 条 · 任一情形](条文补录001.lean#L594) · [第 31 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L235) · [第 33 条 · 鼓励事项](条文补录1501.lean#L222) · [第 34 条 · 分项义务](条文补录301.lean#L366) · [第 35 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [36](晋城市机动车停车条例.lean#L11) · [第 37 条 · 办理场合下的禁令记录](条文补录14801.lean#L13) · [第 38 条 · 禁止](行为规范001.lean#L343) · [39](晋城市机动车停车条例.lean#L33) · [第 40 条 · 责任转致核对](条文补录3301.lean#L82) · [第 41 条 · 罚款区间](条文补录001.lean#L611) · [第 42 条 · 限期指令核对](条文补录2601.lean#L40) · [第 43 条 · 罚款区间](条文补录001.lean#L624) · [第 44 条 · 罚款区间](条文补录001.lean#L637) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 46 条 · 何时开始施行](条文补录14201.lean#L73) |
| [晋城市村庄规划建设条例](原文/晋城市村庄规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 5 条 · 层级履行核对](条文补录4701.lean#L223) · [第 6 条 · 并列四项任务](条文补录1101.lean#L299) · [第 7 条 · 主体权利行使](条文补录901.lean#L181) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 各级职责](条文补录701.lean#L92) · [10](晋城市村庄规划建设条例.lean#L11) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 12 条 · 数量下限](条文补录101.lean#L216) · [第 13 条 · 公示公开要求](条文补录2401.lean#L24) · [第 14 条 · 普遍禁止](条文补录701.lean#L105) · [第 15 条 · 规划方案核对](条文补录1401.lean#L78) · [第 16 条 · 列举条件择一核对](条文补录4201.lean#L39) · [第 17 条 · 分句条件义务](条文补录601.lean#L248) · [第 18 条 · 任一情形](条文补录001.lean#L650) · [第 19 条 · 条件义务](条文补录401.lean#L288) · [第 20 条 · 数量上限](条文补录101.lean#L228) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 23 条 · 义务](行为规范001.lean#L350) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 25 条 · 鼓励事项](条文补录1501.lean#L236) · [第 26 条 · 鼓励事项](条文补录1501.lean#L250) · [第 27 条 · 标准规范核对](条文补录1401.lean#L91) · [第 28 条 · 义务](行为规范001.lean#L354) · [29](晋城市村庄规划建设条例.lean#L26) · [第 30 条 · 并列两项任务](条文补录1101.lean#L312) · [第 31 条 · 层级履行核对](条文补录4701.lean#L238) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 34 条 · 并列四项任务](条文补录1101.lean#L325) · [第 35 条 · 责任转致核对](条文补录3301.lean#L110) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 37 条 · 倍数罚款](条文补录101.lean#L241) · [第 38 条 · 罚款区间](数值规则.lean#L136) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 40 条 · 何时开始施行](条文补录001.lean#L669) |
| [晋城市民宿促进与管理条例](原文/晋城市民宿促进与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L389) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 5 条 · 并列四项任务](条文补录1101.lean#L338) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 10 条 · 并列两项任务](条文补录1101.lean#L351) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 14 条 · 鼓励事项](条文补录1501.lean#L264) · [第 15 条 · 并列三项任务](条文补录1101.lean#L364) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L376) · [17](晋城市民宿促进与管理条例.lean#L11) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 19 条 · 义务](行为规范001.lean#L361) · [第 20 条 · 条件下的两项禁止](条文补录601.lean#L261) · [第 21 条 · 标准规范核对](条文补录1401.lean#L104) · [第 22 条 · 义务](行为规范001.lean#L365) · [第 23 条 · 义务](行为规范001.lean#L369) · [第 24 条 · 分句条件义务](条文补录601.lean#L274) · [第 25 条 · 义务](行为规范001.lean#L373) · [26](晋城市民宿促进与管理条例.lean#L27) · [第 27 条 · 规定要求核对](条文补录1401.lean#L117) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 29 条 · 办理程度核对](条文补录2501.lean#L78) · [第 30 条 · 何时开始施行](条文补录001.lean#L682) |
| [晋城市沁河流域生态保护与修复条例](原文/晋城市沁河流域生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 鼓励事项](条文补录1501.lean#L278) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 并列两项任务](条文补录1101.lean#L377) · [第 9 条 · 义务](行为规范001.lean#L380) · [第 10 条 · 义务](行为规范001.lean#L384) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 12 条 · 义务](行为规范001.lean#L388) · [第 13 条 · 义务](行为规范001.lean#L392) · [第 14 条 · 义务](行为规范001.lean#L396) · [第 15 条 · 义务](行为规范001.lean#L400) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 18 条 · 条件禁止](条文补录401.lean#L301) · [第 19 条 · 适应关系核对](条文补录2701.lean#L116) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L404) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 24 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 25 条 · 层级履行核对](条文补录4701.lean#L253) · [第 26 条 · 并列义务](条文补录401.lean#L314) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 28 条 · 鼓励事项](条文补录1501.lean#L292) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 31 条 · 会同办理](条文补录1201.lean#L130) · [32](晋城市沁河流域生态保护与修复条例.lean#L11) · [第 33 条 · 层级履行核对](条文补录4701.lean#L268) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 35 条 · 并列两项任务](条文补录1101.lean#L390) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 37 条 · 规定要求核对](条文补录1401.lean#L143) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 39 条 · 加强工作](条文补录1701.lean#L181) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 41 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 42 条 · 周期办理](条文补录1201.lean#L143) · [第 43 条 · 层级履行核对](条文补录4701.lean#L283) · [第 44 条 · 义务](行为规范001.lean#L408) · [第 45 条 · 义务](行为规范001.lean#L412) · [第 46 条 · 分句条件义务](条文补录601.lean#L287) · [第 47 条 · 并列三项任务](条文补录1101.lean#L403) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L402) · [49](晋城市沁河流域生态保护与修复条例.lean#L27) · [第 50 条 · 责任转致核对](条文补录3301.lean#L124) · [第 51 条 · 罚款区间](数值规则.lean#L149) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 53 条 · 何时开始施行](条文补录14201.lean#L87) |
| [晋城市海绵城市建设管理条例](原文/晋城市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L405) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 义务](行为规范001.lean#L419) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 8 条 · 并列两项任务](条文补录1101.lean#L416) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 10 条 · 并列行为核对](条文补录2301.lean#L82) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 分句条件义务](条文补录601.lean#L313) · [第 16 条 · 分项义务](条文补录301.lean#L422) · [第 17 条 · 条件禁止](条文补录401.lean#L327) · [第 18 条 · 义务](行为规范001.lean#L423) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L441) · [20](晋城市海绵城市建设管理条例.lean#L11) · [21](晋城市海绵城市建设管理条例.lean#L41) · [22](晋城市海绵城市建设管理条例.lean#L65) · [第 23 条 · 义务](行为规范001.lean#L427) · [第 24 条 · 并列行为核对](条文补录2301.lean#L96) · [第 25 条 · 责任转致核对](条文补录3301.lean#L138) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 28 条 · 何时开始施行](条文补录001.lean#L695) |
| [晋城市湿地公园保护条例](原文/晋城市湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 5 条 · 义务](行为规范001.lean#L434) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 分项义务](条文补录301.lean#L441) · [第 8 条 · 条件义务](条文补录401.lean#L340) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [10](晋城市湿地公园保护条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L438) · [第 12 条 · 并列四项任务](条文补录1101.lean#L429) · [第 13 条 · 条件义务](条文补录401.lean#L353) · [第 14 条 · 义务](行为规范001.lean#L442) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 16 条 · 明示途径核对](条文补录2701.lean#L155) · [第 17 条 · 层级履行核对](条文补录4701.lean#L298) · [第 18 条 · 办理程度核对](条文补录2501.lean#L117) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 20 条 · 规划方案核对](条文补录1401.lean#L169) · [第 21 条 · 及时办理](条文补录1201.lean#L169) · [22](晋城市湿地公园保护条例.lean#L29) · [第 23 条 · 责任转致核对](条文补录3301.lean#L152) · [第 24 条 · 罚款区间](数值规则.lean#L162) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 26 条 · 何时开始施行](条文补录001.lean#L708) |
| [晋城市物业管理条例](原文/晋城市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L462) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 4 条 · 并列三项任务](条文补录1101.lean#L442) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 分项义务](条文补录301.lean#L479) · [第 7 条 · 分句条件义务](条文补录601.lean#L326) · [第 8 条 · 并列义务](条文补录401.lean#L366) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 11 条 · 日数余量](条文补录001.lean#L721) · [第 12 条 · 日数余量](条文补录001.lean#L736) · [13](晋城市物业管理条例.lean#L11) · [第 14 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 15 条 · 分句条件义务](条文补录601.lean#L339) · [16](晋城市物业管理条例.lean#L31) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 18 条 · 期限余量](数值规则.lean#L175) · [第 19 条 · 比例下限](条文补录101.lean#L255) · [第 20 条 · 日数余量](条文补录001.lean#L757) · [第 21 条 · 日数余量](条文补录001.lean#L782) · [第 22 条 · 任一情形](条文补录001.lean#L796) · [第 23 条 · 办理管理主体](条文补录2201.lean#L51) · [第 24 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 25 条 · 制定编制主体](条文补录2201.lean#L64) · [第 26 条 · 日数余量](条文补录001.lean#L812) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 28 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 29 条 · 日数余量](条文补录001.lean#L826) · [第 30 条 · 日数余量](条文补录001.lean#L841) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 32 条 · 日数余量](条文补录001.lean#L856) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 35 条 · 禁止行为](条文补录001.lean#L871) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 37 条 · 义务](行为规范001.lean#L449) · [第 38 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 39 条 · 义务限定核对·处置对象](条文补录10001.lean#L33) · [第 40 条 · 政策表述与资格](条文补录1901.lean#L363) · [第 41 条 · 转引依据与办理记录](条文补录14803.lean#L10) · [第 42 条 · 规定要求核对](条文补录1401.lean#L182) · [第 43 条 · 禁止行为](条文补录001.lean#L893) · [第 44 条 · 条件义务](条文补录401.lean#L379) · [第 45 条 · 义务](行为规范001.lean#L453) · [第 46 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) · [第 47 条 · 义务](行为规范001.lean#L457) · [第 48 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 49 条 · 组织职责核对](条文补录2801.lean#L130) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 51 条 · 义务](行为规范001.lean#L461) · [第 52 条 · 鼓励事项](条文补录1501.lean#L306) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 55 条 · 组织活动](条文补录1701.lean#L194) · [第 56 条 · 责任转致核对](条文补录3301.lean#L166) · [第 57 条 · 罚款上限](条文补录101.lean#L269) · [第 58 条 · 罚款区间](条文补录001.lean#L917) · [第 59 条 · 罚款区间](条文补录001.lean#L930) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 61 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 62 条 · 何时开始施行](条文补录14201.lean#L101) |
| [晋城市生活垃圾分类管理条例](原文/晋城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [4](晋城市生活垃圾分类管理条例.lean#L11) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 6 条 · 村居委员会职责](条文补录701.lean#L118) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 8 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 9 条 · 并列五项任务](条文补录1101.lean#L455) · [第 10 条 · 义务](行为规范001.lean#L468) · [第 11 条 · 并列三项任务](条文补录1101.lean#L468) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 13 条 · 并列行为核对](条文补录2301.lean#L110) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 17 条 · 并列行为核对](条文补录2301.lean#L124) · [第 18 条 · 义务](行为规范001.lean#L472) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 21 条 · 制定编制主体](条文补录2201.lean#L77) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 24 条 · 阶段义务](条文补录501.lean#L93) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 26 条 · 并列三项任务](条文补录1101.lean#L481) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 义务](行为规范001.lean#L476) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 30 条 · 分项义务](条文补录301.lean#L501) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 33 条 · 分项义务](条文补录301.lean#L522) · [34](晋城市生活垃圾分类管理条例.lean#L26) · [第 35 条 · 阶段义务](条文补录501.lean#L106) · [第 36 条 · 义务](行为规范001.lean#L480) · [第 37 条 · 组织实施主体](条文补录2201.lean#L90) · [第 38 条 · 义务](行为规范001.lean#L484) · [第 39 条 · 分项义务](条文补录301.lean#L544) · [第 40 条 · 会同办理](条文补录1201.lean#L182) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 43 条 · 分项义务](条文补录301.lean#L565) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 46 条 · 义务](行为规范001.lean#L488) · [第 47 条 · 提前量](条文补录101.lean#L280) · [第 48 条 · 会同办理](条文补录1201.lean#L195) · [第 49 条 · 义务](行为规范001.lean#L492) · [第 50 条 · 会同办理](条文补录1201.lean#L208) · [第 51 条 · 责任转致核对](条文补录3301.lean#L180) · [第 52 条 · 责令事项核对](条文补录2601.lean#L54) · [第 53 条 · 罚款区间](条文补录001.lean#L943) · [第 54 条 · 罚款区间](条文补录001.lean#L962) · [第 55 条 · 罚款区间](条文补录001.lean#L975) · [第 56 条 · 罚款区间](数值规则.lean#L188) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 58 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 59 条 · 何时开始施行](条文补录14201.lean#L115) |
| [晋城市电动汽车充电基础设施管理条例](原文/晋城市电动汽车充电基础设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 义务](行为规范001.lean#L499) · [第 6 条 · 直接负责事项](条文补录801.lean#L266) · [第 7 条 · 义务](行为规范001.lean#L503) · [第 8 条 · 义务](行为规范001.lean#L507) · [第 9 条 · 分句条件义务](条文补录601.lean#L378) · [第 10 条 · 阶段义务](条文补录501.lean#L119) · [第 11 条 · 标准规范核对](条文补录1401.lean#L208) · [第 12 条 · 规定要求核对](条文补录1401.lean#L221) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 14 条 · 义务](行为规范001.lean#L511) · [15](晋城市电动汽车充电基础设施管理条例.lean#L11) · [第 16 条 · 数量下限](条文补录101.lean#L292) · [第 17 条 · 义务](行为规范001.lean#L515) · [第 18 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 20 条 · 义务](行为规范001.lean#L519) · [第 21 条 · 并列三项任务](条文补录1101.lean#L494) · [第 22 条 · 义务](行为规范001.lean#L523) · [第 23 条 · 办理管理主体](条文补录2201.lean#L103) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 25 条 · 鼓励事项](条文补录1501.lean#L320) · [26](晋城市电动汽车充电基础设施管理条例.lean#L30) · [第 27 条 · 鼓励事项](条文补录1501.lean#L334) · [第 28 条 · 鼓励事项](条文补录1501.lean#L348) · [第 29 条 · 鼓励事项](条文补录1501.lean#L362) · [30](施行日期.lean#L1) |
| [晋城市电动车管理条例](原文/晋城市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L586) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L96) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 直接负责事项](条文补录801.lean#L281) · [第 7 条 · 标准规范核对](条文补录1401.lean#L234) · [第 8 条 · 直接负责事项](条文补录801.lean#L296) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 10 条 · 分项禁止](条文补录301.lean#L602) · [第 11 条 · 鼓励事项](条文补录1501.lean#L376) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L104) · [13](晋城市电动车管理条例.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L993) · [第 15 条 · 分句条件义务](条文补录601.lean#L417) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 17 条 · 期限余量](数值规则.lean#L201) · [第 18 条 · 日数余量](条文补录001.lean#L1010) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 21 条 · 义务](行为规范001.lean#L530) · [第 22 条 · 全部条件](条文补录001.lean#L1023) · [23](晋城市电动车管理条例.lean#L27) · [第 24 条 · 分项义务](条文补录301.lean#L624) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 27 条 · 分项义务](条文补录301.lean#L649) · [第 28 条 · 条件义务](条文补录401.lean#L392) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 30 条 · 组织职责核对](条文补录2801.lean#L143) · [第 31 条 · 两项禁止](条文补录601.lean#L430) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 34 条 · 规定要求核对](条文补录1401.lean#L247) · [第 35 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 36 条 · 组织活动](条文补录1701.lean#L207) · [第 37 条 · 鼓励事项](条文补录1501.lean#L404) · [第 38 条 · 组织开展活动](条文补录1701.lean#L220) · [第 39 条 · 责任转致核对](条文补录3301.lean#L194) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 42 条 · 任一情形](条文补录001.lean#L1038) · [第 43 条 · 任一情形](条文补录001.lean#L1057) · [第 44 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 46 条 · 罚款区间](条文补录001.lean#L1074) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L260) · [49](晋城市电动车管理条例.lean#L63) · [第 50 条 · 何时开始施行](条文补录001.lean#L1087) |
| [晋城市电梯安全管理条例](原文/晋城市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 鼓励事项](条文补录1501.lean#L418) · [第 7 条 · 义务](行为规范001.lean#L537) · [第 8 条 · 义务](行为规范001.lean#L541) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L545) · [第 12 条 · 条件义务](条文补录401.lean#L405) · [第 13 条 · 鼓励事项](条文补录1501.lean#L432) · [第 14 条 · 阶段义务](条文补录501.lean#L132) · [第 15 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 16 条 · 并列原则核对](条文补录1401.lean#L260) · [17](晋城市电梯安全管理条例.lean#L11) · [第 18 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 19 条 · 义务](行为规范001.lean#L549) · [第 20 条 · 分项禁止](条文补录301.lean#L668) · [21](晋城市电梯安全管理条例.lean#L37) · [第 22 条 · 期限余量](数值规则.lean#L214) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L145) · [第 24 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 25 条 · 数量下限](条文补录101.lean#L311) · [第 26 条 · 义务](行为规范001.lean#L553) · [第 27 条 · 工作日数余量](条文补录001.lean#L1100) · [第 28 条 · 工作日数余量](条文补录001.lean#L1114) · [第 29 条 · 立即办理](条文补录1201.lean#L221) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 33 条 · 义务](行为规范001.lean#L557) · [第 34 条 · 义务](行为规范001.lean#L561) · [第 35 条 · 责任转致核对](条文补录3301.lean#L208) · [第 36 条 · 罚款区间](条文补录001.lean#L1128) · [第 37 条 · 罚款区间](条文补录001.lean#L1141) · [第 38 条 · 罚款区间](条文补录001.lean#L1154) · [第 39 条 · 罚款区间](条文补录001.lean#L1167) · [第 40 条 · 罚款区间](条文补录001.lean#L1180) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 42 条 · 何时开始施行](条文补录001.lean#L1195) |
