# 钦州市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 468 / 468 个可计条号，其中 457 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [钦州市传统村落保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431)

索引公布日 2021-06-08，施行日 2021-08-01。

> 第八条　村（居）民委员会应当结合当地实际，依法做好传统村落保护与利用的相关工作：
> （一）宣传传统村落保护与利用的有关法律法规和知识；
> （二）参与传统村落保护发展规划的编制和实施；
> （三）建立村（居）民参与决策、管理、监督机制，调动村（居）民积极性；
> （四）依法将传统村落保护与利用事项纳入村规民约或者居民公约，引导村（居）民按照传统村落保护有关规定，合理使用传统建筑；
> （五）发现传统建筑有损毁危险或者建（构）筑物不符合传统村落整体风貌的，及时向镇人民政府、街道办事处报告；
> （六）收集、保护已经坍塌、散落的传统建筑的构件，并及时向镇人民政府、街道办事处报告；
> （七）组织村（居）民开展各种传统文化活动，传承、传播非物质文化遗产；
> （八）劝阻和制止违反传统村落保护与利用有关规定的行为，并及时向镇人民政府、街道办事处报告；
> （九）协助有关部门落实消防安全、白蚁防治、地质灾害防治等相关措施；
> （十）做好传统村落的其他保护与利用工作。

[第 8 条 · 第五项传统村落保护情况报告 · 查看 Lean 形式化](钦州市传统村落保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项传统村落保护情况报告。村（居）民委员会发现传统建筑有损毁危险或建（构）筑物不符整体风貌时，应及时向镇政府或街道办事处报告。 -/
def villageReportRequired (damageRisk appearanceMismatch : Bool) : Bool :=
  damageRisk || appearanceMismatch

theorem appearanceMismatchRequiresReport :
    villageReportRequired false true = true := by decide

example : villageReportRequired true false = true := by decide
example : villageReportRequired false false = false := by decide
```

</details>

> 第二十二条　传统建筑的维护修缮，由所有权人或者使用权人负责。所有权人或者使用权人不具备维护修缮能力的，县（区）人民政府应当采取措施进行保护，所有权人或者使用权人应当予以配合。
> 所有权人或者使用权人自筹资金按照传统村落保护发展规划的要求，对有损毁危险的传统建筑和不符合传统村落整体风貌的建（构）筑物进行改造的，县（区）人民政府可以给予财政补助或者奖励。

[第 22 条 · 县（区）政府的保护义务与权利人配合义务 · 查看 Lean 形式化](钦州市传统村落保护与利用条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（区）政府的保护义务与权利人配合义务。权利人不具备维护修缮能力时，县（区）政府须采取保护措施，权利人须配合。 -/
def protectiveDutiesMet (canRepair governmentProtected cooperated : Bool) : Bool :=
  canRepair || (governmentProtected && cooperated)

theorem limitedCapacityNeedsCooperation (cooperated : Bool) :
    protectiveDutiesMet false true cooperated = cooperated := by rfl

example : protectiveDutiesMet false true true = true := by decide
example : protectiveDutiesMet false true false = false := by decide
```

</details>

### [钦州市停车场建设和管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3)

索引公布日 2023-08-09，施行日 2023-10-01。

> 第二条　本市国土空间总体规划确定的中心城区城镇开发边界及县城城镇开发边界范围内停车场的规划、建设、使用和管理适用本条例。
> 公共汽车、道路旅客运输车辆、道路货物（包括危险货物）运输车辆等专用的停车场的规划、建设、使用和管理等活动不适用本条例的规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](钦州市停车场建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。开发边界内的停车场纳入适用范围，列举的专用停车场除外。 -/
def dedicatedLotOutsideScopeRule (central county dedicated : Bool) : Bool :=
  (central || county) && !dedicated

theorem dedicatedLotOutsideScope : dedicatedLotOutsideScopeRule true false true = false := by
  decide

example : dedicatedLotOutsideScopeRule false true false = true := by decide
example : dedicatedLotOutsideScopeRule true false true = false := by decide
```

</details>

> 第十四条　市、县（区）自然资源部门应当会同住房城乡建设、城市管理、公安机关交通管理等部门制定建设项目停车泊位配建标准，报同级人民政府批准后公布实施。
> 建设项目停车泊位配建标准至少每五年评估一次，确需变更的，应当按照评估结果进行调整。

[第 14 条 · 评估和调整 · 查看 Lean 形式化](钦州市停车场建设和管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评估和调整。评估间隔不得超过五年，确需变更时应依评估结果调整。 -/
def lateStandardReviewFailsRule (years : Nat) (changeNeeded adjustedByReview : Bool) : Bool :=
  decide (years ≤ 5) && (!changeNeeded || adjustedByReview)

theorem lateStandardReviewFails : lateStandardReviewFailsRule 6 false false = false := by
  decide

example : lateStandardReviewFailsRule 5 true true = true := by decide
example : lateStandardReviewFailsRule 6 false false = false := by decide
```

</details>

> 第十六条　既有居住区停车场或者停车泊位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用居住区共有场地设置、扩建停车场或者施划停车泊位。
> 按照前款规定设置、扩建停车场或者施划停车泊位的，不得违反规划、消防、绿化、环保等法律法规强制性规定。

[第 16 条 · 共有场地设置泊位 · 查看 Lean 形式化](钦州市停车场建设和管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有场地设置泊位。停车位不足时，依法共同决定并满足强制规定才可利用共有场地。 -/
def sharedLotRequiresOwnerDecisionRule (shortage ownersAgreed compliant : Bool) : Bool :=
  shortage && ownersAgreed && compliant

theorem sharedLotRequiresOwnerDecision : sharedLotRequiresOwnerDecisionRule true false true = false := by
  decide

example : sharedLotRequiresOwnerDecisionRule true true true = true := by decide
example : sharedLotRequiresOwnerDecisionRule true false true = false := by decide
```

</details>

> 第二十条　公共停车场、经营性专用停车场的经营者应当遵守下列规定：
> （一）在出入口显著位置设置停车场标志和信息公示牌。信息公示牌应当载明停车场名称、营业执照、服务内容、开放时间、空位信息、收费依据、收费标准、计费方式和监督投诉电话等内容；
> （二）维护停车场内车辆停放秩序和行驶秩序；
> （三）记录机动车出入信息，并妥善保管机动车出入、视频监控等记录；
> （四）维护和管理停车场设施、设备，出现损坏的，应当及时修复，保持正常运行；
> （五）建立健全安全管理制度，在停车场内发生火情、交通事故以及治安、刑事案件等紧急情况时，采取应急措施并及时向消防救援机构、公安机关等有关部门报告；
> （六）按照智能化管理规定，向停车信息管理和服务系统上传停车泊位实时变化等相关信息；
> （七）实行电子收费的停车场，应当同时提供现金收费服务；
> （八）停车收费的，按照规定开具税务部门统一监制的税务发票；
> （九）法律、法规规定的其他事项。

[第 20 条 · 收费服务 · 查看 Lean 形式化](钦州市停车场建设和管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费服务。实行电子收费须同时接受现金，停车收费须按规定开具税务发票。 -/
def electronicPaymentRequiresCashRule (electronic cash charges invoice : Bool) : Bool :=
  (!electronic || cash) && (!charges || invoice)

theorem electronicPaymentRequiresCash : electronicPaymentRequiresCashRule true false true true = false := by
  decide

example : electronicPaymentRequiresCashRule true true true true = true := by decide
example : electronicPaymentRequiresCashRule true false true true = false := by decide
```

</details>

> 第二十五条　下列区域不得设置道路停车泊位：
> （一）消防车通道、消防车登高操作场地、安全出口、疏散通道、无障碍坡道、盲道以及检查井上方区域；
> （二）距离能够提供充足停车位的公共停车场出入口三百米以内的，不得设置机动车停车泊位；
> （三）学校、幼儿园出入口以及距上述地点三十米以内的，不得设置机动车停车泊位；
> （四）不能保证预留二米以上通道的人行道；
> （五）法律、法规规定不得停车或者设置停车泊位的区域、路段。

[第 25 条 · 距离和通道宽度 · 查看 Lean 形式化](钦州市停车场建设和管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 距离和通道宽度。机动车泊位受充足公共停车场和学校、幼儿园出入口的距离限制，人行道须至少留二米通道。 -/
def schoolDistanceIncludesThirtyRule (motor ampleLot sidewalk : Bool) (lotDistance schoolDistance clearCm : Nat) : Bool :=
  (!motor || ((!ampleLot || decide (300 < lotDistance)) && decide (30 < schoolDistance))) && (!sidewalk || decide (200 ≤ clearCm))

theorem schoolDistanceIncludesThirty : schoolDistanceIncludesThirtyRule true true true 301 30 200 = false := by
  decide

example : schoolDistanceIncludesThirtyRule true true true 301 31 200 = true := by decide
example : schoolDistanceIncludesThirtyRule true true true 301 30 200 = false := by decide
```

</details>

> 第三十二条　公安机关交通管理部门可以根据法律、法规规定和道路交通状况，在客运站点、公共交通枢纽、商业聚集区、学校、幼儿园、医疗机构、公共服务机构等人员聚集区域的道路两侧，设置临停快走区域，用于机动车临时停靠上下乘客。

[第 32 条 · 临停快走区域 · 查看 Lean 形式化](钦州市停车场建设和管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临停快走区域。交管部门在符合相关法律法规及道路条件时可在人员聚集区域道路两侧设置临时上下客区域。 -/
def passengerStopRequiresRoadConditionsRule (trafficAuthority legal roadSuitable gathering roadside passengerPurpose : Bool) : Bool :=
  trafficAuthority && legal && roadSuitable && gathering && roadside && passengerPurpose

theorem passengerStopRequiresRoadConditions : passengerStopRequiresRoadConditionsRule true true false true true true = false := by
  decide

example : passengerStopRequiresRoadConditionsRule true true true true true true = true := by decide
example : passengerStopRequiresRoadConditionsRule true true false true true true = false := by decide
```

</details>

> 第三十五条　违反本条例规定，在公共停车场有下列情形之一的，由公安机关交通管理部门责令立即驶离；机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，处一百五十元罚款：
> （一）违反本条例第二十一条第四项规定，肢体残疾人驾驶或者乘坐的机动车以外的机动车占用无障碍停车泊位，影响肢体残疾人使用的；
> （二）违反本条例第二十一条第五项规定，非新能源汽车占用新能源汽车专用充能停车泊位，影响新能源汽车充能的。

[第 35 条 · 责令驶离和罚款 · 查看 Lean 形式化](钦州市停车场建设和管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令驶离和罚款。公共停车场妨碍特定用途泊位使用时须责令驶离，驾驶人不在场或者拒绝驶离时处一百五十元罚款。 -/
def parkingEnforcement (publicLot accessibleViolation chargingViolation present refuses : Bool) :
    Bool × Nat :=
  let order := publicLot && (accessibleViolation || chargingViolation)
  (order, if order && (!present || refuses) then 150 else 0)

theorem presentDriverWhoLeavesHasNoFine :
    parkingEnforcement true true false true false = (true, 0) := by decide

example : parkingEnforcement true false true false false = (true, 150) := by decide
example : parkingEnforcement false true false false true = (false, 0) := by decide
```

</details>

### [钦州市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683)

索引公布日 2022-08-13，施行日 2022-10-01。

> 第五条　市场监督管理部门是农贸市场的主管部门，负责农贸市场的综合监督管理。
> 商务部门负责编制农贸市场网点专项规划，指导农贸市场升级改造工作。
> 农业农村部门负责对经营动物、动物产品的农贸市场的防疫条件等情况进行监督检查。制定并组织实施农产品质量安全监测计划，对市场上销售的农产品进行监督抽查。
> 公安、自然资源、住房城乡建设、卫生健康、城市管理、消防救援等其他有关部门按照各自职责做好农贸市场监督管理工作。

[第 5 条 · 市场综合监督管理与专项规划的职责分工 · 查看 Lean 形式化](钦州市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场综合监督管理与专项规划的职责分工。市场监督管理部门负责综合监督管理，商务部门负责编制网点专项规划。 -/
inductive MarketDuty where
  | generalSupervision | networkPlanning

inductive MarketDepartment where
  | marketRegulation | commerce
  deriving DecidableEq

def dutyDepartment : MarketDuty → MarketDepartment
  | .generalSupervision => .marketRegulation
  | .networkPlanning => .commerce

theorem marketDutyAllocation :
    dutyDepartment .generalSupervision = .marketRegulation ∧
    dutyDepartment .networkPlanning = .commerce := by decide

example : dutyDepartment .networkPlanning = .commerce := by decide
example : dutyDepartment .generalSupervision ≠ .commerce := by decide
```

</details>

> 第十五条　开办者应当按照下列规定，履行经营管理义务：
> （一）建立健全农贸市场经营服务、治安、消防、防疫、环境卫生、食品安全、诚信经营、消费者纠纷投诉受理等管理制度，接受有关行政管理部门的监督；
> （二）查验并留存经营者的证照信息以及食品合格证明、产地证明或者购货凭证等，建立经营者档案，对入场销售自产食用农产品的经营者进行登记；
> （三）在显著位置设置公示栏，公布开办者基本信息、服务项目、收费标准、市场管理制度、投诉举报电话等信息；
> （四）规范设置商品分类经营区域和市场摊位，实行生熟分开、干湿分离；
> （五）督促经营者在划定的区域内经营，发现有占道经营、扩摊经营、流动经营的，应当进行劝阻、制止，并报告所在地县（区）人民政府市场监督管理部门；
> （六）督促经营者使用与其经营事项相适应的合格计量器具，在农贸市场内设置符合数量和称重范围要求的复检计量器具，并负责保管、维护和监督检查；
> （七）在农贸市场出入口以及经营区域安装视频安防设施，有关视频监控数据保存期限不少于三十日；
> （八）规范农贸市场车辆停放秩序，对违反规定停放车辆等行为予以劝阻、制止；
> （九）发现制售假冒伪劣商品等违法违规行为，应当制止并报告所在地县（区）人民政府市场监督管理部门；
> （十）法律、法规规定的其他义务。

[第 15 条 · 第五项对违规经营行为的报告义务 · 查看 Lean 形式化](钦州市农贸市场管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项对违规经营行为的报告义务。开办者发现占道、扩摊或流动经营的，应当向所在地县（区）市场监督管理部门报告。 -/
def tradingReportRequired (roadOccupation stallExpansion mobileTrading : Bool) : Bool :=
  roadOccupation || stallExpansion || mobileTrading

theorem mobileTradingRequiresReport :
    tradingReportRequired false false true = true := by decide

example : tradingReportRequired false true false = true := by decide
example : tradingReportRequired false false false = false := by decide
```

</details>

> 第十八条　开办者应当按照下列规定，履行防疫管理义务：
> （一）活禽经营场所应当具备相关动物防疫条件，实行存放区、宰杀区、售卖区分区域物理隔离管理；
> （二）开展防疫消毒和病媒生物防控工作，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
> （三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
> （四）法律、法规规定的其他义务。

[第 18 条 · 第三项的部门配合义务 · 查看 Lean 形式化](钦州市农贸市场管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项的部门配合义务。以第三项所列情形是否发生，识别开办者对部门工作的配合义务是否触发。 -/
def cooperationRequirementMet (listedEvent cooperated : Bool) : Bool :=
  !listedEvent || cooperated

theorem listedEventRequiresCooperation :
    cooperationRequirementMet true false = false := by decide

example : cooperationRequirementMet true true = true := by decide
example : cooperationRequirementMet true false = false := by decide
```

</details>

### [钦州市历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64)

索引公布日 2019-10-12，施行日 2020-01-01。

> 第三条　历史文化街区保护范围包括核心保护范围和建设控制地带。具体以经批准公布的历史文化街区保护规划确定的范围为准。

[第 3 条 · 保护范围 · 查看 Lean 形式化](钦州市历史文化街区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围。保护范围采用批准公布的保护规划确定的核心保护范围和建设控制地带。 -/
def planMustBePublishedRule (approved published core controlZone : Bool) : Bool :=
  approved && published && (core || controlZone)

theorem planMustBePublished : planMustBePublishedRule true false true false = false := by
  decide

example : planMustBePublishedRule true true false true = true := by decide
example : planMustBePublishedRule true false true false = false := by decide
```

</details>

> 第十三条　在历史文化街区保护范围内，除法律、法规规定的禁止行为以外，禁止损坏其他具有保护价值的建筑外立面。

[第 13 条 · 受保护建筑外立面 · 查看 Lean 形式化](钦州市历史文化街区保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受保护建筑外立面。保护范围内不得损坏其他具有保护价值的建筑外立面。 -/
def outsideAreaExcludedRule (inArea valued otherBuilding damageExterior : Bool) : Bool :=
  inArea && valued && otherBuilding && damageExterior

theorem outsideAreaExcluded : outsideAreaExcludedRule false true true true = false := by
  decide

example : outsideAreaExcludedRule true true true true = true := by decide
example : outsideAreaExcludedRule false true true true = false := by decide
```

</details>

> 第二十七条　历史文化街区所在地的街道办事处应当指导、支持和帮助居民委员会开展群众性的消防工作。

[第 27 条 · 群众性消防工作的行政协助 · 查看 Lean 形式化](钦州市历史文化街区保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群众性消防工作的行政协助。街区所在地的街道办事处应指导、支持并帮助居民委员会开展群众性消防工作。 -/
def supportWithoutGuidanceIncompleteRule (localOffice neighborhoodFireWork advice support help : Bool) : Bool :=
  localOffice && neighborhoodFireWork && advice && support && help

theorem supportWithoutGuidanceIncomplete : supportWithoutGuidanceIncompleteRule true true false true true = false := by
  decide

example : supportWithoutGuidanceIncompleteRule true true true true true = true := by decide
example : supportWithoutGuidanceIncompleteRule true true false true true = false := by decide
```

</details>

### [钦州市坭兴陶土资源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c)

索引公布日 2017-03-30，施行日 2017-10-01。

> 第三条　本条例所称坭兴陶土，是指在本市行政区域内，由地质作用形成的，可以用于生产坭兴陶等陶制品的，呈显微鳞片泥质结构、具有特定化学组成的白泥和紫红泥，其中白泥是土状构造的风化残积粘土，紫红泥是块状构造的风化紫红色泥岩。
> 坭兴陶土的具体化学组成执行广西壮族自治区地方标准。

[第 3 条 · 坭兴陶土认定 · 查看 Lean 形式化](钦州市坭兴陶土资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 坭兴陶土认定。陶土须形成于本市，具有规定成因、用途、泥质结构、化学组成和两类泥之一的特征。 -/
def regionalCompositionRequiredRule (inCity geological pottery microstructure composition whiteClay purpleMudstone : Bool) : Bool :=
  inCity && geological && pottery && microstructure && composition && (whiteClay || purpleMudstone)

theorem regionalCompositionRequired : regionalCompositionRequiredRule true true true true false true false = false := by
  decide

example : regionalCompositionRequiredRule true true true true true false true = true := by decide
example : regionalCompositionRequiredRule true true true true false true false = false := by decide
```

</details>

> 第四条　坭兴陶土资源保护工作坚持政府领导、统一规划、有效保护、科学开采、集约利用、公众参与的原则。

[第 4 条 · 资源保护工作原则 · 查看 Lean 形式化](钦州市坭兴陶土资源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源保护工作原则。资源保护同时涵盖政府领导、统一规划、有效保护、科学开采、集约利用和公众参与。 -/
def participationCompletesPrinciplesRule (leadership planning preservation scientificMining intensiveUse participation : Bool) : Bool :=
  leadership && planning && preservation && scientificMining && intensiveUse && participation

theorem participationCompletesPrinciples : participationCompletesPrinciplesRule true true true true true false = false := by
  decide

example : participationCompletesPrinciplesRule true true true true true true = true := by decide
example : participationCompletesPrinciplesRule true true true true true false = false := by decide
```

</details>

> 第十五条　开采下列坭兴陶土资源，由市人民政府国土资源主管部门审批登记，颁发采矿许可证：
> （一）储量规模为中型的；
> （二）矿区范围跨县级行政区域的；
> （三）自治区人民政府国土资源主管部门授权审批发证的；
> （四）市级财政出资勘查探明产地的。
> 开采前款规定以外的储量规模为小型的坭兴陶土资源，以及市人民政府国土资源主管部门授权审批发证的坭兴陶土资源，应当向所在地的县（区）人民政府国土资源主管部门申请办理采矿许可证。

[第 15 条 · 采矿许可审批层级 · 查看 Lean 形式化](钦州市坭兴陶土资源保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采矿许可审批层级。市级授权县区审批时可向县区申请。其余情况中，符合四类市级条件之一由市级审批，其他小型资源向县区申请。 -/
def miningPermitLevel
    (medium crossCounty regionDelegation cityFunded small cityDelegation : Bool) : Option Bool :=
  if cityDelegation then some false
  else if medium || crossCounty || regionDelegation || cityFunded then some true
  else if small then some false else none

theorem crossCountyEvenIfSmall :
    miningPermitLevel false true false false true false = some true := by decide

example : miningPermitLevel false false false false true false = some false := by decide
example : miningPermitLevel false false false false false false = none := by decide
```

</details>

> 第二十七条　违反本条例第十八条第二款的规定，由市、县（区）人民政府国土资源主管部门按照管理权限，分别按照下列规定予以处罚：
> （一）超出年度开采量开采坭兴陶土的，责令改正，没收超量开采的坭兴陶土和违法所得；拒不改正的，可以并处违法所得百分之三十以下的罚款。
> （二）越界开采坭兴陶土的，责令退回批准的范围内开采、赔偿损失，没收越界采出的坭兴陶土和违法所得，可以并处违法所得百分之三十以下的罚款；拒不退回批准的范围内开采，造成坭兴陶土资源破坏的，吊销采矿许可证。
> （三）采取破坏性的开采方法开采坭兴陶土，造成坭兴陶土资源破坏的，除责令停止违法行为、赔偿损失外，损失价值不满五万元的，并处损失价值百分之二十以上百分之三十以下的罚款；损失价值在五万元以上不满十万元的，并处损失价值百分之三十以上百分之四十以下的罚款；损失价值在十万元以上的，并处损失价值百分之四十以上百分之五十以下的罚款；情节严重的，吊销采矿许可证。

[第 27 条 · 破坏性开采罚款比例 · 查看 Lean 形式化](钦州市坭兴陶土资源保护条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏性开采罚款比例。破坏性开采造成资源破坏时，损失价值不满五万元、五万元以上不满十万元、十万元以上分别对应百分之二十至三十、三十至四十、四十至五十。 -/
def destructiveMiningFineBand (destructive resourceDamage : Bool) (loss : Nat) :
    Option (Nat × Nat) :=
  if destructive && resourceDamage then
    if loss < 50000 then some (20, 30)
    else if loss < 100000 then some (30, 40)
    else some (40, 50)
  else none

theorem tenThousandTimesTenUsesHighestBand :
    destructiveMiningFineBand true true 100000 = some (40, 50) := by decide

example : destructiveMiningFineBand true true 49999 = some (20, 30) := by decide
example : destructiveMiningFineBand true true 50000 = some (30, 40) := by decide
example : destructiveMiningFineBand true false 100000 = none := by decide
```

</details>

> 第三十二条　市、县（区）人民政府有关行政主管部门及其工作人员不履行监督管理职责，发现违法违规行为不予查处的，以及有其他玩忽职守、滥用职权、徇私舞弊行为的，由有关部门按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予行政处分。

[第 32 条 · 直接责任人员的行政处分 · 查看 Lean 形式化](钦州市坭兴陶土资源保护条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员的行政处分。存在列举的失职、滥用职权、徇私舞弊等情形时，有关部门按权限对直接责任人员依法处分。 -/
def disciplineRequiresDirectResponsibilityRule (departmentJurisdiction directlyResponsible neglected ignoredViolation dereliction abused favoritism : Bool) : Bool :=
  departmentJurisdiction && directlyResponsible && (neglected || ignoredViolation || dereliction || abused || favoritism)

theorem disciplineRequiresDirectResponsibility : disciplineRequiresDirectResponsibilityRule true false true true true true true = false := by
  decide

example : disciplineRequiresDirectResponsibilityRule true true false false false true false = true := by decide
example : disciplineRequiresDirectResponsibilityRule true false true true true true true = false := by decide
```

</details>

### [钦州市城市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18)

索引公布日 2025-08-07，施行日 2026-01-01。

> 第七条　机关和医疗卫生、文化教育等事业单位的办公、生产、教学、服务等公共区域，以及市、县（区）人民政府确定并公布的其他不得养犬的区域禁止饲养犬只。

[第 7 条 · 政府划定区域的禁养条件 · 查看 Lean 形式化](钦州市城市养犬管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府划定区域的禁养条件。对条文所述其他区域，市、县（区）政府确定并公布后适用禁养规定。 -/
def publishedDogKeepingBan (designated published : Bool) : Bool :=
  designated && published

theorem designationNeedsPublication (published : Bool) :
    publishedDogKeepingBan true published = published := by rfl

example : publishedDogKeepingBan true true = true := by decide
example : publishedDogKeepingBan true false = false := by decide
```

</details>

> 第十七条　下列区域、场所禁止携带犬只进入：
> （一）禁止养犬区域；
> （二）福利院以及少年儿童活动场所；
> （三）图书馆、博物馆、历史名人故居、美术馆、展览馆、体育馆、影剧院等公共文化体育场所；
> （四）公共汽车、客船等公共交通工具和候车（机、船）室，但是经营者、管理者同意，并且乘客按照要求采取安全措施的除外；
> （五）法律、法规规定的其他区域。
> 宾馆、餐饮场所、商场、公园、广场、景区景点等公共场所或者区域的经营者、管理者，可以划定禁止携犬进入的区域，但是应当设置明显的禁入标志。
> 残疾人携带导盲犬、导听犬、辅助犬等服务犬的，不受本条规定限制，但是应当使用犬绳（链）牵领。

[第 17 条 · 公共场所经营者或管理者划定区域的标志要求 · 查看 Lean 形式化](钦州市城市养犬管理规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所经营者或管理者划定区域的标志要求。第二款所列公共场所的经营者或管理者划定禁止携犬进入区域的，应设置明显禁入标志。 -/
def signRequirementMet (designated obviousSign : Bool) : Bool :=
  !designated || obviousSign

theorem designatedZoneNeedsSign :
    signRequirementMet true false = false := by decide

example : signRequirementMet true true = true := by decide
example : signRequirementMet true false = false := by decide
```

</details>

> 第二十五条　本规定自2026年1月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [钦州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9)

索引公布日 2019-04-09，施行日 2019-07-01。

> 第三条　城市市容和环境卫生工作实行统一领导、属地负责、专业管理、公众参与的原则。

[第 3 条 · 管理基本原则 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理基本原则。城市市容和环境卫生工作兼顾统一领导、属地负责、专业管理、公众参与。 -/
def publicParticipationRequiredRule (unified localDuty specialist publicParticipation : Bool) : Bool :=
  unified && localDuty && specialist && publicParticipation

theorem publicParticipationRequired : publicParticipationRequiredRule true true true false = false := by
  decide

example : publicParticipationRequiredRule true true true true = true := by decide
example : publicParticipationRequiredRule true true true false = false := by decide
```

</details>

> 第十一条　禁止在城市建（构）筑物、地面或者杆柱、线缆、护栏、路牌、变压器等设施上刻画、涂写以及擅自张挂、张贴宣传品等。

[第 11 条 · 刻画涂写和宣传品 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刻画涂写和宣传品。禁止在所列城市表面刻画、涂写以及擅自张挂、张贴宣传品。 -/
def authorizedPostingOutsideBanRule (urbanSurface carving writing hanging posting authorization : Bool) : Bool :=
  urbanSurface && (carving || writing || ((hanging || posting) && !authorization))

theorem authorizedPostingOutsideBan : authorizedPostingOutsideBanRule true false false false true true = false := by
  decide

example : authorizedPostingOutsideBanRule true false false false true false = true := by decide
example : authorizedPostingOutsideBanRule true false false false true true = false := by decide
```

</details>

> 第十四条　设在城市道路和其他公共场所上的各类管、线、杆、箱、亭、体育健身器械、城市雕塑等设施，出现缺损、废弃的，所有权人或者管理人应当及时清理、修复或者更换。
> 任何单位和个人不得在前款规定的设施上晾晒、吊挂物品。

[第 14 条 · 公共设施及时处理 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施及时处理。公共场所设施缺损或废弃时所有权人或管理人应及时清理、修复或更换。 -/
def damagedFacilityRequiresTimelyActionRule (publicFacility owner manager damaged abandoned timely cleaned repaired replaced : Bool) : Bool :=
  !(publicFacility && (owner || manager) && (damaged || abandoned)) || (timely && (cleaned || repaired || replaced))

theorem damagedFacilityRequiresTimelyAction : damagedFacilityRequiresTimelyActionRule true true false true false false false true false = false := by
  decide

example : damagedFacilityRequiresTimelyActionRule true false true true false true false true false = true := by decide
example : damagedFacilityRequiresTimelyActionRule true true false true false false false true false = false := by decide
```

</details>

> 第十九条　道路照明设施的所有权人或者经营管理者应当加强照明设施的日常维护管理，确保使用安全、整洁美观，出现故障或者残缺的，应当及时修复或者更换。

[第 19 条 · 道路照明故障或残缺 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路照明故障或残缺。所有权人或经营管理者须及时修复或更换故障或残缺的道路照明设施。 -/
def lateLightingRepairFailsRule (lighting owner operator fault incomplete timely repair replacement : Bool) : Bool :=
  !(lighting && (owner || operator) && (fault || incomplete)) || (timely && (repair || replacement))

theorem lateLightingRepairFails : lateLightingRepairFailsRule true false true true false false true false = false := by
  decide

example : lateLightingRepairFailsRule true true false false true true false true = true := by decide
example : lateLightingRepairFailsRule true false true true false false true false = false := by decide
```

</details>

> 第二十五条　市容和环境卫生行政主管部门或者环境卫生专业单位应当安排环境卫生作业人员定时清运垃圾、及时清洗消毒垃圾容器，做到每日清理垃圾，逐步做到垃圾的无害化处理和综合利用。

[第 25 条 · 垃圾清运及容器保洁 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾清运及容器保洁。主管部门或专业单位应安排定时清运、每日清理和及时清洗消毒垃圾容器。 -/
def dailyCollectionAloneInsufficientRule (department professional collection daily wash disinfect : Bool) : Bool :=
  !(department || professional) || (collection && daily && wash && disinfect)

theorem dailyCollectionAloneInsufficient : dailyCollectionAloneInsufficientRule true false true true false false = false := by
  decide

example : dailyCollectionAloneInsufficientRule true false true true true true = true := by decide
example : dailyCollectionAloneInsufficientRule true false true true false false = false := by decide
```

</details>

> 第三十二条　住宅小区物业服务企业有权制止小区公共区域内的下列行为：
> （一）乱扔垃圾、乱排污水；
> （二）乱张贴、乱刻画、乱涂写、乱悬挂、乱堆放、乱搭盖；
> （三）损坏公共照明、绿地等共用配套设施；
> （四）随意停放车辆，妨碍消防通道和道路畅通；
> （五）擅自摆摊设点。

[第 32 条 · 物业服务企业制止权 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务企业制止权。住宅物业可制止小区公共区域所列行为，随意停车项须妨碍消防通道和道路畅通。 -/
def arbitraryParkingWithoutObstructionInsufficientRule (propertyCompany sharedArea dumping defacing damage arbitraryParking obstructs unauthorizedStall : Bool) : Bool :=
  propertyCompany && sharedArea && (dumping || defacing || damage || (arbitraryParking && obstructs) || unauthorizedStall)

theorem arbitraryParkingWithoutObstructionInsufficient : arbitraryParkingWithoutObstructionInsufficientRule true true false false false true false false = false := by
  decide

example : arbitraryParkingWithoutObstructionInsufficientRule true true false false false true true false = true := by decide
example : arbitraryParkingWithoutObstructionInsufficientRule true true false false false true false false = false := by decide
```

</details>

> 第五十八条　第三卫生间是指为方便异性人士陪同不能自理的亲属使用厕所而设立的卫生间。

[第 58 条 · 第三卫生间的设立目的 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三卫生间的设立目的。第三卫生间供异性人士陪同不能自理的亲属使用。 -/
def thirdRestroomRequiresAssistancePurposeRule (restroom oppositeSex relative cannotSelfCare intendedForAccompaniment : Bool) : Bool :=
  restroom && oppositeSex && relative && cannotSelfCare && intendedForAccompaniment

theorem thirdRestroomRequiresAssistancePurpose : thirdRestroomRequiresAssistancePurposeRule true true true false true = false := by
  decide

example : thirdRestroomRequiresAssistancePurposeRule true true true true true = true := by decide
example : thirdRestroomRequiresAssistancePurposeRule true true true false true = false := by decide
```

</details>

> 第六十一条　本条例自2019年7月1日起施行。
> - 8 -
> - 7 -

[第 61 条 · 实施日期 · 查看 Lean 形式化](钦州市城市市容和环境卫生管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施日期。以年月日编码的日期比较，判断条例是否已施行。 -/
def dayBeforeCommencementInactiveRule (date : Nat) : Bool :=
  decide (20190701 ≤ date)

theorem dayBeforeCommencementInactive : dayBeforeCommencementInactiveRule 20190630 = false := by
  decide

example : dayBeforeCommencementInactiveRule 20190701 = true := by decide
example : dayBeforeCommencementInactiveRule 20190630 = false := by decide
```

</details>

### [钦州市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b)

按索引 2026-04-01 公布版本，2026-04-01 施行。

> 第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于三十日。
> 各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](钦州市立法条例.lean#L13)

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

> 第六十七条　条例自2016年4月1日起施行。

[第 67 条 · 何时开始施行 · 查看 Lean 形式化](钦州市立法条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。在有效公历日期按 YYYYMMDD 编码的前提下，2016年4月1日起达到本条记载的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachesCommencement (calendarDate : Nat) : Prop :=
  20160401 ≤ calendarDate

theorem commencement_monotone {date later : Nat}
    (reached : reachesCommencement date) (ordered : date ≤ later) :
    reachesCommencement later := by
  unfold reachesCommencement at *
  exact Nat.le_trans reached ordered

example : reachesCommencement 20160401 := by
  unfold reachesCommencement
  decide

example : ¬ reachesCommencement 20160331 := by
  unfold reachesCommencement
  decide
```

</details>

### [钦州市绩效管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e)

索引公布日 2023-10-11，施行日 2024-01-01。

> 第三条　绩效管理坚持党的领导，遵循聚焦发展、科学规范，多方参与、公开公正，注重实绩、奖惩并举，持续改进、提能增效的原则。

[第 3 条 · 绩效管理的参与与公开公正原则 · 查看 Lean 形式化](钦州市绩效管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绩效管理的参与与公开公正原则。以多方参与、公开、公正作为该组原则的检查项。 -/
def participationStandards (multiParty transparent fair : Bool) : Bool :=
  multiParty && transparent && fair

theorem participationTransparencyFairness (fair : Bool) :
    participationStandards true true fair = fair := by rfl

example : participationStandards true true true = true := by decide
example : participationStandards true true false = false := by decide
```

</details>

### [钦州市青年水闸东西干渠管理利用条例](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697)

索引公布日 2020-12-10，施行日 2021-01-01。

> 第十四条　除了符合青年水闸东西干渠管理利用专项规划或者公益性建设项目外，禁止在青年水闸东西干渠保护范围内新建、改建、扩建住宅、商业用房、办公用房、厂房、洗车场等不符合干渠功能设置的建筑物、构筑物和其他设施。

[第 14 条 · 干渠保护范围内不符合干渠功能设置的设施建设 · 查看 Lean 形式化](钦州市青年水闸东西干渠管理利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 干渠保护范围内不符合干渠功能设置的设施建设。保护范围内新建、改建或扩建不符合干渠功能设置的建筑物、构筑物和其他设施，原则上禁止。符合干渠管理利用专项规划或者属于公益性建设项目的，适用本条例外。 -/
inductive Article14Works where
  | newConstruction | reconstruction | expansion | other

def article14ListedWorks : Article14Works → Bool
  | .newConstruction | .reconstruction | .expansion => true
  | .other => false

def article14Prohibited
    (inProtectedArea incompatibleFacility : Bool)
    (works : Article14Works)
    (conformsToSpecialPlan publicInterestProject : Bool) : Bool :=
  inProtectedArea && incompatibleFacility && article14ListedWorks works &&
    !(conformsToSpecialPlan || publicInterestProject)

theorem article14_prohibition_requires_neither_exception
    {works : Article14Works} (listed : article14ListedWorks works = true)
    (conformsToSpecialPlan publicInterestProject : Bool) :
    article14Prohibited true true works conformsToSpecialPlan publicInterestProject = true ↔
      conformsToSpecialPlan = false ∧ publicInterestProject = false := by
  cases conformsToSpecialPlan <;> cases publicInterestProject <;>
    simp [article14Prohibited, listed]

example : article14Prohibited true true .newConstruction false false = true := by decide
example : article14Prohibited true true .expansion true false = false := by decide
example : article14Prohibited true true .reconstruction false true = false := by decide
example : article14Prohibited false true .newConstruction false false = false := by decide
example : article14Prohibited true false .newConstruction false false = false := by decide
example : article14Prohibited true true .other false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [钦州市传统村落保护与利用条例](原文/钦州市传统村落保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 分项义务](条文补录301.lean#L51) · [8](钦州市传统村落保护与利用条例.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L27) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 12 条 · 数量下限](条文补录101.lean#L26) · [第 13 条 · 期限余量](数值规则.lean#L24) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 分项义务](条文补录301.lean#L74) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L39) · [第 21 条 · 规划方案核对](条文补录1401.lean#L26) · [22](钦州市传统村落保护与利用条例.lean#L35) · [第 23 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 加强工作](条文补录1701.lean#L25) · [第 25 条 · 禁止行为](条文补录001.lean#L112) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 28 条 · 义务](行为规范001.lean#L43) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 31 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 主体许可行为](条文补录901.lean#L25) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 35 条 · 责任转致核对](条文补录3301.lean#L12) · [第 36 条 · 罚款区间](条文补录001.lean#L130) · [第 37 条 · 罚款区间](条文补录001.lean#L143) · [第 38 条 · 罚款区间](条文补录001.lean#L156) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 40 条 · 何时开始施行](条文补录001.lean#L170) |
| [钦州市停车场建设和管理条例](原文/钦州市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](钦州市停车场建设和管理条例.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 周期办理](条文补录1201.lean#L13) · [第 8 条 · 并列三项任务](条文补录1101.lean#L26) · [第 9 条 · 条件义务](条文补录401.lean#L41) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 支持事项](条文补录1501.lean#L26) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 13 条 · 条件禁止](条文补录401.lean#L54) · [14](钦州市停车场建设和管理条例.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L67) · [16](钦州市停车场建设和管理条例.lean#L41) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 条件义务](条文补录401.lean#L93) · [20](钦州市停车场建设和管理条例.lean#L56) · [第 21 条 · 分项义务](条文补录301.lean#L92) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 23 条 · 鼓励事项](条文补录1501.lean#L40) · [第 24 条 · 数量下限](条文补录101.lean#L39) · [25](钦州市停车场建设和管理条例.lean#L79) · [第 26 条 · 及时办理](条文补录1201.lean#L26) · [第 27 条 · 任一情形](条文补录001.lean#L183) · [第 28 条 · 分项义务](条文补录301.lean#L114) · [第 29 条 · 数量上限](条文补录101.lean#L53) · [第 30 条 · 制定文件](条文补录1601.lean#L38) · [第 31 条 · 条件义务](条文补录401.lean#L106) · [32](钦州市停车场建设和管理条例.lean#L98) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 罚款区间](数值规则.lean#L38) · [35](钦州市停车场建设和管理条例.lean#L112) · [第 36 条 · 罚款区间](条文补录001.lean#L203) · [第 37 条 · 何时开始施行](条文补录001.lean#L216) |
| [钦州市农贸市场管理条例](原文/钦州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [5](钦州市农贸市场管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 7 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 8 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 工作日数余量](条文补录001.lean#L229) · [第 12 条 · 并列公开核对](条文补录2301.lean#L26) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [15](钦州市农贸市场管理条例.lean#L37) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [18](钦州市农贸市场管理条例.lean#L61) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 数量下限](条文补录101.lean#L71) · [第 22 条 · 规定要求核对](条文补录1401.lean#L52) · [第 23 条 · 各级职责](条文补录701.lean#L14) · [第 24 条 · 法律法规转致](条文补录1001.lean#L26) · [第 25 条 · 罚款区间](数值规则.lean#L53) · [第 26 条 · 罚款区间](条文补录001.lean#L242) · [第 27 条 · 罚款区间](条文补录001.lean#L262) · [第 28 条 · 罚款区间](条文补录001.lean#L275) · [第 29 条 · 罚款区间](条文补录001.lean#L290) · [第 30 条 · 罚款区间](条文补录001.lean#L303) · [第 31 条 · 何时开始施行](条文补录001.lean#L318) |
| [钦州市历史文化街区保护条例](原文/钦州市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [3](钦州市历史文化街区保护条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 7 条 · 公示公开要求](条文补录2401.lean#L11) · [第 8 条 · 制定编制主体](条文补录2201.lean#L12) · [第 9 条 · 组织开展活动](条文补录1701.lean#L38) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 11 条 · 义务](行为规范001.lean#L61) · [第 12 条 · 规划方案核对](条文补录1401.lean#L65) · [13](钦州市历史文化街区保护条例.lean#L25) · [第 14 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 15 条 · 规定要求核对](条文补录1401.lean#L78) · [第 16 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L69) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 20 条 · 督促职责核对](条文补录2801.lean#L13) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 22 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L73) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L119) · [第 26 条 · 会同分工核对](条文补录4401.lean#L28) · [27](钦州市历史文化街区保护条例.lean#L39) · [第 28 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 29 条 · 义务](行为规范001.lean#L77) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 31 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 32 条 · 主体许可行为](条文补录901.lean#L38) · [第 33 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 34 条 · 条件义务](条文补录401.lean#L132) · [第 35 条 · 法律法规转致](条文补录1001.lean#L39) · [第 36 条 · 罚款区间](数值规则.lean#L66) · [第 37 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 38 条 · 何时开始施行](条文补录14201.lean#L28) |
| [钦州市坭兴陶土资源保护条例](原文/钦州市坭兴陶土资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L26) · [3](钦州市坭兴陶土资源保护条例.lean#L11) · [4](钦州市坭兴陶土资源保护条例.lean#L26) · [第 5 条 · 并列义务](条文补录401.lean#L145) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 主体权利行使](条文补录901.lean#L51) · [第 10 条 · 分句条件义务](条文补录601.lean#L92) · [第 11 条 · 义务](行为规范001.lean#L84) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L88) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [15](钦州市坭兴陶土资源保护条例.lean#L40) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [第 17 条 · 期限余量](数值规则.lean#L79) · [第 18 条 · 阶段义务](条文补录501.lean#L41) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 禁止行为](条文补录001.lean#L331) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 23 条 · 条件义务](条文补录401.lean#L171) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L92) · [第 26 条 · 法律法规转致](条文补录1001.lean#L52) · [27](钦州市坭兴陶土资源保护条例.lean#L62) · [第 28 条 · 罚款区间](条文补录001.lean#L349) · [第 29 条 · 罚款区间](条文补录001.lean#L362) · [第 30 条 · 同版引条前件](条文补录10201.lean#L12) · [第 31 条 · 同版引条前件](条文补录10201.lean#L30) · [32](钦州市坭兴陶土资源保护条例.lean#L85) · [第 33 条 · 何时开始施行](条文补录001.lean#L375) |
| [钦州市城市养犬管理规定](原文/钦州市城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 并列三项任务](条文补录1101.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 及时办理](条文补录1201.lean#L52) · [第 6 条 · 日数余量](条文补录001.lean#L388) · [7](钦州市城市养犬管理规定.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 日数余量](条文补录001.lean#L402) · [第 10 条 · 日数余量](条文补录001.lean#L419) · [第 11 条 · 日数余量](条文补录001.lean#L433) · [第 12 条 · 任一情形](条文补录001.lean#L447) · [第 13 条 · 公示公开要求](条文补录2401.lean#L24) · [第 14 条 · 立即办理](条文补录1201.lean#L65) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L152) · [17](钦州市城市养犬管理规定.lean#L25) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 19 条 · 法律法规转致](条文补录1001.lean#L65) · [第 20 条 · 罚款区间](条文补录001.lean#L464) · [第 21 条 · 罚款区间](条文补录001.lean#L478) · [第 22 条 · 罚款区间](条文补录001.lean#L491) · [第 23 条 · 罚款区间](条文补录001.lean#L504) · [第 24 条 · 罚款区间](条文补录001.lean#L517) · [25](施行日期.lean#L1) |
| [钦州市城市市容和环境卫生管理条例](原文/钦州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](钦州市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 主体权利行使](条文补录901.lean#L64) · [第 8 条 · 并列三项任务](条文补录1101.lean#L52) · [第 9 条 · 决定审批主体](条文补录2201.lean#L25) · [第 10 条 · 分项义务](条文补录301.lean#L174) · [11](钦州市城市市容和环境卫生管理条例.lean#L25) · [第 12 条 · 禁止](行为规范001.lean#L99) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [14](钦州市城市市容和环境卫生管理条例.lean#L39) · [第 15 条 · 禁止](行为规范001.lean#L103) · [第 16 条 · 并列公开核对](条文补录2301.lean#L40) · [第 17 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [19](钦州市城市市容和环境卫生管理条例.lean#L54) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [25](钦州市城市市容和环境卫生管理条例.lean#L68) · [第 26 条 · 禁止](行为规范001.lean#L107) · [第 27 条 · 义务](行为规范001.lean#L111) · [第 28 条 · 义务](行为规范001.lean#L115) · [第 29 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 30 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [32](钦州市城市市容和环境卫生管理条例.lean#L82) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 34 条 · 禁止](行为规范001.lean#L119) · [第 35 条 · 义务](行为规范001.lean#L123) · [第 36 条 · 并列三项任务](条文补录1101.lean#L65) · [第 37 条 · 分句条件义务](条文补录601.lean#L105) · [第 38 条 · 责任转致核对](条文补录3301.lean#L40) · [第 39 条 · 罚款区间](条文补录001.lean#L530) · [第 40 条 · 罚款区间](条文补录001.lean#L545) · [第 41 条 · 罚款区间](条文补录001.lean#L558) · [第 42 条 · 罚款区间](条文补录001.lean#L571) · [第 43 条 · 罚款区间](条文补录001.lean#L586) · [第 44 条 · 罚款区间](条文补录001.lean#L600) · [第 45 条 · 罚款区间](条文补录001.lean#L614) · [第 46 条 · 罚款区间](条文补录001.lean#L628) · [第 47 条 · 罚款区间](条文补录001.lean#L641) · [第 48 条 · 罚款区间](条文补录001.lean#L654) · [第 49 条 · 罚款区间](条文补录001.lean#L670) · [第 50 条 · 罚款区间](条文补录001.lean#L684) · [第 51 条 · 罚款区间](条文补录001.lean#L697) · [第 52 条 · 罚款区间](条文补录001.lean#L710) · [第 53 条 · 罚款区间](条文补录001.lean#L731) · [第 54 条 · 罚款区间](数值规则.lean#L94) · [第 55 条 · 罚款区间](条文补录001.lean#L744) · [第 56 条 · 罚款区间](条文补录001.lean#L757) · [第 57 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [58](钦州市城市市容和环境卫生管理条例.lean#L101) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 60 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [61](钦州市城市市容和环境卫生管理条例.lean#L115) |
| [钦州市立法条例](原文/钦州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 11 条 · 义务](行为规范001.lean#L130) · [第 12 条 · 组织活动](条文补录1701.lean#L77) · [第 13 条 · 条件义务](条文补录401.lean#L184) · [第 14 条 · 并列义务](条文补录401.lean#L197) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L65) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 18 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 20 条 · 阶段义务](条文补录501.lean#L67) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L26) · [第 26 条 · 决定审批主体](条文补录2201.lean#L38) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 31 条 · 过半数](条文补录101.lean#L94) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 33 条 · 条件义务](条文补录401.lean#L210) · [第 34 条 · 日数余量](条文补录001.lean#L770) · [第 35 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 37 条 · 过半数](条文补录101.lean#L107) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 39 条 · 可选决策程序](条文补录3101.lean#L68) · [第 40 条 · 可选办理方式](条文补录3101.lean#L82) · [第 41 条 · 决定审批主体](条文补录2201.lean#L51) · [第 42 条 · 派员职责核对](条文补录2801.lean#L39) · [第 43 条 · 条件义务](条文补录401.lean#L223) · [第 44 条 · 阶段义务](条文补录501.lean#L80) · [第 45 条 · 阶段义务](条文补录501.lean#L93) · [第 46 条 · 报告报送要求](条文补录2401.lean#L37) · [47](钦州市立法条例.lean#L13) · [第 48 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 49 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 50 条 · 可选决策程序](条文补录3101.lean#L96) · [第 51 条 · 日数余量](条文补录001.lean#L784) · [第 52 条 · 条件义务](条文补录401.lean#L236) · [第 53 条 · 办理管理主体](条文补录2201.lean#L64) · [第 54 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 55 条 · 限定方式与选择办理](条文补录13801.lean#L28) · [第 56 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 58 条 · 过半数](条文补录101.lean#L121) · [第 59 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 61 条 · 及时办理](条文补录1201.lean#L78) · [第 62 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 63 条 · 直接负责事项](条文补录801.lean#L116) · [第 64 条 · 条件许可行为](条文补录901.lean#L77) · [第 65 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 66 条 · 日数余量](条文补录001.lean#L798) · [67](钦州市立法条例.lean#L45) |
| [钦州市绩效管理条例](原文/钦州市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L193) · [3](钦州市绩效管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L137) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L141) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 14 条 · 义务](行为规范001.lean#L145) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 16 条 · 期限余量](数值规则.lean#L107) · [第 17 条 · 义务](行为规范001.lean#L149) · [第 18 条 · 义务](行为规范001.lean#L153) · [第 19 条 · 义务](行为规范001.lean#L157) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 21 条 · 条件义务](条文补录401.lean#L249) · [第 22 条 · 工作日数余量](条文补录001.lean#L813) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L161) · [第 25 条 · 可选行为记录](条文补录9901.lean#L12) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 27 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 28 条 · 义务](行为规范001.lean#L165) · [第 29 条 · 义务](行为规范001.lean#L169) · [第 30 条 · 责任转致核对](条文补录3301.lean#L68) · [第 31 条 · 任一情形](条文补录001.lean#L827) · [第 32 条 · 任一情形](条文补录001.lean#L843) · [第 33 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 34 条 · 何时开始施行](条文补录001.lean#L860) |
| [钦州市青年水闸东西干渠管理利用条例](原文/钦州市青年水闸东西干渠管理利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 义务](行为规范001.lean#L176) · [第 8 条 · 分项义务](条文补录301.lean#L210) · [第 9 条 · 义务](行为规范001.lean#L180) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 条件义务](条文补录401.lean#L262) · [第 12 条 · 义务](行为规范001.lean#L184) · [第 13 条 · 禁止行为](条文补录001.lean#L873) · [14](钦州市青年水闸东西干渠管理利用条例.lean#L11) · [第 15 条 · 前件与履行记录](条文补录10701.lean#L102) · [第 16 条 · 条件禁止](条文补录401.lean#L275) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L188) · [第 19 条 · 义务](行为规范001.lean#L192) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 21 条 · 并列行为核对](条文补录2301.lean#L54) · [第 22 条 · 统筹协调职责核对](条文补录2801.lean#L52) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 25 条 · 分项义务](条文补录301.lean#L227) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 27 条 · 责任转致核对](条文补录3301.lean#L82) · [第 28 条 · 罚款区间](条文补录001.lean#L893) · [第 29 条 · 罚款区间](数值规则.lean#L121) · [第 30 条 · 何时开始施行](条文补录001.lean#L906) |
| [钦州市中心城区绿化条例](原文/钦州市中心城区绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 主体权利行使](条文补录901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 比例下限](条文补录101.lean#L13) · [第 10 条 · 工作日数余量](条文补录001.lean#L14) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 规定要求核对](条文补录1401.lean#L13) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L14) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 21 条 · 工作日数余量](条文补录001.lean#L30) · [第 22 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 23 条 · 分项义务](条文补录301.lean#L14) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 禁止](行为规范001.lean#L24) · [第 26 条 · 禁止](行为规范001.lean#L28) · [第 27 条 · 工作日数余量](条文补录001.lean#L43) · [第 28 条 · 禁止行为](条文补录001.lean#L56) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 30 条 · 限期指令核对](条文补录2601.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L73) · [第 32 条 · 罚款区间](条文补录001.lean#L86) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 34 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L99) · [第 36 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 37 条 · 何时开始施行](条文补录14201.lean#L14) |
| [钦州市饮用水水源保护条例](原文/钦州市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L245) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 7 条 · 并列行为核对](条文补录2301.lean#L68) · [第 8 条 · 村居委员会职责](条文补录701.lean#L53) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 10 条 · 逐年办理](条文补录1201.lean#L91) · [第 11 条 · 登记备案要求](条文补录2401.lean#L50) · [第 12 条 · 分项禁止](条文补录301.lean#L261) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 禁止行为](条文补录001.lean#L919) · [第 16 条 · 分项禁止](条文补录301.lean#L279) · [第 17 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 分项义务](条文补录301.lean#L299) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 25 条 · 义务](行为规范001.lean#L199) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 27 条 · 加强工作](条文补录1701.lean#L103) · [第 28 条 · 层级履行核对](条文补录4701.lean#L43) · [第 29 条 · 责任转致核对](条文补录3301.lean#L96) · [第 30 条 · 罚款区间](数值规则.lean#L134) · [第 31 条 · 任一情形](条文补录001.lean#L940) · [第 32 条 · 任一情形](条文补录001.lean#L956) · [第 33 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 35 条 · 何时开始施行](条文补录14201.lean#L42) |
