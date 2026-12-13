# 鹰潭市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 355 / 355 个可计条号，其中 344 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [江西阳际峰国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658)

索引公布日 2026-08-13，施行日 2026-12-01。

> 第一条　为了高质量推进江西阳际峰国家级自然保护区（以下简称江西阳际峰保护区）建设，加强江西阳际峰保护区的保护和管理，保护自然资源、生态环境，维护生物多样性，促进人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等法律、法规，结合实际，制定本条例。

[第 1 条 · 保护区立法目的 · 查看 Lean 形式化](江西阳际峰国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区立法目的。生态环境保护和生物多样性维护均为条例明确列明的目标。 -/
def article1 (environment : Bool) (biodiversity : Bool) : Bool := environment && biodiversity
theorem ecologicalObjectives : article1 true true = true := by decide
example : article1 true true = true := by decide
example : article1 true false = false := by decide
```

</details>

> 第十条　江西阳际峰保护区的主要保护对象：
> （一）中亚热带常绿阔叶林森林生态系统；
> （二）白颈长尾雉、黄腹角雉、黑熊等珍贵、濒危野生动物；
> （三）大黄花虾脊兰、南方红豆杉、长序榆等珍稀、濒危野生植物，阳际峰景天、阳际峰马铃苣苔、溪水景天、东南卷柏、短芒复叶耳蕨等特有物种；
> （四）其他需要保护的自然资源和自然景观。

[第 10 条 · 第四项保护对象 · 查看 Lean 形式化](江西阳际峰国家级自然保护区条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项保护对象。其他需要保护的自然资源或自然景观属于保护对象。 -/
def article10 (resource : Bool) (landscape : Bool) (needsProtection : Bool) : Bool := (resource || landscape) && needsProtection
theorem otherProtectedLandscape : article10 false true true = true := by decide
example : article10 false true true = true := by decide
example : article10 false true false = false := by decide
```

</details>

> 第十三条　江西阳际峰保护区可以结合实际开展网络监测站点建设，加强监测数据分析和综合应用，研究掌握自然生态系统动态变化和生物多样性状况以及生态环境质量、人为活动干扰情况，及时评估和预警生态风险。

[第 13 条 · 网络监测站点 · 查看 Lean 形式化](江西阳际峰国家级自然保护区条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络监测站点。可结合实际开展网络监测站点建设。 -/
def article13 (appropriate : Bool) (networkSite : Bool) : Bool := appropriate && networkSite
theorem monitoringSiteMayBeEstablished : article13 true true = true := by decide
example : article13 true true = true := by decide
example : article13 false true = false := by decide
```

</details>

> 第十六条　除下列活动外，江西阳际峰保护区的核心保护区内禁止人为活动：
> （一）为保护江西阳际峰保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；
> （二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
> （三）必须且无法避让、以生态环境无害化方式穿越地下、水下或者空中的线性基础设施建设；
> （四）为维护国家安全、实施国家重大战略确需开展的活动，以及无法避让的国家重大项目建设；
> （五）法律、行政法规规定或者国务院批准的其他活动。

[第 16 条 · 核心区第二项原有居民活动 · 查看 Lean 形式化](江西阳际峰国家级自然保护区条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心区第二项原有居民活动。原有居民必要的生产生活活动落入列明例外。 -/
def article16 (existingResident : Bool) (necessary : Bool) (livelihood : Bool) : Bool := existingResident && necessary && livelihood
theorem residentActivityException : article16 true true true = true := by decide
example : article16 true true true = true := by decide
example : article16 true false true = false := by decide
```

</details>

> 第十七条　江西阳际峰保护区的一般控制区内仅允许开展下列人为活动：
> （一）核心保护区允许开展的活动；
> （二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
> （三）古生物化石调查发掘，基础地质调查，战略性矿产资源远景调查和规定范围内的战略性矿产资源勘查；
> （四）珍稀濒危野生动植物的野化、繁殖，非破坏性的标本采集活动；
> （五）与江西阳际峰保护区保护目标一致的人工商品林抚育、树种更新等森林经营活动；
> （六）科普宣传、生态旅游、教育文化体育等公共服务活动；
> （七）法律、行政法规规定或者国务院批准的其他活动。

[第 17 条 · 一般控制区第二项设施 · 查看 Lean 形式化](江西阳际峰国家级自然保护区条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般控制区第二项设施。重要基础设施须同时符合国土空间规划且无法避让，才能归入该项。 -/
def article17 (important : Bool) (planCompliant : Bool) (unavoidable : Bool) : Bool := important && planCompliant && unavoidable
theorem infrastructureCategory : article17 true true true = true := by decide
example : article17 true true true = true := by decide
example : article17 true false true = false := by decide
```

</details>

> 第十八条　在江西阳际峰保护区开展本条例第十六条、第十七条规定的活动，依法需要办理相关手续的，有关单位和个人应当依法办理；涉及修筑设施的，还应当经国务院林业草原主管部门或者省林业主管部门同意，但原有居民必要的生产生活活动、原有线性基础设施的运行维护活动，以及保护区管理机构依据江西阳际峰保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的除外。
> 在江西阳际峰保护区开展调查监测、科研观测、标本采集的单位和个人，应当按照保护区管理机构的要求，提交相关活动成果。在江西阳际峰保护区开展本条例第十六条、第十七条规定的活动，应当采取必要措施，避免或者减少对自然生态系统、生态廊道、重要栖息地以及自然和人文景观的不利影响。保护区管理机构应当根据实际情况和需要，明确开展相关活动的边界、强度以及应当采取的保护性措施等。

[第 18 条 · 第一款手续 · 查看 Lean 形式化](江西阳际峰国家级自然保护区条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款手续。开展第十六条、第十七条规定的活动且依法需要办理手续时应办理。 -/
def article18 (listedActivity : Bool) (legallyRequired : Bool) : Bool := listedActivity && legallyRequired
theorem proceduresRequired : article18 true true = true := by decide
example : article18 true true = true := by decide
example : article18 true false = false := by decide
```

</details>

> 第二十七条　江西阳际峰保护区内森林、林木和林地的经营者，在其经营范围内依法做好森林防灭火和林业有害生物防控工作。

[第 27 条 · 经营者职责主体和范围 · 查看 Lean 形式化](江西阳际峰国家级自然保护区条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者职责主体和范围。保护区森林、林木和林地经营者在其经营范围内承担该条规定的管理职责。 -/
def article27 (protectedArea : Bool) (operator : Bool) (withinOperation : Bool) : Bool := protectedArea && operator && withinOperation
theorem operatorResponsibilityApplies : article27 true true true = true := by decide
example : article27 true true true = true := by decide
example : article27 true true false = false := by decide
```

</details>

> 第三十七条　本条例自2026年12月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [鹰潭市优化营商环境若干规定](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3)

索引公布日 2023-12-18，施行日 2024-01-01。

> 第七条　在城镇规划建设用地范围内，供水、供电、供气、通信、排水等基础配套设施应当延伸至用户建筑区划红线，不得由用户承担建筑区划红线外发生的费用，法律、法规和国家、省有关政策另有规定的除外。

[第 7 条 · 城镇规划建设用地内的基础配套 · 查看 Lean 形式化](鹰潭市优化营商环境若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇规划建设用地内的基础配套。模型区分延伸义务与红线外费用禁令，例外限于符合条文依据的另有规定。 -/
def extensionRequired (inPlannedLand : Bool) : Bool := inPlannedLand

def userChargeProhibited (inPlannedLand outsideLine hasException : Bool) : Bool :=
  inPlannedLand && outsideLine && !hasException

theorem article7_default_connection_and_charge :
    extensionRequired true = true ∧ userChargeProhibited true true false = true := by
  decide

example : userChargeProhibited true true true = false := by decide
example : userChargeProhibited true true false = true := by decide
example : userChargeProhibited true false false = false := by decide
```

</details>

### [鹰潭市信江饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806)

索引公布日 2018-12-27，施行日 2019-06-01。

> 第五条　生态环境主管部门对信江饮用水水源保护实施统一监督管理，市、区（市）人民政府（管委会）水行政、农业、林业、自然资源、城乡建设、城市管理、工业和信息化、公安、交通、海事、应急管理等部门按照法定职责，做好相关保护工作。

[第 5 条 · 信江饮用水水源保护的部门分工 · 查看 Lean 形式化](鹰潭市信江饮用水水源保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信江饮用水水源保护的部门分工。生态环境主管部门统一监督管理。市、区（市）人民政府（管委会）相关部门按照法定职责开展相关保护工作。 -/
inductive ProtectionDepartment where
  | ecologicalEnvironment | relevantLocalDepartment | other
inductive ProtectionRole where
  | unifiedSupervision | protectionWithinStatutoryDuties
  deriving DecidableEq

def protectionRole : ProtectionDepartment → Bool → Option ProtectionRole
  | .ecologicalEnvironment, _ => some .unifiedSupervision
  | .relevantLocalDepartment, true => some .protectionWithinStatutoryDuties
  | _, _ => none

theorem relatedProtectionRequiresStatutoryDuty :
    protectionRole .relevantLocalDepartment true = some .protectionWithinStatutoryDuties ∧
    protectionRole .relevantLocalDepartment false = none := by decide

example : protectionRole .ecologicalEnvironment true = some .unifiedSupervision := by decide
example : protectionRole .other true = none := by decide
```

</details>

> 第八条　市、区（市）人民政府（管委会）应当建设应急备用水源工程或者联网供水，建立健全应急水源保护措施，并制定城乡饮用水安全应急预案。

[第 8 条 · 应急供水与预案 · 查看 Lean 形式化](鹰潭市信江饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急供水与预案。相应政府应当建设应急备用水源工程或者联网供水，并建立健全应急水源保护措施及制定城乡饮用水安全应急预案。 -/
def emergencyWaterRequirements (backup connected protection plan : Bool) : Bool :=
  (backup || connected) && protection && plan

theorem interconnectedSupplySatisfiesSupplyRequirement (backup : Bool) :
    emergencyWaterRequirements backup true true true = true := by
  cases backup <;> rfl

example : emergencyWaterRequirements false true true true = true := rfl
example : emergencyWaterRequirements true false true false = false := rfl
```

</details>

> 第十四条　信江饮用水水源一级保护区内水质适用国家《地表水环境质量标准》Ⅱ类标准，二级保护区和准保护区内水质适用国家《地表水环境质量标准》Ⅲ类标准。

[第 14 条 · 信江饮用水水源保护分区的水质标准 · 查看 Lean 形式化](鹰潭市信江饮用水水源保护条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信江饮用水水源保护分区的水质标准。一级保护区适用国家《地表水环境质量标准》Ⅱ类标准，二级保护区和准保护区适用Ⅲ类标准。 -/
inductive SourceProtectionZone where
  | primary | secondary | quasi
inductive SurfaceWaterQualityClass where
  | classII | classIII
  deriving DecidableEq

def applicableSurfaceWaterClass : SourceProtectionZone → SurfaceWaterQualityClass
  | .primary => .classII
  | .secondary | .quasi => .classIII

theorem secondaryAndQuasiZonesUseClassThree :
    applicableSurfaceWaterClass .secondary = .classIII ∧
    applicableSurfaceWaterClass .quasi = .classIII := by decide

example : applicableSurfaceWaterClass .primary = .classII := by decide
example : applicableSurfaceWaterClass .secondary ≠ .classII := by decide
```

</details>

> 第十七条　在信江饮用水水源二级保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为:
> （一）设置排污口；
> （二）新建、改建、扩建排放污染物的建设项目；
> （三）使用农药；
> （四）从事水上餐饮、水上娱乐或者洲滩野炊、露营；
> （五）船舶排放含油污水、生活污水，或进行危害性货物过驳作业；
> （六）开垦种植蔬菜等农作物；
> （七）法律、法规禁止的其他行为。

[第 17 条 · 第二级保护区内第四项列举的活动 · 查看 Lean 形式化](鹰潭市信江饮用水水源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二级保护区内第四项列举的活动。二级保护区内禁止从事水上餐饮、水上娱乐或者洲滩野炊、露营。 -/
def secondaryZoneActivityProhibition
    (inZone dining recreation sandbarPicnic sandbarCamping : Prop) : Prop :=
  inZone ∧ (dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping)

theorem secondaryZoneListedActivityTriggersProhibition
    {inZone dining recreation sandbarPicnic sandbarCamping : Prop}
    (location : inZone) (activity : dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping) :
    secondaryZoneActivityProhibition inZone dining recreation sandbarPicnic sandbarCamping :=
  ⟨location, activity⟩

example : secondaryZoneActivityProhibition True False False True False := by
  exact ⟨trivial, Or.inr (Or.inr (Or.inl trivial))⟩
example : ¬ secondaryZoneActivityProhibition False True False False False := by
  intro prohibited
  exact prohibited.1
```

</details>

> 第二十六条　市、区（市）人民政府（管委会）应当指定有关部门，对穿越信江饮用水水源保护区的主要道路桥梁建设防护隔离设施和事故应急处置设施。公安部门应当在信江饮用水水源保护区及准保护区划定装载危险化学品车辆的禁行区域，设置禁行标志。

[第 26 条 · 第一句的部门指定及设施建设义务 · 查看 Lean 形式化](鹰潭市信江饮用水水源保护条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句的部门指定及设施建设义务。市、区（市）人民政府（管委会）应指定部门，为穿越信江饮用水水源保护区的主要道路桥梁建设防护隔离和事故应急处置设施。 -/
inductive CrossingInfrastructure where
  | mainRoadOrBridge | other
inductive FacilityPurpose where
  | protectiveIsolation | incidentResponse

def mustDesignateDepartment :
    CrossingInfrastructure → Bool → FacilityPurpose → Bool
  | .mainRoadOrBridge, true, _ => true
  | _, _, _ => false

theorem crossingMainRoadsAndBridgesRequireDesignation :
    mustDesignateDepartment .mainRoadOrBridge true .protectiveIsolation = true ∧
    mustDesignateDepartment .mainRoadOrBridge true .incidentResponse = true := by decide

example : mustDesignateDepartment .mainRoadOrBridge true .incidentResponse = true := by decide
example : mustDesignateDepartment .mainRoadOrBridge false .incidentResponse = false := by decide
example : mustDesignateDepartment .other true .protectiveIsolation = false := by decide
```

</details>

### [鹰潭市大上清宫遗址保护管理规定](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9)

索引公布日 2021-11-25，施行日 2022-06-01。

> 第四条　大上清宫遗址按照依法划定和公布的区域确定保护范围和建设控制地带，实行分层次保护。
> （一）保护范围共65334.2平方米：东侧以2017年发掘区最东侧隔梁一线为界，向北延伸至鹰厦铁路南缘，向南延伸至小路南缘；南侧以小路南缘为界，向东延伸至2017年发掘区最东侧隔梁一线，向西延伸至上清林场办公楼东侧外墙；西侧以上清林场办公楼、上清林场宿舍楼东侧外墙一线为界，向南延伸至南侧小路南缘，向北延伸至鹰厦铁路南缘；北侧东、西两端以鹰厦铁路南缘为界，北至鹰厦铁路以北240米处、瞭望塔以东山脊一线。
> （二）建设控制地带共177784.8平方米：以保护范围为界,东延伸至伏魔殿以东30米处（边山东脊）；南延伸至天乙池、福地门（边山南脊）；西延伸至王家山东麓山脚；北延伸至鹰厦铁路以北240米处、瞭望塔以东山脊。

[第 4 条 · 保护区域确定程序 · 查看 Lean 形式化](鹰潭市大上清宫遗址保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域确定程序。保护范围和建设控制地带按依法划定并公布的区域确定。 -/
def article4 (lawfullyDemarcated : Bool) (published : Bool) : Bool := lawfullyDemarcated && published
theorem protectionAreaRequiresDesignationAndPublication : article4 true true = true := by decide
example : article4 true true = true := by decide
example : article4 true false = false := by decide
```

</details>

> 第六条　在大上清宫遗址的建设控制地带内，禁止从事下列活动：
> （一）建设污染大上清宫遗址及其环境的设施；
> （二）存放易燃、易爆、易腐蚀等危及大上清宫遗址安全的物品；
> （三）殡葬、祭祀活动；
> （四）其他可能影响大上清宫遗址安全及其环境的活动。

[第 6 条 · 建设控制地带第一、三项 · 查看 Lean 形式化](鹰潭市大上清宫遗址保护管理规定.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带第一、三项。在建设控制地带禁止建设污染遗址及环境的设施，也禁止殡葬、祭祀活动。 -/
def article6 (controlZone : Bool) (pollutingFacility : Bool) (funeralOrSacrifice : Bool) : Bool := controlZone && (pollutingFacility || funeralOrSacrifice)
theorem controlZoneProhibitions : article6 true false true = true := by decide
example : article6 true false true = true := by decide
example : article6 false true true = false := by decide
```

</details>

### [鹰潭市建设工地扬尘污染防治管理办法](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa)

索引公布日 2021-04-08，施行日 2021-06-01。

> 第二条　本市行政区域内建设工地扬尘污染防治及其监督管理活动适用本办法，农村居民自建房屋建设工地除外。

[第 2 条 · 适用范围 · 查看 Lean 形式化](鹰潭市建设工地扬尘污染防治管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。市域内建设工地扬尘防治和监督管理属于适用范围，农村居民自建房屋工地除外。 -/
def article2 (city : Bool) (constructionDust : Bool) (ruralSelfBuild : Bool) : Bool := city && constructionDust && !ruralSelfBuild
theorem ruralSelfBuildExcluded : article2 true true false = true := by decide
example : article2 true true false = true := by decide
example : article2 true true true = false := by decide
```

</details>

> 第十条　建（构）筑物拆除施工单位应当配备防风抑尘设备，采取持续加压喷淋等措施，并不得从高处向下倾倒或者抛洒各类物料和建筑垃圾。需要爆破作业的，应当在爆破作业区外围洒水喷淋。

[第 10 条 · 拆除施工单位抑尘设备 · 查看 Lean 形式化](鹰潭市建设工地扬尘污染防治管理办法.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除施工单位抑尘设备。建（构）筑物拆除施工单位负有配备防风抑尘设备义务。 -/
def article10 (demolition : Bool) (contractor : Bool) : Bool := demolition && contractor
theorem demolitionEquipmentDuty : article10 true true = true := by decide
example : article10 true true = true := by decide
example : article10 false true = false := by decide
```

</details>

> 第十一条　园林绿化施工单位应当采取下列防尘措施：
> （一）绿化作业土壤不得直接堆放在道路路面上。
> 2.  挖掘树穴在四十八小时内不能栽植的，对种植土和树穴采取洒水、覆盖等防尘措施。
> （三）对绿化带、行道树下的裸露土地进行覆盖或者绿化。

[第 11 条 · 树穴防尘 · 查看 Lean 形式化](鹰潭市建设工地扬尘污染防治管理办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 树穴防尘。园林绿化施工中，开挖树穴后四十八小时内不能栽植的，应采取种植土和树穴防尘措施。 -/
def article11 (landscaping : Bool) (pitExcavated : Bool) (cannotPlantIn48Hours : Bool) : Bool := landscaping && pitExcavated && cannotPlantIn48Hours
theorem treePitDustControl : article11 true true true = true := by decide
example : article11 true true true = true := by decide
example : article11 true true false = false := by decide
```

</details>

> 第十五条　公民、法人和其他组织依法享有获取建设工地扬尘污染防治信息的权利，对违反建设工地扬尘污染防治规定的行为，有权向生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门举报。
> 接受举报的部门应当对举报人的相关信息予以保密，保护举报人的合法权益。

[第 15 条 · 举报信息保密 · 查看 Lean 形式化](鹰潭市建设工地扬尘污染防治管理办法.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报信息保密。接受举报的部门对举报人相关信息负有保密义务。 -/
def article15 (department : Bool) (receivedReport : Bool) : Bool := department && receivedReport
theorem recipientKeepsReporterInformationConfidential : article15 true true = true := by decide
example : article15 true true = true := by decide
example : article15 true false = false := by decide
```

</details>

### [鹰潭市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a)

索引公布日 2021-10-13，施行日 2022-03-01。

> 第八条　支持和鼓励以下文明行为：
> （一）见义勇为；
> （二）无偿献血，自愿捐献人体细胞、人体组织、人体器官、遗体；
> （三）参与志愿服务、慈善公益活动；
> （四）拾金不昧；
> （五）践行社会主义核心价值观、弘扬社会正气的其他文明行为。

[第 8 条 · 支持和鼓励的文明行为，第（一）、（三）至（五）项 · 查看 Lean 形式化](鹰潭市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持和鼓励的文明行为，第（一）、（三）至（五）项。类型列举见义勇为、志愿服务、慈善公益和拾金不昧。兜底项须同时践行社会主义核心价值观并弘扬社会正气。 -/
inductive CivicConduct where
  | actBravelyForJustice
  | volunteer
  | charitableActivity
  | returnFoundProperty
  | other (practicesCoreValues promotesSocialIntegrity : Bool)

def receivesCivicSupport : CivicConduct → Bool
  | .other practicesCoreValues promotesSocialIntegrity =>
      practicesCoreValues && promotesSocialIntegrity
  | _ => true

theorem article8_volunteer_and_other_conduct (values integrity : Bool) :
    receivesCivicSupport .volunteer = true ∧
      receivesCivicSupport (.other values integrity) = (values && integrity) := by
  exact ⟨rfl, rfl⟩

example : receivesCivicSupport .returnFoundProperty = true := by decide
example : receivesCivicSupport (.other true false) = false := by decide
```

</details>

> 第三十条　鹰潭高新技术产业开发区管委会、龙虎山风景名胜区管委会、信江新区管委会负责本辖区内的文明行为促进工作。

[第 30 条 · 三个管委会在各自辖区内的文明行为促进职责 · 查看 Lean 形式化](鹰潭市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三个管委会在各自辖区内的文明行为促进职责。按辖区确定负责机关。 -/
inductive NamedJurisdiction where
  | highTechZone
  | longhushan
  | xinjiangNewDistrict
  deriving DecidableEq

def responsibleIn (committeeJurisdiction workJurisdiction : NamedJurisdiction) : Bool :=
  decide (committeeJurisdiction = workJurisdiction)

theorem article30_longhushan_responsibility :
    responsibleIn .longhushan .longhushan = true := by decide

example : responsibleIn .xinjiangNewDistrict .xinjiangNewDistrict = true := by decide
example : responsibleIn .highTechZone .longhushan = false := by decide
```

</details>

### [鹰潭市智慧城市促进条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b)

索引公布日 2020-04-14，施行日 2020-09-01。

> 第八条　本条例所称智慧城市发展规划，包括全市智慧城市发展总体规划和部门、领域、区域智慧城市发展专项规划。

[第 8 条 · 智慧城市发展规划的定义 · 查看 Lean 形式化](鹰潭市智慧城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧城市发展规划的定义。纳入全市总体规划和部门、领域、区域专项规划。 -/
inductive PlanKind where
  | citywideGeneral
  | departmentSpecialized
  | sectorSpecialized
  | regionalSpecialized
  | other

def isSmartCityDevelopmentPlan : PlanKind → Bool
  | .citywideGeneral | .departmentSpecialized | .sectorSpecialized | .regionalSpecialized => true
  | .other => false

theorem article8_specialized_plans_included :
    isSmartCityDevelopmentPlan .departmentSpecialized = true ∧
    isSmartCityDevelopmentPlan .sectorSpecialized = true ∧
    isSmartCityDevelopmentPlan .regionalSpecialized = true := by decide

example : isSmartCityDevelopmentPlan .citywideGeneral = true := by decide
example : isSmartCityDevelopmentPlan .other = false := by decide
```

</details>

> 第四十五条　网信部门、公安机关等应当依照法律、法规的规定，加强网络安全监督管理，完善网络安全应急管理体系，提高网络安全监测、预警、防御和突发事件处置能力。

[第 45 条 · 网络安全行政管理职责 · 查看 Lean 形式化](鹰潭市智慧城市促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络安全行政管理职责。仅核对网信部门、公安机关等法定主体，是否在依法加强监督管理的同时完善应急管理体系。其他能力建设另核。 -/
def cityGovernanceReview (competentBody lawfulSupervision governanceImproved : Bool) : Bool :=
  competentBody && lawfulSupervision && governanceImproved

theorem cityGovernanceBoth (b s : Bool) : cityGovernanceReview b s false = false := by
  cases b <;> cases s <;> decide

example : cityGovernanceReview true true true = true := rfl
example : cityGovernanceReview false true true = false := rfl
example : cityGovernanceReview true false true = false := rfl
```

</details>

### [鹰潭市海绵城市规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e)

索引公布日 2023-08-07，施行日 2024-01-01。

> 第十二条　运行维护单位应当建立相关维护管理制度和操作规程，配备专人管理，按照相关技术标准要求进行养护维修，定期对设施进行监测评估，确保设施正常运行。
> 运行维护单位未按照前款要求进行养护维修，造成海绵城市设施损坏或者无法发挥正常功能的，应当及时恢复。

[第 12 条 · 海绵城市设施的运行维护与及时恢复 · 查看 Lean 形式化](鹰潭市海绵城市规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施的运行维护与及时恢复。记录制度、操作规程、专人管理、按标准养护维修及定期监测评估。未依要求养护维修且因此造成损坏或不能正常发挥功能时，应及时恢复。 -/
structure MaintenanceMeasures where
  hasMaintenanceRules : Bool
  hasOperatingProcedures : Bool
  hasDesignatedPersonnel : Bool
  maintainsToTechnicalStandards : Bool
  monitorsAndEvaluatesPeriodically : Bool

def requiredMaintenanceMeasuresMet (measures : MaintenanceMeasures) : Bool :=
  measures.hasMaintenanceRules && measures.hasOperatingProcedures &&
    measures.hasDesignatedPersonnel && measures.maintainsToTechnicalStandards &&
    measures.monitorsAndEvaluatesPeriodically

def timelyRestorationRequired (omittedRequiredMaintenance resultingDamage resultingFunctionalFailure : Bool) : Bool :=
  omittedRequiredMaintenance && (resultingDamage || resultingFunctionalFailure)

theorem article12_functional_failure_requires_restoration :
    timelyRestorationRequired true false true = true := by decide

example : timelyRestorationRequired true true false = true := by decide
example : timelyRestorationRequired true false false = false := by decide
example : timelyRestorationRequired false true false = false := by decide
example : requiredMaintenanceMeasuresMet ⟨true, true, true, true, false⟩ = false := by decide
```

</details>

> 第二十一条　建设项目的建设、勘察、设计、施工、监理、施工图审查等单位违反本条例规定的行为，依照国家规定录入本市建筑市场信用监管系统。

[第 21 条 · 建设项目相关单位违反条例的信用监管记录 · 查看 Lean 形式化](鹰潭市海绵城市规划建设管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目相关单位违反条例的信用监管记录。建设、勘察、设计、施工、监理和施工图审查是明列单位，其他单位按是否属于条文涵盖单位输入。单位违反本条例时依国家规定录入本市建筑市场信用监管系统。 -/
inductive ProjectEntity where
  | developer
  | survey
  | design
  | construction
  | supervision
  | drawingReview
  | other (covered : Bool)

def creditRecordRequired (entity : ProjectEntity) (violatesRegulation : Bool) : Bool :=
  match entity with
  | .other covered => covered && violatesRegulation
  | _ => violatesRegulation

theorem article21_drawing_review_violation_recorded :
    creditRecordRequired .drawingReview true = true := by decide

example : creditRecordRequired .supervision true = true := by decide
example : creditRecordRequired .design false = false := by decide
```

</details>

### [鹰潭市烟花爆竹销售燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358)

索引公布日 2021-04-08，施行日 2021-06-01。

> 第一条　为了加强烟花爆竹销售、燃放管理，保护和改善环境，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例将环境保护和公共安全均列为目的。 -/
def article1 (environment : Bool) (publicSafety : Bool) : Bool := environment && publicSafety
theorem environmentAndPublicSafety : article1 true true = true := by decide
example : article1 true true = true := by decide
example : article1 false true = false := by decide
```

</details>

> 第五条　市、区（市）人民政府应当根据本行政区域的实际情况依法确定禁止燃放烟花爆竹的区域和时间，并向社会公布。

[第 5 条 · 社会公布义务 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会公布义务。市或区（市）人民政府依法确定禁放区域、时间后，应向社会公布。 -/
def article5 (competentGovernment : Bool) (designation : Bool) : Bool := competentGovernment && designation
theorem designationMustBePublished : article5 true true = true := by decide
example : article5 true true = true := by decide
example : article5 true false = false := by decide
```

</details>

> 第六条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护、保存单位和自然保护区，饮用水水源一级保护区；
> （二）车站、码头等交通枢纽以及铁路线路安全保护区；
> （三）加油站，液化石油站，天然气站，粮、棉、油、麻等易燃易爆物品生产、销售、储存、使用场所，输变电设施安全保护区；
> （四）国家机关、医疗机构、幼儿园、学校、养老机构、福利院；
> （五）工厂、矿山内严禁烟火的场所，山林等重点防火区；
> （六）公园、商场、集贸市场、公共娱乐等人员密集的场所；
> （七）桥梁、地下空间；
> （八）市、区（市）人民政府规定的其他地点。

[第 6 条 · 第一项地点 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项地点。自然保护区和饮用水水源一级保护区属于列明禁放地点。 -/
def article6 (natureReserve : Bool) (primaryWaterZone : Bool) : Bool := natureReserve || primaryWaterZone
theorem protectedLocationsCovered : article6 true false = true := by decide
example : article6 true false = true := by decide
example : article6 false false = false := by decide
```

</details>

> 第七条　在禁止燃放烟花爆竹的区域、地点禁止销售烟花爆竹，对已经取得烟花爆竹经营许可的经营者造成财产损失的，应当依法给予补偿，具体补偿办法由市人民政府制定。

[第 7 条 · 财产损失补偿 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财产损失补偿。在禁放区域、地点禁售造成持经营许可者财产损失的，应依法补偿。 -/
def article7 (prohibitedPlace : Bool) (licensed : Bool) (propertyLoss : Bool) : Bool := prohibitedPlace && licensed && propertyLoss
theorem licensedSellerCompensation : article7 true true true = true := by decide
example : article7 true true true = true := by decide
example : article7 true false true = false := by decide
```

</details>

> 第八条　在禁止燃放烟花爆竹的区域外，对烟花爆竹销售应当严格控制、合理布点、强化监管。
> 销售的烟花爆竹，应当符合国家有关标准。

[第 8 条 · 出售商品标准 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出售商品标准。销售的烟花爆竹应当符合国家有关标准。 -/
def article8 (sold : Bool) (fireworks : Bool) : Bool := sold && fireworks
theorem nationalStandardsApply : article8 true true = true := by decide
example : article8 true true = true := by decide
example : article8 false true = false := by decide
```

</details>

> 第十一条
> 重污染天气预警期间，市、区（市）人民政府应当依据预警等级，及时启动应急预案，根据应急需要，可以在本行政区域内采取禁止燃放烟花爆竹的应急措施。

[第 11 条 · 启动应急预案义务 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 启动应急预案义务。重污染天气预警期间，市、区（市）人民政府应按预警等级及时启动应急预案。 -/
def article11 (competentGovernment : Bool) (warningActive : Bool) : Bool := competentGovernment && warningActive
theorem warningTriggersEmergencyPlan : article11 true true = true := by decide
example : article11 true true = true := by decide
example : article11 true false = false := by decide
```

</details>

> 第十二条　各级人民政府及其有关部门和广播、电视、报刊、网络等媒体，应当开展遵守烟花爆竹销售、燃放管理规定的宣传、教育活动。

[第 12 条 · 宣传教育义务主体 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育义务主体。各级人民政府、有关部门及媒体承担该条宣传教育义务。 -/
def article12 (government : Bool) (relevantDepartment : Bool) (media : Bool) : Bool := government || relevantDepartment || media
theorem mediaHasEducationDuty : article12 false false true = true := by decide
example : article12 false false true = true := by decide
example : article12 false false false = false := by decide
```

</details>

> 第十三条　禁止燃放烟花爆竹区域、地点内的宾馆、酒店、物业服务、婚庆服务、殡葬服务等行业的经营管理者，应当告知服务对象禁止燃放烟花爆竹，不得为燃放烟花爆竹提供服务。对燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当立即向公安机关报告。

[第 13 条 · 告知义务 · 查看 Lean 形式化](鹰潭市烟花爆竹销售燃放管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 告知义务。列举行业的经营管理者位于禁放区域或地点时，应向服务对象告知禁放规定。 -/
def article13 (prohibitedPlace : Bool) (listedOperator : Bool) : Bool := prohibitedPlace && listedOperator
theorem notificationDuty : article13 true true = true := by decide
example : article13 true true = true := by decide
example : article13 false true = false := by decide
```

</details>

### [鹰潭市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49)

索引公布日 2017-06-07，施行日 2017-06-07。

> 第二条　市人民代表大会及其常务委员会制定、修改和废止[法规](http://www.fdcew.com/fgwk/Index.html)及相关活动，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](鹰潭市立法条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。市人民代表大会及其常务委员会从事法规制定、修改、废止及相关活动，适用本条例。 -/
inductive ScopeBody where
  | cityCongress | standingCommittee | other
inductive ScopeActivity where
  | make | amend | repeal | related | unrelated

def ordinanceApplies : ScopeBody → ScopeActivity → Bool
  | .other, _ => false
  | _, .unrelated => false
  | _, _ => true

theorem amendmentDependsOnLegislativeBody :
    ordinanceApplies .standingCommittee .amend = true ∧
    ordinanceApplies .other .amend = false := by decide

example : ordinanceApplies .cityCongress .related = true := by decide
example : ordinanceApplies .cityCongress .unrelated = false := by decide
```

</details>

> 第五条　下列事项由市人民代表大会制定法规：
> （一）涉及市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项；
> （二）涉及市人民代表大会及其常务委员会立法程序方面的事项；
> （三）法律规定应当由设区的市人民代表大会制定法规的其他事项。

[第 5 条 · 法规制定机关 · 查看 Lean 形式化](鹰潭市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规制定机关。特别重大事项、涉及市人大及其常委会立法程序的事项以及法律规定应由市人大制定法规的其他事项均由市人大制定法规。 -/
def cityCongressRequired (particularlyImportant legislativeProcedure legallyReserved : Prop) : Prop :=
  particularlyImportant ∨ legislativeProcedure ∨ legallyReserved

theorem legislativeProcedureRequiresCityCongress
    {particularlyImportant legislativeProcedure legallyReserved : Prop}
    (procedure : legislativeProcedure) :
    cityCongressRequired particularlyImportant legislativeProcedure legallyReserved :=
  Or.inr (Or.inl procedure)

example : cityCongressRequired False True False := Or.inr (Or.inl trivial)
example : ¬ cityCongressRequired False False False := by
  intro reserved
  rcases reserved with impossible | impossible | impossible <;> exact impossible
```

</details>

> 第六条　除应当由市人民代表大会制定法规以外的下列事项，市人民代表大会常务委员会可以制定法规：
> （一）市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项；
> （二）市人民代表大会依法授权常务委员会作出规定的事项；
> （三）法律规定可以由设区的市人民代表大会常务委员会制定法规的其他事项。
> 在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行部分修改和补充，但不得同该法规的基本原则相抵触。

[第 6 条 · 常委会制定法规及闭会期间部分修改补充 · 查看 Lean 形式化](鹰潭市立法条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会制定法规及闭会期间部分修改补充。常委会可就第一款所列且未保留给市人大的事项制定法规。闭会期间可部分修改和补充市人大制定的法规，但不得抵触其基本原则。 -/
def committeeMayEnact (reserved specificRule delegated legallyAllowed : Prop) : Prop :=
  ¬ reserved ∧ (specificRule ∨ delegated ∨ legallyAllowed)

def committeeMayPartlyRevise
    (congressInRecess congressEnacted isPartial conflictsWithPrinciples : Prop) : Prop :=
  congressInRecess ∧ congressEnacted ∧ isPartial ∧ ¬ conflictsWithPrinciples

theorem reservedMatterExcludesCommitteeEnactment
    {reserved specificRule delegated legallyAllowed : Prop} (reservation : reserved) :
    ¬ committeeMayEnact reserved specificRule delegated legallyAllowed := by
  intro authority
  exact authority.1 reservation

theorem principlesConflictExcludesPartialRevision
    {congressInRecess congressEnacted isPartial conflictsWithPrinciples : Prop}
    (conflict : conflictsWithPrinciples) :
    ¬ committeeMayPartlyRevise congressInRecess congressEnacted isPartial conflictsWithPrinciples := by
  intro authority
  exact authority.2.2.2 conflict

example : committeeMayEnact False False True False :=
  ⟨id, Or.inr (Or.inl trivial)⟩
example : ¬ committeeMayEnact True True True True :=
  reservedMatterExcludesCommitteeEnactment trivial
example : committeeMayPartlyRevise True True True False :=
  ⟨trivial, trivial, trivial, id⟩
example : ¬ committeeMayPartlyRevise True True True True :=
  principlesConflictExcludesPartialRevision trivial
```

</details>

> 第六十二条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
> 交付市人民代表大会常务委员会全体会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。

[第 62 条 · 未获通过或批准的法规案重新提出 · 查看 Lean 形式化](鹰潭市立法条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过或批准的法规案重新提出。全体会议未通过，或会议通过但省人大常委会不予批准，且提案人认为必须制定时，可依条例程序向原机关重提。市人大主席团或常委会主任会议依机关分别决定是否列入议程。 -/
inductive ProposalBody where
  | congress | standingCommittee
inductive ProposalOutcome where
  | failedPlenaryVote | provincialDisapprovalAfterPassage | other
inductive AgendaAuthority where
  | presidium | directorsMeeting
  deriving DecidableEq

def resubmissionAgendaAuthority :
    ProposalBody → ProposalOutcome → Bool → Option AgendaAuthority
  | _, _, false => none
  | _, .other, true => none
  | .congress, _, true => some .presidium
  | .standingCommittee, _, true => some .directorsMeeting

theorem congressResubmissionGoesToPresidium :
    resubmissionAgendaAuthority .congress .provincialDisapprovalAfterPassage true =
      some .presidium := by decide

example : resubmissionAgendaAuthority .standingCommittee .failedPlenaryVote true =
    some .directorsMeeting := by decide
example : resubmissionAgendaAuthority .standingCommittee .failedPlenaryVote false =
    none := by decide
example : resubmissionAgendaAuthority .congress .other true = none := by decide
```

</details>

> 第六十五条　法规一般称为条例、规定、办法、实施办法、规则。

[第 65 条 · 法规的一般名称 · 查看 Lean 形式化](鹰潭市立法条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规的一般名称。条例、规定、办法、实施办法和规则属于一般名称，定义仅识别名称类型是否列举在本条。 -/
inductive RegulationTitleForm where
  | ordinance | provisions | measures | implementingMeasures | rules | other

def isOrdinaryTitleForm : RegulationTitleForm → Bool
  | .ordinance | .provisions | .measures | .implementingMeasures | .rules => true
  | .other => false

theorem implementingMeasuresAreListed :
    isOrdinaryTitleForm .implementingMeasures = true := by decide

example : isOrdinaryTitleForm .rules = true := by decide
example : isOrdinaryTitleForm .other = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [江西阳际峰国家级自然保护区条例](原文/江西阳际峰国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658) | 37 | [1](江西阳际峰国家级自然保护区条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [10](江西阳际峰国家级自然保护区条例.lean#L21) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [13](江西阳际峰国家级自然保护区条例.lean#L35) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [16](江西阳际峰国家级自然保护区条例.lean#L45) · [17](江西阳际峰国家级自然保护区条例.lean#L60) · [18](江西阳际峰国家级自然保护区条例.lean#L77) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L35) · [第 24 条 · 单独分句中的选择办理](条文补录16701.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L43) · [27](江西阳际峰国家级自然保护区条例.lean#L88) · [第 28 条 · 条件义务](条文补录401.lean#L15) · [第 29 条 · 义务](行为规范001.lean#L47) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 31 条 · 并列三项任务](条文补录1101.lean#L13) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 主体许可行为](条文补录901.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L55) · [第 35 条 · 义务](行为规范001.lean#L59) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L11) · [37](施行日期.lean#L1) |
| [鹰潭市优化营商环境若干规定](原文/鹰潭市优化营商环境若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L66) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [7](鹰潭市优化营商环境若干规定.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L70) · [第 11 条 · 义务](行为规范001.lean#L74) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 14 条 · 并列两项任务](条文补录1101.lean#L39) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 依规办理核对](条文补录3801.lean#L12) · [第 19 条 · 何时开始施行](条文补录14401.lean#L14) |
| [鹰潭市信江饮用水水源保护条例](原文/鹰潭市信江饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 条件下的两项义务](条文补录601.lean#L27) · [5](鹰潭市信江饮用水水源保护条例.lean#L64) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L25) · [8](鹰潭市信江饮用水水源保护条例.lean#L11) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [14](鹰潭市信江饮用水水源保护条例.lean#L87) · [第 15 条 · 禁止行为](条文补录001.lean#L14) · [第 16 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [17](鹰潭市信江饮用水水源保护条例.lean#L26) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 义务](行为规范001.lean#L81) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 24 条 · 并列行为核对](条文补录2301.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L85) · [26](鹰潭市信江饮用水水源保护条例.lean#L109) · [第 27 条 · 并列义务](条文补录401.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L89) · [第 29 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L93) · [第 33 条 · 分句条件义务](条文补录601.lean#L53) · [第 34 条 · 处理依据转引核对](条文补录14201.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L36) · [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 37 条 · 罚款区间](条文补录001.lean#L49) · [第 38 条 · 罚款区间](条文补录001.lean#L62) · [第 39 条 · 罚款区间](条文补录001.lean#L75) · [第 40 条 · 罚款区间](条文补录001.lean#L88) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L12) · [第 43 条 · 何时开始施行](条文补录001.lean#L102) |
| [鹰潭市大上清宫遗址保护管理规定](原文/鹰潭市大上清宫遗址保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [4](鹰潭市大上清宫遗址保护管理规定.lean#L11) · [第 5 条 · 阶段义务](条文补录501.lean#L28) · [6](鹰潭市大上清宫遗址保护管理规定.lean#L23) · [第 7 条 · 按项核对明列禁止](条文补录9301.lean#L29) · [第 8 条 · 义务](行为规范001.lean#L100) · [第 9 条 · 义务](行为规范001.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L108) · [第 11 条 · 义务](行为规范001.lean#L112) · [第 12 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 14 条 · 罚款上限](条文补录101.lean#L13) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 16 条 · 何时开始施行](条文补录001.lean#L115) |
| [鹰潭市建设工地扬尘污染防治管理办法](原文/鹰潭市建设工地扬尘污染防治管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](鹰潭市建设工地扬尘污染防治管理办法.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 按项核对明列职责](条文补录9301.lean#L46) · [第 7 条 · 按项核对明列职责](条文补录9301.lean#L63) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [10](鹰潭市建设工地扬尘污染防治管理办法.lean#L21) · [11](鹰潭市建设工地扬尘污染防治管理办法.lean#L31) · [第 12 条 · 分句条件义务](条文补录601.lean#L79) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [15](鹰潭市建设工地扬尘污染防治管理办法.lean#L44) · [第 16 条 · 罚款区间](条文补录001.lean#L128) · [第 17 条 · 罚款区间](条文补录001.lean#L144) · [第 18 条 · 罚款区间](条文补录001.lean#L159) · [第 19 条 · 罚款区间](条文补录001.lean#L172) · [第 20 条 · 罚款区间](数值规则.lean#L37) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 22 条 · 何时开始施行](条文补录001.lean#L185) |
| [鹰潭市文明行为促进条例](原文/鹰潭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 义务](行为规范001.lean#L119) · [8](鹰潭市文明行为促进条例.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L47) · [第 10 条 · 分项义务](条文补录301.lean#L68) · [第 11 条 · 分项义务](条文补录301.lean#L89) · [第 12 条 · 分项义务](条文补录301.lean#L110) · [第 13 条 · 分项义务](条文补录301.lean#L131) · [第 14 条 · 分项义务](条文补录301.lean#L152) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [第 16 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 并列两项任务](条文补录1101.lean#L78) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 加强工作](条文补录1701.lean#L51) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L123) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 29 条 · 责令改正事项核对](条文补录8901.lean#L11) · [30](鹰潭市文明行为促进条例.lean#L41) · [第 31 条 · 何时开始施行](条文补录001.lean#L198) |
| [鹰潭市智慧城市促进条例](原文/鹰潭市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列两项任务](条文补录1101.lean#L91) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [8](鹰潭市智慧城市促进条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L130) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 11 条 · 并列公开核对](条文补录2301.lean#L26) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 16 条 · 并列两项任务](条文补录1101.lean#L104) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 21 条 · 并列两项任务](条文补录1101.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L134) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 两项措施逐项核对](条文补录14801.lean#L12) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 办理程度核对](条文补录2501.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L138) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 31 条 · 义务](行为规范001.lean#L142) · [第 32 条 · 并列三项任务](条文补录1101.lean#L143) · [第 33 条 · 并列三项任务](条文补录1101.lean#L156) · [第 34 条 · 义务](行为规范001.lean#L146) · [第 35 条 · 义务](行为规范001.lean#L150) · [第 36 条 · 义务](行为规范001.lean#L154) · [第 37 条 · 义务](行为规范001.lean#L158) · [第 38 条 · 义务](行为规范001.lean#L162) · [第 39 条 · 义务](行为规范001.lean#L166) · [第 40 条 · 义务](行为规范001.lean#L170) · [第 41 条 · 并列两项任务](条文补录1101.lean#L169) · [第 42 条 · 并列两项任务](条文补录1101.lean#L182) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 44 条 · 会同办理](条文补录1201.lean#L13) · [45](鹰潭市智慧城市促进条例.lean#L35) · [第 46 条 · 并列原则核对](条文补录1401.lean#L26) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 48 条 · 处分对象及实施权限核对](条文补录8701.lean#L11) · [第 49 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 50 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 51 条 · 何时开始施行](条文补录001.lean#L211) |
| [鹰潭市海绵城市规划建设管理条例](原文/鹰潭市海绵城市规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L173) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L177) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [12](鹰潭市海绵城市规划建设管理条例.lean#L11) · [第 13 条 · 禁止](行为规范001.lean#L181) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 16 条 · 并列两项任务](条文补录1101.lean#L195) · [第 17 条 · 层级履行核对](条文补录4701.lean#L73) · [第 18 条 · 义务](行为规范001.lean#L185) · [第 19 条 · 义务](行为规范001.lean#L189) · [第 20 条 · 处罚转致核对](条文补录3301.lean#L12) · [21](鹰潭市海绵城市规划建设管理条例.lean#L40) · [第 22 条 · 赔偿和致损归属核对](条文补录13701.lean#L29) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 何时开始施行](条文补录001.lean#L224) |
| [鹰潭市烟花爆竹销售燃放管理条例](原文/鹰潭市烟花爆竹销售燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358) | 21 | [1](鹰潭市烟花爆竹销售燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L190) · [第 3 条 · 并列两项任务](条文补录1101.lean#L208) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [5](鹰潭市烟花爆竹销售燃放管理条例.lean#L21) · [6](鹰潭市烟花爆竹销售燃放管理条例.lean#L31) · [7](鹰潭市烟花爆竹销售燃放管理条例.lean#L49) · [8](鹰潭市烟花爆竹销售燃放管理条例.lean#L59) · [第 9 条 · 分项义务](条文补录301.lean#L206) · [第 10 条 · 日数余量](条文补录001.lean#L237) · [11](鹰潭市烟花爆竹销售燃放管理条例.lean#L70) · [12](鹰潭市烟花爆竹销售燃放管理条例.lean#L81) · [13](鹰潭市烟花爆竹销售燃放管理条例.lean#L91) · [第 14 条 · 主体权利行使](条文补录901.lean#L25) · [第 15 条 · 罚款区间](条文补录001.lean#L252) · [第 16 条 · 罚款区间](数值规则.lean#L50) · [第 17 条 · 罚款区间](条文补录001.lean#L265) · [第 18 条 · 罚款区间](条文补录001.lean#L278) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 20 条 · 法律法规转致](条文补录1001.lean#L78) · [第 21 条 · 何时开始施行](条文补录001.lean#L291) |
| [鹰潭市立法条例](原文/鹰潭市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49) | 68 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](鹰潭市立法条例.lean#L81) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L12) · [5](鹰潭市立法条例.lean#L11) · [6](鹰潭市立法条例.lean#L33) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 主体许可行为](条文补录901.lean#L38) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 15 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 报告报送要求](条文补录2401.lean#L11) · [第 18 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 29 条 · 过半数](条文补录101.lean#L24) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 35 条 · 派员职责核对](条文补录2801.lean#L52) · [第 36 条 · 阶段义务](条文补录501.lean#L54) · [第 37 条 · 条件义务](条文补录401.lean#L54) · [第 38 条 · 阶段义务](条文补录501.lean#L67) · [第 39 条 · 报告报送要求](条文补录2401.lean#L24) · [第 40 条 · 数量下限](条文补录101.lean#L37) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 可选决策程序](条文补录3101.lean#L96) · [第 46 条 · 可选办理方式](条文补录3101.lean#L110) · [第 47 条 · 过半数](条文补录101.lean#L48) · [第 48 条 · 决定审批主体](条文补录2201.lean#L25) · [第 49 条 · 通知告知要求](条文补录2401.lean#L37) · [第 50 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 51 条 · 阶段义务](条文补录501.lean#L80) · [第 52 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 53 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 55 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 57 条 · 过半数](条文补录101.lean#L61) · [第 58 条 · 依规办理核对](条文补录3801.lean#L54) · [第 59 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 60 条 · 条件许可行为](条文补录901.lean#L51) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [62](鹰潭市立法条例.lean#L103) · [第 63 条 · 主体许可行为](条文补录901.lean#L64) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [65](鹰潭市立法条例.lean#L134) · [第 66 条 · 义务](行为规范001.lean#L16) · [第 67 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 68 条 · 何时开始施行](条文补录14202.lean#L14) |
| [鹰潭市耕地污染防治办法](原文/鹰潭市耕地污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L226) · [第 3 条 · 义务](行为规范001.lean#L196) · [第 4 条 · 层级履行核对](条文补录4701.lean#L88) · [第 5 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 6 条 · 立即办理](条文补录1201.lean#L26) · [第 7 条 · 并列三项任务](条文补录1101.lean#L221) · [第 8 条 · 义务](行为规范001.lean#L200) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 条件禁止](条文补录401.lean#L93) · [第 11 条 · 标准规范核对](条文补录1401.lean#L39) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 15 条 · 规定要求核对](条文补录1401.lean#L52) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 17 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 18 条 · 罚款区间](数值规则.lean#L63) · [第 19 条 · 罚款上限](条文补录101.lean#L74) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 21 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 22 条 · 依规办理核对](条文补录3801.lean#L68) · [第 23 条 · 何时开始施行](条文补录001.lean#L304) |
