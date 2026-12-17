# 运城市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 546 / 546 个可计条号，其中 530 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [运城市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第十八条　立法规划和年度立法计划中的项目一般分为正式项目和预备项目。年度立法计划的正式项目的内容一般包括：项目名称、提案人、起草单位、送审时间等。

[第 18 条 · 规划及年度计划项目 · 查看 Lean 形式化](运城市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划及年度计划项目。正式与预备为一般项目类别，年度正式项目通常记载所列四项信息。 -/
inductive PlannedProjectKind where
  | formal | preparatory
  deriving DecidableEq
inductive FormalProjectField where
  | projectName | sponsor | draftingBody | submissionTime
  deriving DecidableEq
def usualProjectKinds : List PlannedProjectKind := [.formal, .preparatory]
def usualAnnualFields : PlannedProjectKind → List FormalProjectField
  | .formal => [.projectName, .sponsor, .draftingBody, .submissionTime]
  | .preparatory => []
theorem submissionTimeListedForFormalProject :
    FormalProjectField.submissionTime ∈ usualAnnualFields .formal := by decide
example : PlannedProjectKind.preparatory ∈ usualProjectKinds := by decide
example : FormalProjectField.submissionTime ∉ usualAnnualFields .preparatory := by decide
```

</details>

> 第三十四条　经市人民代表大会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，应当按照本章规定的程序重新提出。

[第 34 条 · 未获通过法规案的重新提出 · 查看 Lean 形式化](运城市人民代表大会及其常务委员会立法条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过法规案的重新提出。全体会议表决未通过且提案人认为必须制定时，应依本章程序重新提出。 -/
inductive PlenaryVote where
  | passed | failed | notHeld
def mustResubmitUnderChapter (vote : PlenaryVote) (sponsorDeemsNecessary : Bool) : Bool :=
  match vote with
  | .failed => sponsorDeemsNecessary
  | _ => false
theorem failedVoteAndNecessityRequiresResubmission :
    mustResubmitUnderChapter .failed true = true := rfl
example : mustResubmitUnderChapter .failed false = false := rfl
example : mustResubmitUnderChapter .passed true = false := rfl
```

</details>

> 第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在新闻媒体上公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](运城市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [运城市伍姓湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef)

索引公布日 2021-11-29，施行日 2022-01-01。

> 第八条　任何单位和个人都有依法保护伍姓湖的义务，有权劝阻、制止和举报破坏伍姓湖的行为。
> 市、永济市人民政府以及有关部门应当建立举报制度，公布举报电话，及时受理举报，依法调查处理，反馈结果，并为举报人保密。

[第 8 条 · 举报制度的机关义务 · 查看 Lean 形式化](运城市伍姓湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报制度的机关义务。机关须建立举报制度、公布电话、及时受理、依法调查处理、反馈结果并为举报人保密。 -/
structure ComplaintDuties where
  systemEstablished : Bool
  phonePublished : Bool
  promptlyAccepted : Bool
  lawfullyInvestigatedAndHandled : Bool
  resultCommunicated : Bool
  identityProtected : Bool

def complaintDutiesFulfilled (d : ComplaintDuties) : Bool :=
  d.systemEstablished && d.phonePublished && d.promptlyAccepted &&
    d.lawfullyInvestigatedAndHandled && d.resultCommunicated && d.identityProtected

theorem confidentialityStillRequired (reporterProtected : Bool) :
    complaintDutiesFulfilled ⟨true, true, true, true, true, reporterProtected⟩ = reporterProtected := rfl

example : complaintDutiesFulfilled ⟨true, true, true, true, true, true⟩ = true := by decide
example : complaintDutiesFulfilled ⟨true, true, true, true, true, false⟩ = false := by decide
example : complaintDutiesFulfilled ⟨true, false, true, true, true, true⟩ = false := by decide
```

</details>

> 第二十八条　伍姓湖保护范围内禁止猎捕野生鸟类以及其他野生动物；禁止采集珍稀、濒危野生植物。

[第 28 条 · 保护范围内的野生植物采集 · 查看 Lean 形式化](运城市伍姓湖保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的野生植物采集。伍姓湖保护范围内禁止采集珍稀、濒危野生植物。 -/
def plantCollectionProhibited (inProtectedArea collectsWildPlant rare endangered : Bool) : Bool :=
  inProtectedArea && collectsWildPlant && (rare || endangered)

theorem rareOrEndangeredSuffices (rare endangered : Bool) :
    plantCollectionProhibited true true rare endangered = true ↔
      rare = true ∨ endangered = true := by
  simp [plantCollectionProhibited]

example : plantCollectionProhibited true true false true = true := by decide
example : plantCollectionProhibited true true false false = false := by decide
example : plantCollectionProhibited false true true true = false := by decide
```

</details>

### [运城市关圣文化建筑群保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c)

国家库快照版本 4028abcc612777930161281990755a6c。

> 第五条　市发展与改革、财政、环保、公安及其消防机构、建设、规划、交通运输、水务、国土资源、林业、工商行政管理等有关部门和盐湖区及解州镇人民政府，在各自的职责范围内，依法做好关圣文化建筑群保护的相关工作。

[第 5 条 · 职责范围 · 查看 Lean 形式化](运城市关圣文化建筑群保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责范围。所列部门及两级属地政府依法在各自职责范围内办理保护工作。 -/
inductive HeritageAuthority where
  | developmentReform | finance | environment | publicSecurity | fireService
  | construction | planning | transport | water | land | forestry | commerce
  | yanhuGovernment | jiezhouGovernment | other
def heritageDuty (authority : HeritageAuthority) (withinRemit : Bool) : Bool :=
  match authority with
  | .other => false
  | _ => withinRemit
theorem outsideRemitNoDuty (authority : HeritageAuthority) :
    heritageDuty authority false = false := by cases authority <;> rfl
example : heritageDuty .yanhuGovernment true = true := rfl
example : heritageDuty .other true = false := rfl
```

</details>

> 第七条　关圣文化建筑群保护经费和资金应当专款专用，接受财政、审计等相关部门的监督。

[第 7 条 · 保护经费和资金 · 查看 Lean 形式化](运城市关圣文化建筑群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护经费和资金。保护经费和资金须专款专用，并接受财政、审计等相关部门的监督。 -/
def protectionFundsCompliant (dedicatedUse oversightAccepted : Bool) : Bool :=
  dedicatedUse && oversightAccepted

theorem fundComplianceNeedsBoth (dedicatedUse oversightAccepted : Bool) :
    protectionFundsCompliant dedicatedUse oversightAccepted = true ↔
      dedicatedUse = true ∧ oversightAccepted = true := by
  cases dedicatedUse <;> cases oversightAccepted <;> decide

example : protectionFundsCompliant true true = true := by decide
example : protectionFundsCompliant true false = false := by decide
```

</details>

> 第八条　解州关帝庙的保护范围：结义园，东至钟楼东5米，西至鼓楼西5米，南至规划结义园南侧围墙外20米，北至解州关帝庙影壁南侧；解州关帝庙，东至万代瞻仰坊以东35米（即解州关帝庙东围墙外侧），西至威震华夏坊以西160米，南端至影壁南侧，北至影壁以北600米（即御花园北围墙外5米），北端东、西宽380米，南端与结义园保护范围相接。总面积约25.33公顷。
> 解州关帝庙的一类建设控制地带：以保护范围为基准向西160米、向东120米、向北100米、向南520米；
> 二类建设控制地带：东、南、西侧以解州关帝庙围墙为基准向外各2000米，北侧以御花园北围墙为基准向外1730米。
> 常平关帝庙的保护范围：东至围墙外12米，西至围墙外12米，南至围墙外46米，北至围墙外50米。总面积约3.12公顷。
> 常平关帝庙的一类建设控制地带：依保护范围为基准，向东35米，向西50米，向北50米，向南3000米，总面积约9.39公顷；二类建设控制地带：一类建设控制地带外东、西、北均3000米，南同一类建设控制地带，总面积约3868.5公顷。

[第 8 条 · 保护范围及建设控制地带 · 查看 Lean 形式化](运城市关圣文化建筑群保护条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围及建设控制地带。以东、西、北、南次序记录两庙控制地带界限，区分保护范围、围墙和一类界线等起算基准。 -/
inductive BoundaryOrigin where
  | protectionBoundary | templeWall | gardenNorthWall | firstZoneBoundary | sameAsFirst
  deriving DecidableEq
abbrev BoundaryOffset := BoundaryOrigin × Nat
def jiezhouFirst : List BoundaryOffset :=
  [(.protectionBoundary, 120), (.protectionBoundary, 160),
   (.protectionBoundary, 100), (.protectionBoundary, 520)]
def jiezhouSecond : List BoundaryOffset :=
  [(.templeWall, 2000), (.templeWall, 2000), (.gardenNorthWall, 1730), (.templeWall, 2000)]
def changpingProtection : List BoundaryOffset :=
  [(.templeWall, 12), (.templeWall, 12), (.templeWall, 50), (.templeWall, 46)]
def changpingFirst : List BoundaryOffset :=
  [(.protectionBoundary, 35), (.protectionBoundary, 50),
   (.protectionBoundary, 50), (.protectionBoundary, 3000)]
def changpingSecond : List BoundaryOffset :=
  [(.firstZoneBoundary, 3000), (.firstZoneBoundary, 3000),
   (.firstZoneBoundary, 3000), (.sameAsFirst, 0)]
def jiezhouGardenBoundaries : List String :=
  ["钟楼东5米", "鼓楼西5米", "解州关帝庙影壁南侧", "规划结义园南侧围墙外20米"]
def jiezhouTempleBoundaries : List String :=
  ["万代瞻仰坊东35米", "威震华夏坊西160米", "影壁北600米", "影壁南侧"]
def jiezhouTempleBoundaryReferences : List String :=
  ["解州关帝庙东围墙外侧", "威震华夏坊以西", "御花园北围墙外5米", "接结义园保护范围"]
def jiezhouNorthWidthMetres : Nat := 380
def approximateHeritageAreasSqMetres : List Nat := [253300,31200,93900,38685000]
theorem jiezhouSecondNorthGardenWall : jiezhouSecond[2]? = some (.gardenNorthWall, 1730) := rfl
example : changpingSecond[3]? = some (.sameAsFirst, 0) := rfl
example : changpingProtection[2]? ≠ some (.templeWall, 46) := by decide
```

</details>

> 第九条　在关圣文化建筑群保护范围内，不得进行建设工程或者爆破、钻探、挖掘等影响建筑物安全的作业。
> 因特殊情况需要，在关圣文化建筑群保护范围内建设与关圣文化建筑群有关的建筑物、构筑物或者进行爆破、钻探、挖掘等作业的，应当依法办理相关手续。

[第 9 条 · 保护范围内的建设审批 · 查看 Lean 形式化](运城市关圣文化建筑群保护条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的建设审批。保护范围内工程及影响建筑物安全的作业原则禁止。特殊需要的相关建设和所涉作业仍须依法办理手续。 -/
inductive HeritageWork where
  | relatedConstruction | otherConstruction | safetyAffectingWork | other
inductive WorkDisposition where
  | prohibited | procedureRequired | outsideProvision
  deriving DecidableEq
def heritageWorkDisposition (inProtectionArea specialNeed : Bool)
    (work : HeritageWork) : WorkDisposition :=
  if inProtectionArea then
    match work with
    | .relatedConstruction | .safetyAffectingWork =>
        if specialNeed then .procedureRequired else .prohibited
    | .otherConstruction => .prohibited
    | .other => .outsideProvision
  else .outsideProvision
theorem relatedConstructionRequiresProcedure :
    heritageWorkDisposition true true .relatedConstruction = .procedureRequired := rfl
example : heritageWorkDisposition true false .relatedConstruction = .prohibited := rfl
example : heritageWorkDisposition false true .relatedConstruction ≠ .procedureRequired := by decide
```

</details>

> 第十一条　在关圣文化建筑群保护范围和建设控制地带内，不得进行燃放孔明灯、排放废水废气废渣、损毁古树名木、栽植未经检疫的树（草）种等影响文物安全和环境的活动。

[第 11 条 · 保护区和建设控制地带内的禁止活动 · 查看 Lean 形式化](运城市关圣文化建筑群保护条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区和建设控制地带内的禁止活动。两类地域内禁止所列影响文物安全和环境的行为。 -/
inductive HeritageZone where
  | protectedArea | constructionControl | outside
inductive HeritageActivity where
  | skyLantern | dischargeWastewater | dischargeWasteGas | dischargeWasteResidue
  | damageOldTree | plantUninspectedSpecies | otherHarmfulActivity | other
def heritageActivityBanned (zone : HeritageZone) (activity : HeritageActivity) : Bool :=
  match zone, activity with
  | .outside, _ | _, .other => false
  | _, _ => true
theorem oldTreeDamageBannedInBothZones :
    (heritageActivityBanned .protectedArea .damageOldTree &&
      heritageActivityBanned .constructionControl .damageOldTree) = true := rfl
example : heritageActivityBanned .constructionControl .dischargeWastewater = true := rfl
example : heritageActivityBanned .outside .damageOldTree = false := rfl
```

</details>

> 第十七条　违反本条例第十二条第（一）、（二）、（三）项的规定，由关圣文化建筑群保护管理机构予以制止；违反第（四）项的规定，由关圣文化建筑群保护管理机构予以警告，责令恢复原状，可以处二百元以下的罚款；违反第（五）项的规定，由关圣文化建筑群保护管理机构予以警告，并处二百元以下的罚款。

[第 17 条 · 违反第十二条第四、五项规定的罚款 · 查看 Lean 形式化](运城市关圣文化建筑群保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十二条第四、五项规定的罚款。违反第四项时可以处二百元以下罚款；违反第五项时须并处二百元以下罚款。两项均须警告，第四项还须责令恢复原状。 -/
inductive FineViolation where
  | itemFour
  | itemFive

def compliantSanction (violation : FineViolation) (warning restorationOrder : Bool)
    (fine : Option Nat) : Bool :=
  warning && (match violation with
    | .itemFour => restorationOrder && (match fine with
        | none => true
        | some amount => decide (amount ≤ 200))
    | .itemFive => match fine with
        | none => false
        | some amount => decide (amount ≤ 200))

theorem omittingFineDistinguishesItems (warning restorationOrder : Bool) :
    compliantSanction .itemFour warning restorationOrder none =
      (warning && restorationOrder) ∧
    compliantSanction .itemFive warning restorationOrder none = false := by
  cases warning <;> cases restorationOrder <;> decide

example : compliantSanction .itemFive true false (some 200) = true := by decide
example : compliantSanction .itemFive true false (some 201) = false := by decide
```

</details>

### [运城市农村环境卫生管理办法](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef)

索引公布日 2026-08-07，施行日 2026-08-07。

> 第三条　农村环境卫生管理应当坚持政府主导、村民参与、因地制宜、注重长效的原则，逐步实现农村环境卫生管理的规范化、精细化和长效化。

[第 3 条 · 农村环境卫生管理的原则 · 查看 Lean 形式化](运城市农村环境卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村环境卫生管理的原则。列举政府主导、村民参与、因地制宜、注重长效四项原则。 -/
def managementPrinciples (governmentLead villagersParticipate localAdaptation longTermFocus : Bool) : Bool :=
  governmentLead && villagersParticipate && localAdaptation && longTermFocus

theorem managementPrinciplesRequireParticipation (governmentLead localAdaptation longTermFocus : Bool) :
    managementPrinciples governmentLead false localAdaptation longTermFocus = false := by
  cases governmentLead <;> rfl

example : managementPrinciples true true true true = true := by decide
example : managementPrinciples true true false true = false := by decide
```

</details>

> 第十四条　农村生活垃圾不得丢弃、扬撒、倾倒和堆放在以下区域：
> （一）公路路面、公路用地范围内和桥梁、涵洞两侧；
> （二）铁路线路安全保护区；
> （三）沟渠、池塘、河流、湖泊和水库等水体；
> （四）林带、绿地和绿篱等公共区域；
> （五）其他非指定的地点。

[第 14 条 · 农村生活垃圾的禁止行为及地点 · 查看 Lean 形式化](运城市农村环境卫生管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾的禁止行为及地点。列举四种垃圾处置行为和禁止地点，并以其他非指定地点兜底。 -/
inductive RuralWasteAction where
  | discard | scatter | dump | pile | collect

def ruralWasteForbidden (action : RuralWasteAction) (listedLocation designated : Bool) : Bool :=
  match action with
  | .discard | .scatter | .dump | .pile => listedLocation || !designated
  | .collect => false

theorem listedSitesProhibitDumping (designated : Bool) :
    ruralWasteForbidden .dump true designated = true := by
  rfl

example : ruralWasteForbidden .pile false false = true := by decide
example : ruralWasteForbidden .scatter false true = false := by decide
```

</details>

> 第二十六条　县（市、区）人民政府自然资源主管部门将农村生活垃圾处理、公共厕所和农村污水处理等设施建设用地纳入土地利用总体规划、村庄规划和乡镇总体规划。

[第 26 条 · 全文 · 查看 Lean 形式化](运城市农村环境卫生管理办法.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。县市区自然资源主管部门应将所列农村设施用地纳入土地利用总体规划、村庄规划和乡镇总体规划。 -/
def ruralLandPlanRequirement26 (countyLevelNaturalResources facilityLand wasteTreatment publicToilet wastewater : Bool) : Bool := countyLevelNaturalResources && facilityLand && (wasteTreatment || publicToilet || wastewater)
theorem ruralLandPlanRequirement26Positive : ruralLandPlanRequirement26 true true false true false = true := rfl
example : ruralLandPlanRequirement26 true true false true false = true := rfl
example : ruralLandPlanRequirement26 false true true false true = false := rfl
```

</details>

### [运城市古堆泉水资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75)

索引公布日 2023-04-13，施行日 2023-05-01。

> 第七条　古堆泉水资源保护范围:东至新绛县与襄汾县界，南至新绛县蔡村---古堆村---尚书村---义泉村，西至新绛县蔡村---程官庄村，北至新绛县程官庄村---新绛县与襄汾县界。

[第 7 条 · 古堆泉水资源保护范围 · 查看 Lean 形式化](运城市古堆泉水资源保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古堆泉水资源保护范围。按方位记录原条列出的行政边界及沿线村落。 -/
inductive CompassDirection where
  | east | south | west | north
def springProtectionBoundary : CompassDirection → List String
  | .east => ["新绛县与襄汾县界"]
  | .south => ["新绛县蔡村", "古堆村", "尚书村", "义泉村"]
  | .west => ["新绛县蔡村", "程官庄村"]
  | .north => ["新绛县程官庄村", "新绛县与襄汾县界"]
theorem westBoundaryFromCaiToCheng :
    springProtectionBoundary .west = ["新绛县蔡村", "程官庄村"] := rfl
example : (springProtectionBoundary .south).length = 4 := rfl
example : (springProtectionBoundary .north).length ≠ 1 := by decide
```

</details>

> 第八条　古堆泉水资源重点保护区范围:东至新绛县古堆村东，南至新绛县冯古庄村，西至新绛县蔡村，北至新绛县泽掌村北。

[第 8 条 · 古堆泉水资源重点保护区 · 查看 Lean 形式化](运城市古堆泉水资源保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古堆泉水资源重点保护区。列定重点保护区的四至。 -/
inductive KeyZoneDirection where
  | east | south | west | north
def keyZoneBoundary : KeyZoneDirection → String
  | .east => "新绛县古堆村东"
  | .south => "新绛县冯古庄村"
  | .west => "新绛县蔡村"
  | .north => "新绛县泽掌村北"
theorem keyZoneNorthOfZezhang : keyZoneBoundary .north = "新绛县泽掌村北" := rfl
example : keyZoneBoundary .south = "新绛县冯古庄村" := rfl
example : keyZoneBoundary .east ≠ keyZoneBoundary .west := by decide
```

</details>

> 第十条　古堆泉取水实行总量控制，不得超过省人民政府水行政主管部门确定的可开采总量，并应当符合井点总体布局和取水层位的要求。

[第 10 条 · 取水合规的三个条件 · 查看 Lean 形式化](运城市古堆泉水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水合规的三个条件。取水总量不得超过省水行政主管部门确定的可开采总量，且须符合井点总体布局和取水层位 -/
def withdrawalMeetsArticleTen (aggregate provincialCap : Nat) (layout layer : Bool) : Bool :=
  decide (aggregate ≤ provincialCap) && layout && layer

theorem capEqualityWithLayoutAndLayer (cap : Nat) :
    withdrawalMeetsArticleTen cap cap true true = true := by
  simp [withdrawalMeetsArticleTen]

example : withdrawalMeetsArticleTen 12 12 true true = true := by decide
example : withdrawalMeetsArticleTen 13 12 true true = false := by decide
example : withdrawalMeetsArticleTen 10 12 false true = false := by decide
example : withdrawalMeetsArticleTen 10 12 true false = false := by decide
```

</details>

> 第十一条　市、新绛县人民政府水行政主管部门应当结合古堆泉水资源变化情况和利用状况，依法对古堆泉水资源保护范围内取得取水权的单位和个人取水量进行调整。

[第 11 条 · 取水量调整的对象和考虑因素 · 查看 Lean 形式化](运城市古堆泉水资源保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水量调整的对象和考虑因素。市、新绛县水行政主管部门调整保护范围内已取得取水权的单位或个人的取水量，须兼顾资源变化与利用状况 -/
def withdrawalAdjustableUnderArticleEleven (withinProtectionArea hasWithdrawalRight : Bool) :
    Bool :=
  withinProtectionArea && hasWithdrawalRight

def adjustmentFactorsCovered (resourceChanges useStatus : Bool) : Bool :=
  resourceChanges && useStatus

theorem considerationRequiresUseStatus (resourceChanges : Bool) :
    adjustmentFactorsCovered resourceChanges false = false := by
  simp [adjustmentFactorsCovered]

example : withdrawalAdjustableUnderArticleEleven true true = true := by decide
example : withdrawalAdjustableUnderArticleEleven true false = false := by decide
example : adjustmentFactorsCovered true true = true := by decide
example : adjustmentFactorsCovered false true = false := by decide
```

</details>

### [运城市国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1)

索引公布日 2023-08-04，施行日 2023-09-01。

> 第七条　市、国家湿地公园所在地的县（市、区）人民政府支持开展国家湿地公园保护科学技术研究开发和应用推广，鼓励校地联合开展研究，加强专业技术人才培养，提高科学技术水平。

[第 7 条 · 国家湿地公园保护科研支持 · 查看 Lean 形式化](运城市国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家湿地公园保护科研支持。市政府和公园所在地的县级政府支持保护科技的研发及应用推广 -/
inductive ResearchSupportActor where
  | cityGovernment | countyGovernment (hostsPark : Bool) | other

inductive ResearchSupportActivity where
  | researchAndDevelopment | applicationAndPromotion | other

def researchSupportApplies (actor : ResearchSupportActor)
    (activity : ResearchSupportActivity) (parkProtectionTopic : Bool) : Bool :=
  let competent := match actor with
    | .cityGovernment => true
    | .countyGovernment hostsPark => hostsPark
    | .other => false
  let covered := match activity with
    | .researchAndDevelopment | .applicationAndPromotion => true
    | .other => false
  competent && covered && parkProtectionTopic

theorem countyPromotionRequiresProtectionTopic (parkProtectionTopic : Bool) :
    researchSupportApplies (.countyGovernment true) .applicationAndPromotion
        parkProtectionTopic = parkProtectionTopic := by
  cases parkProtectionTopic <;> rfl

example : researchSupportApplies .cityGovernment .researchAndDevelopment true = true := rfl
example :
    researchSupportApplies (.countyGovernment false) .researchAndDevelopment true = false :=
  rfl
```

</details>

> 第十二条　市、国家湿地公园所在地的县（市、区）人民政府林业草原主管部门和国家湿地公园管理机构应当加强国家湿地公园及其外围保护地带的植被恢复、病虫害防治和防火工作，保护植被的生长和繁殖环境。

[第 12 条 · 植被恢复的职责范围 · 查看 Lean 形式化](运城市国家湿地公园保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 植被恢复的职责范围。市林业草原主管部门、公园所在地县级林业草原主管部门和公园管理机构应加强公园及外围保护地带的植被恢复 -/
inductive RestorationActor where
  | cityForestryAuthority | countyForestryAuthority (hostsPark : Bool) | parkManager | other

inductive RestorationArea where
  | park | surroundingProtectionZone | other

def restorationDutyApplies (actor : RestorationActor) (area : RestorationArea) : Bool :=
  let responsible := match actor with
    | .cityForestryAuthority | .parkManager => true
    | .countyForestryAuthority hostsPark => hostsPark
    | .other => false
  let covered := match area with
    | .park | .surroundingProtectionZone => true
    | .other => false
  responsible && covered

theorem parkManagerRestorationCoverage :
    restorationDutyApplies .parkManager .park = true ∧
      restorationDutyApplies .parkManager .surroundingProtectionZone = true := by decide

example : restorationDutyApplies .cityForestryAuthority .park = true := rfl
example :
    restorationDutyApplies (.countyForestryAuthority false) .surroundingProtectionZone =
      false := rfl
```

</details>

### [运城市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e)

索引公布日 2021-11-29，施行日 2022-01-01。

> 第三条　本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。

[第 3 条 · 建筑垃圾的定义 · 查看 Lean 形式化](运城市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾的定义。区分建设或施工单位的建设拆除活动与居民房屋装修活动，并要求产生物属于弃土、弃料或其他固体废物 -/
inductive WasteOrigin where
  | constructionOrDemolitionByConstructionEntity
  | residentialHouseDecoration
  | other

inductive WasteMaterial where
  | discardedSoil
  | discardedMaterials
  | otherSolidWaste
  | other

def isConstructionWaste (origin : WasteOrigin) (material : WasteMaterial) : Bool :=
  match origin, material with
  | .other, _ | _, .other => false
  | _, _ => true

theorem residentialDecorationSolidWasteQualifies :
    isConstructionWaste .residentialHouseDecoration .otherSolidWaste = true := by decide

example : isConstructionWaste .constructionOrDemolitionByConstructionEntity .discardedSoil = true := by
  decide
example : isConstructionWaste .other .discardedSoil = false := by decide
example : isConstructionWaste .residentialHouseDecoration .other = false := by decide
```

</details>

> 第十二条　任何单位和个人不得将建筑垃圾混入生活垃圾，不得将危险废物混入建筑垃圾，不得擅自设立弃置场受纳建筑垃圾。

[第 12 条 · 混入垃圾与擅设弃置场的禁止 · 查看 Lean 形式化](运城市城市建筑垃圾管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 混入垃圾与擅设弃置场的禁止。禁止将建筑垃圾混入生活垃圾、将危险废物混入建筑垃圾和擅设弃置场受纳建筑垃圾 -/
def violatesWasteDisposalProhibition
    (constructionIntoHousehold hazardousIntoConstruction establishesReceivingSite siteAuthorized :
      Bool) : Bool :=
  constructionIntoHousehold || hazardousIntoConstruction ||
    (establishesReceivingSite && !siteAuthorized)

theorem unauthorizedDisposalSiteSuffices (constructionMixed hazardousMixed : Bool) :
    violatesWasteDisposalProhibition constructionMixed hazardousMixed true false = true := by
  cases constructionMixed <;> cases hazardousMixed <;> decide

example : violatesWasteDisposalProhibition false true false false = true := by decide
example : violatesWasteDisposalProhibition false false true true = false := by decide
```

</details>

### [运城市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2)

索引公布日 2019-12-10，施行日 2020-03-01。

> 第二十九条　违反本条例第十五条第二款规定，机动车向大气排放污染物超过规定的排放标准，或者正常状态下排放黑烟等明显可视大气污染物的机动车上道路行驶的，由市、县（市、区）人民政府公安机关交通管理部门依法予以处罚。

[第 29 条 · 机动车排放违法的处罚触发情形 · 查看 Lean 形式化](运城市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车排放违法的处罚触发情形。机动车排放超标，或正常状态下排放明显可视污染物的机动车上道路行驶，由市或县级公安机关交通管理部门依法处罚 -/
def triggersArticle29 (aboveStandard normalState visiblyPolluting onRoad : Bool) : Bool :=
  aboveStandard || (normalState && visiblyPolluting && onRoad)

theorem visibleEmissionBranchRequiresAllConditions
    (normalState visiblyPolluting onRoad : Bool) :
    triggersArticle29 false normalState visiblyPolluting onRoad = true ↔
      normalState = true ∧ visiblyPolluting = true ∧ onRoad = true := by
  cases normalState <;> cases visiblyPolluting <;> cases onRoad <;> decide

example : triggersArticle29 true false false false = true := by decide
example : triggersArticle29 false true true true = true := by decide
example : triggersArticle29 false true true false = false := by decide
example : triggersArticle29 false false true true = false := by decide
```

</details>

### [运城市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5)

索引公布日 2025-06-11，施行日 2025-11-01。

> 第三条　居民住宅区消防安全管理工作贯彻预防为主、防消结合的方针，建立健全社会化的消防工作网络，增强居民住宅区的火灾防控能力。

[第 3 条 · 治理方针 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理方针。预防、防消结合与社会化网络建设共同纳入治理 -/
def governanceApproach (preventionFirst preventionAndResponse communityNetwork : Bool) : Bool :=
  preventionFirst && preventionAndResponse && communityNetwork

theorem governance_needs_network (preventionFirst preventionAndResponse : Bool) :
    governanceApproach preventionFirst preventionAndResponse false = false := by
  simp [governanceApproach]

example : governanceApproach true true true = true := by decide
example : governanceApproach false true true = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府负责本行政区域内的居民住宅区消防安全管理工作，保障工作经费，将居民住宅区消防安全管理纳入基层社会治理和网格化综合管理范围，督促本级人民政府有关部门和下级人民政府履行居民住宅区消防安全管理职责。
> 乡镇人民政府、街道办事处应当落实基层社会消防安全治理和消防安全网格化管理措施，指导、支持和帮助村民委员会、居民委员会开展消防安全组织建立、消防安全管理人培训、灭火应急预案制定等群众性消防工作；做好居民住宅区消防宣传、巡查、隐患排查和督促整改，协助开展火灾现场保护和火灾事故处理等工作；根据当地经济发展和消防工作的需要，建立专职消防队、志愿消防队，并为村民委员会、居民委员会建立志愿消防队或者微型消防站提供必要的经费支持。
> 村民委员会、居民委员会应当组织制定防火安全公约和灭火应急预案，建立消防安全组织，确定消防安全管理人，进行防火安全检查，开展消防宣传教育、消防演练、防火巡查、初起火灾扑救和救援救助等工作；督促物业服务企业履行消防安全责任；根据需要建立志愿消防队或者微型消防站，开展群众性自防自救工作；协助开展火灾扑救、火灾现场保护和火灾事故处理等工作；帮助孤寡老人、独居残疾人和瘫痪病人等行动不便人员排查并消除火灾隐患。

[第 4 条 · 各层级普通行政职责 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各层级普通行政职责。市县经费与督促、乡镇街道支持基层治理、村居委会督促物业分层落实 -/
def municipalGovernance (funding grassroots grid supervision : Bool) : Bool :=
  funding && grassroots && grid && supervision

def townshipSupport (grassroots grid committeeGuidance : Bool) : Bool :=
  grassroots && grid && committeeGuidance

def committeeGovernance (rules organization manager propertyOversight : Bool) : Bool :=
  rules && organization && manager && propertyOversight

theorem municipal_funding_required (grassroots grid supervision : Bool) :
    municipalGovernance false grassroots grid supervision = false := by
  simp [municipalGovernance]

example : municipalGovernance true true true true = true ∧
    townshipSupport true true true = true ∧ committeeGovernance true true true true = true := by decide
example : townshipSupport true false true = false ∧
    committeeGovernance true true true false = false := by decide
```

</details>

> 第十一条　任何单位和个人都有维护居民住宅区消防安全、保护消防设施、预防火灾、报告火警的义务，有权对危害消防安全的行为进行制止和举报。

[第 11 条 · 单位和个人的权利义务 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人的权利义务。维护安全、保护设施、预防火灾和报告火警均属义务，制止和举报属于权利 -/
def generalDuties (maintains protects prevents reportsAlarm : Bool) : Bool :=
  maintains && protects && prevents && reportsAlarm

inductive ResponseRight where
  | stopHarm | reportHarm | omitAlarmReport
  deriving DecidableEq

def hasResponseRight : ResponseRight → Bool
  | .stopHarm | .reportHarm => true
  | .omitAlarmReport => false

theorem alarm_reporting_required (maintains protects prevents : Bool) :
    generalDuties maintains protects prevents false = false := by
  simp [generalDuties]

example : generalDuties true true true true = true ∧ hasResponseRight .reportHarm = true := by decide
example : hasResponseRight .omitAlarmReport = false := by decide
```

</details>

> 第十二条　居民住宅区的物业服务企业应当履行下列消防安全职责：
> （一）落实消防安全制度，对物业服务人员进行消防安全培训；
> （二）开展经常性的消防宣传教育；
> （三）在物业管理区域显著位置定期公示消防安全管理相关信息，定期向业主委员会和业主通报消防安全情况、提示消防安全风险；
> （四）在每栋住宅建筑的显著位置公示消防安全管理人的姓名、联系方式和责任；
> （五）在高层住宅建筑每层楼梯疏散通道的显著位置张贴楼层标识；
> （六）查看消防产品合格证明、产品标识和有关证书，选用符合市场准入的、合格的消防产品；
> （七）对物业管理区域内的共用消防设施、器材及消防安全标志进行维护管理和更新，确保完好有效；
> （八）保障疏散通道、安全出口、消防车通道畅通，消防车登高操作场地不被占用；
> （九）每日至少进行一次防火巡查，每月至少进行一次防火检查，每年至少对建筑共用消防设施进行一次全面检测，及时发现和消除火灾隐患；
> （十）制定灭火和应急疏散预案，每年至少组织业主、物业使用人开展一次消防演练；
> （十一）发生火灾后，立即启动灭火和应急疏散预案，组织自防自救和人员疏散，实施初起火灾扑救，并保护火灾现场，协助火灾事故调查；
> （十二）督促业主、物业使用人遵守消防安全管理规定，对业主、物业使用人违反消防安全管理规定的行为予以劝阻、制止；对不听劝阻、制止的，向消防救援机构或者其他负有消防安全监督管理职责的部门报告；
> （十三）法律、法规规定的其他消防安全职责。
> 未选聘物业服务企业的居民住宅区，由业主委员会或者物业管理委员会负责消防安全管理和共用消防设施、器材的维护；未成立业主委员会或者物业管理委员会的，由村民委员会、居民委员会负责。

[第 12 条 · 行政职责和管理主体的递补 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政职责和管理主体的递补。物业企业优先，未选聘时由业主委员会或者物业管理委员会承担，委员会均未成立时由村居委会承担 -/
inductive ManagementBody where
  | propertyCompany | ownersOrPropertyCommittee | villageOrResidentsCommittee
  deriving DecidableEq

def managementBody (hasCompany hasCommittee : Bool) : ManagementBody :=
  if hasCompany then .propertyCompany
  else if hasCommittee then .ownersOrPropertyCommittee
  else .villageOrResidentsCommittee

def propertyDisclosure (prominentRegular noticesToOwners managerInfoAtEachBuilding : Bool) : Bool :=
  prominentRegular && noticesToOwners && managerInfoAtEachBuilding

theorem community_committee_fallback :
    managementBody false false = .villageOrResidentsCommittee := rfl

example : managementBody false true = .ownersOrPropertyCommittee ∧
    propertyDisclosure true true true = true := by decide
example : managementBody true true ≠ .villageOrResidentsCommittee ∧
    propertyDisclosure true true false = false := by decide
```

</details>

> 第十三条　居民住宅区的业主大会、业主委员会应当依法履行下列消防安全职责：
> （一）制定居民住宅区消防安全管理规约；
> （二）作出有关消防安全管理工作的决定；
> （三）督促业主、物业使用人履行消防安全管理规定，落实管理规约和物业服务合同约定的消防安全事项；
> （四）监督物业服务企业履行消防安全职责；
> （五）配合消防救援机构和其他负有消防安全监督管理职责的部门、村民委员会、居民委员会履行消防安全管理职责；
> （六）将业主共有部分的经营收益、申请的专项维修资金或者筹集的维修资金，用于共用消防设施、器材的维修、更新或者改造；
> （七）法律、法规规定的其他消防安全职责。

[第 13 条 · 共同治理与资金用途 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同治理与资金用途。业主组织的规约、决定、督促、监督与配合并行，列明的资金用于共用消防设施器材的维修更新改造 -/
inductive OwnersFundingUse where
  | sharedRepair | sharedRenewal | sharedAlteration | privateRepair
  deriving DecidableEq

def permittedOwnersFundingUse : OwnersFundingUse → Bool
  | .sharedRepair | .sharedRenewal | .sharedAlteration => true
  | .privateRepair => false

def ownersGovernance (rules decisions prompts oversight cooperation : Bool) : Bool :=
  rules && decisions && prompts && oversight && cooperation

theorem shared_funds_exclude_private_repair :
    permittedOwnersFundingUse .privateRepair = false := rfl

example : permittedOwnersFundingUse .sharedRenewal = true ∧
    ownersGovernance true true true true true = true := by decide
example : ownersGovernance true true true true false = false := by decide
```

</details>

> 第十六条　消防救援机构和其他负有消防安全监督管理职责的部门依法对居民住宅区进行消防监督检查，督促物业服务企业、业主、物业使用人等履行消防安全责任；对监督检查中发现的火灾隐患，应当通知有关单位或者个人立即采取措施，消除隐患。

[第 16 条 · 监督检查后的通知 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查后的通知。有监督职责的部门发现隐患时应通知有关单位或个人立即采取措施 -/
def correctiveNoticeRequired (authorizedDepartment discoveredInInspection : Bool) : Bool :=
  authorizedDepartment && discoveredInInspection

theorem detected_hazard_requires_notice (discovered : Bool) :
    correctiveNoticeRequired true discovered = discovered := by
  simp [correctiveNoticeRequired]

example : correctiveNoticeRequired true true = true := by decide
example : correctiveNoticeRequired true false = false ∧
    correctiveNoticeRequired false true = false := by decide
```

</details>

> 第十九条　城镇老旧小区改造应当按照“能改则改”的原则，将居民住宅区的共用消防设施纳入改造范围。

[第 19 条 · 老旧小区改造范围 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老旧小区改造范围。按能改则改将共用消防设施纳入城镇老旧小区改造范围 -/
def requiresSharedFacilitiesInScope (urbanOldNeighborhoodProject feasible : Bool) : Bool :=
  urbanOldNeighborhoodProject && feasible

theorem feasible_old_neighborhood_work_includes_shared_facilities (feasible : Bool) :
    requiresSharedFacilitiesInScope true feasible = feasible := by
  simp [requiresSharedFacilitiesInScope]

example : requiresSharedFacilitiesInScope true true = true := by decide
example : requiresSharedFacilitiesInScope false true = false := by decide
```

</details>

> 第二十三条　任何单位和个人不得在居民住宅区内实施下列行为：
> （一）占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高操作场地，或者在消防车通道与建筑消防扑救面之间设置妨碍消防车操作的障碍物；
> （二）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距，遮挡疏散指示标志、应急照明灯；
> （三）在防火间距、消防车通道、疏散通道、楼道、楼梯间、前室、屋顶疏散平台等部位搭建建（构）筑物、堆放杂物等或者锁闭安全出口；
> （四）妨碍防火门、防火卷帘的正常使用，或者拆除防火门、防火卷帘；
> （五）擅自改变楼梯间、前室等共用区域使用性质；
> （六）擅自变更建筑使用功能、防火分隔，改变防火分区、防烟分区、疏散通道等；
> （七）破坏住宅建筑电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
> （八）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备和用具；
> （九）违反安全用电规定，安装、使用不合格电器产品；
> （十）违反规定进行电焊、气焊、气割等明火作业；
> （十一）使用泡沫夹芯板等国家明令禁止的易燃、可燃材料进行装饰、装修；
> （十二）违反消防安全管理规定，对建筑物外立面进行装修、装饰，影响建筑防火、防烟性能和灭火救援；
> （十三）其他影响消防安全的行为。

[第 23 条 · 第五项共用区域用途管理 · 查看 Lean 形式化](运城市居民住宅区消防安全管理条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项共用区域用途管理。居民住宅区内单位和个人不得擅自改变共用区域使用性质 -/
def unauthorizedSharedUseChange (inResidentialArea changesSharedUse authorized : Bool) : Bool :=
  inResidentialArea && changesSharedUse && !authorized

theorem authorized_change_is_outside_item_five (inArea changesUse : Bool) :
    unauthorizedSharedUseChange inArea changesUse true = false := by
  simp [unauthorizedSharedUseChange]

example : unauthorizedSharedUseChange true true false = true := by decide
example : unauthorizedSharedUseChange true false false = false := by decide
```

</details>

### [运城市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31)

索引公布日 2020-12-10，施行日 2021-01-01。

> 第二十一条　行政审批服务、公共资源交易、公用事业以及金融、邮政、电信、医院、交通、宾馆等行业应当将文明行为规范纳入服务标准和行业规范，发挥文明服务示范作用，提供优质高效服务。

[第 21 条 · 所列行业的服务要求 · 查看 Lean 形式化](运城市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行业的服务要求。检查是否纳入服务标准和行业规范、发挥示范作用并提供优质高效服务 -/
def serviceProviderMeetsCivilConductRequirements
    (inServiceStandards inIndustryRules demonstratesCivilService
     offersQualityEfficientService : Bool) : Bool :=
  inServiceStandards && inIndustryRules && demonstratesCivilService &&
    offersQualityEfficientService

theorem service_standards_do_not_replace_industry_rules
    (demonstrates provides : Bool) :
    serviceProviderMeetsCivilConductRequirements true false demonstrates provides = false := by
  simp [serviceProviderMeetsCivilConductRequirements]

example : serviceProviderMeetsCivilConductRequirements true true true true = true := by
  decide
example : serviceProviderMeetsCivilConductRequirements true true true false = false := by
  decide
```

</details>

> 第二十四条　家庭应当注重培育和传承优良家风家训，父母或者其他监护人应当以身作则，教育、引导未成年子女或者其他被监护人遵守文明行为规范。

[第 24 条 · 家庭与监护人要求 · 查看 Lean 形式化](运城市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭与监护人要求。在适用的家庭和监护关系中检查家风家训的培育传承、监护人示范和对被监护人的教育引导 -/
def familyConductRequirementsMet
    (cultivatesTraditions passesOnTraditions leadsByExample educatesAndGuides : Bool) : Bool :=
  cultivatesTraditions && passesOnTraditions && leadsByExample && educatesAndGuides

theorem guardian_education_alone_incomplete (cultivates passesOn : Bool) :
    familyConductRequirementsMet cultivates passesOn false true = false := by
  simp [familyConductRequirementsMet]

example : familyConductRequirementsMet true true true true = true := by decide
example : familyConductRequirementsMet true true true false = false := by decide
```

</details>

### [运城市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22)

索引公布日 2021-11-29，施行日 2022-01-01。

> 第十条　在城市道路范围内不影响行人、车辆通行的情况下，公安机关交通管理部门可以施划临时停车泊位。
> 公安机关交通管理部门应当根据道路交通状况和车辆停放需求，在老旧住宅小区、学校和公共厕所附近等必要路段施划夜间临时停车泊位或者限时临时停车泊位，并向社会公示。

[第 10 条 · 城市道路临时停车泊位及施划公示 · 查看 Lean 形式化](运城市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路临时停车泊位及施划公示。允许在不影响行人和车辆通行的城市道路内施划临时泊位；必要路段施划夜间或限时泊位，并向社会公示。 -/
def mayMarkTemporarySpaces (urbanRoad blocksPedestrians blocksVehicles : Bool) : Bool :=
  urbanRoad && !blocksPedestrians && !blocksVehicles

def satisfiesRequiredForm (night timeLimited published : Bool) : Bool :=
  (night || timeLimited) && published

theorem publishedTimeLimitedSpacesSatisfyRequiredForm (night : Bool) :
    satisfiesRequiredForm night true true = true := by cases night <;> decide

example : mayMarkTemporarySpaces true false false = true := by decide
example : mayMarkTemporarySpaces true true false = false := by decide
example : satisfiesRequiredForm true false false = false := by decide
```

</details>

> 第十四条　市、县（市、区）人民政府投资建设的公共停车场，所得收入应当用于公共停车场的建设和管理。
> 社会资本投资建设的公共停车场，按照"谁投资、谁受益"的原则，自主经营和管理。

[第 14 条 · 政府投资建设公共停车场的收入用途 · 查看 Lean 形式化](运城市机动车停车场管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资建设公共停车场的收入用途。政府投资建设的公共停车场所得收入用于公共停车场建设和管理。 -/
inductive RevenueUse where
  | construction | management | other
  deriving DecidableEq

def meetsRevenueRestriction (governmentBuiltPublicLot : Bool) (use : RevenueUse) : Bool :=
  !governmentBuiltPublicLot || decide (use = .construction ∨ use = .management)

theorem governmentRevenueCannotFundOtherPurposes :
    meetsRevenueRestriction true .other = false := by decide

example : meetsRevenueRestriction true .construction = true := by decide
example : meetsRevenueRestriction true .other = false := by decide
example : meetsRevenueRestriction true .management = true := by decide
```

</details>

### [运城市涑水河流域生态修复与保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10)

索引公布日 2018-12-10，施行日 2019-02-01。

> 第七条　市、县（市、区）、乡（镇）人民政府应当分级分段设立河长，负责组织领导本行政区域内涑水河及其支流的水资源保护、河湖水域岸线管理保护、水污染防治、水环境治理、水生态修复和执法监管等工作。

[第 7 条 · 涑水河及其支流的河长设置 · 查看 Lean 形式化](运城市涑水河流域生态修复与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涑水河及其支流的河长设置。市、县（市、区）、乡（镇）各级人民政府均应按级别和河段设立河长。 -/
def riverChiefCoverage
    (citySegments countySegments townshipSegments : List Bool) : Bool :=
  citySegments.all id && countySegments.all id && townshipSegments.all id

theorem missing_township_segment_fails (citySegments countySegments remaining : List Bool) :
    riverChiefCoverage citySegments countySegments (false :: remaining) = false := by
  simp [riverChiefCoverage]

example : riverChiefCoverage [true] [true, true] [true] = true := by decide
example : riverChiefCoverage [true] [true, false] [true] = false := by decide
```

</details>

> 第二十七条　涑水河流域内排污企业不得超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物。

[第 27 条 · 涑水河流域内排污企业排放水污染物 · 查看 Lean 形式化](运城市涑水河流域生态修复与保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涑水河流域内排污企业排放水污染物。企业不得超过排放标准或适用的重点水污染物排放总量控制指标。 -/
def prohibitedWaterDischarge
    (dischargeMeasure standard dischargedTotal : Nat) (quota : Option Nat) : Bool :=
  decide (standard < dischargeMeasure) ||
    match quota with
    | none => false
    | some limit => decide (limit < dischargedTotal)

theorem applicable_quota_exceedance_prohibited
    (dischargeMeasure standard dischargedTotal limit : Nat)
    (excess : limit < dischargedTotal) :
    prohibitedWaterDischarge dischargeMeasure standard dischargedTotal (some limit) = true := by
  simp [prohibitedWaterDischarge, excess]

example : prohibitedWaterDischarge 4 4 8 (some 8) = false := by decide
example : prohibitedWaterDischarge 4 4 9 (some 8) = true := by decide
example : prohibitedWaterDischarge 5 4 8 none = true := by decide
```

</details>

### [运城市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604)

索引公布日 2024-10-09，施行日 2024-11-01。

> 第十七条　本条例施行前购置的符合强制性国家标准的电动自行车，自本条例施行之日起三个月内，电动自行车所有人应当向公安机关交通管理部门申请登记。
> 本条例施行前购置的不符合强制性国家标准的电动自行车，其所有人应当自本条例施行之日起三个月内，向公安机关交通管理部门申请办理临时登记，由公安机关交通管理部门发放临时号牌，实行限期退出，过渡期届满不得上道路行驶。具体过渡时限由市人民政府规定。

[第 17 条 · 施行前购置车辆在施行日起三个月内的登记申请 · 查看 Lean 形式化](运城市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行前购置车辆在施行日起三个月内的登记申请。施行前购置的车辆按是否符合强制性国家标准区分登记类型，两类申请均须在施行日起三个月内提出。 -/
inductive RegistrationType where
  | regular | temporary

def priorPurchaseRegistration (purchasedBeforeEffectiveDate withinThreeMonthWindow meetsMandatoryStandards : Bool) :
    Option RegistrationType :=
  if purchasedBeforeEffectiveDate && withinThreeMonthWindow then
    if meetsMandatoryStandards then some .regular else some .temporary
  else
    none

theorem registrationTypeForPriorPurchase (compliant : Bool) :
    priorPurchaseRegistration true true compliant =
      (if compliant then some .regular else some .temporary) := by
  rfl

example : priorPurchaseRegistration true true false = some .temporary := rfl
example : priorPurchaseRegistration true true true = some .regular := rfl
example : priorPurchaseRegistration false true true = none := rfl
example : priorPurchaseRegistration true false false = none := rfl
```

</details>

> 第三十一条　违反本条例规定，情节轻微未影响道路安全通行的，公安机关交通管理部门应当对当事人进行教育，指出违法行为，给予口头警告后放行。

[第 31 条 · 公安机关交通管理部门适用教育、指出违法行为、口头警告后放行的条件 · 查看 Lean 形式化](运城市电动自行车管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关交通管理部门适用教育、指出违法行为、口头警告后放行的条件。违反本条例、情节轻微且未影响道路安全通行时，依法适用该处置。 -/
def warningAndReleaseApplies (violatesOrdinance minor affectsSafeTraffic : Bool) : Bool :=
  violatesOrdinance && minor && !affectsSafeTraffic

theorem trafficImpactExcludesWarningAndRelease :
    warningAndReleaseApplies true true true = false := by
  rfl

example : warningAndReleaseApplies true true false = true := rfl
example : warningAndReleaseApplies true false false = false := rfl
example : warningAndReleaseApplies false true false = false := rfl
```

</details>

### [运城市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8)

索引公布日 2026-04-17，施行日 2026-04-17。

> 第十一条　新建、改建、扩建项目，建设单位应当委托具有相应资质的单位，按照法律、法规和安全技术规范要求，开展电梯井道、底坑、机房和层站等电梯土建工程的设计、施工、监理。
> 设计单位应当根据建筑物的用途、使用需求以及功能要求，按照有关规定和标准对电梯安装、运行所涉及的井道、底坑、机房和层站等建筑结构进行合理设计，并提出电梯选型配置意见。

[第 11 条 · 新建、改建、扩建项目的电梯土建工程委托 · 查看 Lean 形式化](运城市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建项目的电梯土建工程委托。建设单位应委托具备相应资质的单位，依有关法律、法规及安全技术规范要求开展设计、施工和监理。 -/
def civilWorksEntrustmentComplies
    (coveredProject qualified compliantDesign compliantConstruction compliantSupervision : Bool) : Bool :=
  !coveredProject || (qualified && compliantDesign && compliantConstruction && compliantSupervision)

theorem civilWorksEntrustmentConditions (qualified design construction supervision : Bool) :
    civilWorksEntrustmentComplies true qualified design construction supervision = true ↔
      qualified = true ∧ design = true ∧ construction = true ∧ supervision = true := by
  cases qualified <;> cases design <;> cases construction <;> cases supervision <;> decide

example : civilWorksEntrustmentComplies true true true true true = true := by decide
example : civilWorksEntrustmentComplies true true true true false = false := by decide
```

</details>

> 第二十八条　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。电梯维护保养单位应当按照法律、法规、安全技术规范、相关标准和合同的约定进行维护保养，保证维护保养质量，对所维护保养的电梯安全性能负责。

[第 28 条 · 电梯维护保养主体资格 · 查看 Lean 形式化](运城市电梯安全管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯维护保养主体资格。电梯维护保养可以由电梯制造单位进行，也可以由依法取得许可的安装、改造、修理单位进行。 -/
def eligibleMaintenanceProvider (manufacturer licensedServiceUnit : Bool) : Bool :=
  manufacturer || licensedServiceUnit

theorem maintenanceProviderConditions (manufacturer licensedServiceUnit : Bool) :
    eligibleMaintenanceProvider manufacturer licensedServiceUnit = true ↔
      manufacturer = true ∨ licensedServiceUnit = true := by
  cases manufacturer <;> cases licensedServiceUnit <;> decide

example : eligibleMaintenanceProvider false true = true := by decide
example : eligibleMaintenanceProvider false false = false := by decide
```

</details>

### [运城市盐湖保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26)

索引公布日 2020-12-10，施行日 2021-01-01。

> 第七条　任何单位和个人都有依法保护盐湖的义务，有权劝阻、制止和举报破坏盐湖的行为。
> 市、盐湖所在地的县（区）人民政府以及有关部门应当公布举报电话，及时受理举报，依法调查处理，反馈结果，并为举报人保密。

[第 7 条 · 举报处理程序 · 查看 Lean 形式化](运城市盐湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理程序。有关政府和部门应当公布举报电话、及时受理、依法调查处理、反馈结果并为举报人保密。 -/
def reportProcessComplete
    (phonePublished timelyAcceptance lawfulHandling feedback confidentiality : Prop) : Prop :=
  phonePublished ∧ timelyAcceptance ∧ lawfulHandling ∧ feedback ∧ confidentiality

theorem reportProcessIncludesFeedbackAndConfidentiality
    {phonePublished timelyAcceptance lawfulHandling feedback confidentiality : Prop}
    (h : reportProcessComplete
      phonePublished timelyAcceptance lawfulHandling feedback confidentiality) :
    feedback ∧ confidentiality := h.2.2.2

example : reportProcessComplete True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ reportProcessComplete True True True True False :=
  fun h => (reportProcessIncludesFeedbackAndConfidentiality h).2
```

</details>

> 第十一条　在核心保护区内，除国家、省、市重点建设项目外，禁止新建、改建、扩建住宅、宾馆、饭店、培训中心、疗养院等与盐湖生态保护无关的建筑和设施。
> 在一般保护区内进行建设活动的，应当依法经市人民政府有关部门批准。
> 在盐湖保护范围内进行建设活动的，工程建设单位应当制定生态修复方案，做好生态修复以及相应补偿工作。
> 在盐湖保护范围内进行各类活动，涉及文物保护内容的，应当执行文物保护法律、法规的规定。

[第 11 条 · 核心保护区建设禁止及重点建设项目例外 · 查看 Lean 形式化](运城市盐湖保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区建设禁止及重点建设项目例外。在核心保护区内，新建、改建、扩建与盐湖生态保护无关的建筑和设施原则上禁止，国家、省、市重点建设项目除外。 -/
def coreConstructionProhibited (inCore coveredWork unrelatedToEcology
    nationalKey provincialKey municipalKey : Bool) : Bool :=
  inCore && coveredWork && unrelatedToEcology &&
    !(nationalKey || provincialKey || municipalKey)

theorem provincialKeyProjectExempt (nationalKey municipalKey : Bool) :
    coreConstructionProhibited true true true nationalKey true municipalKey = false := by
  cases nationalKey <;> rfl

example : coreConstructionProhibited true true true false false false = true := rfl
example : coreConstructionProhibited true true true false false true = false := rfl
```

</details>

### [运城市蒲津渡与蒲州故城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba)

索引公布日 2026-04-17，施行日 2026-05-01。

> 第三条　遗址的保护对象为：蒲津渡遗址、蒲州故城遗址、蒲州故城护城河遗址、黄河故道遗址及环境等组成的整体。其中，蒲津渡遗址包括埋藏于地下的河堤、石坝和抬升于地面的文物遗存；蒲州故城遗址包括西城和东城，西城包括地上地下的古城墙遗址、瓮城遗址、鼓楼遗址以及埋藏于地下的城内古街道体系和古建筑建筑遗址，东城包括地上地下的古城墙遗址、东城东北角角楼遗址以及埋藏于地下的城内古街道体系和古建筑建筑遗址等。

[第 3 条 · 遗址保护对象 · 查看 Lean 形式化](运城市蒲津渡与蒲州故城遗址保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护对象。遗址及其环境作为整体，渡口和故城含所列遗存。 -/
inductive SitePart where
  | ferryEmbankment | ferryStoneDam | ferryRaisedRelics
  | westWalls | westBarbican | westDrumTower | westStreets | westBuildings
  | eastWalls | eastNortheastTower | eastStreets | eastBuildings
  | moat | formerYellowRiverChannel | setting | unrelated
def siteComplex : SitePart → Bool
  | .unrelated => false
  | _ => true
theorem stoneDamAndEastTowerProtected :
    siteComplex .ferryStoneDam && siteComplex .eastNortheastTower = true := rfl
example : siteComplex .moat && siteComplex .setting = true := rfl
example : siteComplex .unrelated = false := rfl
```

</details>

> 第四条　遗址按照依法划定和公布的区域确定保护范围和建设控制地带。遗址的保护范围为：东至蒲州故城东城墙遗迹外缘向东100米；南至蒲州故城南城墙遗迹外缘向南100米；西至除蒲津渡遗址划至蒲津渡围墙外，其余部分至蒲州故城西城墙遗迹外缘向西100米；北至蒲州故城北城墙遗迹外缘向北100米。遗址的建设控制地带为：东至蒲州故城遗址保护范围线向东延伸300米；南至蒲州故城遗址保护范围线向南延伸300米；西至除蒲津渡围墙向西550米至乡镇道路外，其余部分至蒲州故城遗址保护范围线向西延伸300米；北至蒲州故城遗址保护范围线向北延伸300米。

[第 4 条 · 建设控制地带边界数值 · 查看 Lean 形式化](运城市蒲津渡与蒲州故城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带边界数值。一般边由保护范围线延伸三百米，蒲津渡西段由围墙向西五百五十米至乡镇道路 -/
inductive ControlBoundary where
  | east | south | ordinaryWest | pujinWest | north

def controlExtensionMeters : ControlBoundary → Nat
  | .pujinWest => 550
  | _ => 300

theorem westControlExtensionDifference :
    controlExtensionMeters .pujinWest = controlExtensionMeters .ordinaryWest + 250 := by
  decide

example : controlExtensionMeters .east = 300 := by decide
example : controlExtensionMeters .pujinWest ≠ 300 := by decide
```

</details>

> 第二十一条　对于遗址保护范围内已有的与遗址自然环境、历史风貌不相协调或者危害遗址安全的建筑物、构筑物，永济市人民政府应当逐步予以改造或者依法拆迁。对建筑物、构筑物所有人造成损失的，依法给予公平、合理的补偿。

[第 21 条 · 改造或拆迁及所有人补偿 · 查看 Lean 形式化](运城市蒲津渡与蒲州故城遗址保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改造或拆迁及所有人补偿。保护范围内已有建筑物或构筑物在不协调或危害安全时纳入改造或拆迁；造成所有人损失时依法补偿 -/
def needsStructureRemediation (insideProtectionArea existingStructure incompatible threatensSafety : Bool) : Bool :=
  insideProtectionArea && existingStructure && (incompatible || threatensSafety)

def needsOwnerCompensation (insideProtectionArea existingStructure incompatible threatensSafety ownerLoss : Bool) : Bool :=
  needsStructureRemediation insideProtectionArea existingStructure incompatible threatensSafety && ownerLoss

theorem noOwnerLossNoArticleCompensation (inside existingStructure incompatible threatensSafety : Bool) :
    needsOwnerCompensation inside existingStructure incompatible threatensSafety false = false := by
  unfold needsOwnerCompensation
  exact Bool.and_false _

example : needsOwnerCompensation true true false true true = true := by decide
example : needsOwnerCompensation false true true true true = false := by decide
```

</details>

> 第三十四条　本条例自2026年5月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [运城市人民代表大会及其常务委员会立法条例](原文/运城市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 14 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L20) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [18](运城市人民代表大会及其常务委员会立法条例.lean#L43) · [第 19 条 · 会同分工核对](条文补录4401.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 25 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 26 条 · 主体许可行为](条文补录901.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L13) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 31 条 · 并列行为核对](条文补录2301.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 过半数](条文补录101.lean#L13) · [34](运城市人民代表大会及其常务委员会立法条例.lean#L63) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 37 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 39 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 42 条 · 条件义务](条文补录401.lean#L15) · [第 43 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 44 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 45 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 46 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 47 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 48 条 · 派员职责核对](条文补录2801.lean#L26) · [第 49 条 · 条件义务](条文补录401.lean#L28) · [50](运城市人民代表大会及其常务委员会立法条例.lean#L13) · [第 51 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 52 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 53 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 54 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 55 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 56 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 57 条 · 可选办理方式](条文补录3101.lean#L68) · [第 58 条 · 过半数](条文补录101.lean#L26) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 60 条 · 主体许可行为](条文补录901.lean#L38) · [第 61 条 · 义务](行为规范001.lean#L24) · [第 62 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 63 条 · 日数余量](条文补录001.lean#L14) · [第 64 条 · 及时办理](条文补录1201.lean#L13) · [第 65 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 66 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 67 条 · 任一情形](条文补录001.lean#L27) · [第 68 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 69 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 70 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 71 条 · 过半数](条文补录101.lean#L41) · [第 72 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 73 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 74 条 · 条件禁止](条文补录401.lean#L41) · [第 75 条 · 条件义务](条文补录401.lean#L54) · [第 76 条 · 何时开始施行](条文补录14201.lean#L14) |
| [运城市伍姓湖保护条例](原文/运城市伍姓湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L31) · [第 5 条 · 配合职责核对](条文补录2801.lean#L39) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [8](运城市伍姓湖保护条例.lean#L11) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 决定审批主体](条文补录2201.lean#L12) · [第 12 条 · 规划方案核对](条文补录1401.lean#L13) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 并列两项任务](条文补录1101.lean#L13) · [第 17 条 · 义务](行为规范001.lean#L39) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L43) · [第 20 条 · 义务](行为规范001.lean#L47) · [第 21 条 · 义务](行为规范001.lean#L51) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L55) · [第 26 条 · 义务](行为规范001.lean#L59) · [第 27 条 · 义务](行为规范001.lean#L63) · [28](运城市伍姓湖保护条例.lean#L36) · [第 29 条 · 义务](行为规范001.lean#L67) · [第 30 条 · 责任转致核对](条文补录3301.lean#L26) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 32 条 · 何时开始施行](条文补录001.lean#L42) |
| [运城市关圣文化建筑群保护条例](原文/运城市关圣文化建筑群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L74) · [5](运城市关圣文化建筑群保护条例.lean#L65) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [7](运城市关圣文化建筑群保护条例.lean#L11) · [8](运城市关圣文化建筑群保护条例.lean#L83) · [9](运城市关圣文化建筑群保护条例.lean#L121) · [第 10 条 · 数量上限](条文补录101.lean#L54) · [11](运城市关圣文化建筑群保护条例.lean#L146) · [第 12 条 · 禁止行为](条文补录001.lean#L55) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 14 条 · 罚款区间](条文补录001.lean#L73) · [第 15 条 · 罚款区间](数值规则.lean#L11) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [17](运城市关圣文化建筑群保护条例.lean#L27) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 20 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 21 条 · 何时开始施行](条文补录14201.lean#L31) |
| [运城市农村环境卫生管理办法](原文/运城市农村环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [3](运城市农村环境卫生管理办法.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L67) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 义务](行为规范001.lean#L81) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 及时办理](条文补录1201.lean#L26) · [第 13 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [14](运城市农村环境卫生管理办法.lean#L26) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 22 条 · 办理管理主体](条文补录2201.lean#L25) · [第 23 条 · 指导职责核对](条文补录2801.lean#L52) · [第 24 条 · 指导职责核对](条文补录2801.lean#L65) · [第 25 条 · 会同办理](条文补录1201.lean#L39) · [26](运城市农村环境卫生管理办法.lean#L61) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 28 条 · 义务](行为规范001.lean#L85) · [第 29 条 · 组织活动](条文补录1701.lean#L25) · [第 30 条 · 并列两项任务](条文补录1101.lean#L26) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 32 条 · 阶段义务](条文补录501.lean#L41) · [第 33 条 · 责任转致核对](条文补录3301.lean#L40) · [第 34 条 · 罚款区间](数值规则.lean#L24) · [第 35 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 36 条 · 何时开始施行](条文补录14201.lean#L45) |
| [运城市古堆泉水资源保护条例](原文/运城市古堆泉水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 并列三项任务](条文补录1101.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [7](运城市古堆泉水资源保护条例.lean#L59) · [8](运城市古堆泉水资源保护条例.lean#L76) · [第 9 条 · 分项禁止](条文补录301.lean#L62) · [10](运城市古堆泉水资源保护条例.lean#L11) · [11](运城市古堆泉水资源保护条例.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L92) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L96) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 17 条 · 责任转致核对](条文补录3301.lean#L54) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 19 条 · 何时开始施行](条文补录001.lean#L86) |
| [运城市国家湿地公园保护条例](原文/运城市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1) | 22 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [7](运城市国家湿地公园保护条例.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L93) · [第 9 条 · 义务](行为规范001.lean#L103) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 11 条 · 义务](行为规范001.lean#L107) · [12](运城市国家湿地公园保护条例.lean#L43) · [第 13 条 · 禁止行为](条文补录001.lean#L99) · [第 14 条 · 周期办理](条文补录1201.lean#L52) · [第 15 条 · 条件义务](条文补录401.lean#L106) · [第 16 条 · 规划方案核对](条文补录1401.lean#L39) · [第 17 条 · 加强工作](条文补录1701.lean#L51) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 20 条 · 责任转致核对](条文补录3301.lean#L68) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 22 条 · 何时开始施行](条文补录001.lean#L120) |
| [运城市城市建筑垃圾管理条例](原文/运城市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [3](运城市城市建筑垃圾管理条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 7 条 · 日数余量](条文补录001.lean#L133) · [第 8 条 · 义务](行为规范001.lean#L114) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 10 条 · 并列两项任务](条文补录1101.lean#L52) · [第 11 条 · 禁止](行为规范001.lean#L118) · [12](运城市城市建筑垃圾管理条例.lean#L40) · [第 13 条 · 主体权利行使](条文补录901.lean#L51) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 15 条 · 明确事项核对](条文补录3001.lean#L25) · [第 16 条 · 明示途径核对](条文补录2701.lean#L12) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L122) · [第 19 条 · 分项义务](条文补录301.lean#L102) · [第 20 条 · 分项义务](条文补录301.lean#L123) · [第 21 条 · 分项义务](条文补录301.lean#L143) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 分项义务](条文补录301.lean#L166) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 26 条 · 分项义务](条文补录301.lean#L189) · [第 27 条 · 责任转致核对](条文补录3301.lean#L82) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L37) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 31 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L148) |
| [运城市大气污染防治条例](原文/运城市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L211) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 义务](行为规范001.lean#L129) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 标准规范核对](条文补录1401.lean#L52) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 9 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 10 条 · 明示途径核对](条文补录2701.lean#L25) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L133) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 14 条 · 义务](行为规范001.lean#L137) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 可选办理方式](条文补录3101.lean#L82) · [第 18 条 · 制定文件](条文补录1601.lean#L129) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 层级权限核对](条文补录4701.lean#L43) · [第 21 条 · 条件禁止](条文补录401.lean#L119) · [第 22 条 · 并列四项任务](条文补录1101.lean#L65) · [第 23 条 · 责任转致核对](条文补录3301.lean#L96) · [第 24 条 · 罚款区间](条文补录001.lean#L161) · [第 25 条 · 罚款区间](条文补录001.lean#L177) · [第 26 条 · 罚款区间](条文补录001.lean#L190) · [第 27 条 · 罚款区间](条文补录001.lean#L203) · [第 28 条 · 罚款区间](条文补录001.lean#L218) · [29](运城市大气污染防治条例.lean#L11) · [第 30 条 · 责令事项核对](条文补录2601.lean#L12) · [第 31 条 · 罚款区间](数值规则.lean#L53) · [第 32 条 · 罚款区间](条文补录001.lean#L236) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 34 条 · 何时开始施行](条文补录001.lean#L249) |
| [运城市居民住宅区消防安全管理条例](原文/运城市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L227) · [3](运城市居民住宅区消防安全管理条例.lean#L11) · [4](运城市居民住宅区消防安全管理条例.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L144) · [第 7 条 · 义务](行为规范001.lean#L148) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [11](运城市居民住宅区消防安全管理条例.lean#L51) · [12](运城市居民住宅区消防安全管理条例.lean#L74) · [13](运城市居民住宅区消防安全管理条例.lean#L113) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [16](运城市居民住宅区消防安全管理条例.lean#L143) · [第 17 条 · 义务](行为规范001.lean#L152) · [第 18 条 · 制定文件](条文补录1601.lean#L155) · [19](运城市居民住宅区消防安全管理条例.lean#L159) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 分句条件义务](条文补录601.lean#L92) · [23](运城市居民住宅区消防安全管理条例.lean#L174) · [第 24 条 · 责任转致核对](条文补录3301.lean#L110) · [第 25 条 · 罚款区间](数值规则.lean#L66) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 27 条 · 法律法规转致](条文补录1001.lean#L91) · [第 28 条 · 何时开始施行](条文补录001.lean#L262) |
| [运城市文明行为促进条例](原文/运城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 7 条 · 村居委员会职责](条文补录701.lean#L105) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 义务](行为规范001.lean#L159) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 20 条 · 并列三项任务](条文补录1101.lean#L91) · [21](运城市文明行为促进条例.lean#L11) · [第 22 条 · 分句条件义务](条文补录601.lean#L105) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [24](运城市文明行为促进条例.lean#L32) · [第 25 条 · 主体权利行使](条文补录901.lean#L64) · [第 26 条 · 责任转致核对](条文补录3301.lean#L124) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 28 条 · 何时开始施行](条文补录001.lean#L275) |
| [运城市机动车停车场管理条例](原文/运城市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L260) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 7 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [10](运城市机动车停车场管理条例.lean#L11) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 12 条 · 义务](行为规范001.lean#L166) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [14](运城市机动车停车场管理条例.lean#L30) · [第 15 条 · 期限余量](数值规则.lean#L83) · [第 16 条 · 分项义务](条文补录301.lean#L276) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L170) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 数量上限](条文补录101.lean#L67) · [第 21 条 · 禁止](行为规范001.lean#L174) · [第 22 条 · 责任转致核对](条文补录3301.lean#L138) · [第 23 条 · 罚款区间](条文补录001.lean#L288) · [第 24 条 · 罚款区间](条文补录001.lean#L301) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 26 条 · 何时开始施行](条文补录001.lean#L314) |
| [运城市涑水河流域生态修复与保护条例](原文/运城市涑水河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 并列义务](条文补录401.lean#L145) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [7](运城市涑水河流域生态修复与保护条例.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 11 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 明示途径核对](条文补录2701.lean#L51) · [第 17 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 18 条 · 义务](行为规范001.lean#L181) · [第 19 条 · 分句条件义务](条文补录601.lean#L118) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 21 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 22 条 · 并列行为核对](条文补录2301.lean#L26) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 24 条 · 协调关系核对](条文补录2701.lean#L64) · [第 25 条 · 制定编制主体](条文补录2201.lean#L51) · [第 26 条 · 办理依据核对](条文补录3801.lean#L40) · [27](运城市涑水河流域生态修复与保护条例.lean#L27) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 30 条 · 周期办理](条文补录1201.lean#L65) · [第 31 条 · 组织活动](条文补录1701.lean#L77) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 33 条 · 法律法规转致](条文补录1001.lean#L130) · [第 34 条 · 罚款区间](条文补录001.lean#L327) · [第 35 条 · 罚款区间](条文补录001.lean#L340) · [第 36 条 · 罚款区间](数值规则.lean#L101) · [第 37 条 · 罚款区间](条文补录001.lean#L353) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L366) |
| [运城市电动自行车管理条例](原文/运城市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L299) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 7 条 · 标准规范核对](条文补录1401.lean#L91) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 10 条 · 鼓励事项](条文补录1501.lean#L82) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 12 条 · 期限余量](数值规则.lean#L114) · [第 13 条 · 日数余量](条文补录001.lean#L379) · [第 14 条 · 日数余量](条文补录001.lean#L397) · [第 15 条 · 条件义务](条文补录401.lean#L158) · [第 16 条 · 义务](行为规范001.lean#L188) · [17](运城市电动自行车管理条例.lean#L11) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 19 条 · 分项义务](条文补录301.lean#L316) · [第 20 条 · 加强工作](条文补录1701.lean#L90) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 22 条 · 鼓励事项](条文补录1501.lean#L96) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 25 条 · 规定要求核对](条文补录1401.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L192) · [第 27 条 · 直接禁止行为](条文补录14801.lean#L13) · [第 28 条 · 禁止行为](条文补录001.lean#L411) · [第 29 条 · 分句条件义务](条文补录601.lean#L131) · [第 30 条 · 责任转致核对](条文补录3301.lean#L152) · [31](运城市电动自行车管理条例.lean#L37) · [第 32 条 · 同一地方版本的明示违项条件](条文补录29101.lean#L12) · [第 33 条 · 同版引条前件](条文补录10201.lean#L12) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [第 39 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 40 条 · 何时开始施行](条文补录001.lean#L431) |
| [运城市电梯安全管理条例](原文/运城市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 规定要求核对](条文补录1401.lean#L117) · [第 6 条 · 义务](行为规范001.lean#L199) · [第 7 条 · 义务](行为规范001.lean#L203) · [第 8 条 · 义务](行为规范001.lean#L207) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [11](运城市电梯安全管理条例.lean#L11) · [第 12 条 · 数量下限](条文补录101.lean#L78) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 17 条 · 规定要求核对](条文补录1401.lean#L130) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 20 条 · 期限余量](数值规则.lean#L128) · [第 21 条 · 分句条件义务](条文补录601.lean#L157) · [第 22 条 · 列举情形之一](条文补录301.lean#L340) · [第 23 条 · 日数余量](条文补录001.lean#L444) · [第 24 条 · 条件许可行为](条文补录901.lean#L77) · [第 25 条 · 条件禁止](条文补录401.lean#L171) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 27 条 · 条件义务](条文补录401.lean#L184) · [28](运城市电梯安全管理条例.lean#L29) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 30 条 · 分项禁止](条文补录301.lean#L360) · [第 31 条 · 任一情形](条文补录001.lean#L458) · [第 32 条 · 日数余量](条文补录001.lean#L475) · [第 33 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 34 条 · 分句条件义务](条文补录601.lean#L196) · [第 35 条 · 义务](行为规范001.lean#L211) · [第 36 条 · 义务](行为规范001.lean#L215) · [第 37 条 · 义务](行为规范001.lean#L219) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 39 条 · 逐年办理](条文补录1201.lean#L78) · [第 40 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 41 条 · 义务](行为规范001.lean#L223) · [第 42 条 · 义务](行为规范001.lean#L227) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 44 条 · 主体权利行使](条文补录901.lean#L90) · [第 45 条 · 责任转致核对](条文补录3301.lean#L166) · [第 46 条 · 罚款区间](条文补录001.lean#L489) · [第 47 条 · 罚款区间](条文补录001.lean#L506) · [第 48 条 · 罚款区间](条文补录001.lean#L519) · [第 49 条 · 罚款区间](条文补录001.lean#L532) · [第 50 条 · 罚款区间](条文补录001.lean#L548) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 53 条 · 何时开始施行](条文补录14201.lean#L59) |
| [运城市盐湖保护条例](原文/运城市盐湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L379) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 义务](行为规范001.lean#L234) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 6 条 · 加强工作](条文补录1701.lean#L103) · [7](运城市盐湖保护条例.lean#L11) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [11](运城市盐湖保护条例.lean#L33) · [第 12 条 · 禁止行为](条文补录001.lean#L561) · [第 13 条 · 义务](行为规范001.lean#L238) · [第 14 条 · 义务](行为规范001.lean#L242) · [第 15 条 · 义务](行为规范001.lean#L246) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 17 条 · 义务](行为规范001.lean#L250) · [第 18 条 · 义务](行为规范001.lean#L254) · [第 19 条 · 禁止](行为规范001.lean#L258) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 责任转致核对](条文补录3301.lean#L180) · [第 24 条 · 罚款区间](数值规则.lean#L143) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 26 条 · 何时开始施行](条文补录001.lean#L582) |
| [运城市蒲津渡与蒲州故城遗址保护条例](原文/运城市蒲津渡与蒲州故城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](运城市蒲津渡与蒲州故城遗址保护条例.lean#L59) · [4](运城市蒲津渡与蒲州故城遗址保护条例.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 6 条 · 义务](行为规范001.lean#L265) · [第 7 条 · 限定方式与履行义务](条文补录13801.lean#L62) · [第 8 条 · 分项义务](条文补录301.lean#L395) · [第 9 条 · 义务](行为规范001.lean#L269) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 11 条 · 并列三项任务](条文补录1101.lean#L104) · [第 12 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 14 条 · 义务](行为规范001.lean#L273) · [第 15 条 · 义务](行为规范001.lean#L277) · [第 16 条 · 日数余量](条文补录001.lean#L595) · [第 17 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 18 条 · 义务](行为规范001.lean#L281) · [第 19 条 · 并列义务](条文补录401.lean#L197) · [第 20 条 · 义务](行为规范001.lean#L285) · [21](运城市蒲津渡与蒲州故城遗址保护条例.lean#L30) · [第 22 条 · 规划方案核对](条文补录1401.lean#L156) · [第 23 条 · 并列行为核对](条文补录2301.lean#L54) · [第 24 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 25 条 · 义务](行为规范001.lean#L289) · [第 26 条 · 鼓励事项](条文补录1501.lean#L138) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 30 条 · 义务](行为规范001.lean#L293) · [第 31 条 · 义务](行为规范001.lean#L297) · [第 32 条 · 责任转致核对](条文补录3301.lean#L194) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L195) · [34](施行日期.lean#L1) |
| [运城市养犬管理规定](原文/运城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bfb51956e4) | 待核 | [原文第 31 行](原文/运城市养犬管理规定.md?plain=1#L31) · [节选 · 适用范围](条文节选.lean#L8) |
