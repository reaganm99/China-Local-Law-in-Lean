# 河北省地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **225 件**。其中 213 件合计 **10,516 条**，12 件条数待核。已开始 213 件，含 7483 条规则和 54 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国（河北）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97)

索引公布日 2020-09-24，施行日 2020-11-01。

> 第七条　在不同宪法、法律法规相抵触的前提下，鼓励公民、法人和非法人组织在自贸试验区开展改革创新活动。
> 自贸试验区应当建立健全以支持创新为导向的容错纠错机制，在自贸试验区内进行改革创新未能实现预期目标，但是符合改革方向，决策程序符合法律、法规、规章规定，未牟取不正当利益的，对有关单位和个人不作负面评价，免于追究相关责任。

[第 7 条 · 第二款的容错条件 · 查看 Lean 形式化](中国（河北）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的容错条件。区内改革创新未达预期目标，仍须符合改革方向、程序合规且未牟取不正当利益 -/
def reformTolerance (inZone missedGoal rightDirection lawfulProcedure improperGain : Bool) : Bool :=
  inZone && missedGoal && rightDirection && lawfulProcedure && !improperGain

theorem improperGainDefeatsTolerance (inZone missedGoal rightDirection lawfulProcedure : Bool) :
    reformTolerance inZone missedGoal rightDirection lawfulProcedure true = false := by
  simp [reformTolerance]

example : reformTolerance true true true true false = true := by decide
example : reformTolerance true true true false false = false := by decide
```

</details>

> 第五十条　本省制定有关自贸试验区的地方性法规、政府规章、规范性文件，应当主动公开草案内容，征求社会公众、相关行业组织和企业等方面的意见；在公布和实施之间，应当预留合理期限，作为实施准备期，但因紧急情况等原因需要立即施行的除外。

[第 50 条 · 公布至实施之间的准备期 · 查看 Lean 形式化](中国（河北）自由贸易试验区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公布至实施之间的准备期。涉及试验区的本省地方性法规、政府规章及规范性文件须预留合理准备期，因紧急情况等原因需要立即施行的除外 -/
inductive ZoneInstrument where
  | localRegulation
  | governmentRule
  | normativeDocument
  | other

def requiresPreparation (kind : ZoneInstrument) (zoneRelated immediateRequired : Bool) : Bool :=
  match kind with
  | .localRegulation | .governmentRule | .normativeDocument =>
    zoneRelated && !immediateRequired
  | .other => false

theorem ordinaryMeasureRequiresPreparation (kind : ZoneInstrument) (covered : kind ≠ .other) :
    requiresPreparation kind true false = true := by
  cases kind <;> simp_all [requiresPreparation]

example : requiresPreparation .normativeDocument true false = true := by decide
example : requiresPreparation .governmentRule true true = false := by decide
```

</details>

### [塞罕坝森林草原防火条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380)

索引公布日 2021-09-29，施行日 2021-11-01。

> 第八条　省、市、县人民政府应当将塞罕坝森林草原防火基础设施建设纳入国民经济和社会发展规划,将森林草原火灾预防、扑救、保障等所需工作经费列入本级财政预算。

[第 8 条 · 省、市、县人民政府的规划与预算 · 查看 Lean 形式化](塞罕坝森林草原防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县人民政府的规划与预算。防火基础设施建设应纳入发展规划，预防、扑救和保障工作经费应纳入本级预算 -/
def planningAndBudget (inPlan prevention response support : Bool) : Bool :=
  inPlan && prevention && response && support

theorem missingSupportBudget (inPlan prevention response : Bool) :
    planningAndBudget inPlan prevention response false = false := by
  simp [planningAndBudget]

example : planningAndBudget true true true true = true := by decide
example : planningAndBudget true true false true = false := by decide
```

</details>

> 第二十三条　省、市、县人民代表大会常务委员会应当加强对塞罕坝森林草原防火工作的法律监督和工作监督。
> 省、市、县人民政府应当每年向同级人民代表大会常务委员会报告塞罕坝森林草原防火工作。

[第 23 条 · 省、市、县人民政府的年度报告 · 查看 Lean 形式化](塞罕坝森林草原防火条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县人民政府的年度报告。森林草原防火工作报告应每年提交同级人大常委会 -/
def annualReportCompliant (reportedThisYear recipientIsSameLevelStandingCommittee : Bool) : Bool :=
  reportedThisYear && recipientIsSameLevelStandingCommittee

theorem annualReportRequiresSameLevel (reportedThisYear : Bool) :
    annualReportCompliant reportedThisYear false = false := by
  simp [annualReportCompliant]

example : annualReportCompliant true true = true := by decide
example : annualReportCompliant false true = false := by decide
```

</details>

### [承德避暑山庄及周围寺庙保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4)

索引公布日 2024-05-28，施行日 2024-07-01。

> 第十四条　承德避暑山庄及周围寺庙重点保护区内，除古建筑物、附属建筑物保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程和复原工程外，不得进行任何建设工程。现存的非文物建筑应当按照规划逐步拆除。

[第 14 条 · 重点保护区内建设工程 · 查看 Lean 形式化](承德避暑山庄及周围寺庙保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区内建设工程。建设工程禁令排除保护工程和复原工程 -/
inductive ProjectKind where
  | conservation
  | restoration
  | ordinary
  deriving DecidableEq

def keyZoneProjectProhibited (inside : Bool) (kind : ProjectKind) : Bool :=
  inside && decide (kind = .ordinary)

theorem ordinaryProjectProhibitedInside (inside : Bool) :
    keyZoneProjectProhibited inside .ordinary = inside := by
  cases inside <;> decide

example : keyZoneProjectProhibited true .ordinary = true := by decide
example : keyZoneProjectProhibited true .restoration = false := by decide
example : keyZoneProjectProhibited true .conservation = false := by decide
example : keyZoneProjectProhibited false .ordinary = false := by decide
```

</details>

> 第二十三条　承德避暑山庄及周围寺庙设立必要的服务机构和设施，由文物行政部门统一规划，其设置与布局应当确保文物安全和历史风貌不受损害。

[第 23 条 · 必要的服务机构和设施的设置与布局 · 查看 Lean 形式化](承德避暑山庄及周围寺庙保护管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 必要的服务机构和设施的设置与布局。文物行政部门统一规划，设置与布局须同时保护文物安全和历史风貌 -/
def serviceLayoutMeetsRequirements
    (plannedByHeritageAuthority heritageSafe historicCharacterPreserved : Bool) : Bool :=
  plannedByHeritageAuthority && heritageSafe && historicCharacterPreserved

theorem layoutRequiresPreservingHistoricCharacter (preserved : Bool) :
    serviceLayoutMeetsRequirements true true preserved = preserved := by
  cases preserved <;> decide

example : serviceLayoutMeetsRequirements true true true = true := by decide
example : serviceLayoutMeetsRequirements true true false = false := by decide
example : serviceLayoutMeetsRequirements true false true = false := by decide
example : serviceLayoutMeetsRequirements false true true = false := by decide
```

</details>

### [河北省专利条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第二十条　除法律另有规定外，任何单位和个人未经专利权人许可不得实施其专利。
> 任何单位和个人不得假冒专利。
> 任何单位和个人不得为专利侵权、假冒专利行为提供资金、场所、生产设备以及运输、销售、广告、印刷等生产经营的便利条件。

[第 20 条 · 专利实施与假冒禁令 · 查看 Lean 形式化](河北省专利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利实施与假冒禁令。未经许可实施专利且无法律例外，或者假冒专利，或者为专利侵权、假冒行为提供生产经营便利，符合本条所列禁令的条件 -/
def patentConductProhibited (implements permitted statutoryException counterfeits
    facilitatesInfringement facilitatesCounterfeiting : Bool) : Bool :=
  (implements && !permitted && !statutoryException) || counterfeits ||
    facilitatesInfringement || facilitatesCounterfeiting

theorem article20_counterfeit_despite_implementation_exception
    (implements permitted facilitatesInfringement facilitatesCounterfeiting : Bool) :
    patentConductProhibited implements permitted true true
      facilitatesInfringement facilitatesCounterfeiting = true := by
  simp [patentConductProhibited]

example : patentConductProhibited true false false false false false = true := by decide
example : patentConductProhibited true false true false false false = false := by decide
example : patentConductProhibited false false true false true false = true := by decide
```

</details>

> 第二十五条　专利侵权纠纷的当事人请求管理专利工作的部门处理的，可以依法向行为发生地或者被请求人所在地的管理专利工作的部门提出，并符合下列条件：
> （一）请求人是专利权人或者利害关系人；
> （二）有明确的被请求人；
> （三）有具体的请求事项、事实和理由；
> （四）当事人未向人民法院就该专利侵权纠纷提起诉讼；
> （五）属于管理专利工作的部门的管辖范围；
> （六）提交请求书及相关证明材料。

[第 25 条 · 专利侵权纠纷行政处理请求 · 查看 Lean 形式化](河北省专利条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利侵权纠纷行政处理请求。提交地点为行为发生地或者被请求人所在地，并同时满足请求人资格、明确被请求人、具体请求事项与事实理由、未就同一纠纷提起诉讼、部门有管辖权、提交请求书及证明材料等条件 -/
def patentHandlingRequestMeetsConditions
    (atConductLocation atRespondentLocation isPatentHolder isInterestedParty
      clearRespondent specificRequest statedFacts statedReasons alreadySued
      withinJurisdiction requestSubmitted evidenceSubmitted : Bool) : Bool :=
  (atConductLocation || atRespondentLocation) && (isPatentHolder || isInterestedParty) &&
    clearRespondent && specificRequest && statedFacts && statedReasons &&
    !alreadySued && withinJurisdiction && requestSubmitted && evidenceSubmitted

theorem article25_prior_litigation_blocks_request
    (atConductLocation atRespondentLocation isPatentHolder isInterestedParty
      clearRespondent specificRequest statedFacts statedReasons withinJurisdiction
      requestSubmitted evidenceSubmitted : Bool) :
    patentHandlingRequestMeetsConditions atConductLocation atRespondentLocation
      isPatentHolder isInterestedParty clearRespondent specificRequest statedFacts
      statedReasons true withinJurisdiction requestSubmitted evidenceSubmitted = false := by
  simp [patentHandlingRequestMeetsConditions]

example : patentHandlingRequestMeetsConditions true false false true
    true true true true false true true true = true := by decide
example : patentHandlingRequestMeetsConditions true false false true
    true true true true false true true false = false := by decide
```

</details>

### [河北省中医药条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第五条　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作，发展和改革、教育、科学技术、工业和信息化、人力资源和社会保障、农业、文化、药品监督管理等有关部门在各自的职责范围内负责与中医药管理相关的工作。

[第 5 条 · 第五条行政管理职责 · 查看 Lean 形式化](河北省中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条行政管理职责。县级以上中医药主管部门负责本行政区域的管理工作，有关部门在各自职责范围内负责相关工作 -/
inductive ArticleFiveOffice where
  | competentAuthority
  | relatedDepartment
  | other

def articleFiveDuty (office : ArticleFiveOffice)
    (countyOrAbove inTerritory inAssignedScope : Bool) : Bool :=
  countyOrAbove && inTerritory &&
    (match office with
    | .competentAuthority => true
    | .relatedDepartment => inAssignedScope
    | .other => false)

theorem relatedOfficeDutyIsTerritorial :
    articleFiveDuty .relatedDepartment true true true = true ∧
    ∀ inAssignedScope, articleFiveDuty .relatedDepartment true false inAssignedScope = false := by
  exact ⟨rfl, fun _ => rfl⟩

example : articleFiveDuty .competentAuthority true true false = true := rfl
example : articleFiveDuty .relatedDepartment true true false = false := rfl
example : articleFiveDuty .competentAuthority false true true = false := rfl
```

</details>

> 第七条　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药主管部门的意见。市级人民政府中医药主管部门对县级中医医疗机构合并、撤销或者改变其中医医疗性质的意见应当抄送省人民政府中医药主管部门。

[第 7 条 · 第七条政府举办机构的行政变更 · 查看 Lean 形式化](河北省中医药条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条政府举办机构的行政变更。合并、撤销或改变中医医疗性质均须征求上一级主管部门意见；市级主管部门对县级机构此类变更的意见须抄送省级主管部门 -/
inductive ArticleSevenChange where
  | merge
  | close
  | changeNature
  | other
deriving DecidableEq

def articleSevenConsultation
    (governmentRun : Bool) (change : ArticleSevenChange) : Bool :=
  governmentRun && decide (change ≠ .other)

def articleSevenProvinceCopy (governmentRun countyInstitution municipalOpinion : Bool)
    (change : ArticleSevenChange) : Bool :=
  articleSevenConsultation governmentRun change && countyInstitution && municipalOpinion

theorem countyClosureRequiresConsultationAndCopy (change : ArticleSevenChange)
    (closure : change = .close) :
    articleSevenConsultation true change = true ∧
      articleSevenProvinceCopy true true true change = true := by
  subst change
  exact ⟨rfl, rfl⟩

example : articleSevenProvinceCopy true true true .changeNature = true := rfl
example : articleSevenProvinceCopy true false true .merge = false := rfl
example : articleSevenConsultation false .merge = false := rfl
```

</details>

### [河北省中小企业促进条例](https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a)

索引公布日 2022-07-28，施行日 2022-10-01。

> 第十三条　鼓励高等学校、科研机构等事业单位科研人员携带科研项目和成果离岗创业，在本省行政区域内创办中小企业的，经原单位同意，可以在三年内保留人事关系。离岗创业期间，与原单位其他在岗人员在职称评聘、岗位等级晋升等方面享有同等的权利；离岗创业期间取得的科技开发或者转化成果，可以作为其职称评聘的依据。科研人员离岗创业期间经协商可以提前回原单位，并按照规定享受相应的政策待遇。

[第 13 条 · 科研人员离岗创业期间的人事关系 · 查看 Lean 形式化](河北省中小企业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研人员离岗创业期间的人事关系。在省内创办中小企业并获原单位同意，可以在三年内保留人事关系 -/
def MayRetainPersonnelRelationship
    (institutionResearcher leavesWithResearch startsLocalSme employerConsents : Bool)
    (years : Nat) : Prop :=
  institutionResearcher = true ∧ leavesWithResearch = true ∧
    startsLocalSme = true ∧ employerConsents = true ∧ years ≤ 3

theorem retentionWithinThreeYears (years : Nat) (h : years ≤ 3) :
    MayRetainPersonnelRelationship true true true true years :=
  ⟨rfl, rfl, rfl, rfl, h⟩

example : MayRetainPersonnelRelationship true true true true 3 := by
  unfold MayRetainPersonnelRelationship
  decide
example : ¬ MayRetainPersonnelRelationship true true true false 2 := by
  unfold MayRetainPersonnelRelationship
  decide
example : ¬ MayRetainPersonnelRelationship true true true true 4 := by
  unfold MayRetainPersonnelRelationship
  decide
```

</details>

> 第五十八条　任何单位不得违反法律、法规向中小企业收取费用，不得实施没有法律、法规依据的罚款，不得向中小企业摊派财物。中小企业对违反上述规定的行为有权拒绝和举报、控告。

[第 58 条 · 针对中小企业的收费、罚款和摊派 · 查看 Lean 形式化](河北省中小企业促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 针对中小企业的收费、罚款和摊派。违法收费、无法律法规依据的罚款和摊派财物均属于本条禁止的行为 -/
def SmeMayRefuse (unlawfulFee unsupportedFine apportionsProperty : Bool) : Prop :=
  unlawfulFee = true ∨ unsupportedFine = true ∨ apportionsProperty = true

theorem apportionmentAllowsRefusal (fee fine : Bool) :
    SmeMayRefuse fee fine true :=
  Or.inr (Or.inr rfl)

example : SmeMayRefuse false true false := by
  unfold SmeMayRefuse
  decide
example : ¬ SmeMayRefuse false false false := by
  unfold SmeMayRefuse
  decide
```

</details>

### [河北省乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef)

索引公布日 2022-09-28，施行日 2023-01-01。

> 第二十四条　各级人民政府应当落实最严格的耕地保护制度，加强土地用途管制，遏制耕地非农化、基本农田非粮化，严格控制农用地转为建设用地，严格控制耕地转为林地、草地、园地等其他类型农用地，严格落实耕地利用优先序，规范耕地占补平衡，建立健全补充耕地全程监管机制，严禁只占不补、先占后补、占优补劣、占多补少，确保耕地总量不减少、质量有提高。
> 严格落实永久基本农田特殊保护制度，建设粮食生产功能区、重要农产品生产保护区。

[第 24 条 · 耕地占补平衡 · 查看 Lean 形式化](河北省乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 耕地占补平衡。将只占不补、先占后补、占优补劣和占多补少作为禁止情形 -/
structure FarmlandOccupation where
  occupiedArea : Nat
  replacementArea : Nat
  replacedAfterOccupation : Bool
  inferiorReplacement : Bool

def prohibitedOccupation (x : FarmlandOccupation) : Prop :=
  0 < x.occupiedArea ∧
    (x.replacementArea = 0 ∨ x.replacedAfterOccupation = true ∨
      x.inferiorReplacement = true ∨ x.replacementArea < x.occupiedArea)

theorem insufficientReplacementProhibited (x : FarmlandOccupation)
    (h : x.replacementArea < x.occupiedArea) : prohibitedOccupation x :=
  ⟨Nat.zero_lt_of_lt h, Or.inr (Or.inr (Or.inr h))⟩

example : prohibitedOccupation ⟨5, 5, true, false⟩ := by
  unfold prohibitedOccupation
  decide

example : ¬ prohibitedOccupation ⟨5, 5, false, false⟩ := by
  unfold prohibitedOccupation
  decide
```

</details>

> 第二十五条　县级以上人民政府及其农业农村部门应当加强撂荒耕地治理，土地经营权人撂荒耕地连续两年以上的，农村集体经济组织、村民委员会或者村民小组有权要求其在一定期限内复耕，无正当理由逾期不复耕的，在不改变原土地承包关系的情况下，可以协调他人耕种或者集体代管。县级以上人民政府有关部门和乡镇人民政府停止向撂荒耕地承包经营权人发放相关农业补贴。

[第 25 条 · 撂荒耕地复耕 · 查看 Lean 形式化](河北省乡村振兴促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撂荒耕地复耕。有权组织可就连续撂荒两年以上的耕地要求限期复耕；无正当理由逾期不复耕时，可在保留原承包关系的条件下协调他人耕种或集体代管 -/
inductive RestorationRequester where
  | ruralCollective | villageCommittee | villageGroup | other
  deriving DecidableEq

def mayDemandRestoration (requester : RestorationRequester) (years : Nat) : Prop :=
  requester ≠ .other ∧ 2 ≤ years

def mayArrangeCultivation (requester : RestorationRequester) (years : Nat)
    (missedDeadline justified preservesContract : Bool) : Prop :=
  mayDemandRestoration requester years ∧ missedDeadline = true ∧
    justified = false ∧ preservesContract = true

theorem justificationBarsCoordination (requester : RestorationRequester) (years : Nat)
    (missedDeadline preservesContract : Bool) :
    ¬ mayArrangeCultivation requester years missedDeadline true preservesContract :=
  fun h => Bool.noConfusion h.2.2.1

example : mayArrangeCultivation .villageCommittee 2 true false true := by
  unfold mayArrangeCultivation mayDemandRestoration
  decide

example : ¬ mayArrangeCultivation .villageCommittee 1 true false true := by
  unfold mayArrangeCultivation mayDemandRestoration
  decide
```

</details>

### [河北省乡村环境保护和治理条例](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096)

索引公布日 2021-07-29，施行日 2021-07-29。

> 第二十一条　在村庄内从事生产经营的单位和个人不得占用乡村街道堆放加工原料，应当采取有效措施做好抑尘、除味、废弃物处理、绿化等清洁工作，保持区域内清洁卫生，防止对乡村环境造成污染。

[第 21 条 · 村庄内生产经营 · 查看 Lean 形式化](河北省乡村环境保护和治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄内生产经营。经营单位和个人不得占用乡村街道堆放加工原料 -/
def prohibitedStreetStorage (villageBusiness occupiesVillageStreet storesProcessingMaterials : Bool) : Bool :=
  villageBusiness && occupiesVillageStreet && storesProcessingMaterials

theorem rawMaterialStreetProhibition (villageBusiness occupiesVillageStreet storesProcessingMaterials : Bool)
    (business : villageBusiness = true) (occupies : occupiesVillageStreet = true)
    (storage : storesProcessingMaterials = true) :
    prohibitedStreetStorage villageBusiness occupiesVillageStreet storesProcessingMaterials = true := by
  simp [prohibitedStreetStorage, business, occupies, storage]

example : prohibitedStreetStorage true true true = true := by decide
example : prohibitedStreetStorage true false true = false := by decide
```

</details>

> 第三十九条　违反本条例规定，企业事业单位和生产经营者超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的，县级以上人民政府生态环境主管部门可以责令其采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。

[第 39 条 · 超标或超总量排放的责令措施 · 查看 Lean 形式化](河北省乡村环境保护和治理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超标或超总量排放的责令措施。排放超标或超过重点污染物总量控制指标，且情节严重并经有批准权的人民政府批准时，可进入责令停业或关闭的分支 -/
def shutdownOrderAvailable (exceedsStandard exceedsKeyPollutantCap serious approved : Bool) : Bool :=
  (exceedsStandard || exceedsKeyPollutantCap) && serious && approved

theorem shutdownRequiresApproval (exceedsStandard exceedsKeyPollutantCap serious : Bool) :
    shutdownOrderAvailable exceedsStandard exceedsKeyPollutantCap serious false = false := by
  simp [shutdownOrderAvailable]

example : shutdownOrderAvailable false true true true = true := by decide
example : shutdownOrderAvailable true false true false = false := by decide
example : shutdownOrderAvailable false false true true = false := by decide
```

</details>

### [河北省乡镇人民代表大会条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十一条　乡镇人民代表大会举行会议时，乡镇人民政府领导人员应当列席会议，其他有关机关、团体负责人，经主席团决定，可以列席会议。

[第 11 条 · 会议列席 · 查看 Lean 形式化](河北省乡镇人民代表大会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议列席。会议举行时，乡镇人民政府领导人员应列席，其他有关机关或团体负责人须经主席团决定方可列席 -/
inductive ObserverRole where
  | townshipGovernmentLeader
  | otherRelevantOrganizationHead

def mustObserveMeeting (role : ObserverRole) (meetingHeld : Bool) : Bool :=
  match role with
  | .townshipGovernmentLeader => meetingHeld
  | .otherRelevantOrganizationHead => false

def otherHeadMayObserveMeeting (meetingHeld presidiumApproved : Bool) : Bool :=
  meetingHeld && presidiumApproved

theorem otherHeadMayAttendAfterPresidiumDecision (meetingHeld presidiumApproved : Bool) :
    otherHeadMayObserveMeeting meetingHeld presidiumApproved = true ↔
      meetingHeld = true ∧ presidiumApproved = true := by
  cases meetingHeld <;> cases presidiumApproved <;> decide

example : mustObserveMeeting .townshipGovernmentLeader true = true := rfl
example : otherHeadMayObserveMeeting true true = true := rfl
example : otherHeadMayObserveMeeting true false = false := rfl
example : otherHeadMayObserveMeeting false true = false := rfl
```

</details>

> 第二十六条　代表资格审查委员会依法对补选的本届乡镇人民代表大会代表资格和选举的下一届人民代表大会代表资格进行审查。
> 审查当选代表是否符合宪法法律规定的代表基本条件，选举是否符合法律规定，当选代表是否存在破坏选举和其他当选无效的违法行为。应当在报告中提出个别代表当选是否有效以及对个别代表暂不确认当选结果的意见，并向本级人民代表大会主席团提出审查报告，经主席团会议确认，由人民代表大会公告。

[第 26 条 · 代表资格审查报告及公告 · 查看 Lean 形式化](河北省乡镇人民代表大会条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表资格审查报告及公告。将本届补选和下届选举的代表均纳入资格审查，主席团会议确认审查报告后由人民代表大会公告 -/
inductive ElectionKind where
  | currentTermByElection
  | nextTermElection
  | other

def qualificationReviewRequired (kind : ElectionKind) : Bool :=
  match kind with
  | .currentTermByElection | .nextTermElection => true
  | .other => false

def canAnnounceQualificationReview (reportSubmitted presidiumConfirmed : Bool) : Bool :=
  reportSubmitted && presidiumConfirmed

theorem announcementRequiresReportAndConfirmation (reportSubmitted presidiumConfirmed : Bool) :
    canAnnounceQualificationReview reportSubmitted presidiumConfirmed = true ↔
      reportSubmitted = true ∧ presidiumConfirmed = true := by
  cases reportSubmitted <;> cases presidiumConfirmed <;> decide

example : qualificationReviewRequired .currentTermByElection = true := rfl
example : qualificationReviewRequired .nextTermElection = true := rfl
example : canAnnounceQualificationReview true true = true := rfl
example : canAnnounceQualificationReview true false = false := rfl
```

</details>

### [河北省人力资源市场条例](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f)

索引公布日 2022-09-28，施行日 2023-01-01。

> 第十五条　县级以上人民政府应当制定完善相关扶持政策，鼓励和支持人力资源服务机构提供人才供求对接服务，人力资源服务机构引进高层次人才、高技能人才或者急需紧缺人才的，可以根据引进人才的层次、数量按照规定给予补助。

[第 15 条 · 引才补助 · 查看 Lean 形式化](河北省人力资源市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引才补助。引进三类人才之一的人力资源服务机构可依规按人才层次和数量获得补助 -/
def talentTypeEligible (highLevel highSkill urgentShortage : Bool) : Bool :=
  highLevel || highSkill || urgentShortage

theorem urgentTalentSuffices (highLevel highSkill : Bool) :
    talentTypeEligible highLevel highSkill true = true := by
  cases highLevel <;> cases highSkill <;> decide

example : talentTypeEligible false true false = true := by decide
example : talentTypeEligible false false false = false := by decide
```

</details>

> 第四十三条　经营性人力资源服务机构应当在服务场所明示营业执照、服务项目、收费标准、监督机关和监督电话。从事职业中介活动的，还应当在服务场所明示人力资源服务许可证。
> 从事网络招聘服务的，应当依法在其网站、移动互联网应用程序等首页显著位置，持续公示营业执照、人力资源服务许可证等信息，或者上述信息的链接标识。

[第 43 条 · 服务场所明示 · 查看 Lean 形式化](河北省人力资源市场条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务场所明示。经营性机构应明示基本信息，从事职业中介还须明示许可证 -/
def venueDisplayCompliant
    (intermediary businessLicense services fees supervisor phone permit : Bool) : Bool :=
  (businessLicense && services && fees && supervisor && phone) && (!intermediary || permit)

theorem intermediaryDisplayIff (businessLicense services fees supervisor phone permit : Bool) :
    venueDisplayCompliant true businessLicense services fees supervisor phone permit = true ↔
    businessLicense = true ∧ services = true ∧ fees = true ∧ supervisor = true ∧
      phone = true ∧ permit = true := by
  simp [venueDisplayCompliant, Bool.and_eq_true, and_assoc]

example : venueDisplayCompliant false true true true true true false = true := by decide
example : venueDisplayCompliant true true true true true true false = false := by decide
```

</details>

### [河北省人口与计划生育条例](https://wsjk.sjz.gov.cn/columns/2a66b1ea-333e-4ca9-b085-e2e3f1533863/202111/30/68c09ee3-8f2f-4022-b4f8-a18e55d1e49e.html)

2021年11月23日修订。

> 第二十五条　依法办理结婚登记的公民，除享受国家规定的婚假外，延长婚假十五天；符合法律法规规定生育子女的夫妻，除享受国家规定的产假外，生育第一、二个子女的延长产假六十天，生育第三个以上子女的延长产假九十天，并给予配偶护理假十五天；三周岁以下婴幼儿父母双方每年可以享受各十天育儿假。婚假、产假待遇按照相关规定执行。护理假和育儿假期间，享受与在岗人员同等的待遇。

[第 25 条 · （延长产假） · 查看 Lean 形式化](河北省人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def extraDays (ordinal : Nat) : Option Nat :=
  if ordinal = 0 then none
  else if ordinal ≤ 2 then some 60
  else some 90

theorem ninety_iff (ordinal : Nat) :
    extraDays ordinal = some 90 ↔ 3 ≤ ordinal := by
  unfold extraDays
  split
  · simp <;> omega
  · split <;> simp <;> omega

example : extraDays 0 = none := by decide
example : extraDays 2 = some 60 ∧ extraDays 3 = some 90 := by decide
example : extraDays 4 = some 90 := by decide
```

</details>

### [河北省人民代表大会代表建议、批评和意见处理办法](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6)

索引公布日 2020-06-02，施行日 2020-06-02。

> 第十四条　根据代表建议、批评和意见涉及的内容，由省人大常委会交由省人民政府、省监察委员会、省高级人民法院、省人民检察院和其他机关、组织研究办理并负责答复。
> 代表本人提出或者经与代表沟通同意，代表建议、批评和意见可以交由承办单位研究参阅，不再书面答复。

[第 14 条 · 第二款研究参阅程序 · 查看 Lean 形式化](河北省人民代表大会代表建议、批评和意见处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款研究参阅程序。代表本人提出或者经沟通同意时，可以交承办单位研究参阅，采用该程序时不再书面答复 -/
def referenceReviewPermitted (representativeRequested agreedAfterConsultation : Bool) : Bool :=
  representativeRequested || agreedAfterConsultation

def writtenReplyRequiredForRoute (assignedForReferenceReview : Bool) : Bool :=
  !assignedForReferenceReview

theorem referenceReviewWithoutRequest (agreedAfterConsultation : Bool) :
    referenceReviewPermitted false agreedAfterConsultation = agreedAfterConsultation := by
  rfl

example : referenceReviewPermitted true false = true := by decide
example : referenceReviewPermitted false true = true := by decide
example : referenceReviewPermitted false false = false := by decide
example : writtenReplyRequiredForRoute true = false := by decide
```

</details>

> 第十六条　代表建议、批评和意见需要两个以上单位共同研究办理的，由有关单位会同办理或者分别办理。对会同办理的代表建议、批评和意见，交办时应当确定主办单位和会办单位。

[第 16 条 · 两单位以上的办理方式及会同交办 · 查看 Lean 形式化](河北省人民代表大会代表建议、批评和意见处理办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两单位以上的办理方式及会同交办。共同研究办理涉及两个以上单位时，可以会同办理或者分别办理；采用会同办理时，交办须确定主办单位和会办单位 -/
def meetsJointAssignmentRequirement
    (unitCount : Nat) (jointHandling leadAssigned cooperatingAssigned : Bool) : Bool :=
  if 2 ≤ unitCount ∧ jointHandling = true then
    leadAssigned && cooperatingAssigned
  else true

theorem jointAssignmentRequiresBoth (unitCount : Nat) (h : 2 ≤ unitCount)
    (leadAssigned cooperatingAssigned : Bool) :
    meetsJointAssignmentRequirement unitCount true leadAssigned cooperatingAssigned = true ↔
      leadAssigned = true ∧ cooperatingAssigned = true := by
  simp [meetsJointAssignmentRequirement, h]

example : meetsJointAssignmentRequirement 2 true true true = true := by decide
example : meetsJointAssignmentRequirement 2 true true false = false := by decide
example : meetsJointAssignmentRequirement 3 false false false = true := by decide
```

</details>

### [河北省人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a)

索引公布日 2023-09-21，施行日 2023-09-21。

> 第七条　根据省长的提名，决定副省长的个别任免；根据省长的提名，决定省人民政府秘书长和省人民政府组成部门厅长、主任的任免。
> 新的一届省人民政府领导人员依法选举产生后，应当在两个月内提请常务委员会决定任命省人民政府秘书长和省人民政府组成部门厅长、主任。

[第 7 条 · 换届后的任命提请 · 查看 Lean 形式化](河北省人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 换届后的任命提请。新一届省政府领导人员依法选举产生后，省政府秘书长及组成部门厅长、主任的任命须在两个月内提请 -/
inductive IncomingOffice where
  | secretaryGeneral
  | departmentHead
  | departmentDirector

def timelyIncomingSubmission (_ : IncomingOffice) (elapsedMonths : Nat) : Bool :=
  elapsedMonths ≤ 2

theorem timelyAtTwoMonths (office : IncomingOffice) :
    timelyIncomingSubmission office 2 = true := by
  cases office <;> decide

example : timelyIncomingSubmission .secretaryGeneral 1 = true := by decide
example : timelyIncomingSubmission .departmentDirector 3 = false := by decide
```

</details>

> 第十二条　常务委员会任命的国家机关工作人员，其工作机构名称变更的，应当提请常务委员会重新履行任命程序；其工作机构撤销或者本人去世的，不再履行免职程序，由提请人报常务委员会备案。

[第 12 条 · 常务委员会任命人员的机构或人员变动 · 查看 Lean 形式化](河北省人民代表大会常务委员会人事任免办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会任命人员的机构或人员变动。机构改名须重新履行任命程序，机构撤销或本人去世则由提请人报常务委员会备案 -/
inductive AppointmentChange where
  | institutionRenamed
  | institutionAbolished
  | incumbentDied

inductive FollowUp where
  | reappointment
  | fileWithStandingCommittee
  deriving DecidableEq

def appointmentFollowUp : AppointmentChange → FollowUp
  | .institutionRenamed => .reappointment
  | .institutionAbolished => .fileWithStandingCommittee
  | .incumbentDied => .fileWithStandingCommittee

theorem abolitionAndDeathRequireFiling :
    appointmentFollowUp .institutionAbolished = .fileWithStandingCommittee ∧
    appointmentFollowUp .incumbentDied = .fileWithStandingCommittee := by
  exact ⟨rfl, rfl⟩

example : appointmentFollowUp .institutionRenamed = .reappointment := rfl
example : appointmentFollowUp .incumbentDied ≠ .reappointment := by decide
```

</details>

> 第十五条　常务委员会可以根据下一级人民代表大会常务委员会的报请，批准撤换该级人民法院院长。
> 常务委员会可以根据省人民检察院检察长的建议，撤换下级人民检察院检察长、副检察长和检察委员会委员。
> 常务委员会可以根据主任会议的提请，撤换省高级人民法院院长。撤换省高级人民法院院长职务，须经全国人民代表大会常务委员会批准。

[第 15 条 · 撤换省高级人民法院院长 · 查看 Lean 形式化](河北省人民代表大会常务委员会人事任免办法.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤换省高级人民法院院长。该项撤换以主任会议提请并经全国人民代表大会常务委员会批准为条件 -/
def provincialCourtPresidentReplacementConditions
    (directorsMeetingProposed nationalStandingCommitteeApproved : Bool) : Bool :=
  directorsMeetingProposed && nationalStandingCommitteeApproved

theorem nationalApprovalControlsAfterProposal (approved : Bool) :
    provincialCourtPresidentReplacementConditions true approved = approved := rfl

example : provincialCourtPresidentReplacementConditions true true = true := rfl
example : provincialCourtPresidentReplacementConditions true false = false := rfl
example : provincialCourtPresidentReplacementConditions false true = false := rfl
```

</details>

> 第十七条　提请常务委员会的人事任免案应当以书面形式提出。提请任职的，应当附被提名人简历、照片、现实表现材料、任职理由等；提请免职的，应当说明免职理由；提请撤职的，应当说明撤职理由，并提供有关的材料；请求辞职的，应当由本人写出书面辞呈，由其所在单位送交常务委员会人事任免工作机构。
> 人事任免案一般应当在常务委员会会议召开十五日前由有关机关送达常务委员会人事任免工作机构。

[第 17 条 · 撤职案材料 · 查看 Lean 形式化](河北省人民代表大会常务委员会人事任免办法.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤职案材料。书面提请撤职时，应说明撤职理由并提供有关材料 -/
def removalSubmissionRequirements (written reasons supportingMaterials : Bool) : Bool :=
  written && reasons && supportingMaterials

theorem supportStillRequired (supportingMaterials : Bool) :
    removalSubmissionRequirements true true supportingMaterials = supportingMaterials := rfl

example : removalSubmissionRequirements true true true = true := rfl
example : removalSubmissionRequirements true true false = false := rfl
example : removalSubmissionRequirements false true true = false := rfl
```

</details>

### [河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08)

索引公布日 2019-05-30，施行日 2019-06-01。

> 第八条　建筑工程开工前，建设单位必须依法办理施工许可，未依法取得施工许可的一律不得开工，法律法规另有规定的除外。行政审批部门、住房城乡建设行政主管部门、城市管理综合行政执法部门应当加强协调联动，确保施工许可与质量安全监督手续同步办理、施工场地基本具备施工条件。

[第 8 条 · 建设单位开工禁令 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位开工禁令。在建筑工程开工环节，未依法取得施工许可且无法律法规另行规定时不得开工 -/
def startProhibited (lawfulPermit statutoryException : Bool) : Bool :=
  !lawfulPermit && !statutoryException

theorem unlicensedStartProhibited_iff_noException (statutoryException : Bool) :
    startProhibited false statutoryException = true ↔ statutoryException = false := by
  cases statutoryException <;> decide

example : startProhibited false false = true := by decide
example : startProhibited false true = false := by decide
example : startProhibited true false = false := by decide
```

</details>

> 第十四条　施工总承包企业和直接承包建设单位发包工程的专业承包企业，对所承包工程项目的农民工工资支付负总责，分包企业对所招用农民工的工资支付负直接责任，不得以工程款未到位等为由克扣或者拖欠农民工工资。对克扣或者无故拖欠农民工工资的企业，纳入人力资源社会保障部门的拖欠农民工工资"黑名单"。

[第 14 条 · 承包企业工资支付责任分工 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承包企业工资支付责任分工。施工总承包企业和直接承包建设单位发包工程的专业承包企业对承包项目负总责，分包企业对其招用的农民工负直接责任 -/
inductive ContractorRole where
  | general | professional | subcontractor

def overallWageResponsibility
    (role : ContractorRole) (ownProject directFromDeveloper : Bool) : Bool :=
  ownProject && (match role with
    | .general => true
    | .professional => directFromDeveloper
    | .subcontractor => false)

def directWageResponsibility (role : ContractorRole) (hiredWorker : Bool) : Bool :=
  match role with
  | .subcontractor => hiredWorker
  | _ => false

theorem professionalOverallResponsibility_iff_directContract (directFromDeveloper : Bool) :
    overallWageResponsibility .professional true directFromDeveloper = true ↔
      directFromDeveloper = true := by
  cases directFromDeveloper <;> decide

example : overallWageResponsibility .general true false = true := by decide
example : overallWageResponsibility .professional true false = false := by decide
example : directWageResponsibility .subcontractor true = true := by decide
example : directWageResponsibility .subcontractor false = false := by decide
```

</details>

### [河北省人民代表大会常务委员会关于加强扬尘污染防治的决定](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de)

索引公布日 2018-10-19，施行日 2018-11-01。

> 第五条　环境保护主管部门对本行政区域内的扬尘污染防治实施统一监督管理，协调和督促其他相关部门、单位履行扬尘污染防治管理职责。
> 住房和城乡建设、国土资源、交通运输、城市管理、工业和信息化等部门在法定职责范围内，做好扬尘污染防治监督管理工作。

[第 5 条 · 第二款相关部门的监管范围 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款相关部门的监管范围。住房城乡建设、国土资源、交通运输、城市管理、工业和信息化等部门，在各自法定职责范围内开展监督管理 -/
inductive OversightDepartment
  | housingAndConstruction | landResources | transportation | urbanManagement
  | industryAndInformationTechnology | otherRelated | unrelated

def sectorOversightDuty (department : OversightDepartment) (withinStatutoryRemit : Prop) : Prop :=
  withinStatutoryRemit ∧
    match department with
    | .unrelated => False
    | _ => True

theorem statutoryRemitRequiredForDepartmentOversight
    (department : OversightDepartment) (withinStatutoryRemit : Prop)
    (duty : sectorOversightDuty department withinStatutoryRemit) :
    withinStatutoryRemit :=
  duty.1

example : sectorOversightDuty .transportation True := ⟨trivial, trivial⟩

example : ¬ sectorOversightDuty .transportation False := by
  intro duty
  exact statutoryRemitRequiredForDepartmentOversight .transportation False duty
```

</details>

> 第十七条　加强道路养护，对路面严重破损的，应当及时进行修复。
> 国道、省道、县道道路两侧从事餐饮、住宿、修理等行业的经营者应当在其卫生承包范围内采取防尘措施，防治扬尘污染。
> 城镇道路应当使用低尘机械化湿式清扫作业方式，进行降尘或者冲洗，其他硬化道路逐步推广低尘机械化湿式清扫作业方式。在容易产生扬尘的路段，增加洒水强度。
> 采用人工方式清扫的，应当符合作业规范，采取必要防尘措施，进行低尘作业。
> 城乡结合部的道路保洁管理参照本条第三款、第四款实施。

[第 17 条 · 第二款沿路经营者防尘 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款沿路经营者防尘。国道、省道、县道道路两侧餐饮、住宿、修理等行业的经营者，在其卫生承包范围内采取防尘措施 -/
inductive RoadClass
  | national | provincial | county | otherRoad

inductive BusinessSector
  | foodService | lodging | repairs | otherCovered | outsideScope

def coveredRoad : RoadClass → Bool
  | .national | .provincial | .county => true
  | .otherRoad => false

def coveredBusiness : BusinessSector → Bool
  | .outsideScope => false
  | _ => true

def roadsideDustControlDuty (road : RoadClass) (sector : BusinessSector)
    (besideRoad inSanitationArea : Bool) : Bool :=
  coveredRoad road && coveredBusiness sector && besideRoad && inSanitationArea

theorem roadsideBusinessDutyWithinSanitationArea (road : RoadClass) (sector : BusinessSector)
    (roadCovered : coveredRoad road = true) (businessCovered : coveredBusiness sector = true) :
    roadsideDustControlDuty road sector true true = true := by
  simp [roadsideDustControlDuty, roadCovered, businessCovered]

example : roadsideDustControlDuty .county .repairs true true = true := by decide

example : roadsideDustControlDuty .national .lodging true false = false := by decide
```

</details>

### [河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定](https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095)

索引公布日 2019-09-28，施行日 2019-09-28。

> 第七条　检察机关发出检察建议时，除法律规定的送达方式外，还可以采取宣告送达。
> 宣告送达检察建议书商被建议单位同意，可以在检察机关、被建议单位或者其他适宜场所进行。

[第 7 条 · 第七条第二款宣告送达场所 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第二款宣告送达场所。向被建议单位宣告送达检察建议书须经其同意，场所可为检察机关、被建议单位或其他适宜场所 -/
inductive AnnouncementVenue where
  | procuratorate
  | recommendedUnit
  | other (suitable : Bool)

def recommendationAnnouncementAllowed (consent : Bool) (venue : AnnouncementVenue) : Bool :=
  consent && match venue with
  | .procuratorate | .recommendedUnit => true
  | .other suitable => suitable

theorem announcementRequiresConsent (venue : AnnouncementVenue) :
    recommendationAnnouncementAllowed false venue = false := by
  rfl

example : recommendationAnnouncementAllowed true (.other true) = true := by decide
example : recommendationAnnouncementAllowed true (.other false) = false ∧
    recommendationAnnouncementAllowed false .procuratorate = false := by decide
```

</details>

> 第十一条　对检察机关提起的行政公益诉讼案件，被诉行政机关负责人应当出庭应诉，有正当理由的除外。

[第 11 条 · 第十一条负责人出庭应诉 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条负责人出庭应诉。检察机关提起的行政公益诉讼案件中，被诉行政机关负责人应出庭应诉，有正当理由的除外 -/
def administrativeHeadMustAppear (coveredCase justifiedReason : Bool) : Bool :=
  coveredCase && !justifiedReason

theorem appearanceException (reason : Bool) :
    administrativeHeadMustAppear true reason = false ↔ reason = true := by
  cases reason <;> decide

example : administrativeHeadMustAppear true false = true := by decide
example : administrativeHeadMustAppear true true = false ∧
    administrativeHeadMustAppear false false = false := by decide
```

</details>

### [河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第四条　海事管理机构按照职责，对非渔业船舶受电设施安装、燃油使用、船舶发动机及有关设备排放检验以及船舶靠港使用岸电实施监督管理。
> 县级以上人民政府渔业主管部门对渔业船舶燃油使用实施监督管理。
> 县级以上人民政府交通运输（港口）主管部门按照职责，对码头岸电设施建设以及向靠港船舶提供岸电服务等活动实施监督管理；对渔业船舶发动机及有关设备的排放检验实施监督管理。
> 县级以上人民政府市场监督管理部门对生产、销售的船舶燃油质量实施监督管理。
> 县级以上人民政府发展改革、生态环境、财政等有关部门，根据各自职责做好船舶及其有关作业活动的大气污染防治工作。

[第 4 条 · 第一至三款，船舶燃油使用的监管职责 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至三款，船舶燃油使用的监管职责。按照条文所定职责分工，海事机构监管非渔业船舶燃油使用，县级以上渔业主管部门监管渔业船舶燃油使用 -/
inductive FuelUseAuthority where
  | maritime | fisheryAtOrAboveCounty
  deriving DecidableEq

def fuelUseAuthority (fishingVessel : Bool) : FuelUseAuthority :=
  if fishingVessel then .fisheryAtOrAboveCounty else .maritime

theorem fishingVesselFuelFallsUnderFisheryAuthority :
    fuelUseAuthority true = .fisheryAtOrAboveCounty := by decide

example : fuelUseAuthority false = .maritime := by decide
example : fuelUseAuthority true ≠ .maritime := by decide
```

</details>

> 第十三条　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。相关港口码头应当对使用岸电的船舶实施优先靠泊、优先通行等措施。
> 省人民政府应当组织交通运输、海事、发展改革、财政、生态环境、电力等部门建立协作监管机制，制定鼓励、扶持码头岸电设施建设、使用的政策措施。
> 违反本条第一款规定的，由海事管理机构、交通运输（港口）主管部门根据各自职责责令改正。

[第 13 条 · 第一款，靠港船舶的岸电使用义务 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，靠港船舶的岸电使用义务。船舶靠港且具备岸电使用条件时应按国家规定使用岸电，使用清洁低碳能源的除外 -/
def shorePowerRequired (atPort shorePowerAvailable usesCleanLowCarbonEnergy : Bool) : Bool :=
  atPort && shorePowerAvailable && !usesCleanLowCarbonEnergy

theorem cleanLowCarbonEnergyExemptsShorePower :
    shorePowerRequired true true true = false := by decide

example : shorePowerRequired true true false = true := by decide
example : shorePowerRequired true false false = false := by decide
```

</details>

### [河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88)

索引公布日 2020-09-24，施行日 2020-11-01。

> 第三十条　违反本规定，单位和个人在公务接待、会议、培训、出差活动中造成餐饮浪费的，由有关部门依照国家关于厉行节约反对浪费的有关规定追究相关人员以及有关领导责任。

[第 30 条 · 公务活动造成餐饮浪费的追责条件 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务活动造成餐饮浪费的追责条件。单位或个人在列举的公务活动中违反规定并造成餐饮浪费时，触发对相关人员及领导的追责 -/
inductive OfficialActivity where
  | reception | meeting | training | travel | other

def officialActivityCovered : OfficialActivity → Bool
  | .other => false
  | _ => true

def officialAccountability (activity : OfficialActivity) (violates causesWaste : Bool) : Bool :=
  officialActivityCovered activity && violates && causesWaste

theorem officialAccountabilityRequiresWaste (activity : OfficialActivity) (violates : Bool) :
    officialAccountability activity violates false = false := by
  cases violates <;> cases activity <;> rfl

example : officialAccountability .training true true = true := rfl
example : officialAccountability .travel false true = false := rfl
example : officialAccountability .other true true = false := rfl
```

</details>

> 第三十一条　违反本规定，机关、学校、企业事业单位等食堂造成餐饮浪费的，由有关部门依照国家关于厉行节约反对浪费的有关规定追究相关人员以及有关领导责任。

[第 31 条 · 食堂造成餐饮浪费的追责条件 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食堂造成餐饮浪费的追责条件。单位食堂违反规定并造成餐饮浪费时触发对相关人员和有关领导的追责 -/
def canteenAccountability (isInstitutionalCanteen violates causesWaste : Bool) : Bool :=
  isInstitutionalCanteen && violates && causesWaste

theorem canteenAccountabilityRequiresViolation
    (isInstitutionalCanteen causesWaste : Bool) :
    canteenAccountability isInstitutionalCanteen false causesWaste = false := by
  cases isInstitutionalCanteen <;> cases causesWaste <;> rfl

example : canteenAccountability true true true = true := rfl
example : canteenAccountability true true false = false := rfl
example : canteenAccountability false true true = false := rfl
```

</details>

### [河北省人民代表大会常务委员会关于提高地方立法质量的若干规定](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4)

索引公布日 2017-12-01，施行日 2017-12-01。

> 第十三条　常委会会议分组审议法规草案，省人大常委会有关工作机构和政府有关部门应当每组安排两名以上熟悉法规草案的工作人员听取审议意见，对常委会组成人员提出的问题进行解答。省人大常委会有关工作机构编印会议简报，应当翔实、完整整理汇总常委会组成人员的审议意见。

[第 13 条 · 分组审议的人员安排 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组审议的人员安排。每组安排至少两名熟悉草案的工作人员 -/
def art13Staffing (familiarStaffPerGroup : List Nat) : Bool :=
  familiarStaffPerGroup.all (fun count => decide (2 ≤ count))

theorem art13_short_group (groups : List Nat) (count : Nat) (member : count ∈ groups)
    (short : count < 2) : art13Staffing groups = false := by
  cases h : art13Staffing groups with
  | false => rfl
  | true =>
    have all := List.all_eq_true.mp h
    have enough : 2 ≤ count := of_decide_eq_true (all count member)
    exact (Nat.not_le_of_gt short enough).elim

example : art13Staffing [2, 3] = true := by decide
example : art13Staffing [3, 1, 2] = false := by decide
```

</details>

> 第二十二条　省人大常委会有关工作机构可以根据实际需要，提出开展立法评估的建议，提请省人大常委会主任会议决定。
> 开展立法评估应当向社会公开，采取听取汇报、召开座谈会、实地考察、专家咨询、专题调研、问卷调查等方式，广泛听取社会各方面的意见。利用大数据和"互联网+"等方式，提高立法评估水平。
> 立法评估结束后，应当根据评估情况制作立法评估报告，报省人大常委会主任会议研究，以书面形式提交省人大常委会会议。必要时，可以提请常委会会议审议。

[第 22 条 · 立法评估结束后的报告程序 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法评估结束后的报告程序。根据评估情况制作报告，报主任会议研究，并书面提交常委会会议 -/
def art22ReportSteps (preparedFromAssessment sentForDirectorsStudy submittedInWriting : Bool) : Bool :=
  preparedFromAssessment && (sentForDirectorsStudy && submittedInWriting)

theorem art22_missing_written_submission (preparedFromAssessment sentForDirectorsStudy : Bool) :
    art22ReportSteps preparedFromAssessment sentForDirectorsStudy false = false := by
  simp [art22ReportSteps]

example : art22ReportSteps true true true = true := by decide
example : art22ReportSteps true true false = false := by decide
```

</details>

### [河北省人民代表大会常务委员会关于监督司法机关工作的规定](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793)

索引公布日 2023-05-30，施行日 2023-05-30。

> 第八条　常务委员会对司法机关专项工作报告的审议意见，交由司法机关研究处理。有关司法机关应当按照审议意见的要求，在规定时间内向常务委员会提出研究处理情况的报告。

[第 8 条 · 司法机关报送研究处理情况 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于监督司法机关工作的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法机关报送研究处理情况。对已经交付的专项工作报告审议意见，报告应报送常务委员会，符合审议意见要求，并在规定时间内提出。 -/
def reviewReportRequirementsMet
    (opinionReferred contentMeetsOpinion sentToCommittee : Bool)
    (reportDay deadline : Nat) : Bool :=
  !opinionReferred || (contentMeetsOpinion && sentToCommittee && decide (reportDay ≤ deadline))

theorem reviewReportDeadlineApplies (reportDay deadline : Nat) :
    reviewReportRequirementsMet true true true reportDay deadline =
      decide (reportDay ≤ deadline) := rfl

example : reviewReportRequirementsMet true true true 12 12 = true := by decide
example : reviewReportRequirementsMet true true true 13 12 = false := by decide
example : reviewReportRequirementsMet true false true 11 12 = false := by decide
```

</details>

> 第九条　常务委员会认为必要时，可以对司法机关专项工作报告作出决议。司法机关应当在决议规定的期限内，将执行决议的情况向常务委员会报告。

[第 9 条 · 执行专项工作报告决议的情况报告 · 查看 Lean 形式化](河北省人民代表大会常务委员会关于监督司法机关工作的规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执行专项工作报告决议的情况报告。仅建模决议作出后的报告要求。司法机关须在决议规定期限内向常务委员会报告执行情况。 -/
def resolutionReportRequirementsMet
    (resolutionIssued reportsImplementation sentToCommittee : Bool)
    (reportDay deadline : Nat) : Bool :=
  !resolutionIssued ||
    (reportsImplementation && sentToCommittee && decide (reportDay ≤ deadline))

theorem timelyResolutionReportNeedsContentAndRecipient
    (reportsImplementation sentToCommittee : Bool) (reportDay deadline : Nat)
    (timely : reportDay ≤ deadline) :
    resolutionReportRequirementsMet true reportsImplementation sentToCommittee reportDay deadline =
      (reportsImplementation && sentToCommittee) := by
  simp [resolutionReportRequirementsMet, timely]

example : resolutionReportRequirementsMet true true true 5 6 = true := by decide
example : resolutionReportRequirementsMet true true false 5 6 = false := by decide
example : resolutionReportRequirementsMet true true true 7 6 = false := by decide
```

</details>

### [河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817486e57dc)

国家库快照版本 4028abcc6127779301612817486e57dc。

> 第二条　常委会组成人员参加常委会的执法检查和视察活动，应当按照常委会年度执法检查和视察计划、通知的要求，学习有关法律、法规，并收集和研究实施情况资料，为参加执法检查和视察做必要的准备。

[第 2 条 · 组成人员参加活动前的准备事项 · 查看 Lean 形式化](河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组成人员参加活动前的准备事项。参加常委会执法检查或视察前，应依年度计划和通知学习有关法律法规，并收集和研究实施情况资料。 -/
def preparationComplete (studied collected researched : Bool) : Bool :=
  studied && collected && researched

theorem studyingAndCollectingWithoutResearchIsInsufficient :
    preparationComplete true true false = false := rfl

example : preparationComplete true true true = true := rfl
example : preparationComplete true false true = false := rfl
```

</details>

> 第三条　常委会组成人员可以根据常委会年度执法检查和视察计划，提出拟参加某项活动的要求，由常委会相关工作委员会按照有关执法检查工作程序的规定负责协调安排，列入执法检查和视察活动方案。

[第 3 条 · 组成人员提出参加要求后的协调和列入方案 · 查看 Lean 形式化](河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组成人员提出参加要求后的协调和列入方案。组成人员可以根据年度计划提出参加要求，由相关工作委员会按规定程序协调安排并列入活动方案。 -/
def requestedParticipationArranged (requested coordinated included : Bool) : Bool :=
  requested && coordinated && included

theorem coordinationWithoutInclusionIsInsufficient :
    requestedParticipationArranged true true false = false := rfl

example : requestedParticipationArranged true true true = true := rfl
example : requestedParticipationArranged true false true = false := rfl
```

</details>

### [河北省人民代表大会常务委员会组成人员守则](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第十三条　担任省人民代表大会专门委员会主任委员、副主任委员、委员的常务委员会组成人员，应当积极参加专门委员会的活动，遵守专门委员会的工作规则和制度。其他常务委员会组成人员应当按照常务委员会的工作安排，积极参与有关工作委员会的工作，遵守有关工作规则和制度。

[第 13 条 · 两类常务委员会组成人员的参与和守规义务 · 查看 Lean 形式化](河北省人民代表大会常务委员会组成人员守则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类常务委员会组成人员的参与和守规义务。担任专门委员会职务者适用专门委员会活动及规则义务，其他人员按安排参与工作委员会工作并遵守有关规则。 -/
def committeeDutiesMet (holdsSpecialCommitteeRole attendsSpecialWork followsSpecialRules
    attendsAssignedWork followsWorkRules : Bool) : Bool :=
  if holdsSpecialCommitteeRole then attendsSpecialWork && followsSpecialRules
  else attendsAssignedWork && followsWorkRules

theorem participationAloneInsufficient (holdsSpecialCommitteeRole : Bool) :
    committeeDutiesMet holdsSpecialCommitteeRole true false true false = false := by
  cases holdsSpecialCommitteeRole <;> rfl

example : committeeDutiesMet true true true false false = true := rfl
example : committeeDutiesMet false true true false true = false := rfl
```

</details>

> 第十九条　常务委员会组成人员未请假或者请假未经批准缺席常务委员会会议，以及一年内不能保证至少参加两次常务委员会执法检查、视察、调查研究活动的，应当向主任会议作出书面检查，由主任会议研究提出处理意见；情节严重的，建议按照有关程序辞去常务委员会组成人员职务。

[第 19 条 · 须向主任会议作出书面检查的情形 · 查看 Lean 形式化](河北省人民代表大会常务委员会组成人员守则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 须向主任会议作出书面检查的情形。未经批准缺席常务委员会会议，或者年度相关活动参加不足两次，触发书面检查。 -/
def writtenSelfReviewRequired (absent leaveApproved : Bool) (annualActivityCount : Nat) : Bool :=
  (absent && !leaveApproved) || decide (annualActivityCount < 2)

theorem unapprovedAbsenceTriggersReviewAtMinimum :
    writtenSelfReviewRequired true false 2 = true := rfl

example : writtenSelfReviewRequired false false 1 = true := rfl
example : writtenSelfReviewRequired true true 2 = false := rfl
```

</details>

### [河北省人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44)

索引公布日 2024-09-25，施行日 2024-11-01。

> 第十条　有关重大事项的议案，一般应当在省人民代表大会常务委员会会议举行的三十日前提出；有关重大事项的报告，一般应当在常务委员会会议举行的二十日前提出。因特殊情况需要临时提交议案或者报告的除外。

[第 10 条 · 重大事项议案和报告的提交时限 · 查看 Lean 形式化](河北省人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案和报告的提交时限。以距开会的天数判断普通提交时限，议案至少提前三十日、报告至少提前二十日，确需临时提交的特殊情况除外 -/
inductive Article10Submission where
  | proposal
  | report

def article10LeadTimeMet (submission : Article10Submission) (daysBeforeMeeting : Nat)
    (needsExceptionalSubmission : Bool) : Prop :=
  needsExceptionalSubmission = true ∨
    (match submission with | .proposal => 30 | .report => 20) ≤ daysBeforeMeeting

theorem article10_ordinary_proposal_lead_time_implies_report_lead_time (days : Nat)
    (h : article10LeadTimeMet .proposal days false) :
    article10LeadTimeMet .report days false := by
  rcases h with hException | hDays
  · exact Or.inl hException
  · exact Or.inr (Nat.le_trans (by decide : 20 ≤ 30) hDays)

example : article10LeadTimeMet .report 20 false := by
  unfold article10LeadTimeMet
  decide

example : ¬ article10LeadTimeMet .proposal 29 false := by
  unfold article10LeadTimeMet
  decide

example : article10LeadTimeMet .proposal 0 true := by
  unfold article10LeadTimeMet
  decide
```

</details>

> 第十七条　省人民代表大会常务委员会依法作出的有关重大事项的决议、决定，有关国家机关应当认真执行，并在决议、决定规定的期限内报告贯彻执行情况。没有规定报告期限的，一般在决议、决定生效后六个月内向省人民代表大会常务委员会报告。
> 有关重大事项经审议后，省人民代表大会常务委员会主任会议认为不需要作出决议、决定的，应当由省人民代表大会常务委员会有关工作机构将审议意见转交有关国家机关或者单位研究办理。

[第 17 条 · 决议或决定的执行情况报告期限 · 查看 Lean 形式化](河北省人民代表大会常务委员会讨论决定重大事项的规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 决议或决定的执行情况报告期限。规定报告期限时采用该期限，未规定时采用生效后六个月的一般期限；以截止值表示两种情形，六个月截止值由外部按实际生效日确定 -/
def article17ReportingDeadline (specifiedDeadline : Option Nat) (sixMonthDeadline : Nat) : Nat :=
  specifiedDeadline.getD sixMonthDeadline

def article17ReportTimely (specifiedDeadline : Option Nat) (sixMonthDeadline reportDate : Nat) : Prop :=
  reportDate ≤ article17ReportingDeadline specifiedDeadline sixMonthDeadline

theorem article17_explicit_deadline_governs (specifiedDeadline sixMonthDeadline reportDate : Nat) :
    article17ReportTimely (some specifiedDeadline) sixMonthDeadline reportDate ↔
      reportDate ≤ specifiedDeadline := by
  rfl

example : article17ReportTimely none 180 180 := by
  unfold article17ReportTimely article17ReportingDeadline
  decide

example : ¬ article17ReportTimely (some 90) 180 91 := by
  unfold article17ReportTimely article17ReportingDeadline
  decide
```

</details>

### [河北省人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第十一条　对初步拟定为常务委员会会议议题的法规案和具有法规性质的决议、决定案，报请批准的地方性法规、自治条例和单行条例，除特殊情况外，应当在常务委员会举行会议的七日前，由办公厅将文本和其他有关材料发给常务委员会组成人员。

[第 11 条 · 指定拟列会议议题材料的送交期限 · 查看 Lean 形式化](河北省人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定拟列会议议题材料的送交期限。无特殊情况且属于本条列举的初拟会议议题时，办公厅须至少提前七日送交材料 -/
def meetsMaterialDeadline (coveredTopic specialCase : Bool) (daysAhead : Nat) : Prop :=
  coveredTopic = true → specialCase = false → 7 ≤ daysAhead

theorem ordinaryCoveredMaterialsSentSevenDaysAhead (daysAhead : Nat)
    (h : meetsMaterialDeadline true false daysAhead) : 7 ≤ daysAhead :=
  h rfl rfl

example : meetsMaterialDeadline true false 7 := by
  unfold meetsMaterialDeadline
  decide
example : ¬ meetsMaterialDeadline true false 6 := by
  unfold meetsMaterialDeadline
  decide
example : meetsMaterialDeadline true true 6 := by
  unfold meetsMaterialDeadline
  decide
```

</details>

> 第十八条　主任会议、专门委员会、省人民政府，或者常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案。

[第 18 条 · 议案提出主体与职权范围 · 查看 Lean 形式化](河北省人民代表大会常务委员会议事规则.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案提出主体与职权范围。属于常委会职权范围的议案可由主任会议、专门委员会、省人民政府提出，或由至少五名常委会组成人员联名提出 -/
inductive MotionProposer where
  | chairsCouncil
  | specialCommittee
  | provincialGovernment
  | jointMembers (count : Nat)

def canProposeMotion (proposer : MotionProposer) (withinJurisdiction : Bool) : Prop :=
  withinJurisdiction = true ∧
    match proposer with
    | .chairsCouncil | .specialCommittee | .provincialGovernment => True
    | .jointMembers count => 5 ≤ count

theorem validJointMotionNeedsJurisdictionAndFiveMembers (count : Nat)
    (withinJurisdiction : Bool)
    (h : canProposeMotion (.jointMembers count) withinJurisdiction) :
    withinJurisdiction = true ∧ 5 ≤ count := h

example : canProposeMotion (.jointMembers 5) true := by
  unfold canProposeMotion
  decide
example : ¬ canProposeMotion (.jointMembers 4) true := by
  unfold canProposeMotion
  decide
example : ¬ canProposeMotion .provincialGovernment false := by
  unfold canProposeMotion
  decide
```

</details>

### [河北省人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309)

索引公布日 2024-01-24，施行日 2024-01-24。

> 第五十七条　省人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
> 主席团或者十分之一以上的代表书面联名，可以提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。

[第 57 条 · 提议组织特定问题调查委员会 · 查看 Lean 形式化](河北省人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提议组织特定问题调查委员会。主席团可以提议，代表提议须有十分之一以上代表书面联名 -/
inductive InquiryProposalSource where
  | presidium
  | delegates (writtenSignatures : Nat)

def inquiryProposalEligible (totalDelegates : Nat) : InquiryProposalSource → Bool
  | .presidium => true
  | .delegates writtenSignatures =>
    decide (0 < totalDelegates ∧ writtenSignatures ≤ totalDelegates ∧
      totalDelegates ≤ 10 * writtenSignatures)

theorem oneTenthWrittenSignaturesSuffice (writtenSignatures : Nat)
    (positive : 0 < writtenSignatures) :
    inquiryProposalEligible (10 * writtenSignatures) (.delegates writtenSignatures) = true := by
  have withinTotal : writtenSignatures ≤ 10 * writtenSignatures := by omega
  have totalPositive : 0 < 10 * writtenSignatures := by omega
  simp [inquiryProposalEligible, withinTotal, totalPositive]

example : inquiryProposalEligible 101 (.delegates 11) = true := rfl
example : inquiryProposalEligible 101 (.delegates 10) = false := rfl
example : inquiryProposalEligible 101 .presidium = true := rfl
```

</details>

> 第六十二条　省人民代表大会代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
> 要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言顺序；在大会全体会议上临时要求发言的，经大会执行主席许可，始得发言。

[第 62 条 · 大会全体会议个人发言次数和时限 · 查看 Lean 形式化](河北省人民代表大会议事规则.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会全体会议个人发言次数和时限。每人至多发言两次，第一次不超过十分钟，第二次不超过五分钟 -/
def plenarySpeechDurationsAllowed : List Nat → Bool
  | [] => true
  | [firstMinutes] => decide (firstMinutes ≤ 10)
  | [firstMinutes, secondMinutes] => decide (firstMinutes ≤ 10 ∧ secondMinutes ≤ 5)
  | _ => false

theorem bothSpeakingLimitsAreInclusive :
    plenarySpeechDurationsAllowed [10, 5] = true := rfl

example : plenarySpeechDurationsAllowed [10] = true := rfl
example : plenarySpeechDurationsAllowed [9, 6] = false := rfl
example : plenarySpeechDurationsAllowed [1, 1, 1] = false := rfl
```

</details>

### [河北省人民防空工程维护与使用管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611)

国家库快照版本 4028abcc61277793016127f5d3053611。

> 第七条　人民防空工程的维护管理经费：
> （一）公用的人民防空工程由人民防空主管部门从人民防空工程维护管理费中列支，其中，县级以上人民政府的人民防空指挥工程列入同级财政预算；
> （二）公用以外的人民防空工程由其所属单位负担。
> 平时使用的人民防空工程由使用人负担。

[第 7 条 · 维护管理经费负担 · 查看 Lean 形式化](河北省人民防空工程维护与使用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理经费负担。平时使用的工程由使用人负担，其他工程区分同级财政预算、主管部门维护管理费和所属单位 -/
inductive MaintenanceCategory where
  | publicCommandAtCountyLevelOrAbove
  | otherPublic
  | nonpublic

inductive MaintenanceCostSource where
  | sameLevelBudget
  | authorityMaintenanceFunds
  | owningUnit
  | user

def maintenanceCostSource (usedInPeacetime : Bool) (category : MaintenanceCategory) :
    MaintenanceCostSource :=
  if usedInPeacetime then .user
  else match category with
    | .publicCommandAtCountyLevelOrAbove => .sameLevelBudget
    | .otherPublic => .authorityMaintenanceFunds
    | .nonpublic => .owningUnit

theorem ordinaryUseAssignsCostToUser (category : MaintenanceCategory) :
    maintenanceCostSource true category = .user := rfl

example : maintenanceCostSource true .nonpublic = .user := rfl
example : maintenanceCostSource false .nonpublic = .owningUnit := rfl
example : maintenanceCostSource false .otherPublic = .authorityMaintenanceFunds := rfl
example : maintenanceCostSource false .publicCommandAtCountyLevelOrAbove = .sameLevelBudget := rfl
```

</details>

> 第二十二条　对平时使用人民防空工程的使用人提供便利，并依照下列规定予以优惠：
> （一）对用于平时使用的人民防空工程的投资，免缴城市基础设施配套费、城市旧区改造费；
> （二）已经建成的人民防空工程增设通风、出入等孔口及地面附属设施所需的用地，人民政府可以采用划拨的方式提供土地使用权；
> （三）人民防空工程内的通风、照明、排水等战备设施用电，按民用电价收费。

[第 22 条 · 第一项投资费用优惠 · 查看 Lean 形式化](河北省人民防空工程维护与使用管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项投资费用优惠。用于平时使用的工程投资免缴城市基础设施配套费和城市旧区改造费 -/
inductive InvestmentFee where
  | cityInfrastructure
  | oldDistrictRenewal
  | otherFee

def investmentFeeExempt (forPeacetimeUse : Bool) (fee : InvestmentFee) : Bool :=
  forPeacetimeUse && match fee with
    | .cityInfrastructure | .oldDistrictRenewal => true
    | .otherFee => false

theorem peacetimeInvestmentExemptFromBothFees :
    investmentFeeExempt true .cityInfrastructure = true ∧
    investmentFeeExempt true .oldDistrictRenewal = true := ⟨rfl, rfl⟩

example : investmentFeeExempt true .oldDistrictRenewal = true := rfl
example : investmentFeeExempt false .cityInfrastructure = false := rfl
example : investmentFeeExempt true .otherFee = false := rfl
```

</details>

### [河北省价格监督检查条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0)

索引公布日 2015-05-29。

> 第六条　经营者有权自主制定属于市场调节的价格和政府指导价规定幅度内的价格。

[第 6 条 · 经营者自主定价事项 · 查看 Lean 形式化](河北省价格监督检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者自主定价事项。市场调节价和落在政府指导价规定幅度内的价格分两类核对 -/
inductive PricingRegime where
  | marketAdjusted
  | governmentGuided (lower upper : Nat)
  | other

def maySetPrice (regime : PricingRegime) (price : Nat) : Prop :=
  match regime with
  | .marketAdjusted => True
  | .governmentGuided lower upper => lower ≤ price ∧ price ≤ upper
  | .other => False

theorem guidedPriceInRange (lower upper price : Nat) :
    maySetPrice (.governmentGuided lower upper) price ↔
      lower ≤ price ∧ price ≤ upper := by
  rfl

example : maySetPrice (.governmentGuided 100 120) 120 := by
  unfold maySetPrice
  decide

example : ¬ maySetPrice (.governmentGuided 100 120) 121 := by
  unfold maySetPrice
  decide

example : maySetPrice .marketAdjusted 121 := by
  unfold maySetPrice
  decide
```

</details>

> 第十九条　被检查单位或者个人应当配合价格监督检查，就检查事项涉及的问题作出说明，如实反映情况，提供有关资料，不得拒绝、阻挠、拖延。

[第 19 条 · 被检查单位或个人的配合行为 · 查看 Lean 形式化](河北省价格监督检查条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被检查单位或个人的配合行为。同时核对作出说明、如实反映情况、提供有关资料以及拒绝、阻挠、拖延三项禁止 -/
def cooperationRequirementsMet (explained truthful supplied refused obstructed delayed : Bool) :
    Bool :=
  explained && truthful && supplied && !refused && !obstructed && !delayed

theorem obstructionPrecludesCooperation (explained truthful supplied refused delayed : Bool) :
    cooperationRequirementsMet explained truthful supplied refused true delayed = false := by
  simp [cooperationRequirementsMet]

example : cooperationRequirementsMet true true true false false false = true := by decide
example : cooperationRequirementsMet true true true false true false = false := by decide
example : cooperationRequirementsMet true true false false false false = false := by decide
```

</details>

### [河北省企业民主管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第二十二条　职工代表大会闭会期间，除法律法规规定应当提交职工代表大会审议通过的事项外，可以根据职工代表大会的授权，对需要及时处理的重要事项，由企业工会召集职工代表团（组）长和专门委员会负责人召开联席会议，处理结果应当及时向职工公布，并提请下一次职工代表大会确认。

[第 22 条 · 职工代表大会闭会期间的联席会议 · 查看 Lean 形式化](河北省企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工代表大会闭会期间的联席会议。在大会授权、重要事项需要及时处理且依法无须提交大会审议通过时，由企业工会召集联席会议 -/
def jointMeetingPermitted (inRecess authorized important urgent requiresAssemblyApproval : Bool) : Bool :=
  inRecess && authorized && important && urgent && !requiresAssemblyApproval

theorem assemblyApprovalExcludesJointMeeting (recess authorized important urgent : Bool) :
    jointMeetingPermitted recess authorized important urgent true = false := by
  simp [jointMeetingPermitted]

example : jointMeetingPermitted true true true true false = true := by decide
example : jointMeetingPermitted true false true true false = false := by decide
```

</details>

> 第四十一条　职工董事、职工监事的候选人由公司制企业工会提名，也可以由三分之一以上的职工代表或者十分之一以上的职工联名推荐，经职工代表大会以无记名投票方式差额选举产生。

[第 41 条 · 职工董事和职工监事候选人提名或推荐 · 查看 Lean 形式化](河北省企业民主管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工董事和职工监事候选人提名或推荐。工会提名、至少三分之一职工代表联名推荐、至少十分之一职工联名推荐可独立满足候选人来源要求 -/
def workerCandidateSource (unionNomination : Bool)
    (representativeSignatures representatives workerSignatures workers : Nat) : Bool :=
  unionNomination ||
    decide (0 < representatives ∧ representatives ≤ 3 * representativeSignatures) ||
    decide (0 < workers ∧ workers ≤ 10 * workerSignatures)

theorem exactRecommendationThresholdsQualify :
    workerCandidateSource false 2 6 0 20 = true ∧
    workerCandidateSource false 0 6 2 20 = true := by decide

example : workerCandidateSource true 0 6 0 20 = true := by decide
example : workerCandidateSource false 1 6 1 20 = false := by decide
```

</details>

### [河北省企业职工职业技能竞赛促进条例](https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1)

索引公布日 2025-07-29，施行日 2025-07-29。

> 第七条　县级以上竞赛由县级以上总工会会同有关部门组织开展。
> 县级以上竞赛应当突出重点、各有侧重、统筹兼顾、分类实施，坚持企业自愿、服务发展、公平公正、开放办赛，应当发挥引领作用，带动企业广泛组织内部竞赛，激励职工积极参加各类竞赛。
> 县级竞赛由县级总工会牵头，组织本行政区域内省重点特色产业集群中规模以上企业，依托行业龙头企业，在实际生产场景中，围绕操作规范、技术达标、生产安全，以生产一线职工为重点，主要开展技术操作竞赛活动。
> 市级竞赛由市总工会牵头，组织本行政区域内专精特新“小巨人”企业，围绕专业化、精细化、特色化、新颖化，以生产技术骨干为重点，主要开展技术创新竞赛活动。
> 省级竞赛由省总工会牵头，组织本行政区域内制造业百强企业，围绕省重大战略、重大工程、重大项目，以劳模工匠、高技能人才、生产技术研发人员为重点，主要开展技术创造竞赛活动。
> 县级以上总工会除组织本条第三款、第四款、第五款规定的竞赛类型外，可以组织其他类型竞赛。支持和鼓励各行各业立足行业特点，围绕产业发展，组织各级各类竞赛。
> 组织县级以上竞赛不得影响企业、职工正常生产、生活秩序。
> 县级以上总工会应当对接做好上级总工会组织开展的企业职工职业技能竞赛工作。

[第 7 条 · 第四款与第五款的重点竞赛配置 · 查看 Lean 形式化](河北省企业职工职业技能竞赛促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款与第五款的重点竞赛配置。区分市级、省级重点竞赛的牵头工会、参赛企业范围和活动方向 -/
inductive CompetitionLead where
  | municipalFederation | provincialFederation
  deriving DecidableEq

inductive CompetitionFocus where
  | innovation | creation
  deriving DecidableEq

def municipalInnovationConfiguration (lead : CompetitionLead) (localEnterprises specializedGiants : Bool)
    (focus : CompetitionFocus) : Prop :=
  lead = .municipalFederation ∧ localEnterprises = true ∧ specializedGiants = true ∧ focus = .innovation

def provincialCreationConfiguration (lead : CompetitionLead) (localEnterprises topManufacturers : Bool)
    (focus : CompetitionFocus) : Prop :=
  lead = .provincialFederation ∧ localEnterprises = true ∧ topManufacturers = true ∧ focus = .creation

theorem municipalAndProvincialConfigurationsRequireDifferentLeads {lead : CompetitionLead}
    {municipalLocal provincialLocal specializedGiants topManufacturers : Bool}
    {municipalFocus provincialFocus : CompetitionFocus}
    (municipal : municipalInnovationConfiguration lead municipalLocal specializedGiants municipalFocus) :
    ¬ provincialCreationConfiguration lead provincialLocal topManufacturers provincialFocus := by
  intro provincial
  cases municipal.1.symm.trans provincial.1

example : municipalInnovationConfiguration .municipalFederation true true .innovation := by
  unfold municipalInnovationConfiguration
  decide
example : ¬ municipalInnovationConfiguration .municipalFederation false true .innovation := by
  unfold municipalInnovationConfiguration
  decide
example : provincialCreationConfiguration .provincialFederation true true .creation := by
  unfold provincialCreationConfiguration
  decide
example : ¬ provincialCreationConfiguration .provincialFederation true true .innovation := by
  unfold provincialCreationConfiguration
  decide
```

</details>

> 第十九条　参赛选手违反竞赛规则，或者有冒名顶替、作弊、扰乱竞赛秩序等情形的，终止其比赛资格，取消比赛成绩，取消已经获得的相关荣誉、称号并追回物质奖励。

[第 19 条 · 列举的违规情形与处理事项 · 查看 Lean 形式化](河北省企业职工职业技能竞赛促进条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的违规情形与处理事项。违规、冒名顶替、作弊或扰乱秩序任一情形触发终止资格、取消成绩以及对已获荣誉称号和物质奖励的处理 -/
structure CompetitionConduct where
  brokeRules : Bool
  impersonated : Bool
  cheated : Bool
  disruptedOrder : Bool

def competitionSanctionsApply (conduct : CompetitionConduct) : Bool :=
  conduct.brokeRules || conduct.impersonated || conduct.cheated || conduct.disruptedOrder

structure CompetitionSanctions where
  terminateEligibility : Bool
  annulResult : Bool
  revokeHonorsAndTitles : Bool
  recoverMaterialAwards : Bool
  deriving DecidableEq

def competitionSanctions (conduct : CompetitionConduct) (hasHonorsOrTitles hasMaterialAwards : Bool) :
    CompetitionSanctions :=
  let applies := competitionSanctionsApply conduct
  ⟨applies, applies, applies && hasHonorsOrTitles, applies && hasMaterialAwards⟩

theorem cheatingRequiresDisqualificationAndAnnulment (conduct : CompetitionConduct)
    (honors awards : Bool) (cheated : conduct.cheated = true) :
    (competitionSanctions conduct honors awards).terminateEligibility = true ∧
      (competitionSanctions conduct honors awards).annulResult = true := by
  simp [competitionSanctions, competitionSanctionsApply, cheated]

example : competitionSanctions ⟨false, false, true, false⟩ false true = ⟨true, true, false, true⟩ := by
  decide
example : competitionSanctions ⟨false, false, false, false⟩ true true = ⟨false, false, false, false⟩ := by
  decide
```

</details>

### [河北省企业集体协商条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第二十九条　集体合同草案应当由工会或者职工方协商代表提交职工代表大会或者职工大会审议通过。职工代表大会或者职工大会讨论集体合同草案，应当有三分之二以上职工代表或者全体职工三分之二以上出席，经全体职工代表过半数或者全体职工过半数同意，方获通过。集体合同草案通过后，由双方首席协商代表签字盖章。
> 集体合同草案未获通过的，双方协商代表应当就未通过事项进行补充协商后，在三十日内再次提交审议。

[第 29 条 · 第二款的会议出席与表决门槛 · 查看 Lean 形式化](河北省企业集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的会议出席与表决门槛。以全体有资格人员为分母计算出席人数与同意人数 -/
def DraftThreshold (total present yesVotes : Nat) : Prop :=
  2 * total ≤ 3 * present ∧ total < 2 * yesVotes

theorem draftThreshold_iff (total present yesVotes : Nat) :
    DraftThreshold total present yesVotes ↔
      2 * total ≤ 3 * present ∧ total / 2 < yesVotes := by
  unfold DraftThreshold
  omega

example : DraftThreshold 12 8 7 := by unfold DraftThreshold; decide
example : ¬ DraftThreshold 12 8 6 := by unfold DraftThreshold; decide
example : ¬ DraftThreshold 12 7 7 := by unfold DraftThreshold; decide
```

</details>

> 第三十一条　集体合同的期限为一至三年，工资专项集体合同期限一般为一年。
> 集体合同期满前六十日内，双方应当依照本条例规定的程序重新协商、签订或者续订集体合同。

[第 31 条 · 第一款的一般集体合同期限 · 查看 Lean 形式化](河北省企业集体协商条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的一般集体合同期限。以完整年数表示一般集体合同的期限，下限一年且上限三年 -/
def OrdinaryTerm (years : Nat) : Prop := 1 ≤ years ∧ years ≤ 3

theorem ordinaryTerm_iff (years : Nat) :
    OrdinaryTerm years ↔ years = 1 ∨ years = 2 ∨ years = 3 := by
  unfold OrdinaryTerm
  omega

example : OrdinaryTerm 3 := by unfold OrdinaryTerm; decide
example : ¬ OrdinaryTerm 4 := by unfold OrdinaryTerm; decide
```

</details>

### [河北省优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第四条　坚持权利平等、机会平等、规则平等，保障各种所有制经济平等受到法律保护。经营主体依法享有自主决定经营业态和模式的权利、人身和财产权益受保护的权利、平等参与市场竞争的权利、对营商环境工作进行监督和评价的权利。
> 经营主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、生态环境保护、劳动者权益保护、消费者权益保护、知识产权保护等法定义务，在国际经贸活动中遵循国际通行规则。

[第 4 条 · 经营主体依法享有的列举权利 · 查看 Lean 形式化](河北省优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营主体依法享有的列举权利。经营主体依法享有自主决定经营业态和模式、获得人身财产权益保护、平等竞争、监督评价营商环境工作的权利 -/
inductive ListedMarketRight where
  | chooseBusinessFormat | protectionOfPersonAndProperty
  | equalCompetition | overseeAndEvaluateBusinessEnvironment

def hasListedMarketRight (marketEntity lawfulExercise : Bool) (_right : ListedMarketRight) : Bool :=
  marketEntity && lawfulExercise

theorem marketEntityMayEvaluateBusinessEnvironment :
    hasListedMarketRight true true .overseeAndEvaluateBusinessEnvironment = true := rfl

example : hasListedMarketRight true true .equalCompetition = true := rfl
example : hasListedMarketRight false true .chooseBusinessFormat = false := rfl
example : hasListedMarketRight true false .overseeAndEvaluateBusinessEnvironment = false := rfl
```

</details>

> 第三十三条　县级以上人民政府应当建立项目落地保障机制和承诺办结制度，实行项目跟踪服务责任制，可以组建专班或者指定工作人员全程代办、无偿帮办，及时协调解决项目审批、要素保障、建设和生产经营中的相关问题。

[第 33 条 · 县级以上人民政府的项目落地服务 · 查看 Lean 形式化](河北省优化营商环境条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的项目落地服务。县级以上人民政府应建立落地保障机制和承诺办结制度，实行项目跟踪服务责任制，可组建专班或指定工作人员 -/
structure ProjectServiceSystems where
  implementationGuarantee : Bool
  completionCommitment : Bool
  trackingResponsibility : Bool
  deriving DecidableEq

def requiredProjectServiceSystems (countyOrHigherGovernment : Bool) : ProjectServiceSystems :=
  ⟨countyOrHigherGovernment, countyOrHigherGovernment, countyOrHigherGovernment⟩

theorem countyOrHigherGovernmentMustImplementProjectSystems :
    requiredProjectServiceSystems true = ⟨true, true, true⟩ := rfl

example : (requiredProjectServiceSystems true).trackingResponsibility = true := rfl
example : (requiredProjectServiceSystems false).completionCommitment = false := rfl
```

</details>

### [河北省优化行政审批条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第二十七条　对实行告知承诺制的行政许可事项,申请人可以自主选择是否采用告知承诺方式办理。
> 申请人申请办理实行告知承诺制的行政许可事项,自愿签署告知承诺书并且提交的其他材料符合要求的,行政审批部门、承担行政审批的行业主管部门应当当场作出行政许可决定。
> 申请人有较严重的不良信用记录或者存在曾作出虚假承诺等情形的,在信用修复前不适用告知承诺制。

[第 27 条 · 告知承诺办理的当场决定 · 查看 Lean 形式化](河北省优化行政审批条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 告知承诺办理的当场决定。适用告知承诺且未受未修复信用障碍限制时，自愿签署并提交合格的其他材料触发当场决定 -/
def mustDecideOnSpotByCommitment (commitmentAvailable voluntarilySigned
    otherMaterialsConform creditImpediment repaired : Bool) : Bool :=
  commitmentAvailable && voluntarilySigned && otherMaterialsConform &&
    (!creditImpediment || repaired)

theorem unrepairedCreditBarsCommitmentRoute (voluntary materials : Bool) :
    mustDecideOnSpotByCommitment true voluntary materials true false = false := by
  unfold mustDecideOnSpotByCommitment
  simp

example : mustDecideOnSpotByCommitment true true true true true = true := by decide
example : mustDecideOnSpotByCommitment true true false false false = false := by decide
```

</details>

> 第四十四条　申请人可以委托代理人申请办理行政许可事项,法律法规规定应当由本人亲自申请办理的除外。
> 申请人委托代理人申请办理行政许可事项的,代理人应当提交载明委托事项和代理人权限的授权委托书,并出示身份证明。

[第 44 条 · 委托代理申请 · 查看 Lean 形式化](河北省优化行政审批条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托代理申请。本人申请例外排除代理路径，本路径所需文件为载明委托事项与权限的授权书和出示的身份证明 -/
def authorizedAgentSubmission (personalApplicationRequired entrusted
    documentStatesMatter documentStatesAuthority idPresented : Bool) : Bool :=
  !personalApplicationRequired && entrusted && documentStatesMatter &&
    documentStatesAuthority && idPresented

theorem personalApplicationExceptionControls (entrusted matter authority identity : Bool) :
    authorizedAgentSubmission true entrusted matter authority identity = false := by
  rfl

example : authorizedAgentSubmission false true true true true = true := by decide
example : authorizedAgentSubmission false true true false true = false := by decide
```

</details>

### [河北省体育设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6)

国家库快照版本 4028abcc6127779301612875d36933b6。

> 第十一条　城市新建居住区，应当按照国家《城市居住区规划设计规范》的规定配建公共体育设施。

[第 11 条 · 城市新建居住区的公共体育设施配建 · 查看 Lean 形式化](河北省体育设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市新建居住区的公共体育设施配建。对城市新建居住区，配建及符合规划设计规范应同时具备 -/
def housingFacilityRuleSatisfied (urban newlyBuilt facilitiesProvided standardMet : Bool) : Bool :=
  !(urban && newlyBuilt) || (facilitiesProvided && standardMet)

theorem newUrbanAreaNeedsCompliantFacilities (standardMet : Bool) :
    housingFacilityRuleSatisfied true true true standardMet = standardMet := by
  cases standardMet <;> decide

example : housingFacilityRuleSatisfied true true true true = true := by decide
example : housingFacilityRuleSatisfied true true false true = false := by decide
```

</details>

> 第十七条　县级以上人民政府体育行政主管部门对本行政区域内的体育设施实行登记管理制度。
> 体育设施的管理单位和个人应当到当地人民政府体育行政主管部门办理登记手续。

[第 17 条 · 体育设施管理单位和个人办理登记 · 查看 Lean 形式化](河北省体育设施管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育设施管理单位和个人办理登记。管理单位和个人均须在当地人民政府体育行政主管部门登记 -/
inductive FacilityManager where
  | organization
  | individual

def facilityRegistrationSatisfied (_manager : FacilityManager)
    (registrationCompleted localSportsAuthority : Bool) : Bool :=
  registrationCompleted && localSportsAuthority

theorem localSportsAuthorityRequired (manager : FacilityManager) (registrationCompleted : Bool) :
    facilityRegistrationSatisfied manager registrationCompleted false = false := by
  cases manager <;> cases registrationCompleted <;> decide

example : facilityRegistrationSatisfied .individual true true = true := by decide
example : facilityRegistrationSatisfied .organization false true = false := by decide
```

</details>

### [河北省供热用热管理规定](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529)

索引公布日 2022-09-28，施行日 2022-09-28。

> 第十九条　供热设施具备分户关闭条件的，在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户可以在供热期开始三十日前向供热企业申请整个供热期暂停供热或者恢复用热，供热企业应当采取措施满足符合条件用户的暂停供热或者恢复用热要求。具体办法由设区的市制定。

[第 19 条 · 用户申请整个供热期暂停或恢复用热的列明条件 · 查看 Lean 形式化](河北省供热用热管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用户申请整个供热期暂停或恢复用热的列明条件。设施可分户关闭、其他用户用热和共用设施安全运行均不受影响，且在供热期开始三十日前申请。 -/
def meetsHeatingApplicationConditions
    (independentShutoff otherUsersUnaffected sharedFacilitiesSafe wholeSeason : Bool)
    (daysBeforeSeason : Nat) : Bool :=
  independentShutoff && otherUsersUnaffected && sharedFacilitiesSafe &&
    wholeSeason && decide (30 ≤ daysBeforeSeason)

theorem lateApplicationFailsDespiteFacilityConditions (days : Nat) (h : days < 30) :
    meetsHeatingApplicationConditions true true true true days = false := by
  simp [meetsHeatingApplicationConditions, Nat.not_le.mpr h]

example : meetsHeatingApplicationConditions true true true true 31 = true := by decide
example : meetsHeatingApplicationConditions true true false true 31 = false := by decide
```

</details>

> 第二十四条　供热企业对其运营管理的供热设备设施承担检查、维修、保养和更新改造责任，供热期开始十五日前完成年度检修、保养和更新改造，供热期间加强巡查巡检，及时消除隐患，保证供热设备设施安全稳定运行。热用户应当予以配合，有关部门和单位应当予以支持。

[第 24 条 · 供热企业运营管理的供热设备设施，年度工作完成期限 · 查看 Lean 形式化](河北省供热用热管理规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热企业运营管理的供热设备设施，年度工作完成期限。年度检修、保养和更新改造均应在供热期开始十五日前完成。 -/
def meetsAnnualWorkDeadlines
    (overhaulDaysBefore maintenanceDaysBefore renewalDaysBefore : Nat) : Bool :=
  decide (15 ≤ overhaulDaysBefore) && decide (15 ≤ maintenanceDaysBefore) &&
    decide (15 ≤ renewalDaysBefore)

theorem lateRenewalFailsDespiteTimelyMaintenance (overhaul maintenance renewal : Nat)
    (h : renewal < 15) :
    meetsAnnualWorkDeadlines overhaul maintenance renewal = false := by
  simp [meetsAnnualWorkDeadlines, Nat.not_le.mpr h]

example : meetsAnnualWorkDeadlines 16 17 18 = true := by decide
example : meetsAnnualWorkDeadlines 14 17 18 = false := by decide
```

</details>

### [河北省促进企业技术创新条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887)

索引公布日 2018-07-27，施行日 2018-09-01。

> 第十四条　鼓励企业创建企业技术中心、工程研究中心、重点实验室、技术创新中心等创新平台，支持企业牵头组建工业设计中心、产业创新中心、制造业创新中心、产业技术研究院等研发组织。
> 对创新平台、研发组织建设应当按照国家和本省有关规定给予一定的财政补助资金。

[第 14 条 · 创新平台和研发组织建设的财政补助 · 查看 Lean 形式化](河北省促进企业技术创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新平台和研发组织建设的财政补助。创新平台或研发组织建设按国家和本省有关规定给予一定财政补助 -/
def constructionSubsidy (innovationPlatform researchOrganization
    meetsNationalAndProvincialRules : Bool) : Bool :=
  (innovationPlatform || researchOrganization) && meetsNationalAndProvincialRules

theorem eachConstructionCategoryQualifies :
    constructionSubsidy true false true = true ∧
    constructionSubsidy false true true = true := by decide

example : constructionSubsidy true true false = false := by decide
example : constructionSubsidy false false true = false := by decide
example : constructionSubsidy false true true = true := by decide
```

</details>

> 第二十一条　鼓励企业推进技术创新与质量创新、品牌培育、标准研制融合发展，推动标准、质量、品牌、信誉联动提升。
> 以高新技术产业开发区、农业高新技术产业示范区、经济技术开发区、新型工业化产业示范基地等为重点，开展检验检测认证公共服务平台建设和区域品牌培育。对产业技术基础公共服务平台、工业产品质量控制和技术评价实验室等产业公共服务平台可以根据服务绩效给予资金补助。
> 鼓励企业参与技术标准制定，对主导制定国际、国家、行业、团体标准的企业，应当按照国家和本省有关规定给予补助。

[第 21 条 · 第三款的技术标准制定补助 · 查看 Lean 形式化](河北省促进企业技术创新条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的技术标准制定补助。企业主导制定国际、国家、行业或团体标准时按国家和本省有关规定给予补助 -/
inductive StandardRole where
  | participant
  | lead
  deriving DecidableEq

def standardsSubsidy (enterprise : Bool) (role : StandardRole)
    (international national industry groupStandard meetsNationalAndProvincialRules : Bool) : Bool :=
  enterprise && decide (role = .lead) &&
    (international || national || industry || groupStandard) && meetsNationalAndProvincialRules

theorem standardsSubsidyRequiresLeadingRole
    (enterprise international national industry groupStandard meetsNationalAndProvincialRules : Bool) :
    standardsSubsidy enterprise .participant international national industry groupStandard
      meetsNationalAndProvincialRules = false := by
  simp [standardsSubsidy]

example : standardsSubsidy true .lead false false false true true = true := by decide
example : standardsSubsidy true .participant false true false false true = false := by decide
example : standardsSubsidy true .lead true false false false false = false := by decide
```

</details>

### [河北省促进散装水泥发展条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071)

国家库快照版本 4028abcc61277793016127ff33ce4071。

> 第二十条　预拌混凝土、预拌砂浆和水泥制品生产企业应当使用散装水泥。
> 公路、港口和水利工程等建设项目应当使用散装水泥，交通运输、水利等有关行政主管部门按照规定的职责依法进行监督管理。

[第 20 条 · 两类散装水泥使用义务 · 查看 Lean 形式化](河北省促进散装水泥发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类散装水泥使用义务。预拌混凝土、预拌砂浆和水泥制品生产企业，以及公路、港口、水利工程等建设项目，均应使用散装水泥 -/
def mustUseBulkCement (readyMixConcreteProducer readyMixMortarProducer cementProductProducer
    coveredConstructionProject : Bool) : Bool :=
  readyMixConcreteProducer || readyMixMortarProducer || cementProductProducer ||
    coveredConstructionProject

theorem coveredProjectMustUseBulkCement (concrete mortar products : Bool) :
    mustUseBulkCement concrete mortar products true = true := by
  simp [mustUseBulkCement]

example : mustUseBulkCement false true false false = true := by decide
example : mustUseBulkCement false false false true = true := by decide
example : mustUseBulkCement false false false false = false := by decide
```

</details>

> 第二十四条　预拌混凝土、预拌砂浆的生产企业和符合本条例第二十三条规定可以在现场搅拌混凝土、砂浆的施工单位，应当遵守环境保护、清洁生产和城市市容环境卫生管理的相关规定，采取有效措施，使噪声、粉尘、废水的排放符合规定的排放标准。

[第 24 条 · 生产企业和依法现场搅拌施工单位的三项排放标准 · 查看 Lean 形式化](河北省促进散装水泥发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产企业和依法现场搅拌施工单位的三项排放标准。预拌混凝土或砂浆生产企业及符合第二十三条的现场搅拌施工单位，噪声、粉尘和废水排放均应达标 -/
def coveredByEmissionRequirement (readyMixProducer permittedOnSiteMixingContractor : Bool) : Bool :=
  readyMixProducer || permittedOnSiteMixingContractor

def meetsEmissionRequirement (covered noise dust wastewater : Bool) : Bool :=
  !covered || (noise && dust && wastewater)

theorem dustFailureViolatesEmissionRequirement (noise wastewater : Bool) :
    meetsEmissionRequirement true noise false wastewater = false := by
  simp [meetsEmissionRequirement]

example : meetsEmissionRequirement (coveredByEmissionRequirement false true) true true true = true := by decide
example : meetsEmissionRequirement (coveredByEmissionRequirement true false) false true true = false := by decide
```

</details>

### [河北省促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded)

索引公布日 2016-09-22。

> 第三十七条　研究开发机构、高等院校科技人员面向企业开展技术开发、技术咨询、技术服务、技术培训等横向合作活动的，应当与合作单位依法签订合同或协议，约定任务分工、资金投入和使用、知识产权归属、权益分配等事项，经费支出按照合同或者协议约定执行。对科技人员承担横向科研项目与承担政府科技计划项目，在职称评聘和业绩考核中同等对待。

[第 37 条 · 横向合作合同内容 · 查看 Lean 形式化](河北省促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 横向合作合同内容。依法签订的合同或协议应约定任务分工、资金投入和使用、知识产权归属及权益分配 -/
def compliantAgreement (signedLawfully tasks funding intellectualProperty benefits : Bool) : Bool :=
  signedLawfully && tasks && funding && intellectualProperty && benefits

theorem agreementRequiresBenefitAllocation (benefits : Bool) :
    compliantAgreement true true true true benefits = benefits := by
  simp [compliantAgreement]

example : compliantAgreement true true true true true = true := by decide
example : compliantAgreement true true false true true = false := by decide
```

</details>

> 第五十三条　违反本条例规定，国家设立的研究开发机构、高等院校阻碍科技成果完成人或者参加人依法转化职务科技成果、拒绝提供相关技术资料，或者未按照规定对完成、转化科技成果作出重要贡献的集体和个人给予奖励、报酬的，由县级以上人民政府有关部门责令限期改正；逾期不改正的，予以通报批评，对其主管负责人和直接责任人员依法给予处分。

[第 53 条 · 逾期未改正的通报批评 · 查看 Lean 形式化](河北省促进科技成果转化条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改正的通报批评。对所列阻碍转化、拒绝资料或未按规定给予奖励报酬行为，责令限期改正后逾期不改正的予以通报批评 -/
def publicCriticism (coveredInstitution obstructs refusesMaterial withholdsCompensation
    uncorrectedAfterDeadline : Bool) : Bool :=
  coveredInstitution && (obstructs || refusesMaterial || withholdsCompensation) &&
    uncorrectedAfterDeadline

theorem noCriticismConditionWhenCorrected (coveredInstitution obstructs refusesMaterial
    withholdsCompensation : Bool) :
    publicCriticism coveredInstitution obstructs refusesMaterial withholdsCompensation false =
      false := by
  simp [publicCriticism]

example : publicCriticism true false true false true = true := by decide
example : publicCriticism true true false false false = false := by decide
```

</details>

### [河北省促进绿色建筑发展条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6)

索引公布日 2020-07-30，施行日 2020-07-30。

> 第十八条　房地产开发企业销售商品房，应当在商品房买卖合同、质量保证书和使用说明书中载明绿色建筑等级，以及节能措施、节水设施设备的保修期限、保护要求等内容，并对其真实性、准确性负责。

[第 18 条 · 商品房销售文件披露 · 查看 Lean 形式化](河北省促进绿色建筑发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品房销售文件披露。用布尔值表示各文件是否载明本条要求的内容，并检查所载内容的真实性和准确性 -/
def art18SaleCompliant (contract warranty manual truthful accurate : Bool) : Bool :=
  contract && warranty && manual && truthful && accurate

theorem art18_manual_required (truthful accurate : Bool) :
    art18SaleCompliant true true false truthful accurate = false := rfl

example : art18SaleCompliant true true true true true = true := rfl
example : art18SaleCompliant true true false true true = false := rfl
```

</details>

> 第二十条　建筑物所有权人或者使用权人与物业服务企业签订的服务合同，应当载明符合绿色建筑运营要求的物业管理内容。
> 物业服务企业应当将绿色建筑运营要求纳入物业管理制度，由技术人员或者委托专业服务企业负责节能、节水等设施设备的维护和保养。

[第 20 条 · 物业服务合同、制度和设施养护 · 查看 Lean 形式化](河北省促进绿色建筑发展条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务合同、制度和设施养护。检查合同及制度是否纳入对应的绿色建筑运营要求，并检查设施设备养护是否由技术人员或受托专业服务企业负责 -/
def art20PropertyCompliant (contract policy technicians commissionedProfessionals : Bool) : Bool :=
  contract && policy && (technicians || commissionedProfessionals)

theorem art20_maintenance_provider_required (contract policy : Bool) :
    art20PropertyCompliant contract policy false false = false := by
  cases contract <;> cases policy <;> rfl

example : art20PropertyCompliant true true true false = true := rfl
example : art20PropertyCompliant true true false true = true := rfl
example : art20PropertyCompliant true true false false = false := rfl
```

</details>

### [河北省保护公民举报权利条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1)

国家库快照版本 4028abcc61277793016127fe866c3fb1。

> 第六条　公民行使举报权利，应当坚持实事求是的原则。
> 对利用举报捏造事实诬告陷害他人的，受理举报机关或有关单位应依照有关规定严肃处理；构成犯罪的，由司法机关依法追究刑事责任。
> 由于对事实了解不全面而发生误告、错告等举报失实的，不适用前款规定。

[第 6 条 · 举报失实的区分 · 查看 Lean 形式化](河北省保护公民举报权利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报失实的区分。区分捏造事实诬告陷害与因了解不全面发生的误告错告；后者不适用前款规定。 -/
inductive Article6ReportFinding where
  | fabricatedToFrame
  | mistakenDueToIncompleteKnowledge
  | other
  deriving DecidableEq

def article6RequiresHandling (finding : Article6ReportFinding) : Bool :=
  decide (finding = .fabricatedToFrame)

theorem limited_knowledge_error_excluded :
    article6RequiresHandling .mistakenDueToIncompleteKnowledge = false := by decide

example : article6RequiresHandling .fabricatedToFrame = true := by decide
example : article6RequiresHandling .other = false := by decide
```

</details>

> 第八条　受理举报机关对受理的举报案件，应当在六个月内将调查情况或处理结果答复举报人。
> 举报人对受理举报机关处理结果有异议的，可向受理举报机关或其上级机关陈述意见，受理机关应当在一个月内将受理情况告知举报人。

[第 8 条 · 举报案件答复及异议告知 · 查看 Lean 形式化](河北省保护公民举报权利条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报案件答复及异议告知。已受理举报案件须在六个月内答复调查情况或处理结果；受理机关对异议须在一个月内告知受理情况。 -/
def article8ReplyOK (reportAccepted inquiryReplied outcomeReplied : Bool)
    (months : Nat) : Bool :=
  !reportAccepted || ((inquiryReplied || outcomeReplied) && decide (months ≤ 6))

def article8NoticeOK (objectionReceived noticeSent : Bool) (months : Nat) : Bool :=
  !objectionReceived || (noticeSent && decide (months ≤ 1))

theorem late_objection_notice_despite_timely_reply :
    article8ReplyOK true true false 6 = true ∧
      article8NoticeOK true true 2 = false := by decide

example : article8ReplyOK true false true 6 = true := by decide
example : article8ReplyOK true true false 7 = false := by decide
example : article8NoticeOK true true 1 = true := by decide
example : article8NoticeOK true false 0 = false := by decide
```

</details>

### [河北省信息化条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23)

索引公布日 2021-03-31，施行日 2021-05-01。

> 第二十五条　设计、制造信息产业相关产品，应当采用资源利用率高、易回收处理、有利于环境保护的材料、技术、工艺，限制或者淘汰有毒、有害物质的使用。

[第 25 条 · 信息产业产品设计制造的材料、技术、工艺要求 · 查看 Lean 形式化](河北省信息化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息产业产品设计制造的材料、技术、工艺要求。设计或制造信息产业相关产品时，所采用的材料、技术、工艺须符合资源利用率高、易回收处理和有利于环境保护三项要求 -/
def meetsProductProcessCriteria
    (highResourceEfficiency easyToRecycle environmentallyBeneficial : Bool) : Bool :=
  highResourceEfficiency && easyToRecycle && environmentallyBeneficial

theorem productProcessRequiresRecyclability
    (highResourceEfficiency environmentallyBeneficial : Bool) :
    meetsProductProcessCriteria highResourceEfficiency false environmentallyBeneficial = false := by
  simp [meetsProductProcessCriteria]

example : meetsProductProcessCriteria true true true = true := rfl
example : meetsProductProcessCriteria true true false = false := rfl
```

</details>

> 第三十九条　政务部门应当提升电子政务服务能力，简化优化办事流程，推进业务协同，促进线上线下融合，为个人和组织提供渠道多样、便捷高效的政务服务。
> 对能够通过法定证照调用、政务部门数据比对、部门间核查、网络核验等信息化方式获取、核验和替代的证明材料，有关政务部门不得要求个人和组织另行提供纸质材料。除法律、行政法规另有规定外，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据。

[第 39 条 · 政务服务中的电子材料 · 查看 Lean 形式化](河北省信息化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务中的电子材料。在法律、行政法规无另行规定时，电子证照或加盖电子印章的电子材料可以作为办理政务服务事项的依据 -/
def usableAsDefaultElectronicBasis
    (electronicCredential sealedElectronicMaterial differentProvision : Bool) : Bool :=
  (electronicCredential || sealedElectronicMaterial) && !differentProvision

theorem differentProvisionDisablesDefaultBasis
    (electronicCredential sealedElectronicMaterial : Bool) :
    usableAsDefaultElectronicBasis electronicCredential sealedElectronicMaterial true = false := by
  simp [usableAsDefaultElectronicBasis]

example : usableAsDefaultElectronicBasis true false false = true := rfl
example : usableAsDefaultElectronicBasis false true false = true := rfl
example : usableAsDefaultElectronicBasis false false false = false := rfl
```

</details>

### [河北省先进制造业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737)

索引公布日 2026-03-26，施行日 2026-05-01。

> 第八条　先进制造业发展相关规划应当符合国家战略对河北的功能定位，与本级国民经济和社会发展规划、国土空间规划、专项规划、区域规划等相衔接。

[第 8 条 · 先进制造业发展相关规划 · 查看 Lean 形式化](河北省先进制造业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先进制造业发展相关规划。同时符合国家战略对河北的功能定位并衔接本级有关规划 -/
def manufacturingPlanAligned (strategicFit economic landSpace special regional : Bool) : Bool :=
  strategicFit && economic && landSpace && special && regional

theorem plansRequireSpatialAlignment (strategicFit economic special regional : Bool) :
    manufacturingPlanAligned strategicFit economic false special regional = false := by
  cases strategicFit <;> cases economic <;> rfl

example : manufacturingPlanAligned true true true true true = true := by decide
example : manufacturingPlanAligned true true true true false = false := by decide
```

</details>

> 第五十八条　鼓励各级人民政府及有关部门在法治框架内探索促进先进制造业发展的原创性、差异化政策措施。
> 对创新、探索中出现失误或者偏差、未达到预期效果，但是符合改革方向、决策程序符合规定，未谋取不正当利益的，依照有关规定予以免责或者减轻责任。
> 建立健全以尽职合规责任豁免为核心的政府投资基金容错机制，完善免责认定标准和流程，对基金运作中因先行先试、不可抗力等导致投资损失、未达预期目标等情形，基金管理机构及其管理人员尽到相应职责，无主观恶意、无违反法律法规、无监管缺失、无谋取不正当利益等行为，依照有关规定予以免责或者减轻责任。

[第 58 条 · 第二款创新探索中的责任处理 · 查看 Lean 形式化](河北省先进制造业发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款创新探索中的责任处理。在有失误或偏差且未达预期效果的情形下，须同时符合改革方向、决策程序合规且未谋取不正当利益，依有关规定免责或减轻责任 -/
def experimentationReliefConditions
    (mistakeOrDeviation missedExpectedResult reformAligned properProcedure improperBenefit : Bool) :
    Bool :=
  mistakeOrDeviation && missedExpectedResult && reformAligned && properProcedure && !improperBenefit

theorem improperBenefitBarsRelief (mistakeOrDeviation missedExpectedResult reformAligned
    properProcedure : Bool) :
    experimentationReliefConditions mistakeOrDeviation missedExpectedResult reformAligned
      properProcedure true = false := by
  cases mistakeOrDeviation <;> cases missedExpectedResult <;> cases reformAligned <;>
    cases properProcedure <;> rfl

example : experimentationReliefConditions true true true true false = true := by decide
example : experimentationReliefConditions true true true false false = false := by decide
```

</details>

### [河北省全民健身条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18)

索引公布日 2020-03-27，施行日 2020-05-01。

> 第四十三条　各级人民政府应当对向公众开放体育设施的管理单位给予支持，可以采取政府购买服务等方式促进全民健身活动开展。符合条件的体育场馆，其用于体育活动的房产、土地，可以按照政策规定享受房产税和城镇土地使用税优惠。体育场馆等健身场所的水、电、气、热价格按照不高于一般工业标准执行，属于特种行业取用水的除外。

[第 43 条 · 健身场所的公用事业价格 · 查看 Lean 形式化](河北省全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健身场所的公用事业价格。健身场所水电气热价格按不高于一般工业标准执行，其中特种行业取用水除外。 -/
inductive FitnessUtility where
  | water | electricity | gas | heat
  deriving DecidableEq

def industrialPriceCapApplies (utility : FitnessUtility) (specialIndustryWaterUse : Bool) : Bool :=
  match utility with
  | .water => !specialIndustryWaterUse
  | .electricity | .gas | .heat => true

theorem industrialPriceCapExemption_iff
    (utility : FitnessUtility) (specialIndustryWaterUse : Bool) :
    industrialPriceCapApplies utility specialIndustryWaterUse = false ↔
      utility = .water ∧ specialIndustryWaterUse = true := by
  cases utility <;> cases specialIndustryWaterUse <;> decide

example : industrialPriceCapApplies .water true = false := by decide
example : industrialPriceCapApplies .water false = true := by decide
example : industrialPriceCapApplies .heat true = true := by decide
```

</details>

> 第五十三条　学校违反本条例规定的，由县级以上人民政府教育主管部门按照管理权限责令改正；拒不改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。

[第 53 条 · 学校违反条例后的责令改正与处分 · 查看 Lean 形式化](河北省全民健身条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校违反条例后的责令改正与处分。学校违反条例时，由县级以上教育主管部门按管理权限责令改正。拒不改正的，依法处分负有责任的主管人员和其他直接责任人员。 -/
inductive SchoolEnforcementStage where
  | noActionUnderArticle
  | orderCorrection
  | disciplineResponsiblePersonnel
  deriving DecidableEq

def schoolEnforcementStage (violatesRegulation correctionOrdered refusesCorrection : Bool) :
    SchoolEnforcementStage :=
  if !violatesRegulation then .noActionUnderArticle
  else if correctionOrdered && refusesCorrection then .disciplineResponsiblePersonnel
  else .orderCorrection

theorem schoolDisciplineAfterOrder_iff (refusesCorrection : Bool) :
    schoolEnforcementStage true true refusesCorrection = .disciplineResponsiblePersonnel ↔
      refusesCorrection = true := by
  cases refusesCorrection <;> decide

example : schoolEnforcementStage true true true = .disciplineResponsiblePersonnel := by decide
example : schoolEnforcementStage true true false = .orderCorrection := by decide
example : schoolEnforcementStage false true true = .noActionUnderArticle := by decide
```

</details>

### [河北省公安机关警务辅助人员管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63)

索引公布日 2021-09-29，施行日 2022-01-01。

> 第二十一条　人民警察的配偶、直系血亲、三代以内旁系血亲以及近姻亲，除另有规定外，不得被招聘到该人民警察同一部门，或者有直接管理、直接利害关系的岗位。

[第 21 条 · 辅警招聘回避 · 查看 Lean 形式化](河北省公安机关警务辅助人员管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅警招聘回避。以法定亲属、同一部门或直接管理或直接利害关系、另有规定与否判断本条招聘限制。 -/
def restrictedAuxiliaryHiring
    (listedRelative sameDepartment directManagement directInterest exceptionApplies : Bool) : Bool :=
  listedRelative && (sameDepartment || directManagement || directInterest) && !exceptionApplies

theorem relativeInSameDepartmentRestricted (directManagement directInterest : Bool) :
    restrictedAuxiliaryHiring true true directManagement directInterest false = true := rfl

example : restrictedAuxiliaryHiring true false true false false = true := by decide
example : restrictedAuxiliaryHiring true true false false true = false := by decide
```

</details>

> 第二十二条　招聘辅警时，同等条件下优先聘用公安烈士和因公牺牲公安机关人民警察的配偶子女、退役军人、退出国家综合性消防救援队伍的救援人员、见义勇为英雄模范和先进个人、警察类或者政法类院校毕业生、具有岗位所需专业资质或者专门技能的人员以及国家规定的其他应当优先聘用人员。

[第 22 条 · 同等条件下优先聘用 · 查看 Lean 形式化](河北省公安机关警务辅助人员管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件下优先聘用。编码退役军人或具备岗位所需专业资质或专门技能的优先聘用条件。 -/
def priorityForListedQualifications (equalConditions veteran jobQualification specialSkill : Bool) : Bool :=
  equalConditions && (veteran || jobQualification || specialSkill)

theorem priorityRequiresEqualConditions (veteran jobQualification specialSkill : Bool) :
    priorityForListedQualifications false veteran jobQualification specialSkill = false := rfl

example : priorityForListedQualifications true false true false = true := by decide
example : priorityForListedQualifications true false false false = false := by decide
```

</details>

### [河北省养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666)

索引公布日 2021-05-28，施行日 2021-07-01。

> 第十三条　新建城镇居住区按照国家和省有关规定的标准配套建设养老服务设施。配套建设的养老服务设施验收合格后，由乡镇人民政府或者街道办事处统筹安排使用。
> 现有城镇居住区无养老服务设施或者现有设施未达到规划要求的，由县（市、区）人民政府通过购置、置换、租赁、补建、改建等方式，按照国家和省有关规定的标准配齐。

[第 13 条 · 现有城镇居住区养老设施补齐 · 查看 Lean 形式化](河北省养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现有城镇居住区养老设施补齐。设施缺失或设施未达到规划要求时，县市区政府应按有关标准补齐 -/
inductive ExistingFacilityStatus where
  | missing
  | belowPlan
  | meetsPlan

def countySupplementRequired (existingUrbanResidentialArea : Bool)
    (status : ExistingFacilityStatus) : Bool :=
  existingUrbanResidentialArea && match status with
  | .missing | .belowPlan => true
  | .meetsPlan => false

theorem adequateFacilitiesExcludeSupplementTrigger (existingUrbanResidentialArea : Bool) :
    countySupplementRequired existingUrbanResidentialArea .meetsPlan = false := by
  cases existingUrbanResidentialArea <;> rfl

example : countySupplementRequired true .missing = true := rfl
example : countySupplementRequired true .belowPlan = true := rfl
example : countySupplementRequired true .meetsPlan = false := rfl
example : countySupplementRequired false .missing = false := rfl
```

</details>

> 第二十八条　养老机构应当与收住的老年人或者其代理人签订养老服务协议，明确双方的权利和义务，并按照有关服务标准、规范以及养老服务协议约定提供下列服务：
> 根据需要为老年人提供生活照料、康复护理、精神慰藉、文化娱乐等服务；
> 提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的养老服务设施和用具；
> 定期对老年人活动场所和使用物品进行清洗消毒；
> 提供符合食品安全要求和民族风俗习惯、适宜老年人食用的膳食；
> 建立夜间值班制度，做好老年人夜间监护工作；
> 其他适合老年人的服务。

[第 28 条 · 养老服务协议 · 查看 Lean 形式化](河北省养老服务条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务协议。养老机构须与收住的老年人或其代理人签订协议，明确双方权利义务 -/
def residentialCareAgreementOk (signedWithResident signedWithProxy
    statesRightsAndDuties : Prop) : Prop :=
  (signedWithResident ∨ signedWithProxy) ∧ statesRightsAndDuties

theorem proxyAgreementSatisfiesAgreementComponent
    {signedWithResident signedWithProxy statesRightsAndDuties : Prop}
    (proxy : signedWithProxy) (terms : statesRightsAndDuties) :
    residentialCareAgreementOk signedWithResident signedWithProxy statesRightsAndDuties :=
  ⟨Or.inr proxy, terms⟩

example : residentialCareAgreementOk False True True := by
  unfold residentialCareAgreementOk
  decide
example : ¬ residentialCareAgreementOk False False True := by
  unfold residentialCareAgreementOk
  decide
example : ¬ residentialCareAgreementOk True False False := by
  unfold residentialCareAgreementOk
  decide
```

</details>

### [河北省农业机械管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十条　农业机械新产品、新技术的推广应当尊重农民和农业生产经营组织的意愿，适应当地农业生产发展的需要，并应当依照农业技术推广法的规定，在推广地区经过试验证明具有先进性、适用性。

[第 10 条 · 新产品、新技术的推广条件 · 查看 Lean 形式化](河北省农业机械管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新产品、新技术的推广条件。推广须尊重农民和农业生产经营组织意愿，适应当地生产需要，并按法律规定由推广地区试验证明先进性及适用性 -/
def meetsMachineryPromotionRequirements (respectsWishes meetsLocalNeeds lawfulLocalTrial
    demonstratesAdvancement demonstratesSuitability : Bool) : Bool :=
  respectsWishes && meetsLocalNeeds && lawfulLocalTrial &&
    demonstratesAdvancement && demonstratesSuitability

theorem localTrialMustDemonstrateSuitability (respectsWishes meetsLocalNeeds
    lawfulLocalTrial demonstratesAdvancement : Bool) :
    meetsMachineryPromotionRequirements respectsWishes meetsLocalNeeds lawfulLocalTrial
      demonstratesAdvancement false = false := by
  simp [meetsMachineryPromotionRequirements]

example : meetsMachineryPromotionRequirements true true true true true = true := by decide
example : meetsMachineryPromotionRequirements true true false true true = false := by decide
```

</details>

> 第十九条　农业机械生产者、销售者应当按照国家有关规定为使用者提供零配件供应、培训等售后服务，对不符合质量要求的农业机械产品，应当负责修理或者更换、退货，给农业机械使用者造成损失的，应当依法赔偿。

[第 19 条 · 质量不合格产品的补救及损失赔偿 · 查看 Lean 形式化](河北省农业机械管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质量不合格产品的补救及损失赔偿。质量不合格须修理或更换、退货，造成使用者损失时还须依法赔偿 -/
def meetsDefectRemedyAndCompensationDuties (qualityDefect userLoss repaired replaced
    acceptedReturn compensatedAsRequired : Bool) : Bool :=
  (!qualityDefect || repaired || replaced || acceptedReturn) &&
    (!userLoss || compensatedAsRequired)

theorem repairAloneInsufficientWhenUserSuffersLoss :
    meetsDefectRemedyAndCompensationDuties true true true false false false = false := by
  decide

example : meetsDefectRemedyAndCompensationDuties true true false true false true = true := by
  decide
example : meetsDefectRemedyAndCompensationDuties true false false false true false = true := by
  decide
example : meetsDefectRemedyAndCompensationDuties true false false false false false = false := by
  decide
```

</details>

### [河北省农村土地承包条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91)

国家库快照版本 4028abcc612777930161281a90cd5b91。

> 第八条　下列土地可以以家庭承包方式承包给本集体经济组织内有承包权的新增人口，所签土地承包合同期限为本轮土地承包的剩余期限：
> （一）集体经济组织依法预留的机动地；
> （二）通过依法开垦等方式增加的；
> （三）承包方依法、自愿交回的；
> （四）发包方依法收回的。
> 承包给新增人口土地的数量，依法由本集体经济组织的村民会议或者村民代表会议根据地源情况讨论决定。

[第 8 条 · 新增人口家庭承包的土地来源与合同期限 · 查看 Lean 形式化](河北省农村土地承包条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增人口家庭承包的土地来源与合同期限。本组织内有承包权的新增人口可承包依法预留的机动地、依法开垦等增加的土地、依法自愿交回的土地或发包方依法收回的土地，合同期限为本轮剩余期限。承包数量的会议决定不在此式范围内。 -/
inductive AllocationSource where
  | lawfulReserve
  | lawfulAddition
  | lawfulVoluntaryReturn
  | lawfulRecovery
  | other

def eligibleAllocationSource : AllocationSource → Bool
  | .other => false
  | _ => true

def newMemberContractTerm (sameCollective newMember entitled : Bool)
    (source : AllocationSource) (remaining : Nat) : Option Nat :=
  if (sameCollective && newMember && entitled && eligibleAllocationSource source) = true
    then some remaining
    else none

theorem eligibleNewMemberContractUsesRemainingTerm (source : AllocationSource) (remaining : Nat)
    (eligible : eligibleAllocationSource source = true) :
    newMemberContractTerm true true true source remaining = some remaining := by
  simp [newMemberContractTerm, eligible]

example : newMemberContractTerm true true true .lawfulVoluntaryReturn 9 = some 9 := by decide
example : newMemberContractTerm true true true .other 9 = none := by decide
example : newMemberContractTerm true true false .lawfulReserve 9 = none := by decide
```

</details>

> 第二十四条　同一集体经济组织的农户，无书面互换合同但双方当事人已经形成相互经营对方承包地两年以上的事实，除当事人能够提供不是互换的有效证明或者双方认可的口头协议外，按照互换处理。

[第 24 条 · 无书面合同的事实互换 · 查看 Lean 形式化](河北省农村土地承包条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无书面合同的事实互换。同一集体经济组织农户没有书面互换合同但相互经营对方承包地满两年，且没有非互换的有效证明或双方认可的口头协议，按互换处理。 -/
def treatAsExchange (sameCollective hasWrittenContract reciprocalCultivation
    contraryEvidence acceptedOralAgreement : Bool) (months : Nat) : Bool :=
  !contraryEvidence && !acceptedOralAgreement && sameCollective && !hasWrittenContract &&
    reciprocalCultivation && decide (24 ≤ months)

theorem contraryEvidenceDefeatsExchangeTreatment
    (same written reciprocal oral : Bool) (months : Nat) :
    treatAsExchange same written reciprocal true oral months = false := by
  rfl

example : treatAsExchange true false true false false 24 = true := by decide
example : treatAsExchange true false true false false 23 = false := by decide
example : treatAsExchange true false true false true 27 = false := by decide
```

</details>

### [河北省农村集体资产管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b)

国家库快照版本 4028abcc6127779301612869a565283b。

> 第十条　对农村集体资产所有权的认定产生纠纷时，除法律、法规另有规定外，由当事人协商解决。协商不成的，由当地人民政府协调处理，也可以直接向人民法院提起诉讼。

[第 10 条 · 集体资产所有权纠纷的起诉路径 · 查看 Lean 形式化](河北省农村集体资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体资产所有权纠纷的起诉路径。无另行规定时，协商不成可选择政府协调或直接起诉 -/
def mayDirectlySueUnderArticle10 (ownershipDispute specialRule negotiationFailed
    _governmentCoordination : Bool) : Bool :=
  ownershipDispute && !specialRule && negotiationFailed

theorem courtRouteIndependentOfCoordination (governmentCoordination : Bool) :
    mayDirectlySueUnderArticle10 true false true governmentCoordination = true := by rfl

example : mayDirectlySueUnderArticle10 true false true false = true := by decide
example : mayDirectlySueUnderArticle10 true true true false = false := by decide
```

</details>

> 第十七条　农村集体经济组织应当建立集体资产经营制度。集体资产实行承包、租赁经营的，除法律、法规和规章另有规定外，应当采取招标、投标等方式确定经营者。禁止利用职权压价发包、出租集体资产。
> 农村集体经济组织以集体资产参股、联营和实行股份合作经营前，必须清产核资，清理债权债务，进行资产评估。

[第 17 条 · 集体资产承包、租赁经营者的确定方式 · 查看 Lean 形式化](河北省农村集体资产管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体资产承包、租赁经营者的确定方式。采取承包或租赁经营时，除法律、法规、规章另有规定外，应通过招标投标等方式确定经营者 -/
def selectionProcedureSatisfied (contracted leased specialRule biddingOrSimilar : Bool) : Bool :=
  !((contracted || leased) && !specialRule) || biddingOrSimilar

theorem leaseRequiresSelectionProcedure (contracted biddingOrSimilar : Bool) :
    selectionProcedureSatisfied contracted true false biddingOrSimilar = biddingOrSimilar := by
  simp [selectionProcedureSatisfied]

example : selectionProcedureSatisfied false true true false = true := by decide
example : selectionProcedureSatisfied true false false false = false := by decide
```

</details>

### [河北省农民合作社条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d)

国家库快照版本 4028abcc61277793016128193a2b5a0d。

> 第十八条　农民合作社获得国家财政直接补助或者接受他人捐赠的财产，应当用于农民合作社的建设和发展。补助或者捐赠所形成的财产应当平均量化到每个成员，与成员账户内记载的出资额和公积金份额共同构成可分配盈余二次分配的依据。
> 农民合作社成员退社时，国家财政直接补助和他人捐赠所量化到成员份额内的财产不予清退，应当重新平均量化到本社其余成员。

[第 18 条 · 退社时已量化补助或捐赠财产的处理 · 查看 Lean 形式化](河北省农民合作社条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退社时已量化补助或捐赠财产的处理。国家财政直接补助或他人捐赠所形成并量化到退社成员份额内的财产不予清退，向其余成员重新平均量化 -/
inductive CooperativeAssetOrigin where
  | directPublicGrant
  | donation
  | other

inductive Article18ExitTreatment where
  | withholdAndReallocateEqually
  | outsideSpecifiedTreatment

def article18ExitTreatment (memberLeaves allocatedToMember : Bool)
    (origin : CooperativeAssetOrigin) : Article18ExitTreatment :=
  if memberLeaves && allocatedToMember then
    match origin with
    | .directPublicGrant | .donation => .withholdAndReallocateEqually
    | .other => .outsideSpecifiedTreatment
  else
    .outsideSpecifiedTreatment

theorem allocatedGrantAndDonationReallocated :
    article18ExitTreatment true true .directPublicGrant = .withholdAndReallocateEqually ∧
      article18ExitTreatment true true .donation = .withholdAndReallocateEqually :=
  ⟨rfl, rfl⟩

example : article18ExitTreatment true true .donation = .withholdAndReallocateEqually := rfl
example : article18ExitTreatment true false .donation = .outsideSpecifiedTreatment := rfl
example : article18ExitTreatment true true .other = .outsideSpecifiedTreatment := rfl
```

</details>

> 第十九条　农民合作社年度盈余，在弥补亏损、提取公积金后的当年可分配盈余，应当按照下列规定向成员返还或者分配，具体分配办法按照合作社章程规定或者经成员大会决议确定：
> （一）按成员与本社的交易量（额）比例返还，返还总额不得低于可分配盈余的百分之六十；
> （二）按前项规定返还后的剩余部分，以成员账户中记载的出资额和公积金份额，以及本社接受国家财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给本社成员。

[第 19 条 · 第一项按交易比例返还的总额下限 · 查看 Lean 形式化](河北省农民合作社条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项按交易比例返还的总额下限。按成员与本社的交易量额比例返还，返还总额不得低于可分配盈余的百分之六十；以同一最小金额单位计量 -/
def meetsArticle19ReturnFloor (distributableSurplus returned : Nat) : Prop :=
  3 * distributableSurplus ≤ 5 * returned

theorem transactionReturnThresholdAtFiveUnits (unit returned : Nat) :
    meetsArticle19ReturnFloor (5 * unit) returned ↔ 3 * unit ≤ returned := by
  unfold meetsArticle19ReturnFloor
  omega

example : meetsArticle19ReturnFloor 105 63 := by
  unfold meetsArticle19ReturnFloor
  decide
example : ¬ meetsArticle19ReturnFloor 105 62 := by
  unfold meetsArticle19ReturnFloor
  decide
```

</details>

### [河北省农民工权益保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十四条　招用农民工应当具备用工主体资格。建设单位、建筑施工企业等单位将工程（业务）发包或者分包给不具备用工主体资格的组织或者个人，对该组织或者个人招用的农民工，由建设单位、建筑施工企业等单位承担用工主体责任。

[第 14 条 · 发包或分包情形下的用工主体责任 · 查看 Lean 形式化](河北省农民工权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发包或分包情形下的用工主体责任。模型限于条文所列发包或分包单位，考察受领方有无用工主体资格及是否招用农民工 -/
inductive WorkTransfer where
  | contractingOut
  | subcontracting
  | none

def awardingEntityResponsible (transfer : WorkTransfer) (recipientQualified hiredWorker : Bool) :
    Bool :=
  match transfer with
  | .contractingOut | .subcontracting => !recipientQualified && hiredWorker
  | .none => false

theorem unqualifiedRecipientHiringTriggersResponsibility :
    awardingEntityResponsible .contractingOut false true = true ∧
    awardingEntityResponsible .subcontracting false true = true := by decide

example : awardingEntityResponsible .subcontracting false true = true := by decide
example : awardingEntityResponsible .contractingOut true true = false := by decide
example : awardingEntityResponsible .contractingOut false false = false := by decide
```

</details>

> 第五十九条　用人单位有下列情形之一的，由县级以上人民政府人力资源和社会保障行政部门责令限期支付农民工劳动报酬、经济补偿；逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之一百以下的标准向农民工支付赔偿金：
> （一）拒不支付农民工工资的；
> （二）未足额支付农民工工资的；
> （三）低于集体合同约定或者当地最低工资标准支付农民工工资的；
> （四）解除或者终止劳动合同，未依照规定向农民工支付经济补偿的。

[第 59 条 · 限期支付与逾期赔偿 · 查看 Lean 形式化](河北省农民工权益保障条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期支付与逾期赔偿。四类情形至少一项触发限期支付命令，逾期不支付时赔偿金为应付金额的百分之五十至百分之一百；金额以同一货币单位表示 -/
structure PaymentViolations where
  wagesRefused : Bool
  wagesUnderpaid : Bool
  wagesBelowApplicableStandard : Bool
  terminationCompensationUnpaid : Bool

def paymentOrderRequired (v : PaymentViolations) : Bool :=
  v.wagesRefused || v.wagesUnderpaid || v.wagesBelowApplicableStandard ||
    v.terminationCompensationUnpaid

def compensationOrderRequired (v : PaymentViolations) (unpaidAfterDeadline : Bool) : Bool :=
  paymentOrderRequired v && unpaidAfterDeadline

def compensationAmountInRange (due amount : Nat) : Prop :=
  due ≤ 2 * amount ∧ amount ≤ due

theorem compensationEndpointsIncluded (half : Nat) :
    compensationAmountInRange (2 * half) half ∧
    compensationAmountInRange (2 * half) (2 * half) := by
  unfold compensationAmountInRange
  omega

example : compensationOrderRequired ⟨false, true, false, false⟩ true = true := by decide
example : compensationOrderRequired ⟨false, true, false, false⟩ false = false := by decide
example : ¬ compensationAmountInRange 200 201 := by
  unfold compensationAmountInRange
  decide
example : compensationAmountInRange 200 100 := by
  unfold compensationAmountInRange
  decide
```

</details>

### [河北省动物防疫条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第四十三条　县级以上人民政府应当将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫、病死动物的无害化处理，以及监督管理所需经费纳入本级预算；统筹现有资金为入冀动物指定通道管理提供支持保障。

[第 43 条 · 经费纳入本级预算的规定 · 查看 Lean 形式化](河北省动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费纳入本级预算的规定。县级以上人民政府须将本条所列工作所需经费纳入本级预算 -/
inductive GovernmentBudgetLevel where
  | own
  | higher
  deriving DecidableEq

def requiredBudgetLevel (countyOrHigher listedExpense : Bool) : Option GovernmentBudgetLevel :=
  if countyOrHigher && listedExpense then some .own else none

theorem coveredExpenseBelongsInOwnBudget (countyOrHigher listedExpense : Bool)
    (governmentCovered : countyOrHigher = true) (expenseCovered : listedExpense = true) :
    requiredBudgetLevel countyOrHigher listedExpense = some .own := by
  simp [requiredBudgetLevel, governmentCovered, expenseCovered]

example : requiredBudgetLevel true true = some .own := by decide
example : requiredBudgetLevel true true ≠ some .higher := by decide
example : requiredBudgetLevel false true = none := by decide
example : requiredBudgetLevel true false = none := by decide
```

</details>

> 第四十八条　对从事动物疫病预防、检疫、监督检查、现场处理疫情以及在工作中接触动物疫病病原体的人员，有关单位应当按照国家规定采取有效的卫生防护、医疗保健措施，给予畜牧兽医医疗卫生津贴等相关待遇。
> 有关单位应当依法为动物防疫人员缴纳工伤保险费。对因参与动物防疫工作致病、致残、死亡的人员，按照国家有关规定给予补助或者抚恤。

[第 48 条 · 第二款的工伤保险费与补助抚恤 · 查看 Lean 形式化](河北省动物防疫条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的工伤保险费与补助抚恤。有关单位依法为动物防疫人员缴纳工伤保险费，因参与工作致病、致残、死亡的人员按国家规定获补助或者抚恤 -/
def employmentProtections (coveredWorker workCausedIllness workCausedDisability
    workCausedDeath : Bool) : Bool × Bool :=
  (coveredWorker, workCausedIllness || workCausedDisability || workCausedDeath)

theorem insuranceContributionDoesNotDependOnHarm
    (workCausedIllness workCausedDisability workCausedDeath : Bool) :
    (employmentProtections true workCausedIllness workCausedDisability workCausedDeath).1 =
      true := by
  rfl

example : employmentProtections true false true false = (true, true) := by decide
example : employmentProtections true false false false = (true, false) := by decide
example : employmentProtections false false false false = (false, false) := by decide
```

</details>

### [河北省劳动和社会保障监察条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483)

国家库快照版本 4028abcc612777930161287697f93483。

> 第七条　县级以上人民政府劳动和社会保障行政部门设立的监察机构，应当配备与其任务相适应的劳动和社会保障监察员。监察员由所在地人民政府劳动和社会保障行政部门按规定条件选任，省人民政府劳动和社会保障行政部门统一核发监察证件。

[第 7 条 · 监察员配置和选任发证 · 查看 Lean 形式化](河北省劳动和社会保障监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监察员配置和选任发证。县级以上部门所设机构按任务配置监察员，所在地行政部门按规定条件选任，省级行政部门统一核发证件 -/
structure InspectorAdministration where
  staffToMatchTasks : Bool
  mayAppoint : Bool
  issuesCredentials : Bool
  deriving DecidableEq

def inspectorAdministration (isCoveredInspectionBody isLocalDepartment
    meetsAppointmentConditions isProvincialDepartment : Bool) : InspectorAdministration :=
  ⟨isCoveredInspectionBody, isLocalDepartment && meetsAppointmentConditions,
    isProvincialDepartment⟩

theorem staffingAppointmentAndCredentials (covered localDepartment qualified provincial : Bool) :
    (inspectorAdministration covered localDepartment qualified provincial).staffToMatchTasks = covered ∧
    ((inspectorAdministration covered localDepartment qualified provincial).mayAppoint = true ↔
      localDepartment = true ∧ qualified = true) ∧
    (inspectorAdministration covered localDepartment qualified provincial).issuesCredentials = provincial := by
  simp [inspectorAdministration]

example : inspectorAdministration false true true false = ⟨false, true, false⟩ := rfl
example : inspectorAdministration false true false true = ⟨false, false, true⟩ := rfl
```

</details>

> 第九条　上级劳动和社会保障监察机构必要时经协商可以临时调动下级劳动和社会保障监察机构的监察人员，到需要实施集中监察的区域进行监察。

[第 9 条 · 上级机构临时调动权限 · 查看 Lean 形式化](河北省劳动和社会保障监察条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上级机构临时调动权限。上级机构在必要时经协商可以临时调动下级机构人员到需要集中监察的区域 -/
def mayTemporarilyReassignInspectors (higherToLower necessary consulted
    areaNeedsConcentratedInspection : Bool) : Bool :=
  higherToLower && necessary && consulted && areaNeedsConcentratedInspection

theorem temporaryReassignmentRequiresConditions (higherToLower necessary consulted area : Bool) :
    mayTemporarilyReassignInspectors higherToLower necessary consulted area = true ↔
      higherToLower = true ∧ necessary = true ∧ consulted = true ∧ area = true := by
  simp [mayTemporarilyReassignInspectors, and_assoc]

example : mayTemporarilyReassignInspectors true true true true = true := rfl
example : mayTemporarilyReassignInspectors true true false true = false := rfl
```

</details>

### [河北省医疗纠纷预防和处理条例](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02)

索引公布日 2022-03-30，施行日 2022-07-01。

> 第十九条　医疗纠纷发生后，医患双方可以选择下列途径解决：
> （一）双方自愿协商；
> （二）申请人民调解；
> （三）申请行政调解；
> （四）向人民法院提起诉讼；
> （五）法律、法规、规章规定的其他途径。
> 鼓励当事人优先选择协商、调解等方式解决纠纷。

[第 19 条 · 第一款纠纷解决途径 · 查看 Lean 形式化](河北省医疗纠纷预防和处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款纠纷解决途径。医疗纠纷发生后可选择法定途径，协商以双方自愿为前提，其他途径须有法律、法规或规章依据 -/
inductive ResolutionRoute where
  | negotiation | peopleMediation | administrativeMediation | litigation | other

def ResolutionAvailable (dispute mutualConsent otherLegalBasis : Bool)
    (route : ResolutionRoute) : Bool :=
  dispute && (match route with
    | .negotiation => mutualConsent
    | .other => otherLegalBasis
    | _ => true)

theorem resolutionRoute_iff (dispute mutualConsent otherLegalBasis : Bool)
    (route : ResolutionRoute) :
    ResolutionAvailable dispute mutualConsent otherLegalBasis route = true ↔
      dispute = true ∧ (route = .negotiation → mutualConsent = true) ∧
        (route = .other → otherLegalBasis = true) := by
  cases route <;> simp [ResolutionAvailable]

example : ResolutionAvailable true false false .litigation = true := rfl
example : ResolutionAvailable true false false .negotiation = false := rfl
example : ResolutionAvailable true true false .other = false := rfl
```

</details>

> 第三十七条　在医疗纠纷解决过程中，需要进行医疗损害鉴定以明确责任的，医患双方可以共同委托医学会或者司法鉴定机构（以下统称医疗损害鉴定机构）进行鉴定。也可以经医患双方同意，由卫生健康主管部门或者医调委委托鉴定。
> 鉴定费预先向医患双方收取，最终按照责任比例承担。

[第 37 条 · 第一款医疗损害鉴定委托 · 查看 Lean 形式化](河北省医疗纠纷预防和处理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款医疗损害鉴定委托。在解决纠纷过程中确有鉴定需要时，可由医患双方共同委托，或经双方同意由卫生健康主管部门或医调委委托 -/
inductive CommissioningParty where
  | bothParties | healthAuthority | mediationCommittee | other

def AppraisalCommissionAvailable (resolving needed bothConsent : Bool)
    (party : CommissioningParty) : Bool :=
  resolving && needed && (match party with
    | .bothParties => true
    | .healthAuthority | .mediationCommittee => bothConsent
    | .other => false)

theorem appraisalCommission_iff (resolving needed bothConsent : Bool)
    (party : CommissioningParty) :
    AppraisalCommissionAvailable resolving needed bothConsent party = true ↔
      resolving = true ∧ needed = true ∧
        (party = .bothParties ∨
          ((party = .healthAuthority ∨ party = .mediationCommittee) ∧ bothConsent = true)) := by
  cases party <;> simp [AppraisalCommissionAvailable, Bool.and_eq_true, and_assoc]

example : AppraisalCommissionAvailable true true true .mediationCommittee = true := rfl
example : AppraisalCommissionAvailable true true false .healthAuthority = false := rfl
example : AppraisalCommissionAvailable true false true .bothParties = false := rfl
```

</details>

### [河北省南水北调配套工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第二十九条　受水区设区的市人民政府授权的部门或者单位应当与配套工程运行机构签订供水协议。供水协议应当包括年度供水量、计量方式、供水水质、交水断面、交水方式、水价、水费缴纳时间和方式、违约责任等。
> 配套工程运行机构应当按照协议约定供水，受水单位应当及时、足额缴纳水费。

[第 29 条 · 受水单位缴费义务 · 查看 Lean 形式化](河北省南水北调配套工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受水单位缴费义务。签订供水协议后，受水单位应按约及时且足额缴纳水费 -/
def waterFeeCompliant (timely : Bool) (paid due : Nat) : Prop :=
  timely = true ∧ due ≤ paid

theorem timelyUnderpaymentInsufficient (paid due : Nat) (short : paid < due) :
    ¬ waterFeeCompliant true paid due := by
  intro compliant
  exact (Nat.not_le_of_gt short) compliant.2

example : waterFeeCompliant true 100 100 := by unfold waterFeeCompliant; decide
example : ¬ waterFeeCompliant true 99 100 := by unfold waterFeeCompliant; decide
example : ¬ waterFeeCompliant false 100 100 := by unfold waterFeeCompliant; decide
```

</details>

> 第三十三条　配套工程供水水质、补充和备用水源水质应当稳定达到或者优于国家规定的地表水环境质量Ⅲ类水质标准。

[第 33 条 · 供水及补充和备用水源的水质门槛 · 查看 Lean 形式化](河北省南水北调配套工程管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水及补充和备用水源的水质门槛。三类水质均须稳定达到Ⅰ、Ⅱ或Ⅲ类 -/
inductive WaterClass where
  | one | two | three | four | five | belowFive

def reachesClassThree : WaterClass → Bool
  | .one | .two | .three => true
  | _ => false

def stableWaterStandard (stable : Bool) (waterClass : WaterClass) : Bool :=
  stable && reachesClassThree waterClass

def allWaterSourcesComply (supplied supplemental reserve : Bool) : Bool :=
  supplied && supplemental && reserve

theorem noncompliantReserveDefeatsCombinedStandard (supplied supplemental stable : Bool)
    (reserveClass : WaterClass) (fails : stableWaterStandard stable reserveClass = false) :
    allWaterSourcesComply supplied supplemental (stableWaterStandard stable reserveClass) =
      false := by
  simp [allWaterSourcesComply, fails]

example : allWaterSourcesComply (stableWaterStandard true .one)
    (stableWaterStandard true .two) (stableWaterStandard true .three) = true := by decide
example : allWaterSourcesComply true true (stableWaterStandard true .four) = false := by decide
example : allWaterSourcesComply true true (stableWaterStandard false .three) = false := by decide
```

</details>

### [河北省县乡两级人民代表大会选举实施细则](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02)

索引公布日 2021-03-31，施行日 2021-03-31。

> 第十五条　选区划分要本着便于选民参加选举活动和选举的组织工作，便于选民了解代表候选人和代表联系选民，便于选民监督代表的原则，可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分，应当保持村、社区在划分选区时的完整性。选区的大小，按照每一选区选举一至三名代表划分。

[第 15 条 · 划分方式、村和社区完整性及每选区应选代表名额 · 查看 Lean 形式化](河北省县乡两级人民代表大会选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划分方式、村和社区完整性及每选区应选代表名额。可以按居住状况或生产、事业、工作单位划分，须保持村和社区完整，每选区选一至三名代表 -/
inductive DistrictBasis where
  | residence | productionUnit | publicServiceUnit | workplace | other
  deriving DecidableEq

def districtDivision (basis : DistrictBasis)
    (villagesIntact communitiesIntact : Bool) (seats : Nat) : Prop :=
  basis ≠ .other ∧ villagesIntact = true ∧ communitiesIntact = true ∧
    1 ≤ seats ∧ seats ≤ 3

theorem districtDivisionPreservesVillagesAndCommunities (basis : DistrictBasis)
    (villagesIntact communitiesIntact : Bool) (seats : Nat)
    (h : districtDivision basis villagesIntact communitiesIntact seats) :
    villagesIntact = true ∧ communitiesIntact = true :=
  ⟨h.2.1, h.2.2.1⟩

example : districtDivision .residence true true 3 := by unfold districtDivision; decide
example : ¬ districtDivision .residence true false 3 := by unfold districtDivision; decide
example : ¬ districtDivision .workplace true true 4 := by unfold districtDivision; decide
```

</details>

> 第三十条　县乡两级人民代表大会代表实行差额选举。正式代表候选人应多于应选代表名额的三分之一至一倍。

[第 30 条 · 正式代表候选人数与应选代表名额的差额 · 查看 Lean 形式化](河北省县乡两级人民代表大会选举实施细则.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正式代表候选人数与应选代表名额的差额。有正数名额时，正式候选人数超出名额的部分须为名额的三分之一至一倍，以整数乘法检验上下限 -/
def validCandidateCount (seats candidates : Nat) : Prop :=
  0 < seats ∧ 4 * seats ≤ 3 * candidates ∧ candidates ≤ 2 * seats

theorem validCandidateCountHasPositiveBoundedSurplus (seats candidates : Nat)
    (h : validCandidateCount seats candidates) :
    seats < candidates ∧ candidates - seats ≤ seats := by
  unfold validCandidateCount at h
  omega

example : validCandidateCount 3 4 := by unfold validCandidateCount; decide
example : ¬ validCandidateCount 4 5 := by unfold validCandidateCount; decide
example : ¬ validCandidateCount 3 7 := by unfold validCandidateCount; decide
```

</details>

### [河北省反不正当竞争条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第二十条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。
> 有以下情形之一的，不属于不正当竞争行为：
> （一）销售鲜活商品；
> （二）处理有效期限即将到期的商品或者其他积压的商品；
> （三）季节性降价；
> （四）因清偿债务、转产、歇业降价销售商品。

[第 20 条 · 以排挤对手为目的低于成本销售商品 · 查看 Lean 形式化](河北省反不正当竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以排挤对手为目的低于成本销售商品。同时检查销售价格、成本、排挤目的以及列举的例外 -/
inductive SaleCircumstance where
  | ordinary
  | freshGoods
  | nearExpiryOrOverstock
  | seasonalDiscount
  | debtRepaymentOrConversionOrClosure

def prohibitedBelowCost (price cost : Nat) (exclusionaryIntent : Bool)
    (circumstance : SaleCircumstance) : Bool :=
  match circumstance with
  | .ordinary => decide (price < cost) && exclusionaryIntent
  | _ => false

theorem seasonalDiscountException (price cost : Nat) (exclusionaryIntent : Bool) :
    prohibitedBelowCost price cost exclusionaryIntent .seasonalDiscount = false := rfl

example : prohibitedBelowCost 4 5 true .ordinary = true := by decide
example : prohibitedBelowCost 5 5 true .ordinary = false := by decide
example : prohibitedBelowCost 4 5 true .freshGoods = false := by decide
```

</details>

> 第四十三条　经营者违反本条例第十九条、第二十条规定的，没收违法所得，可并处违法所得五倍以下罚款；情节严重的，责令停业整顿。

[第 43 条 · 第十九条或第二十条违法行为的并处罚款 · 查看 Lean 形式化](河北省反不正当竞争条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条或第二十条违法行为的并处罚款。违反任一指定条文时可以并处罚款，数额不超过违法所得五倍 -/
def withinAdditionalFineLimit (violates19 violates20 : Bool) (proceeds fine : Nat) : Bool :=
  (violates19 || violates20) && decide (fine ≤ 5 * proceeds)

theorem fineAtLimitAndBeyond (proceeds : Nat) :
    withinAdditionalFineLimit false true proceeds (5 * proceeds) = true ∧
      withinAdditionalFineLimit false true proceeds (5 * proceeds + 1) = false := by
  simp [withinAdditionalFineLimit]

example : withinAdditionalFineLimit true false 4 20 = true := by decide
example : withinAdditionalFineLimit false false 4 20 = false := by decide
example : withinAdditionalFineLimit false true 4 21 = false := by decide
```

</details>

### [河北省反家庭暴力条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410)

索引公布日 2022-11-29，施行日 2023-01-01。

> 第三十五条　设区的市或者县级人民政府应当单独或者依托救助管理机构、福利机构设立临时庇护场所，或者通过购买服务等方式为家庭暴力受害人提供临时生活帮助。
> 临时庇护场所，应当有必要的经费、固定场所、设施、专业人员和安全保障措施。

[第 35 条 · 设区的市或县级政府提供临时生活帮助的方式 · 查看 Lean 形式化](河北省反家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区的市或县级政府提供临时生活帮助的方式。可以单独设立庇护场所、依托救助管理机构或福利机构设立，或以购买服务等方式提供帮助 -/
def temporaryHelpDelivery (standalone hosted otherService : Bool) : Bool :=
  standalone || hosted || otherService

theorem shelterSatisfiesDeliveryMode (standalone hosted otherService : Bool)
    (h : standalone = true ∨ hosted = true) :
    temporaryHelpDelivery standalone hosted otherService = true := by
  rcases h with h | h <;> simp [temporaryHelpDelivery, h]

example : temporaryHelpDelivery false false true = true := by decide
example : temporaryHelpDelivery false false false = false := by decide
```

</details>

> 第四十一条　县级以上人民政府负责妇女儿童工作的机构在组织、协调、指导、督促有关部门做好反家庭暴力工作的过程中，发现有关部门未依法履行反家庭暴力职责的，可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。

[第 41 条 · 妇女儿童工作机构提请同级政府督查 · 查看 Lean 形式化](河北省反家庭暴力条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妇女儿童工作机构提请同级政府督查。该机构在履职过程中发现有关部门未依法履责，必要时可以提请同级人民政府督查 -/
def mayRequestInspection (foundNonperformanceInDuties necessary : Bool) : Bool :=
  foundNonperformanceInDuties && necessary

theorem inspectionRequestRequiresNecessity (found : Bool) :
    mayRequestInspection found false = false := by
  simp [mayRequestInspection]

example : mayRequestInspection true true = true := by decide
example : mayRequestInspection false true = false := by decide
```

</details>

### [河北省发展循环经济条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第十二条　本省实行能源消费、碳排放、重点污染物排放、建设用地、用水的总量控制指标（以下简称总量控制指标）管理制度。设区的市、县（市、区）的总量控制指标由上一级人民政府分解下达，资源利用、碳排放和污染物排放的重点管理单位（以下简称重点管理单位）的总量控制指标由设区的市或者县（市、区）人民政府分解下达。

[第 12 条 · 总量控制指标的分解下达机关 · 查看 Lean 形式化](河北省发展循环经济条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总量控制指标的分解下达机关。地方指标由上一级人民政府分解下达，重点管理单位指标由设区的市或县级人民政府分解下达 -/
inductive TargetKind where
  | locality
  | keyUnit

def allocationAuthorityMatches (target : TargetKind)
    (isNextHigherGovernment isDistrictedCityGovernment isCountyLevelGovernment : Bool) : Bool :=
  match target with
  | .locality => isNextHigherGovernment
  | .keyUnit => isDistrictedCityGovernment || isCountyLevelGovernment

theorem keyUnitAssignmentAuthorities (higher city county : Bool) :
    allocationAuthorityMatches .keyUnit higher city county = true ↔
      city = true ∨ county = true := by
  cases city <;> cases county <;> simp [allocationAuthorityMatches]

example : allocationAuthorityMatches .keyUnit false true false = true := by decide
example : allocationAuthorityMatches .keyUnit false false true = true := by decide
example : allocationAuthorityMatches .keyUnit true false false = false := by decide
example : allocationAuthorityMatches .locality true false false = true := by decide
example : allocationAuthorityMatches .locality false true false = false := by decide
```

</details>

> 第十五条　县级以上人民政府统计主管部门应当会同有关部门，按照国家制定的发展循环经济统计制度，加强资源消耗、综合利用和废物产生、碳排放的统计管理，统计结果应当定期向社会公布。

[第 15 条 · 县级以上人民政府统计主管部门的统计管理和结果公开 · 查看 Lean 形式化](河北省发展循环经济条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府统计主管部门的统计管理和结果公开。统计管理须会同有关部门并遵循国家循环经济统计制度，统计结果须定期向社会公布 -/
def statisticsDutiesMet
    (coordinated followedNationalSystem periodicallyPublishedToPublic : Bool) : Bool :=
  coordinated && followedNationalSystem && periodicallyPublishedToPublic

theorem managementAndPublicationRequirePeriodicDisclosure (published : Bool) :
    statisticsDutiesMet true true published = published := by
  cases published <;> decide

example : statisticsDutiesMet true true true = true := by decide
example : statisticsDutiesMet true true false = false := by decide
example : statisticsDutiesMet false true true = false := by decide
example : statisticsDutiesMet true false true = false := by decide
```

</details>

### [河北省各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d)

索引公布日 2024-09-25，施行日 2024-11-01。

> 第十九条　省人民代表大会常务委员会接到对设区的市人民政府规章的审查要求或者审查建议，可以将审查要求或者审查建议分送省人民政府司法行政机关和设区的市人民代表大会常务委员会进行审查。省人民政府司法行政机关和设区的市人民代表大会常务委员会应当将办理结果书面报送省人民代表大会常务委员会。

[第 19 条 · 对设区的市政府规章的分送审查与结果报送 · 查看 Lean 形式化](河北省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对设区的市政府规章的分送审查与结果报送。省人大常委会收到对设区的市政府规章的审查要求或者建议，可以分送省政府司法行政机关和该市人大常委会审查。分送后，两机关须向省人大常委会书面报送办理结果 -/
def municipalRuleReviewMayBeReferred
    (municipalGovernmentRule receivedRequest receivedSuggestion : Bool) : Bool :=
  municipalGovernmentRule && (receivedRequest || receivedSuggestion)

def referredReviewReportsComplete
    (jointReferral provincialAgencyReportedInWriting cityCommitteeReportedInWriting : Bool) :
    Bool :=
  !jointReferral || (provincialAgencyReportedInWriting && cityCommitteeReportedInWriting)

theorem article19_suggestion_permits_referral (receivedRequest : Bool) :
    municipalRuleReviewMayBeReferred true receivedRequest true = true := by
  simp [municipalRuleReviewMayBeReferred]

example : municipalRuleReviewMayBeReferred true false true = true := by decide
example : municipalRuleReviewMayBeReferred false true true = false := by decide
example : referredReviewReportsComplete true true true = true := by decide
example : referredReviewReportsComplete true true false = false := by decide
```

</details>

> 第三十六条　经审查，未发现规范性文件存在本条例第二十五条所列情形，但是有下列情形的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：
> （一）引用的法律、法规、规范性文件已经修改或者废止；
> （二）条文序号错误；
> （三）语言表述不准确，可能造成理解歧义、执行不当等问题；
> （四）其他可能影响规范性文件适用的情形。

[第 36 条 · 备案审查后的提醒条件 · 查看 Lean 形式化](河北省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案审查后的提醒条件。未发现第二十五条所列情形时，如发现引用依据被修改或废止、条文序号错误、表述不准确且可能产生相关问题、或者其他可能影响适用的情形，备案审查工作机构可以提醒制定机关 -/
def filingReviewReminderAllowed
    (article25Finding citedInstrumentAmended citedInstrumentRepealed
      incorrectArticleNumber impreciseLanguage possibleInterpretationOrImplementationIssue
      otherPossibleApplicationIssue : Bool) : Bool :=
  !article25Finding &&
    (citedInstrumentAmended || citedInstrumentRepealed || incorrectArticleNumber ||
      (impreciseLanguage && possibleInterpretationOrImplementationIssue) ||
      otherPossibleApplicationIssue)

theorem article36_article25_finding_blocks_reminder
    (citedInstrumentAmended citedInstrumentRepealed incorrectArticleNumber
      impreciseLanguage possibleInterpretationOrImplementationIssue
      otherPossibleApplicationIssue : Bool) :
    filingReviewReminderAllowed true citedInstrumentAmended citedInstrumentRepealed
      incorrectArticleNumber impreciseLanguage possibleInterpretationOrImplementationIssue
      otherPossibleApplicationIssue = false := by
  simp [filingReviewReminderAllowed]

example : filingReviewReminderAllowed false false false true false false false = true := by decide
example : filingReviewReminderAllowed false false false false true false false = false := by decide
```

</details>

### [河北省哲学社会科学促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d)

索引公布日 2026-09-23，施行日 2026-10-01。

> 第二十七条　省哲学社会科学工作主管部门和财政、教育行政、科技等部门以及社科联，应当创新哲学社会科学资金分配、资助、管理制度。扩大科研项目经费管理自主权，探索实行哲学社会科学财政科研经费包干制和负面清单管理。

[第 27 条 · 第二十七条资金制度创新主体及事项 · 查看 Lean 形式化](河北省哲学社会科学促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条资金制度创新主体及事项。省哲学社会科学工作主管部门、财政教育行政科技等部门以及社科联应当创新资金分配、资助、管理制度 -/
inductive ArticleTwentySevenOffice where
  | provincialLead
  | finance
  | educationAdministration
  | scienceAndTechnology
  | otherListedDepartment
  | federationOfSocialSciences
  | outsideScope

inductive ArticleTwentySevenSystem where
  | allocation
  | funding
  | management
  | unrelated

def articleTwentySevenDuty
    (office : ArticleTwentySevenOffice) (system : ArticleTwentySevenSystem) : Bool :=
  (match office with
    | .outsideScope => false
    | _ => true) &&
  (match system with
    | .unrelated => false
    | _ => true)

theorem allocationDutyImpliesFundingAndManagementDuties
    (office : ArticleTwentySevenOffice)
    (allocationDuty : articleTwentySevenDuty office .allocation = true) :
    articleTwentySevenDuty office .funding = true ∧
      articleTwentySevenDuty office .management = true := by
  cases office <;> simp_all [articleTwentySevenDuty]

example : articleTwentySevenDuty .federationOfSocialSciences .management = true := rfl
example : articleTwentySevenDuty .outsideScope .funding = false := rfl
```

</details>

> 第三十二条　鼓励社会力量依法通过捐赠、设立学术基金、投资兴建哲学社会科学普及场馆和设施等方式，支持哲学社会科学事业发展。
> 开展捐赠活动或者设立学术基金的，按照有关规定享受国家优惠政策。

[第 32 条 · 第三十二条捐赠与学术基金的优惠政策 · 查看 Lean 形式化](河北省哲学社会科学促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条捐赠与学术基金的优惠政策。开展捐赠活动或者设立学术基金的，按照有关规定享受国家优惠政策 -/
def articleThirtyTwoPreference (donation academicFund underApplicableRules : Bool) : Bool :=
  underApplicableRules && (donation || academicFund)

theorem eitherContributionQualifiesUnderApplicableRules (donation academicFund : Bool)
    (contributes : donation = true ∨ academicFund = true) :
    articleThirtyTwoPreference donation academicFund true = true := by
  rcases contributes with h | h
  · simp [articleThirtyTwoPreference, h]
  · simp [articleThirtyTwoPreference, h]

example : articleThirtyTwoPreference false true true = true := rfl
example : articleThirtyTwoPreference true false false = false := rfl
example : articleThirtyTwoPreference false false true = false := rfl
```

</details>

### [河北省商品条码管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第八条　使用商品条码必须向省人民政府技术监督部门申请注册，填写《中国商品条码系统成员注册登记表》，并提供营业执照或者相关合法经营资质证明。

[第 8 条 · 商品条码注册申请材料 · 查看 Lean 形式化](河北省商品条码管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品条码注册申请材料。向省人民政府技术监督部门申请时填写登记表，并提供营业执照或相关合法经营资质证明 -/
def BarcodeRegistrationRequirements
    (appliesToProvincialDepartment filledForm businessLicense lawfulQualification : Bool) : Prop :=
  appliesToProvincialDepartment = true ∧ filledForm = true ∧
    (businessLicense = true ∨ lawfulQualification = true)

theorem qualificationAlternative :
    BarcodeRegistrationRequirements true true false true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : BarcodeRegistrationRequirements true true true false := by
  unfold BarcodeRegistrationRequirements
  decide
example : ¬ BarcodeRegistrationRequirements true false true true := by
  unfold BarcodeRegistrationRequirements
  decide
```

</details>

> 第十二条　注册的商品条码使用有效期限为二年，自核准注册之日起计算。期满需要继续使用的，应当在期满前九十日内，向省人民政府技术监督部门申请续展，逾期未提出续展申请的，其商品条码视为自动注销。

[第 12 条 · 继续使用已注册商品条码的续展申请 · 查看 Lean 形式化](河北省商品条码管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 继续使用已注册商品条码的续展申请。需要继续使用的，在期满前九十日内向省人民政府技术监督部门申请续展 -/
def MeetsBarcodeRenewalRule
    (needsContinuedUse appliedToProvincialDepartment : Bool) (daysBeforeExpiry : Nat) : Prop :=
  needsContinuedUse = true ∧ appliedToProvincialDepartment = true ∧
    0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 90

theorem renewalAtNinetyDays : MeetsBarcodeRenewalRule true true 90 := by
  unfold MeetsBarcodeRenewalRule
  decide

example : MeetsBarcodeRenewalRule true true 1 := by
  unfold MeetsBarcodeRenewalRule
  decide
example : ¬ MeetsBarcodeRenewalRule true true 91 := by
  unfold MeetsBarcodeRenewalRule
  decide
example : ¬ MeetsBarcodeRenewalRule true true 0 := by
  unfold MeetsBarcodeRenewalRule
  decide
```

</details>

### [河北省固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第十八条　在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内，禁止建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场。

[第 18 条 · 特别保护区域设施建设 · 查看 Lean 形式化](河北省固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特别保护区域设施建设。在特别保护区域内禁止建设条文列举的固体废物设施和生活垃圾填埋场 -/
inductive ConstructionLocation where
  | ecologicalRedline | permanentFarmlandConcentration | otherSpecialProtection | other
  deriving DecidableEq

inductive WasteFacility where
  | industrialWasteCentralized | constructionWasteCentralized
  | hazardousWasteCentralized | householdWasteLandfill | other
  deriving DecidableEq

def prohibitedFacilityConstruction (location : ConstructionLocation)
    (facility : WasteFacility) : Prop :=
  location ≠ .other ∧ facility ≠ .other

theorem farmlandConcentrationBarsLandfill :
    prohibitedFacilityConstruction .permanentFarmlandConcentration .householdWasteLandfill := by
  unfold prohibitedFacilityConstruction
  decide

example : prohibitedFacilityConstruction .ecologicalRedline .constructionWasteCentralized := by
  unfold prohibitedFacilityConstruction
  decide

example : ¬ prohibitedFacilityConstruction .other .householdWasteLandfill := by
  unfold prohibitedFacilityConstruction
  decide
```

</details>

> 第三十二条　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。厨余垃圾运输应当采用密闭的专用车辆。

[第 32 条 · 厨余垃圾交付和运输 · 查看 Lean 形式化](河北省固体废物污染环境防治条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 厨余垃圾交付和运输。产生或收集厨余垃圾的单位和其他生产经营者应交由具备相应资质的单位无害化处理；运输厨余垃圾应使用密闭专用车辆 -/
structure FoodWasteHandling where
  generatingOrCollectingOperator : Bool
  qualifiedRecipient : Bool
  harmlessTreatment : Bool
  transportsWaste : Bool
  sealedVehicle : Bool
  dedicatedVehicle : Bool

def compliesWithFoodWasteRequirements (x : FoodWasteHandling) : Prop :=
  (x.generatingOrCollectingOperator = true →
    x.qualifiedRecipient = true ∧ x.harmlessTreatment = true) ∧
  (x.transportsWaste = true → x.sealedVehicle = true ∧ x.dedicatedVehicle = true)

theorem unsealedTransportFails (x : FoodWasteHandling) (transport : x.transportsWaste = true)
    (unsealed : x.sealedVehicle = false) : ¬ compliesWithFoodWasteRequirements x := by
  intro compliance
  have sealed := (compliance.2 transport).1
  rw [unsealed] at sealed
  contradiction

example : compliesWithFoodWasteRequirements ⟨true, true, true, true, true, true⟩ := by
  unfold compliesWithFoodWasteRequirements
  decide

example : ¬ compliesWithFoodWasteRequirements ⟨true, false, true, true, true, true⟩ := by
  unfold compliesWithFoodWasteRequirements
  decide
```

</details>

### [河北省国土保护和治理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea)

索引公布日 2015-01-12。

> 第十三条　国土保护和治理规划未经法定程序不得擅自变更。

[第 13 条 · 国土保护和治理规划变更 · 查看 Lean 形式化](河北省国土保护和治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国土保护和治理规划变更。未经法定程序不得擅自变更规划 -/
def prohibitedPlanChange (changesPlan statutoryProcedureFollowed : Bool) : Bool :=
  changesPlan && !statutoryProcedureFollowed

theorem unauthorizedPlanChangeProhibition (changesPlan statutoryProcedureFollowed : Bool)
    (changed : changesPlan = true) (noProcedure : statutoryProcedureFollowed = false) :
    prohibitedPlanChange changesPlan statutoryProcedureFollowed = true := by
  simp [prohibitedPlanChange, changed, noProcedure]

example : prohibitedPlanChange true false = true := by decide
example : prohibitedPlanChange true true = false := by decide
```

</details>

> 第二十九条　鼓励和支持企业事业单位和其他生产经营者按照相关技术要求开展治理。
> 县级以上人民政府及其有关部门应当提供技术指导。
> 实施国土资源环境治理的企业事业单位和其他生产经营者，按照国家有关规定，享受人民政府提供的政策优惠和资金支持，但是造成国土资源环境破坏的责任人除外。

[第 29 条 · 国土资源环境治理的政策优惠和资金支持 · 查看 Lean 形式化](河北省国土保护和治理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国土资源环境治理的政策优惠和资金支持。企业事业单位或其他生产经营者实施治理并符合国家有关规定时可享受支持，但造成国土资源环境破坏的责任人除外 -/
def governanceSupportEligible (eligibleOperator conductsGovernance meetsNationalRules responsibleForDamage : Bool) : Bool :=
  eligibleOperator && conductsGovernance && meetsNationalRules && !responsibleForDamage

theorem responsiblePartyExcluded (eligibleOperator conductsGovernance meetsNationalRules : Bool) :
    governanceSupportEligible eligibleOperator conductsGovernance meetsNationalRules true = false := by
  simp [governanceSupportEligible]

example : governanceSupportEligible true true true false = true := by decide
example : governanceSupportEligible true true true true = false := by decide
example : governanceSupportEligible true true false false = false := by decide
```

</details>

### [河北省国家机关联系省人民代表大会代表办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e)

国家库快照版本 4028abcc61277793016127fc23dc3d1e。

> 第二十九条　省人民政府、省高级人民法院、省人民检察院应当就人民群众普遍关心的某些重点、难点或者热点问题向有关代表通报情况；也可以就某项重要工作召开代表座谈会，直接听取代表的建议、批评和意见。

[第 29 条 · 群众关心问题的情况通报 · 查看 Lean 形式化](河北省国家机关联系省人民代表大会代表办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群众关心问题的情况通报。省人民政府、省高级人民法院、省人民检察院应当就群众普遍关心的某些重点、难点或热点问题向有关代表通报情况 -/
def selectedIssueBriefingRequired
    (widelyConcerned keyIssue difficultIssue topicalIssue : Bool) : Bool :=
  widelyConcerned && (keyIssue || difficultIssue || topicalIssue)

theorem selectedPublicIssueTriggersBriefing
    (widelyConcerned keyIssue difficultIssue topicalIssue : Bool) :
    selectedIssueBriefingRequired widelyConcerned keyIssue difficultIssue topicalIssue = true ↔
      widelyConcerned = true ∧ (keyIssue = true ∨ difficultIssue = true ∨ topicalIssue = true) := by
  cases widelyConcerned <;> cases keyIssue <;> cases difficultIssue <;> cases topicalIssue <;> decide

example : selectedIssueBriefingRequired true false true false = true := rfl
example : selectedIssueBriefingRequired true false false false = false := rfl
example : selectedIssueBriefingRequired false true false false = false := rfl
```

</details>

> 第三十条　省人民政府、省高级人民法院、省人民检察院应当认真接待省人大常委会统一安排的代表视察、调查、检查和评议，接受代表对各方面工作的监督。参加上述活动的代表提出约见省级或者下级国家机关负责人时，被约见的国家机关负责人或者由他委托的负责人员应当向代表说明有关情况，听取代表的建议、批评和意见。

[第 30 条 · 代表约见后的说明和听取意见 · 查看 Lean 形式化](河北省国家机关联系省人民代表大会代表办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表约见后的说明和听取意见。参加省人大常委会统一安排的视察、调查、检查或评议的代表提出约见省级或下级国家机关负责人时，被约见负责人或其委托的负责人员应说明情况并听取建议、批评和意见 -/
def explanationAndListeningRequired
    (uniformlyArranged representativeParticipated requestedQualifyingMeeting : Bool) : Bool :=
  uniformlyArranged && representativeParticipated && requestedQualifyingMeeting

theorem meetingRequestTriggersExplanationAndListening
    (uniformlyArranged representativeParticipated requestedQualifyingMeeting : Bool) :
    explanationAndListeningRequired uniformlyArranged representativeParticipated
      requestedQualifyingMeeting = true ↔
      uniformlyArranged = true ∧ representativeParticipated = true ∧
        requestedQualifyingMeeting = true := by
  cases uniformlyArranged <;> cases representativeParticipated <;>
    cases requestedQualifyingMeeting <;> decide

example : explanationAndListeningRequired true true true = true := rfl
example : explanationAndListeningRequired true false true = false := rfl
example : explanationAndListeningRequired true true false = false := rfl
```

</details>

### [河北省国民经济和社会发展计划审查监督条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c)

索引公布日 2026-09-23，施行日 2026-10-01。

> 第三十五条　省人民政府发展改革、统计、工业和信息化、商务等有关部门应当将本部门产生的年度计划执行和经济运行情况月度、季度、年度分析报告及时报送省人民代表大会常务委员会财政经济工作机构。

[第 35 条 · 分析报告报送周期 · 查看 Lean 形式化](河北省国民经济和社会发展计划审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分析报告报送周期。有关部门应及时向指定机构报送本部门产生的月度、季度和年度分析报告 -/
def timelyReporting (monthly quarterly annual : Bool) : Bool :=
  monthly && quarterly && annual

theorem reportingIff (monthly quarterly annual : Bool) :
    timelyReporting monthly quarterly annual = true ↔
    monthly = true ∧ quarterly = true ∧ annual = true := by
  simp [timelyReporting, Bool.and_eq_true, and_assoc]

example : timelyReporting true true true = true := by decide
example : timelyReporting true false true = false := by decide
```

</details>

> 第四十九条　计划经省人民代表大会批准后，出现下列情况的，省人民政府相关部门应当及时向省人民代表大会财政经济委员会报告：
> （一）由上一级国家机关进行核算的计划指标数据的变更；
> （二）因国家普查、统计核算方法调整触发对计划指标历史数据的追溯修订；
> （三）因获得更完整基础资料对计划指标初步核算数据的修正；
> （四）因落实中央要求或者对标衔接国家发展规划等，对年度计划或者发展规划进行修改；
> （五）其他需要报告的情况。

[第 49 条 · 批准后的报告触发 · 查看 Lean 形式化](河北省国民经济和社会发展计划审查监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准后的报告触发。批准后的计划出现列举情形之一或者其他需报告情况时应及时向财政经济委员会报告 -/
def planReportRequired
    (approved higherLevelChange retrospective initialRevision policyChange other : Bool) : Bool :=
  approved && (higherLevelChange || retrospective || initialRevision || policyChange || other)

theorem higherLevelRevisionTriggersReport (retrospective initialRevision policyChange other : Bool) :
    planReportRequired true true retrospective initialRevision policyChange other = true := by
  simp [planReportRequired]

example : planReportRequired true false true false false false = true := by decide
example : planReportRequired false true true false false false = false := by decide
example : planReportRequired true false false false false false = false := by decide
```

</details>

### [河北省国防教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a)

索引公布日 2005-07-18。

> 第十三条　国防教育基地由省人民政府批准命名。
> 国防教育基地应当对有组织的中小学生免费开放，在全民国防教育日（每年9月的第三个星期六）向社会免费开放。
> 未被命名为国防教育基地的烈士陵园、革命遗址和其他具有国防教育功能的博物馆、纪念馆、科技馆、文化馆、青少年宫等场所，应当为公民接受国防教育提供便利，对有组织的国防教育活动实行优惠或者免费。

[第 13 条 · 场馆免费开放 · 查看 Lean 形式化](河北省国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场馆免费开放。经命名的教育基地对有组织的中小学生免费开放，指定教育日也对社会免费开放。 -/
def namedSiteFreeAccess (namedSite organizedSchoolVisit educationDay : Bool) : Bool :=
  namedSite && (organizedSchoolVisit || educationDay)

theorem either_access_condition_suffices_at_named_site
    (organizedSchoolVisit educationDay : Bool) :
    namedSiteFreeAccess true organizedSchoolVisit educationDay = true ↔
      organizedSchoolVisit = true ∨ educationDay = true := by
  cases organizedSchoolVisit <;> cases educationDay <;> decide

example : namedSiteFreeAccess true true false = true := by decide
example : namedSiteFreeAccess true false true = true := by decide
example : namedSiteFreeAccess true false false = false := by decide
```

</details>

> 第二十二条　各级人民政府和国防教育领导机构对在国防教育中做出显著成绩或者突出贡献的单位和个人，应当给予表彰和奖励。

[第 22 条 · 教育表彰与奖励 · 查看 Lean 形式化](河北省国防教育条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育表彰与奖励。教育工作有显著成绩或者突出贡献的单位和个人应获表彰和奖励。 -/
def recognitionRequired (significantAchievement outstandingContribution : Bool) : Bool :=
  significantAchievement || outstandingContribution

theorem either_merit_condition_triggers_recognition
    (significantAchievement outstandingContribution : Bool) :
    recognitionRequired significantAchievement outstandingContribution = true ↔
      significantAchievement = true ∨ outstandingContribution = true := by
  cases significantAchievement <;> cases outstandingContribution <;> decide

example : recognitionRequired false true = true := by decide
example : recognitionRequired false false = false := by decide
```

</details>

### [河北省土地管理条例](https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31)

索引公布日 2022-03-30，施行日 2022-06-01。

> 第二十八条　征收下列土地的，报国务院批准：
> （一）永久基本农田；
> （二）永久基本农田以外的耕地超过三十五公顷的；
> （三）其他土地超过七十公顷的。
> 征收前款规定以外的土地的，由省人民政府批准。

[第 28 条 · 征地批准机关 · 查看 Lean 形式化](河北省土地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征地批准机关。征收永久基本农田、超过三十五公顷的其他耕地或超过七十公顷的其他土地，报国务院批准；其余报省人民政府批准 -/
def requiresStateCouncilApproval
    (includesPermanentBasicFarmland : Bool) (otherCultivatedArea otherLandArea : Rat) : Bool :=
  includesPermanentBasicFarmland || decide (35 < otherCultivatedArea) ||
    decide (70 < otherLandArea)

theorem remainingLandApprovalThreshold (otherCultivatedArea otherLandArea : Rat)
    (h : ¬ 35 < otherCultivatedArea) :
    requiresStateCouncilApproval false otherCultivatedArea otherLandArea = true ↔
      70 < otherLandArea := by
  simp [requiresStateCouncilApproval, h]

example : requiresStateCouncilApproval true 0 0 = true := by decide
example : requiresStateCouncilApproval false 35 70 = false := by decide
example : requiresStateCouncilApproval false 36 70 = true := by decide
example : requiresStateCouncilApproval false 35 71 = true := by decide
```

</details>

> 第五十二条　农村村民新建住宅，宅基地的用地按照下列标准执行：
> （一）平原地区和山区，人均耕地不足一千平方米的县（市），每处宅基地不得超过二百平方米，人均耕地一千平方米以上的县（市），每处宅基地不得超过二百三十三平方米；
> （二）坝上地区，每处宅基地不得超过四百六十七平方米。
> 在前款规定的限额内，设区的市、县（市、区）人民政府可以根据当地实际，制定本行政区域内的农村宅基地标准。

[第 52 条 · 农村村民新建住宅的每处宅基地用地上限 · 查看 Lean 形式化](河北省土地管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村村民新建住宅的每处宅基地用地上限。平原与山区县市按人均耕地是否达到一千平方米分别适用二百或二百三十三平方米的上限；坝上地区上限为四百六十七平方米，地方标准须在相应限额内 -/
inductive HomesteadRegion where
  | plainOrMountain
  | bashang

def homesteadAreaCap (region : HomesteadRegion) (perCapitaFarmland : Rat) : Rat :=
  match region with
  | .plainOrMountain => if perCapitaFarmland < 1000 then 200 else 233
  | .bashang => 467

def meetsHomesteadAreaCap (region : HomesteadRegion) (perCapitaFarmland parcelArea : Rat) : Prop :=
  parcelArea ≤ homesteadAreaCap region perCapitaFarmland

theorem plainOrMountainAtHigherThreshold (perCapitaFarmland parcelArea : Rat)
    (h : ¬ perCapitaFarmland < 1000) :
    meetsHomesteadAreaCap .plainOrMountain perCapitaFarmland parcelArea ↔ parcelArea ≤ 233 := by
  simp [meetsHomesteadAreaCap, homesteadAreaCap, h]

example : meetsHomesteadAreaCap .plainOrMountain 1000 233 := by
  unfold meetsHomesteadAreaCap
  decide

example : ¬ meetsHomesteadAreaCap .plainOrMountain 999 201 := by
  unfold meetsHomesteadAreaCap
  decide

example : meetsHomesteadAreaCap .bashang 999 467 := by
  unfold meetsHomesteadAreaCap
  decide
```

</details>

### [河北省土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第六十六条　生态环境主管部门及其环境执法机构和其他负有土壤污染防治监督管理职责的部门，应当对土壤污染违法行为加强监督检查，有权对从事可能造成土壤污染活动的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查、取样，要求被检查者提供有关资料、就有关问题作出说明。被检查者应当配合检查，如实反映情况，提供必要的资料，不得拒绝、阻挠检查。实施现场检查的部门、机构及其工作人员应当为被检查者保守商业秘密、个人隐私和个人信息。

[第 66 条 · 现场检查保密义务 · 查看 Lean 形式化](河北省土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现场检查保密义务。实施现场检查的部门、机构及其工作人员对被检查者的商业秘密、个人隐私和个人信息保密 -/
inductive InspectionInformation where
  | tradeSecret | personalPrivacy | personalInformation | other

def inspectionConfidentialityRequired
    (conductsOnsiteInspection belongsToInspectedParty : Bool)
    (information : InspectionInformation) : Bool :=
  conductsOnsiteInspection && belongsToInspectedParty && (match information with
    | .tradeSecret | .personalPrivacy | .personalInformation => true
    | .other => false)

theorem inspectorMustProtectAllListedInformation :
    inspectionConfidentialityRequired true true .tradeSecret = true ∧
    inspectionConfidentialityRequired true true .personalPrivacy = true ∧
    inspectionConfidentialityRequired true true .personalInformation = true := by decide

example : inspectionConfidentialityRequired true true .personalPrivacy = true := by decide
example : inspectionConfidentialityRequired true false .tradeSecret = false := by decide
example : inspectionConfidentialityRequired false true .personalInformation = false := by decide
```

</details>

> 第七十一条　对严重污染环境或者造成重大社会影响的土壤环境违法案件，省人民政府生态环境等有关部门应当督促案件发生地人民政府或者生态环境等相关部门办理，并向社会公开办理结果，接受公众监督。

[第 71 条 · 重大土壤环境违法案件督办与公开 · 查看 Lean 形式化](河北省土壤污染防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大土壤环境违法案件督办与公开。土壤环境违法案件严重污染环境或者造成重大社会影响时，省人民政府有关部门督促属地办理并公开办理结果、接受公众监督 -/
def provincialSupervisionAndDisclosureRequired
    (soilViolationCase seriousEnvironmentalPollution majorSocialImpact : Bool) : Bool :=
  soilViolationCase && (seriousEnvironmentalPollution || majorSocialImpact)

theorem eitherImpactTriggersSupervisionAndDisclosure (pollution impact : Bool) :
    provincialSupervisionAndDisclosureRequired true pollution impact = true ↔
      pollution = true ∨ impact = true := by
  cases pollution <;> cases impact <;> decide

example : provincialSupervisionAndDisclosureRequired true false true = true := by decide
example : provincialSupervisionAndDisclosureRequired true false false = false := by decide
example : provincialSupervisionAndDisclosureRequired false true true = false := by decide
```

</details>

### [河北省实施宪法宣誓制度办法](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第二条　各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者决定任命、任命的国家工作人员，各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，应当公开进行宪法宣誓。

[第 2 条 · 国家工作人员公开宣誓 · 查看 Lean 形式化](河北省实施宪法宣誓制度办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家工作人员公开宣誓。区分人大选举任命、县级以上人大常委会选举任命及行政监察审判检察机关任命。 -/
inductive OathAppointer where
  | congress | standingCommittee | government | supervision | court | procuratorate | other
  deriving DecidableEq

inductive OathSelection where
  | election | appointmentDecision | appointment | other
  deriving DecidableEq

def publicOathRequired (appointer : OathAppointer) (selection : OathSelection)
    (countyOrAbove statePersonnel : Bool) : Bool :=
  statePersonnel &&
    (match appointer with
    | .congress => selection != .other
    | .standingCommittee => countyOrAbove && selection != .other
    | .government | .supervision | .court | .procuratorate => selection == .appointment
    | .other => false)

theorem standingCommitteeDecisionRequiresOath :
    publicOathRequired .standingCommittee .appointmentDecision true true = true := by decide

example : publicOathRequired .government .appointment false true = true := by decide
example : publicOathRequired .standingCommittee .appointmentDecision false true = false := by decide
```

</details>

> 第四条　宣誓的场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
> 宣誓仪式应当奏唱中华人民共和国国歌。

[第 4 条 · 宣誓场所和仪式 · 查看 Lean 形式化](河北省实施宪法宣誓制度办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣誓场所和仪式。场所须庄重严肃，悬挂国旗或国徽，且仪式须奏唱国歌。 -/
def oathCeremonyComplies (solemn serious flag emblem anthem : Bool) : Bool :=
  solemn && serious && (flag || emblem) && anthem

theorem emblemSufficesWithOtherRequirements :
    oathCeremonyComplies true true false true true = true := by decide

example : oathCeremonyComplies true true true false true = true := by decide
example : oathCeremonyComplies true true true true false = false := by decide
```

</details>

### [河北省散居少数民族权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468)

国家库快照版本 4028abcc61277793016128767d9e3468。

> 第十四条　少数民族人口占总人口百分之三十以上的乡（镇），由县一级人民政府同当地有关民族的代表充分协商，报经省人民政府批准后，可以建立民族乡（镇）。本条例颁布以前建立的民族乡不受上述比例限制。
> 民族乡（镇）一经建立，不得轻易撤销或者合并。如因特殊情况需要撤销或者合并的，依照前款规定的协商、报批程序办理。

[第 14 条 · 新建民族乡（镇）的条件 · 查看 Lean 形式化](河北省散居少数民族权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建民族乡（镇）的条件。人口比例达到百分之三十，县一级人民政府充分协商且报经省人民政府批准。 -/
def mayEstablish (minority total : Nat) (consulted approved : Bool) : Prop :=
  0 < total ∧ 30 * total ≤ 100 * minority ∧ consulted = true ∧ approved = true

theorem establishmentAtThirty (consulted approved : Bool) :
    mayEstablish 30 100 consulted approved ↔ consulted = true ∧ approved = true := by
  simp [mayEstablish]

example : mayEstablish 30 100 true true := by unfold mayEstablish; decide
example : ¬ mayEstablish 29 100 true true := by unfold mayEstablish; decide
example : ¬ mayEstablish 31 100 false true := by unfold mayEstablish; decide
```

</details>

> 第三十五条　有清真饮食习惯的少数民族人员较多，需要集体就餐的单位，要设立清真食堂或者清真灶，并配备少数民族炊管人员。
> 接待有清真饮食习惯的少数民族人员的宾馆、招待处（所）、医院，应当设立清真灶，或者配备专用的清真炊具、餐具。

[第 35 条 · 需要集体就餐的单位 · 查看 Lean 形式化](河北省散居少数民族权益保障条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 需要集体就餐的单位。符合人员和集体就餐条件的单位，应设清真食堂或者清真灶，并配备少数民族炊管人员。 -/
def collectiveDiningCompliant
    (manyWithHalalDiet collectiveDining canteen stove minorityStaff : Bool) : Prop :=
  manyWithHalalDiet = true ∧ collectiveDining = true →
    (canteen = true ∨ stove = true) ∧ minorityStaff = true

theorem canteenStillRequiresStaff (stove staff : Bool) :
    collectiveDiningCompliant true true true stove staff ↔ staff = true := by
  simp [collectiveDiningCompliant]

example : collectiveDiningCompliant true true false true true := by
  unfold collectiveDiningCompliant
  decide
example : ¬ collectiveDiningCompliant true true true false false := by
  unfold collectiveDiningCompliant
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国（河北）自由贸易试验区条例](原文/中国（河北）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97) | 65 | [第 3 条 · 办理程度核对](条文补录2501.lean#L13) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [7](中国（河北）自由贸易试验区条例.lean#L11) · [第 8 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 义务](行为规范002.lean#L825) · [第 16 条 · 办理程度核对](条文补录2501.lean#L26) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 18 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 29 条 · 支持事项](条文补录1501.lean#L26) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 40 条 · 条件许可行为](条文补录901.lean#L12) · [第 41 条 · 义务](行为规范002.lean#L829) · [第 42 条 · 义务](行为规范002.lean#L833) · [第 43 条 · 各级职责](条文补录701.lean#L14) · [第 45 条 · 推动职责核对](条文补录2801.lean#L13) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L90) · [50](中国（河北）自由贸易试验区条例.lean#L27) · [第 51 条 · 条件许可行为](条文补录901.lean#L25) · [第 52 条 · 鼓励事项](条文补录1501.lean#L40) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 54 条 · 及时办理](条文补录1201.lean#L13) · [第 55 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 58 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 59 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 61 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 62 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 65 条 · 施行日](条文补录001.lean#L14) |
| [塞罕坝森林草原防火条例](原文/塞罕坝森林草原防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380) | 67 | [第 4 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [8](塞罕坝森林草原防火条例.lean#L11) · [第 16 条 · 直接负责事项](条文补录801.lean#L11) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [23](塞罕坝森林草原防火条例.lean#L26) · [第 26 条 · 义务](行为规范002.lean#L840) · [第 27 条 · 义务](行为规范002.lean#L844) · [第 28 条 · 义务](行为规范002.lean#L848) · [第 32 条 · 并列义务](条文补录401.lean#L15) · [第 33 条 · 并列行为核对](条文补录2301.lean#L12) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 36 条 · 普遍义务](条文补录701.lean#L27) · [第 37 条 · 标准规范核对](条文补录1401.lean#L13) · [第 38 条 · 并列三项任务](条文补录1101.lean#L13) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 43 条 · 协调关系核对](条文补录2701.lean#L12) · [第 45 条 · 层级履行核对](条文补录4701.lean#L13) · [第 47 条 · 禁止](行为规范002.lean#L852) · [第 51 条 · 立即办理](条文补录1201.lean#L26) · [第 52 条 · 立即办理](条文补录1201.lean#L39) · [第 57 条 · 罚款区间](条文补录001.lean#L27) · [第 58 条 · 罚款区间](条文补录001.lean#L42) · [第 59 条 · 责令事项核对](条文补录2601.lean#L12) · [第 60 条 · 罚款区间](条文补录001.lean#L59) · [第 61 条 · 罚款区间](条文补录001.lean#L72) · [第 62 条 · 罚款区间](条文补录001.lean#L85) · [第 63 条 · 罚款区间](条文补录001.lean#L99) · [第 64 条 · 罚款区间](条文补录001.lean#L112) · [第 65 条 · 罚款区间](数值规则.lean#L11) · [第 67 条 · 施行日](条文补录001.lean#L126) |
| [承德避暑山庄及周围寺庙保护管理条例](原文/承德避暑山庄及周围寺庙保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4) | 37 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 结合关系核对](条文补录2701.lean#L25) · [第 4 条 · 条件义务](条文补录401.lean#L28) · [第 6 条 · 义务](行为规范002.lean#L859) · [第 7 条 · 义务](行为规范002.lean#L863) · [第 8 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 12 条 · 义务](行为规范002.lean#L867) · [第 13 条 · 义务](行为规范002.lean#L871) · [14](承德避暑山庄及周围寺庙保护管理条例.lean#L11) · [第 17 条 · 办理管理主体](条文补录2201.lean#L12) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [第 20 条 · 义务](行为规范002.lean#L875) · [第 21 条 · 义务](行为规范002.lean#L879) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L155) · [23](承德避暑山庄及周围寺庙保护管理条例.lean#L34) · [第 24 条 · 义务](行为规范002.lean#L883) · [第 26 条 · 禁止行为](条文补录001.lean#L139) · [第 29 条 · 任一情形](条文补录001.lean#L162) · [第 31 条 · 任一情形](条文补录001.lean#L182) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 条件许可行为](条文补录901.lean#L38) |
| [河北省专利条例](原文/河北省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087) | 56 | [第 2 条 · 地域和事项](条文补录301.lean#L33) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 县级以上职责](条文补录701.lean#L40) · [第 5 条 · 层级职责核对](条文补录4701.lean#L28) · [第 6 条 · 义务](行为规范002.lean#L890) · [第 7 条 · 义务](行为规范002.lean#L894) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 义务](行为规范002.lean#L898) · [第 11 条 · 义务](行为规范002.lean#L902) · [第 12 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 13 条 · 比例下限](条文补录101.lean#L13) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 义务](行为规范002.lean#L906) · [20](河北省专利条例.lean#L11) · [第 21 条 · 直接负责事项](条文补录801.lean#L26) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 23 条 · 义务](行为规范002.lean#L910) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L11) · [25](河北省专利条例.lean#L33) · [第 26 条 · 工作日数余量](条文补录001.lean#L198) · [第 27 条 · 数量上限](条文补录101.lean#L32) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 30 条 · 主体许可行为](条文补录901.lean#L51) · [第 31 条 · 期限余量](数值规则.lean#L37) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 34 条 · 义务](行为规范002.lean#L914) · [第 35 条 · 义务](行为规范002.lean#L918) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 及时办理](条文补录1201.lean#L52) · [第 38 条 · 层级履行核对](条文补录4701.lean#L43) · [第 39 条 · 义务](行为规范002.lean#L922) · [第 40 条 · 义务](行为规范002.lean#L926) · [第 41 条 · 义务](行为规范002.lean#L930) · [第 42 条 · 义务](行为规范002.lean#L934) · [第 43 条 · 义务](行为规范002.lean#L938) · [第 44 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 45 条 · 鼓励事项](条文补录1501.lean#L82) · [第 46 条 · 义务](行为规范002.lean#L942) · [第 47 条 · 义务](行为规范002.lean#L946) · [第 48 条 · 鼓励事项](条文补录1501.lean#L96) · [第 49 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 50 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 51 条 · 倍数罚款](条文补录101.lean#L45) · [第 52 条 · 罚款区间](条文补录001.lean#L212) · [第 53 条 · 罚款区间](条文补录001.lean#L225) · [第 54 条 · 倍数罚款](条文补录101.lean#L59) |
| [河北省中医药条例](原文/河北省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 4 条 · 义务](行为规范002.lean#L953) · [5](河北省中医药条例.lean#L11) · [第 6 条 · 义务](行为规范002.lean#L957) · [7](河北省中医药条例.lean#L38) · [第 9 条 · 义务](行为规范002.lean#L961) · [第 12 条 · 义务](行为规范002.lean#L965) · [第 13 条 · 义务](行为规范002.lean#L969) · [第 15 条 · 义务](行为规范002.lean#L973) · [第 16 条 · 义务](行为规范002.lean#L977) · [第 17 条 · 义务](行为规范002.lean#L981) · [第 18 条 · 义务](行为规范002.lean#L985) · [第 19 条 · 义务](行为规范002.lean#L989) · [第 20 条 · 义务](行为规范002.lean#L993) · [第 22 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 27 条 · 义务](行为规范002.lean#L997) · [第 28 条 · 义务](行为规范002.lean#L1001) · [第 29 条 · 义务](行为规范002.lean#L1005) · [第 30 条 · 义务](行为规范002.lean#L1009) · [第 31 条 · 义务](行为规范002.lean#L1013) · [第 33 条 · 义务](行为规范002.lean#L1017) · [第 34 条 · 义务](行为规范002.lean#L1021) · [第 35 条 · 义务](行为规范002.lean#L1025) · [第 36 条 · 义务](行为规范002.lean#L1029) · [第 37 条 · 义务](行为规范002.lean#L1033) · [第 38 条 · 义务](行为规范002.lean#L1037) · [第 39 条 · 义务](行为规范002.lean#L1041) · [第 40 条 · 任一情形](条文补录001.lean#L239) · [第 41 条 · 义务](行为规范002.lean#L1045) · [第 42 条 · 义务](行为规范002.lean#L1049) · [第 45 条 · 罚款区间](条文补录001.lean#L257) · [第 46 条 · 罚款区间](条文补录001.lean#L271) · [第 47 条 · 罚款区间](数值规则.lean#L50) · [第 48 条 · 罚款区间](条文补录001.lean#L288) |
| [河北省中小企业促进条例](原文/河北省中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a) | 65 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 县级以上职责](条文补录701.lean#L53) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 义务](行为规范001.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L28) · [第 12 条 · 县级以上职责](条文补录701.lean#L66) · [13](河北省中小企业促进条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L32) · [第 15 条 · 可选办理方式](条文补录3101.lean#L26) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 17 条 · 可选办理方式](条文补录3101.lean#L40) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 县级以上职责](条文补录701.lean#L79) · [第 20 条 · 义务](行为规范001.lean#L36) · [第 21 条 · 制定文件](条文补录1601.lean#L168) · [第 22 条 · 义务](行为规范001.lean#L40) · [第 23 条 · 义务](行为规范001.lean#L44) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 义务](行为规范001.lean#L48) · [第 27 条 · 义务](行为规范001.lean#L52) · [第 28 条 · 义务](行为规范001.lean#L56) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L125) · [第 30 条 · 义务](行为规范001.lean#L60) · [第 31 条 · 义务](行为规范001.lean#L64) · [第 32 条 · 义务](行为规范001.lean#L68) · [第 33 条 · 义务](行为规范001.lean#L72) · [第 34 条 · 义务](行为规范001.lean#L76) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 36 条 · 办理程度核对](条文补录2501.lean#L65) · [第 37 条 · 义务](行为规范001.lean#L80) · [第 38 条 · 义务](行为规范001.lean#L84) · [第 39 条 · 比例下限](条文补录101.lean#L73) · [第 40 条 · 义务](行为规范001.lean#L88) · [第 41 条 · 义务](行为规范001.lean#L92) · [第 42 条 · 义务](行为规范001.lean#L96) · [第 44 条 · 义务](行为规范001.lean#L100) · [第 45 条 · 义务](行为规范001.lean#L104) · [第 46 条 · 义务](行为规范001.lean#L108) · [第 47 条 · 义务](行为规范001.lean#L112) · [第 48 条 · 义务](行为规范001.lean#L116) · [第 49 条 · 义务](行为规范001.lean#L120) · [第 50 条 · 义务](行为规范001.lean#L124) · [第 51 条 · 支持事项](条文补录1501.lean#L110) · [第 52 条 · 义务](行为规范001.lean#L128) · [第 53 条 · 义务](行为规范001.lean#L132) · [第 54 条 · 义务](行为规范001.lean#L136) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 56 条 · 义务与禁止](条文补录601.lean#L40) · [第 57 条 · 主体权利行使](条文补录901.lean#L64) · [58](河北省中小企业促进条例.lean#L36) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 60 条 · 分句条件义务](条文补录601.lean#L53) · [第 61 条 · 义务](行为规范001.lean#L140) · [第 62 条 · 义务](行为规范001.lean#L144) · [第 63 条 · 义务](行为规范001.lean#L148) · [第 64 条 · 列举行为处分核对](条文补录3401.lean#L26) |
| [河北省乡村振兴促进条例](原文/河北省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef) | 96 | [第 5 条 · 义务](行为规范001.lean#L155) · [第 6 条 · 各级职责](条文补录701.lean#L92) · [第 7 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L159) · [第 9 条 · 义务](行为规范001.lean#L163) · [第 10 条 · 义务](行为规范001.lean#L167) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L171) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L175) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 16 条 · 义务](行为规范001.lean#L179) · [第 17 条 · 义务](行为规范001.lean#L183) · [第 18 条 · 义务](行为规范001.lean#L187) · [第 19 条 · 义务](行为规范001.lean#L191) · [第 20 条 · 并列六项任务](条文补录1101.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L195) · [第 22 条 · 义务](行为规范001.lean#L199) · [第 23 条 · 义务](行为规范001.lean#L203) · [24](河北省乡村振兴促进条例.lean#L11) · [25](河北省乡村振兴促进条例.lean#L40) · [第 26 条 · 加强工作](条文补录1701.lean#L12) · [第 27 条 · 各级职责](条文补录701.lean#L105) · [第 28 条 · 义务](行为规范001.lean#L207) · [第 30 条 · 县级以上职责](条文补录701.lean#L118) · [第 31 条 · 义务](行为规范001.lean#L211) · [第 32 条 · 县级以上职责](条文补录701.lean#L131) · [第 33 条 · 义务](行为规范001.lean#L215) · [第 34 条 · 义务](行为规范001.lean#L219) · [第 35 条 · 办理程度核对](条文补录2501.lean#L78) · [第 36 条 · 各级职责](条文补录701.lean#L144) · [第 37 条 · 义务](行为规范001.lean#L223) · [第 38 条 · 义务](行为规范001.lean#L227) · [第 39 条 · 义务](行为规范001.lean#L231) · [第 40 条 · 义务](行为规范001.lean#L235) · [第 41 条 · 义务](行为规范001.lean#L239) · [第 42 条 · 义务](行为规范001.lean#L243) · [第 43 条 · 义务](行为规范001.lean#L247) · [第 44 条 · 义务](行为规范001.lean#L251) · [第 45 条 · 各级职责](条文补录701.lean#L157) · [第 46 条 · 义务](行为规范001.lean#L255) · [第 47 条 · 义务](行为规范001.lean#L259) · [第 48 条 · 义务](行为规范001.lean#L263) · [第 49 条 · 县级以上职责](条文补录701.lean#L170) · [第 50 条 · 义务](行为规范001.lean#L267) · [第 51 条 · 义务](行为规范001.lean#L271) · [第 52 条 · 并列六项任务](条文补录1101.lean#L39) · [第 53 条 · 义务](行为规范001.lean#L275) · [第 54 条 · 开展活动](条文补录1701.lean#L25) · [第 55 条 · 各级职责](条文补录701.lean#L183) · [第 56 条 · 并列行为核对](条文补录2301.lean#L26) · [第 57 条 · 支持事项](条文补录1501.lean#L124) · [第 58 条 · 义务](行为规范001.lean#L279) · [第 59 条 · 义务](行为规范001.lean#L283) · [第 60 条 · 义务](行为规范001.lean#L287) · [第 61 条 · 义务](行为规范001.lean#L291) · [第 62 条 · 义务](行为规范001.lean#L295) · [第 63 条 · 义务](行为规范001.lean#L299) · [第 64 条 · 义务](行为规范001.lean#L303) · [第 65 条 · 义务](行为规范001.lean#L307) · [第 66 条 · 义务](行为规范001.lean#L311) · [第 67 条 · 县级以上职责](条文补录701.lean#L196) · [第 68 条 · 义务](行为规范001.lean#L315) · [第 69 条 · 义务](行为规范001.lean#L319) · [第 70 条 · 义务](行为规范001.lean#L323) · [第 71 条 · 县级以上职责](条文补录701.lean#L209) · [第 72 条 · 义务](行为规范001.lean#L327) · [第 73 条 · 义务](行为规范001.lean#L331) · [第 74 条 · 义务](行为规范001.lean#L335) · [第 75 条 · 义务](行为规范001.lean#L339) · [第 76 条 · 义务](行为规范001.lean#L343) · [第 77 条 · 义务](行为规范001.lean#L347) · [第 78 条 · 义务](行为规范001.lean#L351) · [第 79 条 · 义务](行为规范001.lean#L355) · [第 80 条 · 义务](行为规范001.lean#L359) · [第 81 条 · 义务](行为规范001.lean#L363) · [第 82 条 · 县级以上职责](条文补录701.lean#L222) · [第 83 条 · 义务](行为规范001.lean#L367) · [第 84 条 · 义务](行为规范001.lean#L371) · [第 85 条 · 明示途径核对](条文补录2701.lean#L51) · [第 86 条 · 县级以上职责](条文补录701.lean#L235) · [第 87 条 · 义务](行为规范001.lean#L375) · [第 88 条 · 义务](行为规范001.lean#L379) · [第 89 条 · 义务](行为规范001.lean#L383) · [第 90 条 · 义务](行为规范001.lean#L387) · [第 91 条 · 县级以上职责](条文补录701.lean#L248) · [第 92 条 · 并列义务](条文补录401.lean#L54) · [第 93 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 94 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [河北省乡村环境保护和治理条例](原文/河北省乡村环境保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096) | 43 | [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范003.lean#L12) · [第 6 条 · 义务](行为规范003.lean#L16) · [第 7 条 · 义务](行为规范003.lean#L20) · [第 9 条 · 协调关系核对](条文补录2701.lean#L64) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 11 条 · 县级以上职责](条文补录701.lean#L261) · [第 12 条 · 义务](行为规范003.lean#L24) · [第 13 条 · 公示公开要求](条文补录2401.lean#L11) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 15 条 · 义务](行为规范003.lean#L28) · [第 16 条 · 义务](行为规范003.lean#L32) · [第 17 条 · 义务](行为规范003.lean#L36) · [第 18 条 · 义务](行为规范003.lean#L40) · [第 19 条 · 义务](行为规范003.lean#L44) · [第 20 条 · 义务](行为规范003.lean#L48) · [21](河北省乡村环境保护和治理条例.lean#L11) · [第 22 条 · 义务](行为规范003.lean#L52) · [第 23 条 · 义务](行为规范003.lean#L56) · [第 24 条 · 义务](行为规范003.lean#L60) · [第 25 条 · 禁止行为](条文补录001.lean#L302) · [第 26 条 · 义务](行为规范003.lean#L64) · [第 27 条 · 并列行为核对](条文补录2301.lean#L40) · [第 28 条 · 义务](行为规范003.lean#L68) · [第 29 条 · 并列两项任务](条文补录1101.lean#L52) · [第 30 条 · 禁止行为](条文补录001.lean#L319) · [第 31 条 · 义务](行为规范003.lean#L72) · [第 32 条 · 义务](行为规范003.lean#L76) · [第 33 条 · 禁止行为](条文补录001.lean#L337) · [第 34 条 · 义务](行为规范003.lean#L80) · [第 35 条 · 义务](行为规范003.lean#L84) · [第 36 条 · 推进职责核对](条文补录2801.lean#L91) · [第 37 条 · 禁止行为](条文补录001.lean#L356) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L39) · [39](河北省乡村环境保护和治理条例.lean#L28) · [第 40 条 · 罚款区间](数值规则.lean#L63) · [第 42 条 · 罚款区间](条文补录001.lean#L373) |
| [河北省乡镇人民代表大会条例](原文/河北省乡镇人民代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2) | 38 | [第 3 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 6 条 · 比例下限](条文补录101.lean#L88) · [第 7 条 · 数量下限](条文补录101.lean#L104) · [第 8 条 · 过半数](条文补录101.lean#L115) · [第 9 条 · 清单职权适用](条文补录2001.lean#L13) · [11](河北省乡镇人民代表大会条例.lean#L11) · [第 12 条 · 决定审批主体](条文补录2201.lean#L25) · [第 13 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 数量上限](条文补录101.lean#L129) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 19 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 20 条 · 清单职责适用](条文补录2001.lean#L27) · [第 21 条 · 清单职责适用](条文补录2001.lean#L41) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [26](河北省乡镇人民代表大会条例.lean#L38) · [第 29 条 · 义务](行为规范001.lean#L394) · [第 31 条 · 立即办理](条文补录1201.lean#L65) · [第 34 条 · 义务](行为规范001.lean#L398) · [第 35 条 · 过半数](条文补录101.lean#L141) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) |
| [河北省人力资源市场条例](原文/河北省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L65) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范003.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范003.lean#L95) · [第 7 条 · 义务](行为规范003.lean#L99) · [第 8 条 · 义务](行为规范003.lean#L103) · [第 9 条 · 义务](行为规范003.lean#L107) · [第 10 条 · 义务](行为规范003.lean#L111) · [第 11 条 · 义务](行为规范003.lean#L115) · [第 12 条 · 义务](行为规范003.lean#L119) · [第 13 条 · 义务](行为规范003.lean#L123) · [第 14 条 · 义务](行为规范003.lean#L127) · [15](河北省人力资源市场条例.lean#L11) · [第 16 条 · 条件许可行为](条文补录901.lean#L77) · [第 17 条 · 义务](行为规范003.lean#L131) · [第 18 条 · 义务](行为规范003.lean#L135) · [第 19 条 · 义务](行为规范003.lean#L139) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 义务](行为规范003.lean#L143) · [第 23 条 · 义务](行为规范003.lean#L147) · [第 25 条 · 义务](行为规范003.lean#L151) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 27 条 · 日数余量](条文补录001.lean#L386) · [第 29 条 · 期限余量](数值规则.lean#L76) · [第 30 条 · 日数余量](条文补录001.lean#L406) · [第 31 条 · 义务](行为规范003.lean#L155) · [第 32 条 · 明示途径核对](条文补录2701.lean#L77) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 35 条 · 如实提供](条文补录1201.lean#L78) · [第 36 条 · 义务与禁止](条文补录601.lean#L79) · [第 37 条 · 规定要求核对](条文补录1401.lean#L52) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 39 条 · 规定要求核对](条文补录1401.lean#L65) · [第 41 条 · 义务](行为规范003.lean#L159) · [第 42 条 · 条件下的两项禁止](条文补录601.lean#L92) · [43](河北省人力资源市场条例.lean#L26) · [第 44 条 · 义务](行为规范003.lean#L163) · [第 45 条 · 禁止行为](条文补录001.lean#L419) · [第 46 条 · 义务](行为规范003.lean#L167) · [第 47 条 · 义务](行为规范003.lean#L171) · [第 48 条 · 义务](行为规范003.lean#L175) · [第 49 条 · 县级以上职责](条文补录701.lean#L274) · [第 50 条 · 主体许可行为](条文补录901.lean#L90) · [第 51 条 · 义务](行为规范003.lean#L179) · [第 52 条 · 义务](行为规范003.lean#L183) · [第 55 条 · 任一情形](条文补录001.lean#L444) · [第 56 条 · 罚款区间](条文补录001.lean#L461) · [第 57 条 · 罚款区间](条文补录001.lean#L474) · [第 58 条 · 罚款区间](条文补录001.lean#L487) · [第 59 条 · 罚款区间](条文补录001.lean#L500) · [第 61 条 · 法律行政法规转致](条文补录1001.lean#L52) |
| [河北省人口与计划生育条例](原文/河北省人口与计划生育条例.md) | [法源](https://wsjk.sjz.gov.cn/columns/2a66b1ea-333e-4ca9-b085-e2e3f1533863/202111/30/68c09ee3-8f2f-4022-b4f8-a18e55d1e49e.html) | 53 | [25](河北省人口与计划生育条例.lean#L16) |
| [河北省人民代表大会代表建议、批评和意见处理办法](原文/河北省人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6) | 40 | [第 4 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 7 条 · 义务](行为规范003.lean#L190) · [第 10 条 · 过半数](条文补录101.lean#L154) · [第 11 条 · 阶段义务](条文补录501.lean#L28) · [第 12 条 · 义务](行为规范003.lean#L194) · [第 13 条 · 办理管理主体](条文补录2201.lean#L38) · [14](河北省人民代表大会代表建议、批评和意见处理办法.lean#L11) · [第 15 条 · 期限余量](数值规则.lean#L89) · [16](河北省人民代表大会代表建议、批评和意见处理办法.lean#L32) · [第 17 条 · 工作日数余量](条文补录001.lean#L513) · [第 18 条 · 义务](行为规范003.lean#L198) · [第 19 条 · 义务](行为规范003.lean#L202) · [第 20 条 · 义务](行为规范003.lean#L206) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 义务](行为规范003.lean#L210) · [第 25 条 · 通知告知要求](条文补录2401.lean#L24) · [第 26 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 义务](行为规范003.lean#L214) · [第 28 条 · 义务](行为规范003.lean#L218) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 32 条 · 加强工作](条文补录1701.lean#L51) · [第 33 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 35 条 · 义务](行为规范003.lean#L222) · [第 36 条 · 可选组织及规划](条文补录3101.lean#L54) |
| [河北省人民代表大会常务委员会人事任免办法](原文/河北省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a) | 31 | [7](河北省人民代表大会常务委员会人事任免办法.lean#L11) · [12](河北省人民代表大会常务委员会人事任免办法.lean#L32) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 主体许可行为](条文补录901.lean#L103) · [15](河北省人民代表大会常务委员会人事任免办法.lean#L60) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [17](河北省人民代表大会常务委员会人事任免办法.lean#L78) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 19 条 · 条件许可行为](条文补录901.lean#L116) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 22 条 · 决定审批主体](条文补录2201.lean#L51) · [第 23 条 · 全体过半数核对](条文补录3601.lean#L28) · [第 25 条 · 办理管理主体](条文补录2201.lean#L64) · [第 27 条 · 组织实施主体](条文补录2201.lean#L77) · [第 28 条 · 及时办理](条文补录1201.lean#L91) · [第 29 条 · 办理管理主体](条文补录2201.lean#L90) |
| [河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定](原文/河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08) | 25 | [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 办理程度核对](条文补录2501.lean#L104) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L194) · [8](河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L405) · [第 11 条 · 义务](行为规范001.lean#L409) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L90) · [14](河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.lean#L27) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 18 条 · 层级履行核对](条文补录4701.lean#L58) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 并列公开核对](条文补录2301.lean#L68) · [第 21 条 · 义务](行为规范001.lean#L413) |
| [河北省人民代表大会常务委员会关于加强扬尘污染防治的决定](原文/河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de) | 32 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 分项义务](条文补录301.lean#L82) · [5](河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.lean#L11) · [第 6 条 · 义务](行为规范003.lean#L229) · [第 7 条 · 并列四项任务](条文补录1101.lean#L65) · [第 8 条 · 并列四项任务](条文补录1101.lean#L78) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 10 条 · 并列三项任务](条文补录1101.lean#L91) · [第 11 条 · 并列行为核对](条文补录2301.lean#L82) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 并列行为核对](条文补录2301.lean#L96) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [17](河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.lean#L39) · [第 18 条 · 清单义务适用](条文补录2001.lean#L69) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 20 条 · 义务](行为规范003.lean#L233) · [第 21 条 · 主体许可行为](条文补录901.lean#L129) · [第 22 条 · 义务](行为规范003.lean#L237) · [第 23 条 · 义务](行为规范003.lean#L241) · [第 24 条 · 分句条件义务](条文补录601.lean#L157) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 罚款区间](条文补录001.lean#L526) · [第 28 条 · 罚款区间](条文补录001.lean#L539) · [第 29 条 · 罚款区间](条文补录001.lean#L552) · [第 30 条 · 罚款区间](数值规则.lean#L103) · [第 31 条 · 任一情形](条文补录001.lean#L568) |
| [河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定](原文/河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095) | 30 | [第 2 条 · 义务](行为规范003.lean#L248) · [第 5 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 6 条 · 义务](行为规范003.lean#L252) · [7](河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.lean#L11) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 9 条 · 义务](行为规范003.lean#L256) · [第 10 条 · 期限余量](数值规则.lean#L116) · [11](河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.lean#L35) · [第 12 条 · 义务](行为规范003.lean#L260) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 15 条 · 条件义务](条文补录401.lean#L106) · [第 16 条 · 义务](行为规范003.lean#L264) · [第 17 条 · 义务](行为规范003.lean#L268) · [第 18 条 · 义务](行为规范003.lean#L272) · [第 19 条 · 义务](行为规范003.lean#L276) · [第 20 条 · 义务](行为规范003.lean#L280) · [第 23 条 · 加强工作](条文补录1701.lean#L64) · [第 24 条 · 义务](行为规范003.lean#L284) · [第 25 条 · 义务](行为规范003.lean#L288) · [第 27 条 · 义务](行为规范003.lean#L292) · [第 29 条 · 制定编制主体](条文补录2201.lean#L103) |
| [河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定](原文/河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c) | 19 | [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [4](河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.lean#L11) · [第 5 条 · 标准规范核对](条文补录1401.lean#L91) · [第 6 条 · 罚款区间](数值规则.lean#L131) · [第 7 条 · 罚款区间](条文补录001.lean#L584) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 并列义务](条文补录401.lean#L132) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 11 条 · 可选办理方式](条文补录3101.lean#L82) · [第 12 条 · 义务](行为规范003.lean#L299) · [13](河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.lean#L33) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 明示途径核对](条文补录2701.lean#L103) · [第 16 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 17 条 · 法律行政法规转致](条文补录1001.lean#L91) |
| [河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定](原文/河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L104) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范003.lean#L306) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 7 条 · 义务](行为规范003.lean#L310) · [第 8 条 · 义务](行为规范003.lean#L314) · [第 9 条 · 义务](行为规范003.lean#L318) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 并列两项任务](条文补录1101.lean#L104) · [第 12 条 · 并列三项任务](条文补录1101.lean#L117) · [第 13 条 · 义务](行为规范003.lean#L322) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 16 条 · 义务](行为规范003.lean#L326) · [第 17 条 · 义务](行为规范003.lean#L330) · [第 18 条 · 义务](行为规范003.lean#L334) · [第 19 条 · 义务](行为规范003.lean#L338) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 21 条 · 义务](行为规范003.lean#L342) · [第 22 条 · 鼓励事项](条文补录1501.lean#L138) · [第 23 条 · 并列四项任务](条文补录1101.lean#L130) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 25 条 · 义务](行为规范003.lean#L346) · [第 26 条 · 县级以上职责](条文补录701.lean#L287) · [第 27 条 · 及时办理](条文补录1201.lean#L104) · [第 28 条 · 县级以上职责](条文补录701.lean#L300) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L54) · [30](河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.lean#L11) · [31](河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.lean#L34) · [第 32 条 · 罚款区间](条文补录001.lean#L600) · [第 33 条 · 罚款区间](数值规则.lean#L146) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 37 条 · 施行日](条文补录001.lean#L613) |
| [河北省人民代表大会常务委员会关于提高地方立法质量的若干规定](原文/河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4) | 27 | [第 3 条 · 附件内容核对](条文补录3001.lean#L38) · [第 4 条 · 及时办理](条文补录1201.lean#L117) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 8 条 · 办理管理主体](条文补录2201.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L420) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [13](河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.lean#L11) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 16 条 · 并列两项任务](条文补录1101.lean#L143) · [第 17 条 · 邀请职责核对](条文补录2801.lean#L130) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 组织职责核对](条文补录2801.lean#L143) · [第 20 条 · 事后履责分支核对](条文补录3701.lean#L54) · [22](河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.lean#L31) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 加强工作](条文补录1701.lean#L90) · [第 25 条 · 加强工作](条文补录1701.lean#L103) |
| [河北省人民代表大会常务委员会关于监督司法机关工作的规定](原文/河北省人民代表大会常务委员会关于监督司法机关工作的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793) | 28 | [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 可选办理方式](条文补录3101.lean#L96) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L183) · [8](河北省人民代表大会常务委员会关于监督司法机关工作的规定.lean#L11) · [9](河北省人民代表大会常务委员会关于监督司法机关工作的规定.lean#L29) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 15 条 · 报告报送要求](条文补录2401.lean#L37) · [第 16 条 · 主体许可行为](条文补录901.lean#L142) · [第 17 条 · 并列行为核对](条文补录2301.lean#L110) · [第 19 条 · 期限余量](数值规则.lean#L159) · [第 20 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 27 条 · 制定编制主体](条文补录2201.lean#L129) |
| [河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法](原文/河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817486e57dc) | 6 | [第 1 条 · 义务](行为规范001.lean#L427) · [2](河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.lean#L11) · [3](河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.lean#L25) |
| [河北省人民代表大会常务委员会组成人员守则](原文/河北省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881) | 20 | [第 3 条 · 义务](行为规范001.lean#L434) · [第 4 条 · 义务](行为规范001.lean#L438) · [第 5 条 · 义务](行为规范001.lean#L442) · [第 6 条 · 义务](行为规范001.lean#L446) · [第 9 条 · 义务](行为规范001.lean#L450) · [第 10 条 · 义务](行为规范001.lean#L454) · [第 11 条 · 义务](行为规范001.lean#L458) · [13](河北省人民代表大会常务委员会组成人员守则.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L462) · [第 15 条 · 义务](行为规范001.lean#L466) · [第 17 条 · 义务](行为规范001.lean#L470) · [19](河北省人民代表大会常务委员会组成人员守则.lean#L28) |
| [河北省人民代表大会常务委员会讨论决定重大事项的规定](原文/河北省人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44) | 21 | [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 8 条 · 决定审批主体](条文补录2201.lean#L142) · [第 9 条 · 明确事项核对](条文补录3001.lean#L51) · [10](河北省人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 13 条 · 公示公开要求](条文补录2401.lean#L50) · [第 14 条 · 及时办理](条文补录1201.lean#L130) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L82) · [17](河北省人民代表大会常务委员会讨论决定重大事项的规定.lean#L44) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L129) · [第 20 条 · 条件许可行为](条文补录901.lean#L155) · [第 21 条 · 施行日](条文补录001.lean#L626) |
| [河北省人民代表大会常务委员会议事规则](原文/河北省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a) | 47 | [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 7 条 · 过半数](条文补录101.lean#L167) · [第 8 条 · 及时办理](条文补录1201.lean#L143) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [11](河北省人民代表大会常务委员会议事规则.lean#L11) · [第 12 条 · 事前履责分支核对](条文补录3701.lean#L96) · [第 13 条 · 条件许可行为](条文补录901.lean#L168) · [第 14 条 · 条件许可行为](条文补录901.lean#L181) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L110) · [18](河北省人民代表大会常务委员会议事规则.lean#L33) · [第 19 条 · 决定审批主体](条文补录2201.lean#L155) · [第 20 条 · 决定审批主体](条文补录2201.lean#L168) · [第 22 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 28 条 · 决定审批主体](条文补录2201.lean#L181) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 35 条 · 阶段义务](条文补录501.lean#L54) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 37 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 38 条 · 行使条件与完整事项](条文补录2101.lean#L155) · [第 40 条 · 可选决策程序](条文补录3101.lean#L180) · [第 42 条 · 过半数](条文补录101.lean#L181) · [第 43 条 · 期限余量](数值规则.lean#L176) · [第 44 条 · 日数余量](条文补录001.lean#L639) · [第 45 条 · 工作日数余量](条文补录001.lean#L652) |
| [河北省人民代表大会议事规则](原文/河北省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309) | 70 | [第 5 条 · 决定审批主体](条文补录2201.lean#L194) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 7 条 · 比例下限](条文补录101.lean#L195) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 12 条 · 过半数](条文补录101.lean#L208) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 15 条 · 过半数](条文补录101.lean#L223) · [第 17 条 · 分句条件义务](条文补录601.lean#L209) · [第 18 条 · 过半数](条文补录101.lean#L238) · [第 19 条 · 报告报送要求](条文补录2401.lean#L63) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 22 条 · 义务](行为规范001.lean#L477) · [第 23 条 · 条件义务](条文补录401.lean#L145) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 26 条 · 决定审批主体](条文补录2201.lean#L207) · [第 27 条 · 办理程度核对](条文补录2501.lean#L117) · [第 29 条 · 分句条件义务](条文补录601.lean#L222) · [第 30 条 · 并列行为核对](条文补录2301.lean#L124) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 32 条 · 及时办理](条文补录1201.lean#L156) · [第 33 条 · 数量下限](条文补录101.lean#L252) · [第 34 条 · 主体许可行为](条文补录901.lean#L194) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 38 条 · 加强工作](条文补录1701.lean#L116) · [第 39 条 · 并列行为核对](条文补录2301.lean#L138) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L169) · [第 41 条 · 及时办理](条文补录1201.lean#L169) · [第 44 条 · 数量下限](条文补录101.lean#L264) · [第 45 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 48 条 · 制定编制主体](条文补录2201.lean#L220) · [第 50 条 · 登记备案要求](条文补录2401.lean#L76) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 54 条 · 通知告知要求](条文补录2401.lean#L89) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [57](河北省人民代表大会议事规则.lean#L11) · [第 58 条 · 主体许可行为](条文补录901.lean#L207) · [第 59 条 · 条件义务](条文补录401.lean#L158) · [第 60 条 · 报告报送要求](条文补录2401.lean#L102) · [62](河北省人民代表大会议事规则.lean#L38) · [第 64 条 · 过半数](条文补录101.lean#L278) · [第 67 条 · 公告发布主体](条文补录2201.lean#L233) · [第 68 条 · 及时办理](条文补录1201.lean#L182) · [第 69 条 · 办理管理主体](条文补录2201.lean#L246) |
| [河北省人民防空工程维护与使用管理条例](原文/河北省人民防空工程维护与使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611) | 27 | [第 3 条 · 地域和事项](条文补录301.lean#L120) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [7](河北省人民防空工程维护与使用管理条例.lean#L11) · [第 8 条 · 义务](行为规范003.lean#L353) · [第 9 条 · 期限余量](数值规则.lean#L189) · [第 10 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 分句条件义务](条文补录601.lean#L235) · [第 19 条 · 义务](行为规范003.lean#L357) · [第 20 条 · 阶段义务](条文补录501.lean#L67) · [22](河北省人民防空工程维护与使用管理条例.lean#L46) · [第 24 条 · 罚款上限](条文补录101.lean#L293) |
| [河北省价格监督检查条例](原文/河北省价格监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 义务](行为规范003.lean#L364) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [6](河北省价格监督检查条例.lean#L11) · [第 8 条 · 办理程度核对](条文补录2501.lean#L130) · [第 9 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 10 条 · 禁止行为](条文补录001.lean#L665) · [第 11 条 · 禁止行为](条文补录001.lean#L686) · [第 12 条 · 禁止行为](条文补录001.lean#L710) · [第 13 条 · 禁止行为](条文补录001.lean#L729) · [第 14 条 · 并列两项任务](条文补录1101.lean#L156) · [第 15 条 · 义务](行为规范003.lean#L368) · [第 16 条 · 义务](行为规范003.lean#L372) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L246) · [第 18 条 · 逐项职权核对](条文补录4301.lean#L76) · [19](河北省价格监督检查条例.lean#L44) · [第 20 条 · 任一情形](条文补录001.lean#L750) · [第 21 条 · 数量下限](条文补录101.lean#L310) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 24 条 · 阶段义务](条文补录501.lean#L80) · [第 25 条 · 罚款区间](数值规则.lean#L203) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) |
| [河北省企业民主管理条例](原文/河北省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7) | 55 | [第 2 条 · 义务](行为规范003.lean#L379) · [第 5 条 · 阶段义务](条文补录501.lean#L93) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 7 条 · 县级以上职责](条文补录701.lean#L313) · [第 9 条 · 义务](行为规范003.lean#L383) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 17 条 · 清单义务适用](条文补录2001.lean#L97) · [第 18 条 · 清单义务适用](条文补录2001.lean#L111) · [第 19 条 · 阶段义务](条文补录501.lean#L106) · [第 20 条 · 分项义务](条文补录301.lean#L152) · [第 21 条 · 比例下限](条文补录101.lean#L327) · [22](河北省企业民主管理条例.lean#L11) · [第 23 条 · 过半数](条文补录101.lean#L343) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 25 条 · 数量下限](条文补录101.lean#L356) · [第 26 条 · 比例上限](条文补录101.lean#L368) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 听取职责核对](条文补录2801.lean#L182) · [第 29 条 · 义务](行为规范003.lean#L387) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 32 条 · 义务](行为规范003.lean#L391) · [第 33 条 · 主体许可行为](条文补录901.lean#L220) · [第 34 条 · 主体许可行为](条文补录901.lean#L233) · [第 35 条 · 义务](行为规范003.lean#L395) · [第 36 条 · 过半数](条文补录101.lean#L383) · [第 38 条 · 组织职责核对](条文补录2801.lean#L195) · [第 39 条 · 公示公开要求](条文补录2401.lean#L115) · [第 40 条 · 期限余量](数值规则.lean#L216) · [41](河北省企业民主管理条例.lean#L26) · [第 42 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 43 条 · 义务](行为规范003.lean#L399) · [第 44 条 · 义务](行为规范003.lean#L403) · [第 45 条 · 义务](行为规范003.lean#L407) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 48 条 · 周期办理](条文补录1201.lean#L195) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 51 条 · 条件义务](条文补录401.lean#L184) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L156) |
| [河北省企业职工职业技能竞赛促进条例](原文/河北省企业职工职业技能竞赛促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1) | 20 | [第 4 条 · 县级以上职责](条文补录701.lean#L326) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L251) · [7](河北省企业职工职业技能竞赛促进条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 9 条 · 义务](行为规范001.lean#L484) · [第 10 条 · 联合办理义务核对](条文补录4401.lean#L28) · [第 11 条 · 规定要求核对](条文补录1401.lean#L130) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 14 条 · 会同办理](条文补录1201.lean#L208) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L156) · [19](河北省企业职工职业技能竞赛促进条例.lean#L60) |
| [河北省企业集体协商条例](原文/河北省企业集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L171) · [第 3 条 · 义务](行为规范003.lean#L414) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 6 条 · 义务](行为规范003.lean#L418) · [第 7 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 9 条 · 义务](行为规范003.lean#L422) · [第 10 条 · 工作日数余量](条文补录001.lean#L771) · [第 11 条 · 并列行为核对](条文补录2301.lean#L152) · [第 13 条 · 分项义务](条文补录301.lean#L187) · [第 15 条 · 可选办理方式](条文补录3101.lean#L236) · [第 18 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 24 条 · 日数余量](条文补录001.lean#L787) · [第 25 条 · 期限余量](数值规则.lean#L229) · [第 26 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 27 条 · 如实提供](条文补录1201.lean#L221) · [第 28 条 · 数量上限](条文补录101.lean#L396) · [29](河北省企业集体协商条例.lean#L11) · [第 30 条 · 日数余量](条文补录001.lean#L800) · [31](河北省企业集体协商条例.lean#L30) · [第 32 条 · 列举情形之一](条文补录301.lean#L208) · [第 33 条 · 分项禁止](条文补录301.lean#L229) · [第 35 条 · 决定审批主体](条文补录2201.lean#L259) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L152) · [第 38 条 · 日数余量](条文补录001.lean#L820) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 40 条 · 义务](行为规范003.lean#L426) · [第 41 条 · 义务](行为规范003.lean#L430) · [第 42 条 · 周期办理](条文补录1201.lean#L234) · [第 43 条 · 逐年办理](条文补录1201.lean#L247) · [第 44 条 · 日数余量](条文补录001.lean#L835) · [第 45 条 · 可选申请及提议](条文补录3101.lean#L250) · [第 47 条 · 罚款区间](条文补录001.lean#L850) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L169) |
| [河北省优化营商环境条例](原文/河北省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5) | 68 | [第 2 条 · 地域和事项](条文补录301.lean#L249) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [4](河北省优化营商环境条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L491) · [第 6 条 · 县级以上职责](条文补录701.lean#L339) · [第 8 条 · 义务](行为规范001.lean#L495) · [第 9 条 · 义务](行为规范001.lean#L499) · [第 10 条 · 义务](行为规范001.lean#L503) · [第 12 条 · 会同办理](条文补录1201.lean#L260) · [第 13 条 · 义务](行为规范001.lean#L507) · [第 14 条 · 义务](行为规范001.lean#L511) · [第 15 条 · 义务](行为规范001.lean#L515) · [第 16 条 · 数量上限](条文补录101.lean#L408) · [第 17 条 · 义务](行为规范001.lean#L519) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 21 条 · 县级以上职责](条文补录701.lean#L352) · [第 22 条 · 义务](行为规范001.lean#L523) · [第 23 条 · 义务](行为规范001.lean#L527) · [第 24 条 · 义务](行为规范001.lean#L531) · [第 26 条 · 县级以上职责](条文补录701.lean#L365) · [第 27 条 · 义务](行为规范001.lean#L535) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 30 条 · 义务](行为规范001.lean#L539) · [第 31 条 · 义务](行为规范001.lean#L543) · [33](河北省优化营商环境条例.lean#L31) · [第 34 条 · 县级以上职责](条文补录701.lean#L378) · [第 35 条 · 义务](行为规范001.lean#L547) · [第 36 条 · 社会公开](条文补录1201.lean#L273) · [第 37 条 · 义务](行为规范001.lean#L551) · [第 38 条 · 义务](行为规范001.lean#L555) · [第 39 条 · 分项禁止](条文补录301.lean#L266) · [第 40 条 · 义务](行为规范001.lean#L559) · [第 41 条 · 义务](行为规范001.lean#L563) · [第 42 条 · 义务](行为规范001.lean#L567) · [第 43 条 · 阶段义务](条文补录501.lean#L132) · [第 44 条 · 义务](行为规范001.lean#L571) · [第 45 条 · 义务](行为规范001.lean#L575) · [第 47 条 · 条件义务](条文补录401.lean#L197) · [第 48 条 · 各级职责](条文补录701.lean#L391) · [第 49 条 · 义务](行为规范001.lean#L579) · [第 50 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 53 条 · 义务](行为规范001.lean#L583) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 56 条 · 义务](行为规范001.lean#L587) · [第 57 条 · 义务](行为规范001.lean#L591) · [第 58 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 59 条 · 义务](行为规范001.lean#L595) · [第 60 条 · 义务](行为规范001.lean#L599) · [第 61 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 62 条 · 义务](行为规范001.lean#L603) · [第 63 条 · 义务](行为规范001.lean#L607) |
| [河北省优化行政审批条例](原文/河北省优化行政审批条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L290) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 义务](行为规范003.lean#L437) · [第 5 条 · 层级职责核对](条文补录4701.lean#L73) · [第 7 条 · 并列三项任务](条文补录1101.lean#L169) · [第 8 条 · 义务](行为规范003.lean#L441) · [第 9 条 · 义务](行为规范003.lean#L445) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 11 条 · 并列两项任务](条文补录1101.lean#L182) · [第 12 条 · 义务](行为规范003.lean#L449) · [第 16 条 · 义务](行为规范003.lean#L453) · [第 18 条 · 期限余量](数值规则.lean#L242) · [第 20 条 · 及时办理](条文补录1201.lean#L286) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 24 条 · 义务](行为规范003.lean#L457) · [第 25 条 · 并列时效核对](条文补录2301.lean#L166) · [第 26 条 · 组织活动](条文补录1701.lean#L129) · [27](河北省优化行政审批条例.lean#L11) · [第 29 条 · 并列两项任务](条文补录1101.lean#L195) · [第 30 条 · 组织实施主体](条文补录2201.lean#L272) · [第 31 条 · 义务](行为规范003.lean#L461) · [第 34 条 · 各级职责](条文补录701.lean#L404) · [第 37 条 · 义务](行为规范003.lean#L465) · [第 38 条 · 义务](行为规范003.lean#L469) · [44](河北省优化行政审批条例.lean#L31) · [第 47 条 · 及时办理](条文补录1201.lean#L299) · [第 48 条 · 义务](行为规范003.lean#L473) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 50 条 · 并列两项任务](条文补录1101.lean#L208) · [第 51 条 · 许可条件与方式](条文补录2101.lean#L285) · [第 52 条 · 会同办理](条文补录1201.lean#L312) · [第 53 条 · 主体权利行使](条文补录901.lean#L246) · [第 54 条 · 任一情形](条文补录001.lean#L871) · [第 56 条 · 责任转致核对](条文补录3301.lean#L12) · [第 58 条 · 施行日](条文补录001.lean#L890) |
| [河北省体育设施管理条例](原文/河北省体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6) | 29 | [第 4 条 · 义务](行为规范001.lean#L614) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L618) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 并列原则核对](条文补录1401.lean#L169) · [第 9 条 · 义务](行为规范001.lean#L622) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L264) · [11](河北省体育设施管理条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L626) · [第 13 条 · 义务](行为规范001.lean#L630) · [第 15 条 · 分项义务](条文补录301.lean#L306) · [17](河北省体育设施管理条例.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L634) · [第 19 条 · 禁止](行为规范001.lean#L638) · [第 21 条 · 决定审批主体](条文补录2201.lean#L285) · [第 22 条 · 义务](行为规范001.lean#L642) · [第 23 条 · 各级职责](条文补录701.lean#L417) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L106) |
| [河北省供热用热管理规定](原文/河北省供热用热管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L327) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范003.lean#L480) · [第 7 条 · 并列三项任务](条文补录1101.lean#L221) · [第 8 条 · 分句条件义务](条文补录601.lean#L261) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 义务](行为规范003.lean#L484) · [第 12 条 · 义务与禁止](条文补录601.lean#L274) · [第 13 条 · 义务](行为规范003.lean#L488) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 禁止](行为规范003.lean#L492) · [第 17 条 · 县级以上职责](条文补录701.lean#L430) · [第 18 条 · 条件义务](条文补录401.lean#L236) · [19](河北省供热用热管理规定.lean#L11) · [第 20 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 21 条 · 义务](行为规范003.lean#L496) · [第 22 条 · 及时办理](条文补录1201.lean#L325) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [24](河北省供热用热管理规定.lean#L29) · [第 25 条 · 义务](行为规范003.lean#L500) · [第 26 条 · 义务](行为规范003.lean#L504) · [第 27 条 · 义务](行为规范003.lean#L508) · [第 28 条 · 义务](行为规范003.lean#L512) · [第 29 条 · 县级以上职责](条文补录701.lean#L443) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 31 条 · 罚款区间](数值规则.lean#L256) · [第 32 条 · 罚款区间](条文补录001.lean#L903) |
| [河北省促进企业技术创新条例](原文/河北省促进企业技术创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L344) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 7 条 · 义务](行为规范003.lean#L519) · [第 8 条 · 义务](行为规范003.lean#L523) · [第 9 条 · 义务](行为规范003.lean#L527) · [第 10 条 · 并列两项任务](条文补录1101.lean#L234) · [第 11 条 · 许可条件与方式](条文补录2101.lean#L298) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 13 条 · 主体许可行为](条文补录901.lean#L259) · [14](河北省促进企业技术创新条例.lean#L11) · [第 15 条 · 义务](行为规范003.lean#L531) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 17 条 · 县级以上职责](条文补录701.lean#L456) · [第 18 条 · 可选办理方式](条文补录3101.lean#L278) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [21](河北省促进企业技术创新条例.lean#L29) · [第 22 条 · 鼓励事项](条文补录1501.lean#L180) · [第 23 条 · 义务](行为规范003.lean#L535) · [第 25 条 · 义务](行为规范003.lean#L539) · [第 27 条 · 义务](行为规范003.lean#L543) · [第 28 条 · 义务](行为规范003.lean#L547) · [第 29 条 · 义务](行为规范003.lean#L551) · [第 30 条 · 并列六项任务](条文补录1101.lean#L247) · [第 31 条 · 义务](行为规范003.lean#L555) · [第 32 条 · 义务](行为规范003.lean#L559) · [第 33 条 · 义务](行为规范003.lean#L563) · [第 34 条 · 义务](行为规范003.lean#L567) · [第 35 条 · 鼓励事项](条文补录1501.lean#L194) · [第 36 条 · 义务](行为规范003.lean#L571) · [第 37 条 · 可选办理方式](条文补录3101.lean#L292) · [第 38 条 · 义务](行为规范003.lean#L575) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 43 条 · 条件义务](条文补录401.lean#L249) · [第 44 条 · 施行日](条文补录001.lean#L921) |
| [河北省促进散装水泥发展条例](原文/河北省促进散装水泥发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 5 条 · 并列原则核对](条文补录1401.lean#L195) · [第 6 条 · 义务](行为规范003.lean#L582) · [第 7 条 · 义务](行为规范003.lean#L586) · [第 8 条 · 义务](行为规范003.lean#L590) · [第 9 条 · 义务](行为规范003.lean#L594) · [第 10 条 · 义务](行为规范003.lean#L598) · [第 11 条 · 义务](行为规范003.lean#L602) · [第 12 条 · 可选办理方式](条文补录3101.lean#L306) · [第 13 条 · 条件义务](条文补录401.lean#L262) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 17 条 · 义务](行为规范003.lean#L606) · [第 18 条 · 义务](行为规范003.lean#L610) · [第 19 条 · 期限余量](数值规则.lean#L269) · [20](河北省促进散装水泥发展条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 22 条 · 县级以上职责](条文补录701.lean#L469) · [第 23 条 · 任一情形](条文补录001.lean#L934) · [24](河北省促进散装水泥发展条例.lean#L30) · [第 26 条 · 规定要求核对](条文补录1401.lean#L208) · [第 27 条 · 加强工作](条文补录1701.lean#L142) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 30 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 31 条 · 比例下限](条文补录101.lean#L420) · [第 32 条 · 罚款区间](条文补录001.lean#L953) |
| [河北省促进科技成果转化条例](原文/河北省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded) | 56 | [第 2 条 · 地域和事项](条文补录301.lean#L377) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 7 条 · 义务](行为规范003.lean#L617) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 11 条 · 义务](行为规范003.lean#L621) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 15 条 · 义务](行为规范003.lean#L625) · [第 16 条 · 义务](行为规范003.lean#L629) · [第 17 条 · 义务](行为规范003.lean#L633) · [第 20 条 · 义务](行为规范003.lean#L637) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 24 条 · 条件义务](条文补录401.lean#L275) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 27 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 28 条 · 义务](行为规范003.lean#L641) · [第 29 条 · 并列行为核对](条文补录2301.lean#L180) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 31 条 · 义务](行为规范003.lean#L645) · [第 32 条 · 义务](行为规范003.lean#L649) · [第 33 条 · 义务](行为规范003.lean#L653) · [第 36 条 · 义务](行为规范003.lean#L657) · [37](河北省促进科技成果转化条例.lean#L11) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 46 条 · 比例下限](条文补录101.lean#L433) · [第 48 条 · 比例上限](条文补录101.lean#L447) · [第 50 条 · 期限余量](数值规则.lean#L282) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [53](河北省促进科技成果转化条例.lean#L26) · [第 54 条 · 倍数罚款](条文补录101.lean#L460) · [第 55 条 · 倍数罚款](条文补录101.lean#L474) |
| [河北省促进绿色建筑发展条例](原文/河北省促进绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L393) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 义务](行为规范003.lean#L664) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范003.lean#L668) · [第 7 条 · 义务](行为规范003.lean#L672) · [第 8 条 · 会同办理](条文补录1201.lean#L338) · [第 9 条 · 义务](行为规范003.lean#L676) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L311) · [第 11 条 · 义务](行为规范003.lean#L680) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 13 条 · 阶段义务](条文补录501.lean#L145) · [第 14 条 · 分句条件义务](条文补录601.lean#L313) · [第 15 条 · 义务](行为规范003.lean#L684) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 17 条 · 阶段义务](条文补录501.lean#L158) · [18](河北省促进绿色建筑发展条例.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L410) · [20](河北省促进绿色建筑发展条例.lean#L25) · [第 21 条 · 义务](行为规范003.lean#L688) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 23 条 · 义务](行为规范003.lean#L692) · [第 24 条 · 义务](行为规范003.lean#L696) · [第 25 条 · 义务](行为规范003.lean#L700) · [第 26 条 · 义务](行为规范003.lean#L704) · [第 27 条 · 并列三项任务](条文补录1101.lean#L260) · [第 28 条 · 义务](行为规范003.lean#L708) · [第 29 条 · 鼓励事项](条文补录1501.lean#L208) · [第 30 条 · 标准规范核对](条文补录1401.lean#L234) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 35 条 · 罚款区间](条文补录001.lean#L966) · [第 36 条 · 任一情形](条文补录001.lean#L979) · [第 37 条 · 责令事项核对](条文补录2601.lean#L26) · [第 38 条 · 罚款区间](数值规则.lean#L296) · [第 39 条 · 罚款区间](条文补录001.lean#L994) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L208) |
| [河北省保护公民举报权利条例](原文/河北省保护公民举报权利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1) | 17 | [第 3 条 · 及时办理](条文补录1201.lean#L351) · [第 5 条 · 主体许可行为](条文补录901.lean#L272) · [6](河北省保护公民举报权利条例.lean#L11) · [第 7 条 · 分句条件义务](条文补录601.lean#L326) · [8](河北省保护公民举报权利条例.lean#L33) · [第 9 条 · 司法机关追究分支](条文补录1001.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L288) · [第 11 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 12 条 · 禁止](行为规范001.lean#L649) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L364) |
| [河北省信息化条例](原文/河北省信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23) | 62 | [第 2 条 · 地域及另有规定](条文补录301.lean#L429) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 义务](行为规范003.lean#L715) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 6 条 · 义务](行为规范003.lean#L719) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 9 条 · 规划方案核对](条文补录1401.lean#L260) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 11 条 · 分句条件义务](条文补录601.lean#L339) · [第 12 条 · 义务](行为规范003.lean#L723) · [第 13 条 · 县级以上职责](条文补录701.lean#L482) · [第 14 条 · 义务](行为规范003.lean#L727) · [第 16 条 · 并列行为核对](条文补录2301.lean#L194) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 19 条 · 义务](行为规范003.lean#L731) · [第 20 条 · 义务](行为规范003.lean#L735) · [第 21 条 · 县级以上职责](条文补录701.lean#L495) · [第 22 条 · 义务](行为规范003.lean#L739) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 24 条 · 义务](行为规范003.lean#L743) · [25](河北省信息化条例.lean#L11) · [第 26 条 · 县级以上职责](条文补录701.lean#L508) · [第 27 条 · 义务](行为规范003.lean#L747) · [第 29 条 · 层级履行核对](条文补录4701.lean#L103) · [第 30 条 · 并列原则核对](条文补录1401.lean#L273) · [第 31 条 · 并列原则核对](条文补录1401.lean#L286) · [第 32 条 · 义务](行为规范003.lean#L751) · [第 33 条 · 义务](行为规范003.lean#L755) · [第 34 条 · 阶段义务](条文补录501.lean#L171) · [第 35 条 · 义务](行为规范003.lean#L759) · [第 36 条 · 义务](行为规范003.lean#L763) · [第 37 条 · 义务](行为规范003.lean#L767) · [第 38 条 · 并列两项任务](条文补录1101.lean#L273) · [39](河北省信息化条例.lean#L28) · [第 40 条 · 义务](行为规范003.lean#L771) · [第 41 条 · 县级以上职责](条文补录701.lean#L521) · [第 42 条 · 并列三项任务](条文补录1101.lean#L286) · [第 44 条 · 会同办理](条文补录1201.lean#L377) · [第 51 条 · 条件权利行使](条文补录901.lean#L285) · [第 54 条 · 禁止行为](条文补录001.lean#L1007) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 58 条 · 罚款区间](数值规则.lean#L309) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 60 条 · 责任转致核对](条文补录3301.lean#L26) · [第 62 条 · 施行日](条文补录001.lean#L1026) |
| [河北省先进制造业发展促进条例](原文/河北省先进制造业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L448) · [第 4 条 · 义务](行为规范003.lean#L778) · [第 6 条 · 义务](行为规范003.lean#L782) · [第 7 条 · 义务](行为规范003.lean#L786) · [8](河北省先进制造业发展促进条例.lean#L11) · [第 9 条 · 周期办理](条文补录1201.lean#L390) · [第 12 条 · 义务](行为规范003.lean#L790) · [第 13 条 · 义务](行为规范003.lean#L794) · [第 14 条 · 义务](行为规范003.lean#L798) · [第 15 条 · 义务](行为规范003.lean#L802) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 17 条 · 义务](行为规范003.lean#L806) · [第 18 条 · 义务](行为规范003.lean#L810) · [第 19 条 · 义务](行为规范003.lean#L814) · [第 20 条 · 义务](行为规范003.lean#L818) · [第 22 条 · 并列四项任务](条文补录1101.lean#L299) · [第 23 条 · 义务](行为规范003.lean#L822) · [第 24 条 · 并列五项任务](条文补录1101.lean#L312) · [第 26 条 · 义务](行为规范003.lean#L826) · [第 27 条 · 义务](行为规范003.lean#L830) · [第 28 条 · 并列两项任务](条文补录1101.lean#L325) · [第 29 条 · 义务](行为规范003.lean#L834) · [第 30 条 · 县级以上职责](条文补录701.lean#L534) · [第 31 条 · 鼓励事项](条文补录1501.lean#L236) · [第 32 条 · 义务](行为规范003.lean#L838) · [第 33 条 · 县级以上职责](条文补录701.lean#L547) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 35 条 · 义务](行为规范003.lean#L842) · [第 36 条 · 县级以上职责](条文补录701.lean#L560) · [第 38 条 · 义务](行为规范003.lean#L846) · [第 39 条 · 义务](行为规范003.lean#L850) · [第 40 条 · 义务](行为规范003.lean#L854) · [第 41 条 · 义务](行为规范003.lean#L858) · [第 42 条 · 义务](行为规范003.lean#L862) · [第 43 条 · 义务](行为规范003.lean#L866) · [第 44 条 · 义务](行为规范003.lean#L870) · [第 45 条 · 条件义务](条文补录401.lean#L301) · [第 46 条 · 义务](行为规范003.lean#L874) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 49 条 · 义务](行为规范003.lean#L878) · [第 50 条 · 县级以上职责](条文补录701.lean#L573) · [第 51 条 · 义务](行为规范003.lean#L882) · [第 52 条 · 义务](行为规范003.lean#L886) · [第 53 条 · 义务](行为规范003.lean#L890) · [第 54 条 · 义务](行为规范003.lean#L894) · [第 55 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 56 条 · 义务](行为规范003.lean#L898) · [第 57 条 · 并列两项任务](条文补录1101.lean#L338) · [58](河北省先进制造业发展促进条例.lean#L26) · [第 60 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 61 条 · 法律行政法规转致](条文补录1001.lean#L299) · [第 62 条 · 施行日](条文补录001.lean#L1039) |
| [河北省全民健身条例](原文/河北省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18) | 55 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 各级职责](条文补录701.lean#L586) · [第 5 条 · 义务](行为规范003.lean#L905) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范003.lean#L909) · [第 8 条 · 义务](行为规范003.lean#L913) · [第 9 条 · 义务](行为规范003.lean#L917) · [第 10 条 · 义务](行为规范003.lean#L921) · [第 11 条 · 义务](行为规范003.lean#L925) · [第 12 条 · 义务](行为规范003.lean#L929) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 14 条 · 义务](行为规范003.lean#L933) · [第 15 条 · 两项禁止](条文补录601.lean#L352) · [第 18 条 · 县级以上职责](条文补录701.lean#L599) · [第 19 条 · 义务](行为规范003.lean#L937) · [第 20 条 · 义务](行为规范003.lean#L941) · [第 21 条 · 义务](行为规范003.lean#L945) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 24 条 · 义务](行为规范003.lean#L949) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 26 条 · 义务](行为规范003.lean#L953) · [第 27 条 · 义务](行为规范003.lean#L957) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 29 条 · 制定编制主体](条文补录2201.lean#L298) · [第 31 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 33 条 · 义务](行为规范003.lean#L961) · [第 34 条 · 义务](行为规范003.lean#L965) · [第 36 条 · 义务](行为规范003.lean#L969) · [第 37 条 · 县级以上职责](条文补录701.lean#L612) · [第 38 条 · 县级以上职责](条文补录701.lean#L625) · [第 39 条 · 义务](行为规范003.lean#L973) · [第 40 条 · 义务](行为规范003.lean#L977) · [第 41 条 · 义务](行为规范003.lean#L981) · [第 42 条 · 义务](行为规范003.lean#L985) · [43](河北省全民健身条例.lean#L11) · [第 44 条 · 县级以上职责](条文补录701.lean#L638) · [第 45 条 · 义务](行为规范003.lean#L989) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 47 条 · 义务](行为规范003.lean#L993) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L338) · [53](河北省全民健身条例.lean#L35) · [第 55 条 · 施行日](条文补录001.lean#L1052) |
| [河北省公安机关警务辅助人员管理条例](原文/河北省公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63) | 45 | [第 4 条 · 并列原则核对](条文补录1401.lean#L299) · [第 5 条 · 义务](行为规范003.lean#L1000) · [第 6 条 · 义务](行为规范003.lean#L1004) · [第 7 条 · 直接负责事项](条文补录801.lean#L206) · [第 9 条 · 义务](行为规范003.lean#L1008) · [第 13 条 · 禁止行为](条文补录001.lean#L1065) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 17 条 · 年满周岁](条文补录101.lean#L488) · [第 20 条 · 义务](行为规范003.lean#L1012) · [21](河北省公安机关警务辅助人员管理条例.lean#L11) · [22](河北省公安机关警务辅助人员管理条例.lean#L26) · [第 23 条 · 分句条件义务](条文补录601.lean#L365) · [第 25 条 · 义务](行为规范003.lean#L1016) · [第 26 条 · 县级以上职责](条文补录701.lean#L651) · [第 27 条 · 县级以上职责](条文补录701.lean#L664) · [第 30 条 · 禁止](行为规范003.lean#L1020) · [第 31 条 · 义务](行为规范003.lean#L1024) · [第 32 条 · 义务](行为规范003.lean#L1028) · [第 33 条 · 义务](行为规范003.lean#L1032) · [第 35 条 · 义务](行为规范003.lean#L1036) · [第 36 条 · 条件义务](条文补录401.lean#L314) · [第 37 条 · 并列义务](条文补录401.lean#L327) · [第 42 条 · 倍数罚款](条文补录101.lean#L506) · [第 45 条 · 施行日](条文补录001.lean#L1086) |
| [河北省养老服务条例](原文/河北省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666) | 70 | [第 2 条 · 地域和事项](条文补录301.lean#L465) · [第 4 条 · 义务](行为规范004.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 村居委员会职责](条文补录701.lean#L677) · [第 7 条 · 义务](行为规范004.lean#L16) · [第 8 条 · 义务](行为规范004.lean#L20) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 11 条 · 县级以上职责](条文补录701.lean#L690) · [第 12 条 · 义务](行为规范004.lean#L24) · [13](河北省养老服务条例.lean#L11) · [第 14 条 · 义务](行为规范004.lean#L28) · [第 15 条 · 义务](行为规范004.lean#L32) · [第 16 条 · 义务](行为规范004.lean#L36) · [第 17 条 · 义务](行为规范004.lean#L40) · [第 18 条 · 两项禁止](条文补录601.lean#L378) · [第 20 条 · 义务](行为规范004.lean#L44) · [第 21 条 · 县级以上职责](条文补录701.lean#L703) · [第 22 条 · 义务](行为规范004.lean#L48) · [第 23 条 · 各级职责](条文补录701.lean#L716) · [第 24 条 · 鼓励事项](条文补录1501.lean#L264) · [第 25 条 · 义务](行为规范004.lean#L52) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 27 条 · 义务](行为规范004.lean#L56) · [28](河北省养老服务条例.lean#L37) · [第 29 条 · 义务](行为规范004.lean#L60) · [第 30 条 · 条件义务](条文补录401.lean#L340) · [第 31 条 · 义务](行为规范004.lean#L64) · [第 32 条 · 条件义务](条文补录401.lean#L353) · [第 33 条 · 县级以上职责](条文补录701.lean#L729) · [第 34 条 · 义务](行为规范004.lean#L68) · [第 35 条 · 县级以上职责](条文补录701.lean#L742) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 37 条 · 义务](行为规范004.lean#L72) · [第 38 条 · 义务](行为规范004.lean#L76) · [第 39 条 · 义务](行为规范004.lean#L80) · [第 40 条 · 义务](行为规范004.lean#L84) · [第 41 条 · 义务](行为规范004.lean#L88) · [第 42 条 · 义务](行为规范004.lean#L92) · [第 43 条 · 义务](行为规范004.lean#L96) · [第 44 条 · 义务](行为规范004.lean#L100) · [第 45 条 · 义务](行为规范004.lean#L104) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 47 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 48 条 · 政策表述与资格](条文补录1901.lean#L447) · [第 49 条 · 义务](行为规范004.lean#L108) · [第 50 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 51 条 · 义务](行为规范004.lean#L112) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 53 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 54 条 · 义务](行为规范004.lean#L116) · [第 56 条 · 义务](行为规范004.lean#L120) · [第 57 条 · 义务](行为规范004.lean#L124) · [第 58 条 · 条件义务](条文补录401.lean#L366) · [第 59 条 · 义务](行为规范004.lean#L128) · [第 60 条 · 义务](行为规范004.lean#L132) · [第 61 条 · 义务](行为规范004.lean#L136) · [第 62 条 · 义务](行为规范004.lean#L140) · [第 63 条 · 阶段义务](条文补录501.lean#L184) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 65 条 · 罚款区间](条文补录001.lean#L1099) · [第 66 条 · 罚款区间](数值规则.lean#L325) · [第 67 条 · 倍数罚款](条文补录101.lean#L520) · [第 68 条 · 罚款区间](条文补录001.lean#L1114) · [第 70 条 · 施行日](条文补录001.lean#L1127) |
| [河北省农业机械管理条例](原文/河北省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4) | 48 | [第 3 条 · 地域和事项](条文补录301.lean#L483) · [第 4 条 · 义务](行为规范004.lean#L147) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 并列三项任务](条文补录1101.lean#L351) · [第 7 条 · 义务](行为规范004.lean#L151) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 9 条 · 义务](行为规范004.lean#L155) · [10](河北省农业机械管理条例.lean#L11) · [第 11 条 · 义务](行为规范004.lean#L159) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 14 条 · 并列时效核对](条文补录2301.lean#L208) · [第 15 条 · 义务](行为规范004.lean#L163) · [第 16 条 · 并列行为核对](条文补录2301.lean#L222) · [第 17 条 · 并列行为核对](条文补录2301.lean#L236) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L208) · [19](河北省农业机械管理条例.lean#L30) · [第 20 条 · 义务](行为规范004.lean#L167) · [第 21 条 · 义务](行为规范004.lean#L171) · [第 22 条 · 标准规范核对](条文补录1401.lean#L312) · [第 23 条 · 县级以上职责](条文补录701.lean#L755) · [第 24 条 · 义务](行为规范004.lean#L175) · [第 25 条 · 义务](行为规范004.lean#L179) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 28 条 · 义务](行为规范004.lean#L183) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 31 条 · 并列行为核对](条文补录2301.lean#L250) · [第 32 条 · 条件禁止](条文补录401.lean#L379) · [第 33 条 · 直接负责事项](条文补录801.lean#L251) · [第 34 条 · 普遍禁止](条文补录701.lean#L768) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 36 条 · 义务](行为规范004.lean#L187) · [第 37 条 · 办理管理主体](条文补录2201.lean#L311) · [第 38 条 · 办理管理主体](条文补录2201.lean#L324) · [第 39 条 · 阶段义务](条文补录501.lean#L197) · [第 40 条 · 义务](行为规范004.lean#L191) · [第 41 条 · 鼓励事项](条文补录1501.lean#L306) · [第 42 条 · 义务](行为规范004.lean#L195) · [第 43 条 · 当时履责分支核对](条文补录3701.lean#L236) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 45 条 · 罚款区间](数值规则.lean#L347) · [第 46 条 · 罚款区间](条文补录001.lean#L1140) |
| [河北省农村土地承包条例](原文/河北省农村土地承包条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L499) · [第 3 条 · 义务](行为规范004.lean#L202) · [第 4 条 · 职责分工事项](条文补录801.lean#L266) · [第 5 条 · 义务](行为规范004.lean#L206) · [8](河北省农村土地承包条例.lean#L11) · [第 9 条 · 数量上限](条文补录101.lean#L534) · [第 10 条 · 数量下限](条文补录101.lean#L545) · [第 12 条 · 义务](行为规范004.lean#L210) · [第 13 条 · 期限余量](数值规则.lean#L360) · [第 14 条 · 日数余量](条文补录001.lean#L1153) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 17 条 · 义务](行为规范004.lean#L214) · [第 18 条 · 两项禁止](条文补录601.lean#L391) · [第 19 条 · 义务](行为规范004.lean#L218) · [第 20 条 · 并列义务](条文补录401.lean#L392) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [第 23 条 · 提前量](条文补录101.lean#L558) · [24](河北省农村土地承包条例.lean#L47) · [第 25 条 · 全部条件](条文补录001.lean#L1170) · [第 27 条 · 并列两项任务](条文补录1101.lean#L364) · [第 28 条 · 层级履行核对](条文补录4701.lean#L118) · [第 29 条 · 并列行为核对](条文补录2301.lean#L264) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 33 条 · 任一情形](条文补录001.lean#L1187) · [第 34 条 · 任一情形](条文补录001.lean#L1204) · [第 35 条 · 条件许可行为](条文补录901.lean#L298) · [第 36 条 · 条件义务](条文补录401.lean#L418) · [第 37 条 · 列举情形之一](条文补录301.lean#L515) · [第 39 条 · 事后履责分支核对](条文补录3701.lean#L264) · [第 41 条 · 分项义务](条文补录301.lean#L540) · [第 42 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 44 条 · 条件许可行为](条文补录901.lean#L311) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L364) |
| [河北省农村集体资产管理条例](原文/河北省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b) | 38 | [第 3 条 · 地域和事项](条文补录301.lean#L559) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 9 条 · 日数余量](条文补录001.lean#L1222) · [10](河北省农村集体资产管理条例.lean#L11) · [第 11 条 · 义务](行为规范004.lean#L225) · [第 12 条 · 义务](行为规范004.lean#L229) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 14 条 · 义务](行为规范004.lean#L233) · [第 15 条 · 义务](行为规范004.lean#L237) · [第 16 条 · 并列行为核对](条文补录2301.lean#L278) · [17](河北省农村集体资产管理条例.lean#L26) · [第 18 条 · 义务](行为规范004.lean#L241) · [第 19 条 · 义务](行为规范004.lean#L245) · [第 20 条 · 义务](行为规范004.lean#L249) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 22 条 · 列举情形之一](条文补录301.lean#L575) · [第 23 条 · 义务](行为规范004.lean#L253) · [第 24 条 · 义务](行为规范004.lean#L257) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 28 条 · 期限余量](数值规则.lean#L376) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L403) |
| [河北省农民合作社条例](原文/河北省农民合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L596) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 义务](行为规范004.lean#L264) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 9 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 义务](行为规范004.lean#L268) · [第 13 条 · 县级以上职责](条文补录701.lean#L781) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L334) · [第 16 条 · 并列行为核对](条文补录2301.lean#L292) · [18](河北省农民合作社条例.lean#L11) · [19](河北省农民合作社条例.lean#L44) · [第 20 条 · 报告报送要求](条文补录2401.lean#L128) · [第 22 条 · 义务](行为规范004.lean#L272) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 24 条 · 义务](行为规范004.lean#L276) · [第 25 条 · 义务](行为规范004.lean#L280) · [第 26 条 · 期限余量](数值规则.lean#L389) · [第 27 条 · 义务](行为规范004.lean#L284) · [第 28 条 · 禁止行为](条文补录001.lean#L1236) · [第 29 条 · 义务](行为规范004.lean#L288) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 32 条 · 义务](行为规范004.lean#L292) · [第 33 条 · 义务](行为规范004.lean#L296) · [第 34 条 · 义务](行为规范004.lean#L300) · [第 35 条 · 县级以上职责](条文补录701.lean#L794) · [第 36 条 · 义务](行为规范004.lean#L304) · [第 37 条 · 鼓励事项](条文补录1501.lean#L348) · [第 38 条 · 规划方案核对](条文补录1401.lean#L325) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L416) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L429) |
| [河北省农民工权益保障条例](原文/河北省农民工权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc) | 65 | [第 3 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 6 条 · 义务](行为规范004.lean#L311) · [第 7 条 · 义务](行为规范004.lean#L315) · [第 9 条 · 义务](行为规范004.lean#L319) · [第 10 条 · 义务](行为规范004.lean#L323) · [第 11 条 · 义务](行为规范004.lean#L327) · [第 12 条 · 义务](行为规范004.lean#L331) · [第 13 条 · 义务](行为规范004.lean#L335) · [14](河北省农民工权益保障条例.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L444) · [第 18 条 · 条件义务](条文补录401.lean#L457) · [第 19 条 · 义务](行为规范004.lean#L339) · [第 20 条 · 义务](行为规范004.lean#L343) · [第 23 条 · 义务](行为规范004.lean#L347) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 25 条 · 义务](行为规范004.lean#L351) · [第 26 条 · 层级职责核对](条文补录4701.lean#L133) · [第 28 条 · 义务](行为规范004.lean#L355) · [第 32 条 · 义务](行为规范004.lean#L359) · [第 33 条 · 义务](行为规范004.lean#L363) · [第 34 条 · 义务](行为规范004.lean#L367) · [第 35 条 · 条件禁止](条文补录401.lean#L470) · [第 36 条 · 办理程度核对](条文补录2501.lean#L247) · [第 38 条 · 义务](行为规范004.lean#L371) · [第 39 条 · 普遍禁止](条文补录701.lean#L807) · [第 40 条 · 义务](行为规范004.lean#L375) · [第 41 条 · 义务](行为规范004.lean#L379) · [第 42 条 · 义务](行为规范004.lean#L383) · [第 43 条 · 义务](行为规范004.lean#L387) · [第 44 条 · 义务](行为规范004.lean#L391) · [第 45 条 · 义务](行为规范004.lean#L395) · [第 47 条 · 义务](行为规范004.lean#L399) · [第 48 条 · 条件许可行为](条文补录901.lean#L324) · [第 49 条 · 日数余量](条文补录001.lean#L1256) · [第 52 条 · 条件义务](条文补录401.lean#L483) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 54 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 57 条 · 条件义务](条文补录401.lean#L496) · [59](河北省农民工权益保障条例.lean#L35) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 61 条 · 罚款区间](数值规则.lean#L403) · [第 62 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 64 条 · 办理管理主体](条文补录2201.lean#L337) |
| [河北省动物防疫条例](原文/河北省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b) | 57 | [第 2 条 · 地域和事项](条文补录301.lean#L612) · [第 6 条 · 义务](行为规范004.lean#L406) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L820) · [第 10 条 · 义务](行为规范004.lean#L410) · [第 11 条 · 义务](行为规范004.lean#L414) · [第 12 条 · 义务](行为规范004.lean#L418) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 14 条 · 义务](行为规范004.lean#L422) · [第 15 条 · 并列义务](条文补录401.lean#L509) · [第 19 条 · 条件义务](条文补录401.lean#L522) · [第 21 条 · 义务](行为规范004.lean#L426) · [第 24 条 · 周期办理](条文补录1201.lean#L442) · [第 26 条 · 并列义务](条文补录401.lean#L535) · [第 30 条 · 条件义务](条文补录401.lean#L548) · [第 31 条 · 数量下限](条文补录101.lean#L570) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 34 条 · 数量下限](条文补录101.lean#L583) · [第 38 条 · 义务](行为规范004.lean#L430) · [第 40 条 · 义务](行为规范004.lean#L434) · [第 41 条 · 义务](行为规范004.lean#L438) · [第 42 条 · 义务](行为规范004.lean#L442) · [43](河北省动物防疫条例.lean#L11) · [第 44 条 · 义务](行为规范004.lean#L446) · [第 45 条 · 义务](行为规范004.lean#L450) · [第 47 条 · 层级履行核对](条文补录4701.lean#L148) · [48](河北省动物防疫条例.lean#L34) · [第 49 条 · 义务](行为规范004.lean#L454) · [第 52 条 · 任一情形](条文补录001.lean#L1270) · [第 53 条 · 罚款区间](条文补录001.lean#L1285) · [第 54 条 · 罚款区间](数值规则.lean#L419) · [第 55 条 · 责任转致核对](条文补录3301.lean#L40) · [第 57 条 · 施行日](条文补录001.lean#L1298) |
| [河北省劳动和社会保障监察条例](原文/河北省劳动和社会保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L633) · [第 4 条 · 县级以上职责](条文补录701.lean#L833) · [第 5 条 · 职责分工事项](条文补录801.lean#L311) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [7](河北省劳动和社会保障监察条例.lean#L11) · [第 8 条 · 主体许可行为](条文补录901.lean#L337) · [9](河北省劳动和社会保障监察条例.lean#L37) · [第 10 条 · 分项义务](条文补录301.lean#L649) · [第 11 条 · 逐项职权核对](条文补录4301.lean#L108) · [第 12 条 · 分项义务](条文补录301.lean#L670) · [第 16 条 · 并列行为核对](条文补录2301.lean#L306) · [第 17 条 · 日数余量](条文补录001.lean#L1311) · [第 18 条 · 日数余量](条文补录001.lean#L1325) · [第 19 条 · 期限余量](数值规则.lean#L432) · [第 22 条 · 任一情形](条文补录001.lean#L1345) · [第 23 条 · 罚款区间](条文补录001.lean#L1361) · [第 24 条 · 罚款区间](条文补录001.lean#L1375) · [第 25 条 · 罚款上限](条文补录101.lean#L595) · [第 26 条 · 罚款区间](条文补录001.lean#L1388) · [第 27 条 · 责令改正主体](条文补录2201.lean#L350) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 29 条 · 罚款区间](条文补录001.lean#L1401) · [第 30 条 · 条件权利行使](条文补录901.lean#L350) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L455) |
| [河北省医疗纠纷预防和处理条例](原文/河北省医疗纠纷预防和处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L690) · [第 4 条 · 义务](行为规范004.lean#L461) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范004.lean#L465) · [第 7 条 · 规定要求核对](条文补录1401.lean#L338) · [第 8 条 · 各级职责](条文补录701.lean#L846) · [第 9 条 · 义务](行为规范004.lean#L469) · [第 10 条 · 义务](行为规范004.lean#L473) · [第 11 条 · 并列四项任务](条文补录1101.lean#L377) · [第 12 条 · 并列义务](条文补录401.lean#L561) · [第 13 条 · 义务](行为规范004.lean#L477) · [第 14 条 · 及时办理](条文补录1201.lean#L455) · [第 16 条 · 禁止行为](条文补录001.lean#L1419) · [第 18 条 · 分项义务](条文补录301.lean#L707) · [19](河北省医疗纠纷预防和处理条例.lean#L11) · [第 20 条 · 工作日数余量](条文补录001.lean#L1439) · [第 22 条 · 义务](行为规范004.lean#L481) · [第 24 条 · 分句条件义务](条文补录601.lean#L417) · [第 25 条 · 分句条件义务](条文补录601.lean#L430) · [第 27 条 · 数量上限](条文补录101.lean#L606) · [第 28 条 · 数量上限](条文补录101.lean#L617) · [第 29 条 · 主体许可行为](条文补录901.lean#L363) · [第 30 条 · 阶段义务](条文补录501.lean#L210) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L348) · [第 32 条 · 期限余量](数值规则.lean#L445) · [第 33 条 · 日数余量](条文补录001.lean#L1455) · [第 34 条 · 工作日数余量](条文补录001.lean#L1468) · [第 35 条 · 工作日数余量](条文补录001.lean#L1482) · [第 36 条 · 条件下的两项禁止](条文补录601.lean#L443) · [37](河北省医疗纠纷预防和处理条例.lean#L43) · [第 40 条 · 条件义务](条文补录401.lean#L574) · [第 41 条 · 工作日数余量](条文补录001.lean#L1497) · [第 43 条 · 义务](行为规范004.lean#L485) · [第 44 条 · 义务](行为规范004.lean#L489) · [第 46 条 · 义务](行为规范004.lean#L493) · [第 47 条 · 任一情形](条文补录001.lean#L1510) · [第 49 条 · 条件许可行为](条文补录901.lean#L376) · [第 50 条 · 义务](行为规范004.lean#L497) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 53 条 · 并列两项任务](条文补录1101.lean#L390) · [第 54 条 · 义务](行为规范004.lean#L501) · [第 55 条 · 义务](行为规范004.lean#L505) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 57 条 · 罚款区间](条文补录001.lean#L1531) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 62 条 · 施行日](条文补录001.lean#L1553) |
| [河北省南水北调配套工程管理条例](原文/河北省南水北调配套工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L729) · [第 4 条 · 义务](行为规范004.lean#L512) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 8 条 · 禁止](行为规范004.lean#L516) · [第 9 条 · 组织实施主体](条文补录2201.lean#L363) · [第 10 条 · 两项禁止](条文补录601.lean#L456) · [第 11 条 · 数量下限](条文补录101.lean#L634) · [第 12 条 · 义务](行为规范004.lean#L520) · [第 13 条 · 禁止行为](条文补录001.lean#L1566) · [第 15 条 · 分句条件义务](条文补录601.lean#L469) · [第 18 条 · 义务](行为规范004.lean#L524) · [第 19 条 · 义务](行为规范004.lean#L528) · [第 20 条 · 鼓励事项](条文补录1501.lean#L362) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L363) · [第 25 条 · 决定审批主体](条文补录2201.lean#L376) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 28 条 · 义务](行为规范004.lean#L532) · [29](河北省南水北调配套工程管理条例.lean#L11) · [第 30 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L129) · [33](河北省南水北调配套工程管理条例.lean#L29) · [第 34 条 · 并列行为核对](条文补录2301.lean#L320) · [第 35 条 · 并列行为核对](条文补录2301.lean#L334) · [第 36 条 · 义务](行为规范004.lean#L536) · [第 37 条 · 并列义务](条文补录401.lean#L587) · [第 39 条 · 并列义务](条文补录401.lean#L600) · [第 40 条 · 及时办理](条文补录1201.lean#L468) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 44 条 · 罚款区间](数值规则.lean#L458) · [第 46 条 · 责任转致核对](条文补录3301.lean#L54) |
| [河北省县乡两级人民代表大会选举实施细则](原文/河北省县乡两级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02) | 58 | [第 6 条 · 条件义务](条文补录401.lean#L613) · [第 9 条 · 数量上限](条文补录101.lean#L650) · [第 13 条 · 比例下限](条文补录101.lean#L663) · [第 14 条 · 日数余量](条文补录001.lean#L1585) · [15](河北省县乡两级人民代表大会选举实施细则.lean#L11) · [第 16 条 · 主体许可行为](条文补录901.lean#L389) · [第 18 条 · 年满周岁](条文补录101.lean#L676) · [第 19 条 · 文件送达要求](条文补录2401.lean#L141) · [第 20 条 · 期限余量](数值规则.lean#L479) · [第 23 条 · 办理管理主体](条文补录2201.lean#L389) · [第 24 条 · 年满周岁](条文补录101.lean#L688) · [第 28 条 · 条件义务](条文补录401.lean#L626) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L234) · [30](河北省县乡两级人民代表大会选举实施细则.lean#L35) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 34 条 · 普遍禁止](条文补录701.lean#L859) · [第 35 条 · 分句条件义务](条文补录601.lean#L495) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L362) · [第 37 条 · 数量上限](条文补录101.lean#L699) · [第 43 条 · 禁止](行为规范004.lean#L543) · [第 46 条 · 如实提供](条文补录1201.lean#L481) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L376) · [第 48 条 · 数量下限](条文补录101.lean#L711) · [第 49 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 52 条 · 过半数](条文补录101.lean#L722) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 54 条 · 条件义务](条文补录401.lean#L639) · [第 56 条 · 及时办理](条文补录1201.lean#L494) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L202) |
| [河北省反不正当竞争条例](原文/河北省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835) | 55 | [第 4 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 5 条 · 义务](行为规范004.lean#L550) · [第 6 条 · 义务](行为规范004.lean#L554) · [第 7 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L260) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L139) · [第 12 条 · 并列原则核对](条文补录1401.lean#L351) · [第 13 条 · 禁止](行为规范004.lean#L558) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 17 条 · 须事先办理手续](条文补录1301.lean#L286) · [20](河北省反不正当竞争条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 27 条 · 主体许可行为](条文补录901.lean#L402) · [第 28 条 · 清单职权适用](条文补录2001.lean#L153) · [第 29 条 · 数量上限](条文补录101.lean#L736) · [第 30 条 · 决定审批主体](条文补录2201.lean#L402) · [第 31 条 · 数量下限](条文补录101.lean#L750) · [第 32 条 · 如实提供](条文补录1201.lean#L507) · [第 34 条 · 条件许可行为](条文补录901.lean#L415) · [第 36 条 · 倍数罚款](条文补录101.lean#L761) · [第 37 条 · 罚款区间](条文补录001.lean#L1599) · [第 38 条 · 罚款区间](条文补录001.lean#L1612) · [第 39 条 · 倍数罚款](条文补录101.lean#L777) · [第 40 条 · 罚款区间](条文补录001.lean#L1626) · [第 41 条 · 罚款区间](条文补录001.lean#L1639) · [第 42 条 · 罚款区间](条文补录001.lean#L1655) · [43](河北省反不正当竞争条例.lean#L41) · [第 44 条 · 罚款区间](条文补录001.lean#L1668) · [第 45 条 · 罚款区间](数值规则.lean#L492) · [第 46 条 · 罚款区间](条文补录001.lean#L1681) · [第 47 条 · 罚款区间](条文补录001.lean#L1694) · [第 48 条 · 倍数罚款](条文补录101.lean#L792) · [第 49 条 · 罚款区间](条文补录001.lean#L1707) · [第 50 条 · 条件许可行为](条文补录901.lean#L428) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L312) |
| [河北省反家庭暴力条例](原文/河北省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L746) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 4 条 · 义务](行为规范001.lean#L656) · [第 5 条 · 分项义务](条文补录301.lean#L763) · [第 6 条 · 县级以上职责](条文补录701.lean#L872) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 9 条 · 条件义务](条文补录401.lean#L652) · [第 10 条 · 并列主体权利核对](条文补录5401.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L660) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L885) · [第 13 条 · 并列两项任务](条文补录1101.lean#L403) · [第 14 条 · 义务](行为规范001.lean#L664) · [第 15 条 · 义务](行为规范001.lean#L668) · [第 16 条 · 义务](行为规范001.lean#L672) · [第 18 条 · 鼓励事项](条文补录1501.lean#L390) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 20 条 · 县级以上职责](条文补录701.lean#L898) · [第 22 条 · 条件义务](条文补录401.lean#L665) · [第 24 条 · 列举情形之一](条文补录301.lean#L782) · [第 25 条 · 义务](行为规范001.lean#L676) · [第 26 条 · 阶段义务](条文补录501.lean#L223) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 30 条 · 分句条件义务](条文补录601.lean#L508) · [第 31 条 · 及时办理](条文补录1201.lean#L520) · [第 32 条 · 及时办理](条文补录1201.lean#L533) · [第 33 条 · 条件义务](条文补录401.lean#L678) · [第 34 条 · 及时办理](条文补录1201.lean#L546) · [35](河北省反家庭暴力条例.lean#L11) · [第 39 条 · 条件义务](条文补录401.lean#L691) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [41](河北省反家庭暴力条例.lean#L28) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L520) |
| [河北省发展循环经济条例](原文/河北省发展循环经济条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L806) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 5 条 · 义务](行为规范004.lean#L565) · [第 6 条 · 职责分工事项](条文补录801.lean#L356) · [第 7 条 · 义务](行为规范004.lean#L569) · [第 8 条 · 义务](行为规范004.lean#L573) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 10 条 · 并列义务](条文补录401.lean#L704) · [第 11 条 · 会同办理](条文补录1201.lean#L559) · [12](河北省发展循环经济条例.lean#L11) · [第 13 条 · 职责分工事项](条文补录801.lean#L371) · [第 14 条 · 义务](行为规范004.lean#L577) · [15](河北省发展循环经济条例.lean#L37) · [第 17 条 · 义务](行为规范004.lean#L581) · [第 18 条 · 义务](行为规范004.lean#L585) · [第 19 条 · 编制文件](条文补录1601.lean#L454) · [第 20 条 · 义务](行为规范004.lean#L589) · [第 21 条 · 义务](行为规范004.lean#L593) · [第 22 条 · 县级以上职责](条文补录701.lean#L911) · [第 23 条 · 县级以上职责](条文补录701.lean#L924) · [第 24 条 · 义务](行为规范004.lean#L597) · [第 25 条 · 鼓励事项](条文补录1501.lean#L418) · [第 26 条 · 鼓励事项](条文补录1501.lean#L432) · [第 27 条 · 义务](行为规范004.lean#L601) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 31 条 · 鼓励事项](条文补录1501.lean#L446) · [第 32 条 · 鼓励事项](条文补录1501.lean#L460) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 34 条 · 分句条件义务](条文补录601.lean#L521) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 37 条 · 分句条件义务](条文补录601.lean#L534) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 41 条 · 鼓励职责核对](条文补录2801.lean#L260) · [第 43 条 · 义务](行为规范004.lean#L605) · [第 44 条 · 义务](行为规范004.lean#L609) · [第 46 条 · 义务](行为规范004.lean#L613) · [第 47 条 · 义务](行为规范004.lean#L617) · [第 48 条 · 义务](行为规范004.lean#L621) · [第 49 条 · 义务](行为规范004.lean#L625) · [第 50 条 · 义务](行为规范004.lean#L629) · [第 51 条 · 义务](行为规范004.lean#L633) · [第 52 条 · 鼓励事项](条文补录1501.lean#L474) · [第 53 条 · 义务](行为规范004.lean#L637) · [第 54 条 · 义务](行为规范004.lean#L641) · [第 55 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 57 条 · 罚款区间](条文补录001.lean#L1720) · [第 59 条 · 罚款区间](条文补录001.lean#L1733) · [第 60 条 · 罚款区间](数值规则.lean#L505) |
| [河北省各级人民代表大会常务委员会规范性文件备案审查条例](原文/河北省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d) | 45 | [第 3 条 · 义务](行为规范004.lean#L648) · [第 5 条 · 义务](行为规范004.lean#L652) · [第 7 条 · 义务](行为规范004.lean#L656) · [第 10 条 · 登记备案要求](条文补录2401.lean#L154) · [第 11 条 · 日数余量](条文补录001.lean#L1746) · [第 12 条 · 日数余量](条文补录001.lean#L1761) · [第 13 条 · 义务](行为规范004.lean#L660) · [第 15 条 · 义务](行为规范004.lean#L664) · [第 17 条 · 工作日数余量](条文补录001.lean#L1775) · [第 18 条 · 日数余量](条文补录001.lean#L1790) · [19](河北省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 20 条 · 条件许可行为](条文补录901.lean#L441) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L306) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 24 条 · 义务](行为规范004.lean#L668) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 28 条 · 阶段义务](条文补录501.lean#L236) · [第 30 条 · 日数余量](条文补录001.lean#L1806) · [第 31 条 · 期限余量](数值规则.lean#L518) · [第 33 条 · 派员职责核对](条文补录2801.lean#L286) · [第 34 条 · 及时办理](条文补录1201.lean#L585) · [36](河北省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L34) · [第 37 条 · 并列行为核对](条文补录2301.lean#L348) · [第 38 条 · 义务](行为规范004.lean#L672) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 40 条 · 义务](行为规范004.lean#L676) · [第 41 条 · 日数余量](条文补录001.lean#L1821) · [第 42 条 · 义务](行为规范004.lean#L680) · [第 45 条 · 施行日](条文补录001.lean#L1836) |
| [河北省哲学社会科学促进条例](原文/河北省哲学社会科学促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L822) · [第 4 条 · 县级以上职责](条文补录701.lean#L937) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 6 条 · 鼓励事项](条文补录1501.lean#L488) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 8 条 · 并列两项任务](条文补录1101.lean#L416) · [第 9 条 · 加强工作](条文补录1701.lean#L155) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 13 条 · 义务](行为规范004.lean#L687) · [第 14 条 · 并列三项任务](条文补录1101.lean#L429) · [第 15 条 · 义务](行为规范004.lean#L691) · [第 16 条 · 义务](行为规范004.lean#L695) · [第 17 条 · 义务](行为规范004.lean#L699) · [第 18 条 · 义务](行为规范004.lean#L703) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 20 条 · 加强工作](条文补录1701.lean#L168) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 22 条 · 义务](行为规范004.lean#L707) · [第 23 条 · 义务](行为规范004.lean#L711) · [第 24 条 · 义务](行为规范004.lean#L715) · [第 25 条 · 义务](行为规范004.lean#L719) · [第 26 条 · 并列三项任务](条文补录1101.lean#L442) · [27](河北省哲学社会科学促进条例.lean#L11) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 29 条 · 主体许可行为](条文补录901.lean#L454) · [32](河北省哲学社会科学促进条例.lean#L50) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L533) · [第 34 条 · 施行日](条文补录001.lean#L1849) |
| [河北省商品条码管理条例](原文/河北省商品条码管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb) | 36 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 4 条 · 分项义务](条文补录301.lean#L838) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范004.lean#L726) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L428) · [8](河北省商品条码管理条例.lean#L11) · [第 9 条 · 工作日数余量](条文补录001.lean#L1862) · [第 11 条 · 分项义务](条文补录301.lean#L859) · [12](河北省商品条码管理条例.lean#L32) · [第 13 条 · 条件义务](条文补录401.lean#L730) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 15 条 · 期限余量](数值规则.lean#L532) · [第 16 条 · 日数余量](条文补录001.lean#L1875) · [第 17 条 · 两项禁止](条文补录601.lean#L547) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 19 条 · 标准规范核对](条文补录1401.lean#L364) · [第 20 条 · 鼓励事项](条文补录1501.lean#L502) · [第 21 条 · 全部条件](条文补录001.lean#L1888) · [第 22 条 · 条件禁止](条文补录401.lean#L743) · [第 23 条 · 分句条件义务](条文补录601.lean#L560) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 28 条 · 倍数罚款](条文补录101.lean#L807) · [第 29 条 · 罚款上限](条文补录101.lean#L821) · [第 30 条 · 责令事项核对](条文补录2601.lean#L54) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L559) |
| [河北省固体废物污染环境防治条例](原文/河北省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b) | 72 | [第 4 条 · 明示途径核对](条文补录2701.lean#L181) · [第 6 条 · 县级以上职责](条文补录701.lean#L950) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 8 条 · 义务](行为规范004.lean#L733) · [第 9 条 · 义务](行为规范004.lean#L737) · [第 10 条 · 开展活动](条文补录1701.lean#L181) · [第 11 条 · 义务](行为规范004.lean#L741) · [第 12 条 · 并列两项任务](条文补录1101.lean#L455) · [第 14 条 · 列举情形之一](条文补录301.lean#L877) · [第 15 条 · 义务](行为规范004.lean#L745) · [第 16 条 · 鼓励事项](条文补录1501.lean#L516) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L351) · [18](河北省固体废物污染环境防治条例.lean#L11) · [第 19 条 · 分句条件禁止](条文补录601.lean#L573) · [第 20 条 · 义务](行为规范004.lean#L749) · [第 21 条 · 登记备案要求](条文补录2401.lean#L167) · [第 22 条 · 义务](行为规范004.lean#L753) · [第 23 条 · 义务](行为规范004.lean#L757) · [第 26 条 · 分句条件义务](条文补录601.lean#L586) · [第 27 条 · 义务](行为规范004.lean#L761) · [第 28 条 · 县级以上职责](条文补录701.lean#L963) · [第 29 条 · 义务](行为规范004.lean#L765) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 31 条 · 鼓励事项](条文补录1501.lean#L530) · [32](河北省固体废物污染环境防治条例.lean#L42) · [第 33 条 · 义务](行为规范004.lean#L769) · [第 34 条 · 层级职责核对](条文补录4701.lean#L163) · [第 35 条 · 义务](行为规范004.lean#L773) · [第 36 条 · 义务](行为规范004.lean#L777) · [第 37 条 · 义务](行为规范004.lean#L781) · [第 38 条 · 义务](行为规范004.lean#L785) · [第 39 条 · 义务](行为规范004.lean#L789) · [第 40 条 · 县级以上职责](条文补录701.lean#L976) · [第 41 条 · 义务](行为规范004.lean#L793) · [第 42 条 · 义务](行为规范004.lean#L797) · [第 43 条 · 义务](行为规范004.lean#L801) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 46 条 · 条件义务](条文补录401.lean#L756) · [第 48 条 · 义务](行为规范004.lean#L805) · [第 49 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 51 条 · 条件义务](条文补录401.lean#L769) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 55 条 · 职责分工事项](条文补录801.lean#L401) · [第 60 条 · 义务](行为规范004.lean#L809) · [第 62 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 63 条 · 义务](行为规范004.lean#L813) · [第 65 条 · 任一情形](条文补录001.lean#L1905) · [第 66 条 · 罚款区间](条文补录001.lean#L1923) · [第 67 条 · 罚款区间](数值规则.lean#L545) · [第 68 条 · 罚款区间](条文补录001.lean#L1936) · [第 69 条 · 罚款区间](条文补录001.lean#L1950) · [第 70 条 · 罚款区间](条文补录001.lean#L1965) · [第 71 条 · 法律行政法规转致](条文补录1001.lean#L572) |
| [河北省国土保护和治理条例](原文/河北省国土保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea) | 65 | [第 2 条 · 法律行政法规转致](条文补录1001.lean#L585) · [第 3 条 · 并列原则核对](条文补录1401.lean#L377) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 5 条 · 职责分工事项](条文补录801.lean#L416) · [第 6 条 · 义务](行为规范004.lean#L820) · [第 7 条 · 普遍禁止](条文补录701.lean#L989) · [第 8 条 · 义务](行为规范004.lean#L824) · [第 9 条 · 义务](行为规范004.lean#L828) · [第 10 条 · 义务](行为规范004.lean#L832) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 12 条 · 并列行为核对](条文补录2301.lean#L362) · [13](河北省国土保护和治理条例.lean#L11) · [第 14 条 · 层级履行核对](条文补录4701.lean#L178) · [第 15 条 · 义务](行为规范004.lean#L836) · [第 16 条 · 义务](行为规范004.lean#L840) · [第 17 条 · 义务](行为规范004.lean#L844) · [第 19 条 · 义务](行为规范004.lean#L848) · [第 20 条 · 义务](行为规范004.lean#L852) · [第 21 条 · 义务](行为规范004.lean#L856) · [第 22 条 · 义务](行为规范004.lean#L860) · [第 23 条 · 义务](行为规范004.lean#L864) · [第 24 条 · 义务](行为规范004.lean#L868) · [第 25 条 · 义务](行为规范004.lean#L872) · [第 26 条 · 并列义务](条文补录401.lean#L782) · [第 27 条 · 清单义务适用](条文补录2001.lean#L167) · [第 28 条 · 阶段义务](条文补录501.lean#L249) · [29](河北省国土保护和治理条例.lean#L27) · [第 31 条 · 义务](行为规范004.lean#L876) · [第 32 条 · 义务](行为规范004.lean#L880) · [第 33 条 · 义务](行为规范004.lean#L884) · [第 34 条 · 义务](行为规范004.lean#L888) · [第 36 条 · 义务](行为规范004.lean#L892) · [第 37 条 · 义务](行为规范004.lean#L896) · [第 39 条 · 县级以上职责](条文补录701.lean#L1002) · [第 42 条 · 主体权利行使](条文补录901.lean#L467) · [第 43 条 · 义务](行为规范004.lean#L900) · [第 44 条 · 义务](行为规范004.lean#L904) · [第 45 条 · 义务](行为规范004.lean#L908) · [第 46 条 · 义务](行为规范004.lean#L912) · [第 47 条 · 阶段义务](条文补录501.lean#L262) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 49 条 · 义务](行为规范004.lean#L916) · [第 50 条 · 可选申请及提议](条文补录3101.lean#L390) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 54 条 · 倍数罚款](条文补录101.lean#L832) · [第 55 条 · 分句条件义务](条文补录601.lean#L612) · [第 56 条 · 罚款区间](数值规则.lean#L558) · [第 57 条 · 罚款区间](条文补录001.lean#L1978) · [第 58 条 · 倍数罚款](条文补录101.lean#L847) · [第 59 条 · 罚款区间](条文补录001.lean#L1993) · [第 60 条 · 罚款区间](条文补录001.lean#L2007) · [第 61 条 · 条件许可行为](条文补录901.lean#L480) · [第 62 条 · 罚款区间](条文补录001.lean#L2022) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L598) |
| [河北省国家机关联系省人民代表大会代表办法](原文/河北省国家机关联系省人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e) | 36 | [第 3 条 · 义务](行为规范001.lean#L683) · [第 4 条 · 条件许可行为](条文补录901.lean#L493) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 6 条 · 阶段义务](条文补录501.lean#L275) · [第 8 条 · 及时办理](条文补录1201.lean#L637) · [第 9 条 · 办理程度核对](条文补录2501.lean#L273) · [第 11 条 · 义务](行为规范001.lean#L687) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 14 条 · 条件许可行为](条文补录901.lean#L506) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 17 条 · 义务](行为规范001.lean#L691) · [第 18 条 · 直接负责事项](条文补录801.lean#L431) · [第 19 条 · 阶段义务](条文补录501.lean#L288) · [第 20 条 · 义务](行为规范001.lean#L695) · [第 21 条 · 当时履责分支核对](条文补录3701.lean#L334) · [第 22 条 · 义务](行为规范001.lean#L699) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 25 条 · 条件许可行为](条文补录901.lean#L519) · [第 27 条 · 并列两项任务](条文补录1101.lean#L468) · [第 28 条 · 结合特定情况办理](条文补录1801.lean#L207) · [29](河北省国家机关联系省人民代表大会代表办法.lean#L11) · [30](河北省国家机关联系省人民代表大会代表办法.lean#L30) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L506) · [第 35 条 · 办理管理主体](条文补录2201.lean#L415) |
| [河北省国民经济和社会发展计划审查监督条例](原文/河北省国民经济和社会发展计划审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c) | 53 | [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 许可条件与方式](条文补录2101.lean#L519) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L404) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 9 条 · 义务](行为规范004.lean#L923) · [第 10 条 · 义务](行为规范004.lean#L927) · [第 11 条 · 办理程度核对](条文补录2501.lean#L286) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 16 条 · 清单义务适用](条文补录2001.lean#L181) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L432) · [第 19 条 · 清单义务适用](条文补录2001.lean#L195) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L446) · [第 21 条 · 日数余量](条文补录001.lean#L2036) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 24 条 · 分项义务](条文补录301.lean#L895) · [第 25 条 · 义务](行为规范004.lean#L931) · [第 26 条 · 义务](行为规范004.lean#L935) · [第 27 条 · 义务](行为规范004.lean#L939) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L460) · [第 31 条 · 义务](行为规范004.lean#L943) · [第 32 条 · 义务](行为规范004.lean#L947) · [第 33 条 · 义务](行为规范004.lean#L951) · [第 34 条 · 层级履行核对](条文补录4701.lean#L193) · [35](河北省国民经济和社会发展计划审查监督条例.lean#L11) · [第 36 条 · 义务](行为规范004.lean#L955) · [第 38 条 · 主体许可行为](条文补录901.lean#L532) · [第 39 条 · 义务](行为规范004.lean#L959) · [第 41 条 · 期限余量](数值规则.lean#L571) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 44 条 · 并列行为核对](条文补录2301.lean#L376) · [第 45 条 · 义务](行为规范004.lean#L963) · [第 47 条 · 分项义务](条文补录301.lean#L914) · [第 48 条 · 报告报送要求](条文补录2401.lean#L180) · [49](河北省国民经济和社会发展计划审查监督条例.lean#L27) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 51 条 · 责任转致核对](条文补录3301.lean#L68) |
| [河北省国防教育条例](原文/河北省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a) | 25 | [第 5 条 · 遵守执行核对](条文补录3801.lean#L54) · [13](河北省国防教育条例.lean#L11) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 17 条 · 义务](行为规范001.lean#L706) · [第 21 条 · 义务](行为规范001.lean#L710) · [22](河北省国防教育条例.lean#L31) |
| [河北省土地管理条例](原文/河北省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31) | 73 | [第 2 条 · 地域和事项](条文补录301.lean#L933) · [第 4 条 · 义务](行为规范004.lean#L970) · [第 5 条 · 职责分工事项](条文补录801.lean#L461) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 组织实施主体](条文补录2201.lean#L428) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 14 条 · 条件义务](条文补录401.lean#L795) · [第 15 条 · 义务](行为规范004.lean#L974) · [第 16 条 · 义务](行为规范004.lean#L978) · [第 17 条 · 办理程度核对](条文补录2501.lean#L312) · [第 19 条 · 义务](行为规范004.lean#L982) · [第 21 条 · 条件义务](条文补录401.lean#L808) · [第 22 条 · 条件义务](条文补录401.lean#L821) · [第 23 条 · 义务](行为规范004.lean#L986) · [第 24 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 25 条 · 义务](行为规范004.lean#L990) · [第 26 条 · 分句条件义务](条文补录601.lean#L625) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L474) · [28](河北省土地管理条例.lean#L11) · [第 30 条 · 数量下限](条文补录101.lean#L861) · [第 31 条 · 条件义务](条文补录401.lean#L834) · [第 32 条 · 义务](行为规范004.lean#L994) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 36 条 · 条件禁止](条文补录401.lean#L847) · [第 37 条 · 工作日数余量](条文补录001.lean#L2049) · [第 38 条 · 义务](行为规范004.lean#L998) · [第 39 条 · 义务](行为规范004.lean#L1002) · [第 41 条 · 条件义务](条文补录401.lean#L860) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 43 条 · 分句条件义务](条文补录601.lean#L651) · [第 45 条 · 数量上限](条文补录101.lean#L873) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 48 条 · 工作日数余量](条文补录001.lean#L2064) · [第 49 条 · 鼓励事项](条文补录1501.lean#L544) · [第 50 条 · 规划方案核对](条文补录1401.lean#L390) · [第 51 条 · 县级以上职责](条文补录701.lean#L1015) · [52](河北省土地管理条例.lean#L36) · [第 53 条 · 列举条件择一核对](条文补录4201.lean#L249) · [第 54 条 · 任一情形](条文补录001.lean#L2079) · [第 55 条 · 鼓励事项](条文补录1501.lean#L558) · [第 58 条 · 义务](行为规范004.lean#L1006) · [第 59 条 · 期限余量](数值规则.lean#L585) · [第 61 条 · 职责分工事项](条文补录801.lean#L476) · [第 63 条 · 义务](行为规范004.lean#L1010) · [第 64 条 · 逐项权限核对](条文补录4301.lean#L140) · [第 65 条 · 义务](行为规范004.lean#L1014) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 68 条 · 罚款区间](条文补录001.lean#L2095) · [第 69 条 · 日数余量](条文补录001.lean#L2109) · [第 70 条 · 倍数罚款](条文补录101.lean#L885) · [第 72 条 · 列举行为处分核对](条文补录3401.lean#L110) · [第 73 条 · 施行日](条文补录001.lean#L2122) |
| [河北省土壤污染防治条例](原文/河北省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b) | 79 | [第 2 条 · 地域和事项](条文补录301.lean#L949) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 明示途径核对](条文补录2701.lean#L207) · [第 5 条 · 义务](行为规范004.lean#L1021) · [第 6 条 · 义务](行为规范004.lean#L1025) · [第 7 条 · 义务](行为规范004.lean#L1029) · [第 8 条 · 义务](行为规范004.lean#L1033) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 10 条 · 义务](行为规范004.lean#L1037) · [第 11 条 · 条件义务](条文补录401.lean#L873) · [第 12 条 · 并列行为核对](条文补录2301.lean#L390) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L532) · [第 14 条 · 义务](行为规范004.lean#L1041) · [第 17 条 · 义务](行为规范004.lean#L1045) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 20 条 · 义务](行为规范004.lean#L1049) · [第 21 条 · 分项义务](条文补录301.lean#L966) · [第 22 条 · 义务](行为规范004.lean#L1053) · [第 23 条 · 登记备案要求](条文补录2401.lean#L193) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 25 条 · 义务](行为规范004.lean#L1057) · [第 26 条 · 分句条件义务](条文补录601.lean#L664) · [第 27 条 · 县级以上职责](条文补录701.lean#L1028) · [第 29 条 · 鼓励事项](条文补录1501.lean#L572) · [第 30 条 · 加强工作](条文补录1701.lean#L194) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 33 条 · 规定要求核对](条文补录1401.lean#L403) · [第 34 条 · 主体许可行为](条文补录901.lean#L545) · [第 35 条 · 并列行为核对](条文补录2301.lean#L404) · [第 36 条 · 编制文件](条文补录1601.lean#L493) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 39 条 · 期间履责分支核对](条文补录3701.lean#L348) · [第 40 条 · 条件义务](条文补录401.lean#L886) · [第 41 条 · 各级职责](条文补录701.lean#L1041) · [第 42 条 · 并列行为核对](条文补录2301.lean#L418) · [第 43 条 · 立即办理](条文补录1201.lean#L650) · [第 45 条 · 会同办理](条文补录1201.lean#L663) · [第 46 条 · 义务](行为规范004.lean#L1061) · [第 47 条 · 会同办理](条文补录1201.lean#L676) · [第 48 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 49 条 · 并列义务](条文补录401.lean#L899) · [第 50 条 · 会同办理](条文补录1201.lean#L689) · [第 51 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 53 条 · 义务](行为规范004.lean#L1065) · [第 54 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 55 条 · 阶段义务](条文补录501.lean#L301) · [第 56 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 58 条 · 逐项权限核对](条文补录4301.lean#L172) · [第 59 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 61 条 · 分句条件义务](条文补录601.lean#L703) · [第 62 条 · 义务](行为规范004.lean#L1069) · [第 63 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 64 条 · 义务](行为规范004.lean#L1073) · [66](河北省土壤污染防治条例.lean#L11) · [第 68 条 · 义务](行为规范004.lean#L1077) · [第 69 条 · 义务](行为规范004.lean#L1081) · [第 70 条 · 义务](行为规范004.lean#L1085) · [71](河北省土壤污染防治条例.lean#L35) · [第 72 条 · 义务](行为规范004.lean#L1089) · [第 73 条 · 条件禁止](条文补录401.lean#L912) · [第 75 条 · 罚款区间](条文补录001.lean#L2135) · [第 76 条 · 罚款区间](条文补录001.lean#L2148) · [第 77 条 · 罚款区间](数值规则.lean#L600) · [第 78 条 · 法律行政法规转致](条文补录1001.lean#L624) |
| [河北省实施宪法宣誓制度办法](原文/河北省实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e) | 8 | [2](河北省实施宪法宣誓制度办法.lean#L11) · [第 3 条 · 组织实施主体](条文补录2201.lean#L818) · [4](河北省实施宪法宣誓制度办法.lean#L39) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L554) |
| [河北省散居少数民族权益保障条例](原文/河北省散居少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468) | 41 | [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 7 条 · 普遍禁止](条文补录701.lean#L1808) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 13 条 · 事后履责分支核对](条文补录3701.lean#L754) · [14](河北省散居少数民族权益保障条例.lean#L11) · [第 16 条 · 可选办理方式](条文补录3101.lean#L852) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 33 条 · 组织职责核对](条文补录2801.lean#L598) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [35](河北省散居少数民族权益保障条例.lean#L28) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 38 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L132) · [第 39 条 · 司法机关追究分支](条文补录1001.lean#L1157) |
| [河北省在职职工教育条例](原文/河北省在职职工教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5) | 18 | [第 5 条 · 义务](行为规范001.lean#L717) · [第 6 条 · 并列义务](条文补录401.lean#L925) · [第 7 条 · 清单义务适用](条文补录2001.lean#L209) · [第 8 条 · 义务](行为规范001.lean#L721) · [第 9 条 · 义务](行为规范001.lean#L725) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L715) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 14 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L87) · [第 16 条 · 责令事项核对](条文补录2601.lean#L68) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L266) |
| [河北省地下水管理条例](原文/河北省地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L987) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 义务](行为规范005.lean#L12) · [第 6 条 · 义务](行为规范005.lean#L16) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 8 条 · 办理程度核对](条文补录2501.lean#L351) · [第 9 条 · 协调关系核对](条文补录2701.lean#L259) · [第 10 条 · 组织开展职责核对](条文补录2801.lean#L338) · [第 12 条 · 义务](行为规范005.lean#L20) · [第 13 条 · 分句条件义务](条文补录601.lean#L716) · [第 14 条 · 义务](行为规范005.lean#L24) · [第 15 条 · 义务](行为规范005.lean#L28) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 办理程度核对](条文补录2501.lean#L364) · [第 19 条 · 义务](行为规范005.lean#L32) · [第 20 条 · 分句条件义务](条文补录601.lean#L729) · [第 21 条 · 任一情形](条文补录001.lean#L2161) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 23 条 · 条件义务](条文补录401.lean#L938) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 26 条 · 义务](行为规范005.lean#L36) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L506) · [第 31 条 · 义务](行为规范005.lean#L40) · [第 32 条 · 义务](行为规范005.lean#L44) · [第 33 条 · 义务](行为规范005.lean#L48) · [第 34 条 · 义务](行为规范005.lean#L52) · [第 35 条 · 义务](行为规范005.lean#L56) · [第 36 条 · 条件义务](条文补录401.lean#L951) · [第 37 条 · 县级以上职责](条文补录701.lean#L1054) · [第 38 条 · 义务](行为规范005.lean#L60) · [第 39 条 · 并列两项任务](条文补录1101.lean#L481) · [第 40 条 · 义务](行为规范005.lean#L64) · [第 41 条 · 义务](行为规范005.lean#L68) · [第 42 条 · 期限余量](数值规则.lean#L613) · [第 44 条 · 分句条件义务](条文补录601.lean#L755) · [第 45 条 · 义务](行为规范005.lean#L72) · [第 46 条 · 义务](行为规范005.lean#L76) · [第 47 条 · 义务](行为规范005.lean#L80) · [第 48 条 · 并列义务](条文补录401.lean#L964) · [第 49 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L637) |
| [河北省地方立法条例](原文/河北省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934) | 95 | [第 3 条 · 分项义务](条文补录301.lean#L1004) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 5 条 · 义务](行为规范005.lean#L87) · [第 8 条 · 行使条件与依据](条文补录2101.lean#L545) · [第 9 条 · 条件义务](条文补录401.lean#L977) · [第 10 条 · 可选决策程序](条文补录3101.lean#L488) · [第 11 条 · 办理程度核对](条文补录2501.lean#L377) · [第 12 条 · 职责分工事项](条文补录801.lean#L506) · [第 13 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 14 条 · 明示途径核对](条文补录2701.lean#L285) · [第 15 条 · 义务](行为规范005.lean#L91) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 17 条 · 制定编制主体](条文补录2201.lean#L441) · [第 18 条 · 阶段义务](条文补录501.lean#L314) · [第 20 条 · 义务](行为规范005.lean#L95) · [第 23 条 · 并列行为核对](条文补录2301.lean#L432) · [第 24 条 · 条件义务](条文补录401.lean#L990) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L502) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 派员职责核对](条文补录2801.lean#L351) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L516) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L530) · [第 34 条 · 过半数](条文补录101.lean#L899) · [第 35 条 · 公告发布主体](条文补录2201.lean#L454) · [第 36 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 38 条 · 阶段义务](条文补录501.lean#L327) · [第 39 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L544) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 43 条 · 派员职责核对](条文补录2801.lean#L364) · [第 44 条 · 分句条件义务](条文补录601.lean#L768) · [第 45 条 · 阶段义务](条文补录501.lean#L340) · [第 46 条 · 报告报送要求](条文补录2401.lean#L206) · [第 47 条 · 数量下限](条文补录101.lean#L912) · [第 48 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 50 条 · 事前授权分支核对](条文补录3701.lean#L362) · [第 51 条 · 过半数](条文补录101.lean#L923) · [第 52 条 · 可选办理方式](条文补录3101.lean#L558) · [第 53 条 · 可选决策程序](条文补录3101.lean#L572) · [第 54 条 · 公告发布主体](条文补录2201.lean#L467) · [第 56 条 · 阶段义务](条文补录501.lean#L353) · [第 57 条 · 决定审批主体](条文补录2201.lean#L480) · [第 58 条 · 条件许可行为](条文补录901.lean#L558) · [第 59 条 · 条件义务](条文补录401.lean#L1003) · [第 60 条 · 期限余量](数值规则.lean#L627) · [第 63 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 64 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 65 条 · 决定审批主体](条文补录2201.lean#L493) · [第 67 条 · 过半数](条文补录101.lean#L938) · [第 71 条 · 许可条件与依据](条文补录2101.lean#L584) · [第 72 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 73 条 · 义务](行为规范005.lean#L99) · [第 74 条 · 条件义务](条文补录401.lean#L1016) · [第 76 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 77 条 · 登记备案要求](条文补录2401.lean#L219) · [第 78 条 · 阶段义务](条文补录501.lean#L366) · [第 79 条 · 及时办理](条文补录1201.lean#L741) · [第 80 条 · 日数余量](条文补录001.lean#L2184) · [第 83 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 85 条 · 任一情形](条文补录001.lean#L2200) · [第 86 条 · 义务](行为规范005.lean#L103) · [第 87 条 · 及时办理](条文补录1201.lean#L754) · [第 88 条 · 条件义务](条文补录401.lean#L1029) · [第 89 条 · 日数余量](条文补录001.lean#L2218) · [第 91 条 · 会同办理](条文补录1201.lean#L767) · [第 92 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 93 条 · 办理程度核对](条文补录2501.lean#L390) |
| [河北省地方金融监督管理条例](原文/河北省地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190) | 44 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 加强工作](条文补录1701.lean#L207) · [第 7 条 · 并列义务](条文补录401.lean#L1042) · [第 10 条 · 义务](行为规范005.lean#L110) · [第 11 条 · 条件义务](条文补录401.lean#L1055) · [第 12 条 · 义务](行为规范005.lean#L114) · [第 13 条 · 分项义务](条文补录301.lean#L1025) · [第 14 条 · 全部条件](条文补录001.lean#L2233) · [第 15 条 · 义务](行为规范005.lean#L118) · [第 17 条 · 比例上限](条文补录101.lean#L951) · [第 18 条 · 禁止行为](条文补录001.lean#L2253) · [第 20 条 · 比例上限](条文补录101.lean#L972) · [第 22 条 · 制定编制主体](条文补录2201.lean#L506) · [第 23 条 · 县级以上职责](条文补录701.lean#L1067) · [第 24 条 · 义务](行为规范005.lean#L122) · [第 27 条 · 义务](行为规范005.lean#L126) · [第 28 条 · 禁止](行为规范005.lean#L130) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 30 条 · 义务](行为规范005.lean#L134) · [第 31 条 · 义务](行为规范005.lean#L138) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 33 条 · 数量下限](条文补录101.lean#L991) · [第 34 条 · 义务](行为规范005.lean#L142) · [第 36 条 · 罚款区间](条文补录001.lean#L2274) · [第 37 条 · 罚款区间](条文补录001.lean#L2290) · [第 38 条 · 罚款区间](条文补录001.lean#L2307) · [第 39 条 · 罚款区间](条文补录001.lean#L2320) · [第 40 条 · 罚款区间](条文补录001.lean#L2334) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L291) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 43 条 · 罚款区间](数值规则.lean#L642) · [第 44 条 · 施行日](条文补录001.lean#L2347) |
| [河北省地方铁路条例](原文/河北省地方铁路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7) | 45 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 职责分工事项](条文补录801.lean#L521) · [第 4 条 · 义务](行为规范005.lean#L149) · [第 5 条 · 义务](行为规范005.lean#L153) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 7 条 · 规划方案核对](条文补录1401.lean#L429) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 9 条 · 分句条件义务](条文补录601.lean#L781) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 16 条 · 规定要求核对](条文补录1401.lean#L442) · [第 17 条 · 事后禁令分支核对](条文补录3701.lean#L376) · [第 18 条 · 条件义务](条文补录401.lean#L1068) · [第 19 条 · 条件禁止](条文补录401.lean#L1081) · [第 20 条 · 全部条件](条文补录001.lean#L2360) · [第 21 条 · 期限余量](数值规则.lean#L655) · [第 22 条 · 日数余量](条文补录001.lean#L2375) · [第 23 条 · 日数余量](条文补录001.lean#L2388) · [第 24 条 · 义务](行为规范005.lean#L157) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L403) · [第 27 条 · 义务](行为规范005.lean#L161) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 34 条 · 义务](行为规范005.lean#L165) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 36 条 · 义务](行为规范005.lean#L169) · [第 37 条 · 义务](行为规范005.lean#L173) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L305) · [第 39 条 · 条件义务](条文补录401.lean#L1094) · [第 40 条 · 罚款区间](条文补录001.lean#L2402) · [第 42 条 · 罚款区间](条文补录001.lean#L2415) · [第 43 条 · 责令事项核对](条文补录2601.lean#L82) · [第 44 条 · 责令事项核对](条文补录2601.lean#L96) |
| [河北省地热资源管理条例](原文/河北省地热资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3) | 27 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 4 条 · 制定编制主体](条文补录2201.lean#L519) · [第 5 条 · 并列原则核对](条文补录1401.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L536) · [第 7 条 · 分句条件义务](条文补录601.lean#L807) · [第 9 条 · 清单义务适用](条文补录2001.lean#L223) · [第 10 条 · 日数余量](条文补录001.lean#L2428) · [第 11 条 · 县级以上职责](条文补录701.lean#L1080) · [第 12 条 · 条件义务](条文补录401.lean#L1107) · [第 13 条 · 阶段义务](条文补录501.lean#L379) · [第 14 条 · 期限余量](数值规则.lean#L669) · [第 15 条 · 条件义务](条文补录401.lean#L1120) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 17 条 · 县级以上职责](条文补录701.lean#L1093) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 20 条 · 制定文件](条文补录1601.lean#L519) · [第 22 条 · 日数余量](条文补录001.lean#L2441) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 25 条 · 罚款区间](条文补录001.lean#L2455) · [第 26 条 · 依法履行事项核对](条文补录5501.lean#L54) |
| [河北省地质勘查管理条例](原文/河北省地质勘查管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8) | 53 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 并列原则核对](条文补录1401.lean#L468) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 阶段义务](条文补录501.lean#L392) · [第 6 条 · 两项禁止](条文补录601.lean#L820) · [第 7 条 · 并列行为核对](条文补录2301.lean#L446) · [第 8 条 · 全部条件](条文补录001.lean#L2475) · [第 9 条 · 期限余量](数值规则.lean#L682) · [第 10 条 · 条件义务](条文补录401.lean#L1133) · [第 12 条 · 分句条件义务](条文补录601.lean#L833) · [第 14 条 · 清单义务适用](条文补录2001.lean#L237) · [第 15 条 · 日数余量](条文补录001.lean#L2491) · [第 17 条 · 禁止](行为规范005.lean#L180) · [第 18 条 · 数量上限](条文补录101.lean#L1009) · [第 19 条 · 日数余量](条文补录001.lean#L2505) · [第 21 条 · 可选办理方式](条文补录3101.lean#L586) · [第 22 条 · 日数余量](条文补录001.lean#L2518) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L597) · [第 24 条 · 日数余量](条文补录001.lean#L2532) · [第 25 条 · 义务](行为规范005.lean#L184) · [第 28 条 · 并列行为核对](条文补录2301.lean#L460) · [第 30 条 · 条件下的两项禁止](条文补录601.lean#L846) · [第 31 条 · 分句条件禁止](条文补录601.lean#L859) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 35 条 · 全部条件](条文补录001.lean#L2547) · [第 36 条 · 符合要求核对](条文补录3801.lean#L96) · [第 37 条 · 清单义务适用](条文补录2001.lean#L251) · [第 38 条 · 日数余量](条文补录001.lean#L2565) · [第 40 条 · 罚款区间](条文补录001.lean#L2581) · [第 41 条 · 罚款区间](条文补录001.lean#L2598) · [第 42 条 · 罚款区间](条文补录002.lean#L14) · [第 43 条 · 限期指令核对](条文补录2601.lean#L110) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 45 条 · 罚款区间](条文补录002.lean#L31) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 48 条 · 条件许可行为](条文补录901.lean#L571) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L330) |
| [河北省地震安全性评价管理条例](原文/河北省地震安全性评价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b) | 20 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 直接负责事项](条文补录801.lean#L566) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 7 条 · 全部条件](条文补录002.lean#L44) · [第 8 条 · 普遍禁止](条文补录701.lean#L1106) · [第 9 条 · 分项义务](条文补录301.lean#L1045) · [第 10 条 · 阶段义务](条文补录501.lean#L405) · [第 11 条 · 期限余量](数值规则.lean#L695) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L416) · [第 14 条 · 县级以上职责](条文补录701.lean#L1119) · [第 15 条 · 义务](行为规范005.lean#L191) · [第 16 条 · 义务](行为规范005.lean#L195) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L347) · [第 18 条 · 任一情形](条文补录002.lean#L59) · [第 19 条 · 罚款区间](条文补录002.lean#L74) |
| [河北省城乡生活垃圾分类管理条例](原文/河北省城乡生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa) | 67 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 4 条 · 义务](行为规范005.lean#L202) · [第 5 条 · 义务](行为规范005.lean#L206) · [第 6 条 · 县级以上职责](条文补录701.lean#L1132) · [第 7 条 · 明示途径核对](条文补录2701.lean#L324) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 9 条 · 县级以上职责](条文补录701.lean#L1145) · [第 10 条 · 义务](行为规范005.lean#L210) · [第 11 条 · 义务](行为规范005.lean#L214) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L377) · [第 13 条 · 并列原则核对](条文补录1401.lean#L481) · [第 14 条 · 条件义务](条文补录401.lean#L1146) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 16 条 · 条件义务](条文补录401.lean#L1159) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 18 条 · 义务](行为规范005.lean#L218) · [第 19 条 · 县级以上职责](条文补录701.lean#L1158) · [第 21 条 · 县级以上职责](条文补录701.lean#L1171) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L1184) · [第 29 条 · 分项义务](条文补录301.lean#L1065) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 31 条 · 规定要求核对](条文补录1401.lean#L494) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 34 条 · 分项义务](条文补录301.lean#L1085) · [第 35 条 · 条件权利行使](条文补录901.lean#L584) · [第 37 条 · 分项义务](条文补录301.lean#L1107) · [第 38 条 · 县级以上职责](条文补录701.lean#L1197) · [第 39 条 · 义务](行为规范005.lean#L222) · [第 40 条 · 义务](行为规范005.lean#L226) · [第 41 条 · 义务](行为规范005.lean#L230) · [第 42 条 · 义务](行为规范005.lean#L234) · [第 43 条 · 义务](行为规范005.lean#L238) · [第 44 条 · 义务](行为规范005.lean#L242) · [第 45 条 · 并列两项任务](条文补录1101.lean#L494) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 48 条 · 义务](行为规范005.lean#L246) · [第 49 条 · 义务](行为规范005.lean#L250) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 52 条 · 义务](行为规范005.lean#L254) · [第 53 条 · 分句条件义务](条文补录601.lean#L898) · [第 54 条 · 主体许可行为](条文补录901.lean#L597) · [第 55 条 · 义务](行为规范005.lean#L258) · [第 56 条 · 主体权利行使](条文补录901.lean#L610) · [第 57 条 · 义务](行为规范005.lean#L262) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 59 条 · 罚款区间](条文补录002.lean#L87) · [第 60 条 · 罚款区间](条文补录002.lean#L100) · [第 61 条 · 罚款区间](数值规则.lean#L708) · [第 62 条 · 罚款区间](条文补录002.lean#L113) · [第 63 条 · 罚款区间](条文补录002.lean#L126) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L676) |
| [河北省城乡规划条例](原文/河北省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd) | 87 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 并列原则核对](条文补录1401.lean#L507) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 7 条 · 义务](行为规范005.lean#L269) · [第 8 条 · 直接负责事项](条文补录801.lean#L581) · [第 9 条 · 各级职责](条文补录701.lean#L1210) · [第 10 条 · 分句条件义务](条文补录601.lean#L911) · [第 11 条 · 县级以上职责](条文补录701.lean#L1223) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L636) · [第 13 条 · 决定审批主体](条文补录2201.lean#L532) · [第 15 条 · 阶段义务](条文补录501.lean#L418) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 20 条 · 规定要求核对](条文补录1401.lean#L520) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 23 条 · 开展活动](条文补录1701.lean#L220) · [第 24 条 · 义务](行为规范005.lean#L273) · [第 25 条 · 阶段义务](条文补录501.lean#L431) · [第 26 条 · 编制文件](条文补录1601.lean#L532) · [第 27 条 · 数量下限](条文补录101.lean#L1021) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 33 条 · 条件义务](条文补录401.lean#L1172) · [第 34 条 · 普遍禁止](条文补录701.lean#L1236) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 36 条 · 条件义务](条文补录401.lean#L1185) · [第 37 条 · 义务](行为规范005.lean#L277) · [第 38 条 · 组织活动](条文补录1701.lean#L233) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 41 条 · 工作日数余量](条文补录002.lean#L141) · [第 42 条 · 义务](行为规范005.lean#L281) · [第 45 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 46 条 · 条件义务](条文补录401.lean#L1198) · [第 47 条 · 禁止](行为规范005.lean#L285) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 58 条 · 并列行为核对](条文补录2301.lean#L474) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 62 条 · 期限余量](数值规则.lean#L721) · [第 63 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 64 条 · 规定要求核对](条文补录1401.lean#L533) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 69 条 · 义务](行为规范005.lean#L289) · [第 70 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 71 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 73 条 · 制定编制主体](条文补录2201.lean#L545) · [第 74 条 · 义务](行为规范005.lean#L293) · [第 75 条 · 及时办理](条文补录1201.lean#L832) · [第 78 条 · 罚款区间](条文补录002.lean#L155) · [第 79 条 · 罚款区间](条文补录002.lean#L168) · [第 80 条 · 罚款区间](条文补录002.lean#L181) · [第 82 条 · 责令事项核对](条文补录2601.lean#L124) · [第 83 条 · 日数余量](条文补录002.lean#L194) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 85 条 · 制定编制主体](条文补录2201.lean#L558) |
| [河北省城市地下管网条例](原文/河北省城市地下管网条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648) | 59 | [第 4 条 · 并列原则核对](条文补录1401.lean#L546) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 加强工作](条文补录1701.lean#L246) · [第 8 条 · 并列三项任务](条文补录1101.lean#L507) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 11 条 · 规定要求核对](条文补录1401.lean#L559) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 13 条 · 及时办理](条文补录1201.lean#L845) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L432) · [第 16 条 · 禁止](行为规范005.lean#L300) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 19 条 · 条件义务](条文补录401.lean#L1211) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 22 条 · 分项义务](条文补录301.lean#L1129) · [第 23 条 · 分项义务](条文补录301.lean#L1149) · [第 24 条 · 分项义务](条文补录301.lean#L1169) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 27 条 · 日数余量](条文补录002.lean#L208) · [第 28 条 · 条件义务](条文补录401.lean#L1224) · [第 29 条 · 数量下限](条文补录101.lean#L1033) · [第 30 条 · 义务](行为规范005.lean#L304) · [第 31 条 · 日数余量](条文补录002.lean#L222) · [第 32 条 · 衔接关系核对](条文补录2701.lean#L363) · [第 34 条 · 规定要求核对](条文补录1401.lean#L572) · [第 36 条 · 义务](行为规范005.lean#L308) · [第 37 条 · 周期办理](条文补录1201.lean#L858) · [第 39 条 · 分项义务](条文补录301.lean#L1191) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L871) · [第 41 条 · 禁止行为](条文补录002.lean#L236) · [第 42 条 · 周期办理](条文补录1201.lean#L884) · [第 43 条 · 会同办理](条文补录1201.lean#L897) · [第 44 条 · 义务](行为规范005.lean#L312) · [第 45 条 · 条件义务](条文补录401.lean#L1237) · [第 46 条 · 日数余量](条文补录002.lean#L255) · [第 48 条 · 义务](行为规范005.lean#L316) · [第 49 条 · 义务](行为规范005.lean#L320) · [第 50 条 · 义务](行为规范005.lean#L324) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L361) · [第 52 条 · 任一情形](条文补录002.lean#L270) · [第 53 条 · 任一情形](条文补录002.lean#L286) · [第 54 条 · 罚款区间](条文补录002.lean#L305) · [第 55 条 · 罚款区间](数值规则.lean#L735) · [第 56 条 · 罚款区间](条文补录002.lean#L323) |
| [河北省城市市容和环境卫生条例](原文/河北省城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f) | 51 | [第 3 条 · 直接负责事项](条文补录801.lean#L611) · [第 4 条 · 义务](行为规范005.lean#L331) · [第 5 条 · 义务](行为规范005.lean#L335) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 8 条 · 办理管理主体](条文补录2201.lean#L571) · [第 9 条 · 义务](行为规范005.lean#L339) · [第 10 条 · 依规办理核对](条文补录3801.lean#L138) · [第 11 条 · 义务](行为规范005.lean#L343) · [第 13 条 · 罚款区间](条文补录002.lean#L336) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 17 条 · 罚款区间](条文补录002.lean#L354) · [第 18 条 · 罚款区间](条文补录002.lean#L367) · [第 19 条 · 期限余量](数值规则.lean#L748) · [第 20 条 · 罚款区间](条文补录002.lean#L382) · [第 22 条 · 罚款区间](条文补录002.lean#L397) · [第 23 条 · 可选决策程序](条文补录3101.lean#L600) · [第 24 条 · 罚款区间](条文补录002.lean#L411) · [第 27 条 · 义务](行为规范005.lean#L347) · [第 28 条 · 并列行为核对](条文补录2301.lean#L488) · [第 29 条 · 条件义务](条文补录401.lean#L1250) · [第 31 条 · 罚款区间](条文补录002.lean#L426) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L910) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 36 条 · 罚款区间](条文补录002.lean#L440) · [第 37 条 · 罚款区间](条文补录002.lean#L454) · [第 38 条 · 义务](行为规范005.lean#L351) · [第 39 条 · 罚款区间](条文补录002.lean#L467) · [第 40 条 · 罚款区间](条文补录002.lean#L486) · [第 41 条 · 鼓励事项](条文补录1501.lean#L586) · [第 42 条 · 罚款区间](条文补录002.lean#L500) · [第 43 条 · 条件义务](条文补录401.lean#L1263) · [第 44 条 · 义务](行为规范005.lean#L355) · [第 46 条 · 义务](行为规范005.lean#L359) · [第 47 条 · 义务](行为规范005.lean#L363) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L138) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) |
| [河北省基本农田保护条例](原文/河北省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6) | 30 | [第 2 条 · 义务](行为规范005.lean#L370) · [第 3 条 · 职责分工事项](条文补录801.lean#L626) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 5 条 · 并列行为核对](条文补录2301.lean#L502) · [第 11 条 · 阶段义务](条文补录501.lean#L444) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L923) · [第 14 条 · 禁止行为](条文补录002.lean#L513) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L950) · [第 16 条 · 义务](行为规范005.lean#L374) · [第 17 条 · 义务](行为规范005.lean#L378) · [第 18 条 · 义务](行为规范005.lean#L382) · [第 19 条 · 分句条件义务](条文补录601.lean#L963) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 21 条 · 罚款区间](条文补录002.lean#L532) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 23 条 · 倍数罚款](条文补录101.lean#L1045) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 27 条 · 罚款区间](数值规则.lean#L762) · [第 29 条 · 列举行为行政处分核对](条文补录3401.lean#L152) |
| [河北省多元化解纠纷条例](原文/河北省多元化解纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3) | 71 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 4 条 · 清单义务适用](条文补录2001.lean#L265) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 8 条 · 各级职责](条文补录701.lean#L1249) · [第 9 条 · 各级职责](条文补录701.lean#L1262) · [第 10 条 · 及时办理](条文补录1201.lean#L936) · [第 11 条 · 各级职责](条文补录701.lean#L1275) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 13 条 · 义务](行为规范001.lean#L732) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 17 条 · 并列三项任务](条文补录1101.lean#L520) · [第 20 条 · 义务](行为规范001.lean#L736) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 22 条 · 乡镇和街道职责](条文补录701.lean#L1288) · [第 23 条 · 义务](行为规范001.lean#L740) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 28 条 · 分句条件义务](条文补录601.lean#L976) · [第 29 条 · 逐项权限核对](条文补录4301.lean#L188) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 31 条 · 鼓励事项](条文补录1501.lean#L600) · [第 33 条 · 可选办理方式](条文补录3101.lean#L614) · [第 35 条 · 义务](行为规范001.lean#L744) · [第 36 条 · 分句条件义务](条文补录601.lean#L989) · [第 37 条 · 可选办理方式](条文补录3101.lean#L628) · [第 38 条 · 可选办理方式](条文补录3101.lean#L642) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L488) · [第 42 条 · 条件义务](条文补录401.lean#L1276) · [第 44 条 · 条件义务](条文补录401.lean#L1289) · [第 45 条 · 条件义务](条文补录401.lean#L1302) · [第 46 条 · 鼓励事项](条文补录1501.lean#L614) · [第 47 条 · 可选申请及提议](条文补录3101.lean#L656) · [第 48 条 · 条件义务](条文补录401.lean#L1315) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 51 条 · 依法许可事项核对](条文补录5501.lean#L68) · [第 52 条 · 义务](行为规范001.lean#L748) · [第 55 条 · 主体许可行为](条文补录901.lean#L623) · [第 56 条 · 分句条件义务](条文补录601.lean#L1015) · [第 57 条 · 各级职责](条文补录701.lean#L1301) · [第 58 条 · 义务](行为规范001.lean#L752) · [第 59 条 · 鼓励与支持事项](条文补录1501.lean#L628) · [第 60 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 61 条 · 并列三项任务](条文补录1101.lean#L533) · [第 62 条 · 义务](行为规范001.lean#L756) · [第 63 条 · 义务](行为规范001.lean#L760) · [第 64 条 · 义务](行为规范001.lean#L764) · [第 66 条 · 条件许可行为](条文补录901.lean#L636) · [第 67 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 69 条 · 列举情形择一核对](条文补录4201.lean#L389) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L403) |
| [河北省大气污染防治条例](原文/河北省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba) | 75 | [第 2 条 · 地域和事项](条文补录301.lean#L1213) · [第 4 条 · 县级以上职责](条文补录701.lean#L1314) · [第 6 条 · 义务](行为规范005.lean#L389) · [第 7 条 · 义务](行为规范005.lean#L393) · [第 8 条 · 县级以上职责](条文补录701.lean#L1327) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 10 条 · 义务](行为规范005.lean#L397) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 12 条 · 义务](行为规范005.lean#L401) · [第 13 条 · 义务](行为规范005.lean#L405) · [第 14 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 20 条 · 义务](行为规范005.lean#L409) · [第 21 条 · 义务](行为规范005.lean#L413) · [第 22 条 · 义务](行为规范005.lean#L417) · [第 24 条 · 义务](行为规范005.lean#L421) · [第 25 条 · 义务](行为规范005.lean#L425) · [第 30 条 · 任一情形](条文补录002.lean#L545) · [第 31 条 · 并列行为核对](条文补录2301.lean#L516) · [第 32 条 · 分句条件义务](条文补录601.lean#L1028) · [第 33 条 · 条件义务](条文补录401.lean#L1328) · [第 34 条 · 义务](行为规范005.lean#L429) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 36 条 · 并列行为核对](条文补录2301.lean#L530) · [第 37 条 · 分句条件义务](条文补录601.lean#L1041) · [第 39 条 · 阶段义务](条文补录501.lean#L457) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 41 条 · 义务](行为规范005.lean#L433) · [第 43 条 · 条件禁止](条文补录401.lean#L1341) · [第 44 条 · 履行时间限定核对](条文补录6201.lean#L122) · [第 45 条 · 县级以上职责](条文补录701.lean#L1340) · [第 47 条 · 标准规范核对](条文补录1401.lean#L585) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 52 条 · 义务](行为规范005.lean#L437) · [第 53 条 · 各级职责](条文补录701.lean#L1353) · [第 54 条 · 义务](行为规范005.lean#L441) · [第 55 条 · 条件义务](条文补录401.lean#L1354) · [第 57 条 · 阶段义务](条文补录501.lean#L470) · [第 58 条 · 义务](行为规范005.lean#L445) · [第 59 条 · 义务](行为规范005.lean#L449) · [第 60 条 · 义务](行为规范005.lean#L453) · [第 61 条 · 义务](行为规范005.lean#L457) · [第 62 条 · 层级权限核对](条文补录4701.lean#L208) · [第 63 条 · 并列两项任务](条文补录1101.lean#L546) · [第 64 条 · 公示公开要求](条文补录2401.lean#L232) · [第 66 条 · 主体权利行使](条文补录901.lean#L649) · [第 67 条 · 义务](行为规范005.lean#L461) · [第 68 条 · 义务](行为规范005.lean#L465) · [第 69 条 · 义务](行为规范005.lean#L469) · [第 70 条 · 条件义务](条文补录401.lean#L1367) · [第 71 条 · 可选申请及提议](条文补录3101.lean#L684) · [第 72 条 · 义务](行为规范005.lean#L473) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L741) |
| [河北省大运河文化遗产保护利用条例](原文/河北省大运河文化遗产保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322) | 65 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 并列原则核对](条文补录1401.lean#L598) · [第 4 条 · 协助职责核对](条文补录2801.lean#L416) · [第 6 条 · 义务](行为规范005.lean#L480) · [第 7 条 · 义务](行为规范005.lean#L484) · [第 8 条 · 义务](行为规范005.lean#L488) · [第 9 条 · 义务](行为规范005.lean#L492) · [第 11 条 · 义务](行为规范005.lean#L496) · [第 12 条 · 义务](行为规范005.lean#L500) · [第 14 条 · 义务](行为规范005.lean#L504) · [第 15 条 · 义务](行为规范005.lean#L508) · [第 16 条 · 并列义务](条文补录401.lean#L1380) · [第 17 条 · 义务](行为规范005.lean#L512) · [第 18 条 · 义务](行为规范005.lean#L516) · [第 20 条 · 义务](行为规范005.lean#L520) · [第 21 条 · 条件义务](条文补录401.lean#L1393) · [第 22 条 · 清单义务适用](条文补录2001.lean#L279) · [第 23 条 · 立即办理](条文补录1201.lean#L949) · [第 24 条 · 义务](行为规范005.lean#L524) · [第 25 条 · 义务](行为规范005.lean#L528) · [第 26 条 · 义务](行为规范005.lean#L532) · [第 27 条 · 义务](行为规范005.lean#L536) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L204) · [第 29 条 · 义务](行为规范005.lean#L540) · [第 30 条 · 义务](行为规范005.lean#L544) · [第 31 条 · 义务](行为规范005.lean#L548) · [第 32 条 · 义务](行为规范005.lean#L552) · [第 33 条 · 义务](行为规范005.lean#L556) · [第 34 条 · 义务](行为规范005.lean#L560) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 36 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 37 条 · 鼓励事项](条文补录1501.lean#L642) · [第 38 条 · 并列原则核对](条文补录1401.lean#L611) · [第 39 条 · 义务](行为规范005.lean#L564) · [第 40 条 · 义务](行为规范005.lean#L568) · [第 41 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 42 条 · 义务](行为规范005.lean#L572) · [第 43 条 · 义务](行为规范005.lean#L576) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 45 条 · 义务](行为规范005.lean#L580) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 47 条 · 义务](行为规范005.lean#L584) · [第 49 条 · 义务](行为规范005.lean#L588) · [第 50 条 · 义务](行为规范005.lean#L592) · [第 51 条 · 义务](行为规范005.lean#L596) · [第 52 条 · 义务](行为规范005.lean#L600) · [第 53 条 · 义务](行为规范005.lean#L604) · [第 54 条 · 主体许可行为](条文补录901.lean#L662) · [第 57 条 · 可选申请及提议](条文补录3101.lean#L698) · [第 58 条 · 列举行为处分核对](条文补录3401.lean#L166) · [第 59 条 · 责令事项核对](条文补录2601.lean#L138) · [第 60 条 · 罚款区间](数值规则.lean#L775) · [第 61 条 · 罚款区间](条文补录002.lean#L562) · [第 62 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 64 条 · 责任转致核对](条文补录3301.lean#L124) · [第 65 条 · 施行日](条文补录002.lean#L575) |
| [河北省奖励和保护见义勇为条例](原文/河北省奖励和保护见义勇为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954) | 42 | [第 3 条 · 地域和事项](条文补录301.lean#L1229) · [第 5 条 · 直接负责事项](条文补录801.lean#L641) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 7 条 · 鼓励事项](条文补录1501.lean#L656) · [第 8 条 · 及时办理](条文补录1201.lean#L962) · [第 9 条 · 鼓励事项](条文补录1501.lean#L670) · [第 10 条 · 任一情形](条文补录002.lean#L588) · [第 11 条 · 条件义务](条文补录401.lean#L1406) · [第 13 条 · 日数余量](条文补录002.lean#L605) · [第 14 条 · 数量下限](条文补录101.lean#L1059) · [第 15 条 · 期限余量](数值规则.lean#L788) · [第 16 条 · 日数余量](条文补录002.lean#L618) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L712) · [第 20 条 · 主体许可行为](条文补录901.lean#L675) · [第 22 条 · 义务](行为规范005.lean#L611) · [第 23 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 25 条 · 鼓励事项](条文补录1501.lean#L684) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 29 条 · 条件义务](条文补录401.lean#L1419) · [第 30 条 · 行动优先性核对](条文补录2501.lean#L481) · [第 32 条 · 鼓励事项](条文补录1501.lean#L698) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L530) · [第 36 条 · 明示途径核对](条文补录2701.lean#L441) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L780) |
| [河北省妇女权益保障条例](原文/河北省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L1245) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L429) · [第 5 条 · 义务](行为规范005.lean#L618) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 8 条 · 条件义务](条文补录401.lean#L1432) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L494) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 14 条 · 义务](行为规范005.lean#L622) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L507) · [第 16 条 · 义务](行为规范005.lean#L626) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L1054) · [第 18 条 · 义务](行为规范005.lean#L630) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 22 条 · 分句条件禁止](条文补录601.lean#L1067) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 26 条 · 并列两项任务](条文补录1101.lean#L559) · [第 28 条 · 义务](行为规范005.lean#L634) · [第 29 条 · 义务](行为规范005.lean#L638) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L376) · [第 31 条 · 义务](行为规范005.lean#L642) · [第 33 条 · 义务](行为规范005.lean#L646) · [第 34 条 · 条件义务](条文补录401.lean#L1445) · [第 35 条 · 条件义务](条文补录401.lean#L1458) · [第 36 条 · 及时办理](条文补录1201.lean#L975) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 38 条 · 义务](行为规范005.lean#L650) · [第 39 条 · 义务](行为规范005.lean#L654) · [第 41 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L1080) · [第 43 条 · 条件许可行为](条文补录901.lean#L688) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 50 条 · 期限余量](数值规则.lean#L801) |
| [河北省学校安全条例](原文/河北省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f) | 72 | [第 2 条 · 地域和事项](条文补录301.lean#L1261) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L771) · [第 5 条 · 层级履行核对](条文补录4701.lean#L223) · [第 7 条 · 村居委员会职责](条文补录701.lean#L1366) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 9 条 · 义务](行为规范001.lean#L775) · [第 10 条 · 规定要求核对](条文补录1401.lean#L624) · [第 11 条 · 义务](行为规范001.lean#L779) · [第 12 条 · 义务](行为规范001.lean#L783) · [第 19 条 · 直接负责事项](条文补录801.lean#L656) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 23 条 · 义务](行为规范001.lean#L787) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 25 条 · 义务](行为规范001.lean#L791) · [第 28 条 · 义务](行为规范001.lean#L795) · [第 29 条 · 义务](行为规范001.lean#L799) · [第 30 条 · 义务](行为规范001.lean#L803) · [第 31 条 · 条件义务](条文补录401.lean#L1471) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 33 条 · 条件义务](条文补录401.lean#L1484) · [第 34 条 · 义务](行为规范001.lean#L807) · [第 35 条 · 义务](行为规范001.lean#L811) · [第 36 条 · 义务](行为规范001.lean#L815) · [第 37 条 · 义务](行为规范001.lean#L819) · [第 39 条 · 条件义务](条文补录401.lean#L1497) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 42 条 · 义务](行为规范001.lean#L823) · [第 43 条 · 义务](行为规范001.lean#L827) · [第 44 条 · 鼓励事项](条文补录1501.lean#L712) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 46 条 · 义务](行为规范001.lean#L831) · [第 47 条 · 义务](行为规范001.lean#L835) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 49 条 · 及时办理](条文补录1201.lean#L1001) · [第 51 条 · 分句条件义务](条文补录601.lean#L1093) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 55 条 · 条件义务](条文补录401.lean#L1510) · [第 56 条 · 义务](行为规范001.lean#L839) · [第 57 条 · 阶段义务](条文补录501.lean#L483) · [第 58 条 · 义务](行为规范001.lean#L843) · [第 59 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 61 条 · 组织职责核对](条文补录2801.lean#L442) · [第 62 条 · 乡镇和街道职责](条文补录701.lean#L1379) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L845) |
| [河北省安全生产条例](原文/河北省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e) | 100 | [第 4 条 · 义务](行为规范005.lean#L661) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L671) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L282) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 9 条 · 直接负责事项](条文补录801.lean#L686) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 11 条 · 县级以上职责](条文补录701.lean#L1392) · [第 12 条 · 义务](行为规范005.lean#L665) · [第 14 条 · 义务](行为规范005.lean#L669) · [第 16 条 · 清单义务适用](条文补录2001.lean#L293) · [第 18 条 · 数量下限](条文补录101.lean#L1070) · [第 21 条 · 义务](行为规范005.lean#L673) · [第 22 条 · 义务](行为规范005.lean#L677) · [第 23 条 · 义务](行为规范005.lean#L681) · [第 24 条 · 义务](行为规范005.lean#L685) · [第 27 条 · 义务](行为规范005.lean#L689) · [第 29 条 · 制定编制主体](条文补录2201.lean#L584) · [第 32 条 · 逐年办理](条文补录1201.lean#L1014) · [第 33 条 · 数量下限](条文补录101.lean#L1086) · [第 34 条 · 并列行为核对](条文补录2301.lean#L544) · [第 38 条 · 义务](行为规范005.lean#L693) · [第 42 条 · 并列两项任务](条文补录1101.lean#L572) · [第 44 条 · 义务](行为规范005.lean#L697) · [第 47 条 · 条件下的义务与禁止](条文补录601.lean#L1106) · [第 49 条 · 义务](行为规范005.lean#L701) · [第 50 条 · 分项义务](条文补录301.lean#L1279) · [第 51 条 · 禁止行为](条文补录002.lean#L631) · [第 52 条 · 及时办理](条文补录1201.lean#L1027) · [第 54 条 · 义务](行为规范005.lean#L705) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 56 条 · 分项义务](条文补录301.lean#L1301) · [第 57 条 · 县级以上职责](条文补录701.lean#L1405) · [第 58 条 · 义务](行为规范005.lean#L709) · [第 59 条 · 义务](行为规范005.lean#L713) · [第 60 条 · 义务](行为规范005.lean#L717) · [第 61 条 · 义务](行为规范005.lean#L721) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 63 条 · 义务](行为规范005.lean#L725) · [第 64 条 · 义务](行为规范005.lean#L729) · [第 65 条 · 并列义务](条文补录401.lean#L1523) · [第 66 条 · 义务](行为规范005.lean#L733) · [第 68 条 · 县级以上职责](条文补录701.lean#L1418) · [第 70 条 · 义务](行为规范005.lean#L737) · [第 71 条 · 县级以上职责](条文补录701.lean#L1431) · [第 72 条 · 义务](行为规范005.lean#L741) · [第 73 条 · 义务](行为规范005.lean#L745) · [第 74 条 · 义务](行为规范005.lean#L749) · [第 75 条 · 义务](行为规范005.lean#L753) · [第 77 条 · 阶段义务](条文补录501.lean#L496) · [第 79 条 · 普遍禁止](条文补录701.lean#L1444) · [第 80 条 · 义务](行为规范005.lean#L757) · [第 81 条 · 义务](行为规范005.lean#L761) · [第 82 条 · 罚款区间](条文补录002.lean#L650) · [第 83 条 · 罚款区间](条文补录002.lean#L666) · [第 84 条 · 罚款区间](条文补录002.lean#L680) · [第 86 条 · 罚款区间](条文补录002.lean#L694) · [第 87 条 · 罚款区间](条文补录002.lean#L707) · [第 88 条 · 罚款区间](数值规则.lean#L815) · [第 89 条 · 罚款区间](条文补录002.lean#L720) · [第 90 条 · 罚款区间](条文补录002.lean#L736) · [第 91 条 · 罚款区间](条文补录002.lean#L751) · [第 92 条 · 罚款区间](条文补录002.lean#L775) · [第 94 条 · 罚款区间](条文补录002.lean#L788) · [第 95 条 · 罚款区间](条文补录002.lean#L802) · [第 96 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 97 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 100 条 · 施行日](条文补录002.lean#L816) |
| [河北省宗教事务条例](原文/河北省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125) | 76 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 3 条 · 两项禁止](条文补录601.lean#L1119) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 7 条 · 义务](行为规范005.lean#L768) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 9 条 · 义务](行为规范005.lean#L772) · [第 10 条 · 义务](行为规范005.lean#L776) · [第 11 条 · 义务](行为规范005.lean#L780) · [第 12 条 · 义务](行为规范005.lean#L784) · [第 14 条 · 期限余量](数值规则.lean#L828) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L402) · [第 18 条 · 制定编制主体](条文补录2201.lean#L597) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 20 条 · 日数余量](条文补录002.lean#L829) · [第 21 条 · 阶段义务](条文补录501.lean#L509) · [第 22 条 · 条件义务](条文补录401.lean#L1536) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 24 条 · 并列三项任务](条文补录1101.lean#L585) · [第 28 条 · 日数余量](条文补录002.lean#L843) · [第 29 条 · 协调关系核对](条文补录2701.lean#L480) · [第 31 条 · 周期办理](条文补录1201.lean#L1040) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 33 条 · 条件禁止](条文补录401.lean#L1549) · [第 34 条 · 并列两项任务](条文补录1101.lean#L598) · [第 37 条 · 并列行为核对](条文补录2301.lean#L558) · [第 38 条 · 义务](行为规范005.lean#L788) · [第 39 条 · 登记备案要求](条文补录2401.lean#L245) · [第 42 条 · 日数余量](条文补录002.lean#L857) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 45 条 · 会同办理](条文补录1201.lean#L1053) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L220) · [第 49 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 50 条 · 普遍禁止](条文补录701.lean#L1457) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 53 条 · 义务](行为规范005.lean#L792) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 55 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 56 条 · 阶段禁止](条文补录501.lean#L522) · [第 57 条 · 义务](行为规范005.lean#L796) · [第 58 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 59 条 · 条件义务](条文补录401.lean#L1562) · [第 60 条 · 协助职责核对](条文补录2801.lean#L468) · [第 61 条 · 义务](行为规范005.lean#L800) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 64 条 · 罚款区间](条文补录002.lean#L871) · [第 65 条 · 列举行为择一核对](条文补录4201.lean#L431) · [第 66 条 · 罚款上限](条文补录101.lean#L1099) · [第 67 条 · 罚款区间](条文补录002.lean#L885) · [第 68 条 · 罚款区间](条文补录002.lean#L898) · [第 69 条 · 罚款区间](条文补录002.lean#L913) · [第 70 条 · 倍数罚款](条文补录101.lean#L1110) · [第 73 条 · 罚款上限](条文补录101.lean#L1124) · [第 75 条 · 法律行政法规转致](条文补录1001.lean#L884) · [第 76 条 · 施行日](条文补录002.lean#L926) |
| [河北省实施《中华人民共和国义务教育法》办法](原文/河北省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad) | 63 | [第 2 条 · 县级以上职责](条文补录701.lean#L1470) · [第 4 条 · 办理程度核对](条文补录2501.lean#L546) · [第 5 条 · 职责分工事项](条文补录801.lean#L701) · [第 6 条 · 义务](行为规范001.lean#L850) · [第 7 条 · 义务](行为规范001.lean#L854) · [第 8 条 · 鼓励事项](条文补录1501.lean#L726) · [第 9 条 · 年满周岁](条文补录101.lean#L1136) · [第 10 条 · 义务](行为规范001.lean#L858) · [第 11 条 · 及时办理](条文补录1201.lean#L1066) · [第 12 条 · 义务](行为规范001.lean#L862) · [第 13 条 · 义务](行为规范001.lean#L866) · [第 14 条 · 分句条件义务](条文补录601.lean#L1132) · [第 15 条 · 规定要求核对](条文补录1401.lean#L637) · [第 16 条 · 义务](行为规范001.lean#L870) · [第 17 条 · 规定要求核对](条文补录1401.lean#L650) · [第 18 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 19 条 · 普遍禁止](条文补录701.lean#L1483) · [第 20 条 · 义务](行为规范001.lean#L874) · [第 21 条 · 义务](行为规范001.lean#L878) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 23 条 · 义务](行为规范001.lean#L882) · [第 26 条 · 禁止](行为规范001.lean#L886) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 29 条 · 禁止](行为规范001.lean#L890) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 33 条 · 义务](行为规范001.lean#L894) · [第 34 条 · 义务](行为规范001.lean#L898) · [第 35 条 · 推进职责核对](条文补录2801.lean#L481) · [第 36 条 · 义务](行为规范001.lean#L902) · [第 37 条 · 义务](行为规范001.lean#L906) · [第 38 条 · 义务](行为规范001.lean#L910) · [第 39 条 · 义务](行为规范001.lean#L914) · [第 41 条 · 义务](行为规范001.lean#L918) · [第 42 条 · 两项禁止](条文补录601.lean#L1145) · [第 43 条 · 义务](行为规范001.lean#L922) · [第 44 条 · 义务](行为规范001.lean#L926) · [第 45 条 · 义务](行为规范001.lean#L930) · [第 46 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 48 条 · 禁止](行为规范001.lean#L934) · [第 49 条 · 并列行为核对](条文补录2301.lean#L572) · [第 50 条 · 并列行为核对](条文补录2301.lean#L586) · [第 51 条 · 义务与禁止](条文补录601.lean#L1158) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 55 条 · 列举情形择一核对](条文补录4201.lean#L445) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L459) |
| [河北省实施《中华人民共和国人民防空法》办法](原文/河北省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db) | 33 | [第 4 条 · 义务](行为规范005.lean#L807) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L1079) · [第 9 条 · 义务](行为规范005.lean#L811) · [第 10 条 · 义务](行为规范005.lean#L815) · [第 16 条 · 义务](行为规范005.lean#L819) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 24 条 · 义务](行为规范005.lean#L823) · [第 27 条 · 义务](行为规范005.lean#L827) · [第 30 条 · 罚款区间](数值规则.lean#L842) · [第 32 条 · 条件许可行为](条文补录901.lean#L701) |
| [河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14) | 51 | [第 5 条 · 义务](行为规范005.lean#L834) · [第 6 条 · 义务](行为规范005.lean#L838) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L236) · [第 8 条 · 分项义务](条文补录301.lean#L1322) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 10 条 · 各级职责](条文补录701.lean#L1496) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L544) · [第 12 条 · 条件义务](条文补录401.lean#L1575) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 14 条 · 条件许可行为](条文补录901.lean#L714) · [第 16 条 · 条件许可行为](条文补录901.lean#L727) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 18 条 · 报告报送要求](条文补录2401.lean#L258) · [第 20 条 · 办理程度核对](条文补录2501.lean#L559) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L494) · [第 22 条 · 主体许可行为](条文补录901.lean#L740) · [第 23 条 · 同一记录可选事项核对](条文补录6701.lean#L203) · [第 25 条 · 义务](行为规范005.lean#L842) · [第 26 条 · 条件许可行为](条文补录901.lean#L753) · [第 28 条 · 当时授权分支核对](条文补录3701.lean#L558) · [第 31 条 · 主体许可行为](条文补录901.lean#L766) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L327) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 37 条 · 义务](行为规范005.lean#L846) · [第 38 条 · 及时办理](条文补录1201.lean#L1092) · [第 39 条 · 义务](行为规范005.lean#L850) · [第 40 条 · 义务](行为规范005.lean#L854) · [第 41 条 · 阶段义务](条文补录501.lean#L535) · [第 42 条 · 立即办理](条文补录1201.lean#L1105) · [第 44 条 · 明示途径核对](条文补录2701.lean#L493) · [第 45 条 · 义务](行为规范005.lean#L858) · [第 47 条 · 阶段义务](条文补录501.lean#L548) · [第 48 条 · 条件义务](条文补录401.lean#L1588) · [第 49 条 · 主体权利行使](条文补录901.lean#L779) · [第 50 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 51 条 · 施行日](条文补录002.lean#L939) |
| [河北省实施《中华人民共和国农业技术推广法》办法](原文/河北省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5) | 22 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 义务](行为规范001.lean#L941) · [第 5 条 · 各级职责](条文补录701.lean#L1509) · [第 6 条 · 义务](行为规范001.lean#L945) · [第 7 条 · 比例下限](条文补录101.lean#L1150) · [第 8 条 · 两项禁止](条文补录601.lean#L1171) · [第 9 条 · 征求职责核对](条文补录2801.lean#L507) · [第 10 条 · 数量下限](条文补录101.lean#L1164) · [第 11 条 · 数量下限](条文补录101.lean#L1175) · [第 12 条 · 义务](行为规范001.lean#L949) · [第 13 条 · 义务](行为规范001.lean#L953) · [第 16 条 · 主体权利行使](条文补录901.lean#L792) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 19 条 · 明示途径核对](条文补录2701.lean#L506) · [第 20 条 · 两项明确义务](条文补录601.lean#L1184) · [第 21 条 · 义务](行为规范001.lean#L957) |
| [河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710) | 75 | [第 2 条 · 义务](行为规范005.lean#L865) · [第 3 条 · 直接负责事项](条文补录801.lean#L716) · [第 5 条 · 义务](行为规范005.lean#L869) · [第 6 条 · 并列公开核对](条文补录2301.lean#L600) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L138) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L727) · [第 9 条 · 及时办理](条文补录1201.lean#L1118) · [第 11 条 · 工作日数余量](条文补录002.lean#L952) · [第 12 条 · 条件义务](条文补录401.lean#L1601) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1197) · [第 14 条 · 事后履责分支核对](条文补录3701.lean#L572) · [第 16 条 · 义务](行为规范005.lean#L873) · [第 18 条 · 阶段义务](条文补录501.lean#L561) · [第 20 条 · 分项义务](条文补录301.lean#L1345) · [第 21 条 · 义务](行为规范005.lean#L877) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 24 条 · 义务](行为规范005.lean#L881) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L116) · [第 26 条 · 义务](行为规范005.lean#L885) · [第 27 条 · 阶段义务](条文补录501.lean#L574) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L473) · [第 29 条 · 阶段义务](条文补录501.lean#L587) · [第 30 条 · 当时授权分支核对](条文补录3701.lean#L600) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 37 条 · 日数余量](条文补录002.lean#L968) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 42 条 · 登记备案要求](条文补录2401.lean#L271) · [第 43 条 · 日数余量](条文补录002.lean#L983) · [第 44 条 · 可选申请及提议](条文补录3101.lean#L726) · [第 45 条 · 决定审批主体](条文补录2201.lean#L610) · [第 48 条 · 当时履责分支核对](条文补录3701.lean#L614) · [第 50 条 · 组织实施主体](条文补录2201.lean#L623) · [第 51 条 · 当场办理](条文补录1201.lean#L1131) · [第 52 条 · 明示记载内容核对](条文补录3001.lean#L129) · [第 53 条 · 条件义务](条文补录401.lean#L1614) · [第 56 条 · 说明与告知内容核对](条文补录3001.lean#L142) · [第 58 条 · 义务](行为规范005.lean#L889) · [第 60 条 · 日数余量](条文补录002.lean#L997) · [第 61 条 · 明示途径核对](条文补录2701.lean#L519) · [第 63 条 · 数量上限](条文补录101.lean#L1187) · [第 64 条 · 过半数](条文补录101.lean#L1199) · [第 65 条 · 许可条件与方式](条文补录2101.lean#L753) · [第 66 条 · 义务](行为规范005.lean#L893) · [第 67 条 · 可选办理方式](条文补录3101.lean#L740) · [第 68 条 · 义务](行为规范005.lean#L897) · [第 69 条 · 日数余量](条文补录002.lean#L1012) · [第 70 条 · 期限余量](数值规则.lean#L858) · [第 74 条 · 条件义务](条文补录401.lean#L1627) |
| [河北省实施《中华人民共和国国家通用语言文字法》办法](原文/河北省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L1366) · [第 3 条 · 普遍禁止](条文补录701.lean#L1522) · [第 4 条 · 义务](行为规范001.lean#L964) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 12 条 · 条件义务](条文补录401.lean#L1640) · [第 13 条 · 标准规范核对](条文补录1401.lean#L663) · [第 14 条 · 规定要求核对](条文补录1401.lean#L676) · [第 16 条 · 直接负责事项](条文补录801.lean#L746) · [第 17 条 · 义务](行为规范001.lean#L968) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L251) · [第 20 条 · 主体许可行为](条文补录901.lean#L805) · [第 21 条 · 履职行为行政处分核对](条文补录3401.lean#L180) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 25 条 · 限期指令核对](条文补录2601.lean#L152) |
| [河北省实施《中华人民共和国城市居民委员会组织法》办法](原文/河北省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0) | 26 | [第 7 条 · 义务](行为规范001.lean#L975) · [第 10 条 · 到会过半数核对](条文补录3601.lean#L44) · [第 11 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 12 条 · 清单职权适用](条文补录2001.lean#L307) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 16 条 · 开展活动](条文补录1701.lean#L259) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 18 条 · 主体许可行为](条文补录901.lean#L818) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 20 条 · 阶段义务](条文补录501.lean#L600) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 24 条 · 地域与主事项核对](条文补录5001.lean#L132) |
| [河北省实施《中华人民共和国就业促进法》办法](原文/河北省实施《中华人民共和国就业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L1383) · [第 3 条 · 义务](行为规范005.lean#L904) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 义务](行为规范005.lean#L908) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L642) · [第 9 条 · 义务](行为规范005.lean#L912) · [第 10 条 · 义务](行为规范005.lean#L916) · [第 11 条 · 义务](行为规范005.lean#L920) · [第 12 条 · 义务](行为规范005.lean#L924) · [第 13 条 · 义务](行为规范005.lean#L928) · [第 14 条 · 义务](行为规范005.lean#L932) · [第 15 条 · 义务](行为规范005.lean#L936) · [第 16 条 · 义务](行为规范005.lean#L940) · [第 17 条 · 义务](行为规范005.lean#L944) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L1210) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 20 条 · 义务](行为规范005.lean#L948) · [第 21 条 · 义务](行为规范005.lean#L952) · [第 22 条 · 义务](行为规范005.lean#L956) · [第 23 条 · 义务](行为规范005.lean#L960) · [第 24 条 · 义务](行为规范005.lean#L964) · [第 25 条 · 县级以上职责](条文补录701.lean#L1535) · [第 26 条 · 义务](行为规范005.lean#L968) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 29 条 · 并列义务](条文补录401.lean#L1653) · [第 30 条 · 义务](行为规范005.lean#L972) · [第 31 条 · 义务](行为规范005.lean#L976) · [第 32 条 · 义务](行为规范005.lean#L980) · [第 33 条 · 期限余量](数值规则.lean#L871) · [第 34 条 · 周期办理](条文补录1201.lean#L1144) · [第 35 条 · 鼓励事项](条文补录1501.lean#L740) · [第 36 条 · 义务](行为规范005.lean#L984) · [第 37 条 · 义务](行为规范005.lean#L988) · [第 38 条 · 义务](行为规范005.lean#L992) · [第 39 条 · 加强工作](条文补录1701.lean#L272) · [第 40 条 · 义务](行为规范005.lean#L996) · [第 41 条 · 义务](行为规范005.lean#L1000) · [第 42 条 · 义务](行为规范005.lean#L1004) · [第 43 条 · 义务](行为规范005.lean#L1008) · [第 46 条 · 数量下限](条文补录101.lean#L1214) · [第 47 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L194) · [第 50 条 · 罚款区间](条文补录002.lean#L1025) · [第 51 条 · 责令事项核对](条文补录2601.lean#L166) · [第 52 条 · 倍数罚款](条文补录101.lean#L1226) |
| [河北省实施《中华人民共和国工会法》办法](原文/河北省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L1399) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L520) · [第 5 条 · 义务](行为规范005.lean#L1015) · [第 6 条 · 分句条件义务](条文补录601.lean#L1223) · [第 7 条 · 日数余量](条文补录002.lean#L1038) · [第 8 条 · 禁止](行为规范005.lean#L1019) · [第 11 条 · 日数余量](条文补录002.lean#L1053) · [第 12 条 · 条件义务](条文补录401.lean#L1666) · [第 17 条 · 提前量](条文补录101.lean#L1240) · [第 20 条 · 主体许可行为](条文补录901.lean#L831) · [第 21 条 · 义务](行为规范005.lean#L1023) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L768) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L766) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L357) · [第 27 条 · 协助职责核对](条文补录2801.lean#L533) · [第 29 条 · 阶段义务](条文补录501.lean#L613) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 34 条 · 期限余量](数值规则.lean#L884) · [第 35 条 · 数量上限](条文补录101.lean#L1253) · [第 36 条 · 主体许可行为](条文补录901.lean#L844) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 38 条 · 义务](行为规范005.lean#L1027) · [第 39 条 · 普遍禁止](条文补录701.lean#L1548) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 45 条 · 同一记录可选事项核对](条文补录6701.lean#L283) · [第 46 条 · 任一情形](条文补录002.lean#L1067) · [第 47 条 · 任一情形](条文补录002.lean#L1082) · [第 48 条 · 条件许可行为](条文补录901.lean#L857) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 50 条 · 施行日](条文补录002.lean#L1099) |
| [河北省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/河北省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e) | 27 | [第 3 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 4 条 · 义务](行为规范001.lean#L982) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 8 条 · 义务](行为规范001.lean#L986) · [第 9 条 · 县级以上职责](条文补录701.lean#L1561) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L656) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 12 条 · 条件义务](条文补录401.lean#L1679) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L585) · [第 14 条 · 阶段义务](条文补录501.lean#L626) · [第 15 条 · 制定编制主体](条文补录2201.lean#L636) · [第 16 条 · 条件义务](条文补录401.lean#L1692) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L639) · [第 18 条 · 阶段义务](条文补录501.lean#L652) · [第 19 条 · 阶段义务](条文补录501.lean#L665) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 23 条 · 条件义务](条文补录401.lean#L1718) · [第 24 条 · 条件义务](条文补录401.lean#L1731) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L923) |
| [河北省实施《中华人民共和国招标投标法》办法](原文/河北省实施《中华人民共和国招标投标法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L1415) · [第 3 条 · 并列原则核对](条文补录1401.lean#L689) · [第 4 条 · 直接负责事项](条文补录801.lean#L776) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 8 条 · 阶段义务](条文补录501.lean#L678) · [第 11 条 · 任一情形](条文补录002.lean#L1112) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 15 条 · 分句条件义务](条文补录601.lean#L1236) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1249) · [第 18 条 · 清单义务适用](条文补录2001.lean#L321) · [第 19 条 · 分句条件义务](条文补录601.lean#L1262) · [第 20 条 · 清单义务适用](条文补录2001.lean#L335) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1275) · [第 25 条 · 任一情形](条文补录002.lean#L1130) · [第 27 条 · 列举情形之一](条文补录301.lean#L1431) · [第 29 条 · 清单义务适用](条文补录2001.lean#L349) · [第 31 条 · 义务](行为规范005.lean#L1034) · [第 32 条 · 条件许可行为](条文补录901.lean#L870) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L1288) · [第 35 条 · 主体许可行为](条文补录901.lean#L883) · [第 36 条 · 日数余量](条文补录002.lean#L1152) · [第 37 条 · 分项义务](条文补录301.lean#L1451) · [第 38 条 · 期限余量](数值规则.lean#L898) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 41 条 · 罚款区间](条文补录002.lean#L1171) · [第 42 条 · 罚款区间](条文补录002.lean#L1184) · [第 43 条 · 罚款区间](条文补录002.lean#L1197) · [第 44 条 · 罚款区间](条文补录002.lean#L1210) · [第 45 条 · 罚款区间](条文补录002.lean#L1223) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L487) · [第 49 条 · 可选委托、授权及邀请](条文补录3101.lean#L782) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L138) |
| [河北省实施《中华人民共和国教师法》办法](原文/河北省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b) | 45 | [第 4 条 · 义务](行为规范001.lean#L993) · [第 5 条 · 职责分工事项](条文补录801.lean#L791) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 15 条 · 义务](行为规范001.lean#L997) · [第 17 条 · 义务](行为规范001.lean#L1001) · [第 21 条 · 组织实施主体](条文补录2201.lean#L649) · [第 24 条 · 义务](行为规范001.lean#L1005) · [第 25 条 · 条件许可行为](条文补录901.lean#L896) · [第 26 条 · 并列两项任务](条文补录1101.lean#L611) · [第 31 条 · 制定编制主体](条文补录2201.lean#L662) · [第 32 条 · 义务](行为规范001.lean#L1009) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 39 条 · 分句条件义务](条文补录601.lean#L1301) · [第 44 条 · 办理管理主体](条文补录2201.lean#L675) |
| [河北省实施《中华人民共和国文物保护法》办法](原文/河北省实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6) | 53 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L147) · [第 3 条 · 义务](行为规范005.lean#L1041) · [第 4 条 · 直接负责事项](条文补录801.lean#L806) · [第 5 条 · 并列行为核对](条文补录2301.lean#L614) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 7 条 · 义务](行为规范005.lean#L1045) · [第 8 条 · 明示途径核对](条文补录2701.lean#L545) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 13 条 · 直接负责事项](条文补录801.lean#L821) · [第 14 条 · 规划方案核对](条文补录1401.lean#L702) · [第 15 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 17 条 · 组织实施主体](条文补录2201.lean#L688) · [第 18 条 · 组织职责核对](条文补录2801.lean#L546) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 21 条 · 条件义务](条文补录401.lean#L1744) · [第 23 条 · 义务](行为规范005.lean#L1049) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 27 条 · 及时办理](条文补录1201.lean#L1157) · [第 28 条 · 加强工作](条文补录1701.lean#L285) · [第 29 条 · 分句条件义务](条文补录601.lean#L1314) · [第 30 条 · 组织实施主体](条文补录2201.lean#L701) · [第 31 条 · 可选申请及提议](条文补录3101.lean#L796) · [第 33 条 · 义务](行为规范005.lean#L1053) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 35 条 · 义务](行为规范005.lean#L1057) · [第 36 条 · 义务](行为规范005.lean#L1061) · [第 37 条 · 义务](行为规范005.lean#L1065) · [第 38 条 · 义务](行为规范005.lean#L1069) · [第 39 条 · 义务](行为规范005.lean#L1073) · [第 40 条 · 分句条件义务](条文补录601.lean#L1327) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L779) · [第 42 条 · 加强工作](条文补录1701.lean#L298) · [第 43 条 · 义务](行为规范005.lean#L1077) · [第 44 条 · 期限余量](数值规则.lean#L911) · [第 45 条 · 普遍禁止](条文补录701.lean#L1574) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 47 条 · 列举行为处分核对](条文补录3401.lean#L208) · [第 48 条 · 罚款区间](条文补录002.lean#L1236) · [第 49 条 · 罚款区间](条文补录002.lean#L1249) · [第 50 条 · 罚款区间](条文补录002.lean#L1262) · [第 51 条 · 罚款区间](条文补录002.lean#L1275) · [第 52 条 · 罚款区间](条文补录002.lean#L1288) |
| [河北省实施《中华人民共和国未成年人保护法》办法](原文/河北省实施《中华人民共和国未成年人保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a) | 29 | [第 2 条 · 未满周岁](条文补录101.lean#L1265) · [第 4 条 · 各级职责](条文补录701.lean#L1587) · [第 6 条 · 禁止行为](条文补录002.lean#L1301) · [第 7 条 · 阶段义务](条文补录501.lean#L691) · [第 8 条 · 普遍禁止](条文补录701.lean#L1600) · [第 9 条 · 义务](行为规范005.lean#L1084) · [第 11 条 · 条件权利行使](条文补录901.lean#L909) · [第 13 条 · 未满周岁](条文补录101.lean#L1276) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 18 条 · 阶段义务](条文补录501.lean#L704) · [第 20 条 · 任一情形](条文补录002.lean#L1322) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 25 条 · 罚款上限](条文补录101.lean#L1288) · [第 27 条 · 未满周岁](条文补录101.lean#L1299) · [第 28 条 · 条件许可行为](条文补录901.lean#L922) |
| [河北省实施《中华人民共和国村民委员会组织法》办法](原文/河北省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1) | 24 | [第 3 条 · 义务](行为规范001.lean#L1016) · [第 4 条 · 协助职责核对](条文补录2801.lean#L559) · [第 10 条 · 义务](行为规范001.lean#L1020) · [第 11 条 · 义务](行为规范001.lean#L1024) · [第 13 条 · 义务](行为规范001.lean#L1028) · [第 14 条 · 比例下限](条文补录101.lean#L1311) · [第 15 条 · 阶段义务](条文补录501.lean#L717) · [第 16 条 · 清单职权适用](条文补录2001.lean#L363) · [第 18 条 · 登记备案要求](条文补录2401.lean#L284) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 比例下限](条文补录101.lean#L1325) · [第 21 条 · 并列行为核对](条文补录2301.lean#L628) · [第 22 条 · 及时办理](条文补录1201.lean#L1170) · [第 23 条 · 分期最低次数核对](条文补录5701.lean#L25) |
| [河北省实施《中华人民共和国残疾人保障法》办法](原文/河北省实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33) | 74 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 逐年办理](条文补录1201.lean#L1183) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L598) · [第 8 条 · 鼓励事项](条文补录1501.lean#L754) · [第 9 条 · 义务](行为规范002.lean#L16) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 13 条 · 义务](行为规范002.lean#L24) · [第 14 条 · 义务](行为规范002.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L1340) · [第 16 条 · 义务](行为规范002.lean#L32) · [第 17 条 · 义务](行为规范002.lean#L36) · [第 19 条 · 义务](行为规范002.lean#L40) · [第 20 条 · 义务](行为规范002.lean#L44) · [第 21 条 · 义务](行为规范002.lean#L48) · [第 22 条 · 义务](行为规范002.lean#L52) · [第 23 条 · 义务](行为规范002.lean#L56) · [第 24 条 · 义务](行为规范002.lean#L60) · [第 25 条 · 义务](行为规范002.lean#L64) · [第 26 条 · 义务](行为规范002.lean#L68) · [第 27 条 · 义务](行为规范002.lean#L72) · [第 29 条 · 办理管理主体](条文补录2201.lean#L714) · [第 30 条 · 义务](行为规范002.lean#L76) · [第 31 条 · 义务](行为规范002.lean#L80) · [第 32 条 · 义务](行为规范002.lean#L84) · [第 33 条 · 义务](行为规范002.lean#L88) · [第 34 条 · 分句条件义务](条文补录601.lean#L1353) · [第 36 条 · 义务](行为规范002.lean#L92) · [第 37 条 · 义务](行为规范002.lean#L96) · [第 39 条 · 义务](行为规范002.lean#L100) · [第 40 条 · 各级职责](条文补录701.lean#L1613) · [第 41 条 · 义务](行为规范002.lean#L104) · [第 42 条 · 义务](行为规范002.lean#L108) · [第 43 条 · 义务](行为规范002.lean#L112) · [第 45 条 · 阶段义务](条文补录501.lean#L730) · [第 46 条 · 义务](行为规范002.lean#L116) · [第 47 条 · 义务](行为规范002.lean#L120) · [第 48 条 · 义务](行为规范002.lean#L124) · [第 49 条 · 条件义务](条文补录401.lean#L1757) · [第 50 条 · 义务](行为规范002.lean#L128) · [第 52 条 · 义务](行为规范002.lean#L132) · [第 54 条 · 县级以上职责](条文补录701.lean#L1626) · [第 55 条 · 鼓励事项](条文补录1501.lean#L768) · [第 56 条 · 义务](行为规范002.lean#L136) · [第 57 条 · 行动优先性核对](条文补录2501.lean#L611) · [第 58 条 · 义务](行为规范002.lean#L140) · [第 59 条 · 义务](行为规范002.lean#L144) · [第 60 条 · 义务](行为规范002.lean#L148) · [第 61 条 · 义务](行为规范002.lean#L152) · [第 62 条 · 义务与禁止](条文补录601.lean#L1366) · [第 63 条 · 义务](行为规范002.lean#L156) · [第 64 条 · 义务](行为规范002.lean#L160) · [第 65 条 · 层级履行核对](条文补录4701.lean#L238) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L501) · [第 71 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 72 条 · 司法机关追究分支](条文补录1001.lean#L1001) |
| [河北省实施《中华人民共和国民族区域自治法》若干规定](原文/河北省实施《中华人民共和国民族区域自治法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535) | 37 | [第 3 条 · 义务](行为规范006.lean#L12) · [第 4 条 · 依法履行事项核对](条文补录5501.lean#L110) · [第 5 条 · 期限余量](数值规则.lean#L926) · [第 6 条 · 义务](行为规范006.lean#L16) · [第 8 条 · 义务](行为规范006.lean#L20) · [第 9 条 · 办理程度核对](条文补录2501.lean#L624) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 11 条 · 义务](行为规范006.lean#L24) · [第 12 条 · 义务](行为规范006.lean#L28) · [第 13 条 · 义务](行为规范006.lean#L32) · [第 14 条 · 义务](行为规范006.lean#L36) · [第 15 条 · 义务](行为规范006.lean#L40) · [第 17 条 · 义务](行为规范006.lean#L44) · [第 18 条 · 义务](行为规范006.lean#L48) · [第 19 条 · 义务](行为规范006.lean#L52) · [第 20 条 · 义务](行为规范006.lean#L56) · [第 21 条 · 义务](行为规范006.lean#L60) · [第 22 条 · 义务](行为规范006.lean#L64) · [第 23 条 · 义务](行为规范006.lean#L68) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 25 条 · 义务](行为规范006.lean#L72) · [第 26 条 · 加强工作](条文补录1701.lean#L311) · [第 27 条 · 义务](行为规范006.lean#L76) · [第 28 条 · 义务](行为规范006.lean#L80) · [第 29 条 · 并列义务](条文补录401.lean#L1770) · [第 30 条 · 义务](行为规范006.lean#L84) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 32 条 · 义务](行为规范006.lean#L88) · [第 33 条 · 义务](行为规范006.lean#L92) |
| [河北省实施《中华人民共和国气象法》办法](原文/河北省实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147) | 28 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 4 条 · 义务](行为规范006.lean#L99) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 6 条 · 普遍禁止](条文补录701.lean#L1639) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L743) · [第 8 条 · 义务](行为规范006.lean#L103) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 13 条 · 条件义务](条文补录401.lean#L1783) · [第 14 条 · 并列行为核对](条文补录2301.lean#L642) · [第 15 条 · 义务](行为规范006.lean#L107) · [第 17 条 · 义务](行为规范006.lean#L111) · [第 18 条 · 义务](行为规范006.lean#L115) · [第 19 条 · 义务](行为规范006.lean#L119) · [第 22 条 · 阶段义务](条文补录501.lean#L756) · [第 23 条 · 罚款区间](条文补录002.lean#L1340) · [第 24 条 · 罚款区间](数值规则.lean#L939) · [第 25 条 · 罚款区间](条文补录002.lean#L1353) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1014) |
| [河北省实施《中华人民共和国水法》办法](原文/河北省实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2) | 60 | [第 2 条 · 地域和事项](条文补录301.lean#L1470) · [第 4 条 · 义务](行为规范002.lean#L167) · [第 5 条 · 义务](行为规范002.lean#L171) · [第 6 条 · 义务](行为规范002.lean#L175) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 8 条 · 义务](行为规范002.lean#L179) · [第 9 条 · 义务](行为规范002.lean#L183) · [第 10 条 · 制定编制主体](条文补录2201.lean#L727) · [第 11 条 · 规划方案核对](条文补录1401.lean#L715) · [第 12 条 · 义务](行为规范002.lean#L187) · [第 13 条 · 义务](行为规范002.lean#L191) · [第 14 条 · 义务](行为规范002.lean#L195) · [第 15 条 · 鼓励事项](条文补录1501.lean#L782) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 17 条 · 公示公开要求](条文补录2401.lean#L297) · [第 18 条 · 县级以上职责](条文补录701.lean#L1652) · [第 19 条 · 义务](行为规范002.lean#L199) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1196) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 23 条 · 条件禁令分支核对](条文补录3701.lean#L684) · [第 25 条 · 分句条件义务](条文补录601.lean#L1379) · [第 26 条 · 符合要求核对](条文补录3801.lean#L194) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L769) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 31 条 · 直接负责事项](条文补录801.lean#L836) · [第 32 条 · 义务](行为规范002.lean#L203) · [第 33 条 · 义务](行为规范002.lean#L207) · [第 34 条 · 义务](行为规范002.lean#L211) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 38 条 · 义务](行为规范002.lean#L215) · [第 39 条 · 义务](行为规范002.lean#L219) · [第 40 条 · 义务](行为规范002.lean#L223) · [第 42 条 · 义务](行为规范002.lean#L227) · [第 43 条 · 义务](行为规范002.lean#L231) · [第 44 条 · 义务](行为规范002.lean#L235) · [第 45 条 · 义务](行为规范002.lean#L239) · [第 46 条 · 义务](行为规范002.lean#L243) · [第 47 条 · 义务](行为规范002.lean#L247) · [第 48 条 · 义务](行为规范002.lean#L251) · [第 49 条 · 并列行为核对](条文补录2301.lean#L656) · [第 50 条 · 条件义务](条文补录401.lean#L1796) · [第 51 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 52 条 · 制定文件](条文补录1601.lean#L636) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 54 条 · 遵照依据核对](条文补录2701.lean#L571) · [第 55 条 · 及时办理](条文补录1201.lean#L1209) · [第 56 条 · 义务](行为规范002.lean#L255) · [第 57 条 · 义务](行为规范002.lean#L259) · [第 58 条 · 列举行为处分核对](条文补录3401.lean#L222) |
| [河北省实施《中华人民共和国矿山安全法》办法](原文/河北省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5) | 28 | [第 3 条 · 县级以上职责](条文补录701.lean#L1665) · [第 4 条 · 办理管理主体](条文补录2201.lean#L740) · [第 5 条 · 义务](行为规范006.lean#L126) · [第 7 条 · 分句条件禁止](条文补录601.lean#L1392) · [第 10 条 · 分句条件禁止](条文补录601.lean#L1405) · [第 12 条 · 义务](行为规范006.lean#L130) · [第 13 条 · 法律法规转致](条文补录1001.lean#L1027) · [第 14 条 · 分句条件禁止](条文补录601.lean#L1418) · [第 16 条 · 义务](行为规范006.lean#L134) · [第 17 条 · 并列行为核对](条文补录2301.lean#L670) · [第 18 条 · 义务](行为规范006.lean#L138) · [第 19 条 · 普遍禁止](条文补录701.lean#L1678) · [第 21 条 · 阶段义务](条文补录501.lean#L782) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 25 条 · 罚款区间](数值规则.lean#L952) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1053) |
| [河北省实施《中华人民共和国红十字会法》办法](原文/河北省实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145) | 26 | [第 5 条 · 义务](行为规范002.lean#L266) · [第 6 条 · 义务](行为规范002.lean#L270) · [第 8 条 · 普遍禁止](条文补录701.lean#L1691) · [第 10 条 · 鼓励事项](条文补录1501.lean#L796) · [第 12 条 · 履行时间限定核对](条文补录6201.lean#L154) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 15 条 · 义务](行为规范002.lean#L274) · [第 18 条 · 义务](行为规范002.lean#L278) · [第 19 条 · 义务](行为规范002.lean#L282) · [第 20 条 · 办理程度核对](条文补录2501.lean#L650) · [第 22 条 · 义务](行为规范002.lean#L286) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L529) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1066) |
| [河北省实施《中华人民共和国道路交通安全法》办法](原文/河北省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044) | 83 | [第 2 条 · 地域和事项](条文补录301.lean#L1487) · [第 3 条 · 义务](行为规范006.lean#L145) · [第 4 条 · 直接负责事项](条文补录801.lean#L851) · [第 6 条 · 分项义务](条文补录301.lean#L1503) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L1431) · [第 13 条 · 期限余量](数值规则.lean#L972) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 17 条 · 义务](行为规范006.lean#L149) · [第 18 条 · 分句条件义务](条文补录601.lean#L1444) · [第 19 条 · 书面方式](条文补录1201.lean#L1222) · [第 20 条 · 义务](行为规范006.lean#L153) · [第 23 条 · 分句条件义务](条文补录601.lean#L1457) · [第 24 条 · 许可条件与依据](条文补录2101.lean#L792) · [第 28 条 · 阶段义务](条文补录501.lean#L795) · [第 31 条 · 阶段义务](条文补录501.lean#L808) · [第 33 条 · 分项义务](条文补录301.lean#L1525) · [第 34 条 · 分项义务](条文补录301.lean#L1545) · [第 35 条 · 分项义务](条文补录301.lean#L1564) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 38 条 · 阶段义务](条文补录501.lean#L821) · [第 39 条 · 年满周岁](条文补录101.lean#L1341) · [第 40 条 · 分项禁止](条文补录301.lean#L1583) · [第 41 条 · 分项义务](条文补录301.lean#L1602) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 44 条 · 阶段义务](条文补录501.lean#L834) · [第 45 条 · 义务](行为规范006.lean#L157) · [第 48 条 · 义务](行为规范006.lean#L161) · [第 50 条 · 逐年办理](条文补录1201.lean#L1235) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 53 条 · 阶段义务](条文补录501.lean#L847) · [第 54 条 · 并列义务](条文补录401.lean#L1809) · [第 55 条 · 义务](行为规范006.lean#L165) · [第 60 条 · 条件义务](条文补录401.lean#L1822) · [第 61 条 · 数量下限](条文补录101.lean#L1361) · [第 62 条 · 条件下的义务与禁止](条文补录601.lean#L1496) · [第 64 条 · 义务](行为规范006.lean#L169) · [第 65 条 · 主体权利行使](条文补录901.lean#L935) · [第 67 条 · 日数余量](条文补录002.lean#L1366) · [第 68 条 · 单类引用要求核对](条文补录5201.lean#L417) · [第 69 条 · 任一情形](条文补录002.lean#L1382) · [第 70 条 · 任一情形](条文补录002.lean#L1399) · [第 71 条 · 任一情形](条文补录002.lean#L1415) · [第 72 条 · 任一情形](条文补录002.lean#L1433) · [第 73 条 · 任一情形](条文补录002.lean#L1449) · [第 74 条 · 任一情形](条文补录002.lean#L1466) · [第 75 条 · 列举情形之一](条文补录301.lean#L1621) · [第 76 条 · 任一情形](条文补录002.lean#L1482) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L1079) |
| [河北省实施《中华人民共和国防洪法》办法](原文/河北省实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360) | 52 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 直接负责事项](条文补录801.lean#L866) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 规划方案核对](条文补录1401.lean#L728) · [第 8 条 · 分项义务](条文补录301.lean#L1652) · [第 10 条 · 会同分工核对](条文补录4401.lean#L76) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 12 条 · 规划方案核对](条文补录1401.lean#L741) · [第 14 条 · 义务](行为规范006.lean#L176) · [第 16 条 · 义务](行为规范006.lean#L180) · [第 17 条 · 义务](行为规范006.lean#L184) · [第 18 条 · 制定编制主体](条文补录2201.lean#L753) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 20 条 · 条件禁止](条文补录402.lean#L15) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 23 条 · 义务](行为规范006.lean#L188) · [第 24 条 · 义务](行为规范006.lean#L192) · [第 25 条 · 条件禁止](条文补录402.lean#L28) · [第 26 条 · 分句条件义务](条文补录601.lean#L1509) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 28 条 · 义务](行为规范006.lean#L196) · [第 30 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 31 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 33 条 · 阶段义务](条文补录501.lean#L860) · [第 34 条 · 当时授权分支核对](条文补录3701.lean#L712) · [第 35 条 · 办理管理主体](条文补录2201.lean#L766) · [第 36 条 · 决定审批主体](条文补录2201.lean#L779) · [第 38 条 · 组织实施主体](条文补录2201.lean#L792) · [第 40 条 · 各级职责](条文补录701.lean#L1704) · [第 41 条 · 义务](行为规范006.lean#L200) · [第 43 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 45 条 · 罚款区间](数值规则.lean#L985) · [第 47 条 · 罚款上限](条文补录101.lean#L1372) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L543) · [第 51 条 · 办理管理主体](条文补录2201.lean#L805) |
| [河北省实施《中华人民共和国集会游行示威法》办法](原文/河北省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b) | 22 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 义务](行为规范006.lean#L207) · [第 6 条 · 任一情形](条文补录002.lean#L1507) · [第 8 条 · 清单义务适用](条文补录2001.lean#L377) · [第 9 条 · 义务](行为规范006.lean#L211) · [第 10 条 · 日数余量](条文补录002.lean#L1523) · [第 11 条 · 任一情形](条文补录002.lean#L1537) · [第 14 条 · 日数余量](条文补录002.lean#L1555) · [第 20 条 · 期限余量](数值规则.lean#L998) |
| [河北省封山育林条例](原文/河北省封山育林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8) | 25 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 4 条 · 原则适用核对](条文补录3801.lean#L250) · [第 5 条 · 直接负责事项](条文补录801.lean#L881) · [第 6 条 · 义务](行为规范006.lean#L218) · [第 7 条 · 义务](行为规范006.lean#L222) · [第 8 条 · 义务](行为规范006.lean#L226) · [第 11 条 · 分句条件义务](条文补录601.lean#L1522) · [第 12 条 · 主体许可行为](条文补录901.lean#L948) · [第 13 条 · 义务](行为规范006.lean#L230) · [第 14 条 · 义务](行为规范006.lean#L234) · [第 15 条 · 义务](行为规范006.lean#L238) · [第 16 条 · 义务](行为规范006.lean#L242) · [第 17 条 · 义务](行为规范006.lean#L246) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L252) · [第 22 条 · 罚款区间](数值规则.lean#L1011) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L557) |
| [河北省居家养老服务条例](原文/河北省居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L1672) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 7 条 · 分项义务](条文补录301.lean#L1688) · [第 8 条 · 直接负责事项](条文补录801.lean#L896) · [第 10 条 · 协助职责核对](条文补录2801.lean#L572) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L585) · [第 13 条 · 鼓励事项](条文补录1501.lean#L810) · [第 15 条 · 义务](行为规范006.lean#L253) · [第 16 条 · 义务](行为规范006.lean#L257) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 23 条 · 义务](行为规范006.lean#L261) · [第 24 条 · 鼓励事项](条文补录1501.lean#L824) · [第 25 条 · 并列三项任务](条文补录1101.lean#L624) · [第 26 条 · 义务](行为规范006.lean#L265) · [第 27 条 · 罚款区间](数值规则.lean#L1029) · [第 28 条 · 罚款上限](条文补录101.lean#L1383) |
| [河北省工会劳动法律监督条例](原文/河北省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L1711) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 5 条 · 县级以上职责](条文补录701.lean#L1717) · [第 6 条 · 义务](行为规范006.lean#L272) · [第 7 条 · 义务](行为规范006.lean#L276) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L117) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L810) · [第 11 条 · 分项义务](条文补录301.lean#L1729) · [第 12 条 · 分项义务](条文补录301.lean#L1747) · [第 13 条 · 分项义务](条文补录301.lean#L1766) · [第 16 条 · 工作日数余量](条文补录002.lean#L1569) · [第 17 条 · 工作日数余量](条文补录002.lean#L1583) · [第 18 条 · 阶段义务](条文补录501.lean#L873) · [第 19 条 · 条件义务](条文补录402.lean#L41) · [第 20 条 · 期限余量](数值规则.lean#L1043) · [第 22 条 · 日数余量](条文补录002.lean#L1596) · [第 23 条 · 义务](行为规范006.lean#L280) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 25 条 · 义务](行为规范006.lean#L284) · [第 27 条 · 县级以上职责](条文补录701.lean#L1730) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 37 条 · 施行日](条文补录002.lean#L1609) |
| [河北省平安建设条例](原文/河北省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e) | 60 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L162) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L280) · [第 7 条 · 义务](行为规范002.lean#L293) · [第 9 条 · 加强工作](条文补录1701.lean#L324) · [第 10 条 · 分项义务](条文补录301.lean#L1784) · [第 11 条 · 义务](行为规范002.lean#L297) · [第 12 条 · 义务](行为规范002.lean#L301) · [第 13 条 · 义务](行为规范002.lean#L305) · [第 14 条 · 义务](行为规范002.lean#L309) · [第 15 条 · 义务](行为规范002.lean#L313) · [第 16 条 · 义务](行为规范002.lean#L317) · [第 17 条 · 义务](行为规范002.lean#L321) · [第 18 条 · 义务](行为规范002.lean#L325) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 20 条 · 义务](行为规范002.lean#L329) · [第 22 条 · 义务](行为规范002.lean#L333) · [第 24 条 · 义务](行为规范002.lean#L337) · [第 25 条 · 义务](行为规范002.lean#L341) · [第 28 条 · 义务](行为规范002.lean#L345) · [第 29 条 · 各级职责](条文补录701.lean#L1743) · [第 30 条 · 条件义务](条文补录402.lean#L54) · [第 31 条 · 义务](行为规范002.lean#L349) · [第 32 条 · 义务](行为规范002.lean#L353) · [第 33 条 · 义务](行为规范002.lean#L357) · [第 34 条 · 义务](行为规范002.lean#L361) · [第 35 条 · 义务](行为规范002.lean#L365) · [第 36 条 · 并列三项任务](条文补录1101.lean#L637) · [第 38 条 · 义务](行为规范002.lean#L369) · [第 40 条 · 义务](行为规范002.lean#L373) · [第 41 条 · 加强工作](条文补录1701.lean#L337) · [第 43 条 · 义务](行为规范002.lean#L377) · [第 44 条 · 办理程度核对](条文补录2501.lean#L663) · [第 46 条 · 义务](行为规范002.lean#L381) · [第 47 条 · 并列三项任务](条文补录1101.lean#L650) · [第 48 条 · 条件义务](条文补录402.lean#L67) · [第 49 条 · 义务](行为规范002.lean#L385) · [第 50 条 · 许可条件与方式](条文补录2101.lean#L805) · [第 51 条 · 各级职责](条文补录701.lean#L1756) · [第 52 条 · 义务](行为规范002.lean#L389) · [第 53 条 · 义务](行为规范002.lean#L393) · [第 54 条 · 义务](行为规范002.lean#L397) · [第 55 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 58 条 · 限期指令核对](条文补录2601.lean#L180) |
| [河北省建筑条例](原文/河北省建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69) | 67 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [第 4 条 · 日数余量](条文补录002.lean#L1622) · [第 5 条 · 日数余量](条文补录002.lean#L1637) · [第 6 条 · 并列行为核对](条文补录2301.lean#L684) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 11 条 · 并列行为核对](条文补录2301.lean#L698) · [第 12 条 · 两项明确义务](条文补录601.lean#L1535) · [第 13 条 · 阶段义务](条文补录501.lean#L886) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L124) · [第 15 条 · 日数余量](条文补录002.lean#L1650) · [第 16 条 · 日数余量](条文补录002.lean#L1666) · [第 17 条 · 日数余量](条文补录002.lean#L1679) · [第 19 条 · 期限余量](数值规则.lean#L1056) · [第 20 条 · 条件许可行为](条文补录901.lean#L961) · [第 21 条 · 义务](行为规范006.lean#L291) · [第 22 条 · 义务](行为规范006.lean#L295) · [第 23 条 · 义务](行为规范006.lean#L299) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 25 条 · 日数余量](条文补录002.lean#L1692) · [第 28 条 · 条件义务](条文补录402.lean#L80) · [第 30 条 · 义务](行为规范006.lean#L303) · [第 31 条 · 义务](行为规范006.lean#L307) · [第 32 条 · 清单义务适用](条文补录2001.lean#L391) · [第 34 条 · 义务](行为规范006.lean#L311) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 36 条 · 阶段义务](条文补录501.lean#L899) · [第 37 条 · 义务](行为规范006.lean#L315) · [第 38 条 · 义务](行为规范006.lean#L319) · [第 42 条 · 日数余量](条文补录002.lean#L1705) · [第 43 条 · 日数余量](条文补录002.lean#L1718) · [第 44 条 · 日数余量](条文补录002.lean#L1731) · [第 45 条 · 日数余量](条文补录002.lean#L1747) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 49 条 · 义务](行为规范006.lean#L323) · [第 50 条 · 日数余量](条文补录002.lean#L1761) · [第 51 条 · 分项义务](条文补录301.lean#L1806) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 59 条 · 罚款区间](条文补录002.lean#L1779) · [第 61 条 · 分句条件禁止](条文补录601.lean#L1548) · [第 62 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 65 条 · 条件授权分支核对](条文补录3701.lean#L740) |
| [河北省征兵工作条例](原文/河北省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303) | 54 | [第 9 条 · 义务](行为规范006.lean#L330) · [第 10 条 · 义务与禁止](条文补录601.lean#L1561) · [第 12 条 · 义务](行为规范006.lean#L334) · [第 13 条 · 年满周岁](条文补录101.lean#L1394) · [第 14 条 · 义务](行为规范006.lean#L338) · [第 16 条 · 义务](行为规范006.lean#L342) · [第 23 条 · 条件许可行为](条文补录901.lean#L974) · [第 28 条 · 义务](行为规范006.lean#L346) · [第 29 条 · 义务](行为规范006.lean#L350) · [第 30 条 · 分句条件义务](条文补录601.lean#L1574) · [第 32 条 · 县级以上职责](条文补录701.lean#L1769) · [第 36 条 · 数量下限](条文补录101.lean#L1407) · [第 38 条 · 许可条件与方式](条文补录2101.lean#L831) · [第 41 条 · 县级以上职责](条文补录701.lean#L1782) · [第 43 条 · 阶段义务](条文补录501.lean#L912) · [第 47 条 · 分句条件义务](条文补录601.lean#L1587) · [第 48 条 · 罚款区间](数值规则.lean#L1069) · [第 49 条 · 倍数罚款](条文补录101.lean#L1418) · [第 50 条 · 倍数罚款](条文补录101.lean#L1432) · [第 51 条 · 罚款区间](条文补录002.lean#L1792) · [第 52 条 · 任一情形](条文补录002.lean#L1805) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 54 条 · 施行日](条文补录002.lean#L1822) |
| [河北省律师执业保障和规范条例](原文/河北省律师执业保障和规范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f) | 55 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 4 条 · 先义务后禁止分句核对](条文补录4901.lean#L114) · [第 7 条 · 义务](行为规范006.lean#L357) · [第 8 条 · 义务](行为规范006.lean#L361) · [第 9 条 · 工作日数余量](条文补录002.lean#L1835) · [第 10 条 · 条件义务](条文补录402.lean#L93) · [第 11 条 · 工作日数余量](条文补录002.lean#L1849) · [第 12 条 · 工作日数余量](条文补录002.lean#L1862) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1600) · [第 14 条 · 数量下限](条文补录101.lean#L1446) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L824) · [第 17 条 · 条件义务](条文补录402.lean#L106) · [第 18 条 · 分句条件义务](条文补录601.lean#L1613) · [第 20 条 · 分句条件义务](条文补录601.lean#L1626) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1639) · [第 23 条 · 任一情形](条文补录002.lean#L1876) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L310) · [第 25 条 · 及时办理](条文补录1201.lean#L1248) · [第 26 条 · 及时办理](条文补录1201.lean#L1261) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 28 条 · 义务](行为规范006.lean#L365) · [第 30 条 · 县级以上职责](条文补录701.lean#L1795) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 33 条 · 阶段禁止](条文补录501.lean#L925) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 36 条 · 禁止行为](条文补录002.lean#L1893) · [第 37 条 · 办理程度核对](条文补录2501.lean#L676) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L1274) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 44 条 · 条件许可行为](条文补录901.lean#L987) · [第 45 条 · 义务](行为规范006.lean#L369) · [第 46 条 · 义务](行为规范006.lean#L373) · [第 47 条 · 日数余量](条文补录002.lean#L1911) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 51 条 · 罚款区间](条文补录002.lean#L1924) · [第 52 条 · 罚款区间](数值规则.lean#L1082) · [第 53 条 · 罚款区间](条文补录002.lean#L1941) · [第 54 条 · 条件许可行为](条文补录901.lean#L1000) |
| [河北省志愿服务条例](原文/河北省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64) | 50 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 4 条 · 原则适用核对](条文补录3801.lean#L278) · [第 5 条 · 义务](行为规范006.lean#L380) · [第 6 条 · 直接负责事项](条文补录801.lean#L911) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L838) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 13 条 · 清单义务适用](条文补录2001.lean#L405) · [第 14 条 · 主体许可行为](条文补录901.lean#L1013) · [第 16 条 · 清单义务适用](条文补录2001.lean#L419) · [第 17 条 · 阶段义务](条文补录501.lean#L938) · [第 18 条 · 义务](行为规范006.lean#L384) · [第 19 条 · 义务](行为规范006.lean#L388) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L951) · [第 22 条 · 许可条件与依据](条文补录2101.lean#L844) · [第 24 条 · 义务](行为规范006.lean#L392) · [第 25 条 · 任一情形](条文补录002.lean#L1959) · [第 26 条 · 清单义务适用](条文补录2001.lean#L433) · [第 27 条 · 制定文件](条文补录1601.lean#L727) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L825) · [第 32 条 · 义务](行为规范006.lean#L396) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 35 条 · 义务](行为规范006.lean#L400) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 38 条 · 义务](行为规范006.lean#L404) · [第 39 条 · 义务](行为规范006.lean#L408) · [第 41 条 · 鼓励事项](条文补录1501.lean#L852) · [第 42 条 · 鼓励事项](条文补录1501.lean#L866) · [第 43 条 · 条件义务](条文补录402.lean#L119) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 48 条 · 两条可选路径核对](条文补录5301.lean#L81) |
| [河北省技术市场条例](原文/河北省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7) | 34 | [第 3 条 · 义务](行为规范006.lean#L415) · [第 4 条 · 分项义务](条文补录301.lean#L1825) · [第 5 条 · 并列两项任务](条文补录1101.lean#L663) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L95) · [第 10 条 · 并列行为核对](条文补录2301.lean#L712) · [第 11 条 · 禁止行为](条文补录002.lean#L1978) · [第 14 条 · 如实提供](条文补录1201.lean#L1287) · [第 15 条 · 决定审批主体](条文补录2201.lean#L831) · [第 17 条 · 期限余量](数值规则.lean#L1098) · [第 18 条 · 分句条件义务](条文补录601.lean#L1652) · [第 20 条 · 阶段义务](条文补录501.lean#L964) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 22 条 · 条件许可行为](条文补录901.lean#L1026) · [第 23 条 · 义务](行为规范006.lean#L419) · [第 24 条 · 义务](行为规范006.lean#L423) · [第 25 条 · 义务](行为规范006.lean#L427) · [第 26 条 · 义务](行为规范006.lean#L431) · [第 27 条 · 义务](行为规范006.lean#L435) · [第 28 条 · 义务](行为规范006.lean#L439) · [第 29 条 · 主体权利行使](条文补录901.lean#L1039) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L571) · [第 32 条 · 依法办理主体核对](条文补录5501.lean#L138) · [第 33 条 · 责任转致核对](条文补录3301.lean#L152) |
| [河北省推进京津冀社会保障卡一卡通规定](原文/河北省推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b) | 26 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 5 条 · 义务](行为规范002.lean#L404) · [第 6 条 · 直接负责事项](条文补录801.lean#L926) · [第 7 条 · 义务](行为规范002.lean#L408) · [第 8 条 · 明确事项核对](条文补录3001.lean#L155) · [第 14 条 · 鼓励事项](条文补录1501.lean#L880) · [第 15 条 · 鼓励事项](条文补录1501.lean#L894) · [第 18 条 · 义务](行为规范002.lean#L412) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L152) · [第 21 条 · 并列五项任务](条文补录1101.lean#L676) · [第 22 条 · 义务](行为规范002.lean#L416) · [第 23 条 · 阶段义务](条文补录501.lean#L977) · [第 24 条 · 责令事项核对](条文补录2601.lean#L194) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L236) |
| [河北省数字经济促进条例](原文/河北省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015) | 81 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 4 条 · 义务](行为规范006.lean#L446) · [第 5 条 · 直接负责事项](条文补录801.lean#L941) · [第 6 条 · 义务](行为规范006.lean#L450) · [第 7 条 · 义务](行为规范006.lean#L454) · [第 8 条 · 义务](行为规范006.lean#L458) · [第 9 条 · 县级以上职责](条文补录701.lean#L1821) · [第 10 条 · 县级以上职责](条文补录702.lean#L14) · [第 11 条 · 义务](行为规范006.lean#L462) · [第 12 条 · 并列三项任务](条文补录1101.lean#L689) · [第 13 条 · 县级以上职责](条文补录702.lean#L27) · [第 14 条 · 并列四项任务](条文补录1101.lean#L702) · [第 16 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 17 条 · 会同办理](条文补录1201.lean#L1300) · [第 18 条 · 并列原则核对](条文补录1401.lean#L754) · [第 19 条 · 条件义务](条文补录402.lean#L132) · [第 22 条 · 鼓励事项](条文补录1501.lean#L908) · [第 23 条 · 义务](行为规范006.lean#L466) · [第 24 条 · 义务](行为规范006.lean#L470) · [第 25 条 · 县级以上职责](条文补录702.lean#L40) · [第 26 条 · 义务](行为规范006.lean#L474) · [第 27 条 · 分句条件义务](条文补录601.lean#L1665) · [第 28 条 · 普遍义务](条文补录702.lean#L53) · [第 29 条 · 义务](行为规范006.lean#L478) · [第 32 条 · 义务](行为规范006.lean#L482) · [第 33 条 · 县级以上职责](条文补录702.lean#L66) · [第 34 条 · 县级以上职责](条文补录702.lean#L79) · [第 35 条 · 县级以上职责](条文补录702.lean#L92) · [第 37 条 · 义务](行为规范006.lean#L486) · [第 38 条 · 义务](行为规范006.lean#L490) · [第 39 条 · 义务](行为规范006.lean#L494) · [第 40 条 · 义务](行为规范006.lean#L498) · [第 41 条 · 并列三项任务](条文补录1101.lean#L715) · [第 42 条 · 义务](行为规范006.lean#L502) · [第 43 条 · 义务](行为规范006.lean#L506) · [第 44 条 · 义务](行为规范006.lean#L510) · [第 45 条 · 县级以上职责](条文补录702.lean#L105) · [第 46 条 · 义务](行为规范006.lean#L514) · [第 47 条 · 义务](行为规范006.lean#L518) · [第 48 条 · 义务](行为规范006.lean#L522) · [第 49 条 · 义务](行为规范006.lean#L526) · [第 50 条 · 县级以上职责](条文补录702.lean#L118) · [第 51 条 · 推动职责核对](条文补录2801.lean#L611) · [第 52 条 · 义务](行为规范006.lean#L530) · [第 53 条 · 义务](行为规范006.lean#L534) · [第 54 条 · 义务](行为规范006.lean#L538) · [第 55 条 · 义务](行为规范006.lean#L542) · [第 56 条 · 并列三项任务](条文补录1101.lean#L728) · [第 57 条 · 义务](行为规范006.lean#L546) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 59 条 · 义务](行为规范006.lean#L550) · [第 60 条 · 义务](行为规范006.lean#L554) · [第 61 条 · 推动职责核对](条文补录2801.lean#L624) · [第 62 条 · 义务](行为规范006.lean#L558) · [第 63 条 · 义务](行为规范006.lean#L562) · [第 64 条 · 义务](行为规范006.lean#L566) · [第 65 条 · 义务](行为规范006.lean#L570) · [第 67 条 · 义务](行为规范006.lean#L574) · [第 68 条 · 义务](行为规范006.lean#L578) · [第 69 条 · 义务](行为规范006.lean#L582) · [第 70 条 · 义务](行为规范006.lean#L586) · [第 71 条 · 义务](行为规范006.lean#L590) · [第 72 条 · 县级以上职责](条文补录702.lean#L131) · [第 73 条 · 县级以上职责](条文补录702.lean#L144) · [第 74 条 · 县级以上职责](条文补录702.lean#L157) · [第 75 条 · 义务](行为规范006.lean#L594) · [第 76 条 · 义务](行为规范006.lean#L598) · [第 77 条 · 义务](行为规范006.lean#L602) · [第 78 条 · 义务](行为规范006.lean#L606) · [第 79 条 · 列举行为择一核对](条文补录4201.lean#L585) · [第 80 条 · 法律行政法规转致](条文补录1001.lean#L1170) · [第 81 条 · 施行日](条文补录002.lean#L1996) |
| [河北省文明行为促进条例](原文/河北省文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L1847) · [第 3 条 · 并列原则核对](条文补录1401.lean#L767) · [第 5 条 · 义务](行为规范006.lean#L613) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L170) · [第 7 条 · 义务](行为规范006.lean#L617) · [第 8 条 · 义务](行为规范006.lean#L621) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L268) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 23 条 · 鼓励事项](条文补录1501.lean#L922) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 26 条 · 周期办理](条文补录1201.lean#L1313) · [第 27 条 · 县级以上职责](条文补录702.lean#L183) · [第 28 条 · 各级职责](条文补录702.lean#L196) · [第 29 条 · 及时办理](条文补录1201.lean#L1326) · [第 30 条 · 义务](行为规范006.lean#L625) · [第 31 条 · 并列行为核对](条文补录2301.lean#L726) · [第 33 条 · 义务](行为规范006.lean#L629) · [第 34 条 · 义务](行为规范006.lean#L633) · [第 35 条 · 义务](行为规范006.lean#L637) · [第 36 条 · 义务](行为规范006.lean#L641) · [第 37 条 · 条件许可行为](条文补录901.lean#L1052) · [第 38 条 · 义务](行为规范006.lean#L645) · [第 41 条 · 义务](行为规范006.lean#L649) · [第 42 条 · 县级以上职责](条文补录702.lean#L209) · [第 44 条 · 罚款区间](数值规则.lean#L1111) · [第 45 条 · 罚款区间](条文补录002.lean#L2009) · [第 46 条 · 罚款区间](条文补录002.lean#L2022) · [第 47 条 · 罚款区间](条文补录002.lean#L2039) · [第 48 条 · 罚款区间](条文补录002.lean#L2052) · [第 49 条 · 罚款上限](条文补录101.lean#L1458) · [第 50 条 · 条件许可行为](条文补录901.lean#L1065) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 52 条 · 施行日](条文补录002.lean#L2065) |
| [河北省新能源发展促进条例](原文/河北省新能源发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L1864) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 义务](行为规范002.lean#L423) · [第 5 条 · 直接负责事项](条文补录801.lean#L956) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 7 条 · 义务](行为规范002.lean#L427) · [第 9 条 · 直接负责事项](条文补录801.lean#L971) · [第 10 条 · 义务](行为规范002.lean#L431) · [第 11 条 · 并列原则核对](条文补录1401.lean#L780) · [第 13 条 · 征求职责核对](条文补录2801.lean#L637) · [第 14 条 · 义务](行为规范002.lean#L435) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 16 条 · 义务](行为规范002.lean#L439) · [第 18 条 · 义务](行为规范002.lean#L443) · [第 19 条 · 义务](行为规范002.lean#L447) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 22 条 · 义务](行为规范002.lean#L451) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 24 条 · 义务](行为规范002.lean#L455) · [第 25 条 · 义务](行为规范002.lean#L459) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 29 条 · 义务](行为规范002.lean#L463) · [第 30 条 · 并列三项任务](条文补录1101.lean#L741) · [第 31 条 · 义务](行为规范002.lean#L467) · [第 32 条 · 义务](行为规范002.lean#L471) · [第 33 条 · 义务](行为规范002.lean#L475) · [第 34 条 · 义务](行为规范002.lean#L479) · [第 35 条 · 义务](行为规范002.lean#L483) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 37 条 · 义务](行为规范002.lean#L487) · [第 38 条 · 义务](行为规范002.lean#L491) · [第 39 条 · 县级以上职责](条文补录702.lean#L222) · [第 41 条 · 义务](行为规范002.lean#L495) · [第 42 条 · 义务](行为规范002.lean#L499) · [第 43 条 · 义务](行为规范002.lean#L503) · [第 46 条 · 县级以上职责](条文补录702.lean#L235) · [第 47 条 · 义务](行为规范002.lean#L507) · [第 48 条 · 规定要求核对](条文补录1401.lean#L793) · [第 49 条 · 义务](行为规范002.lean#L511) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L599) · [第 53 条 · 责任转致核对](条文补录3301.lean#L166) |
| [河北省新闻工作管理条例](原文/河北省新闻工作管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334) | 46 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 6 条 · 义务](行为规范006.lean#L656) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L147) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L370) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 10 条 · 义务](行为规范006.lean#L660) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 13 条 · 全部条件](条文补录002.lean#L2078) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L385) · [第 17 条 · 禁止](行为规范006.lean#L664) · [第 18 条 · 分项义务](条文补录301.lean#L1881) · [第 20 条 · 阶段义务](条文补录501.lean#L990) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 23 条 · 条件下的两项禁止](条文补录601.lean#L1678) · [第 24 条 · 征求职责核对](条文补录2801.lean#L650) · [第 27 条 · 义务](行为规范006.lean#L668) · [第 29 条 · 普遍禁止](条文补录702.lean#L248) · [第 30 条 · 期限余量](数值规则.lean#L1124) · [第 31 条 · 分句条件义务](条文补录601.lean#L1691) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 42 条 · 条件许可行为](条文补录901.lean#L1078) |
| [河北省旅游条例](原文/河北省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e) | 56 | [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 办理程度核对](条文补录2501.lean#L689) · [第 4 条 · 义务](行为规范006.lean#L675) · [第 5 条 · 义务](行为规范006.lean#L679) · [第 6 条 · 县级以上职责](条文补录702.lean#L261) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 8 条 · 阶段义务](条文补录501.lean#L1003) · [第 9 条 · 条件义务](条文补录402.lean#L145) · [第 10 条 · 义务](行为规范006.lean#L683) · [第 11 条 · 义务](行为规范006.lean#L687) · [第 12 条 · 政策表述与资格](条文补录1901.lean#L965) · [第 13 条 · 义务](行为规范006.lean#L691) · [第 14 条 · 义务](行为规范006.lean#L695) · [第 15 条 · 并列两项任务](条文补录1101.lean#L754) · [第 16 条 · 义务](行为规范006.lean#L699) · [第 17 条 · 义务](行为规范006.lean#L703) · [第 18 条 · 义务](行为规范006.lean#L707) · [第 19 条 · 义务](行为规范006.lean#L711) · [第 20 条 · 分句条件义务](条文补录601.lean#L1704) · [第 21 条 · 登记备案要求](条文补录2401.lean#L310) · [第 22 条 · 两项禁止](条文补录601.lean#L1717) · [第 23 条 · 并列原则核对](条文补录1401.lean#L806) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L284) · [第 25 条 · 分项义务](条文补录302.lean#L30) · [第 27 条 · 条件禁止](条文补录402.lean#L158) · [第 28 条 · 普遍禁止](条文补录702.lean#L274) · [第 30 条 · 分句条件义务](条文补录601.lean#L1730) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L866) · [第 32 条 · 义务](行为规范006.lean#L715) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 34 条 · 适应关系核对](条文补录2701.lean#L597) · [第 35 条 · 标准规范核对](条文补录1401.lean#L819) · [第 36 条 · 义务](行为规范006.lean#L719) · [第 37 条 · 义务](行为规范006.lean#L723) · [第 39 条 · 义务](行为规范006.lean#L727) · [第 40 条 · 清单义务适用](条文补录2001.lean#L447) · [第 42 条 · 义务](行为规范006.lean#L731) · [第 43 条 · 义务](行为规范006.lean#L735) · [第 44 条 · 日数余量](条文补录002.lean#L2096) · [第 46 条 · 义务](行为规范006.lean#L739) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L613) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 50 条 · 罚款区间](条文补录002.lean#L2110) · [第 51 条 · 罚款区间](数值规则.lean#L1138) · [第 52 条 · 罚款区间](条文补录002.lean#L2123) · [第 54 条 · 责令事项核对](条文补录2601.lean#L208) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L1261) |
| [河北省机动车和非道路移动机械排放污染防治条例](原文/河北省机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L51) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 义务](行为规范006.lean#L746) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L936) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L1743) · [第 9 条 · 义务](行为规范006.lean#L750) · [第 10 条 · 义务](行为规范006.lean#L754) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 12 条 · 并列三项任务](条文补录1101.lean#L767) · [第 13 条 · 义务](行为规范006.lean#L758) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 16 条 · 条件义务](条文补录402.lean#L171) · [第 17 条 · 县级以上职责](条文补录702.lean#L287) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L610) · [第 21 条 · 分句条件禁止](条文补录601.lean#L1756) · [第 22 条 · 义务](行为规范006.lean#L762) · [第 23 条 · 加强工作](条文补录1701.lean#L350) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L1339) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 28 条 · 义务](行为规范006.lean#L766) · [第 29 条 · 分项义务](条文补录302.lean#L67) · [第 30 条 · 义务](行为规范006.lean#L770) · [第 32 条 · 义务](行为规范006.lean#L774) · [第 33 条 · 义务](行为规范006.lean#L778) · [第 37 条 · 义务](行为规范006.lean#L782) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L250) · [第 39 条 · 责令事项核对](条文补录2601.lean#L222) · [第 40 条 · 罚款区间](数值规则.lean#L1152) · [第 41 条 · 责令事项核对](条文补录2601.lean#L236) · [第 43 条 · 限期指令核对](条文补录2601.lean#L250) · [第 44 条 · 罚款区间](条文补录002.lean#L2136) · [第 45 条 · 责令事项核对](条文补录2601.lean#L264) · [第 46 条 · 责令事项核对](条文补录2601.lean#L278) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L1274) |
| [河北省村务公开条例](原文/河北省村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4) | 16 | [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L300) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L317) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L170) · [第 9 条 · 义务](行为规范002.lean#L518) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 11 条 · 义务](行为规范002.lean#L522) · [第 12 条 · 及时办理](条文补录1201.lean#L1352) · [第 13 条 · 条件许可行为](条文补录901.lean#L1091) |
| [河北省村民委员会选举办法](原文/河北省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8) | 48 | [第 2 条 · 会议承办候选逐项核对](条文补录6601.lean#L90) · [第 3 条 · 普遍禁止](条文补录702.lean#L300) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L334) · [第 10 条 · 年满周岁](条文补录101.lean#L1470) · [第 11 条 · 登记备案要求](条文补录2401.lean#L323) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 14 条 · 期限余量](数值规则.lean#L1165) · [第 15 条 · 清单义务适用](条文补录2001.lean#L461) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1782) · [第 18 条 · 阶段义务](条文补录501.lean#L1016) · [第 19 条 · 并列行为核对](条文补录2301.lean#L740) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 23 条 · 条件许可行为](条文补录901.lean#L1104) · [第 24 条 · 数量下限](条文补录101.lean#L1482) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L857) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L782) · [第 31 条 · 日数余量](条文补录002.lean#L2156) · [第 32 条 · 办理管理主体](条文补录2201.lean#L844) · [第 33 条 · 日数余量](条文补录002.lean#L2170) · [第 34 条 · 日数余量](条文补录002.lean#L2185) · [第 35 条 · 义务](行为规范006.lean#L789) · [第 36 条 · 日数余量](条文补录002.lean#L2198) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 38 条 · 条件义务](条文补录402.lean#L184) · [第 40 条 · 登记备案要求](条文补录2401.lean#L336) · [第 41 条 · 任一情形](条文补录002.lean#L2211) · [第 42 条 · 司法机关追究分支](条文补录1001.lean#L1287) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L663) |
| [河北省村镇规划建设管理条例](原文/河北省村镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0) | 50 | [第 4 条 · 依指定依据办理](条文补录1201.lean#L1365) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 6 条 · 义务](行为规范006.lean#L796) · [第 7 条 · 制定编制主体](条文补录2201.lean#L857) · [第 10 条 · 决定审批主体](条文补录2201.lean#L870) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 12 条 · 规划方案核对](条文补录1401.lean#L832) · [第 13 条 · 日数余量](条文补录002.lean#L2229) · [第 14 条 · 各级职责](条文补录702.lean#L313) · [第 16 条 · 决定审批主体](条文补录2201.lean#L883) · [第 17 条 · 及时办理](条文补录1201.lean#L1378) · [第 18 条 · 规定要求核对](条文补录1401.lean#L845) · [第 19 条 · 条件义务](条文补录402.lean#L197) · [第 20 条 · 规定要求核对](条文补录1401.lean#L858) · [第 23 条 · 必经手续要求](条文补录3501.lean#L27) · [第 25 条 · 期限余量](数值规则.lean#L1179) · [第 28 条 · 及时办理](条文补录1201.lean#L1391) · [第 31 条 · 办理管理主体](条文补录2201.lean#L896) · [第 32 条 · 义务](行为规范006.lean#L800) · [第 33 条 · 义务](行为规范006.lean#L804) · [第 36 条 · 义务](行为规范006.lean#L808) · [第 37 条 · 先义务后禁止分句核对](条文补录4901.lean#L131) · [第 38 条 · 义务](行为规范006.lean#L812) · [第 40 条 · 义务](行为规范006.lean#L816) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L122) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1300) |
| [河北省村集体财务管理条例](原文/河北省村集体财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564) | 48 | [第 2 条 · 地域和事项](条文补录302.lean#L86) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L236) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L351) · [第 9 条 · 逐年办理](条文补录1201.lean#L1404) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 20 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 26 条 · 分句条件义务](条文补录601.lean#L1795) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L415) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1417) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L1430) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L368) · [第 36 条 · 办理管理主体](条文补录2201.lean#L909) · [第 37 条 · 阶段义务](条文补录501.lean#L1029) · [第 38 条 · 任一情形](条文补录002.lean#L2246) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 44 条 · 期限余量](数值规则.lean#L1194) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1352) |
| [河北省档案条例](原文/河北省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d) | 62 | [第 2 条 · 地域和事项](条文补录302.lean#L102) · [第 3 条 · 县级以上职责](条文补录702.lean#L326) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L266) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 8 条 · 义务](行为规范002.lean#L529) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L162) · [第 10 条 · 分项义务](条文补录302.lean#L119) · [第 11 条 · 分项义务](条文补录302.lean#L141) · [第 12 条 · 分项义务](条文补录302.lean#L165) · [第 13 条 · 政策表述与资格](条文补录1901.lean#L1035) · [第 14 条 · 分项义务](条文补录302.lean#L184) · [第 15 条 · 主体许可行为](条文补录901.lean#L1117) · [第 18 条 · 并列三项任务](条文补录1101.lean#L780) · [第 19 条 · 及时办理](条文补录1201.lean#L1443) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1456) · [第 21 条 · 条件义务](条文补录402.lean#L210) · [第 22 条 · 义务](行为规范002.lean#L533) · [第 23 条 · 分句条件义务](条文补录601.lean#L1808) · [第 24 条 · 阶段义务](条文补录501.lean#L1042) · [第 25 条 · 鼓励事项](条文补录1501.lean#L950) · [第 26 条 · 周期办理](条文补录1201.lean#L1469) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L702) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 29 条 · 条件义务](条文补录402.lean#L223) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 32 条 · 条件义务](条文补录402.lean#L236) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L796) · [第 35 条 · 另有规定转致核对](条文补录3301.lean#L180) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 37 条 · 条件义务](条文补录402.lean#L249) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 39 条 · 办理程度核对](条文补录2501.lean#L715) · [第 40 条 · 义务](行为规范002.lean#L537) · [第 41 条 · 分句条件义务](条文补录601.lean#L1821) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 44 条 · 并列两项任务](条文补录1101.lean#L793) · [第 45 条 · 义务](行为规范002.lean#L541) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 49 条 · 规定要求核对](条文补录1401.lean#L871) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 51 条 · 义务](行为规范002.lean#L545) · [第 52 条 · 列举前两项分别核对](条文补录6101.lean#L385) · [第 53 条 · 条件义务](条文补录402.lean#L262) · [第 55 条 · 义务](行为规范002.lean#L549) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L627) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L641) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 59 条 · 条件许可行为](条文补录901.lean#L1130) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 61 条 · 责任转致核对](条文补录3301.lean#L194) |
| [河北省母婴保健条例](原文/河北省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec) | 47 | [第 4 条 · 职责分工事项](条文补录801.lean#L986) · [第 6 条 · 义务](行为规范006.lean#L823) · [第 7 条 · 清单义务适用](条文补录2001.lean#L475) · [第 9 条 · 义务](行为规范006.lean#L827) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L880) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L894) · [第 12 条 · 阶段义务](条文补录501.lean#L1055) · [第 14 条 · 义务](行为规范006.lean#L831) · [第 15 条 · 任一情形](条文补录002.lean#L2264) · [第 17 条 · 制定编制主体](条文补录2201.lean#L922) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L636) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 27 条 · 期限余量](数值规则.lean#L1208) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L14) · [第 29 条 · 并列行为核对](条文补录2301.lean#L754) · [第 33 条 · 办理程度核对](条文补录2501.lean#L728) · [第 36 条 · 办理程度核对](条文补录2501.lean#L741) · [第 37 条 · 列举条件择一核对](条文补录4201.lean#L655) · [第 39 条 · 罚款区间](条文补录002.lean#L2283) · [第 40 条 · 限期指令核对](条文补录2601.lean#L292) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 43 条 · 条件许可行为](条文补录901.lean#L1143) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L714) |
| [河北省民兵预备役工作条例](原文/河北省民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd) | 44 | [第 8 条 · 义务](行为规范006.lean#L838) · [第 12 条 · 全部条件](条文补录002.lean#L2296) · [第 17 条 · 办理管理主体](条文补录2201.lean#L935) · [第 21 条 · 义务](行为规范006.lean#L842) · [第 22 条 · 数量下限](条文补录101.lean#L1495) · [第 25 条 · 条件义务](条文补录402.lean#L275) · [第 27 条 · 义务](行为规范006.lean#L846) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L730) |
| [河北省民用建筑节能条例](原文/河北省民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3) | 53 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [第 4 条 · 直接负责事项](条文补录801.lean#L1001) · [第 5 条 · 义务](行为规范006.lean#L853) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L177) · [第 7 条 · 义务](行为规范006.lean#L857) · [第 9 条 · 期限余量](数值规则.lean#L1222) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L908) · [第 11 条 · 义务](行为规范006.lean#L861) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 15 条 · 条件许可行为](条文补录901.lean#L1156) · [第 16 条 · 办理管理主体](条文补录2201.lean#L948) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 18 条 · 条件义务](条文补录402.lean#L288) · [第 19 条 · 鼓励事项](条文补录1501.lean#L964) · [第 20 条 · 签署事项核对](条文补录3001.lean#L168) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 22 条 · 明确事项核对](条文补录3001.lean#L181) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 26 条 · 义务](行为规范006.lean#L865) · [第 27 条 · 并列行为核对](条文补录2301.lean#L768) · [第 29 条 · 分句条件义务](条文补录602.lean#L27) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L40) · [第 31 条 · 县级以上职责](条文补录702.lean#L339) · [第 32 条 · 阶段义务](条文补录501.lean#L1068) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L649) · [第 34 条 · 决定审批主体](条文补录2201.lean#L961) · [第 36 条 · 义务](行为规范006.lean#L869) · [第 37 条 · 条件下的两项义务](条文补录602.lean#L53) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L810) · [第 42 条 · 义务](行为规范006.lean#L873) · [第 43 条 · 义务](行为规范006.lean#L877) · [第 44 条 · 条件义务](条文补录402.lean#L301) · [第 45 条 · 义务](行为规范006.lean#L881) · [第 46 条 · 条件下的两项义务](条文补录602.lean#L66) · [第 47 条 · 列举行为行政处分核对](条文补录3401.lean#L264) · [第 48 条 · 处罚转致核对](条文补录3301.lean#L208) · [第 49 条 · 罚款区间](条文补录002.lean#L2314) · [第 50 条 · 罚款区间](条文补录002.lean#L2327) · [第 51 条 · 罚款区间](条文补录002.lean#L2340) |
| [河北省民用建筑装饰装修安全管理若干规定](原文/河北省民用建筑装饰装修安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad) | 35 | [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L352) · [第 5 条 · 义务](行为规范006.lean#L888) · [第 6 条 · 条件下的两项义务](条文补录602.lean#L79) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1482) · [第 10 条 · 工作日数余量](条文补录002.lean#L2353) · [第 11 条 · 条件义务](条文补录402.lean#L314) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 13 条 · 工作日数余量](条文补录002.lean#L2367) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L152) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 17 条 · 规定要求核对](条文补录1401.lean#L884) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L92) · [第 21 条 · 义务](行为规范006.lean#L892) · [第 22 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 24 条 · 罚款区间](条文补录002.lean#L2382) · [第 25 条 · 罚款区间](条文补录002.lean#L2395) · [第 27 条 · 罚款上限](条文补录101.lean#L1506) · [第 28 条 · 罚款区间](条文补录002.lean#L2408) · [第 29 条 · 罚款区间](条文补录002.lean#L2421) · [第 30 条 · 罚款区间](数值规则.lean#L1237) · [第 33 条 · 任一情形](条文补录002.lean#L2434) · [第 35 条 · 施行日](条文补录002.lean#L2452) |
| [河北省民用机场条例](原文/河北省民用机场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800) | 42 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L237) · [第 3 条 · 并列原则核对](条文补录1401.lean#L897) · [第 4 条 · 加强工作](条文补录1701.lean#L363) · [第 5 条 · 县级以上职责](条文补录702.lean#L365) · [第 7 条 · 义务](行为规范006.lean#L899) · [第 10 条 · 义务](行为规范006.lean#L903) · [第 11 条 · 义务](行为规范006.lean#L907) · [第 12 条 · 义务](行为规范006.lean#L911) · [第 13 条 · 义务](行为规范006.lean#L915) · [第 14 条 · 义务](行为规范006.lean#L919) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L922) · [第 16 条 · 义务](行为规范006.lean#L923) · [第 17 条 · 书面方式](条文补录1201.lean#L1495) · [第 19 条 · 并列义务](条文补录402.lean#L327) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L489) · [第 21 条 · 立即办理](条文补录1201.lean#L1508) · [第 22 条 · 分句条件义务](条文补录602.lean#L105) · [第 23 条 · 义务](行为规范006.lean#L927) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 27 条 · 结合特定情况办理](条文补录1801.lean#L532) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L545) · [第 30 条 · 义务](行为规范006.lean#L931) · [第 31 条 · 义务](行为规范006.lean#L935) · [第 32 条 · 义务](行为规范006.lean#L939) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 34 条 · 义务](行为规范006.lean#L943) · [第 35 条 · 并列两项任务](条文补录1101.lean#L806) · [第 36 条 · 期限余量](数值规则.lean#L1250) · [第 37 条 · 罚款区间](条文补录002.lean#L2465) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1417) · [第 39 条 · 责任转致核对](条文补录3301.lean#L222) · [第 42 条 · 施行日](条文补录002.lean#L2478) |
| [河北省民营经济促进条例](原文/河北省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9) | 70 | [第 2 条 · 地域和事项](条文补录302.lean#L206) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 义务](行为规范006.lean#L950) · [第 5 条 · 县级以上职责](条文补录702.lean#L378) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 8 条 · 义务](行为规范006.lean#L954) · [第 9 条 · 依法许可事项核对](条文补录5501.lean#L166) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L754) · [第 12 条 · 公示公开要求](条文补录2401.lean#L349) · [第 14 条 · 义务](行为规范006.lean#L958) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 16 条 · 期限余量](数值规则.lean#L1263) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 18 条 · 义务](行为规范006.lean#L962) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 22 条 · 义务](行为规范006.lean#L966) · [第 24 条 · 义务](行为规范006.lean#L970) · [第 25 条 · 义务](行为规范006.lean#L974) · [第 26 条 · 义务](行为规范006.lean#L978) · [第 27 条 · 义务](行为规范006.lean#L982) · [第 28 条 · 义务](行为规范006.lean#L986) · [第 29 条 · 义务](行为规范006.lean#L990) · [第 31 条 · 义务](行为规范006.lean#L994) · [第 32 条 · 义务](行为规范006.lean#L998) · [第 33 条 · 义务](行为规范006.lean#L1002) · [第 34 条 · 义务](行为规范006.lean#L1006) · [第 35 条 · 条件许可行为](条文补录901.lean#L1169) · [第 36 条 · 义务](行为规范006.lean#L1010) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 39 条 · 义务](行为规范006.lean#L1014) · [第 40 条 · 义务](行为规范006.lean#L1018) · [第 41 条 · 义务](行为规范006.lean#L1022) · [第 42 条 · 义务](行为规范006.lean#L1026) · [第 43 条 · 县级以上职责](条文补录702.lean#L391) · [第 45 条 · 县级以上职责](条文补录702.lean#L404) · [第 46 条 · 义务](行为规范006.lean#L1030) · [第 47 条 · 县级以上职责](条文补录702.lean#L417) · [第 48 条 · 义务](行为规范006.lean#L1034) · [第 49 条 · 义务](行为规范006.lean#L1038) · [第 50 条 · 条件义务](条文补录402.lean#L340) · [第 51 条 · 义务](行为规范006.lean#L1042) · [第 52 条 · 义务](行为规范006.lean#L1046) · [第 53 条 · 会同办理](条文补录1201.lean#L1521) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 56 条 · 义务](行为规范006.lean#L1050) · [第 57 条 · 义务与禁止](条文补录602.lean#L118) · [第 59 条 · 任一情形](条文补录002.lean#L2491) · [第 61 条 · 规定要求核对](条文补录1401.lean#L910) · [第 62 条 · 义务](行为规范006.lean#L1054) · [第 63 条 · 义务](行为规范006.lean#L1058) · [第 64 条 · 义务](行为规范006.lean#L1062) · [第 65 条 · 列举情形择一核对](条文补录4201.lean#L669) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 69 条 · 法律行政法规转致](条文补录1001.lean#L1430) · [第 70 条 · 施行日](条文补录002.lean#L2506) |
| [河北省气候资源保护和开发利用条例](原文/河北省气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130) | 38 | [第 2 条 · 地域和事项](条文补录302.lean#L223) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 4 条 · 义务](行为规范006.lean#L1069) · [第 6 条 · 并列两项任务](条文补录1101.lean#L819) · [第 7 条 · 义务](行为规范006.lean#L1073) · [第 8 条 · 直接负责事项](条文补录801.lean#L1016) · [第 9 条 · 义务](行为规范006.lean#L1077) · [第 10 条 · 办理程度核对](条文补录2501.lean#L767) · [第 11 条 · 两项禁止](条文补录602.lean#L131) · [第 12 条 · 鼓励事项](条文补录1501.lean#L978) · [第 13 条 · 组织职责核对](条文补录2801.lean#L689) · [第 14 条 · 制定编制主体](条文补录2201.lean#L974) · [第 15 条 · 义务](行为规范006.lean#L1081) · [第 16 条 · 义务](行为规范006.lean#L1085) · [第 17 条 · 周期办理](条文补录1201.lean#L1534) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 19 条 · 义务](行为规范006.lean#L1089) · [第 20 条 · 义务](行为规范006.lean#L1093) · [第 21 条 · 义务](行为规范006.lean#L1097) · [第 22 条 · 县级以上职责](条文补录702.lean#L430) · [第 23 条 · 义务](行为规范006.lean#L1101) · [第 24 条 · 义务](行为规范006.lean#L1105) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 27 条 · 义务](行为规范006.lean#L1109) · [第 28 条 · 并列四项任务](条文补录1101.lean#L832) · [第 29 条 · 义务](行为规范006.lean#L1113) · [第 30 条 · 并列行为核对](条文补录2301.lean#L782) · [第 31 条 · 县级以上职责](条文补录702.lean#L443) · [第 32 条 · 县级以上职责](条文补录702.lean#L456) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L278) · [第 34 条 · 罚款区间](条文补录002.lean#L2519) · [第 35 条 · 罚款区间](条文补录003.lean#L14) · [第 36 条 · 罚款区间](数值规则.lean#L1277) |
| [河北省气象探测条例](原文/河北省气象探测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced) | 44 | [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1443) · [第 3 条 · 义务](行为规范007.lean#L12) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 5 条 · 义务](行为规范007.lean#L16) · [第 7 条 · 义务](行为规范007.lean#L20) · [第 8 条 · 义务](行为规范007.lean#L24) · [第 10 条 · 县级以上职责](条文补录702.lean#L469) · [第 11 条 · 义务](行为规范007.lean#L28) · [第 12 条 · 分句条件禁止](条文补录602.lean#L144) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 15 条 · 义务](行为规范007.lean#L32) · [第 16 条 · 条件义务](条文补录402.lean#L353) · [第 17 条 · 义务](行为规范007.lean#L36) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L1081) · [第 20 条 · 义务](行为规范007.lean#L40) · [第 21 条 · 义务](行为规范007.lean#L44) · [第 22 条 · 禁止行为](条文补录003.lean#L32) · [第 24 条 · 义务](行为规范007.lean#L48) · [第 25 条 · 义务](行为规范007.lean#L52) · [第 26 条 · 义务](行为规范007.lean#L56) · [第 27 条 · 义务](行为规范007.lean#L60) · [第 28 条 · 义务](行为规范007.lean#L64) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 31 条 · 普遍禁止](条文补录702.lean#L482) · [第 32 条 · 义务](行为规范007.lean#L68) · [第 34 条 · 并列两项任务](条文补录1101.lean#L845) · [第 35 条 · 义务](行为规范007.lean#L72) · [第 36 条 · 组织职责核对](条文补录2801.lean#L702) · [第 37 条 · 并列三项任务](条文补录1101.lean#L858) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 39 条 · 罚款上限](条文补录101.lean#L1517) · [第 40 条 · 罚款上限](条文补录101.lean#L1531) · [第 41 条 · 罚款区间](数值规则.lean#L1290) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1469) · [第 44 条 · 施行日](条文补录003.lean#L50) |
| [河北省气象灾害防御条例](原文/河北省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990) | 47 | [第 2 条 · 地域和事项](条文补录302.lean#L240) · [第 4 条 · 义务](行为规范007.lean#L79) · [第 5 条 · 县级以上职责](条文补录702.lean#L495) · [第 6 条 · 义务](行为规范007.lean#L83) · [第 7 条 · 义务](行为规范007.lean#L87) · [第 8 条 · 义务](行为规范007.lean#L91) · [第 9 条 · 义务](行为规范007.lean#L95) · [第 10 条 · 义务](行为规范007.lean#L99) · [第 12 条 · 义务](行为规范007.lean#L103) · [第 13 条 · 并列行为核对](条文补录2301.lean#L796) · [第 14 条 · 义务](行为规范007.lean#L107) · [第 15 条 · 义务](行为规范007.lean#L111) · [第 17 条 · 义务](行为规范007.lean#L115) · [第 18 条 · 义务](行为规范007.lean#L119) · [第 19 条 · 县级以上职责](条文补录702.lean#L508) · [第 20 条 · 义务](行为规范007.lean#L123) · [第 22 条 · 义务](行为规范007.lean#L127) · [第 23 条 · 义务](行为规范007.lean#L131) · [第 24 条 · 义务](行为规范007.lean#L135) · [第 25 条 · 义务](行为规范007.lean#L139) · [第 26 条 · 义务](行为规范007.lean#L143) · [第 27 条 · 义务](行为规范007.lean#L147) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L445) · [第 31 条 · 义务](行为规范007.lean#L151) · [第 34 条 · 义务](行为规范007.lean#L155) · [第 35 条 · 组织职责核对](条文补录2801.lean#L715) · [第 36 条 · 义务](行为规范007.lean#L159) · [第 38 条 · 义务](行为规范007.lean#L163) · [第 40 条 · 义务](行为规范007.lean#L167) · [第 41 条 · 义务](行为规范007.lean#L171) · [第 42 条 · 并列行为核对](条文补录2301.lean#L810) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L683) · [第 45 条 · 罚款上限](条文补录101.lean#L1542) · [第 46 条 · 罚款区间](数值规则.lean#L1303) |
| [河北省水利工程管理条例](原文/河北省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae) | 52 | [第 3 条 · 直接负责事项](条文补录801.lean#L1031) · [第 4 条 · 并列义务](条文补录402.lean#L366) · [第 5 条 · 各级职责](条文补录702.lean#L521) · [第 7 条 · 机关承办候选逐项核对](条文补录6601.lean#L154) · [第 10 条 · 并列两项任务](条文补录1101.lean#L871) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 13 条 · 条件义务](条文补录402.lean#L379) · [第 14 条 · 分项义务](条文补录302.lean#L258) · [第 15 条 · 禁止行为](条文补录003.lean#L63) · [第 17 条 · 条件许可行为](条文补录901.lean#L1182) · [第 18 条 · 征求职责核对](条文补录2801.lean#L728) · [第 19 条 · 阶段义务](条文补录501.lean#L1094) · [第 21 条 · 规划方案核对](条文补录1401.lean#L923) · [第 23 条 · 义务](行为规范007.lean#L178) · [第 25 条 · 禁止行为](条文补录003.lean#L79) · [第 26 条 · 禁止行为](条文补录003.lean#L98) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 30 条 · 义务](行为规范007.lean#L182) · [第 32 条 · 及时办理](条文补录1201.lean#L1547) · [第 33 条 · 义务](行为规范007.lean#L186) · [第 34 条 · 义务](行为规范007.lean#L190) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 36 条 · 普遍禁止](条文补录702.lean#L534) · [第 37 条 · 义务](行为规范007.lean#L194) · [第 40 条 · 罚款区间](条文补录003.lean#L114) · [第 41 条 · 罚款区间](条文补录003.lean#L127) · [第 43 条 · 罚款区间](条文补录003.lean#L140) · [第 44 条 · 罚款区间](数值规则.lean#L1316) · [第 45 条 · 罚款区间](条文补录003.lean#L153) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 49 条 · 条件许可行为](条文补录901.lean#L1195) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1482) · [第 51 条 · 可选办理方式](条文补录3101.lean#L936) |
| [河北省水文管理条例](原文/河北省水文管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87) | 38 | [第 3 条 · 加强工作](条文补录1701.lean#L376) · [第 4 条 · 直接负责事项](条文补录801.lean#L1046) · [第 5 条 · 并列两项任务](条文补录1101.lean#L884) · [第 6 条 · 义务](行为规范007.lean#L201) · [第 7 条 · 义务](行为规范007.lean#L205) · [第 8 条 · 分句条件义务](条文补录602.lean#L157) · [第 9 条 · 规划方案核对](条文补录1401.lean#L936) · [第 10 条 · 义务](行为规范007.lean#L209) · [第 11 条 · 决定审批主体](条文补录2201.lean#L987) · [第 12 条 · 并列行为核对](条文补录2301.lean#L824) · [第 13 条 · 义务](行为规范007.lean#L213) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L402) · [第 18 条 · 义务](行为规范007.lean#L217) · [第 19 条 · 阶段义务](条文补录501.lean#L1107) · [第 20 条 · 义务](行为规范007.lean#L221) · [第 21 条 · 条件下的两项义务](条文补录602.lean#L170) · [第 23 条 · 条件禁止](条文补录402.lean#L392) · [第 25 条 · 义务](行为规范007.lean#L225) · [第 27 条 · 义务](行为规范007.lean#L229) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L183) · [第 31 条 · 罚款区间](数值规则.lean#L1329) · [第 34 条 · 责令事项核对](条文补录2601.lean#L306) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1495) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L697) |
| [河北省水污染防治条例](原文/河北省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488) | 66 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L252) · [第 4 条 · 及时办理](条文补录1201.lean#L1573) · [第 5 条 · 职责分工事项](条文补录801.lean#L1061) · [第 7 条 · 义务](行为规范007.lean#L236) · [第 8 条 · 义务](行为规范007.lean#L240) · [第 9 条 · 义务](行为规范007.lean#L244) · [第 10 条 · 主体许可行为](条文补录901.lean#L1208) · [第 11 条 · 义务](行为规范007.lean#L248) · [第 12 条 · 义务](行为规范007.lean#L252) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 14 条 · 制定编制主体](条文补录2201.lean#L1000) · [第 15 条 · 分项禁止](条文补录302.lean#L276) · [第 16 条 · 分句条件义务](条文补录602.lean#L196) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 20 条 · 义务](行为规范007.lean#L256) · [第 22 条 · 禁止行为](条文补录003.lean#L166) · [第 23 条 · 义务](行为规范007.lean#L260) · [第 27 条 · 义务](行为规范007.lean#L264) · [第 28 条 · 义务](行为规范007.lean#L268) · [第 31 条 · 义务](行为规范007.lean#L272) · [第 32 条 · 义务](行为规范007.lean#L276) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 34 条 · 义务](行为规范007.lean#L280) · [第 35 条 · 义务](行为规范007.lean#L284) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 37 条 · 标准规范核对](条文补录1401.lean#L949) · [第 38 条 · 义务](行为规范007.lean#L288) · [第 39 条 · 义务](行为规范007.lean#L292) · [第 40 条 · 立即办理](条文补录1201.lean#L1586) · [第 41 条 · 立即办理](条文补录1201.lean#L1599) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 43 条 · 立即办理](条文补录1201.lean#L1612) · [第 44 条 · 义务](行为规范007.lean#L296) · [第 45 条 · 义务](行为规范007.lean#L300) · [第 46 条 · 义务](行为规范007.lean#L304) · [第 47 条 · 义务](行为规范007.lean#L308) · [第 48 条 · 义务](行为规范007.lean#L312) · [第 49 条 · 当时履责分支核对](条文补录3701.lean#L838) · [第 50 条 · 义务](行为规范007.lean#L316) · [第 51 条 · 条件下的两项义务](条文补录602.lean#L209) · [第 52 条 · 分句条件义务](条文补录602.lean#L222) · [第 53 条 · 并列行为核对](条文补录2301.lean#L838) · [第 55 条 · 义务](行为规范007.lean#L320) · [第 56 条 · 及时办理](条文补录1201.lean#L1625) · [第 57 条 · 并列义务](条文补录402.lean#L405) · [第 58 条 · 公示公开要求](条文补录2401.lean#L362) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L883) · [第 61 条 · 条件义务](条文补录402.lean#L418) · [第 62 条 · 条件义务](条文补录402.lean#L431) · [第 63 条 · 履职行为处分核对](条文补录3401.lean#L292) · [第 64 条 · 罚款区间](数值规则.lean#L1343) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L1508) |
| [河北省永定河保护条例](原文/河北省永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6) | 61 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L267) · [第 5 条 · 义务](行为规范007.lean#L327) · [第 6 条 · 直接负责事项](条文补录801.lean#L1076) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 8 条 · 义务](行为规范007.lean#L331) · [第 9 条 · 义务](行为规范007.lean#L335) · [第 10 条 · 义务](行为规范007.lean#L339) · [第 11 条 · 义务](行为规范007.lean#L343) · [第 12 条 · 义务](行为规范007.lean#L347) · [第 13 条 · 并列两项任务](条文补录1101.lean#L897) · [第 14 条 · 并列三项任务](条文补录1101.lean#L910) · [第 15 条 · 义务](行为规范007.lean#L351) · [第 16 条 · 义务](行为规范007.lean#L355) · [第 17 条 · 义务](行为规范007.lean#L359) · [第 18 条 · 标准规范核对](条文补录1401.lean#L962) · [第 19 条 · 禁止行为](条文补录003.lean#L189) · [第 20 条 · 义务](行为规范007.lean#L363) · [第 21 条 · 组织职责核对](条文补录2801.lean#L741) · [第 22 条 · 组织职责核对](条文补录2801.lean#L754) · [第 23 条 · 义务](行为规范007.lean#L367) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 25 条 · 义务与禁止](条文补录602.lean#L235) · [第 28 条 · 并列三项任务](条文补录1101.lean#L923) · [第 29 条 · 义务](行为规范007.lean#L371) · [第 30 条 · 期间履责分支核对](条文补录3701.lean#L852) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L492) · [第 32 条 · 义务](行为规范007.lean#L375) · [第 33 条 · 义务](行为规范007.lean#L379) · [第 34 条 · 义务](行为规范007.lean#L383) · [第 35 条 · 并列原则分项复核](条文补录5901.lean#L311) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L896) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L460) · [第 39 条 · 义务](行为规范007.lean#L387) · [第 41 条 · 批准或同意等前提](条文补录501.lean#L1120) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 43 条 · 义务](行为规范007.lean#L391) · [第 44 条 · 组织活动](条文补录1701.lean#L389) · [第 45 条 · 义务](行为规范007.lean#L395) · [第 46 条 · 并列四项任务](条文补录1101.lean#L936) · [第 47 条 · 会同办理](条文补录1201.lean#L1638) · [第 48 条 · 义务](行为规范007.lean#L399) · [第 50 条 · 当时履责分支核对](条文补录3701.lean#L866) · [第 51 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 52 条 · 当时履责分支核对](条文补录3701.lean#L880) · [第 53 条 · 可选组织及规划](条文补录3101.lean#L950) · [第 54 条 · 及时办理](条文补录1201.lean#L1651) · [第 57 条 · 义务](行为规范007.lean#L403) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1521) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 61 条 · 施行日](条文补录003.lean#L206) |
| [河北省河湖保护和治理条例](原文/河北省河湖保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491) | 57 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L282) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L547) · [第 5 条 · 义务](行为规范007.lean#L410) · [第 6 条 · 义务](行为规范007.lean#L414) · [第 7 条 · 义务](行为规范007.lean#L418) · [第 8 条 · 明示途径核对](条文补录2701.lean#L688) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L192) · [第 10 条 · 义务](行为规范007.lean#L422) · [第 11 条 · 义务](行为规范007.lean#L426) · [第 12 条 · 义务](行为规范007.lean#L430) · [第 13 条 · 义务](行为规范007.lean#L434) · [第 14 条 · 义务](行为规范007.lean#L438) · [第 15 条 · 县级以上职责](条文补录702.lean#L560) · [第 16 条 · 义务](行为规范007.lean#L442) · [第 17 条 · 层级履行核对](条文补录4701.lean#L253) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 20 条 · 义务](行为规范007.lean#L446) · [第 21 条 · 义务](行为规范007.lean#L450) · [第 22 条 · 义务](行为规范007.lean#L454) · [第 23 条 · 义务](行为规范007.lean#L458) · [第 24 条 · 义务](行为规范007.lean#L462) · [第 25 条 · 义务](行为规范007.lean#L466) · [第 26 条 · 义务](行为规范007.lean#L470) · [第 27 条 · 义务](行为规范007.lean#L474) · [第 29 条 · 义务](行为规范007.lean#L478) · [第 30 条 · 义务](行为规范007.lean#L482) · [第 31 条 · 义务](行为规范007.lean#L486) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 33 条 · 义务](行为规范007.lean#L490) · [第 34 条 · 义务](行为规范007.lean#L494) · [第 35 条 · 符合要求核对](条文补录3801.lean#L306) · [第 36 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 39 条 · 禁止行为](条文补录003.lean#L219) · [第 40 条 · 义务](行为规范007.lean#L498) · [第 42 条 · 义务](行为规范007.lean#L502) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 44 条 · 义务](行为规范007.lean#L506) · [第 45 条 · 义务](行为规范007.lean#L510) · [第 46 条 · 义务](行为规范007.lean#L514) · [第 48 条 · 两类引用要求核对](条文补录5201.lean#L507) · [第 50 条 · 并列时效核对](条文补录2301.lean#L852) · [第 51 条 · 条件义务](条文补录402.lean#L444) · [第 52 条 · 主体许可行为](条文补录901.lean#L1221) · [第 53 条 · 义务](行为规范007.lean#L518) · [第 54 条 · 列举行为处分核对](条文补录3401.lean#L306) · [第 55 条 · 倍数罚款](条文补录101.lean#L1556) |
| [河北省沿海船舶边防治安管理条例](原文/河北省沿海船舶边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53) | 36 | [第 5 条 · 直接负责事项](条文补录801.lean#L1091) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L623) · [第 8 条 · 任一情形](条文补录003.lean#L240) · [第 9 条 · 日数余量](条文补录003.lean#L259) · [第 11 条 · 条件义务](条文补录402.lean#L457) · [第 12 条 · 日数余量](条文补录003.lean#L272) · [第 16 条 · 日数余量](条文补录003.lean#L286) · [第 17 条 · 并列行为核对](条文补录2301.lean#L866) · [第 18 条 · 分句条件义务](条文补录602.lean#L248) · [第 20 条 · 分句条件义务](条文补录602.lean#L261) · [第 26 条 · 罚款区间](数值规则.lean#L1356) · [第 27 条 · 任一情形](条文补录003.lean#L299) · [第 28 条 · 罚款区间](条文补录003.lean#L317) · [第 29 条 · 罚款区间](条文补录003.lean#L334) · [第 31 条 · 数量上限](条文补录101.lean#L1570) · [第 32 条 · 阶段义务](条文补录501.lean#L1133) |
| [河北省法律援助条例](原文/河北省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L294) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 义务](行为规范007.lean#L525) · [第 5 条 · 职责分工事项](条文补录801.lean#L1106) · [第 6 条 · 并列三项任务](条文补录1101.lean#L949) · [第 7 条 · 义务](行为规范007.lean#L529) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 11 条 · 明示途径核对](条文补录2701.lean#L701) · [第 12 条 · 义务](行为规范007.lean#L533) · [第 13 条 · 并列行为核对](条文补录2301.lean#L880) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L1231) · [第 15 条 · 义务](行为规范007.lean#L537) · [第 16 条 · 义务](行为规范007.lean#L541) · [第 20 条 · 阶段义务](条文补录501.lean#L1146) · [第 23 条 · 任一情形](条文补录003.lean#L347) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L894) · [第 25 条 · 义务](行为规范007.lean#L545) · [第 26 条 · 日数余量](条文补录003.lean#L367) · [第 27 条 · 办理管理主体](条文补录2201.lean#L1013) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L908) · [第 31 条 · 日数余量](条文补录003.lean#L381) · [第 32 条 · 列举情形之一](条文补录302.lean#L311) · [第 33 条 · 列举情形之一](条文补录302.lean#L330) · [第 34 条 · 日数余量](条文补录003.lean#L395) · [第 35 条 · 条件义务](条文补录402.lean#L470) · [第 38 条 · 期限余量](数值规则.lean#L1369) · [第 39 条 · 义务](行为规范007.lean#L549) · [第 40 条 · 义务](行为规范007.lean#L553) · [第 42 条 · 条件义务](条文补录402.lean#L483) · [第 44 条 · 义务](行为规范007.lean#L557) · [第 45 条 · 义务](行为规范007.lean#L561) · [第 47 条 · 罚款上限](条文补录101.lean#L1581) · [第 48 条 · 倍数罚款](条文补录101.lean#L1592) · [第 50 条 · 施行日](条文补录003.lean#L410) |
| [河北省法治宣传教育条例](原文/河北省法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1) | 46 | [第 2 条 · 地域和事项](条文补录302.lean#L355) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L419) · [第 6 条 · 义务](行为规范002.lean#L556) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L992) · [第 13 条 · 义务](行为规范002.lean#L560) · [第 14 条 · 义务](行为规范002.lean#L564) · [第 15 条 · 义务](行为规范002.lean#L568) · [第 17 条 · 义务](行为规范002.lean#L572) · [第 19 条 · 义务](行为规范002.lean#L576) · [第 20 条 · 并列两项任务](条文补录1101.lean#L962) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 23 条 · 义务](行为规范002.lean#L580) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L1006) · [第 27 条 · 并列义务](条文补录402.lean#L496) · [第 28 条 · 义务](行为规范002.lean#L584) · [第 29 条 · 义务](行为规范002.lean#L588) · [第 31 条 · 义务](行为规范002.lean#L592) · [第 32 条 · 义务](行为规范002.lean#L596) · [第 33 条 · 加强工作](条文补录1701.lean#L402) · [第 34 条 · 义务](行为规范002.lean#L600) · [第 35 条 · 义务](行为规范002.lean#L604) · [第 36 条 · 结合特定情况办理](条文补录1801.lean#L636) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 38 条 · 加强工作](条文补录1701.lean#L415) · [第 40 条 · 义务](行为规范002.lean#L608) · [第 41 条 · 义务](行为规范002.lean#L612) · [第 42 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L207) · [第 43 条 · 县级以上职责](条文补录702.lean#L573) |
| [河北省测绘地理信息条例](原文/河北省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243) | 56 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 3 条 · 义务](行为规范007.lean#L568) · [第 4 条 · 直接负责事项](条文补录801.lean#L1121) · [第 6 条 · 义务](行为规范007.lean#L572) · [第 7 条 · 义务](行为规范007.lean#L576) · [第 8 条 · 义务](行为规范007.lean#L580) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 11 条 · 直接负责事项](条文补录801.lean#L1136) · [第 12 条 · 数量上限](条文补录101.lean#L1606) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 14 条 · 义务](行为规范007.lean#L584) · [第 15 条 · 义务](行为规范007.lean#L588) · [第 16 条 · 义务](行为规范007.lean#L592) · [第 18 条 · 工作日数余量](条文补录003.lean#L423) · [第 19 条 · 阶段义务](条文补录501.lean#L1159) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 21 条 · 期限余量](数值规则.lean#L1382) · [第 22 条 · 义务](行为规范007.lean#L596) · [第 23 条 · 征求职责核对](条文补录2801.lean#L780) · [第 24 条 · 规定要求核对](条文补录1401.lean#L975) · [第 26 条 · 条件义务](条文补录402.lean#L509) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L1172) · [第 28 条 · 条件义务](条文补录402.lean#L522) · [第 30 条 · 规定要求核对](条文补录1401.lean#L988) · [第 31 条 · 条件下的义务与禁止](条文补录602.lean#L274) · [第 32 条 · 普遍禁止](条文补录702.lean#L586) · [第 33 条 · 义务](行为规范007.lean#L600) · [第 34 条 · 义务](行为规范007.lean#L604) · [第 35 条 · 义务](行为规范007.lean#L608) · [第 37 条 · 义务](行为规范007.lean#L612) · [第 38 条 · 条件义务](条文补录402.lean#L535) · [第 39 条 · 并列义务](条文补录402.lean#L548) · [第 40 条 · 义务](行为规范007.lean#L616) · [第 42 条 · 并列义务](条文补录402.lean#L561) · [第 43 条 · 义务](行为规范007.lean#L620) · [第 44 条 · 并列义务](条文补录402.lean#L574) · [第 45 条 · 义务](行为规范007.lean#L624) · [第 46 条 · 义务](行为规范007.lean#L628) · [第 47 条 · 义务](行为规范007.lean#L632) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 49 条 · 罚款区间](条文补录003.lean#L436) · [第 51 条 · 倍数罚款](条文补录101.lean#L1624) · [第 53 条 · 罚款上限](条文补录101.lean#L1641) · [第 54 条 · 倍数罚款](条文补录101.lean#L1656) |
| [河北省海域使用管理条例](原文/河北省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54) | 45 | [第 5 条 · 规划方案核对](条文补录1401.lean#L1001) · [第 6 条 · 依法履行事项核对](条文补录5501.lean#L180) · [第 7 条 · 直接负责事项](条文补录801.lean#L1151) · [第 8 条 · 义务](行为规范007.lean#L639) · [第 10 条 · 义务](行为规范007.lean#L643) · [第 12 条 · 阶段义务](条文补录501.lean#L1185) · [第 13 条 · 期限余量](数值规则.lean#L1398) · [第 15 条 · 分句条件义务](条文补录602.lean#L287) · [第 17 条 · 义务与禁止](条文补录602.lean#L300) · [第 18 条 · 工作日数余量](条文补录003.lean#L450) · [第 19 条 · 工作日数余量](条文补录003.lean#L465) · [第 20 条 · 任一情形](条文补录003.lean#L478) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L922) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L1664) · [第 26 条 · 条件义务](条文补录402.lean#L587) · [第 27 条 · 先义务后禁止分句核对](条文补录4901.lean#L148) · [第 28 条 · 依法许可事项核对](条文补录5501.lean#L194) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 32 条 · 阶段禁止](条文补录501.lean#L1198) · [第 33 条 · 条件义务](条文补录402.lean#L600) · [第 34 条 · 明示途径核对](条文补录2701.lean#L740) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 37 条 · 义务](行为规范007.lean#L647) · [第 38 条 · 阶段义务](条文补录501.lean#L1211) · [第 39 条 · 义务](行为规范007.lean#L651) · [第 40 条 · 列举行为行政处分核对](条文补录3401.lean#L320) · [第 41 条 · 倍数罚款](条文补录101.lean#L1670) · [第 42 条 · 罚款区间](条文补录003.lean#L502) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L826) |
| [河北省消费者权益保护条例](原文/河北省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a) | 72 | [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1560) · [第 3 条 · 原则适用核对](条文补录3801.lean#L334) · [第 4 条 · 义务](行为规范007.lean#L658) · [第 5 条 · 并列义务](条文补录402.lean#L613) · [第 6 条 · 条件下的义务与禁止](条文补录602.lean#L313) · [第 7 条 · 义务](行为规范007.lean#L662) · [第 10 条 · 条件下的两项义务](条文补录602.lean#L326) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L780) · [第 13 条 · 分句条件义务](条文补录602.lean#L339) · [第 15 条 · 如实提供](条文补录1201.lean#L1677) · [第 16 条 · 任一情形](条文补录003.lean#L515) · [第 17 条 · 分项禁止](条文补录302.lean#L371) · [第 18 条 · 及时办理](条文补录1201.lean#L1690) · [第 20 条 · 条件权利行使](条文补录901.lean#L1234) · [第 21 条 · 分项义务](条文补录302.lean#L393) · [第 22 条 · 事后履责分支核对](条文补录3701.lean#L936) · [第 23 条 · 任一情形](条文补录003.lean#L536) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 26 条 · 提前量](条文补录101.lean#L1684) · [第 27 条 · 条件权利行使](条文补录901.lean#L1247) · [第 28 条 · 义务](行为规范007.lean#L666) · [第 29 条 · 义务与禁止](条文补录602.lean#L352) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 31 条 · 数量下限](条文补录101.lean#L1698) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 35 条 · 阶段禁止](条文补录501.lean#L1224) · [第 38 条 · 条件义务](条文补录402.lean#L626) · [第 40 条 · 任一情形](条文补录003.lean#L555) · [第 41 条 · 条件义务](条文补录402.lean#L639) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 43 条 · 义务](行为规范007.lean#L670) · [第 46 条 · 邀请职责核对](条文补录2801.lean#L793) · [第 47 条 · 义务](行为规范007.lean#L674) · [第 49 条 · 办理程度核对](条文补录2501.lean#L793) · [第 52 条 · 主体许可行为](条文补录901.lean#L1260) · [第 53 条 · 阶段禁止](条文补录501.lean#L1237) · [第 54 条 · 条件义务](条文补录402.lean#L652) · [第 55 条 · 工作日数余量](条文补录003.lean#L574) · [第 56 条 · 日数余量](条文补录003.lean#L587) · [第 57 条 · 期限余量](数值规则.lean#L1411) · [第 58 条 · 可选申请及提议](条文补录3101.lean#L964) · [第 60 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 64 条 · 列举行为处分核对](条文补录3401.lean#L334) · [第 66 条 · 罚款上限](条文补录101.lean#L1711) · [第 67 条 · 罚款区间](条文补录003.lean#L601) · [第 70 条 · 责任转致核对](条文补录3301.lean#L236) |
| [河北省消防条例](原文/河北省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401) | 83 | [第 2 条 · 地域和事项](条文补录302.lean#L410) · [第 4 条 · 直接负责事项](条文补录801.lean#L1166) · [第 5 条 · 义务](行为规范007.lean#L681) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L1048) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L1703) · [第 10 条 · 义务](行为规范007.lean#L685) · [第 11 条 · 清单义务适用](条文补录2001.lean#L503) · [第 13 条 · 清单义务适用](条文补录2001.lean#L517) · [第 15 条 · 清单义务适用](条文补录2001.lean#L531) · [第 16 条 · 清单义务适用](条文补录2001.lean#L545) · [第 17 条 · 直接负责事项](条文补录801.lean#L1181) · [第 18 条 · 清单义务适用](条文补录2001.lean#L559) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1716) · [第 22 条 · 义务](行为规范007.lean#L689) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 26 条 · 义务](行为规范007.lean#L693) · [第 28 条 · 日数余量](条文补录003.lean#L616) · [第 30 条 · 条件禁止](条文补录402.lean#L665) · [第 31 条 · 县级以上职责](条文补录702.lean#L599) · [第 32 条 · 义务](行为规范007.lean#L697) · [第 33 条 · 分句条件义务](条文补录602.lean#L365) · [第 34 条 · 阶段义务](条文补录501.lean#L1250) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 38 条 · 标准规范核对](条文补录1401.lean#L1014) · [第 39 条 · 义务](行为规范007.lean#L701) · [第 42 条 · 可选组织及规划](条文补录3101.lean#L978) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 44 条 · 周期办理](条文补录1201.lean#L1729) · [第 45 条 · 义务](行为规范007.lean#L705) · [第 46 条 · 条件义务](条文补录402.lean#L678) · [第 49 条 · 义务](行为规范007.lean#L709) · [第 51 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 52 条 · 同案两步履行核对](条文补录6001.lean#L505) · [第 53 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 54 条 · 县级以上职责](条文补录702.lean#L612) · [第 55 条 · 依指定依据办理](条文补录1201.lean#L1742) · [第 56 条 · 义务](行为规范007.lean#L713) · [第 58 条 · 组织职责核对](条文补录2801.lean#L806) · [第 59 条 · 阶段义务](条文补录501.lean#L1263) · [第 60 条 · 批准或同意等前提](条文补录501.lean#L1276) · [第 61 条 · 分句条件义务](条文补录602.lean#L378) · [第 62 条 · 根据实际情况办理](条文补录1801.lean#L649) · [第 63 条 · 县级以上职责](条文补录702.lean#L625) · [第 64 条 · 义务](行为规范007.lean#L717) · [第 65 条 · 条件义务](条文补录402.lean#L691) · [第 66 条 · 加强工作](条文补录1701.lean#L428) · [第 67 条 · 社会公开](条文补录1201.lean#L1755) · [第 68 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 70 条 · 列举情形之一](条文补录302.lean#L426) · [第 71 条 · 罚款区间](条文补录003.lean#L632) · [第 72 条 · 罚款区间](条文补录003.lean#L645) · [第 73 条 · 任一情形](条文补录003.lean#L658) · [第 74 条 · 罚款区间](条文补录003.lean#L673) · [第 75 条 · 罚款区间](条文补录003.lean#L686) · [第 76 条 · 罚款区间](条文补录003.lean#L699) · [第 77 条 · 限期指令核对](条文补录2601.lean#L320) · [第 78 条 · 罚款区间](条文补录003.lean#L716) · [第 79 条 · 罚款区间](条文补录003.lean#L730) · [第 80 条 · 限期指令核对](条文补录2601.lean#L334) · [第 81 条 · 期限余量](数值规则.lean#L1424) · [第 83 条 · 施行日](条文补录003.lean#L743) |
| [河北省涉案财物价格认定条例](原文/河北省涉案财物价格认定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc) | 36 | [第 2 条 · 地域和事项](条文补录302.lean#L447) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1027) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L857) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 9 条 · 法律法规转致](条文补录1001.lean#L1573) · [第 11 条 · 分项义务](条文补录302.lean#L464) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L391) · [第 13 条 · 列举情形之一](条文补录302.lean#L488) · [第 14 条 · 列举情形择一核对](条文补录4201.lean#L711) · [第 15 条 · 数量下限](条文补录101.lean#L1722) · [第 16 条 · 列举情形之一](条文补录302.lean#L508) · [第 17 条 · 条件义务](条文补录402.lean#L704) · [第 18 条 · 阶段义务](条文补录501.lean#L1289) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L520) · [第 20 条 · 义务](行为规范007.lean#L724) · [第 22 条 · 工作日数余量](条文补录003.lean#L756) · [第 23 条 · 分项义务](条文补录302.lean#L528) · [第 24 条 · 义务](行为规范007.lean#L728) · [第 25 条 · 列举情形之一](条文补录302.lean#L552) · [第 26 条 · 列举情形之一](条文补录302.lean#L571) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [第 29 条 · 任一情形](条文补录003.lean#L771) · [第 30 条 · 期限余量](数值规则.lean#L1437) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 32 条 · 任一情形](条文补录003.lean#L792) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L725) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1586) |
| [河北省清真食品管理条例](原文/河北省清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911) | 23 | [第 4 条 · 职责分工事项](条文补录801.lean#L1196) · [第 5 条 · 义务](行为规范007.lean#L735) · [第 6 条 · 全部条件](条文补录003.lean#L811) · [第 7 条 · 义务](行为规范007.lean#L739) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L964) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 14 条 · 两项禁止](条文补录602.lean#L404) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 17 条 · 罚款区间](数值规则.lean#L1450) · [第 18 条 · 分句条件义务](条文补录602.lean#L417) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L1599) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1612) |
| [河北省渔业条例](原文/河北省渔业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542) | 61 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 义务](行为规范007.lean#L746) · [第 4 条 · 义务](行为规范007.lean#L750) · [第 5 条 · 主体许可行为](条文补录901.lean#L1273) · [第 7 条 · 义务](行为规范007.lean#L754) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 9 条 · 义务](行为规范007.lean#L758) · [第 10 条 · 义务](行为规范007.lean#L762) · [第 11 条 · 义务](行为规范007.lean#L766) · [第 13 条 · 分项义务](条文补录302.lean#L591) · [第 15 条 · 并列依据核对](条文补录2301.lean#L894) · [第 18 条 · 全部条件](条文补录003.lean#L828) · [第 20 条 · 义务](行为规范007.lean#L770) · [第 21 条 · 条件义务](条文补录402.lean#L717) · [第 22 条 · 义务](行为规范007.lean#L774) · [第 23 条 · 义务](行为规范007.lean#L778) · [第 24 条 · 县级以上职责](条文补录702.lean#L638) · [第 26 条 · 条件禁止](条文补录402.lean#L730) · [第 27 条 · 全部条件](条文补录003.lean#L845) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 30 条 · 分项义务](条文补录302.lean#L612) · [第 31 条 · 义务](行为规范007.lean#L782) · [第 32 条 · 义务](行为规范007.lean#L786) · [第 33 条 · 分句条件义务](条文补录602.lean#L430) · [第 34 条 · 清单义务适用](条文补录2001.lean#L573) · [第 36 条 · 义务](行为规范007.lean#L790) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 40 条 · 层级权限核对](条文补录4701.lean#L268) · [第 42 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 43 条 · 义务](行为规范007.lean#L794) · [第 44 条 · 义务](行为规范007.lean#L798) · [第 45 条 · 普遍禁止](条文补录702.lean#L651) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 47 条 · 义务](行为规范007.lean#L802) · [第 48 条 · 及时办理](条文补录1201.lean#L1768) · [第 50 条 · 任一情形](条文补录003.lean#L861) · [第 51 条 · 罚款上限](条文补录101.lean#L1734) · [第 52 条 · 罚款上限](条文补录101.lean#L1745) · [第 53 条 · 罚款上限](条文补录101.lean#L1756) · [第 54 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 55 条 · 罚款上限](条文补录101.lean#L1767) · [第 57 条 · 罚款上限](条文补录101.lean#L1778) · [第 58 条 · 罚款区间](条文补录003.lean#L879) · [第 59 条 · 罚款区间](数值规则.lean#L1471) |
| [河北省渔业船舶管理条例](原文/河北省渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965) | 65 | [第 3 条 · 统筹职责核对](条文补录2801.lean#L819) · [第 4 条 · 义务](行为规范007.lean#L809) · [第 5 条 · 直接负责事项](条文补录801.lean#L1211) · [第 6 条 · 鼓励职责核对](条文补录2801.lean#L832) · [第 7 条 · 义务](行为规范007.lean#L813) · [第 8 条 · 义务](行为规范007.lean#L817) · [第 9 条 · 条件权利行使](条文补录901.lean#L1286) · [第 11 条 · 条件义务](条文补录402.lean#L743) · [第 13 条 · 义务](行为规范007.lean#L821) · [第 14 条 · 分项义务](条文补录302.lean#L633) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L552) · [第 17 条 · 条件义务](条文补录402.lean#L756) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1781) · [第 19 条 · 任一情形](条文补录003.lean#L892) · [第 21 条 · 义务](行为规范007.lean#L825) · [第 23 条 · 条件义务](条文补录402.lean#L769) · [第 24 条 · 并列行为核对](条文补录2301.lean#L908) · [第 25 条 · 分项义务](条文补录302.lean#L652) · [第 26 条 · 分句条件禁止](条文补录602.lean#L443) · [第 27 条 · 并列行为核对](条文补录2301.lean#L922) · [第 28 条 · 分句条件义务](条文补录602.lean#L456) · [第 29 条 · 及时办理](条文补录1201.lean#L1794) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 32 条 · 任一情形](条文补录003.lean#L912) · [第 33 条 · 两项禁止](条文补录602.lean#L469) · [第 34 条 · 直接负责事项](条文补录801.lean#L1226) · [第 36 条 · 并列行为核对](条文补录2301.lean#L936) · [第 37 条 · 义务](行为规范007.lean#L829) · [第 39 条 · 义务](行为规范007.lean#L833) · [第 40 条 · 义务](行为规范007.lean#L837) · [第 41 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 42 条 · 义务](行为规范007.lean#L841) · [第 43 条 · 义务](行为规范007.lean#L845) · [第 44 条 · 义务](行为规范007.lean#L849) · [第 45 条 · 义务](行为规范007.lean#L853) · [第 46 条 · 义务](行为规范007.lean#L857) · [第 47 条 · 义务](行为规范007.lean#L861) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 50 条 · 义务](行为规范007.lean#L865) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 52 条 · 义务](行为规范007.lean#L869) · [第 53 条 · 条件下的两项义务](条文补录602.lean#L482) · [第 54 条 · 及时办理](条文补录1201.lean#L1807) · [第 55 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L348) · [第 57 条 · 罚款区间](条文补录003.lean#L929) · [第 58 条 · 罚款区间](条文补录003.lean#L943) · [第 59 条 · 罚款区间](条文补录003.lean#L956) · [第 60 条 · 罚款区间](条文补录003.lean#L969) · [第 61 条 · 罚款区间](条文补录003.lean#L982) · [第 63 条 · 罚款区间](数值规则.lean#L1484) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 65 条 · 施行日](条文补录003.lean#L997) |
| [河北省港口条例](原文/河北省港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be) | 76 | [第 2 条 · 地域和事项](条文补录302.lean#L675) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1040) · [第 4 条 · 义务](行为规范007.lean#L876) · [第 5 条 · 直接负责事项](条文补录801.lean#L1241) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 7 条 · 义务](行为规范007.lean#L880) · [第 10 条 · 规划方案核对](条文补录1401.lean#L1053) · [第 11 条 · 阶段义务](条文补录501.lean#L1302) · [第 15 条 · 普遍禁止](条文补录702.lean#L664) · [第 17 条 · 并列义务](条文补录402.lean#L782) · [第 19 条 · 义务与禁止](条文补录602.lean#L495) · [第 20 条 · 工作日数余量](条文补录003.lean#L1010) · [第 21 条 · 数量上限](条文补录101.lean#L1790) · [第 22 条 · 义务](行为规范007.lean#L884) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1820) · [第 24 条 · 决定审批主体](条文补录2201.lean#L1026) · [第 25 条 · 条件许可行为](条文补录901.lean#L1299) · [第 27 条 · 义务](行为规范007.lean#L888) · [第 28 条 · 分句条件义务](条文补录602.lean#L508) · [第 29 条 · 依指定依据办理](条文补录1202.lean#L13) · [第 30 条 · 征求职责核对](条文补录2801.lean#L845) · [第 31 条 · 并列两项任务](条文补录1101.lean#L975) · [第 32 条 · 并列三项任务](条文补录1101.lean#L988) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 35 条 · 及时办理](条文补录1202.lean#L26) · [第 37 条 · 分项义务](条文补录302.lean#L691) · [第 38 条 · 期限余量](数值规则.lean#L1497) · [第 39 条 · 提前量](条文补录101.lean#L1802) · [第 40 条 · 依指定依据办理](条文补录1202.lean#L39) · [第 41 条 · 义务](行为规范007.lean#L892) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 43 条 · 分句条件禁止](条文补录602.lean#L521) · [第 44 条 · 义务](行为规范007.lean#L896) · [第 46 条 · 义务](行为规范007.lean#L900) · [第 47 条 · 义务](行为规范007.lean#L904) · [第 48 条 · 直接负责事项](条文补录801.lean#L1256) · [第 49 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 50 条 · 义务](行为规范007.lean#L908) · [第 51 条 · 义务](行为规范007.lean#L912) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 53 条 · 义务](行为规范007.lean#L916) · [第 54 条 · 义务](行为规范007.lean#L920) · [第 55 条 · 两项禁止](条文补录602.lean#L534) · [第 56 条 · 列举情形之一](条文补录302.lean#L711) · [第 57 条 · 义务](行为规范007.lean#L924) · [第 59 条 · 义务](行为规范007.lean#L928) · [第 60 条 · 义务](行为规范007.lean#L932) · [第 62 条 · 义务](行为规范007.lean#L936) · [第 64 条 · 列举行为择一核对](条文补录4201.lean#L739) · [第 65 条 · 罚款上限](条文补录101.lean#L1814) · [第 66 条 · 罚款上限](条文补录101.lean#L1827) · [第 67 条 · 罚款区间](条文补录003.lean#L1024) · [第 68 条 · 罚款区间](条文补录003.lean#L1037) · [第 69 条 · 罚款区间](条文补录003.lean#L1050) · [第 70 条 · 罚款上限](条文补录101.lean#L1838) · [第 71 条 · 罚款区间](条文补录003.lean#L1063) · [第 72 条 · 罚款区间](条文补录003.lean#L1076) · [第 73 条 · 法律行政法规转致](条文补录1001.lean#L1638) · [第 76 条 · 施行日](条文补录003.lean#L1089) |
| [河北省港口污染防治条例](原文/河北省港口污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f) | 55 | [第 3 条 · 原则适用核对](条文补录3801.lean#L362) · [第 4 条 · 义务](行为规范007.lean#L943) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 7 条 · 义务](行为规范007.lean#L947) · [第 8 条 · 义务](行为规范007.lean#L951) · [第 9 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L806) · [第 11 条 · 条件义务](条文补录402.lean#L795) · [第 12 条 · 规划方案核对](条文补录1401.lean#L1079) · [第 13 条 · 并列行为核对](条文补录2301.lean#L950) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 18 条 · 义务](行为规范007.lean#L955) · [第 19 条 · 义务](行为规范007.lean#L959) · [第 20 条 · 义务](行为规范007.lean#L963) · [第 22 条 · 义务](行为规范007.lean#L967) · [第 23 条 · 义务](行为规范007.lean#L971) · [第 25 条 · 阶段义务](条文补录501.lean#L1315) · [第 26 条 · 义务](行为规范007.lean#L975) · [第 27 条 · 义务](行为规范007.lean#L979) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L819) · [第 29 条 · 分句条件义务](条文补录602.lean#L547) · [第 30 条 · 义务](行为规范007.lean#L983) · [第 32 条 · 依指定依据办理](条文补录1202.lean#L52) · [第 33 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 35 条 · 制定文件](条文补录1601.lean#L883) · [第 37 条 · 可选办理方式](条文补录3101.lean#L992) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 40 条 · 义务](行为规范007.lean#L987) · [第 41 条 · 主体许可行为](条文补录901.lean#L1312) · [第 42 条 · 义务](行为规范007.lean#L991) · [第 43 条 · 义务](行为规范007.lean#L995) · [第 44 条 · 义务](行为规范007.lean#L999) · [第 46 条 · 义务](行为规范007.lean#L1003) · [第 47 条 · 条件义务](条文补录402.lean#L808) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1651) · [第 49 条 · 罚款区间](条文补录003.lean#L1102) · [第 50 条 · 罚款区间](条文补录003.lean#L1115) · [第 51 条 · 罚款区间](数值规则.lean#L1510) · [第 53 条 · 责任转致核对](条文补录3301.lean#L250) |
| [河北省湿地保护条例](原文/河北省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362) | 56 | [第 2 条 · 数量上限](条文补录101.lean#L1849) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1105) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 5 条 · 直接负责事项](条文补录801.lean#L1271) · [第 6 条 · 义务](行为规范007.lean#L1010) · [第 7 条 · 各级职责](条文补录702.lean#L677) · [第 8 条 · 各级职责](条文补录702.lean#L690) · [第 9 条 · 会同办理](条文补录1202.lean#L65) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L922) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L1006) · [第 15 条 · 并列行为核对](条文补录2301.lean#L964) · [第 16 条 · 义务](行为规范007.lean#L1014) · [第 17 条 · 义务](行为规范007.lean#L1018) · [第 18 条 · 分句条件义务](条文补录602.lean#L560) · [第 19 条 · 分句条件义务](条文补录602.lean#L573) · [第 20 条 · 数量上限](条文补录101.lean#L1861) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 22 条 · 办理程度核对](条文补录2501.lean#L832) · [第 24 条 · 义务](行为规范007.lean#L1022) · [第 25 条 · 义务](行为规范007.lean#L1026) · [第 26 条 · 义务](行为规范007.lean#L1030) · [第 28 条 · 义务](行为规范007.lean#L1034) · [第 29 条 · 义务](行为规范007.lean#L1038) · [第 30 条 · 义务](行为规范007.lean#L1042) · [第 31 条 · 义务](行为规范007.lean#L1046) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 33 条 · 编制文件](条文补录1601.lean#L922) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L842) · [第 35 条 · 及时办理](条文补录1202.lean#L78) · [第 36 条 · 义务](行为规范007.lean#L1050) · [第 37 条 · 义务](行为规范007.lean#L1054) · [第 38 条 · 统筹职责核对](条文补录2801.lean#L858) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 40 条 · 义务](行为规范007.lean#L1058) · [第 41 条 · 义务](行为规范007.lean#L1062) · [第 42 条 · 义务](行为规范007.lean#L1066) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 44 条 · 义务](行为规范007.lean#L1070) · [第 45 条 · 条件下的义务与禁止](条文补录602.lean#L586) · [第 46 条 · 义务](行为规范007.lean#L1074) · [第 47 条 · 义务](行为规范007.lean#L1078) · [第 48 条 · 义务](行为规范007.lean#L1082) · [第 49 条 · 会同职责核对](条文补录2801.lean#L871) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 52 条 · 罚款区间](数值规则.lean#L1523) · [第 54 条 · 罚款区间](条文补录003.lean#L1128) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L1677) |
| [河北省燃气管理条例](原文/河北省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1) | 61 | [第 4 条 · 义务](行为规范008.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L1286) · [第 6 条 · 义务](行为规范008.lean#L16) · [第 7 条 · 义务](行为规范008.lean#L20) · [第 8 条 · 义务](行为规范008.lean#L24) · [第 9 条 · 义务](行为规范008.lean#L28) · [第 10 条 · 义务](行为规范008.lean#L32) · [第 11 条 · 依规办理核对](条文补录3801.lean#L376) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L992) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 14 条 · 条件禁止](条文补录402.lean#L821) · [第 15 条 · 义务](行为规范008.lean#L36) · [第 16 条 · 义务](行为规范008.lean#L40) · [第 17 条 · 义务](行为规范008.lean#L44) · [第 18 条 · 义务](行为规范008.lean#L48) · [第 20 条 · 工作日数余量](条文补录003.lean#L1141) · [第 21 条 · 并列义务](条文补录402.lean#L834) · [第 22 条 · 任一情形](条文补录003.lean#L1156) · [第 23 条 · 阶段义务](条文补录501.lean#L1328) · [第 24 条 · 义务](行为规范008.lean#L52) · [第 25 条 · 义务](行为规范008.lean#L56) · [第 26 条 · 义务](行为规范008.lean#L60) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 28 条 · 提前量](条文补录101.lean#L1873) · [第 29 条 · 义务](行为规范008.lean#L64) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L599) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L612) · [第 32 条 · 分句条件义务](条文补录602.lean#L625) · [第 34 条 · 义务](行为规范008.lean#L68) · [第 35 条 · 义务](行为规范008.lean#L72) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L1006) · [第 37 条 · 条件许可行为](条文补录901.lean#L1325) · [第 38 条 · 县级以上职责](条文补录702.lean#L703) · [第 39 条 · 禁止行为](条文补录003.lean#L1174) · [第 40 条 · 期限余量](数值规则.lean#L1536) · [第 42 条 · 义务](行为规范008.lean#L76) · [第 43 条 · 提前量](条文补录101.lean#L1885) · [第 44 条 · 规划方案核对](条文补录1401.lean#L1118) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 48 条 · 义务](行为规范008.lean#L80) · [第 49 条 · 义务](行为规范008.lean#L84) · [第 50 条 · 立即办理](条文补录1202.lean#L91) · [第 51 条 · 条件下的两项义务](条文补录602.lean#L638) · [第 55 条 · 罚款区间](条文补录003.lean#L1199) · [第 56 条 · 罚款区间](条文补录003.lean#L1213) · [第 57 条 · 罚款区间](条文补录003.lean#L1227) · [第 58 条 · 罚款区间](条文补录003.lean#L1251) · [第 61 条 · 施行日](条文补录003.lean#L1264) |
| [河北省爱国卫生条例](原文/河北省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484) | 36 | [第 3 条 · 义务](行为规范008.lean#L91) · [第 6 条 · 义务](行为规范008.lean#L95) · [第 7 条 · 义务](行为规范008.lean#L99) · [第 8 条 · 职责分工事项](条文补录801.lean#L1301) · [第 11 条 · 义务](行为规范008.lean#L103) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1027) · [第 13 条 · 并列义务](条文补录402.lean#L847) · [第 14 条 · 标准规范核对](条文补录1401.lean#L1131) · [第 16 条 · 周期办理](条文补录1202.lean#L104) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 19 条 · 义务](行为规范008.lean#L107) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 25 条 · 标准规范核对](条文补录1401.lean#L1144) · [第 26 条 · 结合情形核对](条文补录2701.lean#L766) · [第 27 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L222) · [第 28 条 · 任一情形](条文补录003.lean#L1277) · [第 31 条 · 罚款区间](数值规则.lean#L1550) · [第 33 条 · 及时办理](条文补录1202.lean#L117) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1690) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L858) |
| [河北省献血条例](原文/河北省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127) | 47 | [第 4 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L845) · [第 9 条 · 义务](行为规范008.lean#L114) · [第 10 条 · 义务](行为规范008.lean#L118) · [第 11 条 · 义务](行为规范008.lean#L122) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 15 条 · 逐年办理](条文补录1202.lean#L130) · [第 16 条 · 义务](行为规范008.lean#L126) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 22 条 · 普遍禁止](条文补录702.lean#L716) · [第 26 条 · 规定要求核对](条文补录1401.lean#L1157) · [第 27 条 · 日数余量](条文补录003.lean#L1292) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 33 条 · 表彰奖励适用对象核对](条文补录4801.lean#L237) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L1020) · [第 37 条 · 义务](行为规范008.lean#L130) · [第 38 条 · 义务](行为规范008.lean#L134) · [第 39 条 · 县级以上职责](条文补录702.lean#L729) · [第 41 条 · 并列义务](条文补录402.lean#L860) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1703) · [第 44 条 · 罚款区间](条文补录003.lean#L1306) · [第 45 条 · 罚款上限](条文补录101.lean#L1896) · [第 46 条 · 罚款区间](数值规则.lean#L1567) |
| [河北省现代商贸物流发展促进条例](原文/河北省现代商贸物流发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6) | 59 | [第 2 条 · 地域和事项](条文补录302.lean#L731) · [第 4 条 · 义务](行为规范008.lean#L141) · [第 6 条 · 义务](行为规范008.lean#L145) · [第 7 条 · 义务](行为规范008.lean#L149) · [第 8 条 · 县级以上职责](条文补录702.lean#L742) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 11 条 · 义务](行为规范008.lean#L153) · [第 12 条 · 义务](行为规范008.lean#L157) · [第 13 条 · 义务](行为规范008.lean#L161) · [第 14 条 · 义务](行为规范008.lean#L165) · [第 15 条 · 加强工作](条文补录1701.lean#L441) · [第 16 条 · 县级以上职责](条文补录702.lean#L755) · [第 17 条 · 义务](行为规范008.lean#L169) · [第 18 条 · 义务](行为规范008.lean#L173) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 21 条 · 支持事项](条文补录1501.lean#L1174) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 24 条 · 县级以上职责](条文补录702.lean#L768) · [第 25 条 · 并列四项任务](条文补录1101.lean#L1053) · [第 26 条 · 政策表述与资格](条文补录1901.lean#L1399) · [第 27 条 · 政策表述与资格](条文补录1901.lean#L1413) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 29 条 · 县级以上职责](条文补录702.lean#L781) · [第 31 条 · 义务](行为规范008.lean#L177) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 33 条 · 义务](行为规范008.lean#L181) · [第 34 条 · 义务](行为规范008.lean#L185) · [第 35 条 · 义务](行为规范008.lean#L189) · [第 36 条 · 县级以上职责](条文补录702.lean#L794) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 38 条 · 县级以上职责](条文补录702.lean#L807) · [第 39 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 41 条 · 义务](行为规范008.lean#L193) · [第 42 条 · 义务](行为规范008.lean#L197) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L1202) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 45 条 · 义务](行为规范008.lean#L201) · [第 46 条 · 县级以上职责](条文补录702.lean#L820) · [第 47 条 · 义务](行为规范008.lean#L205) · [第 48 条 · 义务与禁止](条文补录602.lean#L651) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 50 条 · 义务](行为规范008.lean#L209) · [第 51 条 · 县级以上职责](条文补录702.lean#L833) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 53 条 · 义务](行为规范008.lean#L213) · [第 54 条 · 义务](行为规范008.lean#L217) · [第 55 条 · 会同职责核对](条文补录2801.lean#L884) · [第 56 条 · 层级履行核对](条文补录4701.lean#L283) · [第 57 条 · 任一情形](条文补录003.lean#L1323) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L1716) · [第 59 条 · 施行日](条文补录003.lean#L1339) |
| [河北省生态环境保护条例](原文/河北省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0) | 81 | [第 2 条 · 地域和事项](条文补录302.lean#L750) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L846) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 7 条 · 义务](行为规范008.lean#L224) · [第 8 条 · 义务](行为规范008.lean#L228) · [第 9 条 · 义务](行为规范008.lean#L232) · [第 10 条 · 义务](行为规范008.lean#L236) · [第 11 条 · 义务](行为规范008.lean#L240) · [第 12 条 · 登记备案要求](条文补录2401.lean#L375) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 14 条 · 义务](行为规范008.lean#L244) · [第 15 条 · 加强工作](条文补录1701.lean#L454) · [第 16 条 · 主体许可行为](条文补录901.lean#L1338) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L858) · [第 18 条 · 义务](行为规范008.lean#L248) · [第 19 条 · 任一情形](条文补录003.lean#L1352) · [第 20 条 · 公示公开要求](条文补录2401.lean#L388) · [第 21 条 · 义务](行为规范008.lean#L252) · [第 22 条 · 逐年办理](条文补录1202.lean#L143) · [第 23 条 · 义务](行为规范008.lean#L256) · [第 24 条 · 义务](行为规范008.lean#L260) · [第 26 条 · 层级履行核对](条文补录4701.lean#L298) · [第 27 条 · 各级职责](条文补录702.lean#L859) · [第 28 条 · 义务](行为规范008.lean#L264) · [第 29 条 · 义务](行为规范008.lean#L268) · [第 30 条 · 义务](行为规范008.lean#L272) · [第 31 条 · 明示途径核对](条文补录2701.lean#L779) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L1216) · [第 33 条 · 义务](行为规范008.lean#L276) · [第 34 条 · 义务](行为规范008.lean#L280) · [第 35 条 · 义务](行为规范008.lean#L284) · [第 36 条 · 义务](行为规范008.lean#L288) · [第 37 条 · 社会公开](条文补录1202.lean#L156) · [第 38 条 · 分句条件禁止](条文补录602.lean#L664) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 41 条 · 义务](行为规范008.lean#L292) · [第 42 条 · 义务](行为规范008.lean#L296) · [第 43 条 · 义务](行为规范008.lean#L300) · [第 44 条 · 数量下限](条文补录101.lean#L1907) · [第 45 条 · 并列义务](条文补录402.lean#L873) · [第 46 条 · 并列义务](条文补录402.lean#L886) · [第 47 条 · 义务](行为规范008.lean#L304) · [第 48 条 · 义务](行为规范008.lean#L308) · [第 49 条 · 义务](行为规范008.lean#L312) · [第 50 条 · 义务](行为规范008.lean#L316) · [第 51 条 · 条件义务](条文补录402.lean#L899) · [第 52 条 · 义务](行为规范008.lean#L320) · [第 53 条 · 义务](行为规范008.lean#L324) · [第 54 条 · 义务](行为规范008.lean#L328) · [第 55 条 · 义务与禁止](条文补录602.lean#L677) · [第 56 条 · 义务](行为规范008.lean#L332) · [第 57 条 · 提前量](条文补录101.lean#L1920) · [第 58 条 · 公示公开要求](条文补录2401.lean#L401) · [第 59 条 · 义务](行为规范008.lean#L336) · [第 60 条 · 义务](行为规范008.lean#L340) · [第 61 条 · 条件权利行使](条文补录901.lean#L1351) · [第 62 条 · 条件许可行为](条文补录901.lean#L1364) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 69 条 · 罚款区间](条文补录003.lean#L1370) · [第 71 条 · 罚款上限](条文补录101.lean#L1933) · [第 72 条 · 罚款区间](条文补录003.lean#L1384) · [第 73 条 · 罚款区间](条文补录003.lean#L1401) · [第 74 条 · 罚款区间](条文补录003.lean#L1414) · [第 75 条 · 罚款区间](条文补录003.lean#L1428) · [第 76 条 · 罚款区间](条文补录003.lean#L1441) · [第 77 条 · 罚款上限](条文补录101.lean#L1946) · [第 78 条 · 罚款区间](数值规则.lean#L1580) · [第 80 条 · 责任转致核对](条文补录3301.lean#L264) |
| [河北省电信设施建设和保护条例](原文/河北省电信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d) | 36 | [第 2 条 · 地域和事项](条文补录302.lean#L766) · [第 3 条 · 义务](行为规范008.lean#L347) · [第 4 条 · 直接负责事项](条文补录801.lean#L1316) · [第 5 条 · 两项禁止](条文补录602.lean#L690) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 7 条 · 义务](行为规范008.lean#L351) · [第 8 条 · 并列原则核对](条文补录1401.lean#L1170) · [第 9 条 · 义务](行为规范008.lean#L355) · [第 10 条 · 义务](行为规范008.lean#L359) · [第 11 条 · 规划方案核对](条文补录1401.lean#L1183) · [第 12 条 · 分句条件义务](条文补录602.lean#L703) · [第 14 条 · 义务与禁止](条文补录602.lean#L716) · [第 16 条 · 日数余量](条文补录003.lean#L1454) · [第 17 条 · 标准规范核对](条文补录1401.lean#L1196) · [第 19 条 · 禁止行为](条文补录003.lean#L1467) · [第 20 条 · 办理管理主体](条文补录2201.lean#L1039) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 22 条 · 条件义务](条文补录402.lean#L912) · [第 23 条 · 两项禁止](条文补录602.lean#L729) · [第 24 条 · 义务](行为规范008.lean#L363) · [第 26 条 · 条件下的两项禁止](条文补录602.lean#L742) · [第 27 条 · 阶段义务](条文补录501.lean#L1341) · [第 28 条 · 任一情形](条文补录003.lean#L1488) · [第 29 条 · 罚款区间](条文补录003.lean#L1505) · [第 30 条 · 罚款区间](条文补录003.lean#L1523) · [第 31 条 · 罚款区间](数值规则.lean#L1593) · [第 32 条 · 罚款区间](条文补录003.lean#L1536) |
| [河北省电力条例](原文/河北省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43) | 65 | [第 2 条 · 地域和事项](条文补录302.lean#L783) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 义务](行为规范008.lean#L370) · [第 6 条 · 义务](行为规范008.lean#L374) · [第 7 条 · 义务](行为规范008.lean#L378) · [第 8 条 · 义务](行为规范008.lean#L382) · [第 9 条 · 义务](行为规范008.lean#L386) · [第 10 条 · 县级以上职责](条文补录702.lean#L872) · [第 12 条 · 义务](行为规范008.lean#L390) · [第 13 条 · 规划方案核对](条文补录1401.lean#L1209) · [第 14 条 · 并列行为核对](条文补录2301.lean#L978) · [第 15 条 · 县级以上职责](条文补录702.lean#L885) · [第 16 条 · 义务](行为规范008.lean#L394) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 18 条 · 义务](行为规范008.lean#L398) · [第 19 条 · 义务](行为规范008.lean#L402) · [第 20 条 · 组织实施主体](条文补录2201.lean#L1052) · [第 21 条 · 条件义务](条文补录402.lean#L925) · [第 22 条 · 义务](行为规范008.lean#L406) · [第 23 条 · 义务](行为规范008.lean#L410) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L727) · [第 26 条 · 义务](行为规范008.lean#L414) · [第 27 条 · 标准规范核对](条文补录1401.lean#L1222) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 29 条 · 义务](行为规范008.lean#L418) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L740) · [第 32 条 · 阶段义务](条文补录501.lean#L1354) · [第 33 条 · 义务](行为规范008.lean#L422) · [第 34 条 · 义务](行为规范008.lean#L426) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L792) · [第 36 条 · 义务](行为规范008.lean#L430) · [第 37 条 · 义务](行为规范008.lean#L434) · [第 38 条 · 义务](行为规范008.lean#L438) · [第 39 条 · 义务](行为规范008.lean#L442) · [第 40 条 · 义务](行为规范008.lean#L446) · [第 41 条 · 义务](行为规范008.lean#L450) · [第 42 条 · 工作日数余量](条文补录003.lean#L1552) · [第 43 条 · 义务](行为规范008.lean#L454) · [第 44 条 · 逐项禁令核对](条文补录4301.lean#L300) · [第 46 条 · 提前量](条文补录101.lean#L1957) · [第 47 条 · 期限余量](数值规则.lean#L1606) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L755) · [第 49 条 · 条件义务](条文补录402.lean#L938) · [第 50 条 · 禁止](行为规范008.lean#L458) · [第 51 条 · 履行时间限定核对](条文补录6201.lean#L186) · [第 52 条 · 日数余量](条文补录003.lean#L1566) · [第 53 条 · 分项禁止](条文补录302.lean#L799) · [第 54 条 · 义务](行为规范008.lean#L462) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 56 条 · 义务](行为规范008.lean#L466) · [第 57 条 · 履行时间限定核对](条文补录6201.lean#L202) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 59 条 · 倍数罚款](条文补录101.lean#L1971) · [第 60 条 · 倍数罚款](条文补录101.lean#L1987) · [第 62 条 · 罚款区间](条文补录003.lean#L1583) · [第 63 条 · 责任转致核对](条文补录3301.lean#L278) |
| [河北省电动自行车管理条例](原文/河北省电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L819) · [第 3 条 · 规定要求核对](条文补录1401.lean#L1235) · [第 4 条 · 义务](行为规范008.lean#L473) · [第 5 条 · 直接负责事项](条文补录801.lean#L1331) · [第 6 条 · 义务](行为规范008.lean#L477) · [第 7 条 · 义务](行为规范008.lean#L481) · [第 8 条 · 标准规范核对](条文补录1401.lean#L1248) · [第 10 条 · 条件义务](条文补录402.lean#L951) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L587) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 14 条 · 期限余量](数值规则.lean#L1620) · [第 16 条 · 分句条件义务](条文补录602.lean#L768) · [第 17 条 · 分句条件义务](条文补录602.lean#L781) · [第 19 条 · 两项禁止](条文补录602.lean#L794) · [第 20 条 · 条件义务](条文补录402.lean#L964) · [第 21 条 · 办理管理主体](条文补录2201.lean#L1065) · [第 22 条 · 义务](行为规范008.lean#L485) · [第 23 条 · 年满周岁](条文补录101.lean#L2001) · [第 26 条 · 未满周岁](条文补录101.lean#L2019) · [第 27 条 · 县级以上职责](条文补录702.lean#L898) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 31 条 · 义务](行为规范008.lean#L489) · [第 32 条 · 并列四项任务](条文补录1101.lean#L1105) · [第 33 条 · 清单义务适用](条文补录2001.lean#L601) · [第 34 条 · 清单义务适用](条文补录2001.lean#L615) · [第 35 条 · 义务与禁止](条文补录602.lean#L807) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 38 条 · 法律法规转致](条文补录1001.lean#L1755) · [第 39 条 · 罚款区间](条文补录003.lean#L1597) · [第 40 条 · 罚款区间](条文补录003.lean#L1612) · [第 42 条 · 罚款区间](条文补录003.lean#L1625) · [第 43 条 · 任一情形](条文补录003.lean#L1640) · [第 44 条 · 罚款区间](条文补录003.lean#L1662) · [第 46 条 · 罚款区间](条文补录003.lean#L1675) · [第 47 条 · 罚款区间](条文补录003.lean#L1688) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 50 条 · 施行日](条文补录003.lean#L1702) |
| [河北省畜禽屠宰管理条例](原文/河北省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8) | 63 | [第 2 条 · 地域和事项](条文补录302.lean#L836) · [第 4 条 · 义务](行为规范008.lean#L496) · [第 5 条 · 直接负责事项](条文补录801.lean#L1346) · [第 6 条 · 义务](行为规范008.lean#L500) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 8 条 · 义务](行为规范008.lean#L504) · [第 9 条 · 并列义务](条文补录402.lean#L977) · [第 10 条 · 全部条件](条文补录003.lean#L1715) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L1020) · [第 13 条 · 普遍禁止](条文补录702.lean#L911) · [第 14 条 · 工作日数余量](条文补录003.lean#L1735) · [第 15 条 · 期限余量](数值规则.lean#L1633) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L948) · [第 18 条 · 数量下限](条文补录101.lean#L2030) · [第 19 条 · 标准规范核对](条文补录1401.lean#L1261) · [第 22 条 · 数量下限](条文补录101.lean#L2042) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L550) · [第 24 条 · 数量下限](条文补录101.lean#L2061) · [第 26 条 · 数量下限](条文补录101.lean#L2073) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 29 条 · 数量下限](条文补录101.lean#L2084) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L565) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1274) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 36 条 · 义务](行为规范008.lean#L508) · [第 37 条 · 县级以上职责](条文补录702.lean#L924) · [第 38 条 · 义务](行为规范008.lean#L512) · [第 39 条 · 义务](行为规范008.lean#L516) · [第 40 条 · 义务](行为规范008.lean#L520) · [第 41 条 · 县级以上职责](条文补录702.lean#L937) · [第 42 条 · 义务](行为规范008.lean#L524) · [第 44 条 · 义务](行为规范008.lean#L528) · [第 45 条 · 义务](行为规范008.lean#L532) · [第 46 条 · 义务](行为规范008.lean#L536) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L753) · [第 50 条 · 条件下的两项义务](条文补录602.lean#L820) · [第 51 条 · 罚款区间](条文补录003.lean#L1748) · [第 52 条 · 罚款区间](条文补录003.lean#L1767) · [第 53 条 · 罚款区间](条文补录003.lean#L1780) · [第 54 条 · 倍数罚款](条文补录101.lean#L2095) · [第 55 条 · 倍数罚款](条文补录101.lean#L2110) · [第 56 条 · 罚款区间](条文补录003.lean#L1793) · [第 57 条 · 罚款区间](条文补录003.lean#L1806) · [第 58 条 · 倍数罚款](条文补录101.lean#L2124) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1781) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L874) · [第 63 条 · 施行日](条文补录003.lean#L1819) |
| [河北省知识产权保护和促进条例](原文/河北省知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f) | 68 | [第 2 条 · 地域和事项](条文补录302.lean#L854) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1287) · [第 4 条 · 义务](行为规范008.lean#L543) · [第 5 条 · 直接负责事项](条文补录801.lean#L1361) · [第 6 条 · 义务与禁止](条文补录602.lean#L833) · [第 7 条 · 义务](行为规范008.lean#L547) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L1286) · [第 11 条 · 义务](行为规范008.lean#L551) · [第 12 条 · 义务](行为规范008.lean#L555) · [第 13 条 · 义务](行为规范008.lean#L559) · [第 14 条 · 分句条件义务](条文补录602.lean#L846) · [第 15 条 · 县级以上职责](条文补录702.lean#L950) · [第 16 条 · 县级以上职责](条文补录702.lean#L963) · [第 17 条 · 县级以上职责](条文补录702.lean#L976) · [第 20 条 · 县级以上职责](条文补录702.lean#L989) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L935) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L582) · [第 23 条 · 阶段义务](条文补录501.lean#L1367) · [第 24 条 · 县级以上职责](条文补录702.lean#L1002) · [第 25 条 · 主体许可行为](条文补录901.lean#L1377) · [第 27 条 · 义务](行为规范008.lean#L563) · [第 28 条 · 会同办理](条文补录1202.lean#L169) · [第 29 条 · 县级以上职责](条文补录702.lean#L1015) · [第 30 条 · 分句条件义务](条文补录602.lean#L859) · [第 32 条 · 履行方式限定核对](条文补录6201.lean#L218) · [第 33 条 · 县级以上职责](条文补录702.lean#L1028) · [第 34 条 · 县级以上职责](条文补录702.lean#L1041) · [第 35 条 · 义务](行为规范008.lean#L567) · [第 36 条 · 义务](行为规范008.lean#L571) · [第 37 条 · 清单许可适用](条文补录2001.lean#L629) · [第 38 条 · 县级以上职责](条文补录702.lean#L1054) · [第 39 条 · 县级以上职责](条文补录702.lean#L1067) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 42 条 · 加强工作](条文补录1701.lean#L467) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 44 条 · 义务](行为规范008.lean#L575) · [第 45 条 · 并列三项任务](条文补录1101.lean#L1144) · [第 46 条 · 阶段义务](条文补录501.lean#L1380) · [第 47 条 · 义务](行为规范008.lean#L579) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 49 条 · 县级以上职责](条文补录702.lean#L1080) · [第 50 条 · 条件许可行为](条文补录901.lean#L1390) · [第 51 条 · 义务](行为规范008.lean#L583) · [第 53 条 · 义务](行为规范008.lean#L587) · [第 54 条 · 义务](行为规范008.lean#L591) · [第 55 条 · 禁止行为](条文补录003.lean#L1832) · [第 56 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 57 条 · 会同办理](条文补录1202.lean#L182) · [第 58 条 · 鼓励与支持事项](条文补录1501.lean#L1314) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1794) · [第 62 条 · 限期指令核对](条文补录2601.lean#L348) · [第 64 条 · 任一情形](条文补录003.lean#L1850) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L1807) · [第 68 条 · 施行日](条文补录003.lean#L1867) |
| [河北省矿产资源管理条例](原文/河北省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308) | 54 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L390) · [第 3 条 · 依指定依据办理](条文补录1202.lean#L195) · [第 5 条 · 义务](行为规范002.lean#L619) · [第 6 条 · 依指定依据办理](条文补录1202.lean#L208) · [第 8 条 · 制定编制主体](条文补录2201.lean#L1078) · [第 9 条 · 依指定依据办理](条文补录1202.lean#L221) · [第 10 条 · 义务](行为规范002.lean#L623) · [第 11 条 · 条件义务](条文补录402.lean#L990) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L436) · [第 13 条 · 数量上限](条文补录102.lean#L13) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L890) · [第 15 条 · 并列行为核对](条文补录2301.lean#L992) · [第 16 条 · 法律行政法规转致](条文补录1001.lean#L1820) · [第 19 条 · 数量上限](条文补录102.lean#L25) · [第 21 条 · 两项禁止](条文补录602.lean#L872) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L1034) · [第 24 条 · 条件义务](条文补录402.lean#L1003) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L906) · [第 30 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 31 条 · 义务](行为规范002.lean#L627) · [第 33 条 · 义务](行为规范002.lean#L631) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 36 条 · 义务](行为规范002.lean#L635) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L767) · [第 41 条 · 司法机关追究分支](条文补录1002.lean#L13) · [第 42 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 43 条 · 罚款上限](条文补录102.lean#L36) · [第 44 条 · 罚款上限](条文补录102.lean#L47) · [第 50 条 · 决定审批主体](条文补录2201.lean#L1091) · [第 51 条 · 司法机关追究分支](条文补录1002.lean#L39) · [第 52 条 · 条件许可行为](条文补录901.lean#L1403) · [第 53 条 · 义务](行为规范002.lean#L639) |
| [河北省社会信用信息条例](原文/河北省社会信用信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e) | 54 | [第 2 条 · 地域和事项](条文补录302.lean#L879) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 5 条 · 义务](行为规范008.lean#L598) · [第 6 条 · 义务](行为规范008.lean#L602) · [第 7 条 · 义务](行为规范008.lean#L606) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L948) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 11 条 · 社会公开](条文补录1202.lean#L234) · [第 14 条 · 义务](行为规范008.lean#L610) · [第 15 条 · 义务与禁止](条文补录602.lean#L885) · [第 17 条 · 主体许可行为](条文补录901.lean#L1416) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 20 条 · 履行方式限定核对](条文补录6201.lean#L234) · [第 21 条 · 分句条件义务](条文补录602.lean#L898) · [第 24 条 · 义务](行为规范008.lean#L614) · [第 27 条 · 如实提供](条文补录1202.lean#L247) · [第 28 条 · 义务](行为规范008.lean#L618) · [第 29 条 · 义务](行为规范008.lean#L622) · [第 30 条 · 义务](行为规范008.lean#L626) · [第 31 条 · 清单义务适用](条文补录2001.lean#L643) · [第 32 条 · 逐项履行核对](条文补录4301.lean#L316) · [第 33 条 · 义务](行为规范008.lean#L630) · [第 35 条 · 义务](行为规范008.lean#L634) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 38 条 · 主体许可行为](条文补录901.lean#L1429) · [第 39 条 · 义务](行为规范008.lean#L638) · [第 40 条 · 义务](行为规范008.lean#L642) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L1048) · [第 44 条 · 期限余量](数值规则.lean#L1647) · [第 45 条 · 阶段义务](条文补录501.lean#L1393) · [第 46 条 · 工作日数余量](条文补录003.lean#L1880) · [第 47 条 · 条件义务](条文补录402.lean#L1016) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L781) · [第 49 条 · 罚款区间](条文补录003.lean#L1893) · [第 52 条 · 可选组织及规划](条文补录3101.lean#L1034) |
| [河北省社区矫正若干规定](原文/河北省社区矫正若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1) | 32 | [第 3 条 · 义务](行为规范008.lean#L649) · [第 4 条 · 主体许可行为](条文补录901.lean#L1442) · [第 5 条 · 村居委员会职责](条文补录702.lean#L1093) · [第 6 条 · 义务](行为规范008.lean#L653) · [第 7 条 · 义务](行为规范008.lean#L657) · [第 8 条 · 义务](行为规范008.lean#L661) · [第 9 条 · 义务](行为规范008.lean#L665) · [第 10 条 · 义务](行为规范008.lean#L669) · [第 11 条 · 义务](行为规范008.lean#L673) · [第 12 条 · 义务](行为规范008.lean#L677) · [第 13 条 · 义务](行为规范008.lean#L681) · [第 14 条 · 义务](行为规范008.lean#L685) · [第 15 条 · 义务](行为规范008.lean#L689) · [第 16 条 · 规定要求核对](条文补录1401.lean#L1300) · [第 17 条 · 义务](行为规范008.lean#L693) · [第 18 条 · 义务](行为规范008.lean#L697) · [第 20 条 · 书面方式](条文补录1202.lean#L260) · [第 21 条 · 条件下的两项义务](条文补录602.lean#L911) · [第 22 条 · 义务](行为规范008.lean#L701) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L1342) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L1048) · [第 25 条 · 条件义务](条文补录402.lean#L1029) · [第 27 条 · 义务](行为规范008.lean#L705) · [第 28 条 · 义务](行为规范008.lean#L709) · [第 29 条 · 条件许可行为](条文补录901.lean#L1455) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 31 条 · 义务](行为规范008.lean#L713) · [第 32 条 · 施行日](条文补录003.lean#L1909) |
| [河北省禁止赌博条例](原文/河北省禁止赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b) | 27 | [第 7 条 · 主体权利行使](条文补录901.lean#L1468) · [第 10 条 · 任一情形](条文补录003.lean#L1922) · [第 16 条 · 刑事责任分支](条文补录1002.lean#L52) · [第 19 条 · 任一情形](条文补录003.lean#L1937) · [第 20 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 23 条 · 条件许可行为](条文补录901.lean#L1481) |
| [河北省禁毒条例](原文/河北省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf) | 61 | [第 2 条 · 地域和事项](条文补录302.lean#L895) · [第 4 条 · 县级以上职责](条文补录702.lean#L1106) · [第 5 条 · 义务](行为规范008.lean#L720) · [第 6 条 · 分项义务](条文补录302.lean#L912) · [第 7 条 · 乡镇和街道职责](条文补录702.lean#L1119) · [第 8 条 · 并列义务](条文补录402.lean#L1042) · [第 10 条 · 义务](行为规范008.lean#L724) · [第 11 条 · 义务](行为规范008.lean#L728) · [第 12 条 · 义务](行为规范008.lean#L732) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 19 条 · 义务](行为规范008.lean#L736) · [第 24 条 · 工作日数余量](条文补录003.lean#L1952) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L924) · [第 28 条 · 禁止](行为规范008.lean#L740) · [第 30 条 · 各级职责](条文补录702.lean#L1132) · [第 33 条 · 主体许可行为](条文补录901.lean#L1494) · [第 34 条 · 义务](行为规范008.lean#L744) · [第 35 条 · 义务](行为规范008.lean#L748) · [第 37 条 · 期限余量](数值规则.lean#L1662) · [第 38 条 · 义务](行为规范008.lean#L752) · [第 40 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 42 条 · 日数余量](条文补录003.lean#L1966) · [第 44 条 · 数量上限](条文补录102.lean#L58) · [第 45 条 · 乡镇和街道职责](条文补录702.lean#L1145) · [第 47 条 · 义务](行为规范008.lean#L756) · [第 49 条 · 许可条件与方式](条文补录2101.lean#L961) · [第 50 条 · 义务](行为规范008.lean#L760) · [第 51 条 · 义务](行为规范008.lean#L764) · [第 55 条 · 罚款区间](条文补录003.lean#L1980) · [第 56 条 · 罚款区间](条文补录003.lean#L1993) · [第 57 条 · 罚款区间](条文补录003.lean#L2007) · [第 58 条 · 罚款区间](条文补录003.lean#L2020) · [第 59 条 · 罚款区间](条文补录003.lean#L2037) · [第 61 条 · 施行日](条文补录003.lean#L2050) |
| [河北省种业条例](原文/河北省种业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee) | 87 | [第 3 条 · 遵照依据核对](条文补录2701.lean#L805) · [第 4 条 · 义务](行为规范008.lean#L771) · [第 5 条 · 职责分工事项](条文补录801.lean#L1376) · [第 6 条 · 各级职责](条文补录702.lean#L1158) · [第 7 条 · 义务](行为规范008.lean#L775) · [第 8 条 · 会同办理](条文补录1202.lean#L273) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L753) · [第 10 条 · 条件义务](条文补录402.lean#L1055) · [第 13 条 · 周期办理](条文补录1202.lean#L286) · [第 14 条 · 条件义务](条文补录402.lean#L1068) · [第 16 条 · 县级以上职责](条文补录702.lean#L1171) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 19 条 · 义务](行为规范008.lean#L779) · [第 21 条 · 义务](行为规范008.lean#L783) · [第 22 条 · 主体许可行为](条文补录901.lean#L1507) · [第 24 条 · 条件下的两项禁止](条文补录602.lean#L937) · [第 27 条 · 列举情形之一](条文补录302.lean#L934) · [第 28 条 · 并列义务](条文补录402.lean#L1081) · [第 29 条 · 并列义务](条文补录402.lean#L1094) · [第 30 条 · 义务](行为规范008.lean#L787) · [第 34 条 · 义务](行为规范008.lean#L791) · [第 35 条 · 义务](行为规范008.lean#L795) · [第 36 条 · 义务](行为规范008.lean#L799) · [第 39 条 · 义务](行为规范008.lean#L803) · [第 40 条 · 义务](行为规范008.lean#L807) · [第 42 条 · 县级以上职责](条文补录702.lean#L1184) · [第 45 条 · 义务](行为规范008.lean#L811) · [第 46 条 · 义务](行为规范008.lean#L815) · [第 47 条 · 义务](行为规范008.lean#L819) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 52 条 · 阶段义务](条文补录501.lean#L1406) · [第 58 条 · 义务](行为规范008.lean#L823) · [第 59 条 · 义务](行为规范008.lean#L827) · [第 60 条 · 义务](行为规范008.lean#L831) · [第 61 条 · 纳入或列入事项](条文补录1601.lean#L1013) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 63 条 · 鼓励与支持事项](条文补录1501.lean#L1370) · [第 64 条 · 鼓励与支持事项](条文补录1501.lean#L1384) · [第 65 条 · 义务](行为规范008.lean#L835) · [第 66 条 · 条件许可行为](条文补录901.lean#L1520) · [第 67 条 · 义务](行为规范008.lean#L839) · [第 68 条 · 依指定依据办理](条文补录1202.lean#L299) · [第 69 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 71 条 · 义务](行为规范008.lean#L843) · [第 72 条 · 主体许可行为](条文补录901.lean#L1533) · [第 74 条 · 县级以上职责](条文补录702.lean#L1197) · [第 75 条 · 义务](行为规范008.lean#L847) · [第 76 条 · 建立与健全事项](条文补录1601.lean#L1026) · [第 77 条 · 县级以上职责](条文补录702.lean#L1210) · [第 78 条 · 义务](行为规范008.lean#L851) · [第 79 条 · 刑事责任分支](条文补录1002.lean#L78) · [第 80 条 · 罚款区间](条文补录003.lean#L2063) · [第 81 条 · 罚款区间](条文补录003.lean#L2076) · [第 82 条 · 罚款区间](数值规则.lean#L1675) · [第 83 条 · 罚款区间](条文补录003.lean#L2089) · [第 84 条 · 责任转致核对](条文补录3301.lean#L292) |
| [河北省科学技术普及条例](原文/河北省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088) | 43 | [第 5 条 · 加强工作](条文补录1701.lean#L480) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L1062) · [第 8 条 · 并列行为核对](条文补录2301.lean#L1006) · [第 9 条 · 并列行为核对](条文补录2301.lean#L1020) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L580) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L766) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 14 条 · 办理程度核对](条文补录2501.lean#L871) · [第 15 条 · 组织职责核对](条文补录2801.lean#L897) · [第 16 条 · 加强工作](条文补录1701.lean#L493) · [第 17 条 · 分句条件义务](条文补录602.lean#L950) · [第 19 条 · 义务](行为规范002.lean#L646) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L910) · [第 23 条 · 并列行动分别核对](条文补录6001.lean#L595) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L332) · [第 25 条 · 分项义务](条文补录302.lean#L955) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L974) · [第 28 条 · 义务](行为规范002.lean#L650) · [第 29 条 · 义务](行为规范002.lean#L654) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 31 条 · 义务](行为规范002.lean#L658) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 33 条 · 义务](行为规范002.lean#L662) · [第 34 条 · 义务](行为规范002.lean#L666) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L922) · [第 37 条 · 义务](行为规范002.lean#L670) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L1076) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L938) |
| [河北省科学技术进步条例](原文/河北省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1) | 88 | [第 4 条 · 加强工作](条文补录1701.lean#L506) · [第 5 条 · 义务](行为规范008.lean#L858) · [第 6 条 · 义务](行为规范008.lean#L862) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 8 条 · 义务](行为规范008.lean#L866) · [第 10 条 · 义务](行为规范008.lean#L870) · [第 11 条 · 直接负责事项](条文补录801.lean#L1391) · [第 12 条 · 层级职责核对](条文补录4701.lean#L313) · [第 13 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 14 条 · 层级职责核对](条文补录4701.lean#L328) · [第 15 条 · 义务](行为规范008.lean#L874) · [第 17 条 · 义务](行为规范008.lean#L878) · [第 18 条 · 义务](行为规范008.lean#L882) · [第 19 条 · 义务](行为规范008.lean#L886) · [第 20 条 · 义务](行为规范008.lean#L890) · [第 21 条 · 义务](行为规范008.lean#L894) · [第 22 条 · 义务](行为规范008.lean#L898) · [第 23 条 · 义务](行为规范008.lean#L902) · [第 24 条 · 义务](行为规范008.lean#L906) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1235) · [第 26 条 · 义务](行为规范008.lean#L910) · [第 27 条 · 义务](行为规范008.lean#L914) · [第 29 条 · 制定文件](条文补录1601.lean#L1039) · [第 30 条 · 义务](行为规范008.lean#L918) · [第 31 条 · 义务](行为规范008.lean#L922) · [第 34 条 · 可选办理方式](条文补录3101.lean#L1090) · [第 35 条 · 义务](行为规范008.lean#L926) · [第 36 条 · 义务](行为规范008.lean#L930) · [第 37 条 · 阶段义务](条文补录501.lean#L1419) · [第 38 条 · 义务](行为规范008.lean#L934) · [第 39 条 · 义务](行为规范008.lean#L938) · [第 40 条 · 条件义务](条文补录402.lean#L1107) · [第 41 条 · 比例下限](条文补录102.lean#L69) · [第 42 条 · 比例上限](条文补录102.lean#L82) · [第 43 条 · 义务](行为规范008.lean#L942) · [第 45 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 46 条 · 比例下限](条文补录102.lean#L95) · [第 48 条 · 义务](行为规范008.lean#L946) · [第 49 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 51 条 · 可选办理方式](条文补录3101.lean#L1104) · [第 52 条 · 条件许可行为](条文补录901.lean#L1546) · [第 53 条 · 义务](行为规范008.lean#L950) · [第 54 条 · 义务](行为规范008.lean#L954) · [第 55 条 · 义务](行为规范008.lean#L958) · [第 56 条 · 义务](行为规范008.lean#L962) · [第 57 条 · 支持事项](条文补录1501.lean#L1426) · [第 58 条 · 义务](行为规范008.lean#L966) · [第 59 条 · 义务](行为规范008.lean#L970) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 61 条 · 条件义务](条文补录402.lean#L1120) · [第 62 条 · 可选办理依据核对](条文补录6301.lean#L90) · [第 63 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 64 条 · 义务](行为规范008.lean#L974) · [第 65 条 · 义务](行为规范008.lean#L978) · [第 66 条 · 义务](行为规范008.lean#L982) · [第 69 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 70 条 · 义务](行为规范008.lean#L986) · [第 72 条 · 义务](行为规范008.lean#L990) · [第 73 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 77 条 · 义务](行为规范008.lean#L994) · [第 78 条 · 义务](行为规范008.lean#L998) · [第 79 条 · 县级以上职责](条文补录702.lean#L1223) · [第 80 条 · 会同办理义务核对](条文补录4401.lean#L92) · [第 81 条 · 义务](行为规范008.lean#L1002) · [第 83 条 · 列举情形择一核对](条文补录4201.lean#L795) · [第 84 条 · 列举情形择一核对](条文补录4201.lean#L809) · [第 86 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 88 条 · 施行日](条文补录003.lean#L2103) |
| [河北省租赁房屋治安管理条例](原文/河北省租赁房屋治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7) | 32 | [第 4 条 · 义务](行为规范008.lean#L1009) · [第 6 条 · 直接负责事项](条文补录801.lean#L1406) · [第 7 条 · 职责分工事项](条文补录801.lean#L1421) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L1236) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 10 条 · 期限余量](数值规则.lean#L1688) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L312) · [第 12 条 · 条件义务](条文补录402.lean#L1133) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 15 条 · 数量下限](条文补录102.lean#L110) · [第 16 条 · 分句条件义务](条文补录602.lean#L963) · [第 17 条 · 文书及材料核对](条文补录3001.lean#L194) · [第 19 条 · 清单义务适用](条文补录2001.lean#L657) · [第 21 条 · 条件义务](条文补录402.lean#L1146) · [第 22 条 · 义务](行为规范008.lean#L1013) · [第 23 条 · 义务](行为规范008.lean#L1017) · [第 26 条 · 罚款区间](条文补录003.lean#L2116) · [第 27 条 · 罚款区间](条文补录003.lean#L2129) · [第 28 条 · 罚款区间](条文补录003.lean#L2142) · [第 29 条 · 罚款区间](条文补录003.lean#L2155) · [第 30 条 · 罚款区间](条文补录003.lean#L2168) · [第 31 条 · 罚款区间](条文补录003.lean#L2181) · [第 32 条 · 施行日](条文补录003.lean#L2195) |
| [河北省突发事件应对条例](原文/河北省突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L975) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L306) · [第 5 条 · 义务](行为规范009.lean#L12) · [第 6 条 · 义务](行为规范009.lean#L16) · [第 7 条 · 义务](行为规范009.lean#L20) · [第 9 条 · 义务](行为规范009.lean#L24) · [第 10 条 · 义务](行为规范009.lean#L28) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 14 条 · 条件义务](条文补录402.lean#L1159) · [第 15 条 · 登记备案要求](条文补录2401.lean#L414) · [第 16 条 · 义务](行为规范009.lean#L32) · [第 17 条 · 分句条件义务](条文补录602.lean#L976) · [第 18 条 · 义务](行为规范009.lean#L36) · [第 19 条 · 义务](行为规范009.lean#L40) · [第 20 条 · 义务](行为规范009.lean#L44) · [第 21 条 · 义务](行为规范009.lean#L48) · [第 22 条 · 义务](行为规范009.lean#L52) · [第 23 条 · 义务](行为规范009.lean#L56) · [第 24 条 · 义务](行为规范009.lean#L60) · [第 25 条 · 义务](行为规范009.lean#L64) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L1052) · [第 27 条 · 义务](行为规范009.lean#L68) · [第 28 条 · 义务](行为规范009.lean#L72) · [第 29 条 · 义务](行为规范009.lean#L76) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L610) · [第 31 条 · 义务](行为规范009.lean#L80) · [第 32 条 · 阶段义务](条文补录501.lean#L1432) · [第 33 条 · 分句条件义务](条文补录602.lean#L989) · [第 34 条 · 条件义务](条文补录402.lean#L1172) · [第 35 条 · 义务](行为规范009.lean#L84) · [第 36 条 · 义务](行为规范009.lean#L88) · [第 37 条 · 义务](行为规范009.lean#L92) · [第 38 条 · 条件义务](条文补录402.lean#L1185) · [第 39 条 · 及时办理](条文补录1202.lean#L325) · [第 43 条 · 及时办理](条文补录1202.lean#L338) · [第 44 条 · 可选组织及规划](条文补录3101.lean#L1118) · [第 47 条 · 任一情形](条文补录003.lean#L2208) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L823) |
| [河北省终身教育促进条例](原文/河北省终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0) | 40 | [第 3 条 · 原则适用核对](条文补录3801.lean#L404) · [第 4 条 · 义务](行为规范009.lean#L99) · [第 5 条 · 层级职责核对](条文补录4701.lean#L343) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1482) · [第 8 条 · 义务](行为规范009.lean#L103) · [第 9 条 · 并列四项任务](条文补录1101.lean#L1261) · [第 10 条 · 层级职责核对](条文补录4701.lean#L358) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1274) · [第 12 条 · 加强工作](条文补录1701.lean#L519) · [第 13 条 · 义务](行为规范009.lean#L107) · [第 14 条 · 义务](行为规范009.lean#L111) · [第 15 条 · 义务](行为规范009.lean#L115) · [第 16 条 · 义务](行为规范009.lean#L119) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 18 条 · 义务](行为规范009.lean#L123) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 20 条 · 义务](行为规范009.lean#L127) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 23 条 · 义务](行为规范009.lean#L131) · [第 24 条 · 普遍禁止](条文补录702.lean#L1249) · [第 25 条 · 办理程度核对](条文补录2501.lean#L884) · [第 28 条 · 县级以上职责](条文补录702.lean#L1262) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L987) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L923) · [第 31 条 · 义务](行为规范009.lean#L135) · [第 32 条 · 县级以上职责](条文补录702.lean#L1275) · [第 33 条 · 阶段义务](条文补录501.lean#L1445) · [第 34 条 · 期限余量](数值规则.lean#L1705) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L837) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L851) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L130) |
| [河北省统计条例](原文/河北省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f) | 48 | [第 2 条 · 地域和事项](条文补录302.lean#L991) · [第 3 条 · 义务](行为规范009.lean#L142) · [第 4 条 · 两项禁止分句核对](条文补录4901.lean#L182) · [第 5 条 · 县级以上职责](条文补录702.lean#L1288) · [第 7 条 · 义务](行为规范009.lean#L146) · [第 8 条 · 县级以上职责](条文补录702.lean#L1301) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 10 条 · 条件禁止](条文补录402.lean#L1198) · [第 11 条 · 期限余量](数值规则.lean#L1718) · [第 13 条 · 县级以上职责](条文补录702.lean#L1314) · [第 14 条 · 义务](行为规范009.lean#L150) · [第 16 条 · 分句条件义务](条文补录602.lean#L1002) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 18 条 · 义务](行为规范009.lean#L154) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L1000) · [第 21 条 · 义务](行为规范009.lean#L158) · [第 22 条 · 县级以上职责](条文补录702.lean#L1327) · [第 23 条 · 依指定依据办理](条文补录1202.lean#L351) · [第 24 条 · 县级以上职责](条文补录702.lean#L1340) · [第 25 条 · 义务](行为规范009.lean#L162) · [第 26 条 · 县级以上职责](条文补录702.lean#L1353) · [第 27 条 · 一致关系核对](条文补录2701.lean#L818) · [第 30 条 · 村居委员会职责](条文补录702.lean#L1366) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L1132) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L1062) · [第 33 条 · 义务](行为规范009.lean#L166) · [第 34 条 · 义务](行为规范009.lean#L170) · [第 35 条 · 依指定依据办理](条文补录1202.lean#L364) · [第 36 条 · 义务](行为规范009.lean#L174) · [第 37 条 · 义务](行为规范009.lean#L178) · [第 38 条 · 书面方式](条文补录1202.lean#L377) · [第 39 条 · 县级以上职责](条文补录702.lean#L1379) · [第 40 条 · 如实提供](条文补录1202.lean#L390) · [第 41 条 · 分句条件义务](条文补录602.lean#L1015) · [第 43 条 · 列举情形之一](条文补录302.lean#L1007) · [第 44 条 · 列举情形之一](条文补录302.lean#L1028) · [第 45 条 · 罚款区间](条文补录003.lean#L2225) · [第 46 条 · 义务](行为规范009.lean#L182) · [第 47 条 · 刑事责任分支](条文补录1002.lean#L143) |
| [河北省绿化条例](原文/河北省绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d) | 75 | [第 2 条 · 地域和事项](条文补录302.lean#L1049) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L1392) · [第 5 条 · 义务](行为规范009.lean#L189) · [第 6 条 · 办理管理主体](条文补录2201.lean#L1104) · [第 7 条 · 并列行为核对](条文补录2301.lean#L1034) · [第 8 条 · 主体权利行使](条文补录901.lean#L1559) · [第 9 条 · 义务](行为规范009.lean#L193) · [第 10 条 · 义务](行为规范009.lean#L197) · [第 11 条 · 义务](行为规范009.lean#L201) · [第 13 条 · 义务](行为规范009.lean#L205) · [第 14 条 · 义务](行为规范009.lean#L209) · [第 15 条 · 义务](行为规范009.lean#L213) · [第 16 条 · 县级以上职责](条文补录702.lean#L1405) · [第 17 条 · 义务](行为规范009.lean#L217) · [第 18 条 · 数量上限](条文补录102.lean#L122) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 21 条 · 公示公开要求](条文补录2401.lean#L427) · [第 22 条 · 条件义务](条文补录402.lean#L1211) · [第 23 条 · 禁止](行为规范009.lean#L221) · [第 24 条 · 数量下限](条文补录102.lean#L134) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L1076) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L844) · [第 27 条 · 阶段义务](条文补录501.lean#L1458) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1586) · [第 29 条 · 义务](行为规范009.lean#L225) · [第 30 条 · 明示途径核对](条文补录2701.lean#L857) · [第 31 条 · 条件义务](条文补录402.lean#L1224) · [第 32 条 · 阶段义务](条文补录501.lean#L1471) · [第 33 条 · 禁止](行为规范009.lean#L229) · [第 34 条 · 条件下的两项义务](条文补录602.lean#L1028) · [第 35 条 · 条件义务](条文补录402.lean#L1237) · [第 36 条 · 条件义务](条文补录402.lean#L1250) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L897) · [第 39 条 · 主体许可行为](条文补录901.lean#L1572) · [第 40 条 · 义务](行为规范009.lean#L233) · [第 41 条 · 义务](行为规范009.lean#L237) · [第 42 条 · 办理管理主体](条文补录2201.lean#L1117) · [第 43 条 · 义务](行为规范009.lean#L241) · [第 44 条 · 条件义务](条文补录402.lean#L1263) · [第 45 条 · 禁止行为](条文补录003.lean#L2245) · [第 46 条 · 义务](行为规范009.lean#L245) · [第 47 条 · 义务](行为规范009.lean#L249) · [第 48 条 · 义务](行为规范009.lean#L253) · [第 49 条 · 义务](行为规范009.lean#L257) · [第 50 条 · 义务](行为规范009.lean#L261) · [第 51 条 · 义务](行为规范009.lean#L265) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 53 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 54 条 · 义务](行为规范009.lean#L269) · [第 55 条 · 义务](行为规范009.lean#L273) · [第 56 条 · 义务](行为规范009.lean#L277) · [第 57 条 · 义务](行为规范009.lean#L281) · [第 58 条 · 任一情形](条文补录003.lean#L2266) · [第 59 条 · 倍数罚款](条文补录102.lean#L151) · [第 61 条 · 倍数罚款](条文补录102.lean#L166) · [第 62 条 · 罚款区间](数值规则.lean#L1732) · [第 66 条 · 倍数罚款](条文补录102.lean#L181) · [第 67 条 · 倍数罚款](条文补录102.lean#L195) · [第 68 条 · 倍数罚款](条文补录102.lean#L209) · [第 69 条 · 倍数罚款](条文补录102.lean#L223) · [第 70 条 · 明示承办与办理环节](条文补录6501.lean#L954) · [第 71 条 · 罚款区间](条文补录003.lean#L2283) · [第 72 条 · 任一情形](条文补录003.lean#L2296) · [第 73 条 · 刑事责任分支](条文补录1002.lean#L156) |
| [河北省网络虚假信息治理若干规定](原文/河北省网络虚假信息治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1) | 24 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L320) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1313) · [第 4 条 · 义务](行为规范009.lean#L288) · [第 5 条 · 义务](行为规范009.lean#L292) · [第 6 条 · 义务](行为规范009.lean#L296) · [第 7 条 · 义务](行为规范009.lean#L300) · [第 8 条 · 义务](行为规范009.lean#L304) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1599) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L1090) · [第 16 条 · 义务](行为规范009.lean#L308) · [第 17 条 · 及时办理](条文补录1202.lean#L403) · [第 18 条 · 义务](行为规范009.lean#L312) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 20 条 · 义务](行为规范009.lean#L316) · [第 22 条 · 刑事责任分支](条文补录1002.lean#L169) · [第 23 条 · 刑事责任分支](条文补录1002.lean#L182) · [第 24 条 · 施行日](条文补录003.lean#L2313) |
| [河北省老年人权益保障条例](原文/河北省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860) | 60 | [第 3 条 · 直接禁止行为](条文补录1301.lean#L1612) · [第 4 条 · 义务](行为规范002.lean#L677) · [第 5 条 · 义务](行为规范002.lean#L681) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1287) · [第 7 条 · 义务](行为规范002.lean#L685) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1625) · [第 14 条 · 分句条件义务](条文补录602.lean#L1041) · [第 16 条 · 条件下的两项义务](条文补录602.lean#L1054) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1638) · [第 19 条 · 条件义务](条文补录402.lean#L1276) · [第 20 条 · 义务](行为规范002.lean#L689) · [第 21 条 · 义务](行为规范002.lean#L693) · [第 22 条 · 义务与禁止](条文补录602.lean#L1067) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 24 条 · 义务](行为规范002.lean#L697) · [第 26 条 · 支持职责核对](条文补录2801.lean#L936) · [第 27 条 · 县级以上职责](条文补录702.lean#L1418) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 29 条 · 义务](行为规范002.lean#L701) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 31 条 · 义务](行为规范002.lean#L705) · [第 32 条 · 先义务后禁止分句核对](条文补录4901.lean#L199) · [第 33 条 · 义务](行为规范002.lean#L709) · [第 34 条 · 义务](行为规范002.lean#L713) · [第 35 条 · 义务](行为规范002.lean#L717) · [第 36 条 · 义务](行为规范002.lean#L721) · [第 37 条 · 支持事项](条文补录1501.lean#L1538) · [第 40 条 · 义务](行为规范002.lean#L725) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1566) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 44 条 · 并列行为核对](条文补录2301.lean#L1048) · [第 45 条 · 义务](行为规范002.lean#L729) · [第 46 条 · 义务](行为规范002.lean#L733) · [第 47 条 · 两项义务分句核对](条文补录4901.lean#L216) · [第 48 条 · 义务](行为规范002.lean#L737) · [第 49 条 · 义务](行为规范002.lean#L741) · [第 50 条 · 加强工作](条文补录1701.lean#L532) · [第 51 条 · 义务](行为规范002.lean#L745) · [第 52 条 · 义务](行为规范002.lean#L749) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L195) · [第 56 条 · 可选申请及提议](条文补录3101.lean#L1146) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L208) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L221) · [第 59 条 · 刑事责任分支](条文补录1002.lean#L234) |
| [河北省节约用水条例](原文/河北省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76) | 76 | [第 2 条 · 地域和事项](条文补录302.lean#L1066) · [第 4 条 · 义务](行为规范009.lean#L323) · [第 5 条 · 职责分工事项](条文补录801.lean#L1436) · [第 6 条 · 义务](行为规范009.lean#L327) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L949) · [第 8 条 · 义务](行为规范009.lean#L331) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 义务](行为规范009.lean#L335) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 12 条 · 义务](行为规范009.lean#L339) · [第 13 条 · 义务](行为规范009.lean#L343) · [第 15 条 · 组织职责核对](条文补录2801.lean#L962) · [第 16 条 · 义务](行为规范009.lean#L347) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 18 条 · 主体许可行为](条文补录901.lean#L1585) · [第 20 条 · 义务](行为规范009.lean#L351) · [第 21 条 · 义务](行为规范009.lean#L355) · [第 22 条 · 义务](行为规范009.lean#L359) · [第 23 条 · 主体许可行为](条文补录901.lean#L1598) · [第 24 条 · 义务](行为规范009.lean#L363) · [第 25 条 · 义务](行为规范009.lean#L367) · [第 26 条 · 阶段义务](条文补录501.lean#L1484) · [第 27 条 · 义务](行为规范009.lean#L371) · [第 28 条 · 义务](行为规范009.lean#L375) · [第 30 条 · 义务](行为规范009.lean#L379) · [第 31 条 · 义务](行为规范009.lean#L383) · [第 32 条 · 义务](行为规范009.lean#L387) · [第 33 条 · 义务](行为规范009.lean#L391) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1651) · [第 35 条 · 办理程度核对](条文补录2501.lean#L910) · [第 36 条 · 义务](行为规范009.lean#L395) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L1664) · [第 38 条 · 标准规范核对](条文补录1401.lean#L1326) · [第 39 条 · 义务](行为规范009.lean#L399) · [第 40 条 · 义务](行为规范009.lean#L403) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L1078) · [第 43 条 · 明示途径核对](条文补录2701.lean#L870) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L1677) · [第 46 条 · 义务](行为规范009.lean#L407) · [第 47 条 · 义务](行为规范009.lean#L411) · [第 48 条 · 义务](行为规范009.lean#L415) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 51 条 · 条件义务](条文补录402.lean#L1289) · [第 52 条 · 义务](行为规范009.lean#L419) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 55 条 · 纳入或列入事项](条文补录1601.lean#L1091) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 57 条 · 义务](行为规范009.lean#L423) · [第 58 条 · 义务](行为规范009.lean#L427) · [第 61 条 · 义务](行为规范009.lean#L431) · [第 62 条 · 县级以上职责](条文补录702.lean#L1431) · [第 63 条 · 义务](行为规范009.lean#L435) · [第 65 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 66 条 · 义务](行为规范009.lean#L439) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L247) · [第 68 条 · 列举行为择一核对](条文补录4201.lean#L865) · [第 69 条 · 罚款区间](条文补录003.lean#L2326) · [第 70 条 · 罚款区间](数值规则.lean#L1745) · [第 71 条 · 任一情形](条文补录003.lean#L2340) · [第 72 条 · 任一情形](条文补录003.lean#L2356) · [第 73 条 · 及时办理](条文补录1202.lean#L416) · [第 75 条 · 责任转致核对](条文补录3301.lean#L334) |
| [河北省节约能源条例](原文/河北省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e) | 60 | [第 2 条 · 地域和事项](条文补录302.lean#L1083) · [第 3 条 · 原则适用核对](条文补录3801.lean#L418) · [第 4 条 · 义务](行为规范009.lean#L446) · [第 5 条 · 并列行为核对](条文补录2301.lean#L1062) · [第 6 条 · 县级以上职责](条文补录702.lean#L1444) · [第 7 条 · 义务](行为规范009.lean#L450) · [第 8 条 · 义务](行为规范009.lean#L454) · [第 10 条 · 义务](行为规范009.lean#L458) · [第 11 条 · 义务](行为规范009.lean#L462) · [第 12 条 · 义务](行为规范009.lean#L466) · [第 13 条 · 义务](行为规范009.lean#L470) · [第 14 条 · 分句条件禁止](条文补录602.lean#L1080) · [第 15 条 · 义务](行为规范009.lean#L474) · [第 16 条 · 义务](行为规范009.lean#L478) · [第 17 条 · 义务](行为规范009.lean#L482) · [第 18 条 · 义务](行为规范009.lean#L486) · [第 19 条 · 推动职责核对](条文补录2801.lean#L975) · [第 20 条 · 义务](行为规范009.lean#L490) · [第 21 条 · 义务](行为规范009.lean#L494) · [第 22 条 · 义务](行为规范009.lean#L498) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L1104) · [第 24 条 · 义务](行为规范009.lean#L502) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 26 条 · 义务](行为规范009.lean#L506) · [第 27 条 · 县级以上职责](条文补录702.lean#L1457) · [第 28 条 · 遵守执行核对](条文补录3801.lean#L432) · [第 29 条 · 分句条件义务](条文补录602.lean#L1093) · [第 30 条 · 义务](行为规范009.lean#L510) · [第 31 条 · 义务](行为规范009.lean#L514) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 33 条 · 义务](行为规范009.lean#L518) · [第 35 条 · 主体许可行为](条文补录901.lean#L1611) · [第 36 条 · 义务](行为规范009.lean#L522) · [第 37 条 · 义务](行为规范009.lean#L526) · [第 38 条 · 义务](行为规范009.lean#L530) · [第 39 条 · 义务](行为规范009.lean#L534) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 41 条 · 义务](行为规范009.lean#L538) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 44 条 · 义务](行为规范009.lean#L542) · [第 45 条 · 县级以上职责](条文补录702.lean#L1470) · [第 46 条 · 县级以上职责](条文补录702.lean#L1483) · [第 47 条 · 义务](行为规范009.lean#L546) · [第 48 条 · 多项原则分项复核](条文补录5901.lean#L371) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 52 条 · 义务](行为规范009.lean#L550) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L362) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L970) · [第 55 条 · 罚款区间](条文补录003.lean#L2371) · [第 56 条 · 限期指令核对](条文补录2601.lean#L362) · [第 57 条 · 罚款区间](条文补录003.lean#L2384) · [第 59 条 · 罚款区间](数值规则.lean#L1761) |
| [河北省行政执法监督条例](原文/河北省行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74) | 32 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L297) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1339) · [第 4 条 · 义务](行为规范009.lean#L557) · [第 5 条 · 直接负责事项](条文补录801.lean#L1451) · [第 7 条 · 义务](行为规范009.lean#L561) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L453) · [第 11 条 · 明示途径核对](条文补录2701.lean#L883) · [第 12 条 · 义务与禁止](条文补录602.lean#L1106) · [第 16 条 · 条件下的两项义务](条文补录602.lean#L1119) · [第 17 条 · 义务](行为规范009.lean#L565) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L1118) · [第 19 条 · 数量下限](条文补录102.lean#L238) · [第 20 条 · 任一情形](条文补录003.lean#L2397) · [第 21 条 · 期限余量](数值规则.lean#L1774) · [第 23 条 · 条件许可行为](条文补录901.lean#L1624) · [第 25 条 · 清单许可适用](条文补录2001.lean#L671) · [第 27 条 · 任一情形](条文补录003.lean#L2417) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L879) · [第 30 条 · 刑事责任分支](条文补录1002.lean#L260) · [第 32 条 · 施行日](条文补录003.lean#L2434) |
| [河北省行政许可条例](原文/河北省行政许可条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b) | 34 | [第 4 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 5 条 · 义务](行为规范002.lean#L756) · [第 6 条 · 义务](行为规范002.lean#L760) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L1132) · [第 10 条 · 义务](行为规范002.lean#L764) · [第 11 条 · 列举情形之一](条文补录302.lean#L1099) · [第 12 条 · 县级以上职责](条文补录702.lean#L1496) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1690) · [第 14 条 · 义务](行为规范002.lean#L768) · [第 15 条 · 义务](行为规范002.lean#L772) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L1132) · [第 18 条 · 条件义务](条文补录402.lean#L1302) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L1013) · [第 21 条 · 义务](行为规范002.lean#L776) · [第 22 条 · 义务](行为规范002.lean#L780) · [第 23 条 · 分句条件义务](条文补录602.lean#L1145) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L1146) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L470) · [第 26 条 · 义务](行为规范002.lean#L784) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L893) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L907) · [第 29 条 · 刑事责任分支](条文补录1002.lean#L273) · [第 30 条 · 刑事责任分支](条文补录1002.lean#L286) · [第 31 条 · 机关承办候选逐项核对](条文补录6601.lean#L170) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L186) |
| [河北省计量监督管理条例](原文/河北省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d) | 49 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L446) · [第 3 条 · 直接负责事项](条文补录801.lean#L1466) · [第 4 条 · 义务](行为规范009.lean#L572) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L627) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L923) · [第 14 条 · 禁止行为](条文补录003.lean#L2447) · [第 15 条 · 全部条件](条文补录003.lean#L2467) · [第 17 条 · 期限余量](数值规则.lean#L1788) · [第 18 条 · 阶段义务](条文补录501.lean#L1497) · [第 20 条 · 分句条件义务](条文补录602.lean#L1158) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 24 条 · 并列行为核对](条文补录2301.lean#L1076) · [第 31 条 · 义务](行为规范009.lean#L576) · [第 32 条 · 义务](行为规范009.lean#L580) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L1703) · [第 36 条 · 日数余量](条文补录003.lean#L2484) · [第 37 条 · 阶段禁止](条文补录501.lean#L1510) · [第 38 条 · 罚款区间](条文补录003.lean#L2497) · [第 39 条 · 罚款区间](条文补录003.lean#L2510) · [第 40 条 · 罚款区间](条文补录003.lean#L2528) · [第 41 条 · 罚款区间](条文补录003.lean#L2543) · [第 42 条 · 倍数罚款](条文补录102.lean#L249) · [第 43 条 · 罚款区间](条文补录003.lean#L2559) · [第 44 条 · 另有规定转致核对](条文补录3301.lean#L348) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L299) · [第 46 条 · 条件许可行为](条文补录901.lean#L1637) · [第 47 条 · 履职行为行政处分核对](条文补录3401.lean#L376) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L312) |
| [河北省退役军人保障条例](原文/河北省退役军人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1) | 76 | [第 4 条 · 各级职责](条文补录702.lean#L1509) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L1522) · [第 7 条 · 义务](行为规范009.lean#L587) · [第 13 条 · 义务](行为规范009.lean#L591) · [第 14 条 · 义务](行为规范009.lean#L595) · [第 16 条 · 义务](行为规范009.lean#L599) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L657) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L672) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L702) · [第 21 条 · 义务](行为规范009.lean#L603) · [第 22 条 · 条件义务](条文补录402.lean#L1315) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L250) · [第 26 条 · 义务](行为规范009.lean#L607) · [第 27 条 · 义务](行为规范009.lean#L611) · [第 28 条 · 义务](行为规范009.lean#L615) · [第 29 条 · 义务](行为规范009.lean#L619) · [第 30 条 · 县级以上职责](条文补录702.lean#L1535) · [第 31 条 · 义务](行为规范009.lean#L623) · [第 32 条 · 县级以上职责](条文补录702.lean#L1548) · [第 33 条 · 县级以上职责](条文补录702.lean#L1561) · [第 34 条 · 县级以上职责](条文补录702.lean#L1574) · [第 37 条 · 义务](行为规范009.lean#L627) · [第 41 条 · 阶段义务](条文补录501.lean#L1523) · [第 42 条 · 义务](行为规范009.lean#L631) · [第 43 条 · 可选组织及规划](条文补录3101.lean#L1160) · [第 44 条 · 条件许可行为](条文补录901.lean#L1650) · [第 45 条 · 义务](行为规范009.lean#L635) · [第 46 条 · 义务](行为规范009.lean#L639) · [第 47 条 · 并列义务](条文补录402.lean#L1328) · [第 48 条 · 义务](行为规范009.lean#L643) · [第 49 条 · 义务](行为规范009.lean#L647) · [第 50 条 · 制定编制主体](条文补录2201.lean#L1130) · [第 51 条 · 义务](行为规范009.lean#L651) · [第 52 条 · 义务](行为规范009.lean#L655) · [第 53 条 · 分句条件义务](条文补录602.lean#L1171) · [第 56 条 · 义务](行为规范009.lean#L659) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L1026) · [第 59 条 · 义务](行为规范009.lean#L663) · [第 60 条 · 义务](行为规范009.lean#L667) · [第 61 条 · 义务](行为规范009.lean#L671) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 63 条 · 义务](行为规范009.lean#L675) · [第 64 条 · 加强工作力度核对](条文补录2801.lean#L988) · [第 65 条 · 义务](行为规范009.lean#L679) · [第 66 条 · 义务](行为规范009.lean#L683) · [第 67 条 · 义务](行为规范009.lean#L687) · [第 73 条 · 刑事责任分支](条文补录1002.lean#L325) · [第 74 条 · 条件许可行为](条文补录901.lean#L1663) · [第 76 条 · 施行日](条文补录003.lean#L2572) |
| [河北省道路运输条例](原文/河北省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125) | 71 | [第 2 条 · 地域和事项](条文补录302.lean#L1117) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1365) · [第 4 条 · 义务](行为规范009.lean#L694) · [第 5 条 · 直接负责事项](条文补录801.lean#L1481) · [第 6 条 · 规定要求核对](条文补录1401.lean#L1378) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 9 条 · 义务](行为规范009.lean#L698) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 11 条 · 条件义务](条文补录402.lean#L1341) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L625) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L936) · [第 15 条 · 数量上限](条文补录102.lean#L263) · [第 16 条 · 分项禁止](条文补录302.lean#L1134) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L896) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1716) · [第 20 条 · 条件义务](条文补录402.lean#L1354) · [第 22 条 · 义务](行为规范009.lean#L702) · [第 23 条 · 条件义务](条文补录402.lean#L1367) · [第 26 条 · 禁止行为](条文补录004.lean#L14) · [第 27 条 · 数量上限](条文补录102.lean#L274) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L233) · [第 31 条 · 禁止行为](条文补录004.lean#L30) · [第 33 条 · 义务](行为规范009.lean#L706) · [第 34 条 · 义务](行为规范009.lean#L710) · [第 36 条 · 县级以上职责](条文补录702.lean#L1587) · [第 37 条 · 阶段义务](条文补录501.lean#L1536) · [第 38 条 · 义务](行为规范009.lean#L714) · [第 39 条 · 文书及材料核对](条文补录3001.lean#L207) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 41 条 · 公示公开要求](条文补录2401.lean#L440) · [第 42 条 · 禁止行为](条文补录004.lean#L47) · [第 43 条 · 全部条件](条文补录004.lean#L65) · [第 45 条 · 义务](行为规范009.lean#L718) · [第 46 条 · 阶段义务](条文补录501.lean#L1549) · [第 47 条 · 义务](行为规范009.lean#L722) · [第 48 条 · 统筹职责核对](条文补录2801.lean#L1001) · [第 49 条 · 义务](行为规范009.lean#L726) · [第 50 条 · 义务](行为规范009.lean#L730) · [第 51 条 · 义务](行为规范009.lean#L734) · [第 52 条 · 义务](行为规范009.lean#L738) · [第 54 条 · 义务](行为规范009.lean#L742) · [第 55 条 · 分句条件义务](条文补录602.lean#L1184) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L390) · [第 58 条 · 罚款区间](条文补录004.lean#L82) · [第 60 条 · 罚款区间](条文补录004.lean#L95) · [第 61 条 · 罚款区间](条文补录004.lean#L108) · [第 62 条 · 罚款区间](条文补录004.lean#L124) · [第 63 条 · 罚款区间](条文补录004.lean#L137) · [第 64 条 · 罚款区间](条文补录004.lean#L150) · [第 65 条 · 罚款区间](条文补录004.lean#L163) · [第 66 条 · 刑事责任分支](条文补录1002.lean#L338) · [第 67 条 · 任一情形](条文补录004.lean#L176) · [第 68 条 · 罚款区间](条文补录004.lean#L192) · [第 69 条 · 罚款区间](数值规则.lean#L1801) |
| [河北省邮政条例](原文/河北省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7) | 59 | [第 2 条 · 地域和事项](条文补录302.lean#L1155) · [第 3 条 · 县级以上职责](条文补录702.lean#L1600) · [第 4 条 · 义务](行为规范009.lean#L749) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1104) · [第 6 条 · 义务](行为规范009.lean#L753) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L1729) · [第 9 条 · 义务](行为规范009.lean#L757) · [第 10 条 · 义务](行为规范009.lean#L761) · [第 11 条 · 义务](行为规范009.lean#L765) · [第 12 条 · 条件义务](条文补录402.lean#L1380) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1742) · [第 15 条 · 禁止](行为规范009.lean#L769) · [第 16 条 · 并列义务](条文补录402.lean#L1393) · [第 18 条 · 日数余量](条文补录004.lean#L205) · [第 21 条 · 可选办理方式](条文补录3101.lean#L1174) · [第 22 条 · 义务](行为规范009.lean#L773) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 24 条 · 分项禁止](条文补录302.lean#L1171) · [第 26 条 · 须事先办理手续](条文补录1301.lean#L1755) · [第 27 条 · 条件义务](条文补录402.lean#L1406) · [第 29 条 · 提前量](条文补录102.lean#L287) · [第 30 条 · 标准规范核对](条文补录1401.lean#L1391) · [第 31 条 · 签署事项核对](条文补录3001.lean#L220) · [第 32 条 · 分项禁止](条文补录302.lean#L1194) · [第 33 条 · 义务](行为规范009.lean#L777) · [第 34 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 37 条 · 规定要求核对](条文补录1401.lean#L1404) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L1160) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 40 条 · 义务](行为规范009.lean#L781) · [第 41 条 · 分项禁止](条文补录302.lean#L1214) · [第 42 条 · 条件义务](条文补录402.lean#L1419) · [第 43 条 · 义务](行为规范009.lean#L785) · [第 44 条 · 数量下限](条文补录102.lean#L299) · [第 46 条 · 报告报送要求](条文补录2401.lean#L453) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L1174) · [第 48 条 · 期限余量](数值规则.lean#L1814) · [第 49 条 · 义务](行为规范009.lean#L789) · [第 50 条 · 义务](行为规范009.lean#L793) · [第 52 条 · 列举行为处分核对](条文补录3401.lean#L404) · [第 53 条 · 罚款区间](条文补录004.lean#L220) · [第 54 条 · 罚款区间](条文补录004.lean#L233) · [第 55 条 · 罚款区间](条文补录004.lean#L246) · [第 56 条 · 罚款区间](条文补录004.lean#L259) · [第 57 条 · 限期指令核对](条文补录2601.lean#L376) |
| [河北省重点建设项目稽察条例](原文/河北省重点建设项目稽察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4) | 28 | [第 6 条 · 直接禁止行为](条文补录1301.lean#L1768) · [第 7 条 · 全部条件](条文补录004.lean#L273) · [第 8 条 · 分项义务](条文补录302.lean#L1235) · [第 10 条 · 清单许可适用](条文补录2001.lean#L685) · [第 11 条 · 分项义务](条文补录302.lean#L1257) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1781) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L1188) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 15 条 · 并列行为核对](条文补录2301.lean#L1090) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L1014) · [第 18 条 · 期限余量](数值规则.lean#L1828) · [第 19 条 · 义务](行为规范009.lean#L800) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L921) · [第 23 条 · 权利行使对象核对](条文补录2901.lean#L180) |
| [河北省错案和执法过错责任追究条例](原文/河北省错案和执法过错责任追究条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6) | 35 | [第 4 条 · 原则适用核对](条文补录3801.lean#L460) · [第 5 条 · 并列四项任务](条文补录1101.lean#L1326) · [第 6 条 · 任一情形](条文补录004.lean#L289) · [第 7 条 · 任一情形](条文补录004.lean#L312) · [第 8 条 · 任一情形](条文补录004.lean#L335) · [第 9 条 · 任一情形](条文补录004.lean#L359) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L732) · [第 21 条 · 分句条件义务](条文补录602.lean#L1197) · [第 22 条 · 任一情形](条文补录004.lean#L380) · [第 26 条 · 期限余量](数值规则.lean#L1842) · [第 27 条 · 及时办理](条文补录1202.lean#L429) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L1117) · [第 31 条 · 主体权利行使](条文补录901.lean#L1676) |
| [河北省长城保护条例](原文/河北省长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7) | 66 | [第 2 条 · 地域和事项](条文补录302.lean#L1276) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L386) · [第 5 条 · 义务](行为规范009.lean#L807) · [第 6 条 · 义务](行为规范009.lean#L811) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 9 条 · 并列义务](条文补录402.lean#L1432) · [第 10 条 · 义务](行为规范009.lean#L815) · [第 11 条 · 义务](行为规范009.lean#L819) · [第 13 条 · 并列行为核对](条文补录2301.lean#L1104) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 15 条 · 登记备案要求](条文补录2401.lean#L466) · [第 16 条 · 义务](行为规范009.lean#L823) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 18 条 · 义务](行为规范009.lean#L827) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L1202) · [第 22 条 · 义务](行为规范009.lean#L831) · [第 23 条 · 条件下的义务与禁止](条文补录602.lean#L1210) · [第 25 条 · 义务](行为规范009.lean#L835) · [第 26 条 · 义务](行为规范009.lean#L839) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L348) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1794) · [第 30 条 · 条件义务](条文补录402.lean#L1445) · [第 33 条 · 义务](行为规范009.lean#L843) · [第 34 条 · 并列义务](条文补录402.lean#L1458) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L909) · [第 37 条 · 规划方案核对](条文补录1401.lean#L1417) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1807) · [第 39 条 · 办理程度核对](条文补录2501.lean#L949) · [第 40 条 · 义务](行为规范009.lean#L847) · [第 41 条 · 义务](行为规范009.lean#L851) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 45 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 46 条 · 义务](行为规范009.lean#L855) · [第 47 条 · 义务](行为规范009.lean#L859) · [第 48 条 · 立即办理](条文补录1202.lean#L442) · [第 49 条 · 主体许可行为](条文补录901.lean#L1689) · [第 50 条 · 义务](行为规范009.lean#L863) · [第 51 条 · 阶段义务](条文补录501.lean#L1562) · [第 52 条 · 义务](行为规范009.lean#L867) · [第 53 条 · 义务](行为规范009.lean#L871) · [第 54 条 · 义务](行为规范009.lean#L875) · [第 55 条 · 条件许可行为](条文补录901.lean#L1702) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L935) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L949) · [第 58 条 · 罚款区间](数值规则.lean#L1857) · [第 59 条 · 任一情形](条文补录004.lean#L396) · [第 60 条 · 罚款区间](条文补录004.lean#L413) · [第 62 条 · 罚款区间](条文补录004.lean#L431) · [第 65 条 · 法律行政法规转致](条文补录1002.lean#L351) · [第 66 条 · 施行日](条文补录004.lean#L445) |
| [河北省防汛避险人员转移条例](原文/河北省防汛避险人员转移条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511) | 36 | [第 2 条 · 地域和事项](条文补录302.lean#L1294) · [第 4 条 · 阶段义务](条文补录501.lean#L1575) · [第 5 条 · 县级以上职责](条文补录702.lean#L1613) · [第 6 条 · 义务](行为规范002.lean#L791) · [第 7 条 · 村居委员会职责](条文补录702.lean#L1626) · [第 8 条 · 义务与禁止](条文补录602.lean#L1223) · [第 9 条 · 义务](行为规范002.lean#L795) · [第 10 条 · 阶段义务](条文补录501.lean#L1588) · [第 11 条 · 参加职责核对](条文补录2801.lean#L1027) · [第 12 条 · 义务](行为规范002.lean#L799) · [第 13 条 · 并列四项任务](条文补录1101.lean#L1352) · [第 14 条 · 周期办理](条文补录1202.lean#L455) · [第 16 条 · 义务](行为规范002.lean#L803) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 19 条 · 分句条件义务](条文补录602.lean#L1236) · [第 20 条 · 及时办理](条文补录1202.lean#L468) · [第 21 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 22 条 · 义务](行为规范002.lean#L807) · [第 23 条 · 办理程度核对](条文补录2501.lean#L962) · [第 24 条 · 条件下的两项义务](条文补录602.lean#L1249) · [第 25 条 · 条件义务](条文补录402.lean#L1471) · [第 26 条 · 各级职责](条文补录702.lean#L1639) · [第 27 条 · 义务](行为规范002.lean#L811) · [第 28 条 · 及时办理](条文补录1202.lean#L481) · [第 29 条 · 乡镇和街道职责](条文补录702.lean#L1652) · [第 30 条 · 条件义务](条文补录402.lean#L1484) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L364) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L377) |
| [河北省防震减灾条例](原文/河北省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179) | 54 | [第 3 条 · 义务](行为规范009.lean#L882) · [第 5 条 · 义务](行为规范009.lean#L886) · [第 6 条 · 义务](行为规范009.lean#L890) · [第 7 条 · 义务](行为规范009.lean#L894) · [第 8 条 · 义务](行为规范009.lean#L898) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 11 条 · 条件义务](条文补录402.lean#L1497) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 13 条 · 条件下的两项义务](条文补录602.lean#L1262) · [第 14 条 · 两项禁止](条文补录602.lean#L1275) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1288) · [第 17 条 · 立即办理](条文补录1202.lean#L494) · [第 19 条 · 禁止](行为规范009.lean#L902) · [第 20 条 · 义务](行为规范009.lean#L906) · [第 21 条 · 义务](行为规范009.lean#L910) · [第 22 条 · 直接负责事项](条文补录801.lean#L1496) · [第 23 条 · 分项义务](条文补录302.lean#L1310) · [第 24 条 · 义务](行为规范009.lean#L914) · [第 25 条 · 义务](行为规范009.lean#L918) · [第 26 条 · 义务](行为规范009.lean#L922) · [第 27 条 · 普遍禁止](条文补录702.lean#L1665) · [第 28 条 · 义务](行为规范009.lean#L926) · [第 30 条 · 义务](行为规范009.lean#L930) · [第 31 条 · 义务](行为规范009.lean#L934) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 34 条 · 事后履责分支核对](条文补录3701.lean#L1188) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L1301) · [第 37 条 · 并列行为核对](条文补录2301.lean#L1118) · [第 38 条 · 义务](行为规范009.lean#L938) · [第 39 条 · 义务](行为规范009.lean#L942) · [第 42 条 · 并列行为核对](条文补录2301.lean#L1132) · [第 43 条 · 义务](行为规范009.lean#L946) · [第 44 条 · 义务](行为规范009.lean#L950) · [第 45 条 · 义务](行为规范009.lean#L954) · [第 46 条 · 县级以上职责](条文补录702.lean#L1678) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L1143) · [第 48 条 · 义务](行为规范009.lean#L958) · [第 49 条 · 义务](行为规范009.lean#L962) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L963) · [第 51 条 · 罚款区间](条文补录004.lean#L458) · [第 53 条 · 罚款区间](数值规则.lean#L1874) |
| [河北省非煤矿山综合治理条例](原文/河北省非煤矿山综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3) | 56 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L312) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 4 条 · 义务](行为规范009.lean#L969) · [第 5 条 · 直接负责事项](条文补录801.lean#L1511) · [第 6 条 · 义务](行为规范009.lean#L973) · [第 7 条 · 义务](行为规范009.lean#L977) · [第 8 条 · 义务](行为规范009.lean#L981) · [第 9 条 · 义务](行为规范009.lean#L985) · [第 10 条 · 义务](行为规范009.lean#L989) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 12 条 · 分句条件禁止](条文补录602.lean#L1314) · [第 13 条 · 并列义务](条文补录402.lean#L1510) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L640) · [第 16 条 · 义务](行为规范009.lean#L993) · [第 17 条 · 并列义务](条文补录402.lean#L1523) · [第 18 条 · 分句条件禁止](条文补录602.lean#L1327) · [第 19 条 · 义务](行为规范009.lean#L997) · [第 21 条 · 条件禁止](条文补录402.lean#L1536) · [第 22 条 · 义务](行为规范009.lean#L1001) · [第 24 条 · 义务](行为规范009.lean#L1005) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1820) · [第 26 条 · 禁止行为](条文补录004.lean#L475) · [第 28 条 · 义务](行为规范009.lean#L1009) · [第 29 条 · 义务](行为规范009.lean#L1013) · [第 30 条 · 义务](行为规范009.lean#L1017) · [第 31 条 · 义务](行为规范009.lean#L1021) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 34 条 · 义务](行为规范009.lean#L1025) · [第 35 条 · 义务](行为规范009.lean#L1029) · [第 37 条 · 条件义务](条文补录402.lean#L1549) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L1202) · [第 39 条 · 义务](行为规范009.lean#L1033) · [第 40 条 · 义务](行为规范009.lean#L1037) · [第 41 条 · 义务](行为规范009.lean#L1041) · [第 42 条 · 义务](行为规范009.lean#L1045) · [第 43 条 · 义务](行为规范009.lean#L1049) · [第 44 条 · 义务](行为规范009.lean#L1053) · [第 45 条 · 并列义务](条文补录402.lean#L1562) · [第 46 条 · 履职行为处分核对](条文补录3401.lean#L418) · [第 47 条 · 罚款上限](条文补录102.lean#L316) · [第 48 条 · 罚款区间](数值规则.lean#L1887) · [第 49 条 · 罚款上限](条文补录102.lean#L329) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L986) · [第 51 条 · 罚款区间](条文补录004.lean#L494) · [第 52 条 · 罚款区间](条文补录004.lean#L510) · [第 53 条 · 罚款区间](条文补录004.lean#L523) · [第 54 条 · 倍数罚款](条文补录102.lean#L340) · [第 55 条 · 责任转致核对](条文补录3301.lean#L362) |
| [河北省非物质文化遗产条例](原文/河北省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03) | 41 | [第 2 条 · 地域和事项](条文补录302.lean#L1329) · [第 5 条 · 义务](行为规范010.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L1526) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L747) · [第 8 条 · 义务](行为规范010.lean#L16) · [第 9 条 · 并列义务](条文补录402.lean#L1575) · [第 10 条 · 条件许可行为](条文补录901.lean#L1715) · [第 11 条 · 义务](行为规范010.lean#L20) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L1039) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L1216) · [第 14 条 · 数量下限](条文补录102.lean#L355) · [第 15 条 · 期限余量](数值规则.lean#L1900) · [第 17 条 · 义务](行为规范010.lean#L24) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L364) · [第 20 条 · 分项义务](条文补录302.lean#L1345) · [第 21 条 · 义务](行为规范010.lean#L28) · [第 22 条 · 义务](行为规范010.lean#L32) · [第 23 条 · 义务](行为规范010.lean#L36) · [第 24 条 · 县级以上职责](条文补录702.lean#L1691) · [第 25 条 · 义务](行为规范010.lean#L40) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 27 条 · 义务](行为规范010.lean#L44) · [第 28 条 · 义务](行为规范010.lean#L48) · [第 29 条 · 义务](行为规范010.lean#L52) · [第 30 条 · 会同分工核对](条文补录4401.lean#L108) · [第 31 条 · 公示公开要求](条文补录2401.lean#L479) · [第 32 条 · 清单义务适用](条文补录2001.lean#L699) · [第 33 条 · 分项义务](条文补录302.lean#L1365) · [第 34 条 · 直接禁止行为](条文补录1302.lean#L13) · [第 35 条 · 并列行为核对](条文补录2301.lean#L1146) · [第 36 条 · 义务](行为规范010.lean#L56) · [第 37 条 · 县级以上职责](条文补录702.lean#L1704) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L432) |
| [河北省预算审查监督条例](原文/河北省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a) | 54 | [第 3 条 · 原则适用核对](条文补录3801.lean#L474) · [第 6 条 · 义务](行为规范010.lean#L63) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1169) · [第 8 条 · 义务](行为规范010.lean#L67) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 12 条 · 期限余量](数值规则.lean#L1913) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L487) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L504) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L521) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L538) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L555) · [第 19 条 · 分项义务](条文补录302.lean#L1385) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L1052) · [第 22 条 · 分项义务](条文补录302.lean#L1405) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L572) · [第 24 条 · 义务](行为规范010.lean#L71) · [第 25 条 · 许可条件与依据](条文补录2101.lean#L1065) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L1216) · [第 27 条 · 义务](行为规范010.lean#L75) · [第 30 条 · 义务](行为规范010.lean#L79) · [第 31 条 · 分项义务](条文补录302.lean#L1426) · [第 32 条 · 列举前两项归类核对](条文补录6101.lean#L589) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L655) · [第 34 条 · 义务](行为规范010.lean#L83) · [第 35 条 · 分项义务](条文补录302.lean#L1446) · [第 36 条 · 列举前两项归类核对](条文补录6101.lean#L606) · [第 38 条 · 义务](行为规范010.lean#L87) · [第 39 条 · 义务](行为规范010.lean#L91) · [第 40 条 · 义务](行为规范010.lean#L95) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L1340) · [第 42 条 · 义务](行为规范010.lean#L99) · [第 43 条 · 条件下的两项义务](条文补录602.lean#L1353) · [第 46 条 · 条件许可行为](条文补录901.lean#L1728) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L1002) · [第 48 条 · 义务](行为规范010.lean#L103) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L977) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L390) · [第 51 条 · 法律法规转致](条文补录1002.lean#L403) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 54 条 · 施行日](条文补录004.lean#L537) |
| [河北省预防未成年人犯罪条例](原文/河北省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4) | 64 | [第 2 条 · 地域和事项](条文补录302.lean#L1464) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L670) · [第 4 条 · 两项禁止](条文补录602.lean#L1366) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L1182) · [第 10 条 · 县级以上职责](条文补录702.lean#L1717) · [第 11 条 · 立即办理](条文补录1202.lean#L507) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L805) · [第 14 条 · 义务](行为规范010.lean#L110) · [第 15 条 · 义务](行为规范010.lean#L114) · [第 18 条 · 条件义务](条文补录402.lean#L1588) · [第 19 条 · 任一情形](条文补录004.lean#L550) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 21 条 · 义务](行为规范010.lean#L118) · [第 22 条 · 义务](行为规范010.lean#L122) · [第 23 条 · 及时办理](条文补录1202.lean#L520) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L818) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L1650) · [第 27 条 · 条件许可行为](条文补录901.lean#L1741) · [第 28 条 · 分句条件义务](条文补录602.lean#L1379) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L1040) · [第 30 条 · 分句条件义务](条文补录602.lean#L1392) · [第 31 条 · 分句条件义务](条文补录602.lean#L1405) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L975) · [第 33 条 · 分句条件义务](条文补录602.lean#L1418) · [第 34 条 · 周期办理](条文补录1202.lean#L533) · [第 36 条 · 条件义务](条文补录402.lean#L1601) · [第 37 条 · 条件义务](条文补录402.lean#L1614) · [第 39 条 · 立即办理](条文补录1202.lean#L546) · [第 40 条 · 义务与禁止](条文补录602.lean#L1431) · [第 41 条 · 任一情形](条文补录004.lean#L570) · [第 43 条 · 义务](行为规范010.lean#L126) · [第 44 条 · 义务](行为规范010.lean#L130) · [第 45 条 · 义务](行为规范010.lean#L134) · [第 47 条 · 义务](行为规范010.lean#L138) · [第 50 条 · 分句条件义务](条文补录602.lean#L1444) · [第 54 条 · 义务](行为规范010.lean#L142) · [第 55 条 · 任一情形](条文补录004.lean#L588) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L446) · [第 63 条 · 责任转致核对](条文补录3301.lean#L376) · [第 64 条 · 施行日](条文补录004.lean#L607) |
| [河北省风景名胜区条例](原文/河北省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc) | 42 | [第 2 条 · 地域和事项](条文补录302.lean#L1480) · [第 3 条 · 义务](行为规范010.lean#L149) · [第 4 条 · 县级以上职责](条文补录702.lean#L1730) · [第 5 条 · 义务](行为规范010.lean#L153) · [第 6 条 · 义务](行为规范010.lean#L157) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 9 条 · 及时办理](条文补录1202.lean#L559) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L1018) · [第 11 条 · 规划方案核对](条文补录1401.lean#L1430) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1443) · [第 15 条 · 规划方案核对](条文补录1401.lean#L1456) · [第 16 条 · 义务](行为规范010.lean#L161) · [第 17 条 · 义务](行为规范010.lean#L165) · [第 18 条 · 义务](行为规范010.lean#L169) · [第 20 条 · 分句条件义务](条文补录602.lean#L1457) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L844) · [第 22 条 · 明示途径核对](条文补录2701.lean#L922) · [第 23 条 · 义务](行为规范010.lean#L173) · [第 24 条 · 阶段禁止](条文补录501.lean#L1601) · [第 25 条 · 决定审批主体](条文补录2201.lean#L1143) · [第 26 条 · 协调关系核对](条文补录2701.lean#L935) · [第 27 条 · 义务](行为规范010.lean#L177) · [第 28 条 · 义务](行为规范010.lean#L181) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L988) · [第 30 条 · 义务](行为规范010.lean#L185) · [第 31 条 · 直接禁止行为](条文补录1302.lean#L26) · [第 33 条 · 规定要求核对](条文补录1401.lean#L1469) · [第 34 条 · 列举行为处分核对](条文补录3401.lean#L460) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L991) · [第 36 条 · 罚款区间](数值规则.lean#L1927) · [第 37 条 · 罚款区间](条文补录004.lean#L620) · [第 38 条 · 罚款区间](条文补录004.lean#L637) · [第 40 条 · 罚款区间](条文补录004.lean#L651) |
| [河北省食品小作坊小餐饮小摊点管理条例](原文/河北省食品小作坊小餐饮小摊点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2) | 66 | [第 2 条 · 地域和事项](条文补录302.lean#L1496) · [第 3 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L1743) · [第 5 条 · 直接负责事项](条文补录801.lean#L1541) · [第 6 条 · 并列四项任务](条文补录1101.lean#L1430) · [第 7 条 · 义务](行为规范010.lean#L192) · [第 8 条 · 主体许可行为](条文补录901.lean#L1754) · [第 9 条 · 县级以上职责](条文补录702.lean#L1756) · [第 11 条 · 义务](行为规范010.lean#L196) · [第 12 条 · 分项义务](条文补录302.lean#L1512) · [第 15 条 · 普遍禁止](条文补录702.lean#L1769) · [第 16 条 · 条件义务](条文补录402.lean#L1627) · [第 17 条 · 公示公开要求](条文补录2401.lean#L492) · [第 18 条 · 数量下限](条文补录102.lean#L370) · [第 19 条 · 条件义务](条文补录402.lean#L1640) · [第 20 条 · 全部条件](条文补录004.lean#L666) · [第 21 条 · 清单义务适用](条文补录2001.lean#L713) · [第 22 条 · 阶段义务](条文补录501.lean#L1614) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1482) · [第 25 条 · 阶段义务](条文补录501.lean#L1627) · [第 26 条 · 全部条件](条文补录004.lean#L682) · [第 27 条 · 清单义务适用](条文补录2001.lean#L727) · [第 28 条 · 阶段义务](条文补录501.lean#L1640) · [第 31 条 · 分项义务](条文补录302.lean#L1537) · [第 32 条 · 乡镇和街道职责](条文补录702.lean#L1782) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L741) · [第 34 条 · 义务](行为规范010.lean#L200) · [第 35 条 · 义务](行为规范010.lean#L204) · [第 36 条 · 立即办理](条文补录1202.lean#L572) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L857) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 39 条 · 推动职责核对](条文补录2801.lean#L1053) · [第 40 条 · 分句条件义务](条文补录602.lean#L1470) · [第 41 条 · 义务](行为规范010.lean#L208) · [第 42 条 · 义务](行为规范010.lean#L212) · [第 43 条 · 义务](行为规范010.lean#L216) · [第 44 条 · 义务](行为规范010.lean#L220) · [第 45 条 · 义务](行为规范010.lean#L224) · [第 47 条 · 立即办理](条文补录1202.lean#L585) · [第 48 条 · 两项禁止](条文补录602.lean#L1483) · [第 49 条 · 可选申请及提议](条文补录3101.lean#L1230) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L1005) · [第 51 条 · 罚款区间](条文补录004.lean#L700) · [第 52 条 · 罚款区间](条文补录004.lean#L715) · [第 53 条 · 罚款区间](条文补录004.lean#L728) · [第 54 条 · 罚款区间](条文补录004.lean#L741) · [第 55 条 · 罚款区间](条文补录004.lean#L755) · [第 56 条 · 罚款区间](条文补录004.lean#L769) · [第 57 条 · 罚款区间](条文补录004.lean#L782) · [第 58 条 · 罚款上限](条文补录102.lean#L383) · [第 59 条 · 罚款区间](条文补录004.lean#L797) · [第 60 条 · 罚款区间](条文补录004.lean#L811) · [第 61 条 · 罚款区间](数值规则.lean#L1940) · [第 62 条 · 罚款区间](条文补录004.lean#L824) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L1034) · [第 66 条 · 施行日](条文补录004.lean#L837) |
| [河北省食盐加碘消除碘缺乏危害监督管理条例](原文/河北省食盐加碘消除碘缺乏危害监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7) | 27 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 5 条 · 义务](行为规范002.lean#L818) · [第 6 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L252) · [第 7 条 · 事前手续条件分支](条文补录3501.lean#L69) · [第 8 条 · 标准规范核对](条文补录1401.lean#L1495) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L685) · [第 11 条 · 直接禁止行为](条文补录1302.lean#L39) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L138) · [第 14 条 · 周期办理](条文补录1202.lean#L598) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1496) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L1230) · [第 18 条 · 责令事项核对](条文补录2601.lean#L390) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L1050) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L1066) · [第 22 条 · 刑事责任分支](条文补录1002.lean#L416) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L1082) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L1098) |
| [河北省餐饮服务从业人员佩戴口罩规定](原文/河北省餐饮服务从业人员佩戴口罩规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0) | 9 | [第 1 条 · 地域和事项](条文补录302.lean#L1555) · [第 4 条 · 并列行为核对](条文补录2301.lean#L1160) · [第 5 条 · 义务](行为规范010.lean#L231) · [第 6 条 · 条件权利行使](条文补录901.lean#L1767) · [第 7 条 · 罚款区间](数值规则.lean#L1953) |
| [河北雄安新区条例](原文/河北雄安新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155) | 80 | [第 3 条 · 义务](行为规范010.lean#L238) · [第 4 条 · 义务](行为规范010.lean#L242) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1234) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L762) · [第 8 条 · 义务](行为规范010.lean#L246) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [第 10 条 · 条件许可行为](条文补录901.lean#L1780) · [第 12 条 · 义务](行为规范010.lean#L250) · [第 13 条 · 并列义务](条文补录402.lean#L1653) · [第 14 条 · 义务](行为规范010.lean#L254) · [第 15 条 · 义务](行为规范010.lean#L258) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L1066) · [第 19 条 · 办理程度核对](条文补录2501.lean#L1001) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L1247) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 23 条 · 义务](行为规范010.lean#L262) · [第 24 条 · 推动职责核对](条文补录2801.lean#L1079) · [第 25 条 · 办理程度核对](条文补录2501.lean#L1014) · [第 26 条 · 办理程度核对](条文补录2501.lean#L1027) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L1040) · [第 33 条 · 推进职责核对](条文补录2801.lean#L1092) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1260) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 42 条 · 支持职责核对](条文补录2801.lean#L1105) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L1118) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1273) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L1299) · [第 54 条 · 并列行动分别核对](条文补录6001.lean#L700) · [第 57 条 · 推进职责核对](条文补录2801.lean#L1131) · [第 58 条 · 并列依据核对](条文补录2301.lean#L1174) · [第 59 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 61 条 · 义务](行为规范010.lean#L266) · [第 62 条 · 直接禁止行为](条文补录1302.lean#L52) · [第 63 条 · 加强工作力度核对](条文补录2801.lean#L1144) · [第 64 条 · 义务](行为规范010.lean#L270) · [第 65 条 · 义务](行为规范010.lean#L274) · [第 66 条 · 遵照依据核对](条文补录2701.lean#L948) · [第 67 条 · 义务](行为规范010.lean#L278) · [第 68 条 · 加强工作力度核对](条文补录2801.lean#L1157) · [第 69 条 · 加强工作力度核对](条文补录2801.lean#L1170) · [第 71 条 · 直接禁止行为](条文补录1302.lean#L65) · [第 72 条 · 加强工作力度核对](条文补录2801.lean#L1183) · [第 73 条 · 健全或完善事项](条文补录1601.lean#L1312) · [第 74 条 · 遵照依据核对](条文补录2701.lean#L961) · [第 75 条 · 加强工作力度核对](条文补录2801.lean#L1196) · [第 77 条 · 加强工作力度核对](条文补录2801.lean#L1209) · [第 78 条 · 并列两项任务](条文补录1101.lean#L1443) · [第 79 条 · 分句条件义务](条文补录602.lean#L1509) · [第 80 条 · 施行日](条文补录004.lean#L850) |
| [河北雄安新区轨道快线运营安全条例](原文/河北雄安新区轨道快线运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa) | 42 | [第 2 条 · 地域和事项](条文补录302.lean#L1574) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 5 条 · 直接负责事项](条文补录801.lean#L1556) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1325) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 10 条 · 配合职责核对](条文补录2801.lean#L1222) · [第 11 条 · 制定编制主体](条文补录2201.lean#L1169) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L1131) · [第 17 条 · 禁止行为](条文补录004.lean#L863) · [第 18 条 · 义务](行为规范010.lean#L285) · [第 19 条 · 义务](行为规范010.lean#L289) · [第 22 条 · 义务](行为规范010.lean#L293) · [第 23 条 · 条件义务](条文补录402.lean#L1666) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1508) · [第 25 条 · 义务](行为规范010.lean#L297) · [第 26 条 · 义务](行为规范010.lean#L301) · [第 28 条 · 分项禁止](条文补录302.lean#L1590) · [第 29 条 · 义务](行为规范010.lean#L305) · [第 30 条 · 及时办理](条文补录1202.lean#L611) · [第 31 条 · 条件义务](条文补录402.lean#L1679) · [第 32 条 · 及时办理](条文补录1202.lean#L624) · [第 33 条 · 义务](行为规范010.lean#L309) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L474) · [第 36 条 · 罚款区间](条文补录004.lean#L881) · [第 37 条 · 罚款区间](条文补录004.lean#L901) · [第 38 条 · 罚款区间](数值规则.lean#L1968) · [第 39 条 · 罚款上限](条文补录102.lean#L394) · [第 40 条 · 罚款上限](条文补录102.lean#L407) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L429) · [第 42 条 · 施行日](条文补录004.lean#L919) |
| [白洋淀生态环境治理和保护条例](原文/白洋淀生态环境治理和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5) | 100 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L488) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L1235) · [第 6 条 · 直接负责事项](条文补录801.lean#L1571) · [第 7 条 · 并列五项任务](条文补录1101.lean#L1469) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1338) · [第 9 条 · 义务](行为规范010.lean#L316) · [第 10 条 · 义务](行为规范010.lean#L320) · [第 11 条 · 义务](行为规范010.lean#L324) · [第 12 条 · 义务](行为规范010.lean#L328) · [第 13 条 · 义务](行为规范010.lean#L332) · [第 14 条 · 义务](行为规范010.lean#L336) · [第 15 条 · 义务](行为规范010.lean#L340) · [第 16 条 · 义务](行为规范010.lean#L344) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L1244) · [第 18 条 · 义务](行为规范010.lean#L348) · [第 19 条 · 办理程度核对](条文补录2501.lean#L1053) · [第 20 条 · 义务](行为规范010.lean#L352) · [第 21 条 · 义务](行为规范010.lean#L356) · [第 22 条 · 义务](行为规范010.lean#L360) · [第 23 条 · 办理程度核对](条文补录2501.lean#L1066) · [第 26 条 · 依指定依据办理](条文补录1202.lean#L637) · [第 27 条 · 办理程度核对](条文补录2501.lean#L1079) · [第 28 条 · 义务](行为规范010.lean#L364) · [第 29 条 · 义务](行为规范010.lean#L368) · [第 30 条 · 义务](行为规范010.lean#L372) · [第 31 条 · 义务](行为规范010.lean#L376) · [第 32 条 · 义务](行为规范010.lean#L380) · [第 33 条 · 义务](行为规范010.lean#L384) · [第 34 条 · 义务](行为规范010.lean#L388) · [第 35 条 · 义务](行为规范010.lean#L392) · [第 36 条 · 义务](行为规范010.lean#L396) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1351) · [第 39 条 · 义务](行为规范010.lean#L400) · [第 40 条 · 义务](行为规范010.lean#L404) · [第 41 条 · 义务](行为规范010.lean#L408) · [第 42 条 · 义务](行为规范010.lean#L412) · [第 43 条 · 义务](行为规范010.lean#L416) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 46 条 · 义务](行为规范010.lean#L420) · [第 47 条 · 义务](行为规范010.lean#L424) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 49 条 · 组织职责核对](条文补录2801.lean#L1248) · [第 50 条 · 义务](行为规范010.lean#L428) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 52 条 · 禁止行为](条文补录004.lean#L932) · [第 54 条 · 义务](行为规范010.lean#L432) · [第 57 条 · 义务](行为规范010.lean#L436) · [第 58 条 · 义务](行为规范010.lean#L440) · [第 59 条 · 义务](行为规范010.lean#L444) · [第 60 条 · 义务](行为规范010.lean#L448) · [第 61 条 · 义务](行为规范010.lean#L452) · [第 62 条 · 义务](行为规范010.lean#L456) · [第 63 条 · 义务](行为规范010.lean#L460) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 65 条 · 义务](行为规范010.lean#L464) · [第 66 条 · 义务](行为规范010.lean#L468) · [第 67 条 · 义务](行为规范010.lean#L472) · [第 68 条 · 义务](行为规范010.lean#L476) · [第 69 条 · 义务](行为规范010.lean#L480) · [第 70 条 · 义务](行为规范010.lean#L484) · [第 71 条 · 主体许可行为](条文补录901.lean#L1793) · [第 72 条 · 义务](行为规范010.lean#L488) · [第 73 条 · 义务](行为规范010.lean#L492) · [第 74 条 · 义务](行为规范010.lean#L496) · [第 75 条 · 行动合法性核对](条文补录2501.lean#L1092) · [第 76 条 · 义务](行为规范010.lean#L500) · [第 77 条 · 任一情形](条文补录004.lean#L951) · [第 78 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 79 条 · 义务](行为规范010.lean#L504) · [第 80 条 · 可选申请及提议](条文补录3101.lean#L1258) · [第 81 条 · 义务](行为规范010.lean#L508) · [第 82 条 · 履职行为处分核对](条文补录3401.lean#L488) · [第 83 条 · 罚款区间](条文补录004.lean#L972) · [第 85 条 · 罚款区间](条文补录004.lean#L987) · [第 86 条 · 罚款区间](条文补录004.lean#L1002) · [第 87 条 · 罚款区间](条文补录004.lean#L1015) · [第 88 条 · 罚款区间](条文补录004.lean#L1028) · [第 89 条 · 罚款区间](条文补录004.lean#L1041) · [第 91 条 · 罚款区间](条文补录004.lean#L1055) · [第 92 条 · 罚款区间](条文补录004.lean#L1068) · [第 93 条 · 倍数罚款](条文补录102.lean#L418) · [第 94 条 · 罚款区间](条文补录004.lean#L1081) · [第 95 条 · 罚款区间](数值规则.lean#L1981) · [第 96 条 · 罚款区间](条文补录004.lean#L1094) · [第 97 条 · 罚款区间](条文补录004.lean#L1108) · [第 100 条 · 施行日](条文补录004.lean#L1121) |
| [衡水湖保护和治理条例](原文/衡水湖保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41) | 67 | [第 4 条 · 直接负责事项](条文补录801.lean#L1586) · [第 5 条 · 分项义务](条文补录302.lean#L1619) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 10 条 · 办理程度核对](条文补录2501.lean#L1105) · [第 11 条 · 义务与禁止](条文补录602.lean#L1522) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L1653) · [第 15 条 · 依指定依据办理](条文补录1202.lean#L650) · [第 16 条 · 义务](行为规范010.lean#L515) · [第 17 条 · 义务](行为规范010.lean#L519) · [第 18 条 · 义务](行为规范010.lean#L523) · [第 19 条 · 办理程度核对](条文补录2501.lean#L1118) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1508) · [第 21 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 22 条 · 义务](行为规范010.lean#L527) · [第 23 条 · 直接禁止行为](条文补录1302.lean#L78) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L1147) · [第 25 条 · 义务](行为规范010.lean#L531) · [第 26 条 · 义务](行为规范010.lean#L535) · [第 28 条 · 义务](行为规范010.lean#L539) · [第 29 条 · 义务](行为规范010.lean#L543) · [第 30 条 · 义务](行为规范010.lean#L547) · [第 33 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 35 条 · 并列四项任务](条文补录1101.lean#L1534) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L1692) · [第 38 条 · 直接禁止行为](条文补录1302.lean#L91) · [第 39 条 · 加强工作](条文补录1701.lean#L545) · [第 40 条 · 义务](行为规范010.lean#L551) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L1131) · [第 42 条 · 义务](行为规范010.lean#L555) · [第 43 条 · 义务](行为规范010.lean#L559) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 47 条 · 分句条件义务](条文补录602.lean#L1535) · [第 49 条 · 义务](行为规范010.lean#L563) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L1377) · [第 52 条 · 并列义务](条文补录402.lean#L1692) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L442) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L1019) · [第 55 条 · 责令事项核对](条文补录2601.lean#L404) · [第 60 条 · 罚款区间](条文补录004.lean#L1134) · [第 61 条 · 罚款区间](条文补录004.lean#L1148) · [第 62 条 · 罚款区间](条文补录004.lean#L1162) · [第 64 条 · 罚款区间](条文补录004.lean#L1175) · [第 66 条 · 罚款区间](数值规则.lean#L1994) |
| [河北省乡镇和街道综合行政执法条例](原文/河北省乡镇和街道综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906e6b5ea5b65) | 待核 | — |
| [河北省人民代表大会常务委员会关于加强人民法院执行工作的决议](原文/河北省人民代表大会常务委员会关于加强人民法院执行工作的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a72b41ac0889) | 待核 | — |
| [河北省人民代表大会常务委员会关于加强滦河流域水资源保护和管理的决定](原文/河北省人民代表大会常务委员会关于加强滦河流域水资源保护和管理的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2245533f79) | 待核 | — |
| [河北省人民代表大会常务委员会关于推进京津冀协同创新共同体建设的决定](原文/河北省人民代表大会常务委员会关于推进京津冀协同创新共同体建设的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca43549196e59) | 待核 | — |
| [河北省人民代表大会常务委员会关于河北省资源税适用税率、计征方式及免征减征办法的决定](原文/河北省人民代表大会常务委员会关于河北省资源税适用税率、计征方式及免征减征办法的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817467025c017467a8dfb801f2) | 待核 | — |
| [河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安新区分院人事任免暂行办法](原文/河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安新区分院人事任免暂行办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168834ed0b1197d) | 待核 | — |
| [河北省人民代表大会常务委员会关于省重大发展战略法制化的决定](原文/河北省人民代表大会常务委员会关于省重大发展战略法制化的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818917b594b) | 待核 | — |
| [河北省人民代表大会常务委员会关于确定廊坊等四个设区的市行使地方立法权的决定](原文/河北省人民代表大会常务委员会关于确定廊坊等四个设区的市行使地方立法权的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280557cf46f5) | 待核 | — |
| [河北省人民代表大会常务委员会关于确定张家口等第二批设区的市开始行使地方立法权的决定](原文/河北省人民代表大会常务委员会关于确定张家口等第二批设区的市开始行使地方立法权的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b411f5c5e) | 待核 | — |
| [河北省人民代表大会常务委员会关于落实纾困惠企政策、保护和激发市场主体活力的决定](原文/河北省人民代表大会常务委员会关于落实纾困惠企政策、保护和激发市场主体活力的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175b64fbf39748a) | 待核 | — |
| [河北省人民代表大会常务委员会关于贯彻实施《中华人民共和国行政处罚法》的决定](原文/河北省人民代表大会常务委员会关于贯彻实施《中华人民共和国行政处罚法》的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879519e369e) | 待核 | — |
| [河北省公路条例](原文/河北省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e054bd16c0d99) | 待核 | — |
