# 梧州市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 521 / 521 个可计条号，其中 506 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [梧州市停车场建设和管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9)

索引公布日 2018-04-15，施行日 2018-07-01。

> 第三条　本条例有关用语的含义如下：
> （一）停车场，是指提供机动车停放服务的露天或者室内场所，包括公共停车场、专用停车场和道路停车泊位。
> （二）公共停车场，是指根据规划独立或者配套建设，以及在道路以外占地设置的，为公众提供机动车停放服务的场所。
> （三）专用停车场,是指主要为本单位、本居住区提供机动车停放服务的场所。
> （四）道路停车泊位，是指依法在城市道路范围内统一施划的，为公众提供机动车临时停放服务的场所。
> （五）停车场经营者，是指向社会公众提供机动车有偿停放服务的自然人、法人和其他组织。

[第 3 条 · 停车场类型和经营者 · 查看 Lean 形式化](梧州市停车场建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场类型和经营者。区分公共停车场、专用停车场和道路停车泊位，并以面向公众的有偿机动车停放服务识别经营者。 -/
def roadParkingSpace (cityRoad legallyMarked publicTemporaryParking : Bool) : Bool :=
  cityRoad && legallyMarked && publicTemporaryParking
def publicParkingFacility (independentlyOrAncillarilyPlanned offRoadPublicFacility publicMotorParking : Bool) : Bool :=
  (independentlyOrAncillarilyPlanned || offRoadPublicFacility) && publicMotorParking
def dedicatedParkingFacility (mainlyForUnitOrResidents motorParking : Bool) : Bool :=
  mainlyForUnitOrResidents && motorParking
def parkingOperator (eligibleEntity publicMotorParking paid : Bool) : Bool :=
  eligibleEntity && publicMotorParking && paid
theorem roadSpaceAndCommercialOperator :
    roadParkingSpace true true true = true ∧ parkingOperator true true false = false := by decide
example : publicParkingFacility false true true = true := by decide
example : roadParkingSpace true false true = false := by decide
```

</details>

> 第十七条　居住区内的停车位、停车场应当首先满足业主的停车需要。
> 居住区没有停车场或者停车场不能满足业主停车需要的，经业主大会通过，可以邀请公安机关交通管理部门指导，在不影响道路安全和畅通、不占用消防通道及绿地的情况下，在居住区内业主共有的道路以及其他场地划定停车位。

[第 17 条 · 居住区新增泊位 · 查看 Lean 形式化](梧州市停车场建设和管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住区新增泊位。没有停车场或业主需求无法满足时，经业主大会通过可在共有道路和其他场地划定泊位，但不得影响道路安全畅通或占用消防通道及绿地。 -/
def residentialSpacesAllowed
    (noFacility unmetNeed ownerAssemblyApproval commonLand roadSafety roadFlow
      blocksFireLane occupiesGreenSpace : Bool) : Bool :=
  (noFacility || unmetNeed) && ownerAssemblyApproval && commonLand &&
    roadSafety && roadFlow && !blocksFireLane && !occupiesGreenSpace
theorem residentialParkingProtectsGreenSpace :
    residentialSpacesAllowed false true true true true true false true = false := by decide
example : residentialSpacesAllowed true false true true true true false false = true := by decide
example : residentialSpacesAllowed false true false true true true false false = false := by decide
```

</details>

> 第十八条　城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，由市公安机关交通管理部门提出意见，经市城乡规划、城市管理等部门同意，可以设置为停车场。

[第 18 条 · 开放式场地设置停车场 · 查看 Lean 形式化](梧州市停车场建设和管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开放式场地设置停车场。规划红线外与建筑物外缘间的非业主所有开放场地，经市交管提出意见及相关部门同意可以设停车场。 -/
def openSiteParkingAllowed
    (outsideRoadRedLine betweenLineAndBuilding openSite nonOwnerLand trafficOpinion
      planningApproved cityManagementApproved otherApprovals : Bool) : Bool :=
  outsideRoadRedLine && betweenLineAndBuilding && openSite && nonOwnerLand && trafficOpinion &&
    planningApproved && cityManagementApproved && otherApprovals
theorem openSiteNeedsDepartmentApprovals :
    openSiteParkingAllowed true true true true true true false true = false := by decide
example : openSiteParkingAllowed true true true true true true true true = true := by decide
example : openSiteParkingAllowed true true true false true true true true = false := by decide
```

</details>

> 第二十八条　违反本条例第十三条第一款规定，未按照停车场配建标准或者相关设计方案配建、增建停车场的，由市城乡规划主管部门责令改正，处违法建筑整体建设工程造价百分之五以上百分之十以下的罚款。
> 违反本条例第十三条第三款规定，擅自将已经建成或者投入使用的停车场停用或者改作他用的，由公安机关交通管理部门责令限期恢复使用，逾期不恢复的，从停用或者改作他用之日起按照每日每平方米二元处以罚款。

[第 28 条 · 违规配建及违规停用罚款 · 查看 Lean 形式化](梧州市停车场建设和管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规配建及违规停用罚款。未按标准或设计配建按整体造价百分之五至十处罚；擅自停用或改作他用且逾期未恢复，自停用或改用之日起按每日每平方米二元计算。 -/
def parkingConstructionFineValid (totalCost fine : Nat) : Bool :=
  decide (5 * totalCost ≤ 100 * fine ∧ 100 * fine ≤ 10 * totalCost)
def parkingDisuseFine (unauthorized overdue : Bool) (daysSinceDisuse area : Nat) : Nat :=
  if unauthorized && overdue then 2 * daysSinceDisuse * area else 0
theorem parkingFineBoundsAndAccrual :
    parkingConstructionFineValid 100 5 = true ∧
    parkingConstructionFineValid 100 10 = true ∧ parkingDisuseFine true true 3 10 = 60 := by decide
example : parkingConstructionFineValid 100 11 = false := by decide
example : parkingDisuseFine true false 3 10 = 0 := by decide
```

</details>

> 第三十条　违反本条例第二十五条规定，持续占用免费道路停车泊位超过四十八小时，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，由公安机关交通管理部门处一百五十元罚款，并可以将该车辆拖移至指定地点停放。

[第 30 条 · 免费道路泊位超时占用 · 查看 Lean 形式化](梧州市停车场建设和管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费道路泊位超时占用。连续占用免费道路停车泊位超过四十八小时且驾驶人不在现场或拒绝立即驶离，处一百五十元罚款并可拖移。 -/
def freeRoadParkingEnforcement (freeRoadSpace : Bool) (hours : Nat)
    (driverPresent refusesImmediateDeparture : Bool) : Bool :=
  freeRoadSpace && decide (48 < hours) && (!driverPresent || refusesImmediateDeparture)
def freeRoadParkingFine (enforceable : Bool) : Nat := if enforceable then 150 else 0
theorem freeRoadParkingFineThreshold :
    freeRoadParkingFine (freeRoadParkingEnforcement true 48 false false) = 0 ∧
    freeRoadParkingFine (freeRoadParkingEnforcement true 49 false false) = 150 := by decide
example : freeRoadParkingEnforcement true 49 true false = false := by decide
example : freeRoadParkingEnforcement true 49 true true = true := by decide
```

</details>

### [梧州市六堡茶文化保护条例](https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f)

索引公布日 2021-11-30，施行日 2022-01-01。

> 第九条　苍梧县六堡镇为六堡茶文化核心保护区。

[第 9 条 · 六堡茶文化核心保护区的行政区识别 · 查看 Lean 形式化](梧州市六堡茶文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 六堡茶文化核心保护区的行政区识别。核心保护区为苍梧县六堡镇。 -/
def isCoreProtectionArea (county town : String) : Bool :=
  county == "苍梧县" && town == "六堡镇"

theorem countyAndTownMustMatch : isCoreProtectionArea "其他县" "六堡镇" = false := by decide

example : isCoreProtectionArea "苍梧县" "六堡镇" = true := by decide
example : isCoreProtectionArea "苍梧县" "其他镇" = false := by decide
```

</details>

> 第二十条　"茶船古道"是六堡茶历史文化的独特载体。
> 市、苍梧县人民政府应当加强普查、收集、整理、保护"茶船古道"相关文化资源，依法组织评审、推荐"茶船古道"申报自然遗产、文化与自然双重遗产。

[第 20 条 · 茶船古道文化资源保护及遗产申报的政府职责 · 查看 Lean 形式化](梧州市六堡茶文化保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 茶船古道文化资源保护及遗产申报的政府职责。市及苍梧县政府承担相关资源的普查、收集、整理和保护，并依法组织遗产申报评审、推荐。 -/
def hasTeaRouteResourceDuties (government : String) : Bool :=
  government == "梧州市人民政府" || government == "苍梧县人民政府"

theorem cangwuCountyHasResourceDuties : hasTeaRouteResourceDuties "苍梧县人民政府" = true := by decide

example : hasTeaRouteResourceDuties "梧州市人民政府" = true := by decide
example : hasTeaRouteResourceDuties "其他县人民政府" = false := by decide
```

</details>

> 第二十一条　市、苍梧县人民政府应当组织水行政、生态环境等主管部门加强对"茶船古道"河道、岸线和区域环境的综合整治，构建生态良好的滨河空间。

[第 21 条 · 政府组织茶船古道环境综合整治的职责范围 · 查看 Lean 形式化](梧州市六堡茶文化保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织茶船古道环境综合整治的职责范围。市及苍梧县政府应组织有关部门加强对茶船古道河道、岸线和区域环境的综合整治。 -/
def hasTeaRouteRemediationDuty (government target : String) (teaRouteRelated : Bool) : Bool :=
  (government == "梧州市人民政府" || government == "苍梧县人民政府") &&
    teaRouteRelated && (target == "河道" || target == "岸线" || target == "区域环境")

theorem riverbankWithinRemediationScope : hasTeaRouteRemediationDuty "苍梧县人民政府" "岸线" true = true := by decide

example : hasTeaRouteRemediationDuty "梧州市人民政府" "河道" true = true := by decide
example : hasTeaRouteRemediationDuty "梧州市人民政府" "河道" false = false := by decide
```

</details>

### [梧州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710)

索引公布日 2022-10-08，施行日 2023-01-01。

> 第二条　本市行政区域内养犬行为以及相关管理活动，适用本条例。
> 军用、警用、检疫、搜救、导盲犬只，教学科研机构、动物园、专业表演团体等饲养特定用途犬只的管理，不适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。市域内的养犬及管理活动适用条例，特定用途犬只除外。 -/
def dogRulesApply (withinCity dogActivity specialPurposeExemption : Bool) : Bool :=
  withinCity && dogActivity && !specialPurposeExemption
theorem ordinaryLocalActivityCovered : dogRulesApply true true false = true := by decide
example : dogRulesApply true true true = false := by decide
example : dogRulesApply false true false = false := by decide
```

</details>

> 第六条　公安机关是养犬管理工作的行政主管部门，负责组织实施本条例，承担重点管理区养犬登记、犬只收容、建立养犬信息管理系统、管理犬只收容场所，做好禁止养犬区和重点管理区的狂犬、流浪犬控制和处置，查处违法违规养犬行为等工作。
> 农业农村主管部门负责犬只免疫、检疫、疫情监测，犬只经营市场、收容场所的防疫条件审查，犬只尸体无害化处理的监督管理等工作。
> 城市管理监督部门负责查处养犬影响市容环境卫生和违法占道行为等工作，配合查处违法携犬出户、无证养犬等行为。
> 市场监督管理部门负责从事犬只经营活动的市场主体进行登记和监督管理等工作。
> 卫生健康主管部门负责预防狂犬病的健康教育、人患狂犬病疫情监测、人用狂犬病疫苗注射、犬伤处置和狂犬病人救治等工作。
> 住房城乡建设主管部门负责监督物业服务企业、住宅小区管理单位做好本管理区域内养犬管理工作。
> 发展和改革、教育、财政、自然资源、生态环境、文化广电和旅游等有关行政主管部门在职责范围内协助做好养犬管理工作。

[第 6 条 · 登记及市容职责 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记及市容职责。公安机关负责重点管理区养犬登记，城管负责市容环境卫生和违法占道查处。 -/
inductive DogAdministrationTask where
  | keyZoneRegistration | streetOccupation | citySanitation
inductive DogAdministrationAgency where
  | publicSecurity | cityManagement
  deriving DecidableEq
def dogAdministrationAgency : DogAdministrationTask → DogAdministrationAgency
  | .keyZoneRegistration => .publicSecurity
  | .streetOccupation | .citySanitation => .cityManagement
theorem registrationAndStreetsAssigned :
    dogAdministrationAgency .keyZoneRegistration = .publicSecurity ∧
    dogAdministrationAgency .streetOccupation = .cityManagement := by decide
example : dogAdministrationAgency .citySanitation = .cityManagement := by decide
example : dogAdministrationAgency .keyZoneRegistration ≠ .cityManagement := by decide
```

</details>

> 第十七条　养犬人申请办理养犬登记，应当向公安机关提交下列材料：
> （一）养犬人身份证明；
> （二）养犬场所证明；
> （三）犬只免疫证明；
> （四）犬只近期照片。

[第 17 条 · 登记材料 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记材料。向公安机关提交身份、场所、免疫证明和近期照片。 -/
def dogRegistrationSubmission (toPolice identity premises immunizationProof recentPhoto : Bool) : Bool :=
  toPolice && identity && premises && immunizationProof && recentPhoto
theorem completeRegistrationSubmission : dogRegistrationSubmission true true true true true = true := by decide
example : dogRegistrationSubmission true true true true false = false := by decide
example : dogRegistrationSubmission false true true true true = false := by decide
```

</details>

> 第二十二条　养犬人应当遵守下列养犬规定：
> （一）禁止养犬区内，不得饲养、繁殖、经营任何犬只；
> （二）重点管理区内，个人饲养的犬只应当在居住场所内饲养，单位饲养的犬只应当圈养或者拴养，不得放任犬只自行出户；
> （三）一般管理区内，饲养危险犬只应当圈养或者拴养；
> （四）不得占用楼道、楼顶、地下车库等公共区域饲养犬只；
> （五）不得干扰他人正常生活，犬只吠叫时应当即时有效制止;
> （六）不得放任犬只恐吓他人或者驱使犬只伤害他人；
> （七）不得虐待、遗弃犬只。

[第 22 条 · 分区饲养限制 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区饲养限制。禁养区不准饲养，重点区个人在居所内饲养、单位圈养或拴养，一般区危险犬圈养或拴养。 -/
inductive DogZone where
  | prohibited | key | general
def dogKeepingInZone (zone : DogZone) (personal dwelling dangerous penned leashed : Bool) : Bool :=
  match zone with
  | .prohibited => false
  | .key => if personal then dwelling else penned || leashed
  | .general => !dangerous || penned || leashed
theorem keyZoneUnitAlternatives :
    dogKeepingInZone .key false false false true false = true ∧
    dogKeepingInZone .key false false false false true = true := by decide
example : dogKeepingInZone .general true true true false false = false := by decide
example : dogKeepingInZone .prohibited true true false true true = false := by decide
```

</details>

> 第二十五条　下列场所或者区域禁止携犬进入，场所或者区域的所有者、管理者应当设置明显标识：
> （一）禁止养犬区；
> （二）影剧院、博物馆、图书馆、美术馆、文化馆、科技馆、体育馆、档案馆、展览馆等公共场所；
> （三）除出租汽车外的公共交通工具；
> （四）商场、超市、公园、广场中明确禁止携带犬只进入的区域。
> 前款规定以外的场所或者区域的所有者、管理者可以设置明显标识，禁止携犬进入。

[第 25 条 · 携犬禁入与标识 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬禁入与标识。法定禁入场所必须设明显标识，其他场所由所有者或管理者设明显标识后禁入。 -/
def statutoryDogEntryBan (prohibitedZone culturalVenue transit taxi designatedArea : Bool) : Bool :=
  prohibitedZone || culturalVenue || (transit && !taxi) || designatedArea
def dogEntryBanned (statutory ownerOrManagerMarkedBan : Bool) : Bool :=
  statutory || ownerOrManagerMarkedBan
theorem taxiExcludedFromTransitBan : statutoryDogEntryBan false false true true false = false := by decide
example : statutoryDogEntryBan false false true false false = true := by decide
example : dogEntryBanned false true = true := by decide
```

</details>

> 第二十七条　对疑似患有狂犬病症状的犬只，养犬人、动物诊疗机构或者犬只收容场所应当采取隔离等控制措施，并立即向农业农村主管部门报告，农业农村主管部门应当按照规定立即进行处置，指导监督对确认患有狂犬病的犬只依法采取捕杀、无害化处理等措施。
> 犬只因病死亡或者死因不明的，养犬人、动物诊疗机构或者犬只收容场所应当按照动物防疫相关规定做好无害化处理。

[第 27 条 · 第一款的报告义务 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的报告义务。在第一款所列疑似情形已由外部认定时，核对养犬人、动物诊疗机构或犬只收容场所向农业农村主管部门立即报告的义务。仅涉及报告，其他处置及第二款另核。 -/
inductive LocalReporter where
  | dogKeeper | animalClinic | dogShelter | other
  deriving DecidableEq

def immediateReportRequired (suspected : Bool) (who : LocalReporter) : Bool :=
  suspected && decide (who ∈ [LocalReporter.dogKeeper, .animalClinic, .dogShelter])

def reportingBranchMet (suspected : Bool) (who : LocalReporter)
    (toAgricultureDept immediate : Bool) : Bool :=
  immediateReportRequired suspected who && toAgricultureDept && immediate

theorem reportRequiresSpecifiedRecipient (who : LocalReporter) (immediate : Bool) :
    reportingBranchMet true who false immediate = false := by simp [reportingBranchMet]
example : reportingBranchMet true .dogShelter true true = true := by decide
example : reportingBranchMet true .dogKeeper true false = false := by decide
example : immediateReportRequired false .animalClinic = false := by decide
```

</details>

> 第三十一条　市、县（市、区）人民政府应当通过组织建设、购买服务或者其他方式，设立犬只收容场所，收容处理流浪犬、遗弃犬、弃养犬。
> 鼓励和支持有条件的单位和个人依法参与犬只收容救助活动，设立犬只收容场所。
> 犬只收容场所应当符合法律、法规规定的动物防疫条件，制定工作规范，建立犬只收容档案，配备犬只免疫、检疫、医疗、尸体无害化处理等设施。

[第 31 条 · 设立收容场所 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立收容场所。市及县级政府可以经组织建设、购买服务或其他方式设立场所收容指定犬只。 -/
def dogShelterEstablished (cityOrCountyGovernment built purchased otherMethod : Bool) : Bool :=
  cityOrCountyGovernment && (built || purchased || otherMethod)
theorem shelterEstablishmentMethods :
    dogShelterEstablished true true false false = true ∧
    dogShelterEstablished true false true false = true := by decide
example : dogShelterEstablished true false false true = true := by decide
example : dogShelterEstablished true false false false = false := by decide
```

</details>

> 第三十二条　单位和个人发现流浪犬的，重点管理区内可以报告公安机关进行处理，一般管理区内可以报告乡镇人民政府、街道办事处进行处理，也可以将其送至犬只收容场所。
> 养犬人放弃饲养或者无法自行处置的犬只，应当送至犬只收容场所。
> 收容场所接收犬只，应当出具接收证明。

[第 32 条 · 报告与收容 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告与收容。发现流浪犬可直接送交收容场所，或按管理区向指定机关报告。 -/
inductive StrayDogReferral where
  | police | townshipOrSubdistrict | shelter
def strayDogReferralAllowed (zone : DogZone) (referral : StrayDogReferral) : Bool :=
  match zone, referral with
  | .key, .police | .general, .townshipOrSubdistrict | _, .shelter => true
  | _, _ => false
theorem reportingDependsOnZone :
    strayDogReferralAllowed .key .police = true ∧
    strayDogReferralAllowed .general .townshipOrSubdistrict = true := by decide
example : strayDogReferralAllowed .general .police = false := by decide
example : strayDogReferralAllowed .key .shelter = true := by decide
```

</details>

> 第三十三条　犬只收容场所处置收容的犬只，应当按照下列规定处置：
> （一）对收容救助的流浪犬，查询到养犬人的，应当通知养犬人携带有效证件在五个工作日内认领；逾期不认领的，按照放弃饲养犬只处理。
> （二）无养犬登记或者无法联系到养犬人的，应当在养犬信息管理系统等网络平台发布犬只招领公告，告知五个工作日内认领；逾期无人认领的，按照流浪犬处理。

[第 33 条 · 认领期限及逾期处置 · 查看 Lean 形式化](梧州市养犬管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认领期限及逾期处置。可联系养犬人的通知认领，其余公告认领，期限均为五个工作日。 -/
inductive UnclaimedDogDisposition where
  | claimPeriod | abandoned | stray
  deriving DecidableEq
def unclaimedDogDisposition (registered contactable : Bool) (elapsedWorkingDays : Nat) :
    UnclaimedDogDisposition :=
  if elapsedWorkingDays ≤ 5 then .claimPeriod
  else if registered && contactable then .abandoned else .stray
theorem lateClaimDisposition :
    unclaimedDogDisposition true true 6 = .abandoned ∧
    unclaimedDogDisposition true false 6 = .stray := by decide
example : unclaimedDogDisposition true true 5 = .claimPeriod := by decide
example : unclaimedDogDisposition false true 6 ≠ .abandoned := by decide
```

</details>

### [梧州市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3)

索引公布日 2021-04-09，施行日 2021-05-01。

> 第六条　市场监督管理部门是农贸市场的主管部门，负责农贸市场的综合监督管理。
> 农业农村主管部门负责农贸市场动物防疫条件的监督执法。
> 卫生健康部门负责农贸市场病媒生物预防控制的监督检查。
> 城市管理部门负责农贸市场周边市容和环境卫生的监督管理。
> 公安、自然资源、住房城乡建设、商务、应急管理、林业等部门按照各自职责，做好农贸市场监督管理工作。

[第 6 条 · 城市管理及综合监管职责 · 查看 Lean 形式化](梧州市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理及综合监管职责。市场监管主管农贸市场综合监管，城管主管市场周边市容和环境卫生。 -/
inductive MarketSupervisionTask where
  | comprehensive | surroundingAppearance | surroundingSanitation
inductive MarketSupervisionAgency where
  | marketRegulation | cityManagement
  deriving DecidableEq
def marketSupervisionAgency : MarketSupervisionTask → MarketSupervisionAgency
  | .comprehensive => .marketRegulation
  | .surroundingAppearance | .surroundingSanitation => .cityManagement
theorem marketAdministrativeResponsibility :
    marketSupervisionAgency .comprehensive = .marketRegulation ∧
    marketSupervisionAgency .surroundingAppearance = .cityManagement := by decide
example : marketSupervisionAgency .surroundingSanitation = .cityManagement := by decide
example : marketSupervisionAgency .comprehensive ≠ .cityManagement := by decide
```

</details>

> 第八条　市、县（市）人民政府在编制国土空间规划时应当科学布局，为农贸市场建设预留空间。
> 市、县（市）市场监督管理部门应当会同公安、自然资源、生态环境、住房城乡建设、农业农村、商务、应急管理、城市管理等部门，组织编制农贸市场专项规划，经本级人民政府批准后纳入国土空间规划。

[第 8 条 · 农贸市场专项规划 · 查看 Lean 形式化](梧州市农贸市场管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场专项规划。市场监督管理部门会同有关部门编制专项规划，经本级政府批准后纳入国土空间规划。 -/
def marketPlanCanBeIncorporated
    (marketRegulatorOrganized jointlyPrepared approvedAtSameLevel : Bool) : Bool :=
  marketRegulatorOrganized && jointlyPrepared && approvedAtSameLevel
theorem marketPlanRequiresSameLevelApproval : marketPlanCanBeIncorporated true true false = false := by decide
example : marketPlanCanBeIncorporated true true true = true := by decide
example : marketPlanCanBeIncorporated true false true = false := by decide
```

</details>

> 第二十条　农贸市场开办者应当履行下列管理责任：
> （一）建立健全并组织落实市场经营服务、治安、消防、环境卫生、食品安全、诚信经营、消费纠纷投诉受理等管理制度；
> （二）与场内经营者订立合同，明确市场管理、物业服务、环境卫生、食品安全、诚信经营、纠纷处理等事项；
> （三）建立经营者档案，查验经营者的营业执照、许可证件和其他有关证明文件，对自产区农民进行身份信息登记；
> （四）按照农贸市场建设标准设置商品分类经营区域和市场摊位；
> （五）在市场显著位置设置公示栏，公布农贸市场开办者和场内经营者基本信息、服务项目、收费标准、市场管理制度、食品安全、投诉举报电话等信息；
> （六）按照标准配置通风、采光、安全、给排水、供电、卫生、停车等基本设施、器材，设置相关标识，并做好维护维修工作，保持其完好有效；
> （七）按照标准配置消防设施和器材，设置消防安全标识，保持其完好有效，保障疏散通道、安全出口、消防车通道畅通；
> （八）在农贸市场出入口以及经营区域安装符合技术标准的视频安防设施，并确保正常运行，有关视频监控数据至少保存三十日；
> （九）落实农产品质量检验检测机制，依法配备检验设备和人员，有条件的可以通过购买服务，引导第三方检验检测机构入驻；
> （十）设立消费维权联络站，配备合格的公平秤，为解决消费者权益争议提供便利，协助、配合消费者权益保护机构调查调解消费者投诉；
> （十一）保持市场内通道畅通、清洁卫生、物品摆放整齐，无乱挂乱吊、无乱堆乱放、无积水外溢、无垃圾散落、无超摊（店）范围经营、无车辆乱停，保证市场环境整洁、卫生、安全、有序；
> （十二）协助有关部门依法监督管理市场，督促经营者履行法定义务，制止经营者制售假冒伪劣商品和其他违法违规行为，并报告有关部门；
> （十三）法律、法规规定的其他责任。

[第 20 条 · 消费维权联络站及公平秤 · 查看 Lean 形式化](梧州市农贸市场管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消费维权联络站及公平秤。市场开办者须设维权联络站、配合格公平秤、为争议处理提供便利并配合投诉调查调解。 -/
def marketConsumerAssistance
    (liaisonStation qualifiedScale facilitatedDisputes assistedComplaintHandling : Bool) : Bool :=
  liaisonStation && qualifiedScale && facilitatedDisputes && assistedComplaintHandling
theorem marketConsumerAssistanceDuties : marketConsumerAssistance true true true false = false := by decide
example : marketConsumerAssistance true true true true = true := by decide
example : marketConsumerAssistance true false true true = false := by decide
```

</details>

> 第二十四条　农贸市场开办者应当按照动物防疫条件的相关要求，对活禽经营实行存放区、宰杀区、售卖区分隔设置。具体设置规范由市人民政府另行制定并予公布。
> 场内经营者应当在农贸市场开办者指定的存放区、宰杀区、售卖区存放、宰杀、加工、销售活禽。

[第 24 条 · 具体设置规范发布 · 查看 Lean 形式化](梧州市农贸市场管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体设置规范发布。活禽经营分区的具体设置规范由市人民政府另行制定并公布。 -/
def marketSeparationRulesIssued (adoptedByCity separatelyAdopted publiclyIssued : Bool) : Bool :=
  adoptedByCity && separatelyAdopted && publiclyIssued
theorem marketRulesRequirePublication : marketSeparationRulesIssued true true false = false := by decide
example : marketSeparationRulesIssued true true true = true := by decide
example : marketSeparationRulesIssued false true true = false := by decide
```

</details>

> 第二十五条　农贸市场开办者应当配备专业保洁消杀人员，定时打扫清洁消毒市场，定期开展市场内病媒生物预防控制工作，将病媒生物密度控制在国家规定的标准范围内。

[第 25 条 · 保洁人员和常规清扫 · 查看 Lean 形式化](梧州市农贸市场管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保洁人员和常规清扫。市场开办者须配备专业保洁人员并定时打扫。 -/
def marketRoutineCleaning (professionalStaff scheduledSweeping : Bool) : Bool :=
  professionalStaff && scheduledSweeping
theorem marketCleaningRequiresBothMeasures : marketRoutineCleaning true false = false := by decide
example : marketRoutineCleaning true true = true := by decide
example : marketRoutineCleaning false true = false := by decide
```

</details>

> 第三十四条　对本市行政区域内除城市建成区、县（市）人民政府所在地镇建成区以外的农贸市场管理，各县（市、区）可以参照本条例执行。

[第 34 条 · 县级参照执行 · 查看 Lean 形式化](梧州市农贸市场管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级参照执行。市内城市建成区和县级政府驻地镇建成区之外，县级可参照执行。 -/
def marketRulesByReference (withinCity urbanBuiltUp countySeatBuiltUp : Bool) : Bool :=
  withinCity && !urbanBuiltUp && !countySeatBuiltUp
theorem marketAnalogyOutsideBuiltUpAreas : marketRulesByReference true false false = true := by decide
example : marketRulesByReference true false true = false := by decide
example : marketRulesByReference false false false = false := by decide
```

</details>

### [梧州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443)

索引公布日 2024-04-09，施行日 2024-05-01。

> 第三条　市容和环境卫生管理工作坚持以人民为中心，遵循统一领导、分级负责、公众参与、社会监督相结合的原则，实行科学化、精细化、智能化管理。

[第 3 条 · 市容和环境卫生管理的组织原则 · 查看 Lean 形式化](梧州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生管理的组织原则。将统一领导、分级负责、公众参与和社会监督作为组合要求。 -/
def combinesManagementPrinciples (unified tiered participation oversight : Bool) : Bool :=
  unified && tiered && participation && oversight

theorem publicParticipationRequired : combinesManagementPrinciples true true false true = false := by decide

example : combinesManagementPrinciples true true true true = true := by decide
example : combinesManagementPrinciples true true true false = false := by decide
```

</details>

> 第五十六条　因违反本条例第十七条，第十八条，第二十八条第二款，第二十九条第一项、第二项规定受到罚款处罚的，行为人可以向市容和环境卫生行政主管部门申请参加维护市容和环境卫生社会服务，经市容和环境卫生行政主管部门同意并完成相应社会服务的，可以减免罚款。

[第 56 条 · 完成社会服务后获得罚款减免的条件 · 查看 Lean 形式化](梧州市城市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完成社会服务后获得罚款减免的条件。适用罚款依据限于所列条款，且须申请、经主管部门同意并完成相应社会服务。 -/
def mayReduceFine (article paragraph item : Nat)
    (fined applied approved completed : Bool) : Bool :=
  (article == 17 || article == 18 || (article == 28 && paragraph == 2) ||
    (article == 29 && (item == 1 || item == 2))) && fined && applied && approved && completed

theorem completedServiceRequired : mayReduceFine 28 2 0 true true true false = false := by decide

example : mayReduceFine 29 0 2 true true true true = true := by decide
example : mayReduceFine 28 1 0 true true true true = false := by decide
```

</details>

### [梧州市宝石加工环境污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c)

索引公布日 2026-06-05，施行日 2026-09-01。

> 第六条　其他有关行政管理部门按照下列规定履行宝石加工环境污染防治监督管理职责：
> （一）工业和信息化部门负责对宝石产业实施行业管理；
> （二）市场监督管理部门负责对宝石加工的生产经营活动进行督促、检查，对未依法取得营业执照从事宝石经营活动的，予以查处；对宝石加工设备和设施的技术规范标准负责监督管理；
> （三）城市管理监督部门负责对从事宝石加工的单位和个人违反法律、法规规定将污水排入市政管网的行为依法查处；
> （四）公安机关负责对宝石加工过程中产生的社会生活噪声干扰他人正常生活的行为，以及阻碍执行职务的违法行为依法查处；
> （五）应急管理部门负责对宝石加工安全生产工作实施综合监督管理；
> （六）自然资源主管部门负责对居民区内擅自改变住房使用性质用于宝石加工的违法行为进行监督管理；
> （七）住房城乡建设主管部门负责对公共租赁住房、商品房屋租赁违反规定改变房屋使用性质用于宝石加工的行为进行监督管理；
> （八）电力管理部门负责对宝石加工中违法用电行为依法查处；
> （九）供水行政主管部门负责对宝石加工中违法用水行为依法查处。

[第 6 条 · 宝石加工污染防治监督中的排水职责 · 查看 Lean 形式化](梧州市宝石加工环境污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宝石加工污染防治监督中的排水职责。违反法律、法规将宝石加工污水排入市政管网的，由城市管理监督部门依法查处。 -/
def requiresCityManagementInvestigation (gemProcessing municipalDischarge unlawful : Bool) : Bool :=
  gemProcessing && municipalDischarge && unlawful

theorem unlawfulMunicipalDischargeAssigned : requiresCityManagementInvestigation true true true = true := by decide

example : requiresCityManagementInvestigation true true true = true := by decide
example : requiresCityManagementInvestigation true true false = false := by decide
```

</details>

> 第二十条　从事宝石加工的单位和个人违反法律法规规定，造成或者可能造成严重污染环境、破坏生态等后果的，生态环境主管部门和其他依法负有生态环境保护监督管理职责的部门，可以依法查封、扣押有关场所、设施、设备、工具、物品。

[第 20 条 · 生态环境部门等依法查封、扣押的授权条件 · 查看 Lean 形式化](梧州市宝石加工环境污染防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境部门等依法查封、扣押的授权条件。宝石加工单位或个人违法且已经或者可能造成严重污染、生态破坏等后果时，有法定监督职责的部门可以依法处置相关对象。 -/
def maySealOrSeize (gemProcessing unlawful actualSerious possibleSerious competent related : Bool) : Bool :=
  gemProcessing && unlawful && (actualSerious || possibleSerious) && competent && related

theorem seriousRiskCanMeetThreshold : maySealOrSeize true true false true true true = true := by decide

example : maySealOrSeize true true true false true true = true := by decide
example : maySealOrSeize true false false true true true = false := by decide
```

</details>

### [梧州市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18)

索引公布日 2019-10-10，施行日 2020-01-01。

> 第一条　为了加强烟花爆竹燃放管理，改善环境质量，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](梧州市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例同时规定燃放管理、环境质量与公共及人身财产安全方面的目标。 -/
def fireworksPurposeCoverage
    (dischargeManagement environmentalQuality publicSafety personalSafety propertySafety : Bool) : Bool :=
  dischargeManagement && environmentalQuality && publicSafety && personalSafety && propertySafety
theorem fireworksPurposesAreCumulative : fireworksPurposeCoverage false true false false false = false := by decide
example : fireworksPurposeCoverage true true true true true = true := by decide
example : fireworksPurposeCoverage true true true true false = false := by decide
```

</details>

> 第五条　本市下列区域禁止燃放烟花爆竹：
> 环城高速倒水互通至城东互通、城东互通至苍郁高速河步互通、河步互通至包茂高速保村互通、保村互通至倒水互通路段围合以内万秀区、长洲区、龙圩区、苍梧县的城乡区域。
> 前款规定区域以外的粤桂合作特别试验区广西片区主体区、县级人民政府所在地镇建成区。
> 市、县（市、区）人民政府可以根据烟花爆竹燃放管理的需要，调整本辖区内禁止燃放烟花爆竹的区域，并向社会公布。

[第 5 条 · 禁放区域及调整公告 · 查看 Lean 形式化](梧州市烟花爆竹燃放管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域及调整公告。围合指定辖区、特定试验区主体区、县级政府驻地镇建成区受区域禁放规则约束，市县级政府可按需要调整并公布。 -/
def statutoryFireworksZone
    (insideCircuit namedJurisdiction cooperationCore countySeatBuiltUp : Bool) : Bool :=
  (insideCircuit && namedJurisdiction) || (!insideCircuit && (cooperationCore || countySeatBuiltUp)) ||
    (insideCircuit && !namedJurisdiction && (cooperationCore || countySeatBuiltUp))
def fireworksZoneAdjustment (localJurisdiction managementNeed published : Bool) : Bool :=
  localJurisdiction && managementNeed && published
theorem zoneAdjustmentNeedsPublication : fireworksZoneAdjustment true true false = false := by decide
example : fireworksZoneAdjustment true true true = true := by decide
example : statutoryFireworksZone false false true false = true := by decide
```

</details>

> 第六条　本条例第五条规定区域以外的下列地点，禁止燃放烟花爆竹：
> （一）国家机关、事业单位办公场所；
> （二）文物保护单位、展览馆、体育馆、博物馆、图书馆、档案馆等公共文化场所；
> （三）幼儿园、学校、医疗机构、养老机构、福利机构；
> （四）车站、码头、机场等交通枢纽，铁路线路安全保护区；
> （五）风景名胜区、公园、广场、饮用水水源保护区；
> （六）山林、草原等重点防火区；
> （七）易燃易爆物品生产、储存单位和经营场所，石油、天然气输送管道安全保护区；
> （八）架空电力线和通讯线路、有线广播线下方，输变电设施以及环境监测设施安全保护区；
> （九）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。

[第 6 条 · 区域外行政场所禁放 · 查看 Lean 形式化](梧州市烟花爆竹燃放管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域外行政场所禁放。第五条划定区域之外的机关事业单位办公场所、公共文化场所等仍适用地点禁放。 -/
def siteFireworksBan (inArticleFiveZone publicOffice publicCulture otherArticleSixSite : Bool) : Bool :=
  !inArticleFiveZone && (publicOffice || publicCulture || otherArticleSixSite)
theorem officeOutsideZoneStillProhibited : siteFireworksBan false true false false = true := by decide
example : siteFireworksBan false false false false = false := by decide
example : siteFireworksBan false false true false = true := by decide
```

</details>

> 第七条　在禁止燃放烟花爆竹的区域或者地点，市、县（市、区）公安机关应当组织设置明显的禁止燃放烟花爆竹警示标识。

[第 7 条 · 警示标识 · 查看 Lean 形式化](梧州市烟花爆竹燃放管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识。区域禁放及地点禁放均由市县级公安机关组织设置明显标识。 -/
def fireworksSignDuty (areaBan siteBan : Bool) : Bool := areaBan || siteBan
theorem signDutyForEitherBan :
    fireworksSignDuty true false = true ∧ fireworksSignDuty false true = true := by decide
example : fireworksSignDuty false false = false := by decide
example : fireworksSignDuty true true = true := by decide
```

</details>

> 第八条　在禁止燃放烟花爆竹的区域或者地点，任何单位或者个人不得经营烟花爆竹。

[第 8 条 · 禁放区域和地点的经营禁止 · 查看 Lean 形式化](梧州市烟花爆竹燃放管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域和地点的经营禁止。在禁放区域或地点经营烟花爆竹均为本条所禁。 -/
def prohibitedFireworksBusiness (doingBusiness areaBan siteBan : Bool) : Bool :=
  doingBusiness && (areaBan || siteBan)
theorem siteBanBarsSales : prohibitedFireworksBusiness true false true = true := by decide
example : prohibitedFireworksBusiness true false false = false := by decide
example : prohibitedFireworksBusiness false true false = false := by decide
```

</details>

> 第九条　在禁止燃放烟花爆竹的区域，从事婚丧喜庆、文体娱乐等事项的单位或者个人应当告知服务对象禁止燃放烟花爆竹的相关规定，不得提供烟花爆竹燃放服务。

[第 9 条 · 活动服务的告知及禁止 · 查看 Lean 形式化](梧州市烟花爆竹燃放管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动服务的告知及禁止。禁放区域内承办相关活动应告知服务对象禁放规定并不得提供燃放服务。 -/
def fireworksEventCompliance
    (prohibitedArea coveredEvent informedCustomer offeredDischarge : Bool) : Bool :=
  !(prohibitedArea && coveredEvent) || (informedCustomer && !offeredDischarge)
theorem notificationDoesNotPermitDischargeService :
    fireworksEventCompliance true true true true = false := by decide
example : fireworksEventCompliance true true true false = true := by decide
example : fireworksEventCompliance true true false false = false := by decide
```

</details>

> 第十三条　市、县（市、区）人民政府及其有关部门应当组织开展烟花爆竹燃放管理的宣传教育。
> 广播、电视、报刊、网络等媒体应当做好依法燃放烟花爆竹的公益宣传。
> 居民委员会、村民委员会、业主委员会、物业服务企业应当加强对居民、村民、业主依法燃放烟花爆竹的宣传教育。
> 未成年人的监护人应当对未成年人开展烟花爆竹燃放安全知识的教育。

[第 13 条 · 宣传教育职责 · 查看 Lean 形式化](梧州市烟花爆竹燃放管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育职责。政府及有关部门组织宣传教育，媒体开展公益宣传，基层及物业加强面向居民等主体的教育，监护人负责未成年人安全知识教育。 -/
inductive FireworksPublicityActor where
  | government | media | communityOrProperty | guardian
inductive FireworksPublicityDuty where
  | organizeEducation | publicInterestMessaging | communityEducation | educateMinors
  deriving DecidableEq
def fireworksPublicityDuty : FireworksPublicityActor → FireworksPublicityDuty
  | .government => .organizeEducation
  | .media => .publicInterestMessaging
  | .communityOrProperty => .communityEducation
  | .guardian => .educateMinors
theorem fireworksPublicityRoles :
    fireworksPublicityDuty .media = .publicInterestMessaging ∧
    fireworksPublicityDuty .guardian = .educateMinors := by decide
example : fireworksPublicityDuty .government = .organizeEducation := by decide
example : fireworksPublicityDuty .guardian ≠ .communityEducation := by decide
```

</details>

### [梧州市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35)

按索引 2026-06-05 公布版本，2026-09-01 施行。

> 第四十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](梧州市立法条例.lean#L13)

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

> 第六十四条　在常务委员会公报上刊登的地方性法规文本为标准文本。

[第 64 条 · 常务委员会公报刊登的地方性法规文本 · 查看 Lean 形式化](梧州市立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会公报刊登的地方性法规文本。地方性法规文本在常务委员会公报刊登时，适用本条的标准文本认定。 -/
def standardTextUnderArticle64 (localRegulationText inStandingCommitteeGazette : Bool) : Bool :=
  localRegulationText && inStandingCommitteeGazette

theorem standardTextUnderArticle64_iff (localRegulationText inStandingCommitteeGazette : Bool) :
    standardTextUnderArticle64 localRegulationText inStandingCommitteeGazette = true ↔
      localRegulationText = true ∧ inStandingCommitteeGazette = true := by
  cases localRegulationText <;> cases inStandingCommitteeGazette <;> decide

example : standardTextUnderArticle64 true true = true := by decide
example : standardTextUnderArticle64 true false = false := by decide
example : standardTextUnderArticle64 false true = false := by decide
```

</details>

### [梧州市红色文化遗存保护利用条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5)

索引公布日 2023-06-09，施行日 2023-07-01。

> 第三条　本条例所称红色文化遗存，是指新民主主义革命时期以来，中国共产党团结带领各族人民进行的重要历史活动的遗址、遗迹、旧址和实物。包括：
> （一）重要机构、重要会议、重要事件、重要战斗的遗址、遗迹和代表性实物；
> （二）重要人物故居、旧居、活动地、墓地及其遗物；
> （三）烈士陵园、纪念堂馆、碑亭、塔祠等纪念设施或者场所，具有重要影响的烈士的事迹发生地、故居、旧居、活动地、墓地及其遗物；
> （四）反映革命历史、革命精神的石刻、标语、手稿、口述记录以及其他重要文献资料和代表性实物；
> （五）其他与红色文化相关的具有代表性的遗址、遗迹和实物。

[第 3 条 · 红色文化遗存的历史范围及列举类型 · 查看 Lean 形式化](梧州市红色文化遗存保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化遗存的历史范围及列举类型。以历史时期和重要历史活动背景为共同前提，涵盖五类所列遗存。 -/
def qualifiesAsRedHeritage (inHistoricalPeriod relevantActivity : Bool) (listedCategory : Nat) : Bool :=
  inHistoricalPeriod && relevantActivity && decide (1 ≤ listedCategory ∧ listedCategory ≤ 5)

theorem historicalScopeRequired : qualifiesAsRedHeritage false true 2 = false := by decide

example : qualifiesAsRedHeritage true true 4 = true := by decide
example : qualifiesAsRedHeritage true true 6 = false := by decide
```

</details>

> 第十八条　市、县（市、区）人民政府可以根据红色文化遗存保护利用需要，在自愿、平等协商的基础上通过划转、购买、接受捐赠、交换、租赁等方式取得非国有红色文化遗存所有权或者使用权。

[第 18 条 · 政府取得非国有红色文化遗存权利的条件 · 查看 Lean 形式化](梧州市红色文化遗存保护利用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府取得非国有红色文化遗存权利的条件。市、县级人民政府可以基于保护利用需要，在自愿、平等协商基础上取得相应权利。 -/
def mayAcquireHeritageRight (competentGovernment needed nonState voluntary equal : Bool) : Bool :=
  competentGovernment && needed && nonState && voluntary && equal

theorem equalNegotiationRequired : mayAcquireHeritageRight true true true true false = false := by decide

example : mayAcquireHeritageRight true true true true true = true := by decide
example : mayAcquireHeritageRight true false true true true = false := by decide
```

</details>

> 第二十六条　鼓励、扶持单位和个人开展与红色文化遗存相关的文学、影视、音乐、美术等作品创作。

[第 26 条 · 相关文艺作品创作的鼓励和扶持范围 · 查看 Lean 形式化](梧州市红色文化遗存保护利用条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关文艺作品创作的鼓励和扶持范围。单位和个人创作与红色文化遗存相关的文艺作品，纳入本条鼓励扶持范围。 -/
def withinCreativeSupportScope (organization individual heritageRelated : Bool) : Bool :=
  (organization || individual) && heritageRelated

theorem heritageConnectionRequired : withinCreativeSupportScope true false false = false := by decide

example : withinCreativeSupportScope false true true = true := by decide
example : withinCreativeSupportScope false false true = false := by decide
```

</details>

> 第三十四条　违反本条例第二十条第六项规定，从事有损红色文化遗存环境和氛围的娱乐、健身以及商业活动的，保护责任人应当及时劝阻；不听劝阻的，由市、县（市、区）文化和旅游、文物、退役军人事务等有关主管部门按照职责规定给予批评教育，责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。

[第 34 条 · 有损遗存环境和氛围活动的劝阻及责令改正 · 查看 Lean 形式化](梧州市红色文化遗存保护利用条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有损遗存环境和氛围活动的劝阻及责令改正。保护责任人及时劝阻有损活动，行为人不听劝阻时，主管部门按职责给予批评教育并责令改正。 -/
def mustDiscourage (coveredActivity harmful : Bool) : Bool :=
  coveredActivity && harmful

def mustOrderCorrection (coveredActivity harmful ignoredWarning competentDepartment : Bool) : Bool :=
  mustDiscourage coveredActivity harmful && ignoredWarning && competentDepartment

theorem correctionRequiresDisregardedWarning : mustOrderCorrection true true false true = false := by decide

example : mustOrderCorrection true true true true = true := by decide
example : mustOrderCorrection true false true true = false := by decide
```

</details>

### [梧州市文化旅游发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e)

索引公布日 2025-12-01。

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [梧州市停车场建设和管理条例](原文/梧州市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](梧州市停车场建设和管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 义务](行为规范001.lean#L42) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 可选办理方式](条文补录3101.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L50) · [第 10 条 · 义务](行为规范001.lean#L54) · [第 11 条 · 义务](行为规范001.lean#L58) · [第 12 条 · 义务与禁止](条文补录601.lean#L79) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L62) · [第 15 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [17](梧州市停车场建设和管理条例.lean#L34) · [18](梧州市停车场建设和管理条例.lean#L50) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [第 20 条 · 提前量](条文补录101.lean#L57) · [第 21 条 · 分项义务](条文补录301.lean#L38) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 23 条 · 并列义务](条文补录401.lean#L28) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 26 条 · 分句条件义务](条文补录601.lean#L92) · [第 27 条 · 责任转致核对](条文补录3301.lean#L12) · [28](梧州市停车场建设和管理条例.lean#L65) · [第 29 条 · 罚款区间](数值规则.lean#L24) · [30](梧州市停车场建设和管理条例.lean#L81) · [第 31 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 32 条 · 何时开始施行](条文补录15001.lean#L14) |
| [梧州市六堡茶文化保护条例](原文/梧州市六堡茶文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L58) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 清单职责适用](条文补录2001.lean#L13) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [9](梧州市六堡茶文化保护条例.lean#L11) · [第 10 条 · 组织实施主体](条文补录2201.lean#L25) · [第 11 条 · 规划方案核对](条文补录1401.lean#L52) · [第 12 条 · 禁止行为](条文补录001.lean#L156) · [第 13 条 · 可选承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L69) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 16 条 · 公告发布主体](条文补录2201.lean#L38) · [第 17 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L12) · [20](梧州市六堡茶文化保护条例.lean#L24) · [21](梧州市六堡茶文化保护条例.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L73) · [第 23 条 · 义务](行为规范001.lean#L77) · [第 24 条 · 义务](行为规范001.lean#L81) · [第 25 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L85) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 加强工作](条文补录1701.lean#L25) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 31 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 34 条 · 法律法规转致](条文补录1001.lean#L26) · [第 35 条 · 罚款区间](数值规则.lean#L39) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 37 条 · 何时开始施行](条文补录001.lean#L173) |
| [梧州市养犬管理条例](原文/梧州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](梧州市养犬管理条例.lean#L11) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [6](梧州市养犬管理条例.lean#L23) · [第 7 条 · 协助职责核对](条文补录2801.lean#L13) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 10 条 · 社会公开](条文补录1201.lean#L26) · [第 11 条 · 日数余量](条文补录001.lean#L186) · [第 12 条 · 期限余量](数值规则.lean#L52) · [第 13 条 · 并列义务](条文补录401.lean#L41) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 全部条件](条文补录001.lean#L200) · [第 16 条 · 全部条件](条文补录001.lean#L218) · [17](梧州市养犬管理条例.lean#L48) · [第 18 条 · 工作日数余量](条文补录001.lean#L235) · [第 19 条 · 日数余量](条文补录001.lean#L249) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L92) · [22](梧州市养犬管理条例.lean#L63) · [第 23 条 · 立即办理](条文补录1201.lean#L39) · [第 24 条 · 分项义务](条文补录301.lean#L75) · [25](梧州市养犬管理条例.lean#L88) · [第 26 条 · 主体许可行为](条文补录901.lean#L12) · [27](梧州市养犬管理条例.lean#L170) · [第 28 条 · 分项义务](条文补录301.lean#L97) · [第 29 条 · 义务](行为规范001.lean#L96) · [第 30 条 · 禁止](行为规范001.lean#L100) · [31](梧州市养犬管理条例.lean#L106) · [32](梧州市养犬管理条例.lean#L121) · [33](梧州市养犬管理条例.lean#L140) · [第 34 条 · 条件义务](条文补录401.lean#L54) · [第 35 条 · 日数余量](条文补录001.lean#L267) · [第 36 条 · 法律法规转致](条文补录1001.lean#L52) · [第 37 条 · 任一情形](条文补录001.lean#L281) · [第 38 条 · 任一情形](条文补录001.lean#L298) · [第 39 条 · 任一情形](条文补录001.lean#L316) · [第 40 条 · 罚款区间](条文补录001.lean#L332) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 42 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 43 条 · 何时开始施行](条文补录001.lean#L345) |
| [梧州市农贸市场管理条例](原文/梧州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [6](梧州市农贸市场管理条例.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [8](梧州市农贸市场管理条例.lean#L34) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 10 条 · 禁止](行为规范001.lean#L107) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L111) · [第 13 条 · 标准规范核对](条文补录1401.lean#L65) · [第 14 条 · 提前量](条文补录101.lean#L68) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 17 条 · 分项义务](条文补录301.lean#L133) · [第 18 条 · 层级履行核对](条文补录4701.lean#L28) · [第 19 条 · 比例下限](条文补录101.lean#L80) · [20](梧州市农贸市场管理条例.lean#L47) · [第 21 条 · 分项义务](条文补录301.lean#L153) · [第 22 条 · 规定要求核对](条文补录1401.lean#L78) · [第 23 条 · 并列行为核对](条文补录2301.lean#L12) · [24](梧州市农贸市场管理条例.lean#L72) · [25](梧州市农贸市场管理条例.lean#L84) · [第 26 条 · 阶段义务](条文补录501.lean#L28) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 罚款区间](数值规则.lean#L66) · [第 29 条 · 罚款区间](条文补录001.lean#L358) · [第 30 条 · 罚款区间](条文补录001.lean#L372) · [第 31 条 · 罚款区间](条文补录001.lean#L385) · [第 32 条 · 罚款区间](条文补录001.lean#L399) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [34](梧州市农贸市场管理条例.lean#L95) · [第 35 条 · 何时开始施行](条文补录001.lean#L413) |
| [梧州市城市市容和环境卫生管理条例](原文/梧州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L176) · [3](梧州市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 10 条 · 主体权利行使](条文补录901.lean#L25) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L192) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 17 条 · 须事先取得批准](条文补录1301.lean#L65) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 机构身份与禁止事项记录](条文补录13401.lean#L10) · [第 20 条 · 禁止](行为规范001.lean#L122) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 标准规范核对](条文补录1401.lean#L91) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 24 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 26 条 · 须事先取得批准](条文补录1301.lean#L91) · [第 27 条 · 标准规范核对](条文补录1401.lean#L104) · [第 28 条 · 普遍禁止](条文补录701.lean#L40) · [第 29 条 · 禁止行为](条文补录001.lean#L426) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 31 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 32 条 · 规定要求核对](条文补录1401.lean#L117) · [第 33 条 · 并列义务](条文补录401.lean#L80) · [第 34 条 · 数量下限](条文补录101.lean#L93) · [第 35 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 38 条 · 分句条件禁止](条文补录601.lean#L105) · [第 39 条 · 依规办理核对](条文补录3801.lean#L12) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 41 条 · 责任转致核对](条文补录3301.lean#L26) · [第 42 条 · 罚款区间](条文补录001.lean#L444) · [第 43 条 · 罚款区间](条文补录001.lean#L457) · [第 44 条 · 罚款区间](条文补录001.lean#L471) · [第 45 条 · 罚款区间](条文补录001.lean#L485) · [第 46 条 · 罚款区间](条文补录001.lean#L498) · [第 47 条 · 罚款区间](条文补录001.lean#L514) · [第 48 条 · 罚款区间](条文补录001.lean#L527) · [第 49 条 · 罚款区间](条文补录001.lean#L540) · [第 50 条 · 罚款区间](条文补录001.lean#L553) · [第 51 条 · 罚款区间](条文补录001.lean#L566) · [第 52 条 · 罚款区间](条文补录001.lean#L579) · [第 53 条 · 罚款区间](数值规则.lean#L79) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 55 条 · 罚款区间](条文补录001.lean#L592) · [56](梧州市城市市容和环境卫生管理条例.lean#L24) · [第 57 条 · 何时开始施行](条文补录001.lean#L605) |
| [梧州市宝石加工环境污染防治条例](原文/梧州市宝石加工环境污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L210) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](梧州市宝石加工环境污染防治条例.lean#L11) · [第 7 条 · 规定要求核对](条文补录1401.lean#L130) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 11 条 · 规划方案核对](条文补录1401.lean#L143) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 17 条 · 义务与禁止](条文补录601.lean#L118) · [第 18 条 · 明示途径核对](条文补录2701.lean#L25) · [第 19 条 · 如实提供](条文补录1201.lean#L78) · [20](梧州市宝石加工环境污染防治条例.lean#L33) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 22 条 · 责任转致核对](条文补录3301.lean#L40) · [第 23 条 · 罚款上限](条文补录101.lean#L104) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 何时开始施行](条文补录14201.lean#L14) |
| [梧州市烟花爆竹燃放管理条例](原文/梧州市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18) | 21 | [1](梧州市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L260) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [5](梧州市烟花爆竹燃放管理条例.lean#L23) · [6](梧州市烟花爆竹燃放管理条例.lean#L41) · [7](梧州市烟花爆竹燃放管理条例.lean#L61) · [8](梧州市烟花爆竹燃放管理条例.lean#L72) · [9](梧州市烟花爆竹燃放管理条例.lean#L83) · [第 10 条 · 分句条件义务](条文补录601.lean#L131) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 分句条件义务](条文补录601.lean#L144) · [13](梧州市烟花爆竹燃放管理条例.lean#L96) · [第 14 条 · 及时办理](条文补录1201.lean#L143) · [第 15 条 · 法律法规转致](条文补录1001.lean#L104) · [第 16 条 · 罚款区间](条文补录001.lean#L631) · [第 17 条 · 罚款区间](条文补录001.lean#L644) · [第 18 条 · 罚款区间](数值规则.lean#L92) · [第 19 条 · 罚款区间](条文补录001.lean#L657) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 21 条 · 何时开始施行](条文补录15001.lean#L28) |
| [梧州市立法条例](原文/梧州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 义务](行为规范001.lean#L136) · [第 5 条 · 及时办理](条文补录1201.lean#L169) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L54) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L140) · [第 12 条 · 办理管理主体](条文补录2201.lean#L51) · [第 13 条 · 明示途径核对](条文补录2701.lean#L51) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 16 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 17 条 · 分句条件义务](条文补录601.lean#L157) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L104) · [第 24 条 · 决定审批主体](条文补录2201.lean#L64) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 29 条 · 过半数](条文补录101.lean#L115) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L119) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 36 条 · 派员职责核对](条文补录2801.lean#L117) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 条件义务](条文补录401.lean#L132) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [41](梧州市立法条例.lean#L13) · [第 42 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 决定审批主体](条文补录2201.lean#L77) · [第 45 条 · 可选决策程序](条文补录3101.lean#L82) · [第 46 条 · 过半数](条文补录101.lean#L128) · [第 47 条 · 可选决策程序](条文补录3101.lean#L96) · [第 48 条 · 可选办理方式](条文补录3101.lean#L110) · [第 49 条 · 日数余量](条文补录001.lean#L718) · [第 50 条 · 条件义务](条文补录401.lean#L145) · [第 51 条 · 办理管理主体](条文补录2201.lean#L90) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 53 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 54 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 56 条 · 日数余量](条文补录001.lean#L732) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 58 条 · 日数余量](条文补录001.lean#L745) · [第 59 条 · 办理管理主体](条文补录2201.lean#L103) · [第 60 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 61 条 · 条件许可行为](条文补录901.lean#L38) · [第 62 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 63 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [64](梧州市立法条例.lean#L43) · [第 65 条 · 条件义务](条文补录401.lean#L158) · [第 66 条 · 直接负责事项](条文补录801.lean#L101) · [第 67 条 · 条件义务](条文补录401.lean#L171) · [第 68 条 · 主体许可行为](条文补录901.lean#L51) · [第 69 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 70 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 71 条 · 义务](行为规范001.lean#L144) · [第 72 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 73 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 74 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 75 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 76 条 · 加强工作](条文补录1701.lean#L90) · [第 77 条 · 何时开始施行](条文补录14201.lean#L28) |
| [梧州市红色文化遗存保护利用条例](原文/梧州市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](梧州市红色文化遗存保护利用条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 组织活动](条文补录1701.lean#L103) · [第 11 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 12 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 14 条 · 分项义务](条文补录301.lean#L316) · [第 15 条 · 条件许可行为](条文补录901.lean#L64) · [第 16 条 · 日数余量](条文补录001.lean#L758) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L170) · [18](梧州市红色文化遗存保护利用条例.lean#L29) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 20 条 · 禁止行为](条文补录001.lean#L771) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 23 条 · 鼓励事项](条文补录1501.lean#L110) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [26](梧州市红色文化遗存保护利用条例.lean#L42) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 28 条 · 鼓励事项](条文补录1501.lean#L124) · [第 29 条 · 法律法规转致](条文补录1001.lean#L143) · [第 30 条 · 罚款区间](条文补录001.lean#L794) · [第 31 条 · 罚款上限](条文补录101.lean#L141) · [第 32 条 · 罚款区间](条文补录001.lean#L807) · [第 33 条 · 罚款区间](数值规则.lean#L118) · [34](梧州市红色文化遗存保护利用条例.lean#L55) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 36 条 · 何时开始施行](条文补录001.lean#L820) |
| [梧州市中心城区绿化条例](原文/梧州市中心城区绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 社会公开](条文补录1201.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L19) · [第 9 条 · 规定要求核对](条文补录1401.lean#L13) · [第 10 条 · 分句条件义务](条文补录601.lean#L14) · [第 11 条 · 制定编制主体](条文补录2201.lean#L12) · [第 12 条 · 日数余量](条文补录001.lean#L14) · [第 13 条 · 比例下限](条文补录101.lean#L13) · [第 14 条 · 比例下限](条文补录101.lean#L26) · [第 15 条 · 禁止](行为规范001.lean#L23) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 18 条 · 数量下限](条文补录101.lean#L46) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L27) · [第 22 条 · 分句条件义务](条文补录601.lean#L40) · [第 23 条 · 期限余量](数值规则.lean#L11) · [第 24 条 · 工作日数余量](条文补录001.lean#L29) · [第 25 条 · 标准规范核对](条文补录1401.lean#L26) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 31 条 · 任一情形](条文补录001.lean#L42) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 33 条 · 日数余量](条文补录001.lean#L61) · [第 34 条 · 工作日数余量](条文补录001.lean#L77) · [第 35 条 · 条件义务](条文补录401.lean#L15) · [第 36 条 · 禁止行为](条文补录001.lean#L90) · [第 37 条 · 义务](行为规范001.lean#L27) · [第 38 条 · 义务](行为规范001.lean#L31) · [第 39 条 · 义务](行为规范001.lean#L35) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 41 条 · 限期指令核对](条文补录2601.lean#L12) · [第 42 条 · 限期指令核对](条文补录2601.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L110) · [第 44 条 · 责令事项核对](条文补录2601.lean#L40) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L123) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 49 条 · 何时开始施行](条文补录001.lean#L143) |
| [梧州市推进文明城市建设规定](原文/梧州市推进文明城市建设规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L227) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 8 条 · 统筹推进职责核对](条文补录2801.lean#L52) · [第 9 条 · 会同办理](条文补录1201.lean#L91) · [第 10 条 · 并列三项任务](条文补录1101.lean#L39) · [第 11 条 · 并列三项任务](条文补录1101.lean#L52) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 13 条 · 并列五项任务](条文补录1101.lean#L65) · [第 14 条 · 并列行为核对](条文补录2301.lean#L68) · [第 15 条 · 会同办理](条文补录1201.lean#L104) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 推动职责核对](条文补录2801.lean#L65) · [第 19 条 · 并列三项任务](条文补录1101.lean#L91) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 何时开始施行](条文补录001.lean#L618) |
| [梧州市文化旅游发展促进条例](原文/梧州市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L129) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 会同办理](条文补录1201.lean#L117) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 并列三项任务](条文补录1101.lean#L104) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [第 14 条 · 层级履行核对](条文补录4701.lean#L58) · [第 15 条 · 推动职责核对](条文补录2801.lean#L78) · [第 16 条 · 推进职责核对](条文补录2801.lean#L91) · [第 17 条 · 层级履行核对](条文补录4701.lean#L73) · [第 18 条 · 办理程度核对](条文补录2501.lean#L39) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 20 条 · 层级履行核对](条文补录4701.lean#L88) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 并列两项任务](条文补录1101.lean#L117) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 组织开展活动](条文补录1701.lean#L77) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 29 条 · 会同办理](条文补录1201.lean#L130) · [第 30 条 · 并列三项任务](条文补录1101.lean#L130) · [第 31 条 · 并列两项任务](条文补录1101.lean#L143) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [33](施行日期.lean#L1) |
| [梧州市电动车停放充电消防安全规定](原文/梧州市电动车停放充电消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 条件义务](条文补录401.lean#L106) · [第 6 条 · 分项义务](条文补录301.lean#L276) · [第 7 条 · 禁止行为](条文补录001.lean#L670) · [第 8 条 · 禁止行为](条文补录001.lean#L689) · [第 9 条 · 制定文件](条文补录1601.lean#L64) · [第 10 条 · 及时办理](条文补录1201.lean#L156) · [第 11 条 · 分项义务](条文补录301.lean#L297) · [第 12 条 · 法律法规转致](条文补录1001.lean#L130) · [第 13 条 · 罚款区间](数值规则.lean#L105) · [第 14 条 · 何时开始施行](条文补录001.lean#L705) |
| [梧州市藤县狮舞传承发展条例](原文/梧州市藤县狮舞传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L336) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 4 条 · 并列原则核对](条文补录1401.lean#L156) · [第 5 条 · 义务](行为规范001.lean#L151) · [第 6 条 · 分项义务](条文补录301.lean#L352) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L155) · [第 10 条 · 义务](行为规范001.lean#L159) · [第 11 条 · 义务](行为规范001.lean#L163) · [第 12 条 · 义务](行为规范001.lean#L167) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 15 条 · 加强工作](条文补录1701.lean#L116) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 18 条 · 鼓励支持职责核对](条文补录2801.lean#L130) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 21 条 · 并列四项任务](条文补录1101.lean#L156) · [第 22 条 · 支持事项](条文补录1501.lean#L152) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 25 条 · 何时开始施行](条文补录001.lean#L833) |
| [梧州市餐厨垃圾管理规定](原文/梧州市餐厨垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域边界与适用事项比对](条文补录14801.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L174) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 分句条件义务](条文补录601.lean#L183) · [第 7 条 · 义务](行为规范001.lean#L178) · [第 8 条 · 条件禁止](条文补录401.lean#L184) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L182) · [第 12 条 · 义务](行为规范001.lean#L186) · [第 13 条 · 法律法规转致](条文补录1001.lean#L169) · [第 14 条 · 罚款上限](条文补录101.lean#L152) · [第 15 条 · 罚款区间](数值规则.lean#L131) · [第 16 条 · 何时开始施行](条文补录001.lean#L846) |
