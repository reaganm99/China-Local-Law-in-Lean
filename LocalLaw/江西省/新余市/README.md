# 新余市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 374 / 374 个可计条号，其中 363 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [新余市仙女湖水体保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13)

索引公布日 2018-04-09，施行日 2018-06-01。

> 第四条　饮用水源一级保护区、二级保护区的水质，适用《地表水环境质量标准》Ⅱ类水质标准;准保护区的水质，适用《地表水环境质量标准》Ⅲ类水质标准。

[第 4 条 · 保护区水质标准 · 查看 Lean 形式化](新余市仙女湖水体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区水质标准。饮用水源一级和二级保护区均适用Ⅱ类标准，准保护区适用Ⅲ类标准。 -/
inductive XiannvLakeProtectionZone where
  | primary | secondary | buffer

def xiannvLakeWaterStandard : XiannvLakeProtectionZone → Nat
  | .primary | .secondary => 2
  | .buffer => 3

theorem xiannvLakeWaterStandardByZone :
    xiannvLakeWaterStandard .primary = 2 ∧
    xiannvLakeWaterStandard .secondary = 2 ∧
    xiannvLakeWaterStandard .buffer = 3 := ⟨rfl, rfl, rfl⟩

example : xiannvLakeWaterStandard .secondary = 2 := rfl
example : xiannvLakeWaterStandard .buffer ≠ 2 := by
  unfold xiannvLakeWaterStandard
  decide
```

</details>

> 第二十二条　仙女湖区管委会负责对其管理范围内的仙女湖水质进行日常巡查管理，打捞和处置湖面垃圾、水草等漂浮物，编制生态养鱼计划和实施有利于净化水质的鱼苗投放计划,取消承包养殖。在饮用水源二级保护区外合理划定准钓区域。

[第 22 条 · 管委会管理职责及准钓区域 · 查看 Lean 形式化](新余市仙女湖水体保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会管理职责及准钓区域。将管理范围内日常水质巡查和漂浮物处置、生态养鱼及鱼苗投放的计划职责、取消承包养殖和准钓区域的选址条件编码为义务要件。 -/
structure XiannvLakeCommitteeWork where
  routineWaterInspection : Bool
  floatingDebrisRemovalAndDisposal : Bool
  ecologicalFishFarmingPlanPrepared : Bool
  waterPurifyingStockingPlanImplemented : Bool
  contractFarmingCancelled : Bool
  fishingAreaReasonablyDesignated : Bool
  fishingAreaOutsideSecondaryZone : Bool

def xiannvLakeCommitteeWorkComplies
    (withinManagementArea : Bool) (work : XiannvLakeCommitteeWork) : Bool :=
  (!withinManagementArea ||
    (work.routineWaterInspection && work.floatingDebrisRemovalAndDisposal)) &&
  work.ecologicalFishFarmingPlanPrepared &&
  work.waterPurifyingStockingPlanImplemented &&
  work.contractFarmingCancelled &&
  work.fishingAreaReasonablyDesignated &&
  work.fishingAreaOutsideSecondaryZone

theorem xiannvLakeCommitteeRequirements (work : XiannvLakeCommitteeWork) :
    xiannvLakeCommitteeWorkComplies true work = true ↔
      work.routineWaterInspection = true ∧
      work.floatingDebrisRemovalAndDisposal = true ∧
      work.ecologicalFishFarmingPlanPrepared = true ∧
      work.waterPurifyingStockingPlanImplemented = true ∧
      work.contractFarmingCancelled = true ∧
      work.fishingAreaReasonablyDesignated = true ∧
      work.fishingAreaOutsideSecondaryZone = true := by
  simp [xiannvLakeCommitteeWorkComplies, and_assoc]

example : xiannvLakeCommitteeWorkComplies true ⟨true, true, true, true, true, true, true⟩
    = true := rfl
example : xiannvLakeCommitteeWorkComplies true ⟨true, true, true, true, true, true, false⟩
    = false := rfl
```

</details>

### [新余市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070)

索引公布日 2025-10-11，施行日 2026-01-01。

> 第十条　本市行政区域内实行犬只免疫和养犬登记制度。

[第 10 条 · 本市行政区域内的养犬管理制度 · 查看 Lean 形式化](新余市养犬管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内的养犬管理制度。本市行政区域内同时实行犬只免疫和养犬登记制度。模型只表示制度适用范围。 -/
inductive DogKeepingSystem where
  | immunization | registration

def dogKeepingSystemApplies (inCity : Bool) (system : DogKeepingSystem) : Bool :=
  match system with
  | .immunization => inCity
  | .registration => inCity

theorem localKeepingSubjectToBothSystems :
    dogKeepingSystemApplies true .immunization = true ∧
    dogKeepingSystemApplies true .registration = true := by decide

example : dogKeepingSystemApplies true .registration = true := by decide
example : dogKeepingSystemApplies false .immunization = false := by decide
```

</details>

> 第十四条　市人民政府公安机关会同同级农业农村等部门建立养犬管理信息系统，共享养犬管理信息，提供养犬信息服务，实行犬只免疫和登记信息化管理。

[第 14 条 · 市人民政府公安机关会同同级农业农村等部门的信息管理职责 · 查看 Lean 形式化](新余市养犬管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府公安机关会同同级农业农村等部门的信息管理职责。有关部门共同建立养犬管理信息系统，共享管理信息、提供信息服务，并对犬只免疫和登记实施信息化管理。 -/
structure DogInformationActivities where
  publicSecurityParticipates : Bool
  peerAgricultureAndOtherDepartmentsParticipate : Bool
  establishesSystem : Bool
  sharesManagementInformation : Bool
  providesInformationServices : Bool
  managesImmunizationDigitally : Bool
  managesRegistrationDigitally : Bool

def fulfillsDogInformationDuties (a : DogInformationActivities) : Prop :=
  a.publicSecurityParticipates = true ∧
  a.peerAgricultureAndOtherDepartmentsParticipate = true ∧
  a.establishesSystem = true ∧
  a.sharesManagementInformation = true ∧
  a.providesInformationServices = true ∧
  a.managesImmunizationDigitally = true ∧ a.managesRegistrationDigitally = true

theorem informationDutiesRequireBothManagementFunctions (a : DogInformationActivities)
    (h : fulfillsDogInformationDuties a) :
    a.managesImmunizationDigitally = true ∧ a.managesRegistrationDigitally = true :=
  h.2.2.2.2.2

example : fulfillsDogInformationDuties ⟨true, true, true, true, true, true, true⟩ := by
  unfold fulfillsDogInformationDuties
  decide
example : ¬ fulfillsDogInformationDuties ⟨true, true, true, true, true, true, false⟩ := by
  unfold fulfillsDogInformationDuties
  decide
```

</details>

> 第十七条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理变更登记：
> （一）地址发生变动的；
> （二）联系方式等信息发生变化的；
> （三）法律、法规规定的其他情况。
> 有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理注销登记：
> （一）将所饲养的犬只转让的；
> （二）将放弃饲养的犬只送交犬只收容留检场所的；
> （三）饲养的犬只死亡或者失踪的；
> （四）法律、法规规定的其他情况。

[第 17 条 · 第一款第（一）项 · 查看 Lean 形式化](新余市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第（一）项。地址变动后，养犬人须在十五日内向公安机关申请变更登记 -/
def addressChangeCompliant (addressChanged appliedToPoliceForChange : Bool) (elapsedDays : Nat) : Prop :=
  addressChanged = true → appliedToPoliceForChange = true ∧ elapsedDays ≤ 15

theorem lateAddressChangeFails (applied : Bool) (days : Nat) (late : 15 < days) :
    ¬ addressChangeCompliant true applied days := by
  intro complies
  exact Nat.not_lt_of_ge (complies rfl).2 late

example : addressChangeCompliant true true 15 := fun _ => ⟨rfl, by decide⟩
example : ¬ addressChangeCompliant true true 16 := lateAddressChangeFails true 16 (by decide)
```

</details>

> 第二十条　禁止携带犬只进入下列公共场所：
> （一）国家机关、群团组织、事业单位等办公场所；
> （二）医院、养老院，学校、幼儿园及其他少年儿童活动场所；
> （三）体育场馆、博物馆、图书馆、影剧院、文物保护单位等公共文化娱乐场所；
> （四）出租汽车、网约车以外的公共交通工具及室内候车场所；
> （五）法律、法规规定的其他场所。
> 前款以外的其他场所的经营者或者管理者，可以划定禁止携带犬只进入的区域，设置禁入标志。

[第 20 条 · 第一款第（四）项 · 查看 Lean 形式化](新余市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第（四）项。携带犬只不得进入室内候车场所或出租汽车、网约车以外的公共交通工具 -/
def publicTransportDogEntryProhibited
    (withDog indoorWaiting publicVehicle taxi rideHailing : Bool) : Bool :=
  withDog && (indoorWaiting || (publicVehicle && !taxi && !rideHailing))

theorem ordinaryPublicTransportDogEntryProhibited (indoorWaiting : Bool) :
    publicTransportDogEntryProhibited true indoorWaiting true false false = true := by
  cases indoorWaiting <;> rfl

example : publicTransportDogEntryProhibited true true false false false = true := rfl
example : publicTransportDogEntryProhibited true false true true false = false := rfl
example : publicTransportDogEntryProhibited true false true false true = false := rfl
```

</details>

> 第二十九条　对犬只收容留检场所的无主犬只，经检疫合格，符合养犬条件的养犬人可以免费领养。

[第 29 条 · 犬只收容留检场所内无主犬只的免费领养 · 查看 Lean 形式化](新余市养犬管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只收容留检场所内无主犬只的免费领养。符合养犬条件的养犬人可以免费领养收容留检场所内经检疫合格的无主犬只。 -/
def mayAdoptDogForFree (atFacility ownerless quarantinePassed eligibleKeeper : Bool) :
    Prop :=
  atFacility = true ∧ ownerless = true ∧ quarantinePassed = true ∧ eligibleKeeper = true

theorem freeAdoptionRequiresEligibleKeeper (atFacility ownerless quarantinePassed eligibleKeeper : Bool)
    (h : mayAdoptDogForFree atFacility ownerless quarantinePassed eligibleKeeper) :
    eligibleKeeper = true := h.2.2.2

example : mayAdoptDogForFree true true true true := by
  unfold mayAdoptDogForFree
  decide
example : ¬ mayAdoptDogForFree true true false true := by
  unfold mayAdoptDogForFree
  decide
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

### [新余市农村房屋建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e)

索引公布日 2023-07-01，施行日 2023-07-01。

> 第三十五条　本条例中农村村民是指具有本市农村集体经济组织常住户口的村民。
> 户是指具有本市农村集体经济组织常住户口且享有法定权利、履行相应义务、享受集体资产和收益分配的集体经济组织成员家庭。

[第 35 条 · 农村村民及户的定义 · 查看 Lean 形式化](新余市农村房屋建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村村民及户的定义。农村村民须具有本市农村集体经济组织常住户口。户还须为集体经济组织成员家庭，并享有法定权利、履行相应义务及享受集体资产和收益分配。 -/
def isXinyuRuralVillager (isVillager hasLocalCollectivePermanentRegistration : Bool) : Bool :=
  isVillager && hasLocalCollectivePermanentRegistration

structure XinyuRuralHouseholdFacts where
  hasLocalCollectivePermanentRegistration : Bool
  isCollectiveMemberFamily : Bool
  enjoysStatutoryRights : Bool
  fulfillsCorrespondingDuties : Bool
  enjoysCollectiveAssetAndIncomeDistribution : Bool

def isXinyuRuralHousehold (facts : XinyuRuralHouseholdFacts) : Bool :=
  facts.hasLocalCollectivePermanentRegistration &&
  facts.isCollectiveMemberFamily &&
  facts.enjoysStatutoryRights &&
  facts.fulfillsCorrespondingDuties &&
  facts.enjoysCollectiveAssetAndIncomeDistribution

theorem xinyuRuralHouseholdEligibility (facts : XinyuRuralHouseholdFacts) :
    isXinyuRuralHousehold facts = true ↔
      facts.hasLocalCollectivePermanentRegistration = true ∧
      facts.isCollectiveMemberFamily = true ∧
      facts.enjoysStatutoryRights = true ∧
      facts.fulfillsCorrespondingDuties = true ∧
      facts.enjoysCollectiveAssetAndIncomeDistribution = true := by
  simp [isXinyuRuralHousehold, and_assoc]

example : isXinyuRuralVillager true true = true := rfl
example : isXinyuRuralVillager true false = false := rfl
example : isXinyuRuralHousehold ⟨true, true, true, true, true⟩ = true := rfl
example : isXinyuRuralHousehold ⟨true, true, true, false, true⟩ = false := rfl
```

</details>

### [新余市城乡供水一体化管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77)

索引公布日 2023-10-23，施行日 2024-01-01。

> 第二条　本市行政区域内的城乡供水、用水及其监督管理活动，适用本条例。
> 本条例所称城乡供水，是指城市公共供水和农村集中式供水，农业、渔业、畜牧业、林业的生产用水除外。

[第 2 条 · 供水类型与排除项 · 查看 Lean 形式化](新余市城乡供水一体化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水类型与排除项。公共供水或农村集中供水属于规定类型，生产用水排除。 -/
def waterSupplyCovered (urbanPublic ruralCentralized excludedProductionUse : Bool) : Bool :=
  (urbanPublic || ruralCentralized) && !excludedProductionUse
theorem ruralCentralizedIncluded : waterSupplyCovered false true false = true := rfl
example : waterSupplyCovered true false false = true := rfl
example : waterSupplyCovered true false true = false := rfl
```

</details>

> 第十三条　在城乡供水设施的安全保护范围内禁止从事下列活动：
> （一）修建建筑物、构筑物；
> （二）开沟挖渠、挖砂、取土；
> （三）堆放易燃、易爆、有毒、有害物质；
> （四）打桩、顶进或者爆破作业；
> （五）其他危害城乡供水设施安全的活动。

[第 13 条 · 第一项建设行为 · 查看 Lean 形式化](新余市城乡供水一体化管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项建设行为。保护范围内修建建筑物、构筑物属于禁止行为。 -/
def constructionProhibited (withinProtectedArea constructsBuildingOrStructure : Bool) : Bool := withinProtectedArea && constructsBuildingOrStructure
theorem constructionProhibitedBoth : constructionProhibited true true = true := rfl
example : constructionProhibited false true = false := rfl
example : constructionProhibited true false = false := rfl
```

</details>

> 第二十条　任何单位和个人有权对供水服务或者其他危害城乡供水安全的行为向有关部门投诉、举报，有关部门接到投诉、举报后应当予以登记、及时处理，将处理结果告知投诉、举报人。

[第 20 条 · 投诉举报处理 · 查看 Lean 形式化](新余市城乡供水一体化管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理。有关部门收到投诉、举报后须登记、及时处理并告知结果。 -/
def completesComplaintDuties (registered timelyHandled resultNotified : Bool) : Bool :=
  registered && timelyHandled && resultNotified
theorem missingNoticeIncomplete : completesComplaintDuties true true false = false := rfl
example : completesComplaintDuties true true true = true := rfl
example : completesComplaintDuties true false true = false := rfl
```

</details>

> 第二十二条　盗用城乡供水的，由市、县（区）人民政府水行政主管部门分别依照《城市供水条例》《江西省农村供水条例》的有关规定进行处罚。

[第 22 条 · 处罚依据分流 · 查看 Lean 形式化](新余市城乡供水一体化管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚依据分流。水行政主管部门依供水类型分别适用城市或农村供水条例。 -/
inductive SupplyKind where
  | urban | rural
  deriving DecidableEq
inductive PenaltyReference where
  | urbanSupplyRegulation | jiangxiRuralSupplyRegulation
  deriving DecidableEq
def penaltyReference : SupplyKind → PenaltyReference
  | .urban => .urbanSupplyRegulation
  | .rural => .jiangxiRuralSupplyRegulation
theorem ruralReference : penaltyReference .rural = .jiangxiRuralSupplyRegulation := rfl
example : penaltyReference .urban = .urbanSupplyRegulation := rfl
example : penaltyReference .urban ≠ .jiangxiRuralSupplyRegulation := by decide
```

</details>

### [新余市孔目江水体保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d)

索引公布日 2024-10-10，施行日 2025-01-01。

> 第十八条　孔目江流域饮用水水源一级保护区内水质不得低于国家《地表水环境质量标准》Ⅱ类标准，二级保护区和准保护区内水质不得低于国家《地表水环境质量标准》Ⅲ类标准。

[第 18 条 · 饮用水水源保护区水质下限 · 查看 Lean 形式化](新余市孔目江水体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区水质下限。一级保护区须达到至少Ⅱ类，二级和准保护区须达到至少Ⅲ类。按Ⅰ类至Ⅴ类由优到劣排列。 -/
inductive KongmuProtectionZone where
  | primary | secondary | buffer

inductive KongmuWaterQualityClass where
  | classI | classII | classIII | classIV | classV

def kongmuWaterQualityRank : KongmuWaterQualityClass → Nat
  | .classI => 1
  | .classII => 2
  | .classIII => 3
  | .classIV => 4
  | .classV => 5

def kongmuWaterQualityComplies
    (zone : KongmuProtectionZone) (quality : KongmuWaterQualityClass) : Bool :=
  decide (kongmuWaterQualityRank quality ≤
    match zone with
    | .primary => 2
    | .secondary | .buffer => 3)

theorem kongmuClassThreeMeetsOnlyLowerThreshold :
    kongmuWaterQualityComplies .primary .classIII = false ∧
    kongmuWaterQualityComplies .secondary .classIII = true ∧
    kongmuWaterQualityComplies .buffer .classIII = true := ⟨rfl, rfl, rfl⟩

example : kongmuWaterQualityComplies .primary .classII = true := rfl
example : kongmuWaterQualityComplies .buffer .classIV = false := rfl
```

</details>

### [新余市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72)

索引公布日 2022-10-17，施行日 2022-11-01。

> 第八条　公民应当维护公共秩序，遵守下列规范：
> （一）衣着整洁、言行得体；
> （二）依次排队，先出后进，先下后上，靠右行走；
> （三）使用手机等电子设备时保持静音或者控制外放音量；
> （四）观看电影、展览、演出、比赛，参加游园、集会、节庆等公共活动时，服从现场管理；
> （五）爱护和合理使用公共设施；
> （六）携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疾病传播；
> （七）遇到突发事件时，服从现场指挥，配合应急处置，不聚集、不围观；
> （八）其他维护公共秩序的规范。

[第 8 条 · 第（四）项 · 查看 Lean 形式化](新余市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项。参加条文所列公共活动时，应服从现场管理 -/
def violatesEventManagementRule
    (watchingFilm otherCoveredPublicEvent followsOnSiteManagement : Bool) : Bool :=
  (watchingFilm || otherCoveredPublicEvent) && !followsOnSiteManagement

theorem cinemaNoncomplianceViolatesPublicOrder (otherEvent : Bool) :
    violatesEventManagementRule true otherEvent false = true := rfl

example : violatesEventManagementRule false true false = true := rfl
example : violatesEventManagementRule true false true = false := rfl
```

</details>

> 第二十六条　违反本条例第十条第六项规定，驾驶、乘坐电动自行车不佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元罚款。

[第 26 条 · 电动自行车头盔处罚 · 查看 Lean 形式化](新余市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车头盔处罚。驾驶或乘坐电动自行车未佩戴安全头盔并违反第十条第六项的，由公安机关交通管理部门处警告或二十元罚款 -/
inductive HelmetSanction where
  | warning
  | fine (yuan : Nat)

def helmetSanctionAllowed
    (electricBicycle driving riding helmet violatesArticle10Item6 : Bool)
    (sanction : HelmetSanction) : Prop :=
  electricBicycle = true ∧ (driving = true ∨ riding = true) ∧ helmet = false ∧
    violatesArticle10Item6 = true ∧
    match sanction with
    | .warning => True
    | .fine amount => amount = 20

theorem electricBicycleHelmetFineIsTwenty
    (electricBicycle driving riding helmet violation : Bool) (yuan : Nat)
    (allowed : helmetSanctionAllowed electricBicycle driving riding helmet violation (.fine yuan)) :
    yuan = 20 :=
  allowed.2.2.2.2

example : helmetSanctionAllowed true false true false true (.fine 20) :=
  ⟨rfl, Or.inr rfl, rfl, rfl, rfl⟩
example : ¬ helmetSanctionAllowed true true false false true (.fine 21) := by
  intro allowed
  exact (by decide : 21 ≠ 20) (electricBicycleHelmetFineIsTwenty true true false false true 21 allowed)
```

</details>

### [新余市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4)

索引公布日 2025-04-14，施行日 2025-05-01。

> 第一条　为加强爱国卫生工作，推进健康新余建设，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。目的条同时列出加强爱国卫生工作和推进健康新余建设。 -/
def recordsStatedPurposes (strengthensPatrioticHealthWork advancesHealthyXinyu : Bool) : Bool := strengthensPatrioticHealthWork && advancesHealthyXinyu
theorem recordsStatedPurposesBoth : recordsStatedPurposes true true = true := rfl
example : recordsStatedPurposes false true = false := rfl
example : recordsStatedPurposes true false = false := rfl
```

</details>

> 第三条　爱国卫生工作坚持以人民健康为中心，遵循党委领导、政府组织、部门协调、属地管理、单位负责、全民参与、科学治理、预防为主、群防群控的原则。

[第 3 条 · 治理分工原则 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理分工原则。治理分工的明示原则包括政府组织和部门协调。 -/
def recordsCoordinationPrinciples (governmentOrganizes departmentsCoordinate : Bool) : Bool := governmentOrganizes && departmentsCoordinate
theorem recordsCoordinationPrinciplesBoth : recordsCoordinationPrinciples true true = true := rfl
example : recordsCoordinationPrinciples false true = false := rfl
example : recordsCoordinationPrinciples true false = false := rfl
```

</details>

> 第十五条　个人应当尊重他人的健康权益，并遵守下列行为规范：
> （一）保持个人和家庭卫生，维护公共场所卫生；
> （二）增强节约意识，养成简约适度、绿色低碳的生活方式；
> （三）文明用餐，推行合理膳食、公勺公筷，倡导光盘行动；
> （四）遵守防疫规定，依法接受、配合相关调查、检验、采集样本、医学观察、隔离治疗等应急处置措施，如实提供相关信息；
> （五）法律、法规规定应当遵守的其他行为规范。

[第 15 条 · 第一项公共和家庭卫生 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项公共和家庭卫生。卫生行为规范同时要求保持个人与家庭卫生以及维护公共场所卫生。 -/
def meetsHygieneNorm (maintainsPersonalAndHouseholdHygiene maintainsPublicHygiene : Bool) : Bool := maintainsPersonalAndHouseholdHygiene && maintainsPublicHygiene
theorem meetsHygieneNormBoth : meetsHygieneNorm true true = true := rfl
example : meetsHygieneNorm false true = false := rfl
example : meetsHygieneNorm true false = false := rfl
```

</details>

> 第十六条　下列场所禁止吸烟：
> （一）中小学校、幼儿园、托儿机构、青少年宫、青少年活动中心、教育培训机构、儿童福利院及妇幼保健院等未成年人集中活动的公共场所；
> （二）医疗卫生机构、影剧院、图书馆、博物馆、候车室、科技馆、室内体育健身场馆、电梯轿厢、公共交通工具内等公共场所；
> （三）法律、法规和县级以上人民政府确定的其他禁止吸烟的场所。
> 禁止吸烟的场所，其管理者或者经营者应当设置醒目的禁止吸烟标识和监管电话，确定专（兼）职人员对吸烟者进行劝阻，不得在禁止吸烟场所摆放吸烟器具。

[第 16 条 · 第二款告示义务 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款告示义务。禁烟场所的管理者或经营者须设置醒目禁烟标识和监管电话。 -/
def meetsNoSmokingDisplayDuty (prominentSign supervisionPhone : Bool) : Bool := prominentSign && supervisionPhone
theorem meetsNoSmokingDisplayDutyBoth : meetsNoSmokingDisplayDuty true true = true := rfl
example : meetsNoSmokingDisplayDuty false true = false := rfl
example : meetsNoSmokingDisplayDuty true false = false := rfl
```

</details>

> 第十九条　市、县（区）人民政府应当根据国家、省有关规定，结合本地实际，制定病媒生物预防控制管理办法。
> 市、县（区）人民政府卫生健康主管部门应当根据当地病媒生物活动规律和预防控制工作的需要，制定病媒生物预防控制工作计划，组织全社会开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行。
> 乡镇人民政府、街道办事处应当建立日常的病媒生物预防控制制度，组织本区域内的单位和个人开展卫生清洁，消除病媒生物的孳生条件，预防控制疾病发生。

[第 19 条 · 第一款制定办法 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款制定办法。市、县（区）政府制定办法应依据国家和省有关规定并结合本地实际。 -/
def meetsRulemakingBasis (followsNationalAndProvincialRules accountsForLocalFacts : Bool) : Bool := followsNationalAndProvincialRules && accountsForLocalFacts
theorem meetsRulemakingBasisBoth : meetsRulemakingBasis true true = true := rfl
example : meetsRulemakingBasis false true = false := rfl
example : meetsRulemakingBasis true false = false := rfl
```

</details>

> 第二十条　医疗卫生机构、学校、宾馆、住宅小区、旅游景区、交通场站、商场超市、粮食储备场所、食品生产经营场所、家畜家禽饲养场所、建筑工地、农（集）贸市场、废品收购站、垃圾转运站、市政管井、下水道等重点场所和设施的经营者或者管理者应当完善病媒生物预防控制措施，指定人员或者委托第三方经常性开展病媒生物的预防控制工作，将病媒生物密度控制在国家规定标准范围内。

[第 20 条 · 重点场所组织责任 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点场所组织责任。经营者或管理者可指定人员或委托第三方，承担经常性工作。 -/
def assignsRegularWork (designatesPersonnel commissionsThirdParty : Bool) : Bool := designatesPersonnel || commissionsThirdParty
theorem assignsRegularWorkSecond : assignsRegularWork false true = true := rfl
example : assignsRegularWork true false = true := rfl
example : assignsRegularWork false false = false := rfl
```

</details>

> 第二十一条　病媒生物预防控制工作实行单位责任制。机关、团体、企业事业单位和其他组织应当组织开展病媒生物预防控制活动，采取以环境治理为主、药物防治为辅的综合防控措施，将病媒生物密度控制在国家规定的标准范围内。
> 物业服务人应当负责其管理区域内公共场所、公用设施的病媒生物预防控制。
> 个人应当做好住宅内的病媒生物预防控制工作。

[第 21 条 · 物业服务人责任范围 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人责任范围。物业服务人对管理区域内的公共场所和公用设施承担责任。 -/
def coversManagedCommonAreas (coversPublicPlaces coversCommonFacilities : Bool) : Bool := coversPublicPlaces && coversCommonFacilities
theorem coversManagedCommonAreasBoth : coversManagedCommonAreas true true = true := rfl
example : coversManagedCommonAreas false true = false := rfl
example : coversManagedCommonAreas true false = false := rfl
```

</details>

> 第二十二条　市、县（区）疾病预防控制机构应当提供病媒生物预防控制技术指导和专业培训，制定并完善病媒生物预防控制应急预案，建立病媒生物监测网络，定期将监测结果报告本级卫生健康主管部门和上级疾病预防控制机构。

[第 22 条 · 定期报告的接收方 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期报告的接收方。定期监测报告应同时报送本级卫生健康主管部门和上级疾病预防控制机构。 -/
def reportsToRequiredRecipients (reportsToPeerHealthAuthority reportsToSuperiorAgency : Bool) : Bool := reportsToPeerHealthAuthority && reportsToSuperiorAgency
theorem reportsToRequiredRecipientsBoth : reportsToRequiredRecipients true true = true := rfl
example : reportsToRequiredRecipients false true = false := rfl
example : reportsToRequiredRecipients true false = false := rfl
```

</details>

> 第二十三条　从事病媒生物预防控制服务的专业机构提供的服务应当符合操作规程，保障人身安全。
> 从事病媒生物防制作业的专业人员应当具备防止病媒生物传播疾病的知识和技能。

[第 23 条 · 专业服务的一般义务 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业服务的一般义务。专业机构提供服务应符合操作规程并保障人身安全。 -/
def meetsServiceDuties (observesProcedures protectsPersonalSafety : Bool) : Bool := observesProcedures && protectsPersonalSafety
theorem meetsServiceDutiesBoth : meetsServiceDuties true true = true := rfl
example : meetsServiceDuties false true = false := rfl
example : meetsServiceDuties true false = false := rfl
```

</details>

> 第二十七条　市、县（区）人民政府卫生健康主管部门应当协调相关部门加强对城乡饮用水卫生、改造厕所等工作的监督。
> 市、县（区）人民政府卫生健康主管部门应当每年定期组织开展杀灭病媒生物工作专项检查，市、县（区）人民政府农业农村等部门应当依法加强对病媒生物预防控制相关药物生产经营活动的管理。

[第 27 条 · 第一款城乡卫生协调监督 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款城乡卫生协调监督。协调有关部门的监督范围包括饮用水卫生和改造厕所。 -/
def coversCoordinationSubjects (drinkingWaterHygiene toiletRenovation : Bool) : Bool := drinkingWaterHygiene && toiletRenovation
theorem coversCoordinationSubjectsBoth : coversCoordinationSubjects true true = true := rfl
example : coversCoordinationSubjects false true = false := rfl
example : coversCoordinationSubjects true false = false := rfl
```

</details>

> 第三十二条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传染给人的生物，如鼠、蚊、蝇、蟑螂等。

[第 32 条 · 病媒生物定义 · 查看 Lean 形式化](新余市爱国卫生工作条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物定义。能将病原体从人或其他动物传染给人的生物属于该定义。鼠、蚊、蝇和蟑螂是例示。 -/
def definedDiseaseVector (fromHuman fromOtherAnimal canTransmitToHuman : Bool) : Bool :=
  (fromHuman || fromOtherAnimal) && canTransmitToHuman
theorem definedDiseaseVectorIff (fromHuman fromOtherAnimal canTransmitToHuman : Bool) :
    definedDiseaseVector fromHuman fromOtherAnimal canTransmitToHuman = true ↔
    (fromHuman = true ∨ fromOtherAnimal = true) ∧ canTransmitToHuman = true := by
  simp [definedDiseaseVector, Bool.or_eq_true, Bool.and_eq_true]
example : definedDiseaseVector false true true = true := by decide
example : definedDiseaseVector true false false = false := by decide
```

</details>

### [新余市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89)

索引公布日 2018-08-01，施行日 2018-09-01。

> 第三条　本条例所称畜禽养殖污染是指畜禽养殖产生的粪便、污水以及畜禽尸体等对环境造成的危害和破坏。

[第 3 条 · 污染定义中的来源和损害 · 查看 Lean 形式化](新余市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染定义中的来源和损害。列举的养殖废弃物必须来源于畜禽养殖，并对环境造成危害或破坏。 -/
def constitutesListedPollution (listedWasteFromLivestockFarming harmsOrDamagesEnvironment : Bool) : Bool := listedWasteFromLivestockFarming && harmsOrDamagesEnvironment
theorem constitutesListedPollutionBoth : constitutesListedPollution true true = true := rfl
example : constitutesListedPollution false true = false := rfl
example : constitutesListedPollution true false = false := rfl
```

</details>

> 第八条　任何单位和个人对违反畜禽养殖污染防治规定、污染和破坏环境的行为有权制止或检举，环境保护等有关部门接到举报后应当及时调查处理。

[第 8 条 · 举报后的机关义务 · 查看 Lean 形式化](新余市畜禽养殖污染防治条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报后的机关义务。有关部门接到举报后须及时调查并处理。 -/
def completesReportResponse (investigatesTimely handlesTimely : Bool) : Bool := investigatesTimely && handlesTimely
theorem completesReportResponseBoth : completesReportResponse true true = true := rfl
example : completesReportResponse false true = false := rfl
example : completesReportResponse true false = false := rfl
```

</details>

> 第十条　禁止在下列区域建设畜禽养殖场（户）：
> （一）饮用水水源保护区、风景名胜区；
> （二）自然保护区的核心区和缓冲区；
> （三）城镇居民区、文化教育科学研究区等人口集中区域；
> （四）农村村民集中居住区500米以内；
> （五）铁路、高速公路、国道沿线500米以内；
> （六）仙女湖区管委会辖区内和分宜县环仙女湖的乡镇(街道办事处)辖区内；
> （七）孔目江沿岸2000米范围内；
> （八）袁河、袁惠渠两岸500米范围内；
> （九）小（一）型以上水库周边500米范围内；
> （十）法律法规规定的其他区域。

[第 10 条 · 第四项农村集中居住区距离 · 查看 Lean 形式化](新余市畜禽养殖污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项农村集中居住区距离。农村村民集中居住区500米以内禁止建设。 -/
def prohibitedNearVillageHousing (distanceMeters : Nat) : Bool :=
  decide (distanceMeters ≤ 500)
theorem boundaryAtFiveHundred : prohibitedNearVillageHousing 500 = true := by decide
example : prohibitedNearVillageHousing 499 = true := by decide
example : prohibitedNearVillageHousing 501 = false := by decide
```

</details>

> 第十二条　畜禽养殖场（户），应当符合畜牧业发展规划、畜禽养殖污染防治规划，满足动物防疫条件，并进行环境影响评价。

[第 12 条 · 两项规划及环境影响评价 · 查看 Lean 形式化](新余市畜禽养殖污染防治条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两项规划及环境影响评价。畜禽养殖场户须符合两项规划并开展环境影响评价。 -/
def meetsPlanningAndAssessment (industryPlan pollutionPlan assessed : Bool) : Bool :=
  industryPlan && pollutionPlan && assessed
theorem missingAssessmentIncomplete : meetsPlanningAndAssessment true true false = false := rfl
example : meetsPlanningAndAssessment true true true = true := rfl
example : meetsPlanningAndAssessment false true true = false := rfl
```

</details>

> 第十五条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照有关法律、法规和国务院农牧主管部门的规定，进行无害化处理，不得随意处置。

[第 15 条 · 法定处置责任 · 查看 Lean 形式化](新余市畜禽养殖污染防治条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定处置责任。染疫畜禽及相关废弃物、病死或死因不明畜禽尸体应按法律法规和农牧主管部门规定无害化处理，禁止随意处置。 -/
inductive LivestockWaste where
  | infectedAnimal | infectedAnimalExcrement | infectedAnimalProduct | deceasedFromDisease
  | unknownCauseOfDeath | otherCoveredHazardousWaste | unrelated
  deriving DecidableEq
def livestockWasteComplies (category : LivestockWaste) (lawfullyTreated arbitraryDisposal : Bool) : Bool :=
  (category == .unrelated) || (lawfullyTreated && !arbitraryDisposal)
theorem unknownCauseLivestockWasteIff (lawfullyTreated arbitraryDisposal : Bool) :
    livestockWasteComplies .unknownCauseOfDeath lawfullyTreated arbitraryDisposal = true ↔
    lawfullyTreated = true ∧ arbitraryDisposal = false := by
  cases lawfullyTreated <;> cases arbitraryDisposal <;> decide
example : livestockWasteComplies .infectedAnimalProduct true false = true := by decide
example : livestockWasteComplies .infectedAnimalProduct true true = false := by decide
```

</details>

> 第二十五条　本条例所指的畜禽养殖场是指达到省级人民政府确定的养殖规模标准的畜禽集中饲养场所；养殖户是指年出栏生猪十头以上五百头以下的从事畜禽养殖活动的单位和个人；其他畜禽养殖量以折算成猪的当量确定养殖规模。

[第 25 条 · 出栏生猪数量条件 · 查看 Lean 形式化](新余市畜禽养殖污染防治条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出栏生猪数量条件。养殖户的年出栏生猪数量条件为十头以上、五百头以下。 -/
def meetsHouseholdPigCount (annualMarketedPigs : Nat) : Bool :=
  decide (10 ≤ annualMarketedPigs ∧ annualMarketedPigs ≤ 500)
theorem pigCountEndpointsIncluded :
    meetsHouseholdPigCount 10 = true ∧ meetsHouseholdPigCount 500 = true := by decide
example : meetsHouseholdPigCount 9 = false := by decide
example : meetsHouseholdPigCount 501 = false := by decide
```

</details>

### [新余市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3)

索引公布日 2017-03-28，施行日 2017-03-28。

> 第十六条　提请市人民代表大会或者常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本和说明，并提供必要的参阅资料。修改地方性法规的，还应当提交修改前后的对照文本。
> 地方性法规草案的说明，应当阐明制定或者修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见协调处理等方面的情况。
> 2.  　市人民代表大会立法程序

[第 16 条 · 第一款 · 查看 Lean 形式化](新余市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。提请市人民代表大会或其常务委员会审议的法规案须提交草案、说明和必要参阅资料；修改案还须提交修改前后对照文本 -/
def legislativeMaterialsComplete
    (amendment draft explanation references comparison : Bool) : Bool :=
  draft && explanation && references && (!amendment || comparison)

theorem missingComparisonFailsForAmendment (draft explanation references : Bool) :
    legislativeMaterialsComplete true draft explanation references false = false := by
  simp [legislativeMaterialsComplete]

example : legislativeMaterialsComplete true true true true true = true := rfl
example : legislativeMaterialsComplete true true true true false = false := rfl
example : legislativeMaterialsComplete false true true true false = true := rfl
```

</details>

> 第四十九条　地方性法规公布后，应当及时在新余市人民代表大会常务委员会公报、新余人大网以及《新余日报》上刊载。
> 在新余市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
> 3.  法规解释

[第 49 条 · 第一款 · 查看 Lean 形式化](新余市立法条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。法规公布后应及时在常委会公报、新余人大网和《新余日报》刊载 -/
def publicationChannelsCompliant
    (promulgated timelyGazette timelyWebsite timelyNewspaper : Bool) : Bool :=
  !promulgated || (timelyGazette && timelyWebsite && timelyNewspaper)

theorem missingTimelyNewspaperPublicationFails (gazette website : Bool) :
    publicationChannelsCompliant true gazette website false = false := by
  simp [publicationChannelsCompliant]

example : publicationChannelsCompliant true true true true = true := rfl
example : publicationChannelsCompliant true true true false = false := rfl
```

</details>

> 第五十六条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
> 交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。

[第 56 条 · 市人民代表大会及其常务委员会未获通过或经通过而未获省级批准的法规案 · 查看 Lean 形式化](新余市立法条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会及其常务委员会未获通过或经通过而未获省级批准的法规案。提案人认为必须制定的，可以依本条例程序向原表决机关重新提出。市人民代表大会案由主席团决定是否列入大会会议议程，常务委员会案由主任会议决定是否列入常务委员会会议议程。 -/
inductive MunicipalVotingBody where
  | congress | standingCommittee
  deriving DecidableEq

inductive MunicipalAgendaAuthority where
  | presidium | directorsMeeting
  deriving DecidableEq

inductive MunicipalVoteOutcome where
  | rejected | passedWithoutProvincialApproval | other
  deriving DecidableEq

structure MunicipalResubmission where
  recipient : MunicipalVotingBody
  agendaAuthority : MunicipalAgendaAuthority
  deriving DecidableEq

def municipalResubmission (priorBody : MunicipalVotingBody) (outcome : MunicipalVoteOutcome)
    (proponentDeemsNecessary followsProcedure : Bool) : Option MunicipalResubmission :=
  if (outcome = .rejected ∨ outcome = .passedWithoutProvincialApproval) ∧
      proponentDeemsNecessary = true ∧ followsProcedure = true then
    match priorBody with
    | .congress => some ⟨.congress, .presidium⟩
    | .standingCommittee => some ⟨.standingCommittee, .directorsMeeting⟩
  else none

theorem standingCommitteeResubmissionGoesToDirectors (outcome : MunicipalVoteOutcome)
    (h : outcome = .rejected ∨ outcome = .passedWithoutProvincialApproval) :
    municipalResubmission .standingCommittee outcome true true =
      some ⟨.standingCommittee, .directorsMeeting⟩ := by
  simp [municipalResubmission, h]

example : municipalResubmission .congress .rejected true true =
    some ⟨.congress, .presidium⟩ := by decide
example : municipalResubmission .congress .passedWithoutProvincialApproval false true =
    none := by decide
example : municipalResubmission .standingCommittee .other true true = none := by decide
```

</details>

### [新余市颐养之家条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7)

2021年5月7日通过，2021年6月2日江西省人大常委会批准，2021年6月15日公布，2021年7月1日施行。

> 第十二条（节录）
> 没有配置电梯的，所在楼层不能高于二层。

[第 12 条 · 第二句（节录） · 查看 Lean 形式化](新余市颐养之家条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入是设施所在的楼层编号。这里只核对未配置电梯时的楼层上限，
条文第一句的出入、活动、通风、采光和消防安全条件仍需另行审查。 -/
def MeetsFloorRequirement (hasElevator : Bool) (floor : Int) : Prop :=
  hasElevator = false → floor ≤ 2

theorem without_elevator_meets_floor_requirement (floor : Int) :
    MeetsFloorRequirement false floor ↔ floor ≤ 2 := by
  simp [MeetsFloorRequirement]

example : MeetsFloorRequirement false 2 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : ¬ MeetsFloorRequirement false 3 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : MeetsFloorRequirement true 3 := by simp [MeetsFloorRequirement]
```

</details>

### [江西仰天岗国家森林公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7)

索引公布日 2021-12-06，施行日 2021-12-06。

> 第二条　森林公园的范围为：东至新欧公路，南至仰天岗大道、浙赣铁路到河下火车站一线，西至河下火车站、王主龙山、布下村一线，北至布下村、孔目江一线。具体范围以国家批准的《江西仰天岗国家森林公园总体规划》为准。

[第 2 条 · 具体范围的认定依据 · 查看 Lean 形式化](江西仰天岗国家森林公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体范围的认定依据。具体范围以国家批准的总体规划为准。 -/
inductive BoundaryDocument where
  | nationallyApprovedMasterPlan | unapprovedMasterPlan | descriptiveBoundary
def governsExactBoundary : BoundaryDocument → Bool
  | .nationallyApprovedMasterPlan => true
  | _ => false
theorem approvedMasterPlanGoverns : governsExactBoundary .nationallyApprovedMasterPlan = true := rfl
example : governsExactBoundary .unapprovedMasterPlan = false := rfl
example : governsExactBoundary .descriptiveBoundary = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [新余市仙女湖水体保护条例](原文/新余市仙女湖水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L12) · [4](新余市仙女湖水体保护条例.lean#L11) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 禁止行为](条文补录001.lean#L32) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 办理程度核对](条文补录2501.lean#L13) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 普遍禁止](条文补录701.lean#L14) · [22](新余市仙女湖水体保护条例.lean#L33) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L32) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L36) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 任一情形](条文补录001.lean#L47) · [第 30 条 · 罚款区间](数值规则.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L64) · [第 32 条 · 罚款区间](条文补录001.lean#L85) · [第 33 条 · 罚款区间](条文补录001.lean#L101) · [第 34 条 · 罚款区间](条文补录001.lean#L115) · [第 35 条 · 同版引款前件](条文补录10201.lean#L12) · [第 36 条 · 罚款上限](条文补录101.lean#L13) · [第 37 条 · 罚款区间](条文补录001.lean#L128) · [第 38 条 · 法律法规转致](条文补录1001.lean#L13) · [第 39 条 · 何时开始施行](条文补录001.lean#L141) |
| [新余市养犬管理条例](原文/新余市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070) | 34 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 决定审批主体](条文补录2201.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L43) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L13) · [10](新余市养犬管理条例.lean#L68) · [第 11 条 · 制定编制主体](条文补录2201.lean#L25) · [第 12 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L47) · [14](新余市养犬管理条例.lean#L88) · [第 15 条 · 工作日数余量](条文补录001.lean#L154) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [17](新余市养犬管理条例.lean#L11) · [第 18 条 · 日数余量](条文补录001.lean#L178) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [20](新余市养犬管理条例.lean#L35) · [第 21 条 · 主体许可行为](条文补录901.lean#L12) · [第 22 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 23 条 · 分项义务](条文补录301.lean#L35) · [第 24 条 · 鼓励事项](条文补录1501.lean#L26) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 日数余量](条文补录001.lean#L191) · [第 28 条 · 文书及材料核对](条文补录3001.lean#L12) · [29](新余市养犬管理条例.lean#L122) · [第 30 条 · 罚款区间](条文补录001.lean#L205) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [34](施行日期.lean#L1) |
| [新余市农村房屋建设管理条例](原文/新余市农村房屋建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 规划方案核对](条文补录1401.lean#L26) · [第 6 条 · 阶段义务](条文补录501.lean#L15) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L28) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 任一情形](条文补录001.lean#L221) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 数量上限](条文补录101.lean#L24) · [第 16 条 · 义务](行为规范001.lean#L54) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 19 条 · 义务](行为规范001.lean#L58) · [第 20 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L62) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 鼓励事项](条文补录1501.lean#L54) · [第 28 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 29 条 · 公示公开要求](条文补录2401.lean#L11) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L245) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L26) · [35](新余市农村房屋建设管理条例.lean#L11) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 37 条 · 何时开始施行](条文补录14401.lean#L14) |
| [新余市城乡供水一体化管理条例](原文/新余市城乡供水一体化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](新余市城乡供水一体化管理条例.lean#L11) · [第 3 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 会同办理](条文补录1201.lean#L13) · [第 7 条 · 分句条件禁止](条文补录601.lean#L40) · [第 8 条 · 规划方案核对](条文补录1401.lean#L39) · [第 9 条 · 及时办理](条文补录1201.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L73) · [第 11 条 · 条件义务](条文补录401.lean#L41) · [第 12 条 · 会同办理](条文补录1201.lean#L39) · [13](新余市城乡供水一体化管理条例.lean#L23) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 分项义务](条文补录301.lean#L57) · [第 17 条 · 义务](行为规范001.lean#L77) · [第 18 条 · 主体许可行为](条文补录901.lean#L38) · [第 19 条 · 禁止行为](条文补录001.lean#L258) · [20](新余市城乡供水一体化管理条例.lean#L38) · [第 21 条 · 任一情形](条文补录001.lean#L277) · [22](新余市城乡供水一体化管理条例.lean#L49) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 24 条 · 何时开始施行](条文补录001.lean#L292) |
| [新余市孔目江水体保护条例](原文/新余市孔目江水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L84) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L88) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 并列三项任务](条文补录1101.lean#L26) · [第 10 条 · 并列四项任务](条文补录1101.lean#L39) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 会同职责核对](条文补录2801.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L96) · [第 15 条 · 禁止行为](条文补录001.lean#L305) · [第 16 条 · 禁止行为](条文补录001.lean#L327) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [18](新余市孔目江水体保护条例.lean#L11) · [第 19 条 · 普遍禁止](条文补录701.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L100) · [第 21 条 · 禁止行为](条文补录001.lean#L343) · [第 22 条 · 禁止行为](条文补录001.lean#L360) · [第 23 条 · 义务](行为规范001.lean#L104) · [第 24 条 · 禁止行为](条文补录001.lean#L380) · [第 25 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 26 条 · 明示途径核对](条文补录2701.lean#L12) · [第 27 条 · 村居委员会职责](条文补录701.lean#L53) · [第 28 条 · 义务](行为规范001.lean#L108) · [第 29 条 · 义务](行为规范001.lean#L112) · [第 30 条 · 义务](行为规范001.lean#L116) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 32 条 · 分句条件义务](条文补录601.lean#L79) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 罚款区间](条文补录001.lean#L396) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 39 条 · 何时开始施行](条文补录001.lean#L410) |
| [新余市文明行为促进条例](原文/新余市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L81) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L123) · [8](新余市文明行为促进条例.lean#L11) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L47) · [第 17 条 · 首项核对政策支持](条文补录17501.lean#L33) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 19 条 · 加强工作](条文补录1701.lean#L25) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [26](新余市文明行为促进条例.lean#L34) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 29 条 · 何时开始施行](条文补录001.lean#L423) |
| [新余市爱国卫生工作条例](原文/新余市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4) | 34 | [1](新余市爱国卫生工作条例.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14202.lean#L11) · [3](新余市爱国卫生工作条例.lean#L21) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 8 条 · 分项义务](条文补录301.lean#L98) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 10 条 · 并列三项任务](条文补录1101.lean#L52) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 12 条 · 组织开展活动](条文补录1701.lean#L51) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 明示途径核对](条文补录2701.lean#L25) · [15](新余市爱国卫生工作条例.lean#L31) · [16](新余市爱国卫生工作条例.lean#L46) · [第 17 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 鼓励事项](条文补录1501.lean#L68) · [19](新余市爱国卫生工作条例.lean#L60) · [20](新余市爱国卫生工作条例.lean#L72) · [21](新余市爱国卫生工作条例.lean#L82) · [22](新余市爱国卫生工作条例.lean#L94) · [23](新余市爱国卫生工作条例.lean#L104) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 督促职责核对](条文补录2801.lean#L39) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [27](新余市爱国卫生工作条例.lean#L115) · [第 28 条 · 及时办理](条文补录1201.lean#L52) · [第 29 条 · 罚款区间](条文补录001.lean#L436) · [第 30 条 · 罚款区间](数值规则.lean#L51) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L86) · [32](新余市爱国卫生工作条例.lean#L136) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 34 条 · 何时开始施行](条文补录001.lean#L449) |
| [新余市畜禽养殖污染防治条例](原文/新余市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L119) · [3](新余市畜禽养殖污染防治条例.lean#L11) · [第 4 条 · 规定要求核对](条文补录1401.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [8](新余市畜禽养殖污染防治条例.lean#L21) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L52) · [10](新余市畜禽养殖污染防治条例.lean#L31) · [第 11 条 · 依法办理主体核对](条文补录5501.lean#L12) · [12](新余市畜禽养殖污染防治条例.lean#L52) · [第 13 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 14 条 · 及时办理](条文补录1201.lean#L65) · [15](新余市畜禽养殖污染防治条例.lean#L85) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 明示途径核对](条文补录2701.lean#L38) · [第 18 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 19 条 · 罚款区间](条文补录001.lean#L462) · [第 20 条 · 罚款区间](条文补录001.lean#L475) · [第 21 条 · 罚款区间](条文补录001.lean#L488) · [第 22 条 · 罚款区间](条文补录001.lean#L501) · [第 23 条 · 罚款区间](数值规则.lean#L64) · [第 24 条 · 法律法规转致](条文补录1001.lean#L52) · [25](新余市畜禽养殖污染防治条例.lean#L63) · [第 26 条 · 何时开始施行](条文补录001.lean#L516) |
| [新余市立法条例](原文/新余市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机关边界与适用事项比对](条文补录14202.lean#L26) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 8 条 · 阶段义务](条文补录501.lean#L54) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 11 条 · 征求职责核对](条文补录2801.lean#L65) · [第 12 条 · 可选行为记录](条文补录9901.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L141) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [16](新余市立法条例.lean#L11) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L78) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 27 条 · 全体过半数核对](条文补录14801.lean#L12) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L51) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 35 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 阶段义务](条文补录501.lean#L80) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [第 39 条 · 数量下限](条文补录101.lean#L35) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 43 条 · 过半数](条文补录101.lean#L46) · [第 44 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 45 条 · 可选办理方式](条文补录3101.lean#L124) · [第 46 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 47 条 · 并列行为核对](条文补录2301.lean#L54) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [49](新余市立法条例.lean#L30) · [第 50 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 52 条 · 义务](行为规范001.lean#L145) · [第 53 条 · 过半数](条文补录101.lean#L61) · [第 54 条 · 报请批准或通过与结果记录](条文补录14803.lean#L13) · [第 55 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [56](新余市立法条例.lean#L58) · [第 57 条 · 义务](行为规范001.lean#L149) · [第 58 条 · 及时办理](条文补录1201.lean#L78) · [第 59 条 · 期限余量](数值规则.lean#L77) · [第 60 条 · 主体许可行为](条文补录901.lean#L64) · [第 61 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [新余市颐养之家条例](原文/新余市颐养之家条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L135) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 10 条 · 主体许可行为](条文补录901.lean#L77) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [12](新余市颐养之家条例.lean#L13) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L156) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 义务](行为规范001.lean#L164) · [第 18 条 · 义务](行为规范001.lean#L168) · [第 19 条 · 并列两项任务](条文补录1101.lean#L78) · [第 20 条 · 义务](行为规范001.lean#L172) · [第 21 条 · 义务与禁止](条文补录601.lean#L105) · [第 22 条 · 规定要求核对](条文补录1401.lean#L65) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L176) · [第 25 条 · 并列义务](条文补录401.lean#L80) · [第 26 条 · 限期指令核对](条文补录2601.lean#L12) · [第 27 条 · 法律法规转致](条文补录1001.lean#L65) · [第 28 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L180) · [第 30 条 · 何时开始施行](条文补录001.lean#L529) |
| [江西仰天岗国家森林公园保护条例](原文/江西仰天岗国家森林公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](江西仰天岗国家森林公园保护条例.lean#L11) · [第 3 条 · 并列义务](条文补录401.lean#L93) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 10 条 · 禁止行为](条文补录001.lean#L542) · [第 11 条 · 罚款区间](条文补录001.lean#L567) · [第 12 条 · 责令事项核对](条文补录2601.lean#L26) · [第 13 条 · 责令事项核对](条文补录2601.lean#L40) · [第 14 条 · 罚款区间](条文补录001.lean#L580) · [第 15 条 · 罚款区间](条文补录001.lean#L593) · [第 16 条 · 罚款区间](条文补录001.lean#L611) · [第 17 条 · 罚款区间](数值规则.lean#L91) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 19 条 · 法律法规转致](条文补录1001.lean#L78) · [第 20 条 · 何时开始施行](条文补录14201.lean#L31) |
