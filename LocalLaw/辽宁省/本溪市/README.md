# 本溪市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 43 件**　共归档 43 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,514 / 1,514 个可计条号，其中 1,475 条涉及具体规则，另有 39 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [本溪市中心城区山体保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c)

索引公布日 2021-12-20，施行日 2022-07-01。

> 第十一条　一级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：
> （一）必要的基础设施或公益性公共服务设施；
> （二）山体防灾设施；
> （三）必要的山体景观游憩设施；
> （四）军事、保密等特殊用途设施；
> （五）法律法规允许的其他建设行为。

[第 11 条 · 一级保护山体 · 查看 Lean 形式化](本溪市中心城区山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护山体。侵占、破坏山体的行为在一级保护山体内受禁止，列举项目作为例外。特殊用途设施只使用既有分类结果。 -/
def prohibitedMountainActivity
    (firstLevel encroachesOrDamages necessaryInfrastructure publicService disasterPrevention
      necessaryScenicRecreation specialPurpose otherwiseAllowed : Bool) : Bool :=
  firstLevel && encroachesOrDamages &&
    !(necessaryInfrastructure || publicService || disasterPrevention || necessaryScenicRecreation ||
      specialPurpose || otherwiseAllowed)

theorem otherLawfulConstructionExcepted (level activity infrastructure service disaster scenic special : Bool) :
    prohibitedMountainActivity level activity infrastructure service disaster scenic special true = false := by
  simp [prohibitedMountainActivity]

example : prohibitedMountainActivity true true false false false false false false = true := by decide
example : prohibitedMountainActivity true true false false true false false false = false := by decide
```

</details>

### [本溪市公共场所禁止吸烟规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f)

国家库快照版本 4028abcc61277793016128035e5e450f。

> 第四条　禁止吸烟实行专业监督和群众监督相结合的社会监督制度。禁烟公共场所由自治县（区）以上爱卫会聘任禁烟监督员，负责监督检查工作。公民对违反本规定者有权劝止和举报。

[第 4 条 · 禁烟公共场所监督员的聘任条件 · 查看 Lean 形式化](本溪市公共场所禁止吸烟规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟公共场所监督员的聘任条件。禁烟公共场所的监督员由自治县（区）以上爱卫会聘任 -/
def appointmentWithinRule (smokeFreePublicPlace healthCampaignCommittee countyLevelOrAbove : Bool) : Bool :=
  smokeFreePublicPlace && healthCampaignCommittee && countyLevelOrAbove

theorem appointmentRequiresQualifiedCommittee
    (smokeFreePublicPlace healthCampaignCommittee countyLevelOrAbove : Bool)
    (appointed : appointmentWithinRule smokeFreePublicPlace healthCampaignCommittee countyLevelOrAbove = true) :
    healthCampaignCommittee = true ∧ countyLevelOrAbove = true := by
  simp [appointmentWithinRule] at appointed
  exact ⟨appointed.1.2, appointed.2⟩

example : appointmentWithinRule true true true = true := by decide
example : appointmentWithinRule true true false = false := by decide
```

</details>

> 第九条　禁烟监督员执行公务时应佩戴标志。对当事人实施处罚须出示执法证件，罚款应使用财政部门统一印制的罚款票据。罚没收入上缴同级财政。

[第 9 条 · 全条 · 查看 Lean 形式化](本溪市公共场所禁止吸烟规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。公务佩戴标志、处罚出示证件、罚款使用统一票据，罚没收入上缴同级财政。 -/
structure TobaccoEnforcement where
  onDuty : Bool
  wearsBadge : Bool
  imposesPenalty : Bool
  showsCredential : Bool
  fines : Bool
  usesUniformFinanceReceipt : Bool
  hasConfiscationOrFineRevenue : Bool
  remitsToSameLevelFinance : Bool

def followsEnforcementProcedure (action : TobaccoEnforcement) : Bool :=
  (!action.onDuty || action.wearsBadge) &&
  (!action.imposesPenalty || action.showsCredential) &&
  (!action.fines || action.usesUniformFinanceReceipt) &&
  (!action.hasConfiscationOrFineRevenue || action.remitsToSameLevelFinance)

theorem penaltyRequiresCredential (badge fine receipt revenue remits : Bool) :
    followsEnforcementProcedure ⟨true, badge, true, false, fine, receipt, revenue, remits⟩ =
      false := by cases badge <;> rfl

example : followsEnforcementProcedure ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : followsEnforcementProcedure ⟨true, true, true, true, true, false, true, true⟩ = false := rfl
```

</details>

### [本溪市制定地方性法规程序规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de)

国家库快照版本 4028abcc6127779301612801648d42de。

> 第二十一条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，进行初步审议。
> 常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，对法规草案修改稿进行审议。

[第 21 条 · 常委会会议前两次审议 · 查看 Lean 形式化](本溪市制定地方性法规程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议前两次审议。全体会议第一次听取提案人说明并初审，第二次听取法制委员会审议结果报告并审议修改稿。 -/
inductive ReadingStage where
  | first | second
  deriving DecidableEq

inductive PlenaryStep where
  | sponsorExplanation | preliminaryReview
  | legalCommitteeResultsReport | revisedDraftReview
  deriving DecidableEq

def plenarySteps : ReadingStage → List PlenaryStep
  | .first => [.sponsorExplanation, .preliminaryReview]
  | .second => [.legalCommitteeResultsReport, .revisedDraftReview]

theorem firstExplanationSecondRevisedDraft :
    PlenaryStep.sponsorExplanation ∈ plenarySteps .first ∧
    PlenaryStep.revisedDraftReview ∈ plenarySteps .second := by decide

example : PlenaryStep.legalCommitteeResultsReport ∈ plenarySteps .second := by decide
example : PlenaryStep.sponsorExplanation ∉ plenarySteps .second := by decide
```

</details>

> 第三十八条　在常务委员会公报上刊登的地方性法规文本为标准文本。

[第 38 条 · 地方性法规文本 · 查看 Lean 形式化](本溪市制定地方性法规程序规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规文本。在常务委员会公报刊登的地方性法规文本属于标准文本。 -/
inductive PublicationVenue where
  | standingCommitteeBulletin | other
  deriving DecidableEq

def qualifiesAsStandardText (isLocalRegulation : Bool) (venue : PublicationVenue) : Bool :=
  isLocalRegulation && decide (venue = .standingCommitteeBulletin)

theorem bulletinTextQualifiesAsStandard :
    qualifiesAsStandardText true .standingCommitteeBulletin = true := rfl

example : qualifiesAsStandardText true .standingCommitteeBulletin = true := rfl
example : qualifiesAsStandardText true .other = false := rfl
example : qualifiesAsStandardText false .standingCommitteeBulletin = false := rfl
```

</details>

### [本溪市城市供热管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b)

索引公布日 2019-01-02，施行日 2019-05-01。

> 第十四条　在供热期内，除不可抗力和热用户原因外，供热单位应当保证热用户卧室、起居室（厅）温度全天不低于十八摄氏度，其他部位的温度，应当符合设计规范标准要求。

[第 14 条 · 供热期住宅室温 · 查看 Lean 形式化](本溪市城市供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热期住宅室温。以全天卧室及起居室最低温度判断十八摄氏度下限，其他部位按设计规范。供热期外、不可抗力或热用户原因排除本条义务。 -/
def heatingTemperatureRequirement
    (heatingPeriod forceMajeure causedByUser : Bool)
    (bedroomMinimum livingRoomMinimum : Rat) (otherPartsMeetDesignStandard : Bool) : Prop :=
  (heatingPeriod = true ∧ forceMajeure = false ∧ causedByUser = false) →
    (18 ≤ bedroomMinimum ∧ 18 ≤ livingRoomMinimum ∧ otherPartsMeetDesignStandard = true)

theorem bedroomBelowEighteen (bedroom livingRoom : Rat) (otherParts : Bool) (low : bedroom < 18) :
    ¬ heatingTemperatureRequirement true false false bedroom livingRoom otherParts := by
  intro compliance
  exact (Rat.not_le.mpr low) (compliance ⟨rfl, rfl, rfl⟩).1

example : heatingTemperatureRequirement true false false 18 18 true := by
  unfold heatingTemperatureRequirement
  decide
example : ¬ heatingTemperatureRequirement true false false 17 18 true := by
  unfold heatingTemperatureRequirement
  decide
```

</details>

### [本溪市城市公共交通条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491)

索引公布日 2018-10-29，施行日 2018-10-29。

> 第二十五条　有下列情形之一，擅自从事城市公共交通运营，可依法暂扣非法营运车辆。
> （一）无城市公共交通线路经营许可证或持过期、伪造、无效城市公共交通线路经营许可证，从事城市公共交通运营的；
> （二）非营运车辆招揽乘客从事城市公共交通运营行为的；
> （三）非营运车辆擅自安装城市公共交通营运标志和设施的。

[第 25 条 · 非法营运车辆暂扣 · 查看 Lean 形式化](本溪市城市公共交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法营运车辆暂扣。以条列的三类情形刻画可依法暂扣车辆的事由 -/
def listedDetentionGround (operatesWithInvalidOrMissingLicense
    nonOperatingVehicleSolicitsForTransit nonOperatingVehicleFittedWithoutAuthorization : Bool) :
    Bool :=
  operatesWithInvalidOrMissingLicense || nonOperatingVehicleSolicitsForTransit ||
    nonOperatingVehicleFittedWithoutAuthorization

theorem detentionGroundOfUnauthorizedFitting (invalid solicitation : Bool) :
    listedDetentionGround invalid solicitation true = true := by
  cases invalid <;> cases solicitation <;> rfl

example : listedDetentionGround false true false = true := by decide
example : listedDetentionGround false false false = false := by decide
```

</details>

> 第四十一条　违反本条例第三十二条第（一）项规定，由道路运输管理机构责令改正，并处罚款：
> （一）未按批准的线路营运的，处以3000元罚款；
> （二）擅自调整站点、营运时间，减少车辆，变更车型，越线、越站营运的，处以2000元罚款。

[第 41 条 · 第一、二项的罚款数额 · 查看 Lean 形式化](本溪市城市公共交通条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项的罚款数额。对应不同违法情形分别记录法定罚款数额 -/
inductive OperationViolation where
  | offApprovedRoute
  | listedOperatingChange

def fineYuan : OperationViolation → Nat
  | .offApprovedRoute => 3000
  | .listedOperatingChange => 2000

theorem routeFineExceedsListedChangeFine :
    fineYuan .offApprovedRoute = fineYuan .listedOperatingChange + 1000 := by
  decide

example : fineYuan .listedOperatingChange = 2000 := by decide
example : fineYuan .offApprovedRoute ≠ 2000 := by decide
```

</details>

### [本溪市城市房产管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac)

国家库快照版本 4028abcc612777930161285b56ea1aac。

> 第二十二条　依据国家有关规定并符合下列条件的公有房屋使用权，经房屋产权单位同意，征求房产行政主管部门意见后，可以有偿转让：
> （一）产权明晰；
> （二）承租人有合法承租权；
> （三）无房屋租赁纠纷；
> （四）共同居住人无异议；
> （五）不属于危险房屋或征收范围的房屋。
> 工企用房使用权转让后，承租人可以按照国家有关规定，经拍卖后购买房屋所有权。
> 有偿转让的公有房屋，同等条件下房屋的共用户（含共厨、共厕、共厅等）有优先受让权。

[第 22 条 · 第一款，公有房屋使用权有偿转让 · 查看 Lean 形式化](本溪市城市房产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，公有房屋使用权有偿转让。依国家规定并满足规定的房屋与承租条件，经产权单位同意、征求房产行政主管部门意见后，方可有偿转让 -/
structure PublicHousingTransfer where
  compliesWithNationalRules : Bool
  clearTitle : Bool
  lawfulTenancy : Bool
  tenancyDispute : Bool
  coResidentObjects : Bool
  dangerousBuilding : Bool
  inExpropriationArea : Bool
  ownerConsented : Bool
  housingAuthorityConsulted : Bool

def paidTransferAllowed (transfer : PublicHousingTransfer) : Bool :=
  transfer.compliesWithNationalRules && transfer.clearTitle && transfer.lawfulTenancy &&
    !transfer.tenancyDispute && !transfer.coResidentObjects && !transfer.dangerousBuilding &&
    !transfer.inExpropriationArea && transfer.ownerConsented && transfer.housingAuthorityConsulted

theorem dangerOrExpropriationBarsTransfer (transfer : PublicHousingTransfer)
    (barred : transfer.dangerousBuilding = true ∨ transfer.inExpropriationArea = true) :
    paidTransferAllowed transfer = false := by
  rcases barred with danger | expropriation
  · simp [paidTransferAllowed, danger]
  · simp [paidTransferAllowed, expropriation]

example : paidTransferAllowed ⟨true, true, true, false, false, false, false, true, true⟩ = true := by decide
example : paidTransferAllowed ⟨true, true, true, false, false, false, false, true, false⟩ = false := by decide
```

</details>

> 第三十二条　房屋所有权人、使用人应当在国家规定的范围内行使所有权、使用权，不得利用房屋从事可能危及公共利益和他人合法权益以及污染环境的行为，禁止在非专用房屋存放有毒、有害、易燃、易爆等危险品。

[第 32 条 · 房屋权利行使与危险品禁止 · 查看 Lean 形式化](本溪市城市房产管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋权利行使与危险品禁止。房屋所有权人、使用人在国家规定范围内行使权利，避免危害公共利益他人权益或污染环境；危险品不得存于非专用房屋。 -/
def housingUseCompliance (withinNationalRules risksPublicInterestOrRights causesPollution
    storesDangerousGoods designatedHousing : Bool) : Bool :=
  withinNationalRules && !risksPublicInterestOrRights && !causesPollution &&
    (!storesDangerousGoods || designatedHousing)
theorem hazardousStorageForbiddenInOrdinaryHousing (withinNationalRules risksPublicInterestOrRights causesPollution : Bool) :
    housingUseCompliance withinNationalRules risksPublicInterestOrRights causesPollution true false = false := by
  simp [housingUseCompliance]
example : housingUseCompliance true false false true true = true := by decide
example : housingUseCompliance true false false true false = false := by decide
```

</details>

### [本溪市城市房屋室内装饰装修管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1)

国家库快照版本 4028abcc612777930161280328ba44d1。

> 第十八条　禁止下列房屋进行室内装饰装修：
> （一）经鉴定为C、D级危险房屋的；
> （二）纳入征收范围的；
> （三）司法机关依法查封和进入仲裁、诉讼程序的。

[第 18 条 · 城市房屋室内装饰装修的禁止情形 · 查看 Lean 形式化](本溪市城市房屋室内装饰装修管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市房屋室内装饰装修的禁止情形。危险房屋、纳入征收范围的房屋，以及被依法查封并已进入仲裁或诉讼程序的房屋，禁止室内装修。 -/
def renovationBarred (dangerousGradeCD inExpropriation lawfullySeized inProceeding : Bool) : Bool :=
  dangerousGradeCD || inExpropriation || (lawfullySeized && inProceeding)

theorem seizureWithProceedingBarsRenovation (dangerousGradeCD inExpropriation : Bool) :
    renovationBarred dangerousGradeCD inExpropriation true true = true := by
  cases dangerousGradeCD <;> cases inExpropriation <;> decide

example : renovationBarred false false true false = false := by decide
example : renovationBarred false true false false = true := by decide
```

</details>

### [本溪市城市机动车停放管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1)

索引公布日 2016-05-25，施行日 2011-03-01。

> 第十二条　停车场的设计方案应当征求市公安交通管理部门和消防部门的意见，经市规划建设行政主管部门审批后，方可进行施工。

[第 12 条 · 停车场设计方案的施工前置条件 · 查看 Lean 形式化](本溪市城市机动车停放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场设计方案的施工前置条件。征求公安交通管理部门和消防部门意见，并经市规划建设行政主管部门审批后方可施工 -/
def constructionPrerequisites (trafficConsulted fireConsulted planningApproved : Bool) : Bool :=
  trafficConsulted && fireConsulted && planningApproved

theorem noConstructionWithoutFireConsultation (trafficConsulted planningApproved : Bool) :
    constructionPrerequisites trafficConsulted false planningApproved = false := by
  simp [constructionPrerequisites]

example : constructionPrerequisites true true true = true := by decide
example : constructionPrerequisites true true false = false := by decide
```

</details>

> 第二十一条　公共停车场内禁止装载易燃、易爆、有毒、有害等危险物品和垃圾、渣土的车辆停放。

[第 21 条 · 公共停车场禁停范围 · 查看 Lean 形式化](本溪市城市机动车停放管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场禁停范围。装载危险物品、垃圾或渣土的车辆在公共停车场不得停放。 -/
def publicParkingProhibition (publicLot hazardousCargo garbage spoil : Bool) : Bool :=
  publicLot && (hazardousCargo || garbage || spoil)
theorem publicParkingProhibitionIff (publicLot hazardousCargo garbage spoil : Bool) :
    publicParkingProhibition publicLot hazardousCargo garbage spoil = true ↔
    publicLot = true ∧ (hazardousCargo = true ∨ garbage = true ∨ spoil = true) := by
  simp [publicParkingProhibition, Bool.and_eq_true, Bool.or_eq_true, or_assoc]
example : publicParkingProhibition true false true false = true := by decide
example : publicParkingProhibition false true false false = false := by decide
```

</details>

> 第二十五条　住宅区停车位不够时，物业服务企业或者房屋管理单位可以在机动车停放管理机构的指导下划定露天停车泊位,个人不得擅自施划停车泊位。

[第 25 条 · 住宅区露天停车泊位 · 查看 Lean 形式化](本溪市城市机动车停放管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区露天停车泊位。住宅区车位不足时，物业服务企业或房屋管理单位可在机动车停放管理机构指导下划定露天泊位 -/
inductive ParkingMarker where
  | propertyService | housingManager | individual
  deriving DecidableEq

def mayMarkOutdoorSpaces (marker : ParkingMarker) (shortage guided : Bool) : Bool :=
  shortage && guided &&
    (decide (marker = .propertyService) || decide (marker = .housingManager))

theorem individualCannotMarkSpaces (shortage guided : Bool) :
    mayMarkOutdoorSpaces .individual shortage guided = false := by
  simp [mayMarkOutdoorSpaces]

example : mayMarkOutdoorSpaces .housingManager true true = true := by decide
example : mayMarkOutdoorSpaces .propertyService true false = false := by decide
```

</details>

> 第三十条　下列区域不得设置道路临时停车泊位：
> （一）消防通道和盲道；
> （二）道路交叉口和学校出入口五十米、公共交通站点前后三十米范围内；
> （三）法律法规规定其他不宜设置的路段。

[第 30 条 · 各类禁设道路临时停车泊位区域 · 查看 Lean 形式化](本溪市城市机动车停放管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各类禁设道路临时停车泊位区域。消防通道、盲道、交叉口或学校出入口五十米内、公交站前后三十米内及法规另定路段均禁设 -/
def distanceWithin (distance : Option Nat) (limit : Nat) : Bool :=
  match distance with
  | none => false
  | some metres => decide (metres ≤ limit)

def prohibitedTemporaryBay (fireLane tactilePath otherProhibited : Bool)
    (junction schoolEntrance transitStop : Option Nat) : Bool :=
  fireLane || tactilePath || distanceWithin junction 50 ||
    distanceWithin schoolEntrance 50 || distanceWithin transitStop 30 || otherProhibited

theorem transitDistanceSuffices (junction schoolEntrance : Option Nat) (metres : Nat)
    (within : metres ≤ 30) :
    prohibitedTemporaryBay false false false junction schoolEntrance (some metres) = true := by
  simp [prohibitedTemporaryBay, distanceWithin, within]

example : prohibitedTemporaryBay false false false none (some 50) (some 31) = true := by decide
example : prohibitedTemporaryBay false false false (some 51) (some 51) (some 31) = false := by decide
```

</details>

### [本溪市城市规划管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124)

国家库快照版本 4028abcc61277793016128732b963124。

> 第二十四条　新建铁路编组站、铁路货运干线、过境公路、机场、收发讯区和重要军事设施等应避开居民密集的市区。
> 新建、扩建的大型公共建筑和居住区，应配建或增建停车场等设施。

[第 24 条 · 设施选址与停车配套 · 查看 Lean 形式化](本溪市城市规划管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施选址与停车配套。新建第一款规定设施应避开居民密集市区；新建扩建大型公共建筑及居住区应配建或增建停车场等设施。 -/
def facilityLocationComplies (newProject listedFacility denselyPopulatedUrbanArea : Bool) : Bool :=
  !(newProject && listedFacility && denselyPopulatedUrbanArea)
def accompanyingParkingComplies (newOrExpanded largePublicBuilding residentialArea parkingProvidedOrExpanded : Bool) : Bool :=
  !(newOrExpanded && (largePublicBuilding || residentialArea)) || parkingProvidedOrExpanded
theorem listedFacilityLocationRequirement (denselyPopulatedUrbanArea : Bool) :
    facilityLocationComplies true true denselyPopulatedUrbanArea = true ↔
      denselyPopulatedUrbanArea = false := by
  cases denselyPopulatedUrbanArea <;> decide
example : facilityLocationComplies true true false = true := by decide
example : facilityLocationComplies true true true = false := by decide
example : accompanyingParkingComplies true false true false = false := by decide
```

</details>

> 第三十条　建设单位或个人取得《建设用地规划许可证》后，方可向县级以上人民政府土地管理部门申请办理征用、划拨和占用土地手续。六个月内未取得用地批准文件的，《建设用地规划许可证》自行失效。确需延长使用期限的，须经原发证机关同意，并换发《建设用地规划许可证》后，重新办理用地审批手续。
> 建设单位或个人不准擅自改变《建设用地规划许可证》规定的位置、界限和使用性质，如确需改变的，须重新办理《建设用地规划许可证》。

[第 30 条 · 第一款的延长程序 · 查看 Lean 形式化](本溪市城市规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的延长程序。建模确需延长、原发证机关同意、换发许可三项条件，以判断是否具备延长后重新办理审批的条件 -/
def canReapplyAfterExtension (extensionNecessary originalIssuerAgreed permitReissued : Bool) :
    Bool :=
  extensionNecessary && originalIssuerAgreed && permitReissued

theorem extensionApprovalAloneDoesNotSuffice (necessary : Bool) :
    canReapplyAfterExtension necessary true false = false := by
  cases necessary <;> rfl

example : canReapplyAfterExtension true true true = true := by decide
example : canReapplyAfterExtension true false true = false := by decide
```

</details>

> 第四十一条　建设工程开工时，须经城市规划行政主管部门认可的勘察测绘单位放线，并经城市规划行政主管部门验线合格后，方准破土动工。

[第 41 条 · 工程破土前的放线验线条件 · 查看 Lean 形式化](本溪市城市规划管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程破土前的放线验线条件。认可的勘察测绘单位放线后，须经城市规划行政主管部门验线合格 -/
def meetsGroundbreakingChecks (setOutByRecognizedSurveyor subsequentAcceptance : Bool) : Bool :=
  setOutByRecognizedSurveyor && subsequentAcceptance

theorem settingOutRequiresSubsequentAcceptance (accepted : Bool) :
    meetsGroundbreakingChecks true accepted = accepted := rfl

example : meetsGroundbreakingChecks true true = true := by decide
example : meetsGroundbreakingChecks false true = false := by decide
```

</details>

### [本溪市太子河景区管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172)

索引公布日 2020-10-15，施行日 2020-10-15。

> 第二十二条　违反本条例规定，有下列行为之一的，由景区管理机构除责令其纠正违法行为、采取补救措施外，可以并处罚款：
> （一）投放建筑垃圾、生活垃圾、冰雪以及其他废弃物的，责令当事人立即清除，并可处50元以上1000元以下罚款；拒不清除的依法代为清除。
> （二）践踏绿地，攀折树木花草、采摘果实、开荒种植的，责令停止违法行为，并处50元以上1000元以下罚款；破坏、损毁花坛、花带、草坪、绿篱等景观设施的，责令停止违法行为，恢复原状，不能恢复原状的，责令赔偿损失，并处以损失价值３倍以下罚款。
> （三）破坏、损毁甬道、停车场、照明、喷泉、导向标志、界限标志、解说牌、公告栏、画廊和雕塑等设施的，责令恢复原状、赔偿损失，并处50元罚款。
> （四）在建筑物、构筑物、雕塑及其他设施上张贴、刻画、涂写广告或宣传品的，责令立即清洗，并可对违法行为人处50元罚款。
> （五）在非指定地点野炊、烧烤的，责令停止违法行为，并可处50元罚款。
> （六）刷车、清洗物品和宠物的，责令停止违法行为，并可处50元罚款。
> （七）擅自摆摊设点的，责令停止违法行为，并可处50元罚款。
> （八）堆放、吊挂、晾晒物品的，责令限期改正，并可处50元罚款。

[第 22 条 · 景区管理机构对列举违法行为的处理 · 查看 Lean 形式化](本溪市太子河景区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区管理机构对列举违法行为的处理。列举各项的具体纠正、补救措施及并处罚款条件。金额按非负整数元建模，金额选项为空表示未并处罚款。 -/
inductive ScenicViolation where
  | waste (refusesRemoval : Bool)
  | greenery
  | landscapeDamage (canRestore : Bool) (loss : Nat)
  | facilityDamage | postingOrMarking | cookingOutsideDesignatedArea
  | washing | unauthorizedStall | storingOrHanging
  deriving DecidableEq

inductive CorrectiveMeasure where
  | removeImmediately | substituteRemovalAccordingToLaw | cease
  | restore | compensate | cleanImmediately | correctByDeadline
  deriving DecidableEq

def correctiveMeasures : ScenicViolation → List CorrectiveMeasure
  | .waste true => [.removeImmediately, .substituteRemovalAccordingToLaw]
  | .waste false => [.removeImmediately]
  | .greenery | .cookingOutsideDesignatedArea | .washing | .unauthorizedStall => [.cease]
  | .landscapeDamage true _ => [.cease, .restore]
  | .landscapeDamage false _ => [.cease, .compensate]
  | .facilityDamage => [.restore, .compensate]
  | .postingOrMarking => [.cleanImmediately]
  | .storingOrHanging => [.correctByDeadline]

def fineDecisionAllowed : ScenicViolation → Option Nat → Prop
  | .waste _, none => True
  | .waste _, some amount | .greenery, some amount => 50 ≤ amount ∧ amount ≤ 1000
  | .landscapeDamage _ loss, some amount => amount ≤ 3 * loss
  | .facilityDamage, some amount => amount = 50
  | .postingOrMarking, some amount | .cookingOutsideDesignatedArea, some amount
  | .washing, some amount | .unauthorizedStall, some amount
  | .storingOrHanging, some amount => amount = 50
  | .greenery, none | .landscapeDamage _ _, none | .facilityDamage, none => False
  | _, none => True

theorem refusedWasteRemovalAndFineBounds (amount : Nat) :
    CorrectiveMeasure.substituteRemovalAccordingToLaw ∈ correctiveMeasures (.waste true) ∧
    (fineDecisionAllowed (.waste true) (some amount) ↔ 50 ≤ amount ∧ amount ≤ 1000) := by
  exact ⟨by decide, Iff.rfl⟩

example : fineDecisionAllowed (.waste false) (some 1000) := by
  unfold fineDecisionAllowed
  decide
example : ¬ fineDecisionAllowed (.greenery) (some 49) := by
  unfold fineDecisionAllowed
  decide
example : CorrectiveMeasure.compensate ∈ correctiveMeasures (.landscapeDamage false 100) := by
  decide
example : ¬ fineDecisionAllowed .facilityDamage none := by
  unfold fineDecisionAllowed
  decide
```

</details>

### [本溪市安全生产条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69)

索引公布日 2024-10-15，施行日 2024-12-01。

> 第十一条　生产经营单位制定的安全生产规章制度应当包括：
> （一）安全生产教育和培训制度；
> （二）安全生产检查制度；
> （三）生产经营场所、设备和设施的安全管理制度；
> （四）重大危险源、重大安全隐患的普查、监控制度；
> （五）危险作业管理制度；
> （六）劳动防护用品配备和管理制度；
> （七）安全生产奖励和惩罚制度；
> （八）生产安全事故报告和处理制度；
> （九）其他保障安全生产的规章制度。

[第 11 条 · 生产经营单位安全生产规章的制度类别 · 查看 Lean 形式化](本溪市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营单位安全生产规章的制度类别。规章应包含本条列明的各类制度，以及其他保障安全生产的规章制度。各输入仅表示对应类别是否具备。 -/
def safetyPoliciesComplete
    (training inspections premisesEquipment riskOversight hazardousWork
      protectiveEquipment rewardsAndPenalties incidentReportingAndHandling otherRequired : Bool) : Bool :=
  training && inspections && premisesEquipment && riskOversight && hazardousWork &&
    protectiveEquipment && rewardsAndPenalties && incidentReportingAndHandling && otherRequired

theorem missingTrainingLeavesPoliciesIncomplete
    (inspections premisesEquipment riskOversight hazardousWork protectiveEquipment
      rewardsAndPenalties incidentReportingAndHandling otherRequired : Bool) :
    safetyPoliciesComplete false inspections premisesEquipment riskOversight hazardousWork
      protectiveEquipment rewardsAndPenalties incidentReportingAndHandling otherRequired = false := by
  simp [safetyPoliciesComplete]

example : safetyPoliciesComplete true true true true true true true true true = true := by decide
example : safetyPoliciesComplete true true true true true true true false true = false := by decide
```

</details>

> 第二十一条　市、县（区）人民政府主要负责人是本地区安全生产第一责任人，班子其他成员对分管范围内的安全生产工作负领导责任。

[第 21 条 · 政府班子责任分工 · 查看 Lean 形式化](本溪市安全生产条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府班子责任分工。市、县区政府主要负责人负本地区第一责任，其他班子成员对分管范围内负领导责任。 -/
inductive GovernmentSafetyRole where
  | principal | otherLeadershipMember | outsideLeadership
inductive SafetyResponsibility where
  | primary | leadership | outsideScope
  deriving DecidableEq
def governmentSafetyResponsibility (role : GovernmentSafetyRole) (inJurisdiction inPortfolio : Bool) :
    SafetyResponsibility :=
  match role with
  | .principal => if inJurisdiction then .primary else .outsideScope
  | .otherLeadershipMember => if inPortfolio then .leadership else .outsideScope
  | .outsideLeadership => .outsideScope
theorem otherLeadershipResponsibilityIff (inJurisdiction inPortfolio : Bool) :
    governmentSafetyResponsibility .otherLeadershipMember inJurisdiction inPortfolio = .leadership ↔
    inPortfolio = true := by
  cases inPortfolio <;> simp [governmentSafetyResponsibility]
example : governmentSafetyResponsibility .principal true false = .primary := by decide
example : governmentSafetyResponsibility .otherLeadershipMember true false = .outsideScope := by decide
```

</details>

### [本溪市市政设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0)

国家库快照版本 4028abcc612777930161280319db44c0。

> 第二十三条　新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路三年内不得挖掘，因特殊情况确需开挖的，经市人民政府批准后，到市政设施行政主管部门办理挖掘手续。

[第 23 条 · 城市道路的限期禁挖及特殊开挖手续 · 查看 Lean 形式化](本溪市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路的限期禁挖及特殊开挖手续。新建、扩建或改建道路交付使用后五年内，大修道路三年内受禁挖限制。特殊情况确需开挖时，应先经市人民政府批准，再向市政设施行政主管部门办理手续。 -/
inductive RoadWork where
  | newExpandedOrRebuilt
  | overhaul

def withinExcavationRestriction (work : RoadWork) (elapsedMonths : Nat) : Bool :=
  match work with
  | .newExpandedOrRebuilt => decide (elapsedMonths < 60)
  | .overhaul => decide (elapsedMonths < 36)

def satisfiesArticle23 (work : RoadWork) (elapsedMonths : Nat)
    (specialAndNecessary approvedByMunicipality proceduresAfterApproval : Bool) : Bool :=
  !withinExcavationRestriction work elapsedMonths ||
    (specialAndNecessary && approvedByMunicipality && proceduresAfterApproval)

theorem restrictedExcavationNeedsMunicipalApproval (work : RoadWork) (elapsedMonths : Nat)
    (h : withinExcavationRestriction work elapsedMonths = true)
    (specialAndNecessary proceduresAfterApproval : Bool) :
    satisfiesArticle23 work elapsedMonths specialAndNecessary false proceduresAfterApproval = false := by
  simp [satisfiesArticle23, h]

example : satisfiesArticle23 .overhaul 35 true true true = true := by decide
example : satisfiesArticle23 .overhaul 35 true true false = false := by decide
example : satisfiesArticle23 .newExpandedOrRebuilt 60 false false false = true := by decide
```

</details>

### [本溪市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1)

索引公布日 2021-10-15，施行日 2022-01-01。

> 第十七条　车站、医疗机构、大型商场、娱乐场所等公共场所，应当逐步设置独立的母婴室和方便残疾人、儿童及行动不便者使用的厕位以及亲子共用厕位。

[第 17 条 · 公共场所设施的逐步设置 · 查看 Lean 形式化](本溪市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所设施的逐步设置。记录独立母婴室、便利用厕厕位和亲子共用厕位的设置目标 -/
def publicFacilityTargetMet (independentNursingRoom accessibleToilet familyToilet : Bool) :
    Bool :=
  independentNursingRoom && accessibleToilet && familyToilet

theorem facilityTargetRequiresFamilyToilet (nursing accessible : Bool) :
    publicFacilityTargetMet nursing accessible false = false := by
  cases nursing <;> cases accessible <;> rfl

example : publicFacilityTargetMet true true true = true := by decide
example : publicFacilityTargetMet true false true = false := by decide
```

</details>

> 第二十八条　单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报，对相关部门、单位不履行工作职责的情况予以投诉、反映。
> 鼓励对不文明行为进行劝阻、举报。执法部门应当及时受理举报，依法查处违法行为，并将处理结果告知举报人。
> 5.  法律责任

[第 28 条 · 第二款举报处理 · 查看 Lean 形式化](本溪市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款举报处理。刻画已查明违法的举报案件及时受理、依法查处和结果告知三项要求 -/
def completeReportHandling (promptAcceptance lawfulDisposition reporterNotified : Bool) :
    Bool :=
  promptAcceptance && lawfulDisposition && reporterNotified

theorem reportHandlingRequiresNotice (notified : Bool) :
    completeReportHandling true true notified = notified := rfl

example : completeReportHandling true true true = true := by decide
example : completeReportHandling true true false = false := by decide
```

</details>

### [本溪市枫树保护条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d)

索引公布日 2020-12-08，施行日 2021-05-01。

> 第四条　枫树保护应遵循生态优先、绿色发展，统筹规划、分区管理，强化保护、永续利用，政府主导、属地管理的原则。

[第 4 条 · 保护原则 · 查看 Lean 形式化](本溪市枫树保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。以分区管理、属地管理等为保护原则，此处检验两项管理要求。 -/
def managementPrinciples (zoned territorial : Bool) : Bool :=
  zoned && territorial
theorem territorialManagementRequired (z : Bool) : managementPrinciples z false = false := by
  simp [managementPrinciples]
example : managementPrinciples true true = true := by decide
example : managementPrinciples true false = false := by decide
```

</details>

> 第九条　枫树保护实行分区管理和挂牌保护。
> （一）本市有枫树资源的自然保护区、自然公园、旅游景区景点、主要公路两侧可视范围内的区域应划为枫树重点保护区。主要公路两侧可视范围内枫树重点保护区由各县（区）人民政府界定，并向社会公布；
> （二）重点保护区以外的，为枫树一般保护区；
> （三）对具有观赏价值的枫树单株、单丛或者成片区域进行挂牌保护。

[第 9 条 · 重点保护区 · 查看 Lean 形式化](本溪市枫树保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区。本市有枫树资源的自然保护区、自然公园、旅游景区景点和主要公路两侧可视范围内的区域应划为重点保护区。 -/
def keyZone (hasMaples reserve naturePark scenicSpot visibleFromMajorRoad : Bool) : Bool :=
  hasMaples && (reserve || naturePark || scenicSpot || visibleFromMajorRoad)
theorem mapleNatureParkIsKeyZone (r s v : Bool) : keyZone true r true s v = true := by
  simp [keyZone]
example : keyZone true false false false true = true := by decide
example : keyZone false true false false false = false := by decide
```

</details>

> 第十七条　支持科研机构、大专院校开展枫树变色机理及气象因子变化规律、引进驯化扩繁新品种的研究，开展种质资源调查与基因收集，建立优良种质资源圃、基因库，有效保护物种多样性。创建苗木繁育基地，夯实枫树种质资源。

[第 17 条 · 研究支持对象及事项 · 查看 Lean 形式化](本溪市枫树保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研究支持对象及事项。支持科研机构和大专院校研究枫树变色机理及气象因子变化规律。 -/
def supportsColorResearch (researchInstitute college studiesColorOrWeather : Bool) : Bool :=
  (researchInstitute || college) && studiesColorOrWeather
theorem collegesQualifyForResearchSupport (r : Bool) : supportsColorResearch r true true = true := by
  simp [supportsColorResearch]
example : supportsColorResearch true false true = true := by decide
example : supportsColorResearch true true false = false := by decide
```

</details>

> 第二十一条　本条例未作规定或者规定不详细的以相关上位法规定为准。

[第 21 条 · 上位法适用 · 查看 Lean 形式化](本溪市枫树保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上位法适用。本条例未规定或规定不详细的事项以相关上位法规定为准。 -/
def useHigherLaw (hasLocalRule hasDetailedRule relevantHigherRule : Bool) : Bool :=
  (!hasLocalRule || !hasDetailedRule) && relevantHigherRule
theorem omissionInvokesHigherLaw (d : Bool) : useHigherLaw false d true = true := by
  rfl
example : useHigherLaw true false true = true := by decide
example : useHigherLaw true true true = false := by decide
```

</details>

### [本溪市森林资源流转条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a)

国家库快照版本 4028abcc61277793016127f42891343a。

> 第十八条　法律、法规规定的森林资源保护义务和责任在森林资源流转时同时转移。

[第 18 条 · 森林资源流转 · 查看 Lean 形式化](本溪市森林资源流转条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林资源流转。法律、法规规定的保护义务与责任均随森林资源流转同时转移。 -/
def protectionTransferTimes (transferTime : Option Nat)
    (statutoryDuty statutoryLiability : Bool) : Option Nat × Option Nat :=
  (if statutoryDuty then transferTime else none,
   if statutoryLiability then transferTime else none)

theorem statutoryProtectionTransfersTogether (time : Nat) :
    protectionTransferTimes (some time) true true = (some time, some time) := rfl

example : protectionTransferTimes (some 5) true false = (some 5, none) := rfl
example : protectionTransferTimes none true true = (none, none) := rfl
```

</details>

### [本溪市森林采伐更新管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a)

索引公布日 2026-03-01，施行日 2026-05-01。

> 第九条　申请林木采伐许可证，除应当提交申请采伐林木的所有权证书或者使用权证书、其它林木权属证明外，还应当按照下列规定提交其他有关证明文件：
> （一）国有林业企业事业单位还应当提交采伐区调查设计文件和上年度采伐更新验收证明；
> （二）其他单位还应当提交包括采伐林木的目的、地点、林种、林况、面积、蓄积量、方式和更新措施等内容的文件；
> （三）个人还应当提交包括采伐林木的地点、面积、树种、株数、蓄积量、更新时间等内容的文件。

[第 9 条 · 林木采伐许可证的申请材料 · 查看 Lean 形式化](本溪市森林采伐更新管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林木采伐许可证的申请材料。权属证明与对应申请人类别的附加材料均须提交。附加材料的输入表示原文要求的成套文件或内容具备。 -/
inductive HarvestApplicant where
  | stateForestryEntity
  | otherEntity
  | individual

def harvestApplicationDocumentsComplete (applicant : HarvestApplicant)
    (ownershipCertificate useCertificate otherTitleProof surveyAndDesign priorAcceptance
      otherEntityFile individualFile : Bool) : Bool :=
  (ownershipCertificate || useCertificate || otherTitleProof) &&
    (match applicant with
    | .stateForestryEntity => surveyAndDesign && priorAcceptance
    | .otherEntity => otherEntityFile
    | .individual => individualFile)

theorem stateForestryApplicationNeedsPriorAcceptance
    (ownershipCertificate useCertificate otherTitleProof surveyAndDesign otherEntityFile individualFile : Bool) :
    harvestApplicationDocumentsComplete .stateForestryEntity
      ownershipCertificate useCertificate otherTitleProof surveyAndDesign false otherEntityFile individualFile =
      false := by
  simp [harvestApplicationDocumentsComplete]

example : harvestApplicationDocumentsComplete .individual false true false false false false true = true := by decide
example : harvestApplicationDocumentsComplete .otherEntity false false false false false true false = false := by decide
```

</details>

> 第十七条　采伐林木的单位和个人，应当按照优先发展人工更新，人工更新、人工促进天然更新、天然更新相结合原则，在采伐后的当年或者次年内必须完成更新造林任务。

[第 17 条 · 更新原则和期限 · 查看 Lean 形式化](本溪市森林采伐更新管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 更新原则和期限。采伐单位和个人须于采伐当年或次年完成更新，更新遵循人工优先与三种方式相结合的原则。 -/
def withinRegenerationWindow (harvestYear completionYear : Nat) : Bool :=
  completionYear == harvestYear || completionYear == harvestYear + 1

def meetsRegenerationRequirement
    (harvestYear completionYear : Nat) (artificialPriority combinedMethods : Bool) : Bool :=
  withinRegenerationWindow harvestYear completionYear && artificialPriority && combinedMethods

theorem followingYearMeetsDeadline (harvestYear : Nat) :
    withinRegenerationWindow harvestYear (harvestYear + 1) = true := by
  simp [withinRegenerationWindow]

example : meetsRegenerationRequirement 2026 2026 true true = true := rfl
example : meetsRegenerationRequirement 2026 2028 true true = false := rfl
example : meetsRegenerationRequirement 2026 2027 false true = false := rfl
```

</details>

### [本溪市残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee)

国家库快照版本 4028abcc6127779301612803440a44ee。

> 第九条　贫困残疾人和重度残疾人参加城镇居民基本医疗保险、城镇居民社会养老保险、新型农村合作医疗、新型农村社会养老保险，由政府代缴全部或者部分费用。
> 残疾居（村）民在享受基本医疗保险待遇后仍存在困难的，应当纳入全市城乡特困居民医疗救助范围，给予救助。

[第 9 条 · 第二款，城乡特困居民医疗救助 · 查看 Lean 形式化](本溪市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，城乡特困居民医疗救助。享受基本医保待遇后仍存在困难的残疾居（村）民应纳入救助范围并获得救助 -/
def requiredMedicalAid (residentWithDisability receivedBasicCoverage remainingHardship : Bool) : Bool :=
  residentWithDisability && receivedBasicCoverage && remainingHardship

theorem remainingHardshipControlsAid (remainingHardship : Bool) :
    requiredMedicalAid true true remainingHardship = remainingHardship := by
  simp [requiredMedicalAid]

example : requiredMedicalAid true true true = true := by decide
example : requiredMedicalAid true false true = false := by decide
```

</details>

### [本溪市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d)

施行日 2002-09-01。

> 第十三条　安葬骨灰的公墓和农村公益性墓地墓穴每个占地面积不得超过1平方米，国家规定可以土葬的少数民族埋葬遗体的墓穴每个占地面积不得超过4平方米。

[第 13 条 · 两类墓穴的面积上限 · 查看 Lean 形式化](本溪市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类墓穴的面积上限。对条文所列骨灰墓穴和国家规定可以土葬的少数民族遗体墓穴分别建模，面积以平方厘米计 -/
inductive CoveredGrave where
  | ashesInCoveredCemetery
  | nationalMinorityBurialException

def areaLimitCm2 : CoveredGrave → Nat
  | .ashesInCoveredCemetery => 10000
  | .nationalMinorityBurialException => 40000

def withinGraveAreaLimit (kind : CoveredGrave) (areaCm2 : Nat) : Prop :=
  areaCm2 ≤ areaLimitCm2 kind

theorem graveAreaCaps :
    areaLimitCm2 .ashesInCoveredCemetery = 10000 ∧
      areaLimitCm2 .nationalMinorityBurialException = 40000 := ⟨rfl, rfl⟩

example : withinGraveAreaLimit .ashesInCoveredCemetery 10000 := by
  unfold withinGraveAreaLimit areaLimitCm2
  decide

example : ¬ withinGraveAreaLimit .nationalMinorityBurialException 40001 := by
  unfold withinGraveAreaLimit areaLimitCm2
  decide
```

</details>

> 第二十五条　患传染病死亡的或腐烂的遗体，按照《中华人民共和国传染病防治法》的有关规定处理。

[第 25 条 · 传染病遗体处理的法律适用 · 查看 Lean 形式化](本溪市殡葬管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传染病遗体处理的法律适用。患传染病死亡或腐烂的遗体依传染病防治法有关规定处理。 -/
def funeralInfectiousDiseaseLawApplies (diedFromInfectiousDisease decomposed : Bool) : Bool :=
  diedFromInfectiousDisease || decomposed
theorem funeralInfectiousDiseaseLawReference (diedFromInfectiousDisease decomposed : Bool) :
    funeralInfectiousDiseaseLawApplies diedFromInfectiousDisease decomposed = true ↔
    diedFromInfectiousDisease = true ∨ decomposed = true := by
  simp [funeralInfectiousDiseaseLawApplies, Bool.or_eq_true]
example : funeralInfectiousDiseaseLawApplies false true = true := by decide
example : funeralInfectiousDiseaseLawApplies false false = false := by decide
```

</details>

> 第三十条　除国家规定允许土葬的少数民族外，各单位和相关部门在支付丧葬抚恤金、丧葬补助费等费用时，必须凭殡仪馆或市、自治县殡葬管理机构出具的火化证明，无火化证明的一律不得支付。

[第 30 条 · 丧葬费用支付的凭证要求 · 查看 Lean 形式化](本溪市殡葬管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 丧葬费用支付的凭证要求。以国家规定允许土葬的少数民族为例外，其他情形须持法定机构出具的火化证明 -/
def meetsPaymentEvidenceRule (nationalMinorityBurialException funeralHomeCertificate
    municipalOfficeCertificate autonomousCountyOfficeCertificate : Bool) : Bool :=
  nationalMinorityBurialException || funeralHomeCertificate || municipalOfficeCertificate ||
    autonomousCountyOfficeCertificate

theorem nonExemptPaymentRequiresCremationCertificate :
    meetsPaymentEvidenceRule false false false false = false := rfl

example : meetsPaymentEvidenceRule true false false false = true := by decide
example : meetsPaymentEvidenceRule false false true false = true := by decide
example : meetsPaymentEvidenceRule false false false false = false := by decide
```

</details>

> 第四十七条　采取强制执行措施所需费用，由被执行人承担。

[第 47 条 · 强制执行费用承担 · 查看 Lean 形式化](本溪市殡葬管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强制执行费用承担。采取强制执行措施所需费用由被执行人承担。 -/
inductive FuneralEnforcementActor where
  | enforcementSubject | enforcementAuthority | other
  deriving DecidableEq
def bearsFuneralEnforcementCost (measuresTaken : Bool) (actor : FuneralEnforcementActor) : Bool :=
  measuresTaken && (actor == .enforcementSubject)
theorem enforcementCostBearerIff (actor : FuneralEnforcementActor) :
    bearsFuneralEnforcementCost true actor = true ↔ actor = .enforcementSubject := by
  simp [bearsFuneralEnforcementCost]
example : bearsFuneralEnforcementCost true .enforcementSubject = true := by decide
example : bearsFuneralEnforcementCost true .enforcementAuthority = false := by decide
```

</details>

### [本溪市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38)

索引公布日 2019-08-26，施行日 2019-08-26。

> 第十二条　市、县（区）人民政府应当组织有关部门按照气象灾害防御规划，在气象灾害易发区域和气象灾害重点防御区域，建立气象灾害监测站点、在气象灾害易发地段设立警示标志；在农村暴雨和地质灾害易发区域建设自动气象站；在工矿区、产业园区、生物医药基地、学校、医院、车站、高速公路、旅游景点等人员密集场所，根据需要建设气象灾害预警信息接收、播发设施。
> 在建设气象灾害监测、预警信息专用传播等基础设施时,有关单位应当予以支持并提供便利条件。

[第 12 条 · 气象灾害监测站点和警示标志 · 查看 Lean 形式化](本溪市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象灾害监测站点和警示标志。在气象灾害易发区域及重点防御区域设置监测站点，在气象灾害易发地段设置警示标志。 -/
def localRequirements (proneArea priorityArea proneSite station warning : Bool) : Prop :=
  ((proneArea = true ∨ priorityArea = true) → station = true) ∧
    (proneSite = true → warning = true)
theorem warningIndependentlyRequired (proneArea proneSite warning : Bool) :
    localRequirements proneArea true proneSite true warning ↔ (proneSite = true → warning = true) := by
  simp [localRequirements]
example : localRequirements false true true true true := by simp [localRequirements]
example : ¬ localRequirements false true true true false := by simp [localRequirements]
```

</details>

> 第二十一条　县级以上气象主管机构应当根据城乡规划编制需要，组织对下列规划建设项目进行气候可行性论证。气候可行性论证应当作为编制规划的重要依据：
> （一）城乡（镇）规划；
> （二）国家、省、市重点建设工程及其他重大建设工程；
> （三）重大区域性经济开发、区域农（牧）业结构调整项目；
> （四）大型太阳能、风能等气候资源开发利用项目；
> （五）其他应当进行气候可行性论证的项目。

[第 21 条 · 气候可行性论证项目 · 查看 Lean 形式化](本溪市气象灾害防御条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气候可行性论证项目。仅核对第二项。在县级以上气象主管机构履职的前提下，有城乡规划编制需要且属国家、省、市重点建设工程或其他重大建设工程时，触发该项论证要求。其他项目另核。 -/
def constructionReviewRequired (planningNeed keyProject otherMajorProject : Bool) : Prop :=
  planningNeed = true ∧ (keyProject = true ∨ otherMajorProject = true)
theorem climateReviewForMajorConstruction (keyProject otherMajorProject : Bool) :
    constructionReviewRequired true keyProject otherMajorProject ↔
      keyProject = true ∨ otherMajorProject = true := by
  simp [constructionReviewRequired]
example : constructionReviewRequired true false true := by simp [constructionReviewRequired]
example : ¬ constructionReviewRequired false true false := by simp [constructionReviewRequired]
```

</details>

### [本溪市水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd)

索引公布日 2026-04-11，施行日 2026-06-01。

> 第十条　水利工程建设项目应当依法实行项目法人责任制度、招标投标制度、建设监理制度、合同管理制度、工程质量终身负责制度以及其他依法应当实行的制度。

[第 10 条 · 水利工程建设项目 · 查看 Lean 形式化](本溪市水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程建设项目。依法实施五项列举制度及其他适用制度。 -/
def projectSystems (legalPerson bidding supervision contract lifetime otherApplicableSystemsImplemented : Bool) : Bool :=
  legalPerson && bidding && supervision && contract && lifetime && otherApplicableSystemsImplemented

theorem missingLifetimeResponsibility (legalPerson bidding supervision contract other : Bool) :
    projectSystems legalPerson bidding supervision contract false other = false := by
  simp [projectSystems]

example : projectSystems true true true true true true = true := by decide
example : projectSystems true true true true true false = false := by decide
```

</details>

> 第十八条　在水利工程保护范围内，禁止从事影响工程运行和危害工程安全的爆破、打井、采石、取土、挖砂、开矿、堆积大宗物料等活动。

[第 18 条 · 水利工程保护范围 · 查看 Lean 形式化](本溪市水利工程管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程保护范围。活动已被认定影响工程运行和危害工程安全时，在保护范围内禁止从事。 -/
def prohibitedWaterProjectActivity (inProtectionRange affectsOperationAndEndangersSafety : Bool) : Bool :=
  inProtectionRange && affectsOperationAndEndangersSafety

theorem outsideProtectionRange (harmful : Bool) :
    prohibitedWaterProjectActivity false harmful = false := by
  rfl

example : prohibitedWaterProjectActivity true true = true := by decide
example : prohibitedWaterProjectActivity true false = false := by decide
```

</details>

> 第二十一条　本条例自2026年6月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [本溪市水污染防治条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8)

国家库快照版本 4028abcc61277793016128023f6143d8。

> 第二十四条　市、县（区）人民政府应当在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，任何单位和个人不得损毁、涂改或者擅自移动。

[第 24 条 · 保护区边界标识设置 · 查看 Lean 形式化](本溪市水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区边界标识设置。边界须同时设立明确界标和明显警示标志。 -/
def boundaryMarked (landmark warning : Bool) : Prop :=
  landmark = true ∧ warning = true
theorem boundarySignRequired (warning : Bool) :
    boundaryMarked true warning ↔ warning = true := by
  simp [boundaryMarked]
example : boundaryMarked true true := by simp [boundaryMarked]
example : ¬ boundaryMarked true false := by simp [boundaryMarked]
```

</details>

> 第二十五条　在饮用水水源一级保护区内，禁止下列活动：
> （一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
> （二）网箱养殖、游泳、旅游、垂钓及其他可能污染饮用水水体的活动；
> （三）使用化肥和化学农药；
> （四）装载有毒有害危险品的车辆驶入；
> （五）使用燃煤、燃油船舶；
> 在饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由市、县（区）人民政府责令限期搬迁或者征收后予以关闭。

[第 25 条 · 一级保护区建设项目 · 查看 Lean 形式化](本溪市水污染防治条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区建设项目。在一级保护区禁止新建、改建或扩建与供水设施和保护水源均无关的建设项目。 -/
def prohibitedConstruction (firstZone newBuild reconstruction expansion supplyRelated protectionRelated : Bool) : Prop :=
  firstZone = true ∧ (newBuild = true ∨ reconstruction = true ∨ expansion = true) ∧
    supplyRelated = false ∧ protectionRelated = false
theorem unrelatedExpansionProhibited (supplyRelated protectionRelated : Bool) :
    prohibitedConstruction true false false true supplyRelated protectionRelated ↔
      supplyRelated = false ∧ protectionRelated = false := by
  simp [prohibitedConstruction]
example : prohibitedConstruction true false false true false false := by simp [prohibitedConstruction]
example : ¬ prohibitedConstruction true false false true false true := by simp [prohibitedConstruction]
```

</details>

### [本溪市法治宣传教育条例](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80)

索引公布日 2024-04-22，施行日 2024-05-01。

> 第三条　法治宣传教育应当以习近平新时代中国特色社会主义思想为指导，坚持党的领导，贯彻新发展理念，践行社会主义核心价值观，坚持依法治国、依法执政、依法行政共同推进，坚持法治国家、法治政府、法治社会一体建设，健全完善党委领导、人大监督、政府实施、部门各负其责、全社会共同参与的法治宣传教育工作体制机制，促进法治宣传教育与道德教育、法治实践相结合，落实普法责任与加强部门协作相结合，围绕中心、服务大局，分类指导、突出重点，创新形式、注重实效。

[第 3 条 · 法治宣传教育工作体制 · 查看 Lean 形式化](本溪市法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法治宣传教育工作体制。建模人大监督与政府实施的分工 -/
inductive EducationActor where
  | legislature | government

inductive EducationRole where
  | supervision | implementation

def assignedRole : EducationActor → EducationRole → Bool
  | .legislature, .supervision | .government, .implementation => true
  | _, _ => false
theorem government_implements_legal_education : assignedRole .government .implementation = true := rfl
example : assignedRole .legislature .supervision = true := by decide
example : assignedRole .government .supervision = false := by decide
```

</details>

### [本溪市物业管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868)

国家库快照版本 4028abcc6127779301612859090b1868。

> 第三条　本条例所称物业管理，是指建设单位通过选聘物业服务企业，签订书面合同，进行前期物业管理；业主通过选聘物业服务企业或其他管理人，按照物业服务合同的约定，或者通过自助式物业管理、简单式物业管理等自主管理方式，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。

[第 3 条 · 建设单位的前期物业管理 · 查看 Lean 形式化](本溪市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位的前期物业管理。选聘物业服务企业及签订书面合同为本款列出的前期物业管理方式 -/
def developerInitialManagement (companySelected writtenContract : Bool) : Bool :=
  companySelected && writtenContract
theorem selection_without_written_contract_insufficient : developerInitialManagement true false = false := rfl
example : developerInitialManagement true true = true := by decide
example : developerInitialManagement true false = false := by decide
```

</details>

> 第四十七条　占用物业管理区域内公共部位或者其他场地设置车位的，其车位设置、管理、收费等事项由业主委员会根据业主大会的决定组织实施并向业主公示。场地使用费属于全体业主共有，但物业服务合同另有约定的除外。
> 在物业管理区域内停放车辆，应当服从物业服务企业管理人员的管理。不得占用消防通道、疏散通道和影响其他车辆和行人的正常通行。
> 违反前款规定的，由公安机关协助市物业行政主管部门予以查处。

[第 47 条 · 场地使用费归属 · 查看 Lean 形式化](本溪市物业管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场地使用费归属。本条车位场地使用费在合同没有另约时归全体业主共有 -/
def commonParkingSiteFee (coveredSite contractProvidesOtherwise : Bool) : Bool :=
  coveredSite && !contractProvidesOtherwise
theorem site_fee_common_without_contract_exception : commonParkingSiteFee true false = true := rfl
example : commonParkingSiteFee true false = true := by decide
example : commonParkingSiteFee true true = false := by decide
```

</details>

> 第五十三条　业主可以在管理规约中约定，物业共用部位、共用设施设备保修期满
> 或者属专项维修资金使用范围内的物业，发生下列情况时，物业服务企业应当配合业主委员会或业主先行组织维修、更新或者采取应急防范措施，所需费用经市、自治县物业行政主管部门核定后在专项维修资金中予以支付：
> （一）屋面防水损坏造成渗漏的；
> （二）电梯、消防、安防等共用设施设备存在严重安全隐患的；
> （三）楼体外墙墙面有脱落危险，危及人身安全的；
> （四）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身财产安全的；
> （五）其他危及公共安全和物业使用功能的紧急情况。

[第 53 条 · 屋面渗漏维修费用支付 · 查看 Lean 形式化](本溪市物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屋面渗漏维修费用支付。管理规约有约定且发生屋面防水损坏渗漏时，满足保修期满或资金范围条件并经主管部门核定，则从专项资金支付 -/
def roofRepairFundPayment (managementCovenant warrantyExpired inFundScope waterproofingLeak authorityVerified : Bool) : Bool :=
  managementCovenant && (warrantyExpired || inFundScope) && waterproofingLeak && authorityVerified
theorem expired_warranty_supports_verified_roof_repair_payment : roofRepairFundPayment true true false true true = true := rfl
example : roofRepairFundPayment true false true true true = true := by decide
example : roofRepairFundPayment true true false true false = false := by decide
```

</details>

### [本溪市生态立市条例](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07)

索引公布日 2020-04-07，施行日 2020-05-01。

> 第十七条　保护古树名木。普查古树和名木的资源总量、种类、分布状况、管护情况，建立技术档案，实行动态监测管理。
> 禁止任何单位、个人以任何理由、任何方式砍伐和擅自移植古树名木。

[第 17 条 · 第二款的砍伐与擅自移植禁令 · 查看 Lean 形式化](本溪市生态立市条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的砍伐与擅自移植禁令。对象须为古树或名木。砍伐命中本款禁令，移植另核是否擅自进行。未命中不表示已获许可。 -/
def treeBan (ancient famous cut transplanted unauthorized : Bool) : Bool :=
  (ancient || famous) && (cut || (transplanted && unauthorized))

theorem transplantRestriction (famous unauthorized : Bool) :
    treeBan true famous false true unauthorized = unauthorized := by
  simp [treeBan]

example : treeBan false true true false false = true := rfl
example : treeBan true false false true true = true := rfl
example : treeBan true false false true false = false := rfl
example : treeBan false false true true true = false := rfl
```

</details>

> 第十八条　对枫树、天女木兰等本地特色树种实施保护。

[第 18 条 · 本地特色树种范围 · 查看 Lean 形式化](本溪市生态立市条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本地特色树种范围。枫树、天女木兰等本地特色树种受到保护。 -/
inductive TreeCategory where
  | maple | magnoliaSieboldii | otherDistinctiveLocal | other
  deriving DecidableEq
def localTreeProtected (tree : TreeCategory) : Bool := tree != .other
theorem explicitTreeProtection :
    localTreeProtected .maple = true ∧ localTreeProtected .magnoliaSieboldii = true := by decide
example : localTreeProtected .otherDistinctiveLocal = true := by decide
example : localTreeProtected .other = false := by decide
```

</details>

> 第二十五条　整治河道，防洪排涝，合理布置生态绿化、人文景观、休闲娱乐等设施，保护河道历史风貌，维持河道的自然形态。
> 河道护岸整治应当采用自然、亲水、渗透等生态型的结构形式，发挥生态型护岸渗透自净、滞洪补枯、涵养水分等作用，避免水体与土壤及其生物环境相分离，保护和修复丰富的河流生态系统。

[第 25 条 · 第一款中河道整治的两项保护要求 · 查看 Lean 形式化](本溪市生态立市条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中河道整治的两项保护要求。已查明属于河道整治项目时，分别核对历史风貌保护和自然形态维持。防洪排涝、设施布置及第二款要求另核。 -/
def channelPreserved (works historic natural : Bool) : Bool :=
  !works || (historic && natural)

theorem historicAspectAloneInsufficient (historic : Bool) :
    channelPreserved true historic false = false := by
  simp [channelPreserved]

example : channelPreserved true true true = true := rfl
example : channelPreserved true true false = false := rfl
example : channelPreserved true false true = false := rfl
```

</details>

### [本溪市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a)

索引公布日 2022-05-13，施行日 2022-12-01。

> 第四条　生活垃圾分类管理遵循政府推动、全民参与、全程分类、属地负责、城乡统筹、因地制宜、简便易行的原则。

[第 4 条 · 分类管理原则 · 查看 Lean 形式化](本溪市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类管理原则。分类管理遵循属地负责、城乡统筹和全程分类等原则，此处合取三项。 -/
def sortingPrinciples (territorial urbanRural fullProcess : Bool) : Bool :=
  territorial && urbanRural && fullProcess
theorem fullProcessSortingRequired (t u : Bool) : sortingPrinciples t u false = false := by
  simp [sortingPrinciples]
example : sortingPrinciples true true true = true := by decide
example : sortingPrinciples true true false = false := by decide
```

</details>

> 第十一条　生活垃圾分为以下四类:
> （一）可回收物，是指未污染的适宜回收和资源利用的生活垃圾，主要包括纸类、塑料、玻璃、木材、金属和布料等;
> （二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废电池、废灯管、废油漆、废日用化学品和过期药品等；
> （三）厨余垃圾，是指易腐烂、含有有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等。主要包括食材废料、剩菜剩饭、骨头、菜根菜叶、果皮、废弃食用油脂等;
> （四）其他垃圾，是指除可回收物、有害垃圾和厨余垃圾外的生活垃圾。

[第 11 条 · 其他垃圾认定 · 查看 Lean 形式化](本溪市生活垃圾分类管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾认定。其他垃圾排除可回收物、有害垃圾与厨余垃圾三类。 -/
def otherWaste (recyclable hazardous foodWaste : Bool) : Bool :=
  !(recyclable || hazardous || foodWaste)
theorem foodWasteExcludedFromOther (r h : Bool) : otherWaste r h true = false := by
  simp [otherWaste]
example : otherWaste false false false = true := by decide
example : otherWaste false true false = false := by decide
```

</details>

> 第三十五条　任何单位和个人有权将违反生活垃圾分类管理规定的行为通过市民热线或者直接向相关部门投诉和举报，有关部门应当按照规定处理。

[第 35 条 · 投诉举报渠道及处理 · 查看 Lean 形式化](本溪市生活垃圾分类管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报渠道及处理。单位或个人可通过市民热线或直接向相关部门投诉举报分类管理违规行为，有关部门应依规处理。 -/
def qualifyingReport (organization individual violation hotline directToDepartment : Bool) : Bool :=
  (organization || individual) && violation && (hotline || directToDepartment)
theorem individualHotlineReportQualifies (o d : Bool) : qualifyingReport o true true true d = true := by
  simp [qualifyingReport]
example : qualifyingReport true false true false true = true := by decide
example : qualifyingReport false true true false false = false := by decide
```

</details>

### [本溪市电力设施保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8)

索引公布日 2020-10-15，施行日 2020-10-15。

> 第十条　电力设施产权人或者管理人应当履行下列职责，并接受相关部门和社会监督：
> （一）建立健全安全管理制度和内部治安保卫制度；
> （二）实施技术防范、设备防范、人员防范等保护措施；
> （三）定期对电力设施进行维护、检修和更新；
> （四）对危害电力设施安全的行为予以制止，并向有关部门报告。

[第 10 条 · 电力设施产权人或者管理人的行政职责 · 查看 Lean 形式化](本溪市电力设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电力设施产权人或者管理人的行政职责。抽取接受相关部门和社会监督、定期维护检修更新和向有关部门报告的职责。报告触发条件是出现危害设施安全的行为。 -/
def facilityAdministrativeDuties
    (acceptsDepartmentOversight acceptsPublicOversight periodicallyMaintains periodicallyInspects
      periodicallyUpdates harmfulConductOccurs reported : Bool) : Bool :=
  acceptsDepartmentOversight && acceptsPublicOversight && periodicallyMaintains &&
    periodicallyInspects && periodicallyUpdates && (!harmfulConductOccurs || reported)

theorem reportRequiredWhenHarmfulConductOccurs (department publicOversight maintenance inspection updates : Bool) :
    facilityAdministrativeDuties department publicOversight maintenance inspection updates true false = false := by
  simp [facilityAdministrativeDuties]

example : facilityAdministrativeDuties true true true true true false false = true := by decide
example : facilityAdministrativeDuties true false true true true true true = false := by decide
```

</details>

### [本溪市科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55)

索引公布日 2017-10-20，施行日 2017-10-20。

> 第六条　全市科学技术进步工作，在市人民政府的领导下，实行各级人民政府分级负责制。

[第 6 条 · 全条 · 查看 Lean 形式化](本溪市科学技术进步条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。分级负责制以市政府领导并由各级政府分级负责为条件。 -/
def tieredSystem (cityLeads : Bool) (responsibilityByLevel : List Bool) : Bool :=
  cityLeads && responsibilityByLevel.all id

theorem missingLevelDefeatsSystem (cityLeads : Bool) (remaining : List Bool) :
    tieredSystem cityLeads (false :: remaining) = false := by cases cityLeads <;> rfl

example : tieredSystem true [true, true] = true := rfl
example : tieredSystem false [true, true] = false := rfl
```

</details>

> 第七条　各级人民政府科学技术行政部门，是主管科学技术工作的职能部门，对本行政区域内科学技术进步工作实施协调、指导和综合管理。
> 政府其他行政部门，按政府规定的职责范围，负责有关的科学技术进步工作。

[第 7 条 · 全条 · 查看 Lean 形式化](本溪市科学技术进步条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。区分科技部门的属地综合管理与其他部门按规定职责处理有关工作。 -/
inductive ScienceAssignment where
  | coordinationGuidanceAndGeneralManagement | relatedWork
  deriving DecidableEq

def scienceAssignment (scienceDepartment ownTerritory inAssignedScope : Bool) :
    Option ScienceAssignment :=
  if scienceDepartment then
    if ownTerritory then some .coordinationGuidanceAndGeneralManagement else none
  else if inAssignedScope then some .relatedWork else none

theorem otherDepartmentOutsideAssignedScope (ownTerritory : Bool) :
    scienceAssignment false ownTerritory false = none := rfl

example : scienceAssignment true true false = some .coordinationGuidanceAndGeneralManagement := rfl
example : scienceAssignment false true true = some .relatedWork := rfl
example : scienceAssignment true false true = none := rfl
```

</details>

> 第十八条　市人民政府应选择采用高新技术改造传统产业的重大项目，对我市传统产业的关键工艺、关键设备进行改造，不断提高产品技术含量和质量，形成生产规模，增强市场竞争能力。

[第 18 条 · 全条 · 查看 Lean 形式化](本溪市科学技术进步条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市政府选择采用高新技术改造传统产业的重大项目，安排关键工艺和关键设备改造，并以条文列举的方向为目标。 -/
def projectSelection (major highTechTransformsTraditionalIndustry : Bool) : Bool :=
  major && highTechTransformsTraditionalIndustry

def coversKeyTargets (process equipment : Bool) : Bool :=
  process && equipment

inductive ModernizationGoal where
  | improvedProductTechnology | improvedProductQuality | productionScale | marketCompetitiveness
  deriving DecidableEq

def assignedModernizationGoals (cityGovernment major highTechTransformsTraditionalIndustry : Bool) :
    List ModernizationGoal :=
  if cityGovernment && projectSelection major highTechTransformsTraditionalIndustry then
    [.improvedProductTechnology, .improvedProductQuality, .productionScale, .marketCompetitiveness]
  else []

theorem keyEquipmentRequired (process : Bool) :
    coversKeyTargets process false = false := by cases process <;> rfl

example : (projectSelection true true && coversKeyTargets true true) = true := rfl
example : (projectSelection false true && coversKeyTargets true true) = false := rfl

example : ModernizationGoal.productionScale ∈ assignedModernizationGoals true true true := by decide
example : ModernizationGoal.productionScale ∉ assignedModernizationGoals false true true := by decide
```

</details>

> 第二十八条　各级人民政府应鼓励科研单位、大专院校和企业承担国家、省和市的科学技术计划项目，在项目完成鉴定后，经市科学技术行政部门批准，可以从项目完成后的结余经费中，提取一定数额奖励项目承担人员。

[第 28 条 · 计划项目结余经费奖励 · 查看 Lean 形式化](本溪市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划项目结余经费奖励。科研单位、大专院校和企业承担的国家、省或市科技计划项目完成鉴定后，经市科技行政部门批准，可从结余经费提取一定数额奖励项目承担人员。 -/
def rewardFromProjectBalance
    (coveredProjectAndEntity appraisalCompleted cityApproved : Bool)
    (amount remainingFunds : Nat) : Prop :=
  coveredProjectAndEntity = true ∧ appraisalCompleted = true ∧ cityApproved = true ∧
    0 < amount ∧ amount ≤ remainingFunds

theorem projectRewardRequiresMunicipalApproval
    (coveredProjectAndEntity appraisalCompleted cityApproved : Bool)
    (amount remainingFunds : Nat)
    (permitted : rewardFromProjectBalance coveredProjectAndEntity appraisalCompleted
      cityApproved amount remainingFunds) : cityApproved = true :=
  permitted.2.2.1

example : rewardFromProjectBalance true true true 2 3 := by
  unfold rewardFromProjectBalance
  decide
example : ¬ rewardFromProjectBalance true true false 2 3 := by
  unfold rewardFromProjectBalance
  decide
example : ¬ rewardFromProjectBalance true true true 4 3 := by
  unfold rewardFromProjectBalance
  decide
```

</details>

> 第三十条　各银行和其他金融机构，应当调剂资金，每年从贷款总规模中划出一定比例作为科学技术开发贷款。省级以上科学技术项目贷款规模下达到市后，优先于其他项目给予安排；市级科学技术贷款项目由市科学技术行政部门统一提出并与有关金融机构共同审定。

[第 30 条 · 科技项目贷款安排和审定 · 查看 Lean 形式化](本溪市科学技术进步条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技项目贷款安排和审定。省级以上科技项目贷款规模下达到市后优先安排，市级科技贷款项目由市科技行政部门统一提出并与有关金融机构共同审定。 -/
def priorityForHigherLevelLoan (provincialOrHigher quotaAllocatedToCity : Bool) : Bool :=
  provincialOrHigher && quotaAllocatedToCity

def cityLoanProcedure (unifiedSubmissionByCityDepartment jointReview : Bool) : Bool :=
  unifiedSubmissionByCityDepartment && jointReview

theorem cityLoanProcedureNeedsJointReview (submitted : Bool) :
    cityLoanProcedure submitted false = false := by simp [cityLoanProcedure]

example : priorityForHigherLevelLoan true true = true := by decide
example : priorityForHigherLevelLoan true false = false := by decide
example : cityLoanProcedure true true = true := by decide
example : cityLoanProcedure true false = false := by decide
```

</details>

> 第三十四条　各级人民政府和企事业单位应创造条件，提高科学技术工作者的社会地位，改善其工作、学习和生活条件，发挥其业务专长，保障其合法权益不受侵犯。

[第 34 条 · 全条 · 查看 Lean 形式化](本溪市科学技术进步条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。各级政府、企业和事业单位应为科技工作者创造条文列举的条件并保障权益。 -/
inductive ResponsibleEntity where
  | governmentAtAnyLevel | enterprise | publicInstitution | other
  deriving DecidableEq

inductive WorkerSupport where
  | socialStatus | workStudyAndLifeConditions | useExpertise | protectLawfulRights
  deriving DecidableEq

def requiredSupport (entity : ResponsibleEntity) (scienceWorker : Bool) : List WorkerSupport :=
  match entity, scienceWorker with
  | .other, _ | _, false => []
  | _, true => [.socialStatus, .workStudyAndLifeConditions, .useExpertise, .protectLawfulRights]

theorem institutionMustProtectRights :
    WorkerSupport.protectLawfulRights ∈ requiredSupport .publicInstitution true := by decide

example : WorkerSupport.useExpertise ∈ requiredSupport .enterprise true := by decide
example : WorkerSupport.protectLawfulRights ∉ requiredSupport .governmentAtAnyLevel false := by decide
```

</details>

> 第四十四条　违反财经制度，挪用、克扣、截留各级科学技术经费的，由主管机关责令限期归还。情节轻微的由其主管部门给予行政处分；情节严重的，对责任人员处以三个月以下基本工资总额的罚款；构成犯罪的，由司法机关追究责任人的刑事责任。

[第 44 条 · 科技经费违规处理 · 查看 Lean 形式化](本溪市科学技术进步条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技经费违规处理。违反财经制度挪用、克扣或截留科技经费的，主管机关责令限期归还。严重情节下对责任人员的罚款以三个月基本工资总额为上限。 -/
def returnOrder (financialRulesViolated misappropriated withheld retained : Bool) : Bool :=
  financialRulesViolated && (misappropriated || withheld || retained)

def seriousViolationFine (coveredViolation serious responsible : Bool)
    (fine threeMonthBasicPay : Nat) : Prop :=
  coveredViolation = true ∧ serious = true ∧ responsible = true ∧
    0 < fine ∧ fine ≤ threeMonthBasicPay

theorem seriousViolationFineWithinThreeMonthTotal (violation serious responsible : Bool)
    (fine threeMonthBasicPay : Nat)
    (covered : seriousViolationFine violation serious responsible fine threeMonthBasicPay) :
    fine ≤ threeMonthBasicPay :=
  covered.2.2.2.2

example : returnOrder true false true false = true := by decide
example : returnOrder false true false false = false := by decide
example : seriousViolationFine true true true 30 30 := by
  unfold seriousViolationFine
  decide
example : ¬ seriousViolationFine true true true 31 30 := by
  unfold seriousViolationFine
  decide
```

</details>

### [本溪市绿色矿山建设条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa)

索引公布日 2021-04-12，施行日 2021-05-01。

> 第一条　为了促进矿业经济绿色发展，提高矿产资源利用效率，实施绿色矿山建设。根据《中华人民共和国矿产资源法》、《辽宁省地质环境保护条例》、《辽宁省矿山综合治理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](本溪市绿色矿山建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举绿色发展的三个目的 -/
inductive PolicyGoal where
  | greenGrowth | resourceEfficiency | greenMineConstruction | priceControl

def statedGoal : PolicyGoal → Bool
  | .greenGrowth | .resourceEfficiency | .greenMineConstruction => true
  | .priceControl => false
theorem efficiency_is_stated_goal : statedGoal .resourceEfficiency = true := rfl
example : statedGoal .greenGrowth = true := by decide
example : statedGoal .priceControl = false := by decide
```

</details>

> 第二条　绿色矿山建设，应坚持生态优先、协调发展，示范先行、逐步达标，矿业经济与矿山环境共同发展原则。

[第 2 条 · 建设原则 · 查看 Lean 形式化](本溪市绿色矿山建设条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设原则。选取示范先行与逐步达标两项 -/
def stagedCompliance (demonstrationFirst gradualCompliance : Bool) : Bool :=
  demonstrationFirst && gradualCompliance
theorem demonstration_alone_insufficient : stagedCompliance true false = false := rfl
example : stagedCompliance true true = true := by decide
example : stagedCompliance true false = false := by decide
```

</details>

> 第十一条　采矿权人在矿产资源开发时，按照绿色开发、节约集约、技术创新的要求，应当选择国家鼓励、支持和推广的自动化、信息化和智能化开采技术和工艺，提高生产装备和现代化管理水平。

[第 11 条 · 开发技术选择 · 查看 Lean 形式化](本溪市绿色矿山建设条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发技术选择。采矿权人开发时适用技术选择要求 -/
def owesTechnologySelection (miningRightHolder developingResources : Bool) : Bool :=
  miningRightHolder && developingResources
theorem selection_applies_during_development : owesTechnologySelection true true = true := rfl
example : owesTechnologySelection true true = true := by decide
example : owesTechnologySelection true false = false := by decide
```

</details>

> 第十八条　矿山地质环境保护，坚持预防为主、防治结合，谁开发谁保护、谁破坏谁治理、谁投资谁受益的原则。

[第 18 条 · 开发者的保护责任 · 查看 Lean 形式化](本溪市绿色矿山建设条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发者的保护责任。保护责任随开发行为归于开发者 -/
def protectionAndRestorationDuties (performedDevelopment causedDamage : Bool) : Bool × Bool :=
  (performedDevelopment, causedDamage)
theorem developer_owes_protection : protectionAndRestorationDuties true false = (true, false) := rfl
example : protectionAndRestorationDuties true false = (true, false) := by decide
example : protectionAndRestorationDuties false true = (false, true) := by decide
```

</details>

> 第三十条　绿色矿山企业应主动接受社会监督，建立重大环境、健康、安全和社会风险事件投诉回应机制，及时受理并回应所在地民众、社会团体和其他利益相关者的诉求，树立良好企业形象。

[第 30 条 · 投诉受理与回应 · 查看 Lean 形式化](本溪市绿色矿山建设条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉受理与回应。企业应及时受理并回应诉求 -/
def timelyComplaintHandling (acceptedInTime answeredInTime : Bool) : Bool :=
  acceptedInTime && answeredInTime
theorem acceptance_without_response_insufficient : timelyComplaintHandling true false = false := rfl
example : timelyComplaintHandling true true = true := by decide
example : timelyComplaintHandling true false = false := by decide
```

</details>

> 第三十二条　违反本条例规定，对于未按照规定提取、使用矿山地质环境治理修复基金及未按照矿山地质环境保护与土地复垦方案完成修复治理任务的采矿权人，应当列入矿业权人异常名录，责令其限期整改。

[第 32 条 · 并存违规的处理 · 查看 Lean 形式化](本溪市绿色矿山建设条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 并存违规的处理。同时取得基金不合规与修复治理任务未完成的事实时列入异常名录并责令限期整改 -/
def measuresForJointFailures (fundNoncompliant restorationIncomplete : Bool) : Option (Bool × Bool) :=
  if fundNoncompliant && restorationIncomplete then some (true, true) else none
theorem joint_failures_trigger_both_actions : measuresForJointFailures true true = some (true, true) := rfl
example : measuresForJointFailures true true = some (true, true) := by decide
example : measuresForJointFailures false false = none := by decide
```

</details>

> 第三十五条　本条例自2021年5月1日起施行。
> - 3 -
> - 15 -

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](本溪市绿色矿山建设条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用年月日整数比较档案施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedGreenMineStart (yyyymmdd : Nat) : Bool := decide (20210501 ≤ yyyymmdd)
theorem day_before_green_mine_start : reachedGreenMineStart 20210430 = false := by decide
example : reachedGreenMineStart 20210501 = true := by decide
example : reachedGreenMineStart 20210430 = false := by decide
```

</details>

### [本溪市观音阁水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205)

索引公布日 2020-05-21，施行日 2020-06-05。

> 第三条　本条例适用于本溪市境域内观音阁水库饮用水水源（以下简称水源）保护及相关管理工作。

[第 3 条 · 地域及事项 · 查看 Lean 形式化](本溪市观音阁水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项。本溪市境内的观音阁水库饮用水水源保护及相关管理工作适用本条例。 -/
def inScope (inCity atReservoir protection relatedManagement : Bool) : Bool :=
  inCity && atReservoir && (protection || relatedManagement)
theorem outsideCityExcluded (r p m : Bool) : inScope false r p m = false := by
  rfl
example : inScope true true false true = true := by decide
example : inScope true false true false = false := by decide
```

</details>

> 第二十七条　饮用水水源保护区和准保护区内的乡（镇）人民政府负责制定乡（镇）水源保护管理办法和应急预案；在饮用水水源准保护区内建设规范化公共厕所，配套生活垃圾收集转运设备，并完成清洁化改造；对饮用水水源保护区内的隔离防护设施、界碑、宣传牌等基础设施进行日常管护；开展饮用水水源二级保护区和准保护区的日常巡查；引导和督促村民委员会结合当地实际，在村规民约中规定村民保护饮用水水源的义务，落实保护措施。
> 乡（镇）人民政府遇有下列情况，应当及时向上一级人民政府或者有关部门报告：
> （一）发现饮用水水源保护区内的标志标牌、界碑、隔离网等基础防护设施损坏或者被破坏的；
> （二）发现饮用水水源保护区内违规建设或者开发的；
> （三）水质受到污染，可能影响饮用水安全的；
> （四）发现本条例规定的违法行为，需要调查处理的。

[第 27 条 · 乡镇报告义务 · 查看 Lean 形式化](本溪市观音阁水库饮用水水源保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇报告义务。保护区或准保护区内的乡镇发现条列情形之一时，应及时向上一级政府或有关部门报告。 -/
def mustReport (coveredTown damagedFacilities illegalDevelopment unsafePollution violationNeedingInvestigation : Bool) : Bool :=
  coveredTown && (damagedFacilities || illegalDevelopment || unsafePollution || violationNeedingInvestigation)
theorem developmentTriggersReport (d p v : Bool) : mustReport true d true p v = true := by
  simp [mustReport]
example : mustReport true false false true false = true := by decide
example : mustReport true false false false false = false := by decide
```

</details>

> 第三十七条　生态环境、水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不按本条例规定采取饮用水水源保护措施；发现违法行为或者接到对违法行为举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法依规给予处理、处分。

[第 37 条 · 直接责任人员处理 · 查看 Lean 形式化](本溪市观音阁水库饮用水水源保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员处理。有监督管理权的部门发现违法行为或接到举报后不予查处，对直接责任人员依法依规处理或处分。 -/
def triggersAccountability (supervisory skippedMeasures foundViolation receivedReport pursuedViolation otherFailure : Bool) : Bool :=
  supervisory && (skippedMeasures || ((foundViolation || receivedReport) && !pursuedViolation) || otherFailure)
theorem ignoredReportTriggersAccountability (m f o : Bool) : triggersAccountability true m f true false o = true := by
  simp [triggersAccountability]
example : triggersAccountability true false false true false false = true := by decide
example : triggersAccountability true false false true true false = false := by decide
```

</details>

### [本溪市野生鱼类保护条例](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9)

索引公布日 2023-01-03，施行日 2023-04-01。

> 第一条　为保护野生鱼类资源，维护生态平衡和生物多样性，根据《中华人民共和国渔业法》《辽宁省渔业管理条例》等法律法规，结合我市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](本溪市野生鱼类保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举鱼类资源、生态平衡和生物多样性三项目的 -/
inductive FishPolicyGoal where
  | fishResources | ecologicalBalance | biodiversity | transportation

def fishPolicyGoal : FishPolicyGoal → Bool
  | .fishResources | .ecologicalBalance | .biodiversity => true
  | .transportation => false
theorem ecological_balance_is_stated_goal : fishPolicyGoal .ecologicalBalance = true := rfl
example : fishPolicyGoal .biodiversity = true := by decide
example : fishPolicyGoal .transportation = false := by decide
```

</details>

> 第七条　任何组织和个人都有权向有关部门举报或控告违反本条例行为，有关部门应当及时依法处理。

[第 7 条 · 违法行为的举报或控告 · 查看 Lean 形式化](本溪市野生鱼类保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为的举报或控告。任何组织和个人均可通过这两种渠道向有关部门反映违反本条例的行为 -/
inductive Reporter where
  | organization | individual

inductive ReportChannel where
  | report | accusation | unrelated

def authorizedChannel (_ : Reporter) (channel : ReportChannel) (aboutViolation : Bool) : Bool :=
  match channel with
  | .report | .accusation => if aboutViolation then true else false
  | .unrelated => false
theorem individual_may_file_accusation : authorizedChannel .individual .accusation true = true := rfl
example : authorizedChannel .organization .report true = true := by decide
example : authorizedChannel .individual .accusation false = false := by decide
```

</details>

> 第十条　进行水下爆破、勘探、施工作业，对渔业资源有严重影响的，作业单位应当事先同县级以上人民政府渔业行政主管部门协商，采取措施，防止或者减少对野生鱼类的损害；造成野生鱼类资源损失的，由县级以上人民政府责令赔偿。

[第 10 条 · 县级以上政府责令赔偿 · 查看 Lean 形式化](本溪市野生鱼类保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府责令赔偿。对本条所涉作业导致的野生鱼类资源损失设置责令赔偿条件 -/
def compensationOrder (coveredOperation wildFishResourceLoss : Bool) : Bool :=
  coveredOperation && wildFishResourceLoss
theorem covered_loss_triggers_compensation_order : compensationOrder true true = true := rfl
example : compensationOrder true true = true := by decide
example : compensationOrder true false = false := by decide
```

</details>

> 第十三条　禁止下列危害野生鱼类的行为:
> （一）使用炸鱼、毒鱼、电鱼等破坏性方法以及他禁用的捕捞方法进行捕捞；
> （二）使用禁用的渔具；
> （三）使用小于最小网目尺寸的网具进行捕捞；
> （四）捕捞的渔获物中幼鱼超过规定的比例；
> （五）在禁渔区或禁渔期内销售非法捕捞的渔获物；
> （六）制造、销售禁用的渔具；
> （七）在天然水域内投放杂交物种、转基因物种、外来物种及其他不符合生态要求的水生生物物种；
> （八）其他危害野生鱼类的行为。

[第 13 条 · 禁渔区或禁渔期销售非法渔获物 · 查看 Lean 形式化](本溪市野生鱼类保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁渔区或禁渔期销售非法渔获物。建模第五项所列销售禁令 -/
def saleProhibited (illegalCatch closedArea closedSeason : Bool) : Bool :=
  illegalCatch && (closedArea || closedSeason)
theorem closed_season_suffices_for_sale_prohibition : saleProhibited true false true = true := rfl
example : saleProhibited true true false = true := by decide
example : saleProhibited false true true = false := by decide
```

</details>

### [本溪市非税收入管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2)

索引公布日 2017-10-20，施行日 2017-10-20。

> 第四条　市、自治县、区人民政府财政部门是本级财政非税收入的主管部门，市财政部门所属的非税收入管理机构负责本级财政非税收入管理的具体工作，并对自治县、区的非税收入管理工作进行监督指导。

[第 4 条 · 财政主管部门 · 查看 Lean 形式化](本溪市非税收入管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政主管部门。市、自治县、区政府财政部门主管本级财政非税收入。 -/
def isCompetent (financeDepartment city autonomousCounty district sameLevel : Bool) : Bool :=
  financeDepartment && (city || autonomousCounty || district) && sameLevel
theorem districtFinanceDepartmentCompetent (c a : Bool) : isCompetent true c a true true = true := by
  simp [isCompetent]
example : isCompetent true true false false true = true := by decide
example : isCompetent true true false false false = false := by decide
```

</details>

> 第八条　非税收入由法律、法规、规章规定的部门、单位征收；法律、法规、规章未规定征收部门、单位的，由本级财政非税收入管理机构直接征收，或者委托有关部门、单位征收。

[第 8 条 · 征收主体递补 · 查看 Lean 形式化](本溪市非税收入管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收主体递补。法律、法规和规章未规定征收部门或单位时，本级财政非税收入管理机构可以直接征收或委托征收。 -/
def fallbackCollector (statutoryCollector sameLevelManager collectsDirectly entrustsCollection : Bool) : Bool :=
  !statutoryCollector && sameLevelManager && (collectsDirectly || entrustsCollection)
theorem designatedCollectorPrecludesFallback (m d e : Bool) : fallbackCollector true m d e = false := by
  rfl
example : fallbackCollector false true false true = true := by decide
example : fallbackCollector false false true false = false := by decide
```

</details>

> 第十三条　非税收入实行收缴分离制度,禁止执收单位当场收取现款,法律、法规、规章另有规定的除外。非税收入收缴管理的具体办法另行制定

[第 13 条 · 收缴分离与现款例外 · 查看 Lean 形式化](本溪市非税收入管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收缴分离与现款例外。禁止执收单位当场收取现款，法律、法规或规章另有规定时除外。 -/
def cashCollectionProhibited (collectingUnit takesCashOnSite legalException : Bool) : Bool :=
  collectingUnit && takesCashOnSite && !legalException
theorem legalExceptionRemovesCashBan (u c : Bool) : cashCollectionProhibited u c true = false := by
  simp [cashCollectionProhibited]
example : cashCollectionProhibited true true false = true := by decide
example : cashCollectionProhibited true false false = false := by decide
```

</details>

> 第二十八条　 执收单位及其工作人员违反本条例规定，有下列行为之一的，由有关部门责令改正，补收应当收取的款项；限期退还违法所得；对单位给予警告或者通报批评。由所在单位或上级主管部门依法对直接负责的主管人员和其他直接责任人员给予警告、记过或者记大过处分；情节严重的，给予降级或者撤职处分；构成犯罪的，依法追究刑事责任：
> （一）违法设定非税收入项目或者擅自改变非税收入范围、标准、对象和期限的；
> （二）违反规定权限或者法定程序缓征、减征、免征非税收入的；
> （三）违反规定下达或者变相下达罚没指标的；
> （四）执收单位擅自开设非税收入过渡账户的；
> （五）隐匿、转移、截留、滞留、坐支、挪用、私分非税收入的；
> （六）将非税收入直接或者变相上解上级主管部门或拨付其下属单位的；
> （七）将非税收入款项存入非税收入财政专户以外账户的；
> （八）未按照规定实行非税收入收缴（罚缴）分离的；
> （九）违反法律、法规、规章当场收取非税收入资金的；
> （十）违反非税收入收费项目、收费标准规定的其他行为。

[第 28 条 · 擅设过渡账户的责令改正 · 查看 Lean 形式化](本溪市非税收入管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅设过渡账户的责令改正。执收单位擅自开设非税收入过渡账户时，由有关部门责令改正。 -/
def accountCorrectionRequired (collectingUnit openedTransitionAccount authorized : Bool) : Bool :=
  collectingUnit && openedTransitionAccount && !authorized
theorem unauthorizedAccountRequiresCorrection : accountCorrectionRequired true true false = true := by
  rfl
example : accountCorrectionRequired true true false = true := by decide
example : accountCorrectionRequired true true true = false := by decide
```

</details>

### [本溪湖工业遗产群保护条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f)

索引公布日 2021-04-12，施行日 2021-05-01。

> 第五条　市文化旅游部门为本溪湖工业遗产群保护管理机构，承担本溪湖工业遗产群的普查认定、制定实施保护利用规划、组织科学研究和对外宣传等文物保护职能。

[第 5 条 · 全条 · 查看 Lean 形式化](本溪湖工业遗产群保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市文旅部门承担条文列举的文保职能。 -/
inductive Department where
  | municipalCultureTourism | other
  deriving DecidableEq

inductive ProtectionTask where
  | surveyAndIdentification | protectionUsePlanning | researchOrganization | publicOutreach
  deriving DecidableEq

def assignedProtectionFunction (department : Department) (task : ProtectionTask) : Bool :=
  match department, task with
  | .municipalCultureTourism, .surveyAndIdentification
  | .municipalCultureTourism, .protectionUsePlanning
  | .municipalCultureTourism, .researchOrganization
  | .municipalCultureTourism, .publicOutreach => true
  | .other, _ => false

theorem researchIsProtectionFunction :
    assignedProtectionFunction .municipalCultureTourism .researchOrganization = true := rfl

example : assignedProtectionFunction .municipalCultureTourism .publicOutreach = true := rfl
example : assignedProtectionFunction .other .publicOutreach = false := rfl
```

</details>

> 第八条　本溪湖工业遗产群所有权人、使用人为本溪湖工业遗产群的保护责任主体，承担日常维护和管理职责，接受和配合本溪湖工业遗产群保护管理机构的协调、指导和监督。

[第 8 条 · 全条 · 查看 Lean 形式化](本溪湖工业遗产群保护条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。所有权人、使用人均承担日常维护管理并配合保护管理机构。 -/
structure HeritageDuties where
  routineMaintenanceAndManagement : Bool
  acceptAndCooperateWithCoordinationGuidanceSupervision : Bool
  deriving DecidableEq

def heritageDuties (owner user : Bool) : HeritageDuties :=
  if owner || user then ⟨true, true⟩ else ⟨false, false⟩

theorem userHasProtectionDuties (owner : Bool) :
    heritageDuties owner true = ⟨true, true⟩ := by cases owner <;> rfl

example : heritageDuties true false = ⟨true, true⟩ := rfl
example : heritageDuties false false = ⟨false, false⟩ := rfl
```

</details>

> 第二十三条　本溪湖工业遗产群展示工程应当按照相关程序报批，用于展示服务的工程和绿化设计，除应当符合本溪湖工业遗产保护利用规划外，还应当与本溪湖工业遗产群文物本体、风格、内涵及其环境相协调，不得影响本溪湖工业遗产群文物原状和历史环境。

[第 23 条 · 展示服务工程和绿化设计 · 查看 Lean 形式化](本溪湖工业遗产群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 展示服务工程和绿化设计。展示工程依程序报批；展示服务工程和绿化设计须符合规划、与遗产及环境相协调，并保持文物原状和历史环境。 -/
def displayRequirements (submitted plan coordinated original historicEnvironment : Bool) : Prop :=
  submitted = true ∧ plan = true ∧ coordinated = true ∧ original = true ∧ historicEnvironment = true
theorem displayDesignPreservesHeritage (original historicEnvironment : Bool) :
    displayRequirements true true true original historicEnvironment ↔
      original = true ∧ historicEnvironment = true := by
  simp [displayRequirements]
example : displayRequirements true true true true true := by simp [displayRequirements]
example : ¬ displayRequirements true true true true false := by simp [displayRequirements]
```

</details>

> 第二十八条　违反本条例第十五条规定，擅自修缮、改造工业遗产建筑的，由本溪湖工业遗产群保护管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施;逾期不恢复原状或者不采取其他补救措施的，本溪湖工业遗产群保护管理机构可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担。

[第 28 条 · 擅自修缮改造后的代为补救 · 查看 Lean 形式化](本溪湖工业遗产群保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自修缮改造后的代为补救。擅自修缮、改造者在补救期限届满后仍未恢复原状或采取其他补救措施的，管理机构可以指定有能力的单位代为处理。 -/
def mayAppointRemedy (unauthorized deadlineElapsed restored otherwiseRemedied capable : Bool) : Prop :=
  unauthorized = true ∧ deadlineElapsed = true ∧ restored = false ∧
    otherwiseRemedied = false ∧ capable = true
theorem substituteRemedyAfterDeadline (deadlineElapsed capable : Bool) :
    mayAppointRemedy true deadlineElapsed false false capable ↔
      deadlineElapsed = true ∧ capable = true := by
  simp [mayAppointRemedy]
example : mayAppointRemedy true true false false true := by simp [mayAppointRemedy]
example : ¬ mayAppointRemedy true false false false true := by simp [mayAppointRemedy]
```

</details>

> 第三十三条　人民法院、人民检察院、公安机关和市场监督管理等部门对依法没收的可移动工业遗产，应当登记造册，妥善保管，结案后依法移交本溪湖工业遗产群保护利用管理机构。

[第 33 条 · 依法没收的可移动工业遗产 · 查看 Lean 形式化](本溪湖工业遗产群保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法没收的可移动工业遗产。法定机关须登记、妥善保管依法没收的可移动工业遗产，结案后依法移交。 -/
def requiresCustody (competent lawfullyConfiscated movable : Bool) : Prop :=
  competent = true ∧ lawfullyConfiscated = true ∧ movable = true
def requiresTransfer (competent lawfullyConfiscated movable caseClosed : Bool) : Prop :=
  requiresCustody competent lawfullyConfiscated movable ∧ caseClosed = true
theorem confiscatedHeritageTransferAfterClosure (competent lawfullyConfiscated movable : Bool) :
    requiresTransfer competent lawfullyConfiscated movable true ↔
      requiresCustody competent lawfullyConfiscated movable := by
  simp [requiresTransfer]
example : requiresTransfer true true true true := by simp [requiresTransfer, requiresCustody]
example : ¬ requiresTransfer true true true false := by simp [requiresTransfer, requiresCustody]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [本溪市中心城区山体保护条例](原文/本溪市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 清单义务适用](条文补录2001.lean#L27) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 9 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [11](本溪市中心城区山体保护条例.lean#L11) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 18 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 24 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 25 条 · 责令事项核对](条文补录2601.lean#L12) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 倍数罚款](条文补录101.lean#L13) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 29 条 · 限期指令核对](条文补录2601.lean#L26) · [第 30 条 · 责任转致核对](条文补录3301.lean#L12) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 32 条 · 何时开始施行](条文补录14202.lean#L28) |
| [本溪市公共场所禁止吸烟规定](原文/本溪市公共场所禁止吸烟规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f) | 13 | [第 1 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [4](本溪市公共场所禁止吸烟规定.lean#L11) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L36) · [第 8 条 · 罚款区间](数值规则.lean#L25) · [9](本溪市公共场所禁止吸烟规定.lean#L39) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 11 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 何时开始施行](条文补录14202.lean#L42) |
| [本溪市制定地方性法规程序规定](原文/本溪市制定地方性法规程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L40) · [第 17 条 · 条件许可行为](条文补录901.lean#L51) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L54) · [21](本溪市制定地方性法规程序规定.lean#L11) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 25 条 · 阶段义务](条文补录501.lean#L41) · [第 26 条 · 听取职责核对](条文补录2801.lean#L26) · [第 27 条 · 可选行为记录](条文补录9901.lean#L31) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 30 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 31 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 32 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 33 条 · 过半数](条文补录101.lean#L53) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 35 条 · 办理管理主体](条文补录2201.lean#L25) · [第 36 条 · 并列行为核对](条文补录2301.lean#L12) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [38](本溪市制定地方性法规程序规定.lean#L37) · [第 39 条 · 条件义务](条文补录401.lean#L67) · [第 40 条 · 何时开始施行](条文补录14202.lean#L56) |
| [本溪市城市供热管理条例](原文/本溪市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L95) · [第 3 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 4 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 5 条 · 禁止事项正反记录核对](条文补录9701.lean#L32) · [第 6 条 · 义务](行为规范001.lean#L130) · [第 7 条 · 报告报送要求](条文补录2401.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 日数余量](条文补录001.lean#L106) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 11 条 · 期限余量](数值规则.lean#L55) · [第 12 条 · 签署事项核对](条文补录3001.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L134) · [14](本溪市城市供热管理条例.lean#L11) · [第 15 条 · 条件许可行为](条文补录901.lean#L64) · [第 16 条 · 义务](行为规范001.lean#L138) · [第 17 条 · 办理管理主体](条文补录2201.lean#L64) · [第 18 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 22 条 · 分项禁止](条文补录301.lean#L111) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 会同办理](条文补录1201.lean#L39) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L142) · [第 28 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 32 条 · 罚款区间](条文补录001.lean#L120) · [第 33 条 · 限期指令核对](条文补录2601.lean#L40) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 36 条 · 何时开始施行](条文补录14202.lean#L87) |
| [本溪市城市公共交通条例](原文/本溪市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491) | 46 | [第 1 条 · 制定目的与本地前提核对](条文补录14203.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 义务](行为规范001.lean#L149) · [第 6 条 · 鼓励事项](条文补录1501.lean#L68) · [第 7 条 · 义务](行为规范001.lean#L153) · [第 8 条 · 分句条件义务](条文补录601.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L157) · [第 10 条 · 义务](行为规范001.lean#L161) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 办理管理主体](条文补录2201.lean#L77) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 14 条 · 义务](行为规范001.lean#L165) · [第 15 条 · 规定要求核对](条文补录1401.lean#L52) · [第 16 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 17 条 · 义务](行为规范001.lean#L169) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 可选办理方式](条文补录3101.lean#L54) · [第 20 条 · 义务](行为规范001.lean#L173) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 22 条 · 全部条件](条文补录001.lean#L133) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [25](本溪市城市公共交通条例.lean#L11) · [第 26 条 · 必经手续要求](条文补录3501.lean#L13) · [第 27 条 · 提前量](条文补录101.lean#L91) · [第 28 条 · 及时办理](条文补录1201.lean#L52) · [第 29 条 · 阶段义务](条文补录501.lean#L93) · [第 30 条 · 提前量](条文补录101.lean#L104) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 32 条 · 分项义务](条文补录301.lean#L134) · [第 33 条 · 分项义务](条文补录301.lean#L154) · [第 34 条 · 分项义务](条文补录301.lean#L175) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 37 条 · 日数余量](条文补录001.lean#L152) · [第 38 条 · 任一情形](条文补录001.lean#L166) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 40 条 · 罚款区间](数值规则.lean#L69) · [41](本溪市城市公共交通条例.lean#L32) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 43 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 44 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 45 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 46 条 · 何时开始施行](条文补录14202.lean#L101) |
| [本溪市城市房产管理条例](原文/本溪市城市房产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 普遍禁止](条文补录701.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L207) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 7 条 · 日数余量](条文补录001.lean#L266) · [第 8 条 · 分句条件义务](条文补录601.lean#L53) · [第 9 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 11 条 · 任一情形](条文补录001.lean#L284) · [第 12 条 · 任一情形](条文补录001.lean#L303) · [第 13 条 · 工作日数余量](条文补录001.lean#L321) · [第 14 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 17 条 · 禁止](行为规范001.lean#L211) · [第 18 条 · 如实提供](条文补录1201.lean#L78) · [第 19 条 · 登记备案要求](条文补录2401.lean#L24) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [22](本溪市城市房产管理条例.lean#L11) · [第 23 条 · 任一情形](条文补录001.lean#L334) · [第 24 条 · 期限余量](数值规则.lean#L98) · [第 25 条 · 条件禁令分支核对](条文补录3701.lean#L96) · [第 26 条 · 义务](行为规范001.lean#L215) · [第 27 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 28 条 · 办理程度核对](条文补录2501.lean#L39) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 分句条件义务](条文补录601.lean#L79) · [32](本溪市城市房产管理条例.lean#L59) · [第 33 条 · 主体许可行为](条文补录901.lean#L77) · [第 34 条 · 普遍禁止](条文补录701.lean#L27) · [第 35 条 · 义务](行为规范001.lean#L219) · [第 36 条 · 办理依据核对](条文补录3801.lean#L26) · [第 37 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 38 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 39 条 · 列举情形之一](条文补录301.lean#L199) · [第 40 条 · 普遍禁止](条文补录701.lean#L40) · [第 41 条 · 分项禁止](条文补录301.lean#L219) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 43 条 · 责令事项核对](条文补录2601.lean#L54) · [第 44 条 · 罚款区间](条文补录001.lean#L351) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 47 条 · 何时开始施行](条文补录14202.lean#L135) |
| [本溪市城市房屋室内装饰装修管理条例](原文/本溪市城市房屋室内装饰装修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L12) · [第 4 条 · 鼓励事项](条文补录1501.lean#L82) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 8 条 · 公示公开要求](条文补录2401.lean#L37) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 13 条 · 期限余量](数值规则.lean#L112) · [第 14 条 · 数量上限](条文补录101.lean#L132) · [第 15 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L226) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [18](本溪市城市房屋室内装饰装修管理条例.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L250) · [第 20 条 · 禁止行为](条文补录001.lean#L370) · [第 21 条 · 并列行为核对](条文补录2301.lean#L54) · [第 22 条 · 义务](行为规范001.lean#L230) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 25 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 28 条 · 并列行为核对](条文补录2301.lean#L68) · [第 29 条 · 禁止行为](条文补录001.lean#L392) · [第 30 条 · 日数余量](条文补录001.lean#L410) · [第 31 条 · 逐项可选行为核对](条文补录7901.lean#L28) · [第 32 条 · 责令事项核对](条文补录2601.lean#L68) · [第 33 条 · 倍数罚款](条文补录101.lean#L143) · [第 34 条 · 罚款区间](条文补录001.lean#L425) · [第 35 条 · 罚款区间](条文补录001.lean#L438) · [第 36 条 · 责令事项核对](条文补录2601.lean#L82) · [第 37 条 · 罚款区间](条文补录001.lean#L453) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 39 条 · 罚款区间](条文补录001.lean#L466) · [第 40 条 · 责令事项核对](条文补录2601.lean#L96) · [第 41 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 45 条 · 何时开始施行](条文补录14202.lean#L152) |
| [本溪市城市机动车停放管理条例](原文/本溪市城市机动车停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L237) · [第 6 条 · 义务](行为规范001.lean#L241) · [第 7 条 · 义务](行为规范001.lean#L245) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L119) · [第 10 条 · 义务](行为规范001.lean#L249) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [12](本溪市城市机动车停放管理条例.lean#L11) · [第 13 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 15 条 · 可选办理方式](条文补录3101.lean#L68) · [第 16 条 · 期限余量](数值规则.lean#L133) · [第 17 条 · 条件禁止](条文补录401.lean#L132) · [第 18 条 · 任一情形](条文补录001.lean#L479) · [第 19 条 · 分句条件义务](条文补录601.lean#L105) · [第 20 条 · 分句条件义务](条文补录601.lean#L118) · [21](本溪市城市机动车停放管理条例.lean#L82) · [第 22 条 · 提前量](条文补录101.lean#L157) · [第 23 条 · 分项义务](条文补录301.lean#L269) · [第 24 条 · 条件许可行为](条文补录901.lean#L90) · [25](本溪市城市机动车停放管理条例.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 27 条 · 制定编制主体](条文补录2201.lean#L103) · [第 28 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 29 条 · 义务](行为规范001.lean#L253) · [30](本溪市城市机动车停放管理条例.lean#L46) · [第 31 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 32 条 · 条件义务](条文补录401.lean#L145) · [第 33 条 · 数量上限](条文补录101.lean#L168) · [第 34 条 · 禁止行为](条文补录001.lean#L495) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 36 条 · 罚款区间](条文补录001.lean#L514) · [第 37 条 · 罚款区间](条文补录001.lean#L527) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 39 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 40 条 · 条件义务](条文补录401.lean#L158) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 42 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 43 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 44 条 · 何时开始施行](条文补录001.lean#L540) |
| [本溪市城市规划管理条例](原文/本溪市城市规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 6 条 · 规划方案核对](条文补录1401.lean#L91) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 9 条 · 组织活动](条文补录1701.lean#L38) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 11 条 · 办理管理主体](条文补录2201.lean#L116) · [第 12 条 · 会同分工核对](条文补录4401.lean#L12) · [第 13 条 · 办理管理主体](条文补录2201.lean#L129) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 17 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 18 条 · 必经手续要求](条文补录3501.lean#L27) · [第 19 条 · 普遍禁止](条文补录701.lean#L53) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 21 条 · 并列原则核对](条文补录1401.lean#L104) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 23 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [24](本溪市城市规划管理条例.lean#L52) · [第 25 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L145) · [第 28 条 · 分句条件义务](条文补录601.lean#L131) · [第 29 条 · 期限余量](数值规则.lean#L166) · [30](本溪市城市规划管理条例.lean#L11) · [第 31 条 · 数量上限](条文补录101.lean#L218) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 33 条 · 相邻行为分别核对禁止与权利](条文补录17701.lean#L12) · [第 34 条 · 必经手续要求](条文补录3501.lean#L41) · [第 35 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 36 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 37 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 39 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L48) · [第 40 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [41](本溪市城市规划管理条例.lean#L28) · [第 42 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L120) · [第 43 条 · 数量上限](条文补录101.lean#L231) · [第 44 条 · 未经批准等前提的核验](条文补录29201.lean#L26) · [第 45 条 · 决定审批主体](条文补录2201.lean#L142) · [第 46 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 48 条 · 任一情形](条文补录001.lean#L594) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 50 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 51 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 53 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 54 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L26) · [第 55 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 58 条 · 何时开始施行](条文补录14202.lean#L180) |
| [本溪市太子河景区管理条例](原文/本溪市太子河景区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 决定审批主体](条文补录2201.lean#L155) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 10 条 · 条件义务](条文补录401.lean#L184) · [第 11 条 · 义务](行为规范001.lean#L275) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 13 条 · 主体许可行为](条文补录901.lean#L103) · [第 14 条 · 义务](行为规范001.lean#L279) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 19 条 · 禁止行为](条文补录001.lean#L610) · [第 20 条 · 罚款区间](数值规则.lean#L186) · [第 21 条 · 罚款区间](条文补录001.lean#L634) · [22](本溪市太子河景区管理条例.lean#L11) · [第 23 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 26 条 · 何时开始施行](条文补录14202.lean#L197) |
| [本溪市安全生产条例](原文/本溪市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14205.lean#L28) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 9 条 · 并列三项任务](条文补录1101.lean#L65) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [11](本溪市安全生产条例.lean#L11) · [第 12 条 · 义务与禁止](条文补录601.lean#L157) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 义务](行为规范001.lean#L286) · [第 15 条 · 适用语境与禁止行为](条文补录14205.lean#L45) · [第 16 条 · 分项义务](条文补录301.lean#L287) · [第 17 条 · 并列义务](条文补录401.lean#L210) · [第 18 条 · 义务](行为规范001.lean#L290) · [第 19 条 · 禁止行为](条文补录001.lean#L653) · [第 20 条 · 首项核对办理要求](条文补录17501.lean#L54) · [21](本溪市安全生产条例.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L294) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 24 条 · 条件义务](条文补录401.lean#L223) · [第 25 条 · 并列三项任务](条文补录1101.lean#L78) · [第 26 条 · 并列四项任务](条文补录1101.lean#L91) · [第 27 条 · 义务](行为规范001.lean#L298) · [第 28 条 · 阶段义务](条文补录501.lean#L158) · [第 29 条 · 阶段义务](条文补录501.lean#L171) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 31 条 · 条件禁止](条文补录401.lean#L236) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 33 条 · 日数余量](条文补录001.lean#L673) · [第 34 条 · 周期办理](条文补录1201.lean#L130) · [第 35 条 · 罚款区间](数值规则.lean#L201) · [第 36 条 · 条件许可行为](条文补录901.lean#L116) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 38 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 39 条 · 何时开始施行](条文补录23801.lean#L14) |
| [本溪市市政设施管理条例](原文/本溪市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L356) · [第 8 条 · 条件义务](条文补录401.lean#L249) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 10 条 · 义务](行为规范001.lean#L360) · [第 11 条 · 标准规范核对](条文补录1401.lean#L117) · [第 12 条 · 日数余量](条文补录001.lean#L728) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L197) · [第 15 条 · 立即办理](条文补录1201.lean#L143) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 19 条 · 分项禁止](条文补录301.lean#L323) · [第 20 条 · 并列义务](条文补录401.lean#L262) · [第 21 条 · 数量上限](条文补录101.lean#L266) · [第 22 条 · 条件义务](条文补录401.lean#L275) · [23](本溪市市政设施管理条例.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L288) · [第 25 条 · 符合要求核对](条文补录3801.lean#L54) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 27 条 · 条件义务](条文补录401.lean#L301) · [第 28 条 · 清单禁止适用](条文补录2001.lean#L83) · [第 29 条 · 分项义务](条文补录301.lean#L351) · [第 30 条 · 标准规范核对](条文补录1401.lean#L130) · [第 31 条 · 阶段义务](条文补录501.lean#L210) · [第 32 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 33 条 · 并列行为核对](条文补录2301.lean#L82) · [第 34 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 35 条 · 阶段义务](条文补录501.lean#L223) · [第 36 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 37 条 · 罚款区间](数值规则.lean#L227) · [第 38 条 · 罚款区间](条文补录001.lean#L742) · [第 39 条 · 罚款上限](条文补录101.lean#L279) · [第 40 条 · 罚款上限](条文补录101.lean#L290) · [第 41 条 · 责令事项及前提核对](条文补录14201.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L764) · [第 43 条 · 责令事项及前提核对](条文补录14201.lean#L29) · [第 44 条 · 处罚条件及认定核对](条文补录14201.lean#L47) · [第 45 条 · 罚款上限](条文补录101.lean#L301) · [第 46 条 · 罚款上限](条文补录101.lean#L312) · [第 47 条 · 罚款区间](条文补录001.lean#L777) · [第 48 条 · 条件义务](条文补录401.lean#L314) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 50 条 · 条件许可行为](条文补录901.lean#L129) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 52 条 · 何时开始施行](条文补录14202.lean#L225) |
| [本溪市文明行为促进条例](原文/本溪市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L368) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 并列主体的行为义务](条文补录14806.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L367) · [第 8 条 · 单项禁止记录核对](条文补录14802.lean#L12) · [第 9 条 · 首项核对政策支持](条文补录17501.lean#L75) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 11 条 · 义务](行为规范001.lean#L371) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 15 条 · 清单义务适用](条文补录2001.lean#L97) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [17](本溪市文明行为促进条例.lean#L11) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L168) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 20 条 · 并列义务](条文补录401.lean#L327) · [第 21 条 · 办理程度核对](条文补录2501.lean#L78) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 23 条 · 义务](行为规范001.lean#L375) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 26 条 · 明示选择分句的行使与保留](条文补录30201.lean#L9) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [28](本溪市文明行为促进条例.lean#L27) · [第 29 条 · 法律法规转致](条文补录1001.lean#L260) · [第 30 条 · 条件许可行为](条文补录901.lean#L142) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 32 条 · 何时开始施行](条文补录001.lean#L795) |
| [本溪市枫树保护条例](原文/本溪市枫树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [4](本溪市枫树保护条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [9](本溪市枫树保护条例.lean#L23) · [第 10 条 · 规定要求核对](条文补录1401.lean#L143) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 14 条 · 周期办理](条文补录1201.lean#L156) · [第 15 条 · 分句条件义务](条文补录601.lean#L196) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [17](本溪市枫树保护条例.lean#L38) · [第 18 条 · 罚款区间](条文补录001.lean#L808) · [第 19 条 · 罚款区间](数值规则.lean#L241) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L273) · [21](本溪市枫树保护条例.lean#L50) · [第 22 条 · 何时开始施行](条文补录001.lean#L825) |
| [本溪市森林资源流转条例](原文/本溪市森林资源流转条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 排除适用与事项核对](条文补录8501.lean#L151) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 清单义务适用](条文补录2001.lean#L111) · [第 6 条 · 两项禁止](条文补录601.lean#L209) · [第 7 条 · 数量上限](条文补录101.lean#L323) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 10 条 · 分句条件义务](条文补录601.lean#L222) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 15 条 · 日数余量](条文补录001.lean#L838) · [第 16 条 · 期限余量](数值规则.lean#L257) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L165) · [18](本溪市森林资源流转条例.lean#L11) · [第 19 条 · 直接负责事项](条文补录801.lean#L161) · [第 20 条 · 限期指令核对](条文补录2601.lean#L152) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 22 条 · 本项后果与明列前提下的赔偿和致损归属核对](条文补录19301.lean#L10) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 24 条 · 何时开始施行](条文补录14202.lean#L239) |
| [本溪市森林采伐更新管理条例](原文/本溪市森林采伐更新管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 5 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L382) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [9](本溪市森林采伐更新管理条例.lean#L11) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 11 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 12 条 · 期限余量](数值规则.lean#L271) · [第 13 条 · 任一情形](条文补录001.lean#L859) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 15 条 · 义务](行为规范001.lean#L386) · [第 16 条 · 分句条件义务](条文补录601.lean#L235) · [17](本溪市森林采伐更新管理条例.lean#L53) · [第 18 条 · 比例下限](条文补录101.lean#L337) · [第 19 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 21 条 · 组织职责核对](条文补录2801.lean#L65) · [第 22 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 23 条 · 倍数罚款](条文补录101.lean#L353) · [第 24 条 · 任一情形](条文补录001.lean#L878) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 26 条 · 何时开始施行](条文补录001.lean#L894) |
| [本溪市残疾人保障条例](原文/本溪市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 各级预算列入核对](条文补录12101.lean#L11) · [第 6 条 · 普遍禁止](条文补录701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [9](本溪市残疾人保障条例.lean#L11) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 13 条 · 会同办理](条文补录1201.lean#L169) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 17 条 · 免费办理](条文补录1201.lean#L182) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 20 条 · 义务](行为规范001.lean#L27) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 22 条 · 可选办理方式](条文补录3101.lean#L110) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 26 条 · 义务](行为规范001.lean#L31) · [第 27 条 · 义务](行为规范001.lean#L35) · [第 28 条 · 分项义务](条文补录301.lean#L385) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 31 条 · 鼓励事项](条文补录1501.lean#L124) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 33 条 · 义务](行为规范001.lean#L39) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 35 条 · 义务](行为规范001.lean#L43) · [第 36 条 · 义务](行为规范001.lean#L47) · [第 37 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L51) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 41 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 42 条 · 何时开始施行](条文补录14202.lean#L253) |
| [本溪市殡葬管理条例](原文/本溪市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L406) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 5 条 · 并列原则核对](条文补录1401.lean#L156) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L236) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L199) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 12 条 · 数量上限](条文补录101.lean#L367) · [13](本溪市殡葬管理条例.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 15 条 · 办理管理主体](条文补录2201.lean#L168) · [第 16 条 · 可选事项正反记录核对](条文补录9701.lean#L172) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 18 条 · 及时办理](条文补录1201.lean#L208) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L233) · [第 22 条 · 书面方式](条文补录1201.lean#L221) · [第 23 条 · 条件义务](条文补录401.lean#L340) · [第 24 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [25](本溪市殡葬管理条例.lean#L66) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 27 条 · 逐项履行和适用性核对](条文补录7901.lean#L44) · [第 28 条 · 鼓励和支持措施的记录](条文补录21101.lean#L69) · [第 29 条 · 条件义务](条文补录401.lean#L353) · [30](本溪市殡葬管理条例.lean#L39) · [第 31 条 · 条件禁止](条文补录401.lean#L366) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 34 条 · 禁止](行为规范001.lean#L393) · [第 35 条 · 全部条件](条文补录001.lean#L907) · [第 36 条 · 会同分工核对](条文补录4401.lean#L28) · [第 37 条 · 逐项履行和适用性核对](条文补录7901.lean#L60) · [第 38 条 · 限期指令核对](条文补录2601.lean#L166) · [第 39 条 · 倍数罚款](条文补录101.lean#L378) · [第 40 条 · 倍数罚款](条文补录101.lean#L392) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 42 条 · 条件许可行为](条文补录901.lean#L155) · [第 43 条 · 任一情形](条文补录001.lean#L926) · [第 44 条 · 倍数罚款](条文补录101.lean#L406) · [第 45 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [47](本溪市殡葬管理条例.lean#L80) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 50 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L79) · [第 51 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 52 条 · 何时开始施行](条文补录001.lean#L942) |
| [本溪市气象灾害防御条例](原文/本溪市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 6 条 · 义务](行为规范001.lean#L400) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 8 条 · 鼓励事项](条文补录1501.lean#L152) · [第 9 条 · 组织职责核对](条文补录2801.lean#L78) · [第 10 条 · 分项义务](条文补录301.lean#L422) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L90) · [12](本溪市气象灾害防御条例.lean#L11) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 14 条 · 期限余量](数值规则.lean#L284) · [第 15 条 · 普遍禁止](条文补录701.lean#L105) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 17 条 · 规定要求核对](条文补录1401.lean#L169) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [21](本溪市气象灾害防御条例.lean#L26) · [第 22 条 · 直接负责事项](条文补录801.lean#L206) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 25 条 · 及时办理](条文补录1201.lean#L234) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 27 条 · 及时办理](条文补录1201.lean#L247) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 29 条 · 分句条件义务](条文补录601.lean#L248) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 33 条 · 罚款上限](条文补录101.lean#L420) · [第 34 条 · 罚款区间](条文补录001.lean#L955) · [第 35 条 · 罚款区间](条文补录001.lean#L971) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 37 条 · 何时开始施行](条文补录14202.lean#L267) |
| [本溪市水利工程管理条例](原文/本溪市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L445) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 职责分工事项](条文补录801.lean#L221) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 阶段义务](条文补录501.lean#L249) · [第 7 条 · 规划方案核对](条文补录1401.lean#L195) · [第 8 条 · 组织实施主体](条文补录2201.lean#L181) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [10](本溪市水利工程管理条例.lean#L11) · [第 11 条 · 并列义务](条文补录401.lean#L379) · [第 12 条 · 阶段义务](条文补录501.lean#L262) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 15 条 · 阶段义务](条文补录501.lean#L275) · [第 16 条 · 周期办理](条文补录1201.lean#L273) · [第 17 条 · 并列两项任务](条文补录1101.lean#L182) · [18](本溪市水利工程管理条例.lean#L26) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L338) · [21](施行日期.lean#L1) |
| [本溪市水污染防治条例](原文/本溪市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L463) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 7 条 · 义务](行为规范001.lean#L407) · [第 8 条 · 义务](行为规范001.lean#L411) · [第 9 条 · 义务](行为规范001.lean#L415) · [第 10 条 · 协调关系核对](条文补录2701.lean#L90) · [第 11 条 · 同句分段核对可选行为与义务](条文补录14204.lean#L12) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 14 条 · 规定要求核对](条文补录1401.lean#L208) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 18 条 · 条件许可行为](条文补录901.lean#L168) · [第 19 条 · 普遍禁止](条文补录701.lean#L131) · [第 20 条 · 条件义务](条文补录401.lean#L392) · [第 21 条 · 义务](行为规范001.lean#L419) · [第 22 条 · 列举情形之一](条文补录301.lean#L479) · [第 23 条 · 制定编制主体](条文补录2201.lean#L194) · [24](本溪市水污染防治条例.lean#L11) · [25](本溪市水污染防治条例.lean#L24) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 27 条 · 办理程度核对](条文补录2501.lean#L104) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 30 条 · 条件义务](条文补录401.lean#L405) · [第 31 条 · 公示公开要求](条文补录2401.lean#L63) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 33 条 · 义务](行为规范001.lean#L423) · [第 34 条 · 并列两项任务](条文补录1101.lean#L195) · [第 35 条 · 并列四项任务](条文补录1101.lean#L208) · [第 36 条 · 普遍禁止](条文补录701.lean#L144) · [第 37 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 38 条 · 按项核对明列禁止](条文补录9301.lean#L216) · [第 39 条 · 直接负责事项](条文补录801.lean#L236) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 43 条 · 义务](行为规范001.lean#L427) · [第 44 条 · 条件义务](条文补录401.lean#L418) · [第 45 条 · 限期指令核对](条文补录2601.lean#L180) · [第 46 条 · 倍数罚款](条文补录101.lean#L435) · [第 47 条 · 罚款区间](条文补录001.lean#L987) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 49 条 · 罚款区间](数值规则.lean#L299) · [第 50 条 · 罚款区间](条文补录001.lean#L1000) · [第 51 条 · 倍数罚款](条文补录101.lean#L450) · [第 52 条 · 罚款区间](条文补录001.lean#L1013) · [第 53 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 54 条 · 限期指令核对](条文补录2601.lean#L194) · [第 55 条 · 罚款区间](条文补录001.lean#L1029) · [第 56 条 · 罚款区间](条文补录001.lean#L1045) · [第 57 条 · 罚款区间](条文补录001.lean#L1058) · [第 58 条 · 罚款区间](条文补录001.lean#L1071) · [第 59 条 · 罚款区间](条文补录001.lean#L1084) · [第 60 条 · 限期指令核对](条文补录2601.lean#L208) · [第 61 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 63 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 64 条 · 何时开始施行](条文补录14202.lean#L281) |
| [本溪市法治宣传教育条例](原文/本溪市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L499) · [3](本溪市法治宣传教育条例.lean#L11) · [第 4 条 · 职责清单中适用项目的记录](条文补录12801.lean#L46) · [第 5 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 7 条 · 层级职责核对](条文补录4701.lean#L43) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 9 条 · 义务](行为规范001.lean#L58) · [第 10 条 · 义务](行为规范001.lean#L62) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 13 条 · 鼓励事项](条文补录1501.lean#L166) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 15 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 16 条 · 鼓励事项](条文补录1501.lean#L180) · [第 17 条 · 层级履行核对](条文补录4701.lean#L58) · [第 18 条 · 层级履行核对](条文补录4701.lean#L73) · [第 19 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 20 条 · 何时开始施行](条文补录14202.lean#L295) |
| [本溪市物业管理条例](原文/本溪市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L515) · [3](本溪市物业管理条例.lean#L11) · [第 4 条 · 促进职责核对](条文补录2801.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 7 条 · 条件下的两项禁止](条文补录601.lean#L261) · [第 8 条 · 并列行为核对](条文补录2301.lean#L96) · [第 9 条 · 全部条件](条文补录001.lean#L1098) · [第 10 条 · 阶段义务](条文补录501.lean#L288) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 13 条 · 日数余量](条文补录001.lean#L1122) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 15 条 · 条件禁止](条文补录401.lean#L431) · [第 16 条 · 义务](行为规范001.lean#L434) · [第 17 条 · 日数余量](条文补录001.lean#L1136) · [第 18 条 · 按项核对权利行使](条文补录9301.lean#L233) · [第 19 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 20 条 · 择一事由和适用性核对](条文补录7901.lean#L79) · [第 21 条 · 期限余量](数值规则.lean#L312) · [第 22 条 · 清单义务适用](条文补录2001.lean#L125) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 24 条 · 日数余量](条文补录001.lean#L1157) · [第 25 条 · 周期办理](条文补录1201.lean#L286) · [第 26 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 30 条 · 依规办理核对](条文补录3801.lean#L96) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 32 条 · 义务与禁止](条文补录601.lean#L287) · [第 33 条 · 日数余量](条文补录001.lean#L1177) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 35 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 36 条 · 阶段义务](条文补录501.lean#L301) · [第 37 条 · 条件义务](条文补录401.lean#L444) · [第 38 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 39 条 · 义务](行为规范001.lean#L438) · [第 40 条 · 并列两项任务](条文补录1101.lean#L221) · [第 41 条 · 日数余量](条文补录001.lean#L1200) · [第 42 条 · 禁止行为](条文补录001.lean#L1214) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 45 条 · 条件下的义务与禁止](条文补录601.lean#L326) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L299) · [47](本溪市物业管理条例.lean#L22) · [第 48 条 · 义务](行为规范001.lean#L442) · [第 49 条 · 阶段义务](条文补录501.lean#L314) · [第 50 条 · 办理管理主体](条文补录2201.lean#L207) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 52 条 · 制定编制主体](条文补录2201.lean#L220) · [53](本溪市物业管理条例.lean#L35) · [第 54 条 · 及时办理](条文补录1201.lean#L299) · [第 55 条 · 分句条件义务](条文补录601.lean#L339) · [第 56 条 · 罚款区间](条文补录001.lean#L1236) · [第 57 条 · 罚款区间](条文补录001.lean#L1253) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 59 条 · 罚款区间](条文补录001.lean#L1275) · [第 60 条 · 责令事项核对](条文补录2601.lean#L222) · [第 61 条 · 分句条件义务](条文补录601.lean#L352) · [第 62 条 · 条件许可行为](条文补录901.lean#L181) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 64 条 · 何时开始施行](条文补录14202.lean#L309) |
| [本溪市生态立市条例](原文/本溪市生态立市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L531) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 5 条 · 分项义务](条文补录301.lean#L547) · [第 6 条 · 符合要求核对](条文补录3801.lean#L110) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 8 条 · 直接负责事项](条文补录801.lean#L266) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 10 条 · 分项义务](条文补录301.lean#L566) · [第 11 条 · 分项义务](条文补录301.lean#L586) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 14 条 · 分项义务](条文补录301.lean#L606) · [第 15 条 · 分项义务](条文补录301.lean#L629) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L312) · [17](本溪市生态立市条例.lean#L11) · [18](本溪市生态立市条例.lean#L56) · [第 19 条 · 分项义务](条文补录301.lean#L648) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 22 条 · 规定要求核对](条文补录1401.lean#L221) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L325) · [25](本溪市生态立市条例.lean#L29) · [第 26 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 34 条 · 鼓励事项](条文补录1501.lean#L194) · [第 35 条 · 鼓励事项](条文补录1501.lean#L208) · [第 36 条 · 按项核对政策支持](条文补录9301.lean#L250) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 41 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 42 条 · 鼓励事项](条文补录1501.lean#L222) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 45 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 46 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 47 条 · 开展活动](条文补录1701.lean#L90) · [第 48 条 · 逐年办理](条文补录1201.lean#L312) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 50 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 51 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 52 条 · 本级或同级预算列入核对](条文补录12101.lean#L27) · [第 53 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 54 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 56 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 57 条 · 法律法规转致](条文补录1001.lean#L390) · [第 58 条 · 义务](行为规范001.lean#L69) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 60 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 62 条 · 义务](行为规范001.lean#L73) · [第 63 条 · 何时开始施行](条文补录14202.lean#L326) |
| [本溪市生活垃圾分类管理条例](原文/本溪市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L667) · [第 3 条 · 依指定依据办理](条文补录1201.lean#L325) · [4](本溪市生活垃圾分类管理条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L449) · [第 6 条 · 直接负责事项](条文补录801.lean#L281) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 9 条 · 条件义务](条文补录401.lean#L457) · [第 10 条 · 禁止](行为规范001.lean#L453) · [11](本溪市生活垃圾分类管理条例.lean#L23) · [第 12 条 · 义务](行为规范001.lean#L457) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L267) · [第 15 条 · 清单义务适用](条文补录2001.lean#L139) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 17 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 18 条 · 分项义务](条文补录301.lean#L683) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 22 条 · 村居委员会职责](条文补录701.lean#L170) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 24 条 · 并列两项任务](条文补录1101.lean#L234) · [第 25 条 · 办理程度核对](条文补录2501.lean#L156) · [第 26 条 · 条件义务](条文补录401.lean#L470) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 29 条 · 加强工作](条文补录1701.lean#L103) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 34 条 · 义务](行为规范001.lean#L461) · [35](本溪市生活垃圾分类管理条例.lean#L39) · [第 36 条 · 责任转致核对](条文补录3301.lean#L54) · [第 37 条 · 罚款区间](条文补录001.lean#L1294) · [第 38 条 · 罚款区间](条文补录001.lean#L1307) · [第 39 条 · 罚款区间](数值规则.lean#L326) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 41 条 · 何时开始施行](条文补录001.lean#L1320) |
| [本溪市电力设施保护条例](原文/本溪市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L702) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 并列两项任务](条文补录1101.lean#L247) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 6 条 · 普遍禁止](条文补录701.lean#L183) · [第 7 条 · 组织开展活动](条文补录1701.lean#L116) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L468) · [10](本溪市电力设施保护条例.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L260) · [第 12 条 · 转引依据与办理记录](条文补录14804.lean#L10) · [第 13 条 · 普遍禁止](条文补录701.lean#L196) · [第 14 条 · 禁止行为](条文补录001.lean#L1333) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 17 条 · 事前履责分支核对](条文补录3701.lean#L194) · [第 18 条 · 日数余量](条文补录001.lean#L1354) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 20 条 · 阶段义务](条文补录501.lean#L327) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L340) · [第 23 条 · 义务](行为规范001.lean#L472) · [第 24 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 25 条 · 罚款区间](数值规则.lean#L339) · [第 26 条 · 同版引条前件](条文补录10201.lean#L12) · [第 27 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 29 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L113) · [第 30 条 · 何时开始施行](条文补录14401.lean#L14) |
| [本溪市科学技术进步条例](原文/本溪市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L195) · [6](本溪市科学技术进步条例.lean#L96) · [7](本溪市科学技术进步条例.lean#L110) · [第 8 条 · 组织实施主体](条文补录2201.lean#L233) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 支持事项](条文补录1501.lean#L236) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 16 条 · 鼓励和支持措施的记录](条文补录21101.lean#L164) · [第 17 条 · 鼓励和支持措施的记录](条文补录21101.lean#L183) · [18](本溪市科学技术进步条例.lean#L133) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 20 条 · 直接负责事项](条文补录801.lean#L296) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 26 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [28](本溪市科学技术进步条例.lean#L11) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [30](本溪市科学技术进步条例.lean#L39) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L223) · [34](本溪市科学技术进步条例.lean#L163) · [第 35 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 37 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L43) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 40 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 42 条 · 处分对象及认定核对](条文补录13701.lean#L155) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [44](本溪市科学技术进步条例.lean#L58) · [第 45 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 46 条 · 赔偿和致损归属核对](条文补录13701.lean#L173) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 48 条 · 何时开始施行](条文补录14202.lean#L340) |
| [本溪市绿色矿山建设条例](原文/本溪市绿色矿山建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa) | 35 | [1](本溪市绿色矿山建设条例.lean#L11) · [2](本溪市绿色矿山建设条例.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L734) · [第 4 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 5 条 · 标准规范核对](条文补录1401.lean#L234) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 7 条 · 职责分工事项](条文补录801.lean#L326) · [第 8 条 · 义务](行为规范001.lean#L479) · [第 9 条 · 分句条件义务](条文补录601.lean#L391) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L168) · [11](本溪市绿色矿山建设条例.lean#L37) · [第 12 条 · 明示途径核对](条文补录2701.lean#L129) · [第 13 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 14 条 · 义务](行为规范001.lean#L483) · [第 15 条 · 义务](行为规范001.lean#L487) · [第 16 条 · 义务](行为规范001.lean#L491) · [第 17 条 · 鼓励事项](条文补录1501.lean#L292) · [18](本溪市绿色矿山建设条例.lean#L48) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L222) · [第 20 条 · 义务](行为规范001.lean#L495) · [第 21 条 · 义务](行为规范001.lean#L499) · [第 22 条 · 义务](行为规范001.lean#L503) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 24 条 · 标准规范核对](条文补录1401.lean#L247) · [第 25 条 · 义务](行为规范001.lean#L507) · [第 26 条 · 义务](行为规范001.lean#L511) · [第 27 条 · 义务](行为规范001.lean#L515) · [第 28 条 · 任一情形](条文补录001.lean#L1388) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [30](本溪市绿色矿山建设条例.lean#L59) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [32](本溪市绿色矿山建设条例.lean#L70) · [第 33 条 · 罚款区间](数值规则.lean#L352) · [第 34 条 · 罚款上限](条文补录101.lean#L464) · [35](本溪市绿色矿山建设条例.lean#L81) |
| [本溪市观音阁水库饮用水水源保护条例](原文/本溪市观音阁水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [3](本溪市观音阁水库饮用水水源保护条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L235) · [第 5 条 · 层级履行核对](条文补录4701.lean#L103) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 7 条 · 普遍禁止](条文补录701.lean#L248) · [第 8 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L164) · [第 9 条 · 禁止行为](条文补录001.lean#L1407) · [第 10 条 · 禁止行为](条文补录001.lean#L1430) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 12 条 · 分句条件义务](条文补录601.lean#L404) · [第 13 条 · 制定编制主体](条文补录2201.lean#L246) · [第 14 条 · 加强工作](条文补录1701.lean#L129) · [第 15 条 · 义务](行为规范001.lean#L522) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 18 条 · 分句条件义务](条文补录601.lean#L417) · [第 19 条 · 直接负责事项](条文补录801.lean#L341) · [第 20 条 · 直接负责事项](条文补录801.lean#L356) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 23 条 · 直接负责事项](条文补录801.lean#L371) · [第 24 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 25 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 26 条 · 办理程度核对](条文补录2501.lean#L169) · [27](本溪市观音阁水库饮用水水源保护条例.lean#L23) · [第 28 条 · 分项义务](条文补录301.lean#L750) · [第 29 条 · 立即办理](条文补录1201.lean#L364) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 32 条 · 罚款区间](条文补录001.lean#L1450) · [第 33 条 · 罚款区间](数值规则.lean#L365) · [第 34 条 · 罚款区间](条文补录001.lean#L1463) · [第 35 条 · 罚款上限](条文补录101.lean#L475) · [第 36 条 · 罚款区间](条文补录001.lean#L1479) · [37](本溪市观音阁水库饮用水水源保护条例.lean#L40) · [第 38 条 · 何时开始施行](条文补录14401.lean#L28) |
| [本溪市野生鱼类保护条例](原文/本溪市野生鱼类保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9) | 18 | [1](本溪市野生鱼类保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 职责分工事项](条文补录801.lean#L386) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [7](本溪市野生鱼类保护条例.lean#L26) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L236) · [10](本溪市野生鱼类保护条例.lean#L45) · [第 11 条 · 加强工作](条文补录1701.lean#L142) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L338) · [13](本溪市野生鱼类保护条例.lean#L56) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 15 条 · 罚款上限](条文补录101.lean#L488) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 17 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 18 条 · 何时开始施行](条文补录001.lean#L1492) |
| [本溪市非税收入管理条例](原文/本溪市非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L769) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [4](本溪市非税收入管理条例.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 7 条 · 社会公开](条文补录1201.lean#L377) · [8](本溪市非税收入管理条例.lean#L23) · [第 9 条 · 义务](行为规范001.lean#L529) · [第 10 条 · 义务与禁止](条文补录601.lean#L430) · [第 11 条 · 义务](行为规范001.lean#L533) · [第 12 条 · 义务与禁止](条文补录601.lean#L443) · [13](本溪市非税收入管理条例.lean#L35) · [第 14 条 · 义务](行为规范001.lean#L537) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 17 条 · 工作日数余量](条文补录001.lean#L1505) · [第 18 条 · 义务](行为规范001.lean#L541) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 20 条 · 禁止行为与对象同案核对](条文补录7601.lean#L364) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 22 条 · 禁止行为](条文补录001.lean#L1519) · [第 23 条 · 机构身份与应办事项记录](条文补录14805.lean#L10) · [第 24 条 · 义务](行为规范001.lean#L545) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 26 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 27 条 · 同版引条前件](条文补录10201.lean#L30) · [28](本溪市非税收入管理条例.lean#L47) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 30 条 · 罚款区间](数值规则.lean#L378) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 32 条 · 何时开始施行](条文补录14401.lean#L42) |
| [本溪湖工业遗产群保护条例](原文/本溪湖工业遗产群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f) | 34 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 4 条 · 义务](行为规范001.lean#L552) · [5](本溪湖工业遗产群保护条例.lean#L66) · [第 6 条 · 职责分工事项](条文补录801.lean#L401) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [8](本溪湖工业遗产群保护条例.lean#L93) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 义务](行为规范001.lean#L556) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L142) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 15 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 17 条 · 义务](行为规范001.lean#L560) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L174) · [第 19 条 · 符合要求核对](条文补录3801.lean#L124) · [第 20 条 · 通知告知要求](条文补录2401.lean#L76) · [第 21 条 · 义务限定核对·行为方式](条文补录10001.lean#L96) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [23](本溪湖工业遗产群保护条例.lean#L11) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 26 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [28](本溪湖工业遗产群保护条例.lean#L25) · [第 29 条 · 罚款区间](数值规则.lean#L395) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 32 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [33](本溪湖工业遗产群保护条例.lean#L40) · [第 34 条 · 何时开始施行](条文补录14202.lean#L357) |
| [本溪市中小企业促进条例](原文/本溪市中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 办理程度核对](条文补录2501.lean#L13) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 并列三项任务](条文补录1101.lean#L13) · [第 18 条 · 条件许可行为](条文补录901.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 并列两项任务](条文补录1101.lean#L26) · [第 22 条 · 支持事项](条文补录1501.lean#L26) · [第 23 条 · 支持事项](条文补录1501.lean#L40) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 25 条 · 义务](行为规范001.lean#L80) · [第 26 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 义务](行为规范001.lean#L84) · [第 30 条 · 并列两项任务](条文补录1101.lean#L39) · [第 31 条 · 义务](行为规范001.lean#L88) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 33 条 · 禁止](行为规范001.lean#L92) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 36 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 37 条 · 工作日数余量](条文补录001.lean#L14) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 40 条 · 何时开始施行](条文补录14202.lean#L14) |
| [本溪市人民代表大会常务委员会讨论、决定重大事项的规定](原文/本溪市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 7 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 日数提前量核对](条文补录14801.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 社会公开](条文补录1201.lean#L13) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 15 条 · 可选行为记录](条文补录9901.lean#L12) · [第 16 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 17 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 18 条 · 过半数](条文补录101.lean#L27) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 21 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 22 条 · 条件许可行为](条文补录901.lean#L38) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L11) |
| [本溪市城市供水用水条例](原文/本溪市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L55) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 并列三项任务](条文补录1101.lean#L52) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 7 条 · 立即办理](条文补录1201.lean#L26) · [第 8 条 · 组织活动](条文补录1701.lean#L12) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 组织实施主体](条文补录2201.lean#L38) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L12) · [第 17 条 · 标准规范核对](条文补录1401.lean#L26) · [第 18 条 · 阶段义务](条文补录501.lean#L67) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L99) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 25 条 · 禁止](行为规范001.lean#L103) · [第 26 条 · 禁止行为](条文补录001.lean#L27) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 28 条 · 分项义务](条文补录301.lean#L75) · [第 29 条 · 义务](行为规范001.lean#L107) · [第 30 条 · 义务](行为规范001.lean#L111) · [第 31 条 · 义务](行为规范001.lean#L115) · [第 32 条 · 义务](行为规范001.lean#L119) · [第 33 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 34 条 · 日数余量](条文补录001.lean#L49) · [第 35 条 · 期限余量](数值规则.lean#L42) · [第 36 条 · 条件义务](条文补录401.lean#L93) · [第 37 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 40 条 · 义务](行为规范001.lean#L123) · [第 41 条 · 清单义务适用](条文补录2001.lean#L55) · [第 42 条 · 提前量](条文补录101.lean#L66) · [第 43 条 · 办理管理主体](条文补录2201.lean#L51) · [第 44 条 · 数量下限](条文补录101.lean#L78) · [第 45 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 46 条 · 罚款区间](条文补录001.lean#L70) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 48 条 · 罚款区间](条文补录001.lean#L86) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 51 条 · 何时开始施行](条文补录14202.lean#L73) |
| [本溪市城市市容和环境卫生管理条例](原文/本溪市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L90) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L180) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 开展活动](条文补录1701.lean#L25) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L184) · [第 10 条 · 标准规范核对](条文补录1401.lean#L65) · [第 11 条 · 罚款区间](条文补录001.lean#L184) · [第 12 条 · 义务](行为规范001.lean#L188) · [第 13 条 · 禁止](行为规范001.lean#L192) · [第 14 条 · 协调关系核对](条文补录2701.lean#L25) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 17 条 · 罚款区间](条文补录001.lean#L205) · [第 18 条 · 倍数罚款](条文补录101.lean#L115) · [第 19 条 · 阶段义务](条文补录501.lean#L106) · [第 20 条 · 罚款区间](条文补录001.lean#L220) · [第 21 条 · 罚款区间](条文补录001.lean#L238) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 23 条 · 罚款区间](条文补录001.lean#L252) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 26 条 · 罚款区间](数值规则.lean#L84) · [第 27 条 · 义务](行为规范001.lean#L196) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 31 条 · 义务](行为规范001.lean#L200) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 34 条 · 周期办理](条文补录1201.lean#L65) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 37 条 · 法律法规转致](条文补录1001.lean#L104) · [第 38 条 · 何时开始施行](条文补录14202.lean#L118) |
| [本溪市城市绿化管理条例](原文/本溪市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 鼓励事项](条文补录1501.lean#L96) · [第 6 条 · 义务](行为规范001.lean#L260) · [第 7 条 · 义务](行为规范001.lean#L264) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 9 条 · 数量下限](条文补录101.lean#L184) · [第 10 条 · 征求职责核对](条文补录2801.lean#L39) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 12 条 · 阶段义务](条文补录501.lean#L132) · [第 13 条 · 期限余量](数值规则.lean#L152) · [第 14 条 · 会同办理](条文补录1201.lean#L91) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 16 条 · 标准规范核对](条文补录1401.lean#L78) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [第 20 条 · 条件义务](条文补录401.lean#L171) · [第 21 条 · 及时办理](条文补录1201.lean#L104) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 23 条 · 会同办理](条文补录1201.lean#L117) · [第 24 条 · 禁止行为](条文补录001.lean#L553) · [第 25 条 · 义务](行为规范001.lean#L268) · [第 26 条 · 限期指令核对](条文补录2601.lean#L110) · [第 27 条 · 倍数罚款](条文补录101.lean#L204) · [第 28 条 · 任一情形](条文补录001.lean#L573) · [第 29 条 · 限期指令核对](条文补录2601.lean#L124) · [第 30 条 · 处分对象及认定核对](条文补录14803.lean#L11) · [第 31 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L109) · [第 33 条 · 何时开始施行](条文补录14202.lean#L166) |
| [本溪市就业促进条例](原文/本溪市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L307) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 4 条 · 义务](行为规范001.lean#L305) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 7 条 · 配合职责核对](条文补录2801.lean#L52) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 11 条 · 阶段义务](条文补录501.lean#L184) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 13 条 · 义务](行为规范001.lean#L309) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 16 条 · 数量上限](条文补录101.lean#L243) · [第 17 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 19 条 · 并列两项任务](条文补录1101.lean#L104) · [第 20 条 · 并列三项任务](条文补录1101.lean#L117) · [第 21 条 · 义务](行为规范001.lean#L313) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 23 条 · 按项核对权利行使](条文补录9301.lean#L80) · [第 24 条 · 义务](行为规范001.lean#L317) · [第 25 条 · 义务](行为规范001.lean#L321) · [第 26 条 · 各级职责](条文补录701.lean#L66) · [第 27 条 · 全部条件](条文补录001.lean#L687) · [第 28 条 · 义务](行为规范001.lean#L325) · [第 29 条 · 禁止行为](条文补录001.lean#L705) · [第 30 条 · 义务](行为规范001.lean#L329) · [第 31 条 · 并列两项任务](条文补录1101.lean#L130) · [第 32 条 · 义务](行为规范001.lean#L333) · [第 33 条 · 并列三项任务](条文补录1101.lean#L143) · [第 34 条 · 义务](行为规范001.lean#L337) · [第 35 条 · 加强工作](条文补录1701.lean#L64) · [第 36 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 37 条 · 数量下限](条文补录101.lean#L255) · [第 38 条 · 义务](行为规范001.lean#L341) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 41 条 · 义务](行为规范001.lean#L345) · [第 42 条 · 公示公开要求](条文补录2401.lean#L50) · [第 43 条 · 义务](行为规范001.lean#L349) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 45 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 46 条 · 罚款区间](数值规则.lean#L214) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 48 条 · 责令事项核对](条文补录2601.lean#L138) · [第 49 条 · 何时开始施行](条文补录14202.lean#L211) |
| [本溪市红色资源保护和传承条例](原文/本溪市红色资源保护和传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L718) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 制度建设动作核对](条文补录15001.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 7 条 · 直接负责事项](条文补录801.lean#L311) · [第 8 条 · 鼓励事项](条文补录1501.lean#L250) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 10 条 · 条件义务](条文补录401.lean#L483) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 12 条 · 层级履行核对](条文补录4701.lean#L88) · [第 13 条 · 义务与禁止](条文补录601.lean#L378) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 15 条 · 县级以上职责](条文补录701.lean#L209) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 18 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 19 条 · 鼓励事项](条文补录1501.lean#L264) · [第 20 条 · 征求职责核对](条文补录2801.lean#L117) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 22 条 · 鼓励事项](条文补录1501.lean#L278) · [第 23 条 · 并列三项任务](条文补录1101.lean#L273) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 27 条 · 何时开始施行](条文补录001.lean#L1375) |
| [本溪环城国家森林公园管理条例](原文/本溪环城国家森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 同版术语及简称与属类核对](条文补录10801.lean#L46) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L567) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 10 条 · 规定要求核对](条文补录1401.lean#L260) · [第 11 条 · 阶段义务](条文补录501.lean#L353) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 14 条 · 义务](行为规范001.lean#L571) · [第 15 条 · 直接负责事项](条文补录801.lean#L431) · [第 16 条 · 义务](行为规范001.lean#L575) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 18 条 · 期限余量](数值规则.lean#L408) · [第 19 条 · 制定编制主体](条文补录2201.lean#L259) · [第 20 条 · 分项禁止](条文补录301.lean#L785) · [第 21 条 · 日数余量](条文补录001.lean#L1536) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 23 条 · 禁止](行为规范001.lean#L579) · [第 24 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 28 条 · 罚款区间](条文补录001.lean#L1550) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 31 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L130) · [第 32 条 · 何时开始施行](条文补录14202.lean#L371) |
| [本溪市人参产业发展条例](原文/本溪市人参产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282978956c50) | 待核 | [原文第 26 行](原文/本溪市人参产业发展条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L8) |
| [本溪市住房公积金管理条例](原文/本溪市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747c19165d0b85) | 待核 | [原文第 31 行](原文/本溪市住房公积金管理条例.md?plain=1#L31) · [节选 · 适用范围](条文节选.lean#L28) |
| [本溪市旅游促进条例](原文/本溪市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c1826392) | 待核 | [原文第 26 行](原文/本溪市旅游促进条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L48) |
