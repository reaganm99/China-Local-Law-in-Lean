# 焦作市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 777 / 777 个可计条号，其中 759 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [焦作市中小学校幼儿园安全条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239)

索引公布日 2023-08-22，施行日 2023-10-01。

> 第五条　教育、人力资源社会保障、交通运输、体育等部门（以下统称学校主管部门）具体负责所管理学校的安全工作。
> 发展改革、公安、民政、司法行政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、水利、文化广电和旅游、卫生健康、应急管理、市场监管、气象、消防救援等有关部门（机构），按照各自职责做好学校安全相关工作。

[第 5 条 · 所管理学校的主管部门与协作部门的职责划分 · 查看 Lean 形式化](焦作市中小学校幼儿园安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所管理学校的主管部门与协作部门的职责划分。学校主管部门具体负责，同条所列其他有关部门按各自职责做好相关工作。 -/
inductive DepartmentRole where
  | schoolAuthority | otherRelevantDepartment

inductive Duty where
  | directResponsibility | workWithinRemit

def schoolDuty : DepartmentRole → Bool → Option Duty
  | .schoolAuthority, true => some .directResponsibility
  | .schoolAuthority, false => none
  | .otherRelevantDepartment, _ => some .workWithinRemit

theorem managedSchoolHasDirectResponsibility :
    schoolDuty .schoolAuthority true = some .directResponsibility := rfl

example : schoolDuty .otherRelevantDepartment true = some .workWithinRemit := rfl
example : schoolDuty .schoolAuthority false = none := rfl
```

</details>

> 第十二条　生态环境部门应当监督指导学校做好实验室过期报废危险化学品、放射物质的回收和处置工作。

[第 12 条 · 生态环境部门监督指导 · 查看 Lean 形式化](焦作市中小学校幼儿园安全条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境部门监督指导。生态环境部门须监督并指导学校回收处置实验室过期报废危险化学品和放射物质。 -/
def schoolLabWasteOversight (schoolLab coveredWaste supervised guided : Bool) : Bool :=
  !(schoolLab && coveredWaste) || (supervised && guided)
theorem schoolLabWasteOversightIff (supervised guided : Bool) :
    schoolLabWasteOversight true true supervised guided = true ↔ supervised = true ∧ guided = true := by
  simp [schoolLabWasteOversight, Bool.and_eq_true]
example : schoolLabWasteOversight true true true true = true := by decide
example : schoolLabWasteOversight true true true false = false := by decide
```

</details>

### [焦作市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f)

索引公布日 2019-07-05，施行日 2019-09-01。

> 第二十二条　中小学校、幼儿园周围按照有关规定禁止建设、构筑下列场所或者设施：
> （一）易燃易爆、剧毒、放射性、腐蚀性等危险物品的生产、经营、储存、使用场所或者设施；
> （二）加油加气站；
> （三）其他可能影响中小学校、幼儿园安全的场所或者设施。
> 中小学校、幼儿园围墙外禁止倚建建（构）筑物或者其他设施。

[第 22 条 · 学校周围及围墙外建设禁令 · 查看 Lean 形式化](焦作市中小学校幼儿园规划建设条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校周围及围墙外建设禁令。在学校幼儿园周围禁止依有关规定建设三类场所；在围墙外另有禁止倚建。 -/
def schoolAreaConstructionBanned (coveredSchool nearbyUnderApplicableRules designatedHazardSite
    fuelStation mayAffectSafety abutsOutsideWall : Bool) : Bool :=
  coveredSchool && ((nearbyUnderApplicableRules && (designatedHazardSite || fuelStation ||
    mayAffectSafety)) || abutsOutsideWall)
theorem schoolWallAbutmentProhibited (nearbyUnderApplicableRules designatedHazardSite
    fuelStation mayAffectSafety : Bool) :
    schoolAreaConstructionBanned true nearbyUnderApplicableRules designatedHazardSite fuelStation
      mayAffectSafety true = true := by simp [schoolAreaConstructionBanned]
example : schoolAreaConstructionBanned true true false true false false = true := by decide
example : schoolAreaConstructionBanned true false false true false false = false := by decide
```

</details>

> 第三十八条　市城乡一体化示范区根据市人民政府的授权，依照本条例做好中小学校、幼儿园的规划和建设工作。

[第 38 条 · 示范区的授权范围 · 查看 Lean 形式化](焦作市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 示范区的授权范围。市城乡一体化示范区依市人民政府授权并按本条例开展中小学、幼儿园规划建设 -/
inductive CampusProject where
  | primaryOrSecondarySchool | kindergarten | other
  deriving DecidableEq

def demonstrationZoneWork (cityAuthorized : Bool) (project : CampusProject) : Bool :=
  match project with
  | .primaryOrSecondarySchool | .kindergarten => cityAuthorized
  | .other => false

theorem demonstrationZoneWorkRequiresAuthorization (authorized : Bool) (project : CampusProject) :
    demonstrationZoneWork authorized project = true ↔
      authorized = true ∧
        (project = .primaryOrSecondarySchool ∨ project = .kindergarten) := by
  cases project <;> simp [demonstrationZoneWork]

example : demonstrationZoneWork true .kindergarten = true := by decide
example : demonstrationZoneWork false .primaryOrSecondarySchool = false := by decide
example : demonstrationZoneWork true .other = false := by decide
```

</details>

### [焦作市全域旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484)

索引公布日 2020-11-05，施行日 2021-01-01。

> 第二十条　市、县（市、区)人民政府应当依托中华优秀传统文化、革命文化、社会主义先进文化，挖掘、保护和利用本地文化旅游资源，打造文化旅游品牌。

[第 20 条 · 全条 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市、县（市、区）人民政府应依托中华优秀传统文化、革命文化、社会主义先进文化，挖掘、保护和利用本地文化旅游资源，打造品牌。 -/
def localCultureBrand (municipalOrCountyLevelGovernment : Bool) ( drawOnTraditionalCulture : Bool) ( drawOnRevolutionaryCulture : Bool) ( drawOnAdvancedSocialistCulture : Bool) ( discover : Bool) ( protect : Bool) ( useResources : Bool) ( buildBrand : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (drawOnTraditionalCulture && drawOnRevolutionaryCulture && drawOnAdvancedSocialistCulture && discover && protect && useResources && buildBrand)

theorem localCultureBrand_when_applicable ( drawOnTraditionalCulture : Bool) ( drawOnRevolutionaryCulture : Bool) ( drawOnAdvancedSocialistCulture : Bool) ( discover : Bool) ( protect : Bool) ( useResources : Bool) ( buildBrand : Bool) :
    localCultureBrand true drawOnTraditionalCulture drawOnRevolutionaryCulture drawOnAdvancedSocialistCulture discover protect useResources buildBrand = true ↔ drawOnTraditionalCulture = true ∧ drawOnRevolutionaryCulture = true ∧ drawOnAdvancedSocialistCulture = true ∧ discover = true ∧ protect = true ∧ useResources = true ∧ buildBrand = true := by
  simp [localCultureBrand, Bool.and_eq_true, and_assoc]

example : localCultureBrand true true true true true true true true = true := by decide
example : localCultureBrand true true true true true true true false = false := by decide
example : localCultureBrand false true true true true true true false = true := by decide
```

</details>

> 第二十一条　市、县（市、区)人民政府应当加强对下列中华优秀传统文化资源的挖掘、保护和利用：
> （一）黄河、大运河（永济渠）文化；
> （二）温、苏、邢、卜等姓氏根亲文化；
> （三）卜子夏、司马懿、竹林七贤、韩愈、李商隐、郭熙、许衡、朱载堉等名人文化；
> （四）府城遗址、山阳故城、妙乐寺塔、寨卜昌古建筑群、嘉应观等物质文化遗产；
> （五）太极拳、"四大怀药"（怀山药、怀地黄、怀牛膝、怀菊花）种植与炮制技艺、董永传说、唢呐艺术、怀梆、当阳峪绞胎瓷烧制技艺等非物质文化遗产；
> （六）其他中华优秀传统文化资源。

[第 21 条 · 全条 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市、县（市、区）人民政府须强化挖掘、保护和利用黄河及大运河文化、姓氏根亲文化、名人文化、物质文化遗产、非物质文化遗产和其他中华优秀传统文化。每一布尔项表示相应类别的三项工作均得到加强。 -/
def traditionalCultureResources (municipalOrCountyLevelGovernment : Bool) ( riverAndCanalCulture : Bool) ( surnameOrigins : Bool) ( historicalFigures : Bool) ( tangibleHeritage : Bool) ( intangibleHeritage : Bool) ( otherExcellentTraditionalCulture : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (riverAndCanalCulture && surnameOrigins && historicalFigures && tangibleHeritage && intangibleHeritage && otherExcellentTraditionalCulture)

theorem traditionalCultureResources_when_applicable ( riverAndCanalCulture : Bool) ( surnameOrigins : Bool) ( historicalFigures : Bool) ( tangibleHeritage : Bool) ( intangibleHeritage : Bool) ( otherExcellentTraditionalCulture : Bool) :
    traditionalCultureResources true riverAndCanalCulture surnameOrigins historicalFigures tangibleHeritage intangibleHeritage otherExcellentTraditionalCulture = true ↔ riverAndCanalCulture = true ∧ surnameOrigins = true ∧ historicalFigures = true ∧ tangibleHeritage = true ∧ intangibleHeritage = true ∧ otherExcellentTraditionalCulture = true := by
  simp [traditionalCultureResources, Bool.and_eq_true, and_assoc]

example : traditionalCultureResources true true true true true true true = true := by decide
example : traditionalCultureResources true true true true true true false = false := by decide
example : traditionalCultureResources false true true true true true false = true := by decide
```

</details>

> 第二十二条　市、县（市、区)人民政府应当推动沿黄博物馆、黄河文化园、黄河故道风情园、黄河休闲观光区建设，打造中国黄河文化之乡等文化旅游品牌，建设体现黄河文化精神的文化地标。

[第 22 条 · 全条 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市、县（市、区）人民政府应推动沿黄博物馆、黄河文化园、黄河故道风情园、黄河休闲观光区建设，打造中国黄河文化之乡等文旅品牌并建设体现黄河文化精神的文化地标。 -/
def yellowRiverCulture (municipalOrCountyLevelGovernment : Bool) ( promoteRiversideMuseums : Bool) ( promoteCultureParks : Bool) ( promoteFormerCourseParks : Bool) ( promoteSightseeingAreas : Bool) ( createBrands : Bool) ( establishCultureLandmarks : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (promoteRiversideMuseums && promoteCultureParks && promoteFormerCourseParks && promoteSightseeingAreas && createBrands && establishCultureLandmarks)

theorem yellowRiverCulture_when_applicable ( promoteRiversideMuseums : Bool) ( promoteCultureParks : Bool) ( promoteFormerCourseParks : Bool) ( promoteSightseeingAreas : Bool) ( createBrands : Bool) ( establishCultureLandmarks : Bool) :
    yellowRiverCulture true promoteRiversideMuseums promoteCultureParks promoteFormerCourseParks promoteSightseeingAreas createBrands establishCultureLandmarks = true ↔ promoteRiversideMuseums = true ∧ promoteCultureParks = true ∧ promoteFormerCourseParks = true ∧ promoteSightseeingAreas = true ∧ createBrands = true ∧ establishCultureLandmarks = true := by
  simp [yellowRiverCulture, Bool.and_eq_true, and_assoc]

example : yellowRiverCulture true true true true true true true = true := by decide
example : yellowRiverCulture true true true true true true false = false := by decide
example : yellowRiverCulture false true true true true true false = true := by decide
```

</details>

> 第二十六条　市、县（市、区)人民政府应当推进文物价值的挖掘阐释和传播利用，强化重点文物保护和开发，推动建设国家考古遗址公园。

[第 26 条 · 全条 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市、县（市、区）人民政府应推进文物价值挖掘阐释与传播利用，强化重点文物保护和开发，并推动国家考古遗址公园建设。 -/
def archaeologicalHeritage (municipalOrCountyLevelGovernment : Bool) ( investigateValue : Bool) ( interpretValue : Bool) ( communicateValue : Bool) ( useValue : Bool) ( protectKeyRelics : Bool) ( developKeyRelics : Bool) ( promoteNationalArchaeologicalParks : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (investigateValue && interpretValue && communicateValue && useValue && protectKeyRelics && developKeyRelics && promoteNationalArchaeologicalParks)

theorem archaeologicalHeritage_when_applicable ( investigateValue : Bool) ( interpretValue : Bool) ( communicateValue : Bool) ( useValue : Bool) ( protectKeyRelics : Bool) ( developKeyRelics : Bool) ( promoteNationalArchaeologicalParks : Bool) :
    archaeologicalHeritage true investigateValue interpretValue communicateValue useValue protectKeyRelics developKeyRelics promoteNationalArchaeologicalParks = true ↔ investigateValue = true ∧ interpretValue = true ∧ communicateValue = true ∧ useValue = true ∧ protectKeyRelics = true ∧ developKeyRelics = true ∧ promoteNationalArchaeologicalParks = true := by
  simp [archaeologicalHeritage, Bool.and_eq_true, and_assoc]

example : archaeologicalHeritage true true true true true true true true = true := by decide
example : archaeologicalHeritage true true true true true true true false = false := by decide
example : archaeologicalHeritage false true true true true true true false = true := by decide
```

</details>

> 第二十八条　市、县（市、区)人民政府应当加强对焦作煤矿工人大罢工旧址、"特别能战斗"精神、太行第四专区及焦作市党政军机关旧址、晋冀鲁豫野战军第九纵队司令部旧址、宋学义故居等革命文化资源，以及人民胜利渠渠首、叠彩洞、南水北调焦作精神等社会主义先进文化资源的挖掘、保护和利用，建设社会（红色）资源旅游访问点，打造爱国主义教育基地，推动爱国主义教育和红色基因传承。

[第 28 条 · 全条 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市、县（市、区）人民政府应加强所列革命文化资源和社会主义先进文化资源的挖掘、保护与利用，建设社会（红色）资源旅游访问点，打造爱国主义教育基地，推动爱国主义教育和红色基因传承。 -/
def revolutionaryCultureTourism (municipalOrCountyLevelGovernment : Bool) ( strengthenRevolutionaryResourceWork : Bool) ( strengthenAdvancedSocialistResourceWork : Bool) ( buildVisitorSites : Bool) ( buildEducationBases : Bool) ( promotePatriotismEducation : Bool) ( promoteRedHeritage : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (strengthenRevolutionaryResourceWork && strengthenAdvancedSocialistResourceWork && buildVisitorSites && buildEducationBases && promotePatriotismEducation && promoteRedHeritage)

theorem revolutionaryCultureTourism_when_applicable ( strengthenRevolutionaryResourceWork : Bool) ( strengthenAdvancedSocialistResourceWork : Bool) ( buildVisitorSites : Bool) ( buildEducationBases : Bool) ( promotePatriotismEducation : Bool) ( promoteRedHeritage : Bool) :
    revolutionaryCultureTourism true strengthenRevolutionaryResourceWork strengthenAdvancedSocialistResourceWork buildVisitorSites buildEducationBases promotePatriotismEducation promoteRedHeritage = true ↔ strengthenRevolutionaryResourceWork = true ∧ strengthenAdvancedSocialistResourceWork = true ∧ buildVisitorSites = true ∧ buildEducationBases = true ∧ promotePatriotismEducation = true ∧ promoteRedHeritage = true := by
  simp [revolutionaryCultureTourism, Bool.and_eq_true, and_assoc]

example : revolutionaryCultureTourism true true true true true true true = true := by decide
example : revolutionaryCultureTourism true true true true true true false = false := by decide
example : revolutionaryCultureTourism false true true true true true false = true := by decide
```

</details>

> 第三十三条　市、县（市、区)文化和旅游主管部门应当引导旅游经营者发展观光农业、休闲农业、创意农业、户外运动基地、市民农场等乡村旅游业态，开展果蔬采摘、民俗文化、田园观光、科普教育、休闲健身、农事体验、避暑疗养等乡村旅游活动，设计、推广乡村旅游精品线路。

[第 33 条 · 文旅主管部门的乡村旅游引导职责 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文旅主管部门的乡村旅游引导职责。引导旅游经营者发展乡村旅游业态、开展乡村旅游活动，并设计与推广精品线路。 -/
def ruralTourismGuidanceMet (formats activities routeDesign routePromotion : Bool) : Bool :=
  formats && activities && routeDesign && routePromotion

theorem ruralTourismGuidanceNeedsRoutePromotion (formats activities : Bool) :
    ruralTourismGuidanceMet formats activities true false = false := by
  simp [ruralTourismGuidanceMet]

example : ruralTourismGuidanceMet true true true true = true := by decide
example : ruralTourismGuidanceMet false true true true = false := by decide
```

</details>

> 第三十四条　市、县（市、区)人民政府应当鼓励和支持依托农村公路建设旅游咨询站点、特色驿站、观景平台、汽车营地、农产品销售网点等设施，拓展路域旅游服务功能。

[第 34 条 · 依托农村公路建设的列举旅游服务设施 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依托农村公路建设的列举旅游服务设施。政府应当鼓励和支持依托农村公路建设旅游咨询站点、特色驿站、观景平台、汽车营地和农产品销售网点等设施。本模型仅判断明示列举项目。 -/
def listedRuralRoadProject (usesRuralRoad informationStop themedStop viewpoint carCamp produceOutlet : Bool) : Bool :=
  usesRuralRoad && (informationStop || themedStop || viewpoint || carCamp || produceOutlet)

theorem ruralRoadCampIsListed (informationStop themedStop viewpoint produceOutlet : Bool) :
    listedRuralRoadProject true informationStop themedStop viewpoint true produceOutlet = true := by
  simp [listedRuralRoadProject]

example : listedRuralRoadProject true false false false false true = true := by decide
example : listedRuralRoadProject false false false true false false = false := by decide
```

</details>

> 第四十条　鼓励和支持旅游经营者依托焦作山水、太极拳、"四大怀药"等医养资源，开发养生养老旅游产品，建设旅游度假区，促进康养旅游发展。

[第 40 条 · 全条文旅活动范围 · 查看 Lean 形式化](焦作市全域旅游促进条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条文旅活动范围。鼓励和支持旅游经营者依托焦作山水、太极拳、四大怀药等医养资源，开发养生养老旅游产品、建设旅游度假区并促进康养旅游发展。 -/
inductive wellnessTourismActor where
  | tourismOperator
  | other

inductive wellnessTourismActivity where
  | developWellnessAndRetirementProducts
  | buildTourismResorts
  | promoteWellnessTourism
  | other

def wellnessTourism (wellnesstourismActor : wellnessTourismActor) (activity : wellnessTourismActivity)
    (drawOnLocalHealthAndRetirementResources : Bool) : Bool :=
  match wellnesstourismActor, activity with
  | .tourismOperator, .developWellnessAndRetirementProducts => drawOnLocalHealthAndRetirementResources
  | .tourismOperator, .buildTourismResorts => drawOnLocalHealthAndRetirementResources
  | .tourismOperator, .promoteWellnessTourism => drawOnLocalHealthAndRetirementResources
  | _, _ => false

theorem wellnessTourism_matching_actor_needed (activity : wellnessTourismActivity) (localResources : Bool) :
    wellnessTourism .other activity localResources = false := by
  cases activity <;> rfl

example : wellnessTourism .tourismOperator .developWellnessAndRetirementProducts true = true := by decide
example : wellnessTourism .tourismOperator .other true = false := by decide

example : wellnessTourism .tourismOperator .buildTourismResorts false = false := by decide
```

</details>

### [焦作市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa)

索引公布日 2022-11-03，施行日 2023-01-01。

> 第六条　市、县（市）人民政府民政部门应当会同自然资源和规划、发展改革等部门，根据老年人口分布、公共服务资源、养老服务需求等因素，编制养老服务设施专项规划，报同级人民政府批准后组织实施。
> 养老服务设施专项规划应当符合国民经济和社会发展规划、国土空间总体规划，明确养老服务设施的总体布局、用地规模、建设标准和规范要求等内容。

[第 6 条 · 养老服务设施专项规划的内容及实施 · 查看 Lean 形式化](焦作市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施专项规划的内容及实施。专项规划须符合两项上位规划，并明确总体布局、用地规模、建设标准及规范要求。经同级政府批准后组织实施。 -/
def specialPlanReady (economic spatial layout land standards specifications approved : Bool) : Bool :=
  economic && spatial && layout && land && standards && specifications && approved

theorem specialPlanCannotProceedUnapproved (economic spatial layout land standards specifications : Bool) :
    specialPlanReady economic spatial layout land standards specifications false = false := by
  simp [specialPlanReady]

example : specialPlanReady true true true true true true true = true := by decide
example : specialPlanReady true false true true true true true = false := by decide
```

</details>

> 第二十条　承担基本公共卫生服务项目的基层医疗卫生机构应当为老年人提供下列服务：
> （一）加强老年人健康管理，建立个人健康档案，为老年人提供定期免费体检、健康评估、医疗咨询、疾病防治等服务；
> （二）完善基层用药管理制度，保证基层医疗卫生机构药品配备，为老年人治疗用药提供方便；
> （三）健全家庭医生签约制度，为患常见病、慢性病的老年人提供跟踪防治服务，为行动不便的老年人提供上门巡诊服务；
> （四）法律、法规规定的其他公共卫生服务。

[第 20 条 · 第一项个人健康档案部分 · 查看 Lean 形式化](焦作市养老服务促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项个人健康档案部分。承担基本公共卫生服务项目的基层医疗卫生机构应为老年人建立个人健康档案。 -/
def elderlyHealthRecord (primaryInstitutionWithBasicPublicHealthProject : Bool) ( olderPerson : Bool) ( createPersonalRecord : Bool) : Bool :=
  !(primaryInstitutionWithBasicPublicHealthProject && olderPerson) || createPersonalRecord

theorem elderlyHealthRecord_when_applicable (createPersonalRecord : Bool) :
    elderlyHealthRecord true true createPersonalRecord = true ↔ createPersonalRecord = true := by
  rfl

example : elderlyHealthRecord true true true = true := by decide
example : elderlyHealthRecord true true false = false := by decide
example : elderlyHealthRecord true false false = true := by decide
```

</details>

> 第二十七条　市、县（市）、区人民政府应当建立完善养老服务联席会议制度，定期分析养老服务发展状况，研究推进养老服务改革发展的各项政策措施，协调解决推进养老服务工作中的重点难点问题，讨论确定养老服务年度重点工作并督促落实。

[第 27 条 · 养老服务联席会议制度 · 查看 Lean 形式化](焦作市养老服务促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务联席会议制度。联席会议制度包括定期分析发展状况、研究政策措施、协调重点难点、讨论确定年度重点并督促落实。 -/
def meetingDutiesMet (review research coordinate setPriorities followThrough : Bool) : Bool :=
  review && research && coordinate && setPriorities && followThrough

theorem annualPrioritiesNeedFollowThrough (review research coordinate : Bool) :
    meetingDutiesMet review research coordinate true false = false := by
  simp [meetingDutiesMet]

example : meetingDutiesMet true true true true true = true := by decide
example : meetingDutiesMet true true false true true = false := by decide
```

</details>

### [焦作市农村公路交通安全设施管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455)

索引公布日 2025-10-16，施行日 2026-01-01。

> 第五条　交通运输部门是农村公路交通安全设施建设管理工作的主管部门，其所属公路管理机构承担农村公路交通安全设施建设管理等具体工作。
> 公安、财政、自然资源和规划、生态环境、农业农村、应急管理等部门，按照各自职责做好农村公路交通安全设施建设管理相关工作。

[第 5 条 · 农村公路交通安全设施建设管理的职责配置 · 查看 Lean 形式化](焦作市农村公路交通安全设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路交通安全设施建设管理的职责配置。交通运输部门主管，所属公路管理机构承担具体工作，其他有关部门按职责协作。 -/
inductive Authority where
  | transportDepartment | affiliatedRoadAgency | otherRelevantDepartment

inductive Responsibility where
  | lead | handleSpecificWork | supportWithinRemit
  deriving DecidableEq

def responsibility : Authority → Responsibility
  | .transportDepartment => .lead
  | .affiliatedRoadAgency => .handleSpecificWork
  | .otherRelevantDepartment => .supportWithinRemit

theorem roadAgencyHandlesSpecificWork :
    responsibility .affiliatedRoadAgency = .handleSpecificWork := rfl

example : responsibility .transportDepartment = .lead := rfl
example : responsibility .otherRelevantDepartment ≠ .lead := by decide
```

</details>

> 第十四条　农村公路交通安全设施建设和维护资金主要来源：
> （一）地方各级人民政府安排的财政性资金；
> （二）村民委员会通过“一事一议”等方式筹集的资金；
> （三）公民、法人和其他组织捐助筹集的资金；
> （四）通过其他方式筹集的资金。

[第 14 条 · 建设和维护资金主要来源 · 查看 Lean 形式化](焦作市农村公路交通安全设施管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设和维护资金主要来源。列出地方政府财政性资金、村委会筹资、社会捐助及其他方式筹集的资金。 -/
inductive FundingSource where
  | localFiscalFunds | villageDeliberation | otherVillageCollection
  | donation | otherCollection

def sourceItem : FundingSource → Nat
  | .localFiscalFunds => 1
  | .villageDeliberation | .otherVillageCollection => 2
  | .donation => 3
  | .otherCollection => 4

theorem villageDeliberationIsSecondSource : sourceItem .villageDeliberation = 2 := rfl

example : sourceItem .otherCollection = 4 := rfl
example : sourceItem .donation ≠ 2 := by decide
```

</details>

> 第二十条　本条例自2026年1月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [焦作市北山生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二条　在焦作市北山从事生态环境保护以及与生态环境相关的活动，应当遵守本条例。
> 本条例所称北山，是指本市行政区域范围内的北部山区。具体范围：东至焦作市东部边界，西至焦作市西部边界，北至焦作市北部边界，南至焦辉路、南山路、影视路、焦克路、焦柳铁路以北。现有开发区除外。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](焦作市北山生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。在法定北山区域内从事生态环境保护或相关活动适用条例，区域判定时排除现有开发区。 -/
def beishanApplies (withinBoundaries outsideExistingDevelopmentZone ecologicalActivity : Bool) : Bool :=
  withinBoundaries && outsideExistingDevelopmentZone && ecologicalActivity
theorem beishanApplies_requires_withinBoundaries (outsideExistingDevelopmentZone ecologicalActivity : Bool) : beishanApplies false outsideExistingDevelopmentZone ecologicalActivity = false := by
  rfl
example : beishanApplies true true true = true := by decide
example : beishanApplies true false true = false := by decide
```

</details>

> 第三条　北山生态环境保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。

[第 3 条 · 保护原则 · 查看 Lean 形式化](焦作市北山生态环境保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。列举法定六项原则。 -/
inductive Principle where
  | prevention | systemicGovernance | ecologyFirst | greenDevelopment
  | participation | liabilityForDamage | other
def protectedPrinciple : Principle → Bool
  | .other => false
  | _ => true
theorem public_participation_principle : protectedPrinciple .participation = true := by rfl
example : protectedPrinciple .prevention = true := by decide
example : protectedPrinciple .other = false := by decide
```

</details>

> 第二十条　市、相关县（市）、区人民政府应当采取封育保护、禁牧禁采、人工种植、建立保护区、设立繁育基地和种质资源库等措施，扩大植被覆盖面积，涵养水源，保护生物多样性，维护和改善北山生态环境。

[第 20 条 · 生态保护措施 · 查看 Lean 形式化](焦作市北山生态环境保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护措施。市和相关县（市）、区人民政府应当采取包括建立保护区在内的措施，保护北山生态环境。 -/
def reserveMeasureDuty (coveredGovernment forBeishanProtection : Bool) : Bool :=
  coveredGovernment && forBeishanProtection
theorem reserveMeasureDuty_requires_coveredGovernment (forBeishanProtection : Bool) : reserveMeasureDuty false forBeishanProtection = false := by
  rfl
example : reserveMeasureDuty true true = true := by decide
example : reserveMeasureDuty false true = false := by decide
```

</details>

> 第二十七条　市、相关县（市）、区人民政府应当采取下列措施，加强北山的水污染防治：
> （一）根据功能区水质保护要求，依法划定畜禽养殖的禁养区和限养区，并向社会公布；
> （二）引导和鼓励发展生态农业，推广植物病虫害综合防治和配方施肥技术，防止造成水污染。

[第 27 条 · 禁养区和限养区公布 · 查看 Lean 形式化](焦作市北山生态环境保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁养区和限养区公布。市和相关县（市）、区政府依法划定畜禽禁养区和限养区后，应向社会公布。 -/
def publishZoningDuty (coveredGovernment statutoryLivestockZone : Bool) : Bool :=
  coveredGovernment && statutoryLivestockZone
theorem publishZoningDuty_requires_coveredGovernment (statutoryLivestockZone : Bool) : publishZoningDuty false statutoryLivestockZone = false := by
  rfl
example : publishZoningDuty true true = true := by decide
example : publishZoningDuty true false = false := by decide
```

</details>

> 第四十四条　阻挠行政执法人员依法执行公务，对行政执法人员或者举报人打击报复的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处理。

[第 44 条 · 公安机关依法处理 · 查看 Lean 形式化](焦作市北山生态环境保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关依法处理。阻挠依法执行公务或对执法人员、举报人打击报复时，由公安机关依法处理。 -/
def policeHandling (coveredConduct policeAuthority : Bool) : Bool :=
  coveredConduct && policeAuthority
theorem policeHandling_requires_coveredConduct (policeAuthority : Bool) : policeHandling false policeAuthority = false := by
  rfl
example : policeHandling true true = true := by decide
example : policeHandling true false = false := by decide
```

</details>

### [焦作市四大怀药保护和发展条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c)

索引公布日 2025-08-12，施行日 2025-10-01。

> 第一条　为了加强对四大怀药的保护，传承怀药文化，促进怀药产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](焦作市四大怀药保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明保护四大怀药、传承怀药文化及促进产业高质量发展三项目的。 -/
inductive Purpose where
  | protection | culture | qualityDevelopment | other
def statedPurpose : Purpose → Bool
  | .protection | .culture | .qualityDevelopment => true
  | .other => false
theorem culture_is_purpose : statedPurpose .culture = true := by rfl
example : statedPurpose .qualityDevelopment = true := by decide
example : statedPurpose .other = false := by decide
```

</details>

> 第二条　本市行政区域内四大怀药的保护管理、产业发展和文化传承等活动，适用本条例。
> 本条例所称四大怀药（以下简称怀药），是指本市行政区域内生长的怀山药、怀地黄、怀牛膝、怀菊花。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 地域及事项 · 查看 Lean 形式化](焦作市四大怀药保护和发展条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项。本市行政区域内的怀药保护管理、产业发展和文化传承等活动适用条例。 -/
def appliesToActivity (inCity huaiActivity : Bool) : Bool :=
  inCity && huaiActivity
theorem appliesToActivity_requires_inCity (huaiActivity : Bool) : appliesToActivity false huaiActivity = false := by
  rfl
example : appliesToActivity true true = true := by decide
example : appliesToActivity false true = false := by decide
```

</details>

> 第九条　工业和信息化、科技、农业农村、中医药管理等部门应当按照各自职责，加强对怀药加工的指导和服务，支持怀药生产企业、农民专业合作社、家庭农场、种植户以及从事怀药产地收购、初级加工、销售的生产经营者进行技术改造、设备更新和工艺提升。
> 鼓励和支持怀药生产经营者运用现代科学技术开展怀药提取、饮片炮制等技术研究，开发以怀药为主的药食同源产品和配方中药制剂等，提升精深加工能力和水平，挖掘怀药食药价值。

[第 9 条 · 加工指导与服务 · 查看 Lean 形式化](焦作市四大怀药保护和发展条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加工指导与服务。相关部门依职责对怀药加工提供指导和服务。 -/
def processingGuidanceDuty (withinRemit huaiProcessing : Bool) : Bool :=
  withinRemit && huaiProcessing
theorem processingGuidanceDuty_requires_withinRemit (huaiProcessing : Bool) : processingGuidanceDuty false huaiProcessing = false := by
  rfl
example : processingGuidanceDuty true true = true := by decide
example : processingGuidanceDuty true false = false := by decide
```

</details>

> 第二十条　鼓励金融机构创新金融产品，改善金融服务，加大对怀药产业发展的信贷支持力度。
> 鼓励保险机构创新发展怀药地方特色保险，支持怀药生产经营者参加政策性农业保险或者购买商业保险。

[第 20 条 · 产业信贷 · 查看 Lean 形式化](焦作市四大怀药保护和发展条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业信贷。鼓励金融机构加大对怀药产业发展的信贷支持。 -/
def creditSupportEncouraged (financialInstitution industryCredit : Bool) : Bool :=
  financialInstitution && industryCredit
theorem creditSupportEncouraged_requires_financialInstitution (industryCredit : Bool) : creditSupportEncouraged false industryCredit = false := by
  rfl
example : creditSupportEncouraged true true = true := by decide
example : creditSupportEncouraged false true = false := by decide
```

</details>

> 第二十二条　市、县（市）、区人民政府应当支持高等院校、科研单位、怀药生产企业建立实验室、工程技术研究中心、专家工作站等，促进怀药产业关键技术、产品的研发和科技成果转化。

[第 22 条 · 研发平台支持 · 查看 Lean 形式化](焦作市四大怀药保护和发展条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研发平台支持。市、县（市）、区人民政府应支持规定主体建立研发平台。 -/
def researchPlatformSupport (coveredGovernment coveredApplicant researchPlatform : Bool) : Bool :=
  coveredGovernment && coveredApplicant && researchPlatform
theorem researchPlatformSupport_requires_coveredGovernment (coveredApplicant researchPlatform : Bool) : researchPlatformSupport false coveredApplicant researchPlatform = false := by
  rfl
example : researchPlatformSupport true true true = true := by decide
example : researchPlatformSupport true false true = false := by decide
```

</details>

### [焦作市国土空间规划管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9)

索引公布日 2026-04-16，施行日 2026-04-16。

> 第十四条　相关专项规划应当按照下列规定组织编制、审批：
> （一）生态修复、耕地保护等专项规划，由市、县（市）自然资源和规划主管部门会同有关部门组织编制，报同级人民政府审批；地质灾害防治、矿产资源专项规划编制、审批等程序，按照国家和省有关规定执行；
> （二）交通、能源、水利、农业、通信、市政以及公共服务设施、城市更新、生态环境保护、文物保护、人民防空等特定领域相关专项规划，由市、县（市）相关行业主管部门组织编制，报同级人民政府审批。
> 相关专项规划在编制和审查过程中应当经国土空间规划一致性审查核对，批复后纳入国土空间基础信息平台，涉及空间的主要内容应当纳入详细规划。

[第 14 条 · 专项规划的组织编制、审批及衔接 · 查看 Lean 形式化](焦作市国土空间规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划的组织编制、审批及衔接。生态修复、耕地保护等由自然资源和规划主管部门会同有关部门组织编制，行业专项规划由相关行业主管部门组织编制，两者报同级人民政府审批。地质灾害防治、矿产资源专项规划依国家和省规定。专项规划须经一致性审查，批复后入平台，涉空间主要内容纳入详细规划。 -/
inductive PlanClass where
  | restorationOrFarmland | geologicalDisasterOrMinerals | sectorPlan

inductive Procedure where
  | jointPreparationSameLevelApproval
  | nationalAndProvincialRules
  | sectorPreparationSameLevelApproval
  deriving DecidableEq

def planProcedure : PlanClass → Procedure
  | .restorationOrFarmland => .jointPreparationSameLevelApproval
  | .geologicalDisasterOrMinerals => .nationalAndProvincialRules
  | .sectorPlan => .sectorPreparationSameLevelApproval

def nextSteps (approved majorSpatialContent : Bool) : List String :=
  ["checkConsistency"] ++
    (if approved then ["addToInformationPlatform"] else []) ++
    (if majorSpatialContent then ["includeInDetailedPlan"] else [])

theorem restorationPlanUsesJointPreparation :
    planProcedure .restorationOrFarmland = .jointPreparationSameLevelApproval := rfl

example : planProcedure .sectorPlan ≠ .nationalAndProvincialRules := by decide
example : nextSteps true true = ["checkConsistency", "addToInformationPlatform", "includeInDetailedPlan"] := rfl
example : "addToInformationPlatform" ∉ nextSteps false true := by decide
```

</details>

### [焦作市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b)

按索引 2025-04-18 公布版本，2025-04-18 施行。

> 第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](焦作市地方立法条例.lean#L13)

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

### [焦作市城乡社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe)

索引公布日 2024-08-15，施行日 2024-10-01。

> 第十二条　市、县（市）、区人民政府应当加强城乡社区信息化建设，构建党建宣传、社会保障、矛盾化解、便民服务、治安防控、应急管理等为一体的数字化综合信息服务平台，实现信息共享，提高城乡社区治理信息化水平。

[第 12 条 · 市、县（市）、区人民政府的社区信息化建设义务 · 查看 Lean 形式化](焦作市城乡社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市）、区人民政府的社区信息化建设义务。各级列明政府承担建设数字化综合信息服务平台和实现信息共享的义务，模型覆盖义务主体和一般目标。 -/
inductive Actor where
  | municipality | countyLevelGovernment | district | community

def digitizationDuties : Actor → List String
  | .municipality | .countyLevelGovernment | .district => ["buildIntegratedPlatform", "enableInformationSharing"]
  | .community => []

theorem districtHasBothDigitizationDuties :
    digitizationDuties .district = ["buildIntegratedPlatform", "enableInformationSharing"] := rfl

example : "enableInformationSharing" ∈ digitizationDuties .countyLevelGovernment := by decide
example : "buildIntegratedPlatform" ∉ digitizationDuties .community := by decide
```

</details>

### [焦作市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](焦作市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。列举城市市容和环境卫生管理四项原则。 -/
inductive Principle where
  | unifiedLeadership | tieredResponsibility | territorialManagement | participation | other
def managementPrinciple : Principle → Bool
  | .other => false
  | _ => true
theorem tiered_responsibility_principle : managementPrinciple .tieredResponsibility = true := by rfl
example : managementPrinciple .territorialManagement = true := by decide
example : managementPrinciple .other = false := by decide
```

</details>

> 第十一条　责任主体应当履行下列责任：
> （一）保持城市市容整洁和环境卫生清洁。对责任区内发生的违规摆摊、堆放、搭建、开挖、挂晒、刻画、张贴、设置广告牌匾，随地吐痰、便溺，随意丢弃废弃物，随意倾倒污水、泔水等损害城市市容和环境卫生的行为，应当予以劝阻，对不听劝阻的，应当及时向市容环境卫生行政主管部门报告；
> （二）按照规定设置环境卫生设施，并保持其整洁、完好；
> （三）遇有降雪、结冰、积水等，应当及时清除；
> （四）市容环境卫生行政主管部门依法确定的其他责任。

[第 11 条 · 劝阻后的报告 · 查看 Lean 形式化](焦作市城市市容和环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻后的报告。责任主体应及时报告责任区内损害市容环境卫生且不听劝阻的行为。 -/
def reportAfterWarning (coveredViolation inResponsibleArea warningIgnored : Bool) : Bool :=
  coveredViolation && inResponsibleArea && warningIgnored
theorem reportAfterWarning_requires_coveredViolation (inResponsibleArea warningIgnored : Bool) : reportAfterWarning false inResponsibleArea warningIgnored = false := by
  rfl
example : reportAfterWarning true true true = true := by decide
example : reportAfterWarning true true false = false := by decide
```

</details>

> 第十九条　市、县（市）自然资源和规划部门应当会同市容环境卫生、公安机关交通管理等部门，根据国土空间总体规划，结合停车需求状况，编制停车设施专项规划，报同级人民政府批准后实施。

[第 19 条 · 停车设施专项规划实施 · 查看 Lean 形式化](焦作市城市市容和环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施专项规划实施。停车设施专项规划报同级人民政府批准后实施。 -/
def parkingPlanImplementation (sameLevelApproval parkingFacilitySpecialPlan : Bool) : Bool :=
  sameLevelApproval && parkingFacilitySpecialPlan
theorem parkingPlanImplementation_requires_sameLevelApproval (parkingFacilitySpecialPlan : Bool) : parkingPlanImplementation false parkingFacilitySpecialPlan = false := by
  rfl
example : parkingPlanImplementation true true = true := by decide
example : parkingPlanImplementation false true = false := by decide
```

</details>

> 第三十七条　工业垃圾、医疗卫生垃圾及其他废弃的易燃、易爆、剧毒、放射性物品，应当按照国家有关规定处置，不得混入生活垃圾收集站和垃圾消纳场所。

[第 37 条 · 分类收集禁令 · 查看 Lean 形式化](焦作市城市市容和环境卫生管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类收集禁令。工业垃圾不得混入生活垃圾收集站和垃圾消纳场所。 -/
def industrialWasteMixingProhibited (industrialWaste domesticWasteSite : Bool) : Bool :=
  industrialWaste && domesticWasteSite
theorem industrialWasteMixingProhibited_requires_industrialWaste (domesticWasteSite : Bool) : industrialWasteMixingProhibited false domesticWasteSite = false := by
  rfl
example : industrialWasteMixingProhibited true true = true := by decide
example : industrialWasteMixingProhibited true false = false := by decide
```

</details>

### [焦作市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十九条　市、县（市、区）人民政府应当优化路网布局，优先发展公共交通，加强城市步行和自行车交通系统建设，引导公众低碳、环保出行。
> 公安机关交通管理部门应当加强智能交通管理系统建设，科学设置道路交通信号，加强道路交通管理，提高通行效率，减少机动车因怠速或者低速行驶造成的大气污染物排放。

[第 19 条 · 地方政府的低碳交通职责 · 查看 Lean 形式化](焦作市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府的低碳交通职责。地方政府应优化路网布局、优先发展公共交通、加强城市步行和自行车交通系统建设，并引导低碳环保出行。 -/
def lowCarbonTransportDutiesMet (network transit walking cycling guidance : Bool) : Bool :=
  network && transit && walking && cycling && guidance

theorem walkingNetworkAloneInsufficient (network transit guidance : Bool) :
    lowCarbonTransportDutiesMet network transit true false guidance = false := by
  simp [lowCarbonTransportDutiesMet]

example : lowCarbonTransportDutiesMet true true true true true = true := by decide
example : lowCarbonTransportDutiesMet true false true true true = false := by decide
```

</details>

> 第二十二条　市人民政府可以划定禁止或者限制重型柴油车通行的区域。
> 确因需要在禁止或者限制通行的路段行驶的农副产品运输、物流配送、建筑工程、油品配送、市容环卫等符合环保要求的车辆，应当到公安机关交通管理部门办理通行手续，并按照指定的时间、路线行驶。

[第 22 条 · 重型柴油车禁限行路段的必要通行手续 · 查看 Lean 形式化](焦作市大气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重型柴油车禁限行路段的必要通行手续。对确有必要在禁限行路段行驶的符合环保要求车辆，核对办理通行手续及按指定时间、路线行驶。假设用途属于条款涵盖的运输或作业。 -/
def restrictedRoadRequirementsMet (restricted necessary environmental paperwork assignedTime assignedRoute : Bool) : Bool :=
  !(restricted && necessary && environmental) || (paperwork && assignedTime && assignedRoute)

theorem restrictedRoadRequiresAssignedRoute :
    restrictedRoadRequirementsMet true true true true true false = false := by
  decide

example : restrictedRoadRequirementsMet true true true true true true = true := by decide
example : restrictedRoadRequirementsMet true true true false true true = false := by decide
```

</details>

### [焦作市大沙河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十八条　市、沿河县（区）农业农村部门和其他有关部门应当采取措施，推广植物病虫害综合防治和测土配方施肥技术以及高效低毒低残留农药，完善农药风险评估技术标准体系，加强农药监督管理，控制化肥和农药的过量使用，降低农业面源污染。

[第 28 条 · 农业面源污染治理的部门职责 · 查看 Lean 形式化](焦作市大沙河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业面源污染治理的部门职责。市及沿河县区农业农村部门和其他有关部门采取措施，落实推广、完善标准、监督管理和控制过量使用等职责，以降低农业面源污染 -/
inductive AgriculturalAgency where
  | cityRuralAffairs | riversideCountyOrDistrictRuralAffairs | otherRelevant | outsideScope

structure AgriculturalPollutionMeasures where
  integratedPlantPestManagementPromotion : Bool
  soilTestBasedFertilizationPromotion : Bool
  efficientLowToxicityLowResiduePesticidePromotion : Bool
  pesticideRiskAssessmentStandardsImprovement : Bool
  pesticideOversight : Bool
  excessiveFertilizerUseControl : Bool
  excessivePesticideUseControl : Bool

def hasRequiredAgriculturalMeasures (agency : AgriculturalAgency)
    (measures : AgriculturalPollutionMeasures) : Bool :=
  match agency with
  | .outsideScope => false
  | .cityRuralAffairs | .riversideCountyOrDistrictRuralAffairs | .otherRelevant =>
      measures.integratedPlantPestManagementPromotion &&
      measures.soilTestBasedFertilizationPromotion &&
      measures.efficientLowToxicityLowResiduePesticidePromotion &&
      measures.pesticideRiskAssessmentStandardsImprovement &&
      measures.pesticideOversight && measures.excessiveFertilizerUseControl &&
      measures.excessivePesticideUseControl

theorem coveredAgencyNeedsPesticideOversight (agency : AgriculturalAgency)
    (measures : AgriculturalPollutionMeasures)
    (covered : hasRequiredAgriculturalMeasures agency measures = true) :
    measures.pesticideOversight = true := by
  cases agency <;> simp [hasRequiredAgriculturalMeasures, Bool.and_eq_true] at covered
  all_goals exact covered.1.1.2

example : hasRequiredAgriculturalMeasures .otherRelevant
    ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : hasRequiredAgriculturalMeasures .riversideCountyOrDistrictRuralAffairs
    ⟨true, true, true, true, false, true, true⟩ = false := by decide
```

</details>

### [焦作市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623)

索引公布日 2022-08-18，施行日 2022-10-01。

> 第十三条　经营者应当文明经营，自觉遵守下列行为：
> （一）诚信经营，不得欺诈、诱导或者强制消费；
> （二）不得违规占用城市公共场所摆摊经营、兜售物品；
> （三）不得泄漏或者不正当使用在经营活动中知悉的商业秘密和个人信息；
> （四）营运车辆、宾馆、餐饮经营者不得在火车站、汽车站出站口或者景区招揽客人；
> （五）法律、法规的其他规定。

[第 13 条 · 特定行业经营者在所列场所招揽客人 · 查看 Lean 形式化](焦作市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定行业经营者在所列场所招揽客人。营运车辆、宾馆或餐饮经营者不得在火车站或汽车站出站口或者景区招揽客人。 -/
def prohibitedSolicitation (transport hotel restaurant railExit coachExit scenic solicits : Bool) : Bool :=
  (transport || hotel || restaurant) && (railExit || coachExit || scenic) && solicits

theorem restaurantSolicitationAtCoachExitProhibited (transport hotel railExit scenic : Bool) :
    prohibitedSolicitation transport hotel true railExit true scenic true = true := by
  simp [prohibitedSolicitation]

example : prohibitedSolicitation false true false false false true true = true := by decide
example : prohibitedSolicitation false true false false false false true = false := by decide
```

</details>

> 第十八条　遇自然灾害、事故灾难等突发事件，服从现场指挥，配合应急处置，有序疏散，不聚集、不围观；不得编造、传播有关突发事件事态发展或者应急处置工作的虚假信息。
> 鼓励单位、个人开展应急救护、逃生避险知识和技能宣传教育活动，提高公民预防、避险、自救、互救和减灾能力。

[第 18 条 · 两款 · 查看 Lean 形式化](焦作市文明行为促进条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款。突发事件时服从现场指挥、配合应急处置、有序疏散，不聚集、不围观，并不得编造或传播有关事态发展或应急处置工作的虚假信息。 鼓励单位和个人开展应急救护、逃生避险知识与技能的宣传教育，以提高公民预防、避险、自救、互救和减灾能力。 -/
def emergencyConduct (emergency : Bool) ( obeyCommand : Bool) ( cooperate : Bool) ( evacuateOrderly : Bool) ( avoidGathering : Bool) ( avoidWatching : Bool) ( avoidFabrication : Bool) ( avoidDissemination : Bool) : Bool :=
  !emergency || (obeyCommand && cooperate && evacuateOrderly && avoidGathering && avoidWatching && avoidFabrication && avoidDissemination)

theorem emergencyConduct_when_applicable ( obeyCommand : Bool) ( cooperate : Bool) ( evacuateOrderly : Bool) ( avoidGathering : Bool) ( avoidWatching : Bool) ( avoidFabrication : Bool) ( avoidDissemination : Bool) :
    emergencyConduct true obeyCommand cooperate evacuateOrderly avoidGathering avoidWatching avoidFabrication avoidDissemination = true ↔ obeyCommand = true ∧ cooperate = true ∧ evacuateOrderly = true ∧ avoidGathering = true ∧ avoidWatching = true ∧ avoidFabrication = true ∧ avoidDissemination = true := by
  simp [emergencyConduct, Bool.and_eq_true, and_assoc]

example : emergencyConduct true true true true true true true true = true := by decide
example : emergencyConduct true true true true true true true false = false := by decide
example : emergencyConduct false true true true true true true false = true := by decide

inductive emergencyEducationActor where
  | unit
  | individual
  | other

inductive emergencyEducationActivity where
  | firstAidEducation
  | escapeAndRiskEducation
  | other

def emergencyEducation (emergencyeducationActor : emergencyEducationActor) (activity : emergencyEducationActivity) : Bool :=
  match emergencyeducationActor, activity with
  | .unit, .firstAidEducation => true
  | .unit, .escapeAndRiskEducation => true
  | .individual, .firstAidEducation => true
  | .individual, .escapeAndRiskEducation => true
  | _, _ => false

theorem emergencyEducation_matching_actor_needed (activity : emergencyEducationActivity) :
    emergencyEducation .other activity = false := by
  cases activity <;> rfl

example : emergencyEducation .unit .firstAidEducation = true := by decide
example : emergencyEducation .unit .other = false := by decide
```

</details>

> 第十九条　鼓励单位、个人开展爱国主义、革命传统教育和拥军优属等活动，营造爱护红色文化遗存、尊崇革命英雄人物、传承红色基因的社会氛围，弘扬"特别能战斗"精神。
> 挖掘和利用农业农耕文化、治黄兴水文化、历史名人文化、太极功夫文化等特色资源，依托焦作山水，打造高能级文旅。

[第 19 条 · 第一款及第二款的文旅发展方向 · 查看 Lean 形式化](焦作市文明行为促进条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第二款的文旅发展方向。鼓励单位和个人开展爱国主义、革命传统教育和拥军优属等活动，营造爱护红色文化遗存、尊崇革命英雄、传承红色基因的社会氛围，弘扬特别能战斗精神。第二款列出特色资源挖掘利用、依托焦作山水及文旅发展方向。 -/
inductive patrioticActivityActor where
  | unit
  | individual
  | other

inductive patrioticActivityActivity where
  | patriotismEducation
  | revolutionaryTraditionEducation
  | supportMilitaryFamilies
  | other

def patrioticActivity (patrioticactivityActor : patrioticActivityActor) (activity : patrioticActivityActivity) : Bool :=
  match patrioticactivityActor, activity with
  | .unit, .patriotismEducation => true
  | .unit, .revolutionaryTraditionEducation => true
  | .unit, .supportMilitaryFamilies => true
  | .individual, .patriotismEducation => true
  | .individual, .revolutionaryTraditionEducation => true
  | .individual, .supportMilitaryFamilies => true
  | _, _ => false

theorem patrioticActivity_matching_actor_needed (activity : patrioticActivityActivity) :
    patrioticActivity .other activity = false := by
  cases activity <;> rfl

example : patrioticActivity .unit .patriotismEducation = true := by decide
example : patrioticActivity .unit .other = false := by decide

def culturalTourismDirection (developLocalResources useLocalLandscapes buildCulturalTourism : Bool) : Bool :=
  developLocalResources && useLocalLandscapes && buildCulturalTourism

theorem direction_requires_local_resources (landscapes tourism : Bool) :
    culturalTourismDirection false landscapes tourism = false := rfl

example : culturalTourismDirection true true true = true := by decide
example : culturalTourismDirection true false true = false := by decide
```

</details>

> 第二十三条　新闻媒体应当积极宣传文明行为规范，刊播公益广告，报道先进典型，曝光不文明行为，营造全社会自觉践行文明行为的氛围。
> 公交站亭、公共汽车和建设工地围挡等载体应当按照规定发布公益广告，宣传促进文明行为。
> 鼓励单位和个人创作、传播有益于文明行为促进的文学艺术、自然科学和社会科学等作品，普及文明行为规范。

[第 23 条 · 列举载体的公益广告发布义务 · 查看 Lean 形式化](焦作市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举载体的公益广告发布义务。公交站亭、公共汽车和建设工地围挡应当按照规定发布公益广告。 -/
def carrierRequiresPublicServiceAds (busShelter bus constructionHoarding : Bool) : Bool :=
  busShelter || bus || constructionHoarding

theorem constructionHoardingRequiresPublicServiceAds (busShelter bus : Bool) :
    carrierRequiresPublicServiceAds busShelter bus true = true := by
  simp [carrierRequiresPublicServiceAds]

example : carrierRequiresPublicServiceAds true false false = true := by decide
example : carrierRequiresPublicServiceAds false false false = false := by decide
```

</details>

### [焦作市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
> 对危险废物、医疗废物、废弃电器电子产品、建筑垃圾等固体废物的管理，法律、法规已有规定的，从其规定。

[第 3 条 · 生活垃圾定义 · 查看 Lean 形式化](焦作市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾定义。固体废物由日常生活或其服务活动产生，或依法视为生活垃圾时，属于本条例所称生活垃圾。 -/
def domesticWaste (solidWaste dailyOrigin deemedByLaw : Bool) : Bool :=
  solidWaste && (dailyOrigin || deemedByLaw)
theorem domesticWaste_requires_solidWaste (dailyOrigin deemedByLaw : Bool) : domesticWaste false dailyOrigin deemedByLaw = false := by
  rfl
example : domesticWaste true false true = true := by decide
example : domesticWaste true false false = false := by decide
```

</details>

> 第四条　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，实现生活垃圾减量化、资源化、无害化处理。

[第 4 条 · 分类原则 · 查看 Lean 形式化](焦作市生活垃圾分类管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类原则。列举政府推动、全民参与、城乡统筹、因地制宜和简便易行五项原则。 -/
inductive Principle where
  | government | participation | urbanRuralCoordination | localAdaptation | simplicity | other
def sortingPrinciple : Principle → Bool
  | .other => false
  | _ => true
theorem local_adaptation_principle : sortingPrinciple .localAdaptation = true := by rfl
example : sortingPrinciple .simplicity = true := by decide
example : sortingPrinciple .other = false := by decide
```

</details>

> 第十九条　生活垃圾按照以下标准分类：
> （一）可回收物，指适宜回收和资源化利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）有害垃圾，指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括灯管、家用化学品、电池等；
> （三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等；
> （四）其他垃圾，指除可回收物、有害垃圾、厨余垃圾之外的生活垃圾。

[第 19 条 · 四类垃圾分类 · 查看 Lean 形式化](焦作市生活垃圾分类管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类垃圾分类。对已判断所属法定类别的垃圾确定类别，前三类以外归为其他垃圾。 -/
inductive WasteClass where
  | recyclable | hazardous | kitchen | other
  deriving DecidableEq
def wasteClass (recyclable hazardous kitchen : Bool) : Option WasteClass :=
  match recyclable, hazardous, kitchen with
  | true, false, false => some .recyclable
  | false, true, false => some .hazardous
  | false, false, true => some .kitchen
  | false, false, false => some .other
  | _, _, _ => none
theorem remaining_waste_is_other : wasteClass false false false = some .other := by rfl
example : wasteClass false false true = some .kitchen := by decide
example : wasteClass true false false ≠ some .other := by decide
example : wasteClass true true false = none := by decide
```

</details>

> 第三十二条　生活垃圾应当按照下列规定分类处理：
> （一）可回收物由再生资源回收利用企业进行回收利用；
> （二）有害垃圾采取无害化方式处理，其中属于危险废物的，由取得危险废物经营许可的单位进行无害化处理；
> （三）厨余垃圾由具备相应资质条件的单位进行资源化、无害化处理；
> （四）其他垃圾由生活垃圾处理企业采取焚烧发电、供热等资源化利用的方式处理，或者由生活垃圾填埋场所进行填埋处理。

[第 32 条 · 可回收物处理主体 · 查看 Lean 形式化](焦作市生活垃圾分类管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可回收物处理主体。可回收物由再生资源回收利用企业回收利用。 -/
def recyclingActorMatches (recyclable resourceRecoveryEnterprise : Bool) : Bool :=
  recyclable && resourceRecoveryEnterprise
theorem recyclingActorMatches_requires_recyclable (resourceRecoveryEnterprise : Bool) : recyclingActorMatches false resourceRecoveryEnterprise = false := by
  rfl
example : recyclingActorMatches true true = true := by decide
example : recyclingActorMatches true false = false := by decide
```

</details>

> 第四十九条　任何单位和个人有权对违反生活垃圾分类管理规定的行为进行举报、投诉，有关部门应当按照规定及时处理。

[第 49 条 · 举报投诉处理 · 查看 Lean 形式化](焦作市生活垃圾分类管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉处理。有关部门应按规定及时处理违反生活垃圾分类管理规定行为的举报或投诉。 -/
def timelyComplaintHandling (coveredViolation reportedOrComplained relevantDepartment : Bool) : Bool :=
  coveredViolation && reportedOrComplained && relevantDepartment
theorem timelyComplaintHandling_requires_coveredViolation (reportedOrComplained relevantDepartment : Bool) : timelyComplaintHandling false reportedOrComplained relevantDepartment = false := by
  rfl
example : timelyComplaintHandling true true true = true := by decide
example : timelyComplaintHandling true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [焦作市中小学校幼儿园安全条例](原文/焦作市中小学校幼儿园安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [5](焦作市中小学校幼儿园安全条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 分项义务](条文补录301.lean#L31) · [第 9 条 · 分项义务](条文补录301.lean#L53) · [第 10 条 · 分项义务](条文补录301.lean#L74) · [第 11 条 · 分项义务](条文补录301.lean#L93) · [12](焦作市中小学校幼儿园安全条例.lean#L44) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 组织职责核对](条文补录2801.lean#L13) · [第 17 条 · 并列两项任务](条文补录1101.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L24) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 义务](行为规范001.lean#L28) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 义务](行为规范001.lean#L32) · [第 26 条 · 义务](行为规范001.lean#L36) · [第 27 条 · 义务](行为规范001.lean#L40) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 29 条 · 义务](行为规范001.lean#L44) · [第 30 条 · 义务](行为规范001.lean#L48) · [第 31 条 · 分句条件义务](条文补录601.lean#L27) · [第 32 条 · 义务](行为规范001.lean#L52) · [第 33 条 · 及时办理](条文补录1201.lean#L13) · [第 34 条 · 义务](行为规范001.lean#L56) · [第 35 条 · 义务](行为规范001.lean#L60) · [第 36 条 · 可选办理方式](条文补录3101.lean#L12) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 38 条 · 普遍禁止](条文补录701.lean#L27) · [第 39 条 · 清单义务适用](条文补录2001.lean#L13) · [第 40 条 · 并列依据核对](条文补录2301.lean#L12) · [第 41 条 · 法律法规转致](条文补录1001.lean#L13) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 43 条 · 限期指令核对](条文补录2601.lean#L12) · [第 44 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 45 条 · 何时开始施行](条文补录001.lean#L14) |
| [焦作市中小学校幼儿园规划建设条例](原文/焦作市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L111) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 并列义务](条文补录401.lean#L28) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 并列行为核对](条文补录2301.lean#L26) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 分项义务](条文补录301.lean#L128) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 禁止](行为规范001.lean#L67) · [第 11 条 · 义务](行为规范001.lean#L71) · [第 12 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 13 条 · 义务](行为规范001.lean#L75) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 16 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 17 条 · 事前禁令分支核对](条文补录3701.lean#L12) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 直接负责事项](条文补录801.lean#L26) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [22](焦作市中小学校幼儿园规划建设条例.lean#L45) · [第 23 条 · 禁止行为](条文补录001.lean#L27) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 26 条 · 分句条件义务](条文补录601.lean#L66) · [第 27 条 · 书面方式](条文补录1201.lean#L26) · [第 28 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L79) · [第 30 条 · 义务](行为规范001.lean#L83) · [第 31 条 · 期限余量](数值规则.lean#L11) · [第 32 条 · 法律法规转致](条文补录1001.lean#L39) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 36 条 · 限期指令核对](条文补录2601.lean#L26) · [第 37 条 · 同版引条前件](条文补录10201.lean#L12) · [38](焦作市中小学校幼儿园规划建设条例.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L45) |
| [焦作市全域旅游促进条例](原文/焦作市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L149) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 义务](行为规范001.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L94) · [第 7 条 · 会同办理](条文补录1201.lean#L39) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 11 条 · 支持事项](条文补录1501.lean#L26) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 13 条 · 并列四项任务](条文补录1101.lean#L26) · [第 14 条 · 规划方案核对](条文补录1401.lean#L26) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 并列三项任务](条文补录1101.lean#L39) · [第 17 条 · 加强工作](条文补录1701.lean#L12) · [第 18 条 · 并列两项任务](条文补录1101.lean#L52) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [20](焦作市全域旅游促进条例.lean#L51) · [21](焦作市全域旅游促进条例.lean#L67) · [22](焦作市全域旅游促进条例.lean#L89) · [第 23 条 · 加强工作](条文补录1701.lean#L25) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [26](焦作市全域旅游促进条例.lean#L105) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L27) · [28](焦作市全域旅游促进条例.lean#L121) · [第 29 条 · 并列两项任务](条文补录1101.lean#L65) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 层级履行核对](条文补录4701.lean#L43) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [33](焦作市全域旅游促进条例.lean#L11) · [34](焦作市全域旅游促进条例.lean#L26) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 39 条 · 并列四项任务](条文补录1101.lean#L78) · [40](焦作市全域旅游促进条例.lean#L137) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 46 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 47 条 · 并列三项任务](条文补录1101.lean#L91) · [第 48 条 · 并列三项任务](条文补录1101.lean#L104) · [第 49 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 51 条 · 会同办理](条文补录1201.lean#L65) · [第 52 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 55 条 · 并列三项任务](条文补录1101.lean#L117) · [第 56 条 · 加强工作](条文补录1701.lean#L38) · [第 57 条 · 组织实施事项](条文补录1701.lean#L51) · [第 58 条 · 义务](行为规范001.lean#L98) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 60 条 · 并列两项任务](条文补录1101.lean#L130) · [第 61 条 · 禁止行为](条文补录001.lean#L58) · [第 62 条 · 法律法规转致](条文补录1001.lean#L52) · [第 63 条 · 罚款区间](数值规则.lean#L24) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 65 条 · 何时开始施行](条文补录001.lean#L75) |
| [焦作市养老服务促进条例](原文/焦作市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域边界与适用事项比对](条文补录14804.lean#L11) · [第 3 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 4 条 · 机构身份与职责记录](条文补录14802.lean#L28) · [第 5 条 · 鼓励事项](条文补录1501.lean#L138) · [6](焦作市养老服务促进条例.lean#L11) · [第 7 条 · 分句条件义务](条文补录601.lean#L131) · [第 8 条 · 层级履行核对](条文补录4701.lean#L58) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14802.lean#L46) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 12 条 · 支持事项](条文补录1501.lean#L152) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 16 条 · 鼓励事项](条文补录1501.lean#L166) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 19 条 · 义务](行为规范001.lean#L112) · [20](焦作市养老服务促进条例.lean#L52) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 义务](行为规范001.lean#L116) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 24 条 · 会同办理](条文补录1201.lean#L91) · [第 25 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [27](焦作市养老服务促进条例.lean#L27) · [第 28 条 · 义务](行为规范001.lean#L120) · [第 29 条 · 并列五项任务](条文补录1101.lean#L143) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 34 条 · 法律法规转致](条文补录1001.lean#L91) · [第 35 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 36 条 · 何时开始施行](条文补录001.lean#L140) |
| [焦作市农村公路交通安全设施管理条例](原文/焦作市农村公路交通安全设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L167) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L127) · [5](焦作市农村公路交通安全设施管理条例.lean#L11) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 7 条 · 规定要求核对](条文补录1401.lean#L104) · [第 8 条 · 提前量](条文补录101.lean#L13) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 11 条 · 周期办理](条文补录1201.lean#L104) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 禁止行为](条文补录001.lean#L153) · [14](焦作市农村公路交通安全设施管理条例.lean#L35) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 17 条 · 罚款区间](条文补录001.lean#L171) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 19 条 · 法律法规转致](条文补录1001.lean#L104) · [20](施行日期.lean#L1) |
| [焦作市北山生态环境保护条例](原文/焦作市北山生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](焦作市北山生态环境保护条例.lean#L11) · [3](焦作市北山生态环境保护条例.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L134) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 明示途径核对](条文补录2701.lean#L51) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L138) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 14 条 · 义务](行为规范001.lean#L142) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L146) · [第 17 条 · 规划方案核对](条文补录1401.lean#L117) · [第 18 条 · 并列两项任务](条文补录1101.lean#L156) · [第 19 条 · 并列两项任务](条文补录1101.lean#L169) · [20](焦作市北山生态环境保护条例.lean#L40) · [第 21 条 · 并列三项任务](条文补录1101.lean#L182) · [第 22 条 · 并列义务](条文补录401.lean#L54) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 24 条 · 规划方案核对](条文补录1401.lean#L130) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 26 条 · 禁止行为](条文补录001.lean#L184) · [27](焦作市北山生态环境保护条例.lean#L52) · [第 28 条 · 分项义务](条文补录301.lean#L185) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 32 条 · 加强工作](条文补录1701.lean#L64) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 34 条 · 规定要求核对](条文补录1401.lean#L143) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 37 条 · 公示公开要求](条文补录2401.lean#L11) · [第 38 条 · 周期办理](条文补录1201.lean#L117) · [第 39 条 · 法律法规转致](条文补录1001.lean#L117) · [第 40 条 · 罚款区间](条文补录001.lean#L206) · [第 41 条 · 罚款区间](数值规则.lean#L52) · [第 42 条 · 罚款区间](条文补录001.lean#L219) · [第 43 条 · 罚款区间](条文补录001.lean#L234) · [44](焦作市北山生态环境保护条例.lean#L66) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 46 条 · 何时开始施行](条文补录14201.lean#L14) |
| [焦作市四大怀药保护和发展条例](原文/焦作市四大怀药保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c) | 30 | [1](焦作市四大怀药保护和发展条例.lean#L11) · [2](焦作市四大怀药保护和发展条例.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L153) · [第 7 条 · 加强工作](条文补录1701.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L157) · [9](焦作市四大怀药保护和发展条例.lean#L39) · [第 10 条 · 并列四项任务](条文补录1101.lean#L195) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L144) · [第 12 条 · 义务](行为规范001.lean#L161) · [第 13 条 · 义务](行为规范001.lean#L165) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 15 条 · 鼓励事项](条文补录1501.lean#L194) · [第 16 条 · 并列义务](条文补录401.lean#L67) · [第 17 条 · 普遍禁止](条文补录701.lean#L66) · [第 18 条 · 禁止行为](条文补录001.lean#L248) · [第 19 条 · 加强工作](条文补录1701.lean#L103) · [20](焦作市四大怀药保护和发展条例.lean#L52) · [第 21 条 · 并列四项任务](条文补录1101.lean#L208) · [22](焦作市四大怀药保护和发展条例.lean#L65) · [第 23 条 · 加强工作](条文补录1701.lean#L116) · [第 24 条 · 义务](行为规范001.lean#L169) · [第 25 条 · 加强工作](条文补录1701.lean#L129) · [第 26 条 · 主体权利行使](条文补录901.lean#L25) · [第 27 条 · 并列三项任务](条文补录1101.lean#L221) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 29 条 · 法律法规转致](条文补录1001.lean#L143) · [第 30 条 · 何时开始施行](条文补录001.lean#L264) |
| [焦作市国土空间规划管理条例](原文/焦作市国土空间规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 4 条 · 并列三项任务](条文补录1101.lean#L234) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 普遍义务](条文补录701.lean#L79) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 及时办理](条文补录1201.lean#L130) · [第 10 条 · 规定要求核对](条文补录1401.lean#L156) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [14](焦作市国土空间规划管理条例.lean#L11) · [第 15 条 · 加强工作](条文补录1701.lean#L142) · [第 16 条 · 日数余量](条文补录001.lean#L277) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 18 条 · 阶段禁止](条文补录501.lean#L15) · [第 19 条 · 分项义务](条文补录301.lean#L203) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 21 条 · 规划方案核对](条文补录1401.lean#L169) · [第 22 条 · 加强工作](条文补录1701.lean#L155) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 24 条 · 层级履行核对](条文补录4701.lean#L73) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 29 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 30 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 31 条 · 并列原则核对](条文补录1401.lean#L182) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L93) · [第 35 条 · 工作日数余量](条文补录001.lean#L292) · [第 36 条 · 期限余量](数值规则.lean#L65) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 39 条 · 加强工作](条文补录1701.lean#L168) · [第 40 条 · 并列义务](条文补录401.lean#L106) · [第 41 条 · 法律法规转致](条文补录1001.lean#L156) · [第 42 条 · 责令事项核对](条文补录2601.lean#L40) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 45 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 46 条 · 何时开始施行](条文补录14201.lean#L28) |
| [焦作市地方立法条例](原文/焦作市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L247) · [第 8 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 9 条 · 按项核对地方立法事项](条文补录9301.lean#L80) · [第 10 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 义务](行为规范001.lean#L176) · [第 13 条 · 明示途径核对](条文补录2701.lean#L77) · [第 14 条 · 义务](行为规范001.lean#L180) · [第 15 条 · 制定编制主体](条文补录2201.lean#L25) · [第 16 条 · 办理程度核对](条文补录2501.lean#L52) · [第 17 条 · 职责分工事项](条文补录801.lean#L131) · [第 18 条 · 义务](行为规范001.lean#L184) · [第 19 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 20 条 · 期间履责分支核对](条文补录3701.lean#L40) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 29 条 · 派员职责核对](条文补录2801.lean#L65) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 33 条 · 过半数](条文补录101.lean#L24) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L132) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 40 条 · 派员职责核对](条文补录2801.lean#L91) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 42 条 · 阶段义务](条文补录501.lean#L41) · [第 43 条 · 报告报送要求](条文补录2401.lean#L37) · [44](焦作市地方立法条例.lean#L13) · [第 45 条 · 及时办理](条文补录1201.lean#L143) · [第 46 条 · 过半数](条文补录101.lean#L37) · [第 47 条 · 可选办理方式](条文补录3101.lean#L54) · [第 48 条 · 可选决策程序](条文补录3101.lean#L68) · [第 49 条 · 附件内容核对](条文补录3001.lean#L12) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 51 条 · 及时办理](条文补录1201.lean#L156) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 53 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [第 55 条 · 条件义务](条文补录401.lean#L145) · [第 56 条 · 并列两项任务](条文补录1101.lean#L260) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 58 条 · 加强工作](条文补录1701.lean#L181) · [第 59 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 60 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 61 条 · 决定审批主体](条文补录2201.lean#L38) · [第 62 条 · 过半数](条文补录101.lean#L52) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 65 条 · 日数余量](条文补录001.lean#L306) · [第 66 条 · 主体权利行使](条文补录901.lean#L51) · [第 67 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 68 条 · 何时开始施行](条文补录14201.lean#L42) |
| [焦作市城乡社区治理促进条例](原文/焦作市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L222) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 鼓励事项](条文补录1501.lean#L222) · [第 11 条 · 并列两项任务](条文补录1101.lean#L273) · [12](焦作市城乡社区治理促进条例.lean#L11) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 16 条 · 组织职责核对](条文补录2801.lean#L117) · [第 17 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 21 条 · 指导职责核对](条文补录2801.lean#L130) · [第 22 条 · 首项明确行为的履行义务](条文补录21001.lean#L11) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 25 条 · 推进职责核对](条文补录2801.lean#L143) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 27 条 · 村居委员会职责](条文补录701.lean#L131) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 30 条 · 并列三项任务](条文补录1101.lean#L286) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 32 条 · 并列三项任务](条文补录1101.lean#L299) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 34 条 · 条件义务](条文补录401.lean#L158) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 36 条 · 加强工作](条文补录1701.lean#L194) · [第 37 条 · 法律法规转致](条文补录1001.lean#L169) · [第 38 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 40 条 · 何时开始施行](条文补录001.lean#L319) |
| [焦作市城市市容和环境卫生管理条例](原文/焦作市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](焦作市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 加强工作](条文补录1701.lean#L220) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 9 条 · 直接负责事项](条文补录801.lean#L176) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [11](焦作市城市市容和环境卫生管理条例.lean#L25) · [第 12 条 · 标准规范核对](条文补录1401.lean#L195) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 及时办理](条文补录1201.lean#L169) · [第 16 条 · 禁止行为](条文补录001.lean#L332) · [第 17 条 · 立即办理](条文补录1201.lean#L182) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L54) · [19](焦作市城市市容和环境卫生管理条例.lean#L41) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 23 条 · 禁止行为](条文补录001.lean#L348) · [第 24 条 · 条件义务](条文补录401.lean#L171) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 27 条 · 编制文件](条文补录1601.lean#L181) · [第 28 条 · 编制文件](条文补录1601.lean#L194) · [第 29 条 · 阶段义务](条文补录501.lean#L54) · [第 30 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 31 条 · 制定编制主体](条文补录2201.lean#L64) · [第 32 条 · 并列两项任务](条文补录1101.lean#L312) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 34 条 · 制定编制主体](条文补录2201.lean#L77) · [第 35 条 · 明示途径核对](条文补录2701.lean#L90) · [第 36 条 · 履行时间限定核对](条文补录6201.lean#L26) · [37](焦作市城市市容和环境卫生管理条例.lean#L53) · [第 38 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 39 条 · 并列行为核对](条文补录2301.lean#L82) · [第 40 条 · 禁止行为](条文补录001.lean#L364) · [第 41 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 43 条 · 罚款区间](条文补录001.lean#L383) · [第 44 条 · 罚款区间](条文补录001.lean#L399) · [第 45 条 · 罚款区间](条文补录001.lean#L418) · [第 46 条 · 罚款区间](条文补录001.lean#L431) · [第 47 条 · 罚款区间](条文补录001.lean#L445) · [第 48 条 · 罚款区间](条文补录001.lean#L458) · [第 49 条 · 罚款区间](数值规则.lean#L78) · [第 50 条 · 罚款区间](条文补录001.lean#L471) · [第 51 条 · 任一情形](条文补录001.lean#L484) · [第 52 条 · 何时开始施行](条文补录14201.lean#L56) |
| [焦作市大气污染防治条例](原文/焦作市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 义务](行为规范001.lean#L210) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 并列四项任务](条文补录1101.lean#L325) · [第 9 条 · 义务](行为规范001.lean#L214) · [第 10 条 · 并列三项任务](条文补录1101.lean#L338) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 层级履行核对](条文补录4701.lean#L148) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L210) · [第 17 条 · 明示途径核对](条文补录2701.lean#L116) · [第 18 条 · 并列四项任务](条文补录1101.lean#L351) · [19](焦作市大气污染防治条例.lean#L11) · [第 20 条 · 鼓励事项](条文补录1501.lean#L250) · [第 21 条 · 条件义务](条文补录401.lean#L223) · [22](焦作市大气污染防治条例.lean#L27) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 25 条 · 分项义务](条文补录301.lean#L239) · [第 26 条 · 分项义务](条文补录301.lean#L257) · [第 27 条 · 条件义务](条文补录401.lean#L236) · [第 28 条 · 加强工作](条文补录1701.lean#L246) · [第 29 条 · 鼓励支持职责核对](条文补录2801.lean#L195) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 31 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 32 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 33 条 · 行动优先性核对](条文补录2501.lean#L91) · [第 34 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 35 条 · 义务](行为规范001.lean#L218) · [第 36 条 · 法律法规转致](条文补录1001.lean#L221) · [第 37 条 · 罚款区间](数值规则.lean#L105) · [第 38 条 · 罚款区间](条文补录001.lean#L607) · [第 39 条 · 罚款区间](条文补录001.lean#L620) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 41 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 42 条 · 何时开始施行](条文补录14401.lean#L14) |
| [焦作市大沙河保护条例](原文/焦作市大沙河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 义务](行为规范001.lean#L225) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L264) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 9 条 · 主体权利行使](条文补录901.lean#L64) · [第 10 条 · 组织实施主体](条文补录2201.lean#L90) · [第 11 条 · 分项义务](条文补录301.lean#L274) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 并列四项任务](条文补录1101.lean#L364) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 分项义务](条文补录301.lean#L294) · [第 16 条 · 条件禁止](条文补录401.lean#L249) · [第 17 条 · 明示途径核对](条文补录2701.lean#L129) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 义务](行为规范001.lean#L229) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 22 条 · 义务](行为规范001.lean#L233) · [第 23 条 · 并列四项任务](条文补录1101.lean#L377) · [第 24 条 · 加强工作](条文补录1701.lean#L259) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 26 条 · 义务](行为规范001.lean#L237) · [第 27 条 · 条件义务](条文补录401.lean#L262) · [28](焦作市大沙河保护条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L241) · [第 30 条 · 禁止行为](条文补录001.lean#L633) · [第 31 条 · 禁止行为](条文补录001.lean#L654) · [第 32 条 · 公示公开要求](条文补录2401.lean#L50) · [第 33 条 · 分项义务](条文补录301.lean#L315) · [第 34 条 · 分项义务](条文补录301.lean#L334) · [第 35 条 · 义务](行为规范001.lean#L245) · [第 36 条 · 加强工作](条文补录1701.lean#L272) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 38 条 · 登记备案要求](条文补录2401.lean#L63) · [第 39 条 · 制定文件](条文补录1601.lean#L246) · [第 40 条 · 责任转致核对](条文补录3301.lean#L40) · [第 41 条 · 罚款区间](数值规则.lean#L118) · [第 42 条 · 罚款区间](条文补录001.lean#L671) · [第 43 条 · 罚款区间](条文补录001.lean#L684) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 45 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 47 条 · 何时开始施行](条文补录14201.lean#L70) |
| [焦作市文明行为促进条例](原文/焦作市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录14804.lean#L26) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 机构身份与职责记录](条文补录14802.lean#L64) · [第 5 条 · 机构身份与应办事项记录](条文补录14802.lean#L82) · [第 6 条 · 适用语境与履行义务](条文补录14805.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L263) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 9 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 11 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 12 条 · 并列两项任务](条文补录1101.lean#L429) · [13](焦作市文明行为促进条例.lean#L11) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [18](焦作市文明行为促进条例.lean#L58) · [19](焦作市文明行为促进条例.lean#L100) · [第 20 条 · 机构身份与应办事项记录](条文补录14802.lean#L100) · [第 21 条 · 加强工作](条文补录1701.lean#L311) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L259) · [23](焦作市文明行为促进条例.lean#L31) · [第 24 条 · 并列两项任务](条文补录1101.lean#L442) · [第 25 条 · 机构身份与应办事项记录](条文补录14802.lean#L118) · [第 26 条 · 处分对象及认定核对](条文补录14801.lean#L11) · [第 27 条 · 责任转致核对](条文补录3301.lean#L54) · [第 28 条 · 何时开始施行](条文补录001.lean#L730) |
| [焦作市生活垃圾分类管理条例](原文/焦作市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 决定审批主体](条文补录2201.lean#L103) · [3](焦作市生活垃圾分类管理条例.lean#L11) · [4](焦作市生活垃圾分类管理条例.lean#L24) · [第 5 条 · 义务](行为规范001.lean#L270) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 义务](行为规范001.lean#L274) · [第 8 条 · 鼓励事项](条文补录1501.lean#L320) · [第 9 条 · 明确事项核对](条文补录3001.lean#L25) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 11 条 · 普遍禁止](条文补录701.lean#L183) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 14 条 · 并列三项任务](条文补录1101.lean#L455) · [第 15 条 · 办理程度核对](条文补录2501.lean#L104) · [第 16 条 · 鼓励事项](条文补录1501.lean#L334) · [第 17 条 · 义务与禁止](条文补录601.lean#L196) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L103) · [19](焦作市生活垃圾分类管理条例.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L278) · [第 21 条 · 分项义务](条文补录301.lean#L398) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 23 条 · 分项义务](条文补录301.lean#L418) · [第 24 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 27 条 · 义务](行为规范001.lean#L282) · [第 28 条 · 周期办理](条文补录1201.lean#L208) · [第 29 条 · 分项义务](条文补录301.lean#L439) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [32](焦作市生活垃圾分类管理条例.lean#L62) · [第 33 条 · 清单义务适用](条文补录2001.lean#L27) · [第 34 条 · 义务](行为规范001.lean#L286) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 36 条 · 鼓励事项](条文补录1501.lean#L348) · [第 37 条 · 加强工作](条文补录1701.lean#L324) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 39 条 · 义务](行为规范001.lean#L290) · [第 40 条 · 并列三项任务](条文补录1101.lean#L468) · [第 41 条 · 鼓励事项](条文补录1501.lean#L362) · [第 42 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 43 条 · 层级履行核对](条文补录4701.lean#L223) · [第 44 条 · 公示公开要求](条文补录2401.lean#L76) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 46 条 · 义务](行为规范001.lean#L294) · [第 47 条 · 立即办理](条文补录1201.lean#L221) · [第 48 条 · 社会公开](条文补录1201.lean#L234) · [49](焦作市生活垃圾分类管理条例.lean#L78) · [第 50 条 · 法律法规转致](条文补录1001.lean#L260) · [第 51 条 · 同版引款前件](条文补录10201.lean#L30) · [第 52 条 · 罚款区间](条文补录001.lean#L743) · [第 53 条 · 罚款区间](条文补录001.lean#L756) · [第 54 条 · 任一情形](条文补录001.lean#L771) · [第 55 条 · 罚款区间](数值规则.lean#L131) · [第 56 条 · 任一情形](条文补录001.lean#L788) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 58 条 · 何时开始施行](条文补录14201.lean#L84) |
| [焦作市公园管理条例](原文/焦作市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 办理管理主体](条文补录2201.lean#L12) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L110) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L92) · [第 11 条 · 鼓励事项](条文补录1501.lean#L124) · [第 12 条 · 协调关系核对](条文补录2701.lean#L12) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 规划方案核对](条文补录1401.lean#L39) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 规定要求核对](条文补录1401.lean#L52) · [第 17 条 · 标准规范核对](条文补录1401.lean#L65) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 20 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 23 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 25 条 · 并列行为核对](条文补录2301.lean#L54) · [第 26 条 · 义务](行为规范001.lean#L105) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 28 条 · 规定要求核对](条文补录1401.lean#L78) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 33 条 · 责任转致核对](条文补录3301.lean#L26) · [第 34 条 · 主体许可行为](条文补录901.lean#L12) · [第 35 条 · 罚款区间](数值规则.lean#L39) · [第 36 条 · 罚款区间](条文补录001.lean#L88) · [第 37 条 · 罚款区间](条文补录001.lean#L101) · [第 38 条 · 罚款区间](条文补录001.lean#L114) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 何时开始施行](条文补录001.lean#L127) |
| [焦作市城市绿化条例](原文/焦作市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 8 条 · 组织开展活动](条文补录1701.lean#L233) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L197) · [第 12 条 · 办理程度核对](条文补录2501.lean#L65) · [第 13 条 · 比例下限](条文补录101.lean#L65) · [第 14 条 · 比例下限](条文补录101.lean#L81) · [第 15 条 · 数量下限](条文补录101.lean#L99) · [第 16 条 · 阶段禁止](条文补录501.lean#L80) · [第 17 条 · 层级履行核对](条文补录4701.lean#L118) · [第 18 条 · 层级履行核对](条文补录4701.lean#L133) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 禁止](行为规范001.lean#L191) · [第 25 条 · 禁止](行为规范001.lean#L195) · [第 26 条 · 禁止行为](条文补录001.lean#L501) · [第 27 条 · 日数余量](条文补录001.lean#L528) · [第 28 条 · 禁止](行为规范001.lean#L199) · [第 29 条 · 会同办理](条文补录1201.lean#L195) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 32 条 · 义务](行为规范001.lean#L203) · [第 33 条 · 法律法规转致](条文补录1001.lean#L208) · [第 34 条 · 倍数罚款](条文补录101.lean#L119) · [第 35 条 · 罚款区间](数值规则.lean#L91) · [第 36 条 · 罚款区间](条文补录001.lean#L547) · [第 37 条 · 罚款区间](条文补录001.lean#L561) · [第 38 条 · 罚款区间](条文补录001.lean#L574) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 40 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 41 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 42 条 · 何时开始施行](条文补录001.lean#L594) |
| [焦作市太极拳保护和发展条例](原文/焦作市太极拳保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 鼓励事项](条文补录1501.lean#L292) · [第 8 条 · 层级履行核对](条文补录4701.lean#L163) · [第 9 条 · 并列三项任务](条文补录1101.lean#L390) · [第 10 条 · 普遍禁止](条文补录701.lean#L170) · [第 11 条 · 加强工作](条文补录1701.lean#L285) · [第 12 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 13 条 · 并列两项任务](条文补录1101.lean#L403) · [第 14 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 15 条 · 分项义务](条文补录301.lean#L355) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 17 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 18 条 · 分项义务](条文补录301.lean#L378) · [第 19 条 · 任一情形](条文补录001.lean#L698) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L252) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 23 条 · 层级履行核对](条文补录4701.lean#L178) · [第 24 条 · 义务](行为规范001.lean#L256) · [第 25 条 · 层级履行核对](条文补录4701.lean#L193) · [第 26 条 · 鼓励事项](条文补录1501.lean#L306) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 28 条 · 层级履行核对](条文补录4701.lean#L208) · [第 29 条 · 加强工作](条文补录1701.lean#L298) · [第 30 条 · 并列三项任务](条文补录1101.lean#L416) · [第 31 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 32 条 · 法律法规转致](条文补录1001.lean#L247) · [第 33 条 · 何时开始施行](条文补录001.lean#L717) |
