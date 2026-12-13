# 张家口市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 663 / 663 个可计条号，其中 646 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [张家口堡保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf)

索引公布日 2023-10-07，施行日 2023-11-01。

> 第二十条　有序开展张家口堡风貌整治导则编制工作，明确历史建筑以及现代建筑的整治措施和指导要求。
> 张家口堡内现有不符合传统风貌的建筑物、构筑物应当依法有序开展整治、改造等工作。
> 张家口堡内安装遮光篷、遮雨篷、太阳能、空调、空气源、阳光棚以及地上管线、计量装置等设施和店铺招牌、门面装修、照明灯具以及光色等，应当以相关导则为依据，符合传统审美标准，整体应与张家口堡传统风貌、氛围相协调。

[第 20 条 · 第三款所列设施与店铺外观项目 · 查看 Lean 形式化](张家口堡保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款所列设施与店铺外观项目。张家口堡内相关安装及装修须以相关导则为依据，符合传统审美标准，整体与传统风貌和氛围相协调 -/
def meetsArticle20AppearanceRequirements
    (followsGuidelines meetsTraditionalAesthetics fitsTraditionalCharacter : Bool) : Bool :=
  followsGuidelines && meetsTraditionalAesthetics && fitsTraditionalCharacter

theorem listedAppearanceProjectFailsWithMissingRequirement
    (guidelines aesthetics character : Bool)
    (missing : guidelines = false ∨ aesthetics = false ∨ character = false) :
    meetsArticle20AppearanceRequirements guidelines aesthetics character = false := by
  rcases missing with h | h | h
  all_goals simp [meetsArticle20AppearanceRequirements, h]

example : meetsArticle20AppearanceRequirements true true true = true := by decide
example : meetsArticle20AppearanceRequirements true true false = false := by decide
```

</details>

> 第二十九条　在张家口堡保护范围内禁止进行下列具有消防安全隐患的活动：
> （一）升放孔明灯、燃放烟花爆竹；
> （二）生产、经营、运输、储存非生活必需的易燃易爆物品；
> （三）未按照技术标准和规定敷设电气线路，使用超过电路设计负荷、存在消防安全隐患的电器设备；
> （四）其他影响消防安全、违反消防规定的活动。

[第 29 条 · 全文 · 查看 Lean 形式化](张家口堡保护利用条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。保护范围内禁止列举的消防隐患活动。 -/
def protectedSiteProhibition29 (insideProtectedSite skyLantern fireworks nonessentialFlammableActivity nonstandardWiring unsafeEquipment otherFireViolation : Bool) : Bool := insideProtectedSite && (skyLantern || fireworks || nonessentialFlammableActivity || nonstandardWiring || unsafeEquipment || otherFireViolation)
theorem protectedSiteProhibition29Positive : protectedSiteProhibition29 true true false false false false false = true := rfl
example : protectedSiteProhibition29 true true false false false false false = true := rfl
example : protectedSiteProhibition29 false true false false false false false = false := rfl
```

</details>

> 第三十条　张家口堡保护范围内的室外噪音应当严格按照国家环境噪声标准执行，禁止在张家口堡内使用高音设备开展经营活动。

[第 30 条 · 经营活动使用高音设备 · 查看 Lean 形式化](张家口堡保护利用条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营活动使用高音设备。在张家口堡内使用高音设备开展经营活动属于本条禁止行为 -/
def prohibitedFortBusinessNoise (insideFort usesLoudEquipment businessActivity : Bool) : Bool :=
  insideFort && usesLoudEquipment && businessActivity

theorem businessUsingLoudEquipmentProhibitedInsideFort (businessActivity : Bool) :
    prohibitedFortBusinessNoise true true businessActivity = businessActivity := by
  simp [prohibitedFortBusinessNoise]

example : prohibitedFortBusinessNoise true true true = true := by decide
example : prohibitedFortBusinessNoise true true false = false := by decide
```

</details>

### [张家口市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7)

索引公布日 2019-07-25，施行日 2020-01-01。

> 第十一条　公共场所、工作场所的室内区域以及公共交通工具内禁止吸烟。

[第 11 条 · 禁烟场所 · 查看 Lean 形式化](张家口市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所。室内公共或工作场所及公共交通工具内适用本条禁烟规则 -/
def article11ProhibitsSmoking (indoor publicPlace workplace insidePublicTransport : Bool) : Bool :=
  (indoor && (publicPlace || workplace)) || insidePublicTransport

theorem article11_prohibitsSmoking_iff (indoor publicPlace workplace insidePublicTransport : Bool) :
    article11ProhibitsSmoking indoor publicPlace workplace insidePublicTransport = true ↔
      (indoor = true ∧ (publicPlace = true ∨ workplace = true)) ∨
        insidePublicTransport = true := by
  simp [article11ProhibitsSmoking]

example : article11ProhibitsSmoking false false false true = true := by decide
example : article11ProhibitsSmoking false true true false = false := by decide
```

</details>

> 第十五条　公民在禁止吸烟场所内发现吸烟行为的，可以行使下列权利：
> （一）劝阻吸烟者停止吸烟;
> （二）要求该场所的经营者、管理者劝阻吸烟者停止吸烟;
> （三）向监督管理部门投诉举报。

[第 15 条 · 公民监督权利 · 查看 Lean 形式化](张家口市公共场所控制吸烟条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民监督权利。公民在禁烟场所发现吸烟行为时可行使条文明列的三项权利 -/
inductive Article15Right where
  | discourageSmoker
  | askOperatorOrManager
  | complainOrReportToRegulator
  deriving DecidableEq

def article15Rights (citizen smokeFreePlace observedSmoking : Bool) : List Article15Right :=
  if citizen && smokeFreePlace && observedSmoking then
    [.discourageSmoker, .askOperatorOrManager, .complainOrReportToRegulator]
  else []

theorem article15_complaintRight (citizen smokeFreePlace observedSmoking : Bool) :
    Article15Right.complainOrReportToRegulator ∈
      article15Rights citizen smokeFreePlace observedSmoking ↔
      citizen = true ∧ smokeFreePlace = true ∧ observedSmoking = true := by
  cases citizen <;> cases smokeFreePlace <;> cases observedSmoking <;> decide

example : Article15Right.askOperatorOrManager ∈ article15Rights true true true := by decide
example : Article15Right.complainOrReportToRegulator ∉ article15Rights true true false := by decide
```

</details>

### [张家口市地下水管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f)

索引公布日 2019-12-13，施行日 2020-01-01。

> 第十条　市、县级人民政府水行政主管部门依据区域地下水总量控制指标、地下水取水许可量及国家、省确定的用水定额，制定本区域和取水户的年度用水计划。
> 取用地下水的单位和个人按照实际取水量和下达的用水计划指标，依法缴纳水资源税，并向县级人民政府水行政主管部门提供取水、用水、排水、节水等方面的信息资料，不得隐瞒造假。

[第 10 条 · 第二款取水人的资料报送义务 · 查看 Lean 形式化](张家口市地下水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款取水人的资料报送义务。以存在地下水取用、四类资料和如实报送为判断要素。 -/
def reportObligationMet (withdraws extraction use discharge conservation truthful : Bool) : Bool :=
  !withdraws || (extraction && use && discharge && conservation && truthful)

theorem completeGroundwaterReport :
    reportObligationMet true true true true true true = true := by decide

example : reportObligationMet true true true true true true = true := by decide
example : reportObligationMet true true true false true true = false := by decide
example : reportObligationMet true true true true true false = false := by decide
```

</details>

> 第十八条　取用地下水的单位和个人，应当安装符合质量技术标准的取水计量设施,定期检查维修,保证设施正常运行。
> 多个用水环节的企业，应当分级安装计量设施。
> 年取水量在三万立方米以上的取用水单位和个人，应当安装地下水取水在线计量监测设施，逐步实现取用水远程监测。

[第 18 条 · 第三款在线计量监测设施安装义务 · 查看 Lean 形式化](张家口市地下水管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款在线计量监测设施安装义务。对地下水取用单位和个人应用年取水量三万立方米的含本数门槛。 -/
def onlineMeterRequired (groundwaterUser : Bool) (annualVolume : Nat) : Bool :=
  groundwaterUser && decide (30000 ≤ annualVolume)

theorem onlineMeterAtThreshold : onlineMeterRequired true 30000 = true := by decide

example : onlineMeterRequired true 29999 = false := by decide
example : onlineMeterRequired false 30001 = false := by decide
example : onlineMeterRequired true 30001 = true := by decide
```

</details>

### [张家口市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0)

索引公布日 2020-10-13，施行日 2021-01-01。

> 第十五条　在建筑物外立面或者顶部安装的太阳能板、空调外机、防盗网等设施设备，应当保持安全、整洁、美观。

[第 15 条 · 建筑外立面或顶部设备 · 查看 Lean 形式化](张家口市城市市容和环境卫生管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑外立面或顶部设备。在外立面或顶部安装的设备应当保持安全、整洁和美观。 -/
def equipmentCompliant (exteriorOrRoof safe clean visuallyOrderly : Bool) : Bool :=
  !exteriorOrRoof || (safe && clean && visuallyOrderly)

theorem equipmentCompliantRule : equipmentCompliant true false true true = false := by decide

example : equipmentCompliant true true true true = true := by decide
example : equipmentCompliant true true false true = false := by decide
```

</details>

> 第十七条　城市雕塑及其他景观设施应当保持整洁美观，出现残缺污损、色彩剥蚀等情形的，应当及时更新、修复或者清理。

[第 17 条 · 城市雕塑及其他景观设施的瑕疵处置 · 查看 Lean 形式化](张家口市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市雕塑及其他景观设施的瑕疵处置。残缺、污损或色彩剥蚀时，及时更新、修复或清理 -/
def landscapeResponse (incomplete soiled faded renewed repaired cleaned : Bool) : Bool :=
  !(incomplete || soiled || faded) || renewed || repaired || cleaned

theorem landscape_defect_requires_response (incomplete soiled faded : Bool)
    (h : (incomplete || soiled || faded) = true) :
    landscapeResponse incomplete soiled faded false false false = false := by
  simp [landscapeResponse, h]

example : landscapeResponse false true false false false true = true := by decide
example : landscapeResponse false false true false false false = false := by decide
```

</details>

> 第二十八条　利用城市道路、公共场地停放机动车、非机动车的，应当按照政府职能部门统一划定的区域进行有序停放，不得随意停放，影响市容环境。

[第 28 条 · 城市道路或公共场地上的车辆停放 · 查看 Lean 形式化](张家口市城市市容和环境卫生管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路或公共场地上的车辆停放。机动车与非机动车均应在统一划定区域内有序停放 -/
def publicParking (onRoad onPublicGround inDesignatedArea orderly : Bool) : Bool :=
  !(onRoad || onPublicGround) || (inDesignatedArea && orderly)

theorem orderly_parking_requires_designated_area (onRoad onPublicGround inDesignatedArea : Bool)
    (h : (onRoad || onPublicGround) = true) :
    publicParking onRoad onPublicGround inDesignatedArea true = inDesignatedArea := by
  simp [publicParking, h]

example : publicParking true false true true = true := by decide
example : publicParking false true false true = false := by decide
```

</details>

### [张家口市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e)

索引公布日 2018-11-23，施行日 2019-02-01。

> 第十八条　鼓励开展屋顶绿化与立体绿化，对实施屋顶绿化与立体绿化的建设项目，可按照相关规范要求计入一定比例的绿地面积。
> 城市露天停车场应当建设或者改造为林荫停车场。建设工程项目内的林荫停车场可按照相关规范要求计入一定比例的绿地面积。

[第 18 条 · 建设项目绿地面积计入 · 查看 Lean 形式化](张家口市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目绿地面积计入。符合相关规范要求时，建设项目的屋顶绿化、立体绿化或者项目内林荫停车场可以按一定比例计入绿地面积 -/
def mayCreditGreenArea (inProject meetsStandards roofGreen verticalGreen shadedParking : Bool) : Bool :=
  inProject && meetsStandards && (roofGreen || verticalGreen || shadedParking)

theorem greenAreaCreditRequiresProjectAndStandards
    (inProject meetsStandards roofGreen verticalGreen shadedParking : Bool)
    (h : mayCreditGreenArea inProject meetsStandards roofGreen verticalGreen shadedParking = true) :
    inProject = true ∧ meetsStandards = true := by
  cases inProject <;> cases meetsStandards <;> simp_all [mayCreditGreenArea]

example : mayCreditGreenArea true true false false true = true := by decide
example : mayCreditGreenArea true false true false false = false := by decide
example : mayCreditGreenArea false true false false true = false := by decide
```

</details>

> 第三十二条　违反本条例第十三条规定，城市建设工程项目附属绿化工程未能在规定期限内完工的，由县级以上人民政府城市管理综合行政执法部门责令限期完成，并处未完成绿化建设面积应投资额两倍的罚款。

[第 32 条 · 附属绿化工程逾期完工的处理 · 查看 Lean 形式化](张家口市城市绿化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 附属绿化工程逾期完工的处理。违反第十三条且超过规定期限未完工的，责令限期完成并按未完成部分应投资额两倍罚款 -/
def lateGreeningResponse (violatesArticle13 pastDeadline incomplete : Bool)
    (requiredInvestment : Nat) : Option (Bool × Nat) :=
  if violatesArticle13 && pastDeadline && incomplete then
    some (true, 2 * requiredInvestment)
  else
    none

theorem lateGreeningTriggersOrderAndDoubleFine (requiredInvestment : Nat) :
    lateGreeningResponse true true true requiredInvestment =
      some (true, requiredInvestment + requiredInvestment) := by
  simp [lateGreeningResponse, Nat.two_mul]

example : lateGreeningResponse true true true 1200 = some (true, 2400) := by decide
example : lateGreeningResponse true false true 1200 = none := by decide
example : lateGreeningResponse true true false 1200 = none := by decide
```

</details>

> 第三十五条　本条例所指就近等值，就近是指在原项目附近补建欠缺绿地，等值是指原欠缺绿地建设费用加该项目土地价值。

[第 35 条 · 全文 · 查看 Lean 形式化](张家口市城市绿化条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。在原项目附近补建欠缺绿地，等值金额为原欠缺绿地建设费用与项目土地价值之和。 -/
def isNearbyEqualValue35 (nearby : Bool) (constructionCost projectLandValue compensation : Nat) : Bool :=
  nearby && decide (compensation = constructionCost + projectLandValue)
theorem nearbyEqualValue35 : isNearbyEqualValue35 true 4 6 10 = true := by decide
example : isNearbyEqualValue35 true 4 6 10 = true := by decide
example : isNearbyEqualValue35 true 4 6 4 = false := by decide
example : isNearbyEqualValue35 false 4 6 10 = false := by decide
```

</details>

> 第三十七条　张家口市经济技术开发区依照本条例执行，张家口市察北管理区、塞北管理区参照本条例执行。

[第 37 条 · 全文 · 查看 Lean 形式化](张家口市城市绿化条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。经济技术开发区直接执行，察北管理区及塞北管理区参照执行。 -/
inductive GreeningArea37 where
  | economicDevelopment | chabei | saibei | other
inductive GreeningApplication37 where
  | direct | byReference | unspecified

def application37 : GreeningArea37 → GreeningApplication37
  | .economicDevelopment => .direct
  | .chabei | .saibei => .byReference
  | .other => .unspecified

theorem developmentZoneDirect37 : application37 .economicDevelopment = .direct := rfl
example : application37 .saibei = .byReference := rfl
example : application37 .chabei ≠ .direct := by intro h; cases h
```

</details>

### [张家口市安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4)

索引公布日 2025-10-10，施行日 2025-10-15。

> 第二条　在本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理，适用本条例。
> 有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。

[第 2 条 · 地方条例一般适用范围 · 查看 Lean 形式化](张家口市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方条例一般适用范围。在本市从事生产经营活动且相关法律法规无特别规定时，适用本条例的一般规则 -/
def localGeneralApplication (inCity businessActivity specialProvision : Bool) : Bool :=
  inCity && businessActivity && !specialProvision

theorem specialProvisionDisplacesGeneralApplication (inCity businessActivity : Bool) :
    localGeneralApplication inCity businessActivity true = false := by
  cases inCity <;> cases businessActivity <;> decide

example : localGeneralApplication true true false = true := by decide
example : localGeneralApplication false true false = false := by decide
```

</details>

> 第十七条　危险化学品应当储存在专用仓库、专用场地或者专用储存室内，并由专人负责管理。危险化学品商店内只能存放民用小包装的危险化学品。
> 生产经营单位和学校、科研院所、医疗卫生机构使用、储存危险化学品的，应当符合以下管理要求：
> （一）根据实验室类别、风险等级配备具有相应专业能力和工作经验的人员负责安全管理；
> （二）建立健全危险化学品分级分类管理、危险化学品所需相关器皿管理、实验（化验）操作穿戴个人防护用品、进出实验室（化验室）人员登记等安全管理制度；
> （三）对危险化学品的购买、储存、使用、处置等活动进行全流程监管，采取可靠的安全防护措施；
> （四）在实验室（化验室）操作岗位设置洗眼器、淋洗器等应急救援器材；
> （五）建立记录监管情况档案。

[第 17 条 · 危险化学品使用储存单位的行政建档 · 查看 Lean 形式化](张家口市安全生产条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险化学品使用储存单位的行政建档。对生产经营单位、学校、科研院所、医疗卫生机构使用或储存危险化学品时，单独建模第五项监管情况记录档案要求。 -/
def supervisionFileCompliant (coveredEntity uses stores fileEstablished : Bool) : Bool :=
  !(coveredEntity && (uses || stores)) || fileEstablished

theorem supervisionFileCompliantRule : supervisionFileCompliant true true false false = false := by decide

example : supervisionFileCompliant true true false true = true := by decide
example : supervisionFileCompliant true false true false = false := by decide
```

</details>

> 第三十条　市、县级人民政府物业管理相关部门、乡镇人民政府、街道办事处和村民委员会、居民委员会，应当在职责范围内加强对物业服务人安全管理的日常指导和监督，规范其安全管理行为，督促落实安全管理主体责任。

[第 30 条 · 物业服务行政指导与监督 · 查看 Lean 形式化](张家口市安全生产条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务行政指导与监督。列举的部门、基层政府和组织在各自职责范围内履行日常指导和监督职责 -/
inductive PropertyGuidanceActor where
  | municipalDepartment | countyDepartment | townshipGovernment | subdistrictOffice
  | villageCommittee | residentsCommittee | other
  deriving DecidableEq

def propertyGuidanceAndOversightDue (actor : PropertyGuidanceActor)
    (withinRemit : Bool) : Bool :=
  (actor != .other) && withinRemit

theorem noGuidanceOutsideRemit (actor : PropertyGuidanceActor) :
    propertyGuidanceAndOversightDue actor false = false := by
  cases actor <;> decide

example : propertyGuidanceAndOversightDue .countyDepartment true = true := by decide
example : propertyGuidanceAndOversightDue .other true = false := by decide
```

</details>

### [张家口市官厅水库湿地保护条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e)

索引公布日 2019-12-13，施行日 2020-01-01。

> 第十六条　违反本条例规定，在湿地内从事生产经营、观赏旅游、科学研究、调查观测、科普教育等活动，影响湿地生态功能或者对野生生物物种造成损害的，由怀来县人民政府有关湿地保护管理部门责令改正，并处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。\

[第 16 条 · 第十六条罚款 · 查看 Lean 形式化](张家口市官厅水库湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条罚款。违法活动影响湿地生态功能或损害野生生物物种时，按情节分别适用罚款区间 -/
def harmfulActivityFine (violatingActivity affectsFunction harmsSpecies serious : Bool)
    (yuan : Nat) : Prop :=
  violatingActivity = true ∧ (affectsFunction = true ∨ harmsSpecies = true) ∧
    (if serious then 10000 ≤ yuan ∧ yuan ≤ 30000 else 5000 ≤ yuan ∧ yuan ≤ 10000)

theorem seriousHarmFineRange {activity affects harms : Bool} {yuan : Nat}
    (h : harmfulActivityFine activity affects harms true yuan) :
    10000 ≤ yuan ∧ yuan ≤ 30000 := h.2.2

example : harmfulActivityFine true false true false 5000 := by
  unfold harmfulActivityFine
  decide

example : ¬ harmfulActivityFine true false false true 20000 := by
  unfold harmfulActivityFine
  decide
```

</details>

> 第十九条　违反本条例规定，擅自在湿地内采砂、取土的，由怀来县人民政府有关湿地保护管理部门责令限期改正、恢复原状，并处三万元以上五万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。\

[第 19 条 · 第十九条罚款 · 查看 Lean 形式化](张家口市官厅水库湿地保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条罚款。对湿地内违法擅自采砂或取土分别适用普通和严重情节罚款区间 -/
def sedimentFine (unauthorizedSand unauthorizedSoil serious : Bool) (yuan : Nat) : Prop :=
  (unauthorizedSand = true ∨ unauthorizedSoil = true) ∧
    (if serious then 100000 ≤ yuan ∧ yuan ≤ 300000 else 30000 ≤ yuan ∧ yuan ≤ 50000)

theorem sedimentFineGap {sand soil serious : Bool} {yuan : Nat}
    (aboveOrdinary : 50000 < yuan) (belowSerious : yuan < 100000) :
    ¬ sedimentFine sand soil serious yuan := by
  intro h
  cases serious with
  | false => exact (Nat.not_le_of_gt aboveOrdinary) h.2.2
  | true => exact (Nat.not_le_of_gt belowSerious) h.2.1

example : sedimentFine false true false 50000 := by
  unfold sedimentFine
  decide

example : ¬ sedimentFine true false true 99999 := by
  unfold sedimentFine
  decide
```

</details>

### [张家口市快递业条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128)

索引公布日 2025-10-10，施行日 2025-11-01。

> 第二条　本市行政区域内的快递业经营、规划、建设、服务、保障、安全及监督管理，适用本条例。
> 本条例所称快递经营活动，是指依法取得快递业务经营许可的企业，在承诺的时限内快速完成物品收寄、分拣、运输、投递等环节的寄递活动。
> 外卖配送等点到点直接送达物品的活动，不适用本条例。

[第 2 条 · 许可快递经营活动的地域适用 · 查看 Lean 形式化](张家口市快递业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可快递经营活动的地域适用。在本市由持证企业按承诺时限完成寄递流程，并排除点到点直送 -/
def coveredCourierOperation (inCity licensedCompany withinPromise courierProcess pointToPoint : Bool) : Bool :=
  inCity && licensedCompany && withinPromise && courierProcess && !pointToPoint

theorem directDeliveryExcluded (inCity licensedCompany withinPromise courierProcess : Bool) :
    coveredCourierOperation inCity licensedCompany withinPromise courierProcess true = false := by
  simp [coveredCourierOperation]

example : coveredCourierOperation true true true true false = true := by decide
example : coveredCourierOperation true false true true false = false := by decide
```

</details>

> 第二十四条　使用智能快件箱的企业或个人应当征得收件人同意，应当通过短信、APP通知等可追溯方式告知收件人提取方式、保管期限、联系渠道等相关信息，并保留告知记录。

[第 24 条 · 智能快件箱收件人同意与告知 · 查看 Lean 形式化](张家口市快递业条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智能快件箱收件人同意与告知。使用方须获同意，以可追溯方式告知提取方式、保管期限和联系渠道并保留记录 -/
def lockerNoticeComplete (consent traceable pickup retention contact recordKept : Bool) : Bool :=
  consent && traceable && pickup && retention && contact && recordKept

theorem lockerNoticeRequiresRecord (consent traceable pickup retention contact : Bool) :
    lockerNoticeComplete consent traceable pickup retention contact false = false := by
  simp [lockerNoticeComplete]

example : lockerNoticeComplete true true true true true true = true := by decide
example : lockerNoticeComplete false true true true true true = false := by decide
```

</details>

> 第四十一条　本条例自2025年11月1日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [张家口市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a)

索引公布日 2022-12-08，施行日 2022-12-20。

> 第二十二条　国家机关、企事业单位、人民团体、社会组织应当将文明行为纳入本单位职业规范要求，加强工作人员文明行为培训，积极树立行业新风，为社会提供优质产品和服务。

[第 22 条 · 职业规范与培训 · 查看 Lean 形式化](张家口市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业规范与培训。职业规范、人员培训、行业新风及服务供给分别建模。 -/
def workplaceMeasures (norms training newPractices quality : Bool) : Bool :=
  norms && training && newPractices && quality

theorem workplaceMeasuresRequireNormsAndTraining (norms training newPractices quality : Bool)
    (h : workplaceMeasures norms training newPractices quality = true) :
    norms = true ∧ training = true := by
  cases norms <;> cases training <;> simp_all [workplaceMeasures]

example : workplaceMeasures true true true true = true := by decide
example : workplaceMeasures true false true true = false := by decide
```

</details>

> 第二十三条　广播、电视、报纸、网络、手机客户端、户外广告等大众传播媒介应当宣传文明行为促进工作，刊播公益广告，宣传先进典型，加强对不文明行为的舆论监督，依法曝光不文明现象，营造全社会鼓励和促进文明行为的氛围。

[第 23 条 · 大众传媒公益宣传 · 查看 Lean 形式化](张家口市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大众传媒公益宣传。抽取宣传促进工作、刊播公益广告、宣传先进典型三项。 -/
def mediaPromotion (promotesWork publicServiceAds promotesModels : Bool) : Bool :=
  promotesWork && publicServiceAds && promotesModels

theorem missingPublicServiceAdsBlocksMediaPromotion (promotesWork promotesModels : Bool) :
    mediaPromotion promotesWork false promotesModels = false := by
  cases promotesWork <;> cases promotesModels <;> decide

example : mediaPromotion true true true = true := by decide
example : mediaPromotion true false true = false := by decide
```

</details>

### [张家口市无障碍设施建设管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104)

索引公布日 2019-07-25，施行日 2019-10-01。

> 第十条　建设无障碍设施应当遵守下列规定：
> （一）城市的主要道路、主要商业区、大型居住区的人行天桥和人行地下通道，应当按照无障碍设施工程建设标准配备无障碍设施。人行道、公共建筑和公共交通设施的地面平整、防滑，在其出入口应当设置坡道或者缘石坡道；
> （二）铺设的盲道保持连续，盲道上不得有电线杆及其拉线、地下检查井、树木、垃圾箱等障碍物，并与周边的人行天桥、人行地下通道和公共建筑、公共交通设施的无障碍设施相衔接；
> （三）公共交通车辆的停靠站设置盲文站牌的，站牌的位置、高度、内容方便视力残疾人识别；
> （四）公共服务场所设置服务台等设施的，同时设置低位服务设施；
> （五）城市的主要道路、主要商业区和大型居住区的人行横道信号灯应当设置声响提示装置；
> （六）无障碍设施按规定设置国际通用的无障碍标识，无障碍标识位置明显，内容表述清晰、规范，颜色鲜明，方便识别。

[第 10 条 · 第四项低位服务设施 · 查看 Lean 形式化](张家口市无障碍设施建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项低位服务设施。公共服务场所设置服务台等设施时须同时设置低位服务设施。 -/
def lowServiceFacilityCompliant (publicServiceVenue hasServiceCounter hasLowFacility : Bool) : Bool :=
  !(publicServiceVenue && hasServiceCounter) || hasLowFacility

theorem serviceCounterNeedsLowFacility :
    lowServiceFacilityCompliant true true false = false := by decide

example : lowServiceFacilityCompliant true true true = true := by decide
example : lowServiceFacilityCompliant true false false = true := by decide
example : lowServiceFacilityCompliant false true false = true := by decide
```

</details>

> 第十五条　对城镇已建成的不符合无障碍设施工程建设标准的道路、公共建筑、公共交通设施、居住建筑、居住区、公园、广场等，市、县级人民政府应当制定无障碍设施改造计划并组织实施。
> 无障碍设施改造由所有权人或者管理人负责。

[第 15 条 · 既有城镇设施改造 · 查看 Lean 形式化](张家口市无障碍设施建设管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有城镇设施改造。本条列举范围内的城镇已建设施不符合无障碍建设标准时，市、县级政府须规划并组织改造。 -/
def mustPlanAndOrganizeRetrofit (alreadyBuilt urban coveredByArticle meetsStandard : Bool) : Bool :=
  alreadyBuilt && urban && coveredByArticle && !meetsStandard

theorem existingUrbanSiteTriggersRetrofitPlan
    (alreadyBuilt urban coveredByArticle : Bool)
    (hBuilt : alreadyBuilt = true) (hUrban : urban = true)
    (hCovered : coveredByArticle = true) :
    mustPlanAndOrganizeRetrofit alreadyBuilt urban coveredByArticle false = true := by
  simp [mustPlanAndOrganizeRetrofit, hBuilt, hUrban, hCovered]

example : mustPlanAndOrganizeRetrofit true true true false = true := by decide
example : mustPlanAndOrganizeRetrofit true true true true = false := by decide
example : mustPlanAndOrganizeRetrofit false true true false = false := by decide
```

</details>

### [张家口市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a)

索引公布日 2022-08-03，施行日 2022-09-01。

> 第二十七条　住宅区内的停车场不能满足停车需求时，经业主大会决定，可以依法在住宅区内业主共有的道路及其他场地施划停车泊位。
> 经业主大会或其授权的物业服务企业申请，城市管理主管部门、公安机关交通管理部门应当会同消防救援机构给予施划指导。

[第 27 条 · 第一款住宅区共有场地施划泊位 · 查看 Lean 形式化](张家口市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款住宅区共有场地施划泊位。停车需求不能满足、业主大会作出决定、拟施划处属于业主共有的区内道路或其他场地且符合法律要求时，方满足本款所列条件。 -/
def residentialMarkingConditions (unmetDemand ownersDecided commonSite lawful : Bool) : Bool :=
  unmetDemand && ownersDecided && commonSite && lawful

theorem markingFailsWithoutOwnersDecision (unmetDemand commonSite lawful : Bool) :
    residentialMarkingConditions unmetDemand false commonSite lawful = false := by
  cases unmetDemand <;> rfl

example : residentialMarkingConditions true true true true = true := by decide
example : residentialMarkingConditions true true false true = false := by decide
```

</details>

> 第三十二条　市、县（区）城市管理主管部门、公安机关交通管理部门和消防救援机构依照道路临时停车泊位施划方案，根据停车设置相关规定，经公示后统一设置或者撤除道路临时停车泊位。
> 设置道路临时停车泊位，应当确保残疾人专用停车泊位数量不少于停车泊位总数的百分之二。

[第 32 条 · 第二款残疾人专用停车泊位比例 · 查看 Lean 形式化](张家口市机动车停车场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款残疾人专用停车泊位比例。专用泊位以整数计，将专用数乘以五十后与总泊位数比较，保留百分之二的下限。 -/
def accessibleBayMinimum (total accessible : Nat) : Prop :=
  total ≤ 50 * accessible

theorem exactMultipleRequiresOnePerFifty (blocks accessible : Nat) :
    accessibleBayMinimum (50 * blocks) accessible ↔ blocks ≤ accessible := by
  unfold accessibleBayMinimum
  omega

example : accessibleBayMinimum 51 2 := by unfold accessibleBayMinimum; decide
example : ¬ accessibleBayMinimum 51 1 := by unfold accessibleBayMinimum; decide
```

</details>

### [张家口市气候资源保护和开发利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a)

索引公布日 2024-12-05，施行日 2025-01-01。

> 第十七条　开发利用太阳能、风能等气候资源，开发利用单位应当严守生态保护红线，避免或者减少对生态环境的破坏。项目建设或者施工单位应当防止工程实施和开发利用对山体、植被、道路、水土、野生动植物等方面的不利影响，项目建成后应当予以生态修复。

[第 17 条 · 项目建成后的生态修复义务 · 查看 Lean 形式化](张家口市气候资源保护和开发利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目建成后的生态修复义务。气候资源开发利用工程的建设或施工单位在项目建成后应当生态修复 -/
def restorationDue (climateResourceProject isConstructionOwner isContractor completed : Bool) : Bool :=
  climateResourceProject && (isConstructionOwner || isContractor) && completed

theorem restoration_due_after_completion (isConstructionOwner isContractor : Bool)
    (responsible : isConstructionOwner = true ∨ isContractor = true) :
    restorationDue true isConstructionOwner isContractor true = true := by
  rcases responsible with h | h
  · simp [restorationDue, h]
  · simp [restorationDue, h]

example : restorationDue true false true true = true := by decide
example : restorationDue true true false false = false := by decide
```

</details>

> 第二十四条　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定处理。

[第 24 条 · 既有法律责任规定的适用 · 查看 Lean 形式化](张家口市气候资源保护和开发利用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有法律责任规定的适用。违反本条例且法律或法规已规定相应法律责任时依照该规定处理 -/
def applyExistingLiability (violatesOrdinance liabilityInLaw liabilityInRegulation : Bool) : Bool :=
  violatesOrdinance && (liabilityInLaw || liabilityInRegulation)

theorem referral_requires_existing_liability (violatesOrdinance : Bool) :
    applyExistingLiability violatesOrdinance false false = false := by
  simp [applyExistingLiability]

example : applyExistingLiability true false true = true := by decide
example : applyExistingLiability false true false = false := by decide
```

</details>

### [张家口市河道和水库管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f)

索引公布日 2020-12-08，施行日 2021-03-01。

> 第二十三条　河道清淤和加固堤防取土以及按照河道治理规划和防洪规划进行河道整治需要占用的土地，由市、县级人民政府依照相关法律、法规调剂解决。
> 因修建水库、整治河道所增加的可利用土地，属于国家所有，可以由市、县级人民政府用于移民安置和河道整治工程。

[第 23 条 · 第一款土地调剂 · 查看 Lean 形式化](张家口市河道和水库管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款土地调剂。清淤、堤防加固取土，或者同时符合河道治理规划和防洪规划的整治，如需占地，由市、县级人民政府依法调剂 -/
inductive LandUse where
  | dredging
  | embankmentBorrow
  | restoration (riverPlan floodPlan : Bool)
  | other

def needsPublicLandAdjustment (use : LandUse) (requiresLand : Bool) : Bool :=
  requiresLand && (match use with
    | .dredging | .embankmentBorrow => true
    | .restoration riverPlan floodPlan => riverPlan && floodPlan
    | .other => false)

theorem landAdjustmentConditions (requiresLand riverPlan : Bool) :
    needsPublicLandAdjustment (.restoration riverPlan false) requiresLand = false := by
  cases requiresLand <;> cases riverPlan <;> rfl

example : needsPublicLandAdjustment (.restoration true true) true = true := rfl
example : needsPublicLandAdjustment .dredging false = false := rfl
```

</details>

> 第四十条　市、县级人民政府水行政主管部门应当对依照本条例规定建设的工程设施施工情况进行监督检查。
> 组织前款工程设施竣工验收应当有水行政主管部门参加。

[第 40 条 · 工程竣工验收 · 查看 Lean 形式化](张家口市河道和水库管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程竣工验收。对依条例规定建设的工程设施组织竣工验收时，须有水行政主管部门参加 -/
def requiresWaterAuthorityAttendance (coveredFacility finalAcceptance : Bool) : Bool :=
  coveredFacility && finalAcceptance

theorem acceptanceAttendanceRequiresBoth (coveredFacility finalAcceptance : Bool) :
    requiresWaterAuthorityAttendance coveredFacility finalAcceptance = true ↔
      coveredFacility = true ∧ finalAcceptance = true := by
  cases coveredFacility <;> cases finalAcceptance <;> decide

example : requiresWaterAuthorityAttendance true true = true := rfl
example : requiresWaterAuthorityAttendance true false = false := rfl
```

</details>

### [张家口市烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第五条　各级人民政府、街道办事处和居民委员会、村民委员会，以及机关、团体、企事业单位和其他组织，应当利用广播、电视、报刊、互联网等媒体开展烟花爆竹安全管理和移风易俗的公益宣传。

[第 5 条 · 公益宣传 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益宣传。条列机关及组织应通过媒体开展涵盖安全管理和移风易俗的公益宣传。 -/
def PublicityDutySatisfied (coveredActor usesMedia safetyTopic customsTopic : Bool) : Prop :=
  coveredActor = true → usesMedia = true ∧ safetyTopic = true ∧ customsTopic = true

theorem publicityIncludesBothTopics {coveredActor usesMedia safetyTopic customsTopic : Bool}
    (covered : coveredActor = true)
    (satisfied : PublicityDutySatisfied coveredActor usesMedia safetyTopic customsTopic) :
    safetyTopic = true ∧ customsTopic = true :=
  (satisfied covered).2

example : PublicityDutySatisfied true true true true := by
  unfold PublicityDutySatisfied
  decide

example : ¬ PublicityDutySatisfied true true true false := by
  unfold PublicityDutySatisfied
  decide
```

</details>

> 第八条　鼓励单位和个人通过110报警电话等途径，举报非法生产、经营、运输、燃放烟花爆竹的行为。

[第 8 条 · 违法行为举报 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为举报。鼓励单位、个人举报非法生产、经营、运输、燃放行为。报警电话只是列举途径之一。 -/
def reportEncouraged (eligible illegalProduction illegalBusiness illegalTransport illegalUse : Bool) : Bool :=
  eligible && (illegalProduction || illegalBusiness || illegalTransport || illegalUse)

theorem reportEncouragedRule : reportEncouraged true false false true false = true := by decide

example : reportEncouraged true false false false true = true := by decide
example : reportEncouraged true false false false false = false := by decide
```

</details>

> 第九条　未经许可，任何单位和个人不得在禁止燃放烟花爆竹的区域和场所内销售烟花爆竹。

[第 9 条 · 禁放区域和场所内的销售 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域和场所内的销售。在禁放区域、场所内未获许可销售，属于本条禁止情形。 -/
def saleBarred (selling prohibitedLocation licensed : Bool) : Bool :=
  selling && prohibitedLocation && !licensed

theorem saleBarredRule : saleBarred true true true = false := by decide

example : saleBarred true true false = true := by decide
example : saleBarred true false false = false := by decide
```

</details>

> 第十一条　从事烟花爆竹批发的企业，应当向生产烟花爆竹的企业采购烟花爆竹，向从事烟花爆竹零售的经营者供应烟花爆竹。从事烟花爆竹零售的经营者，应当向从事烟花爆竹批发的企业采购烟花爆竹。
> 从事烟花爆竹批发的企业、零售经营者不得采购和销售非法生产、经营的烟花爆竹。

[第 11 条 · 批发、零售供应链 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发、零售供应链。批发企业从生产企业采购并向零售经营者供货。零售经营者从批发企业采购。批零各自不得采购或销售非法生产、经营的产品。 -/
def supplyCompliant (wholesaleFromProducer wholesaleToRetail retailFromWholesale noIllegalPurchaseOrSale : Bool) : Bool :=
  wholesaleFromProducer && wholesaleToRetail && retailFromWholesale && noIllegalPurchaseOrSale

theorem supplyCompliantRule : supplyCompliant true true true false = false := by decide

example : supplyCompliant true true true true = true := by decide
example : supplyCompliant true true false true = false := by decide
```

</details>

> 第十二条　经营的烟花爆竹，应当符合有关技术标准和本市关于准予经营的烟花爆竹规格、品种的规定。
> 本市准予经营的烟花爆竹规格、品种应当通过政府网站、新闻媒体等途径予以公布。

[第 12 条 · 经营产品及目录公开 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营产品及目录公开。经营产品须满足技术标准以及市准予经营的规格和品种规定。市准予经营的规格和品种须通过政府网站、新闻媒体等公布。 -/
def productAndPublicationCompliant (technical approvedSpecification approvedType listPublic : Bool) : Bool :=
  technical && approvedSpecification && approvedType && listPublic

theorem productAndPublicationCompliantRule : productAndPublicationCompliant false true true true = false := by decide

example : productAndPublicationCompliant true true true true = true := by decide
example : productAndPublicationCompliant true true true false = false := by decide
```

</details>

> 第十四条　烟花爆竹批发企业、零售点和临时销售网点应当遵循国家、省市有关安全管理规定，在经营场所明显位置悬挂经营许可证，并按照经营许可证的规定经营烟花爆竹。

[第 14 条 · 经营许可的展示和遵守 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可的展示和遵守。批发企业、零售点、临时网点须遵守适用管理规定，在经营场所明显位置悬挂许可证，并按证经营。 -/
def siteCompliant (rulesMet licenseDisplayed licenseTermsMet : Bool) : Bool :=
  rulesMet && licenseDisplayed && licenseTermsMet

theorem siteCompliantRule : siteCompliant true false true = false := by decide

example : siteCompliant true true true = true := by decide
example : siteCompliant false true true = false := by decide
```

</details>

> 第十五条　临时销售网点在许可的期限届满后，其经营者应当停止销售，并将未销售的烟花爆竹及时处理，不得继续储存。

[第 15 条 · 临时网点许可期满 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时网点许可期满。许可期满后须停止销售，及时处理未售物品，且不得继续储存。 -/
def temporarySiteCompliant (expired stopped timelyDisposition noContinuedStorage : Bool) : Bool :=
  !expired || (stopped && timelyDisposition && noContinuedStorage)

theorem temporarySiteCompliantRule : temporarySiteCompliant true true true false = false := by decide

example : temporarySiteCompliant true true true true = true := by decide
example : temporarySiteCompliant true false true true = false := by decide
```

</details>

> 第十七条　禁止携带烟花爆竹搭乘公共交通工具。
> 禁止邮寄、快递烟花爆竹，禁止在托运、邮寄、快递的行李、包裹和邮件中夹带烟花爆竹。

[第 17 条 · 公共交通和寄递禁令 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通和寄递禁令。禁止携带乘坐公共交通、邮寄或快递，以及在托运、邮寄和快递物品中夹带。 -/
def carriageBarred (onPublicTransport mailed courier hiddenInConsignment hiddenInMail hiddenInCourier : Bool) : Bool :=
  onPublicTransport || mailed || courier || hiddenInConsignment || hiddenInMail || hiddenInCourier

theorem carriageBarredRule : carriageBarred false false false true false false = true := by decide

example : carriageBarred false false true false false false = true := by decide
example : carriageBarred false false false false false false = false := by decide
```

</details>

> 第十八条　禁止在下列区域燃放烟花爆竹：
> （一）桥东区、桥西区、崇礼区及经开区所辖区域；
> （二）万全区、宣化区、下花园区人民政府所在地的城区；
> （三）由县级人民政府划定并公布的其他区域。

[第 18 条 · 禁放区域的类别 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域的类别。桥东、桥西、崇礼、经开区辖区，万全、宣化、下花园区政府所在地城区，以及县政府已划定并公布的其他区域，均为禁放区域。 -/
def districtProhibition (qiaodong qiaoxi chongli developmentZone wanquanSeat xuanhuaSeat xiahuayuanSeat countyDesignated published : Bool) : Bool :=
  qiaodong || qiaoxi || chongli || developmentZone || wanquanSeat || xuanhuaSeat || xiahuayuanSeat || (countyDesignated && published)

theorem districtProhibitionRule : districtProhibition false false false false false false false true false = false := by decide

example : districtProhibition false false false false false false false true true = true := by decide
example : districtProhibition false false false false false false false false true = false := by decide
```

</details>

> 第十九条　禁止在第十八条规定以外的下列区域和场所燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位保护范围和建设控制地带内；
> （三）医疗机构、养老机构、幼儿园、学校；
> （四）公共文化单位、公众娱乐场所、商场、集贸市场和其他人员密集场所；
> （五）车站、机场等交通枢纽以及铁路线路安全保护区；
> （六）易燃易爆危险物品生产、经营、储存单位及其安全距离范围内；
> （七）输变电、燃气、燃油等设施安全保护区内和架空通讯线路安全范围内；
> （八）林地、草原等重点防火区域；
> （九）法律、法规规定禁止燃放的其他区域和场所。
> 禁止燃放烟花爆竹的场所应当设置禁放警示标志，并做好安全提示和防范工作。

[第 19 条 · 第十八条以外禁放场所及标示 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条以外禁放场所及标示。第十八条以外九类区域和场所另属禁放范围。禁放场所须设置警示标志并做好提示和防范。 -/
def additionalSiteProhibition (insideArt18 offices heritage careOrEducation publicOrCrowded transport hazardous siteUtilities forestOrGrass otherByLaw : Bool) : Bool :=
  !insideArt18 && (offices || heritage || careOrEducation || publicOrCrowded || transport || hazardous || siteUtilities || forestOrGrass || otherByLaw)

theorem additionalSiteProhibitionRule : additionalSiteProhibition true true false false false false false false false false = false := by decide

example : additionalSiteProhibition false false true false false false false false false false = true := by decide
example : additionalSiteProhibition false false false false false false false false false false = false := by decide
def signageCompliant (prohibited sign notice prevention : Bool) : Bool :=
  !prohibited || (sign && notice && prevention)

example : signageCompliant true true false true = false := by decide
```

</details>

> 第二十条　重污染天气期间，禁止燃放烟花爆竹。
> 市生态环境部门应当通过新闻媒体及时发布重污染天气预警信息，并提示市民在此期间禁止燃放烟花爆竹。

[第 20 条 · 重污染天气禁放及信息发布 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气禁放及信息发布。重污染天气期间禁止燃放。市生态环境部门须通过新闻媒体及时发预警并提示期间禁放。 -/
def pollutionNoticeCompliant (heavyPollution timelyMediaWarning useBanReminder : Bool) : Bool :=
  !heavyPollution || (timelyMediaWarning && useBanReminder)

theorem pollutionNoticeCompliantRule : pollutionNoticeCompliant true true false = false := by decide

example : pollutionNoticeCompliant true true true = true := by decide
example : pollutionNoticeCompliant true false true = false := by decide
def pollutionUseBarred (heavyPollution : Bool) : Bool :=
  heavyPollution

example : pollutionUseBarred true = true := by decide
```

</details>

> 第三十一条　察北管理区、塞北管理区依照本条例执行。

[第 31 条 · 管理区适用范围 · 查看 Lean 形式化](张家口市烟花爆竹安全管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理区适用范围。察北管理区和塞北管理区依照本条例执行。 -/
inductive ManagementDistrict where
  | chabei | saibei | other
  deriving DecidableEq

def CoveredByArticle31 (district : ManagementDistrict) : Prop :=
  district = .chabei ∨ district = .saibei

theorem eitherListedDistrictApplies {district : ManagementDistrict}
    (listed : district = .chabei ∨ district = .saibei) :
    CoveredByArticle31 district :=
  listed

example : CoveredByArticle31 .saibei := by
  unfold CoveredByArticle31
  decide

example : ¬ CoveredByArticle31 .other := by
  unfold CoveredByArticle31
  decide
```

</details>

### [张家口市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4)

索引公布日 2021-06-08，施行日 2021-09-01。

> 第二十四条　一个物业管理区域内，已交付业主的专有部分达到建筑物总面积百分之五十以上的，占业主总人数百分之五以上的业主、专有部分占建筑物总面积百分之五以上的业主或者建设单位均可以向街道办事处（乡镇人民政府）提出成立业主大会的申请。
> 物业管理区域业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。

[第 24 条 · 申请成立业主大会 · 查看 Lean 形式化](张家口市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请成立业主大会。已交付面积达到五成后，三类申请人之一可以提出申请。输入为同一管理区域面积或人数折算的整数百分比。 -/
def mayApplyForOwnersAssembly (delivered applicantOwners applicantArea : Nat)
    (isDeveloper : Bool) : Bool :=
  decide (50 ≤ delivered) &&
    (decide (5 ≤ applicantOwners) || decide (5 ≤ applicantArea) || isDeveloper)

theorem deliveryBelowThresholdBlocksApplication (delivered applicantOwners applicantArea : Nat)
    (isDeveloper : Bool) (below : delivered < 50) :
    mayApplyForOwnersAssembly delivered applicantOwners applicantArea isDeveloper = false := by
  simp [mayApplyForOwnersAssembly, Nat.not_le_of_gt below]

example : mayApplyForOwnersAssembly 50 0 5 false = true := by decide
example : mayApplyForOwnersAssembly 49 5 5 true = false := by decide
example : mayApplyForOwnersAssembly 50 4 4 false = false := by decide
```

</details>

> 第四十一条　街道办事处（乡镇人民政府）负责组建物业管理委员会。物业管理委员会作为临时机构，组织业主共同决定物业管理事项，并推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。

[第 41 条 · 全文 · 查看 Lean 形式化](张家口市物业管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。街道办事处或乡镇人民政府负责组建临时物业管理委员会，由其组织业主作决定，并推动符合条件区域组建业主大会及选举业委会。 -/
def mustFormCommittee41 (streetOffice townshipGovernment : Bool) : Bool :=
  streetOffice || townshipGovernment

def mustOrganizeOwners41 (temporaryPropertyCommittee : Bool) (commonPropertyMatter : Bool) : Bool :=
  temporaryPropertyCommittee && commonPropertyMatter

def mustAdvanceElection41 (temporaryPropertyCommittee eligibleArea : Bool) : Bool :=
  temporaryPropertyCommittee && eligibleArea

theorem eligibleElectionSupport41 : mustAdvanceElection41 true true = true := rfl
example : mustAdvanceElection41 true false = false := rfl
example : mustOrganizeOwners41 true true = true := rfl
example : mustOrganizeOwners41 false true = false := rfl
example : mustFormCommittee41 false true = true := rfl
example : mustFormCommittee41 false false = false := rfl
```

</details>

> 第四十二条　有下列情形之一的，可以组建物业管理委员会：
> 不具备成立业主大会条件；
> 具备成立业主大会条件，但是确有困难未成立；
> 业主大会成立后，未能选举产生业主委员会。

[第 42 条 · 组建物业管理委员会 · 查看 Lean 形式化](张家口市物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组建物业管理委员会。组建许可适用于业主大会不具备成立条件、具备条件但确有困难未成立、或大会成立后未能选举产生业主委员会三种情形。 -/
def mayFormPropertyCommittee (eligible assemblyFormed genuineDifficulty
    ownersCommitteeElected : Bool) : Bool :=
  (!eligible && !assemblyFormed) ||
    (eligible && !assemblyFormed && genuineDifficulty) ||
    (assemblyFormed && !ownersCommitteeElected)

theorem eligibleWithoutDifficultyDoesNotQualify (elected : Bool) :
    mayFormPropertyCommittee true false false elected = false := by rfl

example : mayFormPropertyCommittee true false true false = true := by decide
example : mayFormPropertyCommittee true true false true = false := by decide
```

</details>

> 第四十八条　物业服务人不得将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人。

[第 48 条 · 全文 · 查看 Lean 形式化](张家口市物业管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。物业服务人不得整体转委托全部应提供服务，也不得拆分并转委托全部服务。 -/
def fullDelegationProhibited48 (propertyProvider allOwedServices delegationToThirdParty splitThenDelegateAll : Bool) : Bool := propertyProvider && allOwedServices && (delegationToThirdParty || splitThenDelegateAll)
theorem fullDelegationProhibited48Positive : fullDelegationProhibited48 true true false true = true := rfl
example : fullDelegationProhibited48 true true false true = true := rfl
example : fullDelegationProhibited48 true false true false = false := rfl
```

</details>

### [张家口市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd)

索引公布日 2024-12-05，施行日 2025-01-01。

> 第十八条　本市生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收、可循环利用的生活废弃物；
> （二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活废弃物；
> （三）厨余垃圾，是指易腐的、含有机质的生活废弃物；
> （四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾以外的其他生活废弃物。
> 市、县级人民政府应当根据经济社会发展水平和生活垃圾处理需要等，制定并公布具体分类目录和投放规范。

[第 18 条 · 其他垃圾类别 · 查看 Lean 形式化](张家口市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾类别。其他垃圾属于生活废弃物，并排除可回收物、有害垃圾和厨余垃圾 -/
def isOtherWaste (household recyclable harmful kitchen : Bool) : Bool :=
  household && !(recyclable || harmful || kitchen)

theorem excludedFromOtherWaste (household recyclable harmful kitchen : Bool)
    (h : (recyclable || harmful || kitchen) = true) :
    isOtherWaste household recyclable harmful kitchen = false := by
  cases household <;> cases recyclable <;> cases harmful <;> cases kitchen <;> simp_all [isOtherWaste]

example : isOtherWaste true false false false = true := by decide
example : isOtherWaste true false true false = false := by decide
```

</details>

> 第二十七条　生活垃圾处理单位应当按照国家、省和本市有关规定、标准规范和操作规程分类处理生活垃圾，并严格遵守下列规定：
> （一）建立台账记录生活垃圾的运输单位、种类、时间、数量等信息，并定期向所在地的县级人民政府生活垃圾分类主管部门备案；
> （二）对处理过程中产生的废水、废气、废渣、噪声、粉尘等采取污染防治措施，防止次生污染；
> （三）按照国家有关规定，安装使用监测设备，与所在地生态环境主管部门的监控设备联网，实时监测污染物的排放情况，并将污染排放数据实时公开；
> （四）法律、法规的其他规定。

[第 27 条 · 行政管理、备案和信息公开 · 查看 Lean 形式化](张家口市生活垃圾分类管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政管理、备案和信息公开。生活垃圾处理单位须分类处理、建立规定台账并定期备案，防止次生污染和实时公开排放数据。 -/
def processorCompliance27 (processor handlesSeparately recordedCarrier recordedKind recordedTime recordedQuantity periodicallyFiled pollutionControls realTimePublicData : Bool) : Bool := processor && handlesSeparately && recordedCarrier && recordedKind && recordedTime && recordedQuantity && periodicallyFiled && pollutionControls && realTimePublicData
theorem processorCompliance27Positive : processorCompliance27 true true true true true true true true true = true := rfl
example : processorCompliance27 true true true true true true true true true = true := rfl
example : processorCompliance27 true true true true true true false true true = false := rfl
```

</details>

> 第三十三条　鼓励社会公众对违反本条例的行为予以投诉、举报，有关部门应当公开网络、电话、信箱等投诉举报渠道，受理投诉举报。投诉举报受理和处理情况应当反馈投诉举报人。

[第 33 条 · 投诉举报反馈 · 查看 Lean 形式化](张家口市生活垃圾分类管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报反馈。投诉举报人应获知受理和处理情况 -/
def feedbackComplete (admissionReported handlingReported : Bool) : Bool :=
  admissionReported && handlingReported

theorem feedbackRequiresHandling (admissionReported : Bool) :
    feedbackComplete admissionReported false = false := by
  cases admissionReported <;> decide

example : feedbackComplete true true = true := by decide
example : feedbackComplete true false = false := by decide
```

</details>

> 第三十五条　危险废物、医疗废物、工业废物、建筑垃圾、绿化作业垃圾、农业生产废物的收集、运输和处置按照相关规定执行。

[第 35 条 · 全文 · 查看 Lean 形式化](张家口市生活垃圾分类管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举废物的收集、运输、处置依相关规定执行。 -/
def specialWasteRules35 (hazardous medical industrial building landscaping agricultural collection transport disposal : Bool) : Bool := (hazardous || medical || industrial || building || landscaping || agricultural) && (collection || transport || disposal)
theorem specialWasteRules35Positive : specialWasteRules35 false false false true false false true false false = true := rfl
example : specialWasteRules35 false false false true false false true false false = true := rfl
example : specialWasteRules35 false false false false false false true false false = false := rfl
```

</details>

### [张家口市禁牧条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6)

索引公布日 2017-09-28，施行日 2017-12-01。

> 第三条　本条例所称禁牧，是指各级人民政府在规定的期限，划定的草地、林地和湿地等区域，对放养牛、羊等草食牲畜实行全面禁止(全禁）、阶段区域禁止(休牧）、阶段区域交替禁止（轮牧）的管护措施。

[第 3 条 · 禁牧定义 · 查看 Lean 形式化](张家口市禁牧条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧定义。规定期限内、政府划定区域内的草食牲畜放养，可适用全禁、休牧或轮牧三类管护措施。 -/
def grazingControl (inPeriod designated herbivore full seasonal rotational : Bool) : Bool :=
  inPeriod && designated && herbivore && (full || seasonal || rotational)

theorem grazingControlRule : grazingControl false true true true true true = false := by decide

example : grazingControl true true true false false true = true := by decide
example : grazingControl true true true false false false = false := by decide
```

</details>

> 第十一条　在禁牧范围内禁止从事下列活动：
> (一)放养牛、羊等草食牲畜；
> (二)擅自移动或者毁坏禁牧标志、界桩、围栏等设施；
> (三）法律、法规规定禁止的其他活动。

[第 11 条 · 禁牧范围内放养草食牲畜及擅动禁牧设施 · 查看 Lean 形式化](张家口市禁牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧范围内放养草食牲畜及擅动禁牧设施。禁牧范围内，放养草食牲畜或擅自移动、毁坏禁牧设施，均属所列禁止活动。 -/
def listedGrazingBanActivity
    (inBanArea grazingHerbivorousLivestock unauthorizedFacilityInterference : Bool) : Bool :=
  inBanArea && (grazingHerbivorousLivestock || unauthorizedFacilityInterference)

theorem unauthorizedFacilityInterferenceProhibited :
    listedGrazingBanActivity true false true = true := rfl

example : listedGrazingBanActivity true true false = true := rfl
example : listedGrazingBanActivity false true true = false := rfl
```

</details>

> 第十四条　禁牧区域的养殖户应当对牛、羊等草食牲畜实施舍词圈养。
> 各级人民政府对实施舍饲圈养的养殖户应当给予政策扶持。

[第 14 条 · 禁牧区域养殖户舍饲圈养和政策扶持 · 查看 Lean 形式化](张家口市禁牧条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧区域养殖户舍饲圈养和政策扶持。以禁牧区域的养殖户为范围，区分草食牲畜圈养义务与实施圈养后的政策扶持。 -/
def mustKeepGrazingLivestockInPens
    (farmInBanArea raisesHerbivorousLivestock : Bool) : Bool :=
  farmInBanArea && raisesHerbivorousLivestock

def owesPenKeepingPolicySupport
    (farmInBanArea raisesHerbivorousLivestock implementsPenKeeping : Bool) : Bool :=
  mustKeepGrazingLivestockInPens farmInBanArea raisesHerbivorousLivestock &&
    implementsPenKeeping

theorem keepingTriggersPolicySupport (farmInBanArea raisesHerbivorousLivestock : Bool) :
    owesPenKeepingPolicySupport farmInBanArea raisesHerbivorousLivestock true =
      mustKeepGrazingLivestockInPens farmInBanArea raisesHerbivorousLivestock := by
  simp [owesPenKeepingPolicySupport]

example : owesPenKeepingPolicySupport true true true = true := rfl
example : owesPenKeepingPolicySupport true true false = false := rfl
```

</details>

> 第十七条　当事人逾期不履行行政处罚决定的，作出行政处罚决定的行政机关可以采取下列措施：
> (一)到期不缴纳罚款的，依据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》的规定加处罚款或者滞纳金；
> (二）申请人民法院强制执行。

[第 17 条 · 处罚决定逾期未履行 · 查看 Lean 形式化](张家口市禁牧条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚决定逾期未履行。作出处罚决定的机关可申请法院强制执行。逾期未缴罚款时，加处罚款或滞纳金另受援引法律约束。 -/
def courtApplication (issuer overdueNonperformance : Bool) : Bool :=
  issuer && overdueNonperformance

theorem courtApplicationRule : courtApplication true true = true := by decide

example : courtApplication true true = true := by decide
example : courtApplication false true = false := by decide
def monetaryAddition (issuer overdueUnpaidFine legalBasis : Bool) : Bool :=
  issuer && overdueUnpaidFine && legalBasis

example : monetaryAddition true true false = false := by decide
```

</details>

### [张家口市蔚县历史文化名城保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0)

索引公布日 2025-06-04，施行日 2025-07-01。

> 第十六条　在蔚县历史文化名城保护范围内进行下列活动，应当保护其传统格局、历史风貌和历史建筑；制订保护方案，并依照有关法律、法规的规定办理相关手续：
> （一）改变园林绿地、河湖水系等自然状态的活动；
> （二）在核心保护范围内进行影视摄制、举办大型群众性活动；
> （三）其他影响传统格局、历史风貌或者历史建筑的活动。

[第 16 条 · 保护范围内活动的保护方案和手续 · 查看 Lean 形式化](张家口市蔚县历史文化名城保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内活动的保护方案和手续。保护范围内改变自然状态、在核心范围内影视摄制或举办大型群众性活动，以及其他影响受保护对象的活动，须制订保护方案并依法办理手续。 -/
def protectionRequirements
    (inProtectedArea inCore changesNaturalState filming largeEvent
      otherImpact : Bool) : Bool :=
  inProtectedArea &&
    (changesNaturalState || (inCore && (filming || largeEvent)) || otherImpact)

theorem filming_in_core_triggers_requirements
    (changesNaturalState largeEvent otherImpact : Bool) :
    protectionRequirements true true changesNaturalState true largeEvent otherImpact = true := by
  cases changesNaturalState <;> rfl

example : protectionRequirements true true false true false false = true := by decide
example : protectionRequirements true false false true false false = false := by decide
```

</details>

> 第二十二条　历史建筑实行保护责任人制度。保护责任人按照下列规定确定：
> （一）国有历史建筑的保护责任人为使用人，使用权人不明确或者不具备修缮能力的，由蔚县人民政府确定保护责任人或给予帮助。
> （二）非国有历史建筑的保护责任人为所有权人或者使用人，所有权人、使用权人均不明确的，由蔚县人民政府确定保护责任人。
> 蔚县人民政府相关主管部门应当在历史建筑确定公布之日起三个月内，书面告知保护责任人，并与之签订保护责任书。

[第 22 条 · 非国有历史建筑的保护责任认定 · 查看 Lean 形式化](张家口市蔚县历史文化名城保护管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有历史建筑的保护责任认定。非国有历史建筑的所有权人、使用权人均不明确时，由蔚县人民政府确定保护责任人。 -/
def countyDesignationRequired
    (stateOwned ownerKnown useRightHolderKnown : Bool) : Bool :=
  !stateOwned && !ownerKnown && !useRightHolderKnown

theorem county_designates_when_both_rights_holders_unclear
    (ownerKnown useRightHolderKnown : Bool)
    (ownerUnclear : ownerKnown = false)
    (useRightHolderUnclear : useRightHolderKnown = false) :
    countyDesignationRequired false ownerKnown useRightHolderKnown = true := by
  simp [countyDesignationRequired, ownerUnclear, useRightHolderUnclear]

example : countyDesignationRequired false false false = true := by decide
example : countyDesignationRequired false false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [张家口堡保护利用条例](原文/张家口堡保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 7 条 · 组织活动](条文补录1701.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 数量下限](条文补录101.lean#L13) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 15 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L12) · [20](张家口堡保护利用条例.lean#L11) · [第 21 条 · 并列两项任务](条文补录1101.lean#L13) · [第 22 条 · 并列行为核对](条文补录2301.lean#L26) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 24 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 26 条 · 义务](行为规范001.lean#L20) · [第 27 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [29](张家口堡保护利用条例.lean#L57) · [30](张家口堡保护利用条例.lean#L32) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L14) · [第 34 条 · 法律法规转致](条文补录1001.lean#L26) · [第 35 条 · 何时开始施行](条文补录001.lean#L27) |
| [张家口市公共场所控制吸烟条例](原文/张家口市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [11](张家口市公共场所控制吸烟条例.lean#L11) · [第 12 条 · 层级权限核对](条文补录4701.lean#L13) · [第 13 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 14 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [15](张家口市公共场所控制吸烟条例.lean#L28) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 罚款区间](数值规则.lean#L24) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 19 条 · 罚款区间](条文补录001.lean#L40) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 21 条 · 何时开始施行](条文补录001.lean#L53) |
| [张家口市地下水管理条例](原文/张家口市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 配合职责核对](条文补录2801.lean#L13) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 6 条 · 并列义务](条文补录401.lean#L28) · [第 7 条 · 办理程度核对](条文补录14806.lean#L13) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 禁止行为逐份记录核对](条文补录9101.lean#L12) · [10](张家口市地下水管理条例.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 16 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L26) · [18](张家口市地下水管理条例.lean#L27) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 加强工作](条文补录1701.lean#L38) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 禁止行为](条文补录001.lean#L66) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 罚款区间](数值规则.lean#L37) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 28 条 · 罚款区间](条文补录001.lean#L83) · [第 29 条 · 罚款区间](条文补录001.lean#L99) · [第 30 条 · 任一情形](条文补录001.lean#L113) · [第 31 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 32 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 33 条 · 何时开始施行](条文补录001.lean#L129) |
| [张家口市城市市容和环境卫生管理条例](原文/张家口市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 义务](行为规范001.lean#L39) · [第 11 条 · 主体权利行使](条文补录901.lean#L12) · [第 12 条 · 办理管理主体](条文补录2201.lean#L25) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 禁止](行为规范001.lean#L43) · [15](张家口市城市市容和环境卫生管理条例.lean#L53) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [17](张家口市城市市容和环境卫生管理条例.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L47) · [第 24 条 · 禁止](行为规范001.lean#L51) · [第 25 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 26 条 · 规定要求核对](条文补录1401.lean#L39) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [28](张家口市城市市容和环境卫生管理条例.lean#L27) · [第 29 条 · 及时办理](条文补录1201.lean#L26) · [第 30 条 · 普遍义务](条文补录701.lean#L14) · [第 31 条 · 普遍禁止](条文补录701.lean#L27) · [第 32 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 33 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 35 条 · 条件禁止](条文补录401.lean#L54) · [第 36 条 · 义务](行为规范001.lean#L55) · [第 37 条 · 禁止行为](条文补录001.lean#L142) · [第 38 条 · 办理程度核对](条文补录2501.lean#L39) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 罚款区间](条文补录001.lean#L162) · [第 41 条 · 罚款区间](条文补录001.lean#L176) · [第 42 条 · 罚款区间](条文补录001.lean#L189) · [第 43 条 · 罚款区间](数值规则.lean#L50) · [第 44 条 · 罚款区间](条文补录001.lean#L202) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 47 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 48 条 · 何时开始施行](条文补录001.lean#L215) |
| [张家口市城市绿化条例](原文/张家口市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 逐年办理](条文补录1201.lean#L39) · [第 7 条 · 比例下限](条文补录101.lean#L28) · [第 8 条 · 并列义务](条文补录401.lean#L67) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 条件义务](条文补录401.lean#L93) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 层级履行核对](条文补录4701.lean#L58) · [第 17 条 · 结合关系核对](条文补录2701.lean#L12) · [18](张家口市城市绿化条例.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 21 条 · 及时办理](条文补录1201.lean#L52) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L62) · [第 24 条 · 并列五项任务](条文补录1101.lean#L39) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 26 条 · 禁止](行为规范001.lean#L66) · [第 27 条 · 并列义务](条文补录401.lean#L106) · [第 28 条 · 数量上限](条文补录101.lean#L42) · [第 29 条 · 禁止行为](条文补录001.lean#L228) · [第 30 条 · 任一情形](条文补录001.lean#L249) · [第 31 条 · 倍数罚款](条文补录101.lean#L54) · [32](张家口市城市绿化条例.lean#L30) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 34 条 · 罚款区间](数值规则.lean#L63) · [35](张家口市城市绿化条例.lean#L61) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [37](张家口市城市绿化条例.lean#L73) · [第 38 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 39 条 · 何时开始施行](条文补录001.lean#L266) |
| [张家口市安全生产条例](原文/张家口市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](张家口市安全生产条例.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 各级职责](条文补录701.lean#L40) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 7 条 · 引导职责核对](条文补录2801.lean#L39) · [第 8 条 · 并列三项任务](条文补录1101.lean#L52) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 10 条 · 并列义务](条文补录401.lean#L119) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 数量下限](条文补录101.lean#L69) · [第 13 条 · 正向行为及其限定核对](条文补录14805.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L73) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 16 条 · 义务](行为规范001.lean#L77) · [17](张家口市安全生产条例.lean#L58) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 20 条 · 义务](行为规范001.lean#L81) · [第 21 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 22 条 · 标准规范核对](条文补录1401.lean#L52) · [第 23 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 24 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 25 条 · 分项义务](条文补录301.lean#L46) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 27 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 28 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [30](张家口市安全生产条例.lean#L27) · [第 31 条 · 加强工作](条文补录1701.lean#L51) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 34 条 · 并列义务](条文补录401.lean#L132) · [第 35 条 · 逐年办理](条文补录1201.lean#L78) · [第 36 条 · 统筹推进职责核对](条文补录2801.lean#L52) · [第 37 条 · 条件禁止](条文补录401.lean#L145) · [第 38 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 39 条 · 罚款区间](条文补录001.lean#L279) · [第 40 条 · 罚款区间](条文补录001.lean#L295) · [第 41 条 · 罚款区间](条文补录001.lean#L311) · [第 42 条 · 罚款区间](数值规则.lean#L82) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 45 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 46 条 · 何时开始施行](条文补录001.lean#L332) |
| [张家口市官厅水库湿地保护条例](原文/张家口市官厅水库湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e) | 24 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 配合职责核对](条文补录2801.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L88) · [第 7 条 · 义务](行为规范001.lean#L92) · [第 8 条 · 义务](行为规范001.lean#L96) · [第 9 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 11 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 12 条 · 数量上限](条文补录101.lean#L81) · [第 13 条 · 义务](行为规范001.lean#L100) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 15 条 · 罚款区间](数值规则.lean#L95) · [16](张家口市官厅水库湿地保护条例.lean#L11) · [第 17 条 · 责令事项及前提核对](条文补录14801.lean#L11) · [第 18 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [19](张家口市官厅水库湿地保护条例.lean#L33) · [第 20 条 · 责令事项及前提核对](条文补录14801.lean#L29) · [第 21 条 · 罚款区间](条文补录001.lean#L345) · [第 22 条 · 罚款区间](条文补录001.lean#L358) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 24 条 · 何时开始施行](条文补录001.lean#L371) |
| [张家口市快递业条例](原文/张家口市快递业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](张家口市快递业条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 条件义务](条文补录401.lean#L158) · [第 11 条 · 义务](行为规范001.lean#L107) · [第 12 条 · 鼓励事项](条文补录1501.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L384) · [第 14 条 · 标准规范核对](条文补录1401.lean#L91) · [第 15 条 · 分句条件义务](条文补录601.lean#L53) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 17 条 · 提前量](条文补录101.lean#L93) · [第 18 条 · 义务](行为规范001.lean#L111) · [第 19 条 · 义务](行为规范001.lean#L115) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 21 条 · 两项禁止](条文补录601.lean#L66) · [第 22 条 · 义务](行为规范001.lean#L119) · [第 23 条 · 义务](行为规范001.lean#L123) · [24](张家口市快递业条例.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L127) · [第 26 条 · 义务](行为规范001.lean#L131) · [第 27 条 · 及时办理](条文补录1201.lean#L91) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 29 条 · 义务](行为规范001.lean#L135) · [第 30 条 · 义务](行为规范001.lean#L139) · [第 31 条 · 日数余量](条文补录001.lean#L399) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 33 条 · 罚款区间](条文补录001.lean#L413) · [第 34 条 · 罚款区间](条文补录001.lean#L427) · [第 35 条 · 罚款区间](条文补录001.lean#L441) · [第 36 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L454) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [41](施行日期.lean#L1) |
| [张家口市文明行为促进条例](原文/张家口市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L71) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 办理程度核对](条文补录2501.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L146) · [第 8 条 · 首项核对政策支持](条文补录17501.lean#L75) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 10 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 11 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 17 条 · 并列三项任务](条文补录1101.lean#L78) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 20 条 · 鼓励事项](条文补录1501.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L150) · [22](张家口市文明行为促进条例.lean#L11) · [23](张家口市文明行为促进条例.lean#L27) · [第 24 条 · 主体权利行使](条文补录901.lean#L25) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 26 条 · 罚款区间](数值规则.lean#L108) · [第 27 条 · 罚款区间](条文补录001.lean#L471) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 30 条 · 何时开始施行](条文补录001.lean#L484) |
| [张家口市无障碍设施建设管理条例](原文/张家口市无障碍设施建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L88) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 机构身份与职责记录](条文补录14804.lean#L10) · [第 6 条 · 主体许可行为](条文补录901.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L157) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [10](张家口市无障碍设施建设管理条例.lean#L11) · [第 11 条 · 并列行为核对](条文补录2301.lean#L40) · [第 12 条 · 分句条件义务](条文补录601.lean#L79) · [第 13 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L161) · [15](张家口市无障碍设施建设管理条例.lean#L32) · [第 16 条 · 义务](行为规范001.lean#L165) · [第 17 条 · 义务](行为规范001.lean#L169) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 19 条 · 罚款区间](数值规则.lean#L121) · [第 20 条 · 同版引条前件](条文补录10201.lean#L12) · [第 21 条 · 同版引条前件](条文补录10201.lean#L30) · [第 22 条 · 罚款区间](条文补录001.lean#L497) · [第 23 条 · 司法机关追究分支](条文补录1001.lean#L156) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 25 条 · 何时开始施行](条文补录001.lean#L510) |
| [张家口市机动车停车场管理条例](原文/张家口市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 并列三项任务](条文补录1101.lean#L91) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 9 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 义务与禁止](条文补录601.lean#L92) · [第 14 条 · 规定要求核对](条文补录1401.lean#L117) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 并列义务](条文补录401.lean#L171) · [第 17 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 18 条 · 日数余量](条文补录001.lean#L523) · [第 19 条 · 期限余量](数值规则.lean#L134) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 21 条 · 日数余量](条文补录001.lean#L538) · [第 22 条 · 分项义务](条文补录301.lean#L105) · [第 23 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 25 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 26 条 · 指定主体实际经办的核对](条文补录14803.lean#L10) · [27](张家口市机动车停车场管理条例.lean#L11) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 29 条 · 组织职责核对](条文补录2801.lean#L104) · [第 30 条 · 义务与禁止](条文补录601.lean#L105) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [32](张家口市机动车停车场管理条例.lean#L27) · [第 33 条 · 两项禁止](条文补录601.lean#L118) · [第 34 条 · 日数余量](条文补录001.lean#L551) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 37 条 · 阶段义务](条文补录501.lean#L54) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 39 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 41 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 42 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 43 条 · 何时开始施行](条文补录001.lean#L567) |
| [张家口市气候资源保护和开发利用条例](原文/张家口市气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L126) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 并列三项任务](条文补录1101.lean#L104) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 8 条 · 并列行为核对](条文补录2301.lean#L54) · [第 9 条 · 禁止](行为规范001.lean#L176) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 12 条 · 组织活动](条文补录1701.lean#L90) · [第 13 条 · 并列两项任务](条文补录1101.lean#L117) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 15 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 16 条 · 义务](行为规范001.lean#L180) · [17](张家口市气候资源保护和开发利用条例.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 层级履行核对](条文补录4701.lean#L73) · [第 20 条 · 并列三项任务](条文补录1101.lean#L130) · [第 21 条 · 并列两项任务](条文补录1101.lean#L143) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 23 条 · 义务与禁止](条文补录601.lean#L131) · [24](张家口市气候资源保护和开发利用条例.lean#L29) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 26 条 · 何时开始施行](条文补录001.lean#L580) |
| [张家口市河道和水库管理条例](原文/张家口市河道和水库管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L143) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 14 条 · 办理程度核对](条文补录2501.lean#L91) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 并列两项任务](条文补录1101.lean#L156) · [第 18 条 · 义务](行为规范001.lean#L187) · [第 19 条 · 层级履行核对](条文补录4701.lean#L88) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 组织开展活动](条文补录1701.lean#L103) · [23](张家口市河道和水库管理条例.lean#L11) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 25 条 · 禁止行为](条文补录001.lean#L593) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 27 条 · 条件义务](条文补录401.lean#L184) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 规定要求核对](条文补录1401.lean#L143) · [第 30 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 31 条 · 义务](行为规范001.lean#L191) · [第 32 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 35 条 · 义务](行为规范001.lean#L195) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 37 条 · 直接负责事项](条文补录801.lean#L101) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L199) · [40](张家口市河道和水库管理条例.lean#L36) · [第 41 条 · 鼓励事项](条文补录1501.lean#L54) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 43 条 · 罚款区间](数值规则.lean#L148) · [第 44 条 · 倍数罚款](条文补录101.lean#L105) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 46 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 47 条 · 何时开始施行](条文补录001.lean#L615) |
| [张家口市烟花爆竹安全管理条例](原文/张家口市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3) | 32 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [5](张家口市烟花爆竹安全管理条例.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 7 条 · 条件下的两项禁止](条文补录601.lean#L144) · [8](张家口市烟花爆竹安全管理条例.lean#L68) · [9](张家口市烟花爆竹安全管理条例.lean#L81) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L80) · [11](张家口市烟花爆竹安全管理条例.lean#L94) · [12](张家口市烟花爆竹安全管理条例.lean#L108) · [第 13 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [14](张家口市烟花爆竹安全管理条例.lean#L122) · [15](张家口市烟花爆竹安全管理条例.lean#L135) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [17](张家口市烟花爆竹安全管理条例.lean#L148) · [18](张家口市烟花爆竹安全管理条例.lean#L162) · [19](张家口市烟花爆竹安全管理条例.lean#L178) · [20](张家口市烟花爆竹安全管理条例.lean#L205) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 22 条 · 分句条件义务](条文补录601.lean#L157) · [第 23 条 · 分项义务](条文补录301.lean#L159) · [第 24 条 · 罚款区间](条文补录001.lean#L628) · [第 25 条 · 罚款区间](条文补录001.lean#L641) · [第 26 条 · 罚款区间](条文补录001.lean#L655) · [第 27 条 · 罚款区间](条文补录001.lean#L669) · [第 28 条 · 罚款区间](条文补录001.lean#L682) · [第 29 条 · 罚款区间](数值规则.lean#L161) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L195) · [31](张家口市烟花爆竹安全管理条例.lean#L33) · [第 32 条 · 何时开始施行](条文补录14401.lean#L14) |
| [张家口市物业管理条例](原文/张家口市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4) | 75 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 分项义务](条文补录301.lean#L179) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 7 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 11 条 · 签署事项核对](条文补录3001.lean#L12) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 13 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L206) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 19 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 21 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 23 条 · 主体许可行为](条文补录901.lean#L51) · [24](张家口市物业管理条例.lean#L11) · [第 25 条 · 日数余量](条文补录001.lean#L698) · [第 26 条 · 并列行为核对](条文补录2301.lean#L68) · [第 27 条 · 期限余量](数值规则.lean#L174) · [第 28 条 · 日数余量](条文补录001.lean#L714) · [第 29 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 30 条 · 村居委员会职责](条文补录701.lean#L118) · [第 31 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 32 条 · 日数余量](条文补录001.lean#L728) · [第 33 条 · 日数余量](条文补录001.lean#L749) · [第 34 条 · 日数余量](条文补录001.lean#L765) · [第 35 条 · 正向行为及其限定核对](条文补录14805.lean#L28) · [第 36 条 · 任一情形](条文补录001.lean#L781) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 38 条 · 日数余量](条文补录001.lean#L798) · [第 39 条 · 日数余量](条文补录001.lean#L812) · [第 40 条 · 条件许可行为](条文补录901.lean#L64) · [41](张家口市物业管理条例.lean#L61) · [42](张家口市物业管理条例.lean#L31) · [第 43 条 · 组织实施主体](条文补录2201.lean#L38) · [第 44 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 45 条 · 义务](行为规范001.lean#L210) · [第 46 条 · 阶段义务](条文补录501.lean#L93) · [第 47 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [48](张家口市物业管理条例.lean#L82) · [第 49 条 · 条件义务](条文补录401.lean#L197) · [第 50 条 · 并列两项任务](条文补录1101.lean#L169) · [第 51 条 · 义务](行为规范001.lean#L214) · [第 52 条 · 提前量](条文补录101.lean#L119) · [第 53 条 · 提前量](条文补录101.lean#L131) · [第 54 条 · 两项禁止](条文补录601.lean#L183) · [第 55 条 · 并列义务](条文补录401.lean#L210) · [第 56 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 57 条 · 分句条件义务](条文补录601.lean#L196) · [第 58 条 · 分句条件义务](条文补录601.lean#L209) · [第 59 条 · 义务](行为规范001.lean#L218) · [第 60 条 · 及时办理](条文补录1201.lean#L117) · [第 61 条 · 分句条件义务](条文补录601.lean#L222) · [第 62 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 64 条 · 及时办理](条文补录1201.lean#L130) · [第 65 条 · 数量上限](条文补录101.lean#L143) · [第 66 条 · 罚款区间](条文补录001.lean#L827) · [第 67 条 · 罚款区间](条文补录001.lean#L841) · [第 68 条 · 条件许可行为](条文补录901.lean#L77) · [第 69 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 70 条 · 罚款区间](条文补录001.lean#L854) · [第 71 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 73 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 74 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 75 条 · 何时开始施行](条文补录001.lean#L867) |
| [张家口市生活垃圾分类管理条例](原文/张家口市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 并列两项任务](条文补录1101.lean#L182) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 11 条 · 条件义务](条文补录401.lean#L223) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 13 条 · 职责分工事项](条文补录801.lean#L146) · [第 14 条 · 规定要求核对](条文补录1401.lean#L156) · [第 15 条 · 两项禁止](条文补录601.lean#L248) · [第 16 条 · 加强工作](条文补录1701.lean#L116) · [第 17 条 · 义务](行为规范001.lean#L225) · [18](张家口市生活垃圾分类管理条例.lean#L11) · [第 19 条 · 县级以上职责](条文补录701.lean#L131) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 21 条 · 普遍义务](条文补录701.lean#L144) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 24 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 25 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 26 条 · 条件权利行使](条文补录901.lean#L90) · [27](张家口市生活垃圾分类管理条例.lean#L57) · [第 28 条 · 会同办理](条文补录1201.lean#L143) · [第 29 条 · 并列两项任务](条文补录1101.lean#L195) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 31 条 · 层级履行核对](条文补录4701.lean#L103) · [第 32 条 · 义务](行为规范001.lean#L229) · [33](张家口市生活垃圾分类管理条例.lean#L32) · [第 34 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [35](张家口市生活垃圾分类管理条例.lean#L71) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 37 条 · 何时开始施行](条文补录001.lean#L880) |
| [张家口市禁牧条例](原文/张家口市禁牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L200) · [3](张家口市禁牧条例.lean#L62) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 办理管理主体](条文补录2201.lean#L51) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L236) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [11](张家口市禁牧条例.lean#L11) · [第 12 条 · 并列三项任务](条文补录1101.lean#L208) · [第 13 条 · 义务](行为规范001.lean#L240) · [14](张家口市禁牧条例.lean#L29) · [第 15 条 · 义务](行为规范001.lean#L244) · [第 16 条 · 罚款区间](数值规则.lean#L187) · [17](张家口市禁牧条例.lean#L75) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 19 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 20 条 · 机构身份与可选事项记录](条文补录14201.lean#L10) |
| [张家口市蔚县历史文化名城保护管理条例](原文/张家口市蔚县历史文化名城保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范001.lean#L251) · [第 5 条 · 并列义务](条文补录401.lean#L236) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 7 条 · 加强工作](条文补录1701.lean#L129) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 及时办理](条文补录1201.lean#L156) · [第 10 条 · 义务](行为规范001.lean#L255) · [第 11 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 13 条 · 并列义务](条文补录401.lean#L249) · [第 14 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 15 条 · 禁止行为](条文补录001.lean#L893) · [16](张家口市蔚县历史文化名城保护管理条例.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L262) · [第 18 条 · 期限余量](数值规则.lean#L202) · [第 19 条 · 并列依据核对](条文补录2301.lean#L82) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [22](张家口市蔚县历史文化名城保护管理条例.lean#L33) · [第 23 条 · 清单义务适用](条文补录2001.lean#L13) · [第 24 条 · 条件义务](条文补录401.lean#L275) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L259) · [第 27 条 · 办理程度核对](条文补录2501.lean#L130) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 32 条 · 主体许可行为](条文补录901.lean#L103) · [第 33 条 · 并列两项任务](条文补录1101.lean#L221) · [第 34 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 36 条 · 罚款区间](条文补录001.lean#L917) · [第 37 条 · 罚款区间](条文补录001.lean#L930) · [第 38 条 · 罚款区间](条文补录001.lean#L943) · [第 39 条 · 依规办理核对](条文补录3801.lean#L26) · [第 40 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 41 条 · 何时开始施行](条文补录001.lean#L956) |
