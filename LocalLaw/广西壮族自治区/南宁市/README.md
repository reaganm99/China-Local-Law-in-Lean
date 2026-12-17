# 南宁市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 57 件**　共归档 57 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,017 / 2,017 个可计条号，其中 1,961 条涉及具体规则，另有 56 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南宁—东盟经济开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893)

索引公布日 2010-10-18。

> 第三条　开发区是以建设环境友好型、资源节约型生态工业园区为目标，发展高新技术、现代制造等产业的现代多功能综合性产业区。

[第 3 条 · 开发区建设目标和产业方向 · 查看 Lean 形式化](南宁—东盟经济开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区建设目标和产业方向。建设环境友好型、资源节约型生态工业园区，发展高新技术及现代制造等产业。 -/
def matchesZoneObjectives (ecoIndustrialPark environmentFriendly resourceSaving
    highTech modernManufacturing : Bool) : Bool :=
  ecoIndustrialPark && environmentFriendly && resourceSaving && highTech && modernManufacturing

theorem listed_zone_objectives_suffice : matchesZoneObjectives true true true true true = true := rfl

example : matchesZoneObjectives true true true true true = true := by decide
example : matchesZoneObjectives true true false true true = false := by decide
```

</details>

> 第五条　国外、境外企事业单位及其他经济组织和个人（以下简称投资者）在开发区的投资、收益和其他合法权益，受中华人民共和国法律、法规保护。

[第 5 条 · 开发区内投资者的投资、收益和其他合法权益 · 查看 Lean 形式化](南宁—东盟经济开发区条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区内投资者的投资、收益和其他合法权益。国外、境外企事业单位、其他经济组织和个人在开发区的列明权益受中华人民共和国法律、法规保护。 -/
inductive InvestorInterest where
  | investment | returns | otherLawfulInterest | other

def protectionUnderArticle (foreignOrOverseas eligibleInvestor inZone : Bool)
    (interest : InvestorInterest) : Bool :=
  foreignOrOverseas && eligibleInvestor && inZone && (match interest with
    | .other => false
    | _ => true)

theorem qualifying_investor_returns_protected : protectionUnderArticle true true true .returns = true := rfl

example : protectionUnderArticle true true true .otherLawfulInterest = true := by decide
example : protectionUnderArticle true true false .returns = false := by decide
```

</details>

> 第二十六条　在开发区兴办的工业企业（含高新技术企业）项目，除国家和自治区明确不得减免的收费以及政府专项基金以外，其他行政事业性收费予以免缴。

[第 26 条 · 开发区内兴办工业企业项目的行政事业性收费 · 查看 Lean 形式化](南宁—东盟经济开发区条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区内兴办工业企业项目的行政事业性收费。工业企业项目含高新技术企业项目，国家和自治区明确不得减免的收费及政府专项基金除外。 -/
def projectFeeExempt (inZone industrialProject highTechProject administrativeFee
    expresslyNonreducible specialFund : Bool) : Bool :=
  inZone && (industrialProject || highTechProject) && administrativeFee &&
    !(expresslyNonreducible || specialFund)

theorem special_fund_excluded (inZone industrialProject highTechProject administrativeFee expresslyNonreducible : Bool) :
    projectFeeExempt inZone industrialProject highTechProject administrativeFee expresslyNonreducible true = false := by
  simp [projectFeeExempt]

example : projectFeeExempt true false true true false false = true := by decide
example : projectFeeExempt true true false true false true = false := by decide
```

</details>

### [南宁市中小学校幼儿园用地保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab)

索引公布日 2019-06-07，施行日 2019-07-01。

> 第三条　本市行政区域内的中小学校、幼儿园用地，包括规划用地和现有用地。

[第 3 条 · 南宁市中小学校、幼儿园用地 · 查看 Lean 形式化](南宁市中小学校幼儿园用地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南宁市中小学校、幼儿园用地。本市行政区域内的规划用地及现有用地均包括在内。 -/
def coveredSchoolLand (inCity schoolOrKindergarten planned existing : Bool) : Bool :=
  inCity && schoolOrKindergarten && (planned || existing)

theorem planned_school_land_covered (existing : Bool) : coveredSchoolLand true true true existing = true := rfl

example : coveredSchoolLand true true false true = true := by decide
example : coveredSchoolLand false true true true = false := by decide
```

</details>

> 第十九条　不具备配套建设中小学校、幼儿园条件的住宅建设项目，建设单位应当按照与有关主管部门的约定出资，由市、县人民政府统筹安排中小学校、幼儿园建设用地或者在附近的学校增设校舍和场地。

[第 19 条 · 不具备学校或幼儿园配套建设条件的住宅项目 · 查看 Lean 形式化](南宁市中小学校幼儿园用地保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不具备学校或幼儿园配套建设条件的住宅项目。建设单位按约定出资，市、县人民政府统筹安排建设用地或者在附近学校增设校舍和场地。 -/
def fulfillsResidentialFallback (residential hasSupportingConditions paidAsAgreed
    cityOrCountyArranged arrangedLand nearbyBuildings nearbyGrounds : Bool) : Bool :=
  !(residential && !hasSupportingConditions) ||
    (paidAsAgreed && cityOrCountyArranged && (arrangedLand || (nearbyBuildings && nearbyGrounds)))

theorem nearby_buildings_alone_insufficient : fulfillsResidentialFallback true false true true false true false = false := rfl

example : fulfillsResidentialFallback true false true true false true true = true := by decide
example : fulfillsResidentialFallback true false false true true false false = false := by decide
```

</details>

### [南宁市五象岭保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0)

索引公布日 2021-08-06，施行日 2021-08-06。

> 第三条　五象岭划定保护范围。五象岭保护范围是指由东部平乐大道、明辉路、玉象路，南部春阳路、东风南路、银岭路，西部银海大道、秀林路，北部建设路、五象大道围合的区域，总面积约8.94平方公里。
> 五象岭保护范围包括核心保护区、现状控制区和综合利用区。其中，现状控制区包括东部城南垃圾填埋场西北侧用地、中部特殊用地、西部银海大道东侧私宅片区以及北部青龙岗长安墓园，面积约1.06平方公里；综合利用区包括东部平乐大道与明辉路交叉口西北侧用地和南部以玉象路、春阳路、东风南路、特殊用地南侧道路围合的区域以及北部北门入口区，面积约1.37平方公里；核心保护区是除现状控制区、综合利用区以外的区域，面积约6.51平方公里。
> 五象岭保护范围见附图。

[第 3 条 · 五象岭保护范围内的三区划分 · 查看 Lean 形式化](南宁市五象岭保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五象岭保护范围内的三区划分。围合范围内，现状控制区和综合利用区以文本及附图为据，其余为核心保护区。 -/
inductive WuxiangZone where
  | outside | existingUseControl | integratedUse | core
  deriving DecidableEq

def wuxiangZone (withinPerimeter existingUseControl integratedUse : Bool) : WuxiangZone :=
  if !withinPerimeter then .outside
  else if existingUseControl then .existingUseControl
  else if integratedUse then .integratedUse
  else .core

theorem remaining_protected_land_is_core : wuxiangZone true false false = .core := rfl

example : wuxiangZone true false true = .integratedUse := by decide
example : wuxiangZone false false false ≠ .core := by decide
```

</details>

> 第二十六条　本条例所称旅游基础设施是指在五象岭保护范围内为旅游需要而建设的景区交通、游客服务中心、旅游安全以及资源环境保护等基础设施，但不包括宾馆、饭店等。

[第 26 条 · 五象岭旅游基础设施的认定 · 查看 Lean 形式化](南宁市五象岭保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五象岭旅游基础设施的认定。须在保护范围内为旅游需要建设的基础设施，宾馆、饭店排除在外。 -/
def isTourismInfrastructure (inProtectedArea builtForTourism qualifyingInfrastructure
    hotel restaurant : Bool) : Bool :=
  inProtectedArea && builtForTourism && qualifyingInfrastructure && !(hotel || restaurant)

theorem hotel_excluded_from_tourism_infrastructure (inProtectedArea builtForTourism qualifyingInfrastructure restaurant : Bool) :
    isTourismInfrastructure inProtectedArea builtForTourism qualifyingInfrastructure true restaurant = false := by
  simp [isTourismInfrastructure]

example : isTourismInfrastructure true true true false false = true := by decide
example : isTourismInfrastructure true true true false true = false := by decide
```

</details>

### [南宁市停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9)

索引公布日 2021-06-08，施行日 2021-07-01。

> 第七条　市公安机关交通管理部门、自然资源、住房和城乡建设、市政园林、城市管理综合行政执法等有关部门按照各自职责，做好本条例的贯彻实施和宣传工作。
> 镇人民政府、街道办事处应当协助有关部门做好车辆停放的管理和宣传工作，指导村（居）民委员会、物业服务企业、停车场经营管理者开展停车场管理和服务工作。

[第 7 条 · 第二款 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。镇街协助管理与宣传并指导基层主体 -/
def townshipSupport (management publicity guidance : Bool) : Bool :=
  management && publicity && guidance

theorem townshipSupportTest : townshipSupport true true true = true := by decide
example : townshipSupport true true true = true := by decide
example : townshipSupport true false true = false := by decide
```

</details>

> 第十五条　下列建筑物、场所进行改建、扩建的，应当按照现行配建标准建设停车场，确因客观条件限制无法建设的除外：
> （一）火车站、客运码头、机场、公路客运站；
> （二）体育场（馆）、影剧院、图书馆、医院、会展场所、旅游景点、商务办公楼以及对外承办行政事务的办公场所；
> （三）建筑面积在5000平方米以上的商场、旅馆、餐饮、娱乐等经营性场所；
> （四）建筑面积在5000平方米以上的住宅建设项目。
> 规划改造老旧居住区，在不违反规划且征得居民等同意的前提下，允许利用小区及周边存量土地建设停车场。
> 申请改变建筑物使用性质的，建筑物的停车场应当符合改变后建筑物的停车位配建指标，不符合的，不予批准。

[第 15 条 · 第一款 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。列举公共场所改扩建须按现行标准配建，经营或住宅场所须达到五千平方米，客观无法建设除外 -/
def largeProjectParking (listedPublic commercialOrHousing renovation objectivelyImpossible : Bool)
    (squareMeters : Nat) : Bool :=
  renovation && !objectivelyImpossible &&
    (listedPublic || (commercialOrHousing && decide (5000 ≤ squareMeters)))

theorem largeProjectParkingAtThreshold :
    largeProjectParking false true true false 5000 = true := by decide
example : largeProjectParking false true true false 4999 = false := by decide
example : largeProjectParking true false true false 4999 = true := by decide
example : largeProjectParking true false true true 5000 = false := by decide
```

</details>

> 第十八条　利用道路、广场、绿地等场地的地下空间资源和人防工程建设公共停车场的，建设单位应当进行安全论证后，提出建设方案，并依法办理规划、土地、消防等手续。
> 依照前款规定建设公共停车场的，不得影响道路、广场、绿地、人防工程等原有设施的使用功能和安全。

[第 18 条 · 第一款 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。利用所列地下空间建设公共停车场的行政手续 -/
def undergroundParkingProcedure (review plan planning land fireProcedure : Bool) : Bool :=
  review && plan && planning && land && fireProcedure

theorem undergroundParkingProcedureTest : undergroundParkingProcedure true true true true true = true := by decide
example : undergroundParkingProcedure true true true true true = true := by decide
example : undergroundParkingProcedure true false true true true = false := by decide
```

</details>

> 第十九条　在不能满足社会公众停车需求的区域，单位或者个人可以在不改变土地性质的情况下，利用待建土地、存量建设用地、边角空地等场所设置临时公共停车场。
> 利用政府储备土地、边角空地等地块建设临时公共停车场的，由市公安机关交通管理部门提出申请，应当征求有关部门意见后报市人民政府决定。
> 利用暂未开发利用的已出让或者划拨土地建设临时公共停车场的，可以由土地使用人或者管理人先向市公安机关交通管理部门申请，也可以由市公安机关交通管理部门直接向市人民政府申请，由市人民政府协调设置。

[第 19 条 · 第一款 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。公众停车需求不足且保留土地性质时可利用所列场所设置临时公共停车场 -/
def temporaryParking (unmetDemand unchangedLandUse suitableSite : Bool) : Bool :=
  unmetDemand && unchangedLandUse && suitableSite

theorem temporaryParkingTest : temporaryParking true true true = true := by decide
example : temporaryParking true true true = true := by decide
example : temporaryParking true false true = false := by decide
```

</details>

> 第二十三条　经营性的公共停车场和专用停车场经营者应当依法办理市场主体设立登记或者经营范围变更登记、税务、价格等手续。有关审批部门应当将经营性的公共停车场和专用停车场相关信息即时通报公安机关交通管理部门。
> 经营性的公共停车场和专用停车场的经营者、停车位数量发生变更，或者因维修等原因暂停使用以及停止使用的，经营者应当及时将相关信息上传到停车信息管理系统。除特殊情况外，停止使用的，还应当在停止使用前三十日向社会公告。

[第 23 条 · 第二款停用公告 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款停用公告。经营性停车场停止使用且无特殊情况时应提前三十日公告 -/
def parkingClosureNotice (commercial closed exceptional : Bool) (daysBefore : Nat) : Bool :=
  !(commercial && closed && !exceptional) || decide (30 ≤ daysBefore)

theorem parkingClosureNoticeRequiresThirtyDays (daysBefore : Nat) :
    parkingClosureNotice true true false daysBefore = decide (30 ≤ daysBefore) := by rfl
example : parkingClosureNotice true true false 30 = true := by decide
example : parkingClosureNotice true true false 29 = false := by decide
example : parkingClosureNotice true true true 0 = true := by decide
```

</details>

> 第三十六条　消防车、救护车、工程救险车、军警车以及法律、法规规定应当免收机动车道路停车位使用费的车辆使用道路停车位的，免于支付道路停车位使用费。

[第 36 条 · 道路停车费豁免 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车费豁免。使用道路停车位的列举车辆及法定免收费车辆免缴使用费 -/
def roadParkingFeeExempt (roadSpace fire ambulance rescue militaryPolice statutory : Bool) : Bool :=
  roadSpace && (fire || ambulance || rescue || militaryPolice || statutory)

theorem roadParkingFeeExemptTest : roadParkingFeeExempt true false false true false false = true := by decide
example : roadParkingFeeExempt true false false true false false = true := by decide
example : roadParkingFeeExempt false true false false false false = false := by decide
```

</details>

> 第三十七条　发展改革、公安机关交通管理、市政园林等部门应当通过互联网、媒体等方式公布停车位区域、数量（面积）、收费时段、收费标准、收费主体等相关信息。

[第 37 条 · 信息公布 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息公布。公布位置、数量或面积、收费时段、标准及主体 -/
def parkingDisclosure (location capacity hours rate collector : Bool) : Bool :=
  location && capacity && hours && rate && collector

theorem parkingDisclosureTest : parkingDisclosure true true true true true = true := by decide
example : parkingDisclosure true true true true true = true := by decide
example : parkingDisclosure true true true true false = false := by decide
```

</details>

> 第四十六条　违反本条例第二十七条第五项规定，非残疾人驾驶或者乘坐的车辆占用无障碍停车位的，由公安机关交通管理部门责令立即改正；拒不改正的，处一百五十元罚款。

[第 46 条 · 拒不改正罚款 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正罚款。违规占用无障碍位且拒不改正时处一百五十元罚款 -/
def accessibleSpaceFine (unlawful refusal : Bool) : Nat :=
  if unlawful && refusal then 150 else 0

theorem accessibleSpaceFineTest : accessibleSpaceFine true true = 150 := by decide
example : accessibleSpaceFine true true = 150 := by decide
example : accessibleSpaceFine true false = 0 := by decide
```

</details>

> 第四十八条　违反本条例第三十八条第六项规定，工作人员未佩戴统一标识或者工作牌证的，由公安机关交通管理部门或者城市管理综合行政执法部门按照各自权限责令限期改正，处二百元罚款。

[第 48 条 · 标识佩戴处罚 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标识佩戴处罚。工作人员在适用场所未佩戴统一标识或工作牌证时罚款二百元 -/
def staffBadgeFine (regulated identifiable : Bool) : Nat :=
  if regulated && !identifiable then 200 else 0

theorem staffBadgeFineTest : staffBadgeFine true false = 200 := by decide
example : staffBadgeFine true false = 200 := by decide
example : staffBadgeFine true true = 0 := by decide
```

</details>

> 第四十九条　违反本条例第四十条规定，设置车位锁、专用牌等妨碍道路停车位正常使用的障碍物的，由公安机关交通管理部门或者城市管理综合行政执法部门按照各自权限责令限期改正，恢复原状，处每车位每日三百元罚款；逾期不履行的，依法实施代履行。

[第 49 条 · 按车位每日罚款 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按车位每日罚款。妨碍道路停车位使用的障碍物按每车位每日三百元计罚 -/
def parkingObstacleFine (spaces days : Nat) : Nat :=
  300 * spaces * days

theorem parkingObstacleFineTest : parkingObstacleFine 2 3 = 1800 := by decide
example : parkingObstacleFine 2 3 = 1800 := by decide
example : parkingObstacleFine 0 3 = 0 := by decide
```

</details>

> 第五十条　公安机关交通管理部门、城市管理综合行政执法部门等有关部门依法将违反本条例规定的行为纳入信用管理，实行联合惩戒。

[第 50 条 · 信用管理及联合惩戒 · 查看 Lean 形式化](南宁市停车场管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用管理及联合惩戒。有关部门依法将违反条例规定的行为纳入信用管理并实行联合惩戒 -/
def parkingCreditManagement (violation included jointDiscipline : Bool) : Bool :=
  !violation || (included && jointDiscipline)

theorem parkingCreditManagementRequiresBoth (included jointDiscipline : Bool) :
    parkingCreditManagement true included jointDiscipline = (included && jointDiscipline) := by rfl
example : parkingCreditManagement true true true = true := by decide
example : parkingCreditManagement true true false = false := by decide
```

</details>

### [南宁市公园条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf)

2018年7月26日通过，2018年11月28日广西壮族自治区人大常委会批准，2021年7月28日获批修正。

> 第二十九条  除以下车辆外，其他车辆未经公园管理机构准许，不得进入公园：
> （一）老年人、残疾人的非机动轮椅车，婴儿手推车；
> （二）正在执行任务的公安、消防、救护、抢险等特种车辆；
> （三）在设有自行车道的公园，未安装动力驱动装置的自行车。
> 准许进入公园的车辆，应当按照公园管理机构规定的路线行驶，在指定的地点停放。公园内车辆行驶最高时速不得超过十五公里。但执行紧急任务的车辆除外。

[第 29 条 · 第二款第二、三句 · 查看 Lean 形式化](南宁市公园条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsSpeedRule (speedMetersPerHour : Nat) (emergencyDuty : Bool) : Prop :=
  speedMetersPerHour ≤ 15000 ∨ emergencyDuty = true

theorem above_park_limit_iff_emergency (speedMetersPerHour : Nat) (emergencyDuty : Bool)
    (aboveLimit : 15000 < speedMetersPerHour) :
    meetsSpeedRule speedMetersPerHour emergencyDuty ↔ emergencyDuty = true := by
  simp [meetsSpeedRule, Nat.not_le_of_gt aboveLimit]

example : meetsSpeedRule 15000 false := by unfold meetsSpeedRule; decide
example : ¬ meetsSpeedRule 15001 false := by unfold meetsSpeedRule; decide
example : meetsSpeedRule 15001 true := by unfold meetsSpeedRule; decide
```

</details>

### [南宁市公益林条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6)

索引公布日 2006-02-21。

> 第十六条　不得征占用公益林进行工程项目建设，但国防、防洪、重点工程建设需要征占用公益林的除外。

[第 16 条 · 工程建设征占用公益林的一般禁令及例外 · 查看 Lean 形式化](南宁市公益林条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程建设征占用公益林的一般禁令及例外。征占用公益林进行工程项目建设原则上禁止，原文列举的建设需要构成例外 -/
inductive ForestProject
  | ordinary | nationalDefense | floodControl | keyProject

def meetsForestRestriction (occupiesPublicForest : Bool) (project : ForestProject) : Bool :=
  if occupiesPublicForest then
    match project with
    | .ordinary => false
    | _ => true
  else true

theorem ordinaryProjectFailsForestRule :
    meetsForestRestriction true .ordinary = false := rfl

example : meetsForestRestriction true .floodControl = true := rfl
example : meetsForestRestriction false .ordinary = true := rfl
```

</details>

### [南宁市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6)

索引公布日 2024-09-26，施行日 2024-11-01。

> 第十九条　市场开办者应当按照传染病防治、爱国卫生运动要求，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施。

[第 19 条 · 人员和制度义务 · 查看 Lean 形式化](南宁市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员和制度义务。市场开办者须指定负责人并完善落实病媒生物防控制度与措施。 -/
def marketHealthDuty19 (marketOrganizer designatedStaff preventionSystem measuresImplemented : Bool) : Bool := marketOrganizer && designatedStaff && preventionSystem && measuresImplemented
theorem marketHealthDuty19Positive : marketHealthDuty19 true true true true = true := rfl
example : marketHealthDuty19 true true true true = true := rfl
example : marketHealthDuty19 true false true true = false := rfl
```

</details>

### [南宁市地方性法规制定条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485)

索引公布日 2026-04-03，施行日 2026-04-03。

> 第五条　立法经费列入市本级预算。

[第 5 条 · 立法经费的预算层级 · 查看 Lean 形式化](南宁市地方性法规制定条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法经费的预算层级。检查预算编列事项是否为立法经费，并且预算层级是否为市本级。 -/
inductive BudgetItem where
  | legislativeExpenses | other

inductive BudgetLevel where
  | municipal | districtOrCounty | other

def providesRequiredLegislativeFunding (level : BudgetLevel) (item : BudgetItem) : Bool :=
  match level, item with
  | .municipal, .legislativeExpenses => true
  | _, _ => false

theorem municipalBudgetEntryMustCoverLegislativeExpenses :
    providesRequiredLegislativeFunding .municipal .other = false := rfl

example : providesRequiredLegislativeFunding .municipal .legislativeExpenses = true := rfl
example : providesRequiredLegislativeFunding .districtOrCounty .legislativeExpenses =
    false := rfl
```

</details>

### [南宁市城乡容貌和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f)

索引公布日 2016-12-30。

> 第三条　城乡容貌和环境卫生工作实行统一领导、分级负
> 责、属地管理、公众参与的原则。

[第 3 条 · 城乡容貌和环境卫生工作的管理原则 · 查看 Lean 形式化](南宁市城乡容貌和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡容貌和环境卫生工作的管理原则。同时考察统一领导、分级负责、属地管理和公众参与四项原则。 -/
def managementPrinciples (unifiedLeadership tieredResponsibility territorialManagement
    publicParticipation : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && territorialManagement && publicParticipation

theorem managementPrinciplesRequirePublicParticipation (participation : Bool) :
    managementPrinciples true true true participation = participation := by
  cases participation <;> rfl

example : managementPrinciples true true true true = true := rfl
example : managementPrinciples true true false true = false := rfl
```

</details>

### [南宁市大王滩国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01)

索引公布日 2020-04-21，施行日 2020-05-01。

> 第一条　为了加强大王滩国家湿地公园的保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，根据有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南宁市大王滩国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将湿地生态功能与生物多样性共同纳入维护目标。 -/
def wetlandMaintenanceGoals (ecology biodiversity : Bool) : Bool := ecology && biodiversity

theorem ecologyAloneInsufficient (ecology : Bool) : wetlandMaintenanceGoals ecology false = false := by cases ecology <;> rfl

example : wetlandMaintenanceGoals true true = true := by decide

example : wetlandMaintenanceGoals true false = false := by decide
```

</details>

> 第二条　在大王滩国家湿地公园（以下简称湿地公园）内从事湿地保护、管理和利用等活动，适用本条例。
> 湿地公园内饮用水水源保护和水库管理等活动，适用饮用水水源保护和水库管理等有关法律、法规的规定；有关法律、法规没有规定的，适用本条例的有关规定。

[第 2 条 · 条例适用补充规则 · 查看 Lean 形式化](南宁市大王滩国家湿地公园保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用补充规则。公园内饮用水水源保护和水库管理事项，在相关法律法规无规定时适用本条例有关规定。 -/
def parkFallback (inPark specialMatter specialRule : Bool) : Bool := inPark && specialMatter && !specialRule

theorem specialRulePrecludesFallback (p m : Bool) : parkFallback p m true = false := by cases p <;> cases m <;> rfl

example : parkFallback true true false = true := by decide

example : parkFallback true true true = false := by decide
```

</details>

> 第三条　湿地公园北至良凤江国家森林公园连山管理区，西至新桥拦水坝东侧村道，南至双鱼梁桥，东至南防铁路六留铁路桥以东250米处，具体范围由经法定程序批准的湿地公园总体规划确定。
> 湿地公园保护范围见附图。

[第 3 条 · 规划确定具体范围 · 查看 Lean 形式化](南宁市大王滩国家湿地公园保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划确定具体范围。以经过法定程序批准的湿地公园总体规划作为确定具体范围的依据。 -/
def planDeterminesBoundary (masterPlan lawfullyApproved : Bool) : Bool := masterPlan && lawfullyApproved

theorem unapprovedPlanInsufficient (p : Bool) : planDeterminesBoundary p false = false := by cases p <;> rfl

example : planDeterminesBoundary true true = true := by decide

example : planDeterminesBoundary true false = false := by decide
```

</details>

> 第八条　因湿地公园生态保护需要致使相关权利人的合法权益受到损失的，市人民政府、有关城区人民政府、经开区管委会应当给予补偿，对其生产、生活造成影响的，还应当做出妥善安排。

[第 8 条 · 生态保护补偿及妥善安排 · 查看 Lean 形式化](南宁市大王滩国家湿地公园保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护补偿及妥善安排。因生态保护致合法权益受损应予补偿，影响生产或生活还应妥善安排。 -/
def parkRemedies (protectionCausedLoss production life : Bool) : Bool × Bool := (protectionCausedLoss, protectionCausedLoss && (production || life))

theorem livelihoodImpactAddsArrangement (p : Bool) : parkRemedies true p true = (true, true) := by cases p <;> rfl

example : parkRemedies true true false = (true, true) := by decide

example : parkRemedies true false false = (true, false) := by decide
```

</details>

> 第三十一条　湿地公园实行车辆通行管制，驶入湿地公园的车辆应当服从管理机构管理，按照规定的线路行驶、在规定的区域停放。

[第 31 条 · 入园车辆行驶和停车 · 查看 Lean 形式化](南宁市大王滩国家湿地公园保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入园车辆行驶和停车。入园车辆应按规定线路行驶，在规定区域停放。 -/
def parkVehicleRouteAndParking (route parking : Bool) : Bool := route && parking

theorem wrongParkingFailsTrafficRule (r : Bool) : parkVehicleRouteAndParking r false = false := by cases r <;> rfl

example : parkVehicleRouteAndParking true true = true := by decide

example : parkVehicleRouteAndParking true false = false := by decide
```

</details>

### [南宁市宾阳炮龙文化保护规定](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0)

索引公布日 2025-10-14，施行日 2025-11-01。

> 第十八条　宾阳炮龙文化展示展演活动中燃放烟花爆竹的，应当使用安全环保的烟花爆竹产品，遵守烟花爆竹管理、易制爆危险化学品管理等相关规定。
> 宾阳县人民政府应当制定安全环保系数高、适合宾阳炮龙文化展示展演活动燃放的烟花爆竹技术规范。制定烟花爆竹技术规范应当充分听取炮龙文化保护行业协会、非物质文化遗产代表性项目的代表性传承人、相关村（居）民代表、烟花爆竹企业等宾阳炮龙文化展示展演活动参与者的意见。鼓励、支持宾阳炮龙文化展示展演活动参与者采购、使用符合技术规范的烟花爆竹。

[第 18 条 · 制定规范时的意见征求程序 · 查看 Lean 形式化](南宁市宾阳炮龙文化保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定规范时的意见征求程序。制定规范应当充分听取展示展演活动参与者意见，输入记录是否已充分听取所列各类参与者及其他相关参与者意见 -/
def consultationMet (association heritageRepresentatives residentRepresentatives
    enterprises otherParticipants : Bool) : Bool :=
  association && heritageRepresentatives && residentRepresentatives &&
    enterprises && otherParticipants

theorem missingResidentInputFailsConsultation (association heritage enterprises others : Bool) :
    consultationMet association heritage false enterprises others = false := by
  cases association <;> cases heritage <;> rfl

example : consultationMet true true true true true = true := rfl
example : consultationMet true true true false true = false := rfl
```

</details>

> 第二十二条　本规定自2025年11月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [南宁市居家社区养老服务规定](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27)

索引公布日 2025-04-09，施行日 2025-05-01。

> 第三条　居家社区养老服务以家庭为基础、以社区为依托，以基本公共服务、市场化服务和公益互助服务为支撑，为居家老年人提供就近、便捷的高质量养老服务。

[第 3 条 · 居家社区养老服务的组织基础、支撑及服务目标 · 查看 Lean 形式化](南宁市居家社区养老服务规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家社区养老服务的组织基础、支撑及服务目标。将家庭基础、社区依托和三类服务支撑与为居家老年人提供就近便捷高质量服务的目标联合建模。三类支撑指整体服务体系的支撑。 -/
structure HomeCareFramework where
  familyFoundation : Bool
  communitySupport : Bool
  basicPublicServices : Bool
  marketServices : Bool
  publicInterestMutualAid : Bool
  servesOlderPeopleAtHome : Bool
  nearby : Bool
  convenient : Bool
  highQuality : Bool

def meetsHomeCareFramework (framework : HomeCareFramework) : Bool :=
  framework.familyFoundation && framework.communitySupport &&
    framework.basicPublicServices && framework.marketServices &&
    framework.publicInterestMutualAid && framework.servesOlderPeopleAtHome &&
    framework.nearby && framework.convenient && framework.highQuality

theorem homeCareFrameworkRequiresCommunitySupport (supported : Bool) :
    meetsHomeCareFramework ⟨true, supported, true, true, true, true, true, true, true⟩ =
      supported := by
  cases supported <;> rfl

example : meetsHomeCareFramework ⟨true, true, true, true, true, true, true, true, true⟩ =
    true := rfl
example : meetsHomeCareFramework ⟨true, true, true, true, false, true, true, true, true⟩ =
    false := rfl
```

</details>

### [南宁市居民生活用水二次供水管理规定](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef)

索引公布日 2024-04-09，施行日 2024-05-01。

> 第十八条　本规定所称二次供水设施，是指为居民住宅提供二次供水，从城市公共供水管道接入点至居民用户终端计量装置之间设置的管道以及相关附属设施，包括为二次供水设置的水泵房、供水管道及其附件、贮水设施、水泵、电器设备、电控装置、排水设施、通风装置、消毒设备、自动控制与监控系统、居民用户终端计量装置等，不包括城市公共供水管道接入点。

[第 18 条 · 居民住宅二次供水设施定义的地理边界 · 查看 Lean 形式化](南宁市居民生活用水二次供水管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅二次供水设施定义的地理边界。为居民住宅二次供水设置的管道及其相关附属设施，终端计量装置纳入，公共供水管道接入点排除 -/
inductive SupplyLocation
  | publicConnection | betweenEndpoints | terminalMeter | outside

def withinFacilityDefinition (servesResidentialSecondarySupply : Bool)
    (location : SupplyLocation) : Bool :=
  match location with
  | .betweenEndpoints | .terminalMeter => servesResidentialSecondarySupply
  | .publicConnection | .outside => false

theorem connectionPointExcluded (serves : Bool) :
    withinFacilityDefinition serves .publicConnection = false := rfl

example : withinFacilityDefinition true .terminalMeter = true := rfl
example : withinFacilityDefinition false .betweenEndpoints = false := rfl
```

</details>

### [南宁市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf)

索引公布日 1996-05-30，施行日 1996-05-30。

> 第三条　本条例所称市政设施包括：
> （一）城市道路：城市街道和小街小巷以及公共广场、公共停车场等供车辆、行人通行的地方；
> （二）城市桥梁：河道桥梁、立交桥、人行天桥、过街地下通道、高架道路、涵洞、隧道，以及河道桥梁安全保护区；
> （三）城市排水设施：雨水管道、污水管道、暗渠、明渠、泵站、污水处理厂及其附属设施；
> （四）城市道路照明设施：城市道路、桥梁和不售票的公共绿地等处的照明设施；
> （五）以上市政设施的附属设施。

[第 3 条 · 第三、四项举例 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三、四项举例。城市排水设施与所列公共地点的照明设施属于市政设施 -/
def municipalUtilities (urbanDrainage coveredPublicLighting : Bool) : Bool :=
  urbanDrainage || coveredPublicLighting

theorem municipalUtilitiesTest : municipalUtilities false true = true := by decide
example : municipalUtilities false true = true := by decide
example : municipalUtilities false false = false := by decide
```

</details>

> 第四条　本市市政设施实行统一管理和分级负责相结合的原则。
> 南宁市市政设施行政主管部门（以下简称市政主管部门），主管市政设施管理工作，负责实施本条例。市市政管理部门、城区城建部门按市人民政府规定的职责负责市政设施的养护、维修。
> 规划、公安、工商、供电、供水、通信等有关部门应当在各自的职责范围内协同市政主管部门，共同做好市政设施管理工作。

[第 4 条 · 养护维修职责 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护维修职责。市市政管理部门、城区城建部门按市政府划定职责承担养护维修 -/
def municipalMaintenance (cityManager districtConstruction assigned : Bool) : Bool :=
  (cityManager || districtConstruction) && assigned

theorem municipalMaintenanceTest : municipalMaintenance false true true = true := by decide
example : municipalMaintenance false true true = true := by decide
example : municipalMaintenance true false false = false := by decide
```

</details>

> 第十条　严格控制城市道路开挖。因特殊情况，确需开挖的，除按规定经市规划部门办理手续外，应当经公安交通管理部门同意，市政主管部门批准，并向市政主管部门缴纳城市道路挖掘修复费和挖掘押金，领取《挖掘许可证》后，方可按照规定挖掘。
> 紧急抢修工程需要开挖城市道路的，应在二十四小时内补办挖掘手续，并在限定时间内回填修复。

[第 10 条 · 常规开挖程序 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常规开挖程序。特殊情况确需开挖时须办规划手续、获两部门同意或批准、缴费及押金、领证 -/
def ordinaryRoadExcavation (necessary planning police municipal fee deposit permit : Bool) : Bool :=
  necessary && planning && police && municipal && fee && deposit && permit

theorem ordinaryRoadExcavationTest : ordinaryRoadExcavation true true true true true true true = true := by decide
example : ordinaryRoadExcavation true true true true true true true = true := by decide
example : ordinaryRoadExcavation true true true true true true false = false := by decide
```

</details>

> 第十三条　经批准开挖道路的单位和个人应遵守下列规定：
> （一）临时封闭城市道路的，应当登报通告后方可施工；
> （二）横向挖掘城市道路、铺设地下管线的，应顶管施工，不能顶管施工的，应当分段开挖，保障车辆通行；
> （三）施工过程中与地下设施发生冲突时，应立即停工，并报告市政主管部门及有关部门处理；
> （四）在交通繁忙路段施工应在夜间10时后至次日凌晨5时进行；
> （五）回填砂石料应当密实，保证工程质量，不得回填泥土或混入垃圾及其杂料；
> （六）施工现场应当悬挂挖掘许可证，设置安全标志和防护设施；
> （七）及时清运施工作业留下的物料和垃圾，保持市容整洁；
> （八）文明施工，确保车辆和行人的安全。

[第 13 条 · 第一项 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。批准开挖且临时封路时施工前须登报 -/
def roadClosurePublication (approved temporaryClosure : Bool) : Bool :=
  approved && temporaryClosure

theorem roadClosurePublicationTest : roadClosurePublication true true = true := by decide
example : roadClosurePublication true true = true := by decide
example : roadClosurePublication true false = false := by decide
```

</details>

> 第十四条　占用城市道路所缴纳的押金，待终止占用后，经市政主管部门验收合格，即予退还；开挖城市道路所缴纳的押金，待竣工验收满一年后，经复验，如无沉陷，予以退还，如发现沉陷，押金扣除修复费后退还，如不足抵扣，由挖掘单位补足。

[第 14 条 · 开挖押金扣款 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开挖押金扣款。复验发现沉陷时以押金抵扣修复费，剩余部分退回 -/
def excavationDepositRefund (deposit repairCost : Nat) : Nat :=
  deposit - repairCost

theorem excavationDepositRefundTest : excavationDepositRefund 1000 300 = 700 := by decide
example : excavationDepositRefund 1000 300 = 700 := by decide
example : excavationDepositRefund 300 1000 = 0 := by decide
```

</details>

> 第十六条　履带车、铁轮车、超重车需要通过城市道路的，应事先报市政主管部门和公安交通部门批准，采取必要的保护措施，按指定的路线和规定的时间通过。

[第 16 条 · 特殊车辆通行 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊车辆通行。所列车辆须经两部门批准并采取保护措施、遵守路线和时间 -/
def specialVehiclePassage (municipal police protection route time : Bool) : Bool :=
  municipal && police && protection && route && time

theorem specialVehiclePassageTest : specialVehiclePassage true true true true true = true := by decide
example : specialVehiclePassage true true true true true = true := by decide
example : specialVehiclePassage true false true true true = false := by decide
```

</details>

> 第十七条　城市道路两侧的水塘蓄水位应低于路面中心线以下五十厘米。水塘水不得外溢淹浸城市道路，因雨水满盈，水塘的使用单位或个人要无条件排水，确保城市道路不被淹浸损害。

[第 17 条 · 水塘维护 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水塘维护。道路两侧水塘须满足比路面中心线低五十厘米的水位限制，且不得淹浸道路 -/
def roadsidePondCompliance (levelCompliant noRoadFlooding : Bool) : Bool :=
  levelCompliant && noRoadFlooding

theorem roadsidePondComplianceTest : roadsidePondCompliance true true = true := by decide
example : roadsidePondCompliance true true = true := by decide
example : roadsidePondCompliance true false = false := by decide
```

</details>

> 第十八条　城市桥梁管理，包括河道桥梁安全保护区的管理。
> 邕江的桥梁安全保护区，是指大桥主体垂直投影面两侧各一百米范围内的陆域和水域，引桥垂直投影面两侧各三十米范围内的陆域；
> 邕江各支流（含湖泊）的桥梁安全保护区，系指大桥主体垂直投影面两侧各三十米范围的陆域和水域，引桥垂直投影面两侧各二十米范围的陆域。

[第 18 条 · 所列保护区空间界限 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列保护区空间界限。主体横向范围邕江一百米、支流三十米，引桥陆域横向范围分别三十米、二十米 -/
def bridgeProtectionRange (mainRiver mainSpan : Bool) : Nat :=
  if mainSpan then (if mainRiver then 100 else 30) else (if mainRiver then 30 else 20)

theorem bridgeProtectionRangeTest : bridgeProtectionRange true true = 100 := by decide
example : bridgeProtectionRange true true = 100 := by decide
example : bridgeProtectionRange false false = 20 := by decide
```

</details>

> 第二十一条　车辆过桥应按照桥梁交通标志、标线所示的车道、限载、限速规定行驶。超载车辆确需通过桥梁时，应当经市政主管部门和公安交通管理部门批准，采取安全防范措施后方可通行。

[第 21 条 · 超载过桥例外 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超载过桥例外。确需过桥的超载车辆须获两部门批准并采取安全防范措施 -/
def overloadedBridgePassage (necessary municipal police protective : Bool) : Bool :=
  necessary && municipal && police && protective

theorem overloadedBridgePassageTest : overloadedBridgePassage true true true true = true := by decide
example : overloadedBridgePassage true true true true = true := by decide
example : overloadedBridgePassage true true false true = false := by decide
```

</details>

> 第二十三条　机动车辆通过经自治区人民政府批准的收费桥梁，应按规定缴纳通行费，服从管理人员的指挥和管理。

[第 23 条 · 收费桥梁机动车通行 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费桥梁机动车通行。机动车经过自治区人民政府批准的收费桥梁须缴费并服从管理 -/
def tollBridgeObligations (motorVehicle approvedTollBridge paid complied : Bool) : Bool :=
  !(motorVehicle && approvedTollBridge) || (paid && complied)

theorem tollBridgeObligationsTest : tollBridgeObligations true true true true = true := by decide
example : tollBridgeObligations true true true true = true := by decide
example : tollBridgeObligations true true true false = false := by decide
```

</details>

> 第二十五条　凡向城市排水管道、沟渠排入污水的机关、企事业单位、私营企业、个体工商户，应按规定向市政主管部门缴纳排水设施使用费。

[第 25 条 · 排水设施使用费 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排水设施使用费。列举主体向城市排水管道或沟渠排入污水须缴费 -/
def drainageUserFee (coveredEntity dischargesSewage publicDrain : Bool) : Bool :=
  coveredEntity && dischargesSewage && publicDrain

theorem drainageUserFeeTest : drainageUserFee true true true = true := by decide
example : drainageUserFee true true true = true := by decide
example : drainageUserFee false true true = false := by decide
```

</details>

> 第二十六条　凡新建、扩建、改建工程需要接通使用城市排水管渠的单位和个人，应向市政主管部门申请并提供有关设计文件、施工图纸、排入的水量、水质、废水治理资料。经审查同意，缴纳增流费后方可组织施工，工程经市政主管部门验收合格发排放许可证后，方可排放。

[第 26 条 · 接通工程排放许可 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接通工程排放许可。接通工程验收合格并取得排放许可证后方可排放 -/
def drainageConnectionRelease (accepted permitted : Bool) : Bool :=
  accepted && permitted

theorem drainageConnectionReleaseTest : drainageConnectionRelease true true = true := by decide
example : drainageConnectionRelease true true = true := by decide
example : drainageConnectionRelease true false = false := by decide
```

</details>

> 第二十八条　凡与城市排水管渠相通的湖、塘、溪、沟渠的水位，应兼顾城市排水的需要，不能堵水造成倒灌、淹没出水口。

[第 28 条 · 相通水体水位要求 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相通水体水位要求。与排水管渠相通的水体不得堵水导致倒灌或淹没出口 -/
def connectedWaterCompliance (connected backflow outletSubmerged : Bool) : Bool :=
  !connected || (!backflow && !outletSubmerged)

theorem connectedWaterComplianceTest : connectedWaterCompliance true false false = true := by decide
example : connectedWaterCompliance true false false = true := by decide
example : connectedWaterCompliance true false true = false := by decide
```

</details>

> 第三十条　新设的地下管线与既有排水设施平面相交时，不允许破截排水管渠。

[第 30 条 · 地下管线相交 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下管线相交。新设地下管线与既有排水设施平面相交时不得破截排水管渠 -/
def drainageCrossingCompliance (newLine intersects cutsDrain : Bool) : Bool :=
  !(newLine && intersects && cutsDrain)

theorem drainageCrossingComplianceTest : drainageCrossingCompliance true true false = true := by decide
example : drainageCrossingCompliance true true false = true := by decide
example : drainageCrossingCompliance true true true = false := by decide
```

</details>

> 第三十四条　社会单位自行投资、集资建设的原有道路照明设施，符合城市道路照明安装质量标准，需要移交市政照明设施管理部门维护和管理的，应提供有关设计图纸、文件、技术资料和必要的维修条件，经市政主管部门验收后，方可办理移交手续。

[第 34 条 · 照明移交手续 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 照明移交手续。符合质量标准的照明设施移交须提供资料和维修条件并通过验收 -/
def lightingTransfer (quality docs repairConditions accepted : Bool) : Bool :=
  quality && docs && repairConditions && accepted

theorem lightingTransferTest : lightingTransfer true true true true = true := by decide
example : lightingTransfer true true true true = true := by decide
example : lightingTransfer true true true false = false := by decide
```

</details>

> 第三十五条　道路照明设施附近的树木距带电物体的安全距离不得小于1米，因自然生长而不符合安全距离标准、影响照明效果或妨碍道路照明设施维修的树木，园林绿化管理部门应当及时组织修剪；因不可抗力致使树木严重危及道路照明设施安全运行的，市政照明设施管理部门应采取紧急措施进行无偿修剪，并同时通知城市园林绿化管理部门，处理善后事宜。

[第 35 条 · 日常修剪责任 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常修剪责任。树木因自然生长而不符合安全距离、影响照明或妨碍维修时由园林绿化部门修剪 -/
def ordinaryTreeTrimming (naturalGrowth unsafeDistance affectsLighting impedesMaintenance : Bool) : Bool :=
  naturalGrowth && (unsafeDistance || affectsLighting || impedesMaintenance)

theorem ordinaryTreeTrimmingTest : ordinaryTreeTrimming true false true false = true := by decide
example : ordinaryTreeTrimming true false true false = true := by decide
example : ordinaryTreeTrimming true false false false = false := by decide
```

</details>

> 第四十条　越权审批占用、挖掘市政设施的，其批文无效；对审批单位的主管人员和有关责任人员，由其所在单位或者上级主管部门给予行政处分或者经济处罚。

[第 40 条 · 越权审批 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 越权审批。占用或开挖市政设施的越权批文无效 -/
def municipalApprovalInvalid (occupation excavation beyondAuthority : Bool) : Bool :=
  (occupation || excavation) && beyondAuthority

theorem municipalApprovalInvalidTest : municipalApprovalInvalid false true true = true := by decide
example : municipalApprovalInvalid false true true = true := by decide
example : municipalApprovalInvalid false true false = false := by decide
```

</details>

> 第四十一条　逾期不缴纳市政设施占用费，道路挖掘修复费，损害排水设施补偿费，增流费的，每超过一天加收千分之五的滞纳金；到期不缴纳罚款的，每日按罚款数额的百分之三加处罚款。

[第 41 条 · 逐日加收比率 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L233)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逐日加收比率。列举费用滞纳金每日千分之五，罚款加处罚款每日百分之三，返回千分率乘逾期日数 -/
def municipalSurchargePerMille (isFine : Bool) (days : Nat) : Nat :=
  (if isFine then 30 else 5) * days

theorem municipalSurchargePerMilleTest : municipalSurchargePerMille true 3 = 90 := by decide
example : municipalSurchargePerMille true 3 = 90 := by decide
example : municipalSurchargePerMille false 3 = 15 := by decide
```

</details>

> 第四十五条　市政主管部门和管理部门工作人员不履行职责、玩忽职守造成损失的，滥用职权、徇私舞弊、贪污受贿的，由其所在机关单位或上级行政机关依照有关法律、法规的规定给予行政处分；情节严重构成犯罪的，依法追究刑事责任。

[第 45 条 · 处分的失职与职务违法情形 · 查看 Lean 形式化](南宁市市政设施管理条例.lean#L245)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分的失职与职务违法情形。不履职或玩忽职守造成损失，或有滥权、徇私、贪污受贿时依法给予行政处分 -/
def municipalStaffDiscipline (omission negligence loss abuse favoritism corruption : Bool) : Bool :=
  ((omission || negligence) && loss) || abuse || favoritism || corruption

theorem municipalStaffDisciplineTest : municipalStaffDiscipline true false true false false false = true := by decide
example : municipalStaffDiscipline true false true false false false = true := by decide
example : municipalStaffDiscipline true false false false false false = false := by decide
```

</details>

### [南宁市扬美古镇保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2)

索引公布日 2022-04-11，施行日 2022-05-01。

> 第十七条　江南区人民政府应当划定古镇保护范围内禁止或者限制燃放烟花爆竹的区域、时段，并向社会公布。
> 在古镇保护范围内，不得储存烟花爆竹。
> 在禁止燃放烟花爆竹的区域内，不得销售、燃放烟花爆竹。

[第 17 条 · 江南区人民政府划定区域和时段并向社会公布的职责 · 查看 Lean 形式化](南宁市扬美古镇保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 江南区人民政府划定区域和时段并向社会公布的职责。保护范围内的禁止或限制燃放安排须划定区域、时段并公布 -/
def designationDutyMet (areasDesignated periodsDesignated publiclyAnnounced : Bool) : Bool :=
  areasDesignated && periodsDesignated && publiclyAnnounced

theorem unpublishedDesignationIncomplete (areas periods : Bool) :
    designationDutyMet areas periods false = false := by
  cases areas <;> cases periods <;> rfl

example : designationDutyMet true true true = true := rfl
example : designationDutyMet true false true = false := rfl
```

</details>

### [南宁市昆仑关保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b)

索引公布日 2021-08-06，施行日 2021-08-06。

> 第一条　为了加强昆仑关的保护管理，传承昆仑关军事历史文化，弘扬爱国主义精神，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南宁市昆仑关保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强保护管理并传承昆仑关历史文化。 -/
def passConservationGoals (management heritage : Bool) : Bool := management && heritage

theorem managementAloneInsufficient (m : Bool) : passConservationGoals m false = false := by cases m <;> rfl

example : passConservationGoals true true = true := by decide

example : passConservationGoals true false = false := by decide
```

</details>

> 第二条　本条例所称昆仑关，是指以国务院核定公布的昆仑关战役旧址为核心，由昆仑山、抵宝山、之堪山、大象山、草帽山等山体围合而成的区域，以及国防教育基地、旅游配套服务区，总面积112.66公顷。其中，昆仑关战役旧址保护范围及其建设控制地带为重点保护区，其余为一般保护区。
> 昆仑关外设保护控制区，由公秀山、罗伞山、石牛岭、人形山、石人山等山体围合而成，面积1477.34公顷。
> 昆仑关分区保护的具体范围见附图。

[第 2 条 · 重点保护区划分 · 查看 Lean 形式化](南宁市昆仑关保护管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区划分。旧址保护范围及其建设控制地带属于重点保护区。 -/
def keyProtectionZone (siteProtection constructionControl : Bool) : Bool := siteProtection || constructionControl

theorem siteControlBeltIsKeyZone (s : Bool) : keyProtectionZone s true = true := by cases s <;> rfl

example : keyProtectionZone false true = true := by decide

example : keyProtectionZone false false = false := by decide
```

</details>

> 第十三条　重点保护区的保护和建设等各项管理活动，适用《中华人民共和国文物保护法》等法律、法规的规定。

[第 13 条 · 重点保护区文物管理适法 · 查看 Lean 形式化](南宁市昆仑关保护管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区文物管理适法。重点保护区的保护、建设等管理活动适用文物保护法等规定。 -/
def heritageManagementRules (keyZone : Bool) (activity : Nat) : Bool := keyZone && (activity == 1 || activity == 2)
-- 1 表示保护管理，2 表示建设管理。

theorem constructionManagementCovered  : heritageManagementRules true 2 = true := by decide

example : heritageManagementRules true 1 = true := by decide

example : heritageManagementRules false 2 = false := by decide
```

</details>

> 第二十五条　保护控制区内禁止储存爆炸、易燃、放射性、毒害性、腐蚀性物品，禁止建设与昆仑关保护功能定位不符、污染环境的项目。

[第 25 条 · 保护控制区建设项目 · 查看 Lean 形式化](南宁市昆仑关保护管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护控制区建设项目。禁止在保护控制区建设污染环境的项目。 -/
def pollutingProjectBan (inControlZone polluting : Bool) : Bool := inControlZone && polluting

theorem pollutingProjectProhibited  : pollutingProjectBan true true = true := by decide

example : pollutingProjectBan true true = true := by decide

example : pollutingProjectBan false true = false := by decide
```

</details>

> 第三十一条　违反本条例第二十二条规定的，由昆仑关管理机构责令改正，并按下列规定进行处罚：
> （一）在建（构）筑物、公用设施、树木等上乱张贴、乱涂写、乱刻画、乱悬挂的，没收与违法行为有关的物品，处五十元以上五百元以下罚款；指使他人涂写、刻画、张贴、悬挂的，按对违法行为人的罚款数额的五倍予以罚款；
> （二）随地吐痰、便溺，乱扔垃圾和废弃物，情节轻微的，给予警告；情节严重的，处五十元以上五百元以下罚款。

[第 31 条 · 严重乱扔垃圾罚款 · 查看 Lean 形式化](南宁市昆仑关保护管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重乱扔垃圾罚款。就情节严重的乱扔垃圾情形检验罚款是否位于五十元至五百元闭区间。 -/
def seriousLitterFine (amount : Nat) : Bool := decide (50 ≤ amount ∧ amount ≤ 500)

theorem litterFineIncludesMaximum  : seriousLitterFine 500 = true := by decide

example : seriousLitterFine 50 = true := by decide

example : seriousLitterFine 501 = false := by decide
```

</details>

### [南宁市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e)

索引公布日 2026-04-03，施行日 2026-04-03。

> 第四条　依法设立的殡仪馆、火葬场、公墓、骨灰堂是殡葬服务单位，为社会提供殡葬服务。

[第 4 条 · 殡葬服务单位的法定列举 · 查看 Lean 形式化](南宁市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 殡葬服务单位的法定列举。对依法设立并属于殡仪馆、火葬场、公墓、骨灰堂之一的单位，确认条文所列为社会提供殡葬服务的单位身份。 -/
inductive FacilityKind where
  | funeralHome | crematorium | cemetery | columbarium | other

def isListedFuneralServiceUnit (kind : FacilityKind) (lawfullyEstablished : Bool) : Bool :=
  lawfullyEstablished && (match kind with
    | .funeralHome | .crematorium | .cemetery | .columbarium => true
    | .other => false)

theorem listedFuneralServiceUnitRequiresLawfulEstablishment (kind : FacilityKind) :
    isListedFuneralServiceUnit kind false = false := rfl

example : isListedFuneralServiceUnit .columbarium true = true := rfl
example : isListedFuneralServiceUnit .other true = false := rfl
example : isListedFuneralServiceUnit .cemetery false = false := rfl
```

</details>

> 第十条　因患传染病死亡的，依照《中华人民共和国传染病防治法》的有关规定处理。

[第 10 条 · 法定程序转引 · 查看 Lean 形式化](南宁市殡葬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定程序转引。传染病致死事项依法适用传染病防治法。 -/
def communicableDiseaseDeathReferral10 (personDied communicableDiseaseCausedDeath followsCommunicableDiseaseLaw : Bool) : Bool := personDied && communicableDiseaseCausedDeath && followsCommunicableDiseaseLaw
theorem communicableDiseaseDeathReferral10Positive : communicableDiseaseDeathReferral10 true true true = true := rfl
example : communicableDiseaseDeathReferral10 true true true = true := rfl
example : communicableDiseaseDeathReferral10 true false true = false := rfl
```

</details>

> 第二十九条　本条例自2000年9月1日施行。1985年3月14日发布的《南宁市殡葬管理暂行规定》同时废止。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](南宁市殡葬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。使用有效公历日期的年月日数值编码，比较原文所定的2000年9月1日。暂行规定于同一日期废止。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def funeralRegulationCommencedBy (dateCode : Nat) : Bool :=
  decide (20000901 ≤ dateCode)

def interimFuneralRulesRepealedBy (dateCode : Nat) : Bool :=
  decide (20000901 ≤ dateCode)

theorem funeralRegulationAndRepealShareBoundary :
    funeralRegulationCommencedBy 20000901 = true ∧
    interimFuneralRulesRepealedBy 20000901 = true ∧
    funeralRegulationCommencedBy 20000831 = false ∧
    interimFuneralRulesRepealedBy 20000831 = false := by
  decide

example : funeralRegulationCommencedBy 20000901 = true := by decide
example : funeralRegulationCommencedBy 20000831 = false := by decide
example : interimFuneralRulesRepealedBy 20000901 = true := by decide
example : interimFuneralRulesRepealedBy 20000831 = false := by decide
```

</details>

### [南宁市民族教育条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2)

索引公布日 2011-02-09。

> 第二十条　市、县民族高中和民族中等职业学校、民族班主要面向民族地区招收品学兼优、家庭经济困难的少数民族应届初中毕业生。

[第 20 条 · 全文 · 查看 Lean 形式化](南宁市民族教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列民族学校和民族班主要招收民族地区符合族属、应届、品学及经济条件的学生。 -/
def primaryAdmissionsTarget20 (listedEthnicSchool ethnicArea minority graduatingMiddleSchool academicAndConduct financialDifficulty : Bool) : Bool := listedEthnicSchool && ethnicArea && minority && graduatingMiddleSchool && academicAndConduct && financialDifficulty
theorem primaryAdmissionsTarget20Positive : primaryAdmissionsTarget20 true true true true true true = true := rfl
example : primaryAdmissionsTarget20 true true true true true true = true := rfl
example : primaryAdmissionsTarget20 true true true false true true = false := rfl
```

</details>

> 第二十一条　市属民族高中、民族班面向市辖各县（区）招生，各县民族高中面向本县招生。

[第 21 条 · 全文 · 查看 Lean 形式化](南宁市民族教育条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市属民族高中和班面向所辖各县区，县属民族高中面向本县。 -/
def admissionTerritory21 (cityEthnicHighOrClass applicantInCityCountyOrDistrict countyEthnicHigh applicantInOwnCounty : Bool) : Bool := (cityEthnicHighOrClass && applicantInCityCountyOrDistrict) || (countyEthnicHigh && applicantInOwnCounty)
theorem admissionTerritory21Positive : admissionTerritory21 true true false false = true := rfl
example : admissionTerritory21 true true false false = true := rfl
example : admissionTerritory21 false true true false = false := rfl
```

</details>

> 第三十四条　对贫困、边远的民族地区中小学校、各类民族学校和民族班减免学生的学杂费、课本费、寄宿费和补贴的生活费，由市、县（区）财政拨专款解决。

[第 34 条 · 全文 · 查看 Lean 形式化](南宁市民族教育条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市县区财政专项解决边远贫困民族地区所列学校及民族班费用减免和生活补贴。 -/
def educationFundAppropriation34 (cityOrCountyDistrictFinance eligibleSchool coversReducedFees orLivingSubsidy dedicatedFunds : Bool) : Bool := cityOrCountyDistrictFinance && eligibleSchool && (coversReducedFees || orLivingSubsidy) && dedicatedFunds
theorem educationFundAppropriation34Positive : educationFundAppropriation34 true true false true true = true := rfl
example : educationFundAppropriation34 true true false true true = true := rfl
example : educationFundAppropriation34 true true true false false = false := rfl
```

</details>

### [南宁市水库管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4)

索引公布日 2021-08-06，施行日 2021-08-06。

> 第一条　为了加强水库管理，保障水库运行安全，保护水库生态环境，合理开发利用水库资源，根据《中华人民共和国水法》和《中华人民共和国防洪法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南宁市水库管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将水库生态保护和水库资源合理开发利用均纳入目的。 -/
def reservoirResourceGoals (ecology rationalUse : Bool) : Bool := ecology && rationalUse

theorem resourceUseAloneInsufficient (u : Bool) : reservoirResourceGoals false u = false := by cases u <;> rfl

example : reservoirResourceGoals true true = true := by decide

example : reservoirResourceGoals false true = false := by decide
```

</details>

> 第三条　本条例所称水库，是指通过堤坝形成的主要起拦洪蓄水和调节水资源作用，库容在10万立方米以上的水利工程，以发电为主的水利工程除外。

[第 3 条 · 水库定义 · 查看 Lean 形式化](南宁市水库管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库定义。堤坝形成的工程，主要用于拦洪蓄水和调节水资源，库容至少十万立方米，并排除以发电为主的工程。 -/
def statutoryReservoir (dam mainWaterRole mainPower : Bool) (capacity : Nat) : Bool := dam && mainWaterRole && !mainPower && decide (100000 ≤ capacity)

theorem primarilyHydropowerExcluded  : statutoryReservoir true true true 100000 = false := by decide

example : statutoryReservoir true true false 100000 = true := by decide

example : statutoryReservoir true true false 99999 = false := by decide
```

</details>

### [南宁市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d)

索引公布日 2026-04-03，施行日 2026-04-03。

> 第七条　每年11月为本市消防安全宣传月。

[第 7 条 · 每年消防安全宣传月 · 查看 Lean 形式化](南宁市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每年消防安全宣传月。以公历月份编号表达每年十一月的宣传月安排 -/
def isFireSafetyAwarenessMonth (month : Nat) : Bool :=
  month == 11

theorem novemberIsAwarenessMonth : isFireSafetyAwarenessMonth 11 = true := rfl

example : isFireSafetyAwarenessMonth 11 = true := rfl
example : isFireSafetyAwarenessMonth 10 = false := rfl
```

</details>

> 第二十八条　公安派出所接受消防救援机构的业务指导，协助消防救援机构开展灭火救援，维护火灾现场秩序，并根据消防救援机构的委托，查处适用简易程序的消防案件。

[第 28 条 · 公安派出所接受业务指导及受委托查处案件的行政职责 · 查看 Lean 形式化](南宁市消防条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安派出所接受业务指导及受委托查处案件的行政职责。公安派出所接受消防救援机构业务指导，条文所述查处职责以该机构委托且案件适用简易程序为条件 -/
inductive GuidanceSource where
  | fireRescueAgency | other
  deriving DecidableEq

def stationMustAcceptGuidance (source : GuidanceSource) : Bool :=
  decide (source = .fireRescueAgency)

def delegatedHandlingApplies (delegated summaryProcedure : Bool) : Bool :=
  delegated && summaryProcedure

theorem noDelegationNoDelegatedHandling (summaryProcedure : Bool) :
    delegatedHandlingApplies false summaryProcedure = false := rfl

example : stationMustAcceptGuidance .fireRescueAgency = true := rfl
example : delegatedHandlingApplies true true = true := rfl
example : delegatedHandlingApplies true false = false := rfl
```

</details>

### [南宁市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697)

索引公布日 2023-08-08，施行日 2023-09-01。

> 第三十七条　爱卫会应当根据当地蚊、蝇、蟑螂、鼠等病媒生物的密度水平、危害程度以及活动规律等，采取日常防制和集中防制、专业防制和常规防制相结合的方式，开展以环境治理为主、药物防制为辅的病媒生物预防控制工作。

[第 37 条 · 机关、评估、原则 · 查看 Lean 形式化](南宁市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关、评估、原则。爱卫会结合当地三项评估，按日常与集中、专业与常规结合及环境治理为主的原则组织防控。 -/
def municipalHygieneGovernance37 (patrioticHealthCommittee assessedDensity assessedImpact assessedActivity routineAndFocused professionalAndOrdinary environmentalFirst : Bool) : Bool := patrioticHealthCommittee && assessedDensity && assessedImpact && assessedActivity && routineAndFocused && professionalAndOrdinary && environmentalFirst
theorem municipalHygieneGovernance37Positive : municipalHygieneGovernance37 true true true true true true true = true := rfl
example : municipalHygieneGovernance37 true true true true true true true = true := rfl
example : municipalHygieneGovernance37 true true false true true true true = false := rfl
```

</details>

### [南宁市献血条例](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f)

索引公布日 2021-10-09，施行日 2021-11-01。

> 第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，弘扬社会主义核心价值观，根据《中华人民共和国献血法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](南宁市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将弘扬人道主义精神所对应的发扬要求与弘扬社会主义核心价值观一并列入目的。 -/
def donationValues (humanitarian coreValues : Bool) : Bool := humanitarian && coreValues

theorem humanitarianGoalAloneInsufficient (h : Bool) : donationValues h false = false := by cases h <;> rfl

example : donationValues true true = true := by decide

example : donationValues true false = false := by decide
```

</details>

> 第七条　市、县（市）卫生健康主管部门应当会同自然资源部门编制固定采血点布局规划，报同级人民政府批准后纳入控制性详细规划。
> 卫生健康主管部门应当会同公安、市政园林等部门合理设置流动采血车道路停放点及其指示牌。公安、市政园林等部门应当为采血点及其指示牌的设置和采血车的通行、停放以及献血宣传等活动给予支持。
> 任何单位和个人不得阻止、干扰流动采血车的正常停放，不得妨碍采血活动的正常开展。采血车在道路停车泊位停放并实施采血活动的，免于支付停车位使用费。

[第 7 条 · 固定采血点布局规划 · 查看 Lean 形式化](南宁市献血条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定采血点布局规划。会同自然资源部门编制的布局规划报同级人民政府批准后纳入控制性详细规划。 -/
def canIncorporateSitePlan (jointlyPrepared approvedByPeerGovernment : Bool) : Bool := jointlyPrepared && approvedByPeerGovernment

theorem planningNeedsGovernmentApproval (p : Bool) : canIncorporateSitePlan p false = false := by cases p <;> rfl

example : canIncorporateSitePlan true true = true := by decide

example : canIncorporateSitePlan true false = false := by decide
```

</details>

> 第十二条　在本市献血的献血者及其近亲属临床用血的，除医疗急救用血外，医疗机构应当予以优先保障。

[第 12 条 · 供血优先行政资格 · 查看 Lean 形式化](南宁市献血条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供血优先行政资格。对本市献血者及其近亲属的优先资格保留急救用血例外，以既定急救状态为输入。 -/
def donorPriority (localDonation eligibleRelationship emergency : Bool) : Bool := localDonation && eligibleRelationship && !emergency

theorem emergencyOverridesDonorPriority (d r : Bool) : donorPriority d r true = false := by cases d <;> cases r <;> rfl

example : donorPriority true true false = true := by decide

example : donorPriority true true true = false := by decide
```

</details>

> 第十三条　公民临床用血时只支付用于血液的采集、储存、分离、检验等费用。
> 献血者临床用血的，免交前款规定的费用。
> 献血者的近亲属自献血者最近一次献血之日起五年内临床用血的，按照献血者既往献血总量的两倍免交本条第一款规定的费用；五年后临床用血的，按照献血者既往献血总量等量免交本条第一款规定的费用。
> 献血者的近亲属合计免交的临床用血费用不得超过前款规定用血费用的总和，已免交临床用血费用的献血量不得重复累计。

[第 13 条 · 近亲属费用减免计量 · 查看 Lean 形式化](南宁市献血条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 近亲属费用减免计量。由是否处在最近一次献血起五年内决定近亲属费用减免所对应的额度倍数。 -/
def relativeFeeAllowance (withinFiveYears : Bool) (total : Nat) : Nat := if withinFiveYears then 2 * total else total

theorem withinFiveYearsDoublesAllowance (t : Nat) : relativeFeeAllowance true t = 2 * t := rfl

example : relativeFeeAllowance true 400 = 800 := by decide

example : relativeFeeAllowance false 400 ≠ 800 := by decide
```

</details>

> 第十四条　献血者及其近亲属在本市临床用血的，用血费用由就诊的医疗机构按照规定减免。
> 献血者及其近亲属在异地临床用血的，由本市血站办理用血费用报销手续。

[第 14 条 · 费用减免和报销的办理主体 · 查看 Lean 形式化](南宁市献血条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用减免和报销的办理主体。本市就诊由医疗机构减免费用，异地就诊由本市血站办理报销。 -/
inductive FeeHandling | providerReduction | cityStationReimbursement deriving DecidableEq

def feeHandling (localCare : Bool) : FeeHandling := if localCare then .providerReduction else .cityStationReimbursement

theorem outsideCityUsesBloodStation  : feeHandling false = .cityStationReimbursement := rfl

example : feeHandling true = .providerReduction := by decide

example : feeHandling false ≠ .providerReduction := by decide
```

</details>

> 第二十一条　违反本条例第七条第三款规定，阻止、干扰流动采血车正常停放，妨碍采血活动正常开展，或者收取采血车停车位使用费的，由公安机关等部门责令改正，依法予以处罚。

[第 21 条 · 停车收费的责令改正 · 查看 Lean 形式化](南宁市献血条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车收费的责令改正。对违反第七条第三款收取采血车停车位使用费的情形，公安机关等部门责令改正。 -/
def parkingFeeCorrection (roadSpace collectionInProgress feeCharged : Bool) : Bool := roadSpace && collectionInProgress && feeCharged

theorem improperParkingFeeTriggersCorrection  : parkingFeeCorrection true true true = true := by decide

example : parkingFeeCorrection true true true = true := by decide

example : parkingFeeCorrection true true false = false := by decide
```

</details>

> 第二十三条　本条例实施前已经献血的，献血者及其近亲属临床用血以及享受相关优待适用本条例。

[第 23 条 · 过渡适用 · 查看 Lean 形式化](南宁市献血条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 过渡适用。条例实施前已经献血，献血者及其近亲属享受相关优待适用本条例。 -/
def priorDonationTransition (donatedBefore donor closeRelative : Bool) : Bool := donatedBefore && (donor || closeRelative)

theorem priorDonationCoversCloseRelative  : priorDonationTransition true false true = true := by decide

example : priorDonationTransition true true false = true := by decide

example : priorDonationTransition false true false = false := by decide
```

</details>

### [南宁市社会急救医疗管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb)

索引公布日 2026-04-03，施行日 2026-04-03。

> 第三条　社会急救医疗实行属地管理。本市行政区域内的各级各类医疗机构和与社会急救医疗行为相关的单位和个人，均应当遵守本条例。

[第 3 条 · 属地适用范围 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地适用范围。市域内医疗机构及其他与社会急救医疗行为相关的主体应遵守条例 -/
def emergencyCareScope (inCity medicalInstitution relatedActor : Bool) : Bool :=
  inCity && (medicalInstitution || relatedActor)

theorem emergencyCareScopeTest : emergencyCareScope true false true = true := by decide
example : emergencyCareScope true false true = true := by decide
example : emergencyCareScope false true true = false := by decide
```

</details>

> 第四条　社会急救医疗遵循统一指挥调度，就急、就近实施救护的原则。

[第 4 条 · 全文 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L262)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。社会急救实行统一调度、就急就近原则。 -/
def emergencyDispatchPrinciples4 (socialEmergencyCare unifiedCommand urgencyPriority proximityPriority : Bool) : Bool := socialEmergencyCare && unifiedCommand && urgencyPriority && proximityPriority
theorem emergencyDispatchPrinciples4Positive : emergencyDispatchPrinciples4 true true true true = true := rfl
example : emergencyDispatchPrinciples4 true true true true = true := rfl
example : emergencyDispatchPrinciples4 true true false true = false := rfl
```

</details>

> 第六条　对在社会急救医疗工作中做出突出贡献的单位和个人，按照国家和自治区有关规定给予表彰、奖励。

[第 6 条 · 表彰奖励条件 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励条件。突出贡献者依国家和自治区规定获得表彰奖励 -/
def emergencyCareRecognition (outstanding nationalRules regionalRules : Bool) : Bool :=
  outstanding && nationalRules && regionalRules

theorem emergencyCareRecognitionTest : emergencyCareRecognition true true true = true := by decide
example : emergencyCareRecognition true true true = true := by decide
example : emergencyCareRecognition false true true = false := by decide
```

</details>

> 第七条　市卫生健康主管部门主管本市行政区域内社会急救医疗工作。
> 县（区）卫生健康主管部门在市卫生健康主管部门指导下负责本辖区内社会急救医疗工作。
> 发展和改革、教育、工业和信息化、公安、民政、财政、人力资源和社会保障、自然资源、交通运输、应急管理、市场监督管理、医疗保障、市政和园林、机关事务管理、消防救援、红十字会等有关部门和单位按照各自职责，做好社会急救医疗相关工作。

[第 7 条 · 县区职责范围 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县区职责范围。县区卫生健康部门在市级部门指导下负责本辖区工作 -/
def districtEmergencyResponsibility (districtDepartment withinDistrict cityGuidance : Bool) : Bool :=
  districtDepartment && withinDistrict && cityGuidance

theorem districtEmergencyResponsibilityTest : districtEmergencyResponsibility true true true = true := by decide
example : districtEmergencyResponsibility true true true = true := by decide
example : districtEmergencyResponsibility true false true = false := by decide
```

</details>

> 第九条　南宁市社会急救医疗网络包括：
> （一）南宁急救医疗中心及其分中心；
> （二）急救医疗站（点）；
> （三）接诊医疗机构。

[第 9 条 · 机构类别 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构类别。中心及分中心、站点、接诊医疗机构列入社会急救医疗网络 -/
def emergencyNetworkMembership (centerOrBranch station receivingInstitution : Bool) : Bool :=
  centerOrBranch || station || receivingInstitution

theorem emergencyNetworkMembershipTest : emergencyNetworkMembership false true false = true := by decide
example : emergencyNetworkMembership false true false = true := by decide
example : emergencyNetworkMembership false false false = false := by decide
```

</details>

> 第十三条　机场、火车站、长途汽车客运站、城市轨道交通站点、体育场馆、会展场馆、风景旅游区、大型工矿企业、学校及其他容易发生灾害性、突发性事件的单位，应当配备掌握急救技能的工作人员，协助开展发生在本单位区域内的灾害性、突发性事件的紧急医疗救援工作。

[第 13 条 · 人员配备义务 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员配备义务。列举单位及其他容易发生灾害性、突发性事件的单位应配备具备相应技能的工作人员 -/
def emergencyStaffingCompliance (listedUnit eventProne staffed : Bool) : Bool :=
  !(listedUnit || eventProne) || staffed

theorem emergencyStaffingForHighRiskUnit (staffed : Bool) :
    emergencyStaffingCompliance false true staffed = staffed := by cases staffed <;> decide
example : emergencyStaffingCompliance true false true = true := by decide
example : emergencyStaffingCompliance false true false = false := by decide
```

</details>

> 第十四条　具备下列条件的医疗机构，市卫生健康主管部门可以将其纳入社会急救医疗网络：
> （一）设有急诊科，并按照规定配备具有急救医疗专业知识和技能的执业医师、执业护士；
> （二）配有抢救监护型救护车，车内设备和急救药品、器械符合配置标准；
> （三）具有完善的急救医疗管理制度；
> （四）国家和自治区卫生健康主管部门规定的承担院前医疗急救任务应当具备的其他条件。
> 在急救医疗资源短缺地区，市卫生健康主管部门根据实际需要，可以确定当地符合本条第一款第一项、第二项和第三项规定条件的医疗机构纳入社会急救医疗网络并承担院前医疗急救任务。

[第 14 条 · 纳入网络的行政条件 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入网络的行政条件。满足列举三项基本条件并满足其他规定条件，或在资源短缺地区按实际需要适用例外时，可纳入网络 -/
def emergencyNetworkEligibility (staffing ambulanceCompliance governance otherRules shortage needed : Bool) : Bool :=
  staffing && ambulanceCompliance && governance && (otherRules || (shortage && needed))

theorem emergencyNetworkEligibilityTest : emergencyNetworkEligibility true true true false true true = true := by decide
example : emergencyNetworkEligibility true true true false true true = true := by decide
example : emergencyNetworkEligibility true true true false true false = false := by decide
```

</details>

> 第十五条　南宁急救医疗中心设立“120”调度中心，负责受理紧急医疗呼救。紧急医疗呼救使用“120”特别服务号码。

[第 15 条 · 紧急呼救专号 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急呼救专号。以号码表示紧急医疗呼救特别服务号码 -/
def emergencyCallNumber (isEmergencyCall : Bool) : Nat :=
  if isEmergencyCall then 120 else 0

theorem emergencyCallNumberTest : emergencyCallNumber true = 120 := by decide
example : emergencyCallNumber true = 120 := by decide
example : emergencyCallNumber false = 0 := by decide
```

</details>

> 第十六条　急救医疗站（点）实行24小时急救医疗值班制度。
> 急救医疗站（点）接到“120”调度中心指令，除不可抗力外，应当在市卫生健康主管部门规定的时间内派出“120”急救车和急救人员。
> 急救医疗站（点）不得拒绝出诊或者拒治、拒运伤病员。

[第 16 条 · 派车行政时限 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派车行政时限。接到调度指令且无不可抗力时须按主管部门规定时限派出 -/
def dispatchDeadlineApplies (dispatched forceMajeure : Bool) : Bool :=
  dispatched && !forceMajeure

theorem dispatchDeadlineAppliesTest : dispatchDeadlineApplies true false = true := by decide
example : dispatchDeadlineApplies true false = true := by decide
example : dispatchDeadlineApplies true true = false := by decide
```

</details>

> 第十七条　“120”调度中心的调度人员应当具备相应的执业资格，在受理急救医疗呼救时应当对伤病员或者现场其他人员给予必要的自救或者互救指导。

[第 17 条 · 资格与职责 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L272)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资格与职责。120调度员须具相应执业资格，受理呼救时负必要指导义务。 -/
def dispatchAdministrativeDuty17 (center120Dispatcher professionallyQualified acceptsEmergencyCall givesNecessaryGuidance : Bool) : Bool := center120Dispatcher && professionallyQualified && acceptsEmergencyCall && givesNecessaryGuidance
theorem dispatchAdministrativeDuty17Positive : dispatchAdministrativeDuty17 true true true true = true := rfl
example : dispatchAdministrativeDuty17 true true true true = true := rfl
example : dispatchAdministrativeDuty17 true false true true = false := rfl
```

</details>

> 第十九条　急救人员将患者送达接诊医疗机构后，接诊医疗机构相关人员应当及时与急救人员办理患者交接的书面手续，按照首诊负责制的要求采取措施进行救治，不得以任何理由拒绝或者推诿，不得无故占用救护车的设施、设备。

[第 19 条 · 书面交接 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面交接。送达接诊医疗机构后须及时办理书面交接 -/
def patientHandoverCompliance (arrived timelyWrittenHandover : Bool) : Bool :=
  !arrived || timelyWrittenHandover

theorem patientHandoverComplianceTest : patientHandoverCompliance true true = true := by decide
example : patientHandoverCompliance true true = true := by decide
example : patientHandoverCompliance true false = false := by decide
```

</details>

> 第二十一条　急救医疗站（点）、接诊医疗机构应当及时将实施的急救医疗情况报告“120”调度中心。

[第 21 条 · 行政报告义务 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政报告义务。急救站点和接诊医疗机构实施急救医疗后须及时向调度中心报告 -/
def emergencyCareReport (station receivingInstitution providedCare : Bool) : Bool :=
  (station || receivingInstitution) && providedCare

theorem emergencyCareReportTest : emergencyCareReport false true true = true := by decide
example : emergencyCareReport false true true = true := by decide
example : emergencyCareReport false true false = false := by decide
```

</details>

> 第二十三条　“120”急救车应当按照规定喷涂统一的标志图案，安装警报器、标志灯具，车载装备应当符合标准。
> 非“120”急救车不得喷涂“120”“院前医疗急救”“南宁急救”等急救标识。
> 值班“120”急救车应当专车专用，任何单位和个人不得使用其从事非院前医疗急救活动。

[第 23 条 · 专车专用与标识限制 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专车专用与标识限制。非急救车辆不得喷涂急救标识，值班急救车辆不得被用于非院前急救活动 -/
def emergencyVehicleUseCompliance (designated onDuty marked nonEmergencyUse : Bool) : Bool :=
  (designated || !marked) && (!(designated && onDuty) || !nonEmergencyUse)

theorem emergencyVehicleUseComplianceTest : emergencyVehicleUseCompliance true true true false = true := by decide
example : emergencyVehicleUseCompliance true true true false = true := by decide
example : emergencyVehicleUseCompliance false false true false = false := by decide
```

</details>

> 第二十四条　社会急救医疗的出车、出诊、抢救、治疗等收费，按照医疗保障主管部门核定的项目和标准收取，收费标准应当向社会公示。
> 伤病员或者其家属应当按照规定支付急救医疗费用。

[第 24 条 · 收费与公示 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费与公示。按核定项目及标准收费，收费标准向社会公示 -/
def emergencyFeeCompliance (approvedItems approvedRates publicRates : Bool) : Bool :=
  approvedItems && approvedRates && publicRates

theorem emergencyFeeComplianceTest : emergencyFeeCompliance true true true = true := by decide
example : emergencyFeeCompliance true true true = true := by decide
example : emergencyFeeCompliance true true false = false := by decide
```

</details>

> 第二十六条　市、县（区）人民政府应当将社会急救医疗专项经费列入财政预算，专项用于社会急救医疗工作。社会急救医疗专项经费用于下列事项：
> （一）社会急救医疗网络建设和运行；
> （二）应急药品储备和其他急救物资储备；
> （三）重大活动的急救医疗保障；
> （四）突发性事件的急救医疗；
> （五）急救人员培训和演练；
> （六）群众性自救、互救知识的宣传教育；
> （七）补助急救医疗站（点）开展“120”急救医疗的支出；
> （八）市、县（区）人民政府规定的其他用途。
> 社会急救医疗专项经费专款专用，不得挤占挪用。财政、审计部门应当对社会急救医疗专项经费的使用进行监督。

[第 26 条 · 专项经费管理 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项经费管理。将急救医疗专项经费列入预算且专款专用 -/
def emergencyBudgetCompliance (budgeted designatedUse : Bool) : Bool :=
  budgeted && designatedUse

theorem emergencyBudgetComplianceTest : emergencyBudgetCompliance true true = true := by decide
example : emergencyBudgetCompliance true true = true := by decide
example : emergencyBudgetCompliance true false = false := by decide
```

</details>

> 第二十八条　执行急救任务的救护车辆享有道路优先通行权，在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，在禁停路段可临时停放。

[第 28 条 · 急救任务道路通行例外 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L192)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救任务道路通行例外。执行急救任务且确保安全时适用所列道路通行限制例外 -/
def emergencyRoadException (executingTask safe : Bool) : Bool :=
  executingTask && safe

theorem emergencyRoadExceptionTest : emergencyRoadException true true = true := by decide
example : emergencyRoadException true true = true := by decide
example : emergencyRoadException true false = false := by decide
```

</details>

> 第二十九条　参加职工基本医疗保险、城乡居民基本医疗保险的伤病员接受急救医疗期间，享受基本医疗保险待遇不受定点医疗机构的限制。

[第 29 条 · 保险定点限制例外 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保险定点限制例外。参加列举基本医保的伤病员在急救医疗期间享受免受定点限制的待遇 -/
def emergencyInsuranceException (employeeInsurance residentInsurance duringEmergencyCare : Bool) : Bool :=
  (employeeInsurance || residentInsurance) && duringEmergencyCare

theorem emergencyInsuranceExceptionTest : emergencyInsuranceException false true true = true := by decide
example : emergencyInsuranceException false true true = true := by decide
example : emergencyInsuranceException true false false = false := by decide
```

</details>

> 第三十条　城市生活无着落的流浪乞讨人员、身份不明人员突发急、危、重病时，急救医疗站（点）和接诊医疗机构应当给予救治，同时通知公安、民政部门及时甄别其身份。属于救助对象的，其急救费用由民政部门通过救助管理经费渠道解决。急救费用纳入当地财政预算，据实开支。

[第 30 条 · 急救费用救助 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救费用救助。属于列举救助对象的急救费用由民政救助经费解决 -/
def emergencyAidFunding (coveredPerson acuteCriticalOrSevere aidEligible : Bool) : Bool :=
  coveredPerson && acuteCriticalOrSevere && aidEligible

theorem emergencyAidFundingTest : emergencyAidFunding true true true = true := by decide
example : emergencyAidFunding true true true = true := by decide
example : emergencyAidFunding true true false = false := by decide
```

</details>

> 第三十一条　人民警察、消防队员、机动车驾驶员、民政救助人员、人民教师、旅游业从业人员应当接受急救医学知识、现场医疗急救技术的培训。

[第 31 条 · 列举人员培训义务 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举人员培训义务。列举职业人员须接受急救知识与现场急救技术培训 -/
def emergencyTrainingCompliance (coveredOccupation knowledgeTraining practicalTraining : Bool) : Bool :=
  !coveredOccupation || (knowledgeTraining && practicalTraining)

theorem emergencyTrainingComplianceTest : emergencyTrainingCompliance true true true = true := by decide
example : emergencyTrainingCompliance true true true = true := by decide
example : emergencyTrainingCompliance true true false = false := by decide
```

</details>

> 第三十六条　卫生健康主管部门及其工作人员、急救医疗中心及其工作人员违反本条例，利用职务上的便利谋取非法利益、玩忽职守、滥用职权、徇私舞弊的，依法给予处分，构成犯罪的，依法追究刑事责任。

[第 36 条 · 处分与刑事责任 · 查看 Lean 形式化](南宁市社会急救医疗管理条例.lean#L240)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分与刑事责任。列举主体的职务违法行为依法给予处分，构成犯罪时另追究刑事责任 -/
def emergencyOfficialCriminalLiability (coveredActor misconduct crime : Bool) : Bool :=
  coveredActor && misconduct && crime

theorem emergencyOfficialCriminalLiabilityTest : emergencyOfficialCriminalLiability true true true = true := by decide
example : emergencyOfficialCriminalLiability true true true = true := by decide
example : emergencyOfficialCriminalLiability true true false = false := by decide
```

</details>

### [南宁市科技创新促进规定](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814)

索引公布日 2024-09-26，施行日 2024-11-01。

> 第十二条　市、县（市、区）人民政府对下列科技创新平台的建设与发展按照有关规定给予资助：
> （一）重点实验室、企业技术中心、工程（技术）研究中心、技术创新中心、临床医学研究中心、创新联合体等重大创新平台；
> （二）科技企业孵化器、众创空间等创新创业服务平台；
> （三）人才工作站、研发机构、飞地孵化器等人才飞地协同创新平台；
> （四）与国内外高等院校共建的合作研究机构、产教融合基地等高层次创新平台；
> （五）其他具有本市优势和特色的科技创新平台。

[第 12 条 · 科技创新平台建设与发展的分类资助 · 查看 Lean 形式化](南宁市科技创新促进规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技创新平台建设与发展的分类资助。市、县（市、区）人民政府按有关规定资助列举及符合本市优势和特色条件的平台类别 -/
inductive InnovationPlatform where
  | major | entrepreneurship | talentCollaboration | advanced
  | otherLocal (hasLocalAdvantageAndCharacteristics : Bool)

def inFundingScope (platform : InnovationPlatform) (applicableRequirementsMet : Bool) : Bool :=
  applicableRequirementsMet &&
    match platform with
    | .major | .entrepreneurship | .talentCollaboration | .advanced => true
    | .otherLocal qualifies => qualifies

theorem qualifyingLocalPlatformInFundingScope :
    inFundingScope (.otherLocal true) true = true := rfl

example : inFundingScope .entrepreneurship true = true := rfl
example : inFundingScope (.otherLocal false) true = false := rfl
example : inFundingScope .major false = false := rfl
```

</details>

### [南宁市西津国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf)

索引公布日 2021-08-06，施行日 2021-08-06。

> 第二十六条　在保护范围内开展农业生产活动，应当使用高效低毒的药剂，采取自然生态的综合防治措施。

[第 26 条 · 范围与合规条件 · 查看 Lean 形式化](南宁市西津国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围与合规条件。保护范围内农业生产须合乎高效低毒及自然生态综合防治两项要求。 -/
def wetlandAgricultureRequirement26 (insideProtectedPark agriculturalProduction highEfficiencyLowToxicity integratedEcologicalMeasures : Bool) : Bool := insideProtectedPark && agriculturalProduction && highEfficiencyLowToxicity && integratedEcologicalMeasures
theorem wetlandAgricultureRequirement26Positive : wetlandAgricultureRequirement26 true true true true = true := rfl
example : wetlandAgricultureRequirement26 true true true true = true := rfl
example : wetlandAgricultureRequirement26 true true false true = false := rfl
```

</details>

### [南宁市违法建设查处条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f)

索引公布日 2014-07-28。

> 第六条　违法建（构）筑物不受法律保护，在征地拆迁、房屋征收、征用以及依法查处时不予补偿。

[第 6 条 · 违法建（构）筑物的四类处置 · 查看 Lean 形式化](南宁市违法建设查处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建（构）筑物的四类处置。在法定列举情形中对违法建（构）筑物不予补偿 -/
inductive BuildingAction where
  | landDemolition | housingAcquisition | requisition | lawfulEnforcement | other
  deriving DecidableEq

def compensationDenied (unlawful : Bool) (action : BuildingAction) : Bool :=
  unlawful && decide (action ≠ .other)

theorem lawfulEnforcementDeniesCompensation :
    compensationDenied true .lawfulEnforcement = true := rfl

example : compensationDenied true .requisition = true := rfl
example : compensationDenied false .landDemolition = false := rfl
example : compensationDenied true .other = false := rfl
```

</details>

> 第十三条　查处机关、城市建成区内的镇人民政府、街道办事处等单位，应当分解日常巡查责任，实行网格化监控管理，及时发现和制止违法建设。

[第 13 条 · 条文明确列举单位的日常巡查职责 · 查看 Lean 形式化](南宁市违法建设查处条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文明确列举单位的日常巡查职责。查处机关以及城市建成区内的镇人民政府、街道办事处应当分解日常巡查责任 -/
inductive PatrolBody where
  | enforcementAgency | townGovernment | subdistrictOffice

def mustAssignPatrolResponsibility (body : PatrolBody) (inBuiltUpArea : Bool) : Bool :=
  match body with
  | .enforcementAgency => true
  | .townGovernment | .subdistrictOffice => inBuiltUpArea

theorem enforcementAgencyAssignsPatrolResponsibility (inBuiltUpArea : Bool) :
    mustAssignPatrolResponsibility .enforcementAgency inBuiltUpArea = true := rfl

example : mustAssignPatrolResponsibility .subdistrictOffice true = true := rfl
example : mustAssignPatrolResponsibility .townGovernment false = false := rfl
```

</details>

### [南宁市道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752)

索引公布日 2026-06-05，施行日 2026-06-05。

> 第九条　改建、扩建后的道路，沿路的电力、通信、供水、绿化等设施可能影响道路交通安全的，建设单位应当按照规范设置相应的警示标志或者采取其他的安全防范措施，设施所有人应当予以配合。

[第 9 条 · 警示或防范措施 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示或防范措施。改扩建道路沿线设施可能影响交通安全时须设置警示标志或采取其他安全措施 -/
def roadWorkSafeguards (rebuilt risk warning otherMeasure : Bool) : Bool :=
  !(rebuilt && risk) || warning || otherMeasure

theorem roadWorkSafeguardsTest : roadWorkSafeguards true true false true = true := by decide
example : roadWorkSafeguards true true false true = true := by decide
example : roadWorkSafeguards true true false false = false := by decide
```

</details>

> 第二十条　在城市、镇建成区范围内，运输渣土、砂石等建筑材料或者建筑垃圾的机动车应当按照有关部门指定的时间、路线通行，行驶时速不得超过四十公里。

[第 20 条 · 建成区运输车辆通行 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建成区运输车辆通行。所列运输车辆在城市或镇建成区须按指定时间、路线通行，时速不超过四十公里 -/
def constructionHaulCompliance (coveredTransport builtUp prescribedTime prescribedRoute : Bool)
    (speedKmh : Nat) : Bool :=
  !(coveredTransport && builtUp) ||
    (prescribedTime && prescribedRoute && decide (speedKmh ≤ 40))

theorem constructionHaulSpeedLimit (speedKmh : Nat) :
    constructionHaulCompliance true true true true speedKmh = decide (speedKmh ≤ 40) := by rfl
example : constructionHaulCompliance true true true true 40 = true := by decide
example : constructionHaulCompliance true true true true 41 = false := by decide
example : constructionHaulCompliance true true false true 39 = false := by decide
```

</details>

> 第三十六条　道路交通事故发生后，驾驶人应当立即停车，保护现场，并按照有关规定向公安机关交通管理部门报案。

[第 36 条 · 事故后驾驶员义务 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故后驾驶员义务。事故后须立即停车、保护现场、按规定报案 -/
def crashDuties (immediateStop protectedScene reported : Bool) : Bool :=
  immediateStop && protectedScene && reported

theorem crashDutiesTest : crashDuties true true true = true := by decide
example : crashDuties true true true = true := by decide
example : crashDuties true false true = false := by decide
```

</details>

> 第三十七条　公安机关交通管理部门处理交通事故需要对车辆、物品进行检测、鉴定的，所产生的运送、车辆拖曳等费用，由公安机关交通管理部门承担；但当事人自行检测、鉴定的除外。

[第 37 条 · 行政检测鉴定费用承担 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政检测鉴定费用承担。公安交通管理部门处理事故所需检测鉴定的运送拖曳费用由其承担，当事人自办除外 -/
def trafficTestingCostBearer (requiredByAuthority selfInitiated : Bool) : Bool :=
  requiredByAuthority && !selfInitiated

theorem trafficTestingCostBearerTest : trafficTestingCostBearer true false = true := by decide
example : trafficTestingCostBearer true false = true := by decide
example : trafficTestingCostBearer true true = false := by decide
```

</details>

> 第四十一条　下列事项可以在报刊或者公安机关交通管理部门的网站上公告：
> （一）车辆被扣留后，逾期不接受处理的；
> （二）机动车所有人逾期未办理车辆注销登记，其登记证书、号牌、行驶证被依法作废的；
> （三）机动车驾驶证被依法作废或者停止使用的；
> （四）有道路交通违法行为，逾期不接受处理的；
> （五）其他需要公告的事项。

[第 41 条 · 公告事项 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公告事项。扣留车辆逾期未处理、证照依法作废等列举事项可以公告 -/
def trafficNoticeEligible (detainedOverdue registrationVoided licenseVoidedOrSuspended violationOverdue otherNecessary : Bool) : Bool :=
  detainedOverdue || registrationVoided || licenseVoidedOrSuspended || violationOverdue || otherNecessary

theorem trafficNoticeEligibleTest : trafficNoticeEligible false false true false false = true := by decide
example : trafficNoticeEligible false false true false false = true := by decide
example : trafficNoticeEligible false false false false false = false := by decide
```

</details>

> 第四十六条　公安机关交通管理部门根据道路交通安全管理工作的需要，可以聘用道路交通安全协管人员协助交通警察维护道路交通秩序。
> 道路交通安全协管人员、志愿服务人员等交通管理辅助人员协助交通警察维护道路交通秩序的，车辆、行人应当服从管理。

[第 46 条 · 服从辅助管理 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服从辅助管理。交通管理辅助人员协助交警维护秩序时，车辆与行人须服从管理 -/
def trafficAssistantCompliance (assisting coveredRoadUser complied : Bool) : Bool :=
  !(assisting && coveredRoadUser) || complied

theorem trafficAssistantComplianceTest : trafficAssistantCompliance true true true = true := by decide
example : trafficAssistantCompliance true true true = true := by decide
example : trafficAssistantCompliance true true false = false := by decide
```

</details>

> 第四十八条　交通警察执行职务时，对于未影响道路通行的情节轻微的道路交通安全违法行为，可以对违法行为人给予口头警告后放行。
> 对电动自行车交通安全违法行为，公安机关交通管理部门可以通过设立交通违法教育室（点）、考核交通法律法规知识、组织观看交通安全宣传片、发放交通安全宣传资料等方式，加强对电动自行车驾驶人的安全教育。

[第 48 条 · 口头警告后放行 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 口头警告后放行。轻微交通安全违法且未影响通行时可口头警告后放行 -/
def verbalTrafficWarningEligible (violation minor affectedPassage : Bool) : Bool :=
  violation && minor && !affectedPassage

theorem verbalTrafficWarningEligibleTest : verbalTrafficWarningEligible true true false = true := by decide
example : verbalTrafficWarningEligible true true false = true := by decide
example : verbalTrafficWarningEligible true true true = false := by decide
```

</details>

> 第五十二条　违反本条例第十三条第二款规定，将道路停车泊位据为己用的，责令改正，处每泊位每日三百元罚款；改作其他用途的，责令改正，处每泊位每日五百元罚款。

[第 52 条 · 道路停车泊位违法占用罚款 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车泊位违法占用罚款。据为己用每日每泊位三百元，改作他用每日每泊位五百元 -/
def roadSpaceMisuseFine (repurposed : Bool) (spaces days : Nat) : Nat :=
  (if repurposed then 500 else 300) * spaces * days

theorem roadSpaceMisuseFineTest : roadSpaceMisuseFine true 2 3 = 3000 := by decide
example : roadSpaceMisuseFine true 2 3 = 3000 := by decide
example : roadSpaceMisuseFine false 2 3 = 1800 := by decide
```

</details>

> 第五十三条　违反本条例第十九条规定，在道路上驾驶机动车、非机动车进行互相追逐、竞驶、竞技、驾驶表演等行为，危害道路交通安全的，属于非机动车的，处二百元罚款；属于机动车的，处二千元罚款，情节恶劣构成犯罪的，依法追究刑事责任。

[第 53 条 · 危害道路交通安全的列举驾驶行为罚款 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危害道路交通安全的列举驾驶行为罚款。所列违法行为按机动车二千元、非机动车二百元计罚 -/
def dangerousDrivingFine (coveredViolation motorVehicle : Bool) : Nat :=
  if coveredViolation then (if motorVehicle then 2000 else 200) else 0

theorem dangerousDrivingFineTest : dangerousDrivingFine true true = 2000 := by decide
example : dangerousDrivingFine true true = 2000 := by decide
example : dangerousDrivingFine true false = 200 := by decide
```

</details>

> 第五十四条　违反本条例第二十一条规定，驾驶非道路移动机械在道路上通行的，处二百元罚款；利用电动平衡车、电动滑板车等带动力装置的滑行工具在道路上行驶的，处五十元罚款。

[第 54 条 · 违法上路工具分类罚款 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法上路工具分类罚款。非道路移动机械上路二百元，带动力装置的滑行工具上路五十元 -/
def prohibitedDeviceFine (coveredViolation mobileMachinery : Bool) : Nat :=
  if coveredViolation then (if mobileMachinery then 200 else 50) else 0

theorem prohibitedDeviceFineTest : prohibitedDeviceFine true true = 200 := by decide
example : prohibitedDeviceFine true true = 200 := by decide
example : prohibitedDeviceFine true false = 50 := by decide
```

</details>

> 第五十五条　违反本条例规定，有以下行为之一的，责令改正，并按以下规定处以罚款：
> （一）违反第二十二条规定，机动车穿插或者使用危险报警闪光灯尾随执行紧急任务的车队或者特种车辆的，处二百元罚款；
> （二）违反第二十三条第一款规定，机动车未按规定进入等候区的，处一百元罚款；
> （三）违反第二十四条规定，机动车未按规定右转进入沿街单位、小区的，处一百元罚款；
> （四）违反第二十五条规定，未按规定牵引故障机动车的，处一百元罚款；
> （五）违反第二十七条规定，机动车未按规定在城市快速路上行驶的，处二百元罚款；
> （六）违反第二十八条规定，机动车在道路上发生故障未按规定采取示警措施、未按规定报警和联系拖曳车辆，导致交通堵塞的，处二百元罚款。

[第 55 条 · 列举行为的行政罚款 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举行为的行政罚款。第1、5、6项为二百元，第2、3、4项为一百元 -/
def specifiedTrafficFine (item : Nat) : Nat :=
  match item with
  | 1 | 5 | 6 => 200
  | 2 | 3 | 4 => 100
  | _ => 0

theorem specifiedTrafficFineTest : specifiedTrafficFine 6 = 200 := by decide
example : specifiedTrafficFine 6 = 200 := by decide
example : specifiedTrafficFine 3 = 100 := by decide
```

</details>

> 第五十六条　违反本条例第二十六条第一款有关学龄前儿童乘坐小型汽车的规定的，责令改正，处一百元罚款。
> 违反本条例第二十六条第二款规定，将学龄前儿童单独留在汽车内或者摩托车、电动自行车上的，责令改正，处二百元罚款。

[第 56 条 · 学龄前儿童乘车违法罚款 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学龄前儿童乘车违法罚款。违反乘坐小型汽车规定处一百元，违法单独留置处二百元 -/
def preschoolPassengerFine (leavingChildAlone : Bool) : Nat :=
  if leavingChildAlone then 200 else 100

theorem preschoolPassengerFineTest : preschoolPassengerFine true = 200 := by decide
example : preschoolPassengerFine true = 200 := by decide
example : preschoolPassengerFine false = 100 := by decide
```

</details>

> 第六十条　因道路交通安全违法行为被公安机关交通管理部门拖移、扣留的车辆，有本市行政区域内的其他道路交通安全违法记录尚未处理完毕的，公安机关交通管理部门应当责令机动车所有人、管理人或者驾驶人接受处理。

[第 60 条 · 尚有违法记录的处理命令 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 尚有违法记录的处理命令。因交通违法被拖移扣留车辆且另有本市未处理完毕记录时应责令接受处理 -/
def outstandingViolationOrder (trafficTowOrDetention localOtherRecord pending : Bool) : Bool :=
  trafficTowOrDetention && localOtherRecord && pending

theorem outstandingViolationOrderTest : outstandingViolationOrder true true true = true := by decide
example : outstandingViolationOrder true true true = true := by decide
example : outstandingViolationOrder true false true = false := by decide
```

</details>

> 第六十三条　交通警察有下列不依法履行职责行为的，对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）对交通技术监控设备设施疏于管理的；
> （二）违法扣留车辆号牌、行驶证的；
> （三）其他违反法律、法规规定的行为。

[第 63 条 · 责任人员处分 · 查看 Lean 形式化](南宁市道路交通安全条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任人员处分。交警有列举违法履职行为时对直接负责的主管人员及其他直接责任人员依法处分 -/
def trafficStaffDiscipline (directlyResponsible neglect unlawfulSeizure otherViolation : Bool) : Bool :=
  directlyResponsible && (neglect || unlawfulSeizure || otherViolation)

theorem trafficStaffDisciplineTest : trafficStaffDiscipline true true false false = true := by decide
example : trafficStaffDiscipline true true false false = true := by decide
example : trafficStaffDiscipline false true false false = false := by decide
```

</details>

### [南宁市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297)

索引公布日 2014-06-16。

> 第十二条　根据饮用水水源保护的要求，以保护区内的水质能满足相应标准为前提，划定饮用水水源保护区和饮用水备用水源保护区。
> 饮用水水源保护区划分为一级保护区、二级保护区，必要时在二级保护区外划定准保护区。

[第 12 条 · 保护区划定的水质前提和饮用水水源保护区分级 · 查看 Lean 形式化](南宁市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区划定的水质前提和饮用水水源保护区分级。两类保护区以满足相应水质标准为前提，饮用水水源一级、二级保护区以外的准保护区在必要时划定，且位于二级保护区之外 -/
inductive WaterProtectionZone where
  | primary | secondary | reserveSource | quasi

def meetsDelineationConditions (zone : WaterProtectionZone)
    (meetsStandard necessary outsideSecondary : Bool) : Bool :=
  meetsStandard &&
    match zone with
    | .quasi => necessary && outsideSecondary
    | .primary | .secondary | .reserveSource => true

theorem quasiZoneRequiresNecessity (outsideSecondary : Bool) :
    meetsDelineationConditions .quasi true false outsideSecondary = false := rfl

example : meetsDelineationConditions .quasi true true true = true := rfl
example : meetsDelineationConditions .quasi true true false = false := rfl
example : meetsDelineationConditions .reserveSource false true true = false := rfl
```

</details>

### [南宁经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365)

索引公布日 2006-10-12。

> 第二条　经济技术开发区是以提高吸收外资质量、发展现代制造业、优化出口结构为主，致力于发展高新技术产业和高附加值服务业的多功能综合性产业区。

[第 2 条 · 开发区的产业定位 · 查看 Lean 形式化](南宁经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区的产业定位。所列三项为主要方向，高新技术产业及高附加值服务业为发展方向。 -/
def matchesPositioning (foreignInvestmentQuality modernManufacturing exportStructure
    highTech highValueServices : Bool) : Bool :=
  foreignInvestmentQuality && modernManufacturing && exportStructure &&
    highTech && highValueServices

theorem positioning_when_all_directions_present : matchesPositioning true true true true true = true := rfl

example : matchesPositioning true true true true true = true := by decide
example : matchesPositioning true true true true false = false := by decide
```

</details>

> 第九条　经济技术开发区建立相应的财政体制，设立国库分支机构。

[第 9 条 · 开发区财政组织 · 查看 Lean 形式化](南宁经济技术开发区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区财政组织。开发区建立相应财政体制并设立国库分支机构。 -/
def fulfillsFiscalSetup (fiscalSystem treasuryBranch : Bool) : Bool :=
  fiscalSystem && treasuryBranch

theorem treasury_branch_required (fiscalSystem : Bool) : fulfillsFiscalSetup fiscalSystem false = false := by cases fiscalSystem <;> rfl

example : fulfillsFiscalSetup true true = true := by decide
example : fulfillsFiscalSetup true false = false := by decide
```

</details>

> 第二十八条　在经济技术开发区投资兴办的工业企业和高新技术企业，除上缴国家、自治区和国家、自治区明确规定不得减免的行政事业性收费以及政府专项基金外，其他行政事业性收费予以免缴。

[第 28 条 · 区内投资兴办工业企业和高新技术企业的行政事业性收费 · 查看 Lean 形式化](南宁经济技术开发区条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内投资兴办工业企业和高新技术企业的行政事业性收费。免缴以属区内投资兴办工业或高新技术企业、属于行政事业性收费且不属例外为条件。 -/
def feeExempt (inZone industrial highTech administrativeFee paidToStateOrRegion
    expresslyNonreducible specialFund : Bool) : Bool :=
  inZone && (industrial || highTech) && administrativeFee &&
    !(paidToStateOrRegion || expresslyNonreducible || specialFund)

theorem expressly_nonreducible_fee_excluded (inZone industrial highTech administrativeFee paidToStateOrRegion specialFund : Bool) :
    feeExempt inZone industrial highTech administrativeFee paidToStateOrRegion true specialFund = false := by
  simp [feeExempt]

example : feeExempt true false true true false false false = true := by decide
example : feeExempt true true false true true false false = false := by decide
```

</details>

> 第二十九条　经济技术开发区可根据发展需要申请设立出口加工区、保税物流中心、出口监管仓库和保税仓库。

[第 29 条 · 开发区根据发展需要申请设立的设施 · 查看 Lean 形式化](南宁经济技术开发区条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区根据发展需要申请设立的设施。列举出口加工区、保税物流中心、出口监管仓库与保税仓库。 -/
inductive DevelopmentFacility where
  | exportProcessingZone | bondedLogisticsCenter | exportSupervisedWarehouse
  | bondedWarehouse | other

def applicationWithinArticle (need : Bool) (facility : DevelopmentFacility) : Bool :=
  need && (match facility with
    | .other => false
    | _ => true)

theorem application_requires_development_need (facility : DevelopmentFacility) : applicationWithinArticle false facility = false := rfl

example : applicationWithinArticle true .bondedWarehouse = true := by decide
example : applicationWithinArticle true .other = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [南宁—东盟经济开发区条例](原文/南宁—东盟经济开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](南宁—东盟经济开发区条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [5](南宁—东盟经济开发区条例.lean#L25) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 8 条 · 清单职权适用](条文补录2001.lean#L13) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 14 条 · 并列原则核对](条文补录1401.lean#L13) · [第 15 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L20) · [第 18 条 · 义务](行为规范001.lean#L24) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 鼓励事项](条文补录1501.lean#L12) · [第 22 条 · 鼓励事项](条文补录1501.lean#L26) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [26](南宁—东盟经济开发区条例.lean#L44) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 29 条 · 可选办理方式](条文补录3101.lean#L12) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 31 条 · 清单权利适用](条文补录2001.lean#L27) · [第 32 条 · 义务](行为规范001.lean#L32) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 35 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 36 条 · 何时开始施行](条文补录14201.lean#L14) |
| [南宁市中小学校幼儿园用地保护条例](原文/南宁市中小学校幼儿园用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](南宁市中小学校幼儿园用地保护条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 禁止](行为规范001.lean#L111) · [第 6 条 · 条件义务](条文补录401.lean#L15) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 义务](行为规范001.lean#L115) · [第 13 条 · 义务](行为规范001.lean#L119) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L10) · [19](南宁市中小学校幼儿园用地保护条例.lean#L24) · [第 20 条 · 禁止](行为规范001.lean#L123) · [第 21 条 · 数量上限](条文补录101.lean#L13) · [第 22 条 · 事前禁令分支核对](条文补录3701.lean#L26) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 符合要求核对](条文补录3801.lean#L26) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 29 条 · 鼓励事项](条文补录1501.lean#L54) · [第 30 条 · 法律法规转致](条文补录1001.lean#L13) · [第 31 条 · 倍数罚款](条文补录101.lean#L25) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 35 条 · 何时开始施行](条文补录14201.lean#L28) |
| [南宁市五象岭保护条例](原文/南宁市五象岭保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](南宁市五象岭保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L130) · [第 10 条 · 义务](行为规范001.lean#L134) · [第 11 条 · 义务](行为规范001.lean#L138) · [第 12 条 · 制定编制主体](条文补录2201.lean#L12) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 19 条 · 禁止行为](条文补录001.lean#L14) · [第 20 条 · 罚款区间](数值规则.lean#L24) · [第 21 条 · 罚款区间](条文补录001.lean#L33) · [第 22 条 · 罚款区间](条文补录001.lean#L46) · [第 23 条 · 罚款区间](条文补录001.lean#L59) · [第 24 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 25 条 · 法律法规转致](条文补录1001.lean#L26) · [26](南宁市五象岭保护条例.lean#L33) · [第 27 条 · 何时开始施行](条文补录14201.lean#L42) |
| [南宁市停车场管理条例](原文/南宁市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 并列四项任务](条文补录1101.lean#L52) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [7](南宁市停车场管理条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L184) · [第 9 条 · 义务](行为规范001.lean#L188) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L192) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 分项义务](条文补录301.lean#L68) · [15](南宁市停车场管理条例.lean#L24) · [第 16 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 17 条 · 选项和义务分句分别核对](条文补录10301.lean#L28) · [18](南宁市停车场管理条例.lean#L46) · [19](南宁市停车场管理条例.lean#L59) · [第 20 条 · 分项义务](条文补录301.lean#L92) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [23](南宁市停车场管理条例.lean#L73) · [第 24 条 · 办理程度核对](条文补录2501.lean#L26) · [第 25 条 · 分项义务](条文补录301.lean#L112) · [第 26 条 · 分句条件禁止](条文补录601.lean#L53) · [第 27 条 · 分项义务](条文补录301.lean#L138) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L69) · [第 30 条 · 义务](行为规范001.lean#L196) · [第 31 条 · 直接负责事项](条文补录801.lean#L56) · [第 32 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 33 条 · 并列行为核对](条文补录2301.lean#L12) · [第 34 条 · 列举情形之一](条文补录301.lean#L160) · [第 35 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [36](南宁市停车场管理条例.lean#L88) · [37](南宁市停车场管理条例.lean#L100) · [第 38 条 · 分项义务](条文补录301.lean#L181) · [第 39 条 · 分项义务](条文补录301.lean#L204) · [第 40 条 · 禁止](行为规范001.lean#L200) · [第 41 条 · 普遍禁止](条文补录701.lean#L14) · [第 42 条 · 任一情形](条文补录001.lean#L72) · [第 43 条 · 法律法规转致](条文补录1001.lean#L39) · [第 44 条 · 罚款区间](条文补录001.lean#L89) · [第 45 条 · 罚款区间](数值规则.lean#L51) · [46](南宁市停车场管理条例.lean#L112) · [第 47 条 · 罚款区间](条文补录001.lean#L104) · [48](南宁市停车场管理条例.lean#L124) · [49](南宁市停车场管理条例.lean#L136) · [50](南宁市停车场管理条例.lean#L148) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 52 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 53 条 · 何时开始施行](条文补录15002.lean#L14) |
| [南宁市公园条例](原文/南宁市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 公告发布主体](条文补录2201.lean#L25) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 决定审批主体](条文补录2201.lean#L38) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 鼓励事项](条文补录1501.lean#L110) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 结合因素核对](条文补录3801.lean#L40) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 11 条 · 办理程度核对](条文补录2501.lean#L65) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 条件禁止](条文补录401.lean#L80) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 规定要求核对](条文补录1401.lean#L65) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L93) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 22 条 · 条件义务](条文补录401.lean#L119) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 26 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 28 条 · 符合要求核对](条文补录3801.lean#L54) · [29](南宁市公园条例.lean#L16) · [第 30 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 31 条 · 会同办理](条文补录1201.lean#L26) · [第 32 条 · 阶段义务](条文补录501.lean#L80) · [第 33 条 · 义务](行为规范001.lean#L246) · [第 34 条 · 义务](行为规范001.lean#L250) · [第 35 条 · 义务](行为规范001.lean#L254) · [第 36 条 · 并列行为核对](条文补录2301.lean#L40) · [第 37 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 38 条 · 禁止行为](条文补录001.lean#L133) · [第 39 条 · 法律法规转致](条文补录1001.lean#L65) · [第 40 条 · 罚款区间](条文补录001.lean#L158) · [第 41 条 · 罚款区间](条文补录001.lean#L171) · [第 42 条 · 罚款区间](条文补录001.lean#L184) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 何时开始施行](条文补录14201.lean#L70) |
| [南宁市公益林条例](原文/南宁市公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L242) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 7 条 · 清单义务适用](条文补录2001.lean#L41) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L145) · [第 11 条 · 直接负责事项](条文补录801.lean#L101) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L54) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [16](南宁市公益林条例.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 禁止行为](条文补录001.lean#L205) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 直接负责事项](条文补录801.lean#L116) · [第 21 条 · 义务](行为规范001.lean#L261) · [第 22 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 23 条 · 并列义务](条文补录401.lean#L158) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 25 条 · 义务与禁止](条文补录601.lean#L79) · [第 26 条 · 义务](行为规范001.lean#L265) · [第 27 条 · 公示公开要求](条文补录2401.lean#L11) · [第 28 条 · 罚款区间](数值规则.lean#L66) · [第 29 条 · 罚款区间](条文补录001.lean#L223) · [第 30 条 · 罚款区间](条文补录001.lean#L242) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 34 条 · 何时开始施行](条文补录14201.lean#L84) |
| [南宁市农贸市场管理条例](原文/南宁市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 义务](行为规范001.lean#L272) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 并列两项任务](条文补录1101.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L276) · [第 7 条 · 规划方案核对](条文补录1401.lean#L78) · [第 8 条 · 制定编制主体](条文补录2201.lean#L51) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 10 条 · 符合要求核对](条文补录3801.lean#L68) · [第 11 条 · 数量上限](条文补录101.lean#L67) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 13 条 · 分项义务](条文补录301.lean#L294) · [第 14 条 · 提前量](条文补录101.lean#L79) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L60) · [19](南宁市农贸市场管理条例.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 21 条 · 分项义务](条文补录301.lean#L313) · [第 22 条 · 条件义务](条文补录401.lean#L210) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 法律法规转致](条文补录1001.lean#L91) · [第 26 条 · 罚款区间](数值规则.lean#L92) · [第 27 条 · 罚款区间](条文补录001.lean#L445) · [第 28 条 · 何时开始施行](条文补录001.lean#L458) |
| [南宁市地方性法规制定条例](原文/南宁市地方性法规制定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 义务](行为规范001.lean#L352) · [5](南宁市地方性法规制定条例.lean#L11) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 8 条 · 条件义务](条文补录401.lean#L288) · [第 9 条 · 直接负责事项](条文补录801.lean#L146) · [第 10 条 · 义务](行为规范001.lean#L356) · [第 11 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 12 条 · 组织活动](条文补录1701.lean#L51) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L104) · [第 14 条 · 义务](行为规范001.lean#L360) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [第 17 条 · 工作日数余量](条文补录001.lean#L912) · [第 18 条 · 通知告知要求](条文补录2401.lean#L24) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 22 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L40) · [第 24 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L91) · [第 26 条 · 决定审批主体](条文补录2201.lean#L64) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 31 条 · 过半数](条文补录101.lean#L117) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L104) · [第 34 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 41 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 42 条 · 阶段义务](条文补录501.lean#L132) · [第 43 条 · 报告报送要求](条文补录2401.lean#L37) · [第 44 条 · 数量下限](条文补录101.lean#L130) · [第 45 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 46 条 · 组织职责核对](条文补录2801.lean#L117) · [第 47 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 48 条 · 过半数](条文补录101.lean#L142) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 50 条 · 可选办理方式](条文补录3101.lean#L96) · [第 51 条 · 可选决策程序](条文补录3101.lean#L110) · [第 52 条 · 期限余量](数值规则.lean#L146) · [第 53 条 · 条件义务](条文补录401.lean#L301) · [第 54 条 · 日数余量](条文补录001.lean#L926) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 57 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 58 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 59 条 · 日数余量](条文补录001.lean#L941) · [第 60 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 61 条 · 条件义务](条文补录401.lean#L314) · [第 62 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 63 条 · 日数余量](条文补录001.lean#L954) · [第 64 条 · 报告报送要求](条文补录2401.lean#L50) · [第 65 条 · 直接负责事项](条文补录801.lean#L161) · [第 66 条 · 义务](行为规范001.lean#L364) · [第 67 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 68 条 · 并列两项任务](条文补录1101.lean#L221) · [第 69 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 70 条 · 何时开始施行](条文补录14201.lean#L154) |
| [南宁市城乡容貌和环境卫生管理条例](原文/南宁市城乡容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L534) · [3](南宁市城乡容貌和环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 会同办理](条文补录1201.lean#L91) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 13 条 · 罚款区间](条文补录001.lean#L968) · [第 14 条 · 罚款区间](条文补录001.lean#L986) · [第 15 条 · 罚款区间](条文补录001.lean#L1000) · [第 16 条 · 罚款区间](条文补录001.lean#L1015) · [第 17 条 · 罚款区间](条文补录001.lean#L1028) · [第 18 条 · 罚款区间](条文补录001.lean#L1041) · [第 19 条 · 分句条件义务](条文补录601.lean#L157) · [第 20 条 · 罚款区间](条文补录001.lean#L1057) · [第 21 条 · 罚款区间](条文补录001.lean#L1071) · [第 22 条 · 罚款区间](条文补录001.lean#L1084) · [第 23 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L1098) · [第 25 条 · 罚款区间](条文补录001.lean#L1113) · [第 26 条 · 罚款区间](条文补录001.lean#L1126) · [第 27 条 · 罚款区间](条文补录001.lean#L1140) · [第 28 条 · 罚款区间](条文补录001.lean#L1155) · [第 29 条 · 罚款区间](条文补录001.lean#L1173) · [第 30 条 · 罚款区间](条文补录001.lean#L1193) · [第 31 条 · 罚款区间](条文补录001.lean#L1206) · [第 32 条 · 罚款区间](条文补录001.lean#L1219) · [第 33 条 · 罚款区间](条文补录001.lean#L1233) · [第 34 条 · 罚款区间](数值规则.lean#L160) · [第 35 条 · 罚款区间](条文补录001.lean#L1248) · [第 36 条 · 并列行为核对](条文补录2301.lean#L110) · [第 37 条 · 罚款区间](条文补录001.lean#L1261) · [第 38 条 · 罚款区间](条文补录001.lean#L1280) · [第 39 条 · 罚款区间](条文补录001.lean#L1296) · [第 40 条 · 罚款区间](条文补录001.lean#L1310) · [第 41 条 · 罚款区间](条文补录001.lean#L1323) · [第 42 条 · 指导职责核对](条文补录2801.lean#L130) · [第 43 条 · 阶段义务](条文补录501.lean#L145) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 45 条 · 罚款区间](条文补录001.lean#L1336) · [第 46 条 · 罚款区间](条文补录001.lean#L1351) · [第 47 条 · 并列行为核对](条文补录2301.lean#L124) · [第 48 条 · 各级职责](条文补录701.lean#L79) · [第 49 条 · 阶段义务](条文补录501.lean#L158) · [第 50 条 · 规定要求核对](条文补录1401.lean#L104) · [第 51 条 · 罚款区间](条文补录001.lean#L1365) · [第 52 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 53 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 54 条 · 何时开始施行](条文补录14201.lean#L171) |
| [南宁市大王滩国家湿地公园保护条例](原文/南宁市大王滩国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01) | 46 | [1](南宁市大王滩国家湿地公园保护条例.lean#L11) · [2](南宁市大王滩国家湿地公园保护条例.lean#L24) · [3](南宁市大王滩国家湿地公园保护条例.lean#L38) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 义务](行为规范001.lean#L498) · [第 6 条 · 义务](行为规范001.lean#L502) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L168) · [8](南宁市大王滩国家湿地公园保护条例.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L506) · [第 10 条 · 条件义务](条文补录401.lean#L522) · [第 11 条 · 分句条件义务](条文补录601.lean#L274) · [第 12 条 · 阶段义务](条文补录501.lean#L197) · [第 13 条 · 协调关系核对](条文补录2701.lean#L64) · [第 14 条 · 条件义务](条文补录401.lean#L535) · [第 15 条 · 并列行为核对](条文补录2301.lean#L180) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L510) · [第 19 条 · 义务](行为规范001.lean#L514) · [第 20 条 · 义务](行为规范001.lean#L518) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 22 条 · 义务](行为规范001.lean#L522) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 24 条 · 并列两项任务](条文补录1101.lean#L247) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 26 条 · 须事先取得同意](条文补录1301.lean#L195) · [第 27 条 · 加强工作](条文补录1701.lean#L90) · [第 28 条 · 义务](行为规范001.lean#L526) · [第 29 条 · 规划方案核对](条文补录1401.lean#L143) · [第 30 条 · 制定编制主体](条文补录2201.lean#L129) · [31](南宁市大王滩国家湿地公园保护条例.lean#L65) · [第 32 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 33 条 · 日数余量](条文补录001.lean#L1986) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 35 条 · 禁止行为](条文补录001.lean#L2000) · [第 36 条 · 法律法规转致](条文补录1001.lean#L208) · [第 37 条 · 罚款区间](条文补录001.lean#L2017) · [第 38 条 · 罚款区间](条文补录001.lean#L2030) · [第 39 条 · 罚款区间](条文补录001.lean#L2043) · [第 40 条 · 罚款区间](条文补录001.lean#L2056) · [第 41 条 · 罚款区间](数值规则.lean#L265) · [第 42 条 · 罚款区间](条文补录001.lean#L2069) · [第 43 条 · 罚款区间](条文补录001.lean#L2083) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 46 条 · 何时开始施行](条文补录14201.lean#L227) |
| [南宁市宾阳炮龙文化保护规定](原文/南宁市宾阳炮龙文化保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L717) · [第 3 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L533) · [第 6 条 · 直接负责事项](条文补录801.lean#L266) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 义务](行为规范001.lean#L537) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 11 条 · 义务](行为规范001.lean#L541) · [第 12 条 · 义务](行为规范001.lean#L545) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 14 条 · 并列三项任务](条文补录1101.lean#L260) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 16 条 · 并列两项任务](条文补录1101.lean#L273) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [18](南宁市宾阳炮龙文化保护规定.lean#L11) · [第 19 条 · 并列两项任务](条文补录1101.lean#L286) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 21 条 · 前件和对应事项之期间办理](条文补录19501.lean#L62) · [22](施行日期.lean#L1) |
| [南宁市居家社区养老服务规定](原文/南宁市居家社区养老服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L733) · [3](南宁市居家社区养老服务规定.lean#L11) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 6 条 · 并列两项任务](条文补录1101.lean#L299) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 8 条 · 层级履行核对](条文补录4701.lean#L103) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 10 条 · 及时办理](条文补录1201.lean#L195) · [第 11 条 · 周期办理](条文补录1201.lean#L208) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L552) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 15 条 · 并列四项任务](条文补录1101.lean#L312) · [第 16 条 · 层级履行核对](条文补录4701.lean#L118) · [第 17 条 · 推进职责核对](条文补录2801.lean#L143) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 20 条 · 何时开始施行](条文补录001.lean#L2096) |
| [南宁市居民生活用水二次供水管理规定](原文/南宁市居民生活用水二次供水管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 6 条 · 条件义务](条文补录401.lean#L548) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 9 条 · 条件禁止](条文补录401.lean#L561) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 11 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 13 条 · 提前量](条文补录101.lean#L212) · [第 14 条 · 义务](行为规范001.lean#L559) · [第 15 条 · 条件义务](条文补录401.lean#L574) · [第 16 条 · 法律法规转致](条文补录1001.lean#L234) · [第 17 条 · 罚款区间](数值规则.lean#L278) · [18](南宁市居民生活用水二次供水管理规定.lean#L11) · [第 19 条 · 何时开始施行](条文补录001.lean#L2109) |
| [南宁市市政设施管理条例](原文/南宁市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [3](南宁市市政设施管理条例.lean#L11) · [4](南宁市市政设施管理条例.lean#L28) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 6 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 分项禁止](条文补录301.lean#L749) · [第 8 条 · 数量上限](条文补录101.lean#L224) · [第 9 条 · 分项义务](条文补录301.lean#L777) · [10](南宁市市政设施管理条例.lean#L42) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L313) · [13](南宁市市政设施管理条例.lean#L55) · [14](南宁市市政设施管理条例.lean#L75) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [16](南宁市市政设施管理条例.lean#L87) · [17](南宁市市政设施管理条例.lean#L99) · [18](南宁市市政设施管理条例.lean#L111) · [第 19 条 · 禁止行为](条文补录001.lean#L2122) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L10) · [21](南宁市市政设施管理条例.lean#L125) · [第 22 条 · 必经手续要求](条文补录3501.lean#L27) · [23](南宁市市政设施管理条例.lean#L137) · [第 24 条 · 禁止行为](条文补录001.lean#L2142) · [25](南宁市市政设施管理条例.lean#L149) · [26](南宁市市政设施管理条例.lean#L161) · [第 27 条 · 办理管理主体](条文补录2201.lean#L142) · [28](南宁市市政设施管理条例.lean#L173) · [第 29 条 · 明示途径核对](条文补录2701.lean#L90) · [30](南宁市市政设施管理条例.lean#L185) · [第 31 条 · 必经手续要求](条文补录3501.lean#L41) · [第 32 条 · 禁止行为](条文补录001.lean#L2160) · [第 33 条 · 必经手续要求](条文补录3501.lean#L55) · [34](南宁市市政设施管理条例.lean#L197) · [35](南宁市市政设施管理条例.lean#L209) · [第 36 条 · 并列时效核对](条文补录2301.lean#L194) · [第 37 条 · 罚款区间](条文补录001.lean#L2179) · [第 38 条 · 罚款区间](条文补录001.lean#L2195) · [第 39 条 · 罚款区间](数值规则.lean#L294) · [40](南宁市市政设施管理条例.lean#L221) · [41](南宁市市政设施管理条例.lean#L233) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 43 条 · 处理依据转引核对](条文补录15001.lean#L11) · [第 44 条 · 日数余量](条文补录001.lean#L2208) · [45](南宁市市政设施管理条例.lean#L245) · [第 46 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 47 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 48 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 49 条 · 可选参照与事项核对](条文补录8501.lean#L193) · [第 50 条 · 何时开始施行](条文补录15002.lean#L28) |
| [南宁市扬美古镇保护管理条例](原文/南宁市扬美古镇保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L325) · [第 5 条 · 分项义务](条文补录301.lean#L850) · [第 6 条 · 义务](行为规范001.lean#L592) · [第 7 条 · 组织开展活动](条文补录1701.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L596) · [第 9 条 · 并列义务](条文补录401.lean#L600) · [第 10 条 · 义务](行为规范001.lean#L600) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 14 条 · 禁止行为](条文补录001.lean#L2292) · [第 15 条 · 禁止行为](条文补录001.lean#L2314) · [第 16 条 · 禁止行为](条文补录001.lean#L2333) · [17](南宁市扬美古镇保护管理条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L604) · [第 19 条 · 日数余量](条文补录001.lean#L2350) · [第 20 条 · 阶段义务](条文补录501.lean#L210) · [第 21 条 · 日数余量](条文补录001.lean#L2368) · [第 22 条 · 及时办理](条文补录1201.lean#L260) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 24 条 · 义务](行为规范001.lean#L608) · [第 25 条 · 鼓励事项](条文补录1501.lean#L334) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 27 条 · 标准规范核对](条文补录1401.lean#L169) · [第 28 条 · 及时办理](条文补录1201.lean#L273) · [第 29 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 31 条 · 法律法规转致](条文补录1001.lean#L273) · [第 32 条 · 罚款区间](条文补录001.lean#L2383) · [第 33 条 · 罚款区间](条文补录001.lean#L2396) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 35 条 · 罚款区间](数值规则.lean#L324) · [第 36 条 · 罚款区间](条文补录001.lean#L2413) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 38 条 · 何时开始施行](条文补录14201.lean#L255) |
| [南宁市昆仑关保护管理条例](原文/南宁市昆仑关保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b) | 33 | [1](南宁市昆仑关保护管理条例.lean#L11) · [2](南宁市昆仑关保护管理条例.lean#L24) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务限定核对·所涉对象](条文补录10001.lean#L75) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L615) · [第 7 条 · 义务](行为规范001.lean#L619) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 10 条 · 义务](行为规范001.lean#L623) · [第 11 条 · 条件义务](条文补录401.lean#L613) · [第 12 条 · 义务](行为规范001.lean#L627) · [13](南宁市昆仑关保护管理条例.lean#L39) · [第 14 条 · 普遍禁止](条文补录701.lean#L105) · [第 15 条 · 协调关系核对](条文补录2701.lean#L116) · [第 16 条 · 及时办理](条文补录1201.lean#L286) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 义务](行为规范001.lean#L631) · [第 22 条 · 禁止行为](条文补录001.lean#L2426) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) · [25](南宁市昆仑关保护管理条例.lean#L53) · [第 26 条 · 法律法规转致](条文补录1001.lean#L299) · [第 27 条 · 罚款区间](数值规则.lean#L337) · [第 28 条 · 罚款区间](条文补录001.lean#L2446) · [第 29 条 · 罚款区间](条文补录001.lean#L2459) · [第 30 条 · 罚款区间](条文补录001.lean#L2472) · [31](南宁市昆仑关保护管理条例.lean#L66) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 33 条 · 何时开始施行](条文补录14201.lean#L269) |
| [南宁市殡葬管理条例](原文/南宁市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L356) · [4](南宁市殡葬管理条例.lean#L11) · [第 5 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 6 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 7 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 8 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [第 9 条 · 完整前件与指定办理分支](条文补录14801.lean#L11) · [10](南宁市殡葬管理条例.lean#L64) · [第 11 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 12 条 · 阶段义务](条文补录501.lean#L223) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L227) · [第 15 条 · 办理管理主体](条文补录2201.lean#L168) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 20 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 22 条 · 规划方案核对](条文补录1401.lean#L208) · [第 23 条 · 数量上限](条文补录101.lean#L236) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 义务](行为规范001.lean#L657) · [第 26 条 · 可选行为记录](条文补录9901.lean#L31) · [第 27 条 · 罚款区间](数值规则.lean#L363) · [第 28 条 · 另有规定转致核对](条文补录3301.lean#L40) · [29](南宁市殡葬管理条例.lean#L31) |
| [南宁市民族教育条例](原文/南宁市民族教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 组织开展活动](条文补录1701.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 组织活动](条文补录1701.lean#L129) · [第 9 条 · 义务](行为规范001.lean#L50) · [第 10 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L54) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 13 条 · 并列四项任务](条文补录1101.lean#L351) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 15 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 16 条 · 并列两项任务](条文补录1101.lean#L364) · [第 17 条 · 支持职责核对](条文补录2801.lean#L156) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 19 条 · 主体许可行为](条文补录901.lean#L77) · [20](南宁市民族教育条例.lean#L11) · [21](南宁市民族教育条例.lean#L21) · [第 22 条 · 制定编制主体](条文补录2201.lean#L181) · [第 23 条 · 加强工作](条文补录1701.lean#L142) · [第 24 条 · 层级履行核对](条文补录4701.lean#L148) · [第 25 条 · 加强工作](条文补录1701.lean#L155) · [第 26 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 27 条 · 制定编制主体](条文补录2201.lean#L194) · [第 28 条 · 并列两项任务](条文补录1101.lean#L377) · [第 29 条 · 并列两项任务](条文补录1101.lean#L390) · [第 30 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 31 条 · 办理管理主体](条文补录2201.lean#L207) · [第 32 条 · 并列两项任务](条文补录1101.lean#L403) · [第 33 条 · 制定编制主体](条文补录2201.lean#L220) · [34](南宁市民族教育条例.lean#L31) · [第 35 条 · 义务](行为规范001.lean#L58) · [第 36 条 · 义务](行为规范001.lean#L62) · [第 37 条 · 条件义务](条文补录401.lean#L626) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 39 条 · 列举事迹择一核对](条文补录4201.lean#L67) · [第 40 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 41 条 · 决定审批主体](条文补录2201.lean#L233) · [第 42 条 · 何时开始施行](条文补录14201.lean#L297) |
| [南宁市水库管理条例](原文/南宁市水库管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4) | 35 | [1](南宁市水库管理条例.lean#L11) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [3](南宁市水库管理条例.lean#L24) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 并列三项任务](条文补录1101.lean#L442) · [第 6 条 · 直接负责事项](条文补录801.lean#L401) · [第 7 条 · 条件义务](条文补录401.lean#L652) · [第 8 条 · 并列义务](条文补录401.lean#L665) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 11 条 · 主体许可行为](条文补录901.lean#L103) · [第 12 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 15 条 · 制定编制主体](条文补录2201.lean#L246) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 17 条 · 条件义务](条文补录401.lean#L678) · [第 18 条 · 分句条件义务](条文补录601.lean#L391) · [第 19 条 · 及时办理](条文补录1201.lean#L312) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 21 条 · 加强工作](条文补录1701.lean#L168) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 24 条 · 并列三项任务](条文补录1101.lean#L455) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 27 条 · 禁止](行为规范001.lean#L675) · [第 28 条 · 禁止行为](条文补录001.lean#L2553) · [第 29 条 · 禁止行为](条文补录002.lean#L14) · [第 30 条 · 条件义务](条文补录401.lean#L691) · [第 31 条 · 法律法规转致](条文补录1001.lean#L364) · [第 32 条 · 罚款区间](数值规则.lean#L397) · [第 33 条 · 任一情形](条文补录002.lean#L34) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 35 条 · 何时开始施行](条文补录14201.lean#L311) |
| [南宁市消防条例](原文/南宁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L906) · [第 3 条 · 直接负责事项](条文补录801.lean#L416) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [第 5 条 · 及时办理](条文补录1201.lean#L325) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [7](南宁市消防条例.lean#L11) · [第 8 条 · 办理管理主体](条文补录2201.lean#L259) · [第 9 条 · 制定文件](条文补录1601.lean#L233) · [第 10 条 · 规定要求核对](条文补录1401.lean#L221) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 13 条 · 条件义务](条文补录401.lean#L704) · [第 14 条 · 工作日数余量](条文补录002.lean#L53) · [第 15 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 17 条 · 直接禁止行为](条文补录14803.lean#L13) · [第 18 条 · 提前量](条文补录101.lean#L247) · [第 19 条 · 义务](行为规范001.lean#L682) · [第 20 条 · 义务](行为规范001.lean#L686) · [第 21 条 · 逐年办理](条文补录1201.lean#L338) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 23 条 · 事后履责分支核对](条文补录3701.lean#L138) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 25 条 · 列举情形之一](条文补录301.lean#L922) · [第 26 条 · 期限余量](数值规则.lean#L410) · [第 27 条 · 条件义务](条文补录401.lean#L717) · [28](南宁市消防条例.lean#L24) · [第 29 条 · 同一办理主体的机构身份与应办事项记录](条文补录17601.lean#L10) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 31 条 · 罚款区间](条文补录002.lean#L66) · [第 32 条 · 罚款区间](条文补录002.lean#L79) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 何时开始施行](条文补录14401.lean#L14) |
| [南宁市爱国卫生条例](原文/南宁市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L966) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 10 条 · 主体许可行为](条文补录901.lean#L129) · [第 11 条 · 并列三项任务](条文补录1101.lean#L468) · [第 12 条 · 及时办理](条文补录1201.lean#L351) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 16 条 · 义务](行为规范001.lean#L731) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 20 条 · 直接禁止行为](条文补录14803.lean#L26) · [第 21 条 · 分项义务](条文补录301.lean#L982) · [第 22 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 23 条 · 义务](行为规范001.lean#L735) · [第 24 条 · 层级履行核对](条文补录4701.lean#L178) · [第 25 条 · 并列六项任务](条文补录1101.lean#L481) · [第 26 条 · 组织开展职责核对](条文补录2801.lean#L195) · [第 27 条 · 组织开展活动](条文补录1701.lean#L181) · [第 28 条 · 加强工作](条文补录1701.lean#L194) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 30 条 · 义务](行为规范001.lean#L739) · [第 31 条 · 规定要求核对](条文补录1401.lean#L234) · [第 32 条 · 标准规范核对](条文补录1401.lean#L247) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 34 条 · 义务与禁止](条文补录601.lean#L417) · [第 35 条 · 加强工作](条文补录1701.lean#L207) · [第 36 条 · 免费办理](条文补录1201.lean#L364) · [37](南宁市爱国卫生条例.lean#L11) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 39 条 · 并列义务](条文补录401.lean#L756) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 42 条 · 周期办理](条文补录1201.lean#L377) · [第 43 条 · 法律法规转致](条文补录1001.lean#L403) · [第 44 条 · 罚款区间](数值规则.lean#L451) · [第 45 条 · 罚款区间](条文补录002.lean#L220) · [第 46 条 · 罚款区间](条文补录002.lean#L233) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 48 条 · 何时开始施行](条文补录002.lean#L246) |
| [南宁市献血条例](原文/南宁市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f) | 25 | [1](南宁市献血条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1039) · [第 3 条 · 鼓励事项](条文补录1501.lean#L362) · [第 4 条 · 鼓励事项](条文补录1501.lean#L376) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 6 条 · 直接负责事项](条文补录801.lean#L461) · [7](南宁市献血条例.lean#L24) · [第 8 条 · 义务](行为规范001.lean#L757) · [第 9 条 · 义务](行为规范001.lean#L761) · [第 10 条 · 制定编制主体](条文补录2201.lean#L298) · [第 11 条 · 为字限定与同案行为核对](条文补录8101.lean#L116) · [12](南宁市献血条例.lean#L39) · [13](南宁市献血条例.lean#L52) · [14](南宁市献血条例.lean#L68) · [第 15 条 · 义务](行为规范001.lean#L765) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 17 条 · 列举条件择一核对](条文补录4201.lean#L81) · [第 18 条 · 适用语境与选择办理](条文补录13801.lean#L113) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 20 条 · 法律法规转致](条文补录1001.lean#L429) · [21](南宁市献血条例.lean#L84) · [第 22 条 · 罚款区间](数值规则.lean#L477) · [23](南宁市献血条例.lean#L97) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 25 条 · 何时开始施行](条文补录14201.lean#L353) |
| [南宁市社会急救医疗管理条例](原文/南宁市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb) | 37 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [3](南宁市社会急救医疗管理条例.lean#L11) · [4](南宁市社会急救医疗管理条例.lean#L262) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L363) · [6](南宁市社会急救医疗管理条例.lean#L23) · [7](南宁市社会急救医疗管理条例.lean#L35) · [第 8 条 · 义务](行为规范001.lean#L833) · [9](南宁市社会急救医疗管理条例.lean#L49) · [第 10 条 · 清单职责适用](条文补录2001.lean#L111) · [第 11 条 · 主体许可行为](条文补录901.lean#L142) · [第 12 条 · 清单职责适用](条文补录2001.lean#L125) · [13](南宁市社会急救医疗管理条例.lean#L64) · [14](南宁市社会急救医疗管理条例.lean#L77) · [15](南宁市社会急救医疗管理条例.lean#L94) · [16](南宁市社会急救医疗管理条例.lean#L106) · [17](南宁市社会急救医疗管理条例.lean#L272) · [第 18 条 · 义务](行为规范001.lean#L837) · [19](南宁市社会急救医疗管理条例.lean#L120) · [第 20 条 · 及时办理](条文补录1201.lean#L416) · [21](南宁市社会急救医疗管理条例.lean#L132) · [第 22 条 · 阶段义务](条文补录501.lean#L262) · [23](南宁市社会急救医疗管理条例.lean#L144) · [24](南宁市社会急救医疗管理条例.lean#L158) · [第 25 条 · 禁止行为](条文补录002.lean#L481) · [26](南宁市社会急救医疗管理条例.lean#L171) · [第 27 条 · 鼓励事项](条文补录1501.lean#L446) · [28](南宁市社会急救医疗管理条例.lean#L192) · [29](南宁市社会急救医疗管理条例.lean#L204) · [30](南宁市社会急救医疗管理条例.lean#L216) · [31](南宁市社会急救医疗管理条例.lean#L228) · [第 32 条 · 周期办理](条文补录1201.lean#L429) · [第 33 条 · 义务](行为规范001.lean#L841) · [第 34 条 · 罚款区间](数值规则.lean#L533) · [第 35 条 · 罚款区间](条文补录002.lean#L500) · [36](南宁市社会急救医疗管理条例.lean#L240) · [第 37 条 · 何时开始施行](条文补录15002.lean#L45) |
| [南宁市科技创新促进规定](原文/南宁市科技创新促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1158) · [第 3 条 · 直接负责事项](条文补录801.lean#L536) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 5 条 · 加强工作](条文补录1701.lean#L246) · [第 6 条 · 支持事项](条文补录1501.lean#L460) · [第 7 条 · 义务](行为规范001.lean#L69) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 9 条 · 义务](行为规范001.lean#L73) · [第 10 条 · 层级履行核对](条文补录4701.lean#L193) · [第 11 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [12](南宁市科技创新促进规定.lean#L11) · [第 13 条 · 层级履行核对](条文补录4701.lean#L208) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L389) · [第 15 条 · 并列六项任务](条文补录1101.lean#L507) · [第 16 条 · 并列三项任务](条文补录1101.lean#L520) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 18 条 · 层级履行核对](条文补录4701.lean#L223) · [第 19 条 · 义务](行为规范001.lean#L77) · [第 20 条 · 层级履行核对](条文补录4701.lean#L238) · [第 21 条 · 两项措施逐项核对](条文补录10401.lean#L126) · [第 22 条 · 义务](行为规范001.lean#L81) · [第 23 条 · 条件义务](条文补录401.lean#L873) · [第 24 条 · 并列三项任务](条文补录1101.lean#L533) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L85) · [第 27 条 · 义务](行为规范001.lean#L89) · [第 28 条 · 并列两项任务](条文补录1101.lean#L546) · [第 29 条 · 何时开始施行](条文补录14201.lean#L409) |
| [南宁市西津国家湿地公园保护条例](原文/南宁市西津国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf) | 40 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 并列原则核对](条文补录1401.lean#L286) · [第 5 条 · 并列两项任务](条文补录1101.lean#L559) · [第 6 条 · 办理管理主体](条文补录2201.lean#L337) · [第 7 条 · 并列义务](条文补录401.lean#L886) · [第 8 条 · 组织实施主体](条文补录2201.lean#L350) · [第 9 条 · 条件义务](条文补录401.lean#L899) · [第 10 条 · 可选行为记录](条文补录9901.lean#L50) · [第 11 条 · 义务](行为规范001.lean#L848) · [第 12 条 · 义务](行为规范001.lean#L852) · [第 13 条 · 义务](行为规范001.lean#L856) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 15 条 · 义务](行为规范001.lean#L860) · [第 16 条 · 义务](行为规范001.lean#L864) · [第 17 条 · 并列义务](条文补录401.lean#L912) · [第 18 条 · 禁止行为](条文补录002.lean#L513) · [第 19 条 · 禁止行为](条文补录002.lean#L533) · [第 20 条 · 制定编制主体](条文补录2201.lean#L363) · [第 21 条 · 办理程度核对](条文补录2501.lean#L169) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 23 条 · 明示途径核对](条文补录2701.lean#L181) · [第 24 条 · 义务](行为规范001.lean#L868) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [26](南宁市西津国家湿地公园保护条例.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 28 条 · 规划方案核对](条文补录1401.lean#L299) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 30 条 · 法律法规转致](条文补录1001.lean#L481) · [第 31 条 · 罚款区间](数值规则.lean#L550) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 33 条 · 任一情形](条文补录002.lean#L553) · [第 34 条 · 罚款区间](条文补录002.lean#L570) · [第 35 条 · 罚款区间](条文补录002.lean#L583) · [第 36 条 · 罚款区间](条文补录002.lean#L596) · [第 37 条 · 罚款区间](条文补录002.lean#L609) · [第 38 条 · 罚款区间](条文补录002.lean#L622) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 40 条 · 何时开始施行](条文补录14201.lean#L423) |
| [南宁市违法建设查处条例](原文/南宁市违法建设查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L208) · [6](南宁市违法建设查处条例.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L925) · [第 8 条 · 分句条件义务](条文补录601.lean#L521) · [第 9 条 · 立即办理](条文补录1201.lean#L442) · [第 10 条 · 禁止](行为规范001.lean#L875) · [第 11 条 · 禁止](行为规范001.lean#L879) · [第 12 条 · 条件禁止](条文补录401.lean#L938) · [13](南宁市违法建设查处条例.lean#L30) · [第 14 条 · 条件义务](条文补录401.lean#L951) · [第 15 条 · 工作日数余量](条文补录002.lean#L648) · [第 16 条 · 按项核对择一事由](条文补录9301.lean#L148) · [第 17 条 · 工作日数余量](条文补录002.lean#L661) · [第 18 条 · 列举情形之一](条文补录301.lean#L1190) · [第 19 条 · 数量下限](条文补录101.lean#L387) · [第 20 条 · 期限余量](数值规则.lean#L577) · [第 21 条 · 工作日数余量](条文补录002.lean#L682) · [第 22 条 · 工作日数余量](条文补录002.lean#L696) · [第 23 条 · 条件义务](条文补录401.lean#L964) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 26 条 · 罚款区间](条文补录002.lean#L710) · [第 27 条 · 罚款区间](条文补录002.lean#L723) · [第 28 条 · 罚款区间](条文补录002.lean#L736) · [第 29 条 · 何时开始施行](条文补录14201.lean#L437) |
| [南宁市道路交通安全条例](原文/南宁市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 直接负责事项](条文补录801.lean#L566) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 5 条 · 可选办理方式](条文补录3101.lean#L166) · [第 6 条 · 阶段义务](条文补录501.lean#L288) · [第 7 条 · 年满周岁](条文补录101.lean#L398) · [第 8 条 · 工作日数余量](条文补录002.lean#L749) · [9](南宁市道路交通安全条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L977) · [第 11 条 · 数量下限](条文补录101.lean#L413) · [第 12 条 · 数量下限](条文补录101.lean#L428) · [第 13 条 · 义务限定核对·接收方](条文补录10001.lean#L96) · [第 14 条 · 数量上限](条文补录101.lean#L443) · [第 15 条 · 条件义务](条文补录401.lean#L990) · [第 16 条 · 及时办理](条文补录1201.lean#L455) · [第 17 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L117) · [第 18 条 · 分句条件义务](条文补录601.lean#L547) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L429) · [20](南宁市道路交通安全条例.lean#L23) · [第 21 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 24 条 · 阶段义务](条文补录501.lean#L301) · [第 25 条 · 分句条件义务](条文补录601.lean#L573) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 27 条 · 分项义务](条文补录301.lean#L1210) · [第 28 条 · 数量下限](条文补录101.lean#L455) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L236) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 32 条 · 禁止行为](条文补录002.lean#L763) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 34 条 · 条件许可行为](条文补录901.lean#L155) · [第 35 条 · 数量下限](条文补录101.lean#L467) · [36](南宁市道路交通安全条例.lean#L39) · [37](南宁市道路交通安全条例.lean#L51) · [第 38 条 · 义务](行为规范001.lean#L886) · [第 39 条 · 日数余量](条文补录002.lean#L778) · [第 40 条 · 任一情形](条文补录002.lean#L792) · [41](南宁市道路交通安全条例.lean#L63) · [第 42 条 · 数量下限](条文补录101.lean#L482) · [第 43 条 · 日数余量](条文补录002.lean#L810) · [第 44 条 · 期限余量](数值规则.lean#L591) · [第 45 条 · 清单禁止适用](条文补录2001.lean#L139) · [46](南宁市道路交通安全条例.lean#L80) · [第 47 条 · 配合职责核对](条文补录2801.lean#L221) · [48](南宁市道路交通安全条例.lean#L93) · [第 49 条 · 法律法规转致](条文补录1001.lean#L520) · [第 50 条 · 罚款区间](条文补录002.lean#L833) · [第 51 条 · 罚款区间](条文补录002.lean#L846) · [52](南宁市道路交通安全条例.lean#L106) · [53](南宁市道路交通安全条例.lean#L118) · [54](南宁市道路交通安全条例.lean#L130) · [55](南宁市道路交通安全条例.lean#L142) · [56](南宁市道路交通安全条例.lean#L163) · [第 57 条 · 任一情形](条文补录002.lean#L859) · [第 58 条 · 同版引条前件](条文补录10201.lean#L48) · [第 59 条 · 罚款区间](条文补录002.lean#L876) · [60](南宁市道路交通安全条例.lean#L176) · [第 61 条 · 日数余量](条文补录002.lean#L889) · [第 62 条 · 任一情形](条文补录002.lean#L902) · [63](南宁市道路交通安全条例.lean#L188) · [第 64 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 65 条 · 何时开始施行](条文补录15002.lean#L59) |
| [南宁市饮用水水源保护条例](原文/南宁市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 层级履行核对](条文补录4701.lean#L283) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 义务](行为规范001.lean#L919) · [第 7 条 · 并列义务](条文补录401.lean#L1042) · [第 8 条 · 义务](行为规范001.lean#L923) · [第 9 条 · 义务](行为规范001.lean#L927) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 条件义务](条文补录401.lean#L1055) · [12](南宁市饮用水水源保护条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L1068) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 19 条 · 标准规范核对](条文补录1401.lean#L338) · [第 20 条 · 禁止行为](条文补录002.lean#L1005) · [第 21 条 · 分项禁止](条文补录301.lean#L1250) · [第 22 条 · 禁止行为](条文补录002.lean#L1023) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 26 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L45) · [第 27 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 28 条 · 及时办理](条文补录1201.lean#L468) · [第 29 条 · 义务](行为规范001.lean#L931) · [第 30 条 · 制定编制主体](条文补录2201.lean#L376) · [第 31 条 · 职责分工事项](条文补录801.lean#L611) · [第 32 条 · 条件义务](条文补录401.lean#L1081) · [第 33 条 · 及时办理](条文补录1201.lean#L481) · [第 34 条 · 罚款区间](条文补录002.lean#L1040) · [第 35 条 · 罚款区间](条文补录002.lean#L1053) · [第 36 条 · 罚款区间](条文补录002.lean#L1069) · [第 37 条 · 罚款区间](条文补录002.lean#L1087) · [第 38 条 · 罚款区间](数值规则.lean#L630) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 41 条 · 何时开始施行](条文补录14201.lean#L465) |
| [南宁经济技术开发区条例](原文/南宁经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [2](南宁经济技术开发区条例.lean#L11) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 4 条 · 适用语境与选择办理](条文补录13801.lean#L130) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 6 条 · 清单职权适用](条文补录2001.lean#L153) · [第 7 条 · 所据情况和办理记录](条文补录10901.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L96) · [9](南宁经济技术开发区条例.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L100) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 13 条 · 规定要求核对](条文补录1401.lean#L364) · [第 14 条 · 可选办理方式](条文补录3101.lean#L180) · [第 15 条 · 依规办理核对](条文补录3801.lean#L152) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 17 条 · 鼓励事项](条文补录1501.lean#L572) · [第 18 条 · 鼓励事项](条文补录1501.lean#L586) · [第 19 条 · 可选办理方式](条文补录3101.lean#L194) · [第 20 条 · 鼓励事项](条文补录1501.lean#L600) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 23 条 · 并列行为核对](条文补录2301.lean#L250) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 26 条 · 并列行为核对](条文补录2301.lean#L264) · [第 27 条 · 逐项权利行使核对](条文补录7901.lean#L29) · [28](南宁经济技术开发区条例.lean#L39) · [29](南宁经济技术开发区条例.lean#L56) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 31 条 · 义务](行为规范001.lean#L104) · [第 32 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 33 条 · 何时开始施行](条文补录14201.lean#L479) |
| [南宁市会展业促进条例](原文/南宁市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L145) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L149) · [第 7 条 · 义务](行为规范001.lean#L153) · [第 8 条 · 义务](行为规范001.lean#L157) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L161) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 15 条 · 义务](行为规范001.lean#L165) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 并列两项任务](条文补录1101.lean#L26) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 21 条 · 分句条件禁止](条文补录601.lean#L14) · [第 22 条 · 周期办理](条文补录1201.lean#L13) · [第 23 条 · 标准规范核对](条文补录1401.lean#L39) · [第 24 条 · 分项禁止](条文补录301.lean#L47) · [第 25 条 · 并列四项任务](条文补录1101.lean#L39) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 27 条 · 义务](行为规范001.lean#L169) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 29 条 · 义务](行为规范001.lean#L173) · [第 30 条 · 义务](行为规范001.lean#L177) · [第 31 条 · 期限余量](数值规则.lean#L37) · [第 32 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 33 条 · 何时开始施行](条文补录14201.lean#L56) |
| [南宁市全域旅游促进条例](原文/南宁市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L225) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L207) · [第 7 条 · 义务](行为规范001.lean#L211) · [第 8 条 · 义务](行为规范001.lean#L215) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 10 条 · 并列公开核对](条文补录2301.lean#L26) · [第 11 条 · 并列义务](条文补录401.lean#L67) · [第 12 条 · 征求职责核对](条文补录2801.lean#L13) · [第 13 条 · 并列两项任务](条文补录1101.lean#L65) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 鼓励支持职责核对](条文补录2801.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L219) · [第 17 条 · 鼓励支持职责核对](条文补录2801.lean#L39) · [第 18 条 · 层级履行核对](条文补录4701.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L223) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 22 条 · 并列两项任务](条文补录1101.lean#L78) · [第 23 条 · 层级履行核对](条文补录4701.lean#L43) · [第 24 条 · 并列三项任务](条文补录1101.lean#L91) · [第 25 条 · 层级履行核对](条文补录4701.lean#L58) · [第 26 条 · 并列三项任务](条文补录1101.lean#L104) · [第 27 条 · 并列两项任务](条文补录1101.lean#L117) · [第 28 条 · 义务](行为规范001.lean#L227) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 32 条 · 义务](行为规范001.lean#L231) · [第 33 条 · 并列三项任务](条文补录1101.lean#L130) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 35 条 · 义务](行为规范001.lean#L235) · [第 36 条 · 推动职责核对](条文补录2801.lean#L52) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 38 条 · 层级履行核对](条文补录4701.lean#L73) · [第 39 条 · 并列三项任务](条文补录1101.lean#L143) · [第 40 条 · 并列四项任务](条文补录1101.lean#L156) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L239) · [第 43 条 · 何时开始施行](条文补录001.lean#L120) |
| [南宁市养犬管理条例](原文/南宁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 并列三项任务](条文补录1101.lean#L169) · [第 6 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 9 条 · 全部条件](条文补录001.lean#L255) · [第 10 条 · 全部条件](条文补录001.lean#L271) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 12 条 · 工作日数余量](条文补录001.lean#L287) · [第 13 条 · 条件禁止](条文补录401.lean#L171) · [第 14 条 · 日数余量](条文补录001.lean#L302) · [第 15 条 · 期限余量](数值规则.lean#L79) · [第 16 条 · 立即办理](条文补录1201.lean#L39) · [第 17 条 · 数量上限](条文补录101.lean#L39) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L29) · [第 19 条 · 日数余量](条文补录001.lean#L320) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 21 条 · 数量上限](条文补录101.lean#L55) · [第 22 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L258) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 条件义务](条文补录401.lean#L197) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 28 条 · 日数余量](条文补录001.lean#L335) · [第 29 条 · 工作日数余量](条文补录001.lean#L350) · [第 30 条 · 罚款区间](条文补录001.lean#L367) · [第 31 条 · 罚款区间](条文补录001.lean#L387) · [第 32 条 · 罚款区间](条文补录001.lean#L404) · [第 33 条 · 罚款区间](条文补录001.lean#L417) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 35 条 · 日数余量](条文补录001.lean#L431) · [第 36 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 40 条 · 何时开始施行](条文补录14201.lean#L98) |
| [南宁市出租汽车客运管理条例](原文/南宁市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L336) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 并列原则核对](条文补录1401.lean#L91) · [第 6 条 · 鼓励事项](条文补录1501.lean#L124) · [第 7 条 · 义务](行为规范001.lean#L283) · [第 8 条 · 义务](行为规范001.lean#L287) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 日数余量](条文补录001.lean#L471) · [第 12 条 · 期限余量](数值规则.lean#L105) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 16 条 · 日数余量](条文补录001.lean#L487) · [第 17 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 19 条 · 前件与履行记录](条文补录10701.lean#L84) · [第 20 条 · 义务](行为规范001.lean#L291) · [第 21 条 · 分项义务](条文补录301.lean#L352) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 23 条 · 禁止行为](条文补录001.lean#L506) · [第 24 条 · 列举情形之一](条文补录301.lean#L374) · [第 25 条 · 任一情形](条文补录001.lean#L525) · [第 26 条 · 条件义务](条文补录401.lean#L223) · [第 27 条 · 义务](行为规范001.lean#L295) · [第 28 条 · 提前量](条文补录101.lean#L91) · [第 29 条 · 条件义务](条文补录401.lean#L236) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 32 条 · 义务](行为规范001.lean#L299) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 34 条 · 工作日数余量](条文补录001.lean#L541) · [第 35 条 · 义务](行为规范001.lean#L303) · [第 36 条 · 并列三项任务](条文补录1101.lean#L195) · [第 37 条 · 并列行为核对](条文补录2301.lean#L68) · [第 38 条 · 提前量](条文补录101.lean#L102) · [第 39 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 40 条 · 并列行为核对](条文补录2301.lean#L82) · [第 41 条 · 条件义务](条文补录401.lean#L249) · [第 42 条 · 义务](行为规范001.lean#L307) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 45 条 · 日数余量](条文补录001.lean#L556) · [第 46 条 · 工作日数余量](条文补录001.lean#L570) · [第 47 条 · 法律法规转致](条文补录1001.lean#L104) · [第 48 条 · 罚款区间](条文补录001.lean#L585) · [第 49 条 · 任一情形](条文补录001.lean#L598) · [第 50 条 · 罚款区间](条文补录001.lean#L613) · [第 51 条 · 任一情形](条文补录001.lean#L627) · [第 52 条 · 罚款区间](条文补录001.lean#L643) · [第 53 条 · 罚款区间](条文补录001.lean#L659) · [第 54 条 · 限期指令核对](条文补录2601.lean#L12) · [第 55 条 · 限期指令核对](条文补录2601.lean#L26) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 58 条 · 何时开始施行](条文补录14201.lean#L112) |
| [南宁市历史文化街区和历史建筑保护条例](原文/南宁市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L395) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 6 条 · 主体许可行为](条文补录901.lean#L12) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 8 条 · 并列两项任务](条文补录1101.lean#L208) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 鼓励事项](条文补录1501.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L314) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 13 条 · 列举条件择一核对](条文补录4201.lean#L39) · [第 14 条 · 会同办理](条文补录1201.lean#L52) · [第 15 条 · 期限余量](数值规则.lean#L118) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 分项义务](条文补录301.lean#L411) · [第 19 条 · 分项义务](条文补录301.lean#L432) · [第 20 条 · 阶段义务](条文补录501.lean#L93) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 25 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 26 条 · 分项义务](条文补录301.lean#L451) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 29 条 · 日数余量](条文补录001.lean#L677) · [第 30 条 · 并列义务](条文补录401.lean#L262) · [第 31 条 · 普遍禁止](条文补录701.lean#L40) · [第 32 条 · 普遍禁止](条文补录701.lean#L53) · [第 33 条 · 禁止行为](条文补录001.lean#L696) · [第 34 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 35 条 · 主体许可行为](条文补录901.lean#L25) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 37 条 · 社会公开](条文补录1201.lean#L65) · [第 38 条 · 义务](行为规范001.lean#L318) · [第 39 条 · 何时开始施行](条文补录14201.lean#L126) |
| [南宁市地下综合管廊管理条例](原文/南宁市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L471) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 5 条 · 鼓励事项](条文补录1501.lean#L152) · [第 6 条 · 义务](行为规范001.lean#L325) · [第 7 条 · 阶段义务](条文补录501.lean#L106) · [第 8 条 · 义务](行为规范001.lean#L329) · [第 9 条 · 工作日数余量](条文补录001.lean#L715) · [第 10 条 · 任一情形](条文补录001.lean#L729) · [第 11 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 12 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 义务](行为规范001.lean#L333) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 16 条 · 条件许可行为](条文补录901.lean#L38) · [第 17 条 · 义务](行为规范001.lean#L337) · [第 18 条 · 分项义务](条文补录301.lean#L487) · [第 19 条 · 分项义务](条文补录301.lean#L512) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 工作日数余量](条文补录001.lean#L748) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 23 条 · 工作日数余量](条文补录001.lean#L762) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 25 条 · 加强工作](条文补录1701.lean#L38) · [第 26 条 · 禁止行为](条文补录001.lean#L783) · [第 27 条 · 义务](行为规范001.lean#L341) · [第 28 条 · 条件义务](条文补录401.lean#L275) · [第 29 条 · 义务](行为规范001.lean#L345) · [第 30 条 · 法律法规转致](条文补录1001.lean#L130) · [第 31 条 · 罚款区间](条文补录001.lean#L803) · [第 32 条 · 罚款区间](条文补录001.lean#L816) · [第 33 条 · 罚款区间](数值规则.lean#L133) · [第 34 条 · 罚款区间](条文补录001.lean#L829) · [第 35 条 · 罚款区间](条文补录001.lean#L842) · [第 36 条 · 罚款区间](条文补录001.lean#L855) · [第 37 条 · 罚款区间](条文补录001.lean#L868) · [第 38 条 · 罚款区间](条文补录001.lean#L881) · [第 39 条 · 罚款区间](条文补录001.lean#L895) · [第 40 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 42 条 · 何时开始施行](条文补录14201.lean#L140) |
| [南宁市城市供水节水条例](原文/南宁市城市供水节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 职责分工事项](条文补录801.lean#L191) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L371) · [第 6 条 · 义务](行为规范001.lean#L375) · [第 7 条 · 义务](行为规范001.lean#L379) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 9 条 · 条件义务](条文补录401.lean#L327) · [第 10 条 · 阶段义务](条文补录501.lean#L171) · [第 11 条 · 并列义务](条文补录401.lean#L340) · [第 12 条 · 分项义务](条文补录301.lean#L550) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 义务](行为规范001.lean#L383) · [第 15 条 · 条件义务](条文补录401.lean#L353) · [第 16 条 · 分句条件义务](条文补录601.lean#L183) · [第 17 条 · 义务](行为规范001.lean#L387) · [第 18 条 · 办理管理主体](条文补录2201.lean#L77) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 20 条 · 分项禁止](条文补录301.lean#L570) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L391) · [第 23 条 · 期限余量](数值规则.lean#L173) · [第 24 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 25 条 · 工作日数余量](条文补录001.lean#L1379) · [第 26 条 · 义务](行为规范001.lean#L395) · [第 27 条 · 条件义务](条文补录401.lean#L366) · [第 28 条 · 明示途径核对](条文补录2701.lean#L38) · [第 29 条 · 义务](行为规范001.lean#L399) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L1393) · [第 32 条 · 罚款区间](条文补录001.lean#L1406) · [第 33 条 · 罚款区间](条文补录001.lean#L1419) · [第 34 条 · 罚款区间](条文补录001.lean#L1432) · [第 35 条 · 罚款区间](条文补录001.lean#L1451) · [第 36 条 · 罚款区间](条文补录001.lean#L1467) · [第 37 条 · 罚款区间](条文补录001.lean#L1480) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 39 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 41 条 · 何时开始施行](条文补录18101.lean#L14) |
| [南宁市城市内河湖泊保护管理规定](原文/南宁市城市内河湖泊保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 并列两项任务](条文补录1101.lean#L234) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 8 条 · 周期办理](条文补录1201.lean#L104) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 12 条 · 分项义务](条文补录301.lean#L592) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 14 条 · 法律法规转致](条文补录1001.lean#L143) · [第 15 条 · 罚款区间](数值规则.lean#L192) · [第 16 条 · 何时开始施行](条文补录001.lean#L1493) |
| [南宁市城市桥梁管理条例](原文/南宁市城市桥梁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 直接负责事项](条文补录801.lean#L221) · [第 4 条 · 办理管理主体](条文补录2201.lean#L90) · [第 5 条 · 阶段义务](条文补录501.lean#L184) · [第 6 条 · 条件义务](条文补录401.lean#L379) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 8 条 · 条件义务](条文补录401.lean#L392) · [第 9 条 · 义务](行为规范001.lean#L406) · [第 10 条 · 分项禁止](条文补录301.lean#L615) · [第 11 条 · 期限余量](数值规则.lean#L206) · [第 12 条 · 义务](行为规范001.lean#L410) · [第 13 条 · 提前量](条文补录101.lean#L157) · [第 14 条 · 义务](行为规范001.lean#L414) · [第 15 条 · 义务](行为规范001.lean#L418) · [第 16 条 · 义务](行为规范001.lean#L422) · [第 17 条 · 罚款上限](条文补录101.lean#L175) · [第 18 条 · 罚款区间](条文补录001.lean#L1506) · [第 19 条 · 罚款区间](条文补录001.lean#L1519) · [第 20 条 · 罚款上限](条文补录101.lean#L186) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 23 条 · 何时开始施行](条文补录001.lean#L1532) |
| [南宁市城市轨道交通管理条例](原文/南宁市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L637) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L429) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 决定审批主体](条文补录2201.lean#L103) · [第 8 条 · 基金或专项资金的设立记录](条文补录12001.lean#L27) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 并列行为核对](条文补录2301.lean#L138) · [第 11 条 · 制定编制主体](条文补录2201.lean#L116) · [第 12 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 完整前件与应办分支](条文补录13201.lean#L28) · [第 15 条 · 条件义务](条文补录401.lean#L405) · [第 16 条 · 分句条件义务](条文补录601.lean#L209) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 19 条 · 工作日数余量](条文补录001.lean#L1545) · [第 20 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 22 条 · 工作日数余量](条文补录001.lean#L1558) · [第 23 条 · 条件义务](条文补录401.lean#L418) · [第 24 条 · 条件义务](条文补录401.lean#L431) · [第 25 条 · 条件义务](条文补录401.lean#L444) · [第 26 条 · 禁止行为](条文补录001.lean#L1578) · [第 27 条 · 义务](行为规范001.lean#L433) · [第 28 条 · 周期办理](条文补录1201.lean#L117) · [第 29 条 · 分项义务](条文补录301.lean#L653) · [第 30 条 · 条件义务](条文补录401.lean#L457) · [第 31 条 · 义务](行为规范001.lean#L437) · [第 32 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 33 条 · 禁止行为](条文补录001.lean#L1595) · [第 34 条 · 条件权利行使](条文补录901.lean#L51) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 36 条 · 期限余量](数值规则.lean#L225) · [第 37 条 · 加强工作](条文补录1701.lean#L64) · [第 38 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 40 条 · 义务](行为规范001.lean#L441) · [第 41 条 · 立即办理](条文补录1201.lean#L130) · [第 42 条 · 条件义务](条文补录401.lean#L470) · [第 43 条 · 罚款区间](条文补录001.lean#L1620) · [第 44 条 · 罚款区间](条文补录001.lean#L1633) · [第 45 条 · 罚款区间](条文补录001.lean#L1647) · [第 46 条 · 罚款区间](条文补录001.lean#L1660) · [第 47 条 · 罚款区间](条文补录001.lean#L1673) · [第 48 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 50 条 · 罚款区间](条文补录001.lean#L1686) · [第 51 条 · 罚款区间](条文补录001.lean#L1704) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 53 条 · 何时开始施行](条文补录14201.lean#L185) |
| [南宁市城镇排水与污水处理条例](原文/南宁市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L678) · [第 3 条 · 职责分工事项](条文补录801.lean#L236) · [第 4 条 · 义务](行为规范001.lean#L448) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 7 条 · 条件义务](条文补录401.lean#L483) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 分句条件义务](条文补录601.lean#L235) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 11 条 · 义务](行为规范001.lean#L452) · [第 12 条 · 义务](行为规范001.lean#L456) · [第 13 条 · 标准规范核对](条文补录1401.lean#L117) · [第 14 条 · 义务与禁止](条文补录601.lean#L248) · [第 15 条 · 任一情形](条文补录001.lean#L1717) · [第 16 条 · 并列时效核对](条文补录2301.lean#L152) · [第 17 条 · 两项禁止](条文补录601.lean#L261) · [第 18 条 · 立即办理](条文补录1201.lean#L143) · [第 19 条 · 禁止](行为规范001.lean#L460) · [第 20 条 · 分项义务](条文补录301.lean#L694) · [第 21 条 · 义务](行为规范001.lean#L464) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 23 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 25 条 · 禁止](行为规范001.lean#L468) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 29 条 · 罚款区间](条文补录001.lean#L1735) · [第 30 条 · 罚款区间](条文补录001.lean#L1748) · [第 31 条 · 罚款区间](条文补录001.lean#L1761) · [第 32 条 · 罚款区间](条文补录001.lean#L1778) · [第 33 条 · 罚款区间](条文补录001.lean#L1791) · [第 34 条 · 罚款区间](条文补录001.lean#L1804) · [第 35 条 · 罚款区间](条文补录001.lean#L1817) · [第 36 条 · 罚款区间](数值规则.lean#L239) · [第 37 条 · 何时开始施行](条文补录14201.lean#L199) |
| [南宁市大明山保护管理条例](原文/南宁市大明山保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 鼓励事项](条文补录1501.lean#L180) · [第 7 条 · 义务](行为规范001.lean#L475) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 9 条 · 义务](行为规范001.lean#L479) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 11 条 · 开展活动](条文补录1701.lean#L77) · [第 12 条 · 义务](行为规范001.lean#L483) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 16 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 17 条 · 并列义务](条文补录401.lean#L496) · [第 18 条 · 义务](行为规范001.lean#L487) · [第 19 条 · 义务](行为规范001.lean#L491) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 21 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 23 条 · 数量上限](条文补录101.lean#L201) · [第 24 条 · 及时办理](条文补录1201.lean#L156) · [第 25 条 · 会同办理](条文补录1201.lean#L169) · [第 26 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 29 条 · 条件义务](条文补录401.lean#L509) · [第 30 条 · 并列行为核对](条文补录2301.lean#L166) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 32 条 · 日数余量](条文补录001.lean#L1831) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 35 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 36 条 · 禁止行为](条文补录001.lean#L1846) · [第 37 条 · 按项核对明列禁止](条文补录9301.lean#L63) · [第 38 条 · 法律法规转致](条文补录1001.lean#L195) · [第 39 条 · 罚款区间](数值规则.lean#L252) · [第 40 条 · 罚款区间](条文补录001.lean#L1865) · [第 41 条 · 罚款区间](条文补录001.lean#L1878) · [第 42 条 · 罚款区间](条文补录001.lean#L1891) · [第 43 条 · 罚款区间](条文补录001.lean#L1904) · [第 44 条 · 罚款区间](条文补录001.lean#L1917) · [第 45 条 · 罚款区间](条文补录001.lean#L1930) · [第 46 条 · 罚款区间](条文补录001.lean#L1944) · [第 47 条 · 罚款区间](条文补录001.lean#L1957) · [第 48 条 · 罚款区间](条文补录001.lean#L1973) · [第 49 条 · 单位和所属人员的关联身份](条文补录31801.lean#L8) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 51 条 · 何时开始施行](条文补录14201.lean#L213) |
| [南宁市奖励和保护见义勇为人员规定](原文/南宁市奖励和保护见义勇为人员规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 5 条 · 制定文件](条文补录1601.lean#L181) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 7 条 · 义务与禁止](条文补录601.lean#L287) · [第 8 条 · 转引依据与办理记录](条文补录14802.lean#L10) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 11 条 · 鼓励事项](条文补录1501.lean#L194) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 禁止](行为规范001.lean#L39) · [第 14 条 · 何时开始施行](条文补录14201.lean#L241) |
| [南宁市志愿服务条例](原文/南宁市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L796) · [第 3 条 · 直接负责事项](条文补录801.lean#L296) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 7 条 · 鼓励事项](条文补录1501.lean#L264) · [第 8 条 · 鼓励事项](条文补录1501.lean#L278) · [第 9 条 · 条件下的两项禁止](条文补录601.lean#L326) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 12 条 · 条件义务](条文补录401.lean#L587) · [第 13 条 · 会同办理](条文补录1201.lean#L221) · [第 14 条 · 鼓励事项](条文补录1501.lean#L306) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 16 条 · 明示途径核对](条文补录2701.lean#L103) · [第 17 条 · 会同办理](条文补录1201.lean#L234) · [第 18 条 · 义务](行为规范001.lean#L566) · [第 19 条 · 会同办理](条文补录1201.lean#L247) · [第 20 条 · 鼓励事项](条文补录1501.lean#L320) · [第 21 条 · 义务](行为规范001.lean#L570) · [第 22 条 · 何时开始施行](条文补录001.lean#L2223) |
| [南宁市扬尘污染防治条例](原文/南宁市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L812) · [第 3 条 · 村居委员会职责](条文补录701.lean#L92) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 依规办理核对](条文补录3801.lean#L82) · [第 6 条 · 义务](行为规范001.lean#L577) · [第 7 条 · 义务](行为规范001.lean#L581) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 9 条 · 清单义务适用](条文补录2001.lean#L69) · [第 10 条 · 分项义务](条文补录301.lean#L829) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 13 条 · 分句条件义务](条文补录601.lean#L339) · [第 14 条 · 清单义务适用](条文补录2001.lean#L83) · [第 15 条 · 并列行为核对](条文补录2301.lean#L208) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 17 条 · 义务](行为规范001.lean#L585) · [第 18 条 · 日数余量](条文补录001.lean#L2236) · [第 19 条 · 法律法规转致](条文补录1001.lean#L260) · [第 20 条 · 罚款区间](数值规则.lean#L307) · [第 21 条 · 罚款区间](条文补录001.lean#L2250) · [第 22 条 · 任一情形](条文补录001.lean#L2264) · [第 23 条 · 何时开始施行](条文补录001.lean#L2279) |
| [南宁市机动车和非道路移动机械排气污染防治条例](原文/南宁市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L872) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 并列两项任务](条文补录1101.lean#L338) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 工作日数余量](条文补录001.lean#L2485) · [第 7 条 · 标准规范核对](条文补录1401.lean#L195) · [第 8 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L638) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 12 条 · 义务](行为规范001.lean#L642) · [第 13 条 · 主体许可行为](条文补录901.lean#L64) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L209) · [第 15 条 · 制定编制主体](条文补录2201.lean#L155) · [第 16 条 · 义务](行为规范001.lean#L646) · [第 17 条 · 直接负责事项](条文补录801.lean#L341) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 19 条 · 禁止](行为规范001.lean#L650) · [第 20 条 · 层级权限核对](条文补录4701.lean#L133) · [第 21 条 · 法律法规转致](条文补录1001.lean#L325) · [第 22 条 · 限期指令核对](条文补录2601.lean#L40) · [第 23 条 · 罚款区间](条文补录001.lean#L2498) · [第 24 条 · 罚款区间](数值规则.lean#L350) · [第 25 条 · 罚款区间](条文补录001.lean#L2514) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 27 条 · 限期指令核对](条文补录2601.lean#L54) · [第 28 条 · 罚款区间](条文补录001.lean#L2527) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 31 条 · 何时开始施行](条文补录14201.lean#L283) |
| [南宁市水土保持若干规定](原文/南宁市水土保持若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L890) · [第 3 条 · 并列三项任务](条文补录1101.lean#L416) · [第 4 条 · 并列两项任务](条文补录1101.lean#L429) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 6 条 · 并列义务](条文补录401.lean#L639) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 10 条 · 分句条件义务](条文补录601.lean#L378) · [第 11 条 · 条件许可行为](条文补录901.lean#L90) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 14 条 · 义务](行为规范001.lean#L664) · [第 15 条 · 义务](行为规范001.lean#L668) · [第 16 条 · 法律法规转致](条文补录1001.lean#L351) · [第 17 条 · 罚款区间](数值规则.lean#L381) · [第 18 条 · 何时开始施行](条文补录001.lean#L2540) |
| [南宁市清真食品管理条例](原文/南宁市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 6 条 · 义务](行为规范001.lean#L693) · [第 7 条 · 义务](行为规范001.lean#L697) · [第 8 条 · 义务](行为规范001.lean#L701) · [第 9 条 · 会同分工核对](条文补录4401.lean#L12) · [第 10 条 · 符合要求核对](条文补录3801.lean#L96) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 12 条 · 主体权利行使](条文补录901.lean#L116) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 14 条 · 禁止](行为规范001.lean#L705) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L152) · [第 17 条 · 期限余量](数值规则.lean#L424) · [第 18 条 · 条件义务](条文补录401.lean#L730) · [第 19 条 · 任一情形](条文补录002.lean#L92) · [第 20 条 · 罚款区间](条文补录002.lean#L110) · [第 21 条 · 罚款区间](条文补录002.lean#L126) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 24 条 · 何时开始施行](条文补录14201.lean#L325) |
| [南宁市燃气管理条例](原文/南宁市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L431) · [第 4 条 · 分句条件禁止](条文补录601.lean#L404) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 6 条 · 层级履行核对](条文补录4701.lean#L163) · [第 7 条 · 条件义务](条文补录401.lean#L743) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 9 条 · 义务](行为规范001.lean#L712) · [第 10 条 · 提前量](条文补录101.lean#L258) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 12 条 · 组织实施主体](条文补录2201.lean#L272) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 14 条 · 日数余量](条文补录002.lean#L139) · [第 15 条 · 分项义务](条文补录301.lean#L943) · [第 16 条 · 办理管理主体](条文补录2201.lean#L285) · [第 17 条 · 义务](行为规范001.lean#L716) · [第 18 条 · 数量下限](条文补录101.lean#L270) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 21 条 · 义务](行为规范001.lean#L720) · [第 22 条 · 义务](行为规范001.lean#L724) · [第 23 条 · 日数余量](条文补录002.lean#L153) · [第 24 条 · 罚款区间](数值规则.lean#L438) · [第 25 条 · 罚款区间](条文补录002.lean#L166) · [第 26 条 · 罚款区间](条文补录002.lean#L179) · [第 27 条 · 罚款区间](条文补录002.lean#L192) · [第 28 条 · 罚款区间](条文补录002.lean#L207) · [第 29 条 · 法律法规转致](条文补录1001.lean#L390) · [第 30 条 · 何时开始施行](条文补录14201.lean#L339) |
| [南宁市特种行业治安管理规定](原文/南宁市特种行业治安管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6) | 21 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1001) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 义务](行为规范001.lean#L746) · [第 6 条 · 义务](行为规范001.lean#L750) · [第 7 条 · 条件义务](条文补录401.lean#L769) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 9 条 · 分句条件义务](条文补录601.lean#L430) · [第 10 条 · 数量下限](条文补录101.lean#L282) · [第 11 条 · 条件禁止](条文补录401.lean#L782) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 14 条 · 条件义务](条文补录401.lean#L795) · [第 15 条 · 分项义务](条文补录301.lean#L1017) · [第 16 条 · 如实提供](条文补录1201.lean#L390) · [第 17 条 · 责任转致核对](条文补录3301.lean#L54) · [第 18 条 · 罚款区间](条文补录002.lean#L259) · [第 19 条 · 罚款区间](数值规则.lean#L464) · [第 20 条 · 罚款区间](条文补录002.lean#L272) · [第 21 条 · 何时开始施行](条文补录14401.lean#L28) |
| [南宁市环境噪声污染防治条例](原文/南宁市环境噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 直接负责事项](条文补录801.lean#L476) · [第 4 条 · 村居委员会职责](条文补录701.lean#L131) · [第 5 条 · 选项和义务分句分别核对](条文补录10301.lean#L76) · [第 6 条 · 办理程度核对](条文补录2501.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L772) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 11 条 · 提前量](条文补录101.lean#L294) · [第 12 条 · 阶段义务](条文补录501.lean#L236) · [第 13 条 · 及时办理](条文补录1201.lean#L403) · [第 14 条 · 条件义务](条文补录401.lean#L808) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L131) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 22 条 · 提前量](条文补录101.lean#L305) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L194) · [第 24 条 · 标准规范核对](条文补录1401.lean#L260) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 26 条 · 分项禁止](条文补录301.lean#L1055) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 28 条 · 加强工作](条文补录1701.lean#L220) · [第 29 条 · 明示途径核对](条文补录2701.lean#L155) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 31 条 · 同版引条前件](条文补录10201.lean#L12) · [第 32 条 · 任一情形](条文补录002.lean#L285) · [第 33 条 · 罚款区间](数值规则.lean#L493) · [第 34 条 · 罚款区间](条文补录002.lean#L301) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 36 条 · 处分条件和处分记录](条文补录19101.lean#L10) · [第 37 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 39 条 · 何时开始施行](条文补录14201.lean#L367) |
| [南宁市生活垃圾分类管理条例](原文/南宁市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1075) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 6 条 · 直接负责事项](条文补录801.lean#L491) · [第 7 条 · 直接负责事项](条文补录801.lean#L506) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L779) · [第 10 条 · 阶段义务](条文补录501.lean#L249) · [第 11 条 · 义务](行为规范001.lean#L783) · [第 12 条 · 条件义务](条文补录401.lean#L821) · [第 13 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 14 条 · 决定审批主体](条文补录2201.lean#L311) · [第 15 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L787) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 19 条 · 分项义务](条文补录301.lean#L1092) · [第 20 条 · 组织实施主体](条文补录2201.lean#L324) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 22 条 · 义务](行为规范001.lean#L791) · [第 23 条 · 数量上限](条文补录101.lean#L318) · [第 24 条 · 条件义务](条文补录401.lean#L834) · [第 25 条 · 义务](行为规范001.lean#L795) · [第 26 条 · 提前量](条文补录101.lean#L336) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L279) · [第 30 条 · 并列原则核对](条文补录1401.lean#L273) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 33 条 · 义务](行为规范001.lean#L799) · [第 34 条 · 明示途径核对](条文补录2701.lean#L168) · [第 35 条 · 鼓励事项](条文补录1501.lean#L390) · [第 36 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 37 条 · 并列两项任务](条文补录1101.lean#L494) · [第 38 条 · 鼓励事项](条文补录1501.lean#L404) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 40 条 · 义务](行为规范001.lean#L803) · [第 41 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 42 条 · 义务](行为规范001.lean#L807) · [第 43 条 · 义务](行为规范001.lean#L811) · [第 44 条 · 义务](行为规范001.lean#L815) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 46 条 · 义务](行为规范001.lean#L819) · [第 47 条 · 法律法规转致](条文补录1001.lean#L442) · [第 48 条 · 罚款上限](条文补录101.lean#L357) · [第 49 条 · 罚款区间](数值规则.lean#L506) · [第 50 条 · 任一情形](条文补录002.lean#L317) · [第 51 条 · 罚款区间](条文补录002.lean#L335) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 53 条 · 何时开始施行](条文补录14201.lean#L381) |
| [南宁市电动自行车管理条例](原文/南宁市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L1114) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L233) · [第 5 条 · 职责分工事项](条文补录801.lean#L521) · [第 6 条 · 义务](行为规范001.lean#L826) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 8 条 · 并列行为核对](条文补录2301.lean#L222) · [第 9 条 · 分句条件义务](条文补录601.lean#L469) · [第 10 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L232) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 12 条 · 鼓励事项](条文补录1501.lean#L418) · [第 13 条 · 期限余量](数值规则.lean#L519) · [第 14 条 · 日数余量](条文补录002.lean#L351) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 16 条 · 任一情形](条文补录002.lean#L370) · [第 17 条 · 日数余量](条文补录002.lean#L388) · [第 18 条 · 日数余量](条文补录002.lean#L401) · [第 19 条 · 日数余量](条文补录002.lean#L414) · [第 20 条 · 日数余量](条文补录002.lean#L427) · [第 21 条 · 分句条件义务](条文补录601.lean#L482) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 23 条 · 年满周岁](条文补录101.lean#L368) · [第 24 条 · 分项禁止](条文补录301.lean#L1130) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 26 条 · 条件禁止](条文补录401.lean#L847) · [第 27 条 · 鼓励事项](条文补录1501.lean#L432) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 29 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 30 条 · 条件义务](条文补录401.lean#L860) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 34 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 35 条 · 分句条件义务](条文补录601.lean#L495) · [第 36 条 · 法律法规转致](条文补录1001.lean#L468) · [第 37 条 · 罚款区间](条文补录002.lean#L440) · [第 38 条 · 同版引条前件](条文补录10201.lean#L30) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 41 条 · 转引依据与办理记录](条文补录14802.lean#L26) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 43 条 · 罚款区间](条文补录002.lean#L453) · [第 44 条 · 任一情形](条文补录002.lean#L466) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 46 条 · 何时开始施行](条文补录14201.lean#L395) |
| [南宁市违法小广告查处规定](原文/南宁市违法小广告查处规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892) | 16 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L1174) · [第 3 条 · 直接负责事项](条文补录801.lean#L551) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L275) · [第 7 条 · 分句条件义务](条文补录601.lean#L508) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 9 条 · 鼓励事项](条文补录1501.lean#L474) · [第 10 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 11 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 12 条 · 罚款区间](数值规则.lean#L563) · [第 13 条 · 限期指令核对](条文补录2601.lean#L68) · [第 14 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [第 15 条 · 法律法规转致](条文补录1001.lean#L507) · [第 16 条 · 何时开始施行](条文补录002.lean#L635) |
| [南宁市邕江滨水区域条例](原文/南宁市邕江滨水区域条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 层级职责核对](条文补录4701.lean#L253) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 7 条 · 义务](行为规范001.lean#L893) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 10 条 · 规划方案核对](条文补录1401.lean#L312) · [第 11 条 · 分句条件义务](条文补录601.lean#L612) · [第 12 条 · 组织活动](条文补录1701.lean#L259) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 17 条 · 规定要求核对](条文补录1401.lean#L325) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 19 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 20 条 · 鼓励事项](条文补录1501.lean#L488) · [第 21 条 · 鼓励事项](条文补录1501.lean#L502) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 23 条 · 罚款区间](数值规则.lean#L604) · [第 24 条 · 何时开始施行](条文补录002.lean#L925) |
| [南宁市郁江流域水污染防治条例](原文/南宁市郁江流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 6 条 · 公示公开要求](条文补录2401.lean#L63) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L900) · [第 9 条 · 义务](行为规范001.lean#L904) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 11 条 · 数量下限](条文补录101.lean#L493) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 15 条 · 层级履行核对](条文补录4701.lean#L268) · [第 16 条 · 并列义务](条文补录401.lean#L1003) · [第 17 条 · 条件义务](条文补录401.lean#L1016) · [第 18 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 19 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 22 条 · 义务](行为规范001.lean#L908) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 24 条 · 义务](行为规范001.lean#L912) · [第 25 条 · 条件义务](条文补录401.lean#L1029) · [第 26 条 · 工作日数余量](条文补录002.lean#L938) · [第 27 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 28 条 · 并列行为核对](条文补录2301.lean#L236) · [第 29 条 · 列举情形之一](条文补录301.lean#L1229) · [第 30 条 · 罚款区间](数值规则.lean#L617) · [第 31 条 · 限期指令核对](条文补录2601.lean#L82) · [第 32 条 · 罚款区间](条文补录002.lean#L953) · [第 33 条 · 罚款区间](条文补录002.lean#L966) · [第 34 条 · 罚款区间](条文补录002.lean#L979) · [第 35 条 · 罚款区间](条文补录002.lean#L992) · [第 36 条 · 同版引条前件](条文补录10201.lean#L66) · [第 37 条 · 法律法规转致](条文补录1001.lean#L533) · [第 38 条 · 何时开始施行](条文补录14201.lean#L451) |
| [南宁横州市茉莉花保护发展条例](原文/南宁横州市茉莉花保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 义务](行为规范001.lean#L938) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 义务](行为规范001.lean#L942) · [第 7 条 · 并列两项任务](条文补录1101.lean#L572) · [第 8 条 · 义务](行为规范001.lean#L946) · [第 9 条 · 条件许可行为](条文补录901.lean#L168) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 11 条 · 鼓励事项](条文补录1501.lean#L516) · [第 12 条 · 义务](行为规范001.lean#L950) · [第 13 条 · 义务](行为规范001.lean#L954) · [第 14 条 · 分项禁止](条文补录301.lean#L1277) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 16 条 · 普遍禁止](条文补录701.lean#L157) · [第 17 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 18 条 · 义务](行为规范001.lean#L958) · [第 19 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L48) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L530) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 22 条 · 义务](行为规范001.lean#L962) · [第 23 条 · 义务](行为规范001.lean#L966) · [第 24 条 · 义务](行为规范001.lean#L970) · [第 25 条 · 并列两项任务](条文补录1101.lean#L585) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 27 条 · 鼓励事项](条文补录1501.lean#L544) · [第 28 条 · 义务](行为规范001.lean#L974) · [第 29 条 · 义务](行为规范001.lean#L978) · [第 30 条 · 义务](行为规范001.lean#L982) · [第 31 条 · 鼓励事项](条文补录1501.lean#L558) · [第 32 条 · 明示途径核对](条文补录2701.lean#L207) · [第 33 条 · 任一情形](条文补录002.lean#L1105) · [第 34 条 · 办理程度核对](条文补录2501.lean#L221) · [第 35 条 · 条件义务](条文补录401.lean#L1094) · [第 36 条 · 义务](行为规范001.lean#L986) · [第 37 条 · 义务](行为规范001.lean#L990) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 39 条 · 义务](行为规范001.lean#L994) · [第 40 条 · 义务](行为规范001.lean#L998) · [第 41 条 · 法律法规转致](条文补录1001.lean#L559) · [第 42 条 · 罚款区间](数值规则.lean#L643) · [第 43 条 · 罚款上限](条文补录101.lean#L506) · [第 44 条 · 责令事项核对](条文补录2601.lean#L96) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 46 条 · 何时开始施行](条文补录002.lean#L1123) |
| [南宁市人民代表大会常务委员会关于暂停实施《南宁市出租汽车客运管理条例》第八条第二款的决定](原文/南宁市人民代表大会常务委员会关于暂停实施《南宁市出租汽车客运管理条例》第八条第二款的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e703462627) | 待核 | [原文第 27 行](原文/南宁市人民代表大会常务委员会关于暂停实施《南宁市出租汽车客运管理条例》第八条第二款的决定.md?plain=1#L27) · [节选 · 工作要求](条文节选.lean#L8) |
