# 遵义市地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 624 / 624 个可计条号，其中 608 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [遵义历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197)

索引公布日 2026-08-10，施行日 2026-08-15。

> 第十四条　红色文化遗产、土司文化遗产、地域特色文化遗产是历史文化名城保护工作的重点，具体包括：
> （一）以遵义会议为代表的革命纪念地体系，包括战斗遗址、名人住居、重要会议会址、红军长征行军路线等红色文化遗产；
> （二）以海龙屯世界文化遗产、杨粲墓、杨辉墓、养马城遗址等为代表的播州土司文化遗产；
> （三）酒文化、茶文化、尹珍文化、沙滩文化、抗战文化、浙大西迁文化、三线建设文化、民族民俗文化等其他地域特色文化遗产。

[第 14 条 · 重点保护类别 · 查看 Lean 形式化](遵义历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护类别。核对原文列举的三类重点保护遗产。 -/
inductive HeritageCategory where
  | red | bozhouTusi | regional | outsideListedCategories
def listedPriority : HeritageCategory → Bool
  | .outsideListedCategories => false
  | _ => true
theorem bozhou_is_protection_priority : listedPriority .bozhouTusi = true := rfl
example : listedPriority .regional = true := rfl
example : listedPriority .outsideListedCategories = false := rfl
```

</details>

> 第十六条　老城历史文化街区位于历史城区，其重点保护对象参照历史城区保护内容的相关规定。
> 高桥历史文化街区重点保护长征十二厂工业厂区的整体空间格局、肌理和风貌。
> 历史文化名镇重点保护习水县土城镇、赤水市大同镇、湄潭县永兴镇、正安县安场镇、道真仡佬族苗族自治县洛龙镇等国家和省级历史文化名镇；历史文化名村重点保护赤水市丙安乡丙安村、务川仡佬族苗族自治县大坪镇龙潭村、红花岗区新舟镇沙滩村、凤冈县绥阳镇玛瑙村等国家和省级历史文化名村。

[第 16 条 · 高桥街区 · 查看 Lean 形式化](遵义历史文化名城保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高桥街区。核对长征十二厂工业厂区三个重点保护要素。 -/
def gaoqiaoCoverage (layout fabric appearance : Bool) : Bool :=
  layout && fabric && appearance
theorem appearance_required_for_full_coverage : gaoqiaoCoverage true true false = false := rfl
example : gaoqiaoCoverage true true true = true := rfl
example : gaoqiaoCoverage true false true = false := rfl
```

</details>

> 第三十四条　在遵循保护规划的前提下，鼓励和支持对历史文化遗址进行合理利用，推动文化旅游产业发展，但不得破坏当地自然景观、人文景观和历史文化资源。

[第 34 条 · 历史文化遗址的合理利用 · 查看 Lean 形式化](遵义历史文化名城保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化遗址的合理利用。核对遵循规划以及不破坏三类景观和资源的条件。 -/
def useConditions (followsPlan naturalDamage culturalDamage resourceDamage : Bool) : Bool :=
  followsPlan && !(naturalDamage || culturalDamage || resourceDamage)
theorem resource_damage_bars_use : useConditions true false false true = false := rfl
example : useConditions true false false false = true := rfl
example : useConditions false false false false = false := rfl
```

</details>

> 第五十二条　本条例所称传统风貌建筑，是指除文物保护单位、历史建筑外，具有一定建成历史，对历史城区和历史文化街区、名镇、名村整体风貌特征形成具有价值和意义的建（构）筑物。

[第 52 条 · 传统风貌建筑的定义 · 查看 Lean 形式化](遵义历史文化名城保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌建筑的定义。核对时间和风貌价值，并排除文物保护单位与历史建筑。 -/
def traditionalStructure (hasHistory contributesRelicValue protectedUnit historicBuilding : Bool) : Bool :=
  hasHistory && contributesRelicValue && !(protectedUnit || historicBuilding)
theorem historic_building_excluded : traditionalStructure true true false true = false := rfl
example : traditionalStructure true true false false = true := rfl
example : traditionalStructure true true true false = false := rfl
```

</details>

### [遵义市农村公路管理养护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0)

索引公布日 2025-08-13，施行日 2025-10-01。

> 第二十条　县级人民政府交通运输主管部门或者乡镇人民政府（街道办事处）可以根据保护的需要，在乡道、村道、组道出入口设置必要的限高、限宽设施，但是不得影响消防和卫生急救等应急通行需要，不得向通行车辆收费。
> 县级人民政府交通运输主管部门可以在农村公路的重要路段和节点，经过法制和技术审核，合理设置符合国家标准的电子技术监控设备，并向社会公布设置地点，在醒目处设置告知标志。

[第 20 条 · 乡道、村道、组道出入口限高限宽设施 · 查看 Lean 形式化](遵义市农村公路管理养护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡道、村道、组道出入口限高限宽设施。对适格机关基于保护需要设置的设施，核对不妨碍应急通行、不收费。 -/
def clearanceFacilityConditions (authorized protectiveNeed obstructsEmergency charges : Bool) : Bool :=
  authorized && protectiveNeed && !(obstructsEmergency || charges)
theorem charging_disqualifies_clearance_facility : clearanceFacilityConditions true true false true = false := rfl
example : clearanceFacilityConditions true true false false = true := rfl
example : clearanceFacilityConditions true true true false = false := rfl
```

</details>

> 第二十五条　农村公路养护采取日常养护和养护工程相结合的方式进行。
> 日常养护包括日常保养和日常维修。
> 养护工程包括预防养护工程、修复养护工程、专项养护和应急养护工程。

[第 25 条 · 养护类型 · 查看 Lean 形式化](遵义市农村公路管理养护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护类型。区分日常养护与养护工程，按列举判定是否属养护工程。 -/
inductive Maintenance where
  | routineCare | routineRepair | preventive | restorative | special | emergency
def isMaintenanceProject : Maintenance → Bool
  | .routineCare | .routineRepair => false
  | _ => true
theorem emergency_maintenance_is_project : isMaintenanceProject .emergency = true := rfl
example : isMaintenanceProject .restorative = true := rfl
example : isMaintenanceProject .routineRepair = false := rfl
```

</details>

### [遵义市凤凰山国家森林公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de)

索引公布日 2021-10-08，施行日 2021-12-01。

> 第四条　凤凰山公园实行林长制，设立市、区、街道（镇）、社区（村）四级林长，落实森林资源保护责任。

[第 4 条 · 四级林长 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四级林长。市、区、街道（镇）、社区（村）均设林长。 -/
def forestChiefTiers (city district township community : Bool) : Bool := city && district && township && community

theorem forestChiefTiersTest : forestChiefTiers true true true true = true := by decide

example : forestChiefTiers true true true true = true := by decide
example : forestChiefTiers true true false true = false := by decide
```

</details>

> 第十五条　在凤凰山公园内举办大型群众性活动，活动承办者应当依法向公安机关申请安全许可。公安机关批准前应当征求相关主管部门、凤凰山公园管理机构或者烈士陵园管理机构的意见。

[第 15 条 · 大型群众活动批准前征询 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型群众活动批准前征询。公园内大型群众活动在公安机关批准之前，应当征求所列部门或管理机构意见。 -/
def parkEventConsultation (park large before department parkOffice cemetery : Bool) : Bool := !(park && large) || (before && (department || parkOffice || cemetery))

theorem parkEventConsultationTest : parkEventConsultation true true true false true false = true := by decide

example : parkEventConsultation true true true false true false = true := by decide
example : parkEventConsultation true true false false true false = false := by decide
```

</details>

> 第二十一条　凤凰山公园内禁止下列妨害公园管理秩序的行为：
> （一）占道经营；
> （二）搭建健身设施；
> （三）违规铺设光纤、电缆、电源线等管线；
> （四）损毁、移动公共服务设施和各种标识；
> （五）驾驶车辆进入凤凰山公园核心区，但应急、管护、经批准开展公务活动的车辆和核心区内居住群众基于正常生产生活需要驾驶车辆进入的除外；
> （六）法律法规禁止的其他行为。

[第 21 条 · 核心区车辆通行 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心区车辆通行。核心区禁入规则对符合列明用途的车辆设有例外。 -/
def parkVehicleAllowed (core emergency maintenance approvedOfficial residentRoutine : Bool) : Bool := !core || emergency || maintenance || approvedOfficial || residentRoutine

theorem parkVehicleAllowedTest : parkVehicleAllowed true false false true false = true := by decide

example : parkVehicleAllowed true false false true false = true := by decide
example : parkVehicleAllowed true false false false false = false := by decide
```

</details>

> 第三十三条　凤凰山公园管理机构可以按照公园总体规划、专项规划和详细规划，建设生物多样性展览馆、森林康养基地等体现公园资源特色的多功能互动平台，合理利用森林资源。

[第 33 条 · 互动平台规划依据 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互动平台规划依据。公园管理机构可依照总体规划、专项规划和详细规划建设体现公园资源特色的互动平台。 -/
def parkPlatformPlans (manager general special detailed : Bool) : Bool := manager && general && special && detailed

theorem parkPlatformPlansTest : parkPlatformPlans true true true true = true := by decide

example : parkPlatformPlans true true true true = true := by decide
example : parkPlatformPlans true true false true = false := by decide
```

</details>

> 第三十九条　对未在烈士陵园安葬的红军烈士，烈士陵园管理机构可以根据有关法律法规并征得烈士遗属同意，将红军烈士迁入烈士陵园。
> 在烈士陵园安葬或者安放红军烈士遗骨，应当举行安葬或者安放仪式。

[第 39 条 · 迁入烈士陵园 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 迁入烈士陵园。管理机构可依法并取得遗属同意后，将尚未在该陵园安葬的红军烈士迁入。 -/
def martyrTransfer (manager redArmy alreadyBuried lawful consent : Bool) : Bool := manager && redArmy && !alreadyBuried && lawful && consent

theorem martyrTransferTest : martyrTransfer true true false true true = true := by decide

example : martyrTransfer true true false true true = true := by decide
example : martyrTransfer true true false true false = false := by decide
```

</details>

> 第四十三条　邓萍墓、红军卫生员墓、老鸦山红军战斗遗址等文物保护单位，应当按照文物保护法律法规实施保护。

[第 43 条 · 文物保护义务 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物保护义务。所列墓葬及战斗遗址等文物保护单位依文物保护法律法规实施保护。 -/
def parkRelicProtection (listed protectedLawfully : Bool) : Bool := !listed || protectedLawfully

theorem parkRelicProtectionTest : parkRelicProtection true true = true := by decide

example : parkRelicProtection true true = true := by decide
example : parkRelicProtection true false = false := by decide
```

</details>

> 第四十八条　违反本条例第三十六条、第三十七条规定，情节较轻的，由烈士陵园管理机构及时劝阻，给予批评教育、责令改正；情节较重，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；造成损失的，依法承担赔偿责任。

[第 48 条 · 损失赔偿 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损失赔偿。违反第三十六条或第三十七条规定造成损失的，依法承担赔偿责任。 -/
def cemeteryCompensation (article36 article37 loss : Bool) : Bool := (article36 || article37) && loss

theorem cemeteryCompensationTest : cemeteryCompensation false true true = true := by decide

example : cemeteryCompensation false true true = true := by decide
example : cemeteryCompensation true false false = false := by decide
```

</details>

> 第四十九条　国家机关及其工作人员在凤凰山公园保护工作中，有下列情形尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）违反凤凰山公园总体规划、专项规划和详细规划，为建设项目占用凤凰山公园林地提供便利的；
> （二）在实施相关规划许可时，违反本条例第十三条第二款规定的；
> （三）不认真履行监督管理职责，导致凤凰山公园发生重大安全事故的；
> （四）在凤凰山公园保护工作中有其他玩忽职守、滥用职权、徇私舞弊行为的。

[第 49 条 · 直接责任人员处分 · 查看 Lean 形式化](遵义市凤凰山国家森林公园保护条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员处分。具备列明的任一违法失职情形、尚不构成犯罪的，对直接责任人员依法处分。 -/
def parkDiscipline (direct improperConvenience improperPermit accidentThroughNeglect otherMisconduct crime : Bool) : Bool := direct && (improperConvenience || improperPermit || accidentThroughNeglect || otherMisconduct) && !crime

theorem parkDisciplineTest : parkDiscipline true false false true false false = true := by decide

example : parkDiscipline true false false true false false = true := by decide
example : parkDiscipline true false false true false true = false := by decide
```

</details>

### [遵义市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04)

按索引 2025-03-31 公布版本，2025-04-01 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](遵义市地方立法条例.lean#L13)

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

> 第五十条　地方性法规的修改与废止程序，适用本条例立法程序有关规定。

[第 50 条 · 全文 · 查看 Lean 形式化](遵义市地方立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。地方性法规修改与废止适用本条例立法程序。 -/
def legislativeProcedureApplies50 (localRegulation amendment repeal : Bool) : Bool := localRegulation && (amendment || repeal)
theorem legislativeProcedureApplies50Positive : legislativeProcedureApplies50 true false true = true := rfl
example : legislativeProcedureApplies50 true false true = true := rfl
example : legislativeProcedureApplies50 false true true = false := rfl
```

</details>

### [遵义市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52)

索引公布日 2022-10-25，施行日 2023-01-01。

> 第二条　本条例适用于本市主城区、县（市）人民政府所在地的城市规划区内城市绿化规划、建设、保护和管理。
> 前款所称主城区，是指市辖区、新蒲新区和绥阳县南部的集中建设区范围，包括红花岗区所辖街道和深溪镇、巷口镇，汇川区所辖街道和团泽镇，播州区所辖街道和三岔镇、芶江镇、三合镇、龙坪镇，新蒲新区所辖街道和新舟镇、虾子镇、喇叭镇，绥阳县所辖街道和风华镇、蒲场镇、郑场镇。

[第 2 条 · 地域与事项 · 查看 Lean 形式化](遵义市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项。城市绿化事项在主城区或县市政府所在地的城市规划区内适用。 -/
def greeningScope (mainArea countySeatUrbanPlan greening : Bool) : Bool := greening && (mainArea || countySeatUrbanPlan)

theorem greeningScopeTest : greeningScope true false true = true := by decide

example : greeningScope true false true = true := by decide
example : greeningScope false false true = false := by decide
```

</details>

> 第三条　城市绿化坚持政府主导、社会参与、生态优先、科学规划、因地制宜、建管并重的原则。

[第 3 条 · 绿化工作原则 · 查看 Lean 形式化](遵义市城市绿化条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化工作原则。政府主导、社会参与、生态优先、科学规划、因地制宜、建管并重共同适用。 -/
def greeningPrinciples (government participation ecology planning locality upkeep : Bool) : Bool := government && participation && ecology && planning && locality && upkeep

theorem greeningPrinciplesTest : greeningPrinciples true true true true true true = true := by decide

example : greeningPrinciples true true true true true true = true := by decide
example : greeningPrinciples true true true true true false = false := by decide
```

</details>

> 第二十三条　具备绿化条件的室外公共停车场、停车位，应当配植庇荫乔木、建设绿化隔离带、铺设植草地坪，建成林荫停车场、停车位。

[第 23 条 · 室外公共停车绿化 · 查看 Lean 形式化](遵义市城市绿化条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室外公共停车绿化。具备绿化条件的室外公共停车场、位需要庇荫乔木、绿化隔离带和植草地坪。 -/
def parkingGreening (eligible trees strip grassPavement : Bool) : Bool := !eligible || (trees && strip && grassPavement)

theorem parkingGreeningTest : parkingGreening true true true true = true := by decide

example : parkingGreening true true true true = true := by decide
example : parkingGreening true true false true = false := by decide
```

</details>

> 第二十四条　城市绿地的养护管理责任人按照以下原则确定：
> （一）政府投资建设的绿地，由政府指定或者委托的单位负责；
> （二）单位土地使用权范围内的绿地，由该单位负责；
> （三）居住区绿地，实行物业管理的，由业主或者业主委托的物业服务企业负责；未实行物业管理的，由所在地的乡镇人民政府或者街道办事处负责；
> （四）建设工程范围内保留的绿地，在建设期间由建设单位负责；
> （五）城市规划区内集体所有的绿地，由该集体负责。
> 前款规定以外的绿地，由所在地的乡镇人民政府或者街道办事处负责。

[第 24 条 · 居住区绿地养护 · 查看 Lean 形式化](遵义市城市绿化条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住区绿地养护。实行物业管理的由业主或其委托企业负责，否则由所在地乡镇政府或街道办事处负责。 -/
def residentialUpkeep (propertyManaged owner delegatedCompany localOffice : Bool) : Bool := if propertyManaged then owner || delegatedCompany else localOffice

theorem residentialUpkeepTest : residentialUpkeep true false true false = true := by decide

example : residentialUpkeep true false true false = true := by decide
example : residentialUpkeep false false true false = false := by decide
```

</details>

> 第二十五条　城市绿化养护管理责任人应当按照城市绿化养护管理技术规范实施养护管理，接受城市绿化行政主管部门的监督和指导，履行以下责任：
> （一）及时修复损坏的绿化设施；
> （二）适时补植更新死亡缺株的植物；
> （三）及时防治病虫害；
> （四）适时修剪植物，排除安全隐患；
> （五）其他法律、法规或者有关规定中规定的绿化养护管理责任。

[第 25 条 · 养护责任中的设施修复 · 查看 Lean 形式化](遵义市城市绿化条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护责任中的设施修复。绿化设施发生损坏时，养护管理责任人应及时修复。 -/
def facilityRepair (damaged timelyRepair : Bool) : Bool := !damaged || timelyRepair

theorem facilityRepairTest : facilityRepair true true = true := by decide

example : facilityRepair true true = true := by decide
example : facilityRepair true false = false := by decide
```

</details>

> 第四十一条　违反本条例第三十五条规定，损害城市绿地、树木和绿化设施的，由综合行政执法部门责令停止违法行为，限期改正，逾期不改正的，按照下列规定给予处罚：
> （一）违反第一项规定，情节轻微的，给予批评教育；拒不改正的，处以警告或者20元罚款；
> （二）违反第二项、第三项、第四项、第五项规定，情节轻微的，处以100元以上500元以下罚款；情节严重的，处以500元以上1000元以下罚款；
> （三）违反第六项规定，情节轻微的，处以100元以上500元以下罚款；情节严重的，处以500元以上1000元以下罚款；造成树木死亡的，按照擅自砍伐树木的规定予以处罚。
> 前款违法行为，造成损失的，应当依法承担赔偿责任。

[第 41 条 · 第二项至第五项的罚款区间 · 查看 Lean 形式化](遵义市城市绿化条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项至第五项的罚款区间。责令停止、限期改正后逾期未改的，轻微和严重档适用各自的闭区间。 -/
def greeningFineRange (overdue serious : Bool) (yuan : Nat) : Bool := overdue && (if serious then decide (500 ≤ yuan ∧ yuan ≤ 1000) else decide (100 ≤ yuan ∧ yuan ≤ 500))

theorem greeningFineRangeTest : greeningFineRange true false 100 = true := by decide

example : greeningFineRange true false 100 = true := by decide
example : greeningFineRange true true 499 = false := by decide
```

</details>

> 第四十二条　城市绿化行政主管部门和其他有关部门及其工作人员违反本条例规定，在城市绿化规划、建设、保护或者管理工作中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，对直接责任的主管人员和其他直接责任人员依法给予处分。

[第 42 条 · 直接责任人员处分 · 查看 Lean 形式化](遵义市城市绿化条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员处分。城市绿化部门等在相关工作中存在所列失职等行为、尚不构成犯罪时，对直接责任人员依法处分。 -/
def greeningDiscipline (direct neglect abuse favoritism crime : Bool) : Bool := direct && (neglect || abuse || favoritism) && !crime

theorem greeningDisciplineTest : greeningDiscipline true true false false false = true := by decide

example : greeningDiscipline true true false false false = true := by decide
example : greeningDiscipline true true false false true = false := by decide
```

</details>

### [遵义市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260)

索引公布日 2026-10-08，施行日 2026-11-01。

> 第六条　村（居）民委员会应当发挥基层群众性自治组织作用，协助乡镇人民政府、街道办事处做好居家养老服务工作，定期探访独居、留守、失能、重残、退役军人、计划生育特殊家庭等居家老年人，掌握老年人基本情况，依法督促赡养人、扶养人履行赡养、扶养义务，反映居家老年人的服务需求，组织开展互助养老、志愿服务、文体娱乐等活动。

[第 6 条 · 居家养老定期探访 · 查看 Lean 形式化](遵义市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家养老定期探访。村居民委员会对独居、留守、失能、重残、退役军人或计划生育特殊家庭等居家老年人承担定期探访。 -/
def elderVisitRequired (homeOlder alone leftBehind disabled severelyDisabled veteran specialFamily : Bool) : Bool := homeOlder && (alone || leftBehind || disabled || severelyDisabled || veteran || specialFamily)

theorem elderVisitRequiredTest : elderVisitRequired true true false false false false false = true := by decide

example : elderVisitRequired true true false false false false false = true := by decide
example : elderVisitRequired false true false false false false false = false := by decide
```

</details>

> 第三十二条　本条例自2026年11月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [遵义市海龙屯保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12)

索引公布日 2018-04-16，施行日 2018-07-01。

> 第二条　海龙屯保护以及在海龙屯保护区域内从事游览、考察等及其相关管理活动，应当遵守本条例。
> 本条例所称海龙屯（古籍文本和文物本体相关碑刻称龙岩囤，民间约定俗成称海龙囤）是指列入《世界遗产名录》和全国重点文物保护单位的古播州杨氏土司军事防御城堡遗址，主要包括城防设施、行政及生活设施、手工业设施、交通设施以及水井遗迹等。
> 海龙屯保护区域包括保护范围（即面积160.42公顷的遗产区）和建设控制地带（即面积1127.79公顷的缓冲区），具体范围以国家文物局审核、省人民政府批准的海龙屯保护管理规划确定的界线为准。

[第 2 条 · 海龙屯保护区域及活动 · 查看 Lean 形式化](遵义市海龙屯保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海龙屯保护区域及活动。保护海龙屯本身，或者在经批准规划划定的遗产区或缓冲区内从事相关活动，适用条例。 -/
def hailongtunScope (protecting heritage buffer relatedActivity : Bool) : Bool := protecting || ((heritage || buffer) && relatedActivity)

theorem hailongtunScopeTest : hailongtunScope false false true true = true := by decide

example : hailongtunScope false false true true = true := by decide
example : hailongtunScope false false false true = false := by decide
```

</details>

> 第二十二条　海龙屯保护范围内禁止进行可能影响海龙屯本体及其环境安全性、完整性的活动，不得进行爆破、钻探、挖掘等作业。因保护需要进行爆破、钻探、挖掘等作业的，应当采取保护措施并依照程序报请批准后实施。

[第 22 条 · 遗产区一般活动禁令 · 查看 Lean 形式化](遵义市海龙屯保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗产区一般活动禁令。遗产区内禁止可能影响本体及其环境安全性或完整性的活动。 -/
def heritageIntegrityBan (heritage threatensSafety threatensIntegrity : Bool) : Bool := heritage && (threatensSafety || threatensIntegrity)

theorem heritageIntegrityBanTest : heritageIntegrityBan true false true = true := by decide

example : heritageIntegrityBan true false true = true := by decide
example : heritageIntegrityBan false false true = false := by decide
```

</details>

> 第二十八条　海龙屯建设控制地带内，禁止下列行为：
> 1.  盗伐、滥伐林木；
> 2.  将林地改为非林地；
> 3.  侵占河道、污染水体；
> 4.  开山、采石、采矿、取土；
> （五）生产爆炸性、易燃性、放射性、毒害性、腐蚀性物品；
> （六）损坏旅游、交通、供水、供电、消防、污染防治等基础设施；
> （七）法律法规禁止的其他行为。

[第 28 条 · 建设控制地带的水体保护 · 查看 Lean 形式化](遵义市海龙屯保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带的水体保护。建设控制地带禁止侵占河道或污染水体。 -/
def bufferWaterBan (buffer encroachment pollution : Bool) : Bool := buffer && (encroachment || pollution)

theorem bufferWaterBanTest : bufferWaterBan true true false = true := by decide

example : bufferWaterBan true true false = true := by decide
example : bufferWaterBan true false false = false := by decide
```

</details>

> 第二十九条　海龙屯保护范围内，除适用本条例第二十八条规定外，还禁止下列行为：
> （一）设置户外商业广告；
> （二）猎捕、采集动植物资源；
> （三）建坟、立碑、打井、修渠；
> （四）野炊、烧灰、烧炭、烧窑等野外违规用火；
> （五）经营、运输或者储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品；
> （六）刻划、涂污、张贴、攀爬或者以其他形式损坏文物；
> （七）损坏文物保护设施、监测设施和展示设施;
> （八）法律法规禁止的其他行为。

[第 29 条 · 遗产区户外商业广告 · 查看 Lean 形式化](遵义市海龙屯保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗产区户外商业广告。保护范围内禁止设置户外商业广告。 -/
def heritageAdvertisingBan (heritage outdoor commercial placed : Bool) : Bool := heritage && outdoor && commercial && placed

theorem heritageAdvertisingBanTest : heritageAdvertisingBan true true true true = true := by decide

example : heritageAdvertisingBan true true true true = true := by decide
example : heritageAdvertisingBan true true false true = false := by decide
```

</details>

> 第三十八条　违反本条例第二十九条规定的，由海龙屯管理机构按照下列规定予以处罚：
> 1.  建坟、立碑、打井、修渠的，责令停止违法行为，可以并处2000元以上1万元以下罚款；
> （二）野炊、烧灰、烧炭、烧窑等野外违规用火以及非法猎捕、采集动植物资源的，责令停止违法行为，可以并处2000元以上1万元以下罚款；
> （三）刻划、涂污、张贴、攀爬或者以其他形式损坏文物尚不严重的，予以警告，可以并处200元以下罚款；情节较重尚不构成犯罪的，处2000元以上1万元以下罚款；
> （四）损坏文物保护设施、监测设施、展示设施的，予以警告，可以并处200元以下罚款；情节严重的，处2000元以上1万元以下罚款。

[第 38 条 · 损坏保护设施的罚款 · 查看 Lean 形式化](遵义市海龙屯保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏保护设施的罚款。损坏保护、监测或展示设施，非严重时可并处二百元以下罚款，严重时处二千元至一万元罚款。 -/
def heritageFacilityFine (serious : Bool) (yuan : Nat) : Bool := if serious then decide (2000 ≤ yuan ∧ yuan ≤ 10000) else decide (0 < yuan ∧ yuan ≤ 200)

theorem heritageFacilityFineTest : heritageFacilityFine true 2000 = true := by decide

example : heritageFacilityFine true 2000 = true := by decide
example : heritageFacilityFine true 1999 = false := by decide
```

</details>

> 第四十条　违反本条例规定，造成海龙屯文物本体和设施破坏、损毁、灭失的，依法承担民事责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。

[第 40 条 · 文物本体及设施的民事责任 · 查看 Lean 形式化](遵义市海龙屯保护条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物本体及设施的民事责任。违反条例且造成文物本体或设施破坏、损毁、灭失的，依法承担民事责任。 -/
def heritageCivilLiability (violation damage destruction loss : Bool) : Bool := violation && (damage || destruction || loss)

theorem heritageCivilLiabilityTest : heritageCivilLiability true false false true = true := by decide

example : heritageCivilLiability true false false true = true := by decide
example : heritageCivilLiability false false false true = false := by decide
```

</details>

### [遵义市红色文化遗存保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730)

索引公布日 2025-12-10，施行日 2026-01-15。

> 第六条　市级红色资源保护管理利用工作联席会议组建红色资源保护管理利用专家委员会，为红色文化遗存保护利用工作提供咨询、论证等。

[第 6 条 · 专家委员会 · 查看 Lean 形式化](遵义市红色文化遗存保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会。组建后应提供咨询与论证。 -/
def expertSupport (consultation assessment : Bool) : Bool :=
  consultation && assessment
theorem consultation_alone_insufficient : expertSupport true false = false := rfl
example : expertSupport true true = true := rfl
example : expertSupport false true = false := rfl
```

</details>

> 第二十四条　红色文化遗存的展览陈列内容和解说词应当准确、完整、权威，并按照国家有关规定履行报批或者备案手续，涉及爱国主义教育、烈士纪念、文物等相关工作的应当征求宣传、退役军人事务、文化和旅游（文物）等部门意见。

[第 24 条 · 展陈与解说的报批备案 · 查看 Lean 形式化](遵义市红色文化遗存保护利用条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 展陈与解说的报批备案。根据应适用的国家规定核对相应程序。 -/
def exhibitProcedure (requiresApproval approved filed : Bool) : Bool :=
  if requiresApproval then approved else filed
theorem filing_does_not_complete_approval : exhibitProcedure true false true = false := rfl
example : exhibitProcedure true true false = true := rfl
example : exhibitProcedure false false false = false := rfl
```

</details>

> 第二十六条　违反本条例第十五条第七项、第八项、第九项规定的，保护责任人应当及时劝阻；不听劝阻的，由文化和旅游（文物）部门给予批评教育，责令改正；构成违反治安管理行为的，由公安机关依法给予处罚。

[第 26 条 · 保护责任人劝阻 · 查看 Lean 形式化](遵义市红色文化遗存保护利用条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护责任人劝阻。第十五条第七至九项的违反行为触发及时劝阻。 -/
def remonstranceRequired (item : Nat) (violated : Bool) : Bool :=
  violated && (7 ≤ item && item ≤ 9)
theorem eighth_item_triggers_remonstrance : remonstranceRequired 8 true = true := rfl
example : remonstranceRequired 9 true = true := rfl
example : remonstranceRequired 6 true = false := rfl
```

</details>

### [遵义市违法建设治理条例](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65)

索引公布日 2023-12-27，施行日 2024-01-01。

> 第二十二条　自然资源主管部门和乡镇人民政府在查处违法建设工作中，涉及本条例第二十一条第二项、第三项规定的重大复杂、状况不明确的情形，可以以函件方式向住房城乡建设、生态环境、交通运输、应急管理、人民防空、河道管理、文物保护等相关部门和机构提出技术协助请求，相关部门和机构应当及时办理回复。

[第 22 条 · 函件请求技术协助 · 查看 Lean 形式化](遵义市违法建设治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 函件请求技术协助。对查处机关就第二十一条相关情形提出的技术协助函，核对及时答复要求。 -/
def timelyReplyRequired (eligibleAuthority coveredCase byLetter : Bool) : Bool :=
  eligibleAuthority && coveredCase && byLetter
theorem eligible_letter_triggers_reply : timelyReplyRequired true true true = true := rfl
example : timelyReplyRequired true false true = false := rfl
example : timelyReplyRequired false true true = false := rfl
```

</details>

> 第二十三条　2008年1月1日《中华人民共和国城乡规划法》实施以前已经建成的建（构）筑物是否属于违法建（构）筑物，依照建设当时施行的法律、法规的规定予以认定。

[第 23 条 · 既有建构筑物的认定规则 · 查看 Lean 形式化](遵义市违法建设治理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有建构筑物的认定规则。用八位公历日期比较是否在二零零八年一月一日前建成。 -/
def applyConstructionTimeLaw (completionDate : Nat) : Bool :=
  decide (completionDate < 20080101)
theorem cutoff_day_outside_historical_rule : applyConstructionTimeLaw 20080101 = false := rfl
example : applyConstructionTimeLaw 20071231 = true := rfl
example : applyConstructionTimeLaw 20080102 = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [遵义历史文化名城保护条例](原文/遵义历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 办理管理主体](条文补录2201.lean#L12) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 普遍禁止](条文补录701.lean#L14) · [第 13 条 · 期限余量](数值规则.lean#L11) · [14](遵义历史文化名城保护条例.lean#L11) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [16](遵义历史文化名城保护条例.lean#L28) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 18 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 清单义务适用](条文补录2001.lean#L13) · [第 22 条 · 清单义务适用](条文补录2001.lean#L27) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 逐项履行和适用性核对](条文补录7901.lean#L33) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 26 条 · 禁止行为](条文补录001.lean#L14) · [第 27 条 · 规划方案核对](条文补录1401.lean#L13) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 31 条 · 制定文件](条文补录1601.lean#L25) · [第 32 条 · 并列两项任务](条文补录1101.lean#L13) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [34](遵义历史文化名城保护条例.lean#L41) · [第 35 条 · 并列两项任务](条文补录1101.lean#L26) · [第 36 条 · 推动职责核对](条文补录2801.lean#L13) · [第 37 条 · 并列三项任务](条文补录1101.lean#L39) · [第 38 条 · 鼓励事项](条文补录1501.lean#L12) · [第 39 条 · 层级履行核对](条文补录4701.lean#L13) · [第 40 条 · 义务](行为规范001.lean#L23) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 43 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 45 条 · 义务](行为规范001.lean#L27) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 47 条 · 义务](行为规范001.lean#L31) · [第 48 条 · 罚款区间](条文补录001.lean#L34) · [第 49 条 · 罚款区间](条文补录001.lean#L47) · [第 50 条 · 任一情形](条文补录001.lean#L63) · [第 51 条 · 法律法规转致](条文补录1001.lean#L13) · [52](遵义历史文化名城保护条例.lean#L52) · [第 53 条 · 何时开始施行](条文补录14401.lean#L14) |
| [遵义市农村公路管理养护条例](原文/遵义市农村公路管理养护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L46) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L50) · [第 13 条 · 义务](行为规范001.lean#L54) · [第 14 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 禁止行为](条文补录001.lean#L81) · [第 16 条 · 并列义务](条文补录401.lean#L15) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L14) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [20](遵义市农村公路管理养护条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 及时办理](条文补录1201.lean#L13) · [第 23 条 · 及时办理](条文补录1201.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L58) · [25](遵义市农村公路管理养护条例.lean#L23) · [第 26 条 · 组织实施主体](条文补录2201.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L62) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 31 条 · 清单义务适用](条文补录2001.lean#L41) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 33 条 · 法律法规转致](条文补录1001.lean#L26) · [第 34 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 36 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 37 条 · 何时开始施行](条文补录001.lean#L103) |
| [遵义市凤凰山国家森林公园保护条例](原文/遵义市凤凰山国家森林公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L38) · [4](遵义市凤凰山国家森林公园保护条例.lean#L11) · [第 5 条 · 同句分段核对权利与权利](条文补录13001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L69) · [第 7 条 · 支持事项](条文补录1501.lean#L26) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 规划方案核对](条文补录1401.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L73) · [第 14 条 · 义务](行为规范001.lean#L77) · [15](遵义市凤凰山国家森林公园保护条例.lean#L23) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L81) · [第 18 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L85) · [第 20 条 · 禁止行为](条文补录001.lean#L116) · [21](遵义市凤凰山国家森林公园保护条例.lean#L35) · [第 22 条 · 义务](行为规范001.lean#L89) · [第 23 条 · 义务](行为规范001.lean#L93) · [第 24 条 · 制定文件](条文补录1601.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L97) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 并列两项任务](条文补录1101.lean#L52) · [第 28 条 · 义务](行为规范001.lean#L101) · [第 29 条 · 禁止行为](条文补录001.lean#L136) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 义务](行为规范001.lean#L105) · [第 32 条 · 义务](行为规范001.lean#L109) · [33](遵义市凤凰山国家森林公园保护条例.lean#L53) · [第 34 条 · 义务](行为规范001.lean#L113) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 36 条 · 义务](行为规范001.lean#L117) · [第 37 条 · 禁止行为](条文补录001.lean#L156) · [第 38 条 · 条件许可行为](条文补录901.lean#L12) · [39](遵义市凤凰山国家森林公园保护条例.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L121) · [第 41 条 · 义务](行为规范001.lean#L125) · [第 42 条 · 义务](行为规范001.lean#L129) · [43](遵义市凤凰山国家森林公园保护条例.lean#L78) · [第 44 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 45 条 · 罚款区间](条文补录001.lean#L178) · [第 46 条 · 罚款区间](数值规则.lean#L25) · [第 47 条 · 罚款区间](条文补录001.lean#L191) · [48](遵义市凤凰山国家森林公园保护条例.lean#L90) · [49](遵义市凤凰山国家森林公园保护条例.lean#L102) · [第 50 条 · 法律法规转致](条文补录1001.lean#L39) · [第 51 条 · 何时开始施行](条文补录001.lean#L204) |
| [遵义市地方立法条例](原文/遵义市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L55) · [第 4 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 5 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L151) · [第 9 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 10 条 · 组织实施主体](条文补录2201.lean#L38) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L39) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 条件许可行为](条文补录901.lean#L25) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 并列行为核对](条文补录2301.lean#L40) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 派员职责核对](条文补录2801.lean#L52) · [34](遵义市地方立法条例.lean#L13) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 40 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 并列行为核对](条文补录2301.lean#L54) · [第 43 条 · 可选决策程序](条文补录3101.lean#L40) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 45 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 46 条 · 决定审批主体](条文补录2201.lean#L51) · [第 47 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 48 条 · 过半数](条文补录101.lean#L41) · [第 49 条 · 日数余量](条文补录001.lean#L230) · [50](遵义市地方立法条例.lean#L43) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 52 条 · 登记备案要求](条文补录2401.lean#L24) · [第 53 条 · 日数余量](条文补录001.lean#L244) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [第 55 条 · 主体许可行为](条文补录901.lean#L51) · [第 56 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 57 条 · 会同分工核对](条文补录4401.lean#L12) · [第 58 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 60 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 61 条 · 日数余量](条文补录001.lean#L258) · [第 62 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 63 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 64 条 · 任一情形](条文补录001.lean#L271) · [第 65 条 · 义务和选项分句分别核对](条文补录10301.lean#L60) · [第 66 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 67 条 · 何时开始施行](条文补录001.lean#L290) |
| [遵义市城市绿化条例](原文/遵义市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [2](遵义市城市绿化条例.lean#L11) · [3](遵义市城市绿化条例.lean#L24) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 支持事项](条文补录1501.lean#L54) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 日数余量](条文补录001.lean#L303) · [第 11 条 · 并列义务](条文补录401.lean#L93) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 13 条 · 义务](行为规范001.lean#L158) · [第 14 条 · 数量下限](条文补录101.lean#L55) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 16 条 · 并列义务](条文补录401.lean#L106) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 登记备案要求](条文补录2401.lean#L37) · [第 20 条 · 义务](行为规范001.lean#L162) · [第 21 条 · 符合要求核对](条文补录3801.lean#L26) · [第 22 条 · 鼓励事项](条文补录1501.lean#L68) · [23](遵义市城市绿化条例.lean#L36) · [24](遵义市城市绿化条例.lean#L48) · [25](遵义市城市绿化条例.lean#L66) · [第 26 条 · 义务](行为规范001.lean#L166) · [第 27 条 · 义务](行为规范001.lean#L170) · [第 28 条 · 条件义务](条文补录401.lean#L119) · [第 29 条 · 禁止](行为规范001.lean#L174) · [第 30 条 · 禁止](行为规范001.lean#L178) · [第 31 条 · 禁止行为](条文补录001.lean#L317) · [第 32 条 · 禁止](行为规范001.lean#L182) · [第 33 条 · 报告报送要求](条文补录2401.lean#L50) · [第 34 条 · 数量下限](条文补录101.lean#L69) · [第 35 条 · 禁止行为](条文补录001.lean#L334) · [第 36 条 · 罚款区间](数值规则.lean#L38) · [第 37 条 · 罚款区间](条文补录001.lean#L354) · [第 38 条 · 罚款区间](条文补录001.lean#L369) · [第 39 条 · 罚款区间](条文补录001.lean#L382) · [第 40 条 · 分句条件义务](条文补录601.lean#L66) · [41](遵义市城市绿化条例.lean#L83) · [42](遵义市城市绿化条例.lean#L99) · [第 43 条 · 法律法规转致](条文补录1001.lean#L65) · [第 44 条 · 何时开始施行](条文补录001.lean#L395) |
| [遵义市居家养老服务条例](原文/遵义市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L64) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 义务](行为规范001.lean#L228) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [6](遵义市居家养老服务条例.lean#L11) · [第 7 条 · 条件许可行为](条文补录901.lean#L64) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 并列两项任务](条文补录1101.lean#L65) · [第 13 条 · 鼓励事项](条文补录1501.lean#L82) · [第 14 条 · 义务](行为规范001.lean#L232) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 17 条 · 分句条件义务](条文补录601.lean#L118) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 义务](行为规范001.lean#L236) · [第 20 条 · 义务与禁止](条文补录601.lean#L131) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 24 条 · 周期办理](条文补录1201.lean#L78) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 28 条 · 义务](行为规范001.lean#L240) · [第 29 条 · 义务](行为规范001.lean#L244) · [第 30 条 · 并列四项任务](条文补录1101.lean#L78) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L12) · [32](施行日期.lean#L1) |
| [遵义市海龙屯保护条例](原文/遵义市海龙屯保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](遵义市海龙屯保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L298) · [第 5 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 9 条 · 协调关系核对](条文补录2701.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L302) · [第 11 条 · 义务](行为规范001.lean#L306) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 协调关系核对](条文补录2701.lean#L90) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 16 条 · 规划方案核对](条文补录1401.lean#L78) · [第 17 条 · 规定要求核对](条文补录1401.lean#L91) · [第 18 条 · 及时办理](条文补录1201.lean#L104) · [第 19 条 · 义务](行为规范001.lean#L310) · [第 20 条 · 阶段义务](条文补录501.lean#L93) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L27) · [22](遵义市海龙屯保护条例.lean#L25) · [第 23 条 · 报告报送要求](条文补录2401.lean#L63) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L314) · [第 26 条 · 义务](行为规范001.lean#L318) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [28](遵义市海龙屯保护条例.lean#L37) · [29](遵义市海龙屯保护条例.lean#L56) · [第 30 条 · 义务](行为规范001.lean#L322) · [第 31 条 · 义务](行为规范001.lean#L326) · [第 32 条 · 并列三项任务](条文补录1101.lean#L91) · [第 33 条 · 条件义务](条文补录401.lean#L132) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 36 条 · 义务](行为规范001.lean#L330) · [第 37 条 · 罚款上限](条文补录101.lean#L86) · [38](遵义市海龙屯保护条例.lean#L76) · [第 39 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [40](遵义市海龙屯保护条例.lean#L92) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 42 条 · 何时开始施行](条文补录001.lean#L490) |
| [遵义市红色文化遗存保护利用条例](原文/遵义市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [6](遵义市红色文化遗存保护利用条例.lean#L11) · [第 7 条 · 层级职责核对](条文补录4701.lean#L73) · [第 8 条 · 直接负责事项](条文补录801.lean#L176) · [第 9 条 · 会同办理](条文补录1201.lean#L156) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 15 条 · 禁止行为](条文补录001.lean#L555) · [第 16 条 · 并列原则核对](条文补录1401.lean#L130) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 鼓励事项](条文补录1501.lean#L152) · [第 19 条 · 义务](行为规范001.lean#L391) · [第 20 条 · 义务](行为规范001.lean#L395) · [第 21 条 · 并列三项任务](条文补录1101.lean#L195) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [24](遵义市红色文化遗存保护利用条例.lean#L22) · [第 25 条 · 义务](行为规范001.lean#L399) · [26](遵义市红色文化遗存保护利用条例.lean#L33) · [第 27 条 · 法律法规转致](条文补录1001.lean#L104) · [第 28 条 · 何时开始施行](条文补录001.lean#L577) |
| [遵义市违法建设治理条例](原文/遵义市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 义务](行为规范001.lean#L413) · [第 6 条 · 义务](行为规范001.lean#L417) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 9 条 · 义务](行为规范001.lean#L421) · [第 10 条 · 县级以上职责](条文补录701.lean#L105) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 12 条 · 办理管理主体](条文补录2201.lean#L64) · [第 13 条 · 分句条件义务](条文补录601.lean#L183) · [第 14 条 · 工作日数余量](条文补录001.lean#L655) · [第 15 条 · 义务](行为规范001.lean#L425) · [第 16 条 · 立即办理](条文补录1201.lean#L169) · [第 17 条 · 工作日数余量](条文补录001.lean#L669) · [第 18 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L30) · [第 19 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L429) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L80) · [22](遵义市违法建设治理条例.lean#L11) · [23](遵义市违法建设治理条例.lean#L22) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 27 条 · 义务与禁止](条文补录601.lean#L196) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 29 条 · 数量下限](条文补录101.lean#L97) · [第 30 条 · 数量下限](条文补录101.lean#L114) · [第 31 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 33 条 · 工作日数余量](条文补录001.lean#L684) · [第 34 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 35 条 · 罚款区间](条文补录001.lean#L702) · [第 36 条 · 罚款区间](数值规则.lean#L104) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 38 条 · 任一情形](条文补录001.lean#L715) · [第 39 条 · 法律法规转致](条文补录1001.lean#L130) · [第 40 条 · 何时开始施行](条文补录14201.lean#L42) |
| [遵义市制止餐饮浪费行为办法](原文/遵义市制止餐饮浪费行为办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L136) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L52) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 12 条 · 义务](行为规范001.lean#L140) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 14 条 · 义务](行为规范001.lean#L144) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 权利和选项分句分别核对](条文补录10301.lean#L28) · [第 19 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 20 条 · 责令事项核对](条文补录2601.lean#L12) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 22 条 · 法律法规转致](条文补录1001.lean#L52) · [第 23 条 · 何时开始施行](条文补录001.lean#L217) |
| [遵义市城市文明建设若干规定](原文/遵义市城市文明建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177) | 16 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 10 条 · 并列义务](条文补录401.lean#L80) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 15 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 16 条 · 何时开始施行](条文补录14201.lean#L14) |
| [遵义市城镇燃气安全管理条例](原文/遵义市城镇燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L48) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 7 条 · 义务](行为规范001.lean#L189) · [第 8 条 · 义务](行为规范001.lean#L193) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 期限余量](数值规则.lean#L51) · [第 13 条 · 标准规范核对](条文补录1401.lean#L52) · [第 14 条 · 义务](行为规范001.lean#L197) · [第 15 条 · 义务](行为规范001.lean#L201) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 立即办理](条文补录1201.lean#L39) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 19 条 · 禁止](行为规范001.lean#L205) · [第 20 条 · 义务](行为规范001.lean#L209) · [第 21 条 · 义务](行为规范001.lean#L213) · [第 22 条 · 普遍义务](条文补录701.lean#L53) · [第 23 条 · 义务](行为规范001.lean#L217) · [第 24 条 · 明示途径核对](条文补录2701.lean#L51) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 26 条 · 规定要求核对](条文补录1401.lean#L65) · [第 27 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L221) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 禁止行为](条文补录001.lean#L408) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 32 条 · 立即办理](条文补录1201.lean#L52) · [第 33 条 · 立即办理](条文补录1201.lean#L65) · [第 34 条 · 罚款区间](条文补录001.lean#L428) · [第 35 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 36 条 · 法律法规转致](条文补录1001.lean#L78) · [第 37 条 · 何时开始施行](条文补录001.lean#L442) |
| [遵义市市辖区集中式饮用水水源保护条例](原文/遵义市市辖区集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 义务](行为规范001.lean#L251) · [第 7 条 · 义务](行为规范001.lean#L255) · [第 8 条 · 义务](行为规范001.lean#L259) · [第 9 条 · 义务](行为规范001.lean#L263) · [第 10 条 · 组织开展活动](条文补录1701.lean#L51) · [第 11 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 12 条 · 可选行为记录](条文补录9901.lean#L12) · [第 13 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 14 条 · 并列行为核对](条文补录2301.lean#L68) · [第 15 条 · 义务](行为规范001.lean#L267) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L271) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 19 条 · 办理程度核对](条文补录2501.lean#L52) · [第 20 条 · 义务](行为规范001.lean#L275) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 22 条 · 义务](行为规范001.lean#L279) · [第 23 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 25 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 26 条 · 义务](行为规范001.lean#L283) · [第 27 条 · 机构身份与职责记录](条文补录14802.lean#L10) · [第 28 条 · 及时办理](条文补录1201.lean#L91) · [第 29 条 · 阶段义务](条文补录501.lean#L80) · [第 30 条 · 义务](行为规范001.lean#L287) · [第 31 条 · 义务](行为规范001.lean#L291) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 33 条 · 罚款区间](数值规则.lean#L64) · [第 34 条 · 罚款区间](条文补录001.lean#L455) · [第 35 条 · 任一情形](条文补录001.lean#L468) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 37 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 38 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
| [遵义市湘江保护条例](原文/遵义市湘江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 6 条 · 层级职责核对](条文补录4701.lean#L28) · [第 7 条 · 会同办理](条文补录1201.lean#L117) · [第 8 条 · 会同职责核对](条文补录2801.lean#L104) · [第 9 条 · 职责分工事项](条文补录801.lean#L131) · [第 10 条 · 义务](行为规范001.lean#L337) · [第 11 条 · 义务](行为规范001.lean#L341) · [第 12 条 · 主体许可行为](条文补录901.lean#L77) · [第 13 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 14 条 · 义务](行为规范001.lean#L345) · [第 15 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 16 条 · 规划方案核对](条文补录1401.lean#L117) · [第 17 条 · 阶段义务](条文补录501.lean#L106) · [第 18 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 20 条 · 义务](行为规范001.lean#L349) · [第 21 条 · 义务](行为规范001.lean#L353) · [第 22 条 · 明示途径核对](条文补录2701.lean#L103) · [第 23 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 26 条 · 并列公开核对](条文补录2301.lean#L82) · [第 27 条 · 结合情形核对](条文补录2701.lean#L116) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 30 条 · 及时办理](条文补录1201.lean#L130) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 必经手续要求](条文补录14801.lean#L13) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L357) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 36 条 · 办理程度核对](条文补录2501.lean#L78) · [第 37 条 · 义务](行为规范001.lean#L361) · [第 38 条 · 义务](行为规范001.lean#L365) · [第 39 条 · 分句条件禁止](条文补录601.lean#L157) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 42 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 43 条 · 并列行为核对](条文补录2301.lean#L96) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 45 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 46 条 · 条件禁止](条文补录401.lean#L145) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 48 条 · 义务](行为规范001.lean#L369) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 50 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 52 条 · 周期办理](条文补录1201.lean#L143) · [第 53 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L11) · [第 54 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 55 条 · 罚款区间](条文补录001.lean#L503) · [第 56 条 · 罚款区间](条文补录001.lean#L516) · [第 57 条 · 罚款区间](数值规则.lean#L77) · [第 58 条 · 罚款区间](条文补录001.lean#L529) · [第 59 条 · 法律法规转致](条文补录1001.lean#L91) · [第 60 条 · 何时开始施行](条文补录14401.lean#L28) |
| [遵义市现代山地特色高效农业促进条例](原文/遵义市现代山地特色高效农业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L81) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 义务](行为规范001.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L380) · [第 8 条 · 义务](行为规范001.lean#L384) · [第 9 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 11 条 · 层级履行核对](条文补录4701.lean#L43) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 并列两项任务](条文补录1101.lean#L104) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 15 条 · 并列五项任务](条文补录1101.lean#L117) · [第 16 条 · 并列四项任务](条文补录1101.lean#L130) · [第 17 条 · 并列三项任务](条文补录1101.lean#L143) · [第 18 条 · 并列行为核对](条文补录2301.lean#L110) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 20 条 · 并列三项任务](条文补录1101.lean#L156) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 22 条 · 直接负责事项](条文补录801.lean#L161) · [第 23 条 · 并列四项任务](条文补录1101.lean#L169) · [第 24 条 · 支持事项](条文补录1501.lean#L138) · [第 25 条 · 并列三项任务](条文补录1101.lean#L182) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 32 条 · 何时开始施行](条文补录001.lean#L542) |
| [遵义市红高粱生产环境保护规定](原文/遵义市红高粱生产环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L406) · [第 7 条 · 主体权利行使](条文补录901.lean#L90) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 12 条 · 主体许可行为](条文补录901.lean#L103) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 14 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 16 条 · 规定要求核对](条文补录1401.lean#L143) · [第 17 条 · 禁止行为](条文补录001.lean#L590) · [第 18 条 · 禁止行为](条文补录001.lean#L609) · [第 19 条 · 罚款区间](数值规则.lean#L90) · [第 20 条 · 罚款区间](条文补录001.lean#L627) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L119) · [第 22 条 · 法律法规转致](条文补录1001.lean#L117) · [第 23 条 · 何时开始施行](条文补录001.lean#L642) |
