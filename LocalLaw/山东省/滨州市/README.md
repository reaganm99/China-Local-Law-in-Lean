# 滨州市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 813 / 813 个可计条号，其中 791 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [滨州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea)

索引公布日 2023-01-03，施行日 2023-01-03。

> 第十五条　市、县（市、区）人民政府应当建立政务服务中心大厅进驻事项负面清单制度，除场地限制或者涉及国家秘密等情形外，依申请政务服务事项均应纳入政务服务中心大厅集中办理。

[第 15 条 · 政务服务 · 查看 Lean 形式化](滨州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务。依申请政务服务事项原则上集中办理，场地限制、国家秘密等情形除外。 -/
def centralProcessingRequired (onApplication spaceLimit stateSecret otherException : Bool) : Bool :=
  onApplication && !(spaceLimit || stateSecret || otherException)

theorem unexceptedApplicationServiceCentralized :
    centralProcessingRequired true false false false = true := rfl

example : centralProcessingRequired true true false false = false := by decide
example : centralProcessingRequired false false false false = false := by decide
example : centralProcessingRequired true false false false = true := by decide
```

</details>

> 第十六条　政务服务场所实行前台综合受理、后台分类审批、统一窗口出件的审批服务模式；建立健全一次性告知、首问负责、限时办结等制度，为市场主体提供错时延时、个性化定制等服务。

[第 16 条 · 政务服务场所审批服务 · 查看 Lean 形式化](滨州市优化营商环境条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务场所审批服务。覆盖审批服务模式、列举的办理制度及面向市场主体列举的服务。 -/
structure ServiceCenterPractice where
  comprehensiveFrontDeskIntake : Bool
  classifiedBackOfficeApproval : Bool
  unifiedWindowIssuance : Bool
  oneTimeNotification : Bool
  firstContactResponsibility : Bool
  completionWithinTimeLimit : Bool
  staggeredAndExtendedHoursForBusinesses : Bool
  personalizedServicesForBusinesses : Bool

def listedServiceCenterRequirements (p : ServiceCenterPractice) : Bool :=
  p.comprehensiveFrontDeskIntake && p.classifiedBackOfficeApproval &&
  p.unifiedWindowIssuance && p.oneTimeNotification && p.firstContactResponsibility &&
  p.completionWithinTimeLimit && p.staggeredAndExtendedHoursForBusinesses &&
  p.personalizedServicesForBusinesses

theorem missingUnifiedIssuanceFails (p : ServiceCenterPractice)
    (h : p.unifiedWindowIssuance = false) :
    listedServiceCenterRequirements p = false := by
  simp [listedServiceCenterRequirements, h]

example : listedServiceCenterRequirements ⟨true, true, true, true, true, true, true, true⟩ =
    true := rfl
example : listedServiceCenterRequirements ⟨true, true, true, false, true, true, true, true⟩ =
    false := rfl
```

</details>

> 第二十六条　市、县（市、区）人民政府应当公布免申即享惠企政策、静默认证民生政策等事项清单，并依法依规实行动态调整，符合条件的企业和群众免于申请、直接享受政策。

[第 26 条 · 政务服务 · 查看 Lean 形式化](滨州市优化营商环境条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务。对列入适用清单且符合条件的企业和群众，免于申请、直接享受政策。 -/
def directPolicyAccess (listed eligible : Bool) : Bool :=
  listed && eligible

theorem listedPolicyDirectAccessMatchesEligibility (eligible : Bool) :
    directPolicyAccess true eligible = eligible := rfl

example : directPolicyAccess true true = true := by decide
example : directPolicyAccess true false = false := by decide
example : directPolicyAccess false true = false := by decide
```

</details>

> 第二十七条　在政务服务、惠民惠农补贴发放、就医购药、待遇领取、金融服务、智慧城市等公共服务领域推广社保卡"一卡通"应用，便利群众办事，提高服务效能。

[第 27 条 · 公共服务领域社保卡应用 · 查看 Lean 形式化](滨州市优化营商环境条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务领域社保卡应用。在明确列举和其他公共服务领域推广社保卡一卡通。 -/
inductive CardServiceArea where
  | governmentService | residentSubsidy | agricultureSubsidy | medicalVisit | medicinePurchase
  | benefitReceipt | financialService | smartCity | otherPublicService | privateNonPublicService

def promotesSocialSecurityCard (area : CardServiceArea) : Bool :=
  match area with
  | .privateNonPublicService => false
  | _ => true

theorem agricultureSubsidyIsIncluded : promotesSocialSecurityCard .agricultureSubsidy = true := rfl

example : promotesSocialSecurityCard .otherPublicService = true := rfl
example : promotesSocialSecurityCard .privateNonPublicService = false := rfl
```

</details>

### [滨州市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48)

索引公布日 2022-09-22，施行日 2022-11-01。

> 第三十六条　任何单位和个人不得实施下列危害供热设施安全的行为：
> （一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施；
> （二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施；
> （三）利用供热管道或者支架悬挂物体；
> （四）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物；
> （五）在规定的供热设施安全间距范围内，爆破、挖坑、掘土或者打桩；
> （六）在规定的供热设施安全间距范围内，堆放垃圾、杂物、易燃易爆等危险物品，排放污水、腐蚀性液体或者气体；
> （七）其他危害供热设施安全的行为。

[第 36 条 · 限第三项关于悬挂物体的禁止规则。 · 查看 Lean 形式化](滨州市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限第三项关于悬挂物体的禁止规则。。单位或个人利用供热管道或供热支架悬挂物体，落入第三项禁止范围。 -/
def prohibitedHanging (hangsFromPipe hangsFromSupport : Bool) : Bool :=
  hangsFromPipe || hangsFromSupport

theorem heatingSupportSufficesForProhibition (pipe : Bool) :
    prohibitedHanging pipe true = true := by
  cases pipe <;> rfl

example : prohibitedHanging true false = true := rfl
example : prohibitedHanging false false = false := rfl
```

</details>

### [滨州市停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90)

索引公布日 2021-08-05，施行日 2021-10-01。

> 第三条　本条例所称停车场是指供机动车停放的室内或者露天场所，包括公共停车场、专用停车场和道路停车泊位。公交车、货车和危险物品等专业运输车辆停车场除外。
> 公共停车场，是指在城区道路外，为社会公众提供停车服务的场所，包括独立建设的公共停车场和建设项目配建的作为公共服务设施的停车场。
> 专用停车场，是指在城区道路外，为本单位、本住宅区车辆提供停车服务的场所，包括建设项目配建的专用停车场、建筑区划内共有部分施划的停车位等。
> 道路停车泊位是指城区道路两侧路沿石之间划设的供机动车临时停放的场所。

[第 3 条 · 条例所称停车场的范围 · 查看 Lean 形式化](滨州市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例所称停车场的范围。供机动车停放的室内或露天场所纳入范围，专业运输车辆停车场除外。 -/
def parkingSiteInScope (motorVehicleParking professionalTransport : Bool) : Bool :=
  motorVehicleParking && !professionalTransport
theorem professionalTransportExcluded (motorVehicleParking : Bool) :
    parkingSiteInScope motorVehicleParking true = false := by cases motorVehicleParking <;> decide
example : parkingSiteInScope true false = true := by decide
example : parkingSiteInScope false false = false := by decide
```

</details>

> 第十五条　停车场管理者应当遵守下列规定：
> 1.  在出入口显著位置设置停车场标志和信息公示牌；
> （二）按照国家标准和设计规范施划泊位线，配备停车诱导系统，配置必要的通风、照明、排水、通讯、消防等设施；
> （三）按照有关规范要求，安装视频监控、出入口控制、车牌识别等安全技防设施，并保障其安全运行；
> （四）配备相应的管理人员，负责进出车辆登记，维护停车秩序；
> （五）安装智能化停车设施、设备，并与停车信息系统相互连通；
> （六）做好停车场日常管理和养护，保持停车场环境卫生整洁，确保各项设施完好齐全、运行正常；
> （七）做好停车场的安全防范工作，不得在地下停车场设置机动车保养维修场所，不得经营、存放易燃易爆等危险品；
> （八）禁止载有易燃、易爆、有毒等危险品的车辆入场停放；
> （九）依法应当遵守的其他规定。

[第 15 条 · 出入口标志及公示牌 · 查看 Lean 形式化](滨州市停车场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出入口标志及公示牌。停车场管理者应在出入口显著位置设置停车场标志和信息公示牌。 -/
def entranceNoticeComplete (prominent sign infoBoard : Bool) : Bool :=
  prominent && sign && infoBoard
theorem informationBoardRequired (prominent sign : Bool) :
    entranceNoticeComplete prominent sign false = false := by cases prominent <;> cases sign <;> decide
example : entranceNoticeComplete true true true = true := by decide
example : entranceNoticeComplete false true true = false := by decide
```

</details>

> 第二十四条　违反本条例第二十二条规定，在城区道路路沿石至两侧合法建筑物之间区域未将机动车停放到停车泊位标线内的，由城市管理部门指出违法行为，给予警告、令其立即驶离；机动车驾驶人拒绝立即驶离或者不在现场，妨碍其他车辆、行人通行的，处一百元罚款。

[第 24 条 · 停车越线妨碍通行的罚款 · 查看 Lean 形式化](滨州市停车场管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车越线妨碍通行的罚款。指定区域超出停车泊位标线，妨碍通行，且驾驶人拒绝立即驶离或不在场时处百元罚款。 -/
def fineAmount (coveredViolation obstructs refused absent : Bool) : Nat :=
  if coveredViolation && obstructs && (refused || absent) then 100 else 0
theorem absentDriverFine (refused : Bool) :
    fineAmount true true refused true = 100 := by cases refused <;> decide
example : fineAmount true true true false = 100 := by decide
example : fineAmount true false true false = 0 := by decide
```

</details>

### [滨州市冬枣产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7)

索引公布日 2025-08-05，施行日 2025-09-01。

> 第二十七条　市、有关县（市、区）人民政府农业农村主管部门应当建立健全冬枣病虫害防控体系，开展病虫害预测预报，推进统防统治、绿色防控和应急防治。
> 冬枣生产者发现冬枣新型病虫害或者疑似检疫性病虫害时，应当及时向所在地县（市、区）人民政府农业农村主管部门或者乡镇人民政府、街道办事处报告。

[第 27 条 · 冬枣生产者发现病虫害时的报告职责 · 查看 Lean 形式化](滨州市冬枣产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 冬枣生产者发现病虫害时的报告职责。发现新型病虫害或疑似检疫性病虫害时，应及时向所在地列明机构之一报告。 -/
inductive ReportRecipient where
  | localCountyAgriculture | localTownship | localSubdistrict | other
def eligibleRecipient : ReportRecipient → Bool
  | .localCountyAgriculture | .localTownship | .localSubdistrict => true
  | .other => false
def reportRequired (newPest suspectedQuarantinePest : Bool) : Bool :=
  newPest || suspectedQuarantinePest
def reportingComplies (newPest suspectedQuarantinePest timely : Bool)
    (recipient : ReportRecipient) : Bool :=
  !reportRequired newPest suspectedQuarantinePest || (timely && eligibleRecipient recipient)
theorem suspectedQuarantinePestTriggersReport :
    reportRequired false true = true := rfl
example : reportingComplies true false true .localTownship = true := rfl
example : reportingComplies false true true .other = false := rfl
```

</details>

> 第四十一条　市、有关县（市、区）人民政府农业农村主管部门应当根据本地实际情况，制定冬枣生产操作规程，加强对冬枣生产经营者的培训和指导，推广应用水肥一体化生产、病虫害绿色防控、设施栽培、采后商品化处理等先进技术和设备设施，推进冬枣生产机械化、智能化、绿色化。

[第 41 条 · 冬枣产业主管部门职责 · 查看 Lean 形式化](滨州市冬枣产业发展促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 冬枣产业主管部门职责。行政层面分别核对本地生产规程、培训指导、先进技术设备推广与生产转型推进。 -/
def productionSupportComplete (localProcedures training promotion transformation : Bool) : Bool :=
  localProcedures && training && promotion && transformation
theorem trainingCannotBeOmitted (procedures promotion transformation : Bool) :
    productionSupportComplete procedures false promotion transformation = false := by
  cases procedures <;> rfl
example : productionSupportComplete true true true true = true := rfl
example : productionSupportComplete true true true false = false := rfl
```

</details>

> 第四十三条　市、有关县（市、区）人民政府农业农村主管部门应当支持冬枣产业社会化服务组织发展，鼓励其为冬枣生产经营者提供冬枣采摘修剪、土肥水管理、病虫害防控、农业投入品配送、设施农业管护、农业机械作业、采后处理、包装贮藏等服务。

[第 43 条 · 冬枣产业社会化服务 · 查看 Lean 形式化](滨州市冬枣产业发展促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 冬枣产业社会化服务。主管部门支持社会化服务组织发展，并鼓励其提供列举的生产经营服务。 -/
inductive JujubeService where
  | harvestAndPrune | soilFertilizerWater | pestManagement | inputDelivery
  | facilityCare | machinery | postharvest | packagingStorage | other
def expresslyEncouragedService : JujubeService → Bool
  | .other => false
  | _ => true
theorem machineryAndStorageExpresslyEncouraged :
    expresslyEncouragedService .machinery = true ∧
    expresslyEncouragedService .packagingStorage = true := ⟨rfl, rfl⟩
example : expresslyEncouragedService .facilityCare = true := rfl
example : expresslyEncouragedService .other = false := rfl
```

</details>

> 第四十六条　违反本条例规定，冬枣生产经营者在冬枣生产经营过程中使用国家禁止使用的农业投入品或者其他有毒有害物质的，依照《中华人民共和国农产品质量安全法》的有关规定处罚。

[第 46 条 · 冬枣生产经营违法用料的处罚依据 · 查看 Lean 形式化](滨州市冬枣产业发展促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 冬枣生产经营违法用料的处罚依据。生产经营过程中使用国家禁止的农业投入品或其他有毒有害物质时，转由农产品质量安全法相关规定处罚。 -/
def refersToQualitySafetyLaw (duringOperations prohibitedInput harmfulSubstance : Bool) :
    Bool :=
  duringOperations && (prohibitedInput || harmfulSubstance)
theorem prohibitedInputTriggersPenaltyReference (harmfulSubstance : Bool) :
    refersToQualitySafetyLaw true true harmfulSubstance = true := rfl
example : refersToQualitySafetyLaw true false true = true := rfl
example : refersToQualitySafetyLaw true false false = false := rfl
```

</details>

### [滨州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af)

按索引 2024-06-05 公布版本，2024-06-05 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](滨州市制定地方性法规条例.lean#L13)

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

### [滨州市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012)

索引公布日 2017-10-09，施行日 2018-01-01。

> 第二十七条　在项目建设周期内，建设单位或者个人按照规定配建的绿地、停车场（库）、管线、消防、防空等配套基础设施和公共服务设施，应当与主体工程同时规划设计、同时竣工验收、同时交付使用。

[第 27 条 · 限项目建设周期内按规定配建的设施；以三个布尔值记录与主体工程同期情况。 · 查看 Lean 形式化](滨州市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限项目建设周期内按规定配建的设施；以三个布尔值记录与主体工程同期情况。。规划设计、竣工验收及交付使用三个阶段均须同期。 -/
def meetsTiming (plannedTogether acceptedTogether deliveredTogether : Bool) : Bool :=
  plannedTogether && acceptedTogether && deliveredTogether

theorem separateDeliveryFails (planned accepted : Bool) :
    meetsTiming planned accepted false = false := by
  cases planned <;> cases accepted <;> rfl

example : meetsTiming true true true = true := rfl
example : meetsTiming true false true = false := rfl
```

</details>

> 第四十三条　本条例所称建设项目不包括设施农用地上的生产设施和附属设施建设等。

[第 43 条 · 限原文明示的设施农用地上生产设施及附属设施建设。 · 查看 Lean 形式化](滨州市城乡规划条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限原文明示的设施农用地上生产设施及附属设施建设。。在设施农用地上的这两类设施建设落入本条明示的排除范围。 -/
inductive ConstructionKind where
  | productionFacility
  | ancillaryFacility
  | other

def expresslyExcluded (onFacilityFarmland : Bool) (kind : ConstructionKind) : Bool :=
  match kind with
  | .productionFacility | .ancillaryFacility => onFacilityFarmland
  | .other => false

theorem facilityFarmlandConstructionExcluded :
    expresslyExcluded true .productionFacility = true ∧
    expresslyExcluded true .ancillaryFacility = true := by
  exact ⟨rfl, rfl⟩

example : expresslyExcluded true .ancillaryFacility = true := rfl
example : expresslyExcluded false .productionFacility = false := rfl
```

</details>

### [滨州市城区道路管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0)

索引公布日 2016-11-28。

> 第二十四条　在非机动车道、人行道及各类公共场所，应当在不影响正常交通秩序的前提下按照相关规定施划停车泊位、设置非机动车停放点。
> 未施划停车泊位的非机动车道和人行道禁止停放机动车。

[第 24 条 · 道路停车 · 查看 Lean 形式化](滨州市城区道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车。非机动车道或人行道未施划停车泊位时，禁止停放机动车。 -/
def motorParkingProhibited (nonMotorLane sidewalk markedSpace : Bool) : Bool :=
  (nonMotorLane || sidewalk) && !markedSpace

theorem unmarkedSidewalkProhibitsMotorParking (nonMotorLane : Bool) :
    motorParkingProhibited nonMotorLane true false = true := by
  cases nonMotorLane <;> rfl

example : motorParkingProhibited true false false = true := by decide
example : motorParkingProhibited false true true = false := by decide
```

</details>

> 第二十五条　驾驶人在道路停车泊位停放车辆,应当遵守下列规定:
> （一）按照规定的时间停放;
> （二）按照道路顺行方向停放;
> （三）服从道路停车管理人员的指挥;
> （四）因交通管制、现场管制、突发事件处置、应急抢险等特殊情况需要即时驶离车辆的,应当立即驶离。

[第 25 条 · 道路停车 · 查看 Lean 形式化](滨州市城区道路管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车。在道路泊位停放须满足规定时间、顺行和服从指挥；需要即时驶离时还须立即驶离。 -/
def parkingCompliant (timely withTraffic followsDirections mustLeave leftImmediately : Bool) : Bool :=
  timely && withTraffic && followsDirections && (!mustLeave || leftImmediately)

theorem compliantParkingLeavesWhenRequired (timely withTraffic followsDirections leftImmediately : Bool)
    (h : parkingCompliant timely withTraffic followsDirections true leftImmediately = true) :
    leftImmediately = true := by
  simpa [parkingCompliant] using (Bool.and_eq_true_iff.mp h).2

example : parkingCompliant true true true true true = true := by decide
example : parkingCompliant true true true true false = false := by decide
```

</details>

> 第四十条　违反本条例第二十六条，擅自设置、撤除、占用机动车道、非机动车道内的停车泊位的，由公安机关交通管理部门责令改正，逾期不改正的，可以处五百元罚款。

[第 40 条 · 法律责任 · 查看 Lean 形式化](滨州市城区道路管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律责任。擅自设置、撤除或占用相关车道的停车泊位的，责令改正；逾期不改正的，可以罚款五百元。 -/
def parkingSpaceFineOption (coveredLane unauthorizedChange missedCorrectionDeadline : Bool) :
    Option Nat :=
  if coveredLane && unauthorizedChange && missedCorrectionDeadline then some 500 else none

theorem noFineBeforeCorrectionDefault (coveredLane unauthorizedChange : Bool) :
    parkingSpaceFineOption coveredLane unauthorizedChange false = none := by
  simp [parkingSpaceFineOption]

example : parkingSpaceFineOption true true true = some 500 := by decide
example : parkingSpaceFineOption true false true = none := by decide
```

</details>

### [滨州市城市景观风貌保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第二十九条　尚未被认定为历史文化街区、历史建筑但具有保护价值、科研价值、艺术价值、城市记忆的街区、建（构）筑物等人文风貌，参照历史文化街区、历史建筑进行保护。

[第 29 条 · 限尚未获历史文化街区或历史建筑认定的人文风貌，认定状态及条文所列保护依据的认定结论作为输入。 · 查看 Lean 形式化](滨州市城市景观风貌保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限尚未获历史文化街区或历史建筑认定的人文风貌，认定状态及条文所列保护依据的认定结论作为输入。。未获上述任一认定且具备条文所列保护依据时，参照历史文化街区、历史建筑进行保护。 -/
def protectByReference (recognizedDistrict recognizedBuilding qualifiesForProtection : Bool) : Bool :=
  !recognizedDistrict && !recognizedBuilding && qualifiesForProtection

theorem recognizedBuildingOutsideReferenceRule (district qualifies : Bool) :
    protectByReference district true qualifies = false := by
  cases district <;> cases qualifies <;> rfl

example : protectByReference false false true = true := rfl
example : protectByReference false false false = false := rfl
```

</details>

### [滨州市城市绿地管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3)

索引公布日 2020-02-12，施行日 2020-03-01。

> 第十九条　城市绿地根据规模、区位、景观、生态功能和服务半径划分为下列三级养护管理标准：
> （一）一级养护管理标准：整体观赏效果好，植物长势健壮，疏密得当，层次分明，结构合理，群落稳定，无裸露土壤。适用于综合公园、广场绿地、城市主干道绿地、植物园等；
> （二）二级养护管理标准：整体景观效果较好，植物长势良好，疏密得当，层次分明，结构合理，群落稳定，基本无裸露土壤。适用于社区公园、游园绿地、城市次干道绿地、单位庭院、居住小区绿地等；
> （三）三级养护管理标准：整体基本达到景观效果要求，植物长势正常，群落稳定。适用于防护绿地、生产绿地、森林公园、湿地公园、仓储物流附属绿地等。

[第 19 条 · 城市绿地养护管理 · 查看 Lean 形式化](滨州市城市绿地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地养护管理。对条文明示的典型绿地类型归入对应养护等级。 -/
inductive GreenSpace where
  | comprehensivePark | plaza | mainRoad | botanicalGarden
  | communityPark | pocketPark | secondaryRoad | institutionalYard | residential
  | protective | production | forestPark | wetlandPark | logistics
def maintenanceGrade : GreenSpace → Nat
  | .comprehensivePark | .plaza | .mainRoad | .botanicalGarden => 1
  | .communityPark | .pocketPark | .secondaryRoad | .institutionalYard | .residential => 2
  | .protective | .production | .forestPark | .wetlandPark | .logistics => 3
theorem representativeGreenSpaceGrades :
    maintenanceGrade .comprehensivePark = 1 ∧ maintenanceGrade .communityPark = 2 ∧
    maintenanceGrade .wetlandPark = 3 := ⟨rfl, rfl, rfl⟩
example : maintenanceGrade .mainRoad = 1 := rfl
example : maintenanceGrade .secondaryRoad ≠ 1 := by decide
```

</details>

### [滨州市工程建设项目并联审批管理规定](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6)

索引公布日 2020-06-16，施行日 2020-07-01。

> 第三条　本规定所称工程建设项目并联审批（以下简称并联审批），是指工程建设项目在立项用地规划许可、工程建设许可、施工许可、竣工验收各阶段，依法需要由多个部门办理的具有关联性的审批事项，分别由发展改革、自然资源规划、行政审批服务和住房城乡建设部门牵头负责，组织协调相关部门联合办理或者集中办理，限时办结的审批方式。

[第 3 条 · 并联审批各阶段的牵头部门 · 查看 Lean 形式化](滨州市工程建设项目并联审批管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 并联审批各阶段的牵头部门。四个审批阶段依次由发展改革、自然资源规划、行政审批服务、住房城乡建设部门牵头。 -/
inductive ApprovalStage where | planning | projectPermit | constructionPermit | acceptance
inductive StageLead where | development | resources | approval | housing deriving DecidableEq
def leadFor : ApprovalStage → StageLead
  | .planning => .development
  | .projectPermit => .resources
  | .constructionPermit => .approval
  | .acceptance => .housing
theorem constructionPermitLead : leadFor .constructionPermit = .approval := by rfl
example : leadFor .planning = .development := by decide
example : leadFor .acceptance ≠ .approval := by decide
```

</details>

> 第四条　行政审批服务部门是本级人民政府并联审批工作的主管部门，应当承担以下职责：
> 1.  具体负责工程建设项目审批管理系统的建设、运行和管理，并根据审批需求创新优化系统功能；
> 2.  负责跨越两个以上审批阶段和同时涉及市、县（市、区）两级审批权限相关事项的协调办理；
> 3.  负责项目办事流程咨询、申报引导及电子签章、电子签名采集等工作；
> 4.  在政务服务区域设置综合服务窗口，公布审批流程、事项清单及办事指南；
> 5.  其他需要主管部门办理的事项。

[第 4 条 · 主管部门综合服务窗口公示 · 查看 Lean 形式化](滨州市工程建设项目并联审批管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门综合服务窗口公示。综合服务窗口公开审批流程、事项清单与办事指南。 -/
def windowPublicationComplete (process itemList guide : Bool) : Bool :=
  process && itemList && guide
theorem itemListRequired (process guide : Bool) :
    windowPublicationComplete process false guide = false := by cases process <;> cases guide <;> decide
example : windowPublicationComplete true true true = true := by decide
example : windowPublicationComplete true true false = false := by decide
```

</details>

> 第五条　发展改革、自然资源规划、行政审批服务和住房城乡建设作为相应阶段的并联审批牵头部门，应当承担以下责任：
> 1.  主持和协调相关部门具体组织实施本阶段并联审批工作；
> 2.  负责本阶段窗口受理、信息录入和转送申报材料及提供咨询服务；
> 3.  明确告知承诺、容缺受理事项清单和承诺办结时限；
> 4.  组织相关部门进行后台审核、并联审查，向申请人一次性告知补充材料；
> 5.  督促相关部门及时作出审批决定，统一颁发、送达许可证件；
> 6.  根据需要组织联合会审、联合勘验、联合验收；
> 7.  其他需要牵头部门办理的事项。

[第 5 条 · 向申请人一次性告知补充材料 · 查看 Lean 形式化](滨州市工程建设项目并联审批管理规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向申请人一次性告知补充材料。需补材料时，牵头部门须一次性告知申请人。 -/
def meetsSupplementNoticeRule (needed : Bool) (notices : Nat) : Bool :=
  !needed || notices == 1
theorem twoNoticesInsufficient : meetsSupplementNoticeRule true 2 = false := by decide
example : meetsSupplementNoticeRule true 1 = true := by decide
example : meetsSupplementNoticeRule true 0 = false := by decide
```

</details>

> 第六条　教育、工业和信息化、公安、民政、生态环境、交通运输、水利、文化和旅游、卫生健康、应急管理、城市管理、气象等并联审批相关部门，应当按照牵头部门确定的并联审批流程提供相关材料，参加相关的联合会审、联合勘验、联合验收，在审批时间节点内完成审批。

[第 6 条 · 相关部门材料提交及审批时限 · 查看 Lean 形式化](滨州市工程建设项目并联审批管理规定.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关部门材料提交及审批时限。相关部门按照牵头部门确定的流程提供材料，在规定节点内完成审批。 -/
def meetsMaterialAndDeadlineRule (followsProcess suppliesMaterials : Bool)
    (completed deadline : Nat) : Bool :=
  followsProcess && suppliesMaterials && decide (completed ≤ deadline)
theorem lateApprovalFails (completed deadline : Nat) (late : deadline < completed) :
    meetsMaterialAndDeadlineRule true true completed deadline = false := by
  unfold meetsMaterialAndDeadlineRule
  simp [Nat.not_le_of_gt late]
example : meetsMaterialAndDeadlineRule true true 4 4 = true := by decide
example : meetsMaterialAndDeadlineRule true true 5 4 = false := by decide
```

</details>

> 第十五条　并联审批事项同时涉及市和县（市、区）审批权限的，两级阶段牵头部门均应当按照申请人意愿受理，并由最初受理的牵头部门通过审批管理系统推送至两级相关部门办理。

[第 15 条 · 跨市县两级权限事项推送 · 查看 Lean 形式化](滨州市工程建设项目并联审批管理规定.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市县两级权限事项推送。跨两级权限时由最初受理的牵头部门通过审批系统向两级相关部门推送。 -/
def crossLevelRoutingComplete (firstReceiver viaSystem sentToCity sentToCounty : Bool) : Bool :=
  firstReceiver && viaSystem && sentToCity && sentToCounty
theorem firstReceiverRoutesBothLevels :
    crossLevelRoutingComplete true true true true = true := by decide
example : crossLevelRoutingComplete true true true false = false := by decide
example : crossLevelRoutingComplete false true true true = false := by decide
```

</details>

> 第十七条　并联审批事项及其相关工作需要审批部门内设的多个机构办理的，该审批部门应当实行并联办理，限时办结。

[第 17 条 · 部门内多个机构并联限时办理 · 查看 Lean 形式化](滨州市工程建设项目并联审批管理规定.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门内多个机构并联限时办理。需要部门内设多个机构办理时，实行并联办理并限时办结。 -/
def meetsInternalProcessingRule (unitCount : Nat) (parallelProcessing onTime : Bool) : Bool :=
  if unitCount ≥ 2 then parallelProcessing && onTime else true
theorem parallelAloneInsufficient : meetsInternalProcessingRule 2 true false = false := by decide
example : meetsInternalProcessingRule 3 true true = true := by decide
example : meetsInternalProcessingRule 3 false true = false := by decide
```

</details>

### [滨州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987)

索引公布日 2017-07-31，施行日 2017-10-01。

> 第十二条　文明上网，不以发帖、评论的方式侮辱或诽谤他人，不利用网络散布虚假信息和淫秽暴力信息，不通过网络煽动民族仇恨、宣扬邪教迷信思想。

[第 12 条 · 网络文明 · 查看 Lean 形式化](滨州市文明行为促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络文明。规范发帖、评论中的侮辱、诽谤及条文所列其他网络活动。 -/
inductive OnlineMedium where | post | comment | other
inductive OnlineAct where
  | insult | defame | spreadFalse | spreadObscene | spreadViolent
  | inciteEthnicHatred | promoteCult | promoteSuperstition | ordinary

def prohibitedOnline (medium : OnlineMedium) (act : OnlineAct) : Bool :=
  match medium, act with
  | .post, .insult | .post, .defame | .comment, .insult | .comment, .defame => true
  | _, .spreadFalse | _, .spreadObscene | _, .spreadViolent
  | _, .inciteEthnicHatred | _, .promoteCult | _, .promoteSuperstition => true
  | _, _ => false

theorem defamationInCommentIsProhibited : prohibitedOnline .comment .defame = true := rfl

example : prohibitedOnline .other .spreadFalse = true := rfl
example : prohibitedOnline .post .ordinary = false := rfl
```

</details>

> 第十五条　邻里之间和睦相处、团结互助，不干扰他人正常生活。不私拉乱扯电线，不在家中存放易燃易爆危险化学品。爱护公共设施设备，不在楼道、过道堆放个人物品和垃圾。

[第 15 条 · 邻里文明及公用空间（节选） · 查看 Lean 形式化](滨州市文明行为促进条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邻里文明及公用空间（节选）。覆盖邻里和睦互助、正常生活、公共设施设备以及楼道、过道堆物；暂缓用电与危险化学品条款。 -/
inductive CommonLocation where | corridor | passage | other
inductive StoredMatter where | personalItems | rubbish | none

def neighborConduct (harmonious united helpful interferes protectsPublic : Bool)
    (place : CommonLocation) (matter : StoredMatter) : Bool :=
  let obstruction := match place, matter with
    | .corridor, .personalItems | .corridor, .rubbish
    | .passage, .personalItems | .passage, .rubbish => true
    | _, _ => false
  harmonious && united && helpful && !interferes && protectsPublic && !obstruction

theorem personalItemsInPassageFail :
    neighborConduct true true true false true .passage .personalItems = false := rfl

example : neighborConduct true true true false true .corridor .none = true := rfl
example : neighborConduct true true true true true .other .none = false := rfl
```

</details>

> 第十八条　军民应当积极参加"双拥"和军（警）民共建活动，公民应当自觉履行保护军事设施的义务，尊重并保护驻地部队军事利益，共同营造拥军优属、拥政爱民的社会氛围。

[第 18 条 · 双拥和军（警）民共建活动（节选） · 查看 Lean 形式化](滨州市文明行为促进条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 双拥和军（警）民共建活动（节选）。覆盖军民积极参加双拥和共建活动的要求。 -/
def meetsListedParticipation (activeInMutualSupport activeInJointActivities : Bool) : Bool :=
  activeInMutualSupport && activeInJointActivities

theorem supportAloneDoesNotMeetParticipationRequirement :
    meetsListedParticipation true false = false := rfl

example : meetsListedParticipation true true = true := rfl
example : meetsListedParticipation false true = false := rfl
```

</details>

> 第三十五条　工商、食品药品监管、质量监督、物价、商务、旅游等部门应当各负其责，加强工作协调配合，加强合法、诚信经营宣传，依法高效处理纠纷，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。

[第 35 条 · 部门职责 · 查看 Lean 形式化](滨州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门职责。有关部门按职责分工依法处理纠纷，制止不文明经营行为并依法查处违法经营行为。 -/
structure BusinessResponse where
  handleDispute : Bool
  stopUncivilConduct : Bool
  investigateViolation : Bool
  deriving DecidableEq

def businessResponse (inRemit dispute uncivil violation : Bool) : BusinessResponse :=
  ⟨inRemit && dispute, inRemit && uncivil, inRemit && violation⟩

theorem businessViolationInvestigationIndependentOfDispute (dispute uncivil : Bool) :
    (businessResponse true dispute uncivil true).investigateViolation = true := rfl

example : businessResponse true true false true = ⟨true, false, true⟩ := by decide
example : businessResponse false true true true = ⟨false, false, false⟩ := by decide
```

</details>

> 第三十六条　公安机关应当依法制止和查处违反社会治安管理、网络安全、扰乱公共秩序的违法行为和不文明行为。

[第 36 条 · 公安机关的行政职责 · 查看 Lean 形式化](滨州市文明行为促进条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关的行政职责。公安机关依法制止和查处社会治安管理、网络安全和公共秩序领域属于该条调整范围的违法及不文明行为。模型以依法认定属于该条适用范围为前提。 -/
inductive CivilConductMatter where
  | publicSecurityAdministration | networkSecurity | publicOrder | other

def policeCivilConductDuties
    (matter : CivilConductMatter) (qualifiesUnderArticle lawfullyStopped lawfullyHandled : Bool) : Bool :=
  match matter with
  | .publicSecurityAdministration | .networkSecurity | .publicOrder =>
    !qualifiesUnderArticle || (lawfullyStopped && lawfullyHandled)
  | .other => true

theorem policeCivilConductDutiesIff (lawfullyStopped lawfullyHandled : Bool) :
    policeCivilConductDuties .publicOrder true lawfullyStopped lawfullyHandled = true ↔
      lawfullyStopped = true ∧ lawfullyHandled = true := by
  simp [policeCivilConductDuties, Bool.and_eq_true]

example : policeCivilConductDuties .networkSecurity true true true = true := by decide
example : policeCivilConductDuties .publicSecurityAdministration true true false = false := by decide
example : policeCivilConductDuties .publicOrder false false false = true := by decide
```

</details>

> 第四十九条　行政执法部门应当将违反本条例规定、情节恶劣、社会影响较大、拒不执行行政处罚决定的行为，作为当事人个人信用信息录入公共信用信息平台。

[第 49 条 · 法律责任 · 查看 Lean 形式化](滨州市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律责任。违反本条例且情节恶劣、社会影响较大、拒不执行行政处罚决定的，行政执法部门应当录入个人信用信息。 -/
def mustRecordCreditInformation (violation serious substantialImpact refusedExecution : Bool) : Bool :=
  violation && serious && substantialImpact && refusedExecution

theorem creditEntryRequiresRefusal (violation serious substantialImpact : Bool) :
    mustRecordCreditInformation violation serious substantialImpact false = false := by
  simp [mustRecordCreditInformation]

example : mustRecordCreditInformation true true true true = true := by decide
example : mustRecordCreditInformation true true false true = false := by decide
```

</details>

### [滨州市海岸带生态保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第十四条　在海岸带范围内，除严格保护区域和限制开发区域外，划为优化利用区域。

[第 14 条 · 海岸带区域分类 · 查看 Lean 形式化](滨州市海岸带生态保护与利用条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海岸带区域分类。海岸带范围内，既非严格保护区域也非限制开发区域的区域划为优化利用区域。 -/
def designatedForOptimizedUse (withinCoastalBelt strictProtection restrictedDevelopment : Bool) :
    Bool :=
  withinCoastalBelt && !strictProtection && !restrictedDevelopment

theorem exceptionExcludesOptimizedUse (strict restricted : Bool)
    (h : (strict || restricted) = true) :
    designatedForOptimizedUse true strict restricted = false := by
  cases strict <;> cases restricted <;> simp_all [designatedForOptimizedUse]

example : designatedForOptimizedUse true false false = true := rfl
example : designatedForOptimizedUse true false true = false := rfl
example : designatedForOptimizedUse false false false = false := rfl
```

</details>

> 第十九条　市、县（区）人民政府应当制定海岸带生态修复计划，组织对因海水入侵、海岸侵蚀、海洋自然灾害、外来物种入侵、人类活动等造成的生态破坏或者功能退化区域进行综合治理和生态修复；开展海岸生态廊道建设和海漂垃圾清理，最大限度保留或者恢复原有自然风貌。

[第 19 条 · 生态保护 · 查看 Lean 形式化](滨州市海岸带生态保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护。市、县（区）人民政府应组织对所列因素造成生态破坏或功能退化的区域进行综合治理和生态修复。 -/
def coastalRestorationRequired (coveredCause ecologicalDamage functionalDecline : Bool) : Bool :=
  coveredCause && (ecologicalDamage || functionalDecline)

theorem functionalDeclineTriggersRestoration (ecologicalDamage : Bool) :
    coastalRestorationRequired true ecologicalDamage true = true := by
  simp [coastalRestorationRequired]

example : coastalRestorationRequired true false true = true := by decide
example : coastalRestorationRequired true false false = false := by decide
```

</details>

> 第二十条　任何单位和个人不得非法圈占滩涂，不得非法开采海砂、贝壳砂资源，不得在严格保护区域、限制开发区域及沿海防护林地内从事砍柴、放牧、采土、采药、挖塘、打井、修坟、烧荒、野炊等活动。

[第 20 条 · 生态保护 · 查看 Lean 形式化](滨州市海岸带生态保护与利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护。非法圈占滩涂和非法开采海砂或贝壳砂均被禁止；在规定区域内也禁止从事所列活动。 -/
def coastalConductProhibited
    (unlawfulTidalFlatEnclosure unlawfulSandExtraction coveredArea listedActivity : Bool) : Bool :=
  unlawfulTidalFlatEnclosure || unlawfulSandExtraction || (coveredArea && listedActivity)

theorem listedActivityProhibitedInCoveredArea
    (unlawfulTidalFlatEnclosure unlawfulSandExtraction : Bool) :
    coastalConductProhibited unlawfulTidalFlatEnclosure unlawfulSandExtraction true true = true := by
  simp [coastalConductProhibited]

example : coastalConductProhibited false true false false = true := by decide
example : coastalConductProhibited false false false true = false := by decide
```

</details>

### [滨州市海洋牧场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280)

索引公布日 2024-01-29，施行日 2024-05-01。

> 第三条　本条例所称海洋牧场，是指在特定海域，通过人工鱼礁、增殖放流、立体养殖等措施，构建或者修复海洋生物繁殖、生长、索饵、栖息或者避敌所需场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式。

[第 3 条 · 海洋牧场定义中的海域与场所要件 · 查看 Lean 形式化](滨州市海洋牧场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋牧场定义中的海域与场所要件。海洋牧场模式在特定海域构建或修复海洋生物所需场所。 -/
def meetsMarinePremisesCriterion (specificArea constructsHabitat restoresHabitat : Bool) : Bool :=
  specificArea && (constructsHabitat || restoresHabitat)
theorem restorationMeetsPremisesCriterion (constructsHabitat : Bool) :
    meetsMarinePremisesCriterion true constructsHabitat true = true := by
  cases constructsHabitat <;> decide
example : meetsMarinePremisesCriterion true true false = true := by decide
example : meetsMarinePremisesCriterion false true true = false := by decide
```

</details>

> 第十四条　在海洋牧场海域内实施增殖放流活动，应当对放流苗种进行检验检疫，严格执行水生生物增殖放流相关规定，防止外来物种入侵。

[第 14 条 · 海洋牧场活动遵守相关规定 · 查看 Lean 形式化](滨州市海洋牧场管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋牧场活动遵守相关规定。海洋牧场海域内的增殖放流活动应当执行相关规定。 -/
def requiresMarineRanchCompliance (inMarineRanch regulatedActivity : Bool) : Bool :=
  inMarineRanch && regulatedActivity
theorem activityInMarineRanchTriggersDuty :
    requiresMarineRanchCompliance true true = true := by decide
example : requiresMarineRanchCompliance true false = false := by decide
example : requiresMarineRanchCompliance false true = false := by decide
```

</details>

### [滨州市渤海老区革命遗址遗迹保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第一条　为了加强革命遗址遗迹的保护管理，发挥革命遗址遗迹的爱国主义和革命传统教育作用，传承和弘扬"不屈不挠、艰苦奋斗、顾全大局、无私奉献"的老渤海精神，根据《中华人民共和国文物保护法》《烈士褒扬条例》《山东省文物保护条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](滨州市渤海老区革命遗址遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举条例保护管理、教育和精神传承的目标。 -/
inductive ProtectionAim where | management | education | heritage | parking
def isProtectionAim : ProtectionAim → Bool
  | .parking => false
  | _ => true
theorem includesEducationAndHeritage :
    isProtectionAim .education = true ∧ isProtectionAim .heritage = true := by decide
example : isProtectionAim .management = true := by decide
example : isProtectionAim .parking = false := by decide
```

</details>

> 第三条　本条例所称革命遗址遗迹是指本市行政区域内渤海老区形成的各种与新民主主义革命有关的遗址、遗迹和纪念设施。主要包括：
> （一）重要机构原址、旧址；
> （二）重要人物故居、旧居及其原址、活动地；
> （三）重要事件、重大战斗原址、遗址、遗迹；
> （四）具有重要影响的烈士事迹发生地、纪念设施；
> （五）与渤海革命老区有关的各类纪念馆、展览馆、基地等纪念设施。

[第 3 条 · 革命遗址遗迹地域和历史要件 · 查看 Lean 形式化](滨州市渤海老区革命遗址遗迹保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 革命遗址遗迹地域和历史要件。本市行政区域、渤海老区形成及新民主主义革命关联共同构成要件。 -/
def meetsSiteCriteria (inCity formedInOldArea linkedToRevolution : Bool) : Bool :=
  inCity && formedInOldArea && linkedToRevolution
theorem revolutionaryConnectionRequired (city oldArea : Bool) :
    meetsSiteCriteria city oldArea false = false := by cases city <;> cases oldArea <;> decide
example : meetsSiteCriteria true true true = true := by decide
example : meetsSiteCriteria false true true = false := by decide
```

</details>

> 第十七条　革命遗址遗迹保护单位保护管理责任人享有接受培训、阅读相关法律法规及政策文件、参与制定保护方案和申请资助修缮等权利。

[第 17 条 · 保护管理责任人权利 · 查看 Lean 形式化](滨州市渤海老区革命遗址遗迹保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护管理责任人权利。责任人享有培训、阅读文件、参与制定方案和申请资助修缮等权利。 -/
inductive ProtectionActivity where
  | training | readingDocuments | planning | applyingForRepairFunding | receivingRepairFunding
def isListedRight (responsible : Bool) (activity : ProtectionActivity) : Bool :=
  responsible && (match activity with
    | .receivingRepairFunding => false
    | _ => true)
theorem repairFundingApplicationListed :
    isListedRight true .applyingForRepairFunding = true := by decide
example : isListedRight true .planning = true := by decide
example : isListedRight true .receivingRepairFunding = false := by decide
```

</details>

### [滨州市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273)

索引公布日 2020-11-30，施行日 2021-05-01。

> 第七条　鼓励电梯所有权人或者使用管理单位、维护保养单位等参加与电梯安全相关的保险。

[第 7 条 · 电梯安全保险 · 查看 Lean 形式化](滨州市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯安全保险。条文明示鼓励三类主体参加电梯安全相关保险，开放列举。 -/
inductive InsuranceActor where
  | owner | manager | maintainer | other
def expresslyEncouraged : InsuranceActor → Bool → Bool
  | .owner, related | .manager, related | .maintainer, related => related
  | .other, _ => false
theorem maintainerInsuranceEncouraged : expresslyEncouraged .maintainer true = true := rfl
example : expresslyEncouraged .owner true = true := rfl
example : expresslyEncouraged .manager false = false := rfl
```

</details>

> 第十一条　电梯轿厢装修不得使用易燃、易碎、有毒、有害等材料，装修重量应当符合安全技术规范规定的标准。

[第 11 条 · 电梯轿厢装修 · 查看 Lean 形式化](滨州市电梯安全管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯轿厢装修。材料符合禁止性要求且重量符合安全技术规范才符合本条两项要求。 -/
def cabinDecorationComplies (prohibitedMaterial weightComplies : Bool) : Bool :=
  !prohibitedMaterial && weightComplies
theorem prohibitedMaterialFails (weightComplies : Bool) :
    cabinDecorationComplies true weightComplies = false := rfl
example : cabinDecorationComplies false true = true := rfl
example : cabinDecorationComplies false false = false := rfl
```

</details>

> 第三十六条　本条例所称电梯的生产，包括电梯的制造、安装、改造、修理。

[第 36 条 · 电梯生产定义 · 查看 Lean 形式化](滨州市电梯安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯生产定义。电梯生产包括制造、安装、改造与修理。 -/
inductive ElevatorActivity where
  | manufacture | install | alter | repair | maintain
def elevatorProduction : ElevatorActivity → Bool
  | .manufacture | .install | .alter | .repair => true
  | .maintain => false
theorem installationAndRepairCount :
    elevatorProduction .install = true ∧ elevatorProduction .repair = true := ⟨rfl, rfl⟩
example : elevatorProduction .manufacture = true := rfl
example : elevatorProduction .maintain = false := rfl
```

</details>

### [滨州市社会心理服务条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b)

索引公布日 2023-10-07，施行日 2024-01-01。

> 第二十条　市、县（市、区）相关部门、单位应当加强对老年人、儿童、残疾人等社会弱势群体和羁押服刑人员、社区矫正对象、刑满释放人员、强制隔离戒毒人员等特殊群体的社会心理服务工作，密切关注弱势群体和特殊群体的心理状态，做好服务管理工作。

[第 20 条 · 重点群体的社会心理服务管理 · 查看 Lean 形式化](滨州市社会心理服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点群体的社会心理服务管理。有关部门和单位对条文明示的群体承担加强服务、关注心理状态和做好服务管理的职责。 -/
inductive ServicePopulation where
  | olderAdults | children | disabledPeople | incarcerated | communityCorrections
  | releasedPrisoners | compulsoryIsolation | other
def expresslyCovered : ServicePopulation → Bool
  | .other => false
  | _ => true
def serviceDutiesMet (group : ServicePopulation) (strengthened attentive managed : Bool) : Bool :=
  !expresslyCovered group || (strengthened && attentive && managed)
theorem childrenAndCommunityCorrectionsCovered :
    expresslyCovered .children = true ∧ expresslyCovered .communityCorrections = true := ⟨rfl, rfl⟩
example : serviceDutiesMet .olderAdults true true true = true := rfl
example : serviceDutiesMet .olderAdults true false true = false := rfl
```

</details>

### [滨州市保护传承吕剧文化条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e)

索引公布日 2025-11-21。

> 第二十八条　本条例自2026年1月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [滨州市优化营商环境条例](原文/滨州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L13) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 6 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [15](滨州市优化营商环境条例.lean#L11) · [16](滨州市优化营商环境条例.lean#L51) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 20 条 · 制定文件](条文补录1601.lean#L51) · [第 21 条 · 并列义务](条文补录401.lean#L41) · [第 22 条 · 机构身份与应办事项记录](条文补录14205.lean#L10) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L16) · [26](滨州市优化营商环境条例.lean#L26) · [27](滨州市优化营商环境条例.lean#L82) · [第 28 条 · 并列四项任务](条文补录1101.lean#L52) · [第 29 条 · 并列三项任务](条文补录1101.lean#L65) · [第 30 条 · 义务](行为规范001.lean#L20) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 32 条 · 层级履行核对](条文补录4701.lean#L43) · [第 33 条 · 义务](行为规范001.lean#L24) · [第 34 条 · 并列三项任务](条文补录1101.lean#L78) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 36 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 40 条 · 同句分段核对义务与义务](条文补录14807.lean#L12) · [第 41 条 · 加强工作](条文补录1701.lean#L12) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 44 条 · 何时开始施行](条文补录14203.lean#L14) |
| [滨州市供热条例](原文/滨州市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 11 条 · 条件禁止](条文补录401.lean#L67) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 15 条 · 层级履行核对](条文补录4701.lean#L58) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L50) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 19 条 · 提前量](条文补录101.lean#L24) · [第 20 条 · 可选决策程序](条文补录3101.lean#L12) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L54) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 25 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L58) · [第 27 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L93) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 条件义务](条文补录401.lean#L106) · [第 31 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L62) · [第 34 条 · 阶段义务](条文补录501.lean#L28) · [第 35 条 · 义务](行为规范001.lean#L66) · [36](滨州市供热条例.lean#L11) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 38 条 · 义务](行为规范001.lean#L70) · [第 39 条 · 义务](行为规范001.lean#L74) · [第 40 条 · 日数余量](条文补录001.lean#L56) · [第 41 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 42 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 43 条 · 明示途径核对](条文补录2701.lean#L25) · [第 44 条 · 分句条件义务](条文补录601.lean#L53) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 46 条 · 何时开始施行](条文补录001.lean#L71) |
| [滨州市停车场管理条例](原文/滨州市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](滨州市停车场管理条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L81) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 9 条 · 普遍禁止](条文补录701.lean#L40) · [第 10 条 · 义务](行为规范001.lean#L85) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 13 条 · 主体许可行为](条文补录901.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L132) · [15](滨州市停车场管理条例.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L66) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 18 条 · 办理程度核对](条文补录2501.lean#L39) · [第 19 条 · 加强工作](条文补录1701.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L89) · [第 21 条 · 条件许可行为](条文补录901.lean#L25) · [第 22 条 · 分项义务](条文补录301.lean#L124) · [第 23 条 · 限期指令核对](条文补录2601.lean#L12) · [24](滨州市停车场管理条例.lean#L47) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 26 条 · 何时开始施行](条文补录001.lean#L84) |
| [滨州市冬枣产业发展促进条例](原文/滨州市冬枣产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L143) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L96) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L100) · [第 8 条 · 义务](行为规范001.lean#L104) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 11 条 · 并列三项任务](条文补录1101.lean#L182) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 13 条 · 会同职责核对](条文补录2801.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L108) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 并列义务](条文补录401.lean#L145) · [第 19 条 · 并列三项任务](条文补录1101.lean#L195) · [第 20 条 · 并列两项任务](条文补录1101.lean#L208) · [第 21 条 · 义务](行为规范001.lean#L112) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 23 条 · 义务](行为规范001.lean#L116) · [第 24 条 · 数量下限](条文补录101.lean#L36) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 26 条 · 并列三项任务](条文补录1101.lean#L221) · [27](滨州市冬枣产业发展促进条例.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L120) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 31 条 · 鼓励事项](条文补录1501.lean#L54) · [第 32 条 · 加强工作](条文补录1701.lean#L38) · [第 33 条 · 并列两项任务](条文补录1101.lean#L234) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 36 条 · 并列四项任务](条文补录1101.lean#L247) · [第 37 条 · 鼓励事项](条文补录1501.lean#L68) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 39 条 · 政策表述与资格](条文补录1901.lean#L111) · [第 40 条 · 义务](行为规范001.lean#L124) · [41](滨州市冬枣产业发展促进条例.lean#L32) · [第 42 条 · 义务](行为规范001.lean#L128) · [43](滨州市冬枣产业发展促进条例.lean#L45) · [第 44 条 · 义务](行为规范001.lean#L132) · [第 45 条 · 责任转致核对](条文补录3301.lean#L40) · [46](滨州市冬枣产业发展促进条例.lean#L62) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 48 条 · 何时开始施行](条文补录001.lean#L97) |
| [滨州市制定地方性法规条例](原文/滨州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 13 条 · 办理程度核对](条文补录2501.lean#L52) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 18 条 · 可选行为记录](条文补录9901.lean#L31) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 21 条 · 报告报送要求](条文补录2401.lean#L11) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 23 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 24 条 · 并列行为核对](条文补录2301.lean#L26) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 书面方式](条文补录1201.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 36 条 · 过半数](条文补录101.lean#L48) · [第 37 条 · 条件许可行为](条文补录901.lean#L51) · [第 38 条 · 条件义务](条文补录401.lean#L158) · [第 39 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 41 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 阶段义务](条文补录501.lean#L41) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 45 条 · 派员职责核对](条文补录2801.lean#L39) · [第 46 条 · 条件义务](条文补录401.lean#L171) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 48 条 · 阶段义务](条文补录501.lean#L54) · [第 49 条 · 报告报送要求](条文补录2401.lean#L24) · [50](滨州市制定地方性法规条例.lean#L13) · [第 51 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 52 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 53 条 · 过半数](条文补录101.lean#L61) · [第 54 条 · 可选决策程序](条文补录3101.lean#L82) · [第 55 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 56 条 · 可选办理方式](条文补录3101.lean#L96) · [第 57 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 59 条 · 日数余量](条文补录001.lean#L110) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 61 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 62 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 63 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 65 条 · 决定审批主体](条文补录2201.lean#L12) · [第 66 条 · 过半数](条文补录101.lean#L76) · [第 67 条 · 公示公开要求](条文补录2401.lean#L37) · [第 68 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 69 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 70 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 71 条 · 条件义务](条文补录401.lean#L184) · [第 72 条 · 及时办理](条文补录1201.lean#L39) · [第 73 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 74 条 · 义务](行为规范001.lean#L139) · [第 75 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 76 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 77 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 78 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 79 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 80 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 81 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 82 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 83 条 · 何时开始施行](条文补录14203.lean#L31) |
| [滨州市城乡规划条例](原文/滨州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 适应关系核对](条文补录2701.lean#L38) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L146) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 机构身份与应办事项记录](条文补录14806.lean#L10) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 11 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 12 条 · 编制文件](条文补录1601.lean#L129) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 16 条 · 日数余量](条文补录001.lean#L124) · [第 17 条 · 限定方式与禁止行为](条文补录14808.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L150) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 条件义务](条文补录401.lean#L223) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 23 条 · 条件义务](条文补录401.lean#L236) · [第 24 条 · 条件义务](条文补录401.lean#L249) · [第 25 条 · 日数余量](条文补录001.lean#L138) · [第 26 条 · 期限余量](数值规则.lean#L37) · [27](滨州市城乡规划条例.lean#L11) · [第 28 条 · 阶段义务](条文补录501.lean#L67) · [第 29 条 · 日数余量](条文补录001.lean#L154) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 31 条 · 分句条件义务](条文补录601.lean#L105) · [第 32 条 · 条件义务](条文补录401.lean#L262) · [第 33 条 · 及时办理](条文补录1201.lean#L52) · [第 34 条 · 日数余量](条文补录001.lean#L169) · [第 35 条 · 责任转致核对](条文补录3301.lean#L54) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 37 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L184) · [第 39 条 · 罚款区间](条文补录001.lean#L197) · [第 40 条 · 条件义务](条文补录401.lean#L275) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [43](滨州市城乡规划条例.lean#L26) · [第 44 条 · 何时开始施行](条文补录001.lean#L213) |
| [滨州市城区道路管理条例](原文/滨州市城区道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 机构身份与应办事项记录](条文补录14806.lean#L28) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 14 条 · 全部条件](条文补录001.lean#L226) · [第 15 条 · 指定主体实际经办的核对](条文补录14805.lean#L10) · [第 16 条 · 机构身份与应办事项记录](条文补录14205.lean#L28) · [第 17 条 · 禁止行为](条文补录001.lean#L241) · [第 18 条 · 分句条件义务](条文补录601.lean#L131) · [第 19 条 · 数量上限](条文补录101.lean#L90) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 禁止](行为规范001.lean#L157) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 并列行为核对](条文补录2301.lean#L40) · [24](滨州市城区道路管理条例.lean#L11) · [25](滨州市城区道路管理条例.lean#L27) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 28 条 · 适用语境与履行义务](条文补录14808.lean#L28) · [第 29 条 · 办理程度核对](条文补录2501.lean#L91) · [第 30 条 · 条件义务](条文补录401.lean#L301) · [第 31 条 · 条件义务](条文补录401.lean#L314) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 适用语境与履行义务](条文补录14808.lean#L45) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L259) · [第 36 条 · 罚款区间](条文补录001.lean#L275) · [第 37 条 · 罚款区间](条文补录001.lean#L291) · [第 38 条 · 罚款区间](条文补录001.lean#L307) · [第 39 条 · 罚款区间](条文补录001.lean#L323) · [40](滨州市城区道路管理条例.lean#L47) · [第 41 条 · 罚款区间](数值规则.lean#L51) · [第 42 条 · 赔偿和致损归属核对](条文补录14202.lean#L11) · [第 43 条 · 处分对象及认定核对](条文补录14801.lean#L11) · [第 44 条 · 何时开始施行](条文补录14203.lean#L48) |
| [滨州市城市景观风貌保护条例](原文/滨州市城市景观风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L164) · [第 10 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 12 条 · 并列公开核对](条文补录2301.lean#L54) · [第 13 条 · 直接负责事项](条文补录801.lean#L131) · [第 14 条 · 结合情形核对](条文补录2701.lean#L51) · [第 15 条 · 并列行为核对](条文补录2301.lean#L68) · [第 16 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 19 条 · 并列义务](条文补录401.lean#L327) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [第 22 条 · 规定要求核对](条文补录1401.lean#L52) · [第 23 条 · 会同办理](条文补录1201.lean#L65) · [第 24 条 · 组织职责核对](条文补录2801.lean#L65) · [第 25 条 · 层级履行核对](条文补录4701.lean#L88) · [第 26 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [29](滨州市城市景观风貌保护条例.lean#L11) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 36 条 · 责令事项核对](条文补录2601.lean#L26) · [第 37 条 · 何时开始施行](条文补录001.lean#L339) |
| [滨州市城市绿地管理条例](原文/滨州市城市绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L54) · [第 5 条 · 办理程度核对](条文补录2501.lean#L104) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 社会公开](条文补录1201.lean#L78) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 9 条 · 会同办理](条文补录1201.lean#L91) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 12 条 · 比例下限](条文补录101.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L171) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 17 条 · 阶段义务](条文补录501.lean#L119) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [19](滨州市城市绿地管理条例.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 22 条 · 条件义务](条文补录401.lean#L340) · [第 23 条 · 禁止行为](条文补录001.lean#L352) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 25 条 · 层级履行核对](条文补录4701.lean#L103) · [第 26 条 · 数量上限](条文补录101.lean#L122) · [第 27 条 · 工作日数余量](条文补录001.lean#L372) · [第 28 条 · 条件义务](条文补录401.lean#L353) · [第 29 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 30 条 · 罚款区间](数值规则.lean#L64) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 34 条 · 何时开始施行](条文补录001.lean#L385) |
| [滨州市工程建设项目并联审批管理规定](原文/滨州市工程建设项目并联审批管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L195) · [3](滨州市工程建设项目并联审批管理规定.lean#L11) · [4](滨州市工程建设项目并联审批管理规定.lean#L27) · [5](滨州市工程建设项目并联审批管理规定.lean#L44) · [6](滨州市工程建设项目并联审批管理规定.lean#L62) · [第 7 条 · 义务](行为规范001.lean#L193) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 期限余量](数值规则.lean#L94) · [第 11 条 · 条件义务](条文补录401.lean#L379) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 13 条 · 按时办理](条文补录1201.lean#L130) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [15](滨州市工程建设项目并联审批管理规定.lean#L77) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [17](滨州市工程建设项目并联审批管理规定.lean#L89) · [第 18 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 19 条 · 义务](行为规范001.lean#L197) · [第 20 条 · 义务](行为规范001.lean#L201) · [第 21 条 · 分句条件禁止](条文补录601.lean#L170) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 23 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 25 条 · 何时开始施行](条文补录001.lean#L463) |
| [滨州市文明行为促进条例](原文/滨州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L129) · [第 7 条 · 数量上限](条文补录101.lean#L142) · [第 8 条 · 明示途径核对](条文补录2701.lean#L90) · [第 9 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 11 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [12](滨州市文明行为促进条例.lean#L56) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [15](滨州市文明行为促进条例.lean#L78) · [第 16 条 · 鼓励事项](条文补录1501.lean#L110) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [18](滨州市文明行为促进条例.lean#L100) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 23 条 · 分句条件义务](条文补录601.lean#L183) · [第 24 条 · 鼓励事项](条文补录1501.lean#L124) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 26 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 28 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 30 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 31 条 · 并列五项任务](条文补录1101.lean#L273) · [第 32 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 33 条 · 加强工作](条文补录1701.lean#L51) · [第 34 条 · 加强工作](条文补录1701.lean#L64) · [35](滨州市文明行为促进条例.lean#L11) · [36](滨州市文明行为促进条例.lean#L124) · [第 37 条 · 义务](行为规范001.lean#L231) · [第 38 条 · 主体权利行使](条文补录901.lean#L64) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 40 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 41 条 · 及时办理](条文补录1201.lean#L169) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 43 条 · 罚款区间](条文补录001.lean#L577) · [第 44 条 · 罚款区间](条文补录001.lean#L592) · [第 45 条 · 罚款区间](条文补录001.lean#L605) · [第 46 条 · 罚款区间](条文补录001.lean#L618) · [第 47 条 · 罚款区间](数值规则.lean#L122) · [第 48 条 · 罚款区间](条文补录001.lean#L631) · [49](滨州市文明行为促进条例.lean#L31) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 51 条 · 何时开始施行](条文补录001.lean#L644) |
| [滨州市海岸带生态保护与利用条例](原文/滨州市海岸带生态保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L238) · [第 9 条 · 义务](行为规范001.lean#L242) · [第 10 条 · 规划方案核对](条文补录1401.lean#L104) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L97) · [14](滨州市海岸带生态保护与利用条例.lean#L53) · [第 15 条 · 完整前件与适用依据分支](条文补录14201.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L246) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L220) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [19](滨州市海岸带生态保护与利用条例.lean#L11) · [20](滨州市海岸带生态保护与利用条例.lean#L26) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 23 条 · 普遍禁止](条文补录701.lean#L92) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 27 条 · 并列两项任务](条文补录1101.lean#L286) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 30 条 · 适用语境与履行义务](条文补录14206.lean#L11) · [第 31 条 · 协调关系核对](条文补录2701.lean#L103) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 33 条 · 适用语境与履行义务](条文补录14206.lean#L28) · [第 34 条 · 义务](行为规范001.lean#L250) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 36 条 · 分句条件义务](条文补录601.lean#L196) · [第 37 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 39 条 · 罚款区间](数值规则.lean#L135) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 41 条 · 何时开始施行](条文补录14203.lean#L90) |
| [滨州市海洋牧场管理条例](原文/滨州市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [3](滨州市海洋牧场管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 支持职责核对](条文补录2801.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L257) · [第 9 条 · 并列依据核对](条文补录2301.lean#L110) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 11 条 · 并列三项任务](条文补录1101.lean#L299) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 13 条 · 分项义务](条文补录301.lean#L260) · [14](滨州市海洋牧场管理条例.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L261) · [第 16 条 · 规定要求核对](条文补录1401.lean#L130) · [第 17 条 · 办理程度核对](条文补录2501.lean#L169) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L181) · [第 20 条 · 加强工作](条文补录1701.lean#L90) · [第 21 条 · 分句条件义务](条文补录601.lean#L209) · [第 22 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 24 条 · 何时开始施行](条文补录001.lean#L657) |
| [滨州市渤海老区革命遗址遗迹保护条例](原文/滨州市渤海老区革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c) | 32 | [1](滨州市渤海老区革命遗址遗迹保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](滨州市渤海老区革命遗址遗迹保护条例.lean#L25) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 并列义务](条文补录401.lean#L405) · [第 6 条 · 并列四项任务](条文补录1101.lean#L312) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 8 条 · 鼓励事项](条文补录1501.lean#L152) · [第 9 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 10 条 · 听取职责核对](条文补录2801.lean#L104) · [第 11 条 · 征求职责核对](条文补录2801.lean#L117) · [第 12 条 · 征求职责核对](条文补录2801.lean#L130) · [第 13 条 · 普遍禁止](条文补录701.lean#L105) · [第 14 条 · 义务](行为规范001.lean#L268) · [第 15 条 · 义务](行为规范001.lean#L272) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L259) · [17](滨州市渤海老区革命遗址遗迹保护条例.lean#L42) · [第 18 条 · 分项义务](条文补录301.lean#L280) · [第 19 条 · 禁止行为](条文补录001.lean#L670) · [第 20 条 · 并列原则核对](条文补录1401.lean#L156) · [第 21 条 · 会同分工核对](条文补录4401.lean#L44) · [第 22 条 · 阶段义务](条文补录501.lean#L132) · [第 23 条 · 征求职责核对](条文补录2801.lean#L143) · [第 24 条 · 阶段义务](条文补录501.lean#L145) · [第 25 条 · 工作日数余量](条文补录001.lean#L686) · [第 26 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 27 条 · 责令事项核对](条文补录2601.lean#L40) · [第 28 条 · 罚款区间](条文补录001.lean#L699) · [第 29 条 · 罚款区间](数值规则.lean#L148) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 32 条 · 何时开始施行](条文补录001.lean#L712) |
| [滨州市电梯安全管理条例](原文/滨州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 4 条 · 职责分工事项](条文补录801.lean#L251) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 6 条 · 义务](行为规范001.lean#L279) · [7](滨州市电梯安全管理条例.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L418) · [第 9 条 · 鼓励事项](条文补录1501.lean#L166) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [11](滨州市电梯安全管理条例.lean#L25) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 日数余量](条文补录001.lean#L725) · [第 14 条 · 日数余量](条文补录001.lean#L750) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 17 条 · 义务](行为规范001.lean#L283) · [第 18 条 · 禁止行为](条文补录001.lean#L765) · [第 19 条 · 数量下限](条文补录101.lean#L170) · [第 20 条 · 任一情形](条文补录001.lean#L785) · [第 21 条 · 条件义务](条文补录401.lean#L431) · [第 22 条 · 任一情形](条文补录001.lean#L803) · [第 23 条 · 义务](行为规范001.lean#L287) · [第 24 条 · 工作日数余量](条文补录001.lean#L819) · [第 25 条 · 任一情形](条文补录001.lean#L834) · [第 26 条 · 工作日数余量](条文补录001.lean#L851) · [第 27 条 · 义务](行为规范001.lean#L291) · [第 28 条 · 阶段义务](条文补录501.lean#L171) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 30 条 · 罚款区间](条文补录001.lean#L864) · [第 31 条 · 罚款区间](条文补录001.lean#L877) · [第 32 条 · 罚款区间](条文补录001.lean#L890) · [第 33 条 · 罚款区间](数值规则.lean#L184) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [36](滨州市电梯安全管理条例.lean#L37) · [第 37 条 · 何时开始施行](条文补录001.lean#L903) |
| [滨州市社会心理服务条例](原文/滨州市社会心理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 并列两项任务](条文补录1101.lean#L325) · [第 7 条 · 鼓励事项](条文补录1501.lean#L180) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 9 条 · 义务](行为规范001.lean#L298) · [第 10 条 · 并列四项任务](条文补录1101.lean#L338) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 12 条 · 并列四项任务](条文补录1101.lean#L351) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 14 条 · 并列三项任务](条文补录1101.lean#L364) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 16 条 · 支持职责核对](条文补录2801.lean#L169) · [第 17 条 · 义务](行为规范001.lean#L302) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 19 条 · 明确事项核对](条文补录3001.lean#L25) · [20](滨州市社会心理服务条例.lean#L11) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 22 条 · 义务](行为规范001.lean#L306) · [第 23 条 · 并列两项任务](条文补录1101.lean#L377) · [第 24 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 26 条 · 何时开始施行](条文补录001.lean#L916) |
| [滨州市中小学生集中就餐饮食健康管理条例](原文/滨州市中小学生集中就餐饮食健康管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 10 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 日数余量](条文补录001.lean#L14) · [第 13 条 · 日数余量](条文补录001.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 数量下限](条文补录101.lean#L13) · [第 19 条 · 办理程度核对](条文补录2501.lean#L13) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 21 条 · 分项义务](条文补录301.lean#L33) · [第 22 条 · 义务](行为规范001.lean#L39) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 并列义务](条文补录401.lean#L28) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L43) · [第 28 条 · 责任转致核对](条文补录3301.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L43) |
| [滨州市保护传承吕剧文化条例](原文/滨州市保护传承吕剧文化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L87) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 并列义务](条文补录401.lean#L119) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L105) · [第 14 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 15 条 · 并列两项任务](条文补录1101.lean#L117) · [第 16 条 · 并列两项任务](条文补录1101.lean#L130) · [第 17 条 · 并列三项任务](条文补录1101.lean#L143) · [第 18 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 并列两项任务](条文补录1101.lean#L156) · [第 20 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 25 条 · 并列三项任务](条文补录1101.lean#L169) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [28](施行日期.lean#L1) |
| [滨州市城镇容貌和环境卫生管理条例](原文/滨州市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L159) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 周期办理](条文补录1201.lean#L104) · [第 10 条 · 日数余量](条文补录001.lean#L398) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 13 条 · 分项义务](条文补录301.lean#L175) · [第 14 条 · 标准规范核对](条文补录1401.lean#L65) · [第 15 条 · 普遍禁止](条文补录701.lean#L66) · [第 16 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 义务](行为规范001.lean#L178) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 标准规范核对](条文补录1401.lean#L78) · [第 22 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 23 条 · 条件义务](条文补录401.lean#L366) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 并列行为核对](条文补录2301.lean#L96) · [第 26 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 27 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 30 条 · 并列两项任务](条文补录1101.lean#L260) · [第 31 条 · 义务](行为规范001.lean#L182) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 34 条 · 禁止](行为规范001.lean#L186) · [第 35 条 · 组织实施主体](条文补录2201.lean#L38) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 37 条 · 组织实施主体](条文补录2201.lean#L51) · [第 38 条 · 标准规范核对](条文补录1401.lean#L91) · [第 39 条 · 禁止行为](条文补录001.lean#L412) · [第 40 条 · 周期办理](条文补录1201.lean#L117) · [第 41 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 45 条 · 罚款区间](条文补录001.lean#L429) · [第 46 条 · 罚款区间](条文补录001.lean#L450) · [第 47 条 · 罚款区间](数值规则.lean#L81) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 49 条 · 何时开始施行](条文补录14203.lean#L62) |
| [滨州市扬尘污染防治条例](原文/滨州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L211) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L208) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 8 条 · 义务](行为规范001.lean#L212) · [第 9 条 · 义务](行为规范001.lean#L216) · [第 10 条 · 义务](行为规范001.lean#L220) · [第 11 条 · 义务](行为规范001.lean#L224) · [第 12 条 · 罚款区间](条文补录001.lean#L476) · [第 13 条 · 罚款区间](条文补录001.lean#L497) · [第 14 条 · 罚款区间](条文补录001.lean#L511) · [第 15 条 · 罚款区间](条文补录001.lean#L529) · [第 16 条 · 罚款区间](条文补录001.lean#L546) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 18 条 · 罚款区间](条文补录001.lean#L560) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 20 条 · 明示途径核对](条文补录2701.lean#L77) · [第 21 条 · 罚款区间](数值规则.lean#L108) · [第 22 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 24 条 · 何时开始施行](条文补录14203.lean#L76) |
| [滨州市生活垃圾分类管理条例](原文/滨州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L300) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 阶段义务](条文补录501.lean#L158) · [第 7 条 · 主体权利行使](条文补录901.lean#L77) · [第 8 条 · 参照依据与可比性记录](条文补录14803.lean#L10) · [第 9 条 · 分句条件义务](条文补录601.lean#L222) · [第 10 条 · 禁令中的两个并列分支](条文补录11801.lean#L12) · [第 11 条 · 制度运行与推行核对](条文补录14804.lean#L11) · [第 12 条 · 罚款区间](数值规则.lean#L161) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L317) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 18 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 20 条 · 何时开始施行](条文补录14203.lean#L104) |
| [滨州市社会治理网格化服务管理条例](原文/滨州市社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 6 条 · 条件义务](条文补录401.lean#L444) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L457) · [第 10 条 · 会同办理](条文补录1201.lean#L182) · [第 11 条 · 条件义务](条文补录401.lean#L470) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 18 条 · 何时开始施行](条文补录001.lean#L929) |
| [滨州市住宅物业管理条例](原文/滨州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186350e2b541b95) | 待核 | [原文第 49 行](原文/滨州市住宅物业管理条例.md?plain=1#L49) · [节选 · 适用范围](条文节选.lean#L8) |
| [滨州市城市节约用水条例](原文/滨州市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a116c44a4ea4) | 待核 | [原文第 25 行](原文/滨州市城市节约用水条例.md?plain=1#L25) · [节选 · 适用范围](条文节选.lean#L28) |
