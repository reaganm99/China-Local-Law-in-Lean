# 铜川市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 475 / 475 个可计条号，其中 461 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [铜川市中医药发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15)

索引公布日 2026-01-22，施行日 2026-04-01。

> 第一条　为了促进中医药传承创新发展，弘扬药王孙思邈中医药文化，建设中医药强市，保护人民健康，根据《中华人民共和国中医药法》、《陕西省中医药条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](铜川市中医药发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。弘扬药王孙思邈中医药文化属于制定条例的目的。 -/
def isStatedPurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3

theorem culturalPromotionIsPurpose : isStatedPurpose 1 = true := by decide

example : isStatedPurpose 1 = true := by decide
example : isStatedPurpose 4 = false := by decide
```

</details>

> 第七条　农业农村主管部门应当采取下列措施，促进中药材发展：
> （一）制定中药材种植技术规范，优化中药材生产区域布局。支持在铜川自建、共建中药材生产示范园和种子种苗繁育、种植养殖基地。引导中医药企业与种植养殖经营主体协作；
> （二）重点培育党参、黄芩、丹参、艾草、连翘、金银花、柴胡等道地药材。申请国家农产品地理标志、申报国家地理标志保护产品，注册地理标志商标，申报道地药材产品认证；
> （三）会同林业、财政部门扶持中药材种植养殖产业发展，加大中药材种植养殖有关的农机购置补贴、特色作物种植养殖专项补贴等，推行中药材种植养殖业保险。

[第 7 条 · 第二项地理标志事项 · 查看 Lean 形式化](铜川市中医药发展促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项地理标志事项。以事项编码区分地理标志申请、保护产品申报及商标注册，三项均列入主管部门的促进措施。 -/
def isGeographicalIndicationMeasure (task : Nat) : Bool :=
  task == 0 || task == 1 || task == 2

theorem trademarkRegistrationListed : isGeographicalIndicationMeasure 2 = true := by decide

example : isGeographicalIndicationMeasure 2 = true := by decide
example : isGeographicalIndicationMeasure 3 = false := by decide
```

</details>

> 第八条　市、县（区）人民政府及其有关部门应当采取下列措施，促进中医药产业发展：
> （一）将中医药科学研究和技术创新纳入科技创新规划，支持中医药科研平台建设，对中医药科研项目立项、评审、奖励给予扶持。支持医疗机构、科研机构、学术机构、院校与企业合作，推动中医药产学研用一体化协同创新发展，促进科研成果转化；
> （二）建立市级中医药研发中心和重点实验室。鼓励高等院校、科研机构、医疗机构、中药企业开展中药材、中药饮片、中成药的研发、生产和临床应用，开展中医医疗器械和中药制药设备研发；
> （三）支持以中药材为原材料的食品饮品、保健品、化妆品、中兽药等新产品的研发、生产和市场推广，延伸中药产业链；
> （四）鼓励建设标准化、集约化、规模化的现代中药材物流基地；
> （五）加强中药资源循环利用研究，对医疗机构、中药工业等产生的非药用部位、废弃物、副产物等实现高值化利用，推进中药产业绿色发展。

[第 8 条 · 第四项物流基地 · 查看 Lean 形式化](铜川市中医药发展促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项物流基地。市、县（区）人民政府及有关部门鼓励建设具有标准化、集约化、规模化特征的现代中药材物流基地。 -/
def isEncouragedLogisticsBase (modern standardized intensive scaled : Bool) : Bool :=
  modern && standardized && intensive && scaled

theorem qualifyingBaseEncouraged : isEncouragedLogisticsBase true true true true = true := by decide

example : isEncouragedLogisticsBase true true true true = true := by decide
example : isEncouragedLogisticsBase true true false true = false := by decide
```

</details>

### [铜川市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66)

索引公布日 2024-12-31，施行日 2025-05-01。

> 第九条　犬只收容留检场所应当建立、健全犬只防疫、鼓励领养及无害化处理等管理制度；不得从事犬只繁殖、非法营利活动；对收容的犬只，能够查明的，应当及时通知养犬人在十五日内认领，未认领的，视为遗弃犬；无人领养的无主犬，由犬只收容留检场所处理。

[第 9 条 · 可查明养犬人的收容犬认领 · 查看 Lean 形式化](铜川市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可查明养犬人的收容犬认领。可查明养犬人且通知后的十五日认领期限已经届满，仍未认领的收容犬视为遗弃犬。 -/
def deemedAbandoned (ownerIdentified notified claimed : Bool) (elapsedDays : Nat) : Bool :=
  ownerIdentified && notified && !claimed && decide (15 ≤ elapsedDays)

theorem unclaimedAtDeadlineDeemedAbandoned : deemedAbandoned true true false 15 = true := by decide

example : deemedAbandoned true true false 16 = true := by decide
example : deemedAbandoned true true false 14 = false := by decide
example : deemedAbandoned true true true 16 = false := by decide
```

</details>

> 第十三条　养犬人、犬只经营机构、动物诊疗机构和犬只收容留检场所等单位和个人，发现犬只染疫或者疑似染疫的，应当立即向农业农村部门或者动物疫病预防控制机构报告，并迅速采取隔离等控制措施，防止疫情传播。

[第 13 条 · 发现染疫或疑似染疫时的报告程序 · 查看 Lean 形式化](铜川市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现染疫或疑似染疫时的报告程序。发现犬只染疫或疑似染疫时，应立即向农业农村部门或动物疫病预防控制机构报告。 -/
def satisfiesReportDuty (known suspected immediate agriculture animalDiseaseControl : Bool) : Bool :=
  !(known || suspected) || (immediate && (agriculture || animalDiseaseControl))

theorem suspectedCasePromptReportToAgriculture :
    satisfiesReportDuty false true true true false = true := by decide

example : satisfiesReportDuty false true true false true = true := by decide
example : satisfiesReportDuty false true false true false = false := by decide
example : satisfiesReportDuty true false true false false = false := by decide
```

</details>

> 第十四条　从事犬只销售、美容、诊疗等经营活动的，应当遵守下列规定：
> （一）不得违反规定占用道路、桥梁等公共场所从事犬只经营活动；
> （二）不得在住宅小区居民用房从事犬只美容、诊疗等经营活动；
> （三）符合规定的防疫条件，依法建立健全并严格执行管理制度。
> （四）诊疗从业人员应当具有相应资质；
> （五）具备良好的排污、隔音设施；
> （六）不得销售本条例规定的烈性犬、大型犬和未接种狂犬病疫苗的犬只，并建立销售档案；
> （七）法律、法规的其他规定。

[第 14 条 · 住宅小区居民用房的经营限制 · 查看 Lean 形式化](铜川市养犬管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区居民用房的经营限制。犬只美容或诊疗业务在住宅小区居民用房内经营时属于第二项禁止情形。 -/
def residentialGroomingIsProhibitedRule (residentialUnit grooming treatment : Bool) : Bool :=
  residentialUnit && (grooming || treatment)

theorem residentialGroomingIsProhibited (a : Bool) : residentialGroomingIsProhibitedRule true true a = true := by
  simp [residentialGroomingIsProhibitedRule]

example : residentialGroomingIsProhibitedRule true false true = true := by decide
example : residentialGroomingIsProhibitedRule false true true = false := by decide
```

</details>

> 第十七条　违反本条例第七条第一款、第八条第三款规定，未定期为犬只进行狂犬病免疫接种或者未依法对死亡犬只进行无害化处理的，由农业农村部门依照《中华人民共和国动物防疫法》、《陕西省实施〈中华人民共和国动物防疫法〉办法》等规定进行处理。

[第 17 条 · 农业农村部门的处理职责 · 查看 Lean 形式化](铜川市养犬管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村部门的处理职责。未落实本条指明的任一义务，由农业农村部门依法处理。 -/
def eitherSpecifiedViolationReferredToAgricultureRule (omittedPeriodicDuty omittedDisposalDuty : Bool) : Bool :=
  omittedPeriodicDuty || omittedDisposalDuty

theorem eitherSpecifiedViolationReferredToAgriculture (a : Bool) : eitherSpecifiedViolationReferredToAgricultureRule a true = true := by
  simp [eitherSpecifiedViolationReferredToAgricultureRule]

example : eitherSpecifiedViolationReferredToAgricultureRule true false = true := by decide
example : eitherSpecifiedViolationReferredToAgricultureRule false false = false := by decide
```

</details>

### [铜川市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e)

按索引 2024-08-06 公布版本，2024-08-06 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](铜川市地方立法条例.lean#L13)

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

### [铜川市城市生活饮用水二次供水管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde)

索引公布日 2018-08-24，施行日 2018-12-01。

> 第二条　本条例所称城市生活饮用水二次供水（以下简称二次供水），是指通过二次供水设施将城市公共供水储存、加压后提供给用户的供水方式。
> 本条例所称二次供水设施，是指从城市公共供水管网取水点阀门位置至用户计量水表前设施的总称，包括泵房、水箱（池）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。

[第 2 条 · 二次供水方式的定义 · 查看 Lean 形式化](铜川市城市生活饮用水二次供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水方式的定义。公共供水通过设施储存、加压后向用户提供，缺少加压不满足定义。 -/
def secondarySupplyRequiresPressureRule (publicSupply throughFacilities stored pressurized delivered : Bool) : Bool :=
  publicSupply && throughFacilities && stored && pressurized && delivered

theorem secondarySupplyRequiresPressure (a b c d : Bool) : secondarySupplyRequiresPressureRule a b c false d = false := by
  simp [secondarySupplyRequiresPressureRule]

example : secondarySupplyRequiresPressureRule true true true true true = true := by decide
example : secondarySupplyRequiresPressureRule true true true false true = false := by decide
```

</details>

> 第九条　二次供水设施的设计方案须经卫生主管部门和供水单位参与技术审查。

[第 9 条 · 技术审查参与方 · 查看 Lean 形式化](铜川市城市生活饮用水二次供水管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术审查参与方。卫生主管部门与供水单位均须参与设计方案的技术审查。 -/
def designReviewRequiresSupplierRule (healthAuthority supplier : Bool) : Bool :=
  healthAuthority && supplier

theorem designReviewRequiresSupplier (a : Bool) : designReviewRequiresSupplierRule a false = false := by
  simp [designReviewRequiresSupplierRule]

example : designReviewRequiresSupplierRule true true = true := by decide
example : designReviewRequiresSupplierRule true false = false := by decide
```

</details>

> 第十条　二次供水设施的设计、施工，应当执行国家和本省有关规范和标准，并符合下列要求:
> （一）水表出户、一户一表、计量到户；
> （二）储水设施的容积、加压设施、管道口径符合与城市公共供水管网连接的条件和管理要求；
> （三）储水设施应当独立设置，生活饮用水、消防用水不得合用储水设施；
> （四）储水设施应当密封，防鼠、防尘、防渗漏、耐腐蚀；
> （五）涉水材料应当符合国家和本省相关质量标准和饮用水卫生标准，不得使用国家和本省明令禁止或淘汰的管材、配件、设备以及其他非环保储水设施；
> （六）储水设施和泵房周围2米范围内不得有污水管线，10米范围内不得设置化粪池、渗水井和其他有污染的设施，不得堆放有毒、有害、易腐蚀物质；
> （七）二次供水设施周边应当设置必要的安防设施；
> （八）法律、法规和规章规定的其他要求。

[第 10 条 · 第一项计量要求 · 查看 Lean 形式化](铜川市城市生活饮用水二次供水管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项计量要求。水表出户、一户一表和计量到户均是第一项的条件。 -/
def meteringRequiresHouseholdMeasurementRule (outside onePerHousehold householdMeasurement : Bool) : Bool :=
  outside && onePerHousehold && householdMeasurement

theorem meteringRequiresHouseholdMeasurement (a b : Bool) : meteringRequiresHouseholdMeasurementRule a b false = false := by
  simp [meteringRequiresHouseholdMeasurementRule]

example : meteringRequiresHouseholdMeasurementRule true true true = true := by decide
example : meteringRequiresHouseholdMeasurementRule true true false = false := by decide
```

</details>

> 第十一条　二次供水设施完工后，建设单位应当按照有关技术规范，进行冲洗、试压、消毒等，经具有法定资质的水质检测机构检测合格并出具《水质检测报告》。

[第 11 条 · 完工后的水质检测报告 · 查看 Lean 形式化](铜川市城市生活饮用水二次供水管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完工后的水质检测报告。合格报告须由具备法定资质的检测机构在检测合格后出具。 -/
def waterReportRequiresQualifiedTesterRule (qualified passed reportIssued : Bool) : Bool :=
  qualified && passed && reportIssued

theorem waterReportRequiresQualifiedTester (a b : Bool) : waterReportRequiresQualifiedTesterRule false a b = false := by
  simp [waterReportRequiresQualifiedTesterRule]

example : waterReportRequiresQualifiedTesterRule true true true = true := by decide
example : waterReportRequiresQualifiedTesterRule false true true = false := by decide
```

</details>

> 第十四条　二次供水设施运行维护管理单位应当建立健全二次供水设施运行维护管理工作制度、服务规范和安全操作规程，并遵守下列规定：
> （一）在用水低谷时间蓄水；
> （二）水泵机组运行噪音不得高于国家规定的环境噪声标准；
> （三）屋顶水箱及裸露在外的二次供水设施应当按照规范和异常寒冷天气正常供水的要求，采取防污、防腐、防冻措施；
> （四）及时修复、更新锈蚀、损坏、老化的二次供水设施及部件；
> （五）落实治安防范责任和突发事件应急管理措施，对二次供水设施实施封闭式管理；
> （六）建立二次供水设施运行维护管理档案，对运行情况、故障处理、清洗、消毒、检验、更新改造等逐一记录归档。

[第 14 条 · 运行维护档案 · 查看 Lean 形式化](铜川市城市生活饮用水二次供水管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运行维护档案。运行情况、故障处理、清洗、消毒、检验、更新改造须逐一记录归档。 -/
def maintenanceArchiveRequiresInspectionRule (operation faults cleaning disinfection inspection upgrades : Bool) : Bool :=
  operation && faults && cleaning && disinfection && inspection && upgrades

theorem maintenanceArchiveRequiresInspection (a b c d e : Bool) : maintenanceArchiveRequiresInspectionRule a b c d false e = false := by
  simp [maintenanceArchiveRequiresInspectionRule]

example : maintenanceArchiveRequiresInspectionRule true true true true true true = true := by decide
example : maintenanceArchiveRequiresInspectionRule true true true true false true = false := by decide
```

</details>

> 第十八条　直接从事二次供水设施运行维护、清洗消毒等工作的人员应当经卫生知识培训和健康检查，取得健康合格证明后方可上岗，并每年进行一次健康检查。

[第 18 条 · 直接作业人员的上岗前资格 · 查看 Lean 形式化](铜川市城市生活饮用水二次供水管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接作业人员的上岗前资格。直接作业人员须完成卫生知识培训及健康检查并取得健康合格证明后才可上岗。 -/
def directWorkRequiresHealthCertificateRule (training examined certificate : Bool) : Bool :=
  training && examined && certificate

theorem directWorkRequiresHealthCertificate (a b : Bool) : directWorkRequiresHealthCertificateRule a b false = false := by
  simp [directWorkRequiresHealthCertificateRule]

example : directWorkRequiresHealthCertificateRule true true true = true := by decide
example : directWorkRequiresHealthCertificateRule true true false = false := by decide
```

</details>

### [铜川市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266)

索引公布日 2020-08-11，施行日 2020-08-11。

> 第四条　市、区（县）精神文明建设指导委员会统一领导、统筹推进本区域内的文明行为促进工作，其所属的精神文明建设工作机构负责组织实施、指导协调、督促检查、评估考核等工作。

[第 4 条 · 指导委员会的统筹职责 · 查看 Lean 形式化](铜川市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指导委员会的统筹职责。市或区县指导委员会对本区域文明行为促进工作负有统一领导和统筹推进职责。 -/
def districtCommitteeCoordinatesLocalWorkRule (cityCommittee districtOrCountyCommittee withinJurisdiction : Bool) : Bool :=
  (cityCommittee || districtOrCountyCommittee) && withinJurisdiction

theorem districtCommitteeCoordinatesLocalWork  : districtCommitteeCoordinatesLocalWorkRule false true true = true := by rfl

example : districtCommitteeCoordinatesLocalWorkRule true false true = true := by decide
example : districtCommitteeCoordinatesLocalWorkRule true false false = false := by decide
```

</details>

> 第十一条　公民应当自觉维护社区文明，遵守下列规定：
> 不得乱搭乱建，不得在建筑物的阳台外、窗外、屋顶、楼道等空间吊挂、堆放物品；
> （二）有序停放车辆，不得占用、堵塞消防通道和车库出入口；
> （三）在室内进行装修装饰作业、使用电器乐器、健身娱乐等活动时，合理安排时间、采取有效措施，避免干扰他人正常生活；
> （四）夜间出入楼宇，应当控制声响，降低对他人的影响。

[第 11 条 · 社区停车 · 查看 Lean 形式化](铜川市文明行为促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区停车。有序停放且未占用、堵塞消防通道或车库出入口，才符合停车项要求。 -/
def garageObstructionViolatesParkingRuleRule (orderly obstructsFireLane obstructsGarageAccess : Bool) : Bool :=
  orderly && !(obstructsFireLane || obstructsGarageAccess)

theorem garageObstructionViolatesParkingRule (a b : Bool) : garageObstructionViolatesParkingRuleRule a b true = false := by
  simp [garageObstructionViolatesParkingRuleRule]

example : garageObstructionViolatesParkingRuleRule true false false = true := by decide
example : garageObstructionViolatesParkingRuleRule true false true = false := by decide
```

</details>

> 第十八条　公民应当文明饲养宠物，不得干扰他人正常生活，不得虐待、遗弃宠物，依法处理因宠物引起的纠纷。
> 携带犬只出户应当妥善管理，避免伤害或者影响他人，并遵守下列规范：
> 由完全民事行为能力人用牵引带牵领；
> （二）乘坐电梯或者上下楼梯，主动避让他人；
> （三）即时清理犬只排放的粪便；
> （四）不得携带宠物犬乘坐公共交通工具或者进入明令禁止宠物入内的场所。

[第 18 条 · 犬只出户的牵领 · 查看 Lean 形式化](铜川市文明行为促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只出户的牵领。牵领人须有完全民事行为能力，并须使用牵引带。 -/
def leashRequiredWhenLeadingDogRule (fullCivilCapacity usesLeash : Bool) : Bool :=
  fullCivilCapacity && usesLeash

theorem leashRequiredWhenLeadingDog (a : Bool) : leashRequiredWhenLeadingDogRule a false = false := by
  simp [leashRequiredWhenLeadingDogRule]

example : leashRequiredWhenLeadingDogRule true true = true := by decide
example : leashRequiredWhenLeadingDogRule false true = false := by decide
```

</details>

> 第二十条　公民应当文明使用互联网，遵德守法、理性表达，不得攻击谩骂、污蔑、歧视他人，自觉维护良好网络秩序。

[第 20 条 · 互联网文明表达禁止行为 · 查看 Lean 形式化](铜川市文明行为促进条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网文明表达禁止行为。攻击谩骂、污蔑或歧视他人均属于本条禁止行为。 -/
def defamationFallsUnderOnlineProhibitionRule (online abuse defamation discrimination : Bool) : Bool :=
  online && (abuse || defamation || discrimination)

theorem defamationFallsUnderOnlineProhibition (a b : Bool) : defamationFallsUnderOnlineProhibitionRule true a true b = true := by
  simp [defamationFallsUnderOnlineProhibitionRule]

example : defamationFallsUnderOnlineProhibitionRule true false false true = true := by decide
example : defamationFallsUnderOnlineProhibitionRule true false false false = false := by decide
```

</details>

> 第二十一条　倡导下列文明生活方式：
> 文明用餐，实行分餐制、使用公勺公筷，不浪费食物，不酗酒；
> （二）健康生活，锻炼身体、讲究卫生；
> （三）绿色出行，优先乘坐、使用公共交通工具；
> （四）节约水、电、气、油等公共资源；
> （五）分类投放生活垃圾；
> （六）文明、节俭办理喜庆或者丧葬祭扫事宜，减少对他人正常生活的干扰；
> （七）培养日常阅读习惯。

[第 21 条 · 绿色出行倡导 · 查看 Lean 形式化](铜川市文明行为促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色出行倡导。优先乘坐或使用公共交通工具属于本条倡导的绿色出行方式。 -/
def priorityPublicTransitIsEncouragedRule (prioritizesTransit ridesTransit usesTransit : Bool) : Bool :=
  prioritizesTransit && (ridesTransit || usesTransit)

theorem priorityPublicTransitIsEncouraged  : priorityPublicTransitIsEncouragedRule true false true = true := by rfl

example : priorityPublicTransitIsEncouragedRule true true false = true := by decide
example : priorityPublicTransitIsEncouragedRule false true true = false := by decide
```

</details>

> 第三十九条　违反本条例规定应当受到行政罚款处罚的，违法行为人通过自愿参加与文明行为促进工作相关的社会服务等方式，主动消除或者减轻违法行为危害后果的，行政执法部门可以依法从轻或者减轻罚款处罚。

[第 39 条 · 罚款裁量 · 查看 Lean 形式化](铜川市文明行为促进条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款裁量。应受行政罚款处罚且违法行为人以规定方式主动消除或减轻危害后果时，行政执法部门可以依法从轻或减轻罚款。 -/
def mitigationRequiresActiveRemediationRule (fineApplicable throughRelevantMeans eliminated reduced : Bool) : Bool :=
  fineApplicable && throughRelevantMeans && (eliminated || reduced)

theorem mitigationRequiresActiveRemediation (a b : Bool) : mitigationRequiresActiveRemediationRule a b false false = false := by
  simp [mitigationRequiresActiveRemediationRule]

example : mitigationRequiresActiveRemediationRule true true false true = true := by decide
example : mitigationRequiresActiveRemediationRule true true false false = false := by decide
```

</details>

### [铜川市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab)

索引公布日 2024-10-08，施行日 2024-10-08。

> 第一条　为了加强河道管理，确保河道行洪畅通和工程安全完整，保护和改善河道生态环境，发挥河道的综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《陕西省河道管理条例》等有关法律、法规，结合本市实际情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](铜川市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以序号编码河道管理、行洪畅通、工程安全完整、生态保护改善及综合效益五类目的。 -/
def isRiverManagementPurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3 || purpose == 4

theorem riverEcologyIsPurpose : isRiverManagementPurpose 3 = true := by decide

example : isRiverManagementPurpose 3 = true := by decide
example : isRiverManagementPurpose 5 = false := by decide
```

</details>

> 第三条　本条例所称河道管理范围是：有堤防的河道为两岸堤防之间的水域、滩地（包括可耕地）、行洪区，两岸堤防及护堤地；无堤防的河道，根据历史最高洪水位或者设计洪水位确定。
> 河道的具体管理范围，由市、县（区）人民政府划定并公告，由同级水行政主管部门设立明示界桩。

[第 3 条 · 具体管理范围公告和界桩 · 查看 Lean 形式化](铜川市河道管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体管理范围公告和界桩。政府划定并公告具体范围，同级水行政主管部门设立明示界桩。 -/
def boundaryProcedureComplete (delineated announced markedBySameLevelAuthority : Bool) : Bool :=
  delineated && announced && markedBySameLevelAuthority

theorem boundaryProcedureSatisfied : boundaryProcedureComplete true true true = true := by decide

example : boundaryProcedureComplete true true true = true := by decide
example : boundaryProcedureComplete true false true = false := by decide
```

</details>

> 第八条　河道防汛和清障工作实行市、县（区）、乡（镇）人民政府行政首长负责制。

[第 8 条 · 行政首长负责制 · 查看 Lean 形式化](铜川市河道管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政首长负责制。市、县（区）、乡（镇）三级对河道防汛和清障分别实行行政首长负责制。层级编码依上述次序自零起。 -/
def chiefResponsibilityApplies (level : Nat) (floodControl obstructionRemoval : Bool) : Bool :=
  (level == 0 || level == 1 || level == 2) && (floodControl || obstructionRemoval)

theorem townshipObstructionRemovalCovered : chiefResponsibilityApplies 2 false true = true := by decide

example : chiefResponsibilityApplies 2 false true = true := by decide
example : chiefResponsibilityApplies 3 true true = false := by decide
```

</details>

> 第十六条　在河道管理范围内禁止下列行为和活动：
> （一）修建围堤、阻水渠道、阻水道路等妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
> （二）种植阻水林木、高秆作物（堤防防护林除外）；
> （三）弃置垃圾、矿渣、石渣、煤灰、泥土等；
> （四）设置拦河渔具、围垦河流；
> （五）堆放、倾倒、掩埋、排放污染水体的物体；
> （六）在河道内清洗装贮过油类或者有毒污染物的车辆、容器；
> （七）法律、法规禁止的其他行为和活动。
> 在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。

[第 16 条 · 第一款第三项弃置垃圾 · 查看 Lean 形式化](铜川市河道管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三项弃置垃圾。河道管理范围内禁止弃置垃圾。 -/
def prohibitsGarbageDiscard (withinManagementArea discardsGarbage : Bool) : Bool :=
  withinManagementArea && discardsGarbage

theorem garbageDiscardWithinAreaProhibited : prohibitsGarbageDiscard true true = true := by decide

example : prohibitsGarbageDiscard true true = true := by decide
example : prohibitsGarbageDiscard false true = false := by decide
```

</details>

> 第十七条　禁止损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施。
> 不得擅自侵占或者拆毁旧堤、旧坝、老岸等工程。
> 禁止履带式机动车和其他超重、超限等影响堤防安全的机动车在堤顶行驶。
> 在防汛抢险期间，无关人员和车辆不得上堤。
> 因降雨雪等造成堤顶泥泞期间，禁止车辆通行，但执行紧急任务的防汛抢险、军事、公安、救护车辆除外。

[第 17 条 · 第四款抢险期间人员上堤 · 查看 Lean 形式化](铜川市河道管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款抢险期间人员上堤。防汛抢险期间，无关人员不得上堤。 -/
def prohibitsUnrelatedAccess (duringFloodResponse unrelated entersEmbankment : Bool) : Bool :=
  duringFloodResponse && unrelated && entersEmbankment

theorem unrelatedAccessDuringResponseProhibited : prohibitsUnrelatedAccess true true true = true := by decide

example : prohibitsUnrelatedAccess true true true = true := by decide
example : prohibitsUnrelatedAccess false true true = false := by decide
```

</details>

> 第二十条　在河道管理范围内进行下列活动，应当报经行政审批部门批准：
> （一）爆破、钻探、挖筑鱼塘；
> （二）采砂、取土、淘金、弃置砂石或者淤泥；
> （三）在河道滩地存放物料、修建厂房或者其他建筑设施；
> （四）在河道滩地开采地下资源及进行考古发掘；
> （五）其他影响河道和堤防安全的活动。

[第 20 条 · 第三项滩地存放物料 · 查看 Lean 形式化](铜川市河道管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项滩地存放物料。河道管理范围内在河道滩地存放物料须报行政审批部门批准。 -/
def materialStorageRequiresApproval (withinManagementArea onRiverBeach storesMaterial : Bool) : Bool :=
  withinManagementArea && onRiverBeach && storesMaterial

theorem riverBeachStorageNeedsApproval : materialStorageRequiresApproval true true true = true := by decide

example : materialStorageRequiresApproval true true true = true := by decide
example : materialStorageRequiresApproval true false true = false := by decide
```

</details>

> 第二十二条　根据堤防的重要程度、堤基土质条件等，水行政主管部门报经县级以上人民政府批准，可以在河道管理范围的相连地域，沿背河侧护堤地的边界向外划定堤防安全保护区。在堤防安全保护区内禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。

[第 22 条 · 保护区划定权限 · 查看 Lean 形式化](铜川市河道管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区划定权限。水行政主管部门经县级以上人民政府批准后，可以在河道管理范围相连地域划定保护区。模型仅核对主体、批准层级与区域相连条件。 -/
def meetsDesignationConditions (waterAuthority approvedByCountyOrHigher adjacentToManagementArea : Bool) : Bool :=
  waterAuthority && approvedByCountyOrHigher && adjacentToManagementArea

theorem approvedAdjacentDesignationMeetsConditions : meetsDesignationConditions true true true = true := by decide

example : meetsDesignationConditions true true true = true := by decide
example : meetsDesignationConditions true false true = false := by decide
```

</details>

> 第二十九条　市、县（区）人民政府应当坚持保护优先、柔性治水，恢复和改善河道生态：
> （一）建立水生态保护补偿机制，制定水量调度方案，保障河流生态流量；
> （二）合理使用再生水、雨洪水向河流补水，增加水体流动性；
> （三）科学开展增殖放流，提高河流水生物多样性和水体自身净化调节能力。

[第 29 条 · 第一项生态保护补偿与水量调度 · 查看 Lean 形式化](铜川市河道管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项生态保护补偿与水量调度。市、县（区）人民政府应建立水生态保护补偿机制、制定水量调度方案并保障河流生态流量。 -/
def fulfillsEcologicalFlowMeasures (compensation dispatchPlan ecologicalFlow : Bool) : Bool :=
  compensation && dispatchPlan && ecologicalFlow

theorem completeMeasuresFulfillItem : fulfillsEcologicalFlowMeasures true true true = true := by decide

example : fulfillsEcologicalFlowMeasures true true true = true := by decide
example : fulfillsEcologicalFlowMeasures true true false = false := by decide
```

</details>

> 第三十二条　违反本条例第十六条第一款第二项、第三项、第四项规定，在河道管理范围内种植阻水林木或者高秆作物的，弃置垃圾、矿渣、石渣、煤灰、泥土等，围垦河流的，由水行政主管部门除责令其纠正违法行为、采取补救措施外，可以并处警告、没收非法所得、五万元以下罚款。

[第 32 条 · 罚款数额上限 · 查看 Lean 形式化](铜川市河道管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款数额上限。对本条适用的违法行为，可以并处五万元以下罚款。金额以元计。 -/
def fineWithinCeiling (yuan : Nat) : Bool :=
  yuan <= 50000

theorem maximumFineWithinCeiling : fineWithinCeiling 50000 = true := by decide

example : fineWithinCeiling 50000 = true := by decide
example : fineWithinCeiling 50001 = false := by decide
```

</details>

> 第四十条　本条例规定的由有关行政管理部门处理的行政违法行为，根据相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。

[第 40 条 · 相对集中行政处罚权 · 查看 Lean 形式化](铜川市河道管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相对集中行政处罚权。按规定已确定集中处理的行政违法行为由综合行政执法部门处理。 -/
def usesCentralizedEnforcement (administrativeViolation assignedUnderConcentrationRules : Bool) : Bool :=
  administrativeViolation && assignedUnderConcentrationRules

theorem assignedViolationHandledCentrally : usesCentralizedEnforcement true true = true := by decide

example : usesCentralizedEnforcement true true = true := by decide
example : usesCentralizedEnforcement true false = false := by decide
```

</details>

> 第四十一条　本条例规定的由有关行政管理部门办理的行政事项，根据相对集中行政权规定已经确定集中由行政审批服务机构统一办理的，从其规定。

[第 41 条 · 相对集中行政权 · 查看 Lean 形式化](铜川市河道管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相对集中行政权。按规定已确定由行政审批服务机构统一办理的行政事项，从其规定。 -/
def usesCentralizedApprovalService (administrativeMatter assignedUnderConcentrationRules : Bool) : Bool :=
  administrativeMatter && assignedUnderConcentrationRules

theorem assignedMatterHandledCentrally : usesCentralizedApprovalService true true = true := by decide

example : usesCentralizedApprovalService true true = true := by decide
example : usesCentralizedApprovalService true false = false := by decide
```

</details>

### [铜川市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律法规规定视为生活垃圾的固体废物。

[第 3 条 · 生活垃圾的认定 · 查看 Lean 形式化](铜川市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾的认定。固体废物由日常生活或其服务活动产生，或者依法视为生活垃圾，即可归入生活垃圾。 -/
def statutoryDesignationSufficesForSolidWasteRule (solid daily service designated : Bool) : Bool :=
  solid && (daily || service || designated)

theorem statutoryDesignationSufficesForSolidWaste  : statutoryDesignationSufficesForSolidWasteRule true false false true = true := by rfl

example : statutoryDesignationSufficesForSolidWasteRule true false true false = true := by decide
example : statutoryDesignationSufficesForSolidWasteRule false true true true = false := by decide
```

</details>

> 第四条　生活垃圾分为以下四类：
> （一）可回收物，指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）有害垃圾，指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废电池、消毒剂、过期药品、废荧光灯管、水银体温计等；
> （三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，分为家庭厨余垃圾、餐厨垃圾和其他厨余垃圾，包括剩菜剩饭、菜帮菜叶、瓜皮果核、食物残渣等；
> （四）其他垃圾，指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。

[第 4 条 · 其他垃圾的排除条件 · 查看 Lean 形式化](铜川市生活垃圾分类管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾的排除条件。属于生活垃圾且可回收、有害和厨余三类均不适用时，归入其他垃圾。 -/
def recyclableWasteExcludedFromOtherRule (domestic recyclable harmful kitchen : Bool) : Bool :=
  domestic && !(recyclable || harmful || kitchen)

theorem recyclableWasteExcludedFromOther (a b c : Bool) : recyclableWasteExcludedFromOtherRule a true b c = false := by
  simp [recyclableWasteExcludedFromOtherRule]

example : recyclableWasteExcludedFromOtherRule true false false false = true := by decide
example : recyclableWasteExcludedFromOtherRule true true false false = false := by decide
```

</details>

> 第四十六条　政府鼓励、支持生活垃圾分类新技术、新工艺、新材料、新装备的研发利用，推进运用信息网络等科技手段提高生活垃圾分类管理智能化水平。

[第 46 条 · 政府鼓励支持的研发和利用 · 查看 Lean 形式化](铜川市生活垃圾分类管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府鼓励支持的研发和利用。符合生活垃圾分类用途且属于列举的新技术、新工艺、新材料或新装备的研发利用属于鼓励支持范围。 -/
def newEquipmentDevelopmentInSupportScopeRule (forClassification newTechnology newProcess newMaterial newEquipment developmentOrUse : Bool) : Bool :=
  forClassification && (newTechnology || newProcess || newMaterial || newEquipment) && developmentOrUse

theorem newEquipmentDevelopmentInSupportScope  : newEquipmentDevelopmentInSupportScopeRule true false false false true true = true := by rfl

example : newEquipmentDevelopmentInSupportScopeRule true false true false false true = true := by decide
example : newEquipmentDevelopmentInSupportScopeRule false false true false false true = false := by decide
```

</details>

> 第五十六条　经国务院或者省级人民政府批准设立的各类开发区依照市人民政府授权，在本区域内履行生活垃圾分类管理职责。

[第 56 条 · 开发区履职权限 · 查看 Lean 形式化](铜川市生活垃圾分类管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区履职权限。国务院或省级人民政府批准设立的开发区，经市人民政府授权在本区域履职。 -/
def zoneDutiesRequireCityAuthorizationRule (stateCouncil provincial cityAuthorization inZone : Bool) : Bool :=
  (stateCouncil || provincial) && cityAuthorization && inZone

theorem zoneDutiesRequireCityAuthorization (a b c : Bool) : zoneDutiesRequireCityAuthorizationRule a b false c = false := by
  simp [zoneDutiesRequireCityAuthorizationRule]

example : zoneDutiesRequireCityAuthorizationRule false true true true = true := by decide
example : zoneDutiesRequireCityAuthorizationRule true false true false = false := by decide
```

</details>

### [铜川市野生鸟类保护规定](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第一条　为了加强野生鸟类保护，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》、《陕西省实施〈中华人民共和国野生动物保护法〉办法》、《陕西省人民代表大会常务委员会关于加强野生鸟类保护的决定》等法律法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](铜川市野生鸟类保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。按原文顺序以零至三编码保护鸟类、维护生物多样性和生态平衡、推进生态文明建设及促进人与自然和谐共生。 -/
def isBirdProtectionPurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3

theorem ecologicalCivilizationIsPurpose : isBirdProtectionPurpose 2 = true := by decide

example : isBirdProtectionPurpose 2 = true := by decide
example : isBirdProtectionPurpose 4 = false := by decide
```

</details>

> 第二条　本规定所保护的野生鸟类，是指本行政区域内国家重点保护、省重点保护和有重要生态、科学、社会价值的野生鸟类，包括野生鸟类的蛋、幼体和成体。

[第 2 条 · 地域和保护类别 · 查看 Lean 形式化](铜川市野生鸟类保护规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和保护类别。本行政区域内属于国家重点、省重点或具重要生态科学社会价值类别的野生鸟类纳入保护。 -/
def isCoveredCategory (withinArea national provincial valuable : Bool) : Bool :=
  withinArea && (national || provincial || valuable)

theorem localProvincialCategoryCovered : isCoveredCategory true false true false = true := by decide

example : isCoveredCategory true false true false = true := by decide
example : isCoveredCategory false false true false = false := by decide
```

</details>

> 第八条　违反本规定的行为，依照《中华人民共和国野生动物保护法》、《陕西省实施〈中华人民共和国野生动物保护法〉办法》、《陕西省人民代表大会常务委员会关于加强野生鸟类保护的决定》及相关法律法规的规定处罚。

[第 8 条 · 处罚依据转引 · 查看 Lean 形式化](铜川市野生鸟类保护规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚依据转引。违反本规定的行为适用条文列举的国家法律、省级法规或决定，以及其他相关法律法规。 -/
def usesExternalPenaltyAuthority (violation nationalLaw provincialMeasures provincialDecision otherRelevantLaw : Bool) : Bool :=
  violation && (nationalLaw || provincialMeasures || provincialDecision || otherRelevantLaw)

theorem relevantLawCanSupplyPenaltyAuthority : usesExternalPenaltyAuthority true false false false true = true := by decide

example : usesExternalPenaltyAuthority true false false false true = true := by decide
example : usesExternalPenaltyAuthority true false false false false = false := by decide
```

</details>

> 第九条　经国务院或者省级人民政府批准设立的各类开发区依照市人民政府授权，在本区域内履行野生鸟类保护职责。

[第 9 条 · 开发区履职 · 查看 Lean 形式化](铜川市野生鸟类保护规定.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区履职。国务院或省政府批准设立的开发区依市政府授权在本区域内履行保护职责。 -/
def zoneExercisesDuties (stateApproved provinceApproved cityAuthorized inZone : Bool) : Bool :=
  (stateApproved || provinceApproved) && cityAuthorized && inZone

theorem authorizedProvincialZoneExercisesDuties : zoneExercisesDuties false true true true = true := by decide

example : zoneExercisesDuties false true true true = true := by decide
example : zoneExercisesDuties false true false true = false := by decide
```

</details>

### [铜川市陕甘边根据地照金革命旧址保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9)

索引公布日 2021-10-14，施行日 2021-10-14。

> 第一条　为了加强陕甘边根据地照金革命旧址保护，弘扬照金精神，传承红色基因，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《陕西省文物保护条例》和有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](铜川市陕甘边根据地照金革命旧址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。按原文顺序以零至三编码保护革命旧址、弘扬照金精神、传承红色基因和培育践行社会主义核心价值观。 -/
def isRevolutionarySitePurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3

theorem zhaojinSpiritIsPurpose : isRevolutionarySitePurpose 1 = true := by decide

example : isRevolutionarySitePurpose 1 = true := by decide
example : isRevolutionarySitePurpose 4 = false := by decide
```

</details>

> 第三条　本条例所称陕甘边根据地照金革命旧址，是指本市已被登记公布为不可移动文物，反映陕甘边根据地以照金为中心时期历史的遗址、遗迹和纪念设施，包括：
> （一）重要机构和重要会议旧址、遗址；
> （二）重要人物旧居、墓地、活动地；
> （三）重要事件和重大战斗遗址、遗迹；
> （四）具有重要影响的烈士事迹发生地或烈士墓地；
> （五）专题纪念馆、专题陈列馆等纪念设施。

[第 3 条 · 革命旧址定义的共同条件 · 查看 Lean 形式化](铜川市陕甘边根据地照金革命旧址保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 革命旧址定义的共同条件。以本市范围、登记公布为不可移动文物、反映照金中心时期历史与属于遗址遗迹或纪念设施为共同条件。 -/
def qualifiesAsHistoricSite (inCity registeredAndPublished reflectsPeriod qualifyingSiteType : Bool) : Bool :=
  inCity && registeredAndPublished && reflectsPeriod && qualifyingSiteType

theorem registeredLocalSiteQualifies : qualifiesAsHistoricSite true true true true = true := by decide

example : qualifiesAsHistoricSite true true true true = true := by decide
example : qualifiesAsHistoricSite true false true true = false := by decide
```

</details>

> 第三十九条　对歪曲、丑化、亵渎、否定照金革命旧址承载的革命历史和革命精神，破坏照金革命旧址等损害国家利益和社会公共利益的行为，检察机关可依法向人民法院提起公益诉讼。

[第 39 条 · 检察机关提起公益诉讼 · 查看 Lean 形式化](铜川市陕甘边根据地照金革命旧址保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察机关提起公益诉讼。对本条所述损害国家利益和社会公共利益的行为，检察机关可依法向人民法院提起公益诉讼。 -/
def allowsProcuratorialPublicInterestAction (specifiedConduct harmsProtectedInterests statutoryConditions : Bool) : Bool :=
  specifiedConduct && harmsProtectedInterests && statutoryConditions

theorem qualifyingConductCanSupportAction : allowsProcuratorialPublicInterestAction true true true = true := by decide

example : allowsProcuratorialPublicInterestAction true true true = true := by decide
example : allowsProcuratorialPublicInterestAction true false true = false := by decide
```

</details>

### [铜川市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39)

索引公布日 2025-09-29，施行日 2026-01-01。

> 第十七条　经国务院或者省级人民政府批准设立的各类开发区依照市人民政府授权，在本区域内履行饮用水水源地保护职责。

[第 17 条 · 开发区在本区域内履行饮用水水源地保护职责的条件 · 查看 Lean 形式化](铜川市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区在本区域内履行饮用水水源地保护职责的条件。国务院或者省级人民政府批准设立的开发区，依市人民政府授权在本区域内履行保护职责。 -/
def developmentZoneSourceWaterDuties
    (stateCouncilApproved provincialGovernmentApproved municipalAuthorized withinZone : Bool) : Bool :=
  (stateCouncilApproved || provincialGovernmentApproved) && municipalAuthorized && withinZone

theorem sourceWaterDutiesRequireMunicipalAuthorization
    (stateCouncilApproved provincialGovernmentApproved withinZone : Bool) :
    developmentZoneSourceWaterDuties stateCouncilApproved provincialGovernmentApproved false withinZone =
      false := by
  simp [developmentZoneSourceWaterDuties]

example : developmentZoneSourceWaterDuties true false true true = true := by decide
example : developmentZoneSourceWaterDuties false true true true = true := by decide
example : developmentZoneSourceWaterDuties true false false true = false := by decide
example : developmentZoneSourceWaterDuties true false true false = false := by decide
example : developmentZoneSourceWaterDuties false false true true = false := by decide
```

</details>

### [铜川市魏长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480)

索引公布日 2026-09-28。

> 第二十七条　本条例自2026年12月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [铜川市中医药发展促进条例](原文/铜川市中医药发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15) | 16 | [1](铜川市中医药发展促进条例.lean#L11) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [7](铜川市中医药发展促进条例.lean#L24) · [8](铜川市中医药发展促进条例.lean#L40) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 义务](行为规范001.lean#L24) · [第 12 条 · 义务](行为规范001.lean#L28) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 14 条 · 支持事项](条文补录1501.lean#L12) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 16 条 · 何时开始施行](条文补录001.lean#L14) |
| [铜川市养犬管理条例](原文/铜川市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 3 条 · 周期办理](条文补录1201.lean#L13) · [第 4 条 · 分项义务](条文补录301.lean#L62) · [第 5 条 · 明示途径核对](条文补录2701.lean#L12) · [第 6 条 · 直接禁止行为](条文补录14805.lean#L13) · [第 7 条 · 日数余量](条文补录001.lean#L27) · [第 8 条 · 期限余量](数值规则.lean#L11) · [9](铜川市养犬管理条例.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L85) · [第 11 条 · 完整前件与应办分支](条文补录14801.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L106) · [13](铜川市养犬管理条例.lean#L25) · [14](铜川市养犬管理条例.lean#L40) · [第 15 条 · 任一情形](条文补录001.lean#L42) · [第 16 条 · 罚款区间](条文补录001.lean#L65) · [17](铜川市养犬管理条例.lean#L61) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 19 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 20 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 21 条 · 何时开始施行](条文补录001.lean#L81) |
| [铜川市地方立法条例](原文/铜川市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L26) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 可选决策程序](条文补录3101.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L13) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 20 条 · 过半数](条文补录101.lean#L13) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 25 条 · 可选行为记录](条文补录9901.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L26) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L12) · [32](铜川市地方立法条例.lean#L13) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 过半数](条文补录101.lean#L26) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 可选办理方式](条文补录3101.lean#L82) · [第 39 条 · 条件义务](条文补录401.lean#L41) · [第 40 条 · 及时办理](条文补录1201.lean#L26) · [第 41 条 · 及时办理](条文补录1201.lean#L39) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 43 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 44 条 · 主体许可行为](条文补录901.lean#L12) · [第 45 条 · 决定审批主体](条文补录2201.lean#L12) · [第 46 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 47 条 · 过半数](条文补录101.lean#L41) · [第 48 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 49 条 · 制定编制主体](条文补录2201.lean#L25) · [第 50 条 · 决定审批主体](条文补录2201.lean#L38) · [第 51 条 · 义务](行为规范001.lean#L35) · [第 52 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 53 条 · 阶段义务](条文补录501.lean#L28) · [第 54 条 · 清单义务适用](条文补录2001.lean#L13) · [第 55 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 56 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 57 条 · 数量下限](条文补录101.lean#L54) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 60 条 · 条件义务](条文补录401.lean#L54) · [第 61 条 · 义务](行为规范001.lean#L39) · [第 62 条 · 阶段义务](条文补录501.lean#L41) · [第 63 条 · 义务](行为规范001.lean#L43) · [第 64 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 65 条 · 义务](行为规范001.lean#L47) · [第 66 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 68 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 69 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 70 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 71 条 · 当时授权分支核对](条文补录3701.lean#L26) · [第 72 条 · 过半数](条文补录101.lean#L66) · [第 73 条 · 主体权利行使](条文补录901.lean#L25) · [第 74 条 · 任一情形](条文补录001.lean#L94) · [第 75 条 · 日数余量](条文补录001.lean#L112) · [第 76 条 · 日数余量](条文补录001.lean#L125) · [第 77 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 78 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 79 条 · 条件许可行为](条文补录901.lean#L38) · [第 80 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 81 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 82 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 83 条 · 何时开始施行](条文补录14201.lean#L14) |
| [铜川市城市生活饮用水二次供水管理条例](原文/铜川市城市生活饮用水二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](铜川市城市生活饮用水二次供水管理条例.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 鼓励事项](条文补录1501.lean#L26) · [第 6 条 · 社会公开](条文补录1201.lean#L52) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 条件义务](条文补录401.lean#L67) · [9](铜川市城市生活饮用水二次供水管理条例.lean#L26) · [10](铜川市城市生活饮用水二次供水管理条例.lean#L40) · [11](铜川市城市生活饮用水二次供水管理条例.lean#L62) · [第 12 条 · 条件禁止](条文补录401.lean#L80) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [14](铜川市城市生活饮用水二次供水管理条例.lean#L76) · [第 15 条 · 义务](行为规范001.lean#L54) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 17 条 · 标准规范核对](条文补录1401.lean#L13) · [18](铜川市城市生活饮用水二次供水管理条例.lean#L96) · [第 19 条 · 义务](行为规范001.lean#L58) · [第 20 条 · 工作日数余量](条文补录001.lean#L138) · [第 21 条 · 并列义务](条文补录401.lean#L93) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 义务](行为规范001.lean#L62) · [第 24 条 · 罚款区间](条文补录001.lean#L152) · [第 25 条 · 罚款区间](条文补录001.lean#L165) · [第 26 条 · 罚款区间](数值规则.lean#L26) · [第 27 条 · 罚款区间](条文补录001.lean#L179) · [第 28 条 · 罚款区间](条文补录001.lean#L192) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 30 条 · 法律法规转致](条文补录1001.lean#L39) · [第 31 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 33 条 · 何时开始施行](条文补录001.lean#L206) |
| [铜川市文明行为促进条例](原文/铜川市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L143) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [4](铜川市文明行为促进条例.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L96) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 10 条 · 两项禁止](条文补录601.lean#L14) · [11](铜川市文明行为促进条例.lean#L24) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 13 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L100) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L104) · [第 17 条 · 加强工作](条文补录1701.lean#L12) · [18](铜川市文明行为促进条例.lean#L42) · [第 19 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [20](铜川市文明行为促进条例.lean#L61) · [21](铜川市文明行为促进条例.lean#L75) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 25 条 · 鼓励事项](条文补录1501.lean#L54) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 28 条 · 鼓励事项](条文补录1501.lean#L82) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 31 条 · 村居委员会职责](条文补录701.lean#L40) · [第 32 条 · 工作措施与目标分列核对](条文补录14804.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L108) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 35 条 · 条件许可行为](条文补录901.lean#L64) · [第 36 条 · 主体许可行为](条文补录901.lean#L77) · [第 37 条 · 任一情形](条文补录001.lean#L263) · [第 38 条 · 罚款区间](数值规则.lean#L52) · [39](铜川市文明行为促进条例.lean#L95) · [第 40 条 · 法律法规转致](条文补录1001.lean#L52) · [第 41 条 · 处分对象及认定核对](条文补录14802.lean#L29) · [第 42 条 · 何时开始施行](条文补录14201.lean#L45) |
| [铜川市河道管理条例](原文/铜川市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab) | 42 | [1](铜川市河道管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L159) · [3](铜川市河道管理条例.lean#L24) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [8](铜川市河道管理条例.lean#L38) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 11 条 · 制定编制主体](条文补录2201.lean#L51) · [第 12 条 · 条件禁止](条文补录401.lean#L132) · [第 13 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 并列两项任务](条文补录1101.lean#L52) · [第 15 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [16](铜川市河道管理条例.lean#L51) · [17](铜川市河道管理条例.lean#L72) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [20](铜川市河道管理条例.lean#L89) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [22](铜川市河道管理条例.lean#L107) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 24 条 · 组织实施主体](条文补录2201.lean#L64) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 26 条 · 周期办理](条文补录1201.lean#L78) · [第 27 条 · 义务](行为规范001.lean#L115) · [第 28 条 · 并列两项任务](条文补录1101.lean#L65) · [29](铜川市河道管理条例.lean#L120) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 罚款区间](条文补录001.lean#L278) · [32](铜川市河道管理条例.lean#L136) · [第 33 条 · 罚款区间](数值规则.lean#L65) · [第 34 条 · 罚款区间](条文补录001.lean#L294) · [第 35 条 · 罚款区间](条文补录001.lean#L307) · [第 36 条 · 法律法规转致](条文补录1001.lean#L65) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 38 条 · 条件许可行为](条文补录901.lean#L90) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [40](铜川市河道管理条例.lean#L149) · [41](铜川市河道管理条例.lean#L162) · [第 42 条 · 何时开始施行](条文补录14201.lean#L62) |
| [铜川市生活垃圾分类管理条例](原文/铜川市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L191) · [3](铜川市生活垃圾分类管理条例.lean#L11) · [4](铜川市生活垃圾分类管理条例.lean#L24) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 6 条 · 并列三项任务](条文补录1101.lean#L91) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 决定审批主体](条文补录2201.lean#L77) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 18 条 · 标准规范核对](条文补录1401.lean#L39) · [第 19 条 · 条件义务](条文补录401.lean#L158) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 22 条 · 并列三项任务](条文补录1101.lean#L117) · [第 23 条 · 并列两项任务](条文补录1101.lean#L130) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 25 条 · 标准规范核对](条文补录1401.lean#L52) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 27 条 · 加强工作](条文补录1701.lean#L25) · [第 28 条 · 组织活动](条文补录1701.lean#L38) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 政策表述与方式](条文补录1901.lean#L97) · [第 31 条 · 义务](行为规范001.lean#L137) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 34 条 · 义务](行为规范001.lean#L141) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 37 条 · 明示途径核对](条文补录2701.lean#L90) · [第 38 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 39 条 · 条件许可行为](条文补录901.lean#L103) · [第 40 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 42 条 · 条件许可行为](条文补录901.lean#L116) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 44 条 · 义务](行为规范001.lean#L145) · [第 45 条 · 加强工作](条文补录1701.lean#L51) · [46](铜川市生活垃圾分类管理条例.lean#L42) · [第 47 条 · 鼓励事项](条文补录1501.lean#L110) · [第 48 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 49 条 · 分句条件义务](条文补录601.lean#L66) · [第 50 条 · 义务](行为规范001.lean#L149) · [第 51 条 · 罚款区间](条文补录001.lean#L334) · [第 52 条 · 罚款区间](数值规则.lean#L94) · [第 53 条 · 责令事项核对](条文补录2601.lean#L12) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 55 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [56](铜川市生活垃圾分类管理条例.lean#L55) · [第 57 条 · 何时开始施行](条文补录14201.lean#L76) |
| [铜川市野生鸟类保护规定](原文/铜川市野生鸟类保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221) | 10 | [1](铜川市野生鸟类保护规定.lean#L11) · [2](铜川市野生鸟类保护规定.lean#L24) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 机构身份与可选事项记录](条文补录13401.lean#L28) · [第 6 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 分项禁止](条文补录301.lean#L39) · [8](铜川市野生鸟类保护规定.lean#L37) · [9](铜川市野生鸟类保护规定.lean#L50) · [第 10 条 · 何时开始施行](条文补录14201.lean#L90) |
| [铜川市陕甘边根据地照金革命旧址保护条例](原文/铜川市陕甘边根据地照金革命旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9) | 41 | [1](铜川市陕甘边根据地照金革命旧址保护条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](铜川市陕甘边根据地照金革命旧址保护条例.lean#L24) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L167) · [第 8 条 · 直接负责事项](条文补录801.lean#L101) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 10 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L171) · [第 13 条 · 普遍禁止](条文补录701.lean#L66) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 15 条 · 并列两项任务](条文补录1101.lean#L169) · [第 16 条 · 明确事项核对](条文补录3001.lean#L12) · [第 17 条 · 分项义务](条文补录301.lean#L285) · [第 18 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 禁止行为](条文补录001.lean#L362) · [第 21 条 · 并列依据核对](条文补录2301.lean#L26) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 24 条 · 办理管理主体](条文补录2201.lean#L90) · [第 25 条 · 办理管理主体](条文补录2201.lean#L103) · [第 26 条 · 阶段义务](条文补录501.lean#L106) · [第 27 条 · 分项义务](条文补录301.lean#L307) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 31 条 · 罚款上限](条文补录101.lean#L79) · [第 32 条 · 罚款区间](条文补录001.lean#L383) · [第 33 条 · 罚款区间](数值规则.lean#L109) · [第 34 条 · 罚款区间](条文补录001.lean#L398) · [第 35 条 · 罚款区间](条文补录001.lean#L411) · [第 36 条 · 罚款区间](条文补录001.lean#L424) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 38 条 · 法律法规转致](条文补录1001.lean#L117) · [39](铜川市陕甘边根据地照金革命旧址保护条例.lean#L42) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 41 条 · 何时开始施行](条文补录14201.lean#L107) |
| [铜川市饮用水水源地保护条例](原文/铜川市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L328) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 制定文件](条文补录1601.lean#L129) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 7 条 · 加强工作](条文补录1701.lean#L103) · [第 8 条 · 分项义务](条文补录301.lean#L344) · [第 9 条 · 及时办理](条文补录1201.lean#L104) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 12 条 · 罚款区间](数值规则.lean#L124) · [第 13 条 · 罚款区间](条文补录001.lean#L440) · [第 14 条 · 罚款区间](条文补录001.lean#L457) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L130) · [17](铜川市饮用水水源地保护条例.lean#L11) · [第 18 条 · 何时开始施行](条文补录001.lean#L471) |
| [铜川市大气污染防治条例](原文/铜川市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L127) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 公示公开要求](条文补录2401.lean#L11) · [第 6 条 · 及时办理](条文补录1201.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L69) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 9 条 · 指定事件之后的办理记录](条文补录14803.lean#L10) · [第 10 条 · 并列义务](条文补录401.lean#L119) · [第 11 条 · 并列两项任务](条文补录1101.lean#L39) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 主体许可行为](条文补录901.lean#L51) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L73) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 21 条 · 义务](行为规范001.lean#L77) · [第 22 条 · 义务](行为规范001.lean#L81) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 义务](行为规范001.lean#L85) · [第 27 条 · 罚款区间](数值规则.lean#L39) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 31 条 · 罚款区间](条文补录001.lean#L219) · [第 32 条 · 罚款区间](条文补录001.lean#L237) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 34 条 · 罚款区间](条文补录001.lean#L250) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 36 条 · 责任转致核对](条文补录3301.lean#L26) · [第 37 条 · 何时开始施行](条文补录14201.lean#L31) |
| [铜川市海绵城市建设管理条例](原文/铜川市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L175) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 并列四项任务](条文补录1101.lean#L78) · [第 8 条 · 职责分工事项](条文补录801.lean#L56) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 罚款区间](数值规则.lean#L78) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 义务](行为规范001.lean#L126) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 21 条 · 禁止](行为规范001.lean#L130) · [第 22 条 · 相邻行为分别核对权利与可选行为](条文补录17701.lean#L12) · [第 23 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 26 条 · 何时开始施行](条文补录001.lean#L321) |
| [铜川市耀州窑陶瓷发展促进条例](原文/铜川市耀州窑陶瓷发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L156) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 会同办理](条文补录1201.lean#L91) · [第 10 条 · 并列两项任务](条文补录1101.lean#L143) · [第 11 条 · 加强工作](条文补录1701.lean#L77) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 13 条 · 支持事项](条文补录1501.lean#L124) · [第 14 条 · 义务](行为规范001.lean#L160) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 16 条 · 分项义务](条文补录301.lean#L223) · [第 17 条 · 分项义务](条文补录301.lean#L242) · [第 18 条 · 分项义务](条文补录301.lean#L264) · [第 19 条 · 并列三项任务](条文补录1101.lean#L156) · [第 20 条 · 加强工作](条文补录1701.lean#L90) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 22 条 · 何时开始施行](条文补录001.lean#L349) |
| [铜川市魏长城保护条例](原文/铜川市魏长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L364) · [第 3 条 · 配合职责核对](条文补录2801.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 10 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 11 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L178) · [第 14 条 · 普遍禁止](条文补录701.lean#L79) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 推进职责核对](条文补录2801.lean#L52) · [第 18 条 · 组织开展活动](条文补录1701.lean#L116) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 26 条 · 责任转致核对](条文补录3301.lean#L68) · [27](施行日期.lean#L1) |
