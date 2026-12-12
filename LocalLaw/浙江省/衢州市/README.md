# 衢州市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **27 件**。其中 27 件合计 **970 条**，0 件条数待核。已开始 27 件，含 708 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [衢州市碳账户建设和应用条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f)

索引公布日 2025-12-31。

> 第三十八条　本条例自2026年5月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [衢州市人大代表联络站工作条例](原文/衢州市人大代表联络站工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 8 条 · 制定编制主体](条文补录2201.lean#L12) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L13) · [11](衢州市人大代表联络站工作条例.lean#L11) · [12](衢州市人大代表联络站工作条例.lean#L36) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 公示公开要求](条文补录2401.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 周期办理](条文补录1201.lean#L26) · [第 20 条 · 并列行动分别核对](条文补录6001.lean#L10) · [21](衢州市人大代表联络站工作条例.lean#L63) · [第 22 条 · 逐年办理](条文补录1201.lean#L39) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L12) |
| [衢州市优化涉企服务若干规定](原文/衢州市优化涉企服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e) | 35 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [11](衢州市优化涉企服务若干规定.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 17 条 · 支持职责核对](条文补录2801.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L28) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L32) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 23 条 · 数量上限](条文补录101.lean#L13) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L25) · [25](衢州市优化涉企服务若干规定.lean#L27) · [第 26 条 · 明示途径核对](条文补录2701.lean#L25) · [第 27 条 · 义务与禁止](条文补录601.lean#L27) · [第 28 条 · 义务](行为规范001.lean#L36) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 分句条件义务](条文补录601.lean#L40) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 35 条 · 施行日](条文补录001.lean#L14) |
| [衢州市信安湖保护条例](原文/衢州市信安湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da) | 29 | [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 分项义务](条文补录301.lean#L32) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L43) · [第 9 条 · 分句条件义务](条文补录601.lean#L53) · [第 10 条 · 分项义务](条文补录301.lean#L55) · [第 12 条 · 周期办理](条文补录1201.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [14](衢州市信安湖保护条例.lean#L11) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 义务](行为规范001.lean#L47) · [第 17 条 · 并列两项任务](条文补录1101.lean#L13) · [第 19 条 · 并列义务](条文补录401.lean#L41) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L13) · [21](衢州市信安湖保护条例.lean#L29) · [第 22 条 · 禁止行为](条文补录001.lean#L27) · [第 24 条 · 规定要求核对](条文补录1401.lean#L26) · [第 25 条 · 责任转致核对](条文补录3301.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L43) |
| [衢州市养犬管理条例](原文/衢州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b) | 32 | [第 7 条 · 分句条件义务](条文补录601.lean#L66) · [第 8 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [10](衢州市养犬管理条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 分项义务](条文补录301.lean#L77) · [第 14 条 · 分项义务](条文补录301.lean#L98) · [第 15 条 · 期限余量](数值规则.lean#L24) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 规定要求核对](条文补录1401.lean#L39) · [第 19 条 · 分项义务](条文补录301.lean#L120) · [第 21 条 · 分项义务](条文补录301.lean#L142) · [第 22 条 · 全部条件](条文补录001.lean#L56) · [第 23 条 · 分项义务](条文补录301.lean#L163) · [第 24 条 · 条件义务](条文补录401.lean#L67) · [25](衢州市养犬管理条例.lean#L42) · [第 26 条 · 分句条件义务](条文补录601.lean#L79) · [第 27 条 · 办理程度核对](条文补录2501.lean#L26) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [第 29 条 · 责任转致核对](条文补录3301.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L73) · [第 31 条 · 罚款区间](条文补录001.lean#L96) · [第 32 条 · 施行日](条文补录001.lean#L114) |
| [衢州市农村住房建设管理条例](原文/衢州市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed) | 44 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L61) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L64) · [8](衢州市农村住房建设管理条例.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L127) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 任一情形](条文补录001.lean#L143) · [20](衢州市农村住房建设管理条例.lean#L38) · [第 21 条 · 数量下限](条文补录101.lean#L25) · [第 22 条 · 条件义务](条文补录401.lean#L93) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L69) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 33 条 · 工作日数余量](条文补录001.lean#L162) · [第 37 条 · 义务](行为规范001.lean#L73) · [第 38 条 · 协助职责核对](条文补录2801.lean#L39) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 41 条 · 责任转致核对](条文补录3301.lean#L40) |
| [衢州市制定地方性法规条例](原文/衢州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009) | 58 | [第 5 条 · 义务](行为规范001.lean#L80) · [第 6 条 · 条件义务](条文补录401.lean#L106) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L65) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 21 条 · 过半数](条文补录101.lean#L39) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [28](衢州市制定地方性法规条例.lean#L11) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [30](衢州市制定地方性法规条例.lean#L27) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 派员职责核对](条文补录2801.lean#L78) · [第 33 条 · 分句条件义务](条文补录601.lean#L105) · [第 34 条 · 数量下限](条文补录101.lean#L52) · [第 35 条 · 报告报送要求](条文补录2401.lean#L24) · [第 37 条 · 条件义务](条文补录401.lean#L158) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 过半数](条文补录101.lean#L65) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 可选办理方式](条文补录3101.lean#L68) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 阶段义务](条文补录501.lean#L54) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 48 条 · 期限余量](数值规则.lean#L51) · [第 49 条 · 清单义务适用](条文补录2001.lean#L13) · [第 51 条 · 条件义务](条文补录401.lean#L171) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 55 条 · 义务](行为规范001.lean#L84) · [第 57 条 · 过半数](条文补录101.lean#L80) |
| [衢州市南孔文化传承发展条例](原文/衢州市南孔文化传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67) | 45 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 5 条 · 层级履行核对](条文补录4701.lean#L43) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 登记备案要求](条文补录2401.lean#L37) · [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 数量下限](条文补录101.lean#L97) · [14](衢州市南孔文化传承发展条例.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L95) · [20](衢州市南孔文化传承发展条例.lean#L30) · [第 21 条 · 义务](行为规范001.lean#L99) · [第 22 条 · 分句条件义务](条文补录601.lean#L118) · [第 23 条 · 义务](行为规范001.lean#L103) · [第 24 条 · 义务](行为规范001.lean#L107) · [第 26 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L111) · [第 28 条 · 办理程度核对](条文补录2501.lean#L65) · [第 29 条 · 加强工作](条文补录1701.lean#L51) · [第 30 条 · 义务](行为规范001.lean#L115) · [第 31 条 · 义务](行为规范001.lean#L119) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 34 条 · 义务](行为规范001.lean#L123) · [第 35 条 · 并列五项任务](条文补录1101.lean#L26) · [第 36 条 · 并列五项任务](条文补录1101.lean#L39) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 40 条 · 义务](行为规范001.lean#L127) · [第 41 条 · 法律法规转致](条文补录1001.lean#L26) · [第 42 条 · 罚款区间](数值规则.lean#L64) · [第 45 条 · 施行日](条文补录001.lean#L178) |
| [衢州市历史文化街区保护条例](原文/衢州市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L181) · [第 3 条 · 条件义务](条文补录401.lean#L197) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 决定审批主体](条文补录2201.lean#L25) · [第 12 条 · 分项义务](条文补录301.lean#L199) · [第 13 条 · 并列义务](条文补录401.lean#L210) · [第 14 条 · 数量下限](条文补录101.lean#L109) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L138) · [第 17 条 · 期限余量](数值规则.lean#L77) · [第 18 条 · 列举情形之一](条文补录301.lean#L222) · [第 20 条 · 义务](行为规范001.lean#L142) · [第 22 条 · 普遍禁止](条文补录701.lean#L53) · [第 24 条 · 日数余量](条文补录001.lean#L191) · [第 25 条 · 分项义务](条文补录301.lean#L243) · [第 26 条 · 规划方案核对](条文补录1401.lean#L65) · [第 27 条 · 条件义务](条文补录401.lean#L223) · [第 28 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 29 条 · 会同办理](条文补录1201.lean#L65) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L131) · [31](衢州市历史文化街区保护条例.lean#L11) · [32](衢州市历史文化街区保护条例.lean#L34) · [第 33 条 · 办理程度核对](条文补录2501.lean#L78) · [第 34 条 · 义务](行为规范001.lean#L146) · [第 35 条 · 组织职责核对](条文补录2801.lean#L91) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 39 条 · 主体许可行为](条文补录901.lean#L38) · [第 40 条 · 责任转致核对](条文补录3301.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L209) · [第 42 条 · 罚款区间](条文补录001.lean#L222) · [第 43 条 · 罚款区间](条文补录001.lean#L235) · [第 44 条 · 施行日](条文补录001.lean#L248) |
| [衢州市围棋发展振兴条例](原文/衢州市围棋发展振兴条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 4 条 · 分项义务](条文补录301.lean#L277) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 层级履行核对](条文补录4701.lean#L73) · [第 10 条 · 普遍禁止](条文补录701.lean#L66) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 鼓励事项](条文补录1501.lean#L68) · [第 13 条 · 义务](行为规范001.lean#L153) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 明示途径核对](条文补录2701.lean#L64) · [第 16 条 · 并列义务](条文补录401.lean#L236) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 会同办理](条文补录1201.lean#L78) · [第 19 条 · 办理程度核对](条文补录2501.lean#L91) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 并列三项任务](条文补录1101.lean#L65) · [第 24 条 · 义务](行为规范001.lean#L157) · [第 25 条 · 支持事项](条文补录1501.lean#L96) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 29 条 · 会同办理](条文补录1201.lean#L91) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 32 条 · 并列五项任务](条文补录1101.lean#L78) · [第 33 条 · 鼓励事项](条文补录1501.lean#L110) · [第 34 条 · 鼓励事项](条文补录1501.lean#L124) · [第 35 条 · 鼓励事项](条文补录1501.lean#L138) · [第 36 条 · 鼓励事项](条文补录1501.lean#L152) · [第 37 条 · 并列两项任务](条文补录1101.lean#L91) · [38](衢州市围棋发展振兴条例.lean#L11) · [第 39 条 · 支持事项](条文补录1501.lean#L166) · [40](衢州市围棋发展振兴条例.lean#L27) · [第 41 条 · 责任转致核对](条文补录3301.lean#L68) · [第 42 条 · 罚款区间](条文补录001.lean#L261) · [第 43 条 · 责令事项核对](条文补录2601.lean#L12) · [第 44 条 · 罚款区间](数值规则.lean#L91) · [第 45 条 · 施行日](条文补录001.lean#L274) |
| [衢州市国际花园城市促进条例](原文/衢州市国际花园城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b) | 55 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 报告报送要求](条文补录2401.lean#L50) · [第 6 条 · 加强工作](条文补录1701.lean#L77) · [8](衢州市国际花园城市促进条例.lean#L11) · [第 9 条 · 并列三项任务](条文补录1101.lean#L104) · [第 10 条 · 条件义务](条文补录401.lean#L249) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 开展活动](条文补录1701.lean#L90) · [第 15 条 · 主体许可行为](条文补录901.lean#L51) · [第 16 条 · 义务](行为规范001.lean#L164) · [18](衢州市国际花园城市促进条例.lean#L26) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 20 条 · 条件义务](条文补录401.lean#L262) · [第 21 条 · 并列四项任务](条文补录1101.lean#L117) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 并列两项任务](条文补录1101.lean#L130) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 并列三项任务](条文补录1101.lean#L143) · [第 27 条 · 并列两项任务](条文补录1101.lean#L156) · [第 28 条 · 鼓励事项](条文补录1501.lean#L180) · [第 29 条 · 层级履行核对](条文补录4701.lean#L103) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 32 条 · 义务](行为规范001.lean#L168) · [第 33 条 · 鼓励事项](条文补录1501.lean#L194) · [第 34 条 · 主体许可行为](条文补录901.lean#L64) · [第 35 条 · 并列四项任务](条文补录1101.lean#L169) · [第 37 条 · 并列行为核对](条文补录2301.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L172) · [第 39 条 · 义务](行为规范001.lean#L176) · [第 40 条 · 义务](行为规范001.lean#L180) · [第 41 条 · 并列义务](条文补录401.lean#L275) · [第 42 条 · 并列三项任务](条文补录1101.lean#L182) · [第 43 条 · 普遍禁止](条文补录701.lean#L79) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 46 条 · 层级履行核对](条文补录4701.lean#L118) · [第 47 条 · 层级履行核对](条文补录4701.lean#L133) · [第 50 条 · 法律法规转致](条文补录1001.lean#L39) · [第 51 条 · 罚款区间](数值规则.lean#L104) · [第 52 条 · 罚款区间](条文补录001.lean#L287) · [第 55 条 · 施行日](条文补录001.lean#L300) |
| [衢州市电梯安全条例](原文/衢州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5) | 27 | [第 3 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 义务](行为规范001.lean#L340) · [第 6 条 · 义务](行为规范001.lean#L344) · [第 7 条 · 鼓励事项](条文补录1501.lean#L348) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 9 条 · 规定要求核对](条文补录1401.lean#L143) · [第 10 条 · 罚款区间](条文补录001.lean#L1058) · [第 11 条 · 数量下限](条文补录101.lean#L194) · [第 13 条 · 分句条件义务](条文补录601.lean#L378) · [第 14 条 · 列举情形之一](条文补录301.lean#L680) · [第 16 条 · 日数余量](条文补录001.lean#L1076) · [第 17 条 · 条件义务](条文补录401.lean#L470) · [第 18 条 · 分项禁止](条文补录301.lean#L699) · [19](衢州市电梯安全条例.lean#L11) · [第 20 条 · 日数余量](条文补录001.lean#L1103) · [第 21 条 · 列举情形之一](条文补录301.lean#L725) · [第 23 条 · 条件义务](条文补录401.lean#L483) · [第 24 条 · 并列三项任务](条文补录1101.lean#L247) · [第 25 条 · 责任转致核对](条文补录3301.lean#L180) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L68) |
| [衢州市城乡网格化服务管理条例](原文/衢州市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L297) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 分项义务](条文补录301.lean#L315) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 16 条 · 周期办理](条文补录1201.lean#L104) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 义务](行为规范001.lean#L187) · [第 22 条 · 义务](行为规范001.lean#L191) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 25 条 · 任一情形](条文补录001.lean#L313) |
| [衢州市城市市容和环境卫生管理条例](原文/衢州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 鼓励事项](条文补录1501.lean#L222) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 罚款区间](条文补录001.lean#L329) · [第 8 条 · 罚款区间](条文补录001.lean#L344) · [第 9 条 · 罚款区间](条文补录001.lean#L358) · [第 10 条 · 罚款区间](条文补录001.lean#L373) · [第 11 条 · 罚款区间](条文补录001.lean#L388) · [第 12 条 · 罚款区间](条文补录001.lean#L403) · [第 13 条 · 罚款区间](条文补录001.lean#L417) · [第 14 条 · 罚款区间](条文补录001.lean#L432) · [第 15 条 · 罚款区间](条文补录001.lean#L446) · [第 17 条 · 罚款区间](条文补录001.lean#L462) · [第 18 条 · 罚款区间](条文补录001.lean#L478) · [第 19 条 · 罚款区间](条文补录001.lean#L496) · [第 20 条 · 罚款区间](数值规则.lean#L117) · [第 21 条 · 禁止行为](条文补录001.lean#L510) · [第 22 条 · 层级履行核对](条文补录4701.lean#L148) · [第 23 条 · 义务](行为规范001.lean#L198) · [第 24 条 · 罚款区间](条文补录001.lean#L527) · [第 26 条 · 罚款上限](条文补录101.lean#L122) · [第 28 条 · 罚款区间](条文补录001.lean#L544) · [第 29 条 · 罚款区间](条文补录001.lean#L564) · [第 30 条 · 罚款区间](条文补录001.lean#L580) · [第 31 条 · 罚款区间](条文补录001.lean#L595) · [第 32 条 · 责任转致核对](条文补录3301.lean#L82) |
| [衢州市城市绿化条例](原文/衢州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b) | 20 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 鼓励事项](条文补录1501.lean#L236) · [第 6 条 · 分句条件义务](条文补录601.lean#L157) · [第 7 条 · 标准规范核对](条文补录1401.lean#L78) · [第 8 条 · 条件义务](条文补录401.lean#L288) · [第 9 条 · 阶段义务](条文补录501.lean#L93) · [第 10 条 · 规定要求核对](条文补录1401.lean#L91) · [第 11 条 · 条件义务](条文补录401.lean#L301) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 13 条 · 罚款区间](数值规则.lean#L131) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 16 条 · 列举情形之一](条文补录301.lean#L353) · [第 17 条 · 义务](行为规范001.lean#L205) · [第 20 条 · 施行日](条文补录001.lean#L611) |
| [衢州市居家养老服务条例](原文/衢州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L378) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 清单义务适用](条文补录2001.lean#L27) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 14 条 · 鼓励事项](条文补录1501.lean#L250) · [第 16 条 · 分句条件义务](条文补录601.lean#L196) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 18 条 · 阶段义务](条文补录501.lean#L119) · [第 19 条 · 主体许可行为](条文补录901.lean#L77) · [第 20 条 · 数量下限](条文补录101.lean#L134) · [第 21 条 · 并列义务](条文补录401.lean#L314) · [第 23 条 · 条件义务](条文补录401.lean#L327) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 27 条 · 义务](行为规范001.lean#L212) · [第 29 条 · 义务](行为规范001.lean#L216) · [第 30 条 · 条件义务](条文补录401.lean#L340) · [第 32 条 · 鼓励事项](条文补录1501.lean#L264) · [第 34 条 · 层级履行核对](条文补录4701.lean#L163) · [第 36 条 · 义务](行为规范001.lean#L220) · [第 37 条 · 义务](行为规范001.lean#L224) · [第 38 条 · 义务](行为规范001.lean#L228) · [第 39 条 · 会同办理](条文补录1201.lean#L130) · [第 40 条 · 责任转致核对](条文补录3301.lean#L110) · [第 41 条 · 罚款区间](条文补录001.lean#L624) · [第 42 条 · 罚款区间](数值规则.lean#L155) · [第 43 条 · 罚款区间](条文补录001.lean#L637) · [第 44 条 · 倍数罚款](条文补录101.lean#L152) |
| [衢州市工业固体废物管理若干规定](原文/衢州市工业固体废物管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58) | 17 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 层级履行核对](条文补录4701.lean#L178) · [第 8 条 · 鼓励事项](条文补录1501.lean#L278) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L235) · [第 11 条 · 罚款区间](数值规则.lean#L168) · [第 13 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 14 条 · 罚款区间](条文补录001.lean#L650) · [第 16 条 · 责任转致核对](条文补录3301.lean#L124) |
| [衢州市市区电动自行车管理规定](原文/衢州市市区电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e) | 36 | [第 4 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 5 条 · 分项义务](条文补录301.lean#L395) · [第 7 条 · 义务](行为规范001.lean#L242) · [第 8 条 · 阶段义务](条文补录501.lean#L132) · [第 9 条 · 义务](行为规范001.lean#L246) · [第 10 条 · 明示途径核对](条文补录2701.lean#L77) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 13 条 · 期限余量](数值规则.lean#L182) · [第 14 条 · 分句条件义务](条文补录601.lean#L209) · [第 16 条 · 分句条件义务](条文补录601.lean#L222) · [第 18 条 · 条件义务](条文补录401.lean#L353) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 年满周岁](条文补录101.lean#L166) · [第 21 条 · 分项义务](条文补录301.lean#L417) · [第 22 条 · 义务](行为规范001.lean#L250) · [第 23 条 · 鼓励事项](条文补录1501.lean#L292) · [第 24 条 · 禁止行为](条文补录001.lean#L665) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 29 条 · 任一情形](条文补录001.lean#L684) · [第 30 条 · 任一情形](条文补录001.lean#L700) · [第 31 条 · 罚款区间](条文补录001.lean#L716) · [第 33 条 · 条件许可行为](条文补录901.lean#L90) · [第 34 条 · 责任转致核对](条文补录3301.lean#L138) |
| [衢州市文明行为促进条例](原文/衢州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L442) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [第 6 条 · 办理程度核对](条文补录2501.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L257) · [第 9 条 · 分项义务](条文补录301.lean#L458) · [第 10 条 · 分项义务](条文补录301.lean#L484) · [第 11 条 · 分项义务](条文补录301.lean#L506) · [第 12 条 · 分项义务](条文补录301.lean#L528) · [第 13 条 · 分项义务](条文补录301.lean#L547) · [第 15 条 · 规定要求核对](条文补录1401.lean#L104) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 23 条 · 鼓励事项](条文补录1501.lean#L306) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 26 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 27 条 · 加强工作](条文补录1701.lean#L116) · [第 28 条 · 义务](行为规范001.lean#L261) · [第 29 条 · 并列三项任务](条文补录1101.lean#L195) · [第 30 条 · 推进职责核对](条文补录2801.lean#L117) · [第 31 条 · 明示途径核对](条文补录2701.lean#L90) · [第 32 条 · 义务](行为规范001.lean#L265) · [第 34 条 · 分句条件义务](条文补录601.lean#L235) · [第 37 条 · 法律法规转致](条文补录1001.lean#L52) · [第 38 条 · 责令事项核对](条文补录2601.lean#L26) · [第 39 条 · 罚款区间](条文补录001.lean#L729) · [第 41 条 · 罚款区间](条文补录001.lean#L742) · [第 42 条 · 罚款区间](数值规则.lean#L198) · [第 43 条 · 罚款区间](条文补录001.lean#L756) · [第 44 条 · 罚款区间](条文补录001.lean#L769) · [第 45 条 · 罚款区间](条文补录001.lean#L783) · [第 46 条 · 罚款区间](条文补录001.lean#L796) · [第 47 条 · 罚款区间](条文补录001.lean#L809) · [第 48 条 · 制定编制主体](条文补录2201.lean#L51) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L40) |
| [衢州市残疾人社会服务条例](原文/衢州市残疾人社会服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L566) · [第 6 条 · 义务](行为规范001.lean#L272) · [第 7 条 · 分句条件义务](条文补录601.lean#L248) · [第 8 条 · 支持事项](条文补录1501.lean#L320) · [第 9 条 · 周期办理](条文补录1201.lean#L143) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 周期办理](条文补录1201.lean#L156) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 13 条 · 会同办理](条文补录1201.lean#L169) · [第 14 条 · 鼓励事项](条文补录1501.lean#L334) · [第 15 条 · 会同办理](条文补录1201.lean#L182) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 23 条 · 会同办理](条文补录1201.lean#L195) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 26 条 · 明示途径核对](条文补录2701.lean#L103) · [第 27 条 · 义务](行为规范001.lean#L276) · [第 28 条 · 罚款区间](数值规则.lean#L211) · [第 29 条 · 施行日](条文补录001.lean#L822) |
| [衢州市海绵城市建设管理条例](原文/衢州市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L583) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 8 条 · 阶段义务](条文补录501.lean#L145) · [第 9 条 · 义务](行为规范001.lean#L283) · [第 10 条 · 义务](行为规范001.lean#L287) · [第 11 条 · 分项义务](条文补录301.lean#L601) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 分句条件义务](条文补录601.lean#L287) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 18 条 · 义务](行为规范001.lean#L291) · [第 19 条 · 阶段义务](条文补录501.lean#L158) · [第 20 条 · 条件义务](条文补录401.lean#L379) · [第 21 条 · 阶段禁止](条文补录501.lean#L171) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 24 条 · 并列两项任务](条文补录1101.lean#L221) · [第 25 条 · 会同办理](条文补录1201.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L295) · [第 27 条 · 并列两项任务](条文补录1101.lean#L234) · [第 28 条 · 义务](行为规范001.lean#L299) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 施行日](条文补录001.lean#L835) |
| [衢州市烟花爆竹经营燃放管理规定](原文/衢州市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8) | 24 | [第 3 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 普遍禁止](条文补录701.lean#L170) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 8 条 · 义务](行为规范001.lean#L306) · [第 9 条 · 义务](行为规范001.lean#L310) · [第 14 条 · 责任转致核对](条文补录3301.lean#L152) · [第 15 条 · 罚款区间](条文补录001.lean#L848) · [第 16 条 · 罚款区间](条文补录001.lean#L861) · [第 17 条 · 罚款区间](数值规则.lean#L224) · [第 18 条 · 罚款区间](条文补录001.lean#L876) · [第 19 条 · 罚款区间](条文补录001.lean#L889) · [第 20 条 · 罚款区间](条文补录001.lean#L902) |
| [衢州市物业管理条例](原文/衢州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b) | 59 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 8 条 · 义务](行为规范001.lean#L317) · [第 9 条 · 并列原则核对](条文补录1401.lean#L130) · [第 10 条 · 日数余量](条文补录001.lean#L916) · [第 11 条 · 日数余量](条文补录001.lean#L932) · [第 12 条 · 公示公开要求](条文补录2401.lean#L63) · [第 13 条 · 分句条件义务](条文补录601.lean#L326) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [第 15 条 · 公示公开要求](条文补录2401.lean#L76) · [第 16 条 · 期限余量](数值规则.lean#L237) · [第 18 条 · 分项义务](条文补录301.lean#L621) · [第 19 条 · 禁止行为](条文补录001.lean#L953) · [第 20 条 · 日数余量](条文补录001.lean#L975) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [第 22 条 · 可选办理方式](条文补录3101.lean#L82) · [第 23 条 · 数量上限](条文补录101.lean#L177) · [第 24 条 · 条件义务](条文补录401.lean#L418) · [第 25 条 · 义务](行为规范001.lean#L321) · [第 26 条 · 阶段禁止](条文补录501.lean#L184) · [第 27 条 · 公示公开要求](条文补录2401.lean#L89) · [第 28 条 · 义务](行为规范001.lean#L325) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 32 条 · 条件义务](条文补录401.lean#L431) · [第 33 条 · 会同办理](条文补录1201.lean#L221) · [第 34 条 · 日数余量](条文补录001.lean#L991) · [第 36 条 · 义务](行为规范001.lean#L329) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 38 条 · 条件义务](条文补录401.lean#L444) · [第 39 条 · 决定审批主体](条文补录2201.lean#L64) · [第 40 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 41 条 · 条件许可行为](条文补录901.lean#L103) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 43 条 · 业主参与及过半同意](条文补录201.lean#L29) · [第 44 条 · 条件禁止](条文补录401.lean#L457) · [第 45 条 · 主体许可行为](条文补录901.lean#L116) · [第 47 条 · 分句条件义务](条文补录601.lean#L352) · [第 48 条 · 分项禁止](条文补录301.lean#L647) · [第 49 条 · 及时办理](条文补录1201.lean#L234) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 51 条 · 分句条件义务](条文补录601.lean#L365) · [第 52 条 · 责任转致核对](条文补录3301.lean#L166) · [第 53 条 · 罚款区间](条文补录001.lean#L1004) · [第 54 条 · 罚款区间](条文补录001.lean#L1017) · [第 55 条 · 罚款区间](条文补录001.lean#L1030) · [第 56 条 · 罚款区间](条文补录001.lean#L1045) · [第 57 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 58 条 · 义务](行为规范001.lean#L333) |
| [衢州市矛盾纠纷预防和多元化解条例](原文/衢州市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L747) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 6 条 · 义务](行为规范001.lean#L351) · [第 7 条 · 并列三项任务](条文补录1101.lean#L260) · [第 8 条 · 加强工作](条文补录1701.lean#L155) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 14 条 · 义务](行为规范001.lean#L355) · [第 15 条 · 义务](行为规范001.lean#L359) · [第 16 条 · 条件义务](条文补录401.lean#L496) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 22 条 · 支持职责核对](条文补录2801.lean#L130) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 24 条 · 主体许可行为](条文补录901.lean#L129) · [第 25 条 · 分句条件义务](条文补录601.lean#L391) · [第 26 条 · 分句条件义务](条文补录601.lean#L404) · [第 27 条 · 分句条件义务](条文补录601.lean#L417) · [第 28 条 · 及时办理](条文补录1201.lean#L247) · [第 29 条 · 期限余量](数值规则.lean#L253) · [第 30 条 · 及时办理](条文补录1201.lean#L260) · [第 31 条 · 义务](行为规范001.lean#L363) · [第 32 条 · 并列两项任务](条文补录1101.lean#L273) · [第 33 条 · 义务](行为规范001.lean#L367) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 35 条 · 义务](行为规范001.lean#L371) · [第 36 条 · 任一情形](条文补录001.lean#L1116) · [第 37 条 · 责任转致核对](条文补录3301.lean#L194) · [第 39 条 · 施行日](条文补录001.lean#L1133) |
| [衢州市碳账户建设和应用条例](原文/衢州市碳账户建设和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L764) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 标准规范核对](条文补录1401.lean#L156) · [第 7 条 · 规定要求核对](条文补录1401.lean#L169) · [第 8 条 · 并列四项任务](条文补录1101.lean#L286) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L378) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 18 条 · 义务](行为规范001.lean#L382) · [第 19 条 · 并列三项任务](条文补录1101.lean#L299) · [第 20 条 · 义务](行为规范001.lean#L386) · [第 21 条 · 义务](行为规范001.lean#L390) · [第 25 条 · 并列行为核对](条文补录2301.lean#L40) · [第 26 条 · 支持事项](条文补录1501.lean#L362) · [第 29 条 · 义务](行为规范001.lean#L394) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 32 条 · 并列两项任务](条文补录1101.lean#L312) · [第 33 条 · 责任转致核对](条文补录3301.lean#L208) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 36 条 · 罚款区间](条文补录001.lean#L1146) · [第 37 条 · 罚款区间](条文补录001.lean#L1159) · [38](施行日期.lean#L1) |
| [衢州市科创平台高质量发展条例](原文/衢州市科创平台高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L781) · [第 3 条 · 统筹推进职责核对](条文补录2801.lean#L143) · [第 4 条 · 办理依据核对](条文补录3801.lean#L96) · [第 6 条 · 层级履行核对](条文补录4701.lean#L193) · [第 7 条 · 义务](行为规范001.lean#L401) · [第 8 条 · 义务](行为规范001.lean#L405) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 义务](行为规范001.lean#L409) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 16 条 · 支持事项](条文补录1501.lean#L376) · [第 18 条 · 数量下限](条文补录101.lean#L206) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 20 条 · 比例下限](条文补录101.lean#L218) · [第 21 条 · 条件许可行为](条文补录901.lean#L142) · [第 22 条 · 并列三项任务](条文补录1101.lean#L325) · [第 23 条 · 会同办理](条文补录1201.lean#L286) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 25 条 · 职责分工事项](条文补录801.lean#L236) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 27 条 · 推动职责核对](条文补录2801.lean#L156) · [第 28 条 · 鼓励事项](条文补录1501.lean#L390) · [第 29 条 · 条件义务](条文补录401.lean#L509) · [第 30 条 · 职责分工事项](条文补录801.lean#L251) · [第 31 条 · 义务](行为规范001.lean#L413) · [第 32 条 · 会同办理](条文补录1201.lean#L299) · [第 33 条 · 义务](行为规范001.lean#L417) · [第 34 条 · 层级履行核对](条文补录4701.lean#L208) · [第 36 条 · 施行日](条文补录001.lean#L1172) |
| [衢州市职业教育校企合作促进条例](原文/衢州市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L798) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 分项义务](条文补录301.lean#L815) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L424) · [第 9 条 · 主体许可行为](条文补录901.lean#L155) · [第 10 条 · 义务](行为规范001.lean#L428) · [第 11 条 · 义务](行为规范001.lean#L432) · [第 12 条 · 义务](行为规范001.lean#L436) · [第 13 条 · 并列义务](条文补录401.lean#L522) · [第 14 条 · 义务](行为规范001.lean#L440) · [第 15 条 · 制定文件](条文补录1601.lean#L142) · [第 16 条 · 并列两项任务](条文补录1101.lean#L338) · [第 17 条 · 条件许可行为](条文补录901.lean#L168) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 21 条 · 责任转致核对](条文补录3301.lean#L222) · [第 22 条 · 施行日](条文补录001.lean#L1185) |
| [衢州市餐厨垃圾管理条例](原文/衢州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f) | 21 | [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 义务](行为规范001.lean#L447) · [第 7 条 · 义务](行为规范001.lean#L451) · [第 8 条 · 义务](行为规范001.lean#L455) · [第 9 条 · 义务](行为规范001.lean#L459) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 11 条 · 罚款区间](条文补录001.lean#L1198) · [第 12 条 · 提前量](条文补录101.lean#L235) · [第 13 条 · 罚款区间](条文补录001.lean#L1212) · [第 14 条 · 罚款区间](条文补录001.lean#L1231) · [第 15 条 · 罚款区间](条文补录001.lean#L1254) · [第 16 条 · 罚款区间](条文补录001.lean#L1275) · [第 17 条 · 罚款区间](条文补录001.lean#L1294) · [第 18 条 · 罚款区间](数值规则.lean#L267) · [第 19 条 · 责任转致核对](条文补录3301.lean#L236) · [第 20 条 · 履职行为处分核对](条文补录3401.lean#L96) |
