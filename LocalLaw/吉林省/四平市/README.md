# 四平市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 523 / 523 个可计条号，其中 500 条涉及具体规则，另有 23 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [四平市人民代表大会常务委员会立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131)

索引公布日 2016-07-29，施行日 2016-07-29。

> 第三条　制定地方性法规仅限于本市城乡建设与管理、环境保护、历史文化保护等方面的事项。

[第 3 条 · 本市地方性法规的事项范围 · 查看 Lean 形式化](四平市人民代表大会常务委员会立法条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市地方性法规的事项范围。城乡建设与管理、环境保护、历史文化保护及依法属于等字所及范围的本市事项，满足本条事项范围条件 -/
inductive LegislativeSubject where
  | urbanRuralConstructionAndManagement | environmentalProtection
  | historicalCulturalProtection | comparableMatter | outsideScope

def article3_topicWithinScope (concernsSiping : Bool) (subject : LegislativeSubject) : Bool :=
  concernsSiping && (match subject with
    | .outsideScope => false
    | _ => true)

theorem article3_localHeritageWithinScope :
    article3_topicWithinScope true .historicalCulturalProtection = true ∧
    article3_topicWithinScope false .historicalCulturalProtection = false := by decide

example : article3_topicWithinScope true .environmentalProtection = true := by decide
example : article3_topicWithinScope true .outsideScope = false := by decide
```

</details>

> 第二十一条　常务委员会会议审议法规案，主要审议法规草案是否同宪法、法律、行政法规和本省地方性法规相抵触，是否符合本市具体情况和实际需要，具体规定是否适当可行，体例、结构是否科学以及用语是否准确、规范等。

[第 21 条 · 常务委员会会议审议法规案 · 查看 Lean 形式化](四平市人民代表大会常务委员会立法条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会会议审议法规案。把上位法及省地方性法规冲突、本市情况和需要、规定适当可行、体例结构及用语列为主要审议事项 -/
inductive DraftReviewItem where
  | constitution | nationalLaw | administrativeRegulation | provincialLocalRegulation
  | localCircumstances | actualNeeds | appropriateness | feasibility
  | draftingForm | structure | wordingAccuracy | wordingStandardization
  deriving DecidableEq

def article21_mainReviewItems : List DraftReviewItem :=
  [.constitution, .nationalLaw, .administrativeRegulation, .provincialLocalRegulation,
   .localCircumstances, .actualNeeds, .appropriateness, .feasibility,
   .draftingForm, .structure, .wordingAccuracy, .wordingStandardization]

def article21_coversMainReview (reviewed : List DraftReviewItem) : Bool :=
  article21_mainReviewItems.all (fun item => reviewed.contains item)

theorem article21_provincialConflictReviewRequired (reviewed : List DraftReviewItem)
    (complete : article21_coversMainReview reviewed = true) :
    reviewed.contains .provincialLocalRegulation = true :=
  List.all_eq_true.mp complete _ (by decide)

example : article21_coversMainReview article21_mainReviewItems = true := by decide
example : article21_coversMainReview
    (article21_mainReviewItems.filter (· != .provincialLocalRegulation)) = false := by decide
```

</details>

> 第三十八条　地方性法规应当自公布之日起三十日后施行；但是，公布后不立即施行将有碍地方性法规施行的，可以自公布之日起施行。

[第 38 条 · 地方性法规的公布与施行 · 查看 Lean 形式化](四平市人民代表大会常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规的公布与施行。通常施行日为公布三十日后。若公布后不立即施行将有碍法规施行，也可在公布当日施行。 -/
def effectiveDayAllowed (delayImpairs : Bool) (daysAfterPublication : Nat) : Prop :=
  daysAfterPublication = 30 ∨ (delayImpairs = true ∧ daysAfterPublication = 0)

theorem effectiveDayWhenDelayImpairs (daysAfterPublication : Nat) :
    effectiveDayAllowed true daysAfterPublication ↔
      daysAfterPublication = 0 ∨ daysAfterPublication = 30 := by
  simp [effectiveDayAllowed, or_comm]

example : effectiveDayAllowed true 0 := by
  unfold effectiveDayAllowed
  decide

example : ¬ effectiveDayAllowed false 0 := by
  unfold effectiveDayAllowed
  decide

example : ¬ effectiveDayAllowed true 15 := by
  unfold effectiveDayAllowed
  decide

example : effectiveDayAllowed false 30 := by
  unfold effectiveDayAllowed
  decide
```

</details>

### [四平市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792)

索引公布日 2020-03-26，施行日 2020-05-01。

> 第八条　任何单位和个人可以通过在线政务服务平台或者城市管理行政执法部门设立的举报电话举报违反本条例的行为。

[第 8 条 · 举报渠道 · 查看 Lean 形式化](四平市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报渠道。举报违反本条例的行为可以使用在线政务服务平台或城市管理行政执法部门设立的举报电话 -/
def authorizedReportingChannel (ordinanceViolation onlinePlatform enforcementHotline : Bool) :
    Bool :=
  ordinanceViolation && (onlinePlatform || enforcementHotline)

theorem enforcementHotlineAvailable (onlinePlatform : Bool) :
    authorizedReportingChannel true onlinePlatform true = true := by
  cases onlinePlatform <;> rfl

example : authorizedReportingChannel true false true = true := by decide
example : authorizedReportingChannel true false false = false := by decide
example : authorizedReportingChannel false true true = false := by decide
```

</details>

> 第二十二条　违反本条例第十条、第十二条第一款规定，未办理养犬登记或者登记有效期届满前未办理养犬延续登记的，由城市管理行政执法部门扣留犬只，责令限期补办；逾期未补办的，没收犬只。

[第 22 条 · 养犬登记违例的扣留与没收 · 查看 Lean 形式化](四平市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记违例的扣留与没收。未办初次登记或未在有效期届满前办延续登记的，予以扣留并责令限期补办；逾期未补办的予以没收 -/
def registrationViolation (initialRegistrationOmitted timelyRenewalOmitted : Bool) : Bool :=
  initialRegistrationOmitted || timelyRenewalOmitted

def registrationEnforcement (initialRegistrationOmitted timelyRenewalOmitted correctionOverdue
    correctionCompleted : Bool) : Bool × Bool :=
  let violation := registrationViolation initialRegistrationOmitted timelyRenewalOmitted
  (violation, violation && correctionOverdue && !correctionCompleted)

theorem deadlinePrecludesConfiscation (initialRegistrationOmitted timelyRenewalOmitted
    correctionCompleted : Bool) :
    registrationEnforcement initialRegistrationOmitted timelyRenewalOmitted false
      correctionCompleted =
      (registrationViolation initialRegistrationOmitted timelyRenewalOmitted, false) := by
  simp [registrationEnforcement]

example : registrationEnforcement true false true false = (true, true) := by decide
example : registrationEnforcement false true true true = (true, false) := by decide
example : registrationEnforcement false false true false = (false, false) := by decide
```

</details>

### [四平市农田水网条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a)

索引公布日 2022-12-01，施行日 2022-12-01。

> 第二条　本条例适用于本市行政区域内农田水网修建、管护。
> 本条例所称农田水网，是指农田及周边用于排水、灌溉的小微型水利设施，包括专门修建和有关工程项目中修建的沟渠、桥涵、机井等。但需要依法履行基本建设程序的水利工程措施除外。

[第 2 条 · 适用范围与工程例外 · 查看 Lean 形式化](四平市农田水网条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围与工程例外。本市农田及周边用于排灌的小微型水利设施修建和管护适用本条例，须依法履行基本建设程序的水利工程措施除外 -/
def farmlandNetworkCovered (inCity buildingOrMaintenance nearFarmland drainageOrIrrigation
    smallWaterFacility basicProcedure : Bool) : Bool :=
  inCity && buildingOrMaintenance && nearFarmland && drainageOrIrrigation &&
    smallWaterFacility && !basicProcedure

theorem basicConstructionExcluded (city activity location purpose facility : Bool) :
    farmlandNetworkCovered city activity location purpose facility true = false := by
  simp [farmlandNetworkCovered]

example : farmlandNetworkCovered true true true true true false = true := by decide
example : farmlandNetworkCovered true true true true true true = false := by decide
```

</details>

### [四平市城乡规划监察条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad)

索引公布日 2020-12-08，施行日 2020-12-08。

> 第十六条　违反本条例第八条第一款、第三款规定，未经批准临时建设、未按照批准内容进行临时建设或者超过批准期限不拆除临时建筑的，由市自然资源部门责令限期拆除，可以并处临时建设工程造价一倍以下罚款。

[第 16 条 · 临时建设违法的拆除和罚款上限 · 查看 Lean 形式化](四平市城乡规划监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时建设违法的拆除和罚款上限。违反第八条第一款或第三款且出现所列行为之一的，由市自然资源部门责令限期拆除，可以并处不超过临时建设工程造价的罚款。 -/
def mustOrderTimedDemolition
    (builtWithoutApproval builtOutsideApproval retainedPastDeadline : Prop) : Prop :=
  builtWithoutApproval ∨ builtOutsideApproval ∨ retainedPastDeadline

def article16Response (builtWithoutApproval builtOutsideApproval retainedPastDeadline : Prop)
    (cityDepartmentOrdersTimedDemolition : Prop) (cost : Nat) (fine : Option Nat) : Prop :=
  mustOrderTimedDemolition builtWithoutApproval builtOutsideApproval retainedPastDeadline ∧
    cityDepartmentOrdersTimedDemolition ∧
    match fine with
    | none => True
    | some amount => amount ≤ cost

theorem permitsOptionalFineAtCost
    (unapproved outside retained ordersDemolition : Prop) (cost : Nat)
    (violation : mustOrderTimedDemolition unapproved outside retained)
    (order : ordersDemolition) :
    article16Response unapproved outside retained ordersDemolition cost none ∧
      article16Response unapproved outside retained ordersDemolition cost (some cost) :=
  ⟨⟨violation, order, trivial⟩, ⟨violation, order, Nat.le_refl cost⟩⟩

example : article16Response False False True True 100 none :=
  ⟨Or.inr (Or.inr trivial), trivial, trivial⟩

example : ¬ article16Response True False False True 100 (some 101) := by
  intro response
  exact (by decide : ¬ 101 ≤ 100) response.2.2
```

</details>

### [四平市城市供热条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf)

索引公布日 2022-09-30，施行日 2022-10-01。

> 第十九条　供热期内，居民热用户卧室、起居室温度不得低于二十摄氏度；非居民热用户室内温度按照国家现行规范规定或合同约定执行。

[第 19 条 · 供热期居民卧室和起居室的最低温度 · 查看 Lean 形式化](四平市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热期居民卧室和起居室的最低温度。供热期内，居民热用户卧室或起居室温度至少为二十摄氏度 -/
def violatesResidentialMinimum (heatingSeason residentUser bedroomOrLivingRoom : Bool)
    (temperatureTenths : Int) : Bool :=
  heatingSeason && residentUser && bedroomOrLivingRoom && decide (temperatureTenths < 200)

theorem residentialMinimumNeedsUserAndRoom (heatingSeason residentUser bedroomOrLivingRoom : Bool)
    (temperatureTenths : Int) (h : residentUser = false ∨ bedroomOrLivingRoom = false) :
    violatesResidentialMinimum heatingSeason residentUser bedroomOrLivingRoom temperatureTenths =
      false := by
  rcases h with rfl | rfl <;> simp [violatesResidentialMinimum]

example : violatesResidentialMinimum true true true 199 = true := by decide
example : violatesResidentialMinimum true true true 200 = false := by decide
example : violatesResidentialMinimum false true true 180 = false := by decide
```

</details>

> 第二十六条　住宅供热设施保修期内的保修责任由住宅施工单位负责，保修期外的管护责任按下列规定划分：
> （一）已实行分户控制的，未验收移交的由产权单位负责；验收移交后入户阀门（含入户阀门）内的由热用户负责，入户阀门外的由热经营企业负责；
> （二）未实行分户控制的，热用户建筑热力入口阀门及以外的由热经营企业负责，热用户建筑热力入口阀门内的由热用户负责。
> 非居民热用户供热设施的维修养护责任以用地红线为界。热经营企业和热用户另有约定的，从其约定。

[第 26 条 · 住宅供热设施责任的法定划分 · 查看 Lean 形式化](四平市城市供热条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅供热设施责任的法定划分。保修期内由施工单位保修。保修期外按分户控制、验收移交及阀门位置分配管护责任 -/
inductive ResidentialHeatingParty where
  | contractor | ownerEntity | heatingUser | heatingCompany
  deriving DecidableEq

inductive ValvePosition where
  | inside | atValve | outside

def statutoryResidentialHeatingParty (underWarranty householdControl handedOver : Bool)
    (position : ValvePosition) : ResidentialHeatingParty :=
  if underWarranty then .contractor
  else if householdControl then
    if handedOver then
      match position with
      | .inside | .atValve => .heatingUser
      | .outside => .heatingCompany
    else .ownerEntity
  else
    match position with
    | .inside => .heatingUser
    | .atValve | .outside => .heatingCompany

theorem controlledValveResponsibilityFollowsHandover (handedOver : Bool) :
    statutoryResidentialHeatingParty false true handedOver .atValve =
      (if handedOver then .heatingUser else .ownerEntity) := by
  cases handedOver <;> rfl

example : statutoryResidentialHeatingParty false true true .atValve = .heatingUser := by decide
example : statutoryResidentialHeatingParty false false true .atValve = .heatingCompany := by decide
example : statutoryResidentialHeatingParty true false false .outside = .contractor := by decide
```

</details>

### [四平市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f)

索引公布日 2018-12-06，施行日 2019-01-01。

> 第二十二条　禁止使用未经检疫或者检疫不合格的异地苗木进行城市绿化。

[第 22 条 · 以异地苗木进行城市绿化 · 查看 Lean 形式化](四平市城市绿化条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以异地苗木进行城市绿化。未经检疫或检疫不合格的异地苗木不得用于城市绿化 -/
inductive NurseryQuarantineStatus where
  | notInspected | failed | passed

def article22_useProhibited (fromElsewhere forUrbanGreening : Bool)
    (status : NurseryQuarantineStatus) : Bool :=
  fromElsewhere && forUrbanGreening && (match status with
    | .passed => false
    | _ => true)

theorem article22_offsiteQuarantineFailuresProhibited :
    article22_useProhibited true true .notInspected = true ∧
    article22_useProhibited true true .failed = true := by decide

example : article22_useProhibited true true .passed = false := by decide
example : article22_useProhibited false true .notInspected = false := by decide
example : article22_useProhibited true false .failed = false := by decide
```

</details>

> 第二十三条　 禁止在城市绿化带内堆放含有影响植物生长的融雪剂等化学产品的积雪，避免对植物造成损害。

[第 23 条 · 在城市绿化带内堆放积雪的行政禁止 · 查看 Lean 形式化](四平市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在城市绿化带内堆放积雪的行政禁止。对堆放积雪的行为，模型按堆放地点与积雪是否含有影响植物生长的化学产品判断本条禁止是否适用。 -/
def prohibitsSnowPiling (inUrbanGreenBelt containsCoveredChemical : Bool) : Bool :=
  inUrbanGreenBelt && containsCoveredChemical

theorem affectedSnowProhibitionDependsOnLocation (inUrbanGreenBelt : Bool) :
    prohibitsSnowPiling inUrbanGreenBelt true = inUrbanGreenBelt := by
  simp [prohibitsSnowPiling]

example : prohibitsSnowPiling true true = true := by decide

example : prohibitsSnowPiling false true = false := by decide

example : prohibitsSnowPiling true false = false := by decide
```

</details>

### [四平市小广告发布管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec)

索引公布日 2024-12-13，施行日 2025-01-01。

> 第四条　城市管理行政执法部门应当采取下列措施，开展小广告发布监督管理工作：
> （一）牵头组织本规定的实施，并建立沟通协商机制，定期与公安、住建、电信、街道、物业等单位，召开联席会议，研究和部署小广告发布监督管理工作；
> （二）在居民住宅区、重要商业区等公共区域，设置或者指定公共宣传栏，作为便民信息发布载体；
> （三）定期开展检查、巡查，及时发现、制止、查处违反本规定发布小广告的行为；
> （四）建立健全违法行为投诉举报机制，及时调查处理违反本规定发布小广告的行为，并将结果告知有关投诉举报者。

[第 4 条 · 第四项投诉举报处理 · 查看 Lean 形式化](四平市小广告发布管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项投诉举报处理。城市管理行政执法部门应建立投诉举报机制，及时调查处理违规发布行为并告知投诉举报者结果 -/
def advertisingComplaintDutiesMet (reportingMechanism timelyInvestigationAndHandling
    resultNotified : Bool) : Bool :=
  reportingMechanism && timelyInvestigationAndHandling && resultNotified

theorem notificationRequired (mechanism handled : Bool) :
    advertisingComplaintDutiesMet mechanism handled false = false := by
  simp [advertisingComplaintDutiesMet]

example : advertisingComplaintDutiesMet true true true = true := by decide
example : advertisingComplaintDutiesMet true true false = false := by decide
```

</details>

### [四平市市区住宅小区物业管理监督规定](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932)

国家库镜像公布日 2021-11-30，施行日 2022-01-01。

> 第十三条　建立健全物业管理监督机制：
> （一）实行物业服务备案制度。物业服务人应当自物业服务合同签订之日起十五日内，将物业服务合同报送街道办事处备案；街道办事处发现合同违反法律法规规定的，应当告知物业服务人和业主委员会；
> （二）实行物业服务巡查制度。物业管理机构、街道办事处及居民委员会每半年至少进行一次巡查，发现物业服务不及时、不到位等问题的及时通知物业服务人，并督促其整改；
> （三）实行物业违法投诉举报制度。相关主管部门应当在物业管理区域内显著位置公布联系单位、投诉举报电话，按照规定受理、调查投诉举报，并将处理结果答复投诉人、举报人；
> （四）实行物业服务满意度测评制度。市、区住房和城乡建设主管部门应当定期开展物业服务人满意度调查和测评，将结果向社会公示并纳入物业服务信用档案。

[第 13 条 · 物业服务巡查 · 查看 Lean 形式化](四平市市区住宅小区物业管理监督规定.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以半年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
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

### [四平市市区饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97)

索引公布日 2026-10-13，施行日 2026-10-13。

> 第二条　本条例适用于市区饮用水水源地保护及相关管理活动。
> 前款所称市区饮用水水源地，是指为市区居民提供生活用水的在用、备用和规划中的地表水水源地，包括二龙山水库、山门水库和下三台水库等饮用水水源地。

[第 2 条 · 市区饮用水水源地的定义 · 查看 Lean 形式化](四平市市区饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区饮用水水源地的定义。为市区居民提供生活用水的在用、备用及规划中的地表水水源地属于定义范围 -/
inductive WaterSourceStage where
  | inUse | reserve | planned | other

def isUrbanDrinkingWaterSource (surfaceWater servesUrbanDomesticWaterNeeds : Bool)
    (stage : WaterSourceStage) : Bool :=
  surfaceWater && servesUrbanDomesticWaterNeeds &&
    (match stage with
    | .inUse | .reserve | .planned => true
    | .other => false)

theorem sourceScopeRequiresSurfaceWater (servesUrbanDomesticWaterNeeds : Bool)
    (stage : WaterSourceStage) :
    isUrbanDrinkingWaterSource false servesUrbanDomesticWaterNeeds stage = false := by
  rfl

example : isUrbanDrinkingWaterSource true true .reserve = true := by decide
example : isUrbanDrinkingWaterSource true true .planned = true := by decide
example : isUrbanDrinkingWaterSource true false .inUse = false := by decide
example : isUrbanDrinkingWaterSource true true .other = false := by decide
```

</details>

> 第二十三条　本条例未规定的水源地保护措施、监管责任及法律责任，适用有关法律法规的规定。

[第 23 条 · 水源地保护事项的法律补充适用 · 查看 Lean 形式化](四平市市区饮用水水源地保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源地保护事项的法律补充适用。条例未规定的保护措施、监管责任或法律责任，依有关法律法规 -/
def supplementaryWaterProtectionLawApplies (unaddressedByRegulation protectionMeasure supervisoryDuty legalLiability : Bool) : Bool :=
  unaddressedByRegulation && (protectionMeasure || supervisoryDuty || legalLiability)

theorem supplementaryWaterProtectionLawAppliesBoundary :
    supplementaryWaterProtectionLawApplies true true true true = true ∧ supplementaryWaterProtectionLawApplies false true true true = false := by decide

example : supplementaryWaterProtectionLawApplies true true true true = true := by decide
example : supplementaryWaterProtectionLawApplies false true true true = false := by decide
```

</details>

### [四平市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63)

索引公布日 2023-12-19，施行日 2024-01-01。

> 第十一条　公民应当维护校园秩序，遵守下列规定：
> （一）教师应当关爱学生，不得歧视、侮辱、体罚学生，不得收受学生和家长礼品礼金；
> （二）学生应当遵守学校规章制度，尊重教师，友爱同学，不得校园欺凌、打架、吸烟、酗酒、赌博、吸毒；
> （三）学生及家长不得实施扰乱教学秩序和危害教师人身安全的行为。

[第 11 条 · 第一项教师禁止行为 · 查看 Lean 形式化](四平市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项教师禁止行为。教师不得歧视、侮辱、体罚学生，也不得收受学生和家长的礼品礼金。 -/
def observesTeacherProhibitions (discriminates insults corporalPunishment acceptsGifts :
    Bool) : Bool :=
  !discriminates && !insults && !corporalPunishment && !acceptsGifts

theorem giftsRemainProhibited (acceptsGifts : Bool) :
    observesTeacherProhibitions false false false acceptsGifts = !acceptsGifts := by
  rfl

example : observesTeacherProhibitions false false false false = true := by decide
example : observesTeacherProhibitions false false false true = false := by decide
```

</details>

> 第十二条　公民应当维护家庭和睦，遵守下列规定：
> （一）夫妻互相忠实，互相尊重，互相关爱；
> （二）尊敬长辈，经常关心、看望、照料老人；
> （三）关爱未成年人身心健康，培养良好行为习惯；
> （四）不得实施家庭暴力、虐待或遗弃家庭成员。

[第 12 条 · 第一项夫妻相互义务 · 查看 Lean 形式化](四平市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项夫妻相互义务。夫妻应当互相忠实、尊重和关爱。 -/
def observesSpousalDuties (mutualFidelity mutualRespect mutualCare : Bool) : Bool :=
  mutualFidelity && mutualRespect && mutualCare

theorem mutualCareCompletesSpousalDuties (mutualCare : Bool) :
    observesSpousalDuties true true mutualCare = mutualCare := by
  rfl

example : observesSpousalDuties true true true = true := by decide
example : observesSpousalDuties true true false = false := by decide
```

</details>

### [四平市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d)

索引公布日 2020-06-23，施行日 2020-08-01。

> 第七条　建设单位应当按照国家有关规定及相关工程建设标准建设公共停车场和专用停车场；配套建设的停车场，应当与主体工程同步设计，同步施工，同时验收，同时交付使用。
> 自然资源部门应当在作出建设项目规划审批前，征求公安机关交通管理部门对公共停车场和专用停车场设计方案的意见，并会同住建、公安机关交通管理部门对公共停车场进行交通影响评价。

[第 7 条 · 第一款配套停车场 · 查看 Lean 形式化](四平市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款配套停车场。配套停车场与主体工程在设计、施工、验收和交付四个阶段同步。 -/
def parkingSynchronized (design construction acceptance handover : Bool) : Bool :=
  design && construction && acceptance && handover

theorem handoverCompletesSynchronization (handover : Bool) :
    parkingSynchronized true true true handover = handover := by
  rfl

example : parkingSynchronized true true true true = true := by decide
example : parkingSynchronized true true true false = false := by decide
```

</details>

> 第二十六条　违反本条例第十七条第一款规定，在城市道路停车泊位内未按照规定停车的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》有关规定处罚。
> 违反第二款规定，在城市道路停车泊位以外的人行道上停车的，由公安机关交通管理部门处二百元罚款。

[第 26 条 · 第二款人行道停车 · 查看 Lean 形式化](四平市机动车停车条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款人行道停车。城市道路停车泊位以外的人行道违法停车适用二百元罚款。 -/
def sidewalkParkingFine (parked onSidewalk inCityRoadBay : Bool) : Option Nat :=
  if parked && onSidewalk && !inCityRoadBay then some 200 else none

theorem outsideBaySidewalkFine (inCityRoadBay : Bool) :
    sidewalkParkingFine true true inCityRoadBay =
      (if inCityRoadBay then none else some 200) := by
  cases inCityRoadBay <;> rfl

example : sidewalkParkingFine true true false = some 200 := by decide
example : sidewalkParkingFine true true true = none := by decide
```

</details>

> 第二十九条　违反本条例第二十条规定，在城市道路或者其他公共场所停放废弃机动车的，由公安机关交通管理部门或者城市管理行政执法部门将废弃机动车拖移至不妨碍交通的地点或者本部门指定的地点。

[第 29 条 · 拖移地点及适用场所 · 查看 Lean 形式化](四平市机动车停车条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拖移地点及适用场所。在城市道路或其他公共场所停放废弃机动车而违反第二十条时，拖移目的地须不妨碍交通或由本部门指定。 -/
def validAbandonedVehicleTow (violatesArticle20 onCityRoad inOtherPublicPlace
    clearsTraffic departmentDesignated : Bool) : Bool :=
  violatesArticle20 && (onCityRoad || inOtherPublicPlace) &&
    (clearsTraffic || departmentDesignated)

theorem eitherTowDestinationSuffices
    (onCityRoad inOtherPublicPlace clearsTraffic departmentDesignated : Bool)
    (place : (onCityRoad || inOtherPublicPlace) = true) :
    validAbandonedVehicleTow true onCityRoad inOtherPublicPlace clearsTraffic
      departmentDesignated = (clearsTraffic || departmentDesignated) := by
  unfold validAbandonedVehicleTow
  rw [place]
  rfl

example : validAbandonedVehicleTow true false true false true = true := by decide
example : validAbandonedVehicleTow true true false false false = false := by decide
```

</details>

### [四平市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595)

索引公布日 2026-10-13，施行日 2026-10-13。

> 第五条　市、县（市）区人民政府应当建立健全部门联动的河道管理机制，依法划定本行政区域内的河道管理范围，督促各级河（湖）长履行河道保护职责，依法清退河道管理范围内的耕地和林地（护坡护岸林除外）等。

[第 5 条 · 河道管理范围内耕地和林地的依法清退 · 查看 Lean 形式化](四平市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内耕地和林地的依法清退。市、县（市）区人民政府依法清退河道管理范围内的耕地及林地，护坡护岸林除外 -/
inductive RiverbankLand where
  | farmland | ordinaryWoodland | bankProtectionWoodland | other

def listedLandClearance (withinRiverManagementArea : Bool) (land : RiverbankLand) : Bool :=
  withinRiverManagementArea &&
    (match land with
    | .farmland | .ordinaryWoodland => true
    | .bankProtectionWoodland | .other => false)

theorem woodlandClearanceRespectsLocationAndException (withinRiverManagementArea protective : Bool) :
    listedLandClearance withinRiverManagementArea
      (if protective then .bankProtectionWoodland else .ordinaryWoodland) =
      (withinRiverManagementArea && !protective) := by
  cases protective <;> cases withinRiverManagementArea <;> rfl

example : listedLandClearance true .ordinaryWoodland = true := by decide
example : listedLandClearance true .bankProtectionWoodland = false := by decide
example : listedLandClearance false .farmland = false := by decide
```

</details>

### [四平市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159)

索引公布日 2023-04-12，施行日 2023-04-15。

> 第九条　在发生传染病疫情等突发公共卫生事件期间，公民应当遵守政府以及有关部门依法采取的预防控制措施，不得损害他人健康和社会公共利益。

[第 9 条 · 突发公共卫生事件期间遵从措施 · 查看 Lean 形式化](四平市爱国卫生条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发公共卫生事件期间遵从措施。事件期间公民须遵从政府及部门依法采取的措施并不得损害他人健康和社会公共利益 -/
def publicHealthEmergencyCompliance (citizen publicHealthEmergencyOngoing lawfulGovernmentMeasure : Bool) : Bool :=
  citizen && publicHealthEmergencyOngoing && lawfulGovernmentMeasure

theorem publicHealthEmergencyComplianceBoundary :
    publicHealthEmergencyCompliance true true true = true ∧ publicHealthEmergencyCompliance true true false = false := by decide

example : publicHealthEmergencyCompliance true true true = true := by decide
example : publicHealthEmergencyCompliance true true false = false := by decide
```

</details>

> 第二十一条　爱国卫生运动实行责任人制度。责任人按照下列规定确定：
> （一）市、县（市）区主次干道由市容和环境卫生主管部门负责；
> （二）机关、团体、部队、企事业单位以及个体经营者对其管理区域负责；
> （三）居民住宅区由物业服务企业负责；没有物业管理的，由所在地街道办事处或乡（镇）人民政府负责；
> （四）公园、广场、绿地、道路、桥梁、人行天桥、人行地下通道由管理单位或者市容和环境卫生主管部门负责；
> （五）车站、公交站点、停车场、旅游景点、文化娱乐场所、工业区、仓储区等场所，由管理单位或者经营单位负责；
> （六）集贸市场由市场主办者或者经营者负责；
> （七）举行大型户外活动的，由组织者负责；
> （八）施工工地由施工单位负责，待建地块由土地使用权人负责，拆迁工地由拆迁实施主体负责。
> 按照前款规定无法确定责任人的，由属地人民政府确定。

[第 21 条 · 第一款第三项居民住宅区 · 查看 Lean 形式化](四平市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三项居民住宅区。有物业管理时由物业服务企业负责，否则由属地街道办事处或乡镇政府负责。 -/
inductive HousingResponsible where
  | propertyCompany | subdistrictOffice | townshipGovernment | other
  deriving DecidableEq

def eligibleHousingResponsible (managed : Bool) : HousingResponsible → Bool
  | .propertyCompany => managed
  | .subdistrictOffice | .townshipGovernment => !managed
  | .other => false

theorem housingResponsibilityFollowsManagement (managed : Bool) :
    eligibleHousingResponsible managed .propertyCompany = managed ∧
    eligibleHousingResponsible managed .subdistrictOffice = !managed ∧
    eligibleHousingResponsible managed .townshipGovernment = !managed := by
  exact ⟨rfl, rfl, rfl⟩

example : eligibleHousingResponsible false .townshipGovernment = true := by decide
example : eligibleHousingResponsible true .subdistrictOffice = false := by decide
```

</details>

> 第三十三条　爱国卫生监督考核主要采取专业监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式。

[第 33 条 · 主要监督考核方式 · 查看 Lean 形式化](四平市爱国卫生条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要监督考核方式。主要方式包括专业与社会监督、定期检查与随机抽查、明查与暗访三组组合。 -/
def allMainAssessmentMethods (professional social regular random announced unannounced :
    Bool) : Bool :=
  (professional && social) && (regular && random) && (announced && unannounced)

theorem finalInspectionPairCompletesMethods (announced unannounced : Bool) :
    allMainAssessmentMethods true true true true announced unannounced =
      (announced && unannounced) := by
  rfl

example : allMainAssessmentMethods true true true true true true = true := by decide
example : allMainAssessmentMethods true true true true true false = false := by decide
```

</details>

> 第三十四条　有关单位和组织不履行爱国卫生职责和义务或者未达到环境卫生要求的，由爱卫会视情节予以通报批评，并责令限期改正。

[第 34 条 · 限期改正的触发条件 · 查看 Lean 形式化](四平市爱国卫生条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正的触发条件。有关单位和组织未履责或未达到环境卫生要求时，由爱卫会责令限期改正。 -/
def correctionOrderTriggered (relevantEntity fulfilledDuties metStandard : Bool) : Bool :=
  relevantEntity && (!fulfilledDuties || !metStandard)

theorem unmetStandardStillTriggersCorrection (metStandard : Bool) :
    correctionOrderTriggered true true metStandard = !metStandard := by
  rfl

example : correctionOrderTriggered true true false = true := by decide
example : correctionOrderTriggered true true true = false := by decide
```

</details>

### [四平市物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1)

索引公布日 2021-11-30，施行日 2022-01-01。

> 第十七条　市、县（市）区人民政府应当利用红色文化遗产建设教育培训和研学旅行基地，开展爱国主义和革命传统教育，弘扬"听党指挥、敢于胜利、植根人民、一往无前"的四战四平精神，传承红色基因、赓续红色血脉、弘扬红色文化，让革命薪火代代相传，打造全国红色地标城市。

[第 17 条 · 市及县（市）区政府利用红色文化遗产建设基地和开展教育 · 查看 Lean 形式化](四平市物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及县（市）区政府利用红色文化遗产建设基地和开展教育。模型记录基地是否具有教育培训和研学旅行两项用途，以及是否开展爱国主义教育和革命传统教育。 -/
def baseAndEducationCompleted
    (trainingBase studyTravelBase patriotismEducation traditionalEducation : Bool) :
    Bool :=
  trainingBase && studyTravelBase && patriotismEducation && traditionalEducation

theorem traditionalEducationStillRequired (trainingBase studyTravelBase patriotismEducation : Bool) :
    baseAndEducationCompleted trainingBase studyTravelBase patriotismEducation false = false := by
  simp [baseAndEducationCompleted]

example : baseAndEducationCompleted true true true true = true := by decide

example : baseAndEducationCompleted true true true false = false := by decide

example : baseAndEducationCompleted true false true true = false := by decide
```

</details>

> 第十八条　采取组织修缮、合作利用、资产置换等方式，建设军地协作、共保共用的管理机制，推动军队营区红色文化遗产的开发和利用。

[第 18 条 · 军队营区红色文化遗产管理机制 · 查看 Lean 形式化](四平市物质文化遗产保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军队营区红色文化遗产管理机制。组织修缮、合作利用、资产置换是列举方式。机制须体现军地协作、共保共用，并推动有关遗产开发利用 -/
inductive HeritageMethod where
  | organizedRepair | cooperativeUse | assetExchange | otherQualifyingMethod
  deriving DecidableEq

def article18_mechanismMeetsRequirements (methods : List HeritageMethod)
    (militaryLocalCooperation jointProtection jointUse promotesDevelopment promotesUtilization : Bool) :
    Bool :=
  !methods.isEmpty && militaryLocalCooperation && jointProtection && jointUse &&
    promotesDevelopment && promotesUtilization

theorem article18_jointUseNeeded (methods : List HeritageMethod)
    (cooperation protection development utilization : Bool) :
    article18_mechanismMeetsRequirements methods cooperation protection false development utilization =
      false := by simp [article18_mechanismMeetsRequirements]

example : article18_mechanismMeetsRequirements [.organizedRepair] true true true true true =
    true := by decide
example : article18_mechanismMeetsRequirements [] true true true true true = false := by decide
```

</details>

### [四平市矛盾纠纷化解条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第十四条　承担矛盾纠纷化解职能的单位、组织收到当事人化解矛盾纠纷申请的，应当按照下列规定化解矛盾纠纷：
> （一）申请解决事项属于其职责范围的，进行实质化解；
> （二）申请解决事项不属于其职责范围的，移送相关单位或者告知当事人向有权处理的单位提出申请；
> （三）申请解决事项跨区域、跨部门、跨行业或者重大疑难复杂的，提请共同上级主管单位或者统筹协调社会治安综合治理的部门解决。

[第 14 条 · 三项申请处理路径 · 查看 Lean 形式化](四平市矛盾纠纷化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三项申请处理路径。跨区域、跨部门、跨行业或者重大疑难复杂的申请提请协调解决，一般申请按职责范围实质化解或移送、告知 -/
inductive DisputeApplicationRoute where
  | resolveOnMerits | transferOrInform | seekCoordination
  deriving DecidableEq

def disputeApplicationRoute (withinDuties crossRegion crossDepartment crossIndustry
    majorDifficultComplex : Bool) : DisputeApplicationRoute :=
  if crossRegion || crossDepartment || crossIndustry || majorDifficultComplex then
    .seekCoordination
  else if withinDuties then
    .resolveOnMerits
  else
    .transferOrInform

theorem crossDepartmentApplicationReferred (within region industry complex : Bool) :
    disputeApplicationRoute within region true industry complex = .seekCoordination := by
  simp [disputeApplicationRoute]

example : disputeApplicationRoute true false true false false = .seekCoordination := by decide
example : disputeApplicationRoute true false false false false = .resolveOnMerits := by decide
example : disputeApplicationRoute false false false false false = .transferOrInform := by decide
```

</details>

### [四平市网络信息发布规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810)

索引公布日 2024-12-13，施行日 2025-01-01。

> 第七条　网络信息发布平台发现其传输的信息属于本规定第五条规定违法网络信息的，应当依法立即停止传输，采取消除等处置措施，防止信息扩散，保存有关记录，向网信、公安等部门报告，并应当对网络信息发布者依法依约采取警示整改、限制功能、暂停更新、关闭账号等措施。
> 网络信息发布平台发现其传输的信息属于本规定第六条规定不良网络信息的，应当依法依约立即采取处置措施，保存有关记录，向网信部门报告。

[第 7 条 · 第二款平台发现不良网络信息后的程序 · 查看 Lean 形式化](四平市网络信息发布规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款平台发现不良网络信息后的程序。平台发现其传输的信息属于第六条规定的不良网络信息后，应立即依法依约处置、保留有关记录，并向网信部门报告。 -/
def adverseInformationProcedureMet (found immediatelyHandled retainedRecords reported :
    Bool) : Bool :=
  !found || (immediatelyHandled && retainedRecords && reported)

theorem reportCompletesHandlingProcess (reported : Bool) :
    adverseInformationProcedureMet true true true reported = reported := by
  rfl

example : adverseInformationProcedureMet true true true true = true := by decide
example : adverseInformationProcedureMet true true true false = false := by decide
```

</details>

> 第十三条　违反本规定第八条第一款规定，网络信息发布平台未按照相关部门的要求采取措施处置违法网络信息的，由网信、公安等部门依照有关法律法规规定予以处罚。

[第 13 条 · 行政处罚分支 · 查看 Lean 形式化](四平市网络信息发布规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚分支。网络信息发布平台违反第八条第一款，未按照相关部门要求处置违法网络信息的，进入本条行政处罚分支。 -/
def noncompliancePenaltyApplies (platform orderedUnderArticle8 complied : Bool) : Bool :=
  platform && orderedUnderArticle8 && !complied

theorem compliantHandlingExcludesPenalty (platform orderedUnderArticle8 : Bool) :
    noncompliancePenaltyApplies platform orderedUnderArticle8 true = false := by
  cases platform <;> cases orderedUnderArticle8 <;> rfl

example : noncompliancePenaltyApplies true true false = true := by decide
example : noncompliancePenaltyApplies true false false = false := by decide
```

</details>

### [四平市辽河流域协同保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c)

索引公布日 2023-12-14，施行日 2024-01-01。

> 第十八条　本条例未规定的辽河流域保护制度、保护措施、保护责任、禁止情形和法律责任等，适用有关法律法规的规定。

[第 18 条 · 辽河流域保护事项的补充适用 · 查看 Lean 形式化](四平市辽河流域协同保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辽河流域保护事项的补充适用。对属于辽河流域保护且本条例未规定的事项，适用有关法律法规。 -/
def usesSupplementaryLaw (isBasinProtection hasLocalProvision : Bool) : Bool :=
  isBasinProtection && !hasLocalProvision

theorem localProvisionPrecludesFallback (isBasinProtection : Bool) :
    usesSupplementaryLaw isBasinProtection true = false := by
  cases isBasinProtection <;> decide

example : usesSupplementaryLaw true false = true := by decide
example : usesSupplementaryLaw false false = false := by decide
```

</details>

### [四平市黑土地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第十六条　本条例未规定的黑土地保护制度、保护措施、监管职责、法律责任以及违反本条例应当给予行政处罚的，依照《中华人民共和国黑土地保护法》《吉林省黑土地保护条例》等法律法规的规定执行。

[第 16 条 · 黑土地保护事项适用相关法律法规的衔接规则 · 查看 Lean 形式化](四平市黑土地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黑土地保护事项适用相关法律法规的衔接规则。保护制度、保护措施、监管职责和法律责任在本条例未规定时适用相关法律法规。违反本条例并应当给予行政处罚时，也适用相关法律法规。 -/
def appliesRelatedLaw
    (listedMatter locallySpecified violatesOrdinance meritsAdministrativePenalty : Bool) :
    Bool :=
  (listedMatter && !locallySpecified) || (violatesOrdinance && meritsAdministrativePenalty)

theorem unregulatedListedMatterUsesRelatedLaw
    (violatesOrdinance meritsAdministrativePenalty : Bool) :
    appliesRelatedLaw true false violatesOrdinance meritsAdministrativePenalty = true := by
  simp [appliesRelatedLaw]

example : appliesRelatedLaw true false false false = true := by decide

example : appliesRelatedLaw true true false false = false := by decide

example : appliesRelatedLaw false true true true = true := by decide

example : appliesRelatedLaw false true true false = false := by decide
```

</details>

### [四平玉米主食化产业促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e)

索引公布日 2025-09-29，施行日 2025-10-01。

> 第五条　种子生产企业可以根据市场需求，与科研机构、高等院校开展育种联合攻关，繁育专用玉米种子。
> 鼓励、倡导四平玉米种植者选用专用玉米种子，采用绿色生产技术和全程质量控制技术，提高四平玉米品质。

[第 5 条 · 第一款合作主体 · 查看 Lean 形式化](四平玉米主食化产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款合作主体。种子生产企业可根据市场需求与科研机构、高等院校开展联合攻关 -/
def listedJointResearchPartner (researchInstitution higherEducationInstitution : Bool) : Bool :=
  researchInstitution || higherEducationInstitution

theorem collegeQualifiesAsPartner (researchInstitution : Bool) :
    listedJointResearchPartner researchInstitution true = true := by
  simp [listedJointResearchPartner]

example : listedJointResearchPartner false true = true := by decide
example : listedJointResearchPartner false false = false := by decide
```

</details>

> 第十三条　建立健全四平玉米食品安全追溯体系，保障四平玉米及其食品符合国家规定的农产品质量安全标准和食品安全标准：
> （一）种植企业、农民专业合作社、农业社会化服务组织应当依据《中华人民共和国农产品质量安全法》有关规定建立玉米种植记录；
> （二）食品生产企业应当依据《中华人民共和国食品安全法》有关规定建立食品原料、食品添加剂、食品相关产品进货查验记录制度和食品出厂检验记录制度；
> （三）食品经营企业应当依据《中华人民共和国食品安全法》有关规定建立食品进货查验记录制度。

[第 13 条 · 三个分项的记录制度 · 查看 Lean 形式化](四平玉米主食化产业促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三个分项的记录制度。种植企业等指定主体须建种植记录，食品生产企业须建进货查验和出厂检验记录制度，食品经营企业须建食品进货查验记录制度 -/
inductive CornTraceabilityRole where
  | cultivation | foodProducer | foodOperator

def traceabilityRecordsMet (role : CornTraceabilityRole) (cultivationRecord
    incomingInspection outgoingInspection : Bool) : Bool :=
  match role with
  | .cultivation => cultivationRecord
  | .foodProducer => incomingInspection && outgoingInspection
  | .foodOperator => incomingInspection

theorem producerRequiresOutgoingInspection (cultivation incoming : Bool) :
    traceabilityRecordsMet .foodProducer cultivation incoming false = false := by
  simp [traceabilityRecordsMet]

example : traceabilityRecordsMet .foodProducer false true true = true := by decide
example : traceabilityRecordsMet .foodProducer true true false = false := by decide
example : traceabilityRecordsMet .cultivation true false false = true := by decide
example : traceabilityRecordsMet .foodOperator false false true = false := by decide
```

</details>

> 第二十一条　本条例自2025年10月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [四平市人民代表大会常务委员会立法条例](原文/四平市人民代表大会常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](四平市人民代表大会常务委员会立法条例.lean#L50) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 分项义务](条文补录301.lean#L14) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 14 条 · 条件许可行为](条文补录901.lean#L25) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 条件授权分支核对](条文补录3701.lean#L12) · [21](四平市人民代表大会常务委员会立法条例.lean#L71) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 数量下限](条文补录101.lean#L45) · [第 24 条 · 报告报送要求](条文补录2401.lean#L11) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 过半数](条文补录101.lean#L57) · [第 28 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 29 条 · 期限余量](数值规则.lean#L24) · [第 30 条 · 日数余量](条文补录001.lean#L61) · [第 31 条 · 日数余量](条文补录001.lean#L75) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 33 条 · 列举情形之一](条文补录301.lean#L32) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 37 条 · 日数余量](条文补录001.lean#L88) · [38](四平市人民代表大会常务委员会立法条例.lean#L11) · [第 39 条 · 条件义务](条文补录401.lean#L41) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 41 条 · 条件义务](条文补录401.lean#L54) · [第 42 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 43 条 · 何时开始施行](条文补录14202.lean#L14) |
| [四平市养犬管理条例](原文/四平市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L38) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [8](四平市养犬管理条例.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L103) · [第 10 条 · 期限余量](数值规则.lean#L37) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L42) · [第 14 条 · 日数余量](条文补录001.lean#L131) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 18 条 · 立即办理](条文补录1201.lean#L13) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L53) · [第 21 条 · 遵守执行核对](条文补录3801.lean#L12) · [22](四平市养犬管理条例.lean#L28) · [第 23 条 · 同版引款前件](条文补录10201.lean#L12) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 25 条 · 罚款区间](条文补录001.lean#L146) · [第 26 条 · 罚款区间](条文补录001.lean#L159) · [第 27 条 · 罚款区间](条文补录001.lean#L172) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 29 条 · 制定文件](条文补录1601.lean#L25) · [第 30 条 · 何时开始施行](条文补录001.lean#L185) |
| [四平市农田水网条例](原文/四平市农田水网条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](四平市农田水网条例.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 4 条 · 分项义务](条文补录301.lean#L76) · [第 5 条 · 条件义务](条文补录401.lean#L67) · [第 6 条 · 分项义务](条文补录301.lean#L96) · [第 7 条 · 分项义务](条文补录301.lean#L115) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 9 条 · 处分对象及认定核对](条文补录14201.lean#L11) · [第 10 条 · 何时开始施行](条文补录001.lean#L198) |
| [四平市城乡规划监察条例](原文/四平市城乡规划监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L49) · [第 6 条 · 分项义务](条文补录301.lean#L133) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 8 条 · 数量上限](条文补录101.lean#L73) · [第 9 条 · 期限余量](数值规则.lean#L50) · [第 10 条 · 条件禁止](条文补录401.lean#L80) · [第 11 条 · 禁止](行为规范001.lean#L53) · [第 12 条 · 工作日数余量](条文补录001.lean#L211) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 日数余量](条文补录001.lean#L226) · [第 15 条 · 责令停止事项核对](条文补录8901.lean#L11) · [16](四平市城乡规划监察条例.lean#L11) · [第 17 条 · 罚款区间](条文补录001.lean#L243) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 何时开始施行](条文补录14202.lean#L31) |
| [四平市城市供热条例](原文/四平市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 会同职责核对](条文补录2801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L60) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 11 条 · 条件禁止](条文补录401.lean#L106) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 13 条 · 条件义务](条文补录401.lean#L119) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 分句条件义务](条文补录601.lean#L27) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [19](四平市城市供热条例.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L86) · [第 21 条 · 任一情形](条文补录001.lean#L256) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 禁止行为](条文补录001.lean#L272) · [第 24 条 · 禁止行为](条文补录001.lean#L292) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L40) · [26](四平市城市供热条例.lean#L30) · [第 27 条 · 义务](行为规范001.lean#L64) · [第 28 条 · 任一情形](条文补录001.lean#L311) · [第 29 条 · 罚款区间](条文补录001.lean#L332) · [第 30 条 · 倍数罚款](条文补录101.lean#L102) · [第 31 条 · 罚款区间](数值规则.lean#L63) · [第 32 条 · 转引依据与办理记录](条文补录14204.lean#L10) · [第 33 条 · 何时开始施行](条文补录001.lean#L346) |
| [四平市城市绿化条例](原文/四平市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 制定编制主体](条文补录2201.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L82) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 办理程度核对](条文补录2501.lean#L26) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 10 条 · 数量下限](条文补录101.lean#L116) · [第 11 条 · 决定审批主体](条文补录2201.lean#L25) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 15 条 · 工作日数余量](条文补录001.lean#L387) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L86) · [第 18 条 · 日数余量](条文补录001.lean#L400) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 20 条 · 禁止](行为规范001.lean#L90) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L12) · [22](四平市城市绿化条例.lean#L39) · [23](四平市城市绿化条例.lean#L11) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 25 条 · 罚款区间](条文补录001.lean#L419) · [第 26 条 · 倍数罚款](条文补录101.lean#L137) · [第 27 条 · 倍数罚款](条文补录101.lean#L151) · [第 28 条 · 罚款区间](条文补录001.lean#L432) · [第 29 条 · 罚款区间](条文补录001.lean#L446) · [第 30 条 · 罚款区间](数值规则.lean#L90) · [第 31 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 33 条 · 何时开始施行](条文补录14202.lean#L48) |
| [四平市小广告发布管理规定](原文/四平市小广告发布管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec) | 10 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](四平市小广告发布管理规定.lean#L11) · [第 5 条 · 分句条件义务](条文补录601.lean#L53) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 7 条 · 罚款区间](数值规则.lean#L103) · [第 8 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L184) · [第 10 条 · 何时开始施行](条文补录001.lean#L459) |
| [四平市市区住宅小区物业管理监督规定](原文/四平市市区住宅小区物业管理监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932) | 17 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 阶段义务](条文补录501.lean#L28) · [第 6 条 · 会同办理事项与权限核对](条文补录9801.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L97) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L105) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [13](四平市市区住宅小区物业管理监督规定.lean#L12) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 16 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 17 条 · 何时开始施行](条文补录001.lean#L472) |
| [四平市市区饮用水水源地保护条例](原文/四平市市区饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](四平市市区饮用水水源地保护条例.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L119) · [第 4 条 · 主体权利行使](条文补录901.lean#L38) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 6 条 · 清单义务适用](条文补录2001.lean#L13) · [第 7 条 · 清单义务适用](条文补录2001.lean#L27) · [第 8 条 · 分项义务](条文补录301.lean#L174) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 11 条 · 明示途径核对](条文补录2701.lean#L25) · [第 12 条 · 分项义务](条文补录301.lean#L191) · [第 13 条 · 分项义务](条文补录301.lean#L211) · [第 14 条 · 分项义务](条文补录301.lean#L231) · [第 15 条 · 协助职责核对](条文补录2801.lean#L39) · [第 16 条 · 分项义务](条文补录301.lean#L251) · [第 17 条 · 分项义务](条文补录301.lean#L275) · [第 18 条 · 罚款区间](条文补录001.lean#L541) · [第 19 条 · 罚款区间](数值规则.lean#L129) · [第 20 条 · 罚款区间](条文补录001.lean#L554) · [第 21 条 · 同版引条前件](条文补录10201.lean#L30) · [第 22 条 · 罚款上限](条文补录101.lean#L165) · [23](四平市市区饮用水水源地保护条例.lean#L47) · [第 24 条 · 何时开始施行](条文补录14202.lean#L62) |
| [四平市文明行为促进条例](原文/四平市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63) | 20 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L295) · [第 3 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 5 条 · 禁止行为](条文补录001.lean#L568) · [第 6 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 7 条 · 禁止行为](条文补录001.lean#L587) · [第 8 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 9 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [11](四平市文明行为促进条例.lean#L11) · [12](四平市文明行为促进条例.lean#L30) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L47) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 16 条 · 加强工作](条文补录1701.lean#L12) · [第 17 条 · 并列四项任务](条文补录1101.lean#L26) · [第 18 条 · 主体权利行使](条文补录901.lean#L51) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 20 条 · 何时开始施行](条文补录001.lean#L608) |
| [四平市机动车停车条例](原文/四平市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [7](四平市机动车停车条例.lean#L11) · [第 8 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L312) · [第 10 条 · 比例下限](条文补录101.lean#L176) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 18 条 · 禁止行为](条文补录001.lean#L621) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 20 条 · 任一情形](条文补录001.lean#L637) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 23 条 · 罚款区间](条文补录001.lean#L654) · [第 24 条 · 罚款区间](数值规则.lean#L142) · [第 25 条 · 罚款区间](条文补录001.lean#L667) · [26](四平市机动车停车条例.lean#L27) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [29](四平市机动车停车条例.lean#L44) · [第 30 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 31 条 · 何时开始施行](条文补录14202.lean#L76) |
| [四平市河道管理条例](原文/四平市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L336) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [5](四平市河道管理条例.lean#L11) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L133) · [第 8 条 · 义务](行为规范001.lean#L137) · [第 9 条 · 义务](行为规范001.lean#L141) · [第 10 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 条件义务](条文补录401.lean#L262) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 14 条 · 条件许可行为](条文补录901.lean#L64) · [第 15 条 · 条件义务](条文补录401.lean#L275) · [第 16 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 17 条 · 罚款区间](数值规则.lean#L155) · [第 18 条 · 何时开始施行](条文补录14202.lean#L90) |
| [四平市爱国卫生条例](原文/四平市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录15001.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 主体许可行为](条文补录901.lean#L77) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [9](四平市爱国卫生条例.lean#L85) · [第 10 条 · 组织职责核对](条文补录2801.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L171) · [第 12 条 · 义务](行为规范001.lean#L175) · [第 13 条 · 义务](行为规范001.lean#L179) · [第 14 条 · 义务](行为规范001.lean#L183) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 禁令和权利分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L118) · [第 19 条 · 分项义务](条文补录301.lean#L373) · [第 20 条 · 分项义务](条文补录301.lean#L396) · [21](四平市爱国卫生条例.lean#L11) · [第 22 条 · 禁止行为](条文补录001.lean#L695) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 24 条 · 义务](行为规范001.lean#L187) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L191) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 29 条 · 义务](行为规范001.lean#L195) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L116) · [33](四平市爱国卫生条例.lean#L43) · [34](四平市爱国卫生条例.lean#L60) · [第 35 条 · 并列义务](条文补录401.lean#L288) · [第 36 条 · 罚款区间](条文补录001.lean#L714) · [第 37 条 · 罚款区间](条文补录001.lean#L732) · [第 38 条 · 罚款区间](数值规则.lean#L172) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 40 条 · 何时开始施行](条文补录001.lean#L745) |
| [四平市物质文化遗产保护条例](原文/四平市物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L418) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 4 条 · 并列三项任务](条文补录1101.lean#L52) · [第 5 条 · 层级履行核对](条文补录4701.lean#L43) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 10 条 · 分项义务](条文补录301.lean#L435) · [第 11 条 · 列明单位的具体履职事项](条文补录23601.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L202) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 14 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [17](四平市物质文化遗产保护条例.lean#L11) · [18](四平市物质文化遗产保护条例.lean#L41) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 20 条 · 同版引条前件](条文补录10201.lean#L48) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 何时开始施行](条文补录001.lean#L758) |
| [四平市矛盾纠纷化解条例](原文/四平市矛盾纠纷化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d) | 18 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 6 条 · 并列行为核对](条文补录2301.lean#L12) · [第 7 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 8 条 · 主体许可行为](条文补录901.lean#L90) · [第 9 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 10 条 · 义务](行为规范001.lean#L209) · [第 11 条 · 义务](行为规范001.lean#L213) · [第 12 条 · 分句条件义务](条文补录601.lean#L144) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L76) · [14](四平市矛盾纠纷化解条例.lean#L11) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 18 条 · 何时开始施行](条文补录001.lean#L771) |
| [四平市网络信息发布规定](原文/四平市网络信息发布规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810) | 15 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L457) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 5 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [7](四平市网络信息发布规定.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L301) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 履行双限定核对](条文补录6201.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L220) · [第 12 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [13](四平市网络信息发布规定.lean#L28) · [第 14 条 · 条件义务](条文补录401.lean#L314) · [第 15 条 · 何时开始施行](条文补录001.lean#L784) |
| [四平市辽河流域协同保护条例](原文/四平市辽河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c) | 19 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 8 条 · 配合职责核对](条文补录2801.lean#L65) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 义务](行为规范001.lean#L227) · [第 12 条 · 办理程度核对](条文补录2501.lean#L91) · [第 13 条 · 罚款区间](数值规则.lean#L185) · [第 14 条 · 罚款区间](条文补录001.lean#L797) · [第 15 条 · 罚款区间](条文补录001.lean#L813) · [第 16 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [18](四平市辽河流域协同保护条例.lean#L11) · [第 19 条 · 何时开始施行](条文补录001.lean#L829) |
| [四平市黑土地保护条例](原文/四平市黑土地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L474) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 6 条 · 职责清单中适用项目的记录](条文补录14203.lean#L12) · [第 7 条 · 职责清单中适用项目的记录](条文补录14203.lean#L29) · [第 8 条 · 并列行为核对](条文补录2301.lean#L26) · [第 9 条 · 主体许可行为](条文补录901.lean#L103) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 11 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 13 条 · 条件义务](条文补录401.lean#L327) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L40) · [16](四平市黑土地保护条例.lean#L11) · [第 17 条 · 何时开始施行](条文补录001.lean#L842) |
| [四平玉米主食化产业促进条例](原文/四平玉米主食化产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L491) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L234) · [5](四平玉米主食化产业促进条例.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 并列三项任务](条文补录1101.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L238) · [第 9 条 · 义务](行为规范001.lean#L242) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L10) · [13](四平玉米主食化产业促进条例.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L246) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 16 条 · 并列三项任务](条文补录1101.lean#L91) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 20 条 · 义务](行为规范001.lean#L250) · [21](施行日期.lean#L1) |
| [四平市乡村人居环境治理条例](原文/四平市乡村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 条件许可行为](条文补录901.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L24) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 17 条 · 比例下限](条文补录101.lean#L13) · [第 18 条 · 禁止行为](条文补录001.lean#L14) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 20 条 · 限期指令核对](条文补录2601.lean#L12) · [第 21 条 · 罚款区间](条文补录001.lean#L33) · [第 22 条 · 罚款上限](条文补录101.lean#L32) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 25 条 · 何时开始施行](条文补录001.lean#L48) |
| [四平市城市环境卫生条例](原文/四平市城市环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 3 条 · 层级履行核对](条文补录4701.lean#L13) · [第 4 条 · 罚款区间](条文补录001.lean#L359) · [第 5 条 · 义务](行为规范001.lean#L71) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 7 条 · 义务](行为规范001.lean#L75) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 并列义务](条文补录401.lean#L145) · [第 10 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 罚款区间](数值规则.lean#L76) · [第 12 条 · 条件义务](条文补录401.lean#L158) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 15 条 · 何时开始施行](条文补录001.lean#L374) |
| [四平市市区挖掘管理条例](原文/四平市市区挖掘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L112) · [第 5 条 · 分句条件义务](条文补录601.lean#L66) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L197) · [第 8 条 · 分句条件义务](条文补录601.lean#L79) · [第 9 条 · 可选办理方式](条文补录3101.lean#L54) · [第 10 条 · 条件义务](条文补录401.lean#L210) · [第 11 条 · 分项义务](条文补录301.lean#L153) · [第 12 条 · 立即办理](条文补录1201.lean#L39) · [第 13 条 · 条件义务](条文补录401.lean#L223) · [第 14 条 · 条件义务](条文补录401.lean#L236) · [第 15 条 · 工作日数余量](条文补录001.lean#L485) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 条件义务](条文补录401.lean#L249) · [第 18 条 · 及时办理](条文补录1201.lean#L52) · [第 19 条 · 罚款区间](条文补录001.lean#L499) · [第 20 条 · 罚款区间](条文补录001.lean#L515) · [第 21 条 · 罚款区间](数值规则.lean#L116) · [第 22 条 · 可选参照与事项核对](条文补录8501.lean#L109) · [第 23 条 · 何时开始施行](条文补录001.lean#L528) |
| [四平市海绵城市建设管理条例](原文/四平市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L148) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 8 条 · 义务](行为规范001.lean#L152) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 11 条 · 分项义务](条文补录301.lean#L353) · [第 12 条 · 决定审批主体](条文补录2201.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L160) · [第 15 条 · 禁止](行为规范001.lean#L164) · [第 16 条 · 必经手续要求](条文补录3501.lean#L13) · [第 17 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 18 条 · 何时开始施行](条文补录001.lean#L682) |
| [四平市社会信用条例](原文/四平市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d0be895061ed) | 待核 | [原文第 33 行](原文/四平市社会信用条例.md?plain=1#L33) · [节选 · 适用范围](条文节选.lean#L8) |
