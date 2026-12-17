# 南平市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 566 / 566 个可计条号，其中 551 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南平市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439)

按索引 2024-12-01 公布版本，2024-12-01 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在常务委员会门户网站或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](南平市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [南平市停车场建设和管理办法](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398)

索引公布日 2020-10-13，施行日 2021-01-01。

> 第十条　鼓励和支持社会力量参与建设公共停车场：
> （一）给予适当的资金补助或者补贴；
> （二）单独选址建设的公共停车场，在符合规划条件、不影响使用功能和不减少停车泊位的前提下，可以按土地出让公告约定配建不超过总建筑面积20%的附属设施，用于设置与停车相关的便民配套服务；
> （三）享受用地取得、城建费用减免、经营环境优化等国家、省和本市其他鼓励和扶持政策。

[第 10 条 · 社会力量参与公共停车场建设的附属设施 · 查看 Lean 形式化](南平市停车场建设和管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会力量参与公共停车场建设的附属设施。单独选址、符合规划条件、保持使用功能及泊位，并按土地出让公告约定和停车便民用途配建，附属设施面积不得超过总建筑面积百分之二十 -/
def qualifiesForAncillaryFacilities
    (independentSite meetsPlanning keepsFunction keepsSpaces followsNotice parkingService : Bool)
    (ancillaryArea totalArea : Nat) : Prop :=
  independentSite = true ∧ meetsPlanning = true ∧ keepsFunction = true ∧
  keepsSpaces = true ∧ followsNotice = true ∧ parkingService = true ∧
  5 * ancillaryArea ≤ totalArea

theorem ancillaryAreaLimit (site plan function spaces notice service : Bool)
    (ancillaryArea totalArea : Nat)
    (eligible : qualifiesForAncillaryFacilities site plan function spaces notice service
      ancillaryArea totalArea) : 5 * ancillaryArea ≤ totalArea :=
  eligible.2.2.2.2.2.2

example : qualifiesForAncillaryFacilities true true true true true true 20 100 := by
  unfold qualifiesForAncillaryFacilities
  decide

example : ¬ qualifiesForAncillaryFacilities true true true true true true 21 100 := by
  unfold qualifiesForAncillaryFacilities
  decide
```

</details>

> 第十三条　停车供需矛盾突出的居住区、商业街区，其周边城市道路具备节假日、夜间等时段性停车条件的，城市管理行政主管部门可以会同公安机关交通管理部门设置时段性免费城市道路路内停车泊位。
> 时段性免费城市道路路内停车泊位，应当公布允许停车的时段、范围等内容。

[第 13 条 · 时段性免费城市道路路内停车泊位 · 查看 Lean 形式化](南平市停车场建设和管理办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 时段性免费城市道路路内停车泊位。居住区或商业街区停车供需矛盾突出且周边城市道路具备时段性停车条件的，主管部门可以会同公安机关交通管理部门设置 -/
inductive ParkingDistrict where
  | residential | commercial | other

def permitsTimedRoadParking
    (district : ParkingDistrict) (prominentShortage timedRoadSuitable : Bool) : Prop :=
  (district = .residential ∨ district = .commercial) ∧
    prominentShortage = true ∧ timedRoadSuitable = true

theorem timedParkingCapacity (shortage suitable : Bool)
    (suitableRoad : suitable = true) :
    (permitsTimedRoadParking .residential shortage suitable ∧
      permitsTimedRoadParking .commercial shortage suitable) ↔ shortage = true := by
  constructor
  · intro both
    exact both.1.2.1
  · intro shortageExists
    exact ⟨⟨Or.inl rfl, shortageExists, suitableRoad⟩,
      ⟨Or.inr rfl, shortageExists, suitableRoad⟩⟩

example : permitsTimedRoadParking .commercial true true :=
  ⟨Or.inr rfl, rfl, rfl⟩

example : ¬ permitsTimedRoadParking .residential true false := by
  intro eligible
  cases eligible.2.2
```

</details>

### [南平市城市防洪排涝管理办法](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69)

索引公布日 2023-11-27，施行日 2024-03-01。

> 第十二条　延平城区防洪标准不得低于50年一遇；建阳城区核心区（南林组团、新岭组团）防洪标准不得低于50年一遇，其他城区防洪标准不得低于30年一遇；建瓯城区防洪标准不得低于30年一遇；邵武、武夷山、顺昌、浦城、光泽、松溪、政和等城区防洪标准不得低于20年一遇。

[第 12 条 · 各列明城区的防洪标准 · 查看 Lean 形式化](南平市城市防洪排涝管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各列明城区的防洪标准。按城区及建阳核心区分别适用五十年、三十年或二十年一遇的下限 -/
inductive FloodArea where
  | yanping | jianyangCore | jianyangOther | jianou
  | shaowu | wuyishan | shunchang | pucheng | guangze | songxi | zhenghe

def minFloodYears : FloodArea → Nat
  | .yanping | .jianyangCore => 50
  | .jianyangOther | .jianou => 30
  | .shaowu | .wuyishan | .shunchang | .pucheng | .guangze | .songxi | .zhenghe => 20

def meetsFloodStandard (area : FloodArea) (years : Nat) : Prop :=
  minFloodYears area ≤ years

theorem coreFloodStandard (area : FloodArea) (years : Nat)
    (core : area = .yanping ∨ area = .jianyangCore)
    (adequate : meetsFloodStandard area years) : 50 ≤ years := by
  rcases core with rfl | rfl <;> exact adequate

example : meetsFloodStandard .jianyangOther 30 := by
  unfold meetsFloodStandard minFloodYears
  decide

example : ¬ meetsFloodStandard .jianyangCore 49 := by
  unfold meetsFloodStandard minFloodYears
  decide
```

</details>

### [南平市市容和环境卫生管理办法](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38)

索引公布日 2026-10-09，施行日 2026-10-09。

> 第三条　市容和环境卫生工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 全文 · 查看 Lean 形式化](南平市市容和环境卫生管理办法.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市容和环境卫生工作应同时体现统一领导、分级负责、属地管理、公众参与和社会监督五项原则。 -/
structure SanitationGovernance where
  unifiedLeadership : Bool
  tieredResponsibility : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool

def SatisfiesPrinciples (work : SanitationGovernance) : Prop :=
  work.unifiedLeadership = true ∧ work.tieredResponsibility = true ∧
    work.territorialManagement = true ∧ work.publicParticipation = true ∧
    work.socialOversight = true

theorem requiresParticipationAndOversight (work : SanitationGovernance)
    (h : SatisfiesPrinciples work) :
    work.publicParticipation = true ∧ work.socialOversight = true :=
  h.2.2.2

example : SatisfiesPrinciples ⟨true, true, true, true, true⟩ := by
  unfold SatisfiesPrinciples
  decide

example : ¬ SatisfiesPrinciples ⟨true, true, true, true, false⟩ := by
  unfold SatisfiesPrinciples
  decide
```

</details>

> 第二十二条　机动车、非机动车应当按照规定的地点、时段和方式停放。
> 占用道路、公共场地设置机动车、非机动车临时停车泊位，由所在地的县（市、区）公安机关交通管理部门会同同级市容和环境卫生行政主管部门统一规划。施划机动车、非机动车停车泊位，不得占用绿地、盲道、救护通道、消防通道，不得妨碍消防设施及其他公共设施的使用。

[第 22 条 · 机动车和非机动车停车泊位的施划 · 查看 Lean 形式化](南平市市容和环境卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车和非机动车停车泊位的施划。施划泊位不得占用绿地、盲道、救护通道、消防通道或妨碍消防设施及其他公共设施的使用 -/
def meetsBayMarkingRestrictions
    (greenSpace tactilePaving ambulanceLane fireLane blocksFireFacilities
      blocksOtherPublicFacilities : Bool) : Prop :=
  greenSpace = false ∧ tactilePaving = false ∧ ambulanceLane = false ∧
  fireLane = false ∧ blocksFireFacilities = false ∧ blocksOtherPublicFacilities = false

theorem bayMarkingFacilities (fireFacilities publicFacilities : Bool) :
    meetsBayMarkingRestrictions false false false false fireFacilities publicFacilities ↔
      fireFacilities = false ∧ publicFacilities = false := by
  constructor
  · intro compliant
    exact compliant.2.2.2.2
  · intro facilities
    exact ⟨rfl, rfl, rfl, rfl, facilities⟩

example : meetsBayMarkingRestrictions false false false false false false := by
  unfold meetsBayMarkingRestrictions
  decide

example : ¬ meetsBayMarkingRestrictions false true false false false false := by
  unfold meetsBayMarkingRestrictions
  decide
```

</details>

### [南平市廊桥保护管理办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde)

索引公布日 2026-05-27，施行日 2026-10-01。

> 第十二条　廊桥保护范围内不得进行除廊桥保护工程外的其他工程建设或者爆破、钻探、挖掘等作业。
> 因特殊情况需要在廊桥保护范围内进行前款规定的工程建设或者作业的，不得破坏廊桥安全。

[第 12 条 · 保护范围内的非廊桥保护工程建设 · 查看 Lean 形式化](南平市廊桥保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的非廊桥保护工程建设。该工程建设原则上禁止，因特殊情况确有需要时不得破坏廊桥安全 -/
def meetsArt12ConstructionRestriction
    (inside protectionWork specialNeed preservesSafety : Bool) : Bool :=
  !inside || protectionWork || (specialNeed && preservesSafety)

theorem unsafeExceptionalConstructionFails (preservesSafety : Bool) :
    meetsArt12ConstructionRestriction true false true preservesSafety = preservesSafety := by
  rfl

example : meetsArt12ConstructionRestriction true false true true = true := by decide
example : meetsArt12ConstructionRestriction true false false true = false := by decide
example : meetsArt12ConstructionRestriction true false true false = false := by decide
```

</details>

> 第二十四条　本办法自2026年10月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [南平市建瓯历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0)

索引公布日 2025-10-10，施行日 2026-01-01。

> 第二条　本条例适用于南平市建瓯历史文化名城的规划、保护、管理和利用等活动。
> 本条例保护的重点是建瓯历史城区。保护的对象包括历史城区的整体格局与风貌、历史文化街区、历史地段、历史建筑、传统风貌建筑、不可移动文物、非物质文化遗产和法律、法规规定的其他保护对象。具体保护范围由建瓯历史文化名城保护规划确定公布。
> 前款涉及对象的保护，法律、法规另有规定的，从其规定。

[第 2 条 · 保护范围的确定和公布 · 查看 Lean 形式化](南平市建瓯历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围的确定和公布。由建瓯历史文化名城保护规划确定并公布具体保护范围。 -/
def protectionScopeProcedure (designatedByPlan published : Bool) : Bool :=
  designatedByPlan && published

theorem designationWithoutPublicationIncomplete :
    protectionScopeProcedure true false = false := by decide

example : protectionScopeProcedure true true = true := by decide
example : protectionScopeProcedure false true = false := by decide
```

</details>

### [南平市户外广告设施和招牌设置管理办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1)

索引公布日 2021-04-07，施行日 2021-06-01。

> 第二十一条　因发生重大突发事件或者公共利益需要，商业户外广告设施设置人应当按照要求，及时在商业户外广告设施上发布相关的公益广告。

[第 21 条 · 商业户外广告设施设置人的公益广告发布义务 · 查看 Lean 形式化](南平市户外广告设施和招牌设置管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业户外广告设施设置人的公益广告发布义务。发生重大突发事件或公共利益需要时，设置人应按要求及时发布相关公益广告 -/
def mustPublishPublicInterestAd (commercialSetter majorEmergency publicNeed : Bool) : Bool :=
  commercialSetter && (majorEmergency || publicNeed)

theorem emergencyTriggersCommercialPublication (majorEmergency : Bool) :
    mustPublishPublicInterestAd true majorEmergency false = majorEmergency := by
  cases majorEmergency <;> decide

example : mustPublishPublicInterestAd true false true = true := by decide
example : mustPublishPublicInterestAd false true false = false := by decide
```

</details>

> 第二十二条　新建、改建、扩建商业建筑需要设置户外广告设施和招牌的，鼓励将其设置方案纳入建设工程设计方案同步设计，与建筑同步施工。

[第 22 条 · 商业建筑建设中的设施和招牌设置 · 查看 Lean 形式化](南平市户外广告设施和招牌设置管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业建筑建设中的设施和招牌设置。新建、改建、扩建商业建筑需要设置户外广告设施和招牌时，鼓励同步设计和施工 -/
def encouragesJointDesignAndConstruction
    (commercial newBuild alteration expansion needsInstallation : Bool) : Bool :=
  commercial && (newBuild || alteration || expansion) && needsInstallation

theorem expansionEncouragementRequiresCommercialUse (commercial : Bool) :
    encouragesJointDesignAndConstruction commercial false false true true = commercial := by
  cases commercial <;> decide

example : encouragesJointDesignAndConstruction true false true false true = true := by decide
example : encouragesJointDesignAndConstruction true true false false false = false := by decide
```

</details>

> 第二十三条　户外广告设施和招牌的设置人是维护管理责任主体，应当加强日常维护管理和安全检查，保持户外广告设施和招牌的安全、整洁、完好、美观。

[第 23 条 · 全文 · 查看 Lean 形式化](南平市户外广告设施和招牌设置管理办法.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。户外广告设施和招牌的设置人承担维护管理责任，应加强日常维护管理和安全检查，并保持设施或招牌安全、整洁、完好、美观。 -/
inductive InstallationKind where
  | outdoorAdvertisement | signboard | other

def HasRoutineMaintenanceDuty (kind : InstallationKind) (installer : Bool) : Bool :=
  match kind with
  | .outdoorAdvertisement | .signboard => installer
  | .other => false

def RoutineMaintenanceRequirements
    (strengthened safetyChecks safe clean intact attractive : Bool) : Bool :=
  strengthened && safetyChecks && safe && clean && intact && attractive

theorem routineMaintenanceDuty_iff (kind : InstallationKind) (installer : Bool) :
    HasRoutineMaintenanceDuty kind installer = true ↔
      (kind = .outdoorAdvertisement ∨ kind = .signboard) ∧ installer = true := by
  cases kind <;> cases installer <;> simp [HasRoutineMaintenanceDuty]

example : HasRoutineMaintenanceDuty .signboard true = true := by decide
example : HasRoutineMaintenanceDuty .outdoorAdvertisement false = false := by decide
example : HasRoutineMaintenanceDuty .other true = false := by decide
example : RoutineMaintenanceRequirements true true true true true true = true := by decide
example : RoutineMaintenanceRequirements true false true true true true = false := by decide
```

</details>

### [南平市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2)

索引公布日 2022-04-01，施行日 2022-06-01。

> 第二十一条　鼓励养成文明健康、绿色环保的生活方式，倡导下列树立时代新风的文明行为：
> （一）文明就餐，使用公勺公筷，分餐进食，践行"光盘行动"，制止餐饮浪费；
> （二）低碳生活，节约水、电、气等资源，使用节水、节能和可循环利用的产品，减少使用一次性消费用品；
> （三）绿色出行，优先选择步行或者乘坐、使用公共交通工具、非机动车出行；
> （四）移风易俗，践行婚事新办、喜事俭办、丧事简办，文明节俭操办婚丧祭贺事宜，反对高额礼金、高价彩礼、薄养厚葬，不在居民小区、街道、医院等公共场所搭建灵棚举办丧事活动、奏放哀乐、焚香烧纸、沿街游丧、抛洒冥币；
> （五）情趣健康，培养良好的健身和阅读习惯；
> （六）讲究卫生，养成健康生活习惯，科学预防疾病；
> （七）其他符合健康生活理念的文明行为。

[第 21 条 · 全文 · 查看 Lean 形式化](南平市文明行为促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本条以倡导方式列举文明就餐、低碳生活、绿色出行、移风易俗、健康情趣及卫生习惯。其他行为须既属文明行为又符合健康生活理念，方可由第七项纳入。 -/
inductive CivilConduct where
  | courteousDining | sharedServingUtensils | separatePortions
  | finishMeals | preventFoodWaste
  | conserveWaterPowerGas | useWaterSavingProducts | useEnergySavingProducts
  | useRecyclableProducts | reduceDisposableGoods
  | prioritizeWalking | prioritizePublicTransport | prioritizeNonMotorVehicles
  | modernizeWeddings | modestCelebrations | simpleFunerals
  | civilAndFrugalCeremonies | opposeHighMonetaryGifts
  | opposeHighBridePrice | opposeLavishFuneralsAfterNeglect
  | avoidPublicFuneralCanopies | avoidPublicFuneralMusic
  | avoidPublicIncenseAndPaperBurning | avoidStreetFuneralProcessions
  | avoidScatteringFuneralMoneyInPublic
  | developFitnessHabits | developReadingHabits
  | practiceHygiene | developHealthyHabits | practiceScientificDiseasePrevention
  | other (civil consistentWithHealthyLiving : Bool)

def EncouragedConduct : CivilConduct → Bool
  | .other civil healthy => civil && healthy
  | _ => true

theorem otherConductEncouraged_iff (civil healthy : Bool) :
    EncouragedConduct (.other civil healthy) = true ↔
      civil = true ∧ healthy = true := by
  cases civil <;> cases healthy <;> decide

example : EncouragedConduct .sharedServingUtensils = true := by decide
example : EncouragedConduct (.other true true) = true := by decide
example : EncouragedConduct (.other true false) = false := by decide
example : EncouragedConduct (.other false true) = false := by decide
```

</details>

> 第四十五条　违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚。

[第 45 条 · 不文明行为的行政处罚 · 查看 Lean 形式化](南平市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为的行政处罚。违反条例实施不文明行为且主动消除或减轻危害后果的，依法从轻或减轻行政处罚 -/
def triggersPenaltyMitigation (violatingConduct eliminatedHarm reducedHarm : Bool) : Prop :=
  violatingConduct = true ∧ (eliminatedHarm = true ∨ reducedHarm = true)

theorem mitigatingConduct (violatingConduct eliminatedHarm reducedHarm : Bool)
    (applicable : triggersPenaltyMitigation violatingConduct eliminatedHarm reducedHarm)
    (notEliminated : eliminatedHarm = false) : reducedHarm = true := by
  rcases applicable.2 with eliminated | reduced
  · rw [notEliminated] at eliminated
    contradiction
  · exact reduced

example : triggersPenaltyMitigation true false true := by
  unfold triggersPenaltyMitigation
  decide

example : ¬ triggersPenaltyMitigation true false false := by
  unfold triggersPenaltyMitigation
  decide
```

</details>

### [南平市朱子文化遗存保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc)

索引公布日 2017-07-25，施行日 2017-09-01。

> 第十二条　符合本条例第三条规定，属于下列内容的，市级文化文物主管部门根据市级人民政府制定的标准和程序，经市级人民政府批准后，将其认定为朱子文化遗存：
> （一）古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画等；
> （二）重要实物、艺术品、文献典籍、手稿和图书资料等。

[第 12 条 · 朱子文化遗存认定程序 · 查看 Lean 形式化](南平市朱子文化遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 朱子文化遗存认定程序。市级文化文物主管部门对于满足第三条、属于本条所列内容且依市政府标准和程序处理的对象，经市政府批准后认定。 -/
def mayRecognize (meetsArticleThree listed standardsFollowed approved : Bool) : Bool :=
  meetsArticleThree && listed && standardsFollowed && approved

theorem approvalRequiredForRecognition :
    mayRecognize true true true false = false := by decide

example : mayRecognize true true true true = true := by decide
example : mayRecognize true false true true = false := by decide
```

</details>

> 第二十条　国有朱子文化遗存的使用权人是其保护责任人，非国有朱子文化遗存的所有权人和使用权人是其保护责任人。朱子文化遗存由保护责任人负责日常管理、修缮、保养和安全防范。
> 朱子文化遗存有损毁危险，保护责任人不具备维护和修缮能力的，所在地的县级人民政府应当采取措施进行保护。

[第 20 条 · 县级政府采取保护措施的条件 · 查看 Lean 形式化](南平市朱子文化遗存保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级政府采取保护措施的条件。存在损毁危险且保护责任人不具备维护和修缮能力时，所在地县政府应采取保护措施。 -/
def countyProtectionDuty (damageRisk responsiblePartyCanMaintainAndRepair : Bool) : Bool :=
  damageRisk && !responsiblePartyCanMaintainAndRepair

theorem dangerAloneDoesNotTriggerDuty :
    countyProtectionDuty true true = false := by decide

example : countyProtectionDuty true false = true := by decide
example : countyProtectionDuty false false = false := by decide
```

</details>

### [南平市河岸生态地保护规定](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第四条　本市全面推行河长制，市、县、乡级河长统筹责任河流、河段河岸生态地的综合治理和生态修复工作，开展河岸生态地保护的宣传教育，及时协调、督促处理发现的问题。
> 建立督查机制，对河长制实施情况和河长履职情况进行跟踪督查和考核问效。

[第 4 条 · 河长制督查机制对象 · 查看 Lean 形式化](南平市河岸生态地保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长制督查机制对象。跟踪督查和考核问效覆盖河长制实施情况和河长履职情况。 -/
def oversightCoverage (implementation duties : Bool) : Bool :=
  implementation && duties

theorem implementationOnlyInsufficient :
    oversightCoverage true false = false := by decide

example : oversightCoverage true true = true := by decide
example : oversightCoverage false true = false := by decide
```

</details>

> 第十三条　市、县级人民政府应当统筹山水林田湖草系统治理，坚持自然修复为主、与人工修复相结合，采取植被种植与恢复、生态廊道建设、生物多样性保护网络建设等相关措施对受损的河岸生态进行修复，保护河流两岸的生态环境。

[第 13 条 · 生态修复的行政责任层级 · 查看 Lean 形式化](南平市河岸生态地保护规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态修复的行政责任层级。条文列明市、县级人民政府承担统筹治理与修复职责。 -/
inductive GovernmentLevel where
  | city | county | township

def assignedRestorationDuty : GovernmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem countyHasRestorationDuty :
    assignedRestorationDuty .county = true := by decide

example : assignedRestorationDuty .city = true := by decide
example : assignedRestorationDuty .township = false := by decide
```

</details>

### [南平市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2)

索引公布日 2023-04-07，施行日 2023-05-01。

> 第二十五条　海绵城市设施运营维护单位应当依法履行下列维护管理责任：
> （一）建立健全海绵城市设施维护管理制度和操作规程，配备专人管理；
> （二）对海绵城市设施进行登记，对隐蔽建设和存在安全风险的海绵城市设施进行标识；
> （三）开展日常监测、巡查、养护和维修，保障海绵城市设施正常运行；
> （四）法律法规规定的其他责任。

[第 25 条 · 运营维护单位的设施登记和标识 · 查看 Lean 形式化](南平市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运营维护单位的设施登记和标识。设施应登记，隐蔽建设或存在安全风险的设施还应标识 -/
def meetsRegistrationAndMarking (hidden risky registered marked : Bool) : Bool :=
  registered && (!(hidden || risky) || marked)

theorem registrationAloneRequiresVisibleAndSafe (hidden risky : Bool) :
    meetsRegistrationAndMarking hidden risky true false = (!hidden && !risky) := by
  cases hidden <;> cases risky <;> decide

example : meetsRegistrationAndMarking false true true true = true := by decide
example : meetsRegistrationAndMarking true false true false = false := by decide
example : meetsRegistrationAndMarking false false false true = false := by decide
```

</details>

> 第三十二条　建设、勘察、设计、施工、监理、工程质量检测、施工图审查等单位违反本条例规定的违法行为，依照国家规定记入本市建筑市场信用监管系统。

[第 32 条 · 全文 · 查看 Lean 形式化](南平市海绵城市建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。建设等列举单位以及同条所及其他单位违反本条例规定的违法行为，依照国家规定记入南平市建筑市场信用监管系统。 -/
inductive ProjectEntity where
  | development | survey | design | construction | supervision
  | qualityTesting | drawingReview
  | other (coveredByArticle : Bool)

def CoveredProjectEntity : ProjectEntity → Bool
  | .other covered => covered
  | _ => true

def CreditRecordingRuleApplies (entity : ProjectEntity) (violatedOrdinance : Bool) : Bool :=
  CoveredProjectEntity entity && violatedOrdinance

theorem creditRecordingRuleApplies_iff (entity : ProjectEntity) (violated : Bool) :
    CreditRecordingRuleApplies entity violated = true ↔
      CoveredProjectEntity entity = true ∧ violated = true := by
  simp [CreditRecordingRuleApplies]

example : CreditRecordingRuleApplies .qualityTesting true = true := by decide
example : CreditRecordingRuleApplies .qualityTesting false = false := by decide
example : CreditRecordingRuleApplies (.other false) true = false := by decide
```

</details>

### [南平市革命旧址保护利用条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c)

索引公布日 2019-12-03，施行日 2020-03-01。

> 第十九条　革命旧址实施原址保护，任何单位和个人不得随意迁移、拆除。
> 建设工程选址应当避开革命旧址，因特殊情况不能避开的，建设单位应当事先确定保护措施，实施原址保护,并根据革命旧址的保护级别报相应的文物行政主管部门批准；确实无法实施原址保护，需要迁移异地保护或者拆除的，按照相关法律、法规的规定执行。原址保护、迁移、拆除所需费用，由建设单位列入建设工程预算。
> 重要事件和重大战斗遗址、遗迹，具有重要影响的烈士事迹发生地等，不得迁移。作为历史文化名城（镇、村）、街区和中国传统村落关键节点、地标的革命旧址，不得迁移、拆除。

[第 19 条 · 建设单位的保护费用预算 · 查看 Lean 形式化](南平市革命旧址保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位的保护费用预算。原址保护、迁移、拆除所需费用由建设单位列入建设工程预算 -/
def coversArt19Costs (onsiteCost relocationCost demolitionCost onsiteBudget
    relocationBudget demolitionBudget : Bool) : Bool :=
  (!onsiteCost || onsiteBudget) &&
    (!relocationCost || relocationBudget) && (!demolitionCost || demolitionBudget)

theorem relocationAndDemolitionBothBudgeted (relocationBudget demolitionBudget : Bool) :
    coversArt19Costs false true true false relocationBudget demolitionBudget =
      (relocationBudget && demolitionBudget) := by
  rfl

example : coversArt19Costs true false false true false false = true := by decide
example : coversArt19Costs false true true false true false = false := by decide
```

</details>

### [南平市饮用水水源保护办法](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73)

索引公布日 2026-10-09，施行日 2026-10-09。

> 第十七条　市、县级人民政府应禁止在饮用水水源保护区流域内新建、扩建以发电为主的水电站项目，对已建水电站严格执行最小生态下泄流量规定，对存在安全隐患、生态影响明显的水电站建立逐步退出机制。

[第 17 条 · 水电站新建扩建项目禁令 · 查看 Lean 形式化](南平市饮用水水源保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水电站新建扩建项目禁令。禁令针对位于饮用水水源保护区流域内、以发电为主的新建及扩建水电站项目。 -/
inductive HydroProject where
  | newConstruction | expansion | existingOperation

def prohibitedHydroProject (inWatershed primarilyGeneration : Bool) (project : HydroProject) : Bool :=
  inWatershed && primarilyGeneration &&
    (match project with
     | .newConstruction | .expansion => true
     | .existingOperation => false)

theorem qualifyingExpansionProhibited :
    prohibitedHydroProject true true .expansion = true := by decide

example : prohibitedHydroProject true true .newConstruction = true := by decide
example : prohibitedHydroProject false true .expansion = false := by decide
example : prohibitedHydroProject true true .existingOperation = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [南平市人民代表大会及其常务委员会立法条例](原文/南平市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 办理程度核对](条文补录2501.lean#L13) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 分句条件义务](条文补录601.lean#L27) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 报告报送要求](条文补录2401.lean#L24) · [第 25 条 · 书面方式](条文补录1201.lean#L13) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 30 条 · 过半数](条文补录101.lean#L13) · [第 31 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 32 条 · 条件许可行为](条文补录901.lean#L25) · [第 33 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 34 条 · 分句条件义务](条文补录601.lean#L40) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 37 条 · 条件义务](条文补录401.lean#L28) · [38](南平市人民代表大会及其常务委员会立法条例.lean#L13) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 40 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 可选决策程序](条文补录3101.lean#L68) · [第 42 条 · 可选决策程序](条文补录3101.lean#L82) · [第 43 条 · 明示办理机关与程序步骤](条文补录29201.lean#L8) · [第 44 条 · 日数余量](条文补录001.lean#L14) · [第 45 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 46 条 · 及时办理](条文补录1201.lean#L26) · [第 47 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 48 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 49 条 · 过半数](条文补录101.lean#L39) · [第 50 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 51 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 54 条 · 日数余量](条文补录001.lean#L27) · [第 55 条 · 工作日数余量](条文补录001.lean#L41) · [第 56 条 · 任一情形](条文补录001.lean#L55) · [第 57 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L12) · [第 58 条 · 日数余量](条文补录001.lean#L74) · [第 59 条 · 条件义务](条文补录401.lean#L41) · [第 60 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 61 条 · 日数余量](条文补录001.lean#L87) · [第 62 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 63 条 · 公示公开要求](条文补录2401.lean#L37) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 65 条 · 分句条件义务](条文补录601.lean#L53) · [第 66 条 · 日数余量](条文补录001.lean#L101) · [第 67 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 68 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 69 条 · 义务](行为规范001.lean#L16) · [第 70 条 · 何时开始施行](条文补录14202.lean#L14) |
| [南平市停车场建设和管理办法](原文/南平市停车场建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [10](南平市停车场建设和管理办法.lean#L11) · [第 11 条 · 分句条件禁止](条文补录601.lean#L66) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [13](南平市停车场建设和管理办法.lean#L40) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 并列义务](条文补录401.lean#L80) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 条件下的两项禁止](条文补录601.lean#L92) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 19 条 · 条件义务](条文补录401.lean#L93) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L34) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 29 条 · 分项义务](条文补录301.lean#L14) · [第 30 条 · 分项义务](条文补录301.lean#L37) · [第 31 条 · 分项义务](条文补录301.lean#L58) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L128) · [第 35 条 · 罚款区间](条文补录001.lean#L141) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L155) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 41 条 · 何时开始施行](条文补录001.lean#L168) |
| [南平市城市防洪排涝管理办法](原文/南平市城市防洪排涝管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69) | 36 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L79) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 授权范围和办理记录](条文补录14801.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 组织活动](条文补录1701.lean#L51) · [第 11 条 · 分项义务](条文补录301.lean#L95) · [12](南平市城市防洪排涝管理办法.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L114) · [第 14 条 · 数量下限](条文补录101.lean#L54) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [第 16 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 18 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L33) · [第 19 条 · 规定要求核对](条文补录1401.lean#L26) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 制定编制主体](条文补录2201.lean#L12) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 禁止行为](条文补录001.lean#L244) · [第 25 条 · 义务](行为规范001.lean#L41) · [第 26 条 · 义务](行为规范001.lean#L45) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 28 条 · 层级履行核对](条文补录4701.lean#L58) · [第 29 条 · 阶段义务](条文补录501.lean#L15) · [第 30 条 · 责任转致核对](条文补录3301.lean#L26) · [第 31 条 · 罚款区间](条文补录001.lean#L262) · [第 32 条 · 罚款区间](条文补录001.lean#L278) · [第 33 条 · 罚款区间](数值规则.lean#L39) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 何时开始施行](条文补录001.lean#L291) |
| [南平市市容和环境卫生管理办法](原文/南平市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L133) · [3](南平市市容和环境卫生管理办法.lean#L50) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 11 条 · 分项义务](条文补录301.lean#L149) · [第 12 条 · 义务](行为规范001.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 18 条 · 及时办理](条文补录1201.lean#L52) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 分句条件义务](条文补录601.lean#L157) · [第 21 条 · 两项禁止](条文补录601.lean#L170) · [22](南平市市容和环境卫生管理办法.lean#L11) · [第 23 条 · 立即办理](条文补录1201.lean#L65) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 25 条 · 禁止行为](条文补录001.lean#L304) · [第 26 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 27 条 · 立即办理](条文补录1201.lean#L78) · [第 28 条 · 义务](行为规范001.lean#L56) · [第 29 条 · 并列工作原则逐项记录](条文补录14803.lean#L12) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 31 条 · 分项义务](条文补录301.lean#L169) · [第 32 条 · 条件义务](条文补录401.lean#L184) · [第 33 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 34 条 · 条件义务](条文补录401.lean#L197) · [第 35 条 · 法律法规转致](条文补录1001.lean#L143) · [第 36 条 · 罚款区间](数值规则.lean#L52) · [第 37 条 · 罚款区间](条文补录001.lean#L324) · [第 38 条 · 罚款区间](条文补录001.lean#L346) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 41 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 42 条 · 何时开始施行](条文补录14202.lean#L45) |
| [南平市廊桥保护管理办法](原文/南平市廊桥保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L189) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 8 条 · 会同办理](条文补录1201.lean#L91) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 层级履行核对](条文补录4701.lean#L73) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [12](南平市廊桥保护管理办法.lean#L11) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 15 条 · 分句条件义务](条文补录601.lean#L183) · [第 16 条 · 并列四项任务](条文补录1101.lean#L26) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 18 条 · 规定要求核对](条文补录1401.lean#L39) · [第 19 条 · 禁止行为](条文补录001.lean#L369) · [第 20 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L54) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 22 条 · 法律法规转致](条文补录1001.lean#L182) · [第 23 条 · 罚款区间](条文补录001.lean#L388) · [24](施行日期.lean#L1) |
| [南平市建瓯历史文化名城保护条例](原文/南平市建瓯历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](南平市建瓯历史文化名城保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L63) · [第 5 条 · 办理管理主体](条文补录2201.lean#L25) · [第 6 条 · 职责分工事项](条文补录801.lean#L86) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L67) · [第 9 条 · 义务](行为规范001.lean#L71) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L75) · [第 12 条 · 义务](行为规范001.lean#L79) · [第 13 条 · 义务](行为规范001.lean#L83) · [第 14 条 · 期限余量](数值规则.lean#L65) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 义务](行为规范001.lean#L87) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L91) · [第 21 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 23 条 · 办理程度核对](条文补录2501.lean#L91) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 26 条 · 义务](行为规范001.lean#L95) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 28 条 · 禁止行为](条文补录001.lean#L406) · [第 29 条 · 义务](行为规范001.lean#L99) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 32 条 · 分句条件义务](条文补录601.lean#L196) · [第 33 条 · 加强工作](条文补录1701.lean#L77) · [第 34 条 · 适应关系核对](条文补录2701.lean#L38) · [第 35 条 · 条件禁止](条文补录401.lean#L210) · [第 36 条 · 禁止行为](条文补录001.lean#L427) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 38 条 · 鼓励事项](条文补录1501.lean#L68) · [第 39 条 · 会同办理](条文补录1201.lean#L104) · [第 40 条 · 鼓励事项](条文补录1501.lean#L82) · [第 41 条 · 鼓励事项](条文补录1501.lean#L96) · [第 42 条 · 鼓励事项](条文补录1501.lean#L110) · [第 43 条 · 法律法规转致](条文补录1001.lean#L195) · [第 44 条 · 罚款区间](条文补录001.lean#L447) · [第 45 条 · 罚款区间](条文补录001.lean#L460) · [第 46 条 · 罚款区间](条文补录001.lean#L473) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 48 条 · 何时开始施行](条文补录001.lean#L486) |
| [南平市户外广告设施和招牌设置管理办法](原文/南平市户外广告设施和招牌设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L106) · [第 7 条 · 义务](行为规范001.lean#L110) · [第 8 条 · 并列四项任务](条文补录1101.lean#L39) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L114) · [第 11 条 · 分句条件义务](条文补录601.lean#L209) · [第 12 条 · 标准规范核对](条文补录1401.lean#L78) · [第 13 条 · 任一情形](条文补录001.lean#L499) · [第 14 条 · 条件禁止](条文补录401.lean#L223) · [第 15 条 · 分项义务](条文补录301.lean#L205) · [第 16 条 · 条件义务](条文补录401.lean#L236) · [第 17 条 · 日数余量](条文补录001.lean#L520) · [第 18 条 · 期限余量](数值规则.lean#L80) · [第 19 条 · 工作日数余量](条文补录001.lean#L543) · [第 20 条 · 条件义务](条文补录401.lean#L249) · [21](南平市户外广告设施和招牌设置管理办法.lean#L11) · [22](南平市户外广告设施和招牌设置管理办法.lean#L26) · [23](南平市户外广告设施和招牌设置管理办法.lean#L52) · [第 24 条 · 标准规范核对](条文补录1401.lean#L91) · [第 25 条 · 分句条件义务](条文补录601.lean#L222) · [第 26 条 · 日数余量](条文补录001.lean#L557) · [第 27 条 · 制定编制主体](条文补录2201.lean#L38) · [第 28 条 · 日数余量](条文补录001.lean#L571) · [第 29 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 30 条 · 义务](行为规范001.lean#L118) · [第 31 条 · 条件义务](条文补录401.lean#L262) · [第 32 条 · 法律法规转致](条文补录1001.lean#L221) · [第 33 条 · 罚款区间](条文补录001.lean#L585) · [第 34 条 · 罚款区间](条文补录001.lean#L598) · [第 35 条 · 罚款区间](条文补录001.lean#L611) · [第 36 条 · 罚款区间](条文补录001.lean#L624) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L637) |
| [南平市文明行为促进条例](原文/南平市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L225) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L242) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 7 条 · 逐年活动所在周核对](条文补录11301.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L125) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 19 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L124) · [21](南平市文明行为促进条例.lean#L45) · [第 22 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 并列义务](条文补录401.lean#L275) · [第 25 条 · 提前量](条文补录101.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L129) · [第 27 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 28 条 · 并列两项任务](条文补录1101.lean#L52) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 并列三项任务](条文补录1101.lean#L65) · [第 31 条 · 并列五项任务](条文补录1101.lean#L78) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 33 条 · 鼓励事项](条文补录1501.lean#L124) · [第 34 条 · 层级履行核对](条文补录4701.lean#L88) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 36 条 · 并列三项任务](条文补录1101.lean#L91) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 39 条 · 条件权利行使](条文补录901.lean#L51) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 41 条 · 法律法规转致](条文补录1001.lean#L234) · [第 42 条 · 罚款区间](数值规则.lean#L100) · [第 43 条 · 任一情形](条文补录001.lean#L650) · [第 44 条 · 首项核对列明范围](条文补录17501.lean#L75) · [45](南平市文明行为促进条例.lean#L11) · [第 46 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 47 条 · 何时开始施行](条文补录001.lean#L666) |
| [南平市朱子文化遗存保护条例](原文/南平市朱子文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L136) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 9 条 · 加强工作](条文补录1701.lean#L90) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L140) · [12](南平市朱子文化遗存保护条例.lean#L11) · [第 13 条 · 期限余量](数值规则.lean#L113) · [第 14 条 · 决定审批主体](条文补录2201.lean#L51) · [第 15 条 · 日数余量](条文补录001.lean#L679) · [第 16 条 · 义务](行为规范001.lean#L144) · [第 17 条 · 义务](行为规范001.lean#L148) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L248) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L38) · [20](南平市朱子文化遗存保护条例.lean#L27) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 23 条 · 条件下的义务与禁止](条文补录601.lean#L261) · [第 24 条 · 加强工作](条文补录1701.lean#L103) · [第 25 条 · 层级职责核对](条文补录4701.lean#L103) · [第 26 条 · 及时办理](条文补录1201.lean#L117) · [第 27 条 · 阶段义务](条文补录501.lean#L41) · [第 28 条 · 鼓励事项](条文补录1501.lean#L138) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 30 条 · 鼓励事项](条文补录1501.lean#L152) · [第 31 条 · 层级履行核对](条文补录4701.lean#L118) · [第 32 条 · 条件义务](条文补录401.lean#L288) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 34 条 · 罚款区间](条文补录001.lean#L693) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 37 条 · 何时开始施行](条文补录001.lean#L706) |
| [南平市河岸生态地保护规定](原文/南平市河岸生态地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L53) · [4](南平市河岸生态地保护规定.lean#L11) · [第 5 条 · 及时办理](条文补录1201.lean#L130) · [第 6 条 · 数量下限](条文补录101.lean#L77) · [第 7 条 · 分句条件义务](条文补录601.lean#L274) · [第 8 条 · 并列义务](条文补录401.lean#L301) · [第 9 条 · 禁止行为](条文补录001.lean#L719) · [第 10 条 · 禁止](行为规范001.lean#L155) · [第 11 条 · 普遍禁止](条文补录701.lean#L66) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L96) · [13](南平市河岸生态地保护规定.lean#L26) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 17 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 18 条 · 罚款区间](数值规则.lean#L127) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 20 条 · 何时开始施行](条文补录001.lean#L740) |
| [南平市海绵城市建设管理条例](原文/南平市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L263) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 9 条 · 规定要求核对](条文补录1401.lean#L104) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 11 条 · 义务](行为规范001.lean#L162) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [第 13 条 · 明确事项核对](条文补录3001.lean#L38) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 15 条 · 义务](行为规范001.lean#L166) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L170) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 20 条 · 义务](行为规范001.lean#L174) · [第 21 条 · 条件义务](条文补录401.lean#L314) · [第 22 条 · 义务](行为规范001.lean#L178) · [第 23 条 · 义务](行为规范001.lean#L182) · [第 24 条 · 阶段义务](条文补录501.lean#L54) · [25](南平市海绵城市建设管理条例.lean#L11) · [第 26 条 · 禁止](行为规范001.lean#L186) · [第 27 条 · 禁止行为](条文补录001.lean#L753) · [第 28 条 · 义务](行为规范001.lean#L190) · [第 29 条 · 周期办理](条文补录1201.lean#L143) · [第 30 条 · 责任转致核对](条文补录3301.lean#L68) · [第 31 条 · 处理依据转引核对](条文补录14201.lean#L11) · [32](南平市海绵城市建设管理条例.lean#L41) · [第 33 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L770) |
| [南平市革命旧址保护利用条例](原文/南平市革命旧址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L280) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 并列三项任务](条文补录1101.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L197) · [第 11 条 · 义务](行为规范001.lean#L201) · [第 12 条 · 层级履行核对](条文补录4701.lean#L148) · [第 13 条 · 明确事项核对](条文补录3001.lean#L51) · [第 14 条 · 首项明确行为的行使权利](条文补录18401.lean#L28) · [第 15 条 · 结合情形核对](条文补录2701.lean#L64) · [第 16 条 · 及时办理](条文补录1201.lean#L156) · [第 17 条 · 义务](行为规范001.lean#L205) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [19](南平市革命旧址保护利用条例.lean#L11) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 21 条 · 并列原则核对](条文补录1401.lean#L130) · [第 22 条 · 开展活动](条文补录1701.lean#L129) · [第 23 条 · 层级履行核对](条文补录4701.lean#L163) · [第 24 条 · 免费办理](条文补录1201.lean#L169) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 28 条 · 阶段义务](条文补录501.lean#L67) · [第 29 条 · 引导职责核对](条文补录2801.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L209) · [第 31 条 · 法律法规转致](条文补录1001.lean#L299) · [第 32 条 · 罚款区间](数值规则.lean#L140) · [第 33 条 · 罚款区间](条文补录001.lean#L783) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 35 条 · 何时开始施行](条文补录14202.lean#L59) |
| [南平市饮用水水源保护办法](原文/南平市饮用水水源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L296) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L216) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 9 条 · 并列两项任务](条文补录1101.lean#L117) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 列举情形之一](条文补录301.lean#L314) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 13 条 · 社会公开](条文补录1201.lean#L182) · [第 14 条 · 普遍禁止](条文补录701.lean#L92) · [第 15 条 · 层级履行核对](条文补录4701.lean#L178) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [17](南平市饮用水水源保护办法.lean#L11) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 20 条 · 分句条件义务](条文补录601.lean#L287) · [第 21 条 · 并列两项任务](条文补录1101.lean#L130) · [第 22 条 · 分句条件义务](条文补录601.lean#L300) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 26 条 · 阶段义务](条文补录501.lean#L80) · [第 27 条 · 义务](行为规范001.lean#L220) · [第 28 条 · 并列三项任务](条文补录1101.lean#L143) · [第 29 条 · 并列四项任务](条文补录1101.lean#L156) · [第 30 条 · 并列两项任务](条文补录1101.lean#L169) · [第 31 条 · 法律法规转致](条文补录1001.lean#L325) · [第 32 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 33 条 · 罚款区间](数值规则.lean#L153) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 35 条 · 何时开始施行](条文补录14202.lean#L73) |
| [南平市促进科技特派员工作条例](原文/南平市促进科技特派员工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 按项核对列明范围](条文补录9301.lean#L46) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 15 条 · 并列义务](条文补录401.lean#L54) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 18 条 · 层级履行核对](条文补录4701.lean#L28) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 加强工作](条文补录1701.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L23) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L27) · [第 24 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 27 条 · 支持职责核对](条文补录2801.lean#L13) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 38 条 · 何时开始施行](条文补录001.lean#L115) |
| [南平市城市绿地管理办法](原文/南平市城市绿地管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 主体许可行为](条文补录901.lean#L38) · [第 6 条 · 组织活动](条文补录1701.lean#L25) · [第 7 条 · 两项禁止](条文补录601.lean#L118) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 条件禁止](条文补录401.lean#L106) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 12 条 · 日数余量](条文补录001.lean#L181) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 禁止行为](条文补录001.lean#L196) · [第 15 条 · 法律法规转致](条文补录1001.lean#L91) · [第 16 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 17 条 · 罚款区间](条文补录001.lean#L216) · [第 18 条 · 罚款区间](条文补录001.lean#L229) · [第 19 条 · 罚款区间](数值规则.lean#L26) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 21 条 · 何时开始施行](条文补录14202.lean#L31) |
| [南平市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/南平市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e09fd3c448d) | 待核 | [原文第 29 行](原文/南平市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md?plain=1#L29) · [节选 · 闽江流域协同保护的四项措施](条文节选.lean#L8) |
