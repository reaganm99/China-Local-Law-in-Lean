# 衢州市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 27 件**　共归档 27 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 970 / 970 个可计条号，其中 943 条涉及具体规则，另有 27 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [衢州市人大代表联络站工作条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9)

索引公布日 2022-12-05，施行日 2023-01-01。

> 第十一条　下列信息应当在人大代表联络站公示：
> （一）编入本站的人大代表基本信息；
> （二）人大代表联络站工作人员的基本信息和工作职责；
> （三）主要工作制度、年度工作计划；
> （四）群众意见建议受理、交办、反馈、上报等流程；
> （五）人大代表联络站有关应用场景的使用方式；
> （六）其他应当公开的信息。

[第 11 条 · 联络站公示 · 查看 Lean 形式化](衢州市人大代表联络站工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联络站公示。前五项必须公示，第六项按是否属于其他应当公开的信息处理。 -/
def stationDisclosureComplete
    (representatives staff systemsAndPlan handlingProcess applicationGuide otherRequired otherPosted : Bool) : Bool :=
  representatives && staff && systemsAndPlan && handlingProcess && applicationGuide &&
    (!otherRequired || otherPosted)

theorem stationDisclosureRequirements (required posted : Bool) :
    stationDisclosureComplete true true true true true required posted = (!required || posted) := by
  rfl

example : stationDisclosureComplete true true true true true true true = true := by decide
example : stationDisclosureComplete true true true true true true false = false := by decide
example : stationDisclosureComplete true true true true true false false = true := by decide
example : stationDisclosureComplete true false true true true false false = false := by decide
```

</details>

> 第十二条　市、县（市、区）人大常委会和乡（镇）人大主席团应当将人大代表编入人大代表联络站依法开展履职活动，并根据省人大常委会要求，将全国人大代表和省人大代表编入人大代表联络站。
> 全国人大代表和省人大代表按照国家和省有关规定进站（点）联系人民群众；市人大代表每年进站（点）联系人民群众不少于两次；县（市、区）、乡（镇）人大代表每年进站（点）联系人民群众不少于三次。

[第 12 条 · 市、县乡人大代表年度进站联系次数 · 查看 Lean 形式化](衢州市人大代表联络站工作条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县乡人大代表年度进站联系次数。市人大代表每年不少于两次；县级和乡镇人大代表每年不少于三次。 -/
inductive LocalRepresentativeLevel where
  | city
  | county
  | township

def meetsAnnualContactVisits (level : LocalRepresentativeLevel) (visits : Nat) : Bool :=
  match level with
  | .city => decide (2 ≤ visits)
  | .county | .township => decide (3 ≤ visits)

theorem annualContactVisitThresholds (visits : Nat) :
    meetsAnnualContactVisits .city visits = decide (2 ≤ visits) ∧
    meetsAnnualContactVisits .county visits = decide (3 ≤ visits) ∧
    meetsAnnualContactVisits .township visits = decide (3 ≤ visits) := by
  exact ⟨rfl, rfl, rfl⟩

example : meetsAnnualContactVisits .city 2 = true := by decide
example : meetsAnnualContactVisits .city 1 = false := by decide
example : meetsAnnualContactVisits .county 2 = false := by decide
example : meetsAnnualContactVisits .township 3 = true := by decide
```

</details>

> 第二十一条　人大代表联络总站、人大代表联络中心站的建设和工作经费，应当列入市、县（市、区）财政预算予以保障。
> 乡（镇）、街道的人大代表联络站建设和工作经费，应当列入当地财政预算予以保障。

[第 21 条 · 联络站经费的预算保障 · 查看 Lean 形式化](衢州市人大代表联络站工作条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联络站经费的预算保障。市总站对应市财政预算，县中心站对应县级财政预算，乡镇及街道站对应当地财政预算。 -/
inductive ContactStationKind where
  | cityHub
  | countyCenter
  | townshipOrStreet

structure ContactStationBudget where
  construction : Bool
  operations : Bool

def stationBudgetCovered (kind : ContactStationKind)
    (city county localBudget : ContactStationBudget) : Bool :=
  let budget := match kind with
    | .cityHub => city
    | .countyCenter => county
    | .townshipOrStreet => localBudget
  budget.construction && budget.operations

theorem stationBudgetFundsBothItems (city county localBudget : ContactStationBudget) :
    stationBudgetCovered .cityHub city county localBudget = (city.construction && city.operations) ∧
    stationBudgetCovered .countyCenter city county localBudget = (county.construction && county.operations) ∧
    stationBudgetCovered .townshipOrStreet city county localBudget = (localBudget.construction && localBudget.operations) := by
  exact ⟨rfl, rfl, rfl⟩

example : stationBudgetCovered .countyCenter ⟨false, false⟩ ⟨true, true⟩ ⟨false, true⟩ = true := by decide
example : stationBudgetCovered .countyCenter ⟨true, true⟩ ⟨true, false⟩ ⟨true, true⟩ = false := by decide
```

</details>

### [衢州市优化涉企服务若干规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第十一条　行政机关发放的电子证照和按照规范形成的电子档案，可以作为法定办事依据和归档材料。
> 企业已经提供前款规定的电子证照和电子档案的，有关部门不得要求再提供纸质版本的材料，法律、行政法规另有规定除外。

[第 11 条 · 企业已提交合规电子证照和电子档案后的纸件要求 · 查看 Lean 形式化](衢州市优化涉企服务若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业已提交合规电子证照和电子档案后的纸件要求。企业已经提供行政机关发放的电子证照及规范形成的电子档案时，有关部门不得再要求纸质版，法律、行政法规另有规定的除外 -/
def paperRequestBarred (agencyCertificate conformingArchive legalException : Bool) : Bool :=
  agencyCertificate && conformingArchive && !legalException

theorem paperRequestBanException (certificate archive : Bool) :
    paperRequestBarred certificate archive true = false := by
  simp [paperRequestBarred]

example : paperRequestBarred true true false = true := by decide
example : paperRequestBarred true false false = false := by decide
```

</details>

> 第二十五条　各级人民政府和有关部门（含事业单位、国有企业）应当加强政务诚信建设，及时将依法与企业签订的合同（以下称涉企政府合同）录入或者共享至政府合同履约监管系统，并按照约定全面及时履行义务。
> 优化营商环境工作的主管部门应当会同司法行政、财政、公共资源监管等部门，指导、监督涉企政府合同履约信息的归集，加强对涉企政府合同履约情况的监督、评价。

[第 25 条 · 涉企政府合同录入或共享与履约 · 查看 Lean 形式化](衢州市优化涉企服务若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉企政府合同录入或共享与履约。及时录入和及时共享任选其一，同时须按约全面及时履行义务 -/
def governmentContractCompliance (recordedOnTime sharedOnTime full onTime : Bool) : Bool :=
  (recordedOnTime || sharedOnTime) && full && onTime

theorem sharedContractStillRequiresPerformance (full onTime : Bool) :
    governmentContractCompliance false true full onTime = (full && onTime) := by
  simp [governmentContractCompliance]

example : governmentContractCompliance false true true true = true := by decide
example : governmentContractCompliance true false true false = false := by decide
```

</details>

### [衢州市信安湖保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da)

索引公布日 2026-11-02，施行日 2026-11-02。

> 第十四条　禁止在信安湖新建入河排污口，但污水集中处理设施排放口除外。
> 入河排污口产权单位或者管理单位应当在排口设置规范的标志牌，公开名称、编号、汇入主要污染源、联系人和监督电话等信息。

[第 14 条 · 信安湖新建入河排污口 · 查看 Lean 形式化](衢州市信安湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信安湖新建入河排污口。新建入河排污口的禁令以污水集中处理设施排放口为例外，现有排污口标志义务另见该条第二款 -/
def newOutletProhibited
    (inLake isNewRiverSewageOutlet centralizedTreatmentOutlet : Bool) : Bool :=
  inLake && isNewRiverSewageOutlet && !centralizedTreatmentOutlet

theorem centralizedOutletExceptedFromNewOutletBan (inLake isNewRiverSewageOutlet : Bool) :
    newOutletProhibited inLake isNewRiverSewageOutlet true = false := by
  simp [newOutletProhibited]

example : newOutletProhibited true true false = true := by decide
example : newOutletProhibited true true true = false := by decide
example : newOutletProhibited true false false = false := by decide
```

</details>

> 第二十一条　在信安湖内，可以设立禁止游泳区域。禁止游泳区域的具体范围由水行政主管部门根据保护管理的实际需要划设，经市人民政府同意后，向社会公布。

[第 21 条 · 信安湖禁止游泳区域划设 · 查看 Lean 形式化](衢州市信安湖保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信安湖禁止游泳区域划设。将区域位于信安湖、主管部门按实际需要划设、市政府同意后公布建模为程序要件 -/
def designationComplete
    (inLake drawnByWaterAuthorityBasedOnNeed cityApproved publishedAfterApproval : Bool) : Bool :=
  inLake && drawnByWaterAuthorityBasedOnNeed && cityApproved && publishedAfterApproval

theorem designationWithoutPublicationIsIncomplete
    (inLake drawnByWaterAuthorityBasedOnNeed cityApproved : Bool) :
    designationComplete inLake drawnByWaterAuthorityBasedOnNeed cityApproved false = false := by
  simp [designationComplete]

example : designationComplete true true true true = true := by decide
example : designationComplete true true true false = false := by decide
example : designationComplete true false true true = false := by decide
```

</details>

### [衢州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b)

索引公布日 2022-12-05，施行日 2023-03-01。

> 第十条　任何单位和个人对不文明养犬行为有权进行劝阻或者投诉举报，相关部门应当及时予以处理。

[第 10 条 · 不文明养犬行为的劝阻和投诉举报 · 查看 Lean 形式化](衢州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明养犬行为的劝阻和投诉举报。单位和个人对不文明养犬行为均可选择劝阻或投诉举报。 -/
inductive DogConductReporter where
  | individual
  | organization

inductive DogConductResponse where
  | dissuade
  | complainOrReport
  | other

def mayRespondToUncivilDogConduct (_reporter : DogConductReporter) (uncivil : Bool)
    (response : DogConductResponse) : Bool :=
  match response with
  | .dissuade | .complainOrReport => uncivil
  | .other => false

theorem sameResponseRights (uncivil : Bool) (response : DogConductResponse) :
    mayRespondToUncivilDogConduct .individual uncivil response =
      mayRespondToUncivilDogConduct .organization uncivil response := by
  rfl

example : mayRespondToUncivilDogConduct .individual true .complainOrReport = true := by
  decide

example : mayRespondToUncivilDogConduct .organization false .dissuade = false := by
  decide
```

</details>

> 第二十五条　从事犬只销售、美容、诊疗等经营活动的单位和个人，应当采取有效措施防止犬只扰乱公共秩序、影响他人生产生活、破坏环境卫生，遵守下列规定：
> （一）办理市场主体登记；
> （二）对经营场所定期消毒；
> （三）按照相关法律法规规定做好犬只防疫工作；
> （四）建立和保存记载犬只详细信息的经营档案；
> （五）宣传文明养犬相关规范。
> 禁止在住宅小区内从事犬只销售活动。

[第 25 条 · 住宅小区内的犬只销售禁令 · 查看 Lean 形式化](衢州市养犬管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区内的犬只销售禁令。对经营地点与活动种类是否触发住宅小区内犬只销售禁令进行建模。 -/
inductive DogBusinessActivity where
  | sales
  | grooming
  | other
  deriving DecidableEq

def residentialDogSalesBan (inResidentialCompound : Bool)
    (activity : DogBusinessActivity) : Bool :=
  inResidentialCompound && decide (activity = .sales)

theorem residentialDogSalesBan_iff
    (inResidentialCompound : Bool) (activity : DogBusinessActivity) :
    residentialDogSalesBan inResidentialCompound activity = true ↔
      inResidentialCompound = true ∧ activity = .sales := by
  simp [residentialDogSalesBan, Bool.and_eq_true]

example : residentialDogSalesBan true .sales = true := by
  decide

example : residentialDogSalesBan true .grooming = false := by
  decide
```

</details>

### [衢州市农村住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed)

索引公布日 2021-01-05，施行日 2021-07-01。

> 第八条　县、乡（镇）国土空间规划应当对农村住房建设区域实行分类管控，划分下列区域：— 3 —
> （一）可以办理宅基地用地审批、乡村建设规划许可的适建区域；
> （二）不得新增村庄建设用地，允许原拆原建和利用村内闲置宅基地新建农村住房的限建区域；
> （三）不得新建、改建、扩建农村住房的禁建区域。

[第 8 条 · 第八条第二项 · 查看 Lean 形式化](衢州市农村住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第二项。限建区域不得新增村庄建设用地，可原拆原建或利用村内闲置宅基地新建。 -/
inductive RestrictedHousingRoute where
  | rebuildInPlace
  | buildOnIdleVillageHomestead
  | other

def permittedRestrictedRoute (addsVillageConstructionLand : Bool)
    (route : RestrictedHousingRoute) : Bool :=
  !addsVillageConstructionLand &&
    match route with
    | .rebuildInPlace | .buildOnIdleVillageHomestead => true
    | .other => false

theorem restricted_zone_rejects_added_land (route : RestrictedHousingRoute) :
    permittedRestrictedRoute true route = false := rfl

example : permittedRestrictedRoute false .buildOnIdleVillageHomestead = true := rfl
example : permittedRestrictedRoute false .other = false := rfl
example : permittedRestrictedRoute true .rebuildInPlace = false := rfl
```

</details>

> 第十二条　下列区域不得建设农村住房：
> （一）永久基本农田；— 5 —
> （二）地质灾害危险区；
> （三）饮用水水源一级保护区；
> （四）风景名胜区核心景区；
> （五）河道管理范围；
> （六）法律、法规规定的其他不得进行农村住房建设区域。

[第 12 条 · 农村住房的选址禁建条件 · 查看 Lean 形式化](衢州市农村住房建设管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村住房的选址禁建条件。任一列明的区域属性成立即可触发本条选址禁建。 -/
def ruralHousingSiteProhibited (basicFarmland geologicalHazard waterSourceCore scenicCore riverManagement otherLegalBan : Bool) : Bool :=
  basicFarmland || geologicalHazard || waterSourceCore || scenicCore || riverManagement || otherLegalBan

theorem river_management_area_precludes_construction (f g w s o : Bool) :
    ruralHousingSiteProhibited f g w s true o = true := by
  simp [ruralHousingSiteProhibited]

example : ruralHousingSiteProhibited true false false false false false = true := rfl
example : ruralHousingSiteProhibited false false false false false false = false := rfl
```

</details>

> 第二十条　新建、改建、扩建的一户一宅自建房建筑层数不得超过三层，建筑檐口高度不得超过十米。架空层层高超过二百二十厘米的按一层计算。
> 农村村民不得在宅基地用地审批范围以外建设围墙。在宅基地用地审批范围以内确有需要建设围墙的，应当根据村庄规划和村庄设计等要求，在申请宅基地用地审批和乡村建设规划许可时提供围墙施工方案。围墙应当采用通透式或者绿篱式，高度不得超过一百五十厘米，不得损害他人合法权益和公共利益。— 9 —

[第 20 条 · 第二十条第一款 · 查看 Lean 形式化](衢州市农村住房建设管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第一款。一户一宅自建房的计入层数最多为三层，檐口最多十米；架空层超过二百二十厘米才计为一层。 -/
def countedRuralFloors (ordinaryFloors openFloorCm : Nat) : Nat :=
  ordinaryFloors + (if openFloorCm > 220 then 1 else 0)

def withinRuralHousingLimits (ordinaryFloors openFloorCm eavesCm : Nat) : Bool :=
  decide (countedRuralFloors ordinaryFloors openFloorCm ≤ 3) &&
    decide (eavesCm ≤ 1000)

theorem counted_open_floor_exceeds_three (openFloorCm : Nat) (h : openFloorCm > 220) :
    withinRuralHousingLimits 3 openFloorCm 1000 = false := by
  simp [withinRuralHousingLimits, countedRuralFloors, h]

example : withinRuralHousingLimits 3 220 1000 = true := rfl
example : withinRuralHousingLimits 3 221 1000 = false := rfl
example : withinRuralHousingLimits 2 221 1000 = true := rfl
example : withinRuralHousingLimits 2 220 1001 = false := rfl
```

</details>

> 第四十三条　农村危险住房的治理，依照《浙江省房屋使用安全管理条例》的规定执行。

[第 43 条 · 农村危险住房治理的法源衔接 · 查看 Lean 形式化](衢州市农村住房建设管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村危险住房治理的法源衔接。属于农村住房且属于危险住房时，治理依照《浙江省房屋使用安全管理条例》。 -/
inductive HousingGovernanceReference where
  | zhejiangBuildingUseSafetyRegulation
  deriving DecidableEq

def ruralHousingGovernanceReference (rural dangerous : Bool) : Option HousingGovernanceReference :=
  if rural && dangerous then some .zhejiangBuildingUseSafetyRegulation else none

theorem ordinary_rural_housing_outside_referral :
    ruralHousingGovernanceReference true false = none := rfl

example : ruralHousingGovernanceReference true true = some .zhejiangBuildingUseSafetyRegulation := rfl
example : ruralHousingGovernanceReference false true = none := rfl
```

</details>

### [衢州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009)

索引公布日 2016-04-12，施行日 2016-04-12。

> 第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行五日前将地方性法规草案及有关材料发给常务委员会组成人员。

[第 28 条 · 列入常委会会议议程的地方性法规案材料分发 · 查看 Lean 形式化](衢州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入常委会会议议程的地方性法规案材料分发。通常情形下，列入议程的法规案须至少在会议前五日向常委会组成人员分发草案及相关材料；特殊情况排除通常期限。 -/
def ordinaryDistributionDeadlineMet (onAgenda specialCase materialsDistributed : Bool)
    (daysBefore : Nat) : Bool :=
  !(onAgenda && !specialCase) || (materialsDistributed && decide (5 ≤ daysBefore))

theorem fiveDaysSatisfyOrdinaryDistributionDeadline :
    ordinaryDistributionDeadlineMet true false true 5 = true := by decide

example : ordinaryDistributionDeadlineMet true false true 4 = false := by decide
example : ordinaryDistributionDeadlineMet true true false 0 = true := by decide
example : ordinaryDistributionDeadlineMet true false false 5 = false := by decide
```

</details>

> 第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 30 条 · 常委会一次审议后交付表决的适用条件 · 查看 Lean 形式化](衢州市制定地方性法规条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会一次审议后交付表决的适用条件。调整事项比较单一或只作部分修改，同时各方面意见比较一致，且经主任会议决定。 -/
def singleReviewPermitted (simpleSubject partialAmendment
    generalConsensus directorsDecided : Bool) : Bool :=
  (simpleSubject || partialAmendment) && generalConsensus && directorsDecided

theorem lackOfConsensusPrecludesSingleReview (simpleSubject partialAmendment : Bool) :
    singleReviewPermitted simpleSubject partialAmendment false true = false := by
  cases simpleSubject <;> cases partialAmendment <;> decide

example : singleReviewPermitted false true true true = true := by decide
example : singleReviewPermitted true false true false = false := by decide
```

</details>

### [衢州市南孔文化传承发展条例](https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67)

索引公布日 2024-09-10，施行日 2024-09-28。

> 第十四条　下列文化资源应当直接列入南孔文化资源名录：
> （一）孔氏南宗家庙、周宣灵王庙、衢州孔氏民居等不可移动文物；
> （二）南宗碑刻、孔氏宗谱、南孔钟磬等可移动文物；
> （三）祭孔大典（南孔祭典）等非物质文化遗产；
> （四）其他与南孔文化相关的已经被依法认定为文物、非物质文化遗产、历史文化名城名镇名村、历史文化街区和历史建筑、传统村落、风景名胜区等的文化资源。

[第 14 条 · 第十四条第四项 · 查看 Lean 形式化](衢州市南孔文化传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第四项。其他文化资源须与南孔文化相关，并已经依法认定为条文列举类别，方满足本项直接列入条件。 -/
def otherResourceDirectEntry (related legallyRecognizedInListedCategory : Bool) : Bool :=
  related && legallyRecognizedInListedCategory

theorem related_resource_without_recognition (related : Bool) :
    otherResourceDirectEntry related false = false := by
  simp [otherResourceDirectEntry]

example : otherResourceDirectEntry true true = true := by decide
example : otherResourceDirectEntry false true = false := by decide
```

</details>

> 第二十条　列入南孔文化资源名录的非国有南孔文化资源，根据保护传承需要，在自愿、平等协商基础上，所在地县（市、区）人民政府可以通过租赁、置换、收购等方式予以保护。
> 列入南孔文化资源名录的农村住宅，其所有权人申请另行建造住宅的，在符合建房条件的情况下，农村集体经济组织可以优先安排宅基地，通过协议方式将原房屋收归集体所有，实行原址保护。收归集体的原房屋不再用于居住的，其占地面积可以不计入村庄规划的村民住宅用地。

[第 20 条 · 第二十条第二款前句 · 查看 Lean 形式化](衢州市南孔文化传承发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第二款前句。名录内农村住宅的所有权人申请另建且符合建房条件时，农村集体经济组织可以优先安排宅基地，并可通过协议收归原房屋以原址保护。 -/
def priorityAllocationAvailable (listed ruralResidence ownerApplied eligibleToBuild : Bool) : Bool :=
  listed && ruralResidence && ownerApplied && eligibleToBuild

theorem qualified_rebuild_requires_listing (listed : Bool) :
    priorityAllocationAvailable listed true true true = listed := by
  simp [priorityAllocationAvailable]

example : priorityAllocationAvailable true true true true = true := by decide
example : priorityAllocationAvailable true true true false = false := by decide
```

</details>

### [衢州市历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722)

索引公布日 2021-06-07，施行日 2021-08-01。

> 第十九条　市**、**县(市、区)人民政府应当定期组织有关部门、市历史文化街区保护专家委员会成员对历史文化街区的保护情况进行检查与评估，检查与评估情况应当向本级人民代表大会常务委员会报告。

[第 19 条 · 历史文化街区保护检查评估及报告 · 查看 Lean 形式化](衢州市历史文化街区保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化街区保护检查评估及报告。市及县级人民政府定期组织有关部门和保护专家委员会成员开展检查、评估，并向本级人大常委会报告。 -/
def protectionReviewComplies
    (regular departments experts inspected assessed reportToSameLevel : Bool) : Bool :=
  regular && departments && experts && inspected && assessed && reportToSameLevel

theorem review_requires_report_to_same_level (p d e i a : Bool) :
    protectionReviewComplies p d e i a false = false := by
  simp [protectionReviewComplies]

example : protectionReviewComplies true true true true true true = true := rfl
example : protectionReviewComplies true true true true true false = false := rfl
example : protectionReviewComplies true true false true true true = false := rfl
```

</details>

> 第三十一条　因保持或者恢复传统格局、历史风貌的需要，在历史文化街区内按照原房屋用途申请改建、翻建建筑物，符合历史文化街区保护规划，且不突破原有建筑基底、建筑高度和建筑面积，不减少相邻居住建筑原有日照时间的，由
> 自然资源和规划部门依法核发建设工程规划许可证或者乡村建设规划许可证。

[第 31 条 · 历史文化街区内改建翻建的特定情形 · 查看 Lean 形式化](衢州市历史文化街区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化街区内改建翻建的特定情形。同时核对传统格局或风貌需要、原用途、保护规划和四项原有尺度 -/
def meetsArticle31 (inDistrict preservationNeed originalUse planCompliant : Bool)
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat) : Bool :=
  inDistrict && preservationNeed && originalUse && planCompliant &&
    decide (newFootprint ≤ oldFootprint) && decide (newHeight ≤ oldHeight) &&
    decide (newArea ≤ oldArea) && decide (oldSunlight ≤ newSunlight)

theorem reducedSunlightPrecludesArticle31
    (inDistrict preservationNeed originalUse planCompliant : Bool)
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat)
    (reduced : newSunlight < oldSunlight) :
    meetsArticle31 inDistrict preservationNeed originalUse planCompliant
      oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight = false := by
  simp [meetsArticle31, Nat.not_le_of_gt reduced]

example : meetsArticle31 true true true true 30 29 8 8 64 60 5 5 = true := by decide
example : meetsArticle31 true true true true 30 29 8 8 64 60 5 4 = false := by decide
```

</details>

> 第三十二条　在历史文化街区内，违法搭建建筑物、构筑物及其他设施的，依照《浙江省违法建筑处置规定》处理。
> 现有建筑物、构筑物及户外广告、招牌、泛光照明、空调外机、排烟管道、雨篷等户外设施不符合历史文化街区保护规划要求的，应当逐步实施改造或者拆除措施**，**导致所有权人或者经营者的合法权益损害的，依法予以补偿。

[第 32 条 · 第二款既有建筑物、构筑物和户外设施 · 查看 Lean 形式化](衢州市历史文化街区保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款既有建筑物、构筑物和户外设施。不符合保护规划须逐步改造或者拆除，措施造成所有权人或经营者合法权益损害时依法补偿 -/
def requiresCorrection (existingFacility planCompliant : Bool) : Bool :=
  existingFacility && !planCompliant

def triggersCompensation (existingFacility planCompliant harmToOwner harmToOperator : Bool) : Bool :=
  requiresCorrection existingFacility planCompliant && (harmToOwner || harmToOperator)

theorem compensationRequiresQualifyingHarm (existing compliant owner operator : Bool) :
    triggersCompensation existing compliant owner operator = true ↔
      existing = true ∧ compliant = false ∧ (owner = true ∨ operator = true) := by
  simp [triggersCompensation, requiresCorrection, and_assoc]

example : triggersCompensation true false false true = true := by decide
example : triggersCompensation true false false false = false := by decide
example : triggersCompensation true true true false = false := by decide
```

</details>

### [衢州市围棋发展振兴条例](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439)

索引公布日 2022-03-15，施行日 2022-04-01。

> 第三十八条　市、县（市、区）旅游主管部门在编制旅游发展规划时应当体现烂柯围棋文化的传承和围棋产业的发展。
> 鼓励旅行社设置与烂柯围棋文化相关的旅游线路，规范和引导围棋旅游线路的建设。
> 市、县（市、区）旅游主管部门对本行政区域内导游提供免费的烂柯围棋文化以及相关知识岗前培训。

[第 38 条 · 旅游发展规划 · 查看 Lean 形式化](衢州市围棋发展振兴条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游发展规划。市、县（市、区）旅游主管部门编制的旅游发展规划应同时体现烂柯围棋文化传承和围棋产业发展。 -/
def tourismPlanContent (cultureHeritage goIndustryDevelopment : Bool) : Bool :=
  cultureHeritage && goIndustryDevelopment

theorem tourismPlanIncludesBothSubjects :
    tourismPlanContent true true = true := rfl

example : tourismPlanContent true false = false := rfl
example : tourismPlanContent false true = false := rfl
```

</details>

> 第四十条　市、县（市、区）人民政府对本行政区域内在围棋发展振兴工作中有下列突出成绩的组织和个人，应当予以奖励：
> （一）围棋文化艺术作品获得省部级以上奖项荣誉的；
> （二）幼儿园、中小学校围棋教育成绩突出的；
> （三）围棋协会、围棋棋院、围棋俱乐部以及围棋培训机构等单位，组织开展公益性围棋普及活动，成效明显的；
> （四）围棋队伍代表衢州参加全国性围棋赛事，成绩突出的；
> （五）组织或者个人参加省部级以上围棋赛事，成绩突出的；
> （六）新获得围棋一定段位的棋手及其教练；
> （七）旅行社设置与烂柯围棋文化相关的旅游线路，被纳入精品线路的；
> （八）其他对围棋发展振兴有突出贡献的。

[第 40 条 · 围棋文化艺术作品获奖奖励 · 查看 Lean 形式化](衢州市围棋发展振兴条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 围棋文化艺术作品获奖奖励。对本行政区域内凭围棋文化艺术作品获得省部级以上奖项荣誉的组织和个人，市、县（市、区）人民政府应予奖励。 -/
inductive GoArtsAwardLevel where
  | belowProvincialOrMinisterial
  | provincialOrMinisterial
  | aboveProvincialOrMinisterial

def qualifiesForGoArtsReward
    (withinJurisdiction goArtsWork : Bool) (level : GoArtsAwardLevel) : Bool :=
  withinJurisdiction && goArtsWork &&
    match level with
    | .belowProvincialOrMinisterial => false
    | .provincialOrMinisterial | .aboveProvincialOrMinisterial => true

theorem provincialAwardQualifies :
    qualifiesForGoArtsReward true true .provincialOrMinisterial = true := rfl

example : qualifiesForGoArtsReward true true .aboveProvincialOrMinisterial = true := rfl
example : qualifiesForGoArtsReward true true .belowProvincialOrMinisterial = false := rfl
example : qualifiesForGoArtsReward false true .provincialOrMinisterial = false := rfl
```

</details>

### [衢州市国际花园城市促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b)

索引公布日 2023-12-04，施行日 2023-12-15。

> 第八条　编制城市设计应当发掘城市历史人文特色，梳理城市与自然的关系，体现城市品牌相应要素，明确城市总体空间景观结构，对城市天际线、城市色彩、城市水系、建筑风格、街道界面、公共艺术、景观照明等提出控制和引导要求。

[第 8 条 · 城市设计编制的内容 · 查看 Lean 形式化](衢州市国际花园城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市设计编制的内容。发掘历史人文特色、梳理城市与自然关系、体现品牌要素、明确总体空间景观结构并提出控制引导要求 -/
def includesDesignElements (history nature brand spatialStructure landscapeGuidance : Bool) : Bool :=
  history && nature && brand && spatialStructure && landscapeGuidance

theorem missingSpatialStructureFails (history nature brand landscapeGuidance : Bool) :
    includesDesignElements history nature brand false landscapeGuidance = false := by
  simp [includesDesignElements]

example : includesDesignElements true true true true true = true := by decide
example : includesDesignElements true true true true false = false := by decide
```

</details>

> 第十八条　市、县（市、区）人民政府应当加强生态环境综合治理、系统治理、源头治理，完善生态环境基础设施，协同推进大气、水、土壤、固体废物、噪声、放射性污染防治。
> 县（市、区）出境水质应当保持《地表水环境质量标准》Ⅱ类水质以上标准。
> 空气环境质量应当达到或者高于国家二级标准，消除重污染天气，减少中轻度污染天数比例。

[第 18 条 · 县（市、区）出境水质标准 · 查看 Lean 形式化](衢州市国际花园城市促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市、区）出境水质标准。按地表水类别编号越小类别越优，出境水质须至少达到Ⅱ类 -/
inductive WaterClass where
  | I | II | III | IV | V | belowV

def meetsOutboundWaterStandard : WaterClass → Bool
  | .I | .II => true
  | _ => false

theorem classOneMeetsOutboundWaterStandard : meetsOutboundWaterStandard .I = true := rfl

example : meetsOutboundWaterStandard .II = true := by decide
example : meetsOutboundWaterStandard .III = false := by decide
```

</details>

### [衢州市城乡网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b)

索引公布日 2019-12-09，施行日 2020-01-01。

> 第九条　乡（镇）人民政府、街道办事处根据网格划分的具体办法在村、社区划分网格。其他部门、单位不得在村、社区另行划分网格，法律法规另有规定的除外。
> 网格以村民小组、居民小区、楼幢、路街等为单位进行划分，网格内常住村（居）民户数一般为三百户至五百户。
> 网格划分具体办法由县（市、区）城乡网格化服务管理工作主管部门根据地域面积、人口分布、产业布局、社会发展等因素的要求制定。

[第 9 条 · 第二款常住户数 · 查看 Lean 形式化](衢州市城乡网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款常住户数。网格通常有三百至五百户常住村（居）民，两端均计入一般范围 -/
def ordinaryHouseholdRange (households : Nat) : Prop :=
  300 ≤ households ∧ households ≤ 500

theorem outsideOrdinaryHouseholdRange (households : Nat)
    (outside : households < 300 ∨ 500 < households) :
    ¬ ordinaryHouseholdRange households := by
  intro within
  rcases outside with below | above
  · exact (Nat.not_lt_of_ge within.1) below
  · exact (Nat.not_lt_of_ge within.2) above

example : ordinaryHouseholdRange 300 ∧ ordinaryHouseholdRange 500 := by
  unfold ordinaryHouseholdRange
  decide

example : ¬ ordinaryHouseholdRange 501 :=
  outsideOrdinaryHouseholdRange 501 (Or.inr (by decide))
```

</details>

> 第十七条　网格长、专职网格员、兼职网格员、网格指导员、联村（社区）服务团队成员、联户党员、村（居）民小组长、村（居）民代表等人员组成网格工作队伍，共同做好城乡网格化服务管理工作。
> 网格长、专职网格员、兼职网格员、网格指导员应当参与所在网格的物业管理协调联动工作。

[第 17 条 · 第二款物业管理协调联动 · 查看 Lean 形式化](衢州市城乡网格化服务管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款物业管理协调联动。网格长、专职网格员、兼职网格员及网格指导员均应当参与所在网格的物业管理协调联动 -/
inductive PropertyCoordinationRole
  | gridLeader | fullTimeGridWorker | partTimeGridWorker | gridInstructor | otherRole

def propertyCoordinationDuty (role : PropertyCoordinationRole) (assignedGrid workGrid : Nat) : Prop :=
  assignedGrid = workGrid ∧
    match role with
    | .gridLeader | .fullTimeGridWorker | .partTimeGridWorker | .gridInstructor => True
    | .otherRole => False

theorem noPropertyCoordinationDutyOutsideAssignedGrid
    (role : PropertyCoordinationRole) (assignedGrid workGrid : Nat)
    (differentGrids : assignedGrid ≠ workGrid) :
    ¬ propertyCoordinationDuty role assignedGrid workGrid := by
  intro duty
  exact differentGrids duty.1

example : propertyCoordinationDuty .partTimeGridWorker 4 4 := ⟨rfl, trivial⟩

example : ¬ propertyCoordinationDuty .gridLeader 4 5 :=
  noPropertyCoordinationDutyOutsideAssignedGrid .gridLeader 4 5 (by decide)
```

</details>

### [衢州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe)

索引公布日 2026-11-02，施行日 2026-11-02。

> 第十六条　在城市道路公共停车泊位连续停放三十日以上且影响市容环境卫生的废、旧车辆，公安机关交通管理部门或者综合行政执法部门可以按照法定职权责令车辆所有人、管理人在十日内移离；拒不移离或者无法通知到车辆所有人、管理人的，将车辆移至有关部门指定的地点停放，并告知车辆所有人、管理人申领。

[第 16 条 · 第十六条责令移离 · 查看 Lean 形式化](衢州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条责令移离。废旧车辆在城市道路公共停车泊位连续停放三十日以上且影响市容环境卫生时，有职权的部门可责令十日内移离 -/
def vehicleRemovalOrderAvailable (abandonedOrOld cityRoadPublicSpace harmsSanitation competent : Bool)
    (daysParked : Nat) : Bool :=
  abandonedOrOld && cityRoadPublicSpace && harmsSanitation && competent && decide (30 ≤ daysParked)

def vehicleRemovalOrderDays : Nat := 10

theorem abandonedVehicleThreshold (days : Nat) :
    vehicleRemovalOrderAvailable true true true true days = true ↔ 30 ≤ days := by
  simp [vehicleRemovalOrderAvailable]

example : vehicleRemovalOrderAvailable true true true true 30 = true ∧
    vehicleRemovalOrderDays = 10 := by decide
example : vehicleRemovalOrderAvailable true true true true 29 = false ∧
    vehicleRemovalOrderAvailable true true false true 30 = false := by decide
```

</details>

> 第二十七条　因维修、装饰、拆除房屋等产生建筑垃圾和废弃的家具、电器等大件垃圾，应当堆放到物业服务人或者居（村）民委员会指定的地点。

[第 27 条 · 第二十七条指定堆放地点 · 查看 Lean 形式化](衢州市城市市容和环境卫生管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条指定堆放地点。维修、装饰、拆除房屋等产生的建筑垃圾和大件垃圾，应堆放在物业服务人或居（村）民委员会指定的地点 -/
def meetsWasteLocationRequirement (coveredWaste designatedByProperty designatedByCommittee : Bool) : Bool :=
  !coveredWaste || designatedByProperty || designatedByCommittee

theorem wasteLocationEitherDesignation (property committee : Bool) :
    meetsWasteLocationRequirement true property committee = true ↔
      property = true ∨ committee = true := by
  simp [meetsWasteLocationRequirement]

example : meetsWasteLocationRequirement true false true = true := by decide
example : meetsWasteLocationRequirement true false false = false := by decide
```

</details>

### [衢州市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b)

索引公布日 2017-12-14，施行日 2018-03-01。

> 第五条　市、县（市、区）住房和城乡建设行政主管部门主管本城市规划区的城市绿化监督管理工作。
> 规划、综合行政执法、林业、交通运输、水利、国土资源、民政、财政等行政主管部门根据有关法律、法规、规章规定，履行各自职责范围内的城市绿化工作。
> 衢州绿色产业集聚区管委会、市西区管委会按照规定职责负责本辖区范围内城市绿化相关工作。
> 城市规划区内的乡（镇）人民政府、街道办事处按照规定职责负责本辖区范围内城市绿化相关工作。

[第 5 条 · 第一款，城市绿化监督管理的主管机关 · 查看 Lean 形式化](衢州市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，城市绿化监督管理的主管机关。市、县（市、区）住建行政主管部门负责本城市规划区的城市绿化监督管理 -/
inductive GreeningOffice where
  | cityHousing | countyHousing | other

def leadsGreeningOversight (office : GreeningOffice) (ownPlanningArea : Bool) : Bool :=
  match office with
  | .cityHousing | .countyHousing => ownPlanningArea
  | .other => false

theorem housingDepartmentInOwnPlanningArea :
    leadsGreeningOversight .cityHousing true = true ∧
    leadsGreeningOversight .countyHousing true = true := by decide

example : leadsGreeningOversight .countyHousing true = true := by decide
example : leadsGreeningOversight .cityHousing false = false := by decide
```

</details>

> 第十四条　城市绿地系统规划确定的城市规划绿地和已建城市绿地，任何单位和个人不得擅自占用或者改变其使用性质。确需占用或者改变使用性质的，应当经县级以上城市绿化行政主管部门和规划行政主管部门同意后，报同级人民政府批准。经批准的，应当实行就近易地绿化；不能易地绿化的，按照规定缴纳城市绿化补偿费。
> 已建成且纳入绿地率指标统计的立体绿化，任何单位和个人不得擅自占用或者拆除。确需占用或者拆除的，应当经县级以上城市绿化行政主管部门批准。经批准的，应当在建设项目完成后予以恢复；无法恢复或者恢复后减少的，按照规定缴纳城市绿化补偿费。
> 以出让方式提供国有土地使用权的住宅、商业、办公类建设项目，不适用本条第一款和第二款规定。
> 违反本条第一款规定，擅自占用或者改变城市绿地系统规划确定的城市规划绿地和已建城市绿地使用性质的，由综合行政执法部门责令限期改正；造成损失的，处所占绿化用地面积的城市绿化补偿费一至三倍罚款。
> 违反本条第二款规定，擅自占用或者拆除已建成且纳入绿地率指标统计的立体绿化，或者拆除后未及时恢复立体绿化的，由综合行政执法部门责令限期改正；造成损失的，处受损立体绿化折算抵扣绿地面积的城市绿化补偿费一至三倍罚款。

[第 14 条 · 第一款与第三款，适用该款的绿地变更及补偿条件 · 查看 Lean 形式化](衢州市城市绿化条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款与第三款，适用该款的绿地变更及补偿条件。确需占用或变更规定绿地且未落入第三款例外时，须两部门同意和同级政府批准；经批准且不能易地绿化时缴纳补偿费 -/
def approvedGreenSpaceChange (coveredChange needed grantException greeningConsent
    planningConsent governmentApproval : Bool) : Bool :=
  coveredChange && needed && !grantException && greeningConsent &&
    planningConsent && governmentApproval

def greenSpaceCompensationDue (approvedChange nearbyRelocationPossible : Bool) : Bool :=
  approvedChange && !nearbyRelocationPossible

theorem compensationWhenRelocationImpossible :
    greenSpaceCompensationDue (approvedGreenSpaceChange true true false true true true) false =
      true := by decide

example : greenSpaceCompensationDue (approvedGreenSpaceChange true true false true true true) true =
    false := by decide
example : approvedGreenSpaceChange true true true true true true = false := by decide
example : approvedGreenSpaceChange true true false true false true = false := by decide
```

</details>

### [衢州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4)

索引公布日 2021-10-11，施行日 2022-01-01。

> 第十三条　新建住宅小区的居家养老服务用房，按照每百户建筑面积不少于二十平方米、每处不少于二百平方米集中配建；在五百米服务半径内，可以将多个住宅小区的配建指标进行集中，统一设置居家养老服务用房。
> 已建成住宅小区和老旧住宅区的居家养老服务用房，按照每百户建筑面积不少于十五平方米、每处不少于二百平方米，以五百米服务半径为区域集中配置；老年人比较集中的社区应当适当提高配置标准。
> 已建成住宅小区和老旧住宅区的居家养老服务用房未达到前款规定最低标准的，县（市、区）人民政府应当通过购置、置换、租赁、新（改、扩）建等方式，在本条例施行后两年内配置到位。

[第 13 条 · 新建及既有居住区的基础面积标准 · 查看 Lean 形式化](衢州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建及既有居住区的基础面积标准。同时检查按户数比例计算的面积和每处二百平方米下限，单位为平方米 -/
def basicRoomArea (newHousing : Bool) (homes area : Nat) : Prop :=
  200 ≤ area ∧ (if newHousing then 20 else 15) * homes ≤ 100 * area

theorem newHousingMeetsSiteMinimum (homes area : Nat)
    (h : basicRoomArea true homes area) : 200 ≤ area := h.1

example : basicRoomArea true 1000 200 := by
  unfold basicRoomArea
  decide
example : ¬ basicRoomArea true 1200 200 := by
  unfold basicRoomArea
  decide
example : basicRoomArea false 1200 200 := by
  unfold basicRoomArea
  decide
example : ¬ basicRoomArea false 100 199 := by
  unfold basicRoomArea
  decide
```

</details>

> 第二十六条　充分利用网格化服务管理手段，发挥联村（社区）服务团队、联户党员、志愿者、物业服务企业的作用，为老年人提供居家养老志愿服务。

[第 26 条 · 网格化服务管理下的居家养老志愿服务 · 查看 Lean 形式化](衢州市居家养老服务条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理下的居家养老志愿服务。以网格化服务管理为手段，发挥联村社区服务团队、联户党员、志愿者和物业服务企业的作用。模型表达服务安排所包含的要素。 -/
def homeCareVolunteerArrangement
    (gridManagement villageTeam householdPartyMembers volunteers propertyProviders elderlyHomeCare : Bool) : Bool :=
  gridManagement && villageTeam && householdPartyMembers && volunteers && propertyProviders && elderlyHomeCare

theorem coordination_requires_volunteer_home_care (g t p v h : Bool) :
    homeCareVolunteerArrangement g t p v h false = false := by
  simp [homeCareVolunteerArrangement]

example : homeCareVolunteerArrangement true true true true true true = true := rfl
example : homeCareVolunteerArrangement false true true true true true = false := rfl
```

</details>

> 第二十八条　鼓励医疗机构、养老机构承接居家养老服务，支持物业服务企业、家政服务企业以及其他社会组织和个人参与居家养老服务，推动居家养老服务融合发展。
> 乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心和居家养老服务机构使用水、电、燃气等，有关单位应当按照居民生活类价格收取费用。

[第 28 条 · 第二款前三项公用事业费用 · 查看 Lean 形式化](衢州市居家养老服务条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款前三项公用事业费用。主体为三类养老服务单位之一且使用水、电或燃气的，按居民生活类价格收费 -/
inductive ServiceUser where
  | townshipCenter | communityCenter | homeCareInstitution | other

inductive Utility where
  | water | electricity | gas | other

def coveredResidentialRate (user : ServiceUser) (utility : Utility) : Bool :=
  (match user with
   | .other => false
   | _ => true) &&
  (match utility with
   | .other => false
   | _ => true)

theorem communityCenterElectricityUsesResidentialRate :
    coveredResidentialRate .communityCenter .electricity = true := rfl

example : coveredResidentialRate .homeCareInstitution .gas = true := rfl
example : coveredResidentialRate .other .water = false := rfl
example : coveredResidentialRate .townshipCenter .other = false := rfl
```

</details>

### [衢州市工业固体废物管理若干规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58)

索引公布日 2026-11-02，施行日 2026-11-02。

> 第四条　产生、收集、贮存、运输、利用、处置工业固体废物的单位应当建立健全污染防治责任制度，明确责任人、责任岗位和管理措施，防止或者减少工业固体废物对环境的污染，对所造成的环境污染依法承担责任。

[第 4 条 · 责任制度明确事项 · 查看 Lean 形式化](衢州市工业固体废物管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任制度明确事项。责任人、责任岗位和管理措施均须明确 -/
def art4Details (person position measures : Bool) : Bool :=
  person && (position && measures)

theorem art4_missing_item (person position measures : Bool)
    (missing : person = false ∨ position = false ∨ measures = false) :
    art4Details person position measures = false := by
  rcases missing with h | h | h <;> simp [art4Details, h]

example : art4Details true true true = true := by decide
example : art4Details true false true = false := by decide
```

</details>

> 第十二条　禁止任何单位和个人在农用地和法律法规禁止的其他地点倾倒、堆放、丢弃、抛撒、遗撒或者焚烧工业固体废物。

[第 12 条 · 工业固体废物的地点禁令 · 查看 Lean 形式化](衢州市工业固体废物管理若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业固体废物的地点禁令。农用地和法律法规禁止的其他地点均适用所列行为禁令 -/
def art12Prohibited (industrialSolidWaste listedAct farmland otherProhibitedSite : Bool) : Bool :=
  industrialSolidWaste && (listedAct && (farmland || otherProhibitedSite))

theorem art12_farmland (otherProhibitedSite : Bool) :
    art12Prohibited true true true otherProhibitedSite = true := by
  simp [art12Prohibited]

example : art12Prohibited true true false true = true := by decide
example : art12Prohibited true false true true = false := by decide
```

</details>

### [衢州市市区电动自行车管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e)

索引公布日 2026-11-02，施行日 2026-11-02。

> 第十七条　已经登记上牌的电动自行车的所有权发生转移的，电动自行车的受让人应当向公安机关交通管理部门交验车辆，申请办理转移登记。

[第 17 条 · 已登记上牌车辆的所有权转移 · 查看 Lean 形式化](衢州市市区电动自行车管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已登记上牌车辆的所有权转移。在触发转移登记义务时，受让人应当交验车辆并申请转移登记。 -/
def transferRequirementsMet (registered ownershipTransferred presented applied : Bool) : Bool :=
  !(registered && ownershipTransferred) || (presented && applied)

theorem transferRequiresBothSteps (presented applied : Bool) :
    transferRequirementsMet true true presented applied = (presented && applied) := by
  cases presented <;> cases applied <;> decide

example : transferRequirementsMet true true true true = true := by decide
example : transferRequirementsMet true true true false = false := by decide
example : transferRequirementsMet true false false false = true := by decide
```

</details>

> 第二十七条　公安机关交通管理部门可以根据道路和交通流量情况，在特定的区域、路段、时段对电动自行车采取临时限制、禁止通行等措施。

[第 27 条 · 临时限制及禁止通行的权限 · 查看 Lean 形式化](衢州市市区电动自行车管理规定.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时限制及禁止通行的权限。公安机关交通管理部门依道路和交通流量情况，在特定区域、路段或时段对电动自行车采取临时措施 -/
def temporaryElectricBicycleRestriction (policeTrafficAuthority roadAndTrafficConditionsConsidered specificArea specificRoadSection specificTime electricBicycle temporaryMeasure : Bool) : Bool :=
  policeTrafficAuthority && roadAndTrafficConditionsConsidered && (specificArea || specificRoadSection || specificTime) && electricBicycle && temporaryMeasure

theorem temporaryElectricBicycleRestrictionBoundary :
    temporaryElectricBicycleRestriction true true true true true true true = true ∧ temporaryElectricBicycleRestriction true true true true true true false = false := by decide

example : temporaryElectricBicycleRestriction true true true true true true true = true := by decide
example : temporaryElectricBicycleRestriction true true true true true true false = false := by decide
```

</details>

> 第二十八条　电动自行车驾驶人违反道路通行规定，但自愿接受交通安全学习教育或者协助交通警察维护交通秩序的，可以从轻或者减轻处罚。
> 违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。

[第 28 条 · 轻微违法不予行政处罚 · 查看 Lean 形式化](衢州市市区电动自行车管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法不予行政处罚。仅建模第二款。不予处罚条件是违法行为轻微、及时纠正且没有造成危害后果。 -/
def qualifiesForNoPenalty (minor correctedTimely harmOccurred : Bool) : Bool :=
  minor && correctedTimely && !harmOccurred

theorem minorViolationNeedsTimelyCorrection (correctedTimely : Bool) :
    qualifiesForNoPenalty true correctedTimely false = correctedTimely := by
  cases correctedTimely <;> decide

example : qualifiesForNoPenalty true true false = true := by decide
example : qualifiesForNoPenalty true false false = false := by decide
example : qualifiesForNoPenalty true true true = false := by decide
```

</details>

### [衢州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0)

索引公布日 2026-11-02，施行日 2026-11-02。

> 第十八条　使用互联网租赁车辆应当爱护车辆，在规定地点有序停放。
> 互联网租赁车辆经营企业应当合理、有序投放车辆，采用设置电子停车围栏等技术手段规范停放秩序，加强车辆停放管理，及时清理随意停放影响通行或者市容市貌的车辆。

[第 18 条 · 互联网租赁车辆随意停放的清理 · 查看 Lean 形式化](衢州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网租赁车辆随意停放的清理。随意停放的车辆影响通行或者市容市貌，经营企业应及时清理 -/
def article18Cleanup (improperlyParked obstructsPassage affectsCityAppearance : Bool) : Bool :=
  improperlyParked && (obstructsPassage || affectsCityAppearance)

theorem article18_cleanup_when_obstructing (affectsCityAppearance : Bool) :
    article18Cleanup true true affectsCityAppearance = true := by
  rfl

example : article18Cleanup true false true = true := by decide
example : article18Cleanup true false false = false := by decide
example : article18Cleanup false true true = false := by decide
```

</details>

> 第三十三条　居民委员会、村民委员会、业主委员会、行业协会等在依法组织制定居民公约、村规民约、管理规约、行业协会章程时，可以根据本条例规定，对文明行为相关内容予以具体约定，由成员共同遵守。

[第 33 条 · 自治规范中的文明行为约定 · 查看 Lean 形式化](衢州市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治规范中的文明行为约定。有权组织可在依法组织制定所列公约、规约或章程时，依据条例具体约定文明行为内容 -/
def article33MaySpecify (eligibleOrganization lawfullyDrafting basedOnRegulation : Bool) : Bool :=
  eligibleOrganization && lawfullyDrafting && basedOnRegulation

theorem article33_no_permission_without_basis (eligibleOrganization lawfullyDrafting : Bool) :
    article33MaySpecify eligibleOrganization lawfullyDrafting false = false := by
  cases eligibleOrganization <;> cases lawfullyDrafting <;> rfl

example : article33MaySpecify true true true = true := by decide
example : article33MaySpecify true false true = false := by decide
```

</details>

### [衢州市残疾人社会服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e)

索引公布日 2024-12-27，施行日 2025-05-01。

> 第四条　市、县（市、区）人民政府统筹协调本行政区域内的残疾人社会服务工作，制定残疾人社会服务支持政策，改善残疾人社会服务设施，加强残疾人社会服务资金保障和资金监管。
> 市、县（市、区）人民政府负责残疾人工作的机构应当组织、协调、指导、督促有关部门做好残疾人社会服务工作。
> 市、县（市、区）残疾人联合会依照法律、法规、章程或者接受政府委托开展残疾人社会服务工作，指导、管理各类残疾人有关协会。乡镇、街道残疾人联合会应当至少选聘一名残疾人工作专职委员，专职从事残疾人工作。
> 市、县（市、区）有关部门、群团组织按照各自职责，做好残疾人社会服务相关工作。

[第 4 条 · 第三款专职委员的最低选聘人数 · 查看 Lean 形式化](衢州市残疾人社会服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款专职委员的最低选聘人数。乡镇、街道残疾人联合会至少选聘一名残疾人工作专职委员 -/
def meetsFullTimeStaffing (fullTimeMembers : Nat) : Prop :=
  1 ≤ fullTimeMembers

theorem qualifiedStaffingHasFullTimeMember (n : Nat)
    (h : meetsFullTimeStaffing n) : n ≠ 0 := by
  intro hz
  subst n
  exact (by decide : ¬ (1 ≤ (0 : Nat))) h

example : meetsFullTimeStaffing 1 := by
  unfold meetsFullTimeStaffing
  decide
example : ¬ meetsFullTimeStaffing 0 := by
  unfold meetsFullTimeStaffing
  decide
```

</details>

> 第十八条　持证残疾人可以免费乘坐市内、城乡公共汽车。
> 交通运输主管部门应当制定无障碍公共汽车和出租车投放市场的相关政策。
> 无障碍停车位优先供肢体残疾人驾驶或者乘坐的机动车使用，其他行动不便的残疾人、老年人、孕妇、婴幼儿等驾驶或者乘坐的机动车可以在无障碍停车位充足的情况下使用。任何单位和个人不得非法占用无障碍停车位，影响其功能正常和安全使用。

[第 18 条 · 第三款无障碍停车位的使用顺位 · 查看 Lean 形式化](衢州市残疾人社会服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款无障碍停车位的使用顺位。肢体残疾人驾驶或乘坐的机动车优先使用，其他列举对象驾驶或乘坐的机动车仅在车位充足时可使用 -/
inductive ParkingCategory where
  | physicalDisabilityVehicle
  | otherListedVehicle
  | outsideListedGroups

def mayUseAccessibleSpace (category : ParkingCategory) (sufficient : Bool) : Bool :=
  match category with
  | .physicalDisabilityVehicle => true
  | .otherListedVehicle => sufficient
  | .outsideListedGroups => false

theorem otherVehicleNeedsSufficientSpaces (sufficient : Bool)
    (h : mayUseAccessibleSpace .otherListedVehicle sufficient = true) :
    sufficient = true := h

example : mayUseAccessibleSpace .physicalDisabilityVehicle false = true := by decide
example : mayUseAccessibleSpace .otherListedVehicle true = true := by decide
example : mayUseAccessibleSpace .otherListedVehicle false = false := by decide
```

</details>

### [衢州市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958)

索引公布日 2024-10-11，施行日 2024-12-01。

> 第十四条　需要供应建设用地的建设项目，住房和城乡建设主管部门应当将海绵城市建设要求纳入该项目建设条件。
> 不涉及供应建设用地的建设项目或者改造项目，建设单位应当按照有关规定和海绵城市专项规划落实海绵城市建设要求。

[第 14 条 · 海绵城市建设要求的落实主体 · 查看 Lean 形式化](衢州市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市建设要求的落实主体。根据项目是否需要供应建设用地区分义务主体与落实方式 -/
inductive SpongeRequirementRoute where
  | constructionConditionsByHousingAuthority
  | implementationByDeveloperUnderRulesAndPlan
  deriving DecidableEq

def spongeRequirementRoute (needsConstructionLandSupply : Bool) : SpongeRequirementRoute :=
  if needsConstructionLandSupply then .constructionConditionsByHousingAuthority
  else .implementationByDeveloperUnderRulesAndPlan

theorem landSupplyDeterminesImplementation (needsSupply : Bool) :
    spongeRequirementRoute needsSupply = .constructionConditionsByHousingAuthority ↔
      needsSupply = true := by
  cases needsSupply <;> decide

example : spongeRequirementRoute true = .constructionConditionsByHousingAuthority := rfl
example : spongeRequirementRoute false = .implementationByDeveloperUnderRulesAndPlan := rfl
example : spongeRequirementRoute false ≠ .constructionConditionsByHousingAuthority := by decide
```

</details>

> 第十五条　海绵城市设施应当与建设项目主体工程同步规划、同步设计、同步施工、同步竣工验收、同步投入使用。

[第 15 条 · 海绵城市设施与主体工程的同步要求 · 查看 Lean 形式化](衢州市海绵城市建设管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施与主体工程的同步要求。规划、设计、施工、竣工验收、投入使用五个环节均须同步 -/
def spongeFacilitySynchronized
    (planning design construction finalAcceptance entryIntoUse : Bool) : Bool :=
  planning && design && construction && finalAcceptance && entryIntoUse

theorem constructionDelayBreaksSynchronization
    (planning design finalAcceptance entryIntoUse : Bool) :
    spongeFacilitySynchronized planning design false finalAcceptance entryIntoUse = false := by
  simp [spongeFacilitySynchronized]

example : spongeFacilitySynchronized true true true true true = true := rfl
example : spongeFacilitySynchronized true true true false true = false := rfl
```

</details>

### [衢州市烟花爆竹经营燃放管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8)

索引公布日 2026-11-02，施行日 2026-11-02。

> 第四条　本市行政区域内城市建成区禁止经营、燃放烟花爆竹，城市建成区的具体范围由市、县（市）人民政府确定并向社会公布。
> 县（市、区）人民政府可以根据本行政区域的实际情况，确定城市建成区外的其他禁止经营、燃放烟花爆竹的区域并向社会公布。

[第 4 条 · 建成区及另划区域的行政公示 · 查看 Lean 形式化](衢州市烟花爆竹经营燃放管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建成区及另划区域的行政公示。建成区范围由市或县（市）政府确定并公布，县（市、区）政府另划区域也须公布 -/
inductive AreaPublicationCase where
  | builtUpBoundary
  | designatedOutsideBoundary
  | outsideWithoutDesignation

def mustPublishArea : AreaPublicationCase → Bool
  | .builtUpBoundary | .designatedOutsideBoundary => true
  | .outsideWithoutDesignation => false

theorem determinedAreaMustBePublished :
    mustPublishArea .builtUpBoundary = true ∧
    mustPublishArea .designatedOutsideBoundary = true := ⟨rfl, rfl⟩

example : mustPublishArea .designatedOutsideBoundary = true := rfl
example : mustPublishArea .outsideWithoutDesignation = false := rfl
```

</details>

> 第五条　禁止在本规定第四条规定区域外的下列地点及其周边五十米距离范围内燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位、历史建筑保护范围；
> （三）车站、码头、机场等交通枢纽及铁路线路安全保护区内；
> （四）医疗机构、幼儿园、中小学校、敬老院、宗教活动场所；
> （五）旅游景区、商品交易市场、公园、公墓等公共场所；
> （六）易燃易爆物品、危险化学品的生产、储存单位和重点消防安全工矿企业；
> （七）输变电设施安全保护区内；
> （八）军事设施保护区域；
> （九）山林、草原等重点防火区；
> （十）高层建筑住宅小区；
> （十一）法律、法规和规章禁止的其他地点。

[第 5 条 · 第四条规定区域外列明的民用公共场所本址 · 查看 Lean 形式化](衢州市烟花爆竹经营燃放管理规定.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条规定区域外列明的民用公共场所本址。列举的旅游景区、商品交易市场、公园和公墓本址属于本条禁放地点。此模型只涵盖第五项列举的场所本址。 -/
inductive PublicVenue where
  | touristAttraction | tradingMarket | park | cemetery | unclassified
  deriving DecidableEq

def articleFiveListedPublicSite (outsideArticleFourArea : Bool) (venue : PublicVenue) : Bool :=
  outsideArticleFourArea &&
    match venue with
    | .touristAttraction | .tradingMarket | .park | .cemetery => true
    | .unclassified => false

theorem public_park_covered_by_site_prohibition :
    articleFiveListedPublicSite true .park = true := rfl

example : articleFiveListedPublicSite true .cemetery = true := rfl
example : articleFiveListedPublicSite false .park = false := rfl
example : articleFiveListedPublicSite true .unclassified = false := rfl
```

</details>

> 第十条　烟花爆竹零售经营网点在本规定第四条禁止区域外的布设，应当按照总量控制、保障安全、合理布局的原则，由县（市、区）应急管理部门征求乡（镇）人民政府、街道办事处的意见后确定。

[第 10 条 · 第四条禁止区域外零售网点的行政布设程序 · 查看 Lean 形式化](衢州市烟花爆竹经营燃放管理规定.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条禁止区域外零售网点的行政布设程序。县级应急管理部门征求乡镇政府、街道办事处意见后确定，同时遵守三个布设原则。 -/
def retailLayoutComplies (countyDepartment consulted totalControl safety rationalLayout : Bool) : Bool :=
  countyDepartment && consulted && totalControl && safety && rationalLayout

theorem layout_requires_consultation (department totalControl safety layout : Bool) :
    retailLayoutComplies department false totalControl safety layout = false := by
  cases department <;> rfl

example : retailLayoutComplies true true true true true = true := rfl
example : retailLayoutComplies true false true true true = false := rfl
example : retailLayoutComplies true true false true true = false := rfl
```

</details>

> 第十二条　在本规定第四条规定区域内，具有餐饮住宿综合功能的宾馆、酒店，应当在醒目位置明示禁止燃放烟花爆竹。
> 从事餐饮住宿、婚庆典礼、殡葬服务的单位和个人，在本规定第四条、第五条规定区域、地点开展经营活动的，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹的有关服务。

[第 12 条 · 第一款宾馆酒店公示义务 · 查看 Lean 形式化](衢州市烟花爆竹经营燃放管理规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款宾馆酒店公示义务。位于第四条区域内且具餐饮住宿综合功能的宾馆酒店应在醒目位置明示 -/
def mustPostHotelNotice (inArticleFourArea hasDiningAndLodging : Bool) : Bool :=
  inArticleFourArea && hasDiningAndLodging

theorem hotelPostingRequiresBothConditions (inArea combined : Bool) :
    mustPostHotelNotice inArea combined = true ↔ inArea = true ∧ combined = true := by
  cases inArea <;> cases combined <;> decide

example : mustPostHotelNotice true true = true := rfl
example : mustPostHotelNotice true false = false := rfl
example : mustPostHotelNotice false true = false := rfl
```

</details>

> 第二十三条　在烟花爆竹管理工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 23 条 · 管理工作中公职责任处分 · 查看 Lean 形式化](衢州市烟花爆竹经营燃放管理规定.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理工作中公职责任处分。有管理职责且发生所列失职、滥权或徇私行为时，由有权机关依法对直接责任人员处分。 -/
def disciplinaryConditions (managementDuty neglect abuse favoritism directResponsibility competentAuthority : Bool) : Bool :=
  managementDuty && (neglect || abuse || favoritism) && directResponsibility && competentAuthority

theorem discipline_requires_direct_responsibility (d n a f c : Bool) :
    disciplinaryConditions d n a f false c = false := by
  simp [disciplinaryConditions]

example : disciplinaryConditions true false true false true true = true := rfl
example : disciplinaryConditions true false true false false true = false := rfl
example : disciplinaryConditions true false false false true true = false := rfl
```

</details>

### [衢州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b)

索引公布日 2026-04-09，施行日 2026-04-09。

> 第三十条　物业服务用房的配置应当在开发用地出让条件中明确。建设单位应当按照建设工程规划许可证载明的地上总建筑面积不低于千分之七的比例配置物业服务用房；但物业管理区域内的物业均为非住宅的，按建设工程规划许可证载明的地上总建筑面积的千分之三配置物业服务用房。自然资源和规划部门批建为商业或者办公用途的地下部分建筑面积应当计入地上总建筑面积计算基数。
> 物业服务用房应当集中配置。每处物业服务用房建筑面积不得少于二十平方米。业主委员会办公用房可以从物业服务用房中安排。
> 物业服务用房应当是地面以上的房屋，安排在物业管理区域中心区域或者主要出入口附近。物业服务用房所在楼层一般不得高于三层。

[第 30 条 · 第一款配置比例和计算基数 · 查看 Lean 形式化](衢州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款配置比例和计算基数。商业或办公用途的获批地下建筑面积计入基数，全非住宅按千分之三配置，其他情形至少千分之七 -/
def serviceRoomAllocation (allNonresidential : Bool)
    (aboveGround approvedUnderground allocated : Nat) : Prop :=
  let base := aboveGround + approvedUnderground
  if allNonresidential then 1000 * allocated = 3 * base
  else 7 * base ≤ 1000 * allocated

theorem nonresidentialAreaExact (aboveGround approvedUnderground allocated : Nat) :
    serviceRoomAllocation true aboveGround approvedUnderground allocated ↔
      1000 * allocated = 3 * (aboveGround + approvedUnderground) := by
  rfl

example : serviceRoomAllocation false 9000 1000 70 := by
  unfold serviceRoomAllocation
  decide

example : ¬ serviceRoomAllocation false 9000 1000 69 := by
  unfold serviceRoomAllocation
  decide

example : serviceRoomAllocation true 9000 1000 30 := by
  unfold serviceRoomAllocation
  decide

example : ¬ serviceRoomAllocation true 9000 1000 27 := by
  unfold serviceRoomAllocation
  decide
```

</details>

> 第三十五条　业主委员会和物业服务人签订物业服务合同时，可以约定设立物业服务费专门账户，或者第三方平台代收代付。
> 按照前款方式签订物业服务合同的，可以约定由业主委员会组织全体业主对物业服务人进行服务质量评价，并做好评价结果的运用。县（市、区）物业主管部门、街道办事处、乡（镇）人民政府应当对服务质量评价进行指导。

[第 35 条 · 两款关于合同约定的衔接 · 查看 Lean 形式化](衢州市物业管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款关于合同约定的衔接。物业服务合同采取设立专门账户或由第三方平台代收代付的方式之一时，可以约定由业主委员会组织服务质量评价 -/
def evaluationClauseAvailable (dedicatedAccount thirdPartyCollectionAndPayment : Bool) :
    Bool :=
  dedicatedAccount || thirdPartyCollectionAndPayment

theorem evaluationContractRoute (dedicatedAccount thirdPartyCollectionAndPayment : Bool) :
    evaluationClauseAvailable dedicatedAccount thirdPartyCollectionAndPayment = true ↔
      dedicatedAccount = true ∨ thirdPartyCollectionAndPayment = true := by
  simp [evaluationClauseAvailable]

example : evaluationClauseAvailable true false = true := by decide
example : evaluationClauseAvailable false true = true := by decide
example : evaluationClauseAvailable false false = false := by decide
```

</details>

### [衢州市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5)

2018年9月29日市人大常委会通过，11月30日省人大常委会批准，2019年5月1日起施行。

> 第十九条　电梯维护保养单位应当遵守下列规定：
> （一）定期对电梯进行维护保养，在电梯的显著位置载明近期电梯维护保养记录；
> （二）实施维护保养期间采取围蔽、警示等安全防护措施，防止意外发生；
> （三）不得设置技术障碍或者变相设置技术障碍，影响电梯的正常使用和维护保养；
> （四）不得转包、分包，或者变相转包、分包电梯维护保养业务；
> （五）制定应急救援预案，公布应急救援电话，实行二十四小时值班制度；接到电梯困人故障报告后，城市建成区范围内应当在三十分钟内到达现场并实施救援，其他地区一般不得超过一小时；
> （六）法律、法规、规章、安全技术规范规定的其他要求。
> 鼓励维护保养单位采用信息管理技术对电梯维护保养质量和维护保养行为实施监控。
> 违反本条第一款第二项、第三项、第四项规定的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
> 违反本条第一款第一项、第五项，未定期对电梯进行维护保养，未制定应急救援预案、公布应急救援电话或者实行二十四小时值班制度的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。

[第 19 条 · 第一款第五项后段 · 查看 Lean 形式化](衢州市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条第一款第五项。按接到困人故障报告起至到场并着手救援的整数秒数比较，
不将“其他地区一般不得超过一小时”绝对化，不判断特殊情形、救援是否完成或处罚。
原文对照 https://lawtext.github.io/regulations/%E6%B5%99%E6%B1%9F/2c90e5b9681cdbbd01683bef7f0809a5/ -/
def ordinaryWindow (builtUp : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if builtUp then 30 else 60) * 60

theorem distinctWindows (seconds : Nat) :
    (¬ ordinaryWindow true seconds ∧ ordinaryWindow false seconds) ↔
      1800 < seconds ∧ seconds ≤ 3600 := by
  simp [ordinaryWindow]

example : ordinaryWindow true 1800 := by simp [ordinaryWindow]
example : ¬ ordinaryWindow true 1801 ∧ ordinaryWindow false 1801 := by simp [ordinaryWindow]
```

</details>

### [衢州市矛盾纠纷预防和多元化解条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e)

索引公布日 2025-12-05，施行日 2026-02-01。

> 第十一条　各级人民政府及有关部门应当依法及时、准确地公开政府信息，对重大政策、突发事件等进行针对性、权威性的解读和宣传，发现引发或者可能引发矛盾纠纷的虚假或者不完整、不准确信息的，应当发布准确的政府信息予以澄清。

[第 11 条 · 政府信息澄清 · 查看 Lean 形式化](衢州市矛盾纠纷预防和多元化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府信息澄清。将存在真实性、完整性或准确性问题且已引发或可能引发纠纷的信息纳入澄清规则 -/
def clarificationRequired (discovered falseInfo incomplete inaccurate
    actualDispute potentialDispute : Bool) : Bool :=
  discovered && (falseInfo || incomplete || inaccurate) && (actualDispute || potentialDispute)

theorem potentialDisputeFromIncompleteInformation :
    clarificationRequired true false true false false true = true := by decide

example : clarificationRequired true false false true true false = true := by decide
example : clarificationRequired true false true false false false = false := by decide
```

</details>

> 第二十一条　当事人可以通过县（市、区）社会治安综合治理机构和乡（镇）、街道矛盾纠纷受理平台提出矛盾纠纷化解申请，也可以向有关单位直接提出。
> 县（市、区）社会治安综合治理机构和乡（镇）、街道矛盾纠纷受理平台或者有关单位接到申请后，应当告知当事人相关矛盾纠纷化解方式的成本和风险，引导其选择成本较低、对抗性较弱、有利于修复关系的方式化解矛盾纠纷。

[第 21 条 · 接收化解申请后的告知 · 查看 Lean 形式化](衢州市矛盾纠纷预防和多元化解条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接收化解申请后的告知。受理平台、县级综合治理机构或有关单位接到申请后，应告知成本和风险 -/
inductive DisputeApplicationRecipient where
  | countyGovernance | localPlatform | relevantUnit | other

def applicationNoticeRequired (recipient : DisputeApplicationRecipient) (received : Bool) : Bool :=
  match recipient with
  | .countyGovernance | .localPlatform | .relevantUnit => received
  | .other => false

def applicationNoticeSatisfied (recipient : DisputeApplicationRecipient)
    (received costDisclosed riskDisclosed : Bool) : Bool :=
  !applicationNoticeRequired recipient received || (costDisclosed && riskDisclosed)

theorem directRecipientOwesNotice (cost risk : Bool) :
    applicationNoticeSatisfied .relevantUnit true cost risk = (cost && risk) := rfl

example : applicationNoticeSatisfied .localPlatform true true true = true := by decide
example : applicationNoticeSatisfied .countyGovernance true true false = false := by decide
```

</details>

### [衢州市碳账户建设和应用条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f)

索引公布日 2025-12-31，施行日 2026-05-01。

> 第十四条　下列数据应当依法向工业企业碳账户归集：
> （一）年综合能源消费总量一千吨标准煤以上的工业企业依法按月提供的能源利用状况；
> （二）供电、供气、供热等供能单位依法按月提供的通过隐私保护计算的前项规定企业的能源消费数据。
> 工业企业碳账户建设部门应当对前款用能单位和供能单位提供的数据，运用数据质量校核算法模型进行比对校验。

[第 14 条 · 第一款第一项 · 查看 Lean 形式化](衢州市碳账户建设和应用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项。按工业企业年综合能源消费总量一千吨标准煤的边界判断按月提供能源利用状况的情形 -/
def monthlyEnergyReporting (industrialEnterprise : Bool) (annualStandardCoalTonnes : Nat) : Prop :=
  industrialEnterprise = true ∧ 1000 ≤ annualStandardCoalTonnes

theorem monthlyEnergyReportingMonotone {industrialEnterprise : Bool} {a b : Nat}
    (h : monthlyEnergyReporting industrialEnterprise a) (growth : a ≤ b) :
    monthlyEnergyReporting industrialEnterprise b :=
  ⟨h.1, Nat.le_trans h.2 growth⟩

example : monthlyEnergyReporting true 1000 := ⟨rfl, by decide⟩
example : ¬ monthlyEnergyReporting true 999 := fun h => (by decide : ¬ 1000 ≤ 999) h.2
```

</details>

> 第二十二条　市发展改革部门会同生态环境部门为年设计综合能源消费总量一千吨标准煤以上或者年设计煤炭消费量一千吨以上的新增固定资产投资项目设立项目碳账户，监测和核算项目试生产、生产、运行的碳排放总量和强度。
> 项目碳账户在项目建成投用并实施碳排放监测满一年，经发展改革部门认定符合节能审查和碳排放评价意见后，予以销户，该项目碳排放纳入单位碳账户管理。

[第 22 条 · 项目碳账户设立与销户条件 · 查看 Lean 形式化](衢州市碳账户建设和应用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目碳账户设立与销户条件。新增固定资产投资项目达到任一能源设计门槛应设立账户，已有账户在满足投用、监测时长和发展改革部门认定条件后予以销户 -/
def projectAccountRequired (newFixedAssetProject : Bool) (standardCoalTonnes coalTonnes : Nat) : Prop :=
  newFixedAssetProject = true ∧ (1000 ≤ standardCoalTonnes ∨ 1000 ≤ coalTonnes)

def projectAccountClosureDue (inUseAfterCompletion : Bool) (fullMonitoringMonths : Nat)
    (complianceRecognizedByDevelopmentReformOffice : Bool) : Prop :=
  inUseAfterCompletion = true ∧ 12 ≤ fullMonitoringMonths ∧
    complianceRecognizedByDevelopmentReformOffice = true

theorem coalThresholdSuffices (standardCoalTonnes coalTonnes : Nat)
    (coalThreshold : 1000 ≤ coalTonnes) :
    projectAccountRequired true standardCoalTonnes coalTonnes :=
  ⟨rfl, Or.inr coalThreshold⟩

example : projectAccountRequired true 999 1000 := coalThresholdSuffices 999 1000 (by decide)
example : ¬ projectAccountRequired true 999 999 := by unfold projectAccountRequired; decide
example : projectAccountClosureDue true 12 true := by unfold projectAccountClosureDue; decide
example : ¬ projectAccountClosureDue true 12 false := by unfold projectAccountClosureDue; decide
```

</details>

> 第三十八条　本条例自2026年5月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [衢州市科创平台高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e)

索引公布日 2024-12-18，施行日 2025-03-01。

> 第十条　强化企业科技创新主体地位，鼓励企业和其他社会力量设立科创平台，引进和培养科学技术人才，实施科技计划项目，提高科技创新能力。
> 支持社会力量设立的科创平台申报科学技术、发展改革、经济和信息化等主管部门认定的重点实验室、技术创新中心（产业创新中心、制造业创新中心）、新型研发机构、企业研究院、工程研究中心、企业技术中心等。
> 县级以上人民政府及其有关部门应当按照国家、省、市相关规定做好科创平台认定工作，并将申报条件、评审程序、认定结果等予以公开，提供精准便捷服务。

[第 10 条 · 第三款的认定信息公开 · 查看 Lean 形式化](衢州市科创平台高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的认定信息公开。将申报条件、评审程序与认定结果分别作为公开事项 -/
def RecognitionDisclosure (conditions procedure result : Bool) : Prop :=
  conditions = true ∧ procedure = true ∧ result = true

theorem recognitionDisclosure_iff (conditions procedure result : Bool) :
    RecognitionDisclosure conditions procedure result ↔
      (conditions && procedure && result) = true := by
  unfold RecognitionDisclosure
  cases conditions <;> cases procedure <;> cases result <;> decide

example : RecognitionDisclosure true true true := by unfold RecognitionDisclosure; decide
example : ¬ RecognitionDisclosure true false true := by unfold RecognitionDisclosure; decide
```

</details>

> 第三十五条　有关单位和个人在推进科创活动过程中，作出的决策未能实现预期目标，但符合法律法规以及国家、浙江省和本市有关规定，且勤勉尽责、未牟取非法利益的，不作负面评价，依法免除相关责任。
> 有关单位和个人承担探索性强、不确定性高的科技计划项目，未能形成预期科技成果，但已严格履行科技项目合同，未违反诚信要求的，不作负面评价，依法免除相关责任。

[第 35 条 · 第二款的科技计划项目免责条件 · 查看 Lean 形式化](衢州市科创平台高质量发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的科技计划项目免责条件。探索性强且不确定性高的项目未形成预期成果时，审查合同履行和诚信要求 -/
def ProjectProtection
    (exploratory uncertain missingResult contractFulfilled integrityKept : Bool) : Prop :=
  exploratory = true ∧ uncertain = true ∧ missingResult = true ∧
    contractFulfilled = true ∧ integrityKept = true

theorem projectProtection_iff
    (exploratory uncertain missingResult contractFulfilled integrityKept : Bool) :
    ProjectProtection exploratory uncertain missingResult contractFulfilled integrityKept ↔
      (exploratory && uncertain && missingResult && contractFulfilled && integrityKept) = true := by
  unfold ProjectProtection
  cases exploratory <;> cases uncertain <;> cases missingResult <;>
    cases contractFulfilled <;> cases integrityKept <;> decide

example : ProjectProtection true true true true true := by unfold ProjectProtection; decide
example : ¬ ProjectProtection true true true false true := by unfold ProjectProtection; decide
```

</details>

### [衢州市职业教育校企合作促进条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049)

索引公布日 2023-01-06，施行日 2023-05-01。

> 第十九条　职业学校应当将参与企业实践作为教师工作量和教学业绩考核的内容，在校企合作中取得的实践成果，可以视同教科研成果。

[第 19 条 · 职业学校教师考核与成果认定 · 查看 Lean 形式化](衢州市职业教育校企合作促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业学校教师考核与成果认定。教师参加企业实践时，职业学校应将该实践同时纳入工作量和教学业绩考核。校企合作实践成果可视同教科研成果，学校可以自行选择是否作此认定 -/
def practiceAssessmentComplies (participatedInEnterprisePractice workloadIncluded
    teachingPerformanceIncluded : Bool) : Bool :=
  !participatedInEnterprisePractice || (workloadIncluded && teachingPerformanceIncluded)

def researchOutputTreatmentComplies (obtainedThroughSchoolEnterpriseCooperation
    claimsResearchOutputTreatment : Bool) : Bool :=
  !claimsResearchOutputTreatment || obtainedThroughSchoolEnterpriseCooperation

theorem enterprisePracticeCountsInBothAssessments
    (workloadIncluded teachingPerformanceIncluded : Bool) :
    practiceAssessmentComplies true workloadIncluded teachingPerformanceIncluded = true ↔
    workloadIncluded = true ∧ teachingPerformanceIncluded = true := by
  cases workloadIncluded <;> cases teachingPerformanceIncluded <;> decide

theorem researchOutputTreatmentIsOptionalForCooperationResults
    (claimsResearchOutputTreatment : Bool) :
    researchOutputTreatmentComplies true claimsResearchOutputTreatment = true := by
  cases claimsResearchOutputTreatment <;> rfl

example : practiceAssessmentComplies true true true = true := rfl
example : practiceAssessmentComplies true false true = false := rfl
example : practiceAssessmentComplies true true false = false := rfl
example : practiceAssessmentComplies false false false = true := rfl
example : researchOutputTreatmentComplies true true = true := rfl
example : researchOutputTreatmentComplies true false = true := rfl
example : researchOutputTreatmentComplies false true = false := rfl
example : researchOutputTreatmentComplies false false = true := rfl
```

</details>

> 第二十条　职业学校开展校企合作取得的收入，可以用于促进职业学校改善办学条件和激励教师等参与校企合作。
> 职业学校与企业合作建立的生产性实习实训基地取得的收益，可以依法用于补充办学经费和支付相关人员报酬等。

[第 20 条 · 校企合作收入与实训基地收益的列举用途 · 查看 Lean 形式化](衢州市职业教育校企合作促进条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校企合作收入与实训基地收益的列举用途。合作收入可用于改善办学条件和激励参与，实训基地收益可依法用于补充办学经费和支付有关人员报酬 -/
inductive CooperationRevenueUse where
  | improveSchoolConditions | encourageParticipation | supplementSchoolFunds | payRelevantStaff

def listedCooperationIncomeUse : CooperationRevenueUse → Bool
  | .improveSchoolConditions | .encourageParticipation => true
  | _ => false

def listedBaseRevenueUse (lawful : Bool) : CooperationRevenueUse → Bool
  | .supplementSchoolFunds | .payRelevantStaff => lawful
  | _ => false

theorem baseRevenuePayRequiresLawfulness (lawful : Bool) :
    listedBaseRevenueUse lawful .payRelevantStaff = true ↔ lawful = true := Iff.rfl

example : listedCooperationIncomeUse .encourageParticipation = true := rfl
example : listedBaseRevenueUse true .supplementSchoolFunds = true := rfl
example : listedBaseRevenueUse false .payRelevantStaff = false := rfl
```

</details>

### [衢州市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f)

索引公布日 2026-11-02，施行日 2026-11-02。

> 第二条　本条例所称餐厨垃圾，是指从事餐饮服务、集体供餐、食品生产加工等活动的单位（含个体工商户）在生产经营过程中产生的食物残余和废弃食用油脂。
> 废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物。

[第 2 条 · 餐厨垃圾定义 · 查看 Lean 形式化](衢州市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾定义。从产生单位、生产经营环节及废物类别判断 -/
inductive WasteKind where
  | foodRemnant | inedibleAnimalOrPlantOil | oilWaterMixture | other
  deriving DecidableEq

def isKitchenWaste (coveredBusiness generatedInOperations : Bool)
    (waste : WasteKind) : Bool :=
  coveredBusiness && generatedInOperations && decide (waste ≠ .other)

theorem oilWaterMixtureFromBusinessCounts (coveredBusiness generatedInOperations : Bool)
    (hBusiness : coveredBusiness = true) (hOperations : generatedInOperations = true) :
    isKitchenWaste coveredBusiness generatedInOperations .oilWaterMixture = true := by
  subst coveredBusiness
  subst generatedInOperations
  decide

example : isKitchenWaste true true .foodRemnant = true := by decide
example : isKitchenWaste true false .inedibleAnimalOrPlantOil = false := by decide
example : isKitchenWaste true true .other = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [衢州市人大代表联络站工作条例](原文/衢州市人大代表联络站工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 8 条 · 制定编制主体](条文补录2201.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L13) · [11](衢州市人大代表联络站工作条例.lean#L11) · [12](衢州市人大代表联络站工作条例.lean#L36) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 公示公开要求](条文补录2401.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 周期办理](条文补录1201.lean#L26) · [第 20 条 · 并列行动分别核对](条文补录6001.lean#L10) · [21](衢州市人大代表联络站工作条例.lean#L63) · [第 22 条 · 逐年办理](条文补录1201.lean#L39) · [第 23 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 26 条 · 何时开始施行](条文补录14201.lean#L14) |
| [衢州市优化涉企服务若干规定](原文/衢州市优化涉企服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [11](衢州市优化涉企服务若干规定.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 支持职责核对](条文补录2801.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L28) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L32) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 23 条 · 数量上限](条文补录101.lean#L13) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L25) · [25](衢州市优化涉企服务若干规定.lean#L27) · [第 26 条 · 明示途径核对](条文补录2701.lean#L25) · [第 27 条 · 义务与禁止](条文补录601.lean#L27) · [第 28 条 · 义务](行为规范001.lean#L36) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 分句条件义务](条文补录601.lean#L40) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L14) |
| [衢州市信安湖保护条例](原文/衢州市信安湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L32) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L43) · [第 9 条 · 分句条件义务](条文补录601.lean#L53) · [第 10 条 · 分项义务](条文补录301.lean#L55) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 12 条 · 周期办理](条文补录1201.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [14](衢州市信安湖保护条例.lean#L11) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 义务](行为规范001.lean#L47) · [第 17 条 · 并列两项任务](条文补录1101.lean#L13) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 19 条 · 并列义务](条文补录401.lean#L41) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L13) · [21](衢州市信安湖保护条例.lean#L29) · [第 22 条 · 禁止行为](条文补录001.lean#L27) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 24 条 · 规定要求核对](条文补录1401.lean#L26) · [第 25 条 · 责任转致核对](条文补录3301.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L43) · [第 28 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 29 条 · 何时开始施行](条文补录14201.lean#L28) |
| [衢州市养犬管理条例](原文/衢州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 7 条 · 分句条件义务](条文补录601.lean#L66) · [第 8 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [10](衢州市养犬管理条例.lean#L11) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 分项义务](条文补录301.lean#L77) · [第 14 条 · 分项义务](条文补录301.lean#L98) · [第 15 条 · 期限余量](数值规则.lean#L24) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 规定要求核对](条文补录1401.lean#L39) · [第 19 条 · 分项义务](条文补录301.lean#L120) · [第 20 条 · 禁令和义务分句分别核对](条文补录14804.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L142) · [第 22 条 · 全部条件](条文补录001.lean#L56) · [第 23 条 · 分项义务](条文补录301.lean#L163) · [第 24 条 · 条件义务](条文补录401.lean#L67) · [25](衢州市养犬管理条例.lean#L42) · [第 26 条 · 分句条件义务](条文补录601.lean#L79) · [第 27 条 · 办理程度核对](条文补录2501.lean#L26) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [第 29 条 · 责任转致核对](条文补录3301.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L73) · [第 31 条 · 罚款区间](条文补录001.lean#L96) · [第 32 条 · 何时开始施行](条文补录001.lean#L114) |
| [衢州市农村住房建设管理条例](原文/衢州市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14801.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L61) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L64) · [8](衢州市农村住房建设管理条例.lean#L11) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 10 条 · 日数余量](条文补录001.lean#L127) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [12](衢州市农村住房建设管理条例.lean#L70) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 16 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 任一情形](条文补录001.lean#L143) · [20](衢州市农村住房建设管理条例.lean#L38) · [第 21 条 · 数量下限](条文补录101.lean#L25) · [第 22 条 · 条件义务](条文补录401.lean#L93) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L69) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [第 28 条 · 禁止行为逐份记录核对](条文补录9101.lean#L30) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 32 条 · 同句分段核对义务与禁止](条文补录14803.lean#L12) · [第 33 条 · 工作日数余量](条文补录001.lean#L162) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 36 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 37 条 · 义务](行为规范001.lean#L73) · [第 38 条 · 协助职责核对](条文补录2801.lean#L39) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 40 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 41 条 · 责任转致核对](条文补录3301.lean#L40) · [第 42 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [43](衢州市农村住房建设管理条例.lean#L91) · [第 44 条 · 何时开始施行](条文补录14201.lean#L42) |
| [衢州市制定地方性法规条例](原文/衢州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 5 条 · 义务](行为规范001.lean#L80) · [第 6 条 · 条件义务](条文补录401.lean#L106) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L65) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 21 条 · 过半数](条文补录101.lean#L39) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [28](衢州市制定地方性法规条例.lean#L11) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [30](衢州市制定地方性法规条例.lean#L27) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 派员职责核对](条文补录2801.lean#L78) · [第 33 条 · 分句条件义务](条文补录601.lean#L105) · [第 34 条 · 数量下限](条文补录101.lean#L52) · [第 35 条 · 报告报送要求](条文补录2401.lean#L24) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 37 条 · 条件义务](条文补录401.lean#L158) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 过半数](条文补录101.lean#L65) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 41 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 42 条 · 可选办理方式](条文补录3101.lean#L68) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 阶段义务](条文补录501.lean#L54) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 48 条 · 期限余量](数值规则.lean#L51) · [第 49 条 · 清单义务适用](条文补录2001.lean#L13) · [第 50 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L171) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 55 条 · 义务](行为规范001.lean#L84) · [第 56 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 57 条 · 过半数](条文补录101.lean#L80) · [第 58 条 · 何时开始施行](条文补录14201.lean#L56) |
| [衢州市南孔文化传承发展条例](原文/衢州市南孔文化传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 层级履行核对](条文补录4701.lean#L43) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 登记备案要求](条文补录2401.lean#L37) · [第 11 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 数量下限](条文补录101.lean#L97) · [14](衢州市南孔文化传承发展条例.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L95) · [20](衢州市南孔文化传承发展条例.lean#L30) · [第 21 条 · 义务](行为规范001.lean#L99) · [第 22 条 · 分句条件义务](条文补录601.lean#L118) · [第 23 条 · 义务](行为规范001.lean#L103) · [第 24 条 · 义务](行为规范001.lean#L107) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 26 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L111) · [第 28 条 · 办理程度核对](条文补录2501.lean#L65) · [第 29 条 · 加强工作](条文补录1701.lean#L51) · [第 30 条 · 义务](行为规范001.lean#L115) · [第 31 条 · 义务](行为规范001.lean#L119) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 33 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L123) · [第 35 条 · 并列五项任务](条文补录1101.lean#L26) · [第 36 条 · 并列五项任务](条文补录1101.lean#L39) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 40 条 · 义务](行为规范001.lean#L127) · [第 41 条 · 法律法规转致](条文补录1001.lean#L26) · [第 42 条 · 罚款区间](数值规则.lean#L64) · [第 43 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 45 条 · 何时开始施行](条文补录001.lean#L178) |
| [衢州市历史文化街区保护条例](原文/衢州市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L181) · [第 3 条 · 条件义务](条文补录401.lean#L197) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 决定审批主体](条文补录2201.lean#L25) · [第 12 条 · 分项义务](条文补录301.lean#L199) · [第 13 条 · 并列义务](条文补录401.lean#L210) · [第 14 条 · 数量下限](条文补录101.lean#L109) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L138) · [第 17 条 · 期限余量](数值规则.lean#L77) · [第 18 条 · 列举情形之一](条文补录301.lean#L222) · [19](衢州市历史文化街区保护条例.lean#L65) · [第 20 条 · 义务](行为规范001.lean#L142) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 22 条 · 普遍禁止](条文补录701.lean#L53) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 24 条 · 日数余量](条文补录001.lean#L191) · [第 25 条 · 分项义务](条文补录301.lean#L243) · [第 26 条 · 规划方案核对](条文补录1401.lean#L65) · [第 27 条 · 条件义务](条文补录401.lean#L223) · [第 28 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 29 条 · 会同办理](条文补录1201.lean#L65) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L131) · [31](衢州市历史文化街区保护条例.lean#L11) · [32](衢州市历史文化街区保护条例.lean#L34) · [第 33 条 · 办理程度核对](条文补录2501.lean#L78) · [第 34 条 · 义务](行为规范001.lean#L146) · [第 35 条 · 组织职责核对](条文补录2801.lean#L91) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 38 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 39 条 · 主体许可行为](条文补录901.lean#L38) · [第 40 条 · 责任转致核对](条文补录3301.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L209) · [第 42 条 · 罚款区间](条文补录001.lean#L222) · [第 43 条 · 罚款区间](条文补录001.lean#L235) · [第 44 条 · 何时开始施行](条文补录001.lean#L248) |
| [衢州市围棋发展振兴条例](原文/衢州市围棋发展振兴条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 分项义务](条文补录301.lean#L277) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 层级履行核对](条文补录4701.lean#L73) · [第 10 条 · 普遍禁止](条文补录701.lean#L66) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 鼓励事项](条文补录1501.lean#L68) · [第 13 条 · 义务](行为规范001.lean#L153) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 明示途径核对](条文补录2701.lean#L64) · [第 16 条 · 并列义务](条文补录401.lean#L236) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 会同办理](条文补录1201.lean#L78) · [第 19 条 · 办理程度核对](条文补录2501.lean#L91) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 23 条 · 并列三项任务](条文补录1101.lean#L65) · [第 24 条 · 义务](行为规范001.lean#L157) · [第 25 条 · 支持事项](条文补录1501.lean#L96) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 29 条 · 会同办理](条文补录1201.lean#L91) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 32 条 · 并列五项任务](条文补录1101.lean#L78) · [第 33 条 · 鼓励事项](条文补录1501.lean#L110) · [第 34 条 · 鼓励事项](条文补录1501.lean#L124) · [第 35 条 · 鼓励事项](条文补录1501.lean#L138) · [第 36 条 · 鼓励事项](条文补录1501.lean#L152) · [第 37 条 · 并列两项任务](条文补录1101.lean#L91) · [38](衢州市围棋发展振兴条例.lean#L11) · [第 39 条 · 支持事项](条文补录1501.lean#L166) · [40](衢州市围棋发展振兴条例.lean#L27) · [第 41 条 · 责任转致核对](条文补录3301.lean#L68) · [第 42 条 · 罚款区间](条文补录001.lean#L261) · [第 43 条 · 责令事项核对](条文补录2601.lean#L12) · [第 44 条 · 罚款区间](数值规则.lean#L91) · [第 45 条 · 何时开始施行](条文补录001.lean#L274) |
| [衢州市国际花园城市促进条例](原文/衢州市国际花园城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 4 条 · 报告报送要求](条文补录2401.lean#L50) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 6 条 · 加强工作](条文补录1701.lean#L77) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [8](衢州市国际花园城市促进条例.lean#L11) · [第 9 条 · 并列三项任务](条文补录1101.lean#L104) · [第 10 条 · 条件义务](条文补录401.lean#L249) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 开展活动](条文补录1701.lean#L90) · [第 15 条 · 主体许可行为](条文补录901.lean#L51) · [第 16 条 · 义务](行为规范001.lean#L164) · [第 17 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [18](衢州市国际花园城市促进条例.lean#L26) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 20 条 · 条件义务](条文补录401.lean#L262) · [第 21 条 · 并列四项任务](条文补录1101.lean#L117) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 24 条 · 并列两项任务](条文补录1101.lean#L130) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 并列三项任务](条文补录1101.lean#L143) · [第 27 条 · 并列两项任务](条文补录1101.lean#L156) · [第 28 条 · 鼓励事项](条文补录1501.lean#L180) · [第 29 条 · 层级履行核对](条文补录4701.lean#L103) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 32 条 · 义务](行为规范001.lean#L168) · [第 33 条 · 鼓励事项](条文补录1501.lean#L194) · [第 34 条 · 主体许可行为](条文补录901.lean#L64) · [第 35 条 · 并列四项任务](条文补录1101.lean#L169) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 37 条 · 并列行为核对](条文补录2301.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L172) · [第 39 条 · 义务](行为规范001.lean#L176) · [第 40 条 · 义务](行为规范001.lean#L180) · [第 41 条 · 并列义务](条文补录401.lean#L275) · [第 42 条 · 并列三项任务](条文补录1101.lean#L182) · [第 43 条 · 普遍禁止](条文补录701.lean#L79) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 46 条 · 层级履行核对](条文补录4701.lean#L118) · [第 47 条 · 层级履行核对](条文补录4701.lean#L133) · [第 48 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 49 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 50 条 · 法律法规转致](条文补录1001.lean#L39) · [第 51 条 · 罚款区间](数值规则.lean#L104) · [第 52 条 · 罚款区间](条文补录001.lean#L287) · [第 53 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 54 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 55 条 · 何时开始施行](条文补录001.lean#L300) |
| [衢州市城乡网格化服务管理条例](原文/衢州市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L297) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 分项义务](条文补录301.lean#L315) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L80) · [9](衢州市城乡网格化服务管理条例.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 16 条 · 周期办理](条文补录1201.lean#L104) · [17](衢州市城乡网格化服务管理条例.lean#L36) · [第 18 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 义务](行为规范001.lean#L187) · [第 22 条 · 义务](行为规范001.lean#L191) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 25 条 · 任一情形](条文补录001.lean#L313) · [第 26 条 · 何时开始施行](条文补录14201.lean#L73) |
| [衢州市城市市容和环境卫生管理条例](原文/衢州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 鼓励事项](条文补录1501.lean#L222) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 罚款区间](条文补录001.lean#L329) · [第 8 条 · 罚款区间](条文补录001.lean#L344) · [第 9 条 · 罚款区间](条文补录001.lean#L358) · [第 10 条 · 罚款区间](条文补录001.lean#L373) · [第 11 条 · 罚款区间](条文补录001.lean#L388) · [第 12 条 · 罚款区间](条文补录001.lean#L403) · [第 13 条 · 罚款区间](条文补录001.lean#L417) · [第 14 条 · 罚款区间](条文补录001.lean#L432) · [第 15 条 · 罚款区间](条文补录001.lean#L446) · [16](衢州市城市市容和环境卫生管理条例.lean#L11) · [第 17 条 · 罚款区间](条文补录001.lean#L462) · [第 18 条 · 罚款区间](条文补录001.lean#L478) · [第 19 条 · 罚款区间](条文补录001.lean#L496) · [第 20 条 · 罚款区间](数值规则.lean#L117) · [第 21 条 · 禁止行为](条文补录001.lean#L510) · [第 22 条 · 层级履行核对](条文补录4701.lean#L148) · [第 23 条 · 义务](行为规范001.lean#L198) · [第 24 条 · 罚款区间](条文补录001.lean#L527) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 26 条 · 罚款上限](条文补录101.lean#L122) · [27](衢州市城市市容和环境卫生管理条例.lean#L31) · [第 28 条 · 罚款区间](条文补录001.lean#L544) · [第 29 条 · 罚款区间](条文补录001.lean#L564) · [第 30 条 · 罚款区间](条文补录001.lean#L580) · [第 31 条 · 罚款区间](条文补录001.lean#L595) · [第 32 条 · 责任转致核对](条文补录3301.lean#L82) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 34 条 · 何时开始施行](条文补录14201.lean#L87) |
| [衢州市城市绿化条例](原文/衢州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 鼓励事项](条文补录1501.lean#L236) · [5](衢州市城市绿化条例.lean#L11) · [第 6 条 · 分句条件义务](条文补录601.lean#L157) · [第 7 条 · 标准规范核对](条文补录1401.lean#L78) · [第 8 条 · 条件义务](条文补录401.lean#L288) · [第 9 条 · 阶段义务](条文补录501.lean#L93) · [第 10 条 · 规定要求核对](条文补录1401.lean#L91) · [第 11 条 · 条件义务](条文补录401.lean#L301) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 13 条 · 罚款区间](数值规则.lean#L131) · [14](衢州市城市绿化条例.lean#L34) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 16 条 · 列举情形之一](条文补录301.lean#L353) · [第 17 条 · 义务](行为规范001.lean#L205) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 19 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 20 条 · 何时开始施行](条文补录001.lean#L611) |
| [衢州市居家养老服务条例](原文/衢州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L378) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 8 条 · 清单义务适用](条文补录2001.lean#L27) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L131) · [13](衢州市居家养老服务条例.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L250) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L196) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 18 条 · 阶段义务](条文补录501.lean#L119) · [第 19 条 · 主体许可行为](条文补录901.lean#L77) · [第 20 条 · 数量下限](条文补录101.lean#L134) · [第 21 条 · 并列义务](条文补录401.lean#L314) · [第 22 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 23 条 · 条件义务](条文补录401.lean#L327) · [第 24 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [26](衢州市居家养老服务条例.lean#L74) · [第 27 条 · 义务](行为规范001.lean#L212) · [28](衢州市居家养老服务条例.lean#L37) · [第 29 条 · 义务](行为规范001.lean#L216) · [第 30 条 · 条件义务](条文补录401.lean#L340) · [第 31 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 32 条 · 鼓励事项](条文补录1501.lean#L264) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 34 条 · 层级履行核对](条文补录4701.lean#L163) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 36 条 · 义务](行为规范001.lean#L220) · [第 37 条 · 义务](行为规范001.lean#L224) · [第 38 条 · 义务](行为规范001.lean#L228) · [第 39 条 · 会同办理](条文补录1201.lean#L130) · [第 40 条 · 责任转致核对](条文补录3301.lean#L110) · [第 41 条 · 罚款区间](条文补录001.lean#L624) · [第 42 条 · 罚款区间](数值规则.lean#L155) · [第 43 条 · 罚款区间](条文补录001.lean#L637) · [第 44 条 · 倍数罚款](条文补录101.lean#L152) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 46 条 · 何时开始施行](条文补录14201.lean#L101) |
| [衢州市工业固体废物管理若干规定](原文/衢州市工业固体废物管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [4](衢州市工业固体废物管理若干规定.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 层级履行核对](条文补录4701.lean#L178) · [第 8 条 · 鼓励事项](条文补录1501.lean#L278) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L235) · [第 11 条 · 罚款区间](数值规则.lean#L168) · [12](衢州市工业固体废物管理若干规定.lean#L27) · [第 13 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 14 条 · 罚款区间](条文补录001.lean#L650) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 16 条 · 责任转致核对](条文补录3301.lean#L124) · [第 17 条 · 何时开始施行](条文补录14201.lean#L115) |
| [衢州市市区电动自行车管理规定](原文/衢州市市区电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 5 条 · 分项义务](条文补录301.lean#L395) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 7 条 · 义务](行为规范001.lean#L242) · [第 8 条 · 阶段义务](条文补录501.lean#L132) · [第 9 条 · 义务](行为规范001.lean#L246) · [第 10 条 · 明示途径核对](条文补录2701.lean#L77) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 12 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 13 条 · 期限余量](数值规则.lean#L182) · [第 14 条 · 分句条件义务](条文补录601.lean#L209) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 16 条 · 分句条件义务](条文补录601.lean#L222) · [17](衢州市市区电动自行车管理规定.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L353) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 年满周岁](条文补录101.lean#L166) · [第 21 条 · 分项义务](条文补录301.lean#L417) · [第 22 条 · 义务](行为规范001.lean#L250) · [第 23 条 · 鼓励事项](条文补录1501.lean#L292) · [第 24 条 · 禁止行为](条文补录001.lean#L665) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [27](衢州市市区电动自行车管理规定.lean#L54) · [28](衢州市市区电动自行车管理规定.lean#L27) · [第 29 条 · 任一情形](条文补录001.lean#L684) · [第 30 条 · 任一情形](条文补录001.lean#L700) · [第 31 条 · 罚款区间](条文补录001.lean#L716) · [第 32 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 33 条 · 条件许可行为](条文补录901.lean#L90) · [第 34 条 · 责任转致核对](条文补录3301.lean#L138) · [第 35 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 36 条 · 何时开始施行](条文补录14201.lean#L129) |
| [衢州市文明行为促进条例](原文/衢州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L442) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [第 6 条 · 办理程度核对](条文补录2501.lean#L117) · [第 7 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L257) · [第 9 条 · 分项义务](条文补录301.lean#L458) · [第 10 条 · 分项义务](条文补录301.lean#L484) · [第 11 条 · 分项义务](条文补录301.lean#L506) · [第 12 条 · 分项义务](条文补录301.lean#L528) · [第 13 条 · 分项义务](条文补录301.lean#L547) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 15 条 · 规定要求核对](条文补录1401.lean#L104) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 17 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [18](衢州市文明行为促进条例.lean#L11) · [第 19 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 23 条 · 鼓励事项](条文补录1501.lean#L306) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 26 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 27 条 · 加强工作](条文补录1701.lean#L116) · [第 28 条 · 义务](行为规范001.lean#L261) · [第 29 条 · 并列三项任务](条文补录1101.lean#L195) · [第 30 条 · 推进职责核对](条文补录2801.lean#L117) · [第 31 条 · 明示途径核对](条文补录2701.lean#L90) · [第 32 条 · 义务](行为规范001.lean#L265) · [33](衢州市文明行为促进条例.lean#L28) · [第 34 条 · 分句条件义务](条文补录601.lean#L235) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 37 条 · 法律法规转致](条文补录1001.lean#L52) · [第 38 条 · 责令事项核对](条文补录2601.lean#L26) · [第 39 条 · 罚款区间](条文补录001.lean#L729) · [第 40 条 · 同一地方版本的明示违项条件](条文补录29101.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L742) · [第 42 条 · 罚款区间](数值规则.lean#L198) · [第 43 条 · 罚款区间](条文补录001.lean#L756) · [第 44 条 · 罚款区间](条文补录001.lean#L769) · [第 45 条 · 罚款区间](条文补录001.lean#L783) · [第 46 条 · 罚款区间](条文补录001.lean#L796) · [第 47 条 · 罚款区间](条文补录001.lean#L809) · [第 48 条 · 制定编制主体](条文补录2201.lean#L51) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 50 条 · 何时开始施行](条文补录14201.lean#L143) |
| [衢州市残疾人社会服务条例](原文/衢州市残疾人社会服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L566) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [4](衢州市残疾人社会服务条例.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L272) · [第 7 条 · 分句条件义务](条文补录601.lean#L248) · [第 8 条 · 支持事项](条文补录1501.lean#L320) · [第 9 条 · 周期办理](条文补录1201.lean#L143) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 周期办理](条文补录1201.lean#L156) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 13 条 · 会同办理](条文补录1201.lean#L169) · [第 14 条 · 鼓励事项](条文补录1501.lean#L334) · [第 15 条 · 会同办理](条文补录1201.lean#L182) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [18](衢州市残疾人社会服务条例.lean#L35) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 23 条 · 会同办理](条文补录1201.lean#L195) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 26 条 · 明示途径核对](条文补录2701.lean#L103) · [第 27 条 · 义务](行为规范001.lean#L276) · [第 28 条 · 罚款区间](数值规则.lean#L211) · [第 29 条 · 何时开始施行](条文补录001.lean#L822) |
| [衢州市海绵城市建设管理条例](原文/衢州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L583) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 7 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 8 条 · 阶段义务](条文补录501.lean#L145) · [第 9 条 · 义务](行为规范001.lean#L283) · [第 10 条 · 义务](行为规范001.lean#L287) · [第 11 条 · 分项义务](条文补录301.lean#L601) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [14](衢州市海绵城市建设管理条例.lean#L11) · [15](衢州市海绵城市建设管理条例.lean#L35) · [第 16 条 · 分句条件义务](条文补录601.lean#L287) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 18 条 · 义务](行为规范001.lean#L291) · [第 19 条 · 阶段义务](条文补录501.lean#L158) · [第 20 条 · 条件义务](条文补录401.lean#L379) · [第 21 条 · 阶段禁止](条文补录501.lean#L171) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L97) · [第 24 条 · 并列两项任务](条文补录1101.lean#L221) · [第 25 条 · 会同办理](条文补录1201.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L295) · [第 27 条 · 并列两项任务](条文补录1101.lean#L234) · [第 28 条 · 义务](行为规范001.lean#L299) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 31 条 · 完整前件与指定办理分支](条文补录13201.lean#L79) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录001.lean#L835) |
| [衢州市烟花爆竹经营燃放管理规定](原文/衢州市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 职责分工事项](条文补录801.lean#L191) · [4](衢州市烟花爆竹经营燃放管理规定.lean#L11) · [5](衢州市烟花爆竹经营燃放管理规定.lean#L60) · [第 6 条 · 普遍禁止](条文补录701.lean#L170) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 8 条 · 义务](行为规范001.lean#L306) · [第 9 条 · 义务](行为规范001.lean#L310) · [10](衢州市烟花爆竹经营燃放管理规定.lean#L93) · [第 11 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [12](衢州市烟花爆竹经营燃放管理规定.lean#L33) · [第 13 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 14 条 · 责任转致核对](条文补录3301.lean#L152) · [第 15 条 · 罚款区间](条文补录001.lean#L848) · [第 16 条 · 罚款区间](条文补录001.lean#L861) · [第 17 条 · 罚款区间](数值规则.lean#L224) · [第 18 条 · 罚款区间](条文补录001.lean#L876) · [第 19 条 · 罚款区间](条文补录001.lean#L889) · [第 20 条 · 罚款区间](条文补录001.lean#L902) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [23](衢州市烟花爆竹经营燃放管理规定.lean#L109) · [第 24 条 · 何时开始施行](条文补录14401.lean#L14) |
| [衢州市物业管理条例](原文/衢州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 8 条 · 义务](行为规范001.lean#L317) · [第 9 条 · 并列原则核对](条文补录1401.lean#L130) · [第 10 条 · 日数余量](条文补录001.lean#L916) · [第 11 条 · 日数余量](条文补录001.lean#L932) · [第 12 条 · 公示公开要求](条文补录2401.lean#L63) · [第 13 条 · 分句条件义务](条文补录601.lean#L326) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [第 15 条 · 公示公开要求](条文补录2401.lean#L76) · [第 16 条 · 期限余量](数值规则.lean#L237) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L621) · [第 19 条 · 禁止行为](条文补录001.lean#L953) · [第 20 条 · 日数余量](条文补录001.lean#L975) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [第 22 条 · 可选办理方式](条文补录3101.lean#L82) · [第 23 条 · 数量上限](条文补录101.lean#L177) · [第 24 条 · 条件义务](条文补录401.lean#L418) · [第 25 条 · 义务](行为规范001.lean#L321) · [第 26 条 · 阶段禁止](条文补录501.lean#L184) · [第 27 条 · 公示公开要求](条文补录2401.lean#L89) · [第 28 条 · 义务](行为规范001.lean#L325) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L27) · [30](衢州市物业管理条例.lean#L11) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 32 条 · 条件义务](条文补录401.lean#L431) · [第 33 条 · 会同办理](条文补录1201.lean#L221) · [第 34 条 · 日数余量](条文补录001.lean#L991) · [35](衢州市物业管理条例.lean#L45) · [第 36 条 · 义务](行为规范001.lean#L329) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 38 条 · 条件义务](条文补录401.lean#L444) · [第 39 条 · 决定审批主体](条文补录2201.lean#L64) · [第 40 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 41 条 · 条件许可行为](条文补录901.lean#L103) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 43 条 · 业主参与及过半同意](条文补录201.lean#L29) · [第 44 条 · 条件禁止](条文补录401.lean#L457) · [第 45 条 · 主体许可行为](条文补录901.lean#L116) · [第 46 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 47 条 · 分句条件义务](条文补录601.lean#L352) · [第 48 条 · 分项禁止](条文补录301.lean#L647) · [第 49 条 · 及时办理](条文补录1201.lean#L234) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 51 条 · 分句条件义务](条文补录601.lean#L365) · [第 52 条 · 责任转致核对](条文补录3301.lean#L166) · [第 53 条 · 罚款区间](条文补录001.lean#L1004) · [第 54 条 · 罚款区间](条文补录001.lean#L1017) · [第 55 条 · 罚款区间](条文补录001.lean#L1030) · [第 56 条 · 罚款区间](条文补录001.lean#L1045) · [第 57 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 58 条 · 义务](行为规范001.lean#L333) · [第 59 条 · 何时开始施行](条文补录14201.lean#L160) |
| [衢州市电梯安全条例](原文/衢州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 义务](行为规范001.lean#L340) · [第 6 条 · 义务](行为规范001.lean#L344) · [第 7 条 · 鼓励事项](条文补录1501.lean#L348) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 9 条 · 规定要求核对](条文补录1401.lean#L143) · [第 10 条 · 罚款区间](条文补录001.lean#L1058) · [第 11 条 · 数量下限](条文补录101.lean#L194) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 13 条 · 分句条件义务](条文补录601.lean#L378) · [第 14 条 · 列举情形之一](条文补录301.lean#L680) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 16 条 · 日数余量](条文补录001.lean#L1076) · [第 17 条 · 条件义务](条文补录401.lean#L470) · [第 18 条 · 分项禁止](条文补录301.lean#L699) · [19](衢州市电梯安全条例.lean#L11) · [第 20 条 · 日数余量](条文补录001.lean#L1103) · [第 21 条 · 列举情形之一](条文补录301.lean#L725) · [第 22 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 23 条 · 条件义务](条文补录401.lean#L483) · [第 24 条 · 并列三项任务](条文补录1101.lean#L247) · [第 25 条 · 责任转致核对](条文补录3301.lean#L180) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 27 条 · 何时开始施行](条文补录14201.lean#L174) |
| [衢州市矛盾纠纷预防和多元化解条例](原文/衢州市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L747) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 6 条 · 义务](行为规范001.lean#L351) · [第 7 条 · 并列三项任务](条文补录1101.lean#L260) · [第 8 条 · 加强工作](条文补录1701.lean#L155) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [11](衢州市矛盾纠纷预防和多元化解条例.lean#L11) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 14 条 · 义务](行为规范001.lean#L355) · [第 15 条 · 义务](行为规范001.lean#L359) · [第 16 条 · 条件义务](条文补录401.lean#L496) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [21](衢州市矛盾纠纷预防和多元化解条例.lean#L26) · [第 22 条 · 支持职责核对](条文补录2801.lean#L130) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 24 条 · 主体许可行为](条文补录901.lean#L129) · [第 25 条 · 分句条件义务](条文补录601.lean#L391) · [第 26 条 · 分句条件义务](条文补录601.lean#L404) · [第 27 条 · 分句条件义务](条文补录601.lean#L417) · [第 28 条 · 及时办理](条文补录1201.lean#L247) · [第 29 条 · 期限余量](数值规则.lean#L253) · [第 30 条 · 及时办理](条文补录1201.lean#L260) · [第 31 条 · 义务](行为规范001.lean#L363) · [第 32 条 · 并列两项任务](条文补录1101.lean#L273) · [第 33 条 · 义务](行为规范001.lean#L367) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 35 条 · 义务](行为规范001.lean#L371) · [第 36 条 · 任一情形](条文补录001.lean#L1116) · [第 37 条 · 责任转致核对](条文补录3301.lean#L194) · [第 38 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 39 条 · 何时开始施行](条文补录001.lean#L1133) |
| [衢州市碳账户建设和应用条例](原文/衢州市碳账户建设和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L764) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 标准规范核对](条文补录1401.lean#L156) · [第 7 条 · 规定要求核对](条文补录1401.lean#L169) · [第 8 条 · 并列四项任务](条文补录1101.lean#L286) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L378) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L116) · [14](衢州市碳账户建设和应用条例.lean#L11) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 16 条 · 选项和义务分句分别核对](条文补录10301.lean#L28) · [第 17 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L382) · [第 19 条 · 并列三项任务](条文补录1101.lean#L299) · [第 20 条 · 义务](行为规范001.lean#L386) · [第 21 条 · 义务](行为规范001.lean#L390) · [22](衢州市碳账户建设和应用条例.lean#L30) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 24 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 25 条 · 并列行为核对](条文补录2301.lean#L40) · [第 26 条 · 支持事项](条文补录1501.lean#L362) · [第 27 条 · 选项和义务分句分别核对](条文补录10301.lean#L44) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 29 条 · 义务](行为规范001.lean#L394) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 32 条 · 并列两项任务](条文补录1101.lean#L312) · [第 33 条 · 责任转致核对](条文补录3301.lean#L208) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 35 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L1146) · [第 37 条 · 罚款区间](条文补录001.lean#L1159) · [38](施行日期.lean#L1) |
| [衢州市科创平台高质量发展条例](原文/衢州市科创平台高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L781) · [第 3 条 · 统筹推进职责核对](条文补录2801.lean#L143) · [第 4 条 · 办理依据核对](条文补录3801.lean#L96) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 6 条 · 层级履行核对](条文补录4701.lean#L193) · [第 7 条 · 义务](行为规范001.lean#L401) · [第 8 条 · 义务](行为规范001.lean#L405) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L38) · [10](衢州市科创平台高质量发展条例.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 义务](行为规范001.lean#L409) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 16 条 · 支持事项](条文补录1501.lean#L376) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 18 条 · 数量下限](条文补录101.lean#L206) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 20 条 · 比例下限](条文补录101.lean#L218) · [第 21 条 · 条件许可行为](条文补录901.lean#L142) · [第 22 条 · 并列三项任务](条文补录1101.lean#L325) · [第 23 条 · 会同办理](条文补录1201.lean#L286) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 25 条 · 职责分工事项](条文补录801.lean#L236) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 27 条 · 推动职责核对](条文补录2801.lean#L156) · [第 28 条 · 鼓励事项](条文补录1501.lean#L390) · [第 29 条 · 条件义务](条文补录401.lean#L509) · [第 30 条 · 职责分工事项](条文补录801.lean#L251) · [第 31 条 · 义务](行为规范001.lean#L413) · [第 32 条 · 会同办理](条文补录1201.lean#L299) · [第 33 条 · 义务](行为规范001.lean#L417) · [第 34 条 · 层级履行核对](条文补录4701.lean#L208) · [35](衢州市科创平台高质量发展条例.lean#L30) · [第 36 条 · 何时开始施行](条文补录001.lean#L1172) |
| [衢州市职业教育校企合作促进条例](原文/衢州市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L798) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 分项义务](条文补录301.lean#L815) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L424) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 9 条 · 主体许可行为](条文补录901.lean#L155) · [第 10 条 · 义务](行为规范001.lean#L428) · [第 11 条 · 义务](行为规范001.lean#L432) · [第 12 条 · 义务](行为规范001.lean#L436) · [第 13 条 · 并列义务](条文补录401.lean#L522) · [第 14 条 · 义务](行为规范001.lean#L440) · [第 15 条 · 制定文件](条文补录1601.lean#L142) · [第 16 条 · 并列两项任务](条文补录1101.lean#L338) · [第 17 条 · 条件许可行为](条文补录901.lean#L168) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L391) · [19](衢州市职业教育校企合作促进条例.lean#L11) · [20](衢州市职业教育校企合作促进条例.lean#L44) · [第 21 条 · 责任转致核对](条文补录3301.lean#L222) · [第 22 条 · 何时开始施行](条文补录001.lean#L1185) |
| [衢州市餐厨垃圾管理条例](原文/衢州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [2](衢州市餐厨垃圾管理条例.lean#L11) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 义务](行为规范001.lean#L447) · [第 7 条 · 义务](行为规范001.lean#L451) · [第 8 条 · 义务](行为规范001.lean#L455) · [第 9 条 · 义务](行为规范001.lean#L459) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 11 条 · 罚款区间](条文补录001.lean#L1198) · [第 12 条 · 提前量](条文补录101.lean#L235) · [第 13 条 · 罚款区间](条文补录001.lean#L1212) · [第 14 条 · 罚款区间](条文补录001.lean#L1231) · [第 15 条 · 罚款区间](条文补录001.lean#L1254) · [第 16 条 · 罚款区间](条文补录001.lean#L1275) · [第 17 条 · 罚款区间](条文补录001.lean#L1294) · [第 18 条 · 罚款区间](数值规则.lean#L267) · [第 19 条 · 责任转致核对](条文补录3301.lean#L236) · [第 20 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 21 条 · 何时开始施行](条文补录14201.lean#L188) |
