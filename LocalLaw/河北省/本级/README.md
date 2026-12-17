# 河北省地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 225 件**　共归档 225 件，其中 12 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 10,516 / 10,516 个可计条号，其中 10,306 条涉及具体规则，另有 210 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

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

### [河北省在职职工教育条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5)

国家库快照版本 4028abcc6127779301612804298045c5。

> 第十三条　从事职工教育的教师和管理人员应当热爱职工教育事业，具备相应的任职条件。
> 职工教育的专职教师享受与普通学校教师或者本单位专业技术人员相同的待遇。

[第 13 条 · 第二款专职教师待遇 · 查看 Lean 形式化](河北省在职职工教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款专职教师待遇。职工教育专职教师的待遇应达到普通学校教师或者本单位专业技术人员的同等待遇 -/
def teacherParitySatisfied (fullTime matchesSchool matchesProfessional : Bool) : Bool :=
  !fullTime || matchesSchool || matchesProfessional

theorem professionalParityOfNoSchoolParity (matchesProfessional : Bool)
    (h : teacherParitySatisfied true false matchesProfessional = true) :
    matchesProfessional = true := by
  simpa [teacherParitySatisfied] using h

example : teacherParitySatisfied true false true = true := by decide
example : teacherParitySatisfied true false false = false := by decide
```

</details>

> 第十五条　违反本条例第七条第（二）、（三）、（五）、（六）项规定的，由县级以上人民政府教育行政部门会同有关部门责令改正；拒不改正的，按照管理权限对用人单位负责人和直接责任人员给予行政处分。

[第 15 条 · 列举违规行为的处分条件 · 查看 Lean 形式化](河北省在职职工教育条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举违规行为的处分条件。第七条第二、第三、第五或第六项违规且经责令后拒不改正的，进入按管理权限行政处分的情形 -/
def disciplineTriggered (violatedItem : Nat) (refusedCorrection : Bool) : Bool :=
  ([2, 3, 5, 6].contains violatedItem) && refusedCorrection

theorem noDisciplineWithoutRefusal (violatedItem : Nat) :
    disciplineTriggered violatedItem false = false := by
  simp [disciplineTriggered]

example : disciplineTriggered 6 true = true := by decide
example : disciplineTriggered 4 true = false := by decide
```

</details>

### [河北省地下水管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第十八条　省人民政府水行政主管部门对地下水取用水总量或者地下水水位接近控制指标的行政区域，应当限制审批建设项目新增取用地下水；对地下水取用水总量或者地下水水位已经达到或者超过控制指标的行政区域，应当暂停审批建设项目新增取用地下水。

[第 18 条 · 建设项目新增取用地下水审批 · 查看 Lean 形式化](河北省地下水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目新增取用地下水审批。分别判断取用总量或水位是否接近、是否已达到或超过各自的控制指标。 -/
inductive IndicatorState where
  | below | near | atOrAbove
  deriving DecidableEq

def restrictApproval (volume level : IndicatorState) : Bool :=
  decide (volume = .near ∨ level = .near)

def suspendApproval (volume level : IndicatorState) : Bool :=
  decide (volume = .atOrAbove ∨ level = .atOrAbove)

theorem atLimitTriggersSuspension (volume level : IndicatorState)
    (h : volume = .atOrAbove ∨ level = .atOrAbove) :
    suspendApproval volume level = true := by
  simp [suspendApproval, h]

example : restrictApproval .below .near = true ∧
    suspendApproval .below .near = false := by decide
example : suspendApproval .atOrAbove .near = true ∧
    suspendApproval .below .below = false := by decide
```

</details>

> 第五十二条　本条例所称地下水源热泵系统，是指利用地表以下200米以内、温度低于25摄氏度的地下水作为低位热源，利用热泵技术，实现冷热量转移，为使用对象供热（冷）的系统。

[第 52 条 · 地下水源热泵系统的深度和水温条件 · 查看 Lean 形式化](河北省地下水管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水源热泵系统的深度和水温条件。以米和毫摄氏度输入已具备其他定义要件的系统，深度取地表以下正值，最大200米，水温严格低于25摄氏度。 -/
def groundwaterSourceThresholds (depthMeters : Nat) (tempMilliC : Int) : Bool :=
  decide (0 < depthMeters ∧ depthMeters ≤ 200 ∧ tempMilliC < 25000)

theorem atMaximumDepth (tempMilliC : Int) :
    groundwaterSourceThresholds 200 tempMilliC = true ↔ tempMilliC < 25000 := by
  simp [groundwaterSourceThresholds]

example : groundwaterSourceThresholds 200 24999 = true := by decide
example : groundwaterSourceThresholds 200 25000 = false ∧
    groundwaterSourceThresholds 201 24999 = false := by decide
```

</details>

### [河北省地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934)

索引公布日 2023-07-27，施行日 2023-08-01。

> 第三十条　列入省人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见并印发会议，但是有关的专门委员会在常务委员会审议中对该法规案已经提出审议意见且没有新的意见的，可以不再提出审议意见。

[第 30 条 · 列入省人民代表大会会议议程的法规案 · 查看 Lean 形式化](河北省地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入省人民代表大会会议议程的法规案。专门委员会已在常委会审议中提出审议意见且没有新意见时，可以不再提出。 -/
def mayOmitRepeatOpinion (onAgenda alreadySubmitted hasNewOpinion : Bool) : Bool :=
  onAgenda && alreadySubmitted && !hasNewOpinion

theorem newOpinionPrecludesException (onAgenda alreadySubmitted : Bool) :
    mayOmitRepeatOpinion onAgenda alreadySubmitted true = false := by
  cases onAgenda <;> cases alreadySubmitted <;> decide

example : mayOmitRepeatOpinion true true false = true := by decide
example : mayOmitRepeatOpinion true false false = false := by decide
```

</details>

> 第五十五条　设区的市的地方性法规草案应当在提请本市人民代表大会会议或者常务委员会会议表决的三十日前，送省人民代表大会常务委员会法制工作委员会征求意见。
> 自治县的自治条例和单行条例草案应当在提请自治县人民代表大会会议表决的五十日前，送省人民代表大会常务委员会有关工作机构、省直相关单位征求意见。

[第 55 条 · 设区的市、自治县的规定草案送征求意见期限 · 查看 Lean 形式化](河北省地方立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区的市、自治县的规定草案送征求意见期限。设区的市的地方性法规草案应至少提前三十日送征求意见，自治县的自治条例和单行条例草案应至少提前五十日。 -/
inductive ConsultationDraft where
  | cityLocalRegulation
  | countyAutonomyOrSeparateRegulation

def meetsConsultationDeadline (draft : ConsultationDraft) (daysBeforeVote : Nat) : Bool :=
  match draft with
  | .cityLocalRegulation => decide (30 ≤ daysBeforeVote)
  | .countyAutonomyOrSeparateRegulation => decide (50 ≤ daysBeforeVote)

theorem cityDraftMeetsThirtyDayBoundary :
    meetsConsultationDeadline .cityLocalRegulation 30 = true := by decide

example : meetsConsultationDeadline .countyAutonomyOrSeparateRegulation 50 = true := by decide
example : meetsConsultationDeadline .countyAutonomyOrSeparateRegulation 49 = false := by decide
example : meetsConsultationDeadline .cityLocalRegulation 29 = false := by decide
```

</details>

### [河北省地方金融监督管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190)

索引公布日 2017-12-01，施行日 2018-05-01。

> 第十九条　各类交易场所发生注册资本变更、合并、分立、股权变更以及业务范围变更等重大事项，应当按照设立审批流程办理相关变更手续。
> 小额贷款公司等其他地方金融组织发生前款规定重大事项和高级管理人员任职、营业场所变更等重大事项，应当向批准的地方金融监管机构备案。

[第 19 条 · 重大事项变更手续 · 查看 Lean 形式化](河北省地方金融监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项变更手续。将共有重大事项与其他地方金融组织的高管任职、营业场所变更区分 -/
inductive MajorChange where
  | common
  | seniorAppointment
  | businessLocation

inductive ChangeProcedure where
  | establishmentApprovalProcess
  | fileWithApprovingRegulator
  deriving DecidableEq

def requiredChangeProcedure (tradingVenue : Bool) (change : MajorChange) :
    Option ChangeProcedure :=
  match tradingVenue, change with
  | true, .common => some .establishmentApprovalProcess
  | true, _ => none
  | false, _ => some .fileWithApprovingRegulator

theorem otherOfficeChangeNeedsFiling :
    requiredChangeProcedure false .businessLocation = some .fileWithApprovingRegulator := rfl

example : requiredChangeProcedure true .common = some .establishmentApprovalProcess := rfl
example : requiredChangeProcedure false .seniorAppointment ≠ some .establishmentApprovalProcess := by
  decide
```

</details>

> 第二十一条　地方资产管理公司在本省行政区域内开展对金融企业的不良资产批量收购、处置业务，应当符合国务院银行业监管机构规定的条件，经省地方金融监管机构进行资格审查后报国务院银行业监管机构备案。

[第 21 条 · 不良资产批量收购和处置的备案顺序 · 查看 Lean 形式化](河北省地方金融监督管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不良资产批量收购和处置的备案顺序。就本省地方资产管理公司从事本条所列业务，核对国家规定条件并要求省级资格审查在向国务院银行业监管机构备案之前 -/
def meetsBulkAssetProcedure (nationalConditionsMet : Bool) (review filing : Nat) : Prop :=
  nationalConditionsMet = true ∧ review < filing

theorem filingRequiresPriorReview (nationalConditionsMet : Bool) (review filing : Nat)
    (completed : meetsBulkAssetProcedure nationalConditionsMet review filing) : review < filing :=
  completed.2

example : meetsBulkAssetProcedure true 1 2 := by
  unfold meetsBulkAssetProcedure
  decide

example : ¬ meetsBulkAssetProcedure true 2 2 := by
  unfold meetsBulkAssetProcedure
  decide
```

</details>

### [河北省地方铁路条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7)

国家库快照版本 4028abcc612777930161286835b826e7。

> 第十条　地方铁路发展规划建设用地应当纳入土地利用总体规划。在城市规划区域内，地方铁路的线路、车站、枢纽以及相关设施的规划，应当纳入所在城市发展的总体规划。

[第 10 条 · 建设用地和城市规划区域内的设施规划 · 查看 Lean 形式化](河北省地方铁路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地和城市规划区域内的设施规划。建设用地纳入土地利用总体规划，城市规划区域内还须将线路、车站、枢纽及相关设施规划纳入城市发展总体规划 -/
def planningRequirementsMet (landIncluded inUrbanPlanningArea facilitiesIncluded : Bool) : Bool :=
  landIncluded && (!inUrbanPlanningArea || facilitiesIncluded)

theorem missingUrbanPlanFailsEvenWithLandPlan (landIncluded : Bool) :
    planningRequirementsMet landIncluded true false = false := by
  cases landIncluded <;> rfl

example : planningRequirementsMet true true true = true := rfl
example : planningRequirementsMet true true false = false := rfl
example : planningRequirementsMet true false false = true := rfl
example : planningRequirementsMet false false true = false := rfl
```

</details>

> 第四十一条　违反本条例第十九条规定，地方铁路建设项目未经验收或者验收不合格交付使用的，由省铁路管理机构责令停止使用，处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。

[第 41 条 · 违反第十九条交付使用时的工程合同价款罚款幅度 · 查看 Lean 形式化](河北省地方铁路条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十九条交付使用时的工程合同价款罚款幅度。未经验收或验收不合格的项目交付使用时，按合同价款百分之二以上百分之四以下确定罚款幅度，两端均计入 -/
inductive ProjectAcceptance where
  | notInspected
  | failed
  | passed

def fineInArticle41Range (acceptance : ProjectAcceptance) (handedOver : Bool)
    (contractPrice fine : Nat) : Bool :=
  let acceptanceDefect := match acceptance with
    | .notInspected | .failed => true
    | .passed => false
  handedOver && acceptanceDefect &&
    decide (2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice)

theorem failedAcceptanceWithoutHandoverDoesNotTriggerFine (contractPrice fine : Nat) :
    fineInArticle41Range .failed false contractPrice fine = false := rfl

example : fineInArticle41Range .notInspected true 10000 200 = true := by decide
example : fineInArticle41Range .failed true 10000 400 = true := by decide
example : fineInArticle41Range .failed true 10000 401 = false := by decide
example : fineInArticle41Range .notInspected true 10000 199 = false := by decide
example : fineInArticle41Range .passed true 10000 300 = false := by decide
```

</details>

### [河北省地热资源管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3)

索引公布日 2006-09-28。

> 第三条　本条例所称地热资源，是指由地质作用形成，蕴藏在地壳内部或者溢出地表，达到国家规定的25℃以上温度，以水和岩石等为载体的热能资源。

[第 3 条 · 地热资源定义 · 查看 Lean 形式化](河北省地热资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地热资源定义。地质成因、赋存或溢出状态、温度及热能载体共同限定定义范围。 -/
def geothermalResource
    (geologicalOrigin inCrust emergesAtSurface heatCarrier : Bool)
    (temperatureC : Int) : Bool :=
  geologicalOrigin && (inCrust || emergesAtSurface) && heatCarrier &&
    decide (25 ≤ temperatureC)

theorem qualifies_at_or_above_threshold (t : Int) (h : 25 ≤ t) :
    geothermalResource true true false true t = true := by
  simp [geothermalResource, h]

example : geothermalResource true false true true 25 = true := by decide
example : geothermalResource true true false true 24 = false := by decide
example : geothermalResource true false false true 40 = false := by decide
```

</details>

> 第八条　勘查地热资源，勘查单位应当根据地热田的埋藏条件、资源特点及热储层特征，依照国家《地热资源勘查规范》，合理确定勘查阶段，组织施工，编写地质勘查报告，并按规定汇交勘查成果资料，进行矿产资源储量登记。

[第 8 条 · 地热勘查单位履行所列工作 · 查看 Lean 形式化](河北省地热资源管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地热勘查单位履行所列工作。依规范确定阶段、组织施工、编写报告，并按规定汇交成果资料、登记储量。 -/
def explorationWorkComplete
    (stageDetermined constructionOrganized reportWritten
      resultsSubmitted reservesRegistered : Bool) : Bool :=
  stageDetermined && constructionOrganized && reportWritten &&
    resultsSubmitted && reservesRegistered

theorem missing_registration_prevents_completion (s c r d : Bool) :
    explorationWorkComplete s c r d false = false := by
  simp [explorationWorkComplete]

example : explorationWorkComplete true true true true true = true := by decide
example : explorationWorkComplete true true true false true = false := by decide
```

</details>

### [河北省地质勘查管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8)

国家库快照版本 4028abcc6127779301612873b2be31a8。

> 第十六条　探矿权实行有偿取得制度。
> 探矿权使用费以勘查年度计算，第一个勘查年度至第三个勘查年度，每平方公里每年缴纳一百元；从第四个勘查年度起每平方公里每年增加一百元，但是最高不得超过每平方公里每年五百元。探矿权使用费可以逐年缴纳，也可以一次缴纳。

[第 16 条 · 使用费年度单位费率 · 查看 Lean 形式化](河北省地质勘查管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用费年度单位费率。按正数勘查年度计算前三年固定费率及第四年起逐年递增的每平方公里费率，单位为元 -/
def annualRatePerSquareKilometer (year : Nat) : Nat :=
  min 500 (100 + 100 * (year - 3))

theorem annualRateCappedFromYearSeven (year : Nat) (h : 7 ≤ year) :
    annualRatePerSquareKilometer year = 500 := by
  unfold annualRatePerSquareKilometer
  apply Nat.min_eq_left
  omega

example : annualRatePerSquareKilometer 3 = 100 := by decide
example : annualRatePerSquareKilometer 4 = 200 := by decide
example : annualRatePerSquareKilometer 6 ≠ 500 := by decide
example : annualRatePerSquareKilometer 8 = 500 := by decide
```

</details>

> 第二十条　在国家和本省鼓励勘查的区域勘查或者勘查国家和本省鼓励勘查的矿种的，经探矿权人申请，登记管理机关审查批准，可以减缴、免缴探矿权使用费和探矿权价款。

[第 20 条 · 减免的明示条件 · 查看 Lean 形式化](河北省地质勘查管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 减免的明示条件。在鼓励区域勘查与勘查鼓励矿种可择一，另须由探矿权人申请并经登记管理机关审查批准 -/
def reductionOrWaiverAllowed (encouragedArea encouragedMineral holderApplied approved : Bool) : Bool :=
  (encouragedArea || encouragedMineral) && holderApplied && approved

theorem bothEncouragementGroundsInsufficientWithoutApproval (holderApplied : Bool) :
    reductionOrWaiverAllowed true true holderApplied false = false := by
  simp [reductionOrWaiverAllowed]

example : reductionOrWaiverAllowed false true true true = true := by decide
example : reductionOrWaiverAllowed true false true true = true := by decide
example : reductionOrWaiverAllowed true true false true = false := by decide
```

</details>

### [河北省地震安全性评价管理条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b)

索引公布日 2023-05-30，施行日 2023-05-30。

> 第五条　下列建设工程必须进行地震安全性评价：
> （一）国家重大建设工程；
> （二）受地震破坏后可能引发水灾、火灾、爆炸、剧毒或者强腐蚀性物质大量泄露或者其他严重次生灾害的建设工程，包括水库大坝、堤防和贮油、贮气、贮存易燃易爆、剧毒或者强腐蚀性物质的设施以及其他可能发生严重次生灾害的建设工程；
> （三）受地震破坏后可能引发放射性污染的核电站和核设施建设工程；
> （四）省人民政府认为有重大价值或者有重大影响的其他建设工程。
> 按照国家强制性标准应当进行地震安全性评价的建设工程或者区域，以及其他涉及人民生命财产安全的重要社会建筑工程，也必须进行地震安全性评价。
> 地震安全性评价工程范围的分类标准由省人民政府组织制定，并随着经济社会发展及时予以修订和公布。

[第 5 条 · 第一款第一项、第四项 · 查看 Lean 形式化](河北省地震安全性评价管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项、第四项。国家重大建设工程以及省人民政府认定具有重大价值或者重大影响的其他建设工程必须开展评价 -/
def evaluationTriggeredForMajorProject
    (nationalMajor provincialMajorValue provincialMajorImpact : Bool) : Bool :=
  nationalMajor || provincialMajorValue || provincialMajorImpact

theorem evaluationTriggeredByProvincialImpact (nationalMajor provincialMajorValue : Bool)
    (recognized : Bool) (h : recognized = true) :
    evaluationTriggeredForMajorProject nationalMajor provincialMajorValue recognized = true := by
  simp [evaluationTriggeredForMajorProject, h]

example : evaluationTriggeredForMajorProject true false false = true := by decide
example : evaluationTriggeredForMajorProject false false false = false := by decide
```

</details>

> 第六条　依法应当进行地震安全性评价的建设工程按照国家标准确定地震安全性评价工作级别。

[第 6 条 · 建设工程的评价工作级别 · 查看 Lean 形式化](河北省地震安全性评价管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程的评价工作级别。依法应当进行评价的建设工程，评价工作级别按照国家标准确定 -/
def compliesWithEvaluationLevel {Level : Type} [DecidableEq Level]
    (evaluationRequired : Bool) (assigned nationalStandard : Level) : Bool :=
  !evaluationRequired || decide (assigned = nationalStandard)

theorem evaluationLevelMismatch {Level : Type} [DecidableEq Level]
    (assigned nationalStandard : Level) (different : assigned ≠ nationalStandard) :
    compliesWithEvaluationLevel true assigned nationalStandard = false := by
  simp [compliesWithEvaluationLevel, different]

example : compliesWithEvaluationLevel true (2 : Nat) 2 = true := by decide
example : compliesWithEvaluationLevel true (2 : Nat) 3 = false := by decide
```

</details>

### [河北省城乡生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第二十条　电子商务、快递、外卖等行业应当提高包装绿色化、减量化水平，优先使用电子运单和可重复使用、易回收利用的环保包装材料，并积极回收利用包装物。电子商务企业应当使用包装规格、强度符合快递封装用品要求的包装材料，减少快递企业的二次包装。

[第 20 条 · 电子商务企业的包装材料 · 查看 Lean 形式化](河北省城乡生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子商务企业的包装材料。包装规格与强度均须符合快递封装用品要求 -/
def packagingFits (sizeFits strengthFits : Bool) : Bool :=
  sizeFits && strengthFits

theorem packagingFitsIff (sizeFits strengthFits : Bool) :
    packagingFits sizeFits strengthFits = true ↔
      sizeFits = true ∧ strengthFits = true := by
  cases sizeFits <;> cases strengthFits <;> decide

example : packagingFits true true = true := rfl
example : packagingFits true false = false := rfl
```

</details>

> 第三十二条　生活垃圾收集、运输单位应当对厨余垃圾实行定时收集、运输，对其他垃圾根据实际需求实行定期收集、运输，对可回收物、有害垃圾实行定期或者预约收集、运输。
> 建立非居民厨余垃圾排放登记台账和联单制度，实行收集、运输、处理联单管理，逐步实现电子联单信息化管理。

[第 32 条 · 生活垃圾收集和运输的安排 · 查看 Lean 形式化](河北省城乡生活垃圾分类管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾收集和运输的安排。厨余垃圾定时办理，其他垃圾按实际需求定期办理，可回收物和有害垃圾可以定期或预约办理 -/
inductive WasteKind where
  | food | other | recyclable | hazardous

inductive CollectionPlan where
  | scheduled | regular (basedOnDemand : Bool) | byAppointment

def collectionPlanAllowed : WasteKind → CollectionPlan → Bool
  | .food, .scheduled => true
  | .other, .regular basedOnDemand => basedOnDemand
  | .recyclable, .regular _ | .hazardous, .regular _ => true
  | .recyclable, .byAppointment | .hazardous, .byAppointment => true
  | _, _ => false

theorem appointmentAllowedIff (kind : WasteKind) :
    collectionPlanAllowed kind .byAppointment = true ↔
      kind = .recyclable ∨ kind = .hazardous := by
  cases kind <;> simp [collectionPlanAllowed]

example : collectionPlanAllowed .hazardous .byAppointment = true := rfl
example : collectionPlanAllowed .food .byAppointment = false := rfl
example : collectionPlanAllowed .other (.regular false) = false := rfl
```

</details>

### [河北省城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd)

索引公布日 2016-05-25。

> 第二十八条　城乡规划组织编制机关应当及时公布经依法批准的城乡规划。但是，法律、行政法规规定不得公开的内容除外。
> 城乡规划组织编制机关可以采用设置展馆或者通过网站、报刊等媒体宣传和公示依法批准的城乡规划。

[第 28 条 · 依法批准规划的公布范围 · 查看 Lean 形式化](河北省城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准规划的公布范围。组织编制机关应及时公布依法批准的规划，但法律或行政法规禁止公开的内容除外。 -/
def planPublicationRequired (approved statuteBars regulationBars : Bool) : Bool :=
  approved && !(statuteBars || regulationBars)

theorem approvedPlanWithholdIfBarred (statuteBars regulationBars : Bool)
    (barred : statuteBars = true ∨ regulationBars = true) :
    planPublicationRequired true statuteBars regulationBars = false := by
  rcases barred with h | h
  · simp [planPublicationRequired, h]
  · simp [planPublicationRequired, h]

example : planPublicationRequired true false false = true := by decide
example : planPublicationRequired true false true = false := by decide
example : planPublicationRequired false false false = false := by decide
```

</details>

> 第六十五条　乡规划、村庄规划有下列情形之一的，组织编制机关应当组织修改：
> ```{=html}
> <!-- --
> ```
> 1.  上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
> 2.  行政区划调整确实需要修改规划的；
> （三）其他法律、行政法规规定确实需要修改的。
> 修改乡规划、村庄规划，组织编制机关应当组织论证，依照本条例规定的审批程序报批。

[第 65 条 · 乡规划或村庄规划的修改事由 · 查看 Lean 形式化](河北省城乡规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡规划或村庄规划的修改事由。上级城乡规划变更且提出修改要求、行政区划调整确需修改、或者其他法定事由确需修改，均触发组织修改义务。 -/
def townshipOrVillageRevision (superiorChanged superiorRequested
    boundaryAdjustmentRequires otherLegalGroundRequires : Bool) : Bool :=
  (superiorChanged && superiorRequested) ||
    boundaryAdjustmentRequires || otherLegalGroundRequires

theorem superiorChangeAloneDoesNotTrigger :
    townshipOrVillageRevision true false false false = false := by decide

example : townshipOrVillageRevision true true false false = true := by decide
example : townshipOrVillageRevision false true false false = false := by decide
example : townshipOrVillageRevision false false true false = true := by decide
```

</details>

### [河北省城市地下管网条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648)

国家库快照版本 4028abcc6127779301612804a9974648。

> 第二十六条　城市地下管线工程施工过程中，因场地条件或者地下空间占用等原因，需要变动地下管线平面位置、标高和规格的，应当按照原审批程序办理变更手续后，方可组织施工。

[第 26 条 · 施工中的管线变动 · 查看 Lean 形式化](河北省城市地下管网条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工中的管线变动。有变动需要时，以按原审批程序办结手续为组织施工的必要条件。 -/
def changeProcedureCondition (needsChange completedOriginalProcedure : Bool) : Bool :=
  !needsChange || completedOriginalProcedure

theorem requiredChangeBlocksConstructionUntilApproved (completedOriginalProcedure : Bool)
    (h : changeProcedureCondition true completedOriginalProcedure = true) :
    completedOriginalProcedure = true := by
  simpa [changeProcedureCondition] using h

example : changeProcedureCondition true true = true := by decide
example : changeProcedureCondition true false = false := by decide
example : changeProcedureCondition false false = true := by decide
```

</details>

> 第四十七条　城市地下管线建设单位和权属单位，移交的地下管线工程档案应当真实、准确、完整。

[第 47 条 · 地下管线工程档案移交 · 查看 Lean 形式化](河北省城市地下管网条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下管线工程档案移交。工程档案须同时满足真实、准确和完整三项要求。 -/
def archiveMeetsHandoverRequirements (authentic accurate complete : Bool) : Bool :=
  authentic && accurate && complete

theorem completeArchiveRequiredEvenWhenAccurate (complete : Bool)
    (h : archiveMeetsHandoverRequirements true true complete = true) :
    complete = true := by
  simpa [archiveMeetsHandoverRequirements] using h

example : archiveMeetsHandoverRequirements true true true = true := by decide
example : archiveMeetsHandoverRequirements true true false = false := by decide
```

</details>

### [河北省城市市容和环境卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第二条　本省行政区域内县级以上人民政府所在地的城区城市市容和环境卫生管理活动，适用本条例。前款规定以外的建制镇的城区，经上一级人民政府决定，可以参照本条例执行。

[第 2 条 · 适用与参照适用 · 查看 Lean 形式化](河北省城市市容和环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用与参照适用。县级以上人民政府所在地的城区直接适用。其他建制镇城区经上一级人民政府决定，可以参照执行 -/
inductive SanitationApplication where
  | direct | byReference | outside
  deriving DecidableEq

def sanitationApplication (countySeatUrban otherTownUrban superiorDecision : Bool) :
    SanitationApplication :=
  if countySeatUrban then .direct
  else if otherTownUrban && superiorDecision then .byReference
  else .outside

theorem townReference_iff (seat town decision : Bool) :
    sanitationApplication seat town decision = .byReference ↔
      seat = false ∧ town = true ∧ decision = true := by
  cases seat <;> cases town <;> cases decision <;> decide

example : sanitationApplication false true true = .byReference := rfl
example : sanitationApplication false true false = .outside := rfl
example : sanitationApplication true true true = .direct := rfl
```

</details>

> 第十四条　城市道路及其他公共场所设置的交通、通讯、邮政、电力、互联网、有线电视、市政公用、环境卫生等设施，应当保持安全、整洁、完好，并与周围景观相协调，出现破旧、污损、丢失的，维护管理单位应当及时修复、更换或者补设。

[第 14 条 · 公共场所设施出现缺损时的处置 · 查看 Lean 形式化](河北省城市市容和环境卫生条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所设施出现缺损时的处置。设施出现破旧、污损或丢失时，维护管理单位应及时修复、更换或补设 -/
def facilityRemedy (worn defaced lost timelyRepair timelyReplace timelyReinstall : Bool) :
    Bool :=
  !(worn || defaced || lost) || timelyRepair || timelyReplace || timelyReinstall

theorem facilityRemedy_missing (worn defaced lost : Bool)
    (defect : worn = true ∨ defaced = true ∨ lost = true) :
    facilityRemedy worn defaced lost false false false = false := by
  rcases defect with h | h | h
  · simp [facilityRemedy, h]
  · simp [facilityRemedy, h]
  · simp [facilityRemedy, h]

example : facilityRemedy false false true false false true = true := rfl
example : facilityRemedy false true false false false false = false := rfl
```

</details>

### [河北省基本农田保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6)

国家库快照版本 4028abcc6127779301612877f96d35e6。

> 第六条　全省划定的基本农田应当占耕地总面积的百分之八十以上。各级人民政府土地利用总体规划所确定的基本农田面积，不得低于上一级人民政府土地利用总体规划所确定的控制指标。

[第 6 条 · 省级划定面积比例和各级规划面积下限 · 查看 Lean 形式化](河北省基本农田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级划定面积比例和各级规划面积下限。省级划定面积至少为全省耕地总面积的百分之八十，各级规划面积不得低于其上一级规划控制指标 -/
def AreaRequirements (designated total planned quota : Nat) : Prop :=
  5 * designated ≥ 4 * total ∧ planned ≥ quota

theorem areaRequirementAtExactShare (designated total planned quota : Nat)
    (h : 5 * designated = 4 * total) :
    AreaRequirements designated total planned quota ↔ planned ≥ quota := by
  constructor
  · exact And.right
  · intro hQuota
    exact ⟨Nat.le_of_eq h.symm, hQuota⟩

example : AreaRequirements 80 100 24 24 := by unfold AreaRequirements; decide
example : ¬ AreaRequirements 79 100 25 24 := by unfold AreaRequirements; decide
example : ¬ AreaRequirements 80 100 23 24 := by unfold AreaRequirements; decide
```

</details>

> 第八条　下列耕地不得划入基本农田保护区：
> （一）土地利用总体规划确定的城市、集镇和村庄建设用地范围内的耕地；
> （二）因保护和改善生态环境需要退耕还林、还草、还湖的耕地。
> 因保护和改善生态环境已经退耕还林、还草、还湖的耕地，不再计入耕地面积。

[第 8 条 · 不得划入保护区的两类耕地及退耕后的面积统计 · 查看 Lean 形式化](河北省基本农田保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不得划入保护区的两类耕地及退耕后的面积统计。规划确定的城乡建设用地范围内耕地或因生态保护改善需要退耕的耕地不得划入。已经按该目的退耕还林、还草、还湖的土地不再计入耕地面积 -/
def designationBarred (inPlannedSettlementConstruction needsEcologicalConversion : Bool) : Bool :=
  inPlannedSettlementConstruction || needsEcologicalConversion

def includedInCultivatedArea (completedEcologicalConversion : Bool) : Bool :=
  !completedEcologicalConversion

theorem completedEcologicalConversionExcludesArea (construction needed completed : Bool)
    (h : completed = true) :
    designationBarred construction needed = false →
      includedInCultivatedArea completed = false := by
  simp [includedInCultivatedArea, h]

example : designationBarred true false = true := by decide
example : designationBarred false true = true := by decide
example : designationBarred false false = false := by decide
example : includedInCultivatedArea true = false := by decide
```

</details>

### [河北省多元化解纠纷条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第五十条　对仲裁机构制作的发生法律效力的调解书、裁决书，公证机构出具的有强制执行力的公证债权文书，人民法院确认有效的调解协议，一方当事人逾期不履行的，对方当事人可以依法向有管辖权的人民法院申请执行。

[第 50 条 · 逾期不履行时申请执行 · 查看 Lean 形式化](河北省多元化解纠纷条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不履行时申请执行。区分三类执行依据，并要求一方逾期不履行及所申请法院有管辖权 -/
inductive EnforcementBasis where
  | arbitralDocument (effective : Bool)
  | notarizedDebt (enforceable : Bool)
  | mediatedAgreement (confirmedByCourt : Bool)
  | other

def mayApplyToEnforce (basis : EnforcementBasis) (overdueNonperformance courtHasJurisdiction : Bool) : Bool :=
  let qualifyingBasis := match basis with
    | .arbitralDocument effective => effective
    | .notarizedDebt enforceable => enforceable
    | .mediatedAgreement confirmedByCourt => confirmedByCourt
    | .other => false
  qualifyingBasis && overdueNonperformance && courtHasJurisdiction

theorem mayApplyToEnforceNotarialDebt :
    mayApplyToEnforce (.notarizedDebt true) true true = true := rfl

example : mayApplyToEnforce (.arbitralDocument true) true true = true := rfl
example : mayApplyToEnforce (.mediatedAgreement true) true false = false := rfl
example : mayApplyToEnforce (.notarizedDebt false) true true = false := rfl
```

</details>

> 第六十五条　各类调解组织应当依法实行调解员回避制度。
> 有下列情形之一的，调解员应当自行回避。但是经当事人一致同意由其调解的除外：
> （一）是一方当事人或者其代理人近亲属的；
> （二）与调解事项有利害关系的；
> （三）其他可能影响公正调解的。
> 调解员有前款规定情形的，当事人有权要求其回避。当事人要求回避的，调解组织应当及时更换调解员。

[第 65 条 · 调解员自行回避 · 查看 Lean 形式化](河北省多元化解纠纷条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调解员自行回避。一方当事人或代理人的近亲属、与事项有利害关系或其他可能影响公正的情形触发自行回避，当事人一致同意的除外 -/
def mustRecuse (closeRelative interested otherFairnessConcern unanimousConsent : Bool) : Bool :=
  (closeRelative || interested || otherFairnessConcern) && !unanimousConsent

theorem unanimousConsentExceptsSelfRecusal (relative interest concern : Bool) :
    mustRecuse relative interest concern true = false := by
  simp [mustRecuse]

example : mustRecuse false true false false = true := rfl
example : mustRecuse true false false true = false := rfl
example : mustRecuse false false false false = false := rfl
```

</details>

### [河北省大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第十八条　鼓励和支持社会资本投入大气环境治理领域，推行大气污染第三方治理，提高治理专业化水平和治理效果。
> 排污单位承担大气污染治理的主体责任，可以委托具有相应资质的第三方，代其运营大气污染防治设施或者实施大气污染治理。接受委托的第三方，违反规定，对造成的大气污染等负有责任的，除依照有关法律法规的规定予以处罚外，还应当与造成大气污染的委托人承担连带责任。

[第 18 条 · 第二款第三方运营或治理的委托资格 · 查看 Lean 形式化](河北省大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第三方运营或治理的委托资格。排污单位可委托具有相应资质的第三方运营大气污染防治设施或实施大气污染治理。 -/
inductive EntrustedTask where
  | operateControlFacility | carryOutAirPollutionControl | other
  deriving DecidableEq

def authorizedEntrustment (polluter qualified : Bool) (task : EntrustedTask) : Prop :=
  polluter = true ∧ qualified = true ∧
    (task = .operateControlFacility ∨ task = .carryOutAirPollutionControl)

theorem entrustment_iff (polluter qualified : Bool) (task : EntrustedTask) :
    authorizedEntrustment polluter qualified task ↔
      (polluter = true ∧ qualified = true ∧ task = .operateControlFacility) ∨
      (polluter = true ∧ qualified = true ∧ task = .carryOutAirPollutionControl) := by
  constructor
  · rintro ⟨hp, hq, ht | ht⟩
    · exact Or.inl ⟨hp, hq, ht⟩
    · exact Or.inr ⟨hp, hq, ht⟩
  · rintro (⟨hp, hq, ht⟩ | ⟨hp, hq, ht⟩)
    · exact ⟨hp, hq, Or.inl ht⟩
    · exact ⟨hp, hq, Or.inr ht⟩

example : authorizedEntrustment true true .carryOutAirPollutionControl := by
  unfold authorizedEntrustment
  decide

example : ¬ authorizedEntrustment true false .operateControlFacility := by
  unfold authorizedEntrustment
  decide

example : ¬ authorizedEntrustment true true .other := by
  unfold authorizedEntrustment
  decide
```

</details>

> 第十九条　对超过国家或者本省重点大气污染物排放总量控制指标、未完成国家或者本省确定的大气环境质量目标的地区，省人民政府生态环境主管部门应当暂停审批新增重点大气污染物排放总量的建设项目环境影响评价文件。

[第 19 条 · 新增重点大气污染物排放项目的环评暂停审批 · 查看 Lean 形式化](河北省大气污染防治条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增重点大气污染物排放项目的环评暂停审批。所在地区超过国家或本省排放总量控制指标，或未完成国家或本省大气环境质量目标时，省生态环境主管部门应暂停审批新增重点大气污染物排放总量建设项目的环评文件。 -/
def mustSuspendReview
    (exceedsNationalCap exceedsProvincialCap missesNationalGoal missesProvincialGoal
      increasesKeyEmissions : Bool) : Bool :=
  increasesKeyEmissions &&
    (exceedsNationalCap || exceedsProvincialCap || missesNationalGoal || missesProvincialGoal)

theorem no_suspension_without_increase (nc pc ng pg : Bool) :
    mustSuspendReview nc pc ng pg false = false := rfl

example : mustSuspendReview false true false false true = true := by decide
example : mustSuspendReview false false true false true = true := by decide
example : mustSuspendReview true true true true false = false := by decide
example : mustSuspendReview false false false false true = false := by decide
```

</details>

### [河北省大运河文化遗产保护利用条例](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322)

索引公布日 2022-03-30，施行日 2022-06-01。

> 第十九条　北运河、南运河、卫运河、卫河河道两岸各两千米范围划定为管控区。
> 保护范围和建设控制地带以外的管控区的开发利用，应当依照国家《大运河文化保护传承利用规划纲要》的规定进行，遵守文化遗产保护、国土空间管控、生态环境保护等要求，并与大运河文化遗产及其历史风貌相适应。

[第 19 条 · 两岸管控区及第二款适用范围 · 查看 Lean 形式化](河北省大运河文化遗产保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两岸管控区及第二款适用范围。四条列明河道任一岸距岸不超过两千米划入管控区；第二款以区内开发利用且在保护范围和建设控制地带之外为条件 -/
inductive CanalRiver
  | northCanal | southCanal | weiCanal | weiRiver | other
  deriving DecidableEq

def listedCanalRiver : CanalRiver → Prop
  | .other => False
  | _ => True

def canalControlZone (river : CanalRiver) (distanceMetres : Nat) : Prop :=
  listedCanalRiver river ∧ distanceMetres ≤ 2000

def article19Applies (river : CanalRiver) (distanceMetres : Nat)
    (developingOrUsing withinProtection withinConstructionControl : Prop) : Prop :=
  canalControlZone river distanceMetres ∧ developingOrUsing ∧
    ¬ withinProtection ∧ ¬ withinConstructionControl

theorem distance_le_of_article19Applies {river : CanalRiver} {distanceMetres : Nat}
    {developingOrUsing withinProtection withinConstructionControl : Prop}
    (h : article19Applies river distanceMetres developingOrUsing withinProtection
      withinConstructionControl) : distanceMetres ≤ 2000 :=
  h.1.2

example : article19Applies .weiCanal 2000 True False False := by
  unfold article19Applies canalControlZone listedCanalRiver
  decide

example : ¬ article19Applies .weiCanal 2001 True False False := by
  unfold article19Applies canalControlZone listedCanalRiver
  decide

example : ¬ article19Applies .weiCanal 2000 True False True := by
  unfold article19Applies canalControlZone listedCanalRiver
  decide
```

</details>

> 第四十八条　大运河沿线旅游景区、景点的经营单位或者个人应当集中收集处理污水和垃圾，禁止随意排放污水、弃置和堆放垃圾；加强对游客文明行为的宣传教育，禁止随意丢弃垃圾。

[第 48 条 · 沿线景区景点经营者的污水和垃圾处理 · 查看 Lean 形式化](河北省大运河文化遗产保护利用条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿线景区景点经营者的污水和垃圾处理。分别检查污水和垃圾的集中收集处理、有无随意排放污水或弃置堆放垃圾，以及是否开展游客文明行为宣传教育 -/
def article48OperatorCompliance (centralWastewater centralGarbage
    dischargesArbitrarily dumpsGarbageArbitrarily educatesVisitors : Bool) : Bool :=
  centralWastewater && centralGarbage && !dischargesArbitrarily &&
    !dumpsGarbageArbitrarily && educatesVisitors

theorem education_of_article48OperatorCompliance
    {water garbage discharge dump education : Bool}
    (h : article48OperatorCompliance water garbage discharge dump education = true) :
    education = true := by
  cases education <;> simp_all [article48OperatorCompliance]

example : article48OperatorCompliance true true false false true = true := by decide
example : article48OperatorCompliance true true false false false = false := by decide
example : article48OperatorCompliance true true true false true = false := by decide
```

</details>

### [河北省奖励和保护见义勇为条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954)

国家库快照版本 4028abcc61277793016128189a3a5954。

> 第二十一条　奖励和宣传见义勇为行为应当公开进行。但见义勇为行为人及其近亲属要求保密或者因其他原因需要保密的除外。

[第 21 条 · 奖励和宣传的公开例外 · 查看 Lean 形式化](河北省奖励和保护见义勇为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励和宣传的公开例外。行为人及其近亲属要求保密，或因其他原因需要保密时，适用公开原则的例外。 -/
def publicRewardAndPromotion (requestedSecrecy otherSecrecy : Bool) : Bool :=
  !(requestedSecrecy || otherSecrecy)

theorem otherSecrecyBlocksPublicity (requestedSecrecy : Bool) :
    publicRewardAndPromotion requestedSecrecy true = false := by
  cases requestedSecrecy <;> rfl

example : publicRewardAndPromotion false false = true := by decide
example : publicRewardAndPromotion true false = false := by decide
```

</details>

> 第二十八条　见义勇为行为人因实施见义勇为行为造成家庭生活困难，符合城乡最低生活保障条件的，纳入最低生活保障范围，还可以向民政部门和综治机构申请相应的专项救助和临时救助，确保其家庭生活水平不低于当地居民平均标准。

[第 28 条 · 见义勇为造成家庭生活困难的最低生活保障 · 查看 Lean 形式化](河北省奖励和保护见义勇为条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为造成家庭生活困难的最低生活保障。因实施见义勇为造成家庭生活困难且符合城乡最低生活保障条件时，按本条纳入最低生活保障范围。 -/
def subsistenceInclusion (hardshipCausedByAct eligible : Bool) : Bool :=
  hardshipCausedByAct && eligible

theorem inclusionRequiresEligibility (hardshipCausedByAct eligible : Bool)
    (included : subsistenceInclusion hardshipCausedByAct eligible = true) :
    eligible = true := by
  cases hardshipCausedByAct <;> cases eligible <;> simp_all [subsistenceInclusion]

example : subsistenceInclusion true true = true := by decide
example : subsistenceInclusion true false = false := by decide
```

</details>

### [河北省妇女权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394)

索引公布日 2017-07-28，施行日 2017-09-01。

> 第十一条　地方各级人民代表大会在换届选举时，妇女代表候选人的比例一般不低于候选人总数的百分之二十五，并采取措施逐步提高妇女代表的比例。
> 地方各级人民代表大会常务委员会组成人员中应当有适当数量的女性成员。
> 村民委员会、居民委员会成员中应当有适当数量的女性成员。
> 村民代表会议、居民代表会议中妇女代表应当占会议组成人员的三分之一以上。

[第 11 条 · 村民代表会议、居民代表会议的妇女代表比例 · 查看 Lean 形式化](河北省妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民代表会议、居民代表会议的妇女代表比例。以妇女代表数的三倍与会议组成人员总数比较，等于三分之一即达标 -/
def meetingRepresentationMet (women members : Nat) : Prop := members ≤ 3 * women

theorem meetingRepresentationAtThird {women members : Nat}
    (h : members = 3 * women) : meetingRepresentationMet women members := by
  unfold meetingRepresentationMet
  omega

example : meetingRepresentationMet 4 12 := by unfold meetingRepresentationMet; decide
example : ¬ meetingRepresentationMet 4 13 := by unfold meetingRepresentationMet; decide
```

</details>

> 第二十条　用人单位应当根据女职工生理特点和所从事职业的特点,建立健全女职工劳动保护和安全生产制度,改善劳动条件,防止职业危害,为女职工提供符合安全和职业卫生要求的工作场所和条件。
> 女职工在孕期、产期、哺乳期内，劳动(聘用)合同期满或者约定的终止条件出现时，用人单位应当将劳动(聘用)合同延续至孕期、产期、哺乳期期满为止。女职工要求终止的除外。
> 对于在经期、孕期、产期、哺乳期的女职工，不得安排不适合其从事的工作和劳动。

[第 20 条 · 孕期、产期、哺乳期劳动或聘用合同延续 · 查看 Lean 形式化](河北省妇女权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 孕期、产期、哺乳期劳动或聘用合同延续。保护期内发生合同期满或约定终止条件时，除女职工要求终止外，用人单位应延续至保护期满 -/
def contractExtensionRequired
    (inProtectedPeriod termExpired agreedCondition employeeRequestsTermination : Bool) : Bool :=
  inProtectedPeriod && (termExpired || agreedCondition) && !employeeRequestsTermination

theorem employeeRequestExceptsExtension (inProtectedPeriod termExpired agreedCondition : Bool) :
    contractExtensionRequired inProtectedPeriod termExpired agreedCondition true = false := by
  simp [contractExtensionRequired]

example : contractExtensionRequired true false true false = true := by decide
example : contractExtensionRequired true true false true = false := by decide
example : contractExtensionRequired false true false false = false := by decide
```

</details>

### [河北省学校安全条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f)

索引公布日 2023-05-30，施行日 2023-05-30。

> 第二十二条　供水、供电、供热、供气等单位应当对其运行维护责任范围内的学校及周边管网和设施开展安全隐患排查，发现问题及时整改。

[第 22 条 · 供水、供电、供热、供气等单位的管网和设施 · 查看 Lean 形式化](河北省学校安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水、供电、供热、供气等单位的管网和设施。对运行维护责任范围内的学校及周边管网和设施排查隐患，发现问题及时整改 -/
def utilityInspectionRequired (withinMaintenanceScope : Bool) : Bool :=
  withinMaintenanceScope

def utilityCorrectionRequired (withinMaintenanceScope issueFound : Bool) : Bool :=
  withinMaintenanceScope && issueFound

theorem utilityInspectionAndCorrection :
    utilityInspectionRequired true = true ∧
    utilityCorrectionRequired true true = true := by decide

example : utilityCorrectionRequired true false = false := by decide
example : utilityInspectionRequired false = false ∧
    utilityCorrectionRequired false true = false := by decide
```

</details>

> 第五十条　公安机关、交通运输、住房和城乡建设等部门或者乡（镇）人民政府应当根据各自职责在学校附近设立学校标志，并在学校门前道路设置交通警示标志，施划交通标线，根据需要设置交通信号灯、减速装置等交通安全设施。

[第 50 条 · 有相应职责的部门或者乡镇人民政府 · 查看 Lean 形式化](河北省学校安全条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有相应职责的部门或者乡镇人民政府。设置学校标志、门前道路交通警示标志并施划交通标线，其他交通安全设施按需要设置 -/
structure SchoolRoadMeasures where
  schoolSign : Bool
  trafficWarningSign : Bool
  roadMarkings : Bool
  additionalSafetyFacilities : Bool
  deriving DecidableEq

def requiredSchoolRoadMeasures (hasRemit additionalFacilitiesNeeded : Bool) :
    SchoolRoadMeasures :=
  ⟨hasRemit, hasRemit, hasRemit, hasRemit && additionalFacilitiesNeeded⟩

theorem schoolRoadMeasuresByNeed (needed : Bool) :
    requiredSchoolRoadMeasures true needed = ⟨true, true, true, needed⟩ := rfl

example : requiredSchoolRoadMeasures true true = ⟨true, true, true, true⟩ := by decide
example : requiredSchoolRoadMeasures true false = ⟨true, true, true, false⟩ := by decide
example : requiredSchoolRoadMeasures false true = ⟨false, false, false, false⟩ := by decide
```

</details>

### [河北省安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e)

索引公布日 2024-03-28，施行日 2024-06-01。

> 第十七条　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产条件所必需的资金投入，并对由于安全生产所必需的资金投入不足导致的后果承担责任。安全生产资金投入应当专项用于下列事项：
> （一）安全技术措施工程建设以及安全设备、设施、器具的更新、改造、维护、检验检测和校验；
> （二）安全生产宣传、教育、培训以及技术研究、成果推广和应用；
> （三）安全生产风险因素辨识管控和事故隐患排查治理；
> （四）劳动防护用品配备、更换和安全生产津贴、奖金发放；
> （五）重大危险源监测监控，安全生产信息化、智能化平台建设及维护；
> （六）安全生产应急管理、事故救援演练以及救援队伍建设；
> （七）安全生产评价、评估和标准化建设；
> （八）从业人员报告事故隐患或者举报违法行为的奖励；
> （九）投保安全生产责任保险等与安全生产直接相关的法定保险；
> （十）其他保障安全生产的事项。

[第 17 条 · 第十七条第八项专项投入 · 查看 Lean 形式化](河北省安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第八项专项投入。从业人员报告事故隐患或举报违法行为的奖励属于列明用途 -/
def rewardUnderItemEight (employee reportsHazard reportsViolation : Bool) : Prop :=
  employee = true ∧ (reportsHazard = true ∨ reportsViolation = true)

theorem employeeReportingReward (employee reportsHazard reportsViolation : Bool)
    (hEmployee : employee = true) (hReport : reportsHazard = true ∨ reportsViolation = true) :
    rewardUnderItemEight employee reportsHazard reportsViolation :=
  ⟨hEmployee, hReport⟩

example : rewardUnderItemEight true false true := by
  unfold rewardUnderItemEight
  decide

example : ¬ rewardUnderItemEight true false false := by
  unfold rewardUnderItemEight
  decide
```

</details>

> 第三十六条　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，其主要负责人和安全生产管理人员，自任职之日起六个月内，应当由主管的负有安全生产监督管理职责的部门对其安全生产知识和管理能力考核合格。考核不得收费。
> 矿山、金属冶炼单位以及危险物品的生产、储存、装卸单位，应当按照一定比例配备注册安全工程师从事安全生产管理工作；鼓励其他生产经营单位聘用注册安全工程师从事安全生产管理工作。

[第 36 条 · 第三十六条第一款考核 · 查看 Lean 形式化](河北省安全生产条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条第一款考核。法定范围内单位的主要负责人和安全生产管理人员应在任职六个月内通过主管部门考核，考核不收费 -/
def timelyFreeAssessment (competentDepartment passed : Bool) (elapsedMonths fee : Nat) : Prop :=
  competentDepartment = true ∧ passed = true ∧ elapsedMonths ≤ 6 ∧ fee = 0

theorem assessmentDeadlineAndFee (department passed : Bool) (months fee : Nat)
    (h : timelyFreeAssessment department passed months fee) : months ≤ 6 ∧ fee = 0 :=
  h.2.2

example : timelyFreeAssessment true true 6 0 := by
  unfold timelyFreeAssessment
  decide

example : ¬ timelyFreeAssessment true true 6 1 := by
  unfold timelyFreeAssessment
  decide

example : ¬ timelyFreeAssessment true true 7 0 := by
  unfold timelyFreeAssessment
  decide
```

</details>

### [河北省宗教事务条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125)

索引公布日 2022-01-08，施行日 2022-02-01。

> 第三十条　宗教活动场所地处景区的，对该宗教活动场所的宗教教职人员和工作人员，与景区内宗教活动场所所属的宗教是同一宗教的宗教教职人员，或者举行过入教仪式并持有有效证件的同一宗教信教公民，其景区管理组织应当按照国家有关规定免收门票。

[第 30 条 · 免收景区门票 · 查看 Lean 形式化](河北省宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免收景区门票。活动场所应当位于景区内，人员须符合列明类别之一 -/
inductive ScenicVisitor where
  | venueClergy
  | venueWorker
  | otherClergy (sameReligion : Bool)
  | believer (sameReligion initiated validDocument : Bool)
  | other

def scenicTicketExempt (venueInScenicArea : Bool) (visitor : ScenicVisitor) : Bool :=
  venueInScenicArea && (match visitor with
    | .venueClergy | .venueWorker => true
    | .otherClergy sameReligion => sameReligion
    | .believer sameReligion initiated validDocument =>
        sameReligion && initiated && validDocument
    | .other => false)

theorem believer_ticket_exemption (sameReligion initiated validDocument : Bool) :
    scenicTicketExempt true (.believer sameReligion initiated validDocument) = true ↔
      sameReligion = true ∧ initiated = true ∧ validDocument = true := by
  cases sameReligion <;> cases initiated <;> cases validDocument <;> decide

example : scenicTicketExempt true (.believer true true true) = true := rfl
example : scenicTicketExempt true (.believer true true false) = false := rfl
example : scenicTicketExempt false .venueWorker = false := rfl
```

</details>

> 第三十六条　宗教活动场所主要教职实行任期制，每届任期三至五年。
> 宗教活动场所主要教职兼任其他宗教活动场所主要教职，应当经拟兼任的宗教活动场所所在地宗教团体同意，由该场所将兼任情况报县级人民政府宗教事务部门，县级人民政府宗教事务部门逐级报省宗教事务部门备案，未经同意和备案的不得兼任。

[第 36 条 · 第一款主要教职每届任期 · 查看 Lean 形式化](河北省宗教事务条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款主要教职每届任期。每届任期三年至五年，包含上下限 -/
def principalOfficeTermValid (years : Rat) : Prop :=
  3 ≤ years ∧ years ≤ 5

theorem term_within_both_bounds {years : Rat} (valid : principalOfficeTermValid years) :
    3 ≤ years ∧ years ≤ 5 := valid

example : principalOfficeTermValid 3 := by unfold principalOfficeTermValid; decide
example : principalOfficeTermValid 5 := by unfold principalOfficeTermValid; decide
example : ¬ principalOfficeTermValid 2 := by unfold principalOfficeTermValid; decide
example : ¬ principalOfficeTermValid 6 := by unfold principalOfficeTermValid; decide
```

</details>

### [河北省实施《中华人民共和国义务教育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad)

国家库快照版本 4028abcc6127779301612819c7b45aad。

> 第三十一条　校长应当依法取得任职资格培训合格证书，具有中级以上教师职务、五年以上教育教学工作经历和具备国家规定的其他任职条件，并由县级人民政府教育行政部门依法聘任、考核和管理。

[第 31 条 · 校长任职资格条件 · 查看 Lean 形式化](河北省实施《中华人民共和国义务教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校长任职资格条件。校长需取得任职资格培训合格证书、具备中级以上教师职务、至少五年教育教学经历，并符合国家规定的其他任职条件。 -/
def principalQualified (hasCertificate rankSufficient otherConditions : Bool)
    (teachingYears : Nat) : Bool :=
  hasCertificate && rankSufficient && decide (5 ≤ teachingYears) && otherConditions

theorem experience_below_minimum_excludes_qualification (years : Nat) (h : years < 5) :
    principalQualified true true true years = false := by
  simp [principalQualified, Nat.not_le_of_lt h]

example : principalQualified true true true 5 = true := by decide
example : principalQualified true true true 4 = false := by decide
example : principalQualified false true true 8 = false := by decide
```

</details>

> 第五十三条　县级以上人民政府对在学校寄宿的经济困难家庭的适龄儿童、少年，应当补助寄宿生活费。

[第 53 条 · 经济困难家庭适龄学生的寄宿生活费补助 · 查看 Lean 形式化](河北省实施《中华人民共和国义务教育法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济困难家庭适龄学生的寄宿生活费补助。县级以上政府应向在学校寄宿且来自经济困难家庭的适龄儿童、少年补助寄宿生活费。 -/
def boardingAllowanceRequired (ofSchoolAge boardsAtSchool financialHardship : Bool) :
    Bool :=
  ofSchoolAge && boardsAtSchool && financialHardship

theorem financial_hardship_required_for_boarding_allowance (ofSchoolAge boardsAtSchool : Bool) :
    boardingAllowanceRequired ofSchoolAge boardsAtSchool false = false := by
  simp [boardingAllowanceRequired]

example : boardingAllowanceRequired true true true = true := by decide
example : boardingAllowanceRequired true false true = false := by decide
```

</details>

### [河北省实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db)

索引公布日 2022-05-27，施行日 2022-05-27。

> 第十四条　除国家另有规定外，任何部门和个人不得批准减免应建防空地下室的建筑面积和易地建设费。

[第 14 条 · 法定减免例外 · 查看 Lean 形式化](河北省实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定减免例外。国家没有另行规定时，不得批准减免应建面积或易地建设费 -/
def reductionApprovalProhibited (nationalException areaReduction feeReduction : Bool) : Bool :=
  !nationalException && (areaReduction || feeReduction)

theorem prohibitsReductionOfEitherBenefit (areaReduction feeReduction : Bool) :
    reductionApprovalProhibited false areaReduction feeReduction =
      (areaReduction || feeReduction) := rfl

example : reductionApprovalProhibited false false true = true := by decide
example : reductionApprovalProhibited false false false = false := by decide
example : reductionApprovalProhibited true true true = false := by decide
```

</details>

> 第三十一条　违反国家有关规定批准减免应建防空地下室建筑面积或者易地建设费的，由同级人民政府或者上一级人民政府审批部门予以撤销。建设单位应当按照规定补建或者补缴易地建设费。
> 对违反国家有关规定批准减免应建防空地下室建筑面积或者易地建设费的直接负责的主管人员和其他直接责任人员，由省人民政府人民防空主管部门提出处理建议，由其上级行政机关或者监察机关依法给予处分。

[第 31 条 · 违规减免批准的撤销主体 · 查看 Lean 形式化](河北省实施《中华人民共和国人民防空法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规减免批准的撤销主体。违反国家有关规定的减免批准由同级人民政府或上一级人民政府审批部门撤销 -/
def qualifiesForReductionRevocation
    (violatesNationalRules sameLevelGovernment nextLevelApprovalOffice : Bool) : Bool :=
  violatesNationalRules && (sameLevelGovernment || nextLevelApprovalOffice)

theorem eitherListedAuthorityCanRevoke (illegal : Bool) :
    qualifiesForReductionRevocation illegal true false = illegal ∧
    qualifiesForReductionRevocation illegal false true = illegal := by
  cases illegal <;> decide

example : qualifiesForReductionRevocation true false true = true := by decide
example : qualifiesForReductionRevocation true false false = false := by decide
example : qualifiesForReductionRevocation false true false = false := by decide
```

</details>

### [河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14)

索引公布日 2025-03-27，施行日 2025-05-01。

> 第十五条　代表在会议期间审议议案和报告时，可以向本级有关国家机关提出询问，有关国家机关应当派负责人或者负责人员到会听取意见、回答询问。

[第 15 条 · 会议审议期间的询问权 · 查看 Lean 形式化](河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议审议期间的询问权。代表须在会议期间审议议案或报告时向本级有关国家机关提出询问 -/
def inquiryAllowed (duringSession reviewingMotion reviewingReport relevantSameLevelAgency : Bool) : Bool :=
  duringSession && (reviewingMotion || reviewingReport) && relevantSameLevelAgency

theorem inquiryAllowedDuringReview (motion report : Bool)
    (review : (motion || report) = true) :
    inquiryAllowed true motion report true = true := by
  simpa only [inquiryAllowed, Bool.true_and, Bool.and_true] using review

example : inquiryAllowed true false true true = true := by decide
example : inquiryAllowed true true false false = false := by decide
example : inquiryAllowed false true false true = false := by decide
```

</details>

> 第三十条　经过本级人民代表大会五分之一以上代表提议，可以临时召集本级人民代表大会会议。

[第 30 条 · 临时召集的代表提议门槛 · 查看 Lean 形式化](河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时召集的代表提议门槛。本级代表提议人数达到全体代表人数的五分之一即可依本条临时召集会议 -/
def meetsConveningThreshold (proposers totalRepresentatives : Nat) : Bool :=
  decide (totalRepresentatives ≤ 5 * proposers)

theorem oneFifthMeetsConveningThreshold (proposers : Nat) :
    meetsConveningThreshold proposers (5 * proposers) = true := by
  simp [meetsConveningThreshold]

example : meetsConveningThreshold 10 50 = true := by decide
example : meetsConveningThreshold 10 51 = false := by decide
```

</details>

### [河北省实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5)

国家库快照版本 4028abcc6127779301612875c21633a5。

> 第四条　县级以上人民政府农业、林业、水利、畜牧、水产、农业机械等行政部门（以下统称农业技术推广行政部门）按照各自的职责，负责本行政区域内有关的农业技术推广工作。同级人民政府科学技术行政部门对农业技术推广工作进行指导。

[第 4 条 · 本行政区域内的农业技术推广职责及同级科技指导 · 查看 Lean 形式化](河北省实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本行政区域内的农业技术推广职责及同级科技指导。县级以上农业技术推广行政部门按职责负责本行政区推广工作，同级科技行政部门承担指导职责。 -/
def promotionResponsibility (atLeastCounty promotionDepartment inTerritory withinRemit : Bool) : Bool :=
  atLeastCounty && promotionDepartment && inTerritory && withinRemit

def scienceGuidance (sameLevel scienceDepartment : Bool) : Bool :=
  sameLevel && scienceDepartment

theorem localMatterHasPromotionAndGuidance (inTerritory withinRemit : Bool)
    (hLocal : inTerritory = true) (hRemit : withinRemit = true) :
    promotionResponsibility true true inTerritory withinRemit = true ∧
      scienceGuidance true true = true := by
  simp [promotionResponsibility, scienceGuidance, hLocal, hRemit]

example : promotionResponsibility true true true true = true := by decide
example : promotionResponsibility true true false true = false := by decide
example : scienceGuidance false true = false := by decide
```

</details>

> 第十七条　农业技术推广行政部门和农业技术推广机构应当与农业科研单位、有关学校密切协作，实行"农科教"结合，普及农业技术知识，推广农业科技成果，开展技术咨询、技术服务、技术开发，对农业生产中的技术难题，应当列入科研课题联合攻关。

[第 17 条 · 推广协作及农业生产技术难题联合攻关 · 查看 Lean 形式化](河北省实施《中华人民共和国农业技术推广法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推广协作及农业生产技术难题联合攻关。农业技术推广行政部门和机构与农业科研单位、有关学校协作，并将农业生产中的技术难题列入科研课题联合攻关。 -/
def collaborationDuties (promotionDepartment promotionInstitution agriculturalProduction technicalProblem : Bool) :
    Bool × Bool :=
  let covered := promotionDepartment || promotionInstitution
  (covered, covered && agriculturalProduction && technicalProblem)

theorem promotionBodyMustCollaborateAndAddressTechnicalProblem
    (department institution : Bool) (hBody : (department || institution) = true) :
    collaborationDuties department institution true true = (true, true) := by
  simp [collaborationDuties, hBody]

example : collaborationDuties false true true true = (true, true) := by decide
example : collaborationDuties true false true false = (true, false) := by decide
example : collaborationDuties false false true true = (false, false) := by decide
```

</details>

### [河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710)

索引公布日 2017-09-28，施行日 2017-09-28。

> 第十七条　人民政府应当在常务委员会举行会议审查和批准决算的一个月前，将上一年度的本级决算草案和决算草案报告提交人民代表大会财政经济委员会进行初步审查，未设财政经济委员会的地方，本级常务委员会主任会议可以授权常务委员会相关工作机构进行初步审查。人民代表大会财政经济委员会或者常务委员会相关工作机构应当向常务委员会提出审查报告。

[第 17 条 · 决算草案初步审查 · 查看 Lean 形式化](河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 决算草案初步审查。无财政经济委员会时，相关工作机构须获主任会议授权方可按本条进行初审 -/
def hasPreliminaryReviewRoute (hasFinanceCommittee workingBodyAuthorized : Bool) : Bool :=
  hasFinanceCommittee || (!hasFinanceCommittee && workingBodyAuthorized)

theorem preliminaryReviewRoute (hasFinanceCommittee workingBodyAuthorized : Bool) :
    hasPreliminaryReviewRoute hasFinanceCommittee workingBodyAuthorized = true ↔
      hasFinanceCommittee = true ∨
        (hasFinanceCommittee = false ∧ workingBodyAuthorized = true) := by
  cases hasFinanceCommittee <;> cases workingBodyAuthorized <;> decide

example : hasPreliminaryReviewRoute false true = true := by decide
example : hasPreliminaryReviewRoute false false = false := by decide
```

</details>

> 第七十二条　依照本办法规定应当向人民代表大会代表通报和向社会公布的事项和内容，由常务委员会秘书长或者指定专人审定签发，由常务委员会相关工作机构负责办理。

[第 72 条 · 通报和公布事项的办理 · 查看 Lean 形式化](河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通报和公布事项的办理。常务委员会秘书长或指定专人审定签发，由相关工作机构办理 -/
def issuedAndHandled (secretaryGeneral designatedSigner relevantBodyHandled : Bool) : Bool :=
  (secretaryGeneral || designatedSigner) && relevantBodyHandled

theorem issuanceAndHandling (secretaryGeneral designatedSigner relevantBodyHandled : Bool) :
    issuedAndHandled secretaryGeneral designatedSigner relevantBodyHandled = true ↔
      (secretaryGeneral = true ∨ designatedSigner = true) ∧ relevantBodyHandled = true := by
  cases secretaryGeneral <;> cases designatedSigner <;> cases relevantBodyHandled <;> decide

example : issuedAndHandled false true true = true := by decide
example : issuedAndHandled true false false = false := by decide
```

</details>

### [河北省实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902)

国家库快照版本 4028abcc612777930161281850555902。

> 第八条　县级以上人民政府及其有关部门对在国家通用语言文字工作中做出突出贡献的组织和个人，应当予以表彰、奖励。

[第 8 条 · 突出贡献表彰奖励 · 查看 Lean 形式化](河北省实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献表彰奖励。县级以上人民政府及其有关部门应当表彰奖励在国家通用语言文字工作中做出突出贡献的组织和个人。 -/
inductive AwardAuthority where
  | government | relevantDepartment | other

def awardRequired (authority : AwardAuthority) (countyOrAbove outstanding : Bool) : Bool :=
  match authority with
  | .government | .relevantDepartment => countyOrAbove && outstanding
  | .other => false

theorem relevantDepartmentAward (countyOrAbove outstanding : Bool) :
    awardRequired .relevantDepartment countyOrAbove outstanding = true ↔
    countyOrAbove = true ∧ outstanding = true := by
  cases countyOrAbove <;> cases outstanding <;> decide

example : awardRequired .relevantDepartment true true = true := by decide
example : awardRequired .government true false = false := by decide
example : awardRequired .other true true = false := by decide
```

</details>

> 第十五条　国家机关工作人员、教师、高等学校和中等职业学校的学生、编辑、记者、中文字幕制作人员、校对人员及誊印、印章、牌匾、广告制作业文案工作人员的汉字应用水平，应当达到国家规定的等级标准。

[第 15 条 · 院校学生的汉字应用等级 · 查看 Lean 形式化](河北省实施《中华人民共和国国家通用语言文字法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院校学生的汉字应用等级。就学生身份分支建模，高等学校和中等职业学校学生的汉字应用水平应当达到国家规定的等级标准。 -/
inductive StudentSchool where
  | higherEducation | secondaryVocational | other

def studentMeetsLevelRule (school : StudentSchool) (meetsNationalLevel : Bool) : Bool :=
  match school with
  | .higherEducation | .secondaryVocational => meetsNationalLevel
  | .other => true

theorem nationalLevelSufficesForStudent (school : StudentSchool) :
    studentMeetsLevelRule school true = true := by
  cases school <;> decide

example : studentMeetsLevelRule .secondaryVocational true = true := by decide
example : studentMeetsLevelRule .higherEducation false = false := by decide
```

</details>

### [河北省实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0)

索引公布日 2020-07-30，施行日 2020-07-30。

> 第四条　居民委员会根据居民居住状况，按照便于居民自治的原则设立，其规模一般应在一百户至七百户之间。
> 居民委员会的设立、撤销、规模调整，由不设区的市、市辖区人民政府决定，并向上一级人民政府的民政部门备案。

[第 4 条 · 居民委员会通常户数区间 · 查看 Lean 形式化](河北省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会通常户数区间。以一百户至七百户为通常规模区间，上下限均含 -/
def ordinaryCommitteeSize (households : Nat) : Prop :=
  100 ≤ households ∧ households ≤ 700

theorem ordinarySizeDifferenceBound {first second : Nat}
    (hFirst : ordinaryCommitteeSize first) (hSecond : ordinaryCommitteeSize second) :
    first - second ≤ 600 := by
  unfold ordinaryCommitteeSize at hFirst hSecond
  omega

example : ordinaryCommitteeSize 100 ∧ ordinaryCommitteeSize 700 := by
  unfold ordinaryCommitteeSize
  decide
example : ¬ ordinaryCommitteeSize 99 ∧ ¬ ordinaryCommitteeSize 701 := by
  unfold ordinaryCommitteeSize
  decide
```

</details>

> 第九条　居民委员会成员缺额时，应当在不设区的市、市辖区人民政府或者它的派出机关指导下，由居民会议进行补选。

[第 9 条 · 缺额时补选的主体及指导关系 · 查看 Lean 形式化](河北省实施《中华人民共和国城市居民委员会组织法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缺额时补选的主体及指导关系。由居民会议补选，接受不设区的市、市辖区人民政府或者其派出机关指导 -/
def fillsVacancyUnderGuidance (residentMeeting governmentGuidance dispatchedGuidance : Bool) :
    Bool :=
  residentMeeting && (governmentGuidance || dispatchedGuidance)

theorem residentMeetingAloneLacksGuidance :
    fillsVacancyUnderGuidance true false false = false := rfl

example : fillsVacancyUnderGuidance true true false = true := rfl
example : fillsVacancyUnderGuidance true false true = true := rfl
example : fillsVacancyUnderGuidance false true true = false := rfl
```

</details>

### [河北省实施《中华人民共和国就业促进法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28)

索引公布日 2009-11-28。

> 第四十四条　县级以上人民政府及其有关部门应当按照有关规定，对就业困难人员采取以下就业扶持措施：
> （一）提供公共就业服务；
> （二）对吸纳就业困难人员就业的用人单位按规定给予岗位补贴和社会保险补贴；
> （三）优先安排到公益性岗位就业；
> （四）对自主创业的，提供创业服务、小额担保贷款服务和贷款贴息，以及有关税收优惠和减免行政事业性收费；
> （五）对灵活就业并办理就业登记手续、参加社会保险的，给予社会保险补贴。

[第 44 条 · 第五项灵活就业社会保险补贴 · 查看 Lean 形式化](河北省实施《中华人民共和国就业促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项灵活就业社会保险补贴。对就业困难人员，核对灵活就业、办理就业登记和参加社会保险 -/
def flexibleEmploymentSubsidy (hardship flexible registered insured : Bool) : Bool :=
  hardship && flexible && registered && insured

theorem flexibleEmploymentSubsidyFactors (hardship flexible registered insured : Bool) :
    flexibleEmploymentSubsidy hardship flexible registered insured = true ↔
      hardship = true ∧ flexible = true ∧ registered = true ∧ insured = true := by
  cases hardship <;> cases flexible <;> cases registered <;> cases insured <;> decide

example : flexibleEmploymentSubsidy true true true true = true := by decide
example : flexibleEmploymentSubsidy true true false true = false := by decide
example : flexibleEmploymentSubsidy true true true false = false := by decide
```

</details>

> 第四十五条　下列公益性岗位应当优先安排符合岗位要求的就业困难人员就业：
> （一）县级以上人民政府及其有关部门投资建设的市政公用设施和其他建设项目适合安排就业困难人员就业的岗位；
> （二）县级以上人民政府及其有关部门组织进行的社会公益活动提供的服务岗位；
> （三）机关、团体、事业单位的工勤服务岗位。
> 就业困难人员在前款规定的岗位就业后，依照国家和本省有关规定享受岗位补贴和社会保险补贴。

[第 45 条 · 第一款公益性岗位优先安排 · 查看 Lean 形式化](河北省实施《中华人民共和国就业促进法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公益性岗位优先安排。列举岗位包括适合安排的政府投资建设项目岗位、政府组织的公益活动服务岗位和机关团体事业单位工勤服务岗位 -/
def priorityPlacement
    (hardship qualified suitableInvestmentPost publicActivityPost institutionalServicePost : Bool) :
    Bool :=
  hardship && qualified && (suitableInvestmentPost || publicActivityPost || institutionalServicePost)

theorem priorityForListedPublicServicePost
    (suitableInvestmentPost publicActivityPost institutionalServicePost : Bool) :
    priorityPlacement true true suitableInvestmentPost publicActivityPost institutionalServicePost =
      true ↔
    suitableInvestmentPost = true ∨ publicActivityPost = true ∨
      institutionalServicePost = true := by
  cases suitableInvestmentPost <;> cases publicActivityPost <;>
    cases institutionalServicePost <;> decide

example : priorityPlacement true true false true false = true := by decide
example : priorityPlacement true false false true false = false := by decide
example : priorityPlacement true true false false false = false := by decide
```

</details>

### [河北省实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第九条　职工二百人以上的企业、事业单位、社会组织工会，可以设专职工会主席。工会专职工作人员的人数由工会与企业、事业单位、社会组织协商确定。

[第 9 条 · 专职工会主席设置门槛 · 查看 Lean 形式化](河北省实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专职工会主席设置门槛。企业、事业单位、社会组织的职工人数须达到二百人。 -/
inductive UnionHost where
  | enterprise | publicInstitution | socialOrganization | other

def mayAppointFullTimeChair (host : UnionHost) (employees : Nat) : Bool :=
  match host with
  | .enterprise | .publicInstitution | .socialOrganization => decide (200 ≤ employees)
  | .other => false

theorem mayAppointFullTimeChairAtThreshold (employees : Nat) (h : 200 ≤ employees) :
    mayAppointFullTimeChair .socialOrganization employees = true := by
  simp [mayAppointFullTimeChair, h]

example : mayAppointFullTimeChair .enterprise 200 = true := by decide
example : mayAppointFullTimeChair .publicInstitution 199 = false := by decide
example : mayAppointFullTimeChair .other 400 = false := by decide
```

</details>

> 第十八条　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。
> 用人单位单方面解除职工劳动合同时，应当事先将理由通知工会，工会认为用人单位违反法律、法规和有关合同，要求重新研究处理时，用人单位应当研究工会的意见，并将处理结果书面通知工会。

[第 18 条 · 单方解除劳动合同时的工会复议程序 · 查看 Lean 形式化](河北省实施《中华人民共和国工会法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单方解除劳动合同时的工会复议程序。用人单位单方解除劳动合同，工会认为违反法律、法规和有关合同并要求重新研究处理时，用人单位应研究工会意见并书面通知结果。 -/
def mustReviewUnionOpinion (unilateralTermination unionFindsViolation
    unionRequestsReconsideration : Bool) : Bool :=
  unilateralTermination && unionFindsViolation && unionRequestsReconsideration

theorem reviewObligationRequiresUnionRequest (termination violation : Bool)
    (h : mustReviewUnionOpinion termination violation false = true) : False := by
  simp [mustReviewUnionOpinion] at h

example : mustReviewUnionOpinion true true true = true := by decide
example : mustReviewUnionOpinion true false true = false := by decide
example : mustReviewUnionOpinion false true true = false := by decide
```

</details>

### [河北省实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e)

索引公布日 2023-05-30，施行日 2023-05-30。

> 第二条　归侨，是指回国定居的华侨。华侨，是指定居在国外的中国公民。
> 侨眷，是指华侨、归侨在国内的眷属。包括华侨、归侨的配偶，父母，子女及其配偶，兄弟姐妹，祖父母、外祖父母，孙子女、外孙子女，以及同华侨、归侨有5年以上扶养关系的其他亲属。

[第 2 条 · 其他亲属的侨眷范围 · 查看 Lean 形式化](河北省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他亲属的侨眷范围。华侨或归侨在国内的其他亲属须有五年以上扶养关系 -/
def otherRelativeEligible (domestic otherRelative sponsorEligible : Bool) (years : Nat) : Bool :=
  domestic && otherRelative && sponsorEligible && decide (5 ≤ years)

theorem otherRelativeThreshold (years : Nat) :
    otherRelativeEligible true true true years = true ↔ 5 ≤ years := by
  simp [otherRelativeEligible]

example : otherRelativeEligible true true true 5 = true := by decide
example : otherRelativeEligible true true true 4 = false := by decide
example : otherRelativeEligible false true true 8 = false := by decide
```

</details>

> 第六条　省、设区的市人民代表大会和归侨、侨眷较多的县（市、区）人民代表大会，应当有适当名额的归侨、侨眷代表。

[第 6 条 · 地方人大侨界代表名额 · 查看 Lean 形式化](河北省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方人大侨界代表名额。省和设区的市适用，县级仅在归侨侨眷较多时适用 -/
inductive CongressLevel where
  | province | cityWithDistricts | county

def requiresRepresentation (level : CongressLevel) (manyReturneesAndRelatives : Bool) : Bool :=
  match level with
  | .province | .cityWithDistricts => true
  | .county => manyReturneesAndRelatives

theorem countyRepresentation (many : Bool) :
    requiresRepresentation .county many = true ↔ many = true := by
  rfl

example : requiresRepresentation .province false = true := by decide
example : requiresRepresentation .county true = true := by decide
example : requiresRepresentation .county false = false := by decide
```

</details>

### [河北省实施《中华人民共和国招标投标法》办法](https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第十二条　依法必须进行招标的项目，招标人自行办理招标事宜的，应当向有关行政监督部门备案。
> 招标人自行办理招标事宜的，应当具有编制招标文件和组织评标的能力，具体包括：
> （一）具有与招标项目规模和复杂程度相适应的专业技术力量；
> （二）设有专门的招标机构或者拥有三名以上专职招标业务人员；
> （三）熟悉和掌握招标投标法律、法规。
> 不具备前款规定条件之一的，招标人应当委托具有相应能力的招标代理机构办理招标事宜。

[第 12 条 · 第二款及第三款 · 查看 Lean 形式化](河北省实施《中华人民共和国招标投标法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款及第三款。自行招标能力要求专业技术力量、机构或三名以上专职人员以及熟悉法规，缺一项则须委托适格代理机构 -/
def selfTenderCapable (technical dedicatedOffice : Prop) (staff : Nat) (knowsLaws : Prop) : Prop :=
  technical ∧ (dedicatedOffice ∨ 3 ≤ staff) ∧ knowsLaws

def mustDelegate (technical dedicatedOffice : Prop) (staff : Nat) (knowsLaws : Prop) : Prop :=
  ¬ selfTenderCapable technical dedicatedOffice staff knowsLaws

theorem mustDelegateWithTooFewStaff {technical dedicatedOffice knowsLaws : Prop} {staff : Nat}
    (noOffice : ¬ dedicatedOffice) (short : staff < 3) :
    mustDelegate technical dedicatedOffice staff knowsLaws := by
  intro capable
  exact capable.2.1.elim noOffice (Nat.not_le_of_gt short)

example : mustDelegate True False 2 True := by unfold mustDelegate selfTenderCapable; decide
example : ¬ mustDelegate True False 3 True := by unfold mustDelegate selfTenderCapable; decide
```

</details>

> 第二十六条　评标委员会由招标人负责组建。
> 依法必须进行招标的项目，评标委员会由招标人或者其委托的招标代理机构熟悉相关业务的代表以及有关技术、经济等方面的专家组成，成员人数为五人以上单数，其中技术、经济等方面的专家不得少于成员总数的三分之二。
> 评标委员会成员的名单在中标结果确定前应当保密。

[第 26 条 · 第二款人数与专家比例 · 查看 Lean 形式化](河北省实施《中华人民共和国招标投标法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款人数与专家比例。依法必须招标的项目，评标委员会至少五名成员且人数为单数，专家不少于成员总数的三分之二 -/
def committeeCountsMeetRequirements (members experts : Nat) : Prop :=
  5 ≤ members ∧ members % 2 = 1 ∧ 2 * members ≤ 3 * experts

theorem fiveMemberCommitteeNeedsFourExperts {experts : Nat}
    (counts : committeeCountsMeetRequirements 5 experts) : 4 ≤ experts := by
  have ratio := counts.2.2
  omega

example : committeeCountsMeetRequirements 5 4 := by unfold committeeCountsMeetRequirements; decide
example : ¬ committeeCountsMeetRequirements 5 3 := by unfold committeeCountsMeetRequirements; decide
example : ¬ committeeCountsMeetRequirements 6 4 := by unfold committeeCountsMeetRequirements; decide
```

</details>

### [河北省实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b)

索引公布日 1995-12-26。

> 第九条　享受专业奖学金或者助学金的师范专业毕业生，必须到学校或者其他教育机构中从事教育教学工作，履行国家规定的教育教学服务年限。

[第 9 条 · 师范专业毕业生的教育教学服务 · 查看 Lean 形式化](河北省实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 师范专业毕业生的教育教学服务。师范专业毕业生如享受专业奖学金或助学金，则须在学校或其他教育机构从事教育教学并履行国家规定的服务年限。 -/
inductive TeachingServiceSite where
  | school | otherEducationInstitution | other
  deriving DecidableEq

def teachingServiceRequired (normalProgramGraduate scholarship grant : Bool) : Bool :=
  normalProgramGraduate && (scholarship || grant)

def teachingServiceFulfilled (site : TeachingServiceSite) (teaches : Bool)
    (completedYears requiredYears : Nat) : Bool :=
  (decide (site = .school) || decide (site = .otherEducationInstitution)) &&
    teaches && decide (requiredYears ≤ completedYears)

theorem GrantRecipientMayServeAtOtherEducationInstitution (years : Nat) :
    teachingServiceRequired true false true = true ∧
    teachingServiceFulfilled .otherEducationInstitution true years years = true := by
  simp [teachingServiceRequired, teachingServiceFulfilled]

example : teachingServiceRequired true true false = true := by decide
example : teachingServiceFulfilled .other true 5 5 = false := by decide
example : teachingServiceFulfilled .school true 4 5 = false := by decide
```

</details>

> 第四十一条　教师对学校或者其他教育机构侵犯其合法权益的，对学校和其他教育机构做出的处理不服的，可以向其主管部门或者当地教育行政部门提出申诉，主管部门或者教育行政部门应当在接到申诉的三十日内，作出处理。
> 教师认为当地人民政府有关部门侵犯其权利时，可以向同级人民政府或者上一级人民政府有关部门提出申诉，同级人民政府或者上一级人民政府有关部门应当按有关规定作出处理。

[第 41 条 · 针对学校或其他教育机构的教师申诉 · 查看 Lean 形式化](河北省实施《中华人民共和国教师法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 针对学校或其他教育机构的教师申诉。教育机构侵犯教师合法权益或者教师不服教育机构处理的，可以向主管部门或当地教育行政部门申诉；受理部门应当在接到申诉后三十日内处理。 -/
inductive InstitutionAppealRecipient where
  | supervisingDepartment | localEducationDepartment | other
  deriving DecidableEq

def institutionAppealAvailable (rightsInfringed contestsDisposition : Bool)
    (recipient : InstitutionAppealRecipient) : Bool :=
  (rightsInfringed || contestsDisposition) &&
    (decide (recipient = .supervisingDepartment) ||
      decide (recipient = .localEducationDepartment))

def institutionAppealTimely (daysSinceReceipt : Nat) : Bool :=
  decide (daysSinceReceipt ≤ 30)

theorem SupervisingDepartmentMayResolveOnDayThirty :
    institutionAppealAvailable false true .supervisingDepartment = true ∧
    institutionAppealTimely 30 = true := by decide

example : institutionAppealAvailable true false .localEducationDepartment = true := by decide
example : institutionAppealAvailable true false .other = false := by decide
example : institutionAppealTimely 31 = false := by decide
```

</details>

### [河北省实施《中华人民共和国文物保护法》办法](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十条　向社会开放的文物保护单位、博物馆和纪念馆，对未成年、老年人、残疾人和现役军人，应当实行收费减免。

[第 10 条 · 公众参观收费减免 · 查看 Lean 形式化](河北省实施《中华人民共和国文物保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众参观收费减免。开放场所对四类公众实行收费减免 -/
inductive CulturalVenue where
  | protectedSite | museum | memorial | other
  deriving DecidableEq

def culturalFeeRelief (venue : CulturalVenue)
    (openToPublic minor older disabled activeDuty : Bool) : Prop :=
  venue ≠ .other ∧ openToPublic = true ∧
    (minor = true ∨ older = true ∨ disabled = true ∨ activeDuty = true)

theorem publicMuseumActiveDutyRelief :
    culturalFeeRelief .museum true false false false true := by
  unfold culturalFeeRelief
  decide

example : culturalFeeRelief .memorial true false true false false := by
  unfold culturalFeeRelief
  decide

example : ¬ culturalFeeRelief .protectedSite false true true true true := by
  unfold culturalFeeRelief
  decide
```

</details>

> 第二十条　县级以上人民政府根据文物保护的需要，经与非国有不可移动文物所有人协商一致，可以置换或者购买该不可移动文物。

[第 20 条 · 非国有不可移动文物置换或购买 · 查看 Lean 形式化](河北省实施《中华人民共和国文物保护法》办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有不可移动文物置换或购买。县级以上人民政府为保护文物且与所有人协商一致时可以置换或购买 -/
def canExchangeOrPurchaseRelic
    (countyOrAbove protectionNeeded nonState immovable ownerAgrees : Bool) : Prop :=
  countyOrAbove = true ∧ protectionNeeded = true ∧ nonState = true ∧
    immovable = true ∧ ownerAgrees = true

theorem noTransferWithoutOwnerAgreement
    (countyOrAbove protectionNeeded nonState immovable : Bool) :
    ¬ canExchangeOrPurchaseRelic countyOrAbove protectionNeeded nonState immovable false := by
  intro qualified
  cases qualified.2.2.2.2

example : canExchangeOrPurchaseRelic true true true true true := by
  unfold canExchangeOrPurchaseRelic
  decide

example : ¬ canExchangeOrPurchaseRelic true true true false true := by
  unfold canExchangeOrPurchaseRelic
  decide
```

</details>

### [河北省实施《中华人民共和国未成年人保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a)

国家库快照版本 4028abcc612777930161285f08c61e3a。

> 第十条　博物馆、纪念馆、科技馆、文化馆、体育场（馆）、动物园、公园等场所，应当对学龄前儿童免费开放；对中、小学生凭学生证或者学校证明实行半价优惠或者免费。

[第 10 条 · 所列场所的票价优惠 · 查看 Lean 形式化](河北省实施《中华人民共和国未成年人保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列场所的票价优惠。学龄前儿童免费，中小学生凭任一种法定证明可半价或免费 -/
inductive Visitor where
  | preschool | schoolStudent | other

inductive Admission where
  | free | halfPrice | otherPrice
  deriving DecidableEq

def admissionMeetsDiscount (covered : Bool) (visitor : Visitor)
    (studentCard schoolCertificate : Bool) (price : Admission) : Bool :=
  if !covered then true else
    match visitor with
    | .preschool => decide (price = .free)
    | .schoolStudent =>
      !(studentCard || schoolCertificate) || decide (price = .free ∨ price = .halfPrice)
    | .other => true

theorem documentedStudentDiscount (card certificate : Bool) (price : Admission)
    (proofProvided : (card || certificate) = true) :
    admissionMeetsDiscount true .schoolStudent card certificate price = true ↔
      price = .free ∨ price = .halfPrice := by
  simp [admissionMeetsDiscount, proofProvided]

example : admissionMeetsDiscount true .schoolStudent false true .halfPrice = true := by decide
example : admissionMeetsDiscount true .schoolStudent true false .otherPrice = false := by decide
example : admissionMeetsDiscount true .preschool false false .halfPrice = false := by decide
```

</details>

> 第十七条　公安机关、人民检察院，应当依法保护未成年人的合法权益不受侵犯。对侵犯未成年人合法权益行为的投诉、举报应当及时处理。

[第 17 条 · 侵犯未成年人合法权益的投诉、举报办理 · 查看 Lean 形式化](河北省实施《中华人民共和国未成年人保护法》办法.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侵犯未成年人合法权益的投诉、举报办理。在公安机关和人民检察院的职责范围内，投诉或举报均触发及时处理要求 -/
def promptHandlingRequired
    (coveredAuthority minorRightsInfringement complaint report : Bool) : Bool :=
  coveredAuthority && minorRightsInfringement && (complaint || report)

theorem complaintOrReportTriggersPromptHandling (complaint report : Bool) :
    promptHandlingRequired true true complaint report = true ↔
      complaint = true ∨ report = true := by
  simp [promptHandlingRequired]

example : promptHandlingRequired true true false true = true := by decide
example : promptHandlingRequired true true true false = true := by decide
example : promptHandlingRequired true false true true = false := by decide
```

</details>

### [河北省实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1)

索引公布日 2011-09-29。

> 第七条　村民委员会由主任、副主任和委员共三至七人组成。
> 村民委员会成员中，要有妇女成员，多民族村民居住的村应当有人数较少的民族的成员。
> 对村民委员会成员，根据工作情况给予适当补贴。

[第 7 条 · 村民委员会的组成人数及代表构成 · 查看 Lean 形式化](河北省实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会的组成人数及代表构成。成员总数为三至七人且有妇女成员。多民族村民居住的村还须有村内人数较少的民族的成员。 -/
def validCommitteeComposition (members : Nat)
    (hasWoman isMultiethnic hasSmallerEthnicGroupMember : Bool) : Bool :=
  decide (3 ≤ members ∧ members ≤ 7) && hasWoman &&
    (!isMultiethnic || hasSmallerEthnicGroupMember)

theorem withoutWomanFails (members : Nat) (multi smaller : Bool) :
    validCommitteeComposition members false multi smaller = false := by
  simp [validCommitteeComposition]

example : validCommitteeComposition 3 true false false = true := by decide
example : validCommitteeComposition 7 true true true = true := by decide
example : validCommitteeComposition 7 true true false = false := by decide
example : validCommitteeComposition 8 true true true = false := by decide
```

</details>

> 第十二条　村民委员会向村民会议、村民代表会议负责，每年至少向村民会议或者村民代表会议报告一次工作，报告的事项为本办法第十七条和其他相关条款规定的内容。

[第 12 条 · 村民委员会年度工作报告的频次和报告对象 · 查看 Lean 形式化](河北省实施《中华人民共和国村民委员会组织法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会年度工作报告的频次和报告对象。按年度汇总已向村民会议或村民代表会议作出的工作报告，合计至少一次。 -/
def meetsAnnualReportingFrequency (toVillageMeeting toRepresentativeMeeting : Nat) : Prop :=
  1 ≤ toVillageMeeting + toRepresentativeMeeting

theorem representativeReportsSufficeWithoutVillageReports (reports : Nat) :
    meetsAnnualReportingFrequency 0 reports ↔ 1 ≤ reports := by
  simp [meetsAnnualReportingFrequency]

example : meetsAnnualReportingFrequency 1 0 := by
  unfold meetsAnnualReportingFrequency
  decide

example : ¬ meetsAnnualReportingFrequency 0 0 := by
  unfold meetsAnnualReportingFrequency
  decide
```

</details>

### [河北省实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33)

索引公布日 2023-05-30，施行日 2023-05-30。

> 第三十五条　用人单位在招录人员时，除国家另有规定外，不得以残疾为由拒绝招录符合条件的残疾人。

[第 35 条 · 招录中的残疾歧视 · 查看 Lean 形式化](河北省实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招录中的残疾歧视。国家无另行规定时，用人单位不得以残疾为由拒绝招录符合条件的残疾人 -/
def refusalProhibited (qualified refusedBecauseOfDisability nationalException : Bool) : Bool :=
  qualified && refusedBecauseOfDisability && !nationalException

theorem qualifiedDisabilityBasedRefusal (qualified refusedBecauseOfDisability : Bool)
    (hq : qualified = true) (hr : refusedBecauseOfDisability = true) :
    refusalProhibited qualified refusedBecauseOfDisability false = true := by
  simp [refusalProhibited, hq, hr]

example : refusalProhibited true true false = true := rfl
example : refusalProhibited true true true = false := rfl
example : refusalProhibited true false false = false := rfl
```

</details>

> 第五十三条　各级人民政府对无劳动能力、无生活来源、无法定赡养、抚养、扶养义务人或者法定赡养、抚养、扶养义务人不具有赡养、抚养、扶养能力的残疾人，应当分别纳入城乡居民最低生活保障、农村五保供养或者集中供养。
> 各级人民政府对靠父母或者其他亲属供养的成年重度残疾人，经本人或者其供养人申请可以单独纳入城乡居民最低生活保障范围。
> 各级人民政府对纳入最低生活保障范围的残疾人家庭，适当提高最低生活保障金。

[第 53 条 · 成年重度残疾人单独纳入最低生活保障 · 查看 Lean 形式化](河北省实施《中华人民共和国残疾人保障法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成年重度残疾人单独纳入最低生活保障。靠父母或其他亲属供养的成年重度残疾人，经本人或其供养人申请，可以单独纳入城乡居民最低生活保障范围 -/
def mayBeIndividuallyIncluded (adult severeDisability supportedByRelative
    appliedPersonally appliedBySupporter : Bool) : Bool :=
  adult && severeDisability && supportedByRelative &&
    (appliedPersonally || appliedBySupporter)

theorem supporterApplicationQualifies (appliedPersonally : Bool) :
    mayBeIndividuallyIncluded true true true appliedPersonally true = true := by
  simp [mayBeIndividuallyIncluded]

example : mayBeIndividuallyIncluded true true true false true = true := rfl
example : mayBeIndividuallyIncluded true true true false false = false := rfl
example : mayBeIndividuallyIncluded true true false true false = false := rfl
```

</details>

### [河北省实施《中华人民共和国民族区域自治法》若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535)

国家库快照版本 4028abcc6127779301612877441d3535。

> 第七条　上级人民政府及其有关部门在职责范围内比照国家西部大开发的有关政策对自治县予以扶持。优先发展当地特色产业，并在项目立项、配套资金和技术服务等方面给予支持。

[第 7 条 · 职责范围内的发展扶持 · 查看 Lean 形式化](河北省实施《中华人民共和国民族区域自治法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责范围内的发展扶持。上级政府及其有关部门在职责范围内，应比照西部大开发政策扶持自治县，优先发展当地特色产业并支持项目立项、配套资金和技术服务。 -/
def developmentSupport (withinRemit followsWesternPolicy prioritizesLocalIndustry
    projectSupport fundingSupport technologySupport : Bool) : Bool :=
  !withinRemit || (followsWesternPolicy && prioritizesLocalIndustry &&
    projectSupport && fundingSupport && technologySupport)

theorem omittingSupportWithinRemitFails
    (policy priority project funding technology : Bool)
    (missing : policy = false ∨ priority = false ∨ project = false ∨
      funding = false ∨ technology = false) :
    developmentSupport true policy priority project funding technology = false := by
  rcases missing with h | h | h | h | h <;> simp [developmentSupport, h]

example : developmentSupport true true true true true true = true := by decide
example : developmentSupport true true true true false true = false := by decide
```

</details>

> 第十六条　在自治县征收的建设项目的耕地开垦费，应当优先安排用于自治县的土地开发整理项目；在自治县征收的新增建设用地有偿使用费，除上缴中央财政部分外返还自治县，专项用于基本农田的建设和保护、土地整理、耕地开发等支出。
> 上级人民政府及其有关部门在制定和修改土地利用总体规划时，应当对分配给自治县的建设用地指标给予照顾。

[第 16 条 · 建设用地两类费用的用途约束 · 查看 Lean 形式化](河北省实施《中华人民共和国民族区域自治法》若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地两类费用的用途约束。耕地开垦费优先安排给自治县土地开发整理项目；新增建设用地有偿使用费扣除上缴中央财政部分后，应返还自治县并专项用于本条所列土地用途。 -/
def landFeeAllocation (reclamationPriority : Bool) (nonCentralShare returned : Nat)
    (dedicatedLandUse : Bool) : Prop :=
  reclamationPriority = true ∧ returned = nonCentralShare ∧ dedicatedLandUse = true

theorem landFeeReturnShortfallFails
    {priority dedicated : Bool} {nonCentralShare returned : Nat}
    (shortfall : returned < nonCentralShare) :
    ¬ landFeeAllocation priority nonCentralShare returned dedicated := by
  intro compliant
  exact (Nat.ne_of_lt shortfall) compliant.2.1

example : landFeeAllocation true 100 100 true := by unfold landFeeAllocation; decide
example : ¬ landFeeAllocation true 100 80 true := by unfold landFeeAllocation; decide
example : ¬ landFeeAllocation true 100 100 false := by unfold landFeeAllocation; decide
```

</details>

### [河北省实施《中华人民共和国气象法》办法](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第九条　气象计量器具的使用单位应当依照有关规定及时送检，未经检定、检定不合格或者超过检定有效期的气象计量器具，不得使用。

[第 9 条 · 气象计量器具使用条件 · 查看 Lean 形式化](河北省实施《中华人民共和国气象法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象计量器具使用条件。未经检定、检定不合格或检定有效期届满均不得使用 -/
def instrumentProhibited (verified passed valid : Bool) : Bool :=
  !verified || !passed || !valid

theorem instrumentProhibited_of_defect (verified passed valid : Bool)
    (h : verified = false ∨ passed = false ∨ valid = false) :
    instrumentProhibited verified passed valid = true := by
  cases verified <;> cases passed <;> cases valid <;> simp_all [instrumentProhibited]

example : instrumentProhibited true true false = true := by decide
example : instrumentProhibited true true true = false := by decide
```

</details>

> 第二十一条　城市建设规划、国家和本省重点建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目，应当由设区的市以上人民政府气象主管机构进行气候可行性论证。

[第 21 条 · 气候可行性论证的项目范围和机构层级 · 查看 Lean 形式化](河北省实施《中华人民共和国气象法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气候可行性论证的项目范围和机构层级。列明的四类项目应由设区的市以上人民政府气象主管机构论证 -/
def reviewAssignment (urbanPlanning keyConstruction majorRegionalDevelopment
    largeClimateResourceDevelopment atLeastPrefectureCity : Bool) : Bool :=
  (urbanPlanning || keyConstruction || majorRegionalDevelopment ||
    largeClimateResourceDevelopment) && atLeastPrefectureCity

theorem reviewAssignment_rejects_lower_level (urbanPlanning keyConstruction
    majorRegionalDevelopment largeClimateResourceDevelopment : Bool) :
    reviewAssignment urbanPlanning keyConstruction majorRegionalDevelopment
      largeClimateResourceDevelopment false = false := by
  simp [reviewAssignment]

example : reviewAssignment false false false true true = true := by decide
example : reviewAssignment false false false true false = false := by decide
example : reviewAssignment false false false false true = false := by decide
```

</details>

### [河北省实施《中华人民共和国水法》办法](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第三十六条　除法律、行政法规规定外，直接从河道、湖泊或者地下取用水资源的单位和个人，应当按照国家取水许可制度的规定，向县级以上人民政府水行政主管部门申请领取取水许可证。
> 取得取水许可证的单位和个人，应当按照批准的年度取水计划取水并缴纳水资源税。

[第 36 条 · 直接取水许可 · 查看 Lean 形式化](河北省实施《中华人民共和国水法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接取水许可。单位或个人直接从河道、湖泊或地下取水，无法律或行政法规例外时须申请取水许可证 -/
inductive WaterSource where
  | river | lake | groundwater | other

def mustApplyForWithdrawalPermit
    (source : WaterSource) (direct statutoryException : Bool) : Bool :=
  direct && !statutoryException && (match source with
    | .river | .lake | .groundwater => true
    | .other => false)

theorem exception_blocks_application (source : WaterSource) (direct : Bool) :
    mustApplyForWithdrawalPermit source direct true = false := by
  simp [mustApplyForWithdrawalPermit]

example : mustApplyForWithdrawalPermit .lake true false = true := by decide
example : mustApplyForWithdrawalPermit .groundwater true true = false := by decide
example : mustApplyForWithdrawalPermit .river false false = false := by decide
```

</details>

> 第三十七条　依法取得取水权的单位和个人，通过调整产品和产业结构、改革工艺、节水等措施节约水资源的，在取水许可的有效期和取水限额内，经原审批机关批准，可以依法有偿转让其节约的水资源。

[第 37 条 · 节约水资源有偿转让 · 查看 Lean 形式化](河北省实施《中华人民共和国水法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节约水资源有偿转让。依法取得取水权并采取措施节水者，在许可有效期及取水限额内，经原审批机关批准，可以依法有偿转让节约的水资源 -/
def satisfiesPaidTransferConditions
    (lawfulRight conserved inValidity withinLimit priorAuthorityApproval : Bool) : Bool :=
  lawfulRight && conserved && inValidity && withinLimit && priorAuthorityApproval

theorem transfer_requires_current_approved_permit_balance
    (lawfulRight conserved inValidity withinLimit priorAuthorityApproval : Bool)
    (eligible : satisfiesPaidTransferConditions lawfulRight conserved inValidity
      withinLimit priorAuthorityApproval = true) :
    inValidity = true ∧ withinLimit = true ∧ priorAuthorityApproval = true := by
  simp [satisfiesPaidTransferConditions, Bool.and_eq_true] at eligible
  exact ⟨eligible.1.1.2, eligible.1.2, eligible.2⟩

example : satisfiesPaidTransferConditions true true true true true = true := by decide
example : satisfiesPaidTransferConditions true true false true true = false := by decide
example : satisfiesPaidTransferConditions true true true true false = false := by decide
```

</details>

### [河北省实施《中华人民共和国矿山安全法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5)

国家库快照版本 4028abcc612777930161286e65292ca5。

> 第二十条　矿山安全监督员必须认真履行矿山安全监督职责并严格遵守下列规定：
> （一）执行职务时，必须出示《矿山安全监督员证》；
> （二）定期对管辖区内的矿山企业作业现场进行安全检查，发现违反矿山安全法律、法规的行为，应当要求矿山企业或有关人员立即改正或者限期整改，必要时发出《矿山安全监督指令书》；
> （三）发现有危及职工人身安全的紧急险情时，应当要求矿山企业在危险区域内立即停止作业，撤出作业人员并采取有效措施予以处理；
> （四）不得与受其监督的矿山企业和个体采矿户有任何直接、间接的利益关系；
> （五）不得泄露执行职务时所接触的矿山企业的商业秘密和技术资料。

[第 20 条 · 第四项 · 查看 Lean 形式化](河北省实施《中华人民共和国矿山安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。监督员与受其监督的矿山企业、个体采矿户不得有直接或者间接利益关系 -/
def violatesInterestRule (supervised direct indirect : Bool) : Bool :=
  supervised && (direct || indirect)

theorem indirectInterestViolates :
    violatesInterestRule true false true = true := by decide

example : violatesInterestRule true true false = true := by decide
example : violatesInterestRule true false false = false := by decide
example : violatesInterestRule false true true = false := by decide
```

</details>

> 第二十四条　实施《中华人民共和国矿山安全法》第四十条规定的处罚，罚款数额按《中华人民共和国矿山安全法实施条例》第五十二条规定执行。
> 实施《中华人民共和国矿山安全法》第四十三条规定的处罚，罚款数额按《中华人民共和国矿山安全法实施条例》第五十三条规定执行。

[第 24 条 · 两款罚款数额的转引 · 查看 Lean 形式化](河北省实施《中华人民共和国矿山安全法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款罚款数额的转引。实施矿山安全法第四十条、第四十三条规定的处罚时，罚款数额分别按实施条例第五十二条、第五十三条执行 -/
def referencedFineArticle : Nat → Option Nat
  | 40 => some 52
  | 43 => some 53
  | _ => none

theorem fineReferencesDiffer :
    referencedFineArticle 40 ≠ referencedFineArticle 43 := by decide

example : referencedFineArticle 40 = some 52 := by decide
example : referencedFineArticle 43 = some 53 := by decide
example : referencedFineArticle 42 = none := by decide
```

</details>

### [河北省实施《中华人民共和国红十字会法》办法](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145)

索引公布日 2018-07-27，施行日 2018-09-01。

> 第九条　红十字会应当将财政拨款资金和社会捐赠资金分开管理。
> 红十字会使用捐赠资金开展人道救助工作所产生的实际成本，可以从捐赠资金中按照有关规定据实列支。

[第 9 条 · 捐赠资金列支 · 查看 Lean 形式化](河北省实施《中华人民共和国红十字会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐赠资金列支。使用捐赠资金开展人道救助所产生的实际成本，可以按有关规定从捐赠资金据实列支 -/
def canChargeDonationFunds
    (usesDonationsForHumanitarianAid actualCost compliantAccounting : Bool) : Bool :=
  usesDonationsForHumanitarianAid && actualCost && compliantAccounting

theorem donationCostAllowedWhenQualified :
    canChargeDonationFunds true true true = true := by decide

example : canChargeDonationFunds true false true = false := by decide
example : canChargeDonationFunds true true false = false := by decide
```

</details>

> 第十一条　红十字会依法接受自然人、法人以及其他组织捐赠的款物，应当向捐赠人开具由财政部门统一监（印）制的公益事业捐赠票据。捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录。

[第 11 条 · 匿名捐赠或放弃票据的记录义务 · 查看 Lean 形式化](河北省实施《中华人民共和国红十字会法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 匿名捐赠或放弃票据的记录义务。红十字会依法接受捐赠款物时，捐赠人匿名或者放弃接受票据的，应做好相关记录 -/
def mustRecordDonation (lawfullyAccepted anonymous waivedReceipt : Bool) : Bool :=
  lawfullyAccepted && (anonymous || waivedReceipt)

theorem recordsRequiredForAnonymousOrWaivedReceipt
    (anonymous waivedReceipt : Bool) (h : (anonymous || waivedReceipt) = true) :
    mustRecordDonation true anonymous waivedReceipt = true := by
  simpa [mustRecordDonation] using h

example : mustRecordDonation true true false = true := by decide
example : mustRecordDonation true false true = true := by decide
example : mustRecordDonation true false false = false := by decide
```

</details>

### [河北省实施《中华人民共和国道路交通安全法》办法](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十条　接送中小学校学生和幼儿园幼儿的校车驾驶人，应当具有三年以上相应准驾车型的安全驾驶经历。

[第 10 条 · 校车驾驶经历要求 · 查看 Lean 形式化](河北省实施《中华人民共和国道路交通安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校车驾驶经历要求。按完成年数判断相应准驾车型的安全驾驶经历是否达到三年。 -/
def meetsSchoolBusExperience (matchingSafeYears : Nat) : Bool :=
  decide (3 ≤ matchingSafeYears)

theorem threeYearsOfMatchingExperienceQualify (years : Nat) (h : 3 ≤ years) :
    meetsSchoolBusExperience years = true := by
  simp [meetsSchoolBusExperience, h]

example : meetsSchoolBusExperience 3 = true := by decide
example : meetsSchoolBusExperience 2 = false := by decide
```

</details>

> 第十二条　公安机关交通管理部门应当在集中办理交通管理业务的场所设立信息查询窗口或者电子查询装置，有条件的可以在互联网上建立交通管理信息主页，方便群众查询办理机动车登记和申领机动车驾驶证等有关规定及相关信息。

[第 12 条 · 集中办理场所的查询设施 · 查看 Lean 形式化](河北省实施《中华人民共和国道路交通安全法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中办理场所的查询设施。集中办理交通管理业务的场所须设信息查询窗口或者电子查询装置。 -/
def meetsOnsiteQueryDuty (centralSite hasWindow hasDevice : Bool) : Bool :=
  !centralSite || hasWindow || hasDevice

def mayCreateTrafficHomepage (hasConditions : Bool) : Bool :=
  hasConditions

theorem homepageDoesNotReplaceOnsiteAccess :
    mayCreateTrafficHomepage true = true ∧
      meetsOnsiteQueryDuty true false false = false := by decide

example : meetsOnsiteQueryDuty true false true = true := by decide
example : meetsOnsiteQueryDuty true false false = false := by decide
```

</details>

### [河北省实施《中华人民共和国防洪法》办法](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360)

索引公布日 2017-09-28，施行日 2017-09-28。

> 第三十九条　在汛期内，防汛指挥车辆和抢险救灾车辆优先通行，并免交道路、桥梁、隧道的机动车辆通行费。防汛指挥车辆和抢险救灾车辆的通行标志，由省防汛指挥机构制发。

[第 39 条 · 汛期机动车辆通行费 · 查看 Lean 形式化](河北省实施《中华人民共和国防洪法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汛期机动车辆通行费。防汛指挥或抢险救灾车辆在汛期内可免交道路、桥梁和隧道的机动车辆通行费 -/
inductive FloodVehicle where
  | command | rescue | ordinary
inductive TollFacility where
  | road | bridge | tunnel | other

def floodTollExemption (season : Bool) (vehicle : FloodVehicle)
    (facility : TollFacility) : Bool :=
  season && (match vehicle with
    | .command | .rescue => true
    | .ordinary => false) && (match facility with
    | .road | .bridge | .tunnel => true
    | .other => false)

theorem rescueBridgeTollExempt :
    floodTollExemption true .rescue .bridge = true := by decide

example : floodTollExemption true .command .tunnel = true := by decide
example : floodTollExemption false .rescue .bridge = false := by decide
example : floodTollExemption true .ordinary .road = false := by decide
```

</details>

> 第四十四条　防洪、救灾资金和物资，必须专款专用、专物专用，加强审计监督，防止截留、挤占或者挪用。

[第 44 条 · 防洪救灾款物用途与监督 · 查看 Lean 形式化](河北省实施《中华人民共和国防洪法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防洪救灾款物用途与监督。核对防洪救灾资金、物资的专用情况与审计监督情况 -/
def reliefFundsAndSuppliesCompliant
    (fundsDedicated suppliesDedicated auditSupervised : Bool) : Bool :=
  fundsDedicated && suppliesDedicated && auditSupervised

theorem auditDoesNotReplaceDedicatedSupplyUse (fundsDedicated : Bool) :
    reliefFundsAndSuppliesCompliant fundsDedicated false true = false := by
  cases fundsDedicated <;> decide

example : reliefFundsAndSuppliesCompliant true true true = true := by decide
example : reliefFundsAndSuppliesCompliant true true false = false := by decide
```

</details>

### [河北省实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第四条　集会、游行、示威的主管机关是集会、游行、示威举行地的市、县公安局、城市公安分局；游行、示威路线经过两个以上区、县的，主管机关为所经过区、县的公安机关的共同上一级公安机关。

[第 4 条 · 主管机关的地域管辖 · 查看 Lean 形式化](河北省实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关的地域管辖。游行、示威路线跨两个以上区、县时，由所经区、县公安机关的共同上一级公安机关主管；通常由举行地对应公安机关主管。 -/
inductive GatheringKind where
  | assembly | march | demonstration

inductive GatheringAuthority where
  | policeAtVenue | commonNextHigherPolice
  deriving DecidableEq

def gatheringAuthority (kind : GatheringKind) (routeDistrictsOrCounties : Nat) :
    GatheringAuthority :=
  match kind with
  | .assembly => .policeAtVenue
  | .march | .demonstration =>
    if 2 ≤ routeDistrictsOrCounties then .commonNextHigherPolice else .policeAtVenue

theorem marchAcrossTwoDistricts :
    gatheringAuthority .march 2 = .commonNextHigherPolice := by decide

example : gatheringAuthority .demonstration 3 = .commonNextHigherPolice := by decide
example : gatheringAuthority .march 1 ≠ .commonNextHigherPolice := by decide
```

</details>

> 第五条　举行集会、游行、示威，必须有负责人。
> 组织领导集会、游行、示威活动的人是集会、游行、示威的负责人。负责人有两个以上的，应确定一人为主要负责人。

[第 5 条 · 集会、游行、示威的负责人 · 查看 Lean 形式化](河北省实施《中华人民共和国集会游行示威法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集会、游行、示威的负责人。组织领导活动的人是负责人；活动至少有一名负责人，负责人有两名以上时须确定一名主要负责人。 -/
def gatheringLeadershipComplies (organizerCount designatedLeadCount : Nat) : Bool :=
  decide (1 ≤ organizerCount) &&
    (if 2 ≤ organizerCount then decide (designatedLeadCount = 1) else true)

theorem twoOrganizersWithOneLead : gatheringLeadershipComplies 2 1 = true := by decide

example : gatheringLeadershipComplies 1 0 = true := by decide
example : gatheringLeadershipComplies 2 0 = false := by decide
example : gatheringLeadershipComplies 0 0 = false := by decide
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

### [河北省封山育林条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8)

国家库快照版本 4028abcc6127779301612877c48b35b8。

> 第九条　县级人民政府对封山育林区的封育范围和封育年限应当予以公告，并在封育区周界明显处树立坚固的标牌，标明工程名称、封育区范围、面积、年限、方式、措施、责任人等内容，并督促封山育林区的村民委员会或者基层单位订立护林公约。
> 封育区封育期满，经县级以上人民政府林业主管部门组织验收，达到国家规定封育成效标准的，报经同级人民政府批准并公告后，应当解除封育措施，合理开发利用。

[第 9 条 · 第二款规定的封育解除 · 查看 Lean 形式化](河北省封山育林条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的封育解除。封育期满后，由有管辖层级的林业主管部门组织验收，验收达到国家标准，再报同级人民政府批准并公告。 -/
def mustRelease (expired inspected meetsStandard approved announced : Bool) : Bool :=
  expired && inspected && meetsStandard && approved && announced

theorem release_iff_announced_after_approval (announced : Bool) :
    mustRelease true true true true announced = announced := rfl

example : mustRelease true true true true true = true := rfl
example : mustRelease true true false true true = false := rfl
example : mustRelease true true true true false = false := rfl
```

</details>

> 第二十一条　封山育林形成的生态公益林，应当按照其对生态的影响程度，列入森林生态效益补偿范围。

[第 21 条 · 应当列入森林生态效益补偿范围的对象 · 查看 Lean 形式化](河北省封山育林条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应当列入森林生态效益补偿范围的对象。由封山育林形成的生态公益林，应按照其对生态的影响程度列入森林生态效益补偿范围。 -/
def mustIncludeInCompensationByImpact (formedByClosure publicWelfareForest : Bool) : Bool :=
  formedByClosure && publicWelfareForest

theorem compensation_requires_public_welfare_forest (publicWelfareForest : Bool) :
    mustIncludeInCompensationByImpact true publicWelfareForest = publicWelfareForest := rfl

example : mustIncludeInCompensationByImpact true true = true := rfl
example : mustIncludeInCompensationByImpact false true = false := rfl
example : mustIncludeInCompensationByImpact true false = false := rfl
```

</details>

### [河北省居家养老服务条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b)

索引公布日 2016-12-02。

> 第五条　居家养老服务主要包括以下内容：
> （一）为老年人提供生活照料、餐饮配送、保洁、助浴、辅助出行等家政服务；
> （二）为老年人提供健康体检、家庭病床、医疗康复和护理等医疗卫生服务；
> （三）为老年人提供关怀访视、生活陪伴、心理咨询、不良情绪干预、临终关怀等精神慰藉服务；
> （四）为老年人提供安全指导、紧急救援服务；
> （五）为老年人提供法律咨询和法律援助服务；
> （六）开展有益于老年人身心健康的文化娱乐、体育健身、休闲养生等活动。

[第 5 条 · 第五项与第六项 · 查看 Lean 形式化](河北省居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项与第六项。法律咨询、法律援助和文体休闲活动是居家养老服务所列内容。 -/
inductive SelectedService where
  | legalConsultation | legalAid | culturalRecreation | fitness | leisureWellness | other
  deriving DecidableEq

def selectedArticleItem : SelectedService → Option Nat
  | .legalConsultation | .legalAid => some 5
  | .culturalRecreation | .fitness | .leisureWellness => some 6
  | .other => none

theorem legalServicesShareItem :
    selectedArticleItem .legalConsultation = selectedArticleItem .legalAid ∧
    selectedArticleItem .legalAid ≠ selectedArticleItem .fitness := by decide

example : selectedArticleItem .legalAid = some 5 := by decide
example : selectedArticleItem .other ≠ some 6 := by decide
```

</details>

> 第十四条　政府投资建设的居家养老服务设施可以引入家政、物业等社会力量，通过委托运营、公开招标等方式运营。

[第 14 条 · 政府投资设施的两种列举运营方式 · 查看 Lean 形式化](河北省居家养老服务条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资设施的两种列举运营方式。政府投资建设的设施可以引入家政、物业等社会力量，通过委托运营、公开招标等方式运营。 -/
def listedOperation (governmentInvestment socialParticipation entrustment publicTender : Bool) : Bool :=
  governmentInvestment && socialParticipation && (entrustment || publicTender)

theorem eitherListedOperationMode (entrustment publicTender : Bool) :
    listedOperation true true entrustment publicTender = true ↔
      entrustment = true ∨ publicTender = true := by
  simp [listedOperation]

example : listedOperation true true false true = true := by decide
example : listedOperation true false true true = false := by decide
```

</details>

### [河北省工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d)

索引公布日 2018-07-27，施行日 2018-12-01。

> 第十四条　工会劳动法律监督委员会委员、工会劳动法律监督员不得徇私舞弊，不得干扰用人单位的正常生产秩序，不得泄露在履职过程中知悉的个人隐私和用人单位的商业秘密。

[第 14 条 · 监督人员履职规范 · 查看 Lean 形式化](河北省工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督人员履职规范。委员和监督员不得徇私舞弊、干扰正常生产秩序或泄露履职中知悉的个人隐私和商业秘密 -/
def conductComplies (favoritism disruption privacyDisclosure secretDisclosure : Bool) : Bool :=
  !(favoritism || disruption || privacyDisclosure || secretDisclosure)

theorem businessSecretDisclosureFails (favoritism disruption privacyDisclosure : Bool) :
    conductComplies favoritism disruption privacyDisclosure true = false := by
  cases favoritism <;> cases disruption <;> cases privacyDisclosure <;> decide

example : conductComplies false false false false = true := by decide
example : conductComplies false false true false = false := by decide
```

</details>

> 第二十六条　职工申请仲裁、提起诉讼时需要使用工会实施劳动法律监督获取的有关资料的，在不违反保密规定的情况下，工会应当向职工无偿提供。

[第 26 条 · 职工无偿取得监督资料 · 查看 Lean 形式化](河北省工会劳动法律监督条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工无偿取得监督资料。职工申请仲裁或提起诉讼时需要使用工会监督获取的有关资料，且提供资料不违反保密规定的，工会负有无偿提供义务 -/
def freeProvisionRequired (arbitration litigation needsSupervisionRecords confidentialityPermits : Bool) : Bool :=
  (arbitration || litigation) && needsSupervisionRecords && confidentialityPermits

theorem confidentialityBarsFreeProvisionDuty (arbitration litigation needsSupervisionRecords : Bool) :
    freeProvisionRequired arbitration litigation needsSupervisionRecords false = false := by
  cases arbitration <;> cases litigation <;> cases needsSupervisionRecords <;> decide

example : freeProvisionRequired false true true true = true := by decide
example : freeProvisionRequired true false true true = true := by decide
example : freeProvisionRequired false false true true = false := by decide
```

</details>

### [河北省平安建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e)

索引公布日 2024-09-25，施行日 2024-11-01。

> 第二十一条　各级人民政府及有关部门、人民法院、人民检察院应当坚持和发展新时代“枫桥经验”，建立健全矛盾纠纷多元化解机制，发挥和解、调解、公证、仲裁、行政裁决、行政复议、诉讼的作用，推动“一站式”矛盾纠纷化解平台建设，促进矛盾纠纷及时有效化解。

[第 21 条 · 矛盾纠纷多元化解 · 查看 Lean 形式化](河北省平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矛盾纠纷多元化解。各级政府及有关部门、法院和检察院承担完善多元化解机制和推动一站式平台的义务。 -/
inductive Actor where
  | government | relevantDepartment | court | procuratorate | other

def covered : Actor → Bool
  | .other => false
  | _ => true

def dutiesSatisfied (actor : Actor) (mechanism platform : Bool) : Bool :=
  !covered actor || (mechanism && platform)

theorem courtMissingPlatform : dutiesSatisfied .court true false = false := by decide

example : dutiesSatisfied .procuratorate true true = true := by decide
example : dutiesSatisfied .government false true = false := by decide
```

</details>

> 第三十九条　人民法院、人民检察院、公安机关等单位在办案中应当坚持司法为民、公正司法，严格落实司法责任制，防止因案件办理引发新的矛盾风险。

[第 39 条 · 办案中的司法责任 · 查看 Lean 形式化](河北省平安建设条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办案中的司法责任。列举办案单位在办案中应贯彻司法为民、公正司法和司法责任制。 -/
inductive CaseActor where
  | court | procuratorate | publicSecurity | other

def listed : CaseActor → Bool
  | .other => false
  | _ => true

def caseDutiesSatisfied (actor : CaseActor) (handlingCase publicService fairness accountability : Bool) : Bool :=
  !(listed actor && handlingCase) || (publicService && fairness && accountability)

theorem procuratorateMissingPublicService :
    caseDutiesSatisfied .procuratorate true false true true = false := by decide

example : caseDutiesSatisfied .court true true true true = true := by decide
example : caseDutiesSatisfied .court true true false true = false := by decide
```

</details>

### [河北省建筑条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第四十七条　除法律、法规另有规定的外，委托人可以根据需要，自主选择建筑中介服务机构。任何单位和个人不得以任何方式为委托人指定建筑中介服务机构，不得违法限制或者排斥取得相应资质的建筑中介服务机构从事建筑中介服务活动。

[第 47 条 · 首句的自主选择权 · 查看 Lean 形式化](河北省建筑条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的自主选择权。在无其他法律法规特别规定时，委托人可根据需要自主选机构 -/
def mayChooseIntermediary (needsService specialRule : Bool) : Bool :=
  needsService && !specialRule

theorem choiceWithoutSpecialRule : mayChooseIntermediary true false = true := rfl

example : mayChooseIntermediary false false = false := rfl
example : mayChooseIntermediary true true = false := rfl
```

</details>

> 第五十六条　违反本条例第十八条第二款规定，招标人在招标文件中规定中标人提交履约保证金，中标人拒不提交的，视为放弃中标项目，给招标人造成损失的，应当承担赔偿责任；中标人提交了履约保证金或其他形式履约担保，而招标人未按规定提交支付担保，给中标人造成损失的，应当承担赔偿责任。

[第 56 条 · 招标人对中标人的赔偿 · 查看 Lean 形式化](河北省建筑条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招标人对中标人的赔偿。中标人已提交履约保证金或其他履约担保，招标人未按规定提交支付担保并给中标人造成损失的，应赔偿 -/
def tendererMustCompensate (deposit otherSecurity paymentSecuritySubmitted lossCaused : Bool) : Bool :=
  (deposit || otherSecurity) && !paymentSecuritySubmitted && lossCaused

theorem eitherPerformanceSecuritySuffices (deposit otherSecurity : Bool) :
    tendererMustCompensate deposit otherSecurity false true = (deposit || otherSecurity) := by
  cases deposit <;> cases otherSecurity <;> rfl

example : tendererMustCompensate false true false true = true := rfl
example : tendererMustCompensate true false true true = false := rfl
example : tendererMustCompensate true false false false = false := rfl
```

</details>

### [河北省征兵工作条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303)

索引公布日 2024-07-25，施行日 2024-08-01。

> 第三十七条　公示期满，县级人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，通知其户籍所在地的户口登记机关。新兵自批准入伍之日起，按照规定享受现役军人有关待遇保障。新兵家属享受法律法规规定的义务兵家庭优待金和其他优待保障。

[第 37 条 · 条末义务兵家庭优待金及其他优待保障 · 查看 Lean 形式化](河北省征兵工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条末义务兵家庭优待金及其他优待保障。新兵家属依法律法规享受义务兵家庭优待金和其他优待保障，此处分别抽象两类受相应法律法规约束的权益 -/
def familyBenefitKinds (recruitFamily allowanceProvided otherBenefitsProvided : Bool) : Bool × Bool :=
  (recruitFamily && allowanceProvided, recruitFamily && otherBenefitsProvided)

theorem bothFamilyBenefits (allowanceProvided otherBenefitsProvided : Bool)
    (h : familyBenefitKinds true allowanceProvided otherBenefitsProvided = (true, true)) :
    allowanceProvided = true ∧ otherBenefitsProvided = true := by
  simpa [familyBenefitKinds] using h

example : familyBenefitKinds true true true = (true, true) := by decide
example : familyBenefitKinds false true true = (false, false) := by decide
```

</details>

> 第三十九条　在征集期间，应征公民被征集服现役，同时被机关、团体、企业事业组织招录或者聘用的，应当优先履行服兵役义务；有关机关、团体、企业事业组织应当支持其应征入伍，有条件的应当允许其延后入职。
> 被批准服现役的应征公民，是机关、团体、企业事业组织工作人员的，由原单位发给离职当月的全部工资、奖金以及各种补贴。
> 被批准服现役的应征公民，是普通高等学校学生的，按照国家和本省有关规定享受优惠政策。

[第 39 条 · 第二款离职当月的工资、奖金及补贴 · 查看 Lean 形式化](河北省征兵工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款离职当月的工资、奖金及补贴。经批准服现役的机关、团体或企业事业组织工作人员，由原单位发给离职当月的全部工资、奖金以及各种补贴 -/
def departurePaySatisfied (approved employedByCoveredOrganization
    fullWages fullBonuses fullSubsidies : Bool) : Bool :=
  !(approved && employedByCoveredOrganization) || (fullWages && fullBonuses && fullSubsidies)

theorem missingSubsidiesFailsPayment (fullWages fullBonuses : Bool) :
    departurePaySatisfied true true fullWages fullBonuses false = false := by
  simp [departurePaySatisfied]

example : departurePaySatisfied true true true true true = true := by decide
example : departurePaySatisfied true true true true false = false := by decide
```

</details>

### [河北省律师执业保障和规范条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f)

索引公布日 2017-09-28，施行日 2017-12-01。

> 第三十一条　律师承办业务，应当服从律师事务所对受理业务进行的利益冲突审查及决定，由律师事务所统一接受委托，与委托人签订书面委托合同，按照国家和本省有关规定统一收取费用并如实入账，依法纳税。不得私自接受委托、收取费用，不得接受委托人财物或者其他利益。

[第 31 条 · 律师承办业务的委托与收费 · 查看 Lean 形式化](河北省律师执业保障和规范条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 律师承办业务的委托与收费。检查事务所利益冲突审查及决定的服从情况、统一受托、书面合同、依规统一收费并如实入账、依法纳税，以及三项禁止行为。 -/
structure EngagementFacts where
  obeysConflictReview : Bool
  firmAccepts : Bool
  writtenContract : Bool
  firmCollectsCompliantly : Bool
  recordsFeesAccurately : Bool
  taxesPaidLawfully : Bool
  privateEngagement : Bool
  privateFee : Bool
  acceptsClientBenefits : Bool

def meetsEngagementRules (f : EngagementFacts) : Bool :=
  f.obeysConflictReview && f.firmAccepts && f.writtenContract &&
  f.firmCollectsCompliantly && f.recordsFeesAccurately && f.taxesPaidLawfully &&
  !f.privateEngagement && !f.privateFee && !f.acceptsClientBenefits

theorem privateEngagementOrFeeFails (f : EngagementFacts)
    (h : f.privateEngagement = true ∨ f.privateFee = true) :
    meetsEngagementRules f = false := by
  rcases h with h | h <;> simp [meetsEngagementRules, h]

example : meetsEngagementRules ⟨true, true, true, true, true, true, false, false, false⟩ =
    true := by decide
example : meetsEngagementRules ⟨true, true, true, true, true, true, false, false, true⟩ =
    false := by decide
```

</details>

> 第四十条　公职律师、公司律师可以受所在单位委托，代表所在单位从事法律服务，不得从事有偿法律服务，不得在律师事务所等法律服务机构兼职，不得以律师身份办理所在单位以外的法律事务。
> 法律援助律师办理援助案件不得收取任何财物，不得从事有偿法律服务，不得以法律援助律师名义办理与法律援助无关的事项。

[第 40 条 · 公职和公司律师从事法律服务及法律援助律师的行为限制 · 查看 Lean 形式化](河北省律师执业保障和规范条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公职和公司律师从事法律服务及法律援助律师的行为限制。分别检查公职或公司律师是否受本单位委托代表本单位、提供有偿服务、在法律服务机构兼职或以律师身份办理单位外事务，以及法律援助律师的三项限制。 -/
def unitRepresentationAllowed
    (entrusted representsUnit paid outsidePartTime outsideMatter : Bool) : Bool :=
  entrusted && representsUnit && !paid && !outsidePartTime && !outsideMatter

def legalAidRestrictionsMet
    (takesPropertyInAidCase paid unrelatedInAidName : Bool) : Bool :=
  !takesPropertyInAidCase && !paid && !unrelatedInAidName

theorem paidServiceFailsBothChecks
    (entrusted representsUnit outsidePartTime outsideMatter takesPropertyInAidCase
      unrelatedInAidName : Bool) :
    unitRepresentationAllowed entrusted representsUnit true outsidePartTime outsideMatter =
      false ∧ legalAidRestrictionsMet takesPropertyInAidCase true unrelatedInAidName =
      false := by
  simp [unitRepresentationAllowed, legalAidRestrictionsMet]

example : unitRepresentationAllowed true true false false false = true ∧
    legalAidRestrictionsMet false false false = true := by decide
example : unitRepresentationAllowed true true false true false = false ∧
    legalAidRestrictionsMet false false true = false := by decide
```

</details>

### [河北省志愿服务条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十一条　实行志愿者登记注册制度。
> 志愿者可以在志愿服务信息系统平台自行注册或者经本人同意，由其所属的志愿服务组织代为注册，成为注册志愿者。
> 志愿服务组织临时招募的个人，在当次志愿服务中享有与注册志愿者相同的权利，履行相同的义务。

[第 11 条 · 志愿者登记注册及临时招募人员在当次服务中的待遇 · 查看 Lean 形式化](河北省志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿者登记注册及临时招募人员在当次服务中的待遇。通过信息系统平台自行注册或由所属组织经本人同意代为注册；组织临时招募的人员在当次服务中适用相同权利和义务。 -/
def qualifiesAsRegistered (selfRegistered organizationRegistered consented : Bool) : Bool :=
  selfRegistered || (organizationRegistered && consented)

def hasSameServiceRightsAndDuties (registered temporarilyRecruited inThatService : Bool) : Bool :=
  registered || (temporarilyRecruited && inThatService)

theorem registrationRoutes :
    qualifiesAsRegistered true false false = true ∧
    qualifiesAsRegistered false true true = true := by decide

example : qualifiesAsRegistered false true false = false := by decide
example : hasSameServiceRightsAndDuties false true true = true := by decide
example : hasSameServiceRightsAndDuties false true false = false := by decide
```

</details>

> 第四十四条　志愿服务基金应当用于：
> （一）对志愿服务活动的资助；
> （二）对因从事志愿服务活动遇到特殊困难的志愿者的救助；
> （三）对开展志愿服务做出贡献的组织和志愿者的奖励；
> （四）法律、法规和基金会章程规定的其他事项。

[第 44 条 · 志愿服务基金用途 · 查看 Lean 形式化](河北省志愿服务条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务基金用途。资助志愿服务活动，救助因从事志愿服务活动遇到特殊困难的志愿者，奖励作出贡献的组织和志愿者，以及法律、法规和基金会章程规定的其他事项。 -/
inductive VolunteerFundUse where
  | serviceFunding
  | relief (specialHardship causedByService : Bool)
  | reward (contributedToService : Bool)
  | other (prescribedUse : Bool)

def isPermittedFundUse (use : VolunteerFundUse) : Bool :=
  match use with
  | .serviceFunding => true
  | .relief specialHardship causedByService => specialHardship && causedByService
  | .reward contributedToService => contributedToService
  | .other prescribedUse => prescribedUse

theorem reliefRequiresCausalLink (specialHardship : Bool) :
    isPermittedFundUse (.relief specialHardship false) = false := by
  cases specialHardship <;> decide

example : isPermittedFundUse (.relief true true) = true := by decide
example : isPermittedFundUse (.relief false true) = false := by decide
example : isPermittedFundUse (.reward false) = false := by decide
```

</details>

### [河北省技术市场条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十二条　职务技术成果应当依法进行交易，经成果所有权单位允许，方可转让、许可职务技术成果。
> 法人或者其他组织的工作人员在完成本职工作和不侵犯所在单位技术权益及经济利益的前提下，可以依法转让、许可非职务技术成果，可以利用自己的技术和相关知识在业余时间进行技术开发、技术咨询、技术服务活动。

[第 12 条 · 职务和非职务技术成果交易 · 查看 Lean 形式化](河北省技术市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务和非职务技术成果交易。职务技术成果的转让、许可须经成果所有权单位允许，非职务技术成果的相应活动须完成本职工作并维护单位技术权益和经济利益，两类均以依法进行为条件 -/
def mayTransferOrLicense (serviceResult lawfully ownerAllows workCompleted
    respectsTechnicalRights respectsEconomicInterests : Bool) : Bool :=
  lawfully && (if serviceResult then ownerAllows
    else workCompleted && respectsTechnicalRights && respectsEconomicInterests)

theorem technicalRightsRequiredForNonServiceTransfer
    (lawfully ownerAllows workCompleted respectsEconomicInterests : Bool) :
    mayTransferOrLicense false lawfully ownerAllows workCompleted false
      respectsEconomicInterests = false := by
  cases lawfully <;> cases workCompleted <;> rfl

example : mayTransferOrLicense true true true false false false = true := rfl
example : mayTransferOrLicense false true false true true true = true := rfl
example : mayTransferOrLicense true true false true true true = false := rfl
example : mayTransferOrLicense false true true true true false = false := rfl
```

</details>

> 第十六条　技术合同认定登记实行自愿申请原则。
> 技术合同生效后，当事人可以持技术合同认定登记表、书面的技术合同文本和有关附件，向其纳税所在地的技术合同认定登记机构申请认定登记。
> 同一技术合同在本省行政区域内只能认定登记一次。

[第 16 条 · 技术合同认定登记 · 查看 Lean 形式化](河北省技术市场条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术合同认定登记。区分自愿提出申请的条件和省内同一合同只能认定登记一次的限制 -/
def mayApplyForContractRegistration (voluntary contractEffective hasForm hasWrittenContract
    hasAttachments atTaxLocation : Bool) : Bool :=
  voluntary && contractEffective && hasForm && hasWrittenContract && hasAttachments &&
    atTaxLocation

def allowsAdditionalRegistration (previousRegistrationsInProvince : Nat) : Bool :=
  previousRegistrationsInProvince == 0

theorem registeredContractCannotRegisterAgain (previousRegistrationsInProvince : Nat)
    (registered : 0 < previousRegistrationsInProvince) :
    allowsAdditionalRegistration previousRegistrationsInProvince = false := by
  cases previousRegistrationsInProvince with
  | zero => exact (Nat.lt_irrefl 0 registered).elim
  | succ n => rfl

example : mayApplyForContractRegistration true true true true true true = true := rfl
example : mayApplyForContractRegistration true true false true true true = false := rfl
example : allowsAdditionalRegistration 0 = true := rfl
example : allowsAdditionalRegistration 1 = false := rfl
```

</details>

### [河北省推进京津冀社会保障卡一卡通规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b)

索引公布日 2024-09-25，施行日 2024-09-25。

> 第十三条　京津冀社会保障卡持卡人可以凭社会保障卡，在纳入应用项目清单的图书馆、博物馆、旅游景区、公园等文化和旅游场所入馆借阅、入馆参观、入园游览。

[第 13 条 · 凭卡使用清单内的文化和旅游场所服务 · 查看 Lean 形式化](河北省推进京津冀社会保障卡一卡通规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 凭卡使用清单内的文化和旅游场所服务。京津冀社会保障卡持卡人须凭卡，场所须纳入应用项目清单，方可适用本条所列文化和旅游服务 -/
def canUseVenueService (regionalCardholder cardPresented venueListed : Bool) : Bool :=
  regionalCardholder && cardPresented && venueListed

theorem presentedCardStillRequiresListedVenue (venueListed : Bool) :
    canUseVenueService true true venueListed = venueListed := rfl

example : canUseVenueService true true true = true := rfl
example : canUseVenueService true true false = false := rfl
example : canUseVenueService true false true = false := rfl
```

</details>

> 第十七条　国家和本省确定应当使用社会保障卡的领域，不再发放功能重复的民生服务卡（码）。国家另有发卡（码）要求的，按照规定实现融合使用，推动多卡集成、多码融合、一码通用。

[第 17 条 · 停止重复发卡和国家另有发卡要求时的处理 · 查看 Lean 形式化](河北省推进京津冀社会保障卡一卡通规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停止重复发卡和国家另有发卡要求时的处理。在确定使用社会保障卡的领域，不再发放功能重复的民生服务卡或码。有国家另行发卡或发码要求时，按规定融合使用 -/
inductive IssuanceRule where
  | integrateAsPrescribed
  | discontinueDuplicate
  | neitherSpecified
  deriving DecidableEq

def article17Rule (designatedField duplicateFunctions nationalIssuanceRequired : Bool) :
    IssuanceRule :=
  if nationalIssuanceRequired then .integrateAsPrescribed
  else if designatedField && duplicateFunctions then .discontinueDuplicate
  else .neitherSpecified

theorem nationalRequirementTakesPrecedenceForDuplicateFunctions (designatedField : Bool) :
    article17Rule designatedField true true = .integrateAsPrescribed := rfl

example : article17Rule true true false = .discontinueDuplicate := rfl
example : article17Rule true true true = .integrateAsPrescribed := rfl
example : article17Rule true false false = .neitherSpecified := rfl
example : article17Rule false true false = .neitherSpecified := rfl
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

### [河北省数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015)

索引公布日 2022-05-27，施行日 2022-07-01。

> 第三十一条　县级以上人民政府及其发展改革、工业和信息化、商务等部门应当围绕当地数字经济发展需求，加强数字经济相关产业项目谋划、储备、引进、建设、投产全环节、全链条管理，优化招商引资各项服务，培育和引进技术水平高、带动能力强、聚集效应好的数字经济龙头企业，延伸产业链条，吸引配套产业，完善数字产业体系。

[第 31 条 · 数字经济相关产业项目管理环节 · 查看 Lean 形式化](河北省数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字经济相关产业项目管理环节。项目全环节管理涵盖谋划、储备、引进、建设、投产。 -/
def coversProjectStages
    (planning reserve introduction construction operation : Bool) : Bool :=
  planning && reserve && introduction && construction && operation

theorem missing_operation_breaks_project_coverage (p r i c : Bool) :
    coversProjectStages p r i c false = false := by
  simp [coversProjectStages]

example : coversProjectStages true true true true true = true := by decide
example : coversProjectStages true false true true true = false := by decide
```

</details>

> 第六十六条　县级以上网信部门，县级以上人民政府及其教育、工业和信息化、人力资源和社会保障等部门应当构建覆盖全民、城乡融合、公平一致、可持续、有韧性的数字素养与技能发展培育体系，推动数字教育资源、数字技能培训、数字产品和信息服务高质量发展和开放共享，加强数字技术、知识以及有关法律、法规的宣传，鼓励新闻媒体开展公益性宣传，推动建成全民终身数字学习体系，提高全民数字素养与技能。

[第 66 条 · 数字素养与技能发展培育体系属性 · 查看 Lean 形式化](河北省数字经济促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字素养与技能发展培育体系属性。培育体系应同时覆盖全民、城乡融合、公平一致、可持续且有韧性。 -/
def meetsTrainingSystemFeatures
    (universal integrated equitable sustainable resilient : Bool) : Bool :=
  universal && integrated && equitable && sustainable && resilient

theorem required_system_features_include_access_and_integration
    (u i e s r : Bool) (h : meetsTrainingSystemFeatures u i e s r = true) :
    u = true ∧ i = true := by
  simp [meetsTrainingSystemFeatures] at h
  exact ⟨h.1.1.1.1, h.1.1.1.2⟩

example : meetsTrainingSystemFeatures true true true true true = true := by decide
example : meetsTrainingSystemFeatures true false true true true = false := by decide
```

</details>

### [河北省文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54)

索引公布日 2019-05-30，施行日 2019-09-01。

> 第十二条　村民应当践行村规民约，保护生态环境，促进移风易俗，树立文明乡风，养成文明健康生活方式，自觉遵守下列规定：
> （一）保持村庄街道卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物；
> （二）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；
> （三）遵守道路安全规定，不在公路打场晒粮；
> （四）妥善处理秸秆，不露天焚烧秸秆和杂物；
> （五）法律、法规的其他规定。

[第 12 条 · 第二项的圈养要求 · 查看 Lean 形式化](河北省文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的圈养要求。村民圈养家禽家畜时须保持圈舍卫生且不影响周边生活环境 -/
def villageLivestockCompliant (confined clean affectsSurroundings : Bool) : Bool :=
  confined && clean && !affectsSurroundings

theorem cleanEnclosureInsufficientWhenDisturbingNeighbors (confined : Bool) :
    villageLivestockCompliant confined true true = false := by
  simp [villageLivestockCompliant]

example : villageLivestockCompliant true true false = true := by decide
example : villageLivestockCompliant false true false = false := by decide
example : villageLivestockCompliant true false false = false := by decide
```

</details>

> 第十四条　公民应当文明旅游，自觉遵守下列规定：
> （一）尊重当地风俗习惯、文化传统和宗教信仰；
> （二）爱护英雄烈士纪念设施，不从事有损纪念英雄烈士环境和氛围的活动；
> （三）保护文物古迹、风景名胜等旅游资源；
> （四）服从景区景点管理，爱护景区景点公共设施；
> （五）法律、法规的其他规定。

[第 14 条 · 第四项的景区行为要求 · 查看 Lean 形式化](河北省文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项的景区行为要求。进入景区景点旅游时需兼顾服从管理与爱护该处公共设施 -/
def scenicSiteCompliant (followsManagement protectsPublicFacilities : Bool) : Bool :=
  followsManagement && protectsPublicFacilities

theorem touristComplianceRequiresCareAndObservance
    (followsManagement protectsPublicFacilities : Bool)
    (h : scenicSiteCompliant followsManagement protectsPublicFacilities = true) :
    followsManagement = true ∧ protectsPublicFacilities = true :=
  Bool.and_eq_true_iff.mp h

example : scenicSiteCompliant true true = true := by decide
example : scenicSiteCompliant true false = false := by decide
example : scenicSiteCompliant false true = false := by decide
```

</details>

### [河北省新能源发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db)

索引公布日 2023-09-21，施行日 2023-11-01。

> 第十二条　新能源发展相关规划应当纳入国土空间规划，符合生态环境保护规划。电力规划、电网规划等专项规划应当与新能源发展相关规划衔接。

[第 12 条 · 新能源发展相关规划及电力、电网专项规划 · 查看 Lean 形式化](河北省新能源发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新能源发展相关规划及电力、电网专项规划。新能源发展相关规划应纳入国土空间规划并符合生态环境保护规划，电力和电网规划应与其衔接 -/
def planningCoordination
    (spatialInclusion ecologicalConformity powerAlignment gridAlignment : Bool) : Bool :=
  spatialInclusion && ecologicalConformity && powerAlignment && gridAlignment

theorem spatialInclusionRequired (ecologicalConformity powerAlignment gridAlignment : Bool) :
    planningCoordination false ecologicalConformity powerAlignment gridAlignment = false := by
  simp [planningCoordination]

example : planningCoordination true true true true = true := by decide
example : planningCoordination true true true false = false := by decide
```

</details>

> 第十七条　新能源开发建设应当做好规划选址、资源测评、建设条件论证、市场需求分析等相关准备，符合用地、用林、用草、用海等规定以及河湖和湿地管理、生态环境保护等有关要求。

[第 17 条 · 新能源开发建设的四项列明准备 · 查看 Lean 形式化](河北省新能源发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新能源开发建设的四项列明准备。开发建设应做好规划选址、资源测评、建设条件论证和市场需求分析 -/
def listedPreparationsComplete
    (siteSelection resourceAssessment constructionStudy marketAnalysis : Bool) : Bool :=
  siteSelection && resourceAssessment && constructionStudy && marketAnalysis

theorem resourceAssessmentCompletesListedPreparation (resourceAssessment : Bool) :
    listedPreparationsComplete true resourceAssessment true true = resourceAssessment := by
  simp [listedPreparationsComplete]

example : listedPreparationsComplete true true true true = true := by decide
example : listedPreparationsComplete true true false true = false := by decide
```

</details>

### [河北省新闻工作管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334)

国家库快照版本 4028abcc61277793016128754da53334。

> 第十四条　新闻单位建立记者站，由省新闻出版行政管理部门审批。
> 省新闻出版行政管理部门自收到建立记者站的申请之日起二十日内作出批准或者不予批准的决定

[第 14 条 · 新闻单位设立记者站的审批决定 · 查看 Lean 形式化](河北省新闻工作管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻单位设立记者站的审批决定。省新闻出版行政管理部门应于收到申请之日起二十日内作出批准或不予批准决定 -/
inductive StationDecision where
  | pending | approved | denied

def stationDecisionCheck (byProvincialPressAuthority : Bool)
    (elapsedDays : Nat) (decision : StationDecision) : Bool :=
  match decision with
  | .pending => false
  | .approved | .denied => byProvincialPressAuthority && decide (elapsedDays ≤ 20)

theorem provincialApprovalTimelyIff (elapsedDays : Nat) :
    stationDecisionCheck true elapsedDays .approved = true ↔ elapsedDays ≤ 20 := by
  simp [stationDecisionCheck]

example : stationDecisionCheck true 20 .denied = true := rfl
example : stationDecisionCheck true 21 .approved = false := rfl
example : stationDecisionCheck false 20 .approved = false := rfl
```

</details>

> 第十五条　记者站是新闻单位派出的专门从事新闻采集、组稿、通联业务的机构，不具有法人资格，不得从事广告和其他经营活动。

[第 15 条 · 记者站的业务范围 · 查看 Lean 形式化](河北省新闻工作管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 记者站的业务范围。记者站专门从事新闻采集、组稿和通联，不得从事广告及其他经营活动 -/
inductive StationActivity where
  | newsGathering | commissioning | liaison | advertising | otherBusiness

def stationActivityListed : StationActivity → Bool
  | .newsGathering | .commissioning | .liaison => true
  | .advertising | .otherBusiness => false

theorem businessActivitiesExcluded :
    stationActivityListed .advertising = false ∧
    stationActivityListed .otherBusiness = false :=
  ⟨rfl, rfl⟩

example : stationActivityListed .commissioning = true := rfl
example : stationActivityListed .advertising = false := rfl
```

</details>

### [河北省旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e)

国家库快照版本 4028abcc612777930161281edc3b603e。

> 第二十六条　旅游者与旅游经营者发生争议或者认为其合法权益受到侵害时，可以通过下列途径解决:
> （一）双方协商；
> （二）向消费者协会、旅游投诉受理机构或者有关调解组织申请调解；
> （三）向旅游、工商行政、价格和公安等主管部门投诉；
> （四）旅游合同中约定有仲裁条款或者有书面仲裁协议的，提请仲裁机构仲裁；
> （五）向人民法院提起诉讼。

[第 26 条 · 旅游争议的仲裁途径 · 查看 Lean 形式化](河北省旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游争议的仲裁途径。发生争议或旅游者认为权益受到侵害时，合同仲裁条款或者书面仲裁协议任一存在即可满足该条所列仲裁条件。 -/
def tourismArbitrationAvailable (dispute claimedInfringement
    contractClause writtenAgreement : Bool) : Bool :=
  (dispute || claimedInfringement) && (contractClause || writtenAgreement)

theorem writtenAgreementSufficesForDispute (contractClause : Bool) :
    tourismArbitrationAvailable true false contractClause true = true := by
  simp [tourismArbitrationAvailable]

example : tourismArbitrationAvailable false true true false = true := by decide
example : tourismArbitrationAvailable true true false false = false := by decide
example : tourismArbitrationAvailable false false true true = false := by decide
```

</details>

> 第二十九条　旅游者在接受旅行社提供服务过程中，由于其他旅游经营者原因致使合法权益受到损害，有下列情形之一，旅行社应当先行赔偿旅游者的损失，经协商可以当场处理的除外：
> （一）旅行社安排的住宿，因住宿经营者原因低于合同约定等级档次的；
> （二）旅行社安排的交通工具，因交通运输经营者原因低于合同约定等级档次的；
> （三）旅行社安排的景区，因景区原因不能游览的；
> （四）旅行社安排的餐饮，因餐饮经营者原因造成质价不符的；
> （五）在与旅行社书面合同约定的购物场所购买的是假冒、不合格、过期、变质商品的。

[第 29 条 · 旅行社先行赔偿及当场处理例外 · 查看 Lean 形式化](河北省旅游条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅行社先行赔偿及当场处理例外。接受旅行社服务期间因其他旅游经营者原因受损，且属于所列五类情形之一的，旅行社应先行赔偿，经协商可当场处理的除外。 -/
def travelAgencyAdvanceCompensation (receivingService harmedByOtherOperator
    lodgingBelowContract transportBelowContract scenicSiteUnavailable
    mealValueMismatch defectiveGoodsAtAgreedShop negotiableOnSite : Bool) : Bool :=
  receivingService && harmedByOtherOperator &&
    (lodgingBelowContract || transportBelowContract || scenicSiteUnavailable ||
      mealValueMismatch || defectiveGoodsAtAgreedShop) && !negotiableOnSite

theorem negotiatedImmediateResolutionExcepts (lodging transport scenic meal shopping : Bool) :
    travelAgencyAdvanceCompensation true true lodging transport scenic meal shopping true =
      false := by
  simp [travelAgencyAdvanceCompensation]

example : travelAgencyAdvanceCompensation true true false true false false false false =
    true := by decide
example : travelAgencyAdvanceCompensation true true false true false false false true =
    false := by decide
example : travelAgencyAdvanceCompensation true false true false false false false false =
    false := by decide
```

</details>

### [河北省机动车和非道路移动机械排放污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第十九条　倡导环保驾驶，鼓励机动车使用人在不影响通行且需停车三分钟以上的情况下熄灭发动机。

[第 19 条 · 机动车停车熄火倡导 · 查看 Lean 形式化](河北省机动车和非道路移动机械排放污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车停车熄火倡导。不影响通行且需停车至少三分钟的情形属于本条熄火倡导范围。 -/
def shutdownEncouraged (parkingMinutes : Nat) (passageUnaffected : Bool) : Bool :=
  passageUnaffected && decide (3 ≤ parkingMinutes)

theorem exactlyThreeMinutesQualifiesWhenUnobstructed (passageUnaffected : Bool)
    (h : passageUnaffected = true) :
    shutdownEncouraged 3 passageUnaffected = true := by
  simp [shutdownEncouraged, h]

example : shutdownEncouraged 3 true = true := by decide
example : shutdownEncouraged 2 true = false := by decide
example : shutdownEncouraged 3 false = false := by decide
```

</details>

> 第三十一条　本省实施非道路移动机械使用登记管理制度。非道路移动机械应当检测合格后进行信息编码登记。生态环境主管部门建立非道路移动机械信息管理平台，会同有关部门制定本省非道路移动机械使用登记管理规定。
> 交通运输、住房城乡建设、水行政、城市管理等部门应当督促所有人或者使用人对使用的非道路移动机械在信息管理平台上进行信息编码登记。

[第 31 条 · 非道路移动机械信息编码登记 · 查看 Lean 形式化](河北省机动车和非道路移动机械排放污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非道路移动机械信息编码登记。登记须先通过检测，新登记还须完成信息编码登记手续。 -/
def registrationMeetsRequirements (passedBeforeRegistration recordedWithCode : Bool) : Bool :=
  passedBeforeRegistration && recordedWithCode

theorem registrationRequiresPriorPassingTest (passedBeforeRegistration recordedWithCode : Bool)
    (h : registrationMeetsRequirements passedBeforeRegistration recordedWithCode = true) :
    passedBeforeRegistration = true := by
  exact (Bool.and_eq_true_iff.mp h).1

example : registrationMeetsRequirements true true = true := by decide
example : registrationMeetsRequirements false true = false := by decide
```

</details>

### [河北省村务公开条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4)

国家库快照版本 4028abcc61277793016127f4a6fd34c4。

> 第八条　村民委员会应当在方便村民观看的地方，设立固定的公开栏，用于公开村务；同时利用有线广播，印发明白纸等多种辅助形式公开。

[第 8 条 · 公开栏和辅助公开形式 · 查看 Lean 形式化](河北省村务公开条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开栏和辅助公开形式。村民委员会应在方便村民观看的地方设立固定公开栏，同时采取辅助形式公开村务 -/
def disclosureChannels (fixedBoard convenientSite supplementalDisclosure : Bool) : Bool :=
  fixedBoard && convenientSite && supplementalDisclosure

theorem fixedBoard_needsSupplement (fixedBoard convenientSite : Bool) :
    disclosureChannels fixedBoard convenientSite false = false := by
  simp [disclosureChannels]

example : disclosureChannels true true true = true := rfl
example : disclosureChannels true true false = false := rfl
example : disclosureChannels true false true = false := rfl
```

</details>

> 第十四条　村务公开监督小组成员不认真履行职责的，给予批评教育；严重失职、引起群众不满的，根据多数村民的要求，村民会议或者村民代表会议可以撤换村务公开监督小组的有关成员。

[第 14 条 · 撤换村务公开监督小组成员 · 查看 Lean 形式化](河北省村务公开条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤换村务公开监督小组成员。严重失职引起群众不满且有多数村民要求时，村民会议或者村民代表会议可以撤换有关成员 -/
inductive ReplacementForum where
  | villagers | representatives | other

def replacementAllowed (seriousNeglect dissatisfaction majorityRequest : Bool)
    (forum : ReplacementForum) : Bool :=
  seriousNeglect && dissatisfaction && majorityRequest &&
    (match forum with
     | .villagers | .representatives => true
     | .other => false)

theorem replacement_requiresDissatisfaction (neglect request : Bool)
    (forum : ReplacementForum) :
    replacementAllowed neglect false request forum = false := by
  simp [replacementAllowed]

example : replacementAllowed true true true .representatives = true := rfl
example : replacementAllowed true true false .villagers = false := rfl
example : replacementAllowed true true true .other = false := rfl
```

</details>

### [河北省村民委员会选举办法](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8)

索引公布日 2020-07-30，施行日 2020-07-30。

> 第七条　村成立村民选举委员会，主持村民委员会选举工作。
> 村民选举委员会由主任、副主任和委员共五至九人组成，具体人数由村民会议或者村民代表会议确定。村民选举委员会成员由村民会议、村民代表会议或者村民小组会议推选产生，其中应当有妇女成员。
> 村民选举委员会成员应当具有较好的政治思想素质，办事公道，作风正派，有一定的文化水平和较强的工作能力。

[第 7 条 · 村民选举委员会组成的两项客观要求 · 查看 Lean 形式化](河北省村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民选举委员会组成的两项客观要求。主任、副主任和委员总人数为五至九人，且委员会有妇女成员 -/
def CommitteeComposition (members : Nat) (hasWoman : Bool) : Prop :=
  5 ≤ members ∧ members ≤ 9 ∧ hasWoman = true

theorem oversizedCommitteeFailsComposition (members : Nat) (h : 9 < members) :
    ¬ CommitteeComposition members true := by
  intro hComposition
  exact (Nat.not_lt_of_ge hComposition.2.1) h

example : CommitteeComposition 5 true := by unfold CommitteeComposition; decide
example : CommitteeComposition 9 true := by unfold CommitteeComposition; decide
example : ¬ CommitteeComposition 10 true := by unfold CommitteeComposition; decide
example : ¬ CommitteeComposition 7 false := by unfold CommitteeComposition; decide
```

</details>

> 第三十九条　村民委员会成员要求辞去职务的，应当以书面形式向村民委员会提出，经村民会议或者村民代表会议讨论确认后，报乡级人民政府和县级人民政府民政部门备案。

[第 39 条 · 村民委员会成员辞职手续 · 查看 Lean 形式化](河北省村民委员会选举办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会成员辞职手续。成员书面向村民委员会提出，由村民会议或村民代表会议讨论确认后，向乡级人民政府及县级人民政府民政部门备案 -/
def ResignationProcedure (writtenToCommittee villageMeetingConfirmed
    representativeMeetingConfirmed filedAfterWithTownship filedAfterWithCountyCivilAffairs : Bool) : Prop :=
  writtenToCommittee = true ∧
    (villageMeetingConfirmed = true ∨ representativeMeetingConfirmed = true) ∧
    filedAfterWithTownship = true ∧ filedAfterWithCountyCivilAffairs = true

theorem representativeConfirmationStillRequiresBothFilings
    (confirmedByVillage township county : Bool) :
    ResignationProcedure true confirmedByVillage true township county ↔
      township = true ∧ county = true := by
  simp [ResignationProcedure]

example : ResignationProcedure true false true true true := by unfold ResignationProcedure; decide
example : ResignationProcedure true true false true true := by unfold ResignationProcedure; decide
example : ¬ ResignationProcedure true false true true false := by unfold ResignationProcedure; decide
example : ¬ ResignationProcedure false true true true true := by unfold ResignationProcedure; decide
```

</details>

### [河北省村镇规划建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0)

索引公布日 2002-03-30。

> 第二十一条　跨度、跨径在九米以上或者高度在四点五米以上的厂房、公共设施和公益事业建设项目以及二层以上的住宅，必须由取得相应设计资质证书的单位进行设计，或者选用标准设计、通用设计。

[第 21 条 · 达到规定规模的项目设计 · 查看 Lean 形式化](河北省村镇规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 达到规定规模的项目设计。以厘米表示跨度、跨径和高度，厂房、公共设施和公益事业项目达到任一尺寸门槛或住宅达到二层时，须由相应资质单位设计或选用标准设计、通用设计 -/
inductive DesignProject where
  | factoryOrPublicProject (span opening height : Nat)
  | residence (stories : Nat)
  | other

def designRestrictionApplies (project : DesignProject) : Bool :=
  match project with
  | .factoryOrPublicProject span opening height =>
      decide (900 ≤ span ∨ 900 ≤ opening ∨ 450 ≤ height)
  | .residence stories => decide (2 ≤ stories)
  | .other => false

def designRequirementMet (project : DesignProject)
    (qualifiedDesigner standardDesign generalDesign : Bool) : Bool :=
  !designRestrictionApplies project || qualifiedDesigner || standardDesign || generalDesign

theorem factoryAtSpanThreshold :
    designRestrictionApplies (.factoryOrPublicProject 900 0 0) = true ∧
    designRequirementMet (.factoryOrPublicProject 900 0 0) false true false = true := by
  decide

example : designRestrictionApplies (.factoryOrPublicProject 899 899 450) = true := rfl
example : designRestrictionApplies (.factoryOrPublicProject 899 899 449) = false := rfl
example : designRequirementMet (.residence 2) false false false = false := rfl
```

</details>

> 第三十四条　在建制镇、集镇规划区内，除居民自建住宅、中小学校和幼儿园、民政福利设施外，其他建设项目应当缴纳公用设施配套费，收费标准按省人民政府有关规定执行。
> 公用设施配套费必须专项用于该建制镇和集镇公用设施建设，不得挪作他用。

[第 34 条 · 公用设施配套费的征收范围 · 查看 Lean 形式化](河北省村镇规划建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公用设施配套费的征收范围。建制镇、集镇规划区内的其他建设项目应缴费，列明的居民自建住宅、学校幼儿园和民政福利设施免于该款缴费义务 -/
inductive FeeProject where
  | residentBuiltHome
  | primarySecondarySchoolOrKindergarten
  | civilAffairsWelfareFacility
  | other

def owesInfrastructureFee (inTownPlanningArea : Bool) (project : FeeProject) : Bool :=
  inTownPlanningArea && (match project with
    | .other => true
    | _ => false)

theorem outsidePlanningAreaNoFeeDuty (project : FeeProject) :
    owesInfrastructureFee false project = false := rfl

example : owesInfrastructureFee true .other = true := rfl
example : owesInfrastructureFee true .civilAffairsWelfareFacility = false := rfl
```

</details>

### [河北省村集体财务管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第二十一条　村集体所有的房屋、建筑物、机器、设备、工具、器具、大牲畜、林木、农业基本建设设施及其他劳动资料、文化设施、公益福利设施，单位价值三百元以上、使用期限一年以上的为固定资产。主要生产工具和设备，单位价值虽然低于上述规定的标准，但使用年限在一年以上的，也可列为固定资产。
> 村集体所有的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品为产品物资。

[第 21 条 · 第一款固定资产价值及年限 · 查看 Lean 形式化](河北省村集体财务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款固定资产价值及年限。本款所列村集体财产单位价值和使用期限分别达到三百元、一年时为固定资产。低于三百元的主要生产工具和设备达到一年使用年限时可列为固定资产。 -/
def requiredFixedAsset (listedCollectiveProperty : Bool) (valueYuan months : Nat) : Prop :=
  listedCollectiveProperty = true ∧ 300 ≤ valueYuan ∧ 12 ≤ months

def optionalFixedAsset (collectiveMainProductionToolOrEquipment : Bool)
    (valueYuan months : Nat) : Prop :=
  collectiveMainProductionToolOrEquipment = true ∧ valueYuan < 300 ∧ 12 ≤ months

theorem neither_fixed_asset_category_below_year (listed main : Bool) (value months : Nat)
    (shortUse : months < 12) :
    ¬ requiredFixedAsset listed value months ∧ ¬ optionalFixedAsset main value months := by
  constructor
  · intro h
    exact (Nat.not_lt_of_ge h.2.2) shortUse
  · intro h
    exact (Nat.not_lt_of_ge h.2.2) shortUse

example : requiredFixedAsset true 300 12 := by
  unfold requiredFixedAsset
  decide

example : optionalFixedAsset true 299 12 ∧ ¬ requiredFixedAsset true 299 12 := by
  unfold optionalFixedAsset requiredFixedAsset
  decide

example : ¬ optionalFixedAsset false 299 12 := by
  unfold optionalFixedAsset
  decide
```

</details>

> 第三十五条　村集体经济组织或者村民委员会的财务应当公开，收支帐目至少每半年逐笔张榜公布一次，涉及向农户收费、罚款的项目，应当分户公布，接受群众的监督。

[第 35 条 · 收支账目公开的频次、方式及分户要求 · 查看 Lean 形式化](河北省村集体财务管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收支账目公开的频次、方式及分户要求。每半年至少一次逐笔张榜公布收支账目，涉及向农户收费或罚款的项目还须分户公布。 -/
def disclosureSatisfied (itemizedPostingsInHalfYear : Nat)
    (hasHouseholdCharges hasHouseholdFines publishesByHousehold : Bool) : Prop :=
  1 ≤ itemizedPostingsInHalfYear ∧
    ((hasHouseholdCharges = true ∨ hasHouseholdFines = true) →
      publishesByHousehold = true)

theorem missing_household_breakdown (postings : Nat) (charges fines : Bool)
    (trigger : charges = true ∨ fines = true) :
    ¬ disclosureSatisfied postings charges fines false := by
  intro h
  exact Bool.false_ne_true (h.2 trigger)

example : disclosureSatisfied 1 true false true := by
  unfold disclosureSatisfied
  decide

example : disclosureSatisfied 1 false false false := by
  unfold disclosureSatisfied
  decide

example : ¬ disclosureSatisfied 0 false true true := by
  unfold disclosureSatisfied
  decide

example : ¬ disclosureSatisfied 2 false true false := by
  unfold disclosureSatisfied
  decide
```

</details>

### [河北省档案条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d)

索引公布日 2024-07-25，施行日 2024-10-01。

> 第十七条　直接形成的对国家和社会具有保存价值的下列材料，应当纳入归档范围：
> （一）反映机关、团体组织沿革和主要职能活动的；
> （二）反映国有企业事业单位主要研发、建设、生产、经营和服务活动，以及维护国有企业事业单位权益和职工权益的；
> （三）反映基层群众性自治组织治理、服务活动的；
> （四）反映本省各时期社会历史面貌和革命、建设、改革发展过程的；
> （五）反映本省重大活动、重大事件、重要人物的；
> （六）法律、行政法规规定应当归档的。
> 非国有企业、社会服务机构等单位依照前款第二项所列范围保存本单位相关档案材料。

[第 17 条 · 第一款直接形成材料的归档范围 · 查看 Lean 形式化](河北省档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款直接形成材料的归档范围。直接形成、对国家和社会具有保存价值、属于六项列举之一须同时成立 -/
def article17ArchiveScope (directlyCreated preservationValue
    organizationActivity stateInstitutionActivity grassrootsActivity
    provincialHistory majorProvincialRecord legallyRequired : Bool) : Bool :=
  directlyCreated && preservationValue &&
    (organizationActivity || stateInstitutionActivity || grassrootsActivity ||
      provincialHistory || majorProvincialRecord || legallyRequired)

theorem preservationValue_required_for_article17 (organization stateInstitution
    grassroots history major required : Bool) :
    article17ArchiveScope true false organization stateInstitution grassroots
      history major required = false := rfl

example : article17ArchiveScope true true false false true false false false = true := by
  decide

example : article17ArchiveScope false true false false true false false false = false := by
  decide

example : article17ArchiveScope true true false false false false false false = false := by
  decide
```

</details>

> 第四十七条　电子档案应当来源可靠、程序规范、要素合规。
> 电子档案与传统载体档案具有同等效力，可以以电子形式作为凭证使用。

[第 47 条 · 电子档案质量要求 · 查看 Lean 形式化](河北省档案条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子档案质量要求。电子档案须同时满足来源可靠、程序规范、要素合规 -/
def article47Compliance (reliableSource regularProcedure conformingElements : Bool) : Bool :=
  reliableSource && regularProcedure && conformingElements

theorem article47Compliance_when_reliable_and_regular (elements : Bool) :
    article47Compliance true true elements = elements := rfl

example : article47Compliance true true true = true := by decide
example : article47Compliance true true false = false := by decide
example : article47Compliance true false true = false := by decide
```

</details>

### [河北省母婴保健条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第二十六条　县级以上人民政府设立母婴保健医学技术鉴定委员会（以下简称鉴定委员会），其成员由卫生行政部门提名，同级人民政府聘任。
> 鉴定委员会成员必须具有主治医师以上专业技术职称。设区的市和省级鉴定委员会成员应当具有副主任医师以上专业技术职称。

[第 26 条 · 母婴保健医学技术鉴定委员会成员职称 · 查看 Lean 形式化](河北省母婴保健条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 母婴保健医学技术鉴定委员会成员职称。县级要求主治医师以上，设区的市级和省级要求副主任医师以上。 -/
inductive CommitteeLevel where
  | county | cityWithDistricts | province

def rankSufficient (level : CommitteeLevel) (atLeastAttending atLeastAssociateChief : Bool) : Bool :=
  match level with
  | .county => atLeastAttending || atLeastAssociateChief
  | .cityWithDistricts | .province => atLeastAssociateChief

theorem cityRankMeetsCountyRank (attending senior : Bool)
    (qualified : rankSufficient .cityWithDistricts attending senior = true) :
    rankSufficient .county attending senior = true := by
  cases attending <;> cases senior <;> simp_all [rankSufficient]

example : rankSufficient .county true false = true := by decide
example : rankSufficient .province true false = false := by decide
```

</details>

> 第三十二条　县级以上人民政府卫生行政部门设专、兼职母婴保健监督员。
> 母婴保健监督员由卫生行政部门提名，同级人民政府颁发证书，并实行任期制。
> 母婴保健监督员负责母婴保健工作的监督和检查，并可以对违反《母婴保健法》和本条例的行为提出处罚意见。

[第 32 条 · 母婴保健监督员任职程序 · 查看 Lean 形式化](河北省母婴保健条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 母婴保健监督员任职程序。监督员由卫生行政部门提名，由同级人民政府颁发证书，实行任期制。 -/
def supervisorProcedure (healthDepartmentNomination peerGovernmentCertificate fixedTerm : Bool) : Bool :=
  healthDepartmentNomination && peerGovernmentCertificate && fixedTerm

theorem supervisionRequiresPeerGovernmentCertificate (nomination fixedTerm : Bool) :
    supervisorProcedure nomination false fixedTerm = false := by
  cases nomination <;> rfl

example : supervisorProcedure true true true = true := by decide
example : supervisorProcedure true true false = false := by decide
```

</details>

### [河北省民兵预备役工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd)

国家库快照版本 4028abcc61277793016127ffa32440dd。

> 第四十一条　当事人对依照本条例做出的行政处罚决定不服的，可依法向上一级人民政府兵役机关申请行政复议或者提起行政诉讼，逾期不申请复议、不起诉，又不履行处罚决定的，做出处罚决定的行政机关可申请人民法院强制执行。

[第 41 条 · 行政处罚强制执行申请 · 查看 Lean 形式化](河北省民兵预备役工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚强制执行申请。在适用本条例的行政处罚中，逾期未申请复议、未提起诉讼且未履行时，作出处罚决定的机关可申请法院强制执行 -/
def enforcementApplicationAllowed
    (deadlinePassed reviewRequested lawsuitFiled decisionPerformed : Bool) : Bool :=
  deadlinePassed && !reviewRequested && !lawsuitFiled && !decisionPerformed

theorem lawsuitPrecludesEnforcementApplication (deadlinePassed reviewRequested decisionPerformed : Bool) :
    enforcementApplicationAllowed deadlinePassed reviewRequested true decisionPerformed = false := by
  simp [enforcementApplicationAllowed]

example : enforcementApplicationAllowed true false false false = true := by decide
example : enforcementApplicationAllowed true false true false = false := by decide
example : enforcementApplicationAllowed true false false true = false := by decide
```

</details>

> 第四十二条　本条例所称基层单位是指乡人民政府、街道办事处和企业事业单位。

[第 42 条 · 基层单位的主体范围 · 查看 Lean 形式化](河北省民兵预备役工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层单位的主体范围。乡人民政府、街道办事处、企业和事业单位属于本条例所称基层单位 -/
inductive EntityKind where
  | townshipGovernment | subdistrictOffice | enterprise | publicInstitution | other

def isGrassrootsUnit : EntityKind → Bool
  | .townshipGovernment | .subdistrictOffice | .enterprise | .publicInstitution => true
  | .other => false

theorem enterpriseAndInstitutionAreGrassrootsUnits :
    isGrassrootsUnit .enterprise = true ∧ isGrassrootsUnit .publicInstitution = true := by
  decide

example : isGrassrootsUnit .subdistrictOffice = true := by decide
example : isGrassrootsUnit .other = false := by decide
```

</details>

### [河北省民用建筑节能条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3)

索引公布日 2009-07-30。

> 第二十四条　施工图审查机构应当按照民用建筑节能标准审查施工图设计文件，对不符合标准的，不得出具审查合格书。
> 施工图审查机构向县级以上人民政府建设主管部门报送的施工图设计文件审查备案材料，应当包括设计单位及其注册执业人员执行民用建筑节能标准的情况。

[第 24 条 · 施工图设计文件节能审查及审查备案 · 查看 Lean 形式化](河北省民用建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工图设计文件节能审查及审查备案。按民用建筑节能标准审查，不合标准不得出具合格书，报送备案时须包括设计单位及其注册执业人员的标准执行情况 -/
structure EnergyReviewRequirements where
  certificateProhibited : Bool
  includeDesignFirmCompliance : Bool
  includeRegisteredPractitionerCompliance : Bool
  deriving DecidableEq

def reviewRequirements (meetsEnergyStandard filingSubmitted : Bool) :
    EnergyReviewRequirements :=
  ⟨!meetsEnergyStandard, filingSubmitted, filingSubmitted⟩

theorem energyReviewRequirements (filingSubmitted : Bool) :
    reviewRequirements false filingSubmitted =
      ⟨true, filingSubmitted, filingSubmitted⟩ := rfl

example : reviewRequirements false true = ⟨true, true, true⟩ := by decide
example : reviewRequirements true false = ⟨false, false, false⟩ := by decide
```

</details>

> 第三十九条　既有民用建筑所有权人或者使用权人在不影响建筑质量与安全的前提下，可以安装符合产品标准和技术规范的太阳能利用系统，当事人另有约定的除外。

[第 39 条 · 既有民用建筑所有权人或者使用权人安装太阳能利用系统 · 查看 Lean 形式化](河北省民用建筑节能条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有民用建筑所有权人或者使用权人安装太阳能利用系统。不得影响建筑质量与安全，系统须符合产品标准和技术规范，当事人另有约定时排除本条列明的许可 -/
def solarInstallationAllowed (ownerOrUseRightHolder preservesQuality preservesSafety
    meetsProductStandards meetsTechnicalSpecifications otherAgreement : Bool) : Bool :=
  ownerOrUseRightHolder && preservesQuality && preservesSafety &&
    meetsProductStandards && meetsTechnicalSpecifications && !otherAgreement

theorem solarInstallationSubjectToAgreement (otherAgreement : Bool) :
    solarInstallationAllowed true true true true true otherAgreement = !otherAgreement := rfl

example : solarInstallationAllowed true true true true true false = true := by decide
example : solarInstallationAllowed true true true true true true = false := by decide
example : solarInstallationAllowed true true false true true false = false := by decide
```

</details>

### [河北省民用建筑装饰装修安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad)

索引公布日 2024-01-14，施行日 2024-04-01。

> 第二条　在本省行政区域内实施民用建筑装饰装修和民用建筑装饰装修监督管理应当遵守本规定。
> 法律、法规对古建筑、纪念建筑物等建筑装饰装修另有规定的，从其规定。
> 抢险救灾及其他临时性房屋建筑和农民自建二层（含二层）以下住宅的装饰装修不适用本规定。

[第 2 条 · 第二条第三款农民自建住宅例外 · 查看 Lean 形式化](河北省民用建筑装饰装修安全管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第三款农民自建住宅例外。农民自建二层及以下住宅的装饰装修不适用本规定 -/
def farmerBuiltHomeExempt (farmerBuiltHome : Bool) (storeys : Nat) : Prop :=
  farmerBuiltHome = true ∧ storeys ≤ 2

theorem twoStoreyExclusion (storeys : Nat) (h : 2 < storeys) :
    ¬ farmerBuiltHomeExempt true storeys := by
  intro excluded
  exact (Nat.not_le_of_gt h) excluded.2

example : farmerBuiltHomeExempt true 2 := by
  unfold farmerBuiltHomeExempt
  decide

example : ¬ farmerBuiltHomeExempt true 3 := twoStoreyExclusion 3 (by decide)
```

</details>

> 第二十六条　违反本规定第十三条第二款规定，房地产开发企业未向购买人提供标注房屋建筑主体和承重结构的书面材料的，由县级以上人民政府住房城乡建设主管部门或者县级以上人民政府指定的部门责令限期改正；逾期不改正的，处五百元罚款。

[第 26 条 · 第二十六条书面材料整改与罚款 · 查看 Lean 形式化](河北省民用建筑装饰装修安全管理若干规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条书面材料整改与罚款。开发企业未提供规定书面材料的，由有权部门责令限期改正，逾期不改正的罚款五百元 -/
def disclosureFine (requiredMaterialsMissing overdueUncorrected : Bool) (yuan : Nat) : Prop :=
  requiredMaterialsMissing = true ∧ overdueUncorrected = true ∧ yuan = 500

theorem fineAfterCorrectionDeadline (missing overdue : Bool) (yuan : Nat)
    (h : disclosureFine missing overdue yuan) : overdue = true ∧ yuan = 500 :=
  h.2

example : disclosureFine true true 500 := by
  unfold disclosureFine
  decide

example : ¬ disclosureFine true false 500 := by
  unfold disclosureFine
  decide
```

</details>

### [河北省民用机场条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800)

索引公布日 2026-03-26，施行日 2026-07-01。

> 第六条　民用机场运营人依法对民用机场的安全和运营、机场范围内公共秩序和场容环境实施管理。
> 民用机场运营人应当与民用机场所在地各级人民政府建立沟通协作机制，共同解决机场管理中的问题。

[第 6 条 · 第二款沟通协作机制 · 查看 Lean 形式化](河北省民用机场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款沟通协作机制。机场运营人应当与机场所在地各级人民政府建立沟通协作机制 -/
def operatorLocalCooperation {Government : Type} (isLocalGovernment : Government → Prop)
    (hasMechanism : Government → Prop) : Prop :=
  ∀ government, isLocalGovernment government → hasMechanism government

theorem missing_local_mechanism {Government : Type} {isLocalGovernment hasMechanism : Government → Prop}
    {government : Government} (isLocal : isLocalGovernment government) (missing : ¬ hasMechanism government) :
    ¬ operatorLocalCooperation isLocalGovernment hasMechanism := by
  intro complete
  exact missing (complete government isLocal)

example : operatorLocalCooperation (fun g : Bool => g = true) (fun g => g = true) := by
  intro _ isLocal
  exact isLocal

example : ¬ operatorLocalCooperation (fun _ : Bool => True) (fun g => g = true) :=
  missing_local_mechanism (government := false) trivial (by decide)
```

</details>

> 第四十条　本条例下列用语的含义：
> （一）民用机场，是指供民用航空器起飞、降落、滑行、停放以及进行其他活动使用的划定区域，包括附属的建筑物、装置和设施。
> （二）公共航空运输机场，是指为从事旅客、货物运输等公共航空运输活动的民用航空器提供起飞、降落等服务的机场。
> （三）通用航空机场，是指为从事工业、农业、林业、渔业和建筑业的作业飞行，以及医疗卫生、抢险救灾、气象探测、海洋监测、科学实验、教育训练、文化体育等飞行活动的民用航空器提供起飞、降落等服务的机场。
> （四）地区民用航空管理机构，是指国务院民用航空主管部门设立的依法对辖区内民用机场实施行业监督管理的地区管理机构。
> （五）地区空中交通管理部门，是指国务院民用航空主管部门设立的依法对辖区内空中交通服务、民用航空通信导航监视、航空气象、航行情报实施管理的地区职能机构。
> （六）民用机场运营人，是指负责民用机场运营的自然人、法人和非法人组织。
> （七）机场范围内，是指根据国土空间规划和机场有关规划，依法经批准的机场建设用地范围内的区域。
> （八）机场控制区，是指根据民航安全需要，在机场范围内划定的、进出受到限制的区域，包括候机隔离区、行李分检装卸区、航空器活动区、航空器维修区和货物存放区等。
> （九）噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物。
> （十）无人驾驶航空器，是指没有机载驾驶员、自备动力系统的航空器。
> （十一）电动垂直起降航空器，是指以电力作为飞行动力来源且具备垂直起降功能的飞行器。

[第 40 条 · 第七项机场范围内 · 查看 Lean 形式化](河北省民用机场条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项机场范围内。依据国土空间规划和机场有关规划，纳入依法批准的机场建设用地范围 -/
def withinAirportArea (basedOnSpatialPlan basedOnAirportPlan inApprovedLand : Bool) : Bool :=
  basedOnSpatialPlan && basedOnAirportPlan && inApprovedLand

theorem planning_alone_insufficient (basedOnSpatialPlan basedOnAirportPlan : Bool) :
    withinAirportArea basedOnSpatialPlan basedOnAirportPlan false = false := by
  cases basedOnSpatialPlan <;> cases basedOnAirportPlan <;> rfl

example : withinAirportArea true true true = true := rfl
example : withinAirportArea true true false = false := rfl
example : withinAirportArea true false true = false := rfl
```

</details>

### [河北省民营经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第二十一条　县级以上人民政府应当发挥政府投资基金的引导作用，合理确定存续期，发挥基金跨周期和逆周期调节作用，在需要长期布局的领域，可以采取接续投资方式。支持政府投资基金投资民营企业，鼓励投向种子期、初创期科技型民营企业。建立健全容错机制，完善免责认定标准和流程。
> 鼓励行业骨干企业、科研院所、创新创业平台机构等参与创业投资，培育市场化、规范化创业投资机构，引导投向原创性引领性科技创新项目。

[第 21 条 · 政府投资基金的接续投资方式 · 查看 Lean 形式化](河北省民营经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资基金的接续投资方式。在需要长期布局的领域，政府投资基金可以采取接续投资方式。 -/
def followOnInvestmentCovered (governmentInvestmentFund longTermDeployment : Bool) :
    Bool :=
  governmentInvestmentFund && longTermDeployment

theorem long_term_field_permits_follow_on_investment :
    followOnInvestmentCovered true true = true := by decide

example : followOnInvestmentCovered true true = true := by decide
example : followOnInvestmentCovered true false = false := by decide
example : followOnInvestmentCovered false true = false := by decide
```

</details>

> 第四十四条　各级人民政府及有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。

[第 44 条 · 新兴领域包容审慎监管的两类禁止做法 · 查看 Lean 形式化](河北省民营经济促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新兴领域包容审慎监管的两类禁止做法。针对新技术、新产业、新业态、新模式等实行包容审慎监管，不得简单化予以禁止，也不得不予监管。 -/
def prohibitedRegulatoryApproach
    (coveredEmergingSector simplisticBan noOversight : Bool) : Bool :=
  coveredEmergingSector && (simplisticBan || noOversight)

theorem no_oversight_is_prohibited_in_covered_sector (simplisticBan : Bool) :
    prohibitedRegulatoryApproach true simplisticBan true = true := by
  simp [prohibitedRegulatoryApproach]

example : prohibitedRegulatoryApproach true true false = true := by decide
example : prohibitedRegulatoryApproach true false false = false := by decide
```

</details>

### [河北省气候资源保护和开发利用条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第五条　县级以上人民政府气象主管机构负责本行政区域内气候资源保护和开发利用工作的指导监督，组织开展气候资源探测、调查、区划和评估论证等工作。
> 县级以上人民政府其他有关部门按照规定的职责，做好气候资源保护和开发利用相关工作。

[第 5 条 · 气象主管机构的属地职责 · 查看 Lean 形式化](河北省气候资源保护和开发利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象主管机构的属地职责。县级以上人民政府气象主管机构在本行政区域内负责指导监督与组织有关工作 -/
def assignedMeteorologicalOversight
    (countyLevelOrAbove meteorologicalOffice withinJurisdiction : Bool) : Bool :=
  countyLevelOrAbove && meteorologicalOffice && withinJurisdiction

theorem withinJurisdictionRequiresQualifiedMeteorologicalOffice
    (countyLevelOrAbove meteorologicalOffice : Bool) :
    assignedMeteorologicalOversight countyLevelOrAbove meteorologicalOffice true =
      (countyLevelOrAbove && meteorologicalOffice) := by
  cases countyLevelOrAbove <;> cases meteorologicalOffice <;> decide

example : assignedMeteorologicalOversight true true true = true := by decide
example : assignedMeteorologicalOversight true true false = false := by decide
example : assignedMeteorologicalOversight false true true = false := by decide
```

</details>

> 第三十七条　本条例下列用语的含义是：
> （一）气候资源探测，是指以利用气象仪器仪表等观测设施、设备对气候资源相关的气象要素和现象等进行系统观察、测量和推算的活动；
> （二）气候可行性论证，是指依据已有的气候资料，运用科学手段和方法，对规划和建设项目的气候适宜性、风险性以及规划和建设项目可能对局地气候产生的影响进行分析、预测和评估，并提出预防或者减轻不良影响的对策、措施；
> （三）气候容量，是指一个地区特定气候资源所能够承载的自然生态系统和人类社会经济活动的数量、强度和规模。

[第 37 条 · 气候可行性论证定义 · 查看 Lean 形式化](河北省气候资源保护和开发利用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气候可行性论证定义。论证依据已有气候资料和科学方法，分析预测评估适宜性、风险性和局地影响，并提出预防或减轻不良影响的措施 -/
def meetsClimateFeasibilityDefinition
    (existingClimateData scientificMethods assessesSuitability assessesRisk
      assessesLocalImpact proposesMitigationOrPrevention : Bool) : Bool :=
  existingClimateData && scientificMethods && assessesSuitability && assessesRisk &&
    assessesLocalImpact && proposesMitigationOrPrevention

theorem proposalRequiredAfterOtherElements (proposal : Bool) :
    meetsClimateFeasibilityDefinition true true true true true proposal = proposal := rfl

example : meetsClimateFeasibilityDefinition true true true true true true = true := by decide
example : meetsClimateFeasibilityDefinition true true true true true false = false := by decide
example : meetsClimateFeasibilityDefinition true true true true false true = false := by decide
```

</details>

### [河北省气象探测条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced)

索引公布日 2026-07-23，施行日 2026-09-01。

> 第九条　重要气象探测设施建设项目应当符合重要气象设施建设规划要求，并在项目建议书和可行性研究报告批准前，征求国务院气象主管机构或者省气象主管机构的意见。

[第 9 条 · 重要气象探测设施建设前置要求 · 查看 Lean 形式化](河北省气象探测条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要气象探测设施建设前置要求。项目须符合建设规划，并在两份文件批准前征求国务院或者省气象主管机构意见 -/
def meetsFacilityProjectRequirements
    (conformsToPlan consultedStateBeforeBothApprovals consultedProvinceBeforeBothApprovals : Bool) : Bool :=
  conformsToPlan && (consultedStateBeforeBothApprovals || consultedProvinceBeforeBothApprovals)

theorem provincialConsultationSufficesWithPlan (consultedState : Bool) :
    meetsFacilityProjectRequirements true consultedState true = true := by
  simp [meetsFacilityProjectRequirements]

example : meetsFacilityProjectRequirements true true false = true := by decide
example : meetsFacilityProjectRequirements false false true = false := by decide
example : meetsFacilityProjectRequirements true false false = false := by decide
```

</details>

> 第二十三条　新建、扩建、改建建设工程，应当避免危害气象探测环境；确实无法避免的，建设单位应当事先征得省气象主管机构的同意，并采取相应的措施后，方可建设。

[第 23 条 · 建设工程危害气象探测环境时的例外 · 查看 Lean 形式化](河北省气象探测条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程危害气象探测环境时的例外。不能避免危害时，须事先取得省气象主管机构同意并采取相应措施方可建设 -/
def meetsDetectionEnvironmentRequirements
    (avoidsHarm harmUnavoidable priorProvincialConsent measuresTaken : Bool) : Bool :=
  avoidsHarm || (harmUnavoidable && priorProvincialConsent && measuresTaken)

theorem consentAloneInsufficientForUnavoidableHarm :
    meetsDetectionEnvironmentRequirements false true true false = false := by decide

example : meetsDetectionEnvironmentRequirements false true true true = true := by decide
example : meetsDetectionEnvironmentRequirements false true false true = false := by decide
example : meetsDetectionEnvironmentRequirements true false false false = true := by decide
```

</details>

### [河北省气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第十一条　县级以上人民政府有关部门编制土地利用、区域建设、海域开发、环境保护、交通运输、农业、林业、水利、旅游、能源、通信等规划，应当适应气象灾害防御的要求。

[第 11 条 · 有关规划的气象灾害防御要求 · 查看 Lean 形式化](河北省气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关规划的气象灾害防御要求。县级以上人民政府有关部门编制条款所列领域等规划时，应当使规划适应气象灾害防御要求。 -/
def weatherDefenseRequired (atLeastCounty relevantDepartment drafting coveredDomain : Bool) : Bool :=
  atLeastCounty && relevantDepartment && drafting && coveredDomain

theorem coveredPlanningMustAccommodateWeatherDefense (drafting coveredDomain : Bool)
    (hDrafting : drafting = true) (hDomain : coveredDomain = true) :
    weatherDefenseRequired true true drafting coveredDomain = true := by
  simp [weatherDefenseRequired, hDrafting, hDomain]

example : weatherDefenseRequired true true true true = true := by decide
example : weatherDefenseRequired false true true true = false := by decide
example : weatherDefenseRequired true true false true = false := by decide
```

</details>

> 第三十九条　县级以上人民政府气象主管机构所属的气象台站在气象灾害影响不再扩大或者趋于减轻时，适时变更或者解除气象灾害预警信息。

[第 39 条 · 气象预警变更或解除 · 查看 Lean 形式化](河北省气象灾害防御条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象预警变更或解除。县级以上气象主管机构所属气象台站，应在灾害影响不再扩大或者趋于减轻时适时变更或者解除预警信息。 -/
def timelyWarningActionRequired (stationOfCountyOrHigher stoppedExpanding easing : Bool) : Bool :=
  stationOfCountyOrHigher && (stoppedExpanding || easing)

theorem eitherWeatherTrendTriggersWarningDuty (stoppedExpanding easing : Bool)
    (hTrend : stoppedExpanding = true ∨ easing = true) :
    timelyWarningActionRequired true stoppedExpanding easing = true := by
  rcases hTrend with h | h
  · simp [timelyWarningActionRequired, h]
  · simp [timelyWarningActionRequired, h]

example : timelyWarningActionRequired true true false = true := by decide
example : timelyWarningActionRequired true false true = true := by decide
example : timelyWarningActionRequired true false false = false := by decide
example : timelyWarningActionRequired false true true = false := by decide
```

</details>

### [河北省水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae)

索引公布日 2024-05-28，施行日 2024-05-28。

> 第二十四条　国家所有的水利工程管理范围内的水域和依照本条例已经办理手续的土地的管理权和使用权，属于水利工程管理单位，任何单位和个人不得侵占。

[第 24 条 · 国有水利工程管理范围内的水域和土地 · 查看 Lean 形式化](河北省水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有水利工程管理范围内的水域和土地。水域与依本条例已办理手续的土地适用管理权、使用权归属及不得侵占规则 -/
inductive ManagementProperty where
  | water
  | land (proceduresCompleted : Bool)

def article24Applies (withinStateOwnedProjectManagementArea : Bool)
    (property : ManagementProperty) : Bool :=
  withinStateOwnedProjectManagementArea && (match property with
    | .water => true
    | .land proceduresCompleted => proceduresCompleted)

theorem coveredManagementProperty (withinArea : Bool) (property : ManagementProperty) :
    article24Applies withinArea property = true ↔
      withinArea = true ∧ (property = .water ∨ property = .land true) := by
  cases withinArea <;> cases property <;> simp [article24Applies]

example : article24Applies true .water = true := by decide
example : article24Applies true (.land false) = false := by decide
```

</details>

> 第三十一条　由供水工程管理单位供水的用水单位，应当按照国家和本省的有关规定以及双方约定的方式、期限等支付水费。

[第 31 条 · 由供水工程管理单位供水的用水单位 · 查看 Lean 形式化](河北省水利工程管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 由供水工程管理单位供水的用水单位。支付水费时应遵守国家、本省规定以及双方约定的方式、期限等 -/
def meetsListedPaymentRequirements (nationalRules provincialRules agreedMethod
    agreedDeadline otherAgreedTerms : Bool) : Bool :=
  nationalRules && provincialRules && agreedMethod && agreedDeadline && otherAgreedTerms

theorem paymentRequirements (nationalRules provincialRules agreedMethod
    agreedDeadline otherAgreedTerms : Bool) :
    meetsListedPaymentRequirements nationalRules provincialRules agreedMethod
      agreedDeadline otherAgreedTerms = true ↔
      nationalRules = true ∧ provincialRules = true ∧ agreedMethod = true ∧
        agreedDeadline = true ∧ otherAgreedTerms = true := by
  simp [meetsListedPaymentRequirements, Bool.and_eq_true, and_assoc]

example : meetsListedPaymentRequirements true true true true true = true := by decide
example : meetsListedPaymentRequirements true true true false true = false := by decide
```

</details>

### [河北省水文管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第二十四条　设区的市以上人民政府水行政主管部门或者受其委托的水文机构应当按期对当地的水资源进行调查评价、论证，并依照省人民政府水行政主管部门的规定，编制和发布简报及年度公报。

[第 24 条 · 水资源调查和公报 · 查看 Lean 形式化](河北省水文管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水资源调查和公报。设区的市以上人民政府水行政主管部门及其委托的水文机构承担当地水资源调查评价、论证以及简报、年度公报编发职责。 -/
inductive ReportingBody where
  | waterDepartment | hydrologicalAgency

def waterReportingRequired (body : ReportingBody)
    (cityOrAbove delegated : Bool) : Bool :=
  match body with
  | .waterDepartment => cityOrAbove
  | .hydrologicalAgency => cityOrAbove && delegated

theorem delegationAndLevel (cityOrAbove delegated : Bool) :
    waterReportingRequired .hydrologicalAgency cityOrAbove delegated = true ↔
    cityOrAbove = true ∧ delegated = true := by
  cases cityOrAbove <;> cases delegated <;> decide

example : waterReportingRequired .hydrologicalAgency true true = true := by decide
example : waterReportingRequired .hydrologicalAgency true false = false := by decide
```

</details>

> 第二十八条　水文测站的下列水文测验范围应当划定为保护范围：
> （一）测验河段的保护范围为：水文测验断面的上、下游各1000米为界，两岸为历史最高洪水位以下的区域；
> （二）水文观测场地的保护范围为：水文观测场地周边以外10米为界，或者按场地周边以外的障碍物与仪器的距离不少于障碍物顶部与仪器口高差的二倍划定。
> 前款规定的保护范围由当地人民政府组织有关部门按照有关规定划定，并设立明显的地面标志。

[第 28 条 · 观测场地保护范围高差法 · 查看 Lean 形式化](河北省水文管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 观测场地保护范围高差法。依法采用障碍物高差方法划界时，障碍物与仪器的距离至少应为顶部与仪器口高差的两倍，距离和高差以同一单位计。 -/
def satisfiesHeightMethod (distance heightDifference : Nat) : Prop :=
  2 * heightDifference ≤ distance

theorem twiceHeightMeetsLimit (heightDifference : Nat) :
    satisfiesHeightMethod (2 * heightDifference) heightDifference :=
  Nat.le_refl _

example : satisfiesHeightMethod 12 5 := by
  unfold satisfiesHeightMethod
  decide
example : ¬ satisfiesHeightMethod 9 5 := by
  unfold satisfiesHeightMethod
  decide
```

</details>

### [河北省水污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第六条　省、市、县（市、区）、乡（镇）建立河长制、湖长制，分级分段分区组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
> 县级及以上河长、湖长负责组织对相应河湖下一级河长、湖长实施考核。

[第 6 条 · 第二款的河湖长考核层级及对应关系 · 查看 Lean 形式化](河北省水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的河湖长考核层级及对应关系。县级及以上河长、湖长组织考核相应河湖的下一级河长、湖长 -/
inductive ChiefLevel where
  | province | city | county | township
  deriving DecidableEq

def nextChiefLevel : ChiefLevel → Option ChiefLevel
  | .province => some .city
  | .city => some .county
  | .county => some .township
  | .township => none

def organizesAssessment (organizer assessed : ChiefLevel) (correspondingWaterbody : Bool) :
    Bool :=
  correspondingWaterbody && decide (nextChiefLevel organizer = some assessed)

theorem unmatchedWaterbodyOutsideAssessment (organizer assessed : ChiefLevel) :
    organizesAssessment organizer assessed false = false := rfl

example : organizesAssessment .county .township true = true := by decide
example : organizesAssessment .province .county true = false := by decide
example : organizesAssessment .township .township true = false := by decide
```

</details>

> 第二十一条　单一水源供水城市的人民政府应当建设应急水源或者备用水源，有条件的地区可以开展区域联网供水。

[第 21 条 · 单一水源供水城市的水源建设选择 · 查看 Lean 形式化](河北省水污染防治条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单一水源供水城市的水源建设选择。单一水源供水城市人民政府应建设应急水源或者备用水源 -/
def meetsSourceConstructionRule (singleSource emergencySource reserveSource : Bool) : Bool :=
  !singleSource || emergencySource || reserveSource

theorem singleSourceNeedsAtLeastOneConstructionOption (emergencySource reserveSource : Bool) :
    meetsSourceConstructionRule true emergencySource reserveSource = true ↔
      emergencySource = true ∨ reserveSource = true := by
  cases emergencySource <;> cases reserveSource <;> decide

example : meetsSourceConstructionRule true true false = true := rfl
example : meetsSourceConstructionRule true false true = true := rfl
example : meetsSourceConstructionRule true false false = false := rfl
```

</details>

### [河北省永定河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第二十六条　发生洪涝灾害后，有关县级以上人民政府应当组织有关部门和单位，做好灾区的生活供给、卫生防疫、救灾物资供应、治安管理、学校复课、心理援助、恢复生产和重建家园等救灾工作以及所管辖区域的水毁工程设施修复工作。
> 遇到重大及以上洪涝灾害的，有关县级以上人民政府应当组织编制重建计划，推进受灾地区恢复重建。
> 本省鼓励和支持开展洪水保险。

[第 26 条 · 第二款重建计划 · 查看 Lean 形式化](河北省永定河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款重建计划。遇到重大及以上洪涝灾害，有关县级以上人民政府应当组织编制重建计划 -/
inductive FloodSeverity where
  | belowMajor | major | aboveMajor

def mustOrganizeReconstructionPlan (relevantCountyOrHigherGovernment : Bool)
    (severity : FloodSeverity) : Bool :=
  relevantCountyOrHigherGovernment && (match severity with
    | .belowMajor => false
    | .major | .aboveMajor => true)

theorem majorFloodRequiresPlan (severity : FloodSeverity) :
    mustOrganizeReconstructionPlan true severity = true ↔
      severity = .major ∨ severity = .aboveMajor := by
  cases severity <;> simp [mustOrganizeReconstructionPlan]

example : mustOrganizeReconstructionPlan true .major = true := by decide
example : mustOrganizeReconstructionPlan true .belowMajor = false := by decide
example : mustOrganizeReconstructionPlan false .aboveMajor = false := by decide
```

</details>

> 第三十八条　在永定河干流、支流、湖泊、水库新建、改建或者扩大入河排污口，应当报有审批权的生态环境部门或者政务服务管理部门审批。
> 生态环境部门应当加强对永定河流域入河排污口的现场检查，必要时可以会同有关部门开展联合监督检查，组织开展入河排污口排查整治。

[第 38 条 · 第一款入河排污口审批 · 查看 Lean 形式化](河北省永定河保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款入河排污口审批。在永定河干流、支流、湖泊、水库新建、改建或扩大入河排污口，应报有审批权的部门审批 -/
def mustSubmitOutletForApproval
    (inListedWaterbody newOutlet rebuiltOutlet expandedOutlet : Bool) : Bool :=
  inListedWaterbody && (newOutlet || rebuiltOutlet || expandedOutlet)

theorem listedWaterbodyOutletApproval (newOutlet rebuiltOutlet expandedOutlet : Bool) :
    mustSubmitOutletForApproval true newOutlet rebuiltOutlet expandedOutlet = true ↔
      newOutlet = true ∨ rebuiltOutlet = true ∨ expandedOutlet = true := by
  cases newOutlet <;> cases rebuiltOutlet <;> cases expandedOutlet <;> decide

example : mustSubmitOutletForApproval true false false true = true := by decide
example : mustSubmitOutletForApproval true false false false = false := by decide
example : mustSubmitOutletForApproval false true false false = false := by decide
```

</details>

### [河北省河湖保护和治理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第二十八条　本省实行河湖保护名录制度，加强水源地保护和重点河湖专项整治。
> 县级以上人民政府水行政主管部门组织拟定本行政区域内的河湖保护名录，经上一级人民政府水行政主管部门审查，报本级人民政府批准并向社会公布。

[第 28 条 · 河湖保护名录编制与发布 · 查看 Lean 形式化](河北省河湖保护和治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖保护名录编制与发布。县级以上水行政主管部门拟定本行政区域内的名录，交上一级水行政主管部门审查，经本级人民政府批准并向社会公布。 -/
def catalogueProcedureComplete (draftedByCountyOrHigherWaterAuthority
    reviewedBySuperiorWaterAuthority approvedBySameLevelGovernment publicized : Bool) : Bool :=
  draftedByCountyOrHigherWaterAuthority && reviewedBySuperiorWaterAuthority &&
    approvedBySameLevelGovernment && publicized

theorem catalogueProcedureRequiresApproval (drafted reviewed published : Bool)
    (h : catalogueProcedureComplete drafted reviewed false published = true) : False := by
  simp [catalogueProcedureComplete] at h

example : catalogueProcedureComplete true true true true = true := by decide
example : catalogueProcedureComplete true false true true = false := by decide
example : catalogueProcedureComplete true true true false = false := by decide
```

</details>

> 第四十一条　大运河沿线设区的市、县级人民政府应当做好大运河文化保护传承利用、河道水系治理管护、生态保护修复等工作，实施文化遗产保护展示、河道水系资源条件改善、绿色生态廊道建设、文化旅游融合提升等工程，实现大运河沿线区域绿色发展、协调发展、高质量发展。

[第 41 条 · 大运河沿线地方政府的工作职责 · 查看 Lean 形式化](河北省河湖保护和治理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大运河沿线地方政府的工作职责。大运河沿线设区的市、县级人民政府承担文化保护传承利用、河道水系治理管护和生态保护修复等工作。 -/
inductive CanalGovernment where
  | cityWithDistricts | countyLevel | other

def hasCanalProtectionDuty (government : CanalGovernment) (alongCanal : Bool) : Bool :=
  match government with
  | .cityWithDistricts | .countyLevel => alongCanal
  | .other => false

theorem canalDutyRequiresLocationAlongCanal (alongCanal : Bool)
    (h : hasCanalProtectionDuty .cityWithDistricts alongCanal = true) : alongCanal = true := by
  exact h

example : hasCanalProtectionDuty .countyLevel true = true := by decide
example : hasCanalProtectionDuty .cityWithDistricts false = false := by decide
example : hasCanalProtectionDuty .other true = false := by decide
```

</details>

### [河北省沿海船舶边防治安管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53)

索引公布日 2012-11-25。

> 第三条　沿海船舶边防治安管理应当遵循积极预防、依法管理、教育与处罚相结合的原则。坚持公开、公平、公正，尊重和保障人权，保护公民的人格尊严。

[第 3 条 · 人权保障和人格尊严 · 查看 Lean 形式化](河北省沿海船舶边防治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人权保障和人格尊严。仅建模尊重和保障人权及保护公民人格尊严两项要求 -/
def meetsRightsPrinciples (respectsAndProtectsRights protectsDignity : Bool) : Bool :=
  respectsAndProtectsRights && protectsDignity

theorem rightsAndDignityRequired (rights dignity : Bool) :
    meetsRightsPrinciples rights dignity = true ↔ rights = true ∧ dignity = true := by
  simp [meetsRightsPrinciples]

example : meetsRightsPrinciples true true = true := by decide
example : meetsRightsPrinciples true false = false := by decide
```

</details>

> 第二十一条　对海事、渔事纠纷或者其他纠纷，当事人应当协商解决，协商解决不成的应当报告有关部门依法处理或者向人民法院提起诉讼，不得非法限制他人人身自由或者扣押他人的船舶、船上物品或者其他财物。

[第 21 条 · 纠纷解决路径 · 查看 Lean 形式化](河北省沿海船舶边防治安管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纠纷解决路径。当事人协商解决，协商不成时报告有关部门依法处理或者向人民法院提起诉讼 -/
def satisfiesDisputeRecourse (negotiated resolved reported sued : Bool) : Bool :=
  negotiated && (resolved || reported || sued)

theorem unresolvedDisputeRecourse (reported sued : Bool) :
    satisfiesDisputeRecourse true false reported sued = true ↔ reported = true ∨ sued = true := by
  simp [satisfiesDisputeRecourse]

example : satisfiesDisputeRecourse false false true true = false := by decide
example : satisfiesDisputeRecourse true false false true = true := by decide
example : satisfiesDisputeRecourse true false true false = true := by decide
example : satisfiesDisputeRecourse true false false false = false := by decide
```

</details>

### [河北省法律援助条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第二十二条　除《中华人民共和国法律援助法》第三十一条规定事项外，因经济困难没有委托代理人的当事人有下列事项之一的，可以向法律援助机构申请法律援助：
> （一）主张享受义务教育权利；
> （二）因公共卫生事件、安全生产事故、产品质量事故造成人身损害或者财产损失，请求赔偿；
> （三）因农村土地承包经营权及其流转产生的民事权益，请求确认或者赔偿；
> （四）因农作物受到损害产生的民事权益，请求赔偿；
> （五）因继承权受到侵害，请求确认或者赔偿；
> （六）婚姻关系中一方重婚或者与他人同居，另一方要求离婚或者主张相关权益；
> （七）国家和本省规定的其他事项。

[第 22 条 · 第一项、第三项至第五项 · 查看 Lean 形式化](河北省法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项、第三项至第五项。主张所列权益的当事人因经济困难未委托代理人时，可以向法律援助机构申请法律援助 -/
inductive AidClaim where
  | compulsoryEducation
  | ruralContractLand
  | cropDamage
  | infringedInheritance
  | other
  deriving DecidableEq

def eligibleThroughSelectedClaims (noAgentDueToHardship : Prop) (claim : AidClaim) : Prop :=
  noAgentDueToHardship ∧
    (claim = .compulsoryEducation ∨ claim = .ruralContractLand ∨
      claim = .cropDamage ∨ claim = .infringedInheritance)

theorem compulsoryEducationClaimSupportsApplication {noAgentDueToHardship : Prop}
    (hardship : noAgentDueToHardship) :
    eligibleThroughSelectedClaims noAgentDueToHardship .compulsoryEducation :=
  ⟨hardship, Or.inl rfl⟩

example : eligibleThroughSelectedClaims True .cropDamage := by unfold eligibleThroughSelectedClaims; decide
example : ¬ eligibleThroughSelectedClaims False .compulsoryEducation := by unfold eligibleThroughSelectedClaims; decide
```

</details>

> 第二十九条　申请人向法律援助机构申请法律援助事项，应当填写申请表，并提交下列材料：
> （一）居民身份证或者其他有效的身份证明，代为申请的还应当提交有代理权的证明；
> （二）经济困难状况说明及个人诚信承诺，或者依法不受经济困难条件限制的证明材料；
> （三）与申请事项有关的案件材料。
> 申请人可以通过服务窗口、网络平台等方式提出法律援助申请。法律援助机构应当采取措施，方便申请人线上办理、就近办理；对行动不便的老年人、残疾人、重病患者以及其他有特殊困难的当事人，可以提供上门服务。

[第 29 条 · 第一款 · 查看 Lean 形式化](河北省法律援助条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。申请应填写表格并提交有效身份证明及案件材料，代为申请还须证明代理权，另须经济困难说明和诚信承诺或不受经济困难条件限制的证明 -/
def aidApplicationComplete (form validIdentity byRepresentative authorityProof hardshipStatement
    integrityPledge exemptProof caseMaterials : Prop) : Prop :=
  form ∧ validIdentity ∧ (byRepresentative → authorityProof) ∧
    ((hardshipStatement ∧ integrityPledge) ∨ exemptProof) ∧ caseMaterials

theorem representativeApplicationNeedsAuthorityProof
    {form validIdentity byRepresentative authorityProof hardshipStatement integrityPledge
      exemptProof caseMaterials : Prop}
    (representative : byRepresentative) (noProof : ¬ authorityProof) :
    ¬ aidApplicationComplete form validIdentity byRepresentative authorityProof hardshipStatement
      integrityPledge exemptProof caseMaterials := by
  intro complete
  exact noProof (complete.2.2.1 representative)

example : aidApplicationComplete True True True True False False True True := by
  unfold aidApplicationComplete
  decide

example : ¬ aidApplicationComplete True True True False True True False True := by
  unfold aidApplicationComplete
  decide
```

</details>

### [河北省法治宣传教育条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1)

索引公布日 2026-09-23，施行日 2026-11-01。

> 第四十四条　县级以上人民政府司法行政部门未依法履行法治宣传教育工作职责的，由本级人民政府或者上级司法行政部门责令限期改正；逾期未改正的，予以通报批评；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分。

[第 44 条 · 司法行政部门未依法履职的处理 · 查看 Lean 形式化](河北省法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法行政部门未依法履职的处理。县级以上人民政府司法行政部门未依法履职的，由本级人民政府或上级司法行政部门责令限期改正；逾期未改正应予通报批评。 -/
inductive RectificationAuthority where
  | sameLevelGovernment | higherJusticeDepartment | other
  deriving DecidableEq

def rectificationOrderAuthorized (coveredJusticeDepartment failedDuty : Bool)
    (authority : RectificationAuthority) : Bool :=
  coveredJusticeDepartment && failedDuty &&
    (decide (authority = .sameLevelGovernment) ||
      decide (authority = .higherJusticeDepartment))

def criticismRequired (coveredJusticeDepartment failedDuty overdueUncorrected : Bool) :
    Bool :=
  coveredJusticeDepartment && failedDuty && overdueUncorrected

theorem CriticismRequiresUncorrectedAfterDeadline (overdueUncorrected : Bool) :
    criticismRequired true true overdueUncorrected = overdueUncorrected := by
  simp [criticismRequired]

example : rectificationOrderAuthorized true true .higherJusticeDepartment = true := by decide
example : rectificationOrderAuthorized true true .other = false := by decide
example : criticismRequired true true false = false := by decide
```

</details>

> 第四十五条　县级以上人民政府司法行政部门发现同级负有法治宣传教育职责的部门、单位，未依法履行法治宣传教育工作职责的，及时发出普法提示。普法提示应当明确问题事实、法律依据、整改要求和反馈时限等内容。
> 有关部门、单位收到普法提示后应当及时采取改进措施并反馈相关情况。未及时采取改进措施的，予以通报批评；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分。

[第 45 条 · 普法提示的触发与明确事项 · 查看 Lean 形式化](河北省法治宣传教育条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普法提示的触发与明确事项。县级以上司法行政部门发现同级有职责的部门或单位未依法履职时，应及时提示，提示应明确问题事实、法律依据、整改要求和反馈时限等事项。 -/
def reminderRequired (coveredJusticeDepartment sameLevel dutyAssigned nonperformanceFound :
    Bool) : Bool :=
  coveredJusticeDepartment && sameLevel && dutyAssigned && nonperformanceFound

def reminderHasListedItems (facts legalBasis correctionRequirements feedbackLimit : Bool) :
    Bool :=
  facts && legalBasis && correctionRequirements && feedbackLimit

theorem MissingFeedbackLimitLeavesReminderIncomplete (facts legalBasis correctionRequirements :
    Bool) :
    reminderHasListedItems facts legalBasis correctionRequirements false = false := by
  simp [reminderHasListedItems]

example : reminderRequired true true true true = true := by decide
example : reminderRequired true false true true = false := by decide
example : reminderHasListedItems true true true true = true := by decide
```

</details>

### [河北省测绘地理信息条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243)

索引公布日 2024-11-28，施行日 2025-03-01。

> 第十七条　从事测绘活动的单位应当依法取得相应等级的测绘资质。
> 测绘单位不得超越资质等级许可的范围从事测绘活动，不得以其他测绘单位的名义从事测绘活动，不得允许其他单位以本单位的名义从事测绘活动。

[第 17 条 · 测绘单位资质与名义管理 · 查看 Lean 形式化](河北省测绘地理信息条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 测绘单位资质与名义管理。单位须依法取得相应等级资质并遵守资质许可范围与双方名义限制 -/
def surveyEntityComplies
    (qualified inScope usesAnotherName lendsOwnName : Bool) : Prop :=
  qualified = true ∧ inScope = true ∧
    usesAnotherName = false ∧ lendsOwnName = false

theorem borrowedNameViolatesSurveyRules (lendsOwnName : Bool) :
    ¬ surveyEntityComplies true true true lendsOwnName := by
  intro compliant
  cases compliant.2.2.1

example : surveyEntityComplies true true false false := by
  unfold surveyEntityComplies
  decide

example : ¬ surveyEntityComplies true false false false := by
  unfold surveyEntityComplies
  decide
```

</details>

> 第五十条　违反本条例规定，未取得测绘资质擅自从事测绘活动的，责令停止违法行为，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，并处没收测绘工具。
> 以欺骗手段取得测绘资质从事测绘活动的，吊销测绘资质证书，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，并处没收测绘工具。

[第 50 条 · 单位资质违法的行政处罚 · 查看 Lean 形式化](河北省测绘地理信息条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位资质违法的行政处罚。无资质测绘与骗取资质后测绘均适用约定报酬一至二倍罚款及没收，并按违法类型分别责令停止或吊销资质，情节严重加没收工具 -/
inductive SurveyQualificationViolation where
  | unqualified | fraudulentlyQualified
  deriving DecidableEq

def surveyQualificationSanctions
    (violation : SurveyQualificationViolation) (serious : Bool)
    (agreedPay fine : Nat)
    (stop revoke confiscateIncome confiscateResults confiscateTools : Bool) : Prop :=
  agreedPay ≤ fine ∧ fine ≤ 2 * agreedPay ∧
  (stop = true ↔ violation = .unqualified) ∧
  (revoke = true ↔ violation = .fraudulentlyQualified) ∧
  confiscateIncome = true ∧ confiscateResults = true ∧ confiscateTools = serious

theorem seriousFraudulentSurveySanctions
    (agreedPay fine : Nat) (stop revoke income results tools : Bool)
    (imposed : surveyQualificationSanctions .fraudulentlyQualified true
      agreedPay fine stop revoke income results tools) :
    revoke = true ∧ tools = true :=
  ⟨imposed.2.2.2.1.mpr rfl, imposed.2.2.2.2.2.2⟩

example : surveyQualificationSanctions .unqualified false 100 200
    true false true true false := by
  unfold surveyQualificationSanctions
  decide

example : ¬ surveyQualificationSanctions .fraudulentlyQualified true 100 201
    false true true true true := by
  unfold surveyQualificationSanctions
  decide
```

</details>

### [河北省海域使用管理条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54)

索引公布日 2020-07-30，施行日 2020-07-30。

> 第三条　在本省管辖海域内从事持续使用特定海域三个月以上的排他性用海活动，适用本条例。

[第 3 条 · 条例适用范围 · 查看 Lean 形式化](河北省海域使用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。限本省管辖海域内持续使用特定海域满三个月的排他性活动 -/
def seaUseInScope (provincial fixedArea continuous exclusive : Bool)
    (months : Nat) : Bool :=
  provincial && fixedArea && continuous && exclusive && decide (3 ≤ months)

theorem scopeThreshold (months : Nat) :
    seaUseInScope true true true true months = true ↔ 3 ≤ months := by
  simp [seaUseInScope]

example : seaUseInScope true true true true 3 = true := by decide
example : seaUseInScope true true true true 2 = false := by decide
example : seaUseInScope true true true false 4 = false := by decide
```

</details>

> 第十一条　海洋功能区划和海域使用规划一经批准，必须严格执行。确需修改的，由原编制机关会同本级有关部门提出修改方案，报原批准机关批准。

[第 11 条 · 已获批准的海洋功能区划及海域使用规划 · 查看 Lean 形式化](河北省海域使用管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已获批准的海洋功能区划及海域使用规划。批准后必须严格执行，确需修改时由原编制机关会同同级有关部门提出方案并报原批准机关批准 -/
def strictImplementationRequired (approved : Bool) : Bool := approved

def revisionMeetsProcedure (approved necessary originalDrafter sameLevelDepartments
    originalApproval : Bool) : Bool :=
  if approved then necessary && originalDrafter && sameLevelDepartments && originalApproval
  else true

theorem requiredRevisionProcedure (drafter departments approval : Bool) :
    revisionMeetsProcedure true true drafter departments approval = true ↔
      (drafter = true ∧ departments = true) ∧ approval = true := by
  simp [revisionMeetsProcedure]

example : revisionMeetsProcedure true true true true true = true := by decide
example : revisionMeetsProcedure true true true false true = false := by decide
example : revisionMeetsProcedure true false true true true = false := by decide
```

</details>

### [河北省消费者权益保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a)

索引公布日 2017-07-28，施行日 2017-11-01。

> 第二十四条　依法适用七日内无理由退货的商品应当完好。商品能够保持原有品质、功能，商品本身、配件、商标标识齐全的，视为商品完好。
> 消费者基于查验需要而打开商品包装，或者为确认商品的品质、功能进行合理的调试不影响商品的完好。

[第 24 条 · 依法适用七日无理由退货的商品完好认定 · 查看 Lean 形式化](河北省消费者权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法适用七日无理由退货的商品完好认定。品质和功能保持原状且商品本身、配件、商标标识齐全的，视为完好。查验拆包和为确认品质功能而合理调试本身均不影响认定。 -/
def deemedIntact (originalQuality originalFunction itemComplete accessoriesComplete
    labelsComplete _openedForInspection _reasonablyAdjustedForCheck : Bool) : Bool :=
  originalQuality && originalFunction && itemComplete && accessoriesComplete && labelsComplete

theorem inspectionDoesNotAlterIntactStatus
    (quality functionality item accessories labels opened adjusted : Bool) :
    deemedIntact quality functionality item accessories labels opened adjusted =
      deemedIntact quality functionality item accessories labels false false := by
  rfl

example : deemedIntact true true true true true true true = true := by decide
example : deemedIntact true true true false true true true = false := by decide
```

</details>

> 第四十八条　有关行政部门对消费者权益保护委员会就消费者合法权益保护事项的反映、查询、建议，应当在十五个工作日内予以答复，逾期不作答复的，消费者权益保护委员会可以向被查询单位的上级单位反映，上级单位应当及时处理，并在十五个工作日内予以回复。

[第 48 条 · 消费者权益保护委员会向被查询单位的上级单位反映 · 查看 Lean 形式化](河北省消费者权益保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消费者权益保护委员会向被查询单位的上级单位反映。有关行政部门就委员会反映、查询或建议的合法权益保护事项，在十五个工作日内应予答复。超过期限仍未答复时委员会可以向上级单位反映。 -/
def mayEscalateUnansweredMatter (elapsedWorkdays : Nat) (answered : Bool) : Prop :=
  15 < elapsedWorkdays ∧ answered = false

theorem unansweredEscalationRequiresExpiredWindow (days : Nat) (answered : Bool)
    (h : mayEscalateUnansweredMatter days answered) : 15 < days :=
  h.1

example : mayEscalateUnansweredMatter 16 false := by
  unfold mayEscalateUnansweredMatter
  decide

example : ¬ mayEscalateUnansweredMatter 15 false := by
  unfold mayEscalateUnansweredMatter
  decide

example : ¬ mayEscalateUnansweredMatter 16 true := by
  unfold mayEscalateUnansweredMatter
  decide
```

</details>

### [河北省消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401)

索引公布日 2024-09-25，施行日 2024-11-09。

> 第六条　任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务，都有举报、投诉和制止危害公共消防安全行为的权利。有关部门应当对举报、投诉人的信息予以保密，保护其合法权益。
> 任何单位和成年人都有参加有组织的灭火工作的义务。

[第 6 条 · 举报投诉人信息保密与权益保护 · 查看 Lean 形式化](河北省消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉人信息保密与权益保护。有关部门应当对消防安全举报人、投诉人的信息予以保密并保护其合法权益 -/
inductive ReporterProtection where
  | informationConfidentiality
  | protectionOfLawfulInterests

def reporterProtections (reported complained : Bool) : List ReporterProtection :=
  if reported || complained then
    [.informationConfidentiality, .protectionOfLawfulInterests]
  else
    []

theorem complaintTriggersBothProtections (reported : Bool) :
    reporterProtections reported true =
      [.informationConfidentiality, .protectionOfLawfulInterests] := by
  simp [reporterProtections]

example : reporterProtections false true =
    [.informationConfidentiality, .protectionOfLawfulInterests] := rfl
example : reporterProtections false false = [] := rfl
```

</details>

> 第二十三条　消防规划确定的消防站和其他公共消防设施建设用地，任何单位和个人不得擅自变更。

[第 23 条 · 消防规划设施建设用地保护 · 查看 Lean 形式化](河北省消防条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防规划设施建设用地保护。单位和个人不得擅自变更消防规划确定的消防站或者其他公共消防设施建设用地 -/
inductive FacilityLandUse where
  | fireStation
  | otherPublicFireFacility
  | unrelated

def unauthorizedChangeProhibited (designatedInPlan authorizationObtained : Bool)
    (landUse : FacilityLandUse) : Bool :=
  designatedInPlan && !authorizationObtained &&
    (match landUse with
     | .fireStation | .otherPublicFireFacility => true
     | .unrelated => false)

theorem bothPlannedLandTypesProtected :
    unauthorizedChangeProhibited true false .fireStation = true ∧
    unauthorizedChangeProhibited true false .otherPublicFireFacility = true := by
  exact ⟨rfl, rfl⟩

example : unauthorizedChangeProhibited true false .otherPublicFireFacility = true := rfl
example : unauthorizedChangeProhibited false false .fireStation = false := rfl
example : unauthorizedChangeProhibited true true .fireStation = false := rfl
```

</details>

### [河北省涉案财物价格认定条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc)

索引公布日 2024-07-25，施行日 2024-11-01。

> 第十条　价格认定实行分级管理，由提出机关向本行政区域内同级人民政府价格主管部门提出价格认定申请。
> 对重大、疑难的价格认定事项，价格主管部门与提出机关协商一致，并征得上一级人民政府价格主管部门同意后，提出机关可以向上一级人民政府价格主管部门提出价格认定申请。

[第 10 条 · 同级申请及上一级申请 · 查看 Lean 形式化](河北省涉案财物价格认定条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级申请及上一级申请。同级申请应向本行政区域内同级价格主管部门提出；重大或疑难事项向上一级申请须经价格主管部门与提出机关协商一致，并征得上一级主管部门同意。 -/
inductive PriceApplicationRoute where
  | sameLevel | nextHigherLevel

def priceApplicationAllowed (route : PriceApplicationRoute)
    (withinArea major difficult agreed higherConsent : Bool) : Bool :=
  match route with
  | .sameLevel => withinArea
  | .nextHigherLevel => (major || difficult) && agreed && higherConsent

theorem higherApplicationRequiresConsent (area major difficult agreed : Bool) :
    priceApplicationAllowed .nextHigherLevel area major difficult agreed false = false := by
  simp [priceApplicationAllowed]

example : priceApplicationAllowed .nextHigherLevel true false true true true = true := by decide
example : priceApplicationAllowed .nextHigherLevel true true false true false = false := by decide
example : priceApplicationAllowed .sameLevel false true true true true = false := by decide
```

</details>

> 第二十八条　价格认定事项当事人对价格认定结论或者复核决定有异议的，可以自收到价格认定结论书或者复核决定之日起，由本人或者其委托代理人，在提出机关或者有关机关规定时限内向其提出复核申请，并提供相关理由和依据，由提出机关或者有关机关按照规定提出复核。

[第 28 条 · 当事人向机关申请复核 · 查看 Lean 形式化](河北省涉案财物价格认定条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当事人向机关申请复核。收到价格认定结论书或复核决定且有异议的当事人，可由本人或委托代理人在有关机关规定时限内向该机关申请复核，提供理由和依据。 -/
inductive ReviewFiler where
  | party | entrustedAgent | other

def priceReviewRequest (filer : ReviewFiler)
    (received disputed timely correctOffice reasons basis : Bool) : Bool :=
  let authorized := match filer with
    | .party | .entrustedAgent => true
    | .other => false
  authorized && received && disputed && timely && correctOffice && reasons && basis

theorem priceReviewNeedsReasonsAndBasis (filer : ReviewFiler)
    (reasons basis : Bool) (missing : reasons = false ∨ basis = false) :
    priceReviewRequest filer true true true true reasons basis = false := by
  rcases missing with h | h <;> simp [priceReviewRequest, h]

example : priceReviewRequest .entrustedAgent true true true true true true = true := by decide
example : priceReviewRequest .other true true true true true true = false := by decide
example : priceReviewRequest .party true true false true true true = false := by decide
```

</details>

### [河北省清真食品管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911)

国家库快照版本 4028abcc6127779301612859af5a1911。

> 第九条　清真食品准营证和清真标识牌由省人民政府民族事务行政主管部门统一制样，由县级以上人民政府民族事务行政主管部门负责监制，由核发部门年检。
> 禁止出租、转让、倒卖或私自制作清真食品准营证和清真标识牌。（注：该条设立的清真食品准营证和清真标识牌由县级以上人民政府民族事务行政主管部门进行年检的规定，已于2004年7月22日河北省第十届人民代表大会常务委员会第十次会议决定废止）

[第 9 条 · 清真食品准营证和标识牌的禁止行为 · 查看 Lean 形式化](河北省清真食品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清真食品准营证和标识牌的禁止行为。对任一证牌，出租、转让、倒卖或私自制作均属于禁止行为 -/
inductive FoodCredential where
  | operatingPermit
  | identificationSign
  | other

inductive CredentialAction where
  | rentOut
  | transfer
  | resell
  | makeWithoutAuthorization
  | other

def credentialActionProhibited : FoodCredential → CredentialAction → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => true

theorem credentialActionProhibited_transfer :
    credentialActionProhibited .operatingPermit .transfer = true ∧
    credentialActionProhibited .identificationSign .transfer = true := by decide

example : credentialActionProhibited .identificationSign .resell = true := by decide
example : credentialActionProhibited .other .rentOut = false := by decide
```

</details>

> 第十二条　生产经营清真食品的单位和个人，应当在生产经营场所的显著位置悬挂清真标识牌。

[第 12 条 · 经营场所悬挂标识牌的义务 · 查看 Lean 形式化](河北省清真食品管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所悬挂标识牌的义务。从事清真食品生产经营的单位或个人须在生产经营场所显著位置悬挂标识牌 -/
def signDisplayViolation (operator postedAtOperatingSite conspicuous : Bool) : Bool :=
  operator && !(postedAtOperatingSite && conspicuous)

theorem signDisplayViolation_of_inconspicuous :
    signDisplayViolation true true false = true := by decide

example : signDisplayViolation true false true = true := by decide
example : signDisplayViolation true true true = false := by decide
example : signDisplayViolation false false false = false := by decide
```

</details>

### [河北省渔业条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542)

索引公布日 2013-09-27，施行日 2013-09-27。

> 第十二条　按照水域综合利用规划在国家所有的水域、滩涂从事养殖生产的单位和个人，应当向水域、滩涂所在地县级以上人民政府渔业行政主管部门申领养殖证。
> 集体所有的或者全民所有由农业集体经济组织使用的水域、滩涂，可以由个人或者集体承包，从事养殖生产。
> 使用跨地区的水域从事养殖生产的单位和个人，应当向水域所在地县、市的共同上一级人民政府渔业行政主管部门申领养殖证。

[第 12 条 · 养殖证申请机关 · 查看 Lean 形式化](河北省渔业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖证申请机关。对符合水域综合利用规划、使用国家所有水域或滩涂的养殖申请，跨地区水域应向共同上一级渔业行政主管部门申领养殖证，其他应向所在地县级以上渔业行政主管部门申领 -/
inductive AquacultureApplicationOffice where
  | localCountyOrAbove | commonSuperior
  deriving DecidableEq

def plannedStateWaterApplicationOffice
    (inPlan stateOwned crossRegionWater : Bool) : Option AquacultureApplicationOffice :=
  if inPlan && stateOwned then
    some (if crossRegionWater then .commonSuperior else .localCountyOrAbove)
  else none

theorem cross_region_uses_common_superior (crossRegionWater : Bool) :
    plannedStateWaterApplicationOffice true true crossRegionWater = some .commonSuperior ↔
      crossRegionWater = true := by
  cases crossRegionWater <;> decide

example : plannedStateWaterApplicationOffice true true false = some .localCountyOrAbove := by decide
example : plannedStateWaterApplicationOffice true false false = none := by decide
example : plannedStateWaterApplicationOffice true true true = some .commonSuperior := by decide
```

</details>

> 第十四条　核发养殖证应当优先安排以下当地渔业生产者：
> （一）主要依靠毗邻的养殖水域、滩涂维持基本生活的；
> （二）因渔业生产结构调整从捕捞业转产从事养殖业的；
> （三）因养殖规划调整需要另行安排养殖场所的。

[第 14 条 · 养殖证核发优先安排 · 查看 Lean 形式化](河北省渔业条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖证核发优先安排。当地渔业生产者具有临近水域基本生活依赖、结构调整转产、规划调整另行安排场所三种事由之一时，应当优先安排 -/
def hasAquaculturePriority
    (localProducer dependsOnAdjacentWaters switchedFromFishing needsRelocation : Bool) : Bool :=
  localProducer && (dependsOnAdjacentWaters || switchedFromFishing || needsRelocation)

theorem relocation_qualifies_local_producer (dependsOnAdjacentWaters switchedFromFishing : Bool) :
    hasAquaculturePriority true dependsOnAdjacentWaters switchedFromFishing true = true := by
  simp [hasAquaculturePriority]

example : hasAquaculturePriority true false true false = true := by decide
example : hasAquaculturePriority true false false false = false := by decide
example : hasAquaculturePriority false true false false = false := by decide
```

</details>

### [河北省渔业船舶管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965)

索引公布日 2023-07-27，施行日 2023-09-01。

> 第二十二条　渔业船舶所有者需要变更渔业船舶下列事项的，应当向原登记部门申请办理变更登记：
> （一）船名；
> （二）船舶主尺度、吨位或者船舶种类；
> （三）船舶主机类型、数量或者功率；
> （四）船舶所有者姓名、名称或者地址，船舶所有权发生转移的除外；
> （五）船舶产权的共有情况；
> （六）船舶抵押合同、租赁合同。

[第 22 条 · 第一项至第六项 · 查看 Lean 形式化](河北省渔业船舶管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项至第六项。所有者拟变更列明事项时须向原登记部门申请变更登记，其中所有者姓名、名称或地址的变更排除所有权转移情形 -/
inductive RegistrationChange where
  | vesselName | dimensionsTonnageOrType | engineDetails
  | ownerDetails | coOwnership | mortgageOrLease

def requiresOriginalRegistrationApplication
    (change : RegistrationChange) (ownershipTransferred : Bool) : Bool :=
  match change with
  | .ownerDetails => !ownershipTransferred
  | _ => true

theorem vesselNameStillTriggersApplication :
    requiresOriginalRegistrationApplication .vesselName true = true ∧
    requiresOriginalRegistrationApplication .ownerDetails true = false := by decide

example : requiresOriginalRegistrationApplication .ownerDetails false = true := by decide
example : requiresOriginalRegistrationApplication .ownerDetails true = false := by decide
example : requiresOriginalRegistrationApplication .mortgageOrLease false = true := by decide
```

</details>

> 第三十八条　沿海设区的市、县（市）人民政府应当根据经济社会发展需要，依据国土空间规划，统筹渔业港口布局，编制本地渔业港口建设规划，报省人民政府渔业行政主管部门备案。
> 对投入使用并符合规划建设要求，需要认定为渔业港口的，由港口所在地县级人民政府提出认定申请，经设区的市人民政府同意，报省人民政府渔业行政主管部门审核，由省人民政府批准后公布。
> 渔业港口建设使用土地和水域的，按照城乡规划、土地、海洋生态环境保护、海域使用、河道和航道管理等法律、法规的规定办理。

[第 38 条 · 第二款渔业港口认定 · 查看 Lean 形式化](河北省渔业船舶管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款渔业港口认定。对已投入使用并符合规划建设要求且需要认定的港口，由所在地县级政府提出申请，设区的市政府同意后报省政府渔业行政主管部门审核，省政府批准后公布 -/
def readyToAnnouncePortRecognition
    (inUse meetsPlan needsRecognition countyApplied cityAgreed
      fisheriesReviewed provinceApproved : Bool) : Bool :=
  inUse && meetsPlan && needsRecognition && countyApplied && cityAgreed &&
    fisheriesReviewed && provinceApproved

theorem withoutProvincialApprovalNotReady :
    readyToAnnouncePortRecognition true true true true true true false = false := by decide

example : readyToAnnouncePortRecognition true true true true true true true = true := by decide
example : readyToAnnouncePortRecognition true false true true true true true = false := by decide
example : readyToAnnouncePortRecognition true true true true false true true = false := by decide
```

</details>

### [河北省港口条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be)

索引公布日 2026-07-23，施行日 2026-09-01。

> 第十八条　获准使用港口岸线的建设项目，应当在取得岸线批准文件之日起三年内开工建设。逾期未开工建设，批准文件失效。
> 批准文件失效后，如继续建设该项目需要使用港口岸线，应当重新办理港口岸线使用审批手续。

[第 18 条 · 批准文件失效后重新申请 · 查看 Lean 形式化](河北省港口条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准文件失效后重新申请。获准使用港口岸线的建设项目逾三年未开工，批准文件失效；失效后继续建设且仍需使用港口岸线的，应重新办理审批 -/
def shorelineApprovalExpired (threeYearPeriodElapsed startedWithinPeriod : Bool) : Bool :=
  threeYearPeriodElapsed && !startedWithinPeriod

def mustReapplyForShorelineUse
    (threeYearPeriodElapsed startedWithinPeriod continuesProject needsShoreline : Bool) : Bool :=
  shorelineApprovalExpired threeYearPeriodElapsed startedWithinPeriod &&
    continuesProject && needsShoreline

theorem reapprovalRequiredForContinuedShorelineUse :
    mustReapplyForShorelineUse true false true true = true := by decide

example : mustReapplyForShorelineUse true true true true = false := by decide
example : mustReapplyForShorelineUse true false true false = false := by decide
example : mustReapplyForShorelineUse false false true true = false := by decide
```

</details>

> 第二十六条　省人民政府交通运输主管部门依法对港口工程建设项目的招标投标工作进行监督管理。
> 港口工程建设项目法人应当根据招标投标工作进度，依法将资格预审文件、招标文件、资格审查结果和评标结果报国务院交通运输主管部门或者省人民政府交通运输主管部门备案。

[第 26 条 · 港口工程招标投标备案材料及机关 · 查看 Lean 形式化](河北省港口条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口工程招标投标备案材料及机关。项目法人按进度将资格预审文件、招标文件、资格审查结果和评标结果报国务院交通运输主管部门或者省人民政府交通运输主管部门备案 -/
inductive FilingAuthority where
  | stateCouncilTransport
  | provincialTransport
  | other

def biddingFilingMeetsRequirements (authority : FilingAuthority)
    (prequalificationFiled biddingDocumentsFiled qualificationResultsFiled
      evaluationResultsFiled : Bool) : Bool :=
  let listedAuthority := match authority with
    | .stateCouncilTransport | .provincialTransport => true
    | .other => false
  listedAuthority && prequalificationFiled && biddingDocumentsFiled &&
    qualificationResultsFiled && evaluationResultsFiled

theorem filingAcceptedAtEitherListedAuthority :
    biddingFilingMeetsRequirements .stateCouncilTransport true true true true = true ∧
    biddingFilingMeetsRequirements .provincialTransport true true true true = true := by decide

example : biddingFilingMeetsRequirements .other true true true true = false := by decide
example : biddingFilingMeetsRequirements .provincialTransport true true true false = false := by decide
```

</details>

### [河北省港口污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第十七条　新建、改建、扩建的码头工程应当依法同步设计、建设岸电设施，已建码头应当依法逐步实施岸电设施改造，但油气化工码头除外。码头岸电设施的供电能力应当与靠泊船舶的用电需求相适应。
> 港口经营人应当加强码头岸电设施的管理、使用、维护保养，发生故障及时修复，使其保持良好状态。

[第 17 条 · 已建码头的岸电设施改造 · 查看 Lean 形式化](河北省港口污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建码头的岸电设施改造。已建码头依法逐步实施岸电设施改造，已建油气化工码头适用本款例外。 -/
def gradualShorePowerRetrofitRequired (existing oilGasChemical : Bool) : Bool :=
  existing && !oilGasChemical

theorem existingOilGasChemicalTerminalRetrofitException :
    gradualShorePowerRetrofitRequired true true = false := by decide

example : gradualShorePowerRetrofitRequired true false = true := by decide
example : gradualShorePowerRetrofitRequired false false = false := by decide
```

</details>

> 第三十八条　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。具备岸电供应能力的港口经营人、岸电供电企业应当按照国家规定为具备岸电使用条件的船舶提供岸电。

[第 38 条 · 岸电使用与供应 · 查看 Lean 形式化](河北省港口污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸电使用与供应。具备使用条件的靠港船舶原则上依法使用岸电，使用清洁低碳能源的除外。港口经营人或岸电供电企业具备供应能力时，依法向具备使用条件的船舶供应。 -/
def shorePowerUseRequired (inPort eligible usesCleanLowCarbonEnergy : Bool) : Bool :=
  inPort && eligible && !usesCleanLowCarbonEnergy

def shorePowerSupplyRequired (providerCapable vesselEligible : Bool) : Bool :=
  providerCapable && vesselEligible

theorem cleanEnergyVesselExceptionAndProviderDuty :
    shorePowerUseRequired true true true = false ∧
      shorePowerSupplyRequired true true = true := by decide

example : shorePowerUseRequired true true false = true := by decide
example : shorePowerSupplyRequired true false = false := by decide
```

</details>

### [河北省湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第十三条　本省实行湿地面积总量管控制度，将湿地面积总量管控目标纳入湿地保护目标责任制，落实湿地面积总量管控目标的要求。
> 省人民政府林业草原、自然资源主管部门会同有关部门根据国家确定的本省湿地面积总量管控目标、湿地资源状况和自然变化情况，确定设区的市湿地面积总量管控目标，报省人民政府批准。

[第 13 条 · 设区的市湿地面积总量管控目标 · 查看 Lean 形式化](河北省湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区的市湿地面积总量管控目标。设区的市目标制定考虑国家确定的本省目标、湿地资源状况和自然变化，并报省政府批准 -/
def municipalWetlandTargetRequirements
    (provincialTarget wetlandResources naturalChanges provincialApproval : Bool) : Bool :=
  provincialTarget && wetlandResources && naturalChanges && provincialApproval

theorem approvalDoesNotReplaceNaturalChangeReview (target resources : Bool) :
    municipalWetlandTargetRequirements target resources false true = false := by
  cases target <;> cases resources <;> decide

example : municipalWetlandTargetRequirements true true true true = true := by decide
example : municipalWetlandTargetRequirements true true true false = false := by decide
```

</details>

> 第十四条　本省对湿地实行分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，重要湿地以外的湿地为一般湿地。重要湿地依法划入生态保护红线。

[第 14 条 · 湿地分级及生态保护红线 · 查看 Lean 形式化](河北省湿地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地分级及生态保护红线。将国家和省级重要湿地归为重要湿地并适用依法划入生态保护红线的要求 -/
inductive WetlandLevel where
  | nationalImportant | provincialImportant | general

def requiredRedlineInclusion (level : WetlandLevel) : Bool :=
  match level with
  | .nationalImportant | .provincialImportant => true
  | .general => false

theorem importantWetlandLevelsRequireRedline :
    (requiredRedlineInclusion .nationalImportant &&
     requiredRedlineInclusion .provincialImportant) = true := by decide

example : requiredRedlineInclusion .provincialImportant = true := by decide
example : requiredRedlineInclusion .general = false := by decide
```

</details>

### [河北省燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1)

索引公布日 2019-11-29，施行日 2020-04-01。

> 第十九条　有下列情形之一的，燃气管理部门应当采取措施，保障燃气用户的正常用气：
> （一）管道燃气经营者临时调整供气量或者暂停供气未及时恢复正常供气的；
> （二）管道燃气经营者因突发事件影响供气未采取紧急措施的；
> （三）燃气经营者擅自停业、歇业的；
> （四）燃气经营者被依法撤回、撤销、注销、吊销燃气经营许可的。
> 4.  　经营服务

[第 19 条 · 正常用气保障职责 · 查看 Lean 形式化](河北省燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正常用气保障职责。管道燃气经营者未及时恢复临时调整或暂停的供气，或者突发事件影响供气而未采取紧急措施，以及经营者擅自停业、歇业或者经营许可依法失效时，燃气管理部门应采取正常用气保障措施。 -/
inductive GasPermitStatus where
  | effective | withdrawn | revoked | cancelled | rescinded

def gasPermitLegallyEnded : GasPermitStatus → Bool
  | .effective => false
  | .withdrawn | .revoked | .cancelled | .rescinded => true

def gasSupplySupportRequired
    (pipelineOperator temporarilyAdjusted suspended timelyRestored emergencyAffectedSupply
      emergencyMeasuresTaken unauthorizedClosure : Bool) (permit : GasPermitStatus) : Bool :=
  (pipelineOperator && (temporarilyAdjusted || suspended) && !timelyRestored) ||
  (pipelineOperator && emergencyAffectedSupply && !emergencyMeasuresTaken) ||
  unauthorizedClosure || gasPermitLegallyEnded permit

theorem unrestoredPipelineSuspensionRequiresSupport :
    gasSupplySupportRequired true false true false false false false .effective = true :=
  by decide

example : gasSupplySupportRequired true true false true false false false .effective = false :=
  by decide
example : gasSupplySupportRequired false false false false false false false .cancelled = true :=
  by decide
```

</details>

> 第四十一条　提倡燃气经营者和燃气用户投保相关责任保险。任何单位和个人不得强制燃气经营者和燃气用户投保。
> 6.  　安全管理

[第 41 条 · 相关责任保险的自愿投保 · 查看 Lean 形式化](河北省燃气管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关责任保险的自愿投保。条例提倡燃气经营者和燃气用户投保相关责任保险，任何单位和个人均不得强制这两类主体投保。 -/
inductive GasInsuranceSubject where
  | operator | user | other

def gasLiabilityInsuranceEncouraged : GasInsuranceSubject → Bool
  | .operator | .user => true
  | .other => false

def gasLiabilityInsuranceProhibited (subject : GasInsuranceSubject) (compulsory : Bool) :
    Bool :=
  gasLiabilityInsuranceEncouraged subject && compulsory

theorem compulsoryUserInsuranceProhibited :
    gasLiabilityInsuranceProhibited .user true = true := by decide

example : gasLiabilityInsuranceEncouraged .operator = true := by decide
example : gasLiabilityInsuranceProhibited .operator false = false := by decide
```

</details>

### [河北省爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484)

索引公布日 2017-09-28，施行日 2017-09-28。

> 第十条　乡级人民政府、街道办事处和国家机关、社会团体、企业事业单位及其他组织，应当设立爱国卫生组织或者指定专（兼）职人员，负责本辖区、本单位的爱国卫生日常工作。

[第 10 条 · 本辖区、本单位的爱国卫生日常工作安排 · 查看 Lean 形式化](河北省爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本辖区、本单位的爱国卫生日常工作安排。乡级政府、街道办及规定的机关和其他组织，应设立爱国卫生组织或者指定专兼职人员负责日常工作。 -/
def hasDailyWorkArrangement (organizationEstablished personnelDesignated : Bool) : Bool :=
  organizationEstablished || personnelDesignated

theorem organization_satisfies_staffing_requirement (personnelDesignated : Bool) :
    hasDailyWorkArrangement true personnelDesignated = true := rfl

example : hasDailyWorkArrangement false true = true := rfl
example : hasDailyWorkArrangement false false = false := rfl
```

</details>

> 第二十九条　对违反条例的行为，国家已有法律、法规规定的，由其规定的执法部门进行处罚；规定的执法部门未依法处理的，爱卫会应当督促其依法处理。

[第 29 条 · 国家已有法律、法规规定时的督促处理 · 查看 Lean 形式化](河北省爱国卫生条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家已有法律、法规规定时的督促处理。条例违法行为已有国家法律、法规规定的，由其规定的执法部门处罚。该部门未依法处理的，爱卫会应督促其依法处理。 -/
def mustUrgeLawfulHandling (violation nationalProvision departmentHandledLawfully : Bool) : Bool :=
  violation && nationalProvision && !departmentHandledLawfully

theorem supervision_when_designated_department_fails (departmentHandledLawfully : Bool) :
    mustUrgeLawfulHandling true true departmentHandledLawfully = !departmentHandledLawfully := rfl

example : mustUrgeLawfulHandling true true false = true := rfl
example : mustUrgeLawfulHandling true true true = false := rfl
example : mustUrgeLawfulHandling true false false = false := rfl
```

</details>

### [河北省献血条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127)

索引公布日 2025-07-29，施行日 2025-07-29。

> 第十四条　每年十月为无偿献血宣传月。
> 县级以上人民政府卫生健康等有关部门和血站应当在宣传月集中开展献血宣传，引导社会力量参与献血活动。

[第 14 条 · 宣传月和集中宣传主体 · 查看 Lean 形式化](河北省献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传月和集中宣传主体。每年十月由县级以上人民政府卫生健康等有关部门和血站集中开展献血宣传。 -/
def concentratedPublicity (month : Nat) (qualifyingDepartment bloodStation : Bool) : Bool :=
  decide (month = 10) && (qualifyingDepartment || bloodStation)

theorem octoberTriggersBothActors :
    concentratedPublicity 10 true false = true ∧
    concentratedPublicity 10 false true = true := by decide

example : concentratedPublicity 10 false true = true := by decide
example : concentratedPublicity 9 true true = false := by decide
```

</details>

> 第三十五条　在本省获得国家无偿献血奉献奖终身荣誉奖、金奖、银奖，无偿捐献造血干细胞奖或者无偿献血志愿服务终身荣誉奖的个人，凭相关证件免费游览政府投资兴办的公园、风景名胜区、旅游风景区等场所，到政府举办的医疗机构就诊免缴普通门诊诊察费自费部分，免费乘坐城市公共交通工具。
> 设区的市、县（市、区）可以根据本地实际制定关爱献血者的具体措施。

[第 35 条 · 第一款免费公共交通权益 · 查看 Lean 形式化](河北省献血条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款免费公共交通权益。在本省获得列举奖项的个人凭相关证件免费乘坐城市公共交通工具。 -/
inductive DonorAward where
  | lifetimeDonation | gold | silver | stemCellDonation | lifetimeVolunteer | other
  deriving DecidableEq

def listedAward : DonorAward → Bool
  | .other => false
  | _ => true

def freeCityTransit (award : DonorAward) (inProvince credential : Bool) : Bool :=
  listedAward award && inProvince && credential

theorem freeTransitRequiresCredential (award : DonorAward) (inProvince credential : Bool)
    (eligible : freeCityTransit award inProvince credential = true) : credential = true := by
  cases credential <;> simp_all [freeCityTransit]

example : freeCityTransit .gold true true = true := by decide
example : freeCityTransit .gold true false = false := by decide
```

</details>

### [河北省现代商贸物流发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6)

索引公布日 2026-05-28，施行日 2026-07-01。

> 第五条　本省加强与北京市、天津市以及其他省份现代商贸物流衔接协作，推动重大基础设施共建共用，协同构建服务网络。

[第 5 条 · 跨省市物流衔接协作 · 查看 Lean 形式化](河北省现代商贸物流发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨省市物流衔接协作。将重大基础设施共建共用与协同构建服务网络分别建模为本条所列的协作工作 -/
def cooperationMeasuresCovered (jointConstruction sharedUse coordinatedNetwork : Bool) : Bool :=
  jointConstruction && sharedUse && coordinatedNetwork

theorem constructionWithoutSharedUseIsIncomplete (coordinatedNetwork : Bool) :
    cooperationMeasuresCovered true false coordinatedNetwork = false := by
  cases coordinatedNetwork <;> decide

example : cooperationMeasuresCovered true true true = true := by decide
example : cooperationMeasuresCovered true true false = false := by decide
```

</details>

> 第四十条　县级以上人民政府及其有关部门应当支持商贸物流设施设备数字化改造升级，引导企业运用物联网、大数据、人工智能等先进技术，创新智慧化应用场景。鼓励有条件的城市和地区建设智慧物流“大脑”，优化物流运行。
> 县级以上人民政府及其数据管理等有关部门应当依法推进部门、企业及港口、公路、铁路、航空等业务数据开放互联，建立健全商贸物流数据分类及交换应用标准规范，完善公共数据共享开放清单，推动公共数据资源开放共享、授权运营和企业物流数据市场化流通。
> 鼓励制造业集群企业加快数智技术与产业链供应链深度融合，带动上下游企业协同转型，建设数智供应链实验室、数智共享平台，推动数据流转和信息交互，打造数智供应链集群。

[第 40 条 · 商贸物流设施设备数字化改造 · 查看 Lean 形式化](河北省现代商贸物流发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商贸物流设施设备数字化改造。县级以上人民政府及其有关部门应当支持数字化改造升级，并引导企业运用先进技术创新智慧化应用场景 -/
def digitalUpgradeDutiesMet (coveredAuthority supportsUpgrade guidesSmartApplications : Bool) : Bool :=
  !coveredAuthority || (supportsUpgrade && guidesSmartApplications)

theorem upgradeSupportAloneIsIncomplete :
    digitalUpgradeDutiesMet true true false = false := by decide

example : digitalUpgradeDutiesMet true true true = true := by decide
example : digitalUpgradeDutiesMet true false true = false := by decide
```

</details>

### [河北省生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0)

索引公布日 2020-03-27，施行日 2020-07-01。

> 第六十五条　本省与北京市、天津市及周边地区建立环境应急联动机制，及时通报重污染天气、环境污染事故等预警和应急响应的有关信息，并可以根据需要，商请有关省市采取相应的应对措施。

[第 65 条 · 跨地区环境应急协作 · 查看 Lean 形式化](河北省生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨地区环境应急协作。区域联动机制中应及时通报有关信息，商请有关省市应对以需要为条件。 -/
def noticeSatisfied (hasRelevantInformation timelyNotice : Bool) : Bool :=
  !hasRelevantInformation || timelyNotice

def mayRequestResponse (needResponse : Bool) : Bool := needResponse

theorem noNeedDoesNotExcuseNotice :
    noticeSatisfied true false = false ∧ mayRequestResponse false = false := by decide

example : noticeSatisfied true true = true := by decide
example : noticeSatisfied true false = false := by decide
example : mayRequestResponse true = true := by decide
```

</details>

> 第七十九条　违反本条例规定，造成环境污染或者生态破坏的，应当依法承担生态环境损害赔偿责任，并负担清除污染、修复生态环境、修复期间服务功能的损失、生态环境功能永久性损害造成的损失以及生态环境损害赔偿调查、鉴定评估等费用。
> 因环境污染、生态破坏受到损害的单位和个人，有权依法要求污染者承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事侵权责任。

[第 79 条 · 生态环境损害赔偿与私人救济 · 查看 Lean 形式化](河北省生态环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境损害赔偿与私人救济。违反条例造成环境污染或生态破坏的，依法承担生态环境损害赔偿。因污染或破坏受到损害的单位和个人依法有权向污染者主张民事侵权责任。 -/
def compensationTriggered (violation pollution ecologicalDamage : Bool) : Bool :=
  violation && (pollution || ecologicalDamage)

def civilClaimAvailable (unitOrIndividual harmedByPollution harmedByEcologicalDamage : Bool) : Bool :=
  unitOrIndividual && (harmedByPollution || harmedByEcologicalDamage)

theorem ecologicalDamageAloneSuffices : compensationTriggered true false true = true := by decide

example : compensationTriggered true true false = true := by decide
example : compensationTriggered false true true = false := by decide
example : civilClaimAvailable true false true = true := by decide
example : civilClaimAvailable true false false = false := by decide
```

</details>

### [河北省电信设施建设和保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d)

国家库快照版本 4028abcc612777930161281a64555b5d。

> 第十三条　下列建设项目应当配套建设电信设施：
> （一）城市道路、高速公路、轨道交通、铁路；
> （二）机场、车站、港口、码头；
> （三）学校、医院、文化体育场馆；
> （四）公共机构办公场所、商务楼宇、城镇居民住宅小区、具备条件的农村居民住宅小区；
> （五）旅游景区；
> （六）其他大型建设项目。
> 前款所列建设项目内的电信设施建设应当纳入建设项目设计文件，统一施工和验收。所需经费纳入建设项目概算。
> 居民住宅小区应当按照国家标准设置光纤入户通信设施，未按照国家标准设置的，不予办理竣工验收备案。

[第 13 条 · 住宅小区竣工验收备案 · 查看 Lean 形式化](河北省电信设施建设和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区竣工验收备案。居民住宅小区未按国家标准设置光纤入户通信设施的，不予办理竣工验收备案 -/
def filingBar (residentialComplex meetsNationalStandard : Bool) : Bool :=
  residentialComplex && !meetsNationalStandard

theorem filingBarRequiresBoth (residentialComplex meetsNationalStandard : Bool)
    (bar : filingBar residentialComplex meetsNationalStandard = true) :
    residentialComplex = true ∧ meetsNationalStandard = false := by
  cases residentialComplex <;> cases meetsNationalStandard <;> simp_all [filingBar]

example : filingBar true false = true := rfl
example : filingBar true true = false := rfl
example : filingBar false false = false := rfl
```

</details>

> 第十五条　电信设施建设单位在民用建筑物上设置通信线路、配套设备等电信设施的，应当事先与民用建筑物产权人或者使用人协商支付使用费，并满足建筑物的荷载条件，维护建筑物的安全性，保证建筑物的正常使用。
> 公共机构办公场所或者政府投资为主的建设项目，应当为电信设施建设免费提供必要的场地。
> 通信铁塔、基站、地下管道、光缆、杆路等电信设施建设不改变其用地范围内土地的权属和使用性质，电信设施建设单位应当采用租赁等方式协商解决。需要征收土地的，依法办理相关手续。

[第 15 条 · 第二款免费提供场地义务 · 查看 Lean 形式化](河北省电信设施建设和保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款免费提供场地义务。公共机构办公场所或政府投资为主的建设项目，应为电信设施建设免费提供必要场地 -/
def mustProvideFreeSite (publicOffice primarilyGovernmentFunded necessarySite : Bool) : Bool :=
  (publicOffice || primarilyGovernmentFunded) && necessarySite

theorem eitherSiteCategoryTriggersDuty (publicOffice primarilyGovernmentFunded : Bool) :
    mustProvideFreeSite publicOffice primarilyGovernmentFunded true =
      (publicOffice || primarilyGovernmentFunded) := by
  cases publicOffice <;> cases primarilyGovernmentFunded <;> rfl

example : mustProvideFreeSite false true true = true := rfl
example : mustProvideFreeSite true false true = true := rfl
example : mustProvideFreeSite true false false = false := rfl
```

</details>

### [河北省电力条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43)

索引公布日 2025-07-29，施行日 2025-07-29。

> 第五条　县级以上人民政府电力管理部门按照规定权限负责本行政区域内的电力规划与建设、生产与运行、供应与使用和电力设施保护的监督管理工作。
> 县级以上人民政府其他有关部门按照职责分工做好电力发展相关工作。

[第 5 条 · 第一款电力管理部门的监督管理职责 · 查看 Lean 形式化](河北省电力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款电力管理部门的监督管理职责。县级以上政府电力管理部门在本行政区域内按规定权限实施列举事项的监督管理 -/
def powerOversightDuty (countyLevelOrHigher powerDept withinRegion withinAuthority : Bool) : Bool :=
  countyLevelOrHigher && powerDept && withinRegion && withinAuthority

theorem outsideRegionFails (level department authority : Bool) :
    powerOversightDuty level department false authority = false := by
  simp [powerOversightDuty]

example : powerOversightDuty true true true true = true := by decide
example : powerOversightDuty true true true false = false := by decide
```

</details>

> 第三十条　在电力供需不平衡的情况下，县级以上人民政府电力管理部门和供电企业可以通过电力需求响应机制，采用市场化手段引导用户主动增加或者减少用电负荷，实现削峰填谷，提高电力系统灵活性，促进新能源电力消纳。对参与需求响应的用户，按照规定给予补偿。

[第 30 条 · 需求响应补偿 · 查看 Lean 形式化](河北省电力条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 需求响应补偿。参与需求响应且符合补偿规定的用户应获补偿 -/
def demandResponseCompensation (participated meetsCompensationRules : Bool) : Bool :=
  participated && meetsCompensationRules

theorem noCompensationTriggerWithoutParticipation (meetsRules : Bool) :
    demandResponseCompensation false meetsRules = false := by
  rfl

example : demandResponseCompensation true true = true := by decide
example : demandResponseCompensation false true = false := by decide
```

</details>

### [河北省电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09)

索引公布日 2021-11-23，施行日 2022-05-01。

> 第九条　电动自行车生产者或者销售者、进口商应当委托国家指定的认证机构对其生产、销售或者进口的电动自行车进行强制性产品认证。
> 电动自行车经强制性产品认证并标注认证标志后，方可出厂、进口、销售。未经过强制性产品认证的不得销售。

[第 9 条 · 电动自行车出厂、进口、销售的认证条件 · 查看 Lean 形式化](河北省电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车出厂、进口、销售的认证条件。通过强制性产品认证、标注认证标志是相应行为的必要条件 -/
def releaseCertificationSatisfied (certified marked : Bool) : Prop :=
  certified = true ∧ marked = true

theorem releaseRequiresCertificationAndMark (certified marked : Bool)
    (h : certified = false ∨ marked = false) :
    ¬ releaseCertificationSatisfied certified marked := by
  intro satisfied
  rcases h with hc | hm
  · cases hc.symm.trans satisfied.1
  · cases hm.symm.trans satisfied.2

example : releaseCertificationSatisfied true true := ⟨rfl, rfl⟩
example : ¬ releaseCertificationSatisfied true false := by
  unfold releaseCertificationSatisfied
  decide
example : ¬ releaseCertificationSatisfied false true := by
  unfold releaseCertificationSatisfied
  decide
```

</details>

> 第十五条　申请电动自行车登记，应当交验电动自行车，并提交下列材料：
> （一）电动自行车所有人的身份证明；
> （二）电动自行车购车凭证或者其他来历合法合规证明；
> （三）电动自行车整车出厂合格证明或者进口凭证，且符合强制性国家标准。

[第 15 条 · 登记申请时的交验与材料条件 · 查看 Lean 形式化](河北省电动自行车管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记申请时的交验与材料条件。须交验车辆并提交身份证明、购车凭证或其他合法合规来历证明，以及整车出厂合格证明或进口凭证，车辆须符合强制性国家标准 -/
def registrationSubmissionSatisfied
    (vehicle identity receipt lawfulOrigin factoryCertificate importVoucher compliant : Bool) : Prop :=
  vehicle = true ∧ identity = true ∧ (receipt = true ∨ lawfulOrigin = true) ∧
    (factoryCertificate = true ∨ importVoucher = true) ∧ compliant = true

theorem importVoucherSatisfiesVehicleDocumentRequirement (receipt lawfulOrigin : Bool)
    (h : receipt = true ∨ lawfulOrigin = true) :
    registrationSubmissionSatisfied true true receipt lawfulOrigin false true true :=
  ⟨rfl, rfl, h, Or.inr rfl, rfl⟩

example : registrationSubmissionSatisfied true true false true false true true :=
  importVoucherSatisfiesVehicleDocumentRequirement false true (Or.inr rfl)
example : ¬ registrationSubmissionSatisfied true true true false false true false := by
  unfold registrationSubmissionSatisfied
  decide
```

</details>

### [河北省畜禽屠宰管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8)

索引公布日 2023-09-21，施行日 2024-01-01。

> 第四十三条　畜禽定点屠宰厂（点）应当按照国家统计调查制度的要求，向农业农村主管部门报送畜禽屠宰、畜禽产品销售等相关信息，每年1月底前将上一年度的生产经营情况和管理制度执行情况向县级人民政府农业农村主管部门报告。
> 县级以上人民政府农业农村主管部门根据日常监督检查和年度检查情况，对年度报告进行复核。

[第 43 条 · 第一款年度报告 · 查看 Lean 形式化](河北省畜禽屠宰管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款年度报告。报告须于一月底前提交县级农业农村主管部门，并载明上一年度生产经营及管理制度执行情况 -/
def annualReportMeetsRequirements (byEndOfJanuary countyAgricultureDepartment
    priorYearOperations priorYearManagementExecution : Bool) : Bool :=
  byEndOfJanuary && countyAgricultureDepartment &&
    priorYearOperations && priorYearManagementExecution

theorem annualReportRequiresManagementAccount (timely county operations : Bool) :
    annualReportMeetsRequirements timely county operations false = false := by
  simp [annualReportMeetsRequirements]

example : annualReportMeetsRequirements true true true true = true := by decide
example : annualReportMeetsRequirements true true true false = false := by decide
```

</details>

> 第四十九条　违反本条例规定，未经许可擅自从事畜禽屠宰活动的，由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得。屠宰牲畜货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。屠宰禽类货值金额不足一千元的，并处五千元以上一万元以下的罚款；货值金额一千元以上的，并处货值金额十倍以上二十倍以下的罚款。
> 冒用或者使用伪造的畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，依照前款的规定处罚。
> 畜禽定点屠宰厂（点）出借、转让畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌；有违法所得的，由县级以上人民政府农业农村主管部门没收违法所得，对畜禽定点屠宰厂并处五万元以上十万元以下的罚款；对畜禽定点屠宰点并处五千元以上一万元以下的罚款。

[第 49 条 · 第一款罚款幅度 · 查看 Lean 形式化](河北省畜禽屠宰管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款罚款幅度。按牲畜和禽类分别适用一万元、一千元阈值，达到阈值按货值十至二十倍计罚 -/
inductive FineCategory where
  | livestock
  | poultry

def fineRange (category : FineCategory) (value : Nat) : Nat × Nat :=
  let (threshold, fixedRange) := match category with
    | .livestock => (10000, (50000, 100000))
    | .poultry => (1000, (5000, 10000))
  if value < threshold then fixedRange else (10 * value, 20 * value)

theorem fineAtValueThresholds :
    fineRange .livestock 10000 = (100000, 200000) ∧
      fineRange .poultry 1000 = (10000, 20000) := by decide

example : fineRange .poultry 999 = (5000, 10000) := by decide
example : fineRange .livestock 10000 ≠ (50000, 100000) := by decide
```

</details>

### [河北省知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f)

索引公布日 2023-09-21，施行日 2023-11-01。

> 第三十一条　企业、高等学校、科研机构应当建立健全以知识价值为导向的知识产权权益分配机制，除法律法规另有规定外，可以赋予职务科技成果、职务作品完成人知识产权客体的所有权或者长期使用权，并就收益分配方式、分配比例以及争议解决方法作出约定。
> 国有企业、高等学校、科研机构应当落实国家和本省规定的职务科技成果奖励和报酬制度，根据需要建立本单位的相关制度。
> 知识产权完成人署名应当限于实际完成人，禁止非直接贡献人署名。

[第 31 条 · 第一款中的赋权及约定 · 查看 Lean 形式化](河北省知识产权保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中的赋权及约定。企业、高等学校、科研机构在法律法规无另有规定时适用一般赋权条款。选择赋予所有权或长期使用权时，须约定收益分配方式、比例和争议解决方法。 -/
inductive GrantingEntity where
  | enterprise | university | researchInstitution | other
  deriving DecidableEq

inductive GrantedRight where
  | ownership | longTermUse
  deriving DecidableEq

structure GrantPlan where
  entity : GrantingEntity
  right : GrantedRight
  recipientIsCompleterOfServiceResultOrWork : Bool
  lawOrRegulationProvidesOtherwise : Bool
  allocationMethodAgreed : Bool
  allocationShareAgreed : Bool
  disputeResolutionAgreed : Bool

def satisfiesGeneralGrantClause (plan : GrantPlan) : Prop :=
  plan.entity ≠ .other ∧
    plan.recipientIsCompleterOfServiceResultOrWork = true ∧
    plan.lawOrRegulationProvidesOtherwise = false ∧
    plan.allocationMethodAgreed = true ∧
    plan.allocationShareAgreed = true ∧
    plan.disputeResolutionAgreed = true

theorem generalGrantRequiresAllAgreements (plan : GrantPlan)
    (h : satisfiesGeneralGrantClause plan) :
    plan.allocationMethodAgreed = true ∧
      plan.allocationShareAgreed = true ∧ plan.disputeResolutionAgreed = true :=
  h.2.2.2

example : satisfiesGeneralGrantClause ⟨.university, .longTermUse, true, false, true, true, true⟩ := by
  unfold satisfiesGeneralGrantClause
  decide

example : ¬ satisfiesGeneralGrantClause ⟨.enterprise, .ownership, true, false, true, false, true⟩ := by
  unfold satisfiesGeneralGrantClause
  decide

example : ¬ satisfiesGeneralGrantClause ⟨.researchInstitution, .ownership, true, true, true, true, true⟩ := by
  unfold satisfiesGeneralGrantClause
  decide
```

</details>

> 第五十二条　县级以上人民政府知识产权主管部门应当加强知识产权公共服务平台建设，发布知识产权政策和公共服务事项清单，提供信息检索查询和咨询服务，公告知识产权转移转化信息，涉及商业秘密的除外。鼓励和支持社会力量建设服务平台并开展相关业务。

[第 52 条 · 第一句中的转移转化信息公告 · 查看 Lean 形式化](河北省知识产权保护和促进条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句中的转移转化信息公告。县级以上人民政府知识产权主管部门应公告知识产权转移转化信息，商业秘密适用例外。 -/
def mustAnnounceTransferInformation
    (isCountyOrHigherIpDepartment isIpTransferOrTransformationInformation
      involvesTradeSecret : Bool) : Bool :=
  isCountyOrHigherIpDepartment && isIpTransferOrTransformationInformation && !involvesTradeSecret

theorem announcementRequiresCompetentDepartment
    (department information secret : Bool)
    (h : mustAnnounceTransferInformation department information secret = true) :
    department = true ∧ information = true ∧ secret = false := by
  cases department <;> cases information <;> cases secret <;>
    simp_all [mustAnnounceTransferInformation]

example : mustAnnounceTransferInformation true true false = true := rfl
example : mustAnnounceTransferInformation true true true = false := rfl
example : mustAnnounceTransferInformation false true false = false := rfl
```

</details>

### [河北省矿产资源管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308)

索引公布日 2024-03-28，施行日 2024-03-28。

> 第十八条　自领取采矿许可证之日起，大型矿山企业三年，中型矿山企业二年，小型矿山企业一年，无正当理由未进行建设或者生产的，由地质矿产主管部门吊销其采矿许可证。

[第 18 条 · 采矿许可证的行政管理 · 查看 Lean 形式化](河北省矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采矿许可证的行政管理。自领证起按矿山企业规模确定三年、二年或一年期限。期限届满且无正当理由未开展建设或生产的，由地质矿产主管部门吊销许可证 -/
inductive MineSize where
  | large | medium | small

def allowedYears : MineSize → Nat
  | .large => 3
  | .medium => 2
  | .small => 1

def licenseRevocationConditions
    (size : MineSize) (elapsedYears : Nat) (validReason built produced : Bool) : Bool :=
  decide (allowedYears size ≤ elapsedYears) && !validReason && !built && !produced

theorem mediumMineMeetsRevocationConditionsAfterTwoYears
    (elapsedYears : Nat) (elapsed : 2 ≤ elapsedYears) :
    licenseRevocationConditions .medium elapsedYears false false false = true := by
  simp [licenseRevocationConditions, allowedYears, elapsed]

example : licenseRevocationConditions .small 1 false false false = true := by decide
example : licenseRevocationConditions .large 2 false false false = false := by decide
example : licenseRevocationConditions .medium 2 true false false = false := by decide
example : licenseRevocationConditions .medium 2 false false true = false := by decide
```

</details>

> 第二十七条　矿山企业及个体采矿户因关闭矿山或者停办、解散等原因停止采矿的，应当提前编制矿山闭坑报告或者附有实测图的开采现状报告，经地质矿产主管部门对矿产资源利用和保护情况进行审核后，报省矿产储量审批机构和有关主管部门批准，注销采矿许可证。在采矿许可证注销前，采矿权人不得拆除和损毁主要采矿生产设备、设施，并按照有关法律、法规和规章的规定做好劳动安全、水土保持、土地复垦和环境保护等项工作。

[第 27 条 · 停止采矿后的注销手续 · 查看 Lean 形式化](河北省矿产资源管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停止采矿后的注销手续。因关闭矿山、停办、解散等原因停止采矿时，注销手续须有提前编制的闭坑报告或附实测图的开采现状报告，并须完成主管部门审核和两类审批 -/
def mineLicenseCancellationSteps
    (advanceClosureReport advanceStatusReport surveyMap resourcesReview
      provincialReserveApproval relevantAuthoritiesApproval : Bool) : Bool :=
  (advanceClosureReport || (advanceStatusReport && surveyMap)) &&
    resourcesReview && provincialReserveApproval && relevantAuthoritiesApproval

theorem statusReportWithoutSurveyMapIsInsufficient :
    mineLicenseCancellationSteps false true false true true true = false := by
  decide

example : mineLicenseCancellationSteps true false false true true true = true := by decide
example : mineLicenseCancellationSteps false true true true true true = true := by decide
example : mineLicenseCancellationSteps true false false true true false = false := by decide
```

</details>

### [河北省社会信用信息条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第二十五条　查询社会信用信息应当按照社会信用信息工作主管部门规定的程序进行。
> 查询自然人非公开的社会信用信息的，应当经被查询人书面授权，自然人查询本人信息的须进行实名认证。
> 查询法人和非法人组织非公开的社会信用信息的，应当经被查询单位书面授权，法人和非法人组织查询本单位信息的须出具本单位书面证明。法律、行政法规另有规定的除外。

[第 25 条 · 查询自然人非公开信用信息 · 查看 Lean 形式化](河北省社会信用信息条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查询自然人非公开信用信息。在规定程序下，查询本人信息须实名认证，查询他人信息须经书面授权 -/
def privateIndividualQuery (followsProcedure selfQuery realName verifiedWrittenConsent : Bool) : Bool :=
  followsProcedure && (if selfQuery then realName else verifiedWrittenConsent)

theorem selfQueryAllowedWithRealName (writtenConsent : Bool) :
    privateIndividualQuery true true true writtenConsent = true := by
  rfl

example : privateIndividualQuery true false false true = true := by decide
example : privateIndividualQuery true false true false = false := by decide
example : privateIndividualQuery false true true true = false := by decide
```

</details>

> 第二十六条　公共信用信息中的失信信息披露期限为五年，超过五年的转为档案保存。披露期限届满的公共信用信息中的失信信息采用授权方式查询。法律、行政法规另有规定的除外。

[第 26 条 · 公共信用信息中的失信信息 · 查看 Lean 形式化](河北省社会信用信息条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共信用信息中的失信信息。无法律或行政法规另行规定时，披露期限为五年，逾期转为档案，期满采用授权方式查询 -/
def archiveRequired (elapsedYears : Nat) (otherLegalRule : Bool) : Bool :=
  !otherLegalRule && decide (5 < elapsedYears)

def authorizationRequired (elapsedYears : Nat) (otherLegalRule : Bool) : Bool :=
  !otherLegalRule && decide (5 ≤ elapsedYears)

theorem overFiveYearsArchivedAndAuthorized (years : Nat) (h : 5 < years) :
    archiveRequired years false = true ∧ authorizationRequired years false = true := by
  simp [archiveRequired, authorizationRequired, h, Nat.le_of_lt h]

example : archiveRequired 5 false = false ∧ authorizationRequired 5 false = true := by decide
example : archiveRequired 6 false = true ∧ authorizationRequired 6 false = true := by decide
example : archiveRequired 6 true = false ∧ authorizationRequired 6 true = false := by decide
```

</details>

### [河北省社区矫正若干规定](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1)

索引公布日 2023-09-21，施行日 2024-01-01。

> 第二条　本省行政区域内对社区矫正对象的监督管理和教育帮扶等活动，适用本规定。
> 社区矫正对象包括被判处管制、宣告缓刑、假释和暂予监外执行的罪犯。

[第 2 条 · 第一款 · 查看 Lean 形式化](河北省社区矫正若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。本省行政区域内的社区矫正教育帮扶活动适用本规定 -/
def educationSupportCovered (withinProvince correctionRecipient educationalSupport : Bool) : Bool :=
  withinProvince && correctionRecipient && educationalSupport

theorem educationSupportWithinProvince (withinProvince correctionRecipient educationalSupport : Bool)
    (h : educationSupportCovered withinProvince correctionRecipient educationalSupport = true) :
    withinProvince = true ∧ correctionRecipient = true ∧ educationalSupport = true := by
  cases withinProvince <;> cases correctionRecipient <;> cases educationalSupport <;>
    simp_all [educationSupportCovered]

example : educationSupportCovered true true true = true := by decide
example : educationSupportCovered false true true = false := by decide
```

</details>

> 第二十六条　司法行政部门根据社区矫正工作需要组织协调法律服务机构，为社区矫正对象提供法律咨询、法治教育、法律援助等法律服务。

[第 26 条 · 法律服务的组织协调 · 查看 Lean 形式化](河北省社区矫正若干规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律服务的组织协调。司法行政部门根据社区矫正工作需要协调法律服务机构提供咨询、法治教育、法律援助等服务 -/
inductive ListedCorrectionLegalService where
  | consultation | legalEducation | legalAid
  deriving DecidableEq

def coordinateCorrectionLegalService (needed : Bool) (service : ListedCorrectionLegalService) :
    Option ListedCorrectionLegalService :=
  if needed then some service else none

theorem consultationAndAidWithinCoordination (needed : Bool) (h : needed = true) :
    coordinateCorrectionLegalService needed .consultation = some .consultation ∧
    coordinateCorrectionLegalService needed .legalAid = some .legalAid := by
  simp [coordinateCorrectionLegalService, h]

example : coordinateCorrectionLegalService true .legalEducation = some .legalEducation := by decide
example : coordinateCorrectionLegalService false .legalAid = none := by decide
```

</details>

### [河北省禁止赌博条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b)

国家库快照版本 4028abcc61277793016128772c41351b。

> 第五条　村民委员会、居民委员会等基层群众性自治组织负有对村民、居民进行禁止赌博的宣传教育责任，并把禁止赌博的内容列入村规民约、街规民约，经常予以检查。

[第 5 条 · 基层群众性自治组织职责 · 查看 Lean 形式化](河北省禁止赌博条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层群众性自治组织职责。宣传教育、将禁赌内容纳入适用规约及经常检查均属明列职责 -/
def grassrootsDuties (education includedInRules regularInspections : Bool) : Bool :=
  education && includedInRules && regularInspections

theorem educationAloneDoesNotFulfillDuties (education : Bool) :
    grassrootsDuties education false true = false ∧
      grassrootsDuties education true false = false := by
  cases education <;> decide

example : grassrootsDuties true true true = true := by decide
example : grassrootsDuties true true false = false := by decide
```

</details>

> 第十八条　参与赌博有下列情节之一的，可以从轻、减轻或者免予处罚：
> （一）主动交代赌博行为，并表示悔改的；
> （二）检举他人赌博的；
> （三）受他人胁迫、诱骗而赌博的；
> （四）其他法律、法规规定可以从轻、减轻或者免予处罚的。

[第 18 条 · 参与赌博时可适用的宽减情节 · 查看 Lean 形式化](河北省禁止赌博条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与赌博时可适用的宽减情节。主动交代并表示悔改、检举、受胁迫或诱骗、其他法定情节中有一项即可进入裁量范围 -/
def discretionaryLeniency (participated disclosed remorse reported coerced deceived
    otherLegalGround : Bool) : Bool :=
  participated && ((disclosed && remorse) || reported || coerced || deceived || otherLegalGround)

theorem disclosurePathRequiresRemorse (remorse : Bool) :
    discretionaryLeniency true true remorse false false false false = remorse := by
  cases remorse <;> decide

example : discretionaryLeniency true true true false false false false = true := by decide
example : discretionaryLeniency true true false false false false false = false := by decide
example : discretionaryLeniency true false false false false true false = true := by decide
```

</details>

### [河北省禁毒条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第九条　任何单位和个人有权举报毒品违法犯罪行为。
> 各级人民政府及其有关部门应当建立举报毒品违法犯罪行为奖励制度，对举报人的身份信息应当予以保密，依法保护举报人，对举报有功人员以及在禁毒工作中有突出贡献的单位和个人，给予表彰和奖励。
> 2.  　禁毒宣传教育

[第 9 条 · 举报人信息保护 · 查看 Lean 形式化](河北省禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报人信息保护。履行所列举报人保护义务须同时落实身份信息保密和依法保护 -/
def reporterProtection (identityConfidential legallyProtected : Bool) : Bool :=
  identityConfidential && legallyProtected

theorem reporterIdentityRequired (otherProtection : Bool) :
    reporterProtection false otherProtection = false := by
  rfl

example : reporterProtection true true = true := by decide
example : reporterProtection true false = false := by decide
```

</details>

> 第十七条　公路、铁路、水路、航空、城市轨道交通等交通运输经营单位应当对旅客进行禁毒宣传教育。

[第 17 条 · 列举交通运输经营单位的旅客宣传教育 · 查看 Lean 形式化](河北省禁毒条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举交通运输经营单位的旅客宣传教育。公路、铁路、水路、航空和城市轨道交通经营单位均须对旅客开展宣传教育，此处验证铁路与航空场景 -/
def railAndAirPassengerEducation (railEducates airEducates : Bool) : Bool :=
  railEducates && airEducates

theorem railAndAirBothRequired (railEducates airEducates : Bool) :
    railAndAirPassengerEducation railEducates airEducates = true ↔
      railEducates = true ∧ airEducates = true := by
  cases railEducates <;> cases airEducates <;>
    simp [railAndAirPassengerEducation]

example : railAndAirPassengerEducation true true = true := by decide
example : railAndAirPassengerEducation true false = false := by decide
```

</details>

### [河北省种业条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee)

索引公布日 2026-05-28，施行日 2026-09-01。

> 第二十五条　鼓励选育者、品种权人对未列入非主要农作物登记目录的非主要农作物品种，向省人民政府农业农村主管部门申请认定。
> 应当审定的林木品种未经审定通过的，不得作为良种推广、销售，但生产确需使用的，应当经省林木品种审定委员会认定。同一林木品种只能认定一次。

[第 25 条 · 第二款未通过审定的应审林木品种 · 查看 Lean 形式化](河北省种业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款未通过审定的应审林木品种。生产确需使用时须经省林木品种审定委员会认定，同一品种只能认定一次 -/
def recognitionConditions (neededForProduction : Bool) (priorRecognitions : Nat) : Bool :=
  neededForProduction && (priorRecognitions == 0)

theorem priorRecognitionBlocksRepeat (neededForProduction : Bool) (priorRecognitions : Nat) :
    recognitionConditions neededForProduction (priorRecognitions + 1) = false := by
  cases neededForProduction <;> rfl

example : recognitionConditions true 0 = true := by decide
example : recognitionConditions true 1 = false := by decide
example : recognitionConditions false 0 = false := by decide
```

</details>

> 第三十七条　生产经营林木种子应当依法取得生产经营许可证。
> 农民个人自繁自用常规种子有剩余，在当地集贸市场上出售、串换或者只从事非主要林木种子生产的，不需要办理许可证。
> 林木种子生产经营者在许可证载明的有效区域设立分支机构的，专门经营不再分装的包装种子的，或者受具有许可证的生产经营者以书面委托生产、代销其种子的，不需要办理许可证，但应当向所在地县级人民政府林业草原主管部门备案。

[第 37 条 · 第三款林木种子生产经营许可例外及备案 · 查看 Lean 形式化](河北省种业条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款林木种子生产经营许可例外及备案。许可区域内设分支、专营不再分装的包装种子、受持证经营者书面委托生产或代销其种子，任一情形适用免办许可证但须向所在地县级林业草原主管部门备案的规定 -/
inductive ForestSeedLicensingRoute where
  | generalRule
  | exemptWithCountyForestryFiling
  deriving DecidableEq

def forestSeedOperatorRoute
    (branchInLicensedArea packagedOnlyWithoutRepacking writtenEntrustmentByLicensee : Bool) :
    ForestSeedLicensingRoute :=
  if branchInLicensedArea || packagedOnlyWithoutRepacking || writtenEntrustmentByLicensee then
    .exemptWithCountyForestryFiling
  else
    .generalRule

theorem writtenEntrustmentSufficesForFiling (branch packagedOnly : Bool) :
    forestSeedOperatorRoute branch packagedOnly true = .exemptWithCountyForestryFiling := by
  cases branch <;> cases packagedOnly <;> rfl

example : forestSeedOperatorRoute true false false = .exemptWithCountyForestryFiling := by decide
example : forestSeedOperatorRoute false false false = .generalRule := by decide
```

</details>

### [河北省科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088)

索引公布日 1995-11-15。

> 第十八条　科研单位、大专院校应当支持和组织科学技术人员、教师参加科普活动。科研中试基地和重点实验室应当有选择地向社会开放，组织青少年参观学习。

[第 18 条 · 第一句关于科研单位、大专院校组织科普活动的规定 · 查看 Lean 形式化](河北省科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句关于科研单位、大专院校组织科普活动的规定。科研单位和大专院校应当对科学技术人员、教师参加科普活动同时提供支持和作出组织安排。 -/
inductive OutreachInstitution where
  | researchUnit | college | other

def staffOutreachDutySatisfied
    (institution : OutreachInstitution) (supports organizes : Bool) : Bool :=
  match institution with
  | .researchUnit | .college => supports && organizes
  | .other => true

theorem collegeSupportAloneIsInsufficient :
    staffOutreachDutySatisfied .college true false = false := rfl

example : staffOutreachDutySatisfied .researchUnit true true = true := rfl
example : staffOutreachDutySatisfied .researchUnit false true = false := rfl
```

</details>

> 第二十二条　新闻工作者应当利用其传播手段，做好科普宣传工作，坚持科普宣传的科学性、准确性。

[第 22 条 · 新闻工作者开展科普宣传时的工作要求 · 查看 Lean 形式化](河北省科学技术普及条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻工作者开展科普宣传时的工作要求。新闻工作者须利用其传播手段做好科普宣传，并坚持科学性和准确性。 -/
def journalistOutreachMeetsRequirements
    (usesMedia performsOutreach scientific accurate : Bool) : Bool :=
  usesMedia && performsOutreach && scientific && accurate

theorem accurateOutreachIsRequired :
    journalistOutreachMeetsRequirements true true true false = false := rfl

example : journalistOutreachMeetsRequirements true true true true = true := rfl
example : journalistOutreachMeetsRequirements false true true true = false := rfl
```

</details>

### [河北省科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1)

索引公布日 2020-06-02，施行日 2020-08-01。

> 第六十八条　科学技术研究开发机构、高等院校和企业应当实施以增加知识价值为导向的分配制度，完善岗位绩效工资制，可以根据有关规定或者约定实行高层次人才年薪制、协议工资制和股权期权奖励。

[第 68 条 · 高层次人才分配制度 · 查看 Lean 形式化](河北省科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高层次人才分配制度。适用机构可以根据有关规定或者约定实行条文列举的分配方式 -/
def compensationBasis (authorizedByRule agreed : Bool) : Bool :=
  authorizedByRule || agreed

theorem compensationBasisEither (r a : Bool) :
    compensationBasis r a = true ↔ r = true ∨ a = true := by
  cases r <;> cases a <;> decide

example : compensationBasis false true = true := by decide
example : compensationBasis false false = false := by decide
```

</details>

> 第七十四条　在开展自由探索和颠覆性技术创新活动中，对已经履行勤勉尽责义务、因技术路线选择失误或者不可预见原因导致难以完成预定目标的单位和项目负责人，有关部门按照规定予以免责。
> 科学技术人员承担探索性强、风险高的科学技术项目，对已经履行了勤勉尽责义务仍没有完成项目的，经确认后可以视为结题，不影响其继续承担科学技术项目。

[第 74 条 · 科研项目结题 · 查看 Lean 形式化](河北省科学技术进步条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研项目结题。科学技术人员承担探索性强、风险高的项目，履行勤勉尽责义务仍未完成的，经确认后可以视为结题 -/
def deemedCompletion (exploratory highRisk diligent unfinished confirmed : Bool) : Bool :=
  exploratory && highRisk && diligent && unfinished && confirmed

theorem deemedCompletionConditions (e r d u c : Bool) :
    deemedCompletion e r d u c = true ↔
      e = true ∧ r = true ∧ d = true ∧ u = true ∧ c = true := by
  cases e <;> cases r <;> cases d <;> cases u <;> cases c <;> decide

example : deemedCompletion true true true true true = true := by decide
example : deemedCompletion true true true true false = false := by decide
```

</details>

### [河北省租赁房屋治安管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7)

索引公布日 2019-09-28，施行日 2020-01-01。

> 第二条　本省行政区域内租赁房屋的治安管理，适用本条例。
> 本条例所称租赁房屋，是指出租用作居住或者兼用作居住的房屋，包括商品住宅、集体土地上的房屋、单位用于居住的房屋、有人居住的商业用房等。保障性住房、旅馆业客房除外。

[第 2 条 · 第二条第二款租赁房屋定义 · 查看 Lean 形式化](河北省租赁房屋治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第二款租赁房屋定义。出租用作居住或兼用作居住的房屋纳入定义，保障性住房、旅馆业客房除外。 -/
def isRentalHousing
    (letForResidence letForMixedResidence subsidizedHousing hotelGuestRoom : Bool) : Bool :=
  (letForResidence || letForMixedResidence) && !subsidizedHousing && !hotelGuestRoom

theorem excludedAccommodationOutsideRentalHousing
    (letForResidence letForMixedResidence subsidizedHousing hotelGuestRoom : Bool)
    (excluded : subsidizedHousing = true ∨ hotelGuestRoom = true) :
    isRentalHousing letForResidence letForMixedResidence subsidizedHousing hotelGuestRoom = false := by
  rcases excluded with subsidized | hotel
  · simp [isRentalHousing, subsidized]
  · simp [isRentalHousing, hotel]

example : isRentalHousing false true false false = true := by decide
example : isRentalHousing true false false true = false := by decide
```

</details>

> 第二十条　因履行法定职责获悉租赁房屋信息的有关部门及其工作人员，对获悉的信息应当予以保密，不得用于法定职责以外的用途。
> 房屋租赁中介机构及其工作人员对获悉的租赁房屋信息应当予以保密，不得出售或者非法提供给他人。

[第 20 条 · 第二十条信息保密与用途限制 · 查看 Lean 形式化](河北省租赁房屋治安管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条信息保密与用途限制。履职获悉信息的部门及其工作人员应保密并限于法定职责使用，中介机构及其工作人员应保密且不得出售或非法提供。 -/
def departmentMeetsPrivacyDuties (keptConfidential usedOutsideStatutoryDuties : Bool) : Bool :=
  keptConfidential && !usedOutsideStatutoryDuties

def intermediaryMeetsPrivacyDuties (keptConfidential sold unlawfullyProvided : Bool) : Bool :=
  keptConfidential && !sold && !unlawfullyProvided

theorem intermediarySaleOrUnlawfulDisclosureFails
    (keptConfidential sold unlawfullyProvided : Bool)
    (violation : sold = true ∨ unlawfullyProvided = true) :
    intermediaryMeetsPrivacyDuties keptConfidential sold unlawfullyProvided = false := by
  rcases violation with sale | provision
  · simp [intermediaryMeetsPrivacyDuties, sale]
  · simp [intermediaryMeetsPrivacyDuties, provision]

example : intermediaryMeetsPrivacyDuties true false false = true := by decide
example : intermediaryMeetsPrivacyDuties true false true = false := by decide
example : departmentMeetsPrivacyDuties true true = false := by decide
```

</details>

### [河北省突发事件应对条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c)

国家库快照版本 4028abcc612777930161281a8cc35b8c。

> 第八条　本省对突发事件应对工作实行行政领导负责制和责任追究制，并将突发事件应对工作纳入县级以上人民政府对有关部门和下级人民政府的年度绩效考核范围。

[第 8 条 · 年度绩效考核的主体和对象 · 查看 Lean 形式化](河北省突发事件应对条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度绩效考核的主体和对象。县级以上人民政府对有关部门和下级人民政府作年度绩效考核时，将突发事件应对工作纳入考核范围 -/
inductive AssessmentTarget where
  | relevantDepartment
  | lowerGovernment
  | other
  deriving DecidableEq

def includesEmergencyResponse (atLeastCounty annual : Bool) (target : AssessmentTarget) : Bool :=
  atLeastCounty && annual &&
    (decide (target = .relevantDepartment) || decide (target = .lowerGovernment))

theorem assessmentIncludesBothTargets :
    includesEmergencyResponse true true .relevantDepartment = true ∧
    includesEmergencyResponse true true .lowerGovernment = true := by decide

example : includesEmergencyResponse true true .lowerGovernment = true := by decide
example : includesEmergencyResponse true false .relevantDepartment = false := by decide
```

</details>

> 第四十五条　公民参加应急救援工作或者受指派协助维护社会秩序期间，其在本单位的工资和福利待遇不变。没有工作单位的，由突发事件发生地人民政府或者有关部门给予食宿安排或者适当补助。

[第 45 条 · 参加或受指派人员的待遇 · 查看 Lean 形式化](河北省突发事件应对条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参加或受指派人员的待遇。公民参加应急救援或者受指派协助维护秩序期间，有工作单位的保留工资福利，无工作单位的由事发地人民政府或者有关部门安排食宿或者给予适当补助 -/
inductive ParticipantBenefit where
  | retainedPayAndBenefits
  | lodgingAndMealsOrAppropriateSubsidy
  deriving DecidableEq

def participantBenefit (inRescue assignedToAssist hasEmployer : Bool) :
    Option ParticipantBenefit :=
  if inRescue || assignedToAssist then
    if hasEmployer then some .retainedPayAndBenefits
    else some .lodgingAndMealsOrAppropriateSubsidy
  else none

theorem participationBenefitsByEmployment (inRescue assignedToAssist : Bool)
    (h : (inRescue || assignedToAssist) = true) :
    participantBenefit inRescue assignedToAssist true = some .retainedPayAndBenefits ∧
    participantBenefit inRescue assignedToAssist false = some .lodgingAndMealsOrAppropriateSubsidy := by
  simp [participantBenefit, h]

example : participantBenefit false true false = some .lodgingAndMealsOrAppropriateSubsidy := by decide
example : participantBenefit false false true = none := by decide
```

</details>

### [河北省终身教育促进条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0)

索引公布日 2019-07-25，施行日 2019-07-25。

> 第二十六条　终身教育经费应当用于终身教育公共服务，任何单位和个人不得侵占、截留或者挪用。

[第 26 条 · 终身教育经费的用途及禁止行为 · 查看 Lean 形式化](河北省终身教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 终身教育经费的用途及禁止行为。经费用于终身教育公共服务，任何单位和个人不得侵占、截留或挪用。 -/
def educationFundingComplies (publicService occupation withholding diversion : Bool) : Bool :=
  publicService && !occupation && !withholding && !diversion

theorem withholdingViolatesFundingRule (publicService occupation diversion : Bool) :
    educationFundingComplies publicService occupation true diversion = false := by
  cases publicService <;> cases occupation <;> cases diversion <;> decide

example : educationFundingComplies true false false false = true := by decide
example : educationFundingComplies false false false false = false := by decide
example : educationFundingComplies true false false true = false := by decide
```

</details>

> 第三十八条　违反本条例第二十四条第二款、第二十六条规定的，由县级以上人民政府有关行政主管部门或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 38 条 · 违法责令改正与直接责任人员处分 · 查看 Lean 形式化](河北省终身教育促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法责令改正与直接责任人员处分。违反第二十四条第二款或第二十六条时责令改正，情节严重时依法处分直接负责的主管人员和其他直接责任人员。 -/
inductive ResponsibleRole where
  | supervisingOfficial
  | otherDirectlyResponsible
  | unrelated

def educationCorrectionRequired (violatesArticle24Paragraph2 violatesArticle26 : Bool) : Bool :=
  violatesArticle24Paragraph2 || violatesArticle26

def educationDisciplineApplies (violatesArticle24Paragraph2 violatesArticle26 serious : Bool)
    (role : ResponsibleRole) : Bool :=
  educationCorrectionRequired violatesArticle24Paragraph2 violatesArticle26 && serious &&
    (match role with
     | .supervisingOfficial | .otherDirectlyResponsible => true
     | .unrelated => false)

theorem seriousViolationDiscipline (v24 v26 : Bool)
    (h : educationCorrectionRequired v24 v26 = true) :
    educationDisciplineApplies v24 v26 true .supervisingOfficial = true ∧
    educationDisciplineApplies v24 v26 true .otherDirectlyResponsible = true := by
  simp [educationDisciplineApplies, h]

example : educationDisciplineApplies false true true .otherDirectlyResponsible = true := by decide
example : educationDisciplineApplies true false false .supervisingOfficial = false := by decide
example : educationDisciplineApplies true false true .unrelated = false := by decide
```

</details>

### [河北省统计条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f)

索引公布日 2025-07-29，施行日 2025-07-29。

> 第十五条　统计调查对象应当按照规定提供统计资料。国家机关、企业事业单位或者其他组织作为统计调查对象的，应当由填报人员、统计负责人和单位负责人在统计资料上签字，并加盖公章；个人或者个体工商户作为统计调查对象的，应当由本人在统计资料上签字。统计调查制度规定不需要签字、加盖公章的除外。
> 统计调查对象使用网络提供统计资料的，按照国家有关规定执行。

[第 15 条 · 非网络报送的签字和盖章要求 · 查看 Lean 形式化](河北省统计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非网络报送的签字和盖章要求。制度无豁免时，单位需三类人员签字并盖章，个人和个体工商户需本人签字 -/
inductive FilingParty where
  | organization
  | individualOrSoleProprietor

def filingAuthentication (party : FilingParty) (signatureExempt sealExempt
    reporterSigned statisticsLeadSigned unitLeadSigned sealed selfSigned : Bool) : Bool :=
  match party with
  | .organization =>
      (signatureExempt || (reporterSigned && statisticsLeadSigned && unitLeadSigned)) &&
        (sealExempt || sealed)
  | .individualOrSoleProprietor => signatureExempt || selfSigned

theorem organizationWithoutSealFails (signatureExempt reporterSigned statisticsLeadSigned
    unitLeadSigned selfSigned : Bool) :
    filingAuthentication .organization signatureExempt false reporterSigned
      statisticsLeadSigned unitLeadSigned false selfSigned = false := by
  simp [filingAuthentication]

example : filingAuthentication .organization false false true true true true false = true := by
  decide

example : filingAuthentication .organization false false true false true true true = false := by
  decide

example : filingAuthentication .individualOrSoleProprietor false false true true true true false =
    false := by decide

example : filingAuthentication .individualOrSoleProprietor true false false false false false false =
    true := by decide
```

</details>

> 第十九条　县级以上人民政府统计机构和有关部门根据统计工作需要，可以通过合作开发、购买服务等方式，获取社会信息资源，但不得损害社会信息资源涉及的第三方权益。

[第 19 条 · 县级以上统计机构及有关部门获取社会信息资源 · 查看 Lean 形式化](河北省统计条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上统计机构及有关部门获取社会信息资源。以统计工作需要为前提，获取不得损害涉及的第三方权益 -/
def socialResourceAcquisitionAllowed (eligibleAuthority neededForStatistics
    harmsThirdPartyRights : Bool) : Bool :=
  eligibleAuthority && neededForStatistics && !harmsThirdPartyRights

theorem thirdPartyHarmBarsAcquisition (eligibleAuthority neededForStatistics : Bool) :
    socialResourceAcquisitionAllowed eligibleAuthority neededForStatistics true = false := by
  simp [socialResourceAcquisitionAllowed]

example : socialResourceAcquisitionAllowed true true false = true := by decide

example : socialResourceAcquisitionAllowed true false false = false := by decide
```

</details>

### [河北省绿化条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d)

索引公布日 2017-05-26，施行日 2017-09-01。

> 第十二条　植树造林应当遵守造林技术规程，实行科学造林，提高林木的成活率和保存率。
> 县级以上人民政府应当对本行政区域内年度造林情况组织检查验收，验收结果向社会公开。除国家特别规定的干旱、半干旱地区外，成活率不足百分之八十五的，不得计入年度造林完成面积。

[第 12 条 · 第二款年度造林完成面积统计 · 查看 Lean 形式化](河北省绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款年度造林完成面积统计。非国家特别规定的干旱、半干旱地区，成活率不足百分之八十五时不得计入年度造林完成面积 -/
def excludedFromAnnualArea (survived planted : Nat) (specialArea : Bool) : Prop :=
  specialArea = false ∧ 100 * survived < 85 * planted

theorem low_survival_excludes_without_special_area {survived planted : Nat}
    (lowSurvival : 100 * survived < 85 * planted) :
    excludedFromAnnualArea survived planted false :=
  ⟨rfl, lowSurvival⟩

example : excludedFromAnnualArea 84 100 false := by
  unfold excludedFromAnnualArea
  decide

example : ¬ excludedFromAnnualArea 85 100 false := by
  unfold excludedFromAnnualArea
  decide

example : ¬ excludedFromAnnualArea 84 100 true := by
  unfold excludedFromAnnualArea
  decide
```

</details>

> 第六十五条　违反本条例规定，对不服从公共绿地管理单位管理的商业、服务摊点，由城市绿化行政主管部门给予警告，可以并处占地面积每日每平方米五元至十元的罚款。

[第 65 条 · 商业、服务摊点不服从公共绿地管理的并处罚款 · 查看 Lean 形式化](河北省绿化条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业、服务摊点不服从公共绿地管理的并处罚款。已触发警告时，可并处按占地面积每日每平方米五至十元计算的罚款 -/
def optionalGreenSpaceFine (ignoredManagement : Bool)
    (squareMetres days amount : Nat) : Prop :=
  ignoredManagement = true ∧
    5 * (squareMetres * days) ≤ amount ∧ amount ≤ 10 * (squareMetres * days)

theorem minimum_optional_fine_within_bounds (squareMetres days : Nat) :
    optionalGreenSpaceFine true squareMetres days (5 * (squareMetres * days)) := by
  exact ⟨rfl, Nat.le_refl _, Nat.mul_le_mul_right _ (by decide : 5 ≤ 10)⟩

example : optionalGreenSpaceFine true 3 2 42 := by
  unfold optionalGreenSpaceFine
  decide

example : ¬ optionalGreenSpaceFine true 3 2 61 := by
  unfold optionalGreenSpaceFine
  decide

example : ¬ optionalGreenSpaceFine false 3 2 42 := by
  unfold optionalGreenSpaceFine
  decide
```

</details>

### [河北省网络虚假信息治理若干规定](https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1)

索引公布日 2025-07-29，施行日 2025-09-01。

> 第十一条　网络用户注册和使用账号，应当按照法律法规规定和用户协议约定，在网络信息内容生产或者使用中履行相应义务，维护网络秩序。

[第 11 条 · 账号注册和使用中的义务 · 查看 Lean 形式化](河北省网络虚假信息治理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 账号注册和使用中的义务。在信息内容生产或者使用中，同时履行法律法规及用户协议规定的相应义务。 -/
def accountDutiesMet (accountActivity contentActivity legalDuties agreementDuties : Bool) : Bool :=
  !(accountActivity && contentActivity) || (legalDuties && agreementDuties)

theorem accountDutiesRequireBothSources (legalDuties agreementDuties : Bool) :
    accountDutiesMet true true legalDuties agreementDuties =
      (legalDuties && agreementDuties) := rfl

example : accountDutiesMet true true true true = true := by decide
example : accountDutiesMet true true true false = false := by decide
```

</details>

> 第十五条　网络信息服务提供者应当自觉接受社会监督，在服务显著位置设置便捷的网络虚假信息投诉、举报入口，公布处理流程，及时受理、处理公众投诉、举报并反馈处理结果。
> 网络信息服务提供者应当优先处理涉及未成年人网络虚假信息的投诉、举报。
> 网络信息服务提供者应当为投诉、举报人保密，不得泄露投诉、举报人的相关信息。

[第 15 条 · 投诉举报处理与个人信息保密 · 查看 Lean 形式化](河北省网络虚假信息治理若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理与个人信息保密。将便捷显著的入口、公开流程、及时受理处理、反馈、未成年人事项优先和投诉举报人保密建模。 -/
def complaintHandlingMet
    (accessibleEntry publishedProcess timelyHandling feedback confidential involvesMinor priority : Bool) : Bool :=
  (accessibleEntry && publishedProcess && timelyHandling && feedback && confidential) &&
    (!involvesMinor || priority)

theorem minorComplaintRequiresPriority
    (accessibleEntry publishedProcess timelyHandling feedback confidential priority : Bool)
    (h : complaintHandlingMet accessibleEntry publishedProcess timelyHandling feedback confidential true priority = true) :
    priority = true := by
  simpa [complaintHandlingMet] using (Bool.and_eq_true_iff.mp h).2

example : complaintHandlingMet true true true true true true true = true := by decide
example : complaintHandlingMet true true true true true true false = false := by decide
example : complaintHandlingMet true true true true false false false = false := by decide
```

</details>

### [河北省老年人权益保障条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860)

索引公布日 2018-09-20，施行日 2018-12-01。

> 第二条　本条例所称老年人是指六十周岁以上的公民。

[第 2 条 · 适用定义 · 查看 Lean 形式化](河北省老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用定义。年满六十周岁的公民属于条例所称老年人 -/
def elderlyCitizen (citizen : Bool) (age : Nat) : Bool :=
  citizen && decide (60 ≤ age)

theorem elderlyCitizenBoundary :
    elderlyCitizen true 60 = true ∧ elderlyCitizen true 59 = false ∧
    (∀ age, elderlyCitizen false age = false) := by
  refine ⟨rfl, rfl, ?_⟩
  intro age
  rfl

example : elderlyCitizen true 61 = true := rfl
example : elderlyCitizen false 80 = false := rfl
```

</details>

> 第十二条　赡养人应当在经济上供养老年人，保证老年人的生活水平不低于赡养人家庭成员的平均水平。对无经济收入或者低收入的老年人，应当按月或者按约定时间给付赡养费或者必需的生活物品。

[第 12 条 · 经济供养与给付 · 查看 Lean 形式化](河北省老年人权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济供养与给付。生活水平不得低于赡养人家庭成员平均水平，无经济收入或低收入的老人还须依规定定期给付赡养费或必需生活物品 -/
def economicSupportCompliant (elderLevel familyMean : Nat)
    (noIncome lowIncome monthly agreedTime allowance essentials : Bool) : Bool :=
  decide (familyMean ≤ elderLevel) &&
    (!(noIncome || lowIncome) || ((monthly || agreedTime) && (allowance || essentials)))

theorem supportFloorAndAgreedGoods (elderLevel familyMean : Nat) :
    (elderLevel < familyMean →
      economicSupportCompliant elderLevel familyMean true false true false true false = false) ∧
    (familyMean ≤ elderLevel →
      economicSupportCompliant elderLevel familyMean false true false true false true = true) := by
  constructor
  · intro below
    simp [economicSupportCompliant, Nat.not_le_of_lt below]
  · intro meets
    simp [economicSupportCompliant, meets]

example : economicSupportCompliant 5 5 false true false true false true = true := rfl
example : economicSupportCompliant 5 5 true false false false true false = false := rfl
```

</details>

### [河北省节约用水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第十九条　对纳入取水许可管理的用水单位和公共供水范围内达到国家规定取水量的用水单位（以下统称计划用水单位），实行计划用水管理。
> 纳入取水许可管理的用水单位，由所在设区的市、县（市、区）人民政府水行政主管部门下达用水计划。
> 公共供水范围内达到国家规定取水量的用水单位，由所在设区的市、县（市、区）人民政府水行政主管部门会同同级城市供水主管部门下达用水计划。

[第 19 条 · 计划用水管理 · 查看 Lean 形式化](河北省节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划用水管理。分别判定取水许可管理及公共供水范围内达到国家规定取水量两类触发条件，并区分计划下达机关 -/
structure WaterUseUnit where
  underWithdrawalPermit : Bool
  withinPublicSupply : Bool
  meetsNationalWithdrawalThreshold : Bool

def waterAuthorityIssuesPlan (unit : WaterUseUnit) : Bool :=
  unit.underWithdrawalPermit

def authoritiesJointlyIssuePlan (unit : WaterUseUnit) : Bool :=
  unit.withinPublicSupply && unit.meetsNationalWithdrawalThreshold

def requiresWaterUsePlan (unit : WaterUseUnit) : Bool :=
  waterAuthorityIssuesPlan unit || authoritiesJointlyIssuePlan unit

theorem jointIssuanceForPublicSupplyAtThreshold (unit : WaterUseUnit)
    (publicSupply : unit.withinPublicSupply = true)
    (threshold : unit.meetsNationalWithdrawalThreshold = true) :
    authoritiesJointlyIssuePlan unit = true ∧ requiresWaterUsePlan unit = true := by
  simp [authoritiesJointlyIssuePlan, requiresWaterUsePlan, publicSupply, threshold]

example : authoritiesJointlyIssuePlan ⟨false, true, true⟩ = true := by decide
example : requiresWaterUsePlan ⟨false, true, false⟩ = false := by decide
example : requiresWaterUsePlan ⟨true, false, false⟩ = true := by decide
```

</details>

> 第六十四条　用水产品的生产者可以自愿委托依法设立的认证机构进行节水产品认证，取得节水产品认证证书，使用节水产品认证标志。
> 通过节水产品认证的产品和设备，优先列入政府采购名录。

[第 64 条 · 自愿认证与政府采购 · 查看 Lean 形式化](河北省节约用水条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿认证与政府采购。生产者可自愿委托依法设立的认证机构，产品或设备通过节水产品认证后适用政府采购名录优先规则 -/
structure WaterEfficiencyCertification where
  producerVoluntarilyCommissions : Bool
  agencyLawfullyEstablished : Bool
  productOrEquipmentPassed : Bool

def voluntarilyCommissionedLawfulCertification (cert : WaterEfficiencyCertification) : Bool :=
  cert.producerVoluntarilyCommissions && cert.agencyLawfullyEstablished

def receivesProcurementListingPriority (cert : WaterEfficiencyCertification) : Bool :=
  cert.productOrEquipmentPassed

theorem lawfulCommissionAloneDoesNotTriggerProcurementPriority
    (cert : WaterEfficiencyCertification)
    (voluntary : cert.producerVoluntarilyCommissions = true)
    (lawful : cert.agencyLawfullyEstablished = true)
    (pendingOrFailed : cert.productOrEquipmentPassed = false) :
    voluntarilyCommissionedLawfulCertification cert = true ∧
      receivesProcurementListingPriority cert = false := by
  simp [voluntarilyCommissionedLawfulCertification, receivesProcurementListingPriority,
    voluntary, lawful, pendingOrFailed]

example : receivesProcurementListingPriority ⟨true, true, true⟩ = true := by decide
example : receivesProcurementListingPriority ⟨true, true, false⟩ = false := by decide
```

</details>

### [河北省节约能源条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e)

索引公布日 2017-03-30，施行日 2017-05-01。

> 第四十九条　本省实行有利于节能的价格政策，引导用能单位和个人节能。实行峰谷分时电价、季节性电价、可中断负荷电价制度，提高用电效率。对能源消耗超过国家和本省能耗限额标准的用能单位，实行惩罚性电价；对主要耗能行业的用能单位，分淘汰、限制、允许和鼓励类实行差别电价。
> 实行居民用电阶梯电价，引导合理、节约用电。

[第 49 条 · 惩罚性电价 · 查看 Lean 形式化](河北省节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 惩罚性电价。用能单位的能源消耗同时超过国家和本省能耗限额标准时，实行惩罚性电价。 -/
def PunitiveTariffApplies (energyUser : Bool) (consumption nationalLimit provincialLimit : Nat) : Prop :=
  energyUser = true ∧ nationalLimit < consumption ∧ provincialLimit < consumption

theorem bothLimitsExceededTriggersTariff (consumption nationalLimit provincialLimit : Nat)
    (nationalExceeded : nationalLimit < consumption)
    (provincialExceeded : provincialLimit < consumption) :
    PunitiveTariffApplies true consumption nationalLimit provincialLimit :=
  ⟨rfl, nationalExceeded, provincialExceeded⟩

example : PunitiveTariffApplies true 101 100 98 := by
  unfold PunitiveTariffApplies
  decide

example : ¬ PunitiveTariffApplies true 100 100 98 := by
  unfold PunitiveTariffApplies
  decide
```

</details>

> 第五十八条　违反本条例规定，公共机构未优先采购列入政府采购目录的节能产品、设备，或者采购国家明令淘汰的用能产品、设备的，由政府采购监督管理部门给予警告，可以并处采购金额百分之一的罚款；对直接负责的主管人员和其他直接责任人员依法给予行政处分。

[第 58 条 · 公共机构采购监管 · 查看 Lean 形式化](河北省节约能源条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共机构采购监管。公共机构未优先采购目录内节能产品设备或采购国家明令淘汰的用能产品设备，政府采购监督管理部门给予警告，可并处采购金额百分之一的罚款。 -/
def ProcurementWarningRequired (publicInstitution failedCatalogPriority purchasedEliminated : Bool) : Prop :=
  publicInstitution = true ∧ (failedCatalogPriority = true ∨ purchasedEliminated = true)

def ProcurementFinePermitted (publicInstitution failedCatalogPriority purchasedEliminated : Bool)
    (purchaseAmount fine : Nat) : Prop :=
  ProcurementWarningRequired publicInstitution failedCatalogPriority purchasedEliminated ∧
    fine * 100 = purchaseAmount

theorem optionalFineRequiresWarning (publicInstitution failedCatalogPriority purchasedEliminated : Bool)
    (purchaseAmount fine : Nat)
    (permitted : ProcurementFinePermitted publicInstitution failedCatalogPriority purchasedEliminated
      purchaseAmount fine) :
    ProcurementWarningRequired publicInstitution failedCatalogPriority purchasedEliminated :=
  permitted.1

example : ProcurementFinePermitted true false true 30000 300 := by
  unfold ProcurementFinePermitted ProcurementWarningRequired
  decide

example : ¬ ProcurementFinePermitted true true false 30000 301 := by
  unfold ProcurementFinePermitted ProcurementWarningRequired
  decide
```

</details>

### [河北省行政执法监督条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74)

索引公布日 2019-05-30，施行日 2019-07-01。

> 第二十二条　被监督机关逾期不改正或者拒不改正的，行政执法监督机关可以根据行政执法行为的性质、程度等情况，分别作出责令限期履行、责令补正或者改正、撤销、确认违法或者无效的决定，并制发《行政执法监督决定书》，但当事人已对该具体行政执法行为申请行政复议或者提起行政诉讼的除外。

[第 22 条 · 监督决定的适用条件 · 查看 Lean 形式化](河北省行政执法监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督决定的适用条件。逾期不改正或者拒不改正时，监督机关可以依行为性质和程度等情况决定处理；当事人已就同一行为申请复议或起诉的，适用例外 -/
def canIssueSupervisionDecision (overdueUncorrected refusesCorrection
    reviewRequested suitFiled : Bool) : Bool :=
  (overdueUncorrected || refusesCorrection) && !(reviewRequested || suitFiled)

theorem pendingChallengeBarsDecision (overdueUncorrected refusesCorrection reviewRequested
    suitFiled : Bool) (challenge : (reviewRequested || suitFiled) = true) :
    canIssueSupervisionDecision overdueUncorrected refusesCorrection reviewRequested suitFiled =
      false := by
  unfold canIssueSupervisionDecision
  rw [challenge]
  simp

example : canIssueSupervisionDecision false true false false = true := by decide
example : canIssueSupervisionDecision true false true false = false := by decide
example : canIssueSupervisionDecision false false false false = false := by decide
```

</details>

> 第二十六条　行政执法监督机关可以将行政执法监督工作中的有关情况予以通报，发现行政执法问题突出、造成重大影响的，可以约谈被监督机关的负责人。

[第 26 条 · 约谈被监督机关负责人 · 查看 Lean 形式化](河北省行政执法监督条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 约谈被监督机关负责人。发现行政执法问题突出并造成重大影响的，监督机关可以约谈负责人 -/
def canMeetAgencyHead (prominentEnforcementProblem majorImpact : Bool) : Bool :=
  prominentEnforcementProblem && majorImpact

theorem majorImpactRequiredForMeeting (prominentEnforcementProblem : Bool) :
    canMeetAgencyHead prominentEnforcementProblem false = false := by
  simp [canMeetAgencyHead]

example : canMeetAgencyHead true true = true := by decide
example : canMeetAgencyHead true false = false := by decide
```

</details>

### [河北省行政许可条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b)

索引公布日 2014-09-26。

> 第三条　本条例适用于本省行政许可的设定、实施和监督等活动。
> 有关行政机关对其他机关或者对其直接管理的事业单位的人事、财务、外事等事项的审批，不适用本条例。

[第 3 条 · 适用范围 · 查看 Lean 形式化](河北省行政许可条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本省行政许可设定、实施和监督纳入适用范围，排除指定对象的内部事项审批 -/
inductive ApprovalTarget where
  | otherAgency | directlyManagedInstitution | other

def licenseRulesApply (provinceLicenseActivity internalMatter : Bool)
    (target : ApprovalTarget) : Bool :=
  provinceLicenseActivity && !(internalMatter && (match target with
    | .otherAgency | .directlyManagedInstitution => true
    | .other => false))

theorem internalAgencyApprovalExcluded (inProvince : Bool) :
    licenseRulesApply inProvince true .otherAgency = false := by
  cases inProvince <;> rfl

example : licenseRulesApply true false .other = true := rfl
example : licenseRulesApply true true .directlyManagedInstitution = false := rfl
```

</details>

> 第十九条　行政机关实施行政许可，不得要求申请人购买指定商品或者接受指定人员、组织提供的有偿服务，不得索取或者收受申请人的财物，不得谋取其他利益。

[第 19 条 · 许可实施 · 查看 Lean 形式化](河北省行政许可条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可实施。禁止要求指定交易、索取或收受申请人财物以及谋取其他利益 -/
def meetsLicensingProhibitions (requiresGoods requiresPaidService solicitsProperty
    receivesProperty seeksOtherBenefit : Bool) : Bool :=
  !(requiresGoods || requiresPaidService || solicitsProperty ||
    receivesProperty || seeksOtherBenefit)

theorem designatedGoodsDemandViolates (service solicits receives benefit : Bool) :
    meetsLicensingProhibitions true service solicits receives benefit = false := rfl

example : meetsLicensingProhibitions false false false false false = true := rfl
example : meetsLicensingProhibitions false false false true false = false := rfl
```

</details>

### [河北省计量监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第二十五条　供水、供电、供气和供热的经营者，应当按照用户、消费者使用的计量器具显示的量值进行结算，不得非法转嫁户外管线或者其他设施所造成的损耗。

[第 25 条 · 供水、供电、供气和供热经营者结算 · 查看 Lean 形式化](河北省计量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水、供电、供气和供热经营者结算。按用户或消费者使用的计量器具显示量值结算，禁止非法转嫁户外管线或其他设施损耗。 -/
def utilitySettlementCompliant (displayed settled : Nat)
    (unlawfulOutdoorLineLossPassThrough unlawfulOtherFacilityLossPassThrough : Bool) : Prop :=
  settled = displayed ∧ unlawfulOutdoorLineLossPassThrough = false ∧
    unlawfulOtherFacilityLossPassThrough = false

theorem utilitySettlementConditions (displayed settled : Nat) (line facility : Bool)
    (h : utilitySettlementCompliant displayed settled line facility) :
    settled = displayed ∧ line = false ∧ facility = false := h

example : utilitySettlementCompliant 87 87 false false := by
  unfold utilitySettlementCompliant
  decide

example : ¬ utilitySettlementCompliant 87 87 false true := by
  unfold utilitySettlementCompliant
  decide

example : ¬ utilitySettlementCompliant 87 90 false false := by
  unfold utilitySettlementCompliant
  decide
```

</details>

> 第三十三条　计量监督执法人员在检查、抽取样品时，必须严格执行国家有关规定，并妥善保管样品。监督检查结束后，除正常损耗和国家另有规定外，抽取的样品应当退还被检查者，未按规定退还的，责令退还或者照价赔偿。

[第 33 条 · 监督检查结束后的抽样退还及救济 · 查看 Lean 形式化](河北省计量监督管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查结束后的抽样退还及救济。正常损耗和国家另有规定为退还义务的例外，未按规定退还时责令退还或者照价赔偿。 -/
def sampleReturnRequired (normalLoss nationalException : Bool) : Prop :=
  normalLoss = false ∧ nationalException = false

def sampleRemedyCompliant (normalLoss nationalException returned
    returnOrdered compensatedAtValue : Bool) : Prop :=
  sampleReturnRequired normalLoss nationalException → returned = false →
    returnOrdered = true ∨ compensatedAtValue = true

theorem sampleRemedyRequired (returned returnOrdered compensatedAtValue : Bool)
    (h : sampleRemedyCompliant false false returned returnOrdered compensatedAtValue)
    (hMissing : returned = false) :
    returnOrdered = true ∨ compensatedAtValue = true :=
  h ⟨rfl, rfl⟩ hMissing

example : sampleRemedyCompliant false false false false true := by
  unfold sampleRemedyCompliant sampleReturnRequired
  decide

example : ¬ sampleRemedyCompliant false false false false false := by
  unfold sampleRemedyCompliant sampleReturnRequired
  decide

example : sampleRemedyCompliant true false false false false := by
  unfold sampleRemedyCompliant sampleReturnRequired
  decide
```

</details>

### [河北省退役军人保障条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1)

索引公布日 2022-11-29，施行日 2023-01-01。

> 第十五条　退役军人及随军未就业配偶的养老、医疗等社会保险关系和相应资金，按照有关规定转入安置地社会保险经办机构，纳入当地社会保险体系。
> 安置地人民政府退役军人工作主管部门应当协助同级人民政府人力资源社会保障、医疗保障等部门，依法做好退役军人及随军未就业配偶社会保险关系和相应资金的转移接续工作。

[第 15 条 · 第一款适用对象 · 查看 Lean 形式化](河北省退役军人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款适用对象。退役军人与随军未就业配偶的社会保险关系及资金依规转入安置地 -/
def insuranceTransferApplies (veteran spouse accompanied unemployed : Bool) : Bool :=
  veteran || (spouse && accompanied && unemployed)

theorem insuranceTransferRecipients (veteran spouse accompanied unemployed : Bool) :
    insuranceTransferApplies veteran spouse accompanied unemployed = true ↔
      veteran = true ∨ (spouse = true ∧ accompanied = true ∧ unemployed = true) := by
  simp [insuranceTransferApplies, and_assoc]

example : insuranceTransferApplies false true true true = true := by decide
example : insuranceTransferApplies false true true false = false := by decide
```

</details>

> 第四十条　退役的军士和义务兵入伍前是机关、群团组织、事业单位或者国有企业人员的，退役后可以选择复职复工，工资、福利和其他待遇不得低于所在单位同等条件人员的平均水平。
> 退役军人服现役年限计算为工龄，退役后与所在单位工作年限累计计算。

[第 40 条 · 第一款复职复工资格 · 查看 Lean 形式化](河北省退役军人保障条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款复职复工资格。退役军士或义务兵入伍前在四类单位工作的可选复职复工 -/
def returnToWorkEligible (retiredNco retiredConscript publicOffice massOrganization
    publicInstitution stateEnterprise : Bool) : Bool :=
  (retiredNco || retiredConscript) &&
    (publicOffice || massOrganization || publicInstitution || stateEnterprise)

theorem returnToWorkEligibility (retiredNco retiredConscript publicOffice massOrganization
    publicInstitution stateEnterprise : Bool) :
    returnToWorkEligible retiredNco retiredConscript publicOffice massOrganization
      publicInstitution stateEnterprise = true ↔
      (retiredNco = true ∨ retiredConscript = true) ∧
      (publicOffice = true ∨ massOrganization = true ∨ publicInstitution = true ∨
        stateEnterprise = true) := by
  simp [returnToWorkEligible, or_assoc]

example : returnToWorkEligible false true false false false true = true := by decide
example : returnToWorkEligible true false false false false false = false := by decide
```

</details>

### [河北省道路运输条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第二十一条　城市公共汽电车客运应当按照确定的线路、站点、班次和时间经营，按照核准收费标准收费，不得拒绝享受减免票待遇的乘客乘车。

[第 21 条 · 城市公共汽电车客运 · 查看 Lean 形式化](河北省道路运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共汽电车客运。经营应遵守确定的线路、站点、班次和时间，按核准标准收费，并保障减免票乘客乘车 -/
def cityTransitComplies (route stops trips timing approvedFare discounted admitted : Bool) : Bool :=
  route && stops && trips && timing && approvedFare && (!discounted || admitted)

theorem discountedPassengerAdmitted (route stops trips timing fare admitted : Bool)
    (h : cityTransitComplies route stops trips timing fare true admitted = true) :
    admitted = true := by
  cases admitted <;> simp [cityTransitComplies] at h ⊢

example : cityTransitComplies true true true true true true true = true := by decide
example : cityTransitComplies true true true true true true false = false := by decide
```

</details>

> 第三十条　巡游车经营权期限届满的，经营者应当到所在地交通运输主管部门办理退出经营手续，交回巡游车经营许可证件，相关经营车辆应当变更车体颜色并交回专用标志、计价器等专用设施。需要延续经营的，经营者应当重新提出申请。

[第 30 条 · 巡游车经营权届满后的经营者手续 · 查看 Lean 形式化](河北省道路运输条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡游车经营权届满后的经营者手续。经营者办理属地退出手续并交回经营许可证件，需要延续经营时还须重新申请 -/
def expiredTaxiOperatorFormsComplete (localExit licenceReturned seekingContinuation reapplied : Bool) :
    Bool :=
  localExit && licenceReturned && (!seekingContinuation || reapplied)

theorem continuationRequiresNewApplication (localExit licenceReturned : Bool) :
    expiredTaxiOperatorFormsComplete localExit licenceReturned true false = false := by
  simp [expiredTaxiOperatorFormsComplete]

example : expiredTaxiOperatorFormsComplete true true false false = true := by decide
example : expiredTaxiOperatorFormsComplete true true true false = false := by decide
```

</details>

### [河北省邮政条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7)

索引公布日 2024-05-28，施行日 2024-05-28。

> 第二十八条　住所和经营场所在同一县（市、区）区域范围内的快递企业，可以凭企业法人快递业务经营许可证（副本）及所附分支机构名录，申请在营业执照上加载经营场所地址，免予办理分支机构登记。

[第 28 条 · 同县经营场所地址加载 · 查看 Lean 形式化](河北省邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同县经营场所地址加载。住所与经营场所在同一县级区域，且具备法人快递业务经营许可证副本及所附分支机构名录的，可以申请加载经营场所地址并免办分支机构登记。 -/
def simplifiedRegistrationAvailable
    (sameCounty hasPermitCopy hasAttachedBranchList : Bool) : Bool :=
  sameCounty && hasPermitCopy && hasAttachedBranchList

theorem crossCountyCannotUseSimplifiedRegistration
    (hasPermitCopy hasAttachedBranchList : Bool) :
    simplifiedRegistrationAvailable false hasPermitCopy hasAttachedBranchList = false := rfl

example : simplifiedRegistrationAvailable true true true = true := by decide
example : simplifiedRegistrationAvailable true true false = false := by decide
```

</details>

> 第五十八条　快递企业被吊销快递业务经营许可证的，自快递业务经营许可证被吊销之日起三年内，不得申请经营快递业务。
> 快递企业法定代表人对快递业务经营许可证被吊销负有个人责任的，自快递业务经营许可证被吊销之日起三年内，不得担任快递企业董事、监事、高级管理人员。

[第 58 条 · 吊销许可后的三年限制 · 查看 Lean 形式化](河北省邮政条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 吊销许可后的三年限制。从快递业务经营许可证吊销日起三年内，企业不得申请经营快递业务。负个人责任的法定代表人在同一期间不得担任快递企业董事、监事、高级管理人员。以已届满周年数表示期间。 -/
def enterpriseApplicationBar (permitRevoked : Bool) (completedYears : Nat) : Bool :=
  permitRevoked && decide (completedYears < 3)

def representativeOfficeBar
    (permitRevoked personallyResponsible : Bool) (completedYears : Nat) : Bool :=
  enterpriseApplicationBar permitRevoked completedYears && personallyResponsible

theorem representativeResponsibilityDoesNotAffectEnterpriseBar
    (completedYears : Nat) (withinThreeYears : completedYears < 3) :
    enterpriseApplicationBar true completedYears = true ∧
      representativeOfficeBar true false completedYears = false := by
  simp [enterpriseApplicationBar, representativeOfficeBar, withinThreeYears]

example : representativeOfficeBar true true 2 = true := by decide
example : representativeOfficeBar true true 3 = false := by decide
```

</details>

### [河北省重点建设项目稽察条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4)

索引公布日 2002-11-25。

> 第九条　重点建设项目稽察可以采取经常性稽察和专项性稽察的形式。经常性稽察是指对项目建设活动进行全过程的监督检查；专项性稽察是指对项目建设某个环节或者某类建设项目进行监督检查。

[第 9 条 · 稽察形式 · 查看 Lean 形式化](河北省重点建设项目稽察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 稽察形式。经常性稽察覆盖项目建设全过程，专项性稽察可以针对建设环节或某类项目 -/
inductive InspectionScope where
  | fullProcess | constructionPhase | projectCategory

def regularInspection : InspectionScope → Bool
  | .fullProcess => true
  | _ => false

def specialInspection : InspectionScope → Bool
  | .constructionPhase | .projectCategory => true
  | .fullProcess => false

theorem constructionPhaseIsSpecialInspection :
    specialInspection .constructionPhase = true ∧
    regularInspection .constructionPhase = false := by decide

example : regularInspection .fullProcess = true := by decide
example : specialInspection .fullProcess = false := by decide
```

</details>

> 第二十四条　重点建设项目稽察工作专项经费应列入省本级财政预算，不得由被稽察单位开支。

[第 24 条 · 专项经费 · 查看 Lean 形式化](河北省重点建设项目稽察条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项经费。专项经费应列入省本级财政预算，禁止由被稽察单位开支 -/
def inspectionFundingComplies (inProvincialBudget paidByInspectedUnit : Bool) : Bool :=
  inProvincialBudget && !paidByInspectedUnit

theorem inspectedUnitPaymentViolatesFundingRule (inProvincialBudget : Bool) :
    inspectionFundingComplies inProvincialBudget true = false := by
  cases inProvincialBudget <;> decide

example : inspectionFundingComplies true false = true := by decide
example : inspectionFundingComplies false false = false := by decide
```

</details>

### [河北省错案和执法过错责任追究条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6)

国家库快照版本 4028abcc61277793016127f8ff8939a6。

> 第二十五条　追究错案和执法过错责任人的责任，应当自调查之日起三个月内处理完毕；有特殊情况的，经决定追究责任的机关批准可延长一个月。

[第 25 条 · 自调查之日起的处理期限 · 查看 Lean 形式化](河北省错案和执法过错责任追究条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自调查之日起的处理期限。一般为三个月；特殊情况且经决定追究责任的机关批准时可延长一个月 -/
def handlingDeadline (specialSituation approvedExtension : Bool) : Nat :=
  if specialSituation && approvedExtension then 4 else 3

theorem approvedSpecialDeadline :
    handlingDeadline true true = 4 := by decide

example : handlingDeadline true true = 4 := by decide
example : handlingDeadline true false = 3 := by decide
example : handlingDeadline false true = 3 := by decide
```

</details>

> 第二十九条　上级司法、行政执法机关对其下级机关实行错案和执法过错责任追究的情况负有检查监督的责任，发现下级机关有错不纠时，责令其纠正并追究有关人员的责任；对于有争议的错案和执法过错，上级机关可以直接调查，提出处理意见，交下级机关执行。

[第 29 条 · 上级司法、行政执法机关发现下级机关有错不纠 · 查看 Lean 形式化](河北省错案和执法过错责任追究条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上级司法、行政执法机关发现下级机关有错不纠。上级机关应责令纠正，并追究有关人员的责任 -/
def supervisoryResponse (detectedUncorrectedError : Bool) : Bool × Bool :=
  if detectedUncorrectedError then (true, true) else (false, false)

theorem detectedUncorrectedErrorRequiresBoth (detected : Bool)
    (h : detected = true) : supervisoryResponse detected = (true, true) := by
  subst detected
  rfl

example : supervisoryResponse true = (true, true) := by decide
example : supervisoryResponse false = (false, false) := by decide
```

</details>

### [河北省长城保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7)

索引公布日 2021-03-31，施行日 2021-06-01。

> 第十二条　省人民政府应当确定"河北省长城保护日"。
> 长城所在地县级以上人民政府及其文物主管部门应当在长城保护日开展主题宣传教育活动。

[第 12 条 · 第二款 · 查看 Lean 形式化](河北省长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。长城所在地县级以上人民政府及其文物主管部门应在长城保护日开展主题宣传教育 -/
def owesProtectionDayOutreach (inGreatWallLocality countyLevelOrHigher
    isGovernment isItsHeritageAuthority isProtectionDay : Bool) : Bool :=
  inGreatWallLocality && countyLevelOrHigher &&
    (isGovernment || isItsHeritageAuthority) && isProtectionDay

theorem outreachOnProtectionDay (isGovernment isItsHeritageAuthority : Bool)
    (h : (isGovernment || isItsHeritageAuthority) = true) :
    owesProtectionDayOutreach true true isGovernment isItsHeritageAuthority true = true := by
  simp [owesProtectionDayOutreach, h]

example : owesProtectionDayOutreach true true false true true = true := by decide
example : owesProtectionDayOutreach true true true false false = false := by decide
```

</details>

> 第二十条　长城所在地县级人民政府或者其文物主管部门应当为聘请的长城保护员提供必要的巡查、看护工具，给予适当补助，办理意外伤害保险。补助标准可参考当地最低工资标准。有条件的地方可以将长城保护员纳入当地社会公益性岗位管理。

[第 20 条 · 第一句 · 查看 Lean 形式化](河北省长城保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句。长城所在地县政府或者其文物主管部门聘请长城保护员时应提供必要工具、适当补助并办理意外伤害保险 -/
def guardSupportSatisfied (responsibleCountyBody guardHired hasTools
    hasSubsidy hasAccidentInsurance : Bool) : Bool :=
  !(responsibleCountyBody && guardHired) ||
    (hasTools && hasSubsidy && hasAccidentInsurance)

theorem insuranceRequiredForHiredGuard (hasTools hasSubsidy : Bool) :
    guardSupportSatisfied true true hasTools hasSubsidy false = false := by
  simp [guardSupportSatisfied]

example : guardSupportSatisfied true true true true true = true := by decide
example : guardSupportSatisfied true true false true true = false := by decide
```

</details>

### [河北省防汛避险人员转移条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511)

索引公布日 2025-11-26，施行日 2025-11-26。

> 第三十一条　灾害危险消除后，县级人民政府应当组织有关部门、乡镇人民政府、街道办事处、村民委员会、居民委员会开展灾后安全评估；在安全隐患排除后，应当有序组织转移人员返回，并做好返回区域环境清理和卫生防疫等工作。
> 灾害救助、征收征用、损失补偿和灾后重建按照国家和本省有关规定执行。

[第 31 条 · 第一款灾后评估及返回 · 查看 Lean 形式化](河北省防汛避险人员转移条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款灾后评估及返回。危险消除触发评估义务；组织返回及配套工作的阶段另以排除隐患为条件。 -/
def countyAssessmentRequired (dangerEnded : Bool) : Bool :=
  dangerEnded

def countyReturnRequired (dangerEnded hazardsRemoved : Bool) : Bool :=
  dangerEnded && hazardsRemoved

theorem assessmentBeforeReturn :
    countyAssessmentRequired true = true ∧ countyReturnRequired true false = false := by
  decide

example : countyReturnRequired true true = true := by decide
example : countyAssessmentRequired false = false := by decide
```

</details>

> 第三十二条　各级人民政府及有关部门不按照规定履行职责的，由其上级行政机关责令改正；有下列情形之一，根据情节轻重对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）不执行防汛避险人员转移命令的；
> （二）妨碍、阻挠防汛避险人员转移工作实施的；
> （三）未及时组织防汛避险人员转移造成不良后果的；
> （四）截留、挪用、私分或者变相私分防汛避险人员转移安置资金、物资的；
> （五）虚报、瞒报防汛避险人员转移情况的；
> （六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
> 在防汛避险人员转移工作中已经履职尽责且决策内容符合客观规律、人民利益，但仍出现意外或者其他问题的，可以对有关单位和个人不作负面评价，免于追究相关责任。

[第 32 条 · 第二款行政责任豁免的适用条件 · 查看 Lean 形式化](河北省防汛避险人员转移条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款行政责任豁免的适用条件。履职尽责、决策符合客观规律和人民利益、仍出现意外或者其他问题时，可以免于追究相关责任。 -/
def exemptionAvailable (dutiesFulfilled followsObjectiveLaws servesPublicInterest issueArose : Bool) : Bool :=
  dutiesFulfilled && followsObjectiveLaws && servesPublicInterest && issueArose

theorem publicInterestRequiredForDiscretion :
    exemptionAvailable true true false true = false := by
  decide

example : exemptionAvailable true true true true = true := by decide
example : exemptionAvailable false true true true = false := by decide
```

</details>

### [河北省防震减灾条例](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179)

索引公布日 2020-07-30，施行日 2020-07-30。

> 第十八条　地震预报意见实行统一发布制度。本省行政区域内的地震预报意见，由省人民政府按照国家规定的程序发布。
> 新闻媒体报道与地震预报有关的信息，应当以国务院或者省人民政府发布的地震预报意见为准。

[第 18 条 · 媒体报道依据 · 查看 Lean 形式化](河北省防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体报道依据。新闻媒体报道地震预报相关信息时，应以国务院或者省人民政府发布的预报意见为准 -/
def forecastReportingComplies (relatedReport stateCouncilBasis provincialBasis : Bool) : Bool :=
  !relatedReport || stateCouncilBasis || provincialBasis

theorem provincialBasisRequired {provincialBasis : Bool}
    (complies : forecastReportingComplies true false provincialBasis = true) :
    provincialBasis = true := by
  simpa [forecastReportingComplies] using complies

example : forecastReportingComplies true false true = true := by decide
example : forecastReportingComplies true false false = false := by decide
```

</details>

> 第四十一条　非地震灾区的县级以上人民政府根据震情和灾情，应当组织和动员社会力量对地震灾区及时提供援助。

[第 41 条 · 援助义务的政府范围 · 查看 Lean 形式化](河北省防震减灾条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 援助义务的政府范围。该条要求非地震灾区的县级以上人民政府根据震情和灾情组织、动员社会力量及时援助地震灾区 -/
def isAidDutyAuthority (outsideDisasterArea countyLevelOrAbove : Bool) : Bool :=
  outsideDisasterArea && countyLevelOrAbove

theorem disasterAreaGovernmentOutsideScope (countyLevelOrAbove : Bool) :
    isAidDutyAuthority false countyLevelOrAbove = false := by
  rfl

example : isAidDutyAuthority true true = true := by decide
example : isAidDutyAuthority true false = false := by decide
```

</details>

### [河北省非煤矿山综合治理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3)

索引公布日 2020-06-02，施行日 2020-10-01。

> 第二十条　非煤矿山企业是依法划定的其矿区范围内综合治理的责任主体，应当按照边生产、边治理、边恢复的原则开采矿产资源、加工矿产品，保护矿山地质环境，及时治理恢复被破坏的环境，依法做好地质灾害防治、山体修复、水土保持、植被恢复和土地复垦工作，提高非煤矿山修复治理水平。
> 非煤矿山企业应当建立以下非煤矿山综合治理责任制度，明确负责人和相关人员的责任：
> （一）矿产资源保护和利用管理制度；
> （二）非煤矿山地质环境保护和综合治理制度；
> （三）安全生产责任制和安全生产规章制度；
> （四）污染防治和生态环境保护制度；
> （五）非煤矿山综合治理应急预案制度；
> （六）非煤矿山综合治理工作台账制度；
> （七）法律法规规定的其他综合治理制度。

[第 20 条 · 第二款所列管理制度中的资源管理、环境治理、生态保护和台账 · 查看 Lean 形式化](河北省非煤矿山综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列管理制度中的资源管理、环境治理、生态保护和台账。四项制度均应建立，并明确负责人和相关人员责任 -/
def governanceAdministration (resource geology ecology ledger roles : Bool) : Bool :=
  resource && geology && ecology && ledger && roles

theorem unclearRolesPreventAdministrativeCompliance (resource geology ecology ledger : Bool) :
    governanceAdministration resource geology ecology ledger false = false := by
  simp [governanceAdministration]

example : governanceAdministration true true true true true = true := by decide
example : governanceAdministration true true true false true = false := by decide
```

</details>

> 第三十六条　下列区域内的企业治理责任主体灭失或者不明非煤矿山为重点治理矿山：
> （一）国家公园、自然保护区、风景名胜区、饮用水水源保护区、地质遗迹保护区、文物保护区、生态脆弱区等区域内以及已划定的生态控制线、生态保护红线范围内；
> （二）河湖和水库周边两公里范围内；
> （三）铁路、高速公路、国道、省道等主要交通干线两侧两公里范围内；
> （四）设区的市城市开发边界外三公里范围内、县级城市开发边界外两公里范围内；
> （五）法律法规规定的其他区域。

[第 36 条 · 第二至第四项的重点治理距离标准 · 查看 Lean 形式化](河北省非煤矿山综合治理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二至第四项的重点治理距离标准。责任主体灭失或不明时，河湖水库或主要交通干线两侧的两公里范围及城市开发边界外的规定距离均可触发重点治理认定 -/
def priorityByDistance (responsibilityLostOrUnknown : Bool)
    (water trunkRoute districtOutside countyOutside : Option Nat) : Bool :=
  let within (distance : Option Nat) (limit : Nat) :=
    distance.any (fun meters => decide (meters ≤ limit))
  responsibilityLostOrUnknown &&
    (within water 2000 || within trunkRoute 2000 ||
     within districtOutside 3000 || within countyOutside 2000)

theorem withinDistrictCityThreshold (meters : Nat) (h : meters ≤ 3000) :
    priorityByDistance true none none (some meters) none = true := by
  simp [priorityByDistance, Option.any, h]

example : priorityByDistance true none none (some 3000) none = true := by decide
example : priorityByDistance true none none none (some 2001) = false := by decide
example : priorityByDistance false (some 500) none none none = false := by decide
```

</details>

### [河北省非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03)

国家库快照版本 4028abcc61277793016127fc0d133d03。

> 第三十八条　公民、法人或者其他组织对已列入非物质文化遗产代表性项目名录的项目持有异议，或者对认定的非物质文化遗产代表性项目的代表性传承人、保护单位持有异议的，可以向县级以上人民政府文化主管部门提出书面意见，由文化主管部门依照有关规定处理。

[第 38 条 · 书面异议 · 查看 Lean 形式化](河北省非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面异议。对列入名录的项目、已认定的代表性传承人或保护单位持有异议的，公民、法人和其他组织可以向县级以上人民政府文化主管部门提出书面意见 -/
inductive Objector where
  | citizen | legalPerson | otherOrganization

structure HeritageObjections where
  listedProject : Bool
  recognizedInheritor : Bool
  recognizedProtectionUnit : Bool

def maySubmitWrittenOpinion (_ : Objector) (objections : HeritageObjections) : Bool :=
  objections.listedProject || objections.recognizedInheritor || objections.recognizedProtectionUnit

theorem legalPersonMayObjectToRecognizedInheritor (objections : HeritageObjections)
    (h : objections.recognizedInheritor = true) :
    maySubmitWrittenOpinion .legalPerson objections = true := by
  simp [maySubmitWrittenOpinion, h]

example : maySubmitWrittenOpinion .citizen ⟨false, false, true⟩ = true := by decide
example : maySubmitWrittenOpinion .otherOrganization ⟨false, false, false⟩ = false := by decide
```

</details>

> 第四十条　非物质文化遗产代表性项目的代表性传承人无正当理由拒不履行规定义务的，由县级以上人民政府文化主管部门取消其代表性传承人资格，重新认定该项目的代表性传承人。

[第 40 条 · 代表性传承人资格 · 查看 Lean 形式化](河北省非物质文化遗产条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性传承人资格。代表性传承人无正当理由拒不履行规定义务的，县级以上人民政府文化主管部门取消其资格并重新认定该项目的代表性传承人 -/
def mustCancelAndRecognizeReplacement
    (isRepresentativeInheritor refusesRequiredDuties hasJustification : Bool) : Bool :=
  isRepresentativeInheritor && refusesRequiredDuties && !hasJustification

theorem justifiedRefusalDoesNotTriggerReplacement
    (isRepresentativeInheritor refusesRequiredDuties : Bool) :
    mustCancelAndRecognizeReplacement isRepresentativeInheritor refusesRequiredDuties true =
      false := by
  simp [mustCancelAndRecognizeReplacement]

example : mustCancelAndRecognizeReplacement true true false = true := by decide
example : mustCancelAndRecognizeReplacement true true true = false := by decide
```

</details>

### [河北省预算审查监督条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a)

索引公布日 2024-05-28，施行日 2024-06-01。

> 第十一条　经本级人民代表大会或者其常务委员会批准的预算、预算调整、决算、上一年预算执行情况的报告及报表，应当在批准后二十日内由本级政府财政部门向社会公开。
> 县级以上人民代表大会常务委员会听取的本级政府关于预算执行情况报告和审计工作报告、专项审计报告、审计查出问题整改情况报告等，政府有关部门应当在人民代表大会常务委员会会议结束后二十日内向社会公开。
> 县级以上人大常委会预算工作机构应当对本级政府及其部门预算、审计等信息依法及时公开情况进行监督。
> 本条第一款、第二款规定的公开事项，涉及国家秘密的除外。

[第 11 条 · 第一款、第二款和第四款 · 查看 Lean 形式化](河北省预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款、第二款和第四款。分别以本级人大或常委会批准及常委会会议结束为起算事件，检验非涉密事项是否在二十日内向社会公开 -/
inductive DisclosureTrigger where
  | approval (day : Nat)
  | meetingEnd (day : Nat)

def publicDisclosureTimely (trigger : DisclosureTrigger) (secret : Bool)
    (publicDay : Nat) : Bool :=
  let start := match trigger with
    | .approval day => day
    | .meetingEnd day => day
  !secret && decide (start ≤ publicDay ∧ publicDay ≤ start + 20)

theorem disclosure_deadline_uses_trigger (approvalDay meetingDay publicDay : Nat)
    (afterApprovalDeadline : approvalDay + 20 < publicDay)
    (afterMeeting : meetingDay ≤ publicDay)
    (withinMeetingDeadline : publicDay ≤ meetingDay + 20) :
    publicDisclosureTimely (.approval approvalDay) false publicDay = false ∧
    publicDisclosureTimely (.meetingEnd meetingDay) false publicDay = true := by
  simp [publicDisclosureTimely, Nat.not_le_of_lt afterApprovalDeadline,
    afterMeeting, withinMeetingDeadline]

example : publicDisclosureTimely (.approval 6) false 26 = true := by decide
example : publicDisclosureTimely (.approval 6) false 27 = false := by decide
example : publicDisclosureTimely (.meetingEnd 6) true 26 = false := by decide
```

</details>

> 第二十八条　经人民代表大会批准的预算，非经法定程序，不得调整。依法必须调整的，县级以上人民政府应当编制预算调整方案，提请本级人民代表大会常务委员会审查和批准。
> 预算调整方案包括预算调整报告和草案，并说明预算调整的理由、主要用途和规模。

[第 28 条 · 第二款预算调整方案的组成和说明事项 · 查看 Lean 形式化](河北省预算审查监督条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款预算调整方案的组成和说明事项。方案包含报告和草案，并说明理由、主要用途和规模 -/
structure AdjustmentPlan where
  report : Bool
  draft : Bool
  reasons : Bool
  mainUses : Bool
  scale : Bool

def adjustmentPlanComplete (plan : AdjustmentPlan) : Bool :=
  plan.report && plan.draft && plan.reasons && plan.mainUses && plan.scale

theorem adjustment_plan_requires_draft (plan : AdjustmentPlan)
    (complete : adjustmentPlanComplete plan = true) : plan.draft = true := by
  cases plan with
  | mk report draft reasons mainUses scale =>
    cases draft <;> simp_all [adjustmentPlanComplete]

example : adjustmentPlanComplete ⟨true, true, true, true, true⟩ = true := by decide
example : adjustmentPlanComplete ⟨true, false, true, true, true⟩ = false := by decide
```

</details>

### [河北省预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4)

索引公布日 2026-03-26，施行日 2026-05-01。

> 第四十九条　有关部门、人民团体、居民委员会、村民委员会、学校和有关社会组织应当加强与不在学、未就业的未成年人联系，进行针对性的教育帮扶。
> 各级主管机关、教育行政、人力资源和社会保障等部门，应当为已经完成义务教育、有就学就业意愿的未成年人提供便利。对有就学意愿的，鼓励和支持其接受职业教育或者继续教育；对符合就业条件的，提供就业创业指导服务。

[第 49 条 · 第一款联系及教育帮扶 · 查看 Lean 形式化](河北省预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款联系及教育帮扶。对同时不在学、未就业的未成年人加强联系并开展针对性教育帮扶 -/
def targetedOutreach (minor enrolled employed : Bool) : Bool :=
  minor && !enrolled && !employed

theorem outreach_excludes_employed (minor enrolled : Bool) :
    targetedOutreach minor enrolled true = false := by
  simp [targetedOutreach]

example : targetedOutreach true false false = true := by decide
example : targetedOutreach true true false = false := by decide
```

</details>

> 第五十六条　未成年人的犯罪记录依法被封存的，公安机关、人民检察院、人民法院和司法行政部门不得向任何单位或者个人提供，但司法机关因办案需要或者有关单位根据国家有关规定进行查询的除外。依法进行查询的单位和个人应当对相关记录信息予以保密。保密的信息包括办案过程中形成的案卷材料和电子档案信息。
> 未成年人接受专门矫治教育、专门教育的记录，以及被行政处罚、采取刑事强制措施和不起诉的记录，适用前款规定。

[第 56 条 · 第一款所列机关的封存记录查询例外 · 查看 Lean 形式化](河北省预防未成年人犯罪条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列机关的封存记录查询例外。办案需要须属于司法机关，或者有关单位须按国家有关规定查询 -/
def sealedRecordQueryException
    (judicialAuthority caseNeed relevantUnit queryUnderNationalRules : Bool) : Bool :=
  (judicialAuthority && caseNeed) || (relevantUnit && queryUnderNationalRules)

theorem case_need_without_judicial_status (relevantUnit : Bool) :
    sealedRecordQueryException false true relevantUnit false = false := by
  simp [sealedRecordQueryException]

example : sealedRecordQueryException true true false false = true := by decide
example : sealedRecordQueryException false false true true = true := by decide
example : sealedRecordQueryException true false false false = false := by decide
```

</details>

### [河北省风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第十二条　风景名胜区规划的编制工作应当采用招标等公平竞争的方式，选择同时具有城乡规划编制资质和风景园林工程设计资质的单位承担。其中，承担风景名胜区总体规划编制的单位，其城乡规划编制资质应当达到甲级；承担国家级风景名胜区详细规划编制的单位，其城乡规划编制资质或者风景园林工程设计资质应当达到甲级；承担省级风景名胜区详细规划编制的单位，其城乡规划编制资质或者风景园林工程设计资质应当达到乙级以上。

[第 12 条 · 规划编制单位的选择方式和资质等级 · 查看 Lean 形式化](河北省风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制单位的选择方式和资质等级。选择方式须公平竞争，单位须具备两类资质；总体规划要求城乡规划甲级，国家级和省级详细规划分别要求至少一类达甲级和乙级以上。 -/
inductive PlanningKind where
  | general | nationalDetailed | provincialDetailed

def planningFirmEligible (kind : PlanningKind) (fairCompetition : Bool)
    (urbanGrade landscapeGrade : Nat) : Bool :=
  fairCompetition && (urbanGrade > 0) && (landscapeGrade > 0) &&
    match kind with
    | .general => urbanGrade >= 3
    | .nationalDetailed => urbanGrade >= 3 || landscapeGrade >= 3
    | .provincialDetailed => urbanGrade >= 2 || landscapeGrade >= 2

theorem generalPlanningRequiresGradeA (fair : Bool) (urban landscape : Nat)
    (eligible : planningFirmEligible .general fair urban landscape = true) :
    3 ≤ urban := by
  simp [planningFirmEligible, Bool.and_eq_true] at eligible
  exact eligible.2

/- 等级序数 0 表示无资质，2 表示乙级，3 表示甲级。 -/
example : planningFirmEligible .nationalDetailed true 2 3 = true := by decide
example : planningFirmEligible .general true 2 3 = false := by decide
example : planningFirmEligible .provincialDetailed true 2 0 = false := by decide
example : planningFirmEligible .provincialDetailed false 2 2 = false := by decide
```

</details>

> 第四十一条　本条例所称的重大建设项目，是指下列建设项目：
> （一）公路、铁路及其配套设施；
> （二）索道、缆车、户外电梯；
> （三）核心景区内的风景建筑；
> （四）风景名胜区详细规划编制范围内用地面积或者建筑面积一千平方米以上的建设项目（宾馆、酒店、招待所、培训中心、疗养院、游客中心、体育场馆、宗教设施等）；
> （五）国家和省人民政府规定的或者风景名胜区总体规划确定的其他重大建设项目。

[第 41 条 · 重大建设项目的法定类别 · 查看 Lean 形式化](河北省风景名胜区条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大建设项目的法定类别。公路铁路及其配套设施、索道缆车户外电梯、核心景区内风景建筑、详细规划范围内任一面积达一千平方米的项目及另有规定或确定的项目均属此类。 -/
def majorScenicProject (roadRailOrAncillary liftFacility scenicBuilding coreArea
    inDetailedPlan otherwiseDesignated : Bool) (landArea floorArea : Nat) : Prop :=
  roadRailOrAncillary = true ∨ liftFacility = true ∨
  (scenicBuilding = true ∧ coreArea = true) ∨
  (inDetailedPlan = true ∧ (1000 ≤ landArea ∨ 1000 ≤ floorArea)) ∨
  otherwiseDesignated = true

theorem eitherAreaQualifiesWithinDetailedPlan (road lift building core designated : Bool)
    (land floor : Nat) (area : 1000 ≤ land ∨ 1000 ≤ floor) :
    majorScenicProject road lift building core true designated land floor := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, area⟩)))

example : majorScenicProject false false false false true false 0 1000 := by
  unfold majorScenicProject
  decide
example : ¬ majorScenicProject false false false false false false 1800 2200 := by
  unfold majorScenicProject
  decide
example : ¬ majorScenicProject false false false false true false 999 999 := by
  unfold majorScenicProject
  decide
```

</details>

### [河北省食品小作坊小餐饮小摊点管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2)

索引公布日 2025-11-26，施行日 2026-05-01。

> 第十条　任何单位和个人有权对小作坊、小餐饮、小摊点生产经营中的违法行为进行投诉或者举报，依法向市场监督管理等部门了解食品安全信息，对政府有关部门及其工作人员的执法行为和管理服务工作提出意见和建议。

[第 10 条 · 投诉举报和执法监督权 · 查看 Lean 形式化](河北省食品小作坊小餐饮小摊点管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报和执法监督权。经营违法时可以投诉或举报，依法了解食品安全信息和提出执法管理意见不以已认定经营违法为条件 -/
inductive PublicAction where
  | complain | report | requestInformation | offerFeedback

def publicActionAllowed (action : PublicAction)
    (businessViolation lawfulInformationRequest : Bool) : Bool :=
  match action with
  | .complain | .report => businessViolation
  | .requestInformation => lawfulInformationRequest
  | .offerFeedback => true

theorem informationAccessRegardlessOfViolation (violation : Bool) :
    publicActionAllowed .requestInformation violation true = true := rfl

example : publicActionAllowed .report true false = true := rfl
example : publicActionAllowed .complain false true = false := rfl
```

</details>

> 第六十三条　被吊销登记证的小作坊、小餐饮，经营者自处罚决定作出之日起三年内不得申请小作坊、小餐饮以及食品生产经营登记，不得从事食品生产经营管理工作、不得担任食品生产经营企业食品安全管理人员。
> 被取消备案卡的小摊点，经营者自处罚决定作出之日起一年内不得领取备案卡以及申请食品生产经营登记，不得从事食品生产经营管理工作、不得担任食品生产经营企业食品安全管理人员。

[第 63 条 · 处罚后的共同从业限制 · 查看 Lean 形式化](河北省食品小作坊小餐饮小摊点管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚后的共同从业限制。对登记证被吊销的小作坊和小餐饮经营者及备案卡被取消的小摊点经营者，食品生产经营管理工作和食品安全管理岗位的限制分别持续三年和一年 -/
inductive RegistrationSanction where
  | certificateRevoked | filingCardCanceled

def managementBar (sanction : RegistrationSanction) (completedYears : Nat) : Bool :=
  match sanction with
  | .certificateRevoked => decide (completedYears < 3)
  | .filingCardCanceled => decide (completedYears < 1)

theorem firstYearDistinguishesSanctions :
    managementBar .certificateRevoked 1 = true ∧
    managementBar .filingCardCanceled 1 = false := by decide

example : managementBar .filingCardCanceled 0 = true := by decide
example : managementBar .certificateRevoked 3 = false := by decide
```

</details>

### [河北省食盐加碘消除碘缺乏危害监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第二十一条　碘盐批发企业、碘盐零售单位和个人，在缺碘地区批发、零售非碘盐或者不合格碘盐的，由县级以上供销合作社没收其经营的全部盐产品和违法所得，可以并处该盐产品价值三倍以下的罚款。

[第 21 条 · 行政处罚 · 查看 Lean 形式化](河北省食盐加碘消除碘缺乏危害监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚。对缺碘地区符合规定的销售违法行为，县级以上供销合作社没收全部经营盐产品和违法所得，可并处不超过盐产品价值三倍的罚款。 -/
def saltConfiscation (eligibleSeller iodineDeficientRegion wholesaleOrRetail unlawfulSalt countyOrAboveCooperative : Bool) : Bool :=
  eligibleSeller && iodineDeficientRegion && wholesaleOrRetail && unlawfulSalt && countyOrAboveCooperative

def saltFineAllowed (confiscationApplies : Bool) (fine saltValue : Nat) : Prop :=
  confiscationApplies = true ∧ fine ≤ 3 * saltValue

theorem fine_le_triple_salt_value (applies : Bool) (fine value : Nat)
    (h : saltFineAllowed applies fine value) : fine ≤ 3 * value :=
  h.2

example : saltFineAllowed (saltConfiscation true true true true true) 300 100 := by
  unfold saltFineAllowed saltConfiscation
  decide
example : ¬ saltFineAllowed (saltConfiscation true true true true true) 301 100 := by
  unfold saltFineAllowed saltConfiscation
  decide
example : ¬ saltFineAllowed (saltConfiscation true false true true true) 100 100 := by
  unfold saltFineAllowed saltConfiscation
  decide
```

</details>

> 第二十四条　当事人对依照本条例作出的行政处罚决定不服的，可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定申请复议或者提起行政诉讼。逾期不申请复议、不起诉又不履行处罚决定的，由作出处罚的机关申请人民法院强制执行。

[第 24 条 · 行政救济和执行 · 查看 Lean 形式化](河北省食盐加碘消除碘缺乏危害监督管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政救济和执行。条例项下处罚逾期未申请复议、未起诉且未履行的，由作出处罚的机关申请法院强制执行。 -/
def saltEnforcementApplies (underRegulation deadlinePassed reviewFiled suitFiled complied : Bool) : Bool :=
  underRegulation && deadlinePassed && !reviewFiled && !suitFiled && !complied

theorem review_or_suit_blocks_salt_enforcement (reviewFiled suitFiled : Bool)
    (h : reviewFiled || suitFiled) :
    saltEnforcementApplies true true reviewFiled suitFiled false = false := by
  cases reviewFiled <;> cases suitFiled <;> simp_all [saltEnforcementApplies]

example : saltEnforcementApplies true true false false false = true := by decide
example : saltEnforcementApplies true true false true false = false := by decide
```

</details>

### [河北省餐饮服务从业人员佩戴口罩规定](https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0)

索引公布日 2022-05-27，施行日 2022-05-27。

> 第二条　县级以上人民政府市场监督管理部门负责本规定的监督检查和执法工作。
> 县级以上人民政府卫生健康主管部门负责对餐饮服务从业人员佩戴口罩的宣传引导以及卫生健康防疫知识的科普工作。
> 县级以上人民政府商务主管部门按照职责指导行业协会共同做好餐饮服务从业人员佩戴口罩相关工作。
> 县级以上人民政府其他有关部门按照职责分工做好相关工作。

[第 2 条 · 第二条第一款、第三款 · 查看 Lean 形式化](河北省餐饮服务从业人员佩戴口罩规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第一款、第三款。县级以上人民政府市场监督管理部门负责监督检查和执法；商务主管部门按职责指导行业协会做好相关工作。 -/
inductive CateringOffice where
  | marketRegulation
  | commerce
  | other
  deriving DecidableEq

inductive CateringAdministrativeTask where
  | supervisionAndInspection
  | enforcement
  | guideIndustryAssociation
  deriving DecidableEq

def cateringAdministrativeAssignment (countyLevelOrAbove withinCommerceRemit : Bool)
    (office : CateringOffice) (task : CateringAdministrativeTask) : Bool :=
  countyLevelOrAbove && (match office, task with
    | .marketRegulation, .supervisionAndInspection
    | .marketRegulation, .enforcement => true
    | .commerce, .guideIndustryAssociation => withinCommerceRemit
    | _, _ => false)

theorem marketDepartmentInspectionAndEnforcement (withinCommerceRemit : Bool) :
    cateringAdministrativeAssignment true withinCommerceRemit .marketRegulation
      .supervisionAndInspection = true ∧
    cateringAdministrativeAssignment true withinCommerceRemit .marketRegulation
      .enforcement = true := ⟨rfl, rfl⟩

example : cateringAdministrativeAssignment true true .commerce .guideIndustryAssociation =
    true := rfl

example : cateringAdministrativeAssignment true false .commerce .guideIndustryAssociation =
    false := rfl

example : cateringAdministrativeAssignment false true .marketRegulation .enforcement =
    false := rfl
```

</details>

> 第八条　疫情期间，餐饮服务从业人员在工作期间应当按照国家和本省疫情防控要求佩戴口罩，未佩戴口罩或者未规范佩戴的，按照有关法律规定予以处罚。

[第 8 条 · 第八条处罚转致 · 查看 Lean 形式化](河北省餐饮服务从业人员佩戴口罩规定.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条处罚转致。将是否依法定标准认定为未佩戴或未规范佩戴作为外部前提；疫情期间且在工作期间出现任一情形时，按有关法律规定处罚。 -/
def cateringPenaltyReferral (duringEpidemic duringWork noMaskFound improperMaskFound : Bool) :
    Bool :=
  duringEpidemic && duringWork && (noMaskFound || improperMaskFound)

theorem eitherFindingTriggersCateringPenaltyReferral :
    cateringPenaltyReferral true true true false = true ∧
    cateringPenaltyReferral true true false true = true := ⟨rfl, rfl⟩

example : cateringPenaltyReferral true true true true = true := rfl
example : cateringPenaltyReferral true true false false = false := rfl
example : cateringPenaltyReferral false true true false = false := rfl
example : cateringPenaltyReferral true false false true = false := rfl
```

</details>

### [河北雄安新区条例](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155)

索引公布日 2021-07-29，施行日 2021-09-01。

> 第三十四条　雄安新区应当完善国有企业资产管理体制，建立以管资本为主的国有资产监管机制，健全法人治理结构和市场化经营机制。
> 除涉及国民经济命脉或者承担重大专项任务外，积极稳妥发展混合所有制经济。

[第 34 条 · 第二款混合所有制经济 · 查看 Lean 形式化](河北雄安新区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款混合所有制经济。条款所列两项例外任一成立时不落入本款积极稳妥发展的一般范围 -/
def fallsUnderMixedOwnershipPromotion (economicLifeline majorSpecialTask : Bool) : Bool :=
  !economicLifeline && !majorSpecialTask

theorem economicLifelineExcluded (majorSpecialTask : Bool) :
    fallsUnderMixedOwnershipPromotion true majorSpecialTask = false := by
  rfl

example : fallsUnderMixedOwnershipPromotion false false = true := by decide
example : fallsUnderMixedOwnershipPromotion false true = false := by decide
```

</details>

> 第四十条　雄安新区应当实行外商投资准入前国民待遇加负面清单管理制度，对负面清单以外的事项实行内外资统一管理。

[第 40 条 · 负面清单以外事项 · 查看 Lean 形式化](河北雄安新区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负面清单以外事项。负面清单以外的投资事项适用内外资统一管理 -/
inductive InvestmentListStatus where
  | listed
  | outside
  | unknown

def appliesOutsideListRule : InvestmentListStatus → Bool
  | .outside => true
  | _ => false

theorem outsideListReceivesUnifiedManagement (status : InvestmentListStatus)
    (outsideList : status = .outside) : appliesOutsideListRule status = true := by
  cases outsideList
  rfl

example : appliesOutsideListRule .outside = true := by decide
example : appliesOutsideListRule .listed = false := by decide
```

</details>

### [河北雄安新区轨道快线运营安全条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa)

索引公布日 2026-05-28，施行日 2026-07-01。

> 第十三条　轨道快线路堤坡脚、路堑坡顶或者桥梁外侧起向外各二百米范围内禁止新开采地下水，现有取水井由当地人民政府妥善处置。

[第 13 条 · 第一句新开采地下水的禁止范围 · 查看 Lean 形式化](河北雄安新区轨道快线运营安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句新开采地下水的禁止范围。自所列法定基准向外二百米范围内，禁止新开采地下水。 -/
def newExtractionBar (fromListedBaseline newExtraction : Bool) (meters : Nat) : Bool :=
  fromListedBaseline && newExtraction && decide (meters ≤ 200)

theorem newExtractionBarRequiresNewWork (baseline : Bool) (meters : Nat) :
    newExtractionBar baseline false meters = false := by
  simp [newExtractionBar]

example : newExtractionBar true true 200 = true := by decide
example : newExtractionBar true true 201 = false := by decide
```

</details>

> 第二十一条　运营单位应当对轨道快线从业人员进行运营安全教育和培训，保证其具备必要的运营安全知识，熟悉安全生产管理制度和操作规程，掌握和运用本岗位安全操作及应急处置技能。
> 轨道快线列车驾驶、行车调度、行车值班、信号、通信、车辆检修等重点岗位的工作人员应当具备与岗位相适应的能力条件。
> 列车驾驶员除符合前款条件外，还应当按照国家有关规定取得相应职业准入资格。

[第 21 条 · 第二、三款列车驾驶员职业准入 · 查看 Lean 形式化](河北雄安新区轨道快线运营安全条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款列车驾驶员职业准入。驾驶员应当同时具备岗位相适应的能力条件及相应职业准入资格。 -/
def driverEntryRequirements (roleAbility qualification : Bool) : Bool :=
  roleAbility && qualification

theorem driverRequiresQualification (ability : Bool) :
    driverEntryRequirements ability false = false := by
  simp [driverEntryRequirements]

example : driverEntryRequirements true true = true := by decide
example : driverEntryRequirements true false = false := by decide
```

</details>

### [白洋淀生态环境治理和保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5)

索引公布日 2021-02-22，施行日 2021-04-01。

> 第九十条　违反本条例规定，企业事业单位和其他生产经营者违法排放污染物，受到罚款处罚，被责令改正的，依法作出处罚决定的行政机关应当组织复查，发现其继续违法排放污染物或者拒绝、阻挠复查的，依照《中华人民共和国环境保护法》的规定按日连续处罚。

[第 90 条 · 违法排污复查 · 查看 Lean 形式化](白洋淀生态环境治理和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法排污复查。受罚款处罚且被责令改正的违法排污应组织复查；发现继续违法排污或拒绝、阻挠复查时进入依法按日连续处罚的规则 -/
def reviewRequired (unlawfulDischarge fined orderedToCorrect : Bool) : Bool :=
  unlawfulDischarge && fined && orderedToCorrect

def dailyPenaltyRuleApplies (unlawfulDischarge fined orderedToCorrect
    continuedUnlawfulDischarge refusedReview obstructedReview : Bool) : Bool :=
  reviewRequired unlawfulDischarge fined orderedToCorrect &&
    (continuedUnlawfulDischarge || refusedReview || obstructedReview)

theorem refusalTriggersDailyPenaltyRule :
    dailyPenaltyRuleApplies true true true false true false = true := by decide

example : dailyPenaltyRuleApplies true true true false false true = true := by decide
example : dailyPenaltyRuleApplies true true false true false false = false := by decide
example : dailyPenaltyRuleApplies true true true false false false = false := by decide
```

</details>

> 第九十八条　违反本条例规定，造成环境污染或者生态破坏的，应当依法承担生态环境损害赔偿和修复责任。造成环境污染、生态破坏的单位和个人，需要承担行政责任或者刑事责任的，不影响其依法承担生态环境损害赔偿责任。
> 因环境污染、生态破坏受到损害的单位和个人，有权依法要求侵权人承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事侵权责任。

[第 98 条 · 生态环境损害赔偿与修复 · 查看 Lean 形式化](白洋淀生态环境治理和保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境损害赔偿与修复。违反条例并造成污染或生态破坏的依法承担赔偿和修复责任，行政或刑事责任不排除生态环境损害赔偿 -/
def compensationRuleApplies (violatedRegulation pollution ecologicalDamage
    _administrativeLiability _criminalLiability : Bool) : Bool :=
  violatedRegulation && (pollution || ecologicalDamage)

theorem otherLiabilityDoesNotDisplaceCompensation
    (violatedRegulation pollution ecologicalDamage administrativeLiability criminalLiability : Bool) :
    compensationRuleApplies violatedRegulation pollution ecologicalDamage
      administrativeLiability criminalLiability =
    compensationRuleApplies violatedRegulation pollution ecologicalDamage false false := by
  rfl

example : compensationRuleApplies true false true true true = true := by decide
example : compensationRuleApplies true false false true false = false := by decide
example : compensationRuleApplies false true false false true = false := by decide
```

</details>

### [衡水湖保护和治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第十四条　衡水市、自然保护区内县级人民政府应当根据衡水湖环境承载能力、生态服务功能，对自然保护区内村庄进行环境治理和生态修复。

[第 14 条 · 保护区内村庄治理 · 查看 Lean 形式化](衡水湖保护和治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区内村庄治理。衡水市和自然保护区内县级政府应按环境承载能力和生态服务功能实施环境治理与生态修复 -/
def villageGovernanceMet (responsibleGovernment villageInReserve capacityConsidered
    serviceConsidered environmentGoverned ecologyRestored : Bool) : Bool :=
  !(responsibleGovernment && villageInReserve) ||
    (capacityConsidered && serviceConsidered && environmentGoverned && ecologyRestored)

theorem villageGovernanceRequiresAllElements
    (capacity service governance restoration : Bool)
    (met : villageGovernanceMet true true capacity service governance restoration = true) :
    capacity = true ∧ service = true ∧ governance = true ∧ restoration = true := by
  simpa [villageGovernanceMet, Bool.and_eq_true, and_assoc] using met

example : villageGovernanceMet true true true true true true = true := by decide
example : villageGovernanceMet true true true true true false = false := by decide
```

</details>

> 第五十九条　违反本条例规定，破坏自然保护区鸟类等野生动物栖息地的，由县级以上人民政府有关部门责令停止破坏行为，限期恢复原状。破坏国家或者地方重点保护野生动物主要栖息地的，并处恢复原状所需费用三倍以下的罚款；破坏非国家或者地方重点保护野生动物主要栖息地的，并处恢复原状所需费用二倍以下的罚款。

[第 59 条 · 破坏保护区野生动物栖息地的行政处置 · 查看 Lean 形式化](衡水湖保护和治理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏保护区野生动物栖息地的行政处置。破坏保护区野生动物栖息地，应责令停止并限期恢复；破坏主要栖息地还应受罚，重点保护野生动物适用费用三倍上限，其他野生动物适用二倍上限 -/
def habitatFineCap (primary keyProtected : Bool) (restorationCost : Nat) : Option Nat :=
  if primary then some ((if keyProtected then 3 else 2) * restorationCost) else none

def habitatEnforcement (violation primary keyProtected : Bool) (restorationCost : Nat) :
    Bool × Bool × Option Nat :=
  if violation then (true, true, habitatFineCap primary keyProtected restorationCost)
  else (false, false, none)

theorem primaryHabitatFineCap (cost : Nat) :
    habitatEnforcement true true true cost = (true, true, some (3 * cost)) ∧
    habitatEnforcement true true false cost = (true, true, some (2 * cost)) := by
  constructor <;> rfl

example : habitatEnforcement true true true 100 = (true, true, some 300) := by decide
example : habitatEnforcement true false true 100 = (true, true, none) := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [中国（河北）自由贸易试验区条例](原文/中国（河北）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 办理程度核对](条文补录2501.lean#L13) · [第 4 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [7](中国（河北）自由贸易试验区条例.lean#L11) · [第 8 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 义务](行为规范002.lean#L825) · [第 16 条 · 办理程度核对](条文补录2501.lean#L26) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 18 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 29 条 · 支持事项](条文补录1501.lean#L26) · [第 30 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L10) · [第 31 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L7) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 36 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 37 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L10) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 40 条 · 条件许可行为](条文补录901.lean#L12) · [第 41 条 · 义务](行为规范002.lean#L829) · [第 42 条 · 义务](行为规范002.lean#L833) · [第 43 条 · 各级职责](条文补录701.lean#L14) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 45 条 · 推动职责核对](条文补录2801.lean#L13) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 47 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L90) · [50](中国（河北）自由贸易试验区条例.lean#L27) · [第 51 条 · 条件许可行为](条文补录901.lean#L25) · [第 52 条 · 鼓励事项](条文补录1501.lean#L40) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 54 条 · 及时办理](条文补录1201.lean#L13) · [第 55 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 58 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 59 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 61 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 62 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 64 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 65 条 · 何时开始施行](条文补录001.lean#L14) |
| [塞罕坝森林草原防火条例](原文/塞罕坝森林草原防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380) | 67 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 7 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [8](塞罕坝森林草原防火条例.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 11 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L10) · [第 12 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 15 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L41) · [第 16 条 · 直接负责事项](条文补录801.lean#L11) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 20 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 22 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [23](塞罕坝森林草原防火条例.lean#L26) · [第 24 条 · 权利行使者与适用条件](条文补录27201.lean#L9) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 26 条 · 义务](行为规范002.lean#L840) · [第 27 条 · 义务](行为规范002.lean#L844) · [第 28 条 · 义务](行为规范002.lean#L848) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 30 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 31 条 · 许可、同意及未获批准的前提](条文补录36801.lean#L9) · [第 32 条 · 并列义务](条文补录401.lean#L15) · [第 33 条 · 并列行为核对](条文补录2301.lean#L12) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 36 条 · 普遍义务](条文补录701.lean#L27) · [第 37 条 · 标准规范核对](条文补录1401.lean#L13) · [第 38 条 · 并列三项任务](条文补录1101.lean#L13) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 40 条 · 组织和机构的层级门槛](条文补录36301.lean#L11) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 43 条 · 协调关系核对](条文补录2701.lean#L12) · [第 44 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 45 条 · 层级履行核对](条文补录4701.lean#L13) · [第 46 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 47 条 · 禁止](行为规范002.lean#L852) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 49 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 50 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 51 条 · 立即办理](条文补录1201.lean#L26) · [第 52 条 · 立即办理](条文补录1201.lean#L39) · [第 53 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 54 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 56 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 57 条 · 罚款区间](条文补录001.lean#L27) · [第 58 条 · 罚款区间](条文补录001.lean#L42) · [第 59 条 · 责令事项核对](条文补录2601.lean#L12) · [第 60 条 · 罚款区间](条文补录001.lean#L59) · [第 61 条 · 罚款区间](条文补录001.lean#L72) · [第 62 条 · 罚款区间](条文补录001.lean#L85) · [第 63 条 · 罚款区间](条文补录001.lean#L99) · [第 64 条 · 罚款区间](条文补录001.lean#L112) · [第 65 条 · 罚款区间](数值规则.lean#L11) · [第 66 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 67 条 · 何时开始施行](条文补录001.lean#L126) |
| [承德避暑山庄及周围寺庙保护管理条例](原文/承德避暑山庄及周围寺庙保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 结合关系核对](条文补录2701.lean#L25) · [第 4 条 · 条件义务](条文补录401.lean#L28) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 6 条 · 义务](行为规范002.lean#L859) · [第 7 条 · 义务](行为规范002.lean#L863) · [第 8 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 义务](行为规范002.lean#L867) · [第 13 条 · 义务](行为规范002.lean#L871) · [14](承德避暑山庄及周围寺庙保护管理条例.lean#L11) · [第 15 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 办理管理主体](条文补录2201.lean#L12) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [第 20 条 · 义务](行为规范002.lean#L875) · [第 21 条 · 义务](行为规范002.lean#L879) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L155) · [23](承德避暑山庄及周围寺庙保护管理条例.lean#L34) · [第 24 条 · 义务](行为规范002.lean#L883) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 26 条 · 禁止行为](条文补录001.lean#L139) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 29 条 · 任一情形](条文补录001.lean#L162) · [第 30 条 · 同版引条前件](条文补录10201.lean#L12) · [第 31 条 · 任一情形](条文补录001.lean#L182) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 条件许可行为](条文补录901.lean#L38) · [第 35 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 36 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 37 条 · 何时开始施行](条文补录14202.lean#L14) |
| [河北省专利条例](原文/河北省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L33) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 县级以上职责](条文补录701.lean#L40) · [第 5 条 · 层级职责核对](条文补录4701.lean#L28) · [第 6 条 · 义务](行为规范002.lean#L890) · [第 7 条 · 义务](行为规范002.lean#L894) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 义务](行为规范002.lean#L898) · [第 11 条 · 义务](行为规范002.lean#L902) · [第 12 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 13 条 · 比例下限](条文补录101.lean#L13) · [第 14 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 义务](行为规范002.lean#L906) · [20](河北省专利条例.lean#L11) · [第 21 条 · 直接负责事项](条文补录801.lean#L26) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 23 条 · 义务](行为规范002.lean#L910) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L11) · [25](河北省专利条例.lean#L33) · [第 26 条 · 工作日数余量](条文补录001.lean#L198) · [第 27 条 · 数量上限](条文补录101.lean#L32) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 30 条 · 主体许可行为](条文补录901.lean#L51) · [第 31 条 · 期限余量](数值规则.lean#L37) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 33 条 · 同一记录办理事项核对](条文补录14803.lean#L11) · [第 34 条 · 义务](行为规范002.lean#L914) · [第 35 条 · 义务](行为规范002.lean#L918) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 及时办理](条文补录1201.lean#L52) · [第 38 条 · 层级履行核对](条文补录4701.lean#L43) · [第 39 条 · 义务](行为规范002.lean#L922) · [第 40 条 · 义务](行为规范002.lean#L926) · [第 41 条 · 义务](行为规范002.lean#L930) · [第 42 条 · 义务](行为规范002.lean#L934) · [第 43 条 · 义务](行为规范002.lean#L938) · [第 44 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 45 条 · 鼓励事项](条文补录1501.lean#L82) · [第 46 条 · 义务](行为规范002.lean#L942) · [第 47 条 · 义务](行为规范002.lean#L946) · [第 48 条 · 鼓励事项](条文补录1501.lean#L96) · [第 49 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 50 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 51 条 · 倍数罚款](条文补录101.lean#L45) · [第 52 条 · 罚款区间](条文补录001.lean#L212) · [第 53 条 · 罚款区间](条文补录001.lean#L225) · [第 54 条 · 倍数罚款](条文补录101.lean#L59) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 56 条 · 何时开始施行](条文补录14202.lean#L28) |
| [河北省中医药条例](原文/河北省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06) | 49 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 4 条 · 义务](行为规范002.lean#L953) · [5](河北省中医药条例.lean#L11) · [第 6 条 · 义务](行为规范002.lean#L957) · [7](河北省中医药条例.lean#L38) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 义务](行为规范002.lean#L961) · [第 10 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 12 条 · 义务](行为规范002.lean#L965) · [第 13 条 · 义务](行为规范002.lean#L969) · [第 14 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 15 条 · 义务](行为规范002.lean#L973) · [第 16 条 · 义务](行为规范002.lean#L977) · [第 17 条 · 义务](行为规范002.lean#L981) · [第 18 条 · 义务](行为规范002.lean#L985) · [第 19 条 · 义务](行为规范002.lean#L989) · [第 20 条 · 义务](行为规范002.lean#L993) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 22 条 · 分句条件义务](条文补录601.lean#L14) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 26 条 · 河北中药制剂管理的患者委托排除项](条文补录46101.lean#L7) · [第 27 条 · 义务](行为规范002.lean#L997) · [第 28 条 · 义务](行为规范002.lean#L1001) · [第 29 条 · 义务](行为规范002.lean#L1005) · [第 30 条 · 义务](行为规范002.lean#L1009) · [第 31 条 · 义务](行为规范002.lean#L1013) · [第 32 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 33 条 · 义务](行为规范002.lean#L1017) · [第 34 条 · 义务](行为规范002.lean#L1021) · [第 35 条 · 义务](行为规范002.lean#L1025) · [第 36 条 · 义务](行为规范002.lean#L1029) · [第 37 条 · 义务](行为规范002.lean#L1033) · [第 38 条 · 义务](行为规范002.lean#L1037) · [第 39 条 · 义务](行为规范002.lean#L1041) · [第 40 条 · 任一情形](条文补录001.lean#L239) · [第 41 条 · 义务](行为规范002.lean#L1045) · [第 42 条 · 义务](行为规范002.lean#L1049) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 45 条 · 罚款区间](条文补录001.lean#L257) · [第 46 条 · 罚款区间](条文补录001.lean#L271) · [第 47 条 · 罚款区间](数值规则.lean#L50) · [第 48 条 · 罚款区间](条文补录001.lean#L288) · [第 49 条 · 何时开始施行](条文补录14401.lean#L14) |
| [河北省中小企业促进条例](原文/河北省中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 4 条 · 县级以上职责](条文补录701.lean#L53) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 义务](行为规范001.lean#L20) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L28) · [第 12 条 · 县级以上职责](条文补录701.lean#L66) · [13](河北省中小企业促进条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L32) · [第 15 条 · 可选办理方式](条文补录3101.lean#L26) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 17 条 · 可选办理方式](条文补录3101.lean#L40) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 县级以上职责](条文补录701.lean#L79) · [第 20 条 · 义务](行为规范001.lean#L36) · [第 21 条 · 制定文件](条文补录1601.lean#L168) · [第 22 条 · 义务](行为规范001.lean#L40) · [第 23 条 · 义务](行为规范001.lean#L44) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 26 条 · 义务](行为规范001.lean#L48) · [第 27 条 · 义务](行为规范001.lean#L52) · [第 28 条 · 义务](行为规范001.lean#L56) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L125) · [第 30 条 · 义务](行为规范001.lean#L60) · [第 31 条 · 义务](行为规范001.lean#L64) · [第 32 条 · 义务](行为规范001.lean#L68) · [第 33 条 · 义务](行为规范001.lean#L72) · [第 34 条 · 义务](行为规范001.lean#L76) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 36 条 · 办理程度核对](条文补录2501.lean#L65) · [第 37 条 · 义务](行为规范001.lean#L80) · [第 38 条 · 义务](行为规范001.lean#L84) · [第 39 条 · 比例下限](条文补录101.lean#L73) · [第 40 条 · 义务](行为规范001.lean#L88) · [第 41 条 · 义务](行为规范001.lean#L92) · [第 42 条 · 义务](行为规范001.lean#L96) · [第 43 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 44 条 · 义务](行为规范001.lean#L100) · [第 45 条 · 义务](行为规范001.lean#L104) · [第 46 条 · 义务](行为规范001.lean#L108) · [第 47 条 · 义务](行为规范001.lean#L112) · [第 48 条 · 义务](行为规范001.lean#L116) · [第 49 条 · 义务](行为规范001.lean#L120) · [第 50 条 · 义务](行为规范001.lean#L124) · [第 51 条 · 支持事项](条文补录1501.lean#L110) · [第 52 条 · 义务](行为规范001.lean#L128) · [第 53 条 · 义务](行为规范001.lean#L132) · [第 54 条 · 义务](行为规范001.lean#L136) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 56 条 · 义务与禁止](条文补录601.lean#L40) · [第 57 条 · 主体权利行使](条文补录901.lean#L64) · [58](河北省中小企业促进条例.lean#L36) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 60 条 · 分句条件义务](条文补录601.lean#L53) · [第 61 条 · 义务](行为规范001.lean#L140) · [第 62 条 · 义务](行为规范001.lean#L144) · [第 63 条 · 义务](行为规范001.lean#L148) · [第 64 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 65 条 · 何时开始施行](条文补录14202.lean#L42) |
| [河北省乡村振兴促进条例](原文/河北省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef) | 96 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 5 条 · 义务](行为规范001.lean#L155) · [第 6 条 · 各级职责](条文补录701.lean#L92) · [第 7 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L159) · [第 9 条 · 义务](行为规范001.lean#L163) · [第 10 条 · 义务](行为规范001.lean#L167) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L171) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L175) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 16 条 · 义务](行为规范001.lean#L179) · [第 17 条 · 义务](行为规范001.lean#L183) · [第 18 条 · 义务](行为规范001.lean#L187) · [第 19 条 · 义务](行为规范001.lean#L191) · [第 20 条 · 并列六项任务](条文补录1101.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L195) · [第 22 条 · 义务](行为规范001.lean#L199) · [第 23 条 · 义务](行为规范001.lean#L203) · [24](河北省乡村振兴促进条例.lean#L11) · [25](河北省乡村振兴促进条例.lean#L40) · [第 26 条 · 加强工作](条文补录1701.lean#L12) · [第 27 条 · 各级职责](条文补录701.lean#L105) · [第 28 条 · 义务](行为规范001.lean#L207) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 30 条 · 县级以上职责](条文补录701.lean#L118) · [第 31 条 · 义务](行为规范001.lean#L211) · [第 32 条 · 县级以上职责](条文补录701.lean#L131) · [第 33 条 · 义务](行为规范001.lean#L215) · [第 34 条 · 义务](行为规范001.lean#L219) · [第 35 条 · 办理程度核对](条文补录2501.lean#L78) · [第 36 条 · 各级职责](条文补录701.lean#L144) · [第 37 条 · 义务](行为规范001.lean#L223) · [第 38 条 · 义务](行为规范001.lean#L227) · [第 39 条 · 义务](行为规范001.lean#L231) · [第 40 条 · 义务](行为规范001.lean#L235) · [第 41 条 · 义务](行为规范001.lean#L239) · [第 42 条 · 义务](行为规范001.lean#L243) · [第 43 条 · 义务](行为规范001.lean#L247) · [第 44 条 · 义务](行为规范001.lean#L251) · [第 45 条 · 各级职责](条文补录701.lean#L157) · [第 46 条 · 义务](行为规范001.lean#L255) · [第 47 条 · 义务](行为规范001.lean#L259) · [第 48 条 · 义务](行为规范001.lean#L263) · [第 49 条 · 县级以上职责](条文补录701.lean#L170) · [第 50 条 · 义务](行为规范001.lean#L267) · [第 51 条 · 义务](行为规范001.lean#L271) · [第 52 条 · 并列六项任务](条文补录1101.lean#L39) · [第 53 条 · 义务](行为规范001.lean#L275) · [第 54 条 · 开展活动](条文补录1701.lean#L25) · [第 55 条 · 各级职责](条文补录701.lean#L183) · [第 56 条 · 并列行为核对](条文补录2301.lean#L26) · [第 57 条 · 支持事项](条文补录1501.lean#L124) · [第 58 条 · 义务](行为规范001.lean#L279) · [第 59 条 · 义务](行为规范001.lean#L283) · [第 60 条 · 义务](行为规范001.lean#L287) · [第 61 条 · 义务](行为规范001.lean#L291) · [第 62 条 · 义务](行为规范001.lean#L295) · [第 63 条 · 义务](行为规范001.lean#L299) · [第 64 条 · 义务](行为规范001.lean#L303) · [第 65 条 · 义务](行为规范001.lean#L307) · [第 66 条 · 义务](行为规范001.lean#L311) · [第 67 条 · 县级以上职责](条文补录701.lean#L196) · [第 68 条 · 义务](行为规范001.lean#L315) · [第 69 条 · 义务](行为规范001.lean#L319) · [第 70 条 · 义务](行为规范001.lean#L323) · [第 71 条 · 县级以上职责](条文补录701.lean#L209) · [第 72 条 · 义务](行为规范001.lean#L327) · [第 73 条 · 义务](行为规范001.lean#L331) · [第 74 条 · 义务](行为规范001.lean#L335) · [第 75 条 · 义务](行为规范001.lean#L339) · [第 76 条 · 义务](行为规范001.lean#L343) · [第 77 条 · 义务](行为规范001.lean#L347) · [第 78 条 · 义务](行为规范001.lean#L351) · [第 79 条 · 义务](行为规范001.lean#L355) · [第 80 条 · 义务](行为规范001.lean#L359) · [第 81 条 · 义务](行为规范001.lean#L363) · [第 82 条 · 县级以上职责](条文补录701.lean#L222) · [第 83 条 · 义务](行为规范001.lean#L367) · [第 84 条 · 义务](行为规范001.lean#L371) · [第 85 条 · 明示途径核对](条文补录2701.lean#L51) · [第 86 条 · 县级以上职责](条文补录701.lean#L235) · [第 87 条 · 义务](行为规范001.lean#L375) · [第 88 条 · 义务](行为规范001.lean#L379) · [第 89 条 · 义务](行为规范001.lean#L383) · [第 90 条 · 义务](行为规范001.lean#L387) · [第 91 条 · 县级以上职责](条文补录701.lean#L248) · [第 92 条 · 并列义务](条文补录401.lean#L54) · [第 93 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 94 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 95 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 96 条 · 何时开始施行](条文补录14202.lean#L56) |
| [河北省乡村环境保护和治理条例](原文/河北省乡村环境保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范003.lean#L12) · [第 6 条 · 义务](行为规范003.lean#L16) · [第 7 条 · 义务](行为规范003.lean#L20) · [第 8 条 · 义务履行逐份记录核对](条文补录14827.lean#L12) · [第 9 条 · 协调关系核对](条文补录2701.lean#L64) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 11 条 · 县级以上职责](条文补录701.lean#L261) · [第 12 条 · 义务](行为规范003.lean#L24) · [第 13 条 · 公示公开要求](条文补录2401.lean#L11) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 15 条 · 义务](行为规范003.lean#L28) · [第 16 条 · 义务](行为规范003.lean#L32) · [第 17 条 · 义务](行为规范003.lean#L36) · [第 18 条 · 义务](行为规范003.lean#L40) · [第 19 条 · 义务](行为规范003.lean#L44) · [第 20 条 · 义务](行为规范003.lean#L48) · [21](河北省乡村环境保护和治理条例.lean#L11) · [第 22 条 · 义务](行为规范003.lean#L52) · [第 23 条 · 义务](行为规范003.lean#L56) · [第 24 条 · 义务](行为规范003.lean#L60) · [第 25 条 · 禁止行为](条文补录001.lean#L302) · [第 26 条 · 义务](行为规范003.lean#L64) · [第 27 条 · 并列行为核对](条文补录2301.lean#L40) · [第 28 条 · 义务](行为规范003.lean#L68) · [第 29 条 · 并列两项任务](条文补录1101.lean#L52) · [第 30 条 · 禁止行为](条文补录001.lean#L319) · [第 31 条 · 义务](行为规范003.lean#L72) · [第 32 条 · 义务](行为规范003.lean#L76) · [第 33 条 · 禁止行为](条文补录001.lean#L337) · [第 34 条 · 义务](行为规范003.lean#L80) · [第 35 条 · 义务](行为规范003.lean#L84) · [第 36 条 · 推进职责核对](条文补录2801.lean#L91) · [第 37 条 · 禁止行为](条文补录001.lean#L356) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L39) · [39](河北省乡村环境保护和治理条例.lean#L28) · [第 40 条 · 罚款区间](数值规则.lean#L63) · [第 41 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L373) · [第 43 条 · 何时开始施行](条文补录14202.lean#L70) |
| [河北省乡镇人民代表大会条例](原文/河北省乡镇人民代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 4 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 5 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 6 条 · 比例下限](条文补录101.lean#L88) · [第 7 条 · 数量下限](条文补录101.lean#L104) · [第 8 条 · 过半数](条文补录101.lean#L115) · [第 9 条 · 清单职权适用](条文补录2001.lean#L13) · [第 10 条 · 所列节点之前的承办核对](条文补录10601.lean#L12) · [11](河北省乡镇人民代表大会条例.lean#L11) · [第 12 条 · 决定审批主体](条文补录2201.lean#L25) · [第 13 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 数量上限](条文补录101.lean#L129) · [第 16 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 18 条 · 向特定机关报告或申请](条文补录29201.lean#L26) · [第 19 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 20 条 · 清单职责适用](条文补录2001.lean#L27) · [第 21 条 · 清单职责适用](条文补录2001.lean#L41) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 24 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 25 条 · 委员会的设立记录](条文补录12001.lean#L12) · [26](河北省乡镇人民代表大会条例.lean#L38) · [第 27 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 28 条 · 明示任期相同时段核对](条文补录21801.lean#L8) · [第 29 条 · 义务](行为规范001.lean#L394) · [第 30 条 · 特定发言或表决不受追究](条文补录23201.lean#L29) · [第 31 条 · 立即办理](条文补录1201.lean#L65) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 34 条 · 义务](行为规范001.lean#L398) · [第 35 条 · 过半数](条文补录101.lean#L141) · [第 36 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 何时开始施行](条文补录14202.lean#L84) |
| [河北省人力资源市场条例](原文/河北省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L65) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范003.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范003.lean#L95) · [第 7 条 · 义务](行为规范003.lean#L99) · [第 8 条 · 义务](行为规范003.lean#L103) · [第 9 条 · 义务](行为规范003.lean#L107) · [第 10 条 · 义务](行为规范003.lean#L111) · [第 11 条 · 义务](行为规范003.lean#L115) · [第 12 条 · 义务](行为规范003.lean#L119) · [第 13 条 · 义务](行为规范003.lean#L123) · [第 14 条 · 义务](行为规范003.lean#L127) · [15](河北省人力资源市场条例.lean#L11) · [第 16 条 · 条件许可行为](条文补录901.lean#L77) · [第 17 条 · 义务](行为规范003.lean#L131) · [第 18 条 · 义务](行为规范003.lean#L135) · [第 19 条 · 义务](行为规范003.lean#L139) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 22 条 · 义务](行为规范003.lean#L143) · [第 23 条 · 义务](行为规范003.lean#L147) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 25 条 · 义务](行为规范003.lean#L151) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 27 条 · 日数余量](条文补录001.lean#L386) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 29 条 · 期限余量](数值规则.lean#L76) · [第 30 条 · 日数余量](条文补录001.lean#L406) · [第 31 条 · 义务](行为规范003.lean#L155) · [第 32 条 · 明示途径核对](条文补录2701.lean#L77) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 35 条 · 如实提供](条文补录1201.lean#L78) · [第 36 条 · 义务与禁止](条文补录601.lean#L79) · [第 37 条 · 规定要求核对](条文补录1401.lean#L52) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 39 条 · 规定要求核对](条文补录1401.lean#L65) · [第 40 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 41 条 · 义务](行为规范003.lean#L159) · [第 42 条 · 条件下的两项禁止](条文补录601.lean#L92) · [43](河北省人力资源市场条例.lean#L26) · [第 44 条 · 义务](行为规范003.lean#L163) · [第 45 条 · 禁止行为](条文补录001.lean#L419) · [第 46 条 · 义务](行为规范003.lean#L167) · [第 47 条 · 义务](行为规范003.lean#L171) · [第 48 条 · 义务](行为规范003.lean#L175) · [第 49 条 · 县级以上职责](条文补录701.lean#L274) · [第 50 条 · 主体许可行为](条文补录901.lean#L90) · [第 51 条 · 义务](行为规范003.lean#L179) · [第 52 条 · 义务](行为规范003.lean#L183) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 54 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 55 条 · 任一情形](条文补录001.lean#L444) · [第 56 条 · 罚款区间](条文补录001.lean#L461) · [第 57 条 · 罚款区间](条文补录001.lean#L474) · [第 58 条 · 罚款区间](条文补录001.lean#L487) · [第 59 条 · 罚款区间](条文补录001.lean#L500) · [第 60 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 61 条 · 法律行政法规转致](条文补录1001.lean#L52) · [第 62 条 · 何时开始施行](条文补录14202.lean#L101) |
| [河北省人口与计划生育条例](原文/河北省人口与计划生育条例.md) | [法源](https://wsjk.sjz.gov.cn/columns/2a66b1ea-333e-4ca9-b085-e2e3f1533863/202111/30/68c09ee3-8f2f-4022-b4f8-a18e55d1e49e.html) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录48101.lean#L41) · [第 2 条 · 遵守执行核对](条文补录48101.lean#L70) · [第 3 条 · 各级职责](条文补录48101.lean#L97) · [第 4 条 · 县级以上职责](条文补录48101.lean#L175) · [第 5 条 · 协助职责核对](条文补录48101.lean#L278) · [第 6 条 · 所据情况和办理记录](条文补录48101.lean#L302) · [第 7 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L328) · [第 8 条 · 明列依据与办理记录核对](条文补录48101.lean#L374) · [第 9 条 · 直接负责事项](条文补录48101.lean#L399) · [第 10 条 · 协作与治理中的角色分配](条文补录48101.lean#L422) · [第 11 条 · 指定主体共同办理的核对](条文补录48101.lean#L448) · [第 12 条 · 分句条件义务](条文补录48101.lean#L478) · [第 13 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L346) · [第 14 条 · 各级职责](条文补录48101.lean#L110) · [第 15 条 · 加强工作](条文补录48101.lean#L502) · [第 16 条 · 县级以上职责](条文补录48101.lean#L188) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录48101.lean#L526) · [第 18 条 · 单项政策用词核对](条文补录48101.lean#L554) · [第 19 条 · 单类引用要求核对](条文补录48101.lean#L584) · [第 20 条 · 条件义务](条文补录48101.lean#L613) · [第 21 条 · 各级职责](条文补录48101.lean#L123) · [第 22 条 · 公开、自愿或无偿等行为限定](条文补录48101.lean#L661) · [第 23 条 · 按明文援引核对办理](条文补录48101.lean#L691) · [第 24 条 · 县级以上职责](条文补录48101.lean#L201) · [25](河北省人口与计划生育条例.lean#L16) · [第 26 条 · 县级以上职责](条文补录48101.lean#L214) · [第 27 条 · 各级职责](条文补录48101.lean#L136) · [第 28 条 · 县级以上职责](条文补录48101.lean#L227) · [第 29 条 · 条件义务](条文补录48101.lean#L626) · [第 30 条 · 县级以上职责](条文补录48101.lean#L240) · [第 31 条 · 应为事项正反记录核对](条文补录48101.lean#L740) · [第 32 条 · 许可条件与依据](条文补录48101.lean#L771) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录48101.lean#L795) · [第 34 条 · 按明文援引核对办理](条文补录48101.lean#L710) · [第 35 条 · 按引导语核对前两项的归属](条文补录48101.lean#L822) · [第 36 条 · 分项核对（继续发放条件）](条文补录48101.lean#L845) · [第 37 条 · 数量下限](条文补录48101.lean#L878) · [第 38 条 · 前件和对应事项之事实前提](条文补录48101.lean#L896) · [第 39 条 · 依规办理核对](条文补录48101.lean#L925) · [第 40 条 · 各级职责](条文补录48101.lean#L149) · [第 41 条 · 县级以上职责](条文补录48101.lean#L253) · [第 42 条 · 前件合读与履行义务](条文补录48101.lean#L949) · [第 43 条 · 正向行为及其限定核对](条文补录48101.lean#L978) · [第 44 条 · 条件义务](条文补录48101.lean#L639) · [第 45 条 · 单独分句中的禁止行为](条文补录48101.lean#L1004) · [第 46 条 · 单独分句中的禁止行为](条文补录48101.lean#L1022) · [第 47 条 · 责令改正事项核对](条文补录48101.lean#L1050) · [第 48 条 · 罚款区间](条文补录48101.lean#L1077) · [第 49 条 · 罚款区间](条文补录48101.lean#L1092) · [第 50 条 · 列举行为择一核对](条文补录48101.lean#L1116) · [第 51 条 · 条件许可行为](条文补录48101.lean#L1141) · [第 52 条 · 可选行为逐份记录核对](条文补录48101.lean#L1165) · [第 53 条 · 何时开始施行](条文补录48101.lean#L1195) |
| [河北省人民代表大会代表建议、批评和意见处理办法](原文/河北省人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 3 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L27) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 5 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 7 条 · 义务](行为规范003.lean#L190) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 10 条 · 过半数](条文补录101.lean#L154) · [第 11 条 · 阶段义务](条文补录501.lean#L28) · [第 12 条 · 义务](行为规范003.lean#L194) · [第 13 条 · 办理管理主体](条文补录2201.lean#L38) · [14](河北省人民代表大会代表建议、批评和意见处理办法.lean#L11) · [第 15 条 · 期限余量](数值规则.lean#L89) · [16](河北省人民代表大会代表建议、批评和意见处理办法.lean#L32) · [第 17 条 · 工作日数余量](条文补录001.lean#L513) · [第 18 条 · 义务](行为规范003.lean#L198) · [第 19 条 · 义务](行为规范003.lean#L202) · [第 20 条 · 义务](行为规范003.lean#L206) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 条件义务](条文补录401.lean#L67) · [第 23 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 24 条 · 义务](行为规范003.lean#L210) · [第 25 条 · 通知告知要求](条文补录2401.lean#L24) · [第 26 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 义务](行为规范003.lean#L214) · [第 28 条 · 义务](行为规范003.lean#L218) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 30 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 32 条 · 加强工作](条文补录1701.lean#L51) · [第 33 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 35 条 · 义务](行为规范003.lean#L222) · [第 36 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 39 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 40 条 · 何时开始施行](条文补录18101.lean#L14) |
| [河北省人民代表大会常务委员会人事任免办法](原文/河北省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 4 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L7) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 6 条 · 所列场合的承办核对](条文补录10601.lean#L29) · [7](河北省人民代表大会常务委员会人事任免办法.lean#L11) · [第 8 条 · 提请或提名与具体人事事项](条文补录23101.lean#L8) · [第 9 条 · 提请或提名与具体人事事项](条文补录23101.lean#L27) · [第 10 条 · 提请或提名与具体人事事项](条文补录23101.lean#L46) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [12](河北省人民代表大会常务委员会人事任免办法.lean#L32) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 主体许可行为](条文补录901.lean#L103) · [15](河北省人民代表大会常务委员会人事任免办法.lean#L60) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [17](河北省人民代表大会常务委员会人事任免办法.lean#L78) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 19 条 · 条件许可行为](条文补录901.lean#L116) · [第 20 条 · 本地机关的归属和特定职务](条文补录31401.lean#L73) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 22 条 · 决定审批主体](条文补录2201.lean#L51) · [第 23 条 · 全体过半数核对](条文补录3601.lean#L28) · [第 24 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 25 条 · 办理管理主体](条文补录2201.lean#L64) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 27 条 · 组织实施主体](条文补录2201.lean#L77) · [第 28 条 · 及时办理](条文补录1201.lean#L91) · [第 29 条 · 办理管理主体](条文补录2201.lean#L90) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 31 条 · 何时开始施行](条文补录14202.lean#L115) |
| [河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定](原文/河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08) | 25 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 5 条 · 办理程度核对](条文补录2501.lean#L104) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [8](河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L405) · [第 10 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 11 条 · 义务](行为规范001.lean#L409) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L90) · [14](河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定.lean#L27) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 18 条 · 层级履行核对](条文补录4701.lean#L58) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 并列公开核对](条文补录2301.lean#L68) · [第 21 条 · 义务](行为规范001.lean#L413) · [第 22 条 · 适用语境与行使权利](条文补录13801.lean#L62) · [第 23 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 25 条 · 何时开始施行](条文补录14202.lean#L132) |
| [河北省人民代表大会常务委员会关于加强扬尘污染防治的决定](原文/河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de) | 32 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 4 条 · 分项义务](条文补录301.lean#L82) · [5](河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.lean#L11) · [第 6 条 · 义务](行为规范003.lean#L229) · [第 7 条 · 并列四项任务](条文补录1101.lean#L65) · [第 8 条 · 并列四项任务](条文补录1101.lean#L78) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 10 条 · 并列三项任务](条文补录1101.lean#L91) · [第 11 条 · 并列行为核对](条文补录2301.lean#L82) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 并列行为核对](条文补录2301.lean#L96) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [17](河北省人民代表大会常务委员会关于加强扬尘污染防治的决定.lean#L39) · [第 18 条 · 清单义务适用](条文补录2001.lean#L69) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 20 条 · 义务](行为规范003.lean#L233) · [第 21 条 · 主体许可行为](条文补录901.lean#L129) · [第 22 条 · 义务](行为规范003.lean#L237) · [第 23 条 · 义务](行为规范003.lean#L241) · [第 24 条 · 分句条件义务](条文补录601.lean#L157) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 罚款区间](条文补录001.lean#L526) · [第 28 条 · 罚款区间](条文补录001.lean#L539) · [第 29 条 · 罚款区间](条文补录001.lean#L552) · [第 30 条 · 罚款区间](数值规则.lean#L103) · [第 31 条 · 任一情形](条文补录001.lean#L568) · [第 32 条 · 何时开始施行](条文补录14202.lean#L146) |
| [河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定](原文/河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095) | 30 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 义务](行为规范003.lean#L248) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 5 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 6 条 · 义务](行为规范003.lean#L252) · [7](河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.lean#L11) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 9 条 · 义务](行为规范003.lean#L256) · [第 10 条 · 期限余量](数值规则.lean#L116) · [11](河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定.lean#L35) · [第 12 条 · 义务](行为规范003.lean#L260) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 15 条 · 条件义务](条文补录401.lean#L106) · [第 16 条 · 义务](行为规范003.lean#L264) · [第 17 条 · 义务](行为规范003.lean#L268) · [第 18 条 · 义务](行为规范003.lean#L272) · [第 19 条 · 义务](行为规范003.lean#L276) · [第 20 条 · 义务](行为规范003.lean#L280) · [第 21 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 23 条 · 加强工作](条文补录1701.lean#L64) · [第 24 条 · 义务](行为规范003.lean#L284) · [第 25 条 · 义务](行为规范003.lean#L288) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 27 条 · 义务](行为规范003.lean#L292) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 29 条 · 制定编制主体](条文补录2201.lean#L103) · [第 30 条 · 何时开始施行](条文补录14202.lean#L160) |
| [河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定](原文/河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c) | 19 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 2 条 · 船舶大气污染规定适用界限](条文补录43301.lean#L7) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [4](河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.lean#L11) · [第 5 条 · 标准规范核对](条文补录1401.lean#L91) · [第 6 条 · 罚款区间](数值规则.lean#L131) · [第 7 条 · 罚款区间](条文补录001.lean#L584) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 并列义务](条文补录401.lean#L132) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 11 条 · 可选办理方式](条文补录3101.lean#L82) · [第 12 条 · 义务](行为规范003.lean#L299) · [13](河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定.lean#L33) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 明示途径核对](条文补录2701.lean#L103) · [第 16 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 17 条 · 法律行政法规转致](条文补录1001.lean#L91) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 19 条 · 何时开始施行](条文补录14202.lean#L177) |
| [河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定](原文/河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L104) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范003.lean#L306) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 7 条 · 义务](行为规范003.lean#L310) · [第 8 条 · 义务](行为规范003.lean#L314) · [第 9 条 · 义务](行为规范003.lean#L318) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 并列两项任务](条文补录1101.lean#L104) · [第 12 条 · 并列三项任务](条文补录1101.lean#L117) · [第 13 条 · 义务](行为规范003.lean#L322) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 16 条 · 义务](行为规范003.lean#L326) · [第 17 条 · 义务](行为规范003.lean#L330) · [第 18 条 · 义务](行为规范003.lean#L334) · [第 19 条 · 义务](行为规范003.lean#L338) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 21 条 · 义务](行为规范003.lean#L342) · [第 22 条 · 鼓励事项](条文补录1501.lean#L138) · [第 23 条 · 并列四项任务](条文补录1101.lean#L130) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 25 条 · 义务](行为规范003.lean#L346) · [第 26 条 · 县级以上职责](条文补录701.lean#L287) · [第 27 条 · 及时办理](条文补录1201.lean#L104) · [第 28 条 · 县级以上职责](条文补录701.lean#L300) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L54) · [30](河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.lean#L11) · [31](河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定.lean#L34) · [第 32 条 · 罚款区间](条文补录001.lean#L600) · [第 33 条 · 罚款区间](数值规则.lean#L146) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 37 条 · 何时开始施行](条文补录001.lean#L613) |
| [河北省人民代表大会常务委员会关于提高地方立法质量的若干规定](原文/河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 3 条 · 附件内容核对](条文补录3001.lean#L38) · [第 4 条 · 及时办理](条文补录1201.lean#L117) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 办理管理主体](条文补录2201.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L420) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [13](河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.lean#L11) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 16 条 · 并列两项任务](条文补录1101.lean#L143) · [第 17 条 · 邀请职责核对](条文补录2801.lean#L130) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 组织职责核对](条文补录2801.lean#L143) · [第 20 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [22](河北省人民代表大会常务委员会关于提高地方立法质量的若干规定.lean#L31) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 加强工作](条文补录1701.lean#L90) · [第 25 条 · 加强工作](条文补录1701.lean#L103) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 27 条 · 何时开始施行](条文补录18101.lean#L31) |
| [河北省人民代表大会常务委员会关于监督司法机关工作的规定](原文/河北省人民代表大会常务委员会关于监督司法机关工作的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 本地机关的归属和特定职务](条文补录31401.lean#L105) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 6 条 · 可选办理方式](条文补录3101.lean#L96) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L183) · [8](河北省人民代表大会常务委员会关于监督司法机关工作的规定.lean#L11) · [9](河北省人民代表大会常务委员会关于监督司法机关工作的规定.lean#L29) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 13 条 · 可选行为记录](条文补录9901.lean#L12) · [第 14 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 15 条 · 报告报送要求](条文补录2401.lean#L37) · [第 16 条 · 主体许可行为](条文补录901.lean#L142) · [第 17 条 · 并列行为核对](条文补录2301.lean#L110) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 19 条 · 期限余量](数值规则.lean#L159) · [第 20 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 22 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 24 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 25 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 27 条 · 制定编制主体](条文补录2201.lean#L129) · [第 28 条 · 何时开始施行](条文补录18101.lean#L48) |
| [河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法](原文/河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817486e57dc) | 6 | [第 1 条 · 义务](行为规范001.lean#L427) · [2](河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.lean#L11) · [3](河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法.lean#L25) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 6 条 · 计划外检查视察的审定路径](条文补录38601.lean#L7) |
| [河北省人民代表大会常务委员会组成人员守则](原文/河北省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881) | 20 | [第 1 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L29) · [第 2 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 3 条 · 义务](行为规范001.lean#L434) · [第 4 条 · 义务](行为规范001.lean#L438) · [第 5 条 · 义务](行为规范001.lean#L442) · [第 6 条 · 义务](行为规范001.lean#L446) · [第 7 条 · 义务和义务分句分别核对](条文补录14830.lean#L12) · [第 8 条 · 分工和事项分别核对](条文补录14809.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L450) · [第 10 条 · 义务](行为规范001.lean#L454) · [第 11 条 · 义务](行为规范001.lean#L458) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [13](河北省人民代表大会常务委员会组成人员守则.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L462) · [第 15 条 · 义务](行为规范001.lean#L466) · [第 16 条 · 适用语境与履行义务](条文补录14829.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L470) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [19](河北省人民代表大会常务委员会组成人员守则.lean#L28) · [第 20 条 · 何时开始施行](条文补录18101.lean#L65) |
| [河北省人民代表大会常务委员会讨论决定重大事项的规定](原文/河北省人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 8 条 · 决定审批主体](条文补录2201.lean#L142) · [第 9 条 · 明确事项核对](条文补录3001.lean#L51) · [10](河北省人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 13 条 · 公示公开要求](条文补录2401.lean#L50) · [第 14 条 · 及时办理](条文补录1201.lean#L130) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L82) · [17](河北省人民代表大会常务委员会讨论决定重大事项的规定.lean#L44) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L129) · [第 20 条 · 条件许可行为](条文补录901.lean#L155) · [第 21 条 · 何时开始施行](条文补录001.lean#L626) |
| [河北省人民代表大会常务委员会议事规则](原文/河北省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 7 条 · 过半数](条文补录101.lean#L167) · [第 8 条 · 及时办理](条文补录1201.lean#L143) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 10 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [11](河北省人民代表大会常务委员会议事规则.lean#L11) · [第 12 条 · 事前履责分支核对](条文补录3701.lean#L96) · [第 13 条 · 条件许可行为](条文补录901.lean#L168) · [第 14 条 · 条件许可行为](条文补录901.lean#L181) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 17 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L24) · [18](河北省人民代表大会常务委员会议事规则.lean#L33) · [第 19 条 · 决定审批主体](条文补录2201.lean#L155) · [第 20 条 · 决定审批主体](条文补录2201.lean#L168) · [第 21 条 · 联名路径比例下限](条文补录11001.lean#L13) · [第 22 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 25 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 26 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 27 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 28 条 · 决定审批主体](条文补录2201.lean#L181) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 32 条 · 明示办理机关与程序步骤](条文补录29201.lean#L44) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 35 条 · 阶段义务](条文补录501.lean#L54) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 37 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 38 条 · 行使条件与完整事项](条文补录2101.lean#L155) · [第 39 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 40 条 · 可选决策程序](条文补录3101.lean#L180) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 42 条 · 过半数](条文补录101.lean#L181) · [第 43 条 · 期限余量](数值规则.lean#L176) · [第 44 条 · 日数余量](条文补录001.lean#L639) · [第 45 条 · 工作日数余量](条文补录001.lean#L652) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 47 条 · 何时开始施行](条文补录14202.lean#L191) |
| [河北省人民代表大会议事规则](原文/河北省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 5 条 · 决定审批主体](条文补录2201.lean#L194) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 7 条 · 比例下限](条文补录101.lean#L195) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L199) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 12 条 · 过半数](条文补录101.lean#L208) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 15 条 · 过半数](条文补录101.lean#L223) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L216) · [第 17 条 · 分句条件义务](条文补录601.lean#L209) · [第 18 条 · 过半数](条文补录101.lean#L238) · [第 19 条 · 报告报送要求](条文补录2401.lean#L63) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 22 条 · 义务](行为规范001.lean#L477) · [第 23 条 · 条件义务](条文补录401.lean#L145) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 26 条 · 决定审批主体](条文补录2201.lean#L207) · [第 27 条 · 办理程度核对](条文补录2501.lean#L117) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 29 条 · 分句条件义务](条文补录601.lean#L222) · [第 30 条 · 并列行为核对](条文补录2301.lean#L124) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 32 条 · 及时办理](条文补录1201.lean#L156) · [第 33 条 · 数量下限](条文补录101.lean#L252) · [第 34 条 · 主体许可行为](条文补录901.lean#L194) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 37 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 38 条 · 加强工作](条文补录1701.lean#L116) · [第 39 条 · 并列行为核对](条文补录2301.lean#L138) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L169) · [第 41 条 · 及时办理](条文补录1201.lean#L169) · [第 42 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 43 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 44 条 · 数量下限](条文补录101.lean#L264) · [第 45 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 46 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 48 条 · 制定编制主体](条文补录2201.lean#L220) · [第 49 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 50 条 · 登记备案要求](条文补录2401.lean#L76) · [第 51 条 · 备案报送与收件事实](条文补录11601.lean#L30) · [第 52 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 54 条 · 通知告知要求](条文补录2401.lean#L89) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [57](河北省人民代表大会议事规则.lean#L11) · [第 58 条 · 主体许可行为](条文补录901.lean#L207) · [第 59 条 · 条件义务](条文补录401.lean#L158) · [第 60 条 · 报告报送要求](条文补录2401.lean#L102) · [第 61 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [62](河北省人民代表大会议事规则.lean#L38) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 64 条 · 过半数](条文补录101.lean#L278) · [第 65 条 · 投票表决方式与适用事项](条文补录23101.lean#L65) · [第 66 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 67 条 · 公告发布主体](条文补录2201.lean#L233) · [第 68 条 · 及时办理](条文补录1201.lean#L182) · [第 69 条 · 办理管理主体](条文补录2201.lean#L246) · [第 70 条 · 何时开始施行](条文补录14202.lean#L208) |
| [河北省人民防空工程维护与使用管理条例](原文/河北省人民防空工程维护与使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611) | 27 | [第 1 条 · 所引规范类别与依据范围](条文补录32005.lean#L9) · [第 2 条 · 条文明列的对象与对应事项](条文补录46401.lean#L7) · [第 3 条 · 地域和事项](条文补录301.lean#L120) · [第 4 条 · 列举的两种以上主体身份](条文补录32001.lean#L8) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [7](河北省人民防空工程维护与使用管理条例.lean#L11) · [第 8 条 · 义务](行为规范003.lean#L353) · [第 9 条 · 期限余量](数值规则.lean#L189) · [第 10 条 · 清单义务适用](条文补录2001.lean#L83) · [第 11 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 地方分句所列主体与事项类别](条文补录32007.lean#L8) · [第 14 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L25) · [第 15 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L41) · [第 16 条 · 县级以上地方机关的种类和层级](条文补录32008.lean#L9) · [第 17 条 · 分句条件义务](条文补录601.lean#L235) · [第 18 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [第 19 条 · 义务](行为规范003.lean#L357) · [第 20 条 · 阶段义务](条文补录501.lean#L67) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [22](河北省人民防空工程维护与使用管理条例.lean#L46) · [第 23 条 · 单位和所属人员的关联身份](条文补录32002.lean#L8) · [第 24 条 · 罚款上限](条文补录101.lean#L293) · [第 25 条 · 地方分句中的行为和依据核对](条文补录32009.lean#L9) · [第 26 条 · 明示责任条件和处理类别](条文补录32301.lean#L8) · [第 27 条 · 何时开始施行](条文补录14202.lean#L225) |
| [河北省价格监督检查条例](原文/河北省价格监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0) | 29 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 义务](行为规范003.lean#L364) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [6](河北省价格监督检查条例.lean#L11) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 办理程度核对](条文补录2501.lean#L130) · [第 9 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 10 条 · 禁止行为](条文补录001.lean#L665) · [第 11 条 · 禁止行为](条文补录001.lean#L686) · [第 12 条 · 禁止行为](条文补录001.lean#L710) · [第 13 条 · 禁止行为](条文补录001.lean#L729) · [第 14 条 · 并列两项任务](条文补录1101.lean#L156) · [第 15 条 · 义务](行为规范003.lean#L368) · [第 16 条 · 义务](行为规范003.lean#L372) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L246) · [第 18 条 · 逐项职权核对](条文补录4301.lean#L76) · [19](河北省价格监督检查条例.lean#L44) · [第 20 条 · 任一情形](条文补录001.lean#L750) · [第 21 条 · 数量下限](条文补录101.lean#L310) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 23 条 · 适用语境与行使权利](条文补录13801.lean#L96) · [第 24 条 · 阶段义务](条文补录501.lean#L80) · [第 25 条 · 罚款区间](数值规则.lean#L203) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 何时开始施行](条文补录14202.lean#L239) |
| [河北省企业民主管理条例](原文/河北省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 义务](行为规范003.lean#L379) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L41) · [第 5 条 · 阶段义务](条文补录501.lean#L93) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 7 条 · 县级以上职责](条文补录701.lean#L313) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 9 条 · 义务](行为规范003.lean#L383) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 16 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 17 条 · 清单义务适用](条文补录2001.lean#L97) · [第 18 条 · 清单义务适用](条文补录2001.lean#L111) · [第 19 条 · 阶段义务](条文补录501.lean#L106) · [第 20 条 · 分项义务](条文补录301.lean#L152) · [第 21 条 · 比例下限](条文补录101.lean#L327) · [22](河北省企业民主管理条例.lean#L11) · [第 23 条 · 过半数](条文补录101.lean#L343) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 25 条 · 数量下限](条文补录101.lean#L356) · [第 26 条 · 比例上限](条文补录101.lean#L368) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 听取职责核对](条文补录2801.lean#L182) · [第 29 条 · 义务](行为规范003.lean#L387) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 32 条 · 义务](行为规范003.lean#L391) · [第 33 条 · 主体许可行为](条文补录901.lean#L220) · [第 34 条 · 主体许可行为](条文补录901.lean#L233) · [第 35 条 · 义务](行为规范003.lean#L395) · [第 36 条 · 过半数](条文补录101.lean#L383) · [第 37 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 38 条 · 组织职责核对](条文补录2801.lean#L195) · [第 39 条 · 公示公开要求](条文补录2401.lean#L115) · [第 40 条 · 期限余量](数值规则.lean#L216) · [41](河北省企业民主管理条例.lean#L26) · [第 42 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 43 条 · 义务](行为规范003.lean#L399) · [第 44 条 · 义务](行为规范003.lean#L403) · [第 45 条 · 义务](行为规范003.lean#L407) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 48 条 · 周期办理](条文补录1201.lean#L195) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 51 条 · 条件义务](条文补录401.lean#L184) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 53 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 54 条 · 按参照援引核对办理](条文补录9401.lean#L107) · [第 55 条 · 何时开始施行](条文补录14202.lean#L253) |
| [河北省企业职工职业技能竞赛促进条例](原文/河北省企业职工职业技能竞赛促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 可选行为及其限定核对](条文补录7601.lean#L124) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 4 条 · 县级以上职责](条文补录701.lean#L326) · [第 5 条 · 分类列举的正向归入](条文补录21201.lean#L56) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L251) · [7](河北省企业职工职业技能竞赛促进条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 9 条 · 义务](行为规范001.lean#L484) · [第 10 条 · 联合办理义务核对](条文补录4401.lean#L28) · [第 11 条 · 规定要求核对](条文补录1401.lean#L130) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 14 条 · 会同办理](条文补录1201.lean#L208) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [19](河北省企业职工职业技能竞赛促进条例.lean#L60) · [第 20 条 · 何时开始施行](条文补录14202.lean#L267) |
| [河北省企业集体协商条例](原文/河北省企业集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L171) · [第 3 条 · 义务](行为规范003.lean#L414) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 6 条 · 义务](行为规范003.lean#L418) · [第 7 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 9 条 · 义务](行为规范003.lean#L422) · [第 10 条 · 工作日数余量](条文补录001.lean#L771) · [第 11 条 · 并列行为核对](条文补录2301.lean#L152) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 13 条 · 分项义务](条文补录301.lean#L187) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 15 条 · 可选办理方式](条文补录3101.lean#L236) · [第 16 条 · 按项核对可选方式](条文补录9301.lean#L284) · [第 17 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L24) · [第 18 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 24 条 · 日数余量](条文补录001.lean#L787) · [第 25 条 · 期限余量](数值规则.lean#L229) · [第 26 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 27 条 · 如实提供](条文补录1201.lean#L221) · [第 28 条 · 数量上限](条文补录101.lean#L396) · [29](河北省企业集体协商条例.lean#L11) · [第 30 条 · 日数余量](条文补录001.lean#L800) · [31](河北省企业集体协商条例.lean#L30) · [第 32 条 · 列举情形之一](条文补录301.lean#L208) · [第 33 条 · 分项禁止](条文补录301.lean#L229) · [第 34 条 · 可选行为记录](条文补录9901.lean#L50) · [第 35 条 · 决定审批主体](条文补录2201.lean#L259) · [第 36 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L152) · [第 38 条 · 日数余量](条文补录001.lean#L820) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 40 条 · 义务](行为规范003.lean#L426) · [第 41 条 · 义务](行为规范003.lean#L430) · [第 42 条 · 周期办理](条文补录1201.lean#L234) · [第 43 条 · 逐年办理](条文补录1201.lean#L247) · [第 44 条 · 日数余量](条文补录001.lean#L835) · [第 45 条 · 可选申请及提议](条文补录3101.lean#L250) · [第 46 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 47 条 · 罚款区间](条文补录001.lean#L850) · [第 48 条 · 条件与行为同案核对](条文补录14816.lean#L11) · [第 49 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L65) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 51 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 52 条 · 何时开始施行](条文补录14202.lean#L284) |
| [河北省优化营商环境条例](原文/河北省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L249) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [4](河北省优化营商环境条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L491) · [第 6 条 · 县级以上职责](条文补录701.lean#L339) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 8 条 · 义务](行为规范001.lean#L495) · [第 9 条 · 义务](行为规范001.lean#L499) · [第 10 条 · 义务](行为规范001.lean#L503) · [第 11 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L7) · [第 12 条 · 会同办理](条文补录1201.lean#L260) · [第 13 条 · 义务](行为规范001.lean#L507) · [第 14 条 · 义务](行为规范001.lean#L511) · [第 15 条 · 义务](行为规范001.lean#L515) · [第 16 条 · 数量上限](条文补录101.lean#L408) · [第 17 条 · 义务](行为规范001.lean#L519) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 21 条 · 县级以上职责](条文补录701.lean#L352) · [第 22 条 · 义务](行为规范001.lean#L523) · [第 23 条 · 义务](行为规范001.lean#L527) · [第 24 条 · 义务](行为规范001.lean#L531) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 26 条 · 县级以上职责](条文补录701.lean#L365) · [第 27 条 · 义务](行为规范001.lean#L535) · [第 28 条 · 正向行为及其限定核对](条文补录14825.lean#L12) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 30 条 · 义务](行为规范001.lean#L539) · [第 31 条 · 义务](行为规范001.lean#L543) · [第 32 条 · 禁止事项正反记录核对](条文补录9701.lean#L192) · [33](河北省优化营商环境条例.lean#L31) · [第 34 条 · 县级以上职责](条文补录701.lean#L378) · [第 35 条 · 义务](行为规范001.lean#L547) · [第 36 条 · 社会公开](条文补录1201.lean#L273) · [第 37 条 · 义务](行为规范001.lean#L551) · [第 38 条 · 义务](行为规范001.lean#L555) · [第 39 条 · 分项禁止](条文补录301.lean#L266) · [第 40 条 · 义务](行为规范001.lean#L559) · [第 41 条 · 义务](行为规范001.lean#L563) · [第 42 条 · 义务](行为规范001.lean#L567) · [第 43 条 · 阶段义务](条文补录501.lean#L132) · [第 44 条 · 义务](行为规范001.lean#L571) · [第 45 条 · 义务](行为规范001.lean#L575) · [第 46 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 47 条 · 条件义务](条文补录401.lean#L197) · [第 48 条 · 各级职责](条文补录701.lean#L391) · [第 49 条 · 义务](行为规范001.lean#L579) · [第 50 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 53 条 · 义务](行为规范001.lean#L583) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 55 条 · 按项核对可选方式](条文补录9301.lean#L335) · [第 56 条 · 义务](行为规范001.lean#L587) · [第 57 条 · 义务](行为规范001.lean#L591) · [第 58 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 59 条 · 义务](行为规范001.lean#L595) · [第 60 条 · 义务](行为规范001.lean#L599) · [第 61 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 62 条 · 义务](行为规范001.lean#L603) · [第 63 条 · 义务](行为规范001.lean#L607) · [第 64 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 65 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 66 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 67 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 68 条 · 何时开始施行](条文补录14202.lean#L298) |
| [河北省优化行政审批条例](原文/河北省优化行政审批条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 义务](行为规范003.lean#L437) · [第 5 条 · 层级职责核对](条文补录4701.lean#L73) · [第 6 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 7 条 · 并列三项任务](条文补录1101.lean#L169) · [第 8 条 · 义务](行为规范003.lean#L441) · [第 9 条 · 义务](行为规范003.lean#L445) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 11 条 · 并列两项任务](条文补录1101.lean#L182) · [第 12 条 · 义务](行为规范003.lean#L449) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 15 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 16 条 · 义务](行为规范003.lean#L453) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 18 条 · 期限余量](数值规则.lean#L242) · [第 19 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 20 条 · 及时办理](条文补录1201.lean#L286) · [第 21 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 24 条 · 义务](行为规范003.lean#L457) · [第 25 条 · 并列时效核对](条文补录2301.lean#L166) · [第 26 条 · 组织活动](条文补录1701.lean#L129) · [27](河北省优化行政审批条例.lean#L11) · [第 28 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 29 条 · 并列两项任务](条文补录1101.lean#L195) · [第 30 条 · 组织实施主体](条文补录2201.lean#L272) · [第 31 条 · 义务](行为规范003.lean#L461) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 34 条 · 各级职责](条文补录701.lean#L404) · [第 35 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 37 条 · 义务](行为规范003.lean#L465) · [第 38 条 · 义务](行为规范003.lean#L469) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 41 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L227) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [44](河北省优化行政审批条例.lean#L31) · [第 45 条 · 行政许可申请身份凭证](条文补录40201.lean#L7) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 47 条 · 及时办理](条文补录1201.lean#L299) · [第 48 条 · 义务](行为规范003.lean#L473) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 50 条 · 并列两项任务](条文补录1101.lean#L208) · [第 51 条 · 许可条件与方式](条文补录2101.lean#L285) · [第 52 条 · 会同办理](条文补录1201.lean#L312) · [第 53 条 · 主体权利行使](条文补录901.lean#L246) · [第 54 条 · 任一情形](条文补录001.lean#L871) · [第 55 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 56 条 · 责任转致核对](条文补录3301.lean#L12) · [第 57 条 · 前件合读与选择办理](条文补录15301.lean#L245) · [第 58 条 · 何时开始施行](条文补录001.lean#L890) |
| [河北省体育设施管理条例](原文/河北省体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 4 条 · 义务](行为规范001.lean#L614) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L618) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 并列原则核对](条文补录1401.lean#L169) · [第 9 条 · 义务](行为规范001.lean#L622) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L264) · [11](河北省体育设施管理条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L626) · [第 13 条 · 义务](行为规范001.lean#L630) · [第 14 条 · 经准许或通过后的事项时序](条文补录14826.lean#L12) · [第 15 条 · 分项义务](条文补录301.lean#L306) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [17](河北省体育设施管理条例.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L634) · [第 19 条 · 禁止](行为规范001.lean#L638) · [第 20 条 · 同句分段核对义务与禁止](条文补录14819.lean#L12) · [第 21 条 · 决定审批主体](条文补录2201.lean#L285) · [第 22 条 · 义务](行为规范001.lean#L642) · [第 23 条 · 各级职责](条文补录701.lean#L417) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 29 条 · 何时开始施行](条文补录14202.lean#L312) |
| [河北省供热用热管理规定](原文/河北省供热用热管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L327) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 6 条 · 义务](行为规范003.lean#L480) · [第 7 条 · 并列三项任务](条文补录1101.lean#L221) · [第 8 条 · 分句条件义务](条文补录601.lean#L261) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 义务](行为规范003.lean#L484) · [第 12 条 · 义务与禁止](条文补录601.lean#L274) · [第 13 条 · 义务](行为规范003.lean#L488) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 禁止](行为规范003.lean#L492) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 17 条 · 县级以上职责](条文补录701.lean#L430) · [第 18 条 · 条件义务](条文补录401.lean#L236) · [19](河北省供热用热管理规定.lean#L11) · [第 20 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 21 条 · 义务](行为规范003.lean#L496) · [第 22 条 · 及时办理](条文补录1201.lean#L325) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [24](河北省供热用热管理规定.lean#L29) · [第 25 条 · 义务](行为规范003.lean#L500) · [第 26 条 · 义务](行为规范003.lean#L504) · [第 27 条 · 义务](行为规范003.lean#L508) · [第 28 条 · 义务](行为规范003.lean#L512) · [第 29 条 · 县级以上职责](条文补录701.lean#L443) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 31 条 · 罚款区间](数值规则.lean#L256) · [第 32 条 · 罚款区间](条文补录001.lean#L903) · [第 33 条 · 何时开始施行](条文补录14202.lean#L329) |
| [河北省促进企业技术创新条例](原文/河北省促进企业技术创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L344) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 7 条 · 义务](行为规范003.lean#L519) · [第 8 条 · 义务](行为规范003.lean#L523) · [第 9 条 · 义务](行为规范003.lean#L527) · [第 10 条 · 并列两项任务](条文补录1101.lean#L234) · [第 11 条 · 许可条件与方式](条文补录2101.lean#L298) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 13 条 · 主体许可行为](条文补录901.lean#L259) · [14](河北省促进企业技术创新条例.lean#L11) · [第 15 条 · 义务](行为规范003.lean#L531) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 17 条 · 县级以上职责](条文补录701.lean#L456) · [第 18 条 · 可选办理方式](条文补录3101.lean#L278) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [21](河北省促进企业技术创新条例.lean#L29) · [第 22 条 · 鼓励事项](条文补录1501.lean#L180) · [第 23 条 · 义务](行为规范003.lean#L535) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 25 条 · 义务](行为规范003.lean#L539) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 27 条 · 义务](行为规范003.lean#L543) · [第 28 条 · 义务](行为规范003.lean#L547) · [第 29 条 · 义务](行为规范003.lean#L551) · [第 30 条 · 并列六项任务](条文补录1101.lean#L247) · [第 31 条 · 义务](行为规范003.lean#L555) · [第 32 条 · 义务](行为规范003.lean#L559) · [第 33 条 · 义务](行为规范003.lean#L563) · [第 34 条 · 义务](行为规范003.lean#L567) · [第 35 条 · 鼓励事项](条文补录1501.lean#L194) · [第 36 条 · 义务](行为规范003.lean#L571) · [第 37 条 · 可选办理方式](条文补录3101.lean#L292) · [第 38 条 · 义务](行为规范003.lean#L575) · [第 39 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 43 条 · 条件义务](条文补录401.lean#L249) · [第 44 条 · 何时开始施行](条文补录001.lean#L921) |
| [河北省促进散装水泥发展条例](原文/河北省促进散装水泥发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 5 条 · 并列原则核对](条文补录1401.lean#L195) · [第 6 条 · 义务](行为规范003.lean#L582) · [第 7 条 · 义务](行为规范003.lean#L586) · [第 8 条 · 义务](行为规范003.lean#L590) · [第 9 条 · 义务](行为规范003.lean#L594) · [第 10 条 · 义务](行为规范003.lean#L598) · [第 11 条 · 义务](行为规范003.lean#L602) · [第 12 条 · 可选办理方式](条文补录3101.lean#L306) · [第 13 条 · 条件义务](条文补录401.lean#L262) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 15 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 17 条 · 义务](行为规范003.lean#L606) · [第 18 条 · 义务](行为规范003.lean#L610) · [第 19 条 · 期限余量](数值规则.lean#L269) · [20](河北省促进散装水泥发展条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 22 条 · 县级以上职责](条文补录701.lean#L469) · [第 23 条 · 任一情形](条文补录001.lean#L934) · [24](河北省促进散装水泥发展条例.lean#L30) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 26 条 · 规定要求核对](条文补录1401.lean#L208) · [第 27 条 · 加强工作](条文补录1701.lean#L142) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 30 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 31 条 · 比例下限](条文补录101.lean#L420) · [第 32 条 · 罚款区间](条文补录001.lean#L953) · [第 33 条 · 责令事项及前提核对](条文补录14808.lean#L11) · [第 34 条 · 何时开始施行](条文补录14202.lean#L346) |
| [河北省促进科技成果转化条例](原文/河北省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L377) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L114) · [第 7 条 · 义务](行为规范003.lean#L617) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 11 条 · 义务](行为规范003.lean#L621) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 15 条 · 义务](行为规范003.lean#L625) · [第 16 条 · 义务](行为规范003.lean#L629) · [第 17 条 · 义务](行为规范003.lean#L633) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 20 条 · 义务](行为规范003.lean#L637) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 24 条 · 条件义务](条文补录401.lean#L275) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 27 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 28 条 · 义务](行为规范003.lean#L641) · [第 29 条 · 并列行为核对](条文补录2301.lean#L180) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 31 条 · 义务](行为规范003.lean#L645) · [第 32 条 · 义务](行为规范003.lean#L649) · [第 33 条 · 义务](行为规范003.lean#L653) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 36 条 · 义务](行为规范003.lean#L657) · [37](河北省促进科技成果转化条例.lean#L11) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 42 条 · 可选行为记录](条文补录9901.lean#L69) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 46 条 · 比例下限](条文补录101.lean#L433) · [第 47 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 48 条 · 比例上限](条文补录101.lean#L447) · [第 49 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 50 条 · 期限余量](数值规则.lean#L282) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [53](河北省促进科技成果转化条例.lean#L26) · [第 54 条 · 倍数罚款](条文补录101.lean#L460) · [第 55 条 · 倍数罚款](条文补录101.lean#L474) · [第 56 条 · 何时开始施行](条文补录14202.lean#L360) |
| [河北省促进绿色建筑发展条例](原文/河北省促进绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L393) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 义务](行为规范003.lean#L664) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范003.lean#L668) · [第 7 条 · 义务](行为规范003.lean#L672) · [第 8 条 · 会同办理](条文补录1201.lean#L338) · [第 9 条 · 义务](行为规范003.lean#L676) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L311) · [第 11 条 · 义务](行为规范003.lean#L680) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 13 条 · 阶段义务](条文补录501.lean#L145) · [第 14 条 · 分句条件义务](条文补录601.lean#L313) · [第 15 条 · 义务](行为规范003.lean#L684) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 17 条 · 阶段义务](条文补录501.lean#L158) · [18](河北省促进绿色建筑发展条例.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L410) · [20](河北省促进绿色建筑发展条例.lean#L25) · [第 21 条 · 义务](行为规范003.lean#L688) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 23 条 · 义务](行为规范003.lean#L692) · [第 24 条 · 义务](行为规范003.lean#L696) · [第 25 条 · 义务](行为规范003.lean#L700) · [第 26 条 · 义务](行为规范003.lean#L704) · [第 27 条 · 并列三项任务](条文补录1101.lean#L260) · [第 28 条 · 义务](行为规范003.lean#L708) · [第 29 条 · 鼓励事项](条文补录1501.lean#L208) · [第 30 条 · 标准规范核对](条文补录1401.lean#L234) · [第 31 条 · 按项核对政策支持](条文补录9301.lean#L352) · [第 32 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 33 条 · 按项核对办理规定](条文补录9301.lean#L369) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 35 条 · 罚款区间](条文补录001.lean#L966) · [第 36 条 · 任一情形](条文补录001.lean#L979) · [第 37 条 · 责令事项核对](条文补录2601.lean#L26) · [第 38 条 · 罚款区间](数值规则.lean#L296) · [第 39 条 · 罚款区间](条文补录001.lean#L994) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 42 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 43 条 · 何时开始施行](条文补录14202.lean#L374) |
| [河北省保护公民举报权利条例](原文/河北省保护公民举报权利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 3 条 · 及时办理](条文补录1201.lean#L351) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 5 条 · 主体许可行为](条文补录901.lean#L272) · [6](河北省保护公民举报权利条例.lean#L11) · [第 7 条 · 分句条件义务](条文补录601.lean#L326) · [8](河北省保护公民举报权利条例.lean#L33) · [第 9 条 · 司法机关追究分支](条文补录1001.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L288) · [第 11 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 12 条 · 禁止](行为规范001.lean#L649) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 15 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 16 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 17 条 · 何时开始施行](条文补录14202.lean#L388) |
| [河北省信息化条例](原文/河北省信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域及另有规定](条文补录301.lean#L429) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 义务](行为规范003.lean#L715) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 6 条 · 义务](行为规范003.lean#L719) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 9 条 · 规划方案核对](条文补录1401.lean#L260) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 11 条 · 分句条件义务](条文补录601.lean#L339) · [第 12 条 · 义务](行为规范003.lean#L723) · [第 13 条 · 县级以上职责](条文补录701.lean#L482) · [第 14 条 · 义务](行为规范003.lean#L727) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 16 条 · 并列行为核对](条文补录2301.lean#L194) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 19 条 · 义务](行为规范003.lean#L731) · [第 20 条 · 义务](行为规范003.lean#L735) · [第 21 条 · 县级以上职责](条文补录701.lean#L495) · [第 22 条 · 义务](行为规范003.lean#L739) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 24 条 · 义务](行为规范003.lean#L743) · [25](河北省信息化条例.lean#L11) · [第 26 条 · 县级以上职责](条文补录701.lean#L508) · [第 27 条 · 义务](行为规范003.lean#L747) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 29 条 · 层级履行核对](条文补录4701.lean#L103) · [第 30 条 · 并列原则核对](条文补录1401.lean#L273) · [第 31 条 · 并列原则核对](条文补录1401.lean#L286) · [第 32 条 · 义务](行为规范003.lean#L751) · [第 33 条 · 义务](行为规范003.lean#L755) · [第 34 条 · 阶段义务](条文补录501.lean#L171) · [第 35 条 · 义务](行为规范003.lean#L759) · [第 36 条 · 义务](行为规范003.lean#L763) · [第 37 条 · 义务](行为规范003.lean#L767) · [第 38 条 · 并列两项任务](条文补录1101.lean#L273) · [39](河北省信息化条例.lean#L28) · [第 40 条 · 义务](行为规范003.lean#L771) · [第 41 条 · 县级以上职责](条文补录701.lean#L521) · [第 42 条 · 并列三项任务](条文补录1101.lean#L286) · [第 43 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 44 条 · 会同办理](条文补录1201.lean#L377) · [第 45 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 46 条 · 限定方式与履行义务](条文补录13801.lean#L113) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 48 条 · 年度评估与报送](条文补录40601.lean#L6) · [第 49 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 51 条 · 条件权利行使](条文补录901.lean#L285) · [第 52 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 53 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 54 条 · 禁止行为](条文补录001.lean#L1007) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 56 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L12) · [第 57 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L54) · [第 58 条 · 罚款区间](数值规则.lean#L309) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 60 条 · 责任转致核对](条文补录3301.lean#L26) · [第 61 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 62 条 · 何时开始施行](条文补录001.lean#L1026) |
| [河北省先进制造业发展促进条例](原文/河北省先进制造业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L448) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 4 条 · 义务](行为规范003.lean#L778) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 6 条 · 义务](行为规范003.lean#L782) · [第 7 条 · 义务](行为规范003.lean#L786) · [8](河北省先进制造业发展促进条例.lean#L11) · [第 9 条 · 周期办理](条文补录1201.lean#L390) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 12 条 · 义务](行为规范003.lean#L790) · [第 13 条 · 义务](行为规范003.lean#L794) · [第 14 条 · 义务](行为规范003.lean#L798) · [第 15 条 · 义务](行为规范003.lean#L802) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 17 条 · 义务](行为规范003.lean#L806) · [第 18 条 · 义务](行为规范003.lean#L810) · [第 19 条 · 义务](行为规范003.lean#L814) · [第 20 条 · 义务](行为规范003.lean#L818) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 22 条 · 并列四项任务](条文补录1101.lean#L299) · [第 23 条 · 义务](行为规范003.lean#L822) · [第 24 条 · 并列五项任务](条文补录1101.lean#L312) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 26 条 · 义务](行为规范003.lean#L826) · [第 27 条 · 义务](行为规范003.lean#L830) · [第 28 条 · 并列两项任务](条文补录1101.lean#L325) · [第 29 条 · 义务](行为规范003.lean#L834) · [第 30 条 · 县级以上职责](条文补录701.lean#L534) · [第 31 条 · 鼓励事项](条文补录1501.lean#L236) · [第 32 条 · 义务](行为规范003.lean#L838) · [第 33 条 · 县级以上职责](条文补录701.lean#L547) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 35 条 · 义务](行为规范003.lean#L842) · [第 36 条 · 县级以上职责](条文补录701.lean#L560) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 38 条 · 义务](行为规范003.lean#L846) · [第 39 条 · 义务](行为规范003.lean#L850) · [第 40 条 · 义务](行为规范003.lean#L854) · [第 41 条 · 义务](行为规范003.lean#L858) · [第 42 条 · 义务](行为规范003.lean#L862) · [第 43 条 · 义务](行为规范003.lean#L866) · [第 44 条 · 义务](行为规范003.lean#L870) · [第 45 条 · 条件义务](条文补录401.lean#L301) · [第 46 条 · 义务](行为规范003.lean#L874) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 49 条 · 义务](行为规范003.lean#L878) · [第 50 条 · 县级以上职责](条文补录701.lean#L573) · [第 51 条 · 义务](行为规范003.lean#L882) · [第 52 条 · 义务](行为规范003.lean#L886) · [第 53 条 · 义务](行为规范003.lean#L890) · [第 54 条 · 义务](行为规范003.lean#L894) · [第 55 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 56 条 · 义务](行为规范003.lean#L898) · [第 57 条 · 并列两项任务](条文补录1101.lean#L338) · [58](河北省先进制造业发展促进条例.lean#L26) · [第 59 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 60 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 61 条 · 法律行政法规转致](条文补录1001.lean#L299) · [第 62 条 · 何时开始施行](条文补录001.lean#L1039) |
| [河北省全民健身条例](原文/河北省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 4 条 · 各级职责](条文补录701.lean#L586) · [第 5 条 · 义务](行为规范003.lean#L905) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范003.lean#L909) · [第 8 条 · 义务](行为规范003.lean#L913) · [第 9 条 · 义务](行为规范003.lean#L917) · [第 10 条 · 义务](行为规范003.lean#L921) · [第 11 条 · 义务](行为规范003.lean#L925) · [第 12 条 · 义务](行为规范003.lean#L929) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 14 条 · 义务](行为规范003.lean#L933) · [第 15 条 · 两项禁止](条文补录601.lean#L352) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 17 条 · 工作措施与目标分列核对](条文补录14822.lean#L12) · [第 18 条 · 县级以上职责](条文补录701.lean#L599) · [第 19 条 · 义务](行为规范003.lean#L937) · [第 20 条 · 义务](行为规范003.lean#L941) · [第 21 条 · 义务](行为规范003.lean#L945) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 24 条 · 义务](行为规范003.lean#L949) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 26 条 · 义务](行为规范003.lean#L953) · [第 27 条 · 义务](行为规范003.lean#L957) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 29 条 · 制定编制主体](条文补录2201.lean#L298) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 31 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 32 条 · 并列主体的行为义务](条文补录14824.lean#L11) · [第 33 条 · 义务](行为规范003.lean#L961) · [第 34 条 · 义务](行为规范003.lean#L965) · [第 35 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 36 条 · 义务](行为规范003.lean#L969) · [第 37 条 · 县级以上职责](条文补录701.lean#L612) · [第 38 条 · 县级以上职责](条文补录701.lean#L625) · [第 39 条 · 义务](行为规范003.lean#L973) · [第 40 条 · 义务](行为规范003.lean#L977) · [第 41 条 · 义务](行为规范003.lean#L981) · [第 42 条 · 义务](行为规范003.lean#L985) · [43](河北省全民健身条例.lean#L11) · [第 44 条 · 县级以上职责](条文补录701.lean#L638) · [第 45 条 · 义务](行为规范003.lean#L989) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 47 条 · 义务](行为规范003.lean#L993) · [第 48 条 · 适用语境与履行义务](条文补录14829.lean#L28) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 51 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L338) · [53](河北省全民健身条例.lean#L35) · [第 54 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L101) · [第 55 条 · 何时开始施行](条文补录001.lean#L1052) |
| [河北省公安机关警务辅助人员管理条例](原文/河北省公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L299) · [第 5 条 · 义务](行为规范003.lean#L1000) · [第 6 条 · 义务](行为规范003.lean#L1004) · [第 7 条 · 直接负责事项](条文补录801.lean#L206) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 9 条 · 义务](行为规范003.lean#L1008) · [第 10 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L41) · [第 11 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L335) · [第 13 条 · 禁止行为](条文补录001.lean#L1065) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 15 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 17 条 · 年满周岁](条文补录101.lean#L488) · [第 18 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 20 条 · 义务](行为规范003.lean#L1012) · [21](河北省公安机关警务辅助人员管理条例.lean#L11) · [22](河北省公安机关警务辅助人员管理条例.lean#L26) · [第 23 条 · 分句条件义务](条文补录601.lean#L365) · [第 24 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 25 条 · 义务](行为规范003.lean#L1016) · [第 26 条 · 县级以上职责](条文补录701.lean#L651) · [第 27 条 · 县级以上职责](条文补录701.lean#L664) · [第 28 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 29 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 30 条 · 禁止](行为规范003.lean#L1020) · [第 31 条 · 义务](行为规范003.lean#L1024) · [第 32 条 · 义务](行为规范003.lean#L1028) · [第 33 条 · 义务](行为规范003.lean#L1032) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 35 条 · 义务](行为规范003.lean#L1036) · [第 36 条 · 条件义务](条文补录401.lean#L314) · [第 37 条 · 并列义务](条文补录401.lean#L327) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 39 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L119) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 42 条 · 倍数罚款](条文补录101.lean#L506) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 44 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 45 条 · 何时开始施行](条文补录001.lean#L1086) |
| [河北省养老服务条例](原文/河北省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666) | 70 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L465) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 4 条 · 义务](行为规范004.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 村居委员会职责](条文补录701.lean#L677) · [第 7 条 · 义务](行为规范004.lean#L16) · [第 8 条 · 义务](行为规范004.lean#L20) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 11 条 · 县级以上职责](条文补录701.lean#L690) · [第 12 条 · 义务](行为规范004.lean#L24) · [13](河北省养老服务条例.lean#L11) · [第 14 条 · 义务](行为规范004.lean#L28) · [第 15 条 · 义务](行为规范004.lean#L32) · [第 16 条 · 义务](行为规范004.lean#L36) · [第 17 条 · 义务](行为规范004.lean#L40) · [第 18 条 · 两项禁止](条文补录601.lean#L378) · [第 19 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L58) · [第 20 条 · 义务](行为规范004.lean#L44) · [第 21 条 · 县级以上职责](条文补录701.lean#L703) · [第 22 条 · 义务](行为规范004.lean#L48) · [第 23 条 · 各级职责](条文补录701.lean#L716) · [第 24 条 · 鼓励事项](条文补录1501.lean#L264) · [第 25 条 · 义务](行为规范004.lean#L52) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 27 条 · 义务](行为规范004.lean#L56) · [28](河北省养老服务条例.lean#L37) · [第 29 条 · 义务](行为规范004.lean#L60) · [第 30 条 · 条件义务](条文补录401.lean#L340) · [第 31 条 · 义务](行为规范004.lean#L64) · [第 32 条 · 条件义务](条文补录401.lean#L353) · [第 33 条 · 县级以上职责](条文补录701.lean#L729) · [第 34 条 · 义务](行为规范004.lean#L68) · [第 35 条 · 县级以上职责](条文补录701.lean#L742) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 37 条 · 义务](行为规范004.lean#L72) · [第 38 条 · 义务](行为规范004.lean#L76) · [第 39 条 · 义务](行为规范004.lean#L80) · [第 40 条 · 义务](行为规范004.lean#L84) · [第 41 条 · 义务](行为规范004.lean#L88) · [第 42 条 · 义务](行为规范004.lean#L92) · [第 43 条 · 义务](行为规范004.lean#L96) · [第 44 条 · 义务](行为规范004.lean#L100) · [第 45 条 · 义务](行为规范004.lean#L104) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 47 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 48 条 · 政策表述与资格](条文补录1901.lean#L447) · [第 49 条 · 义务](行为规范004.lean#L108) · [第 50 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 51 条 · 义务](行为规范004.lean#L112) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 53 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 54 条 · 义务](行为规范004.lean#L116) · [第 55 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L139) · [第 56 条 · 义务](行为规范004.lean#L120) · [第 57 条 · 义务](行为规范004.lean#L124) · [第 58 条 · 条件义务](条文补录401.lean#L366) · [第 59 条 · 义务](行为规范004.lean#L128) · [第 60 条 · 义务](行为规范004.lean#L132) · [第 61 条 · 义务](行为规范004.lean#L136) · [第 62 条 · 义务](行为规范004.lean#L140) · [第 63 条 · 阶段义务](条文补录501.lean#L184) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 65 条 · 罚款区间](条文补录001.lean#L1099) · [第 66 条 · 罚款区间](数值规则.lean#L325) · [第 67 条 · 倍数罚款](条文补录101.lean#L520) · [第 68 条 · 罚款区间](条文补录001.lean#L1114) · [第 69 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 70 条 · 何时开始施行](条文补录001.lean#L1127) |
| [河北省农业机械管理条例](原文/河北省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L483) · [第 4 条 · 义务](行为规范004.lean#L147) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 并列三项任务](条文补录1101.lean#L351) · [第 7 条 · 义务](行为规范004.lean#L151) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 9 条 · 义务](行为规范004.lean#L155) · [10](河北省农业机械管理条例.lean#L11) · [第 11 条 · 义务](行为规范004.lean#L159) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 14 条 · 并列时效核对](条文补录2301.lean#L208) · [第 15 条 · 义务](行为规范004.lean#L163) · [第 16 条 · 并列行为核对](条文补录2301.lean#L222) · [第 17 条 · 并列行为核对](条文补录2301.lean#L236) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L208) · [19](河北省农业机械管理条例.lean#L30) · [第 20 条 · 义务](行为规范004.lean#L167) · [第 21 条 · 义务](行为规范004.lean#L171) · [第 22 条 · 标准规范核对](条文补录1401.lean#L312) · [第 23 条 · 县级以上职责](条文补录701.lean#L755) · [第 24 条 · 义务](行为规范004.lean#L175) · [第 25 条 · 义务](行为规范004.lean#L179) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 27 条 · 为字限定与同案行为核对](条文补录8101.lean#L71) · [第 28 条 · 义务](行为规范004.lean#L183) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 31 条 · 并列行为核对](条文补录2301.lean#L250) · [第 32 条 · 条件禁止](条文补录401.lean#L379) · [第 33 条 · 直接负责事项](条文补录801.lean#L251) · [第 34 条 · 普遍禁止](条文补录701.lean#L768) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 36 条 · 义务](行为规范004.lean#L187) · [第 37 条 · 办理管理主体](条文补录2201.lean#L311) · [第 38 条 · 办理管理主体](条文补录2201.lean#L324) · [第 39 条 · 阶段义务](条文补录501.lean#L197) · [第 40 条 · 义务](行为规范004.lean#L191) · [第 41 条 · 鼓励事项](条文补录1501.lean#L306) · [第 42 条 · 义务](行为规范004.lean#L195) · [第 43 条 · 当时履责分支核对](条文补录3701.lean#L236) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 45 条 · 罚款区间](数值规则.lean#L347) · [第 46 条 · 罚款区间](条文补录001.lean#L1140) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 48 条 · 何时开始施行](条文补录14202.lean#L405) |
| [河北省农村土地承包条例](原文/河北省农村土地承包条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L499) · [第 3 条 · 义务](行为规范004.lean#L202) · [第 4 条 · 职责分工事项](条文补录801.lean#L266) · [第 5 条 · 义务](行为规范004.lean#L206) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [8](河北省农村土地承包条例.lean#L11) · [第 9 条 · 数量上限](条文补录101.lean#L534) · [第 10 条 · 数量下限](条文补录101.lean#L545) · [第 11 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 12 条 · 义务](行为规范004.lean#L210) · [第 13 条 · 期限余量](数值规则.lean#L360) · [第 14 条 · 日数余量](条文补录001.lean#L1153) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 17 条 · 义务](行为规范004.lean#L214) · [第 18 条 · 两项禁止](条文补录601.lean#L391) · [第 19 条 · 义务](行为规范004.lean#L218) · [第 20 条 · 并列义务](条文补录401.lean#L392) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 23 条 · 提前量](条文补录101.lean#L558) · [24](河北省农村土地承包条例.lean#L47) · [第 25 条 · 全部条件](条文补录001.lean#L1170) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 27 条 · 并列两项任务](条文补录1101.lean#L364) · [第 28 条 · 层级履行核对](条文补录4701.lean#L118) · [第 29 条 · 并列行为核对](条文补录2301.lean#L264) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 33 条 · 任一情形](条文补录001.lean#L1187) · [第 34 条 · 任一情形](条文补录001.lean#L1204) · [第 35 条 · 条件许可行为](条文补录901.lean#L298) · [第 36 条 · 条件义务](条文补录401.lean#L418) · [第 37 条 · 列举情形之一](条文补录301.lean#L515) · [第 38 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 39 条 · 事后履责分支核对](条文补录3701.lean#L264) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 41 条 · 分项义务](条文补录301.lean#L540) · [第 42 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 44 条 · 条件许可行为](条文补录901.lean#L311) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 46 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 48 条 · 按条内指引核对完整前件与行权分支](条文补录18501.lean#L79) · [第 49 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 50 条 · 何时开始施行](条文补录14202.lean#L419) |
| [河北省农村集体资产管理条例](原文/河北省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L559) · [第 4 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 8 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 9 条 · 日数余量](条文补录001.lean#L1222) · [10](河北省农村集体资产管理条例.lean#L11) · [第 11 条 · 义务](行为规范004.lean#L225) · [第 12 条 · 义务](行为规范004.lean#L229) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 14 条 · 义务](行为规范004.lean#L233) · [第 15 条 · 义务](行为规范004.lean#L237) · [第 16 条 · 并列行为核对](条文补录2301.lean#L278) · [17](河北省农村集体资产管理条例.lean#L26) · [第 18 条 · 义务](行为规范004.lean#L241) · [第 19 条 · 义务](行为规范004.lean#L245) · [第 20 条 · 义务](行为规范004.lean#L249) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 22 条 · 列举情形之一](条文补录301.lean#L575) · [第 23 条 · 义务](行为规范004.lean#L253) · [第 24 条 · 义务](行为规范004.lean#L257) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 28 条 · 期限余量](数值规则.lean#L376) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 33 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 35 条 · 条件许可行为](条文补录14821.lean#L12) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L151) · [第 37 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 38 条 · 何时开始施行](条文补录14202.lean#L433) |
| [河北省农民合作社条例](原文/河北省农民合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L596) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L48) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 义务](行为规范004.lean#L264) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 9 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 义务](行为规范004.lean#L268) · [第 13 条 · 县级以上职责](条文补录701.lean#L781) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L334) · [第 16 条 · 并列行为核对](条文补录2301.lean#L292) · [第 17 条 · 为字限定与同案行为核对](条文补录8101.lean#L101) · [18](河北省农民合作社条例.lean#L11) · [19](河北省农民合作社条例.lean#L44) · [第 20 条 · 报告报送要求](条文补录2401.lean#L128) · [第 21 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 22 条 · 义务](行为规范004.lean#L272) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 24 条 · 义务](行为规范004.lean#L276) · [第 25 条 · 义务](行为规范004.lean#L280) · [第 26 条 · 期限余量](数值规则.lean#L389) · [第 27 条 · 义务](行为规范004.lean#L284) · [第 28 条 · 禁止行为](条文补录001.lean#L1236) · [第 29 条 · 义务](行为规范004.lean#L288) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 31 条 · 可选行为记录](条文补录9901.lean#L88) · [第 32 条 · 义务](行为规范004.lean#L292) · [第 33 条 · 义务](行为规范004.lean#L296) · [第 34 条 · 义务](行为规范004.lean#L300) · [第 35 条 · 县级以上职责](条文补录701.lean#L794) · [第 36 条 · 义务](行为规范004.lean#L304) · [第 37 条 · 鼓励事项](条文补录1501.lean#L348) · [第 38 条 · 规划方案核对](条文补录1401.lean#L325) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L416) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 42 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 44 条 · 何时开始施行](条文补录14202.lean#L450) |
| [河北省农民工权益保障条例](原文/河北省农民工权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 4 条 · 受保护事项及适用前提](条文补录23201.lean#L50) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 6 条 · 义务](行为规范004.lean#L311) · [第 7 条 · 义务](行为规范004.lean#L315) · [第 8 条 · 首项明确行为的行使权利](条文补录18401.lean#L79) · [第 9 条 · 义务](行为规范004.lean#L319) · [第 10 条 · 义务](行为规范004.lean#L323) · [第 11 条 · 义务](行为规范004.lean#L327) · [第 12 条 · 义务](行为规范004.lean#L331) · [第 13 条 · 义务](行为规范004.lean#L335) · [14](河北省农民工权益保障条例.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L444) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 17 条 · 并列禁止记录核对](条文补录10101.lean#L92) · [第 18 条 · 条件义务](条文补录401.lean#L457) · [第 19 条 · 义务](行为规范004.lean#L339) · [第 20 条 · 义务](行为规范004.lean#L343) · [第 21 条 · 条款指定单位与人员的关系](条文补录32901.lean#L22) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 23 条 · 义务](行为规范004.lean#L347) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 25 条 · 义务](行为规范004.lean#L351) · [第 26 条 · 层级职责核对](条文补录4701.lean#L133) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 28 条 · 义务](行为规范004.lean#L355) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 31 条 · 条款指定单位与人员的关系](条文补录32901.lean#L35) · [第 32 条 · 义务](行为规范004.lean#L359) · [第 33 条 · 义务](行为规范004.lean#L363) · [第 34 条 · 义务](行为规范004.lean#L367) · [第 35 条 · 条件禁止](条文补录401.lean#L470) · [第 36 条 · 办理程度核对](条文补录2501.lean#L247) · [第 37 条 · 完整引文语境下的行使权利](条文补录17801.lean#L65) · [第 38 条 · 义务](行为规范004.lean#L371) · [第 39 条 · 普遍禁止](条文补录701.lean#L807) · [第 40 条 · 义务](行为规范004.lean#L375) · [第 41 条 · 义务](行为规范004.lean#L379) · [第 42 条 · 义务](行为规范004.lean#L383) · [第 43 条 · 义务](行为规范004.lean#L387) · [第 44 条 · 义务](行为规范004.lean#L391) · [第 45 条 · 义务](行为规范004.lean#L395) · [第 46 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 47 条 · 义务](行为规范004.lean#L399) · [第 48 条 · 条件许可行为](条文补录901.lean#L324) · [第 49 条 · 日数余量](条文补录001.lean#L1256) · [第 50 条 · 可选行为记录](条文补录9901.lean#L107) · [第 51 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 52 条 · 条件义务](条文补录401.lean#L483) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 54 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 57 条 · 条件义务](条文补录401.lean#L496) · [第 58 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L173) · [59](河北省农民工权益保障条例.lean#L35) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 61 条 · 罚款区间](数值规则.lean#L403) · [第 62 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 63 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 64 条 · 办理管理主体](条文补录2201.lean#L337) · [第 65 条 · 何时开始施行](条文补录14202.lean#L464) |
| [河北省动物防疫条例](原文/河北省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b) | 57 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L612) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L134) · [第 5 条 · 县级以上机关的属地与职能](条文补录31401.lean#L121) · [第 6 条 · 义务](行为规范004.lean#L406) · [第 7 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 8 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L43) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L820) · [第 10 条 · 义务](行为规范004.lean#L410) · [第 11 条 · 义务](行为规范004.lean#L414) · [第 12 条 · 义务](行为规范004.lean#L418) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 14 条 · 义务](行为规范004.lean#L422) · [第 15 条 · 并列义务](条文补录401.lean#L509) · [第 16 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 17 条 · 条文明列的对象与对应事项](条文补录46401.lean#L24) · [第 18 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 19 条 · 条件义务](条文补录401.lean#L522) · [第 20 条 · 经指定机关办理的程序前提](条文补录29201.lean#L62) · [第 21 条 · 义务](行为规范004.lean#L426) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 24 条 · 周期办理](条文补录1201.lean#L442) · [第 25 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 26 条 · 并列义务](条文补录401.lean#L535) · [第 27 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 29 条 · 检疫证明回收后的报告要素](条文补录43302.lean#L7) · [第 30 条 · 条件义务](条文补录401.lean#L548) · [第 31 条 · 数量下限](条文补录101.lean#L570) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 33 条 · 前件合读与选择办理](条文补录15301.lean#L461) · [第 34 条 · 数量下限](条文补录101.lean#L583) · [第 35 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L137) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 37 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L67) · [第 38 条 · 义务](行为规范004.lean#L430) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 40 条 · 义务](行为规范004.lean#L434) · [第 41 条 · 义务](行为规范004.lean#L438) · [第 42 条 · 义务](行为规范004.lean#L442) · [43](河北省动物防疫条例.lean#L11) · [第 44 条 · 义务](行为规范004.lean#L446) · [第 45 条 · 义务](行为规范004.lean#L450) · [第 46 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 47 条 · 层级履行核对](条文补录4701.lean#L148) · [48](河北省动物防疫条例.lean#L34) · [第 49 条 · 义务](行为规范004.lean#L454) · [第 50 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 51 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 52 条 · 任一情形](条文补录001.lean#L1270) · [第 53 条 · 罚款区间](条文补录001.lean#L1285) · [第 54 条 · 罚款区间](数值规则.lean#L419) · [第 55 条 · 责任转致核对](条文补录3301.lean#L40) · [第 56 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 57 条 · 何时开始施行](条文补录001.lean#L1298) |
| [河北省劳动和社会保障监察条例](原文/河北省劳动和社会保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L633) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 县级以上职责](条文补录701.lean#L833) · [第 5 条 · 职责分工事项](条文补录801.lean#L311) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [7](河北省劳动和社会保障监察条例.lean#L11) · [第 8 条 · 主体许可行为](条文补录901.lean#L337) · [9](河北省劳动和社会保障监察条例.lean#L37) · [第 10 条 · 分项义务](条文补录301.lean#L649) · [第 11 条 · 逐项职权核对](条文补录4301.lean#L108) · [第 12 条 · 分项义务](条文补录301.lean#L670) · [第 13 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 15 条 · 劳动与社会保障监察方式](条文补录37301.lean#L6) · [第 16 条 · 并列行为核对](条文补录2301.lean#L306) · [第 17 条 · 日数余量](条文补录001.lean#L1311) · [第 18 条 · 日数余量](条文补录001.lean#L1325) · [第 19 条 · 期限余量](数值规则.lean#L432) · [第 20 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L113) · [第 21 条 · 同句分段核对义务与义务](条文补录14819.lean#L30) · [第 22 条 · 任一情形](条文补录001.lean#L1345) · [第 23 条 · 罚款区间](条文补录001.lean#L1361) · [第 24 条 · 罚款区间](条文补录001.lean#L1375) · [第 25 条 · 罚款上限](条文补录101.lean#L595) · [第 26 条 · 罚款区间](条文补录001.lean#L1388) · [第 27 条 · 责令改正主体](条文补录2201.lean#L350) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 29 条 · 罚款区间](条文补录001.lean#L1401) · [第 30 条 · 条件权利行使](条文补录901.lean#L350) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 32 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 33 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 34 条 · 何时开始施行](条文补录14202.lean#L478) |
| [河北省医疗纠纷预防和处理条例](原文/河北省医疗纠纷预防和处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02) | 62 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L690) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 4 条 · 义务](行为规范004.lean#L461) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范004.lean#L465) · [第 7 条 · 规定要求核对](条文补录1401.lean#L338) · [第 8 条 · 各级职责](条文补录701.lean#L846) · [第 9 条 · 义务](行为规范004.lean#L469) · [第 10 条 · 义务](行为规范004.lean#L473) · [第 11 条 · 并列四项任务](条文补录1101.lean#L377) · [第 12 条 · 并列义务](条文补录401.lean#L561) · [第 13 条 · 义务](行为规范004.lean#L477) · [第 14 条 · 及时办理](条文补录1201.lean#L455) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 16 条 · 禁止行为](条文补录001.lean#L1419) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 18 条 · 分项义务](条文补录301.lean#L707) · [19](河北省医疗纠纷预防和处理条例.lean#L11) · [第 20 条 · 工作日数余量](条文补录001.lean#L1439) · [第 21 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L216) · [第 22 条 · 义务](行为规范004.lean#L481) · [第 23 条 · 按引导语核对前两项义务](条文补录16301.lean#L232) · [第 24 条 · 分句条件义务](条文补录601.lean#L417) · [第 25 条 · 分句条件义务](条文补录601.lean#L430) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 27 条 · 数量上限](条文补录101.lean#L606) · [第 28 条 · 数量上限](条文补录101.lean#L617) · [第 29 条 · 主体许可行为](条文补录901.lean#L363) · [第 30 条 · 阶段义务](条文补录501.lean#L210) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L348) · [第 32 条 · 期限余量](数值规则.lean#L445) · [第 33 条 · 日数余量](条文补录001.lean#L1455) · [第 34 条 · 工作日数余量](条文补录001.lean#L1468) · [第 35 条 · 工作日数余量](条文补录001.lean#L1482) · [第 36 条 · 条件下的两项禁止](条文补录601.lean#L443) · [37](河北省医疗纠纷预防和处理条例.lean#L43) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 40 条 · 条件义务](条文补录401.lean#L574) · [第 41 条 · 工作日数余量](条文补录001.lean#L1497) · [第 42 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 43 条 · 义务](行为规范004.lean#L485) · [第 44 条 · 义务](行为规范004.lean#L489) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 46 条 · 义务](行为规范004.lean#L493) · [第 47 条 · 任一情形](条文补录001.lean#L1510) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 49 条 · 条件许可行为](条文补录901.lean#L376) · [第 50 条 · 义务](行为规范004.lean#L497) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 53 条 · 并列两项任务](条文补录1101.lean#L390) · [第 54 条 · 义务](行为规范004.lean#L501) · [第 55 条 · 义务](行为规范004.lean#L505) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 57 条 · 罚款区间](条文补录001.lean#L1531) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 60 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L191) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 62 条 · 何时开始施行](条文补录001.lean#L1553) |
| [河北省南水北调配套工程管理条例](原文/河北省南水北调配套工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L729) · [第 3 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L10) · [第 4 条 · 义务](行为规范004.lean#L512) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 8 条 · 禁止](行为规范004.lean#L516) · [第 9 条 · 组织实施主体](条文补录2201.lean#L363) · [第 10 条 · 两项禁止](条文补录601.lean#L456) · [第 11 条 · 数量下限](条文补录101.lean#L634) · [第 12 条 · 义务](行为规范004.lean#L520) · [第 13 条 · 禁止行为](条文补录001.lean#L1566) · [第 14 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L7) · [第 15 条 · 分句条件义务](条文补录601.lean#L469) · [第 16 条 · 明示承办与办理环节](条文补录14804.lean#L10) · [第 17 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L268) · [第 18 条 · 义务](行为规范004.lean#L524) · [第 19 条 · 义务](行为规范004.lean#L528) · [第 20 条 · 鼓励事项](条文补录1501.lean#L362) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 22 条 · 配套工程水量调度年度的首尾](条文补录38401.lean#L6) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L363) · [第 24 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 25 条 · 决定审批主体](条文补录2201.lean#L376) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 28 条 · 义务](行为规范004.lean#L532) · [29](河北省南水北调配套工程管理条例.lean#L11) · [第 30 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L129) · [33](河北省南水北调配套工程管理条例.lean#L29) · [第 34 条 · 并列行为核对](条文补录2301.lean#L320) · [第 35 条 · 并列行为核对](条文补录2301.lean#L334) · [第 36 条 · 义务](行为规范004.lean#L536) · [第 37 条 · 并列义务](条文补录401.lean#L587) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 39 条 · 并列义务](条文补录401.lean#L600) · [第 40 条 · 及时办理](条文补录1201.lean#L468) · [第 41 条 · 将字限定与同案行为核对](条文补录8101.lean#L116) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 44 条 · 罚款区间](数值规则.lean#L458) · [第 45 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 46 条 · 责任转致核对](条文补录3301.lean#L54) · [第 47 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 48 条 · 何时开始施行](条文补录14202.lean#L492) |
| [河北省县乡两级人民代表大会选举实施细则](原文/河北省县乡两级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02) | 58 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 方针原则的适用记录](条文补录21101.lean#L50) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 4 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L130) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 6 条 · 条件义务](条文补录401.lean#L613) · [第 7 条 · 组织构成及任职来源](条文补录23101.lean#L84) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 9 条 · 数量上限](条文补录101.lean#L650) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 11 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 12 条 · 机关与会议行为对应](条文补录29201.lean#L80) · [第 13 条 · 比例下限](条文补录101.lean#L663) · [第 14 条 · 日数余量](条文补录001.lean#L1585) · [15](河北省县乡两级人民代表大会选举实施细则.lean#L11) · [第 16 条 · 主体许可行为](条文补录901.lean#L389) · [第 17 条 · 完整引文语境下的选择办理](条文补录17801.lean#L83) · [第 18 条 · 年满周岁](条文补录101.lean#L676) · [第 19 条 · 文件送达要求](条文补录2401.lean#L141) · [第 20 条 · 期限余量](数值规则.lean#L479) · [第 21 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 23 条 · 办理管理主体](条文补录2201.lean#L389) · [第 24 条 · 年满周岁](条文补录101.lean#L688) · [第 25 条 · 剥夺政治权利与两项选举权能](条文补录33001.lean#L9) · [第 26 条 · 停止行使选举权利的决定来源和时间](条文补录33002.lean#L9) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 28 条 · 条件义务](条文补录401.lean#L626) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L234) · [30](河北省县乡两级人民代表大会选举实施细则.lean#L35) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 32 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L30) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 34 条 · 普遍禁止](条文补录701.lean#L859) · [第 35 条 · 分句条件义务](条文补录601.lean#L495) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L362) · [第 37 条 · 数量上限](条文补录101.lean#L699) · [第 38 条 · 完整引文语境下的选择办理](条文补录17801.lean#L101) · [第 39 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L75) · [第 40 条 · 投出票数与投票人数的上界](条文补录21801.lean#L22) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 43 条 · 禁止](行为规范004.lean#L543) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 45 条 · 同一记录办理事项核对](条文补录14201.lean#L11) · [第 46 条 · 如实提供](条文补录1201.lean#L481) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L376) · [第 48 条 · 数量下限](条文补录101.lean#L711) · [第 49 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 50 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 52 条 · 过半数](条文补录101.lean#L722) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 54 条 · 条件义务](条文补录401.lean#L639) · [第 55 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 56 条 · 及时办理](条文补录1201.lean#L494) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 58 条 · 何时开始施行](条文补录14202.lean#L506) |
| [河北省反不正当竞争条例](原文/河北省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 5 条 · 义务](行为规范004.lean#L550) · [第 6 条 · 义务](行为规范004.lean#L554) · [第 7 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L260) · [第 9 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L300) · [第 10 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L267) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L139) · [第 12 条 · 并列原则核对](条文补录1401.lean#L351) · [第 13 条 · 禁止](行为规范004.lean#L558) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 16 条 · 禁止行为逐份记录核对](条文补录9101.lean#L138) · [第 17 条 · 须事先办理手续](条文补录1301.lean#L286) · [第 18 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 19 条 · 列举禁令的行为命中](条文补录12801.lean#L63) · [20](河北省反不正当竞争条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 22 条 · 列举禁令的行为命中](条文补录12801.lean#L80) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L403) · [第 24 条 · 按项核对明列禁止](条文补录9301.lean#L420) · [第 25 条 · 列举禁令的行为命中](条文补录12801.lean#L97) · [第 26 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L284) · [第 27 条 · 主体许可行为](条文补录901.lean#L402) · [第 28 条 · 清单职权适用](条文补录2001.lean#L153) · [第 29 条 · 数量上限](条文补录101.lean#L736) · [第 30 条 · 决定审批主体](条文补录2201.lean#L402) · [第 31 条 · 数量下限](条文补录101.lean#L750) · [第 32 条 · 如实提供](条文补录1201.lean#L507) · [第 33 条 · 按引导语核对前两项义务](条文补录16301.lean#L283) · [第 34 条 · 条件许可行为](条文补录901.lean#L415) · [第 35 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 36 条 · 倍数罚款](条文补录101.lean#L761) · [第 37 条 · 罚款区间](条文补录001.lean#L1599) · [第 38 条 · 罚款区间](条文补录001.lean#L1612) · [第 39 条 · 倍数罚款](条文补录101.lean#L777) · [第 40 条 · 罚款区间](条文补录001.lean#L1626) · [第 41 条 · 罚款区间](条文补录001.lean#L1639) · [第 42 条 · 罚款区间](条文补录001.lean#L1655) · [43](河北省反不正当竞争条例.lean#L41) · [第 44 条 · 罚款区间](条文补录001.lean#L1668) · [第 45 条 · 罚款区间](数值规则.lean#L492) · [第 46 条 · 罚款区间](条文补录001.lean#L1681) · [第 47 条 · 罚款区间](条文补录001.lean#L1694) · [第 48 条 · 倍数罚款](条文补录101.lean#L792) · [第 49 条 · 罚款区间](条文补录001.lean#L1707) · [第 50 条 · 条件许可行为](条文补录901.lean#L428) · [第 51 条 · 赔偿和致损归属核对](条文补录13701.lean#L119) · [第 52 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 54 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 55 条 · 何时开始施行](条文补录14202.lean#L523) |
| [河北省反家庭暴力条例](原文/河北省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L746) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 4 条 · 义务](行为规范001.lean#L656) · [第 5 条 · 分项义务](条文补录301.lean#L763) · [第 6 条 · 县级以上职责](条文补录701.lean#L872) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 9 条 · 条件义务](条文补录401.lean#L652) · [第 10 条 · 并列主体权利核对](条文补录5401.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L660) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L885) · [第 13 条 · 并列两项任务](条文补录1101.lean#L403) · [第 14 条 · 义务](行为规范001.lean#L664) · [第 15 条 · 义务](行为规范001.lean#L668) · [第 16 条 · 义务](行为规范001.lean#L672) · [第 17 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 18 条 · 鼓励事项](条文补录1501.lean#L390) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 20 条 · 县级以上职责](条文补录701.lean#L898) · [第 21 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 22 条 · 条件义务](条文补录401.lean#L665) · [第 23 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 24 条 · 列举情形之一](条文补录301.lean#L782) · [第 25 条 · 义务](行为规范001.lean#L676) · [第 26 条 · 阶段义务](条文补录501.lean#L223) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L587) · [第 28 条 · 书面可选程序核对](条文补录14831.lean#L10) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 30 条 · 分句条件义务](条文补录601.lean#L508) · [第 31 条 · 及时办理](条文补录1201.lean#L520) · [第 32 条 · 及时办理](条文补录1201.lean#L533) · [第 33 条 · 条件义务](条文补录401.lean#L678) · [第 34 条 · 及时办理](条文补录1201.lean#L546) · [35](河北省反家庭暴力条例.lean#L11) · [第 36 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 37 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 38 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 39 条 · 条件义务](条文补录401.lean#L691) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [41](河北省反家庭暴力条例.lean#L28) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 45 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L209) · [第 46 条 · 非家庭成员共同生活关系的参照条件](条文补录29301.lean#L8) · [第 47 条 · 何时开始施行](条文补录14401.lean#L28) |
| [河北省发展循环经济条例](原文/河北省发展循环经济条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L806) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 5 条 · 义务](行为规范004.lean#L565) · [第 6 条 · 职责分工事项](条文补录801.lean#L356) · [第 7 条 · 义务](行为规范004.lean#L569) · [第 8 条 · 义务](行为规范004.lean#L573) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 10 条 · 并列义务](条文补录401.lean#L704) · [第 11 条 · 会同办理](条文补录1201.lean#L559) · [12](河北省发展循环经济条例.lean#L11) · [第 13 条 · 职责分工事项](条文补录801.lean#L371) · [第 14 条 · 义务](行为规范004.lean#L577) · [15](河北省发展循环经济条例.lean#L37) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 17 条 · 义务](行为规范004.lean#L581) · [第 18 条 · 义务](行为规范004.lean#L585) · [第 19 条 · 编制文件](条文补录1601.lean#L454) · [第 20 条 · 义务](行为规范004.lean#L589) · [第 21 条 · 义务](行为规范004.lean#L593) · [第 22 条 · 县级以上职责](条文补录701.lean#L911) · [第 23 条 · 县级以上职责](条文补录701.lean#L924) · [第 24 条 · 义务](行为规范004.lean#L597) · [第 25 条 · 鼓励事项](条文补录1501.lean#L418) · [第 26 条 · 鼓励事项](条文补录1501.lean#L432) · [第 27 条 · 义务](行为规范004.lean#L601) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 31 条 · 鼓励事项](条文补录1501.lean#L446) · [第 32 条 · 鼓励事项](条文补录1501.lean#L460) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 34 条 · 分句条件义务](条文补录601.lean#L521) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 37 条 · 分句条件义务](条文补录601.lean#L534) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 41 条 · 鼓励职责核对](条文补录2801.lean#L260) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 43 条 · 义务](行为规范004.lean#L605) · [第 44 条 · 义务](行为规范004.lean#L609) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 46 条 · 义务](行为规范004.lean#L613) · [第 47 条 · 义务](行为规范004.lean#L617) · [第 48 条 · 义务](行为规范004.lean#L621) · [第 49 条 · 义务](行为规范004.lean#L625) · [第 50 条 · 义务](行为规范004.lean#L629) · [第 51 条 · 义务](行为规范004.lean#L633) · [第 52 条 · 鼓励事项](条文补录1501.lean#L474) · [第 53 条 · 义务](行为规范004.lean#L637) · [第 54 条 · 义务](行为规范004.lean#L641) · [第 55 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 57 条 · 罚款区间](条文补录001.lean#L1720) · [第 58 条 · 处分对象及认定核对](条文补录13701.lean#L155) · [第 59 条 · 罚款区间](条文补录001.lean#L1733) · [第 60 条 · 罚款区间](数值规则.lean#L505) · [第 61 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 62 条 · 何时开始施行](条文补录14202.lean#L540) |
| [河北省各级人民代表大会常务委员会规范性文件备案审查条例](原文/河北省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 3 条 · 义务](行为规范004.lean#L648) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L131) · [第 5 条 · 义务](行为规范004.lean#L652) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 7 条 · 义务](行为规范004.lean#L656) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L437) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 10 条 · 登记备案要求](条文补录2401.lean#L154) · [第 11 条 · 日数余量](条文补录001.lean#L1746) · [第 12 条 · 日数余量](条文补录001.lean#L1761) · [第 13 条 · 义务](行为规范004.lean#L660) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 15 条 · 义务](行为规范004.lean#L664) · [第 16 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L48) · [第 17 条 · 工作日数余量](条文补录001.lean#L1775) · [第 18 条 · 日数余量](条文补录001.lean#L1790) · [19](河北省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 20 条 · 条件许可行为](条文补录901.lean#L441) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L306) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 24 条 · 义务](行为规范004.lean#L668) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 28 条 · 阶段义务](条文补录501.lean#L236) · [第 29 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 30 条 · 日数余量](条文补录001.lean#L1806) · [第 31 条 · 期限余量](数值规则.lean#L518) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 33 条 · 派员职责核对](条文补录2801.lean#L286) · [第 34 条 · 及时办理](条文补录1201.lean#L585) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [36](河北省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L34) · [第 37 条 · 并列行为核对](条文补录2301.lean#L348) · [第 38 条 · 义务](行为规范004.lean#L672) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 40 条 · 义务](行为规范004.lean#L676) · [第 41 条 · 日数余量](条文补录001.lean#L1821) · [第 42 条 · 义务](行为规范004.lean#L680) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 44 条 · 按参照援引核对办理](条文补录9401.lean#L221) · [第 45 条 · 何时开始施行](条文补录001.lean#L1836) |
| [河北省哲学社会科学促进条例](原文/河北省哲学社会科学促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L822) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 4 条 · 县级以上职责](条文补录701.lean#L937) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 6 条 · 鼓励事项](条文补录1501.lean#L488) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 8 条 · 并列两项任务](条文补录1101.lean#L416) · [第 9 条 · 加强工作](条文补录1701.lean#L155) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 13 条 · 义务](行为规范004.lean#L687) · [第 14 条 · 并列三项任务](条文补录1101.lean#L429) · [第 15 条 · 义务](行为规范004.lean#L691) · [第 16 条 · 义务](行为规范004.lean#L695) · [第 17 条 · 义务](行为规范004.lean#L699) · [第 18 条 · 义务](行为规范004.lean#L703) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 20 条 · 加强工作](条文补录1701.lean#L168) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 22 条 · 义务](行为规范004.lean#L707) · [第 23 条 · 义务](行为规范004.lean#L711) · [第 24 条 · 义务](行为规范004.lean#L715) · [第 25 条 · 义务](行为规范004.lean#L719) · [第 26 条 · 并列三项任务](条文补录1101.lean#L442) · [27](河北省哲学社会科学促进条例.lean#L11) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 29 条 · 主体许可行为](条文补录901.lean#L454) · [第 30 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 31 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [32](河北省哲学社会科学促进条例.lean#L50) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L533) · [第 34 条 · 何时开始施行](条文补录001.lean#L1849) |
| [河北省商品条码管理条例](原文/河北省商品条码管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L838) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范004.lean#L726) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L428) · [8](河北省商品条码管理条例.lean#L11) · [第 9 条 · 工作日数余量](条文补录001.lean#L1862) · [第 10 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 11 条 · 分项义务](条文补录301.lean#L859) · [12](河北省商品条码管理条例.lean#L32) · [第 13 条 · 条件义务](条文补录401.lean#L730) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 15 条 · 期限余量](数值规则.lean#L532) · [第 16 条 · 日数余量](条文补录001.lean#L1875) · [第 17 条 · 两项禁止](条文补录601.lean#L547) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 19 条 · 标准规范核对](条文补录1401.lean#L364) · [第 20 条 · 鼓励事项](条文补录1501.lean#L502) · [第 21 条 · 全部条件](条文补录001.lean#L1888) · [第 22 条 · 条件禁止](条文补录401.lean#L743) · [第 23 条 · 分句条件义务](条文补录601.lean#L560) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 25 条 · 可选行为记录](条文补录9901.lean#L126) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 28 条 · 倍数罚款](条文补录101.lean#L807) · [第 29 条 · 罚款上限](条文补录101.lean#L821) · [第 30 条 · 责令事项核对](条文补录2601.lean#L54) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 33 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L147) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 36 条 · 何时开始施行](条文补录14202.lean#L554) |
| [河北省固体废物污染环境防治条例](原文/河北省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 4 条 · 明示途径核对](条文补录2701.lean#L181) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 6 条 · 县级以上职责](条文补录701.lean#L950) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 8 条 · 义务](行为规范004.lean#L733) · [第 9 条 · 义务](行为规范004.lean#L737) · [第 10 条 · 开展活动](条文补录1701.lean#L181) · [第 11 条 · 义务](行为规范004.lean#L741) · [第 12 条 · 并列两项任务](条文补录1101.lean#L455) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L316) · [第 14 条 · 列举情形之一](条文补录301.lean#L877) · [第 15 条 · 义务](行为规范004.lean#L745) · [第 16 条 · 鼓励事项](条文补录1501.lean#L516) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L351) · [18](河北省固体废物污染环境防治条例.lean#L11) · [第 19 条 · 分句条件禁止](条文补录601.lean#L573) · [第 20 条 · 义务](行为规范004.lean#L749) · [第 21 条 · 登记备案要求](条文补录2401.lean#L167) · [第 22 条 · 义务](行为规范004.lean#L753) · [第 23 条 · 义务](行为规范004.lean#L757) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 25 条 · 明确要求的前件与履行记录](条文补录17201.lean#L158) · [第 26 条 · 分句条件义务](条文补录601.lean#L586) · [第 27 条 · 义务](行为规范004.lean#L761) · [第 28 条 · 县级以上职责](条文补录701.lean#L963) · [第 29 条 · 义务](行为规范004.lean#L765) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 31 条 · 鼓励事项](条文补录1501.lean#L530) · [32](河北省固体废物污染环境防治条例.lean#L42) · [第 33 条 · 义务](行为规范004.lean#L769) · [第 34 条 · 层级职责核对](条文补录4701.lean#L163) · [第 35 条 · 义务](行为规范004.lean#L773) · [第 36 条 · 义务](行为规范004.lean#L777) · [第 37 条 · 义务](行为规范004.lean#L781) · [第 38 条 · 义务](行为规范004.lean#L785) · [第 39 条 · 义务](行为规范004.lean#L789) · [第 40 条 · 县级以上职责](条文补录701.lean#L976) · [第 41 条 · 义务](行为规范004.lean#L793) · [第 42 条 · 义务](行为规范004.lean#L797) · [第 43 条 · 义务](行为规范004.lean#L801) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 45 条 · 管理制度、保护对象和法定职责的列举范围](条文补录46301.lean#L7) · [第 46 条 · 条件义务](条文补录401.lean#L756) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 48 条 · 义务](行为规范004.lean#L805) · [第 49 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 51 条 · 条件义务](条文补录401.lean#L769) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 55 条 · 职责分工事项](条文补录801.lean#L401) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 57 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 58 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 60 条 · 义务](行为规范004.lean#L809) · [第 61 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 62 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 63 条 · 义务](行为规范004.lean#L813) · [第 64 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 65 条 · 任一情形](条文补录001.lean#L1905) · [第 66 条 · 罚款区间](条文补录001.lean#L1923) · [第 67 条 · 罚款区间](数值规则.lean#L545) · [第 68 条 · 罚款区间](条文补录001.lean#L1936) · [第 69 条 · 罚款区间](条文补录001.lean#L1950) · [第 70 条 · 罚款区间](条文补录001.lean#L1965) · [第 71 条 · 法律行政法规转致](条文补录1001.lean#L572) · [第 72 条 · 何时开始施行](条文补录14202.lean#L568) |
| [河北省国土保护和治理条例](原文/河北省国土保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea) | 65 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L585) · [第 3 条 · 并列原则核对](条文补录1401.lean#L377) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 5 条 · 职责分工事项](条文补录801.lean#L416) · [第 6 条 · 义务](行为规范004.lean#L820) · [第 7 条 · 普遍禁止](条文补录701.lean#L989) · [第 8 条 · 义务](行为规范004.lean#L824) · [第 9 条 · 义务](行为规范004.lean#L828) · [第 10 条 · 义务](行为规范004.lean#L832) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 12 条 · 并列行为核对](条文补录2301.lean#L362) · [13](河北省国土保护和治理条例.lean#L11) · [第 14 条 · 层级履行核对](条文补录4701.lean#L178) · [第 15 条 · 义务](行为规范004.lean#L836) · [第 16 条 · 义务](行为规范004.lean#L840) · [第 17 条 · 义务](行为规范004.lean#L844) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 19 条 · 义务](行为规范004.lean#L848) · [第 20 条 · 义务](行为规范004.lean#L852) · [第 21 条 · 义务](行为规范004.lean#L856) · [第 22 条 · 义务](行为规范004.lean#L860) · [第 23 条 · 义务](行为规范004.lean#L864) · [第 24 条 · 义务](行为规范004.lean#L868) · [第 25 条 · 义务](行为规范004.lean#L872) · [第 26 条 · 并列义务](条文补录401.lean#L782) · [第 27 条 · 清单义务适用](条文补录2001.lean#L167) · [第 28 条 · 阶段义务](条文补录501.lean#L249) · [29](河北省国土保护和治理条例.lean#L27) · [第 30 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 31 条 · 义务](行为规范004.lean#L876) · [第 32 条 · 义务](行为规范004.lean#L880) · [第 33 条 · 义务](行为规范004.lean#L884) · [第 34 条 · 义务](行为规范004.lean#L888) · [第 35 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L119) · [第 36 条 · 义务](行为规范004.lean#L892) · [第 37 条 · 义务](行为规范004.lean#L896) · [第 38 条 · 同一记录办理事项核对](条文补录14201.lean#L27) · [第 39 条 · 县级以上职责](条文补录701.lean#L1002) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 41 条 · 适用语境与选择办理](条文补录13801.lean#L164) · [第 42 条 · 主体权利行使](条文补录901.lean#L467) · [第 43 条 · 义务](行为规范004.lean#L900) · [第 44 条 · 义务](行为规范004.lean#L904) · [第 45 条 · 义务](行为规范004.lean#L908) · [第 46 条 · 义务](行为规范004.lean#L912) · [第 47 条 · 阶段义务](条文补录501.lean#L262) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 49 条 · 义务](行为规范004.lean#L916) · [第 50 条 · 可选申请及提议](条文补录3101.lean#L390) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 52 条 · 责任承担和处理环节的核对](条文补录32302.lean#L8) · [第 53 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L227) · [第 54 条 · 倍数罚款](条文补录101.lean#L832) · [第 55 条 · 分句条件义务](条文补录601.lean#L612) · [第 56 条 · 罚款区间](数值规则.lean#L558) · [第 57 条 · 罚款区间](条文补录001.lean#L1978) · [第 58 条 · 倍数罚款](条文补录101.lean#L847) · [第 59 条 · 罚款区间](条文补录001.lean#L1993) · [第 60 条 · 罚款区间](条文补录001.lean#L2007) · [第 61 条 · 条件许可行为](条文补录901.lean#L480) · [第 62 条 · 罚款区间](条文补录001.lean#L2022) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 64 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 65 条 · 何时开始施行](条文补录14202.lean#L582) |
| [河北省国家机关联系省人民代表大会代表办法](原文/河北省国家机关联系省人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 3 条 · 义务](行为规范001.lean#L683) · [第 4 条 · 条件许可行为](条文补录901.lean#L493) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 6 条 · 阶段义务](条文补录501.lean#L275) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 8 条 · 及时办理](条文补录1201.lean#L637) · [第 9 条 · 办理程度核对](条文补录2501.lean#L273) · [第 10 条 · 在字限定与同案行为核对](条文补录8101.lean#L131) · [第 11 条 · 义务](行为规范001.lean#L687) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 14 条 · 条件许可行为](条文补录901.lean#L506) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 16 条 · 前件和对应事项之同时办理](条文补录19501.lean#L152) · [第 17 条 · 义务](行为规范001.lean#L691) · [第 18 条 · 直接负责事项](条文补录801.lean#L431) · [第 19 条 · 阶段义务](条文补录501.lean#L288) · [第 20 条 · 义务](行为规范001.lean#L695) · [第 21 条 · 当时履责分支核对](条文补录3701.lean#L334) · [第 22 条 · 义务](行为规范001.lean#L699) · [第 23 条 · 两处明示条件及对应事项核对](条文补录14807.lean#L12) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 25 条 · 条件许可行为](条文补录901.lean#L519) · [第 26 条 · 本地机关的归属和特定职务](条文补录31401.lean#L153) · [第 27 条 · 并列两项任务](条文补录1101.lean#L468) · [第 28 条 · 结合特定情况办理](条文补录1801.lean#L207) · [29](河北省国家机关联系省人民代表大会代表办法.lean#L11) · [30](河北省国家机关联系省人民代表大会代表办法.lean#L30) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L506) · [第 33 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 34 条 · 可选行为记录](条文补录9901.lean#L145) · [第 35 条 · 办理管理主体](条文补录2201.lean#L415) · [第 36 条 · 何时开始施行](条文补录14202.lean#L596) |
| [河北省国民经济和社会发展计划审查监督条例](原文/河北省国民经济和社会发展计划审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c) | 53 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 许可条件与方式](条文补录2101.lean#L519) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L404) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 9 条 · 义务](行为规范004.lean#L923) · [第 10 条 · 义务](行为规范004.lean#L927) · [第 11 条 · 办理程度核对](条文补录2501.lean#L286) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 13 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 16 条 · 清单义务适用](条文补录2001.lean#L181) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L432) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 19 条 · 清单义务适用](条文补录2001.lean#L195) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L446) · [第 21 条 · 日数余量](条文补录001.lean#L2036) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 24 条 · 分项义务](条文补录301.lean#L895) · [第 25 条 · 义务](行为规范004.lean#L931) · [第 26 条 · 义务](行为规范004.lean#L935) · [第 27 条 · 义务](行为规范004.lean#L939) · [第 28 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L460) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 31 条 · 义务](行为规范004.lean#L943) · [第 32 条 · 义务](行为规范004.lean#L947) · [第 33 条 · 义务](行为规范004.lean#L951) · [第 34 条 · 层级履行核对](条文补录4701.lean#L193) · [35](河北省国民经济和社会发展计划审查监督条例.lean#L11) · [第 36 条 · 义务](行为规范004.lean#L955) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 38 条 · 主体许可行为](条文补录901.lean#L532) · [第 39 条 · 义务](行为规范004.lean#L959) · [第 40 条 · 可选行为记录](条文补录9901.lean#L164) · [第 41 条 · 期限余量](数值规则.lean#L571) · [第 42 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 44 条 · 并列行为核对](条文补录2301.lean#L376) · [第 45 条 · 义务](行为规范004.lean#L963) · [第 46 条 · 列举事项的分项归属](条文补录12801.lean#L182) · [第 47 条 · 分项义务](条文补录301.lean#L914) · [第 48 条 · 报告报送要求](条文补录2401.lean#L180) · [49](河北省国民经济和社会发展计划审查监督条例.lean#L27) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 51 条 · 责任转致核对](条文补录3301.lean#L68) · [第 52 条 · 可选参照与事项核对](条文补录8501.lean#L207) · [第 53 条 · 何时开始施行](条文补录14202.lean#L613) |
| [河北省国防教育条例](原文/河北省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a) | 25 | [第 1 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L10) · [第 2 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L7) · [第 3 条 · 教育方式结合与方针要素](条文补录32501.lean#L8) · [第 4 条 · 公民教育的权利及义务并存](条文补录32502.lean#L8) · [第 5 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 6 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L9) · [第 7 条 · 有关部门协作的角色与方向](条文补录32902.lean#L9) · [第 8 条 · 同一事项的多项并列要求](条文补录32011.lean#L8) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L8) · [第 10 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L58) · [第 11 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L27) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [13](河北省国防教育条例.lean#L11) · [第 14 条 · 条款指定单位与人员的关系](条文补录32901.lean#L48) · [第 15 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L48) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 17 条 · 义务](行为规范001.lean#L706) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 19 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L68) · [第 20 条 · 培训机构的课程安排](条文补录40202.lean#L7) · [第 21 条 · 义务](行为规范001.lean#L710) · [22](河北省国防教育条例.lean#L31) · [第 23 条 · 并列处理与改正命令](条文补录32303.lean#L8) · [第 24 条 · 本法规的违反与遵守](条文补录32601.lean#L8) · [第 25 条 · 何时开始施行](条文补录32003.lean#L14) |
| [河北省土地管理条例](原文/河北省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L933) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 4 条 · 义务](行为规范004.lean#L970) · [第 5 条 · 职责分工事项](条文补录801.lean#L461) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 11 条 · 组织实施主体](条文补录2201.lean#L428) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 13 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 14 条 · 条件义务](条文补录401.lean#L795) · [第 15 条 · 义务](行为规范004.lean#L974) · [第 16 条 · 义务](行为规范004.lean#L978) · [第 17 条 · 办理程度核对](条文补录2501.lean#L312) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 19 条 · 义务](行为规范004.lean#L982) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L785) · [第 21 条 · 条件义务](条文补录401.lean#L808) · [第 22 条 · 条件义务](条文补录401.lean#L821) · [第 23 条 · 义务](行为规范004.lean#L986) · [第 24 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 25 条 · 义务](行为规范004.lean#L990) · [第 26 条 · 分句条件义务](条文补录601.lean#L625) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L474) · [28](河北省土地管理条例.lean#L11) · [第 29 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 30 条 · 数量下限](条文补录101.lean#L861) · [第 31 条 · 条件义务](条文补录401.lean#L834) · [第 32 条 · 义务](行为规范004.lean#L994) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 35 条 · 后续时点下的义务记录](条文补录12301.lean#L30) · [第 36 条 · 条件禁止](条文补录401.lean#L847) · [第 37 条 · 工作日数余量](条文补录001.lean#L2049) · [第 38 条 · 义务](行为规范004.lean#L998) · [第 39 条 · 义务](行为规范004.lean#L1002) · [第 40 条 · 按项核对可选方式](条文补录9301.lean#L471) · [第 41 条 · 条件义务](条文补录401.lean#L860) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 43 条 · 分句条件义务](条文补录601.lean#L651) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 45 条 · 数量上限](条文补录101.lean#L873) · [第 46 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 48 条 · 工作日数余量](条文补录001.lean#L2064) · [第 49 条 · 鼓励事项](条文补录1501.lean#L544) · [第 50 条 · 规划方案核对](条文补录1401.lean#L390) · [第 51 条 · 县级以上职责](条文补录701.lean#L1015) · [52](河北省土地管理条例.lean#L36) · [第 53 条 · 列举条件择一核对](条文补录4201.lean#L249) · [第 54 条 · 任一情形](条文补录001.lean#L2079) · [第 55 条 · 鼓励事项](条文补录1501.lean#L558) · [第 56 条 · 明示办理机关与程序步骤](条文补录29201.lean#L98) · [第 57 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 58 条 · 义务](行为规范004.lean#L1006) · [第 59 条 · 期限余量](数值规则.lean#L585) · [第 60 条 · 前件和对应事项之事后办理](条文补录19501.lean#L170) · [第 61 条 · 职责分工事项](条文补录801.lean#L476) · [第 62 条 · 前件和对应事项之同时办理](条文补录19501.lean#L188) · [第 63 条 · 义务](行为规范004.lean#L1010) · [第 64 条 · 逐项权限核对](条文补录4301.lean#L140) · [第 65 条 · 义务](行为规范004.lean#L1014) · [第 66 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 68 条 · 罚款区间](条文补录001.lean#L2095) · [第 69 条 · 日数余量](条文补录001.lean#L2109) · [第 70 条 · 倍数罚款](条文补录101.lean#L885) · [第 71 条 · 责令限期改正事项核对](条文补录8901.lean#L71) · [第 72 条 · 列举行为处分核对](条文补录3401.lean#L110) · [第 73 条 · 何时开始施行](条文补录001.lean#L2122) |
| [河北省土壤污染防治条例](原文/河北省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L949) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 明示途径核对](条文补录2701.lean#L207) · [第 5 条 · 义务](行为规范004.lean#L1021) · [第 6 条 · 义务](行为规范004.lean#L1025) · [第 7 条 · 义务](行为规范004.lean#L1029) · [第 8 条 · 义务](行为规范004.lean#L1033) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 10 条 · 义务](行为规范004.lean#L1037) · [第 11 条 · 条件义务](条文补录401.lean#L873) · [第 12 条 · 并列行为核对](条文补录2301.lean#L390) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L532) · [第 14 条 · 义务](行为规范004.lean#L1041) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 16 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L33) · [第 17 条 · 义务](行为规范004.lean#L1045) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 20 条 · 义务](行为规范004.lean#L1049) · [第 21 条 · 分项义务](条文补录301.lean#L966) · [第 22 条 · 义务](行为规范004.lean#L1053) · [第 23 条 · 登记备案要求](条文补录2401.lean#L193) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 25 条 · 义务](行为规范004.lean#L1057) · [第 26 条 · 分句条件义务](条文补录601.lean#L664) · [第 27 条 · 县级以上职责](条文补录701.lean#L1028) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 29 条 · 鼓励事项](条文补录1501.lean#L572) · [第 30 条 · 加强工作](条文补录1701.lean#L194) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 33 条 · 规定要求核对](条文补录1401.lean#L403) · [第 34 条 · 主体许可行为](条文补录901.lean#L545) · [第 35 条 · 并列行为核对](条文补录2301.lean#L404) · [第 36 条 · 编制文件](条文补录1601.lean#L493) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 39 条 · 期间履责分支核对](条文补录3701.lean#L348) · [第 40 条 · 条件义务](条文补录401.lean#L886) · [第 41 条 · 各级职责](条文补录701.lean#L1041) · [第 42 条 · 并列行为核对](条文补录2301.lean#L418) · [第 43 条 · 立即办理](条文补录1201.lean#L650) · [第 44 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 45 条 · 会同办理](条文补录1201.lean#L663) · [第 46 条 · 义务](行为规范004.lean#L1061) · [第 47 条 · 会同办理](条文补录1201.lean#L676) · [第 48 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 49 条 · 并列义务](条文补录401.lean#L899) · [第 50 条 · 会同办理](条文补录1201.lean#L689) · [第 51 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 53 条 · 义务](行为规范004.lean#L1065) · [第 54 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 55 条 · 阶段义务](条文补录501.lean#L301) · [第 56 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 57 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 58 条 · 逐项权限核对](条文补录4301.lean#L172) · [第 59 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 61 条 · 分句条件义务](条文补录601.lean#L703) · [第 62 条 · 义务](行为规范004.lean#L1069) · [第 63 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 64 条 · 义务](行为规范004.lean#L1073) · [第 65 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L61) · [66](河北省土壤污染防治条例.lean#L11) · [第 67 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 68 条 · 义务](行为规范004.lean#L1077) · [第 69 条 · 义务](行为规范004.lean#L1081) · [第 70 条 · 义务](行为规范004.lean#L1085) · [71](河北省土壤污染防治条例.lean#L35) · [第 72 条 · 义务](行为规范004.lean#L1089) · [第 73 条 · 条件禁止](条文补录401.lean#L912) · [第 74 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L28) · [第 75 条 · 罚款区间](条文补录001.lean#L2135) · [第 76 条 · 罚款区间](条文补录001.lean#L2148) · [第 77 条 · 罚款区间](数值规则.lean#L600) · [第 78 条 · 法律行政法规转致](条文补录1001.lean#L624) · [第 79 条 · 何时开始施行](条文补录14202.lean#L627) |
| [河北省在职职工教育条例](原文/河北省在职职工教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5) | 18 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 5 条 · 义务](行为规范001.lean#L717) · [第 6 条 · 并列义务](条文补录401.lean#L925) · [第 7 条 · 清单义务适用](条文补录2001.lean#L209) · [第 8 条 · 义务](行为规范001.lean#L721) · [第 9 条 · 义务](行为规范001.lean#L725) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L715) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L246) · [13](河北省在职职工教育条例.lean#L11) · [第 14 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L87) · [15](河北省在职职工教育条例.lean#L28) · [第 16 条 · 责令事项核对](条文补录2601.lean#L68) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 18 条 · 何时开始施行](条文补录14202.lean#L641) |
| [河北省地下水管理条例](原文/河北省地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 地域和事项](条文补录301.lean#L987) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 义务](行为规范005.lean#L12) · [第 6 条 · 义务](行为规范005.lean#L16) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 8 条 · 办理程度核对](条文补录2501.lean#L351) · [第 9 条 · 协调关系核对](条文补录2701.lean#L259) · [第 10 条 · 组织开展职责核对](条文补录2801.lean#L338) · [第 11 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L258) · [第 12 条 · 义务](行为规范005.lean#L20) · [第 13 条 · 分句条件义务](条文补录601.lean#L716) · [第 14 条 · 义务](行为规范005.lean#L24) · [第 15 条 · 义务](行为规范005.lean#L28) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 办理程度核对](条文补录2501.lean#L364) · [18](河北省地下水管理条例.lean#L11) · [第 19 条 · 义务](行为规范005.lean#L32) · [第 20 条 · 分句条件义务](条文补录601.lean#L729) · [第 21 条 · 任一情形](条文补录001.lean#L2161) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 23 条 · 条件义务](条文补录401.lean#L938) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 26 条 · 义务](行为规范005.lean#L36) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L506) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L191) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 31 条 · 义务](行为规范005.lean#L40) · [第 32 条 · 义务](行为规范005.lean#L44) · [第 33 条 · 义务](行为规范005.lean#L48) · [第 34 条 · 义务](行为规范005.lean#L52) · [第 35 条 · 义务](行为规范005.lean#L56) · [第 36 条 · 条件义务](条文补录401.lean#L951) · [第 37 条 · 县级以上职责](条文补录701.lean#L1054) · [第 38 条 · 义务](行为规范005.lean#L60) · [第 39 条 · 并列两项任务](条文补录1101.lean#L481) · [第 40 条 · 义务](行为规范005.lean#L64) · [第 41 条 · 义务](行为规范005.lean#L68) · [第 42 条 · 期限余量](数值规则.lean#L613) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 44 条 · 分句条件义务](条文补录601.lean#L755) · [第 45 条 · 义务](行为规范005.lean#L72) · [第 46 条 · 义务](行为规范005.lean#L76) · [第 47 条 · 义务](行为规范005.lean#L80) · [第 48 条 · 并列义务](条文补录401.lean#L964) · [第 49 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L637) · [52](河北省地下水管理条例.lean#L36) · [第 53 条 · 何时开始施行](条文补录14202.lean#L658) |
| [河北省地方立法条例](原文/河北省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934) | 95 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 分项义务](条文补录301.lean#L1004) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 5 条 · 义务](行为规范005.lean#L87) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L488) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 8 条 · 行使条件与依据](条文补录2101.lean#L545) · [第 9 条 · 条件义务](条文补录401.lean#L977) · [第 10 条 · 可选决策程序](条文补录3101.lean#L488) · [第 11 条 · 办理程度核对](条文补录2501.lean#L377) · [第 12 条 · 职责分工事项](条文补录801.lean#L506) · [第 13 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 14 条 · 明示途径核对](条文补录2701.lean#L285) · [第 15 条 · 义务](行为规范005.lean#L91) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 17 条 · 制定编制主体](条文补录2201.lean#L441) · [第 18 条 · 阶段义务](条文补录501.lean#L314) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 20 条 · 义务](行为规范005.lean#L95) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 23 条 · 并列行为核对](条文补录2301.lean#L432) · [第 24 条 · 条件义务](条文补录401.lean#L990) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L502) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 派员职责核对](条文补录2801.lean#L351) · [30](河北省地方立法条例.lean#L11) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L516) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L530) · [第 34 条 · 过半数](条文补录101.lean#L899) · [第 35 条 · 公告发布主体](条文补录2201.lean#L454) · [第 36 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 38 条 · 阶段义务](条文补录501.lean#L327) · [第 39 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L544) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 43 条 · 派员职责核对](条文补录2801.lean#L364) · [第 44 条 · 分句条件义务](条文补录601.lean#L768) · [第 45 条 · 阶段义务](条文补录501.lean#L340) · [第 46 条 · 报告报送要求](条文补录2401.lean#L206) · [第 47 条 · 数量下限](条文补录101.lean#L912) · [第 48 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 49 条 · 列举事项的分项归属](条文补录12801.lean#L199) · [第 50 条 · 事前授权分支核对](条文补录3701.lean#L362) · [第 51 条 · 过半数](条文补录101.lean#L923) · [第 52 条 · 可选办理方式](条文补录3101.lean#L558) · [第 53 条 · 可选决策程序](条文补录3101.lean#L572) · [第 54 条 · 公告发布主体](条文补录2201.lean#L467) · [55](河北省地方立法条例.lean#L26) · [第 56 条 · 阶段义务](条文补录501.lean#L353) · [第 57 条 · 决定审批主体](条文补录2201.lean#L480) · [第 58 条 · 条件许可行为](条文补录901.lean#L558) · [第 59 条 · 条件义务](条文补录401.lean#L1003) · [第 60 条 · 期限余量](数值规则.lean#L627) · [第 61 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 62 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 63 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 64 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 65 条 · 决定审批主体](条文补录2201.lean#L493) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L165) · [第 67 条 · 过半数](条文补录101.lean#L938) · [第 68 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 69 条 · 解释与相应法规同等效力](条文补录37101.lean#L6) · [第 70 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 71 条 · 许可条件与依据](条文补录2101.lean#L584) · [第 72 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 73 条 · 义务](行为规范005.lean#L99) · [第 74 条 · 条件义务](条文补录401.lean#L1016) · [第 75 条 · 明列依据与可选行为核对](条文补录7401.lean#L206) · [第 76 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 77 条 · 登记备案要求](条文补录2401.lean#L219) · [第 78 条 · 阶段义务](条文补录501.lean#L366) · [第 79 条 · 及时办理](条文补录1201.lean#L741) · [第 80 条 · 日数余量](条文补录001.lean#L2184) · [第 81 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 82 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 83 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 84 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 85 条 · 任一情形](条文补录001.lean#L2200) · [第 86 条 · 义务](行为规范005.lean#L103) · [第 87 条 · 及时办理](条文补录1201.lean#L754) · [第 88 条 · 条件义务](条文补录401.lean#L1029) · [第 89 条 · 日数余量](条文补录001.lean#L2218) · [第 90 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 91 条 · 会同办理](条文补录1201.lean#L767) · [第 92 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 93 条 · 办理程度核对](条文补录2501.lean#L390) · [第 94 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 95 条 · 何时开始施行](条文补录14202.lean#L672) |
| [河北省地方金融监督管理条例](原文/河北省地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L282) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 加强工作](条文补录1701.lean#L207) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L1042) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 9 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 10 条 · 义务](行为规范005.lean#L110) · [第 11 条 · 条件义务](条文补录401.lean#L1055) · [第 12 条 · 义务](行为规范005.lean#L114) · [第 13 条 · 分项义务](条文补录301.lean#L1025) · [第 14 条 · 全部条件](条文补录001.lean#L2233) · [第 15 条 · 义务](行为规范005.lean#L118) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L161) · [第 17 条 · 比例上限](条文补录101.lean#L951) · [第 18 条 · 禁止行为](条文补录001.lean#L2253) · [19](河北省地方金融监督管理条例.lean#L11) · [第 20 条 · 比例上限](条文补录101.lean#L972) · [21](河北省地方金融监督管理条例.lean#L41) · [第 22 条 · 制定编制主体](条文补录2201.lean#L506) · [第 23 条 · 县级以上职责](条文补录701.lean#L1067) · [第 24 条 · 义务](行为规范005.lean#L122) · [第 25 条 · 地方金融风险提示与重点监控](条文补录38602.lean#L7) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L176) · [第 27 条 · 义务](行为规范005.lean#L126) · [第 28 条 · 禁止](行为规范005.lean#L130) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 30 条 · 义务](行为规范005.lean#L134) · [第 31 条 · 义务](行为规范005.lean#L138) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 33 条 · 数量下限](条文补录101.lean#L991) · [第 34 条 · 义务](行为规范005.lean#L142) · [第 35 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 36 条 · 罚款区间](条文补录001.lean#L2274) · [第 37 条 · 罚款区间](条文补录001.lean#L2290) · [第 38 条 · 罚款区间](条文补录001.lean#L2307) · [第 39 条 · 罚款区间](条文补录001.lean#L2320) · [第 40 条 · 罚款区间](条文补录001.lean#L2334) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L291) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 43 条 · 罚款区间](数值规则.lean#L642) · [第 44 条 · 何时开始施行](条文补录001.lean#L2347) |
| [河北省地方铁路条例](原文/河北省地方铁路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L300) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 职责分工事项](条文补录801.lean#L521) · [第 4 条 · 义务](行为规范005.lean#L149) · [第 5 条 · 义务](行为规范005.lean#L153) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 7 条 · 规划方案核对](条文补录1401.lean#L429) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 9 条 · 分句条件义务](条文补录601.lean#L781) · [10](河北省地方铁路条例.lean#L11) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 13 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L30) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 16 条 · 规定要求核对](条文补录1401.lean#L442) · [第 17 条 · 事后禁令分支核对](条文补录3701.lean#L376) · [第 18 条 · 条件义务](条文补录401.lean#L1068) · [第 19 条 · 条件禁止](条文补录401.lean#L1081) · [第 20 条 · 全部条件](条文补录001.lean#L2360) · [第 21 条 · 期限余量](数值规则.lean#L655) · [第 22 条 · 日数余量](条文补录001.lean#L2375) · [第 23 条 · 日数余量](条文补录001.lean#L2388) · [第 24 条 · 义务](行为规范005.lean#L157) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L403) · [第 26 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 27 条 · 义务](行为规范005.lean#L161) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L176) · [第 34 条 · 义务](行为规范005.lean#L165) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 36 条 · 义务](行为规范005.lean#L169) · [第 37 条 · 义务](行为规范005.lean#L173) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L305) · [第 39 条 · 条件义务](条文补录401.lean#L1094) · [第 40 条 · 罚款区间](条文补录001.lean#L2402) · [41](河北省地方铁路条例.lean#L28) · [第 42 条 · 罚款区间](条文补录001.lean#L2415) · [第 43 条 · 责令事项核对](条文补录2601.lean#L82) · [第 44 条 · 责令事项核对](条文补录2601.lean#L96) · [第 45 条 · 何时开始施行](条文补录14202.lean#L686) |
| [河北省地热资源管理条例](原文/河北省地热资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L318) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [3](河北省地热资源管理条例.lean#L11) · [第 4 条 · 制定编制主体](条文补录2201.lean#L519) · [第 5 条 · 并列原则核对](条文补录1401.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L536) · [第 7 条 · 分句条件义务](条文补录601.lean#L807) · [8](河北省地热资源管理条例.lean#L30) · [第 9 条 · 清单义务适用](条文补录2001.lean#L223) · [第 10 条 · 日数余量](条文补录001.lean#L2428) · [第 11 条 · 县级以上职责](条文补录701.lean#L1080) · [第 12 条 · 条件义务](条文补录401.lean#L1107) · [第 13 条 · 阶段义务](条文补录501.lean#L379) · [第 14 条 · 期限余量](数值规则.lean#L669) · [第 15 条 · 条件义务](条文补录401.lean#L1120) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 17 条 · 县级以上职责](条文补录701.lean#L1093) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 20 条 · 制定文件](条文补录1601.lean#L519) · [第 21 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L245) · [第 22 条 · 日数余量](条文补录001.lean#L2441) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 25 条 · 罚款区间](条文补录001.lean#L2455) · [第 26 条 · 依法履行事项核对](条文补录5501.lean#L54) · [第 27 条 · 何时开始施行](条文补录14202.lean#L700) |
| [河北省地质勘查管理条例](原文/河北省地质勘查管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 并列原则核对](条文补录1401.lean#L468) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 阶段义务](条文补录501.lean#L392) · [第 6 条 · 两项禁止](条文补录601.lean#L820) · [第 7 条 · 并列行为核对](条文补录2301.lean#L446) · [第 8 条 · 全部条件](条文补录001.lean#L2475) · [第 9 条 · 期限余量](数值规则.lean#L682) · [第 10 条 · 条件义务](条文补录401.lean#L1133) · [第 11 条 · 制度运行与推行核对](条文补录14814.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L833) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 14 条 · 清单义务适用](条文补录2001.lean#L237) · [第 15 条 · 日数余量](条文补录001.lean#L2491) · [16](河北省地质勘查管理条例.lean#L11) · [第 17 条 · 禁止](行为规范005.lean#L180) · [第 18 条 · 数量上限](条文补录101.lean#L1009) · [第 19 条 · 日数余量](条文补录001.lean#L2505) · [20](河北省地质勘查管理条例.lean#L31) · [第 21 条 · 可选办理方式](条文补录3101.lean#L586) · [第 22 条 · 日数余量](条文补录001.lean#L2518) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L597) · [第 24 条 · 日数余量](条文补录001.lean#L2532) · [第 25 条 · 义务](行为规范005.lean#L184) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 28 条 · 并列行为核对](条文补录2301.lean#L460) · [第 29 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 30 条 · 条件下的两项禁止](条文补录601.lean#L846) · [第 31 条 · 分句条件禁止](条文补录601.lean#L859) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 35 条 · 全部条件](条文补录001.lean#L2547) · [第 36 条 · 符合要求核对](条文补录3801.lean#L96) · [第 37 条 · 清单义务适用](条文补录2001.lean#L251) · [第 38 条 · 日数余量](条文补录001.lean#L2565) · [第 39 条 · 前件和对应事项之事后办理](条文补录19501.lean#L242) · [第 40 条 · 罚款区间](条文补录001.lean#L2581) · [第 41 条 · 罚款区间](条文补录001.lean#L2598) · [第 42 条 · 罚款区间](条文补录002.lean#L14) · [第 43 条 · 限期指令核对](条文补录2601.lean#L110) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 45 条 · 罚款区间](条文补录002.lean#L31) · [第 46 条 · 前件合读与禁止行为](条文补录15301.lean#L857) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 48 条 · 条件许可行为](条文补录901.lean#L571) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 51 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 53 条 · 何时开始施行](条文补录14202.lean#L714) |
| [河北省地震安全性评价管理条例](原文/河北省地震安全性评价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b) | 20 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 直接负责事项](条文补录801.lean#L566) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [5](河北省地震安全性评价管理条例.lean#L11) · [6](河北省地震安全性评价管理条例.lean#L34) · [第 7 条 · 全部条件](条文补录002.lean#L44) · [第 8 条 · 普遍禁止](条文补录701.lean#L1106) · [第 9 条 · 分项义务](条文补录301.lean#L1045) · [第 10 条 · 阶段义务](条文补录501.lean#L405) · [第 11 条 · 期限余量](数值规则.lean#L695) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L416) · [第 14 条 · 县级以上职责](条文补录701.lean#L1119) · [第 15 条 · 义务](行为规范005.lean#L191) · [第 16 条 · 义务](行为规范005.lean#L195) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L347) · [第 18 条 · 任一情形](条文补录002.lean#L59) · [第 19 条 · 罚款区间](条文补录002.lean#L74) · [第 20 条 · 何时开始施行](条文补录14202.lean#L731) |
| [河北省城乡生活垃圾分类管理条例](原文/河北省城乡生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa) | 67 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L354) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 4 条 · 义务](行为规范005.lean#L202) · [第 5 条 · 义务](行为规范005.lean#L206) · [第 6 条 · 县级以上职责](条文补录701.lean#L1132) · [第 7 条 · 明示途径核对](条文补录2701.lean#L324) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 9 条 · 县级以上职责](条文补录701.lean#L1145) · [第 10 条 · 义务](行为规范005.lean#L210) · [第 11 条 · 义务](行为规范005.lean#L214) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L377) · [第 13 条 · 并列原则核对](条文补录1401.lean#L481) · [第 14 条 · 条件义务](条文补录401.lean#L1146) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 16 条 · 条件义务](条文补录401.lean#L1159) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 18 条 · 义务](行为规范005.lean#L218) · [第 19 条 · 县级以上职责](条文补录701.lean#L1158) · [20](河北省城乡生活垃圾分类管理条例.lean#L11) · [第 21 条 · 县级以上职责](条文补录701.lean#L1171) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 26 条 · 机构身份与应办事项记录](条文补录14818.lean#L10) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L1184) · [第 29 条 · 分项义务](条文补录301.lean#L1065) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 31 条 · 规定要求核对](条文补录1401.lean#L494) · [32](河北省城乡生活垃圾分类管理条例.lean#L27) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 34 条 · 分项义务](条文补录301.lean#L1085) · [第 35 条 · 条件权利行使](条文补录901.lean#L584) · [第 36 条 · 将字限定与同案行为核对](条文补录8101.lean#L191) · [第 37 条 · 分项义务](条文补录301.lean#L1107) · [第 38 条 · 县级以上职责](条文补录701.lean#L1197) · [第 39 条 · 义务](行为规范005.lean#L222) · [第 40 条 · 义务](行为规范005.lean#L226) · [第 41 条 · 义务](行为规范005.lean#L230) · [第 42 条 · 义务](行为规范005.lean#L234) · [第 43 条 · 义务](行为规范005.lean#L238) · [第 44 条 · 义务](行为规范005.lean#L242) · [第 45 条 · 并列两项任务](条文补录1101.lean#L494) · [第 46 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 48 条 · 义务](行为规范005.lean#L246) · [第 49 条 · 义务](行为规范005.lean#L250) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 52 条 · 义务](行为规范005.lean#L254) · [第 53 条 · 分句条件义务](条文补录601.lean#L898) · [第 54 条 · 主体许可行为](条文补录901.lean#L597) · [第 55 条 · 义务](行为规范005.lean#L258) · [第 56 条 · 主体权利行使](条文补录901.lean#L610) · [第 57 条 · 义务](行为规范005.lean#L262) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 59 条 · 罚款区间](条文补录002.lean#L87) · [第 60 条 · 罚款区间](条文补录002.lean#L100) · [第 61 条 · 罚款区间](数值规则.lean#L708) · [第 62 条 · 罚款区间](条文补录002.lean#L113) · [第 63 条 · 罚款区间](条文补录002.lean#L126) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 65 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L92) · [第 66 条 · 明示办理依据和办理记录](条文补录10901.lean#L182) · [第 67 条 · 何时开始施行](条文补录14202.lean#L745) |
| [河北省城乡规划条例](原文/河北省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd) | 87 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L372) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 并列原则核对](条文补录1401.lean#L507) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 7 条 · 义务](行为规范005.lean#L269) · [第 8 条 · 直接负责事项](条文补录801.lean#L581) · [第 9 条 · 各级职责](条文补录701.lean#L1210) · [第 10 条 · 分句条件义务](条文补录601.lean#L911) · [第 11 条 · 县级以上职责](条文补录701.lean#L1223) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L636) · [第 13 条 · 决定审批主体](条文补录2201.lean#L532) · [第 14 条 · 村庄不另编规划的情形](条文补录38603.lean#L7) · [第 15 条 · 阶段义务](条文补录501.lean#L418) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 20 条 · 规定要求核对](条文补录1401.lean#L520) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 23 条 · 开展活动](条文补录1701.lean#L220) · [第 24 条 · 义务](行为规范005.lean#L273) · [第 25 条 · 阶段义务](条文补录501.lean#L431) · [第 26 条 · 编制文件](条文补录1601.lean#L532) · [第 27 条 · 数量下限](条文补录101.lean#L1021) · [28](河北省城乡规划条例.lean#L11) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 31 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 32 条 · 实际情况和需要核对](条文补录7401.lean#L236) · [第 33 条 · 条件义务](条文补录401.lean#L1172) · [第 34 条 · 普遍禁止](条文补录701.lean#L1236) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 36 条 · 条件义务](条文补录401.lean#L1185) · [第 37 条 · 义务](行为规范005.lean#L277) · [第 38 条 · 组织活动](条文补录1701.lean#L233) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 40 条 · 选择表述中的任一活动记录](条文补录35001.lean#L10) · [第 41 条 · 工作日数余量](条文补录002.lean#L141) · [第 42 条 · 义务](行为规范005.lean#L281) · [第 43 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 44 条 · 同一记录办理事项核对](条文补录14803.lean#L27) · [第 45 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 46 条 · 条件义务](条文补录401.lean#L1198) · [第 47 条 · 禁止](行为规范005.lean#L285) · [第 48 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 49 条 · 指定事件之后的办理记录](条文补录14811.lean#L10) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 53 条 · 机构身份与应办事项记录](条文补录14818.lean#L28) · [第 54 条 · 转引依据与办理记录](条文补录14813.lean#L10) · [第 55 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L57) · [第 56 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 57 条 · 机构身份与应办事项记录](条文补录14818.lean#L46) · [第 58 条 · 并列行为核对](条文补录2301.lean#L474) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 61 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 62 条 · 期限余量](数值规则.lean#L721) · [第 63 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 64 条 · 规定要求核对](条文补录1401.lean#L533) · [65](河北省城乡规划条例.lean#L31) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 67 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 68 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 69 条 · 义务](行为规范005.lean#L289) · [第 70 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 71 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 72 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 73 条 · 制定编制主体](条文补录2201.lean#L545) · [第 74 条 · 义务](行为规范005.lean#L293) · [第 75 条 · 及时办理](条文补录1201.lean#L832) · [第 76 条 · 城乡规划监督资料查阅](条文补录38604.lean#L7) · [第 77 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 78 条 · 罚款区间](条文补录002.lean#L155) · [第 79 条 · 罚款区间](条文补录002.lean#L168) · [第 80 条 · 罚款区间](条文补录002.lean#L181) · [第 81 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 82 条 · 责令事项核对](条文补录2601.lean#L124) · [第 83 条 · 日数余量](条文补录002.lean#L194) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 85 条 · 制定编制主体](条文补录2201.lean#L558) · [第 86 条 · 按参照援引核对办理](条文补录9401.lean#L278) · [第 87 条 · 何时开始施行](条文补录14202.lean#L759) |
| [河北省城市地下管网条例](原文/河北省城市地下管网条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648) | 59 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L390) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 并列原则核对](条文补录1401.lean#L546) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 加强工作](条文补录1701.lean#L246) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 8 条 · 并列三项任务](条文补录1101.lean#L507) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 11 条 · 规定要求核对](条文补录1401.lean#L559) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 13 条 · 及时办理](条文补录1201.lean#L845) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L432) · [第 16 条 · 禁止](行为规范005.lean#L300) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 19 条 · 条件义务](条文补录401.lean#L1211) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 22 条 · 分项义务](条文补录301.lean#L1129) · [第 23 条 · 分项义务](条文补录301.lean#L1149) · [第 24 条 · 分项义务](条文补录301.lean#L1169) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L190) · [26](河北省城市地下管网条例.lean#L11) · [第 27 条 · 日数余量](条文补录002.lean#L208) · [第 28 条 · 条件义务](条文补录401.lean#L1224) · [第 29 条 · 数量下限](条文补录101.lean#L1033) · [第 30 条 · 义务](行为规范005.lean#L304) · [第 31 条 · 日数余量](条文补录002.lean#L222) · [第 32 条 · 衔接关系核对](条文补录2701.lean#L363) · [第 33 条 · 禁止事项正反记录核对](条文补录9701.lean#L612) · [第 34 条 · 规定要求核对](条文补录1401.lean#L572) · [第 35 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 36 条 · 义务](行为规范005.lean#L308) · [第 37 条 · 周期办理](条文补录1201.lean#L858) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 39 条 · 分项义务](条文补录301.lean#L1191) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L871) · [第 41 条 · 禁止行为](条文补录002.lean#L236) · [第 42 条 · 周期办理](条文补录1201.lean#L884) · [第 43 条 · 会同办理](条文补录1201.lean#L897) · [第 44 条 · 义务](行为规范005.lean#L312) · [第 45 条 · 条件义务](条文补录401.lean#L1237) · [第 46 条 · 日数余量](条文补录002.lean#L255) · [47](河北省城市地下管网条例.lean#L28) · [第 48 条 · 义务](行为规范005.lean#L316) · [第 49 条 · 义务](行为规范005.lean#L320) · [第 50 条 · 义务](行为规范005.lean#L324) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L361) · [第 52 条 · 任一情形](条文补录002.lean#L270) · [第 53 条 · 任一情形](条文补录002.lean#L286) · [第 54 条 · 罚款区间](条文补录002.lean#L305) · [第 55 条 · 罚款区间](数值规则.lean#L735) · [第 56 条 · 罚款区间](条文补录002.lean#L323) · [第 57 条 · 追责前提及认定核对](条文补录13701.lean#L227) · [第 58 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 59 条 · 何时开始施行](条文补录14202.lean#L773) |
| [河北省城市市容和环境卫生条例](原文/河北省城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L408) · [2](河北省城市市容和环境卫生条例.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L611) · [第 4 条 · 义务](行为规范005.lean#L331) · [第 5 条 · 义务](行为规范005.lean#L335) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 7 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 8 条 · 办理管理主体](条文补录2201.lean#L571) · [第 9 条 · 义务](行为规范005.lean#L339) · [第 10 条 · 依规办理核对](条文补录3801.lean#L138) · [第 11 条 · 义务](行为规范005.lean#L343) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 13 条 · 罚款区间](条文补录002.lean#L336) · [14](河北省城市市容和环境卫生条例.lean#L35) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 17 条 · 罚款区间](条文补录002.lean#L354) · [第 18 条 · 罚款区间](条文补录002.lean#L367) · [第 19 条 · 期限余量](数值规则.lean#L748) · [第 20 条 · 罚款区间](条文补录002.lean#L382) · [第 21 条 · 在字限定与同案行为核对](条文补录8101.lean#L206) · [第 22 条 · 罚款区间](条文补录002.lean#L397) · [第 23 条 · 可选决策程序](条文补录3101.lean#L600) · [第 24 条 · 罚款区间](条文补录002.lean#L411) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 26 条 · 义务和禁令分句分别核对](条文补录14830.lean#L28) · [第 27 条 · 义务](行为规范005.lean#L347) · [第 28 条 · 并列行为核对](条文补录2301.lean#L488) · [第 29 条 · 条件义务](条文补录401.lean#L1250) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 31 条 · 罚款区间](条文补录002.lean#L426) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L910) · [第 33 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 34 条 · 向字限定与同案行为核对](条文补录8101.lean#L221) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 36 条 · 罚款区间](条文补录002.lean#L440) · [第 37 条 · 罚款区间](条文补录002.lean#L454) · [第 38 条 · 义务](行为规范005.lean#L351) · [第 39 条 · 罚款区间](条文补录002.lean#L467) · [第 40 条 · 罚款区间](条文补录002.lean#L486) · [第 41 条 · 鼓励事项](条文补录1501.lean#L586) · [第 42 条 · 罚款区间](条文补录002.lean#L500) · [第 43 条 · 条件义务](条文补录401.lean#L1263) · [第 44 条 · 义务](行为规范005.lean#L355) · [第 45 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 46 条 · 义务](行为规范005.lean#L359) · [第 47 条 · 义务](行为规范005.lean#L363) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L138) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 50 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 51 条 · 何时开始施行](条文补录14202.lean#L787) |
| [河北省基本农田保护条例](原文/河北省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 义务](行为规范005.lean#L370) · [第 3 条 · 职责分工事项](条文补录801.lean#L626) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 5 条 · 并列行为核对](条文补录2301.lean#L502) · [6](河北省基本农田保护条例.lean#L11) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [8](河北省基本农田保护条例.lean#L31) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L102) · [第 11 条 · 阶段义务](条文补录501.lean#L444) · [第 12 条 · 单独分句中的禁止行为](条文补录16401.lean#L263) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L923) · [第 14 条 · 禁止行为](条文补录002.lean#L513) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L950) · [第 16 条 · 义务](行为规范005.lean#L374) · [第 17 条 · 义务](行为规范005.lean#L378) · [第 18 条 · 义务](行为规范005.lean#L382) · [第 19 条 · 分句条件义务](条文补录601.lean#L963) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 21 条 · 罚款区间](条文补录002.lean#L532) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 23 条 · 倍数罚款](条文补录101.lean#L1045) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 27 条 · 罚款区间](数值规则.lean#L762) · [第 28 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L198) · [第 29 条 · 列举行为行政处分核对](条文补录3401.lean#L152) · [第 30 条 · 何时开始施行](条文补录14202.lean#L801) |
| [河北省多元化解纠纷条例](原文/河北省多元化解纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3) | 71 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L426) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 4 条 · 清单义务适用](条文补录2001.lean#L265) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 8 条 · 各级职责](条文补录701.lean#L1249) · [第 9 条 · 各级职责](条文补录701.lean#L1262) · [第 10 条 · 及时办理](条文补录1201.lean#L936) · [第 11 条 · 各级职责](条文补录701.lean#L1275) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 13 条 · 义务](行为规范001.lean#L732) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 17 条 · 并列三项任务](条文补录1101.lean#L520) · [第 18 条 · 前件合读与选择办理](条文补录15301.lean#L911) · [第 19 条 · 分工和事项分别核对](条文补录14204.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L736) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 22 条 · 乡镇和街道职责](条文补录701.lean#L1288) · [第 23 条 · 义务](行为规范001.lean#L740) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 25 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L48) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 27 条 · 所据情况和办理记录](条文补录10901.lean#L199) · [第 28 条 · 分句条件义务](条文补录601.lean#L976) · [第 29 条 · 逐项权限核对](条文补录4301.lean#L188) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 31 条 · 鼓励事项](条文补录1501.lean#L600) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L929) · [第 33 条 · 可选办理方式](条文补录3101.lean#L614) · [第 34 条 · 可选行为记录](条文补录9901.lean#L183) · [第 35 条 · 义务](行为规范001.lean#L744) · [第 36 条 · 分句条件义务](条文补录601.lean#L989) · [第 37 条 · 可选办理方式](条文补录3101.lean#L628) · [第 38 条 · 可选办理方式](条文补录3101.lean#L642) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 40 条 · 单独分句中的选择办理](条文补录16401.lean#L281) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L488) · [第 42 条 · 条件义务](条文补录401.lean#L1276) · [第 43 条 · 鼓励和支持措施的记录](条文补录21101.lean#L126) · [第 44 条 · 条件义务](条文补录401.lean#L1289) · [第 45 条 · 条件义务](条文补录401.lean#L1302) · [第 46 条 · 鼓励事项](条文补录1501.lean#L614) · [第 47 条 · 可选申请及提议](条文补录3101.lean#L656) · [第 48 条 · 条件义务](条文补录401.lean#L1315) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L110) · [50](河北省多元化解纠纷条例.lean#L11) · [第 51 条 · 依法许可事项核对](条文补录5501.lean#L68) · [第 52 条 · 义务](行为规范001.lean#L748) · [第 53 条 · 为字限定与同案行为核对](条文补录8101.lean#L236) · [第 54 条 · 可选行为记录](条文补录9901.lean#L202) · [第 55 条 · 主体许可行为](条文补录901.lean#L623) · [第 56 条 · 分句条件义务](条文补录601.lean#L1015) · [第 57 条 · 各级职责](条文补录701.lean#L1301) · [第 58 条 · 义务](行为规范001.lean#L752) · [第 59 条 · 鼓励与支持事项](条文补录1501.lean#L628) · [第 60 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 61 条 · 并列三项任务](条文补录1101.lean#L533) · [第 62 条 · 义务](行为规范001.lean#L756) · [第 63 条 · 义务](行为规范001.lean#L760) · [第 64 条 · 义务](行为规范001.lean#L764) · [65](河北省多元化解纠纷条例.lean#L37) · [第 66 条 · 条件许可行为](条文补录901.lean#L636) · [第 67 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 68 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 69 条 · 列举情形择一核对](条文补录4201.lean#L389) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L403) · [第 71 条 · 何时开始施行](条文补录14202.lean#L815) |
| [河北省大气污染防治条例](原文/河北省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba) | 75 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L444) · [第 2 条 · 地域和事项](条文补录301.lean#L1213) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 4 条 · 县级以上职责](条文补录701.lean#L1314) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 义务](行为规范005.lean#L389) · [第 7 条 · 义务](行为规范005.lean#L393) · [第 8 条 · 县级以上职责](条文补录701.lean#L1327) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 10 条 · 义务](行为规范005.lean#L397) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 12 条 · 义务](行为规范005.lean#L401) · [第 13 条 · 义务](行为规范005.lean#L405) · [第 14 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L402) · [18](河北省大气污染防治条例.lean#L11) · [19](河北省大气污染防治条例.lean#L49) · [第 20 条 · 义务](行为规范005.lean#L409) · [第 21 条 · 义务](行为规范005.lean#L413) · [第 22 条 · 义务](行为规范005.lean#L417) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 24 条 · 义务](行为规范005.lean#L421) · [第 25 条 · 义务](行为规范005.lean#L425) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 27 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 28 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L24) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 30 条 · 任一情形](条文补录002.lean#L545) · [第 31 条 · 并列行为核对](条文补录2301.lean#L516) · [第 32 条 · 分句条件义务](条文补录601.lean#L1028) · [第 33 条 · 条件义务](条文补录401.lean#L1328) · [第 34 条 · 义务](行为规范005.lean#L429) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 36 条 · 并列行为核对](条文补录2301.lean#L530) · [第 37 条 · 分句条件义务](条文补录601.lean#L1041) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 39 条 · 阶段义务](条文补录501.lean#L457) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 41 条 · 义务](行为规范005.lean#L433) · [第 42 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 43 条 · 条件禁止](条文补录401.lean#L1341) · [第 44 条 · 履行时间限定核对](条文补录6201.lean#L122) · [第 45 条 · 县级以上职责](条文补录701.lean#L1340) · [第 46 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L29) · [第 47 条 · 标准规范核对](条文补录1401.lean#L585) · [第 48 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L44) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 52 条 · 义务](行为规范005.lean#L437) · [第 53 条 · 各级职责](条文补录701.lean#L1353) · [第 54 条 · 义务](行为规范005.lean#L441) · [第 55 条 · 条件义务](条文补录401.lean#L1354) · [第 56 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 57 条 · 阶段义务](条文补录501.lean#L470) · [第 58 条 · 义务](行为规范005.lean#L445) · [第 59 条 · 义务](行为规范005.lean#L449) · [第 60 条 · 义务](行为规范005.lean#L453) · [第 61 条 · 义务](行为规范005.lean#L457) · [第 62 条 · 层级权限核对](条文补录4701.lean#L208) · [第 63 条 · 并列两项任务](条文补录1101.lean#L546) · [第 64 条 · 公示公开要求](条文补录2401.lean#L232) · [第 65 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 66 条 · 主体权利行使](条文补录901.lean#L649) · [第 67 条 · 义务](行为规范005.lean#L461) · [第 68 条 · 义务](行为规范005.lean#L465) · [第 69 条 · 义务](行为规范005.lean#L469) · [第 70 条 · 条件义务](条文补录401.lean#L1367) · [第 71 条 · 可选申请及提议](条文补录3101.lean#L684) · [第 72 条 · 义务](行为规范005.lean#L473) · [第 73 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 75 条 · 何时开始施行](条文补录14202.lean#L829) |
| [河北省大运河文化遗产保护利用条例](原文/河北省大运河文化遗产保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 并列原则核对](条文补录1401.lean#L598) · [第 4 条 · 协助职责核对](条文补录2801.lean#L416) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 义务](行为规范005.lean#L480) · [第 7 条 · 义务](行为规范005.lean#L484) · [第 8 条 · 义务](行为规范005.lean#L488) · [第 9 条 · 义务](行为规范005.lean#L492) · [第 10 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 11 条 · 义务](行为规范005.lean#L496) · [第 12 条 · 义务](行为规范005.lean#L500) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 14 条 · 义务](行为规范005.lean#L504) · [第 15 条 · 义务](行为规范005.lean#L508) · [第 16 条 · 并列义务](条文补录401.lean#L1380) · [第 17 条 · 义务](行为规范005.lean#L512) · [第 18 条 · 义务](行为规范005.lean#L516) · [19](河北省大运河文化遗产保护利用条例.lean#L11) · [第 20 条 · 义务](行为规范005.lean#L520) · [第 21 条 · 条件义务](条文补录401.lean#L1393) · [第 22 条 · 清单义务适用](条文补录2001.lean#L279) · [第 23 条 · 立即办理](条文补录1201.lean#L949) · [第 24 条 · 义务](行为规范005.lean#L524) · [第 25 条 · 义务](行为规范005.lean#L528) · [第 26 条 · 义务](行为规范005.lean#L532) · [第 27 条 · 义务](行为规范005.lean#L536) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L204) · [第 29 条 · 义务](行为规范005.lean#L540) · [第 30 条 · 义务](行为规范005.lean#L544) · [第 31 条 · 义务](行为规范005.lean#L548) · [第 32 条 · 义务](行为规范005.lean#L552) · [第 33 条 · 义务](行为规范005.lean#L556) · [第 34 条 · 义务](行为规范005.lean#L560) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 36 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 37 条 · 鼓励事项](条文补录1501.lean#L642) · [第 38 条 · 并列原则核对](条文补录1401.lean#L611) · [第 39 条 · 义务](行为规范005.lean#L564) · [第 40 条 · 义务](行为规范005.lean#L568) · [第 41 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 42 条 · 义务](行为规范005.lean#L572) · [第 43 条 · 义务](行为规范005.lean#L576) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 45 条 · 义务](行为规范005.lean#L580) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 47 条 · 义务](行为规范005.lean#L584) · [48](河北省大运河文化遗产保护利用条例.lean#L51) · [第 49 条 · 义务](行为规范005.lean#L588) · [第 50 条 · 义务](行为规范005.lean#L592) · [第 51 条 · 义务](行为规范005.lean#L596) · [第 52 条 · 义务](行为规范005.lean#L600) · [第 53 条 · 义务](行为规范005.lean#L604) · [第 54 条 · 主体许可行为](条文补录901.lean#L662) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 56 条 · 完整引文语境下的行使权利](条文补录17801.lean#L137) · [第 57 条 · 可选申请及提议](条文补录3101.lean#L698) · [第 58 条 · 列举行为处分核对](条文补录3401.lean#L166) · [第 59 条 · 责令事项核对](条文补录2601.lean#L138) · [第 60 条 · 罚款区间](数值规则.lean#L775) · [第 61 条 · 罚款区间](条文补录002.lean#L562) · [第 62 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 64 条 · 责任转致核对](条文补录3301.lean#L124) · [第 65 条 · 何时开始施行](条文补录002.lean#L575) |
| [河北省奖励和保护见义勇为条例](原文/河北省奖励和保护见义勇为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L462) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 地域和事项](条文补录301.lean#L1229) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L641) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 7 条 · 鼓励事项](条文补录1501.lean#L656) · [第 8 条 · 及时办理](条文补录1201.lean#L962) · [第 9 条 · 鼓励事项](条文补录1501.lean#L670) · [第 10 条 · 任一情形](条文补录002.lean#L588) · [第 11 条 · 条件义务](条文补录401.lean#L1406) · [第 12 条 · 限定方式与履行义务](条文补录13801.lean#L215) · [第 13 条 · 日数余量](条文补录002.lean#L605) · [第 14 条 · 数量下限](条文补录101.lean#L1059) · [第 15 条 · 期限余量](数值规则.lean#L788) · [第 16 条 · 日数余量](条文补录002.lean#L618) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L712) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 20 条 · 主体许可行为](条文补录901.lean#L675) · [21](河北省奖励和保护见义勇为条例.lean#L11) · [第 22 条 · 义务](行为规范005.lean#L611) · [第 23 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 25 条 · 鼓励事项](条文补录1501.lean#L684) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 27 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L215) · [28](河北省奖励和保护见义勇为条例.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L1419) · [第 30 条 · 行动优先性核对](条文补录2501.lean#L481) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 32 条 · 鼓励事项](条文补录1501.lean#L698) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L530) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 36 条 · 明示途径核对](条文补录2701.lean#L441) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 38 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 42 条 · 何时开始施行](条文补录14202.lean#L843) |
| [河北省妇女权益保障条例](原文/河北省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L480) · [第 2 条 · 地域和事项](条文补录301.lean#L1245) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L429) · [第 4 条 · 主语或事项与履行记录](条文补录14810.lean#L12) · [第 5 条 · 义务](行为规范005.lean#L618) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 8 条 · 条件义务](条文补录401.lean#L1432) · [第 9 条 · 逐年活动所在周核对](条文补录11301.lean#L11) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L494) · [11](河北省妇女权益保障条例.lean#L11) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 14 条 · 义务](行为规范005.lean#L622) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L507) · [第 16 条 · 义务](行为规范005.lean#L626) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L1054) · [第 18 条 · 义务](行为规范005.lean#L630) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [20](河北省妇女权益保障条例.lean#L29) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 22 条 · 分句条件禁止](条文补录601.lean#L1067) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L299) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L492) · [第 26 条 · 并列两项任务](条文补录1101.lean#L559) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 28 条 · 义务](行为规范005.lean#L634) · [第 29 条 · 义务](行为规范005.lean#L638) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L376) · [第 31 条 · 义务](行为规范005.lean#L642) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 33 条 · 义务](行为规范005.lean#L646) · [第 34 条 · 条件义务](条文补录401.lean#L1445) · [第 35 条 · 条件义务](条文补录401.lean#L1458) · [第 36 条 · 及时办理](条文补录1201.lean#L975) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 38 条 · 义务](行为规范005.lean#L650) · [第 39 条 · 义务](行为规范005.lean#L654) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 41 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L1080) · [第 43 条 · 条件许可行为](条文补录901.lean#L688) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 45 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 46 条 · 完整前件与可选分支](条文补录13201.lean#L62) · [第 47 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 49 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L263) · [第 50 条 · 期限余量](数值规则.lean#L801) · [第 51 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 52 条 · 何时开始施行](条文补录14202.lean#L857) |
| [河北省学校安全条例](原文/河北省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f) | 72 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L498) · [第 2 条 · 地域和事项](条文补录301.lean#L1261) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L771) · [第 5 条 · 层级履行核对](条文补录4701.lean#L223) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 7 条 · 村居委员会职责](条文补录701.lean#L1366) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 9 条 · 义务](行为规范001.lean#L775) · [第 10 条 · 规定要求核对](条文补录1401.lean#L624) · [第 11 条 · 义务](行为规范001.lean#L779) · [第 12 条 · 义务](行为规范001.lean#L783) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 15 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 16 条 · 分工和事项分别核对](条文补录14204.lean#L25) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L216) · [第 18 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 19 条 · 直接负责事项](条文补录801.lean#L656) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L74) · [22](河北省学校安全条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L787) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 25 条 · 义务](行为规范001.lean#L791) · [第 26 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 28 条 · 义务](行为规范001.lean#L795) · [第 29 条 · 义务](行为规范001.lean#L799) · [第 30 条 · 义务](行为规范001.lean#L803) · [第 31 条 · 条件义务](条文补录401.lean#L1471) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 33 条 · 条件义务](条文补录401.lean#L1484) · [第 34 条 · 义务](行为规范001.lean#L807) · [第 35 条 · 义务](行为规范001.lean#L811) · [第 36 条 · 义务](行为规范001.lean#L815) · [第 37 条 · 义务](行为规范001.lean#L819) · [第 38 条 · 同句分段核对义务与禁止](条文补录14819.lean#L48) · [第 39 条 · 条件义务](条文补录401.lean#L1497) · [第 40 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L88) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 42 条 · 义务](行为规范001.lean#L823) · [第 43 条 · 义务](行为规范001.lean#L827) · [第 44 条 · 鼓励事项](条文补录1501.lean#L712) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 46 条 · 义务](行为规范001.lean#L831) · [第 47 条 · 义务](行为规范001.lean#L835) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 49 条 · 及时办理](条文补录1201.lean#L1001) · [50](河北省学校安全条例.lean#L30) · [第 51 条 · 分句条件义务](条文补录601.lean#L1093) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 53 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 54 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L92) · [第 55 条 · 条件义务](条文补录401.lean#L1510) · [第 56 条 · 义务](行为规范001.lean#L839) · [第 57 条 · 阶段义务](条文补录501.lean#L483) · [第 58 条 · 义务](行为规范001.lean#L843) · [第 59 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 61 条 · 组织职责核对](条文补录2801.lean#L442) · [第 62 条 · 乡镇和街道职责](条文补录701.lean#L1379) · [第 63 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 65 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 66 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L281) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 71 条 · 参照执行与事项核对](条文补录8501.lean#L263) · [第 72 条 · 何时开始施行](条文补录14202.lean#L871) |
| [河北省安全生产条例](原文/河北省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e) | 100 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L232) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 4 条 · 义务](行为规范005.lean#L661) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L671) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L282) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 9 条 · 直接负责事项](条文补录801.lean#L686) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 11 条 · 县级以上职责](条文补录701.lean#L1392) · [第 12 条 · 义务](行为规范005.lean#L665) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 14 条 · 义务](行为规范005.lean#L669) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 16 条 · 清单义务适用](条文补录2001.lean#L293) · [17](河北省安全生产条例.lean#L11) · [第 18 条 · 数量下限](条文补录101.lean#L1070) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 21 条 · 义务](行为规范005.lean#L673) · [第 22 条 · 义务](行为规范005.lean#L677) · [第 23 条 · 义务](行为规范005.lean#L681) · [第 24 条 · 义务](行为规范005.lean#L685) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L194) · [第 27 条 · 义务](行为规范005.lean#L689) · [第 28 条 · 对字限定与同案行为核对](条文补录14805.lean#L11) · [第 29 条 · 制定编制主体](条文补录2201.lean#L584) · [第 30 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L79) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L1055) · [第 32 条 · 逐年办理](条文补录1201.lean#L1014) · [第 33 条 · 数量下限](条文补录101.lean#L1086) · [第 34 条 · 并列行为核对](条文补录2301.lean#L544) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [36](河北省安全生产条例.lean#L42) · [第 37 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L41) · [第 38 条 · 义务](行为规范005.lean#L693) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 40 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L78) · [第 41 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 42 条 · 并列两项任务](条文补录1101.lean#L572) · [第 43 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L48) · [第 44 条 · 义务](行为规范005.lean#L697) · [第 45 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 46 条 · 危险化学品生产项目选址要求](条文补录42001.lean#L6) · [第 47 条 · 条件下的义务与禁止](条文补录601.lean#L1106) · [第 48 条 · 前件合读与禁止行为](条文补录15301.lean#L1109) · [第 49 条 · 义务](行为规范005.lean#L701) · [第 50 条 · 分项义务](条文补录301.lean#L1279) · [第 51 条 · 禁止行为](条文补录002.lean#L631) · [第 52 条 · 及时办理](条文补录1201.lean#L1027) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 54 条 · 义务](行为规范005.lean#L705) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 56 条 · 分项义务](条文补录301.lean#L1301) · [第 57 条 · 县级以上职责](条文补录701.lean#L1405) · [第 58 条 · 义务](行为规范005.lean#L709) · [第 59 条 · 义务](行为规范005.lean#L713) · [第 60 条 · 义务](行为规范005.lean#L717) · [第 61 条 · 义务](行为规范005.lean#L721) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 63 条 · 义务](行为规范005.lean#L725) · [第 64 条 · 义务](行为规范005.lean#L729) · [第 65 条 · 并列义务](条文补录401.lean#L1523) · [第 66 条 · 义务](行为规范005.lean#L733) · [第 67 条 · 加强工作力度核对](条文补录14820.lean#L13) · [第 68 条 · 县级以上职责](条文补录701.lean#L1418) · [第 69 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 70 条 · 义务](行为规范005.lean#L737) · [第 71 条 · 县级以上职责](条文补录701.lean#L1431) · [第 72 条 · 义务](行为规范005.lean#L741) · [第 73 条 · 义务](行为规范005.lean#L745) · [第 74 条 · 义务](行为规范005.lean#L749) · [第 75 条 · 义务](行为规范005.lean#L753) · [第 76 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 77 条 · 阶段义务](条文补录501.lean#L496) · [第 78 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 79 条 · 普遍禁止](条文补录701.lean#L1444) · [第 80 条 · 义务](行为规范005.lean#L757) · [第 81 条 · 义务](行为规范005.lean#L761) · [第 82 条 · 罚款区间](条文补录002.lean#L650) · [第 83 条 · 罚款区间](条文补录002.lean#L666) · [第 84 条 · 罚款区间](条文补录002.lean#L680) · [第 85 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 86 条 · 罚款区间](条文补录002.lean#L694) · [第 87 条 · 罚款区间](条文补录002.lean#L707) · [第 88 条 · 罚款区间](数值规则.lean#L815) · [第 89 条 · 罚款区间](条文补录002.lean#L720) · [第 90 条 · 罚款区间](条文补录002.lean#L736) · [第 91 条 · 罚款区间](条文补录002.lean#L751) · [第 92 条 · 罚款区间](条文补录002.lean#L775) · [第 93 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 94 条 · 罚款区间](条文补录002.lean#L788) · [第 95 条 · 罚款区间](条文补录002.lean#L802) · [第 96 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 97 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 98 条 · 处理依据转引核对](条文补录13701.lean#L281) · [第 99 条 · 明示办理依据和办理记录](条文补录10901.lean#L233) · [第 100 条 · 何时开始施行](条文补录002.lean#L816) |
| [河北省宗教事务条例](原文/河北省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125) | 76 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 3 条 · 两项禁止](条文补录601.lean#L1119) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 6 条 · 禁止行为与对象同案核对](条文补录7601.lean#L524) · [第 7 条 · 义务](行为规范005.lean#L768) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 9 条 · 义务](行为规范005.lean#L772) · [第 10 条 · 义务](行为规范005.lean#L776) · [第 11 条 · 义务](行为规范005.lean#L780) · [第 12 条 · 义务](行为规范005.lean#L784) · [第 13 条 · 可选行为记录](条文补录9901.lean#L221) · [第 14 条 · 期限余量](数值规则.lean#L828) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L402) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 18 条 · 制定编制主体](条文补录2201.lean#L597) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 20 条 · 日数余量](条文补录002.lean#L829) · [第 21 条 · 阶段义务](条文补录501.lean#L509) · [第 22 条 · 条件义务](条文补录401.lean#L1536) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 24 条 · 并列三项任务](条文补录1101.lean#L585) · [第 25 条 · 本地机关的归属和特定职务](条文补录31401.lean#L169) · [第 26 条 · 可选行为记录](条文补录9901.lean#L240) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 28 条 · 日数余量](条文补录002.lean#L843) · [第 29 条 · 协调关系核对](条文补录2701.lean#L480) · [30](河北省宗教事务条例.lean#L11) · [第 31 条 · 周期办理](条文补录1201.lean#L1040) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 33 条 · 条件禁止](条文补录401.lean#L1549) · [第 34 条 · 并列两项任务](条文补录1101.lean#L598) · [第 35 条 · 备案报送与收件事实](条文补录11601.lean#L64) · [36](河北省宗教事务条例.lean#L40) · [第 37 条 · 并列行为核对](条文补录2301.lean#L558) · [第 38 条 · 义务](行为规范005.lean#L788) · [第 39 条 · 登记备案要求](条文补录2401.lean#L245) · [第 40 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L9) · [第 41 条 · 并列禁止记录核对](条文补录10101.lean#L192) · [第 42 条 · 日数余量](条文补录002.lean#L857) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 45 条 · 会同办理](条文补录1201.lean#L1053) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 47 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L220) · [第 49 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 50 条 · 普遍禁止](条文补录701.lean#L1457) · [第 51 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 53 条 · 义务](行为规范005.lean#L792) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 55 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 56 条 · 阶段禁止](条文补录501.lean#L522) · [第 57 条 · 义务](行为规范005.lean#L796) · [第 58 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 59 条 · 条件义务](条文补录401.lean#L1562) · [第 60 条 · 协助职责核对](条文补录2801.lean#L468) · [第 61 条 · 义务](行为规范005.lean#L800) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 63 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 64 条 · 罚款区间](条文补录002.lean#L871) · [第 65 条 · 列举行为择一核对](条文补录4201.lean#L431) · [第 66 条 · 罚款上限](条文补录101.lean#L1099) · [第 67 条 · 罚款区间](条文补录002.lean#L885) · [第 68 条 · 罚款区间](条文补录002.lean#L898) · [第 69 条 · 罚款区间](条文补录002.lean#L913) · [第 70 条 · 倍数罚款](条文补录101.lean#L1110) · [第 71 条 · 处罚条件及认定核对](条文补录13701.lean#L299) · [第 72 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 73 条 · 罚款上限](条文补录101.lean#L1124) · [第 74 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 75 条 · 法律行政法规转致](条文补录1001.lean#L884) · [第 76 条 · 何时开始施行](条文补录002.lean#L926) |
| [河北省实施《中华人民共和国义务教育法》办法](原文/河北省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad) | 63 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L173) · [第 2 条 · 县级以上职责](条文补录701.lean#L1470) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 4 条 · 办理程度核对](条文补录2501.lean#L546) · [第 5 条 · 职责分工事项](条文补录801.lean#L701) · [第 6 条 · 义务](行为规范001.lean#L850) · [第 7 条 · 义务](行为规范001.lean#L854) · [第 8 条 · 鼓励事项](条文补录1501.lean#L726) · [第 9 条 · 年满周岁](条文补录101.lean#L1136) · [第 10 条 · 义务](行为规范001.lean#L858) · [第 11 条 · 及时办理](条文补录1201.lean#L1066) · [第 12 条 · 义务](行为规范001.lean#L862) · [第 13 条 · 义务](行为规范001.lean#L866) · [第 14 条 · 分句条件义务](条文补录601.lean#L1132) · [第 15 条 · 规定要求核对](条文补录1401.lean#L637) · [第 16 条 · 义务](行为规范001.lean#L870) · [第 17 条 · 规定要求核对](条文补录1401.lean#L650) · [第 18 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 19 条 · 普遍禁止](条文补录701.lean#L1483) · [第 20 条 · 义务](行为规范001.lean#L874) · [第 21 条 · 义务](行为规范001.lean#L878) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 23 条 · 义务](行为规范001.lean#L882) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L556) · [第 26 条 · 禁止](行为规范001.lean#L886) · [第 27 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 29 条 · 禁止](行为规范001.lean#L890) · [第 30 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L84) · [31](河北省实施《中华人民共和国义务教育法》办法.lean#L11) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 33 条 · 义务](行为规范001.lean#L894) · [第 34 条 · 义务](行为规范001.lean#L898) · [第 35 条 · 推进职责核对](条文补录2801.lean#L481) · [第 36 条 · 义务](行为规范001.lean#L902) · [第 37 条 · 义务](行为规范001.lean#L906) · [第 38 条 · 义务](行为规范001.lean#L910) · [第 39 条 · 义务](行为规范001.lean#L914) · [第 40 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 41 条 · 义务](行为规范001.lean#L918) · [第 42 条 · 两项禁止](条文补录601.lean#L1145) · [第 43 条 · 义务](行为规范001.lean#L922) · [第 44 条 · 义务](行为规范001.lean#L926) · [第 45 条 · 义务](行为规范001.lean#L930) · [第 46 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 47 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 48 条 · 禁止](行为规范001.lean#L934) · [第 49 条 · 并列行为核对](条文补录2301.lean#L572) · [第 50 条 · 并列行为核对](条文补录2301.lean#L586) · [第 51 条 · 义务与禁止](条文补录601.lean#L1158) · [第 52 条 · 报请批准或通过与结果记录](条文补录11601.lean#L81) · [53](河北省实施《中华人民共和国义务教育法》办法.lean#L28) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 55 条 · 列举情形择一核对](条文补录4201.lean#L445) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L459) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L299) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 59 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 60 条 · 责令事项及前提核对](条文补录13701.lean#L317) · [第 61 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L266) · [第 62 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 63 条 · 何时开始施行](条文补录14202.lean#L885) |
| [河北省实施《中华人民共和国人民防空法》办法](原文/河北省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db) | 33 | [第 1 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L26) · [第 2 条 · 协作与治理中的角色分配](条文补录34501.lean#L9) · [第 3 条 · 上下级机关和本级机构的对应](条文补录36302.lean#L11) · [第 4 条 · 义务](行为规范005.lean#L807) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L1079) · [第 6 条 · 列举的两种以上主体身份](条文补录32001.lean#L23) · [第 7 条 · 县级以上地方机关的种类和层级](条文补录32008.lean#L27) · [第 8 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L25) · [第 9 条 · 义务](行为规范005.lean#L811) · [第 10 条 · 义务](行为规范005.lean#L815) · [第 11 条 · 本级机关与本地层级的匹配](条文补录32013.lean#L9) · [第 12 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L41) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [14](河北省实施《中华人民共和国人民防空法》办法.lean#L11) · [第 15 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 16 条 · 义务](行为规范005.lean#L819) · [第 17 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L29) · [第 18 条 · 地方分句所列主体与事项类别](条文补录32007.lean#L29) · [第 19 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L25) · [第 20 条 · 地方分句所列主体与事项类别](条文补录32007.lean#L50) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 22 条 · 地方程序中的时间与方式要求](条文补录32014.lean#L9) · [第 23 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [第 24 条 · 义务](行为规范005.lean#L823) · [第 25 条 · 县级以上地方机关的种类和层级](条文补录32008.lean#L45) · [第 26 条 · 条文主体的权限与职责类型](条文补录32402.lean#L8) · [第 27 条 · 义务](行为规范005.lean#L827) · [第 28 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L144) · [第 29 条 · 单位和所属人员的关联身份](条文补录32002.lean#L22) · [第 30 条 · 罚款区间](数值规则.lean#L842) · [31](河北省实施《中华人民共和国人民防空法》办法.lean#L27) · [第 32 条 · 条件许可行为](条文补录901.lean#L701) · [第 33 条 · 何时开始施行](条文补录14202.lean#L899) |
| [河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14) | 51 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L191) · [第 2 条 · 每届会议任期起止核对](条文补录14815.lean#L10) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 5 条 · 义务](行为规范005.lean#L834) · [第 6 条 · 义务](行为规范005.lean#L838) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L236) · [第 8 条 · 分项义务](条文补录301.lean#L1322) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 10 条 · 各级职责](条文补录701.lean#L1496) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L544) · [第 12 条 · 条件义务](条文补录401.lean#L1575) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 14 条 · 条件许可行为](条文补录901.lean#L714) · [15](河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 16 条 · 条件许可行为](条文补录901.lean#L727) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 18 条 · 报告报送要求](条文补录2401.lean#L258) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 20 条 · 办理程度核对](条文补录2501.lean#L559) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L494) · [第 22 条 · 主体许可行为](条文补录901.lean#L740) · [第 23 条 · 同一记录可选事项核对](条文补录6701.lean#L203) · [第 24 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 25 条 · 义务](行为规范005.lean#L842) · [第 26 条 · 条件许可行为](条文补录901.lean#L753) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 28 条 · 当时授权分支核对](条文补录3701.lean#L558) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L250) · [30](河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L28) · [第 31 条 · 主体许可行为](条文补录901.lean#L766) · [第 32 条 · 适用语境与选择办理](条文补录13801.lean#L317) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L327) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 37 条 · 义务](行为规范005.lean#L846) · [第 38 条 · 及时办理](条文补录1201.lean#L1092) · [第 39 条 · 义务](行为规范005.lean#L850) · [第 40 条 · 义务](行为规范005.lean#L854) · [第 41 条 · 阶段义务](条文补录501.lean#L535) · [第 42 条 · 立即办理](条文补录1201.lean#L1105) · [第 43 条 · 处分对象及认定核对](条文补录13701.lean#L335) · [第 44 条 · 明示途径核对](条文补录2701.lean#L493) · [第 45 条 · 义务](行为规范005.lean#L858) · [第 46 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 47 条 · 阶段义务](条文补录501.lean#L548) · [第 48 条 · 条件义务](条文补录401.lean#L1588) · [第 49 条 · 主体权利行使](条文补录901.lean#L779) · [第 50 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 51 条 · 何时开始施行](条文补录002.lean#L939) |
| [河北省实施《中华人民共和国农业技术推广法》办法](原文/河北省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5) | 22 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 义务](行为规范001.lean#L941) · [4](河北省实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 5 条 · 各级职责](条文补录701.lean#L1509) · [第 6 条 · 义务](行为规范001.lean#L945) · [第 7 条 · 比例下限](条文补录101.lean#L1150) · [第 8 条 · 两项禁止](条文补录601.lean#L1171) · [第 9 条 · 征求职责核对](条文补录2801.lean#L507) · [第 10 条 · 数量下限](条文补录101.lean#L1164) · [第 11 条 · 数量下限](条文补录101.lean#L1175) · [第 12 条 · 义务](行为规范001.lean#L949) · [第 13 条 · 义务](行为规范001.lean#L953) · [第 14 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 16 条 · 主体权利行使](条文补录901.lean#L792) · [17](河北省实施《中华人民共和国农业技术推广法》办法.lean#L32) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 19 条 · 明示途径核对](条文补录2701.lean#L506) · [第 20 条 · 两项明确义务](条文补录601.lean#L1184) · [第 21 条 · 义务](行为规范001.lean#L957) · [第 22 条 · 同句分段核对义务与禁止](条文补录14207.lean#L12) |
| [河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710) | 75 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L209) · [第 2 条 · 义务](行为规范005.lean#L865) · [第 3 条 · 直接负责事项](条文补录801.lean#L716) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 5 条 · 义务](行为规范005.lean#L869) · [第 6 条 · 并列公开核对](条文补录2301.lean#L600) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L138) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L727) · [第 9 条 · 及时办理](条文补录1201.lean#L1118) · [第 10 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 11 条 · 工作日数余量](条文补录002.lean#L952) · [第 12 条 · 条件义务](条文补录401.lean#L1601) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1197) · [第 14 条 · 事后履责分支核对](条文补录3701.lean#L572) · [第 15 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 16 条 · 义务](行为规范005.lean#L873) · [17](河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L561) · [第 19 条 · 按项核对审议与决定事项](条文补录9301.lean#L522) · [第 20 条 · 分项义务](条文补录301.lean#L1345) · [第 21 条 · 义务](行为规范005.lean#L877) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 24 条 · 义务](行为规范005.lean#L881) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L116) · [第 26 条 · 义务](行为规范005.lean#L885) · [第 27 条 · 阶段义务](条文补录501.lean#L574) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L473) · [第 29 条 · 阶段义务](条文补录501.lean#L587) · [第 30 条 · 当时授权分支核对](条文补录3701.lean#L600) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L267) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 33 条 · 送交审议或审核与办理记录](条文补录11601.lean#L98) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 36 条 · 选项和选项分句分别核对](条文补录10301.lean#L124) · [第 37 条 · 日数余量](条文补录002.lean#L968) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 40 条 · 报请办理环节与受文机关](条文补录29201.lean#L116) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 42 条 · 登记备案要求](条文补录2401.lean#L271) · [第 43 条 · 日数余量](条文补录002.lean#L983) · [第 44 条 · 可选申请及提议](条文补录3101.lean#L726) · [第 45 条 · 决定审批主体](条文补录2201.lean#L610) · [第 46 条 · 明示办理依据和办理记录](条文补录10901.lean#L284) · [第 47 条 · 按参照援引核对办理](条文补录9401.lean#L335) · [第 48 条 · 当时履责分支核对](条文补录3701.lean#L614) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L692) · [第 50 条 · 组织实施主体](条文补录2201.lean#L623) · [第 51 条 · 当场办理](条文补录1201.lean#L1131) · [第 52 条 · 明示记载内容核对](条文补录3001.lean#L129) · [第 53 条 · 条件义务](条文补录401.lean#L1614) · [第 54 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 55 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 56 条 · 说明与告知内容核对](条文补录3001.lean#L142) · [第 57 条 · 可选行为记录](条文补录9901.lean#L259) · [第 58 条 · 义务](行为规范005.lean#L889) · [第 59 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 60 条 · 日数余量](条文补录002.lean#L997) · [第 61 条 · 明示途径核对](条文补录2701.lean#L519) · [第 62 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [第 63 条 · 数量上限](条文补录101.lean#L1187) · [第 64 条 · 过半数](条文补录101.lean#L1199) · [第 65 条 · 许可条件与方式](条文补录2101.lean#L753) · [第 66 条 · 义务](行为规范005.lean#L893) · [第 67 条 · 可选办理方式](条文补录3101.lean#L740) · [第 68 条 · 义务](行为规范005.lean#L897) · [第 69 条 · 日数余量](条文补录002.lean#L1012) · [第 70 条 · 期限余量](数值规则.lean#L858) · [第 71 条 · 义务和选项分句分别核对](条文补录10301.lean#L140) · [72](河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L28) · [第 73 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L283) · [第 74 条 · 条件义务](条文补录401.lean#L1627) · [第 75 条 · 何时开始施行](条文补录14202.lean#L916) |
| [河北省实施《中华人民共和国国家通用语言文字法》办法](原文/河北省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L516) · [第 2 条 · 地域和事项](条文补录301.lean#L1366) · [第 3 条 · 普遍禁止](条文补录701.lean#L1522) · [第 4 条 · 义务](行为规范001.lean#L964) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [8](河北省实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 12 条 · 条件义务](条文补录401.lean#L1640) · [第 13 条 · 标准规范核对](条文补录1401.lean#L663) · [第 14 条 · 规定要求核对](条文补录1401.lean#L676) · [15](河北省实施《中华人民共和国国家通用语言文字法》办法.lean#L33) · [第 16 条 · 直接负责事项](条文补录801.lean#L746) · [第 17 条 · 义务](行为规范001.lean#L968) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L251) · [第 20 条 · 主体许可行为](条文补录901.lean#L805) · [第 21 条 · 履职行为行政处分核对](条文补录3401.lean#L180) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 23 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 25 条 · 限期指令核对](条文补录2601.lean#L152) · [第 26 条 · 何时开始施行](条文补录14202.lean#L930) |
| [河北省实施《中华人民共和国城市居民委员会组织法》办法](原文/河北省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0) | 26 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L534) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [4](河北省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 6 条 · 适用语境与选择办理](条文补录13801.lean#L334) · [第 7 条 · 义务](行为规范001.lean#L975) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [9](河北省实施《中华人民共和国城市居民委员会组织法》办法.lean#L33) · [第 10 条 · 到会过半数核对](条文补录3601.lean#L44) · [第 11 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 12 条 · 清单职权适用](条文补录2001.lean#L307) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 14 条 · 适用语境与选择办理](条文补录13801.lean#L351) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 16 条 · 开展活动](条文补录1701.lean#L259) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 18 条 · 主体许可行为](条文补录901.lean#L818) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 20 条 · 阶段义务](条文补录501.lean#L600) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 24 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 25 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 26 条 · 何时开始施行](条文补录14202.lean#L944) |
| [河北省实施《中华人民共和国就业促进法》办法](原文/河北省实施《中华人民共和国就业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L552) · [第 2 条 · 地域和事项](条文补录301.lean#L1383) · [第 3 条 · 义务](行为规范005.lean#L904) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 义务](行为规范005.lean#L908) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L642) · [第 9 条 · 义务](行为规范005.lean#L912) · [第 10 条 · 义务](行为规范005.lean#L916) · [第 11 条 · 义务](行为规范005.lean#L920) · [第 12 条 · 义务](行为规范005.lean#L924) · [第 13 条 · 义务](行为规范005.lean#L928) · [第 14 条 · 义务](行为规范005.lean#L932) · [第 15 条 · 义务](行为规范005.lean#L936) · [第 16 条 · 义务](行为规范005.lean#L940) · [第 17 条 · 义务](行为规范005.lean#L944) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L1210) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 20 条 · 义务](行为规范005.lean#L948) · [第 21 条 · 义务](行为规范005.lean#L952) · [第 22 条 · 义务](行为规范005.lean#L956) · [第 23 条 · 义务](行为规范005.lean#L960) · [第 24 条 · 义务](行为规范005.lean#L964) · [第 25 条 · 县级以上职责](条文补录701.lean#L1535) · [第 26 条 · 义务](行为规范005.lean#L968) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 29 条 · 并列义务](条文补录401.lean#L1653) · [第 30 条 · 义务](行为规范005.lean#L972) · [第 31 条 · 义务](行为规范005.lean#L976) · [第 32 条 · 义务](行为规范005.lean#L980) · [第 33 条 · 期限余量](数值规则.lean#L871) · [第 34 条 · 周期办理](条文补录1201.lean#L1144) · [第 35 条 · 鼓励事项](条文补录1501.lean#L740) · [第 36 条 · 义务](行为规范005.lean#L984) · [第 37 条 · 义务](行为规范005.lean#L988) · [第 38 条 · 义务](行为规范005.lean#L992) · [第 39 条 · 加强工作](条文补录1701.lean#L272) · [第 40 条 · 义务](行为规范005.lean#L996) · [第 41 条 · 义务](行为规范005.lean#L1000) · [第 42 条 · 义务](行为规范005.lean#L1004) · [第 43 条 · 义务](行为规范005.lean#L1008) · [44](河北省实施《中华人民共和国就业促进法》办法.lean#L11) · [45](河北省实施《中华人民共和国就业促进法》办法.lean#L33) · [第 46 条 · 数量下限](条文补录101.lean#L1214) · [第 47 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L194) · [第 49 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L335) · [第 50 条 · 罚款区间](条文补录002.lean#L1025) · [第 51 条 · 责令事项核对](条文补录2601.lean#L166) · [第 52 条 · 倍数罚款](条文补录101.lean#L1226) · [第 53 条 · 何时开始施行](条文补录14202.lean#L961) |
| [河北省实施《中华人民共和国工会法》办法](原文/河北省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd) | 50 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L227) · [第 2 条 · 地域和事项](条文补录301.lean#L1399) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L520) · [第 5 条 · 义务](行为规范005.lean#L1015) · [第 6 条 · 分句条件义务](条文补录601.lean#L1223) · [第 7 条 · 日数余量](条文补录002.lean#L1038) · [第 8 条 · 禁止](行为规范005.lean#L1019) · [9](河北省实施《中华人民共和国工会法》办法.lean#L11) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L572) · [第 11 条 · 日数余量](条文补录002.lean#L1053) · [第 12 条 · 条件义务](条文补录401.lean#L1666) · [第 13 条 · 权利和义务分句分别核对](条文补录10301.lean#L156) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 15 条 · 权利行使逐份记录核对](条文补录9101.lean#L246) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 17 条 · 提前量](条文补录101.lean#L1240) · [18](河北省实施《中华人民共和国工会法》办法.lean#L32) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 20 条 · 主体许可行为](条文补录901.lean#L831) · [第 21 条 · 义务](行为规范005.lean#L1023) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L768) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L766) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L357) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 27 条 · 协助职责核对](条文补录2801.lean#L533) · [第 28 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L41) · [第 29 条 · 阶段义务](条文补录501.lean#L613) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 34 条 · 期限余量](数值规则.lean#L884) · [第 35 条 · 数量上限](条文补录101.lean#L1253) · [第 36 条 · 主体许可行为](条文补录901.lean#L844) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 38 条 · 义务](行为规范005.lean#L1027) · [第 39 条 · 普遍禁止](条文补录701.lean#L1548) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 41 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 43 条 · 完整前件与行权分支](条文补录13201.lean#L96) · [第 44 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L66) · [第 45 条 · 同一记录可选事项核对](条文补录6701.lean#L283) · [第 46 条 · 任一情形](条文补录002.lean#L1067) · [第 47 条 · 任一情形](条文补录002.lean#L1082) · [第 48 条 · 条件许可行为](条文补录901.lean#L857) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 50 条 · 何时开始施行](条文补录002.lean#L1099) |
| [河北省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/河北省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e) | 27 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [2](河北省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 3 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 4 条 · 义务](行为规范001.lean#L982) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [6](河北省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L28) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 8 条 · 义务](行为规范001.lean#L986) · [第 9 条 · 县级以上职责](条文补录701.lean#L1561) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L656) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 12 条 · 条件义务](条文补录401.lean#L1679) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L585) · [第 14 条 · 阶段义务](条文补录501.lean#L626) · [第 15 条 · 制定编制主体](条文补录2201.lean#L636) · [第 16 条 · 条件义务](条文补录401.lean#L1692) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L639) · [第 18 条 · 阶段义务](条文补录501.lean#L652) · [第 19 条 · 阶段义务](条文补录501.lean#L665) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 23 条 · 条件义务](条文补录401.lean#L1718) · [第 24 条 · 条件义务](条文补录401.lean#L1731) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L923) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L277) · [第 27 条 · 何时开始施行](条文补录14202.lean#L975) |
| [河北省实施《中华人民共和国招标投标法》办法](原文/河北省实施《中华人民共和国招标投标法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00) | 51 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 地域和事项](条文补录301.lean#L1415) · [第 3 条 · 并列原则核对](条文补录1401.lean#L689) · [第 4 条 · 直接负责事项](条文补录801.lean#L776) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 6 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [第 8 条 · 阶段义务](条文补录501.lean#L678) · [第 9 条 · 明示必办分句的履行与缺失](条文补录30201.lean#L78) · [第 10 条 · 完整引文语境下的选择办理](条文补录17801.lean#L155) · [第 11 条 · 任一情形](条文补录002.lean#L1112) · [12](河北省实施《中华人民共和国招标投标法》办法.lean#L11) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 15 条 · 分句条件义务](条文补录601.lean#L1236) · [第 16 条 · 义务和义务分句分别核对](条文补录10301.lean#L172) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1249) · [第 18 条 · 清单义务适用](条文补录2001.lean#L321) · [第 19 条 · 分句条件义务](条文补录601.lean#L1262) · [第 20 条 · 清单义务适用](条文补录2001.lean#L335) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1275) · [第 22 条 · 义务和义务分句分别核对](条文补录10301.lean#L188) · [第 23 条 · 义务和义务分句分别核对](条文补录10301.lean#L204) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L539) · [第 25 条 · 任一情形](条文补录002.lean#L1130) · [26](河北省实施《中华人民共和国招标投标法》办法.lean#L36) · [第 27 条 · 列举情形之一](条文补录301.lean#L1431) · [第 28 条 · 并列禁止记录核对](条文补录10101.lean#L212) · [第 29 条 · 清单义务适用](条文补录2001.lean#L349) · [第 30 条 · 适用语境与禁止行为](条文补录14829.lean#L45) · [第 31 条 · 义务](行为规范005.lean#L1034) · [第 32 条 · 条件许可行为](条文补录901.lean#L870) · [第 33 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L1288) · [第 35 条 · 主体许可行为](条文补录901.lean#L883) · [第 36 条 · 日数余量](条文补录002.lean#L1152) · [第 37 条 · 分项义务](条文补录301.lean#L1451) · [第 38 条 · 期限余量](数值规则.lean#L898) · [第 39 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 41 条 · 罚款区间](条文补录002.lean#L1171) · [第 42 条 · 罚款区间](条文补录002.lean#L1184) · [第 43 条 · 罚款区间](条文补录002.lean#L1197) · [第 44 条 · 罚款区间](条文补录002.lean#L1210) · [第 45 条 · 罚款区间](条文补录002.lean#L1223) · [第 46 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L487) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 49 条 · 可选委托、授权及邀请](条文补录3101.lean#L782) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 51 条 · 何时开始施行](条文补录14202.lean#L992) |
| [河北省实施《中华人民共和国教师法》办法](原文/河北省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b) | 45 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L291) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 4 条 · 义务](行为规范001.lean#L993) · [第 5 条 · 职责分工事项](条文补录801.lean#L791) · [第 6 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 7 条 · 权利行使逐份记录核对](条文补录9101.lean#L264) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L63) · [9](河北省实施《中华人民共和国教师法》办法.lean#L11) · [第 10 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L42) · [第 11 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L301) · [第 15 条 · 义务](行为规范001.lean#L997) · [第 16 条 · 可选行为记录](条文补录9901.lean#L278) · [第 17 条 · 义务](行为规范001.lean#L1001) · [第 18 条 · 可选行为记录](条文补录9901.lean#L297) · [第 19 条 · 为字限定与同案行为核对](条文补录8101.lean#L251) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 21 条 · 组织实施主体](条文补录2201.lean#L649) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L266) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 24 条 · 义务](行为规范001.lean#L1005) · [第 25 条 · 条件许可行为](条文补录901.lean#L896) · [第 26 条 · 并列两项任务](条文补录1101.lean#L611) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 31 条 · 制定编制主体](条文补录2201.lean#L662) · [第 32 条 · 义务](行为规范001.lean#L1009) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 35 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 37 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L29) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 39 条 · 分句条件义务](条文补录601.lean#L1301) · [第 40 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L64) · [41](河北省实施《中华人民共和国教师法》办法.lean#L37) · [第 42 条 · 可选参照与事项核对](条文补录8501.lean#L305) · [第 43 条 · 本办法以上以下含本数](条文补录38402.lean#L6) · [第 44 条 · 办理管理主体](条文补录2201.lean#L675) · [第 45 条 · 何时开始施行](条文补录14202.lean#L1006) |
| [河北省实施《中华人民共和国文物保护法》办法](原文/河北省实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L570) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L147) · [第 3 条 · 义务](行为规范005.lean#L1041) · [第 4 条 · 直接负责事项](条文补录801.lean#L806) · [第 5 条 · 并列行为核对](条文补录2301.lean#L614) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 7 条 · 义务](行为规范005.lean#L1045) · [第 8 条 · 明示途径核对](条文补录2701.lean#L545) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L715) · [10](河北省实施《中华人民共和国文物保护法》办法.lean#L11) · [第 11 条 · 备案报送与收件事实](条文补录11601.lean#L115) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 13 条 · 直接负责事项](条文补录801.lean#L821) · [第 14 条 · 规划方案核对](条文补录1401.lean#L702) · [第 15 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 17 条 · 组织实施主体](条文补录2201.lean#L688) · [第 18 条 · 组织职责核对](条文补录2801.lean#L546) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [20](河北省实施《中华人民共和国文物保护法》办法.lean#L38) · [第 21 条 · 条件义务](条文补录401.lean#L1744) · [第 22 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 23 条 · 义务](行为规范005.lean#L1049) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 25 条 · 直接禁止行为](条文补录14828.lean#L13) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 27 条 · 及时办理](条文补录1201.lean#L1157) · [第 28 条 · 加强工作](条文补录1701.lean#L285) · [第 29 条 · 分句条件义务](条文补录601.lean#L1314) · [第 30 条 · 组织实施主体](条文补录2201.lean#L701) · [第 31 条 · 可选申请及提议](条文补录3101.lean#L796) · [第 32 条 · 禁止事项正反记录核对](条文补录9701.lean#L752) · [第 33 条 · 义务](行为规范005.lean#L1053) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 35 条 · 义务](行为规范005.lean#L1057) · [第 36 条 · 义务](行为规范005.lean#L1061) · [第 37 条 · 义务](行为规范005.lean#L1065) · [第 38 条 · 义务](行为规范005.lean#L1069) · [第 39 条 · 义务](行为规范005.lean#L1073) · [第 40 条 · 分句条件义务](条文补录601.lean#L1327) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L779) · [第 42 条 · 加强工作](条文补录1701.lean#L298) · [第 43 条 · 义务](行为规范005.lean#L1077) · [第 44 条 · 期限余量](数值规则.lean#L911) · [第 45 条 · 普遍禁止](条文补录701.lean#L1574) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 47 条 · 列举行为处分核对](条文补录3401.lean#L208) · [第 48 条 · 罚款区间](条文补录002.lean#L1236) · [第 49 条 · 罚款区间](条文补录002.lean#L1249) · [第 50 条 · 罚款区间](条文补录002.lean#L1262) · [第 51 条 · 罚款区间](条文补录002.lean#L1275) · [第 52 条 · 罚款区间](条文补录002.lean#L1288) · [第 53 条 · 何时开始施行](条文补录14202.lean#L1023) |
| [河北省实施《中华人民共和国未成年人保护法》办法](原文/河北省实施《中华人民共和国未成年人保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a) | 29 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 未满周岁](条文补录101.lean#L1265) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 4 条 · 各级职责](条文补录701.lean#L1587) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 6 条 · 禁止行为](条文补录002.lean#L1301) · [第 7 条 · 阶段义务](条文补录501.lean#L691) · [第 8 条 · 普遍禁止](条文补录701.lean#L1600) · [第 9 条 · 义务](行为规范005.lean#L1084) · [10](河北省实施《中华人民共和国未成年人保护法》办法.lean#L11) · [第 11 条 · 条件权利行使](条文补录901.lean#L909) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 13 条 · 未满周岁](条文补录101.lean#L1276) · [第 14 条 · 特定人义务与承担记录](条文补录21401.lean#L26) · [第 15 条 · 前件和对应事项之同时办理](条文补录19501.lean#L332) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L558) · [17](河北省实施《中华人民共和国未成年人保护法》办法.lean#L42) · [第 18 条 · 阶段义务](条文补录501.lean#L704) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 20 条 · 任一情形](条文补录002.lean#L1322) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L353) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 25 条 · 罚款上限](条文补录101.lean#L1288) · [第 26 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 27 条 · 未满周岁](条文补录101.lean#L1299) · [第 28 条 · 条件许可行为](条文补录901.lean#L922) · [第 29 条 · 何时开始施行](条文补录18101.lean#L82) |
| [河北省实施《中华人民共和国村民委员会组织法》办法](原文/河北省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1) | 24 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L588) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 3 条 · 义务](行为规范001.lean#L1016) · [第 4 条 · 协助职责核对](条文补录2801.lean#L559) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L454) · [第 6 条 · 经准许或通过后的事项时序](条文补录11201.lean#L120) · [7](河北省实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 8 条 · 适用语境与选择办理](条文补录13801.lean#L402) · [第 9 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L1020) · [第 11 条 · 义务](行为规范001.lean#L1024) · [12](河北省实施《中华人民共和国村民委员会组织法》办法.lean#L32) · [第 13 条 · 义务](行为规范001.lean#L1028) · [第 14 条 · 比例下限](条文补录101.lean#L1311) · [第 15 条 · 阶段义务](条文补录501.lean#L717) · [第 16 条 · 清单职权适用](条文补录2001.lean#L363) · [第 17 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 18 条 · 登记备案要求](条文补录2401.lean#L284) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 比例下限](条文补录101.lean#L1325) · [第 21 条 · 并列行为核对](条文补录2301.lean#L628) · [第 22 条 · 及时办理](条文补录1201.lean#L1170) · [第 23 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 24 条 · 何时开始施行](条文补录14202.lean#L1037) |
| [河北省实施《中华人民共和国残疾人保障法》办法](原文/河北省实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33) | 74 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L606) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L52) · [第 4 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L191) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 逐年办理](条文补录1201.lean#L1183) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L598) · [第 8 条 · 鼓励事项](条文补录1501.lean#L754) · [第 9 条 · 义务](行为规范002.lean#L16) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 13 条 · 义务](行为规范002.lean#L24) · [第 14 条 · 义务](行为规范002.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L1340) · [第 16 条 · 义务](行为规范002.lean#L32) · [第 17 条 · 义务](行为规范002.lean#L36) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 19 条 · 义务](行为规范002.lean#L40) · [第 20 条 · 义务](行为规范002.lean#L44) · [第 21 条 · 义务](行为规范002.lean#L48) · [第 22 条 · 义务](行为规范002.lean#L52) · [第 23 条 · 义务](行为规范002.lean#L56) · [第 24 条 · 义务](行为规范002.lean#L60) · [第 25 条 · 义务](行为规范002.lean#L64) · [第 26 条 · 义务](行为规范002.lean#L68) · [第 27 条 · 义务](行为规范002.lean#L72) · [第 28 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 29 条 · 办理管理主体](条文补录2201.lean#L714) · [第 30 条 · 义务](行为规范002.lean#L76) · [第 31 条 · 义务](行为规范002.lean#L80) · [第 32 条 · 义务](行为规范002.lean#L84) · [第 33 条 · 义务](行为规范002.lean#L88) · [第 34 条 · 分句条件义务](条文补录601.lean#L1353) · [35](河北省实施《中华人民共和国残疾人保障法》办法.lean#L11) · [第 36 条 · 义务](行为规范002.lean#L92) · [第 37 条 · 义务](行为规范002.lean#L96) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 39 条 · 义务](行为规范002.lean#L100) · [第 40 条 · 各级职责](条文补录701.lean#L1613) · [第 41 条 · 义务](行为规范002.lean#L104) · [第 42 条 · 义务](行为规范002.lean#L108) · [第 43 条 · 义务](行为规范002.lean#L112) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 45 条 · 阶段义务](条文补录501.lean#L730) · [第 46 条 · 义务](行为规范002.lean#L116) · [第 47 条 · 义务](行为规范002.lean#L120) · [第 48 条 · 义务](行为规范002.lean#L124) · [第 49 条 · 条件义务](条文补录401.lean#L1757) · [第 50 条 · 义务](行为规范002.lean#L128) · [第 51 条 · 单独分句中的选择办理](条文补录16401.lean#L335) · [第 52 条 · 义务](行为规范002.lean#L132) · [53](河北省实施《中华人民共和国残疾人保障法》办法.lean#L28) · [第 54 条 · 县级以上职责](条文补录701.lean#L1626) · [第 55 条 · 鼓励事项](条文补录1501.lean#L768) · [第 56 条 · 义务](行为规范002.lean#L136) · [第 57 条 · 行动优先性核对](条文补录2501.lean#L611) · [第 58 条 · 义务](行为规范002.lean#L140) · [第 59 条 · 义务](行为规范002.lean#L144) · [第 60 条 · 义务](行为规范002.lean#L148) · [第 61 条 · 义务](行为规范002.lean#L152) · [第 62 条 · 义务与禁止](条文补录601.lean#L1366) · [第 63 条 · 义务](行为规范002.lean#L156) · [第 64 条 · 义务](行为规范002.lean#L160) · [第 65 条 · 层级履行核对](条文补录4701.lean#L238) · [第 66 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 67 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 69 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L501) · [第 71 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 72 条 · 司法机关追究分支](条文补录1001.lean#L1001) · [第 73 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 74 条 · 何时开始施行](条文补录14202.lean#L1051) |
| [河北省实施《中华人民共和国民族区域自治法》若干规定](原文/河北省实施《中华人民共和国民族区域自治法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535) | 37 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L245) · [第 2 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 3 条 · 义务](行为规范006.lean#L12) · [第 4 条 · 依法履行事项核对](条文补录5501.lean#L110) · [第 5 条 · 期限余量](数值规则.lean#L926) · [第 6 条 · 义务](行为规范006.lean#L16) · [7](河北省实施《中华人民共和国民族区域自治法》若干规定.lean#L11) · [第 8 条 · 义务](行为规范006.lean#L20) · [第 9 条 · 办理程度核对](条文补录2501.lean#L624) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 11 条 · 义务](行为规范006.lean#L24) · [第 12 条 · 义务](行为规范006.lean#L28) · [第 13 条 · 义务](行为规范006.lean#L32) · [第 14 条 · 义务](行为规范006.lean#L36) · [第 15 条 · 义务](行为规范006.lean#L40) · [16](河北省实施《中华人民共和国民族区域自治法》若干规定.lean#L31) · [第 17 条 · 义务](行为规范006.lean#L44) · [第 18 条 · 义务](行为规范006.lean#L48) · [第 19 条 · 义务](行为规范006.lean#L52) · [第 20 条 · 义务](行为规范006.lean#L56) · [第 21 条 · 义务](行为规范006.lean#L60) · [第 22 条 · 义务](行为规范006.lean#L64) · [第 23 条 · 义务](行为规范006.lean#L68) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 25 条 · 义务](行为规范006.lean#L72) · [第 26 条 · 加强工作](条文补录1701.lean#L311) · [第 27 条 · 义务](行为规范006.lean#L76) · [第 28 条 · 义务](行为规范006.lean#L80) · [第 29 条 · 并列义务](条文补录401.lean#L1770) · [第 30 条 · 义务](行为规范006.lean#L84) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 32 条 · 义务](行为规范006.lean#L88) · [第 33 条 · 义务](行为规范006.lean#L92) · [第 34 条 · 明示办理依据和办理记录](条文补录10901.lean#L318) · [第 35 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L185) · [第 36 条 · 上级的地方定义](条文补录38605.lean#L7) · [第 37 条 · 何时开始施行](条文补录14202.lean#L1065) |
| [河北省实施《中华人民共和国气象法》办法](原文/河北省实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147) | 28 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 4 条 · 义务](行为规范006.lean#L99) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 6 条 · 普遍禁止](条文补录701.lean#L1639) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L743) · [第 8 条 · 义务](行为规范006.lean#L103) · [9](河北省实施《中华人民共和国气象法》办法.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L212) · [第 13 条 · 条件义务](条文补录401.lean#L1783) · [第 14 条 · 并列行为核对](条文补录2301.lean#L642) · [第 15 条 · 义务](行为规范006.lean#L107) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 17 条 · 义务](行为规范006.lean#L111) · [第 18 条 · 义务](行为规范006.lean#L115) · [第 19 条 · 义务](行为规范006.lean#L119) · [第 20 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [21](河北省实施《中华人民共和国气象法》办法.lean#L27) · [第 22 条 · 阶段义务](条文补录501.lean#L756) · [第 23 条 · 罚款区间](条文补录002.lean#L1340) · [第 24 条 · 罚款区间](数值规则.lean#L939) · [第 25 条 · 罚款区间](条文补录002.lean#L1353) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 27 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L147) · [第 28 条 · 何时开始施行](条文补录14202.lean#L1079) |
| [河北省实施《中华人民共和国水法》办法](原文/河北省实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2) | 60 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L1470) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L335) · [第 4 条 · 义务](行为规范002.lean#L167) · [第 5 条 · 义务](行为规范002.lean#L171) · [第 6 条 · 义务](行为规范002.lean#L175) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 8 条 · 义务](行为规范002.lean#L179) · [第 9 条 · 义务](行为规范002.lean#L183) · [第 10 条 · 制定编制主体](条文补录2201.lean#L727) · [第 11 条 · 规划方案核对](条文补录1401.lean#L715) · [第 12 条 · 义务](行为规范002.lean#L187) · [第 13 条 · 义务](行为规范002.lean#L191) · [第 14 条 · 义务](行为规范002.lean#L195) · [第 15 条 · 鼓励事项](条文补录1501.lean#L782) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 17 条 · 公示公开要求](条文补录2401.lean#L297) · [第 18 条 · 县级以上职责](条文补录701.lean#L1652) · [第 19 条 · 义务](行为规范002.lean#L199) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1196) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 23 条 · 条件禁令分支核对](条文补录3701.lean#L684) · [第 24 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 25 条 · 分句条件义务](条文补录601.lean#L1379) · [第 26 条 · 符合要求核对](条文补录3801.lean#L194) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L769) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L430) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 31 条 · 直接负责事项](条文补录801.lean#L836) · [第 32 条 · 义务](行为规范002.lean#L203) · [第 33 条 · 义务](行为规范002.lean#L207) · [第 34 条 · 义务](行为规范002.lean#L211) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [36](河北省实施《中华人民共和国水法》办法.lean#L11) · [37](河北省实施《中华人民共和国水法》办法.lean#L34) · [第 38 条 · 义务](行为规范002.lean#L215) · [第 39 条 · 义务](行为规范002.lean#L219) · [第 40 条 · 义务](行为规范002.lean#L223) · [第 41 条 · 制度运行与推行核对](条文补录14205.lean#L11) · [第 42 条 · 义务](行为规范002.lean#L227) · [第 43 条 · 义务](行为规范002.lean#L231) · [第 44 条 · 义务](行为规范002.lean#L235) · [第 45 条 · 义务](行为规范002.lean#L239) · [第 46 条 · 义务](行为规范002.lean#L243) · [第 47 条 · 义务](行为规范002.lean#L247) · [第 48 条 · 义务](行为规范002.lean#L251) · [第 49 条 · 并列行为核对](条文补录2301.lean#L656) · [第 50 条 · 条件义务](条文补录401.lean#L1796) · [第 51 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 52 条 · 制定文件](条文补录1601.lean#L636) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 54 条 · 遵照依据核对](条文补录2701.lean#L571) · [第 55 条 · 及时办理](条文补录1201.lean#L1209) · [第 56 条 · 义务](行为规范002.lean#L255) · [第 57 条 · 义务](行为规范002.lean#L259) · [第 58 条 · 列举行为处分核对](条文补录3401.lean#L222) · [第 59 条 · 处理依据转引核对](条文补录13701.lean#L371) · [第 60 条 · 何时开始施行](条文补录14202.lean#L1093) |
| [河北省实施《中华人民共和国矿山安全法》办法](原文/河北省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5) | 28 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 县级以上职责](条文补录701.lean#L1665) · [第 4 条 · 办理管理主体](条文补录2201.lean#L740) · [第 5 条 · 义务](行为规范006.lean#L126) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L281) · [第 7 条 · 分句条件禁止](条文补录601.lean#L1392) · [第 8 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L164) · [第 9 条 · 指定事件之后的办理记录](条文补录14811.lean#L26) · [第 10 条 · 分句条件禁止](条文补录601.lean#L1405) · [第 11 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L29) · [第 12 条 · 义务](行为规范006.lean#L130) · [第 13 条 · 法律法规转致](条文补录1001.lean#L1027) · [第 14 条 · 分句条件禁止](条文补录601.lean#L1418) · [第 15 条 · 单独分句中的选择办理](条文补录16401.lean#L353) · [第 16 条 · 义务](行为规范006.lean#L134) · [第 17 条 · 并列行为核对](条文补录2301.lean#L670) · [第 18 条 · 义务](行为规范006.lean#L138) · [第 19 条 · 普遍禁止](条文补录701.lean#L1678) · [20](河北省实施《中华人民共和国矿山安全法》办法.lean#L11) · [第 21 条 · 阶段义务](条文补录501.lean#L782) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L1040) · [24](河北省实施《中华人民共和国矿山安全法》办法.lean#L31) · [第 25 条 · 罚款区间](数值规则.lean#L952) · [第 26 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L300) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 28 条 · 何时开始施行](条文补录14202.lean#L1107) |
| [河北省实施《中华人民共和国红十字会法》办法](原文/河北省实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145) | 26 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L624) · [第 2 条 · 组织和机构的层级门槛](条文补录36301.lean#L27) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 5 条 · 义务](行为规范002.lean#L266) · [第 6 条 · 义务](行为规范002.lean#L270) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 8 条 · 普遍禁止](条文补录701.lean#L1691) · [9](河北省实施《中华人民共和国红十字会法》办法.lean#L11) · [第 10 条 · 鼓励事项](条文补录1501.lean#L796) · [11](河北省实施《中华人民共和国红十字会法》办法.lean#L27) · [第 12 条 · 履行时间限定核对](条文补录6201.lean#L154) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 14 条 · 监督主体与受监督对象](条文补录23201.lean#L71) · [第 15 条 · 义务](行为规范002.lean#L274) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L289) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 18 条 · 义务](行为规范002.lean#L278) · [第 19 条 · 义务](行为规范002.lean#L282) · [第 20 条 · 办理程度核对](条文补录2501.lean#L650) · [第 21 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L44) · [第 22 条 · 义务](行为规范002.lean#L286) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L529) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 26 条 · 何时开始施行](条文补录14202.lean#L1124) |
| [河北省实施《中华人民共和国道路交通安全法》办法](原文/河北省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044) | 83 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 地域和事项](条文补录301.lean#L1487) · [第 3 条 · 义务](行为规范006.lean#L145) · [第 4 条 · 直接负责事项](条文补录801.lean#L851) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 6 条 · 分项义务](条文补录301.lean#L1503) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L1431) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L230) · [10](河北省实施《中华人民共和国道路交通安全法》办法.lean#L11) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [12](河北省实施《中华人民共和国道路交通安全法》办法.lean#L26) · [第 13 条 · 期限余量](数值规则.lean#L972) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 17 条 · 义务](行为规范006.lean#L149) · [第 18 条 · 分句条件义务](条文补录601.lean#L1444) · [第 19 条 · 书面方式](条文补录1201.lean#L1222) · [第 20 条 · 义务](行为规范006.lean#L153) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 23 条 · 分句条件义务](条文补录601.lean#L1457) · [第 24 条 · 许可条件与依据](条文补录2101.lean#L792) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 26 条 · 单独分句中的选择办理](条文补录16401.lean#L371) · [第 27 条 · 机动车最高时速的道路类型](条文补录39101.lean#L6) · [第 28 条 · 阶段义务](条文补录501.lean#L795) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 30 条 · 同句分段核对义务与义务](条文补录13001.lean#L66) · [第 31 条 · 阶段义务](条文补录501.lean#L808) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L232) · [第 33 条 · 分项义务](条文补录301.lean#L1525) · [第 34 条 · 分项义务](条文补录301.lean#L1545) · [第 35 条 · 分项义务](条文补录301.lean#L1564) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 38 条 · 阶段义务](条文补录501.lean#L821) · [第 39 条 · 年满周岁](条文补录101.lean#L1341) · [第 40 条 · 分项禁止](条文补录301.lean#L1583) · [第 41 条 · 分项义务](条文补录301.lean#L1602) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 44 条 · 阶段义务](条文补录501.lean#L834) · [第 45 条 · 义务](行为规范006.lean#L157) · [第 46 条 · 机构身份与应办事项记录](条文补录14818.lean#L64) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 48 条 · 义务](行为规范006.lean#L161) · [第 49 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 50 条 · 逐年办理](条文补录1201.lean#L1235) · [第 51 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 53 条 · 阶段义务](条文补录501.lean#L847) · [第 54 条 · 并列义务](条文补录401.lean#L1809) · [第 55 条 · 义务](行为规范006.lean#L165) · [第 56 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 57 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L353) · [第 58 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L371) · [第 59 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L389) · [第 60 条 · 条件义务](条文补录401.lean#L1822) · [第 61 条 · 数量下限](条文补录101.lean#L1361) · [第 62 条 · 条件下的义务与禁止](条文补录601.lean#L1496) · [第 63 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 64 条 · 义务](行为规范006.lean#L169) · [第 65 条 · 主体权利行使](条文补录901.lean#L935) · [第 66 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 67 条 · 日数余量](条文补录002.lean#L1366) · [第 68 条 · 单类引用要求核对](条文补录5201.lean#L417) · [第 69 条 · 任一情形](条文补录002.lean#L1382) · [第 70 条 · 任一情形](条文补录002.lean#L1399) · [第 71 条 · 任一情形](条文补录002.lean#L1415) · [第 72 条 · 任一情形](条文补录002.lean#L1433) · [第 73 条 · 任一情形](条文补录002.lean#L1449) · [第 74 条 · 任一情形](条文补录002.lean#L1466) · [第 75 条 · 列举情形之一](条文补录301.lean#L1621) · [第 76 条 · 任一情形](条文补录002.lean#L1482) · [第 77 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 78 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 79 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 80 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L407) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 82 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L505) · [第 83 条 · 何时开始施行](条文补录14202.lean#L1138) |
| [河北省实施《中华人民共和国防洪法》办法](原文/河北省实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360) | 52 | [第 1 条 · 地方制定条款中的本地实际](条文补录31001.lean#L12) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 直接负责事项](条文补录801.lean#L866) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 规划方案核对](条文补录1401.lean#L728) · [第 8 条 · 分项义务](条文补录301.lean#L1652) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 10 条 · 会同分工核对](条文补录4401.lean#L76) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 12 条 · 规划方案核对](条文补录1401.lean#L741) · [第 13 条 · 完整前件与指定办理分支](条文补录13201.lean#L113) · [第 14 条 · 义务](行为规范006.lean#L176) · [第 15 条 · 明示应办分句的履行与缺失](条文补录31005.lean#L9) · [第 16 条 · 义务](行为规范006.lean#L180) · [第 17 条 · 义务](行为规范006.lean#L184) · [第 18 条 · 制定编制主体](条文补录2201.lean#L753) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 20 条 · 条件禁止](条文补录402.lean#L15) · [第 21 条 · 原列首项的适用要件与按项核对列明范围](条文补录31003.lean#L12) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 23 条 · 义务](行为规范006.lean#L188) · [第 24 条 · 义务](行为规范006.lean#L192) · [第 25 条 · 条件禁止](条文补录402.lean#L28) · [第 26 条 · 分句条件义务](条文补录601.lean#L1509) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 28 条 · 义务](行为规范006.lean#L196) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 30 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 31 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L556) · [第 33 条 · 阶段义务](条文补录501.lean#L860) · [第 34 条 · 当时授权分支核对](条文补录3701.lean#L712) · [第 35 条 · 办理管理主体](条文补录2201.lean#L766) · [第 36 条 · 决定审批主体](条文补录2201.lean#L779) · [第 37 条 · 明确转引的办理依据及事项](条文补录31004.lean#L10) · [第 38 条 · 组织实施主体](条文补录2201.lean#L792) · [39](河北省实施《中华人民共和国防洪法》办法.lean#L11) · [第 40 条 · 各级职责](条文补录701.lean#L1704) · [第 41 条 · 义务](行为规范006.lean#L200) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 43 条 · 两项义务分句核对](条文补录4901.lean#L97) · [44](河北省实施《中华人民共和国防洪法》办法.lean#L36) · [第 45 条 · 罚款区间](数值规则.lean#L985) · [第 46 条 · 责令事项及前提核对](条文补录13701.lean#L389) · [第 47 条 · 罚款上限](条文补录101.lean#L1372) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 49 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录31002.lean#L10) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L543) · [第 51 条 · 办理管理主体](条文补录2201.lean#L805) · [第 52 条 · 何时开始施行](条文补录32004.lean#L14) |
| [河北省实施《中华人民共和国集会游行示威法》办法](原文/河北省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b) | 22 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L263) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 义务](行为规范006.lean#L207) · [4](河北省实施《中华人民共和国集会游行示威法》办法.lean#L11) · [5](河北省实施《中华人民共和国集会游行示威法》办法.lean#L36) · [第 6 条 · 任一情形](条文补录002.lean#L1507) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 8 条 · 清单义务适用](条文补录2001.lean#L377) · [第 9 条 · 义务](行为规范006.lean#L211) · [第 10 条 · 日数余量](条文补录002.lean#L1523) · [第 11 条 · 任一情形](条文补录002.lean#L1537) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 14 条 · 日数余量](条文补录002.lean#L1555) · [第 15 条 · 同一事项中的两类活动记录](条文补录35002.lean#L10) · [第 16 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L57) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 18 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L317) · [第 19 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L425) · [第 20 条 · 期限余量](数值规则.lean#L998) · [第 21 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 22 条 · 何时开始施行](条文补录14202.lean#L1152) |
| [河北省实施宪法宣誓制度办法](原文/河北省实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164e9b3f91d099e) | 8 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L642) · [2](河北省实施宪法宣誓制度办法.lean#L11) · [第 3 条 · 组织实施主体](条文补录2201.lean#L818) · [4](河北省实施宪法宣誓制度办法.lean#L39) · [第 5 条 · 可选行为及其限定核对](条文补录7601.lean#L732) · [第 6 条 · 地方宣誓条款的承诺次序](条文补录32503.lean#L8) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 8 条 · 指定主体实际经办的核对](条文补录14206.lean#L10) |
| [河北省封山育林条例](原文/河北省封山育林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L660) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 4 条 · 原则适用核对](条文补录3801.lean#L250) · [第 5 条 · 直接负责事项](条文补录801.lean#L881) · [第 6 条 · 义务](行为规范006.lean#L218) · [第 7 条 · 义务](行为规范006.lean#L222) · [第 8 条 · 义务](行为规范006.lean#L226) · [9](河北省封山育林条例.lean#L11) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 11 条 · 分句条件义务](条文补录601.lean#L1522) · [第 12 条 · 主体许可行为](条文补录901.lean#L948) · [第 13 条 · 义务](行为规范006.lean#L230) · [第 14 条 · 义务](行为规范006.lean#L234) · [第 15 条 · 义务](行为规范006.lean#L238) · [第 16 条 · 义务](行为规范006.lean#L242) · [第 17 条 · 义务](行为规范006.lean#L246) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L252) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L748) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L1379) · [21](河北省封山育林条例.lean#L27) · [第 22 条 · 罚款区间](数值规则.lean#L1011) · [第 23 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L557) · [第 25 条 · 何时开始施行](条文补录14202.lean#L1169) |
| [河北省居家养老服务条例](原文/河北省居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L678) · [第 2 条 · 地域和事项](条文补录301.lean#L1672) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [5](河北省居家养老服务条例.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 7 条 · 分项义务](条文补录301.lean#L1688) · [第 8 条 · 直接负责事项](条文补录801.lean#L896) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L216) · [第 10 条 · 协助职责核对](条文补录2801.lean#L572) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L585) · [第 13 条 · 鼓励事项](条文补录1501.lean#L810) · [14](河北省居家养老服务条例.lean#L38) · [第 15 条 · 义务](行为规范006.lean#L253) · [第 16 条 · 义务](行为规范006.lean#L257) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 19 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L522) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 21 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L101) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 23 条 · 义务](行为规范006.lean#L261) · [第 24 条 · 鼓励事项](条文补录1501.lean#L824) · [第 25 条 · 并列三项任务](条文补录1101.lean#L624) · [第 26 条 · 义务](行为规范006.lean#L265) · [第 27 条 · 罚款区间](数值规则.lean#L1029) · [第 28 条 · 罚款上限](条文补录101.lean#L1383) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L333) · [第 30 条 · 何时开始施行](条文补录14202.lean#L1183) |
| [河北省工会劳动法律监督条例](原文/河北省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L696) · [第 2 条 · 地域和事项](条文补录301.lean#L1711) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [第 5 条 · 县级以上职责](条文补录701.lean#L1717) · [第 6 条 · 义务](行为规范006.lean#L272) · [第 7 条 · 义务](行为规范006.lean#L276) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L117) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L810) · [第 10 条 · 适用语境与选择办理](条文补录13801.lean#L419) · [第 11 条 · 分项义务](条文补录301.lean#L1729) · [第 12 条 · 分项义务](条文补录301.lean#L1747) · [第 13 条 · 分项义务](条文补录301.lean#L1766) · [14](河北省工会劳动法律监督条例.lean#L11) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 16 条 · 工作日数余量](条文补录002.lean#L1569) · [第 17 条 · 工作日数余量](条文补录002.lean#L1583) · [第 18 条 · 阶段义务](条文补录501.lean#L873) · [第 19 条 · 条件义务](条文补录402.lean#L41) · [第 20 条 · 期限余量](数值规则.lean#L1043) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L1397) · [第 22 条 · 日数余量](条文补录002.lean#L1596) · [第 23 条 · 义务](行为规范006.lean#L280) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 25 条 · 义务](行为规范006.lean#L284) · [26](河北省工会劳动法律监督条例.lean#L26) · [第 27 条 · 县级以上职责](条文补录701.lean#L1730) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 31 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 32 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 33 条 · 损害赔偿的分支记录](条文补录19101.lean#L64) · [第 34 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 37 条 · 何时开始施行](条文补录002.lean#L1609) |
| [河北省平安建设条例](原文/河北省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e) | 60 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L714) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L162) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 4 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L556) · [第 5 条 · 同一事项的多项并列要求](条文补录31901.lean#L53) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L280) · [第 7 条 · 义务](行为规范002.lean#L293) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 9 条 · 加强工作](条文补录1701.lean#L324) · [第 10 条 · 分项义务](条文补录301.lean#L1784) · [第 11 条 · 义务](行为规范002.lean#L297) · [第 12 条 · 义务](行为规范002.lean#L301) · [第 13 条 · 义务](行为规范002.lean#L305) · [第 14 条 · 义务](行为规范002.lean#L309) · [第 15 条 · 义务](行为规范002.lean#L313) · [第 16 条 · 义务](行为规范002.lean#L317) · [第 17 条 · 义务](行为规范002.lean#L321) · [第 18 条 · 义务](行为规范002.lean#L325) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 20 条 · 义务](行为规范002.lean#L329) · [21](河北省平安建设条例.lean#L11) · [第 22 条 · 义务](行为规范002.lean#L333) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 24 条 · 义务](行为规范002.lean#L337) · [第 25 条 · 义务](行为规范002.lean#L341) · [第 26 条 · 明示主体的整句履行义务](条文补录15007.lean#L11) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 28 条 · 义务](行为规范002.lean#L345) · [第 29 条 · 各级职责](条文补录701.lean#L1743) · [第 30 条 · 条件义务](条文补录402.lean#L54) · [第 31 条 · 义务](行为规范002.lean#L349) · [第 32 条 · 义务](行为规范002.lean#L353) · [第 33 条 · 义务](行为规范002.lean#L357) · [第 34 条 · 义务](行为规范002.lean#L361) · [第 35 条 · 义务](行为规范002.lean#L365) · [第 36 条 · 并列三项任务](条文补录1101.lean#L637) · [第 37 条 · 正向行为及其限定核对](条文补录14825.lean#L28) · [第 38 条 · 义务](行为规范002.lean#L369) · [39](河北省平安建设条例.lean#L31) · [第 40 条 · 义务](行为规范002.lean#L373) · [第 41 条 · 加强工作](条文补录1701.lean#L337) · [第 42 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L124) · [第 43 条 · 义务](行为规范002.lean#L377) · [第 44 条 · 办理程度核对](条文补录2501.lean#L663) · [第 45 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 46 条 · 义务](行为规范002.lean#L381) · [第 47 条 · 并列三项任务](条文补录1101.lean#L650) · [第 48 条 · 条件义务](条文补录402.lean#L67) · [第 49 条 · 义务](行为规范002.lean#L385) · [第 50 条 · 许可条件与方式](条文补录2101.lean#L805) · [第 51 条 · 各级职责](条文补录701.lean#L1756) · [第 52 条 · 义务](行为规范002.lean#L389) · [第 53 条 · 义务](行为规范002.lean#L393) · [第 54 条 · 义务](行为规范002.lean#L397) · [第 55 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 56 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 58 条 · 限期指令核对](条文补录2601.lean#L180) · [第 59 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 60 条 · 何时开始施行](条文补录14202.lean#L1197) |
| [河北省建筑条例](原文/河北省建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69) | 67 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L732) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [第 4 条 · 日数余量](条文补录002.lean#L1622) · [第 5 条 · 日数余量](条文补录002.lean#L1637) · [第 6 条 · 并列行为核对](条文补录2301.lean#L684) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 8 条 · 可选行为记录](条文补录9901.lean#L316) · [第 9 条 · 可选事项正反记录核对](条文补录9701.lean#L812) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 11 条 · 并列行为核对](条文补录2301.lean#L698) · [第 12 条 · 两项明确义务](条文补录601.lean#L1535) · [第 13 条 · 阶段义务](条文补录501.lean#L886) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L124) · [第 15 条 · 日数余量](条文补录002.lean#L1650) · [第 16 条 · 日数余量](条文补录002.lean#L1666) · [第 17 条 · 日数余量](条文补录002.lean#L1679) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 19 条 · 期限余量](数值规则.lean#L1056) · [第 20 条 · 条件许可行为](条文补录901.lean#L961) · [第 21 条 · 义务](行为规范006.lean#L291) · [第 22 条 · 义务](行为规范006.lean#L295) · [第 23 条 · 义务](行为规范006.lean#L299) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 25 条 · 日数余量](条文补录002.lean#L1692) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L573) · [第 27 条 · 为字限定与同案行为核对](条文补录8101.lean#L296) · [第 28 条 · 条件义务](条文补录402.lean#L80) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 30 条 · 义务](行为规范006.lean#L303) · [第 31 条 · 义务](行为规范006.lean#L307) · [第 32 条 · 清单义务适用](条文补录2001.lean#L391) · [第 33 条 · 前件合读与禁止行为](条文补录15301.lean#L1451) · [第 34 条 · 义务](行为规范006.lean#L311) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 36 条 · 阶段义务](条文补录501.lean#L899) · [第 37 条 · 义务](行为规范006.lean#L315) · [第 38 条 · 义务](行为规范006.lean#L319) · [第 39 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 40 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 42 条 · 日数余量](条文补录002.lean#L1705) · [第 43 条 · 日数余量](条文补录002.lean#L1718) · [第 44 条 · 日数余量](条文补录002.lean#L1731) · [第 45 条 · 日数余量](条文补录002.lean#L1747) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L584) · [47](河北省建筑条例.lean#L11) · [第 48 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L120) · [第 49 条 · 义务](行为规范006.lean#L323) · [第 50 条 · 日数余量](条文补录002.lean#L1761) · [第 51 条 · 分项义务](条文补录301.lean#L1806) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 53 条 · 处理依据转引核对](条文补录13701.lean#L407) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [56](河北省建筑条例.lean#L24) · [第 57 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L334) · [第 58 条 · 同版引条前件](条文补录10201.lean#L30) · [第 59 条 · 罚款区间](条文补录002.lean#L1779) · [第 60 条 · 处罚条件及认定核对](条文补录13701.lean#L425) · [第 61 条 · 分句条件禁止](条文补录601.lean#L1548) · [第 62 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 65 条 · 条件授权分支核对](条文补录3701.lean#L740) · [第 66 条 · 排除适用与事项核对](条文补录8501.lean#L347) · [第 67 条 · 何时开始施行](条文补录14202.lean#L1211) |
| [河北省征兵工作条例](原文/河北省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303) | 54 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L26) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 5 条 · 职责主体与前置条件](条文补录19601.lean#L51) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 9 条 · 义务](行为规范006.lean#L330) · [第 10 条 · 义务与禁止](条文补录601.lean#L1561) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 12 条 · 义务](行为规范006.lean#L334) · [第 13 条 · 年满周岁](条文补录101.lean#L1394) · [第 14 条 · 义务](行为规范006.lean#L338) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 16 条 · 义务](行为规范006.lean#L342) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 19 条 · 地方机构职责与政策事项的具体对应](条文补录43101.lean#L7) · [第 20 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L9) · [第 21 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 22 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L61) · [第 23 条 · 条件许可行为](条文补录901.lean#L974) · [第 24 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 26 条 · 分工和事项分别核对](条文补录14204.lean#L40) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 28 条 · 义务](行为规范006.lean#L346) · [第 29 条 · 义务](行为规范006.lean#L350) · [第 30 条 · 分句条件义务](条文补录601.lean#L1574) · [第 31 条 · 职责主体与前置条件](条文补录19601.lean#L73) · [第 32 条 · 县级以上职责](条文补录701.lean#L1769) · [第 33 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L351) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 36 条 · 数量下限](条文补录101.lean#L1407) · [37](河北省征兵工作条例.lean#L11) · [第 38 条 · 许可条件与方式](条文补录2101.lean#L831) · [39](河北省征兵工作条例.lean#L27) · [第 40 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L209) · [第 41 条 · 县级以上职责](条文补录701.lean#L1782) · [第 42 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L78) · [第 43 条 · 阶段义务](条文补录501.lean#L912) · [第 44 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L368) · [第 45 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 47 条 · 分句条件义务](条文补录601.lean#L1587) · [第 48 条 · 罚款区间](数值规则.lean#L1069) · [第 49 条 · 倍数罚款](条文补录101.lean#L1418) · [第 50 条 · 倍数罚款](条文补录101.lean#L1432) · [第 51 条 · 罚款区间](条文补录002.lean#L1792) · [第 52 条 · 任一情形](条文补录002.lean#L1805) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 54 条 · 何时开始施行](条文补录002.lean#L1822) |
| [河北省律师执业保障和规范条例](原文/河北省律师执业保障和规范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L750) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 4 条 · 先义务后禁止分句核对](条文补录4901.lean#L114) · [第 5 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L220) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 7 条 · 义务](行为规范006.lean#L357) · [第 8 条 · 义务](行为规范006.lean#L361) · [第 9 条 · 工作日数余量](条文补录002.lean#L1835) · [第 10 条 · 条件义务](条文补录402.lean#L93) · [第 11 条 · 工作日数余量](条文补录002.lean#L1849) · [第 12 条 · 工作日数余量](条文补录002.lean#L1862) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1600) · [第 14 条 · 数量下限](条文补录101.lean#L1446) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L824) · [第 16 条 · 可选行为记录](条文补录9901.lean#L335) · [第 17 条 · 条件义务](条文补录402.lean#L106) · [第 18 条 · 分句条件义务](条文补录601.lean#L1613) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 20 条 · 分句条件义务](条文补录601.lean#L1626) · [第 21 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L51) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1639) · [第 23 条 · 任一情形](条文补录002.lean#L1876) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L310) · [第 25 条 · 及时办理](条文补录1201.lean#L1248) · [第 26 条 · 及时办理](条文补录1201.lean#L1261) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 28 条 · 义务](行为规范006.lean#L365) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L385) · [第 30 条 · 县级以上职责](条文补录701.lean#L1795) · [31](河北省律师执业保障和规范条例.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 33 条 · 阶段禁止](条文补录501.lean#L925) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L674) · [第 36 条 · 禁止行为](条文补录002.lean#L1893) · [第 37 条 · 办理程度核对](条文补录2501.lean#L676) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L1274) · [40](河北省律师执业保障和规范条例.lean#L42) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 43 条 · 条件与行为同案核对](条文补录8201.lean#L56) · [第 44 条 · 条件许可行为](条文补录901.lean#L987) · [第 45 条 · 义务](行为规范006.lean#L369) · [第 46 条 · 义务](行为规范006.lean#L373) · [第 47 条 · 日数余量](条文补录002.lean#L1911) · [第 48 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 51 条 · 罚款区间](条文补录002.lean#L1924) · [第 52 条 · 罚款区间](数值规则.lean#L1082) · [第 53 条 · 罚款区间](条文补录002.lean#L1941) · [第 54 条 · 条件许可行为](条文补录901.lean#L1000) · [第 55 条 · 何时开始施行](条文补录14202.lean#L1225) |
| [河北省志愿服务条例](原文/河北省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L768) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 原则适用核对](条文补录3801.lean#L278) · [第 5 条 · 义务](行为规范006.lean#L380) · [第 6 条 · 直接负责事项](条文补录801.lean#L911) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 9 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L838) · [11](河北省志愿服务条例.lean#L11) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 13 条 · 清单义务适用](条文补录2001.lean#L405) · [第 14 条 · 主体许可行为](条文补录901.lean#L1013) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 16 条 · 清单义务适用](条文补录2001.lean#L419) · [第 17 条 · 阶段义务](条文补录501.lean#L938) · [第 18 条 · 义务](行为规范006.lean#L384) · [第 19 条 · 义务](行为规范006.lean#L388) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L951) · [第 21 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 22 条 · 许可条件与依据](条文补录2101.lean#L844) · [第 23 条 · 工作措施与目标分列核对](条文补录15006.lean#L12) · [第 24 条 · 义务](行为规范006.lean#L392) · [第 25 条 · 任一情形](条文补录002.lean#L1959) · [第 26 条 · 清单义务适用](条文补录2001.lean#L433) · [第 27 条 · 制定文件](条文补录1601.lean#L727) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L825) · [第 30 条 · 可选事项正反记录核对](条文补录9701.lean#L872) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 32 条 · 义务](行为规范006.lean#L396) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 35 条 · 义务](行为规范006.lean#L400) · [第 36 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L95) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 38 条 · 义务](行为规范006.lean#L404) · [第 39 条 · 义务](行为规范006.lean#L408) · [第 40 条 · 前件和对应事项之同时办理](条文补录19501.lean#L350) · [第 41 条 · 鼓励事项](条文补录1501.lean#L852) · [第 42 条 · 鼓励事项](条文补录1501.lean#L866) · [第 43 条 · 条件义务](条文补录402.lean#L119) · [44](河北省志愿服务条例.lean#L32) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 47 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L402) · [第 48 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L361) · [第 50 条 · 何时开始施行](条文补录14202.lean#L1239) |
| [河北省技术市场条例](原文/河北省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L786) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L375) · [第 3 条 · 义务](行为规范006.lean#L415) · [第 4 条 · 分项义务](条文补录301.lean#L1825) · [第 5 条 · 并列两项任务](条文补录1101.lean#L663) · [第 6 条 · 并列主体的行为义务](条文补录14824.lean#L26) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 8 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L95) · [第 10 条 · 并列行为核对](条文补录2301.lean#L712) · [第 11 条 · 禁止行为](条文补录002.lean#L1978) · [12](河北省技术市场条例.lean#L11) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 14 条 · 如实提供](条文补录1201.lean#L1287) · [第 15 条 · 决定审批主体](条文补录2201.lean#L831) · [16](河北省技术市场条例.lean#L33) · [第 17 条 · 期限余量](数值规则.lean#L1098) · [第 18 条 · 分句条件义务](条文补录601.lean#L1652) · [第 19 条 · 技术合同认定登记的保密义务主体](条文补录36901.lean#L7) · [第 20 条 · 阶段义务](条文补录501.lean#L964) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 22 条 · 条件许可行为](条文补录901.lean#L1026) · [第 23 条 · 义务](行为规范006.lean#L419) · [第 24 条 · 义务](行为规范006.lean#L423) · [第 25 条 · 义务](行为规范006.lean#L427) · [第 26 条 · 义务](行为规范006.lean#L431) · [第 27 条 · 义务](行为规范006.lean#L435) · [第 28 条 · 义务](行为规范006.lean#L439) · [第 29 条 · 主体权利行使](条文补录901.lean#L1039) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L571) · [第 32 条 · 依法办理主体核对](条文补录5501.lean#L138) · [第 33 条 · 责任转致核对](条文补录3301.lean#L152) · [第 34 条 · 何时开始施行](条文补录14202.lean#L1253) |
| [河北省推进京津冀社会保障卡一卡通规定](原文/河北省推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L281) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 5 条 · 义务](行为规范002.lean#L404) · [第 6 条 · 直接负责事项](条文补录801.lean#L926) · [第 7 条 · 义务](行为规范002.lean#L408) · [第 8 条 · 明确事项核对](条文补录3001.lean#L155) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L1595) · [第 11 条 · 首项明确行为的选择办理](条文补录18401.lean#L317) · [第 12 条 · 可选行为记录](条文补录9901.lean#L354) · [13](河北省推进京津冀社会保障卡一卡通规定.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L880) · [第 15 条 · 鼓励事项](条文补录1501.lean#L894) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [17](河北省推进京津冀社会保障卡一卡通规定.lean#L26) · [第 18 条 · 义务](行为规范002.lean#L412) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L152) · [第 21 条 · 并列五项任务](条文补录1101.lean#L676) · [第 22 条 · 义务](行为规范002.lean#L416) · [第 23 条 · 阶段义务](条文补录501.lean#L977) · [第 24 条 · 责令事项核对](条文补录2601.lean#L194) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L236) · [第 26 条 · 何时开始施行](条文补录14202.lean#L1267) |
| [河北省散居少数民族权益保障条例](原文/河北省散居少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L278) · [第 4 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 7 条 · 普遍禁止](条文补录701.lean#L1808) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [第 9 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L45) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 11 条 · 与字限定与同案行为核对](条文补录8101.lean#L311) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 13 条 · 事后履责分支核对](条文补录3701.lean#L754) · [14](河北省散居少数民族权益保障条例.lean#L11) · [第 15 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L112) · [第 16 条 · 可选办理方式](条文补录3101.lean#L852) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L516) · [第 18 条 · 制定发展计划时的照顾义务](条文补录40203.lean#L7) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 20 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L96) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L534) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L326) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L449) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 28 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L129) · [第 29 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [第 32 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 33 条 · 组织职责核对](条文补录2801.lean#L598) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [35](河北省散居少数民族权益保障条例.lean#L28) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 37 条 · 禁止行为与对象同案核对](条文补录7601.lean#L796) · [第 38 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L132) · [第 39 条 · 司法机关追究分支](条文补录1001.lean#L1157) · [第 40 条 · 可选行为逐份记录核对](条文补录9101.lean#L372) · [第 41 条 · 何时开始施行](条文补录14202.lean#L1284) |
| [河北省数字经济促进条例](原文/河北省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015) | 81 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L804) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 4 条 · 义务](行为规范006.lean#L446) · [第 5 条 · 直接负责事项](条文补录801.lean#L941) · [第 6 条 · 义务](行为规范006.lean#L450) · [第 7 条 · 义务](行为规范006.lean#L454) · [第 8 条 · 义务](行为规范006.lean#L458) · [第 9 条 · 县级以上职责](条文补录701.lean#L1821) · [第 10 条 · 县级以上职责](条文补录702.lean#L14) · [第 11 条 · 义务](行为规范006.lean#L462) · [第 12 条 · 并列三项任务](条文补录1101.lean#L689) · [第 13 条 · 县级以上职责](条文补录702.lean#L27) · [第 14 条 · 并列四项任务](条文补录1101.lean#L702) · [第 15 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 16 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 17 条 · 会同办理](条文补录1201.lean#L1300) · [第 18 条 · 并列原则核对](条文补录1401.lean#L754) · [第 19 条 · 条件义务](条文补录402.lean#L132) · [第 20 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L146) · [第 22 条 · 鼓励事项](条文补录1501.lean#L908) · [第 23 条 · 义务](行为规范006.lean#L466) · [第 24 条 · 义务](行为规范006.lean#L470) · [第 25 条 · 县级以上职责](条文补录702.lean#L40) · [第 26 条 · 义务](行为规范006.lean#L474) · [第 27 条 · 分句条件义务](条文补录601.lean#L1665) · [第 28 条 · 普遍义务](条文补录702.lean#L53) · [第 29 条 · 义务](行为规范006.lean#L478) · [第 30 条 · 县级以上机关的属地与职能](条文补录31401.lean#L201) · [31](河北省数字经济促进条例.lean#L11) · [第 32 条 · 义务](行为规范006.lean#L482) · [第 33 条 · 县级以上职责](条文补录702.lean#L66) · [第 34 条 · 县级以上职责](条文补录702.lean#L79) · [第 35 条 · 县级以上职责](条文补录702.lean#L92) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 37 条 · 义务](行为规范006.lean#L486) · [第 38 条 · 义务](行为规范006.lean#L490) · [第 39 条 · 义务](行为规范006.lean#L494) · [第 40 条 · 义务](行为规范006.lean#L498) · [第 41 条 · 并列三项任务](条文补录1101.lean#L715) · [第 42 条 · 义务](行为规范006.lean#L502) · [第 43 条 · 义务](行为规范006.lean#L506) · [第 44 条 · 义务](行为规范006.lean#L510) · [第 45 条 · 县级以上职责](条文补录702.lean#L105) · [第 46 条 · 义务](行为规范006.lean#L514) · [第 47 条 · 义务](行为规范006.lean#L518) · [第 48 条 · 义务](行为规范006.lean#L522) · [第 49 条 · 义务](行为规范006.lean#L526) · [第 50 条 · 县级以上职责](条文补录702.lean#L118) · [第 51 条 · 推动职责核对](条文补录2801.lean#L611) · [第 52 条 · 义务](行为规范006.lean#L530) · [第 53 条 · 义务](行为规范006.lean#L534) · [第 54 条 · 义务](行为规范006.lean#L538) · [第 55 条 · 义务](行为规范006.lean#L542) · [第 56 条 · 并列三项任务](条文补录1101.lean#L728) · [第 57 条 · 义务](行为规范006.lean#L546) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 59 条 · 义务](行为规范006.lean#L550) · [第 60 条 · 义务](行为规范006.lean#L554) · [第 61 条 · 推动职责核对](条文补录2801.lean#L624) · [第 62 条 · 义务](行为规范006.lean#L558) · [第 63 条 · 义务](行为规范006.lean#L562) · [第 64 条 · 义务](行为规范006.lean#L566) · [第 65 条 · 义务](行为规范006.lean#L570) · [66](河北省数字经济促进条例.lean#L27) · [第 67 条 · 义务](行为规范006.lean#L574) · [第 68 条 · 义务](行为规范006.lean#L578) · [第 69 条 · 义务](行为规范006.lean#L582) · [第 70 条 · 义务](行为规范006.lean#L586) · [第 71 条 · 义务](行为规范006.lean#L590) · [第 72 条 · 县级以上职责](条文补录702.lean#L131) · [第 73 条 · 县级以上职责](条文补录702.lean#L144) · [第 74 条 · 县级以上职责](条文补录702.lean#L157) · [第 75 条 · 义务](行为规范006.lean#L594) · [第 76 条 · 义务](行为规范006.lean#L598) · [第 77 条 · 义务](行为规范006.lean#L602) · [第 78 条 · 义务](行为规范006.lean#L606) · [第 79 条 · 列举行为择一核对](条文补录4201.lean#L585) · [第 80 条 · 法律行政法规转致](条文补录1001.lean#L1170) · [第 81 条 · 何时开始施行](条文补录002.lean#L1996) |
| [河北省文明行为促进条例](原文/河北省文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L822) · [第 2 条 · 地域和事项](条文补录301.lean#L1847) · [第 3 条 · 并列原则核对](条文补录1401.lean#L767) · [第 4 条 · 分工和明示地域核对](条文补录14204.lean#L55) · [第 5 条 · 义务](行为规范006.lean#L613) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L170) · [第 7 条 · 义务](行为规范006.lean#L617) · [第 8 条 · 义务](行为规范006.lean#L621) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L725) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L742) · [12](河北省文明行为促进条例.lean#L11) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [14](河北省文明行为促进条例.lean#L32) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L607) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L590) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L268) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L607) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L487) · [第 21 条 · 同一事项的多项并列要求](条文补录31901.lean#L68) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 23 条 · 鼓励事项](条文补录1501.lean#L922) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 26 条 · 周期办理](条文补录1201.lean#L1313) · [第 27 条 · 县级以上职责](条文补录702.lean#L183) · [第 28 条 · 各级职责](条文补录702.lean#L196) · [第 29 条 · 及时办理](条文补录1201.lean#L1326) · [第 30 条 · 义务](行为规范006.lean#L625) · [第 31 条 · 并列行为核对](条文补录2301.lean#L726) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 33 条 · 义务](行为规范006.lean#L629) · [第 34 条 · 义务](行为规范006.lean#L633) · [第 35 条 · 义务](行为规范006.lean#L637) · [第 36 条 · 义务](行为规范006.lean#L641) · [第 37 条 · 条件许可行为](条文补录901.lean#L1052) · [第 38 条 · 义务](行为规范006.lean#L645) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 40 条 · 首项明确行为的选择办理](条文补录18401.lean#L368) · [第 41 条 · 义务](行为规范006.lean#L649) · [第 42 条 · 县级以上职责](条文补录702.lean#L209) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 44 条 · 罚款区间](数值规则.lean#L1111) · [第 45 条 · 罚款区间](条文补录002.lean#L2009) · [第 46 条 · 罚款区间](条文补录002.lean#L2022) · [第 47 条 · 罚款区间](条文补录002.lean#L2039) · [第 48 条 · 罚款区间](条文补录002.lean#L2052) · [第 49 条 · 罚款上限](条文补录101.lean#L1458) · [第 50 条 · 条件许可行为](条文补录901.lean#L1065) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 52 条 · 何时开始施行](条文补录002.lean#L2065) |
| [河北省新能源发展促进条例](原文/河北省新能源发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L840) · [第 2 条 · 地域和事项](条文补录301.lean#L1864) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 义务](行为规范002.lean#L423) · [第 5 条 · 直接负责事项](条文补录801.lean#L956) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 7 条 · 义务](行为规范002.lean#L427) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 9 条 · 直接负责事项](条文补录801.lean#L971) · [第 10 条 · 义务](行为规范002.lean#L431) · [第 11 条 · 并列原则核对](条文补录1401.lean#L780) · [12](河北省新能源发展促进条例.lean#L11) · [第 13 条 · 征求职责核对](条文补录2801.lean#L637) · [第 14 条 · 义务](行为规范002.lean#L435) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 16 条 · 义务](行为规范002.lean#L439) · [17](河北省新能源发展促进条例.lean#L27) · [第 18 条 · 义务](行为规范002.lean#L443) · [第 19 条 · 义务](行为规范002.lean#L447) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 22 条 · 义务](行为规范002.lean#L451) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 24 条 · 义务](行为规范002.lean#L455) · [第 25 条 · 义务](行为规范002.lean#L459) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 29 条 · 义务](行为规范002.lean#L463) · [第 30 条 · 并列三项任务](条文补录1101.lean#L741) · [第 31 条 · 义务](行为规范002.lean#L467) · [第 32 条 · 义务](行为规范002.lean#L471) · [第 33 条 · 义务](行为规范002.lean#L475) · [第 34 条 · 义务](行为规范002.lean#L479) · [第 35 条 · 义务](行为规范002.lean#L483) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 37 条 · 义务](行为规范002.lean#L487) · [第 38 条 · 义务](行为规范002.lean#L491) · [第 39 条 · 县级以上职责](条文补录702.lean#L222) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 41 条 · 义务](行为规范002.lean#L495) · [第 42 条 · 义务](行为规范002.lean#L499) · [第 43 条 · 义务](行为规范002.lean#L503) · [第 44 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 45 条 · 列举事项的分项归属](条文补录12801.lean#L233) · [第 46 条 · 县级以上职责](条文补录702.lean#L235) · [第 47 条 · 义务](行为规范002.lean#L507) · [第 48 条 · 规定要求核对](条文补录1401.lean#L793) · [第 49 条 · 义务](行为规范002.lean#L511) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L599) · [第 51 条 · 处理依据转引核对](条文补录13701.lean#L443) · [第 52 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L443) · [第 53 条 · 责任转致核对](条文补录3301.lean#L166) · [第 54 条 · 何时开始施行](条文补录14202.lean#L1298) |
| [河北省新闻工作管理条例](原文/河北省新闻工作管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L299) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L552) · [第 6 条 · 义务](行为规范006.lean#L656) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L147) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L370) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 10 条 · 义务](行为规范006.lean#L660) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 13 条 · 全部条件](条文补录002.lean#L2078) · [14](河北省新闻工作管理条例.lean#L11) · [15](河北省新闻工作管理条例.lean#L34) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L385) · [第 17 条 · 禁止](行为规范006.lean#L664) · [第 18 条 · 分项义务](条文补录301.lean#L1881) · [第 19 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L990) · [第 21 条 · 可选行为记录](条文补录9901.lean#L373) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 23 条 · 条件下的两项禁止](条文补录601.lean#L1678) · [第 24 条 · 征求职责核对](条文补录2801.lean#L650) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 26 条 · 机构身份与可选事项记录](条文补录14818.lean#L82) · [第 27 条 · 义务](行为规范006.lean#L668) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L759) · [第 29 条 · 普遍禁止](条文补录702.lean#L248) · [第 30 条 · 期限余量](数值规则.lean#L1124) · [第 31 条 · 分句条件义务](条文补录601.lean#L1691) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L461) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L461) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L479) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 42 条 · 条件许可行为](条文补录901.lean#L1078) · [第 43 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 44 条 · 可选行为逐份记录核对](条文补录9101.lean#L390) · [第 45 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 46 条 · 何时开始施行](条文补录14202.lean#L1312) |
| [河北省旅游条例](原文/河北省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L858) · [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 办理程度核对](条文补录2501.lean#L689) · [第 4 条 · 义务](行为规范006.lean#L675) · [第 5 条 · 义务](行为规范006.lean#L679) · [第 6 条 · 县级以上职责](条文补录702.lean#L261) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 8 条 · 阶段义务](条文补录501.lean#L1003) · [第 9 条 · 条件义务](条文补录402.lean#L145) · [第 10 条 · 义务](行为规范006.lean#L683) · [第 11 条 · 义务](行为规范006.lean#L687) · [第 12 条 · 政策表述与资格](条文补录1901.lean#L965) · [第 13 条 · 义务](行为规范006.lean#L691) · [第 14 条 · 义务](行为规范006.lean#L695) · [第 15 条 · 并列两项任务](条文补录1101.lean#L754) · [第 16 条 · 义务](行为规范006.lean#L699) · [第 17 条 · 义务](行为规范006.lean#L703) · [第 18 条 · 义务](行为规范006.lean#L707) · [第 19 条 · 义务](行为规范006.lean#L711) · [第 20 条 · 分句条件义务](条文补录601.lean#L1704) · [第 21 条 · 登记备案要求](条文补录2401.lean#L310) · [第 22 条 · 两项禁止](条文补录601.lean#L1717) · [第 23 条 · 并列原则核对](条文补录1401.lean#L806) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L284) · [第 25 条 · 分项义务](条文补录302.lean#L30) · [26](河北省旅游条例.lean#L11) · [第 27 条 · 条件禁止](条文补录402.lean#L158) · [第 28 条 · 普遍禁止](条文补录702.lean#L274) · [29](河北省旅游条例.lean#L33) · [第 30 条 · 分句条件义务](条文补录601.lean#L1730) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L866) · [第 32 条 · 义务](行为规范006.lean#L715) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 34 条 · 适应关系核对](条文补录2701.lean#L597) · [第 35 条 · 标准规范核对](条文补录1401.lean#L819) · [第 36 条 · 义务](行为规范006.lean#L719) · [第 37 条 · 义务](行为规范006.lean#L723) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 39 条 · 义务](行为规范006.lean#L727) · [第 40 条 · 清单义务适用](条文补录2001.lean#L447) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 42 条 · 义务](行为规范006.lean#L731) · [第 43 条 · 义务](行为规范006.lean#L735) · [第 44 条 · 日数余量](条文补录002.lean#L2096) · [第 45 条 · 明列依据与办理记录核对](条文补录7401.lean#L446) · [第 46 条 · 义务](行为规范006.lean#L739) · [第 47 条 · 明示前提的承办核对](条文补录10601.lean#L182) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L613) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 50 条 · 罚款区间](条文补录002.lean#L2110) · [第 51 条 · 罚款区间](数值规则.lean#L1138) · [第 52 条 · 罚款区间](条文补录002.lean#L2123) · [第 53 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 54 条 · 责令事项核对](条文补录2601.lean#L208) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 56 条 · 何时开始施行](条文补录14202.lean#L1326) |
| [河北省机动车和非道路移动机械排放污染防治条例](原文/河北省机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L876) · [第 2 条 · 地域和事项](条文补录302.lean#L51) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 义务](行为规范006.lean#L746) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L936) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L1743) · [第 9 条 · 义务](行为规范006.lean#L750) · [第 10 条 · 义务](行为规范006.lean#L754) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 12 条 · 并列三项任务](条文补录1101.lean#L767) · [第 13 条 · 义务](行为规范006.lean#L758) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 15 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L419) · [第 16 条 · 条件义务](条文补录402.lean#L171) · [第 17 条 · 县级以上职责](条文补录702.lean#L287) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L610) · [19](河北省机动车和非道路移动机械排放污染防治条例.lean#L11) · [第 20 条 · 适用语境与禁止行为](条文补录13801.lean#L470) · [第 21 条 · 分句条件禁止](条文补录601.lean#L1756) · [第 22 条 · 义务](行为规范006.lean#L762) · [第 23 条 · 加强工作](条文补录1701.lean#L350) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L1339) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L425) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L1703) · [第 28 条 · 义务](行为规范006.lean#L766) · [第 29 条 · 分项义务](条文补录302.lean#L67) · [第 30 条 · 义务](行为规范006.lean#L770) · [31](河北省机动车和非道路移动机械排放污染防治条例.lean#L28) · [第 32 条 · 义务](行为规范006.lean#L774) · [第 33 条 · 义务](行为规范006.lean#L778) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 35 条 · 可选行为记录](条文补录9901.lean#L392) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L352) · [第 37 条 · 义务](行为规范006.lean#L782) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L250) · [第 39 条 · 责令事项核对](条文补录2601.lean#L222) · [第 40 条 · 罚款区间](数值规则.lean#L1152) · [第 41 条 · 责令事项核对](条文补录2601.lean#L236) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L497) · [第 43 条 · 限期指令核对](条文补录2601.lean#L250) · [第 44 条 · 罚款区间](条文补录002.lean#L2136) · [第 45 条 · 责令事项核对](条文补录2601.lean#L264) · [第 46 条 · 责令事项核对](条文补录2601.lean#L278) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L1274) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 49 条 · 何时开始施行](条文补录14202.lean#L1340) |
| [河北省村务公开条例](原文/河北省村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4) | 16 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L894) · [第 2 条 · 机构身份与职责记录](条文补录13401.lean#L100) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L70) · [第 4 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L300) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L317) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L170) · [8](河北省村务公开条例.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L518) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 11 条 · 义务](行为规范002.lean#L522) · [第 12 条 · 及时办理](条文补录1201.lean#L1352) · [第 13 条 · 条件许可行为](条文补录901.lean#L1091) · [14](河北省村务公开条例.lean#L27) · [第 15 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L436) · [第 16 条 · 何时开始施行](条文补录14202.lean#L1354) |
| [河北省村民委员会选举办法](原文/河北省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8) | 48 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L912) · [第 2 条 · 会议承办候选逐项核对](条文补录6601.lean#L90) · [第 3 条 · 普遍禁止](条文补录702.lean#L300) · [第 4 条 · 同一事项的多项并列要求](条文补录31901.lean#L83) · [第 5 条 · 分工和事项分别核对](条文补录14204.lean#L70) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L334) · [7](河北省村民委员会选举办法.lean#L11) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L250) · [第 9 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L453) · [第 10 条 · 年满周岁](条文补录101.lean#L1470) · [第 11 条 · 登记备案要求](条文补录2401.lean#L323) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 14 条 · 期限余量](数值规则.lean#L1165) · [第 15 条 · 清单义务适用](条文补录2001.lean#L461) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1782) · [第 18 条 · 阶段义务](条文补录501.lean#L1016) · [第 19 条 · 并列行为核对](条文补录2301.lean#L740) · [第 20 条 · 经准许或通过后的事项时序](条文补录11201.lean#L138) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 23 条 · 条件许可行为](条文补录901.lean#L1104) · [第 24 条 · 数量下限](条文补录101.lean#L1482) · [第 25 条 · 完整引文语境下的选择办理](条文补录17801.lean#L227) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 27 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L857) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L782) · [第 31 条 · 日数余量](条文补录002.lean#L2156) · [第 32 条 · 办理管理主体](条文补录2201.lean#L844) · [第 33 条 · 日数余量](条文补录002.lean#L2170) · [第 34 条 · 日数余量](条文补录002.lean#L2185) · [第 35 条 · 义务](行为规范006.lean#L789) · [第 36 条 · 日数余量](条文补录002.lean#L2198) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 38 条 · 条件义务](条文补录402.lean#L184) · [39](河北省村民委员会选举办法.lean#L31) · [第 40 条 · 登记备案要求](条文补录2401.lean#L336) · [第 41 条 · 任一情形](条文补录002.lean#L2211) · [第 42 条 · 司法机关追究分支](条文补录1001.lean#L1287) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 44 条 · 明示前提的承办核对](条文补录10601.lean#L199) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 46 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L146) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 48 条 · 何时开始施行](条文补录14202.lean#L1371) |
| [河北省村镇规划建设管理条例](原文/河北省村镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L930) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 依指定依据办理](条文补录1201.lean#L1365) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 6 条 · 义务](行为规范006.lean#L796) · [第 7 条 · 制定编制主体](条文补录2201.lean#L857) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L487) · [第 9 条 · 规划年限因规划类别而异](条文补录37001.lean#L6) · [第 10 条 · 决定审批主体](条文补录2201.lean#L870) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 12 条 · 规划方案核对](条文补录1401.lean#L832) · [第 13 条 · 日数余量](条文补录002.lean#L2229) · [第 14 条 · 各级职责](条文补录702.lean#L313) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L506) · [第 16 条 · 决定审批主体](条文补录2201.lean#L883) · [第 17 条 · 及时办理](条文补录1201.lean#L1378) · [第 18 条 · 规定要求核对](条文补录1401.lean#L845) · [第 19 条 · 条件义务](条文补录402.lean#L197) · [第 20 条 · 规定要求核对](条文补录1401.lean#L858) · [21](河北省村镇规划建设管理条例.lean#L11) · [第 22 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 23 条 · 必经手续要求](条文补录3501.lean#L27) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 25 条 · 期限余量](数值规则.lean#L1179) · [第 26 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 27 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L236) · [第 28 条 · 及时办理](条文补录1201.lean#L1391) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L570) · [第 30 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 31 条 · 办理管理主体](条文补录2201.lean#L896) · [第 32 条 · 义务](行为规范006.lean#L800) · [第 33 条 · 义务](行为规范006.lean#L804) · [34](河北省村镇规划建设管理条例.lean#L41) · [第 35 条 · 义务和禁令分句分别核对](条文补录10301.lean#L252) · [第 36 条 · 义务](行为规范006.lean#L808) · [第 37 条 · 先义务后禁止分句核对](条文补录4901.lean#L131) · [第 38 条 · 义务](行为规范006.lean#L812) · [第 39 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L113) · [第 40 条 · 义务](行为规范006.lean#L816) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L479) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L122) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L497) · [第 47 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L181) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 49 条 · 参照依据与可比性记录](条文补录13501.lean#L106) · [第 50 条 · 何时开始施行](条文补录18101.lean#L99) |
| [河北省村集体财务管理条例](原文/河北省村集体财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L948) · [第 2 条 · 地域和事项](条文补录302.lean#L86) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L118) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L351) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L216) · [第 9 条 · 逐年办理](条文补录1201.lean#L1404) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L588) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 14 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L147) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 19 条 · 适用语境与禁止行为](条文补录13801.lean#L504) · [第 20 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [21](河北省村集体财务管理条例.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 24 条 · 经指定机关办理的程序前提](条文补录29201.lean#L134) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 26 条 · 分句条件义务](条文补录601.lean#L1795) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L415) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L248) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1417) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L1430) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L368) · [35](河北省村集体财务管理条例.lean#L45) · [第 36 条 · 办理管理主体](条文补录2201.lean#L909) · [第 37 条 · 阶段义务](条文补录501.lean#L1029) · [第 38 条 · 任一情形](条文补录002.lean#L2246) · [第 39 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L82) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L147) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L515) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 44 条 · 期限余量](数值规则.lean#L1194) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1352) · [第 47 条 · 可选行为逐份记录核对](条文补录9101.lean#L426) · [第 48 条 · 何时开始施行](条文补录14202.lean#L1385) |
| [河北省档案条例](原文/河北省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d) | 62 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L966) · [第 2 条 · 地域和事项](条文补录302.lean#L102) · [第 3 条 · 县级以上职责](条文补录702.lean#L326) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L266) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 8 条 · 义务](行为规范002.lean#L529) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L162) · [第 10 条 · 分项义务](条文补录302.lean#L119) · [第 11 条 · 分项义务](条文补录302.lean#L141) · [第 12 条 · 分项义务](条文补录302.lean#L165) · [第 13 条 · 政策表述与资格](条文补录1901.lean#L1035) · [第 14 条 · 分项义务](条文补录302.lean#L184) · [第 15 条 · 主体许可行为](条文补录901.lean#L1117) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L297) · [17](河北省档案条例.lean#L11) · [第 18 条 · 并列三项任务](条文补录1101.lean#L780) · [第 19 条 · 及时办理](条文补录1201.lean#L1443) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1456) · [第 21 条 · 条件义务](条文补录402.lean#L210) · [第 22 条 · 义务](行为规范002.lean#L533) · [第 23 条 · 分句条件义务](条文补录601.lean#L1808) · [第 24 条 · 阶段义务](条文补录501.lean#L1042) · [第 25 条 · 鼓励事项](条文补录1501.lean#L950) · [第 26 条 · 周期办理](条文补录1201.lean#L1469) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L702) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 29 条 · 条件义务](条文补录402.lean#L223) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 31 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L470) · [第 32 条 · 条件义务](条文补录402.lean#L236) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L796) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L538) · [第 35 条 · 另有规定转致核对](条文补录3301.lean#L180) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 37 条 · 条件义务](条文补录402.lean#L249) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 39 条 · 办理程度核对](条文补录2501.lean#L715) · [第 40 条 · 义务](行为规范002.lean#L537) · [第 41 条 · 分句条件义务](条文补录601.lean#L1821) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 44 条 · 并列两项任务](条文补录1101.lean#L793) · [第 45 条 · 义务](行为规范002.lean#L541) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L480) · [47](河北省档案条例.lean#L44) · [第 48 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 49 条 · 规定要求核对](条文补录1401.lean#L871) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 51 条 · 义务](行为规范002.lean#L545) · [第 52 条 · 列举前两项分别核对](条文补录6101.lean#L385) · [第 53 条 · 条件义务](条文补录402.lean#L262) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 55 条 · 义务](行为规范002.lean#L549) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L627) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L641) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 59 条 · 条件许可行为](条文补录901.lean#L1130) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 61 条 · 责任转致核对](条文补录3301.lean#L194) · [第 62 条 · 何时开始施行](条文补录14202.lean#L1399) |
| [河北省母婴保健条例](原文/河北省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L317) · [第 2 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L9) · [第 3 条 · 列举事项的分项归属](条文补录12801.lean#L267) · [第 4 条 · 职责分工事项](条文补录801.lean#L986) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 6 条 · 义务](行为规范006.lean#L823) · [第 7 条 · 清单义务适用](条文补录2001.lean#L475) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 9 条 · 义务](行为规范006.lean#L827) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L880) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L894) · [第 12 条 · 阶段义务](条文补录501.lean#L1055) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L159) · [第 14 条 · 义务](行为规范006.lean#L831) · [第 15 条 · 任一情形](条文补录002.lean#L2264) · [第 16 条 · 明确要求的前件与履行记录](条文补录17201.lean#L266) · [第 17 条 · 制定编制主体](条文补录2201.lean#L922) · [第 18 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L636) · [第 23 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L33) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L402) · [26](河北省母婴保健条例.lean#L11) · [第 27 条 · 期限余量](数值规则.lean#L1208) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L14) · [第 29 条 · 并列行为核对](条文补录2301.lean#L754) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L161) · [32](河北省母婴保健条例.lean#L33) · [第 33 条 · 办理程度核对](条文补录2501.lean#L728) · [第 34 条 · 单独分句中的禁止行为](条文补录16401.lean#L461) · [第 35 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L245) · [第 36 条 · 办理程度核对](条文补录2501.lean#L741) · [第 37 条 · 列举条件择一核对](条文补录4201.lean#L655) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L487) · [第 39 条 · 罚款区间](条文补录002.lean#L2283) · [第 40 条 · 限期指令核对](条文补录2601.lean#L292) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 43 条 · 条件许可行为](条文补录901.lean#L1143) · [第 44 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 45 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 47 条 · 何时开始施行](条文补录14202.lean#L1413) |
| [河北省民兵预备役工作条例](原文/河北省民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd) | 44 | [第 1 条 · 所引规范类别与依据范围](条文补录32005.lean#L24) · [第 2 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L50) · [第 3 条 · 条文明列的对象与对应事项](条文补录46401.lean#L41) · [第 4 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L58) · [第 5 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L75) · [第 6 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L57) · [第 7 条 · 同级机关与参照层级的匹配](条文补录32015.lean#L9) · [第 8 条 · 义务](行为规范006.lean#L838) · [第 9 条 · 列举的两种以上主体身份](条文补录32001.lean#L38) · [第 10 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L73) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录32006.lean#L9) · [第 12 条 · 全部条件](条文补录002.lean#L2296) · [第 13 条 · 地方机构职责与政策事项的具体对应](条文补录43101.lean#L24) · [第 14 条 · 条款指定单位与人员的关系](条文补录32901.lean#L61) · [第 15 条 · 条款指定单位与人员的关系](条文补录32901.lean#L74) · [第 16 条 · 乡属企业单独编组的允许条件](条文补录42002.lean#L6) · [第 17 条 · 办理管理主体](条文补录2201.lean#L935) · [第 18 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L163) · [第 19 条 · 未建组织单位的登记义务](条文补录43303.lean#L7) · [第 20 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L92) · [第 21 条 · 义务](行为规范006.lean#L842) · [第 22 条 · 数量下限](条文补录101.lean#L1495) · [第 23 条 · 地方程序中的时间与方式要求](条文补录32014.lean#L30) · [第 24 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L7) · [第 25 条 · 条件义务](条文补录402.lean#L275) · [第 26 条 · 办事时间与组织方式的限定](条文补录36403.lean#L10) · [第 27 条 · 义务](行为规范006.lean#L846) · [第 28 条 · 地方机构职责与政策事项的具体对应](条文补录43101.lean#L41) · [第 29 条 · 上下级机关和本级机构的对应](条文补录36302.lean#L27) · [第 30 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L47) · [第 31 条 · 机关范围与所引规定](条文补录48103.lean#L8) · [第 32 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L89) · [第 33 条 · 地方机关的辖区与机构类别](条文补录32010.lean#L105) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 35 条 · 列举的两种以上主体身份](条文补录32001.lean#L53) · [第 36 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L65) · [第 37 条 · 制度或文件的指定形成与实施阶段](条文补录32016.lean#L9) · [第 38 条 · 同级机关与参照层级的匹配](条文补录32015.lean#L27) · [第 39 条 · 责任承担和处理环节的核对](条文补录32302.lean#L24) · [第 40 条 · 明示责任条件和处理类别](条文补录32301.lean#L24) · [41](河北省民兵预备役工作条例.lean#L11) · [42](河北省民兵预备役工作条例.lean#L28) · [第 43 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L75) · [第 44 条 · 何时开始施行](条文补录14202.lean#L1430) |
| [河北省民用建筑节能条例](原文/河北省民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L984) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 4 条 · 直接负责事项](条文补录801.lean#L1001) · [第 5 条 · 义务](行为规范006.lean#L853) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L177) · [第 7 条 · 义务](行为规范006.lean#L857) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L606) · [第 9 条 · 期限余量](数值规则.lean#L1222) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L908) · [第 11 条 · 义务](行为规范006.lean#L861) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 15 条 · 条件许可行为](条文补录901.lean#L1156) · [第 16 条 · 办理管理主体](条文补录2201.lean#L948) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 18 条 · 条件义务](条文补录402.lean#L288) · [第 19 条 · 鼓励事项](条文补录1501.lean#L964) · [第 20 条 · 签署事项核对](条文补录3001.lean#L168) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 22 条 · 明确事项核对](条文补录3001.lean#L181) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L41) · [24](河北省民用建筑节能条例.lean#L11) · [第 25 条 · 明示并列义务同案核对](条文补录8801.lean#L43) · [第 26 条 · 义务](行为规范006.lean#L865) · [第 27 条 · 并列行为核对](条文补录2301.lean#L768) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L341) · [第 29 条 · 分句条件义务](条文补录602.lean#L27) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L40) · [第 31 条 · 县级以上职责](条文补录702.lean#L339) · [第 32 条 · 阶段义务](条文补录501.lean#L1068) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L649) · [第 34 条 · 决定审批主体](条文补录2201.lean#L961) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 36 条 · 义务](行为规范006.lean#L869) · [第 37 条 · 条件下的两项义务](条文补录602.lean#L53) · [第 38 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [39](河北省民用建筑节能条例.lean#L34) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L810) · [第 41 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 42 条 · 义务](行为规范006.lean#L873) · [第 43 条 · 义务](行为规范006.lean#L877) · [第 44 条 · 条件义务](条文补录402.lean#L301) · [第 45 条 · 义务](行为规范006.lean#L881) · [第 46 条 · 条件下的两项义务](条文补录602.lean#L66) · [第 47 条 · 列举行为行政处分核对](条文补录3401.lean#L264) · [第 48 条 · 处罚转致核对](条文补录3301.lean#L208) · [第 49 条 · 罚款区间](条文补录002.lean#L2314) · [第 50 条 · 罚款区间](条文补录002.lean#L2327) · [第 51 条 · 罚款区间](条文补录002.lean#L2340) · [第 52 条 · 处罚条件及认定核对](条文补录13701.lean#L533) · [第 53 条 · 何时开始施行](条文补录14202.lean#L1447) |
| [河北省民用建筑装饰装修安全管理若干规定](原文/河北省民用建筑装饰装修安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad) | 35 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [2](河北省民用建筑装饰装修安全管理若干规定.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L352) · [第 5 条 · 义务](行为规范006.lean#L888) · [第 6 条 · 条件下的两项义务](条文补录602.lean#L79) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1482) · [第 8 条 · 前件与履行记录](条文补录10701.lean#L624) · [第 9 条 · 同句分段核对义务与禁止](条文补录13001.lean#L102) · [第 10 条 · 工作日数余量](条文补录002.lean#L2353) · [第 11 条 · 条件义务](条文补录402.lean#L314) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 13 条 · 工作日数余量](条文补录002.lean#L2367) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L152) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 17 条 · 规定要求核对](条文补录1401.lean#L884) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L92) · [第 21 条 · 义务](行为规范006.lean#L892) · [第 22 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 24 条 · 罚款区间](条文补录002.lean#L2382) · [第 25 条 · 罚款区间](条文补录002.lean#L2395) · [26](河北省民用建筑装饰装修安全管理若干规定.lean#L32) · [第 27 条 · 罚款上限](条文补录101.lean#L1506) · [第 28 条 · 罚款区间](条文补录002.lean#L2408) · [第 29 条 · 罚款区间](条文补录002.lean#L2421) · [第 30 条 · 罚款区间](数值规则.lean#L1237) · [第 31 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L515) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 33 条 · 任一情形](条文补录002.lean#L2434) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录14812.lean#L12) · [第 35 条 · 何时开始施行](条文补录002.lean#L2452) |
| [河北省民用机场条例](原文/河北省民用机场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1002) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L237) · [第 3 条 · 并列原则核对](条文补录1401.lean#L897) · [第 4 条 · 加强工作](条文补录1701.lean#L363) · [第 5 条 · 县级以上职责](条文补录702.lean#L365) · [6](河北省民用机场条例.lean#L11) · [第 7 条 · 义务](行为规范006.lean#L899) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L284) · [第 10 条 · 义务](行为规范006.lean#L903) · [第 11 条 · 义务](行为规范006.lean#L907) · [第 12 条 · 义务](行为规范006.lean#L911) · [第 13 条 · 义务](行为规范006.lean#L915) · [第 14 条 · 义务](行为规范006.lean#L919) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L922) · [第 16 条 · 义务](行为规范006.lean#L923) · [第 17 条 · 书面方式](条文补录1201.lean#L1495) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L302) · [第 19 条 · 并列义务](条文补录402.lean#L327) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L489) · [第 21 条 · 立即办理](条文补录1201.lean#L1508) · [第 22 条 · 分句条件义务](条文补录602.lean#L105) · [第 23 条 · 义务](行为规范006.lean#L927) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 26 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 27 条 · 结合特定情况办理](条文补录1801.lean#L532) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L545) · [第 29 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 30 条 · 义务](行为规范006.lean#L931) · [第 31 条 · 义务](行为规范006.lean#L935) · [第 32 条 · 义务](行为规范006.lean#L939) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 34 条 · 义务](行为规范006.lean#L943) · [第 35 条 · 并列两项任务](条文补录1101.lean#L806) · [第 36 条 · 期限余量](数值规则.lean#L1250) · [第 37 条 · 罚款区间](条文补录002.lean#L2465) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1417) · [第 39 条 · 责任转致核对](条文补录3301.lean#L222) · [40](河北省民用机场条例.lean#L34) · [第 41 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 42 条 · 何时开始施行](条文补录002.lean#L2478) |
| [河北省民营经济促进条例](原文/河北省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9) | 70 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1020) · [第 2 条 · 地域和事项](条文补录302.lean#L206) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 义务](行为规范006.lean#L950) · [第 5 条 · 县级以上职责](条文补录702.lean#L378) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L642) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 8 条 · 义务](行为规范006.lean#L954) · [第 9 条 · 依法许可事项核对](条文补录5501.lean#L166) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L754) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 12 条 · 公示公开要求](条文补录2401.lean#L349) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [第 14 条 · 义务](行为规范006.lean#L958) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 16 条 · 期限余量](数值规则.lean#L1263) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 18 条 · 义务](行为规范006.lean#L962) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L792) · [21](河北省民营经济促进条例.lean#L11) · [第 22 条 · 义务](行为规范006.lean#L966) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 24 条 · 义务](行为规范006.lean#L970) · [第 25 条 · 义务](行为规范006.lean#L974) · [第 26 条 · 义务](行为规范006.lean#L978) · [第 27 条 · 义务](行为规范006.lean#L982) · [第 28 条 · 义务](行为规范006.lean#L986) · [第 29 条 · 义务](行为规范006.lean#L990) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L660) · [第 31 条 · 义务](行为规范006.lean#L994) · [第 32 条 · 义务](行为规范006.lean#L998) · [第 33 条 · 义务](行为规范006.lean#L1002) · [第 34 条 · 义务](行为规范006.lean#L1006) · [第 35 条 · 条件许可行为](条文补录901.lean#L1169) · [第 36 条 · 义务](行为规范006.lean#L1010) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 38 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 39 条 · 义务](行为规范006.lean#L1014) · [第 40 条 · 义务](行为规范006.lean#L1018) · [第 41 条 · 义务](行为规范006.lean#L1022) · [第 42 条 · 义务](行为规范006.lean#L1026) · [第 43 条 · 县级以上职责](条文补录702.lean#L391) · [44](河北省民营经济促进条例.lean#L28) · [第 45 条 · 县级以上职责](条文补录702.lean#L404) · [第 46 条 · 义务](行为规范006.lean#L1030) · [第 47 条 · 县级以上职责](条文补录702.lean#L417) · [第 48 条 · 义务](行为规范006.lean#L1034) · [第 49 条 · 义务](行为规范006.lean#L1038) · [第 50 条 · 条件义务](条文补录402.lean#L340) · [第 51 条 · 义务](行为规范006.lean#L1042) · [第 52 条 · 义务](行为规范006.lean#L1046) · [第 53 条 · 会同办理](条文补录1201.lean#L1521) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 56 条 · 义务](行为规范006.lean#L1050) · [第 57 条 · 义务与禁止](条文补录602.lean#L118) · [第 58 条 · 另有规定例外核对](条文补录8001.lean#L176) · [第 59 条 · 任一情形](条文补录002.lean#L2491) · [第 60 条 · 另有规定例外核对](条文补录8001.lean#L191) · [第 61 条 · 规定要求核对](条文补录1401.lean#L910) · [第 62 条 · 义务](行为规范006.lean#L1054) · [第 63 条 · 义务](行为规范006.lean#L1058) · [第 64 条 · 义务](行为规范006.lean#L1062) · [第 65 条 · 列举情形择一核对](条文补录4201.lean#L669) · [第 66 条 · 损害赔偿的分支记录](条文补录19101.lean#L82) · [第 67 条 · 损害赔偿的分支记录](条文补录19101.lean#L100) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 69 条 · 法律行政法规转致](条文补录1001.lean#L1430) · [第 70 条 · 何时开始施行](条文补录002.lean#L2506) |
| [河北省气候资源保护和开发利用条例](原文/河北省气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1038) · [第 2 条 · 地域和事项](条文补录302.lean#L223) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 4 条 · 义务](行为规范006.lean#L1069) · [5](河北省气候资源保护和开发利用条例.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L819) · [第 7 条 · 义务](行为规范006.lean#L1073) · [第 8 条 · 直接负责事项](条文补录801.lean#L1016) · [第 9 条 · 义务](行为规范006.lean#L1077) · [第 10 条 · 办理程度核对](条文补录2501.lean#L767) · [第 11 条 · 两项禁止](条文补录602.lean#L131) · [第 12 条 · 鼓励事项](条文补录1501.lean#L978) · [第 13 条 · 组织职责核对](条文补录2801.lean#L689) · [第 14 条 · 制定编制主体](条文补录2201.lean#L974) · [第 15 条 · 义务](行为规范006.lean#L1081) · [第 16 条 · 义务](行为规范006.lean#L1085) · [第 17 条 · 周期办理](条文补录1201.lean#L1534) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 19 条 · 义务](行为规范006.lean#L1089) · [第 20 条 · 义务](行为规范006.lean#L1093) · [第 21 条 · 义务](行为规范006.lean#L1097) · [第 22 条 · 县级以上职责](条文补录702.lean#L430) · [第 23 条 · 义务](行为规范006.lean#L1101) · [第 24 条 · 义务](行为规范006.lean#L1105) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 27 条 · 义务](行为规范006.lean#L1109) · [第 28 条 · 并列四项任务](条文补录1101.lean#L832) · [第 29 条 · 义务](行为规范006.lean#L1113) · [第 30 条 · 并列行为核对](条文补录2301.lean#L782) · [第 31 条 · 县级以上职责](条文补录702.lean#L443) · [第 32 条 · 县级以上职责](条文补录702.lean#L456) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L278) · [第 34 条 · 罚款区间](条文补录002.lean#L2519) · [第 35 条 · 罚款区间](条文补录003.lean#L14) · [第 36 条 · 罚款区间](数值规则.lean#L1277) · [37](河北省气候资源保护和开发利用条例.lean#L31) · [第 38 条 · 何时开始施行](条文补录14202.lean#L1461) |
| [河北省气象探测条例](原文/河北省气象探测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1056) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1443) · [第 3 条 · 义务](行为规范007.lean#L12) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 5 条 · 义务](行为规范007.lean#L16) · [第 6 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L109) · [第 7 条 · 义务](行为规范007.lean#L20) · [第 8 条 · 义务](行为规范007.lean#L24) · [9](河北省气象探测条例.lean#L11) · [第 10 条 · 县级以上职责](条文补录702.lean#L469) · [第 11 条 · 义务](行为规范007.lean#L28) · [第 12 条 · 分句条件禁止](条文补录602.lean#L144) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 14 条 · 转引依据与办理记录](条文补录14813.lean#L26) · [第 15 条 · 义务](行为规范007.lean#L32) · [第 16 条 · 条件义务](条文补录402.lean#L353) · [第 17 条 · 义务](行为规范007.lean#L36) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L1081) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 20 条 · 义务](行为规范007.lean#L40) · [第 21 条 · 义务](行为规范007.lean#L44) · [第 22 条 · 禁止行为](条文补录003.lean#L32) · [23](河北省气象探测条例.lean#L28) · [第 24 条 · 义务](行为规范007.lean#L48) · [第 25 条 · 义务](行为规范007.lean#L52) · [第 26 条 · 义务](行为规范007.lean#L56) · [第 27 条 · 义务](行为规范007.lean#L60) · [第 28 条 · 义务](行为规范007.lean#L64) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 31 条 · 普遍禁止](条文补录702.lean#L482) · [第 32 条 · 义务](行为规范007.lean#L68) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L356) · [第 34 条 · 并列两项任务](条文补录1101.lean#L845) · [第 35 条 · 义务](行为规范007.lean#L72) · [第 36 条 · 组织职责核对](条文补录2801.lean#L702) · [第 37 条 · 并列三项任务](条文补录1101.lean#L858) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 39 条 · 罚款上限](条文补录101.lean#L1517) · [第 40 条 · 罚款上限](条文补录101.lean#L1531) · [第 41 条 · 罚款区间](数值规则.lean#L1290) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1469) · [第 43 条 · 分项释义同一对象核对](条文补录9201.lean#L176) · [第 44 条 · 何时开始施行](条文补录003.lean#L50) |
| [河北省气象灾害防御条例](原文/河北省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 地域和事项](条文补录302.lean#L240) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L572) · [第 4 条 · 义务](行为规范007.lean#L79) · [第 5 条 · 县级以上职责](条文补录702.lean#L495) · [第 6 条 · 义务](行为规范007.lean#L83) · [第 7 条 · 义务](行为规范007.lean#L87) · [第 8 条 · 义务](行为规范007.lean#L91) · [第 9 条 · 义务](行为规范007.lean#L95) · [第 10 条 · 义务](行为规范007.lean#L99) · [11](河北省气象灾害防御条例.lean#L11) · [第 12 条 · 义务](行为规范007.lean#L103) · [第 13 条 · 并列行为核对](条文补录2301.lean#L796) · [第 14 条 · 义务](行为规范007.lean#L107) · [第 15 条 · 义务](行为规范007.lean#L111) · [第 16 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L113) · [第 17 条 · 义务](行为规范007.lean#L115) · [第 18 条 · 义务](行为规范007.lean#L119) · [第 19 条 · 县级以上职责](条文补录702.lean#L508) · [第 20 条 · 义务](行为规范007.lean#L123) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L11) · [第 22 条 · 义务](行为规范007.lean#L127) · [第 23 条 · 义务](行为规范007.lean#L131) · [第 24 条 · 义务](行为规范007.lean#L135) · [第 25 条 · 义务](行为规范007.lean#L139) · [第 26 条 · 义务](行为规范007.lean#L143) · [第 27 条 · 义务](行为规范007.lean#L147) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L320) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L445) · [第 31 条 · 义务](行为规范007.lean#L151) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 33 条 · 前件合读与禁止行为](条文补录15302.lean#L29) · [第 34 条 · 义务](行为规范007.lean#L155) · [第 35 条 · 组织职责核对](条文补录2801.lean#L715) · [第 36 条 · 义务](行为规范007.lean#L159) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 38 条 · 义务](行为规范007.lean#L163) · [39](河北省气象灾害防御条例.lean#L28) · [第 40 条 · 义务](行为规范007.lean#L167) · [第 41 条 · 义务](行为规范007.lean#L171) · [第 42 条 · 并列行为核对](条文补录2301.lean#L810) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L683) · [第 44 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 45 条 · 罚款上限](条文补录101.lean#L1542) · [第 46 条 · 罚款区间](数值规则.lean#L1303) · [第 47 条 · 何时开始施行](条文补录14202.lean#L1475) |
| [河北省水利工程管理条例](原文/河北省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1074) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L403) · [第 3 条 · 直接负责事项](条文补录801.lean#L1031) · [第 4 条 · 并列义务](条文补录402.lean#L366) · [第 5 条 · 各级职责](条文补录702.lean#L521) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L45) · [第 7 条 · 机关承办候选逐项核对](条文补录6601.lean#L154) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L678) · [第 10 条 · 并列两项任务](条文补录1101.lean#L871) · [第 11 条 · 职责清单中适用项目的记录](条文补录12801.lean#L284) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 13 条 · 条件义务](条文补录402.lean#L379) · [第 14 条 · 分项义务](条文补录302.lean#L258) · [第 15 条 · 禁止行为](条文补录003.lean#L63) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 17 条 · 条件许可行为](条文补录901.lean#L1182) · [第 18 条 · 征求职责核对](条文补录2801.lean#L728) · [第 19 条 · 阶段义务](条文补录501.lean#L1094) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L371) · [第 21 条 · 规划方案核对](条文补录1401.lean#L923) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 23 条 · 义务](行为规范007.lean#L178) · [24](河北省水利工程管理条例.lean#L11) · [第 25 条 · 禁止行为](条文补录003.lean#L79) · [第 26 条 · 禁止行为](条文补录003.lean#L98) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 30 条 · 义务](行为规范007.lean#L182) · [31](河北省水利工程管理条例.lean#L34) · [第 32 条 · 及时办理](条文补录1201.lean#L1547) · [第 33 条 · 义务](行为规范007.lean#L186) · [第 34 条 · 义务](行为规范007.lean#L190) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 36 条 · 普遍禁止](条文补录702.lean#L534) · [第 37 条 · 义务](行为规范007.lean#L194) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L551) · [第 39 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L126) · [第 40 条 · 罚款区间](条文补录003.lean#L114) · [第 41 条 · 罚款区间](条文补录003.lean#L127) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L569) · [第 43 条 · 罚款区间](条文补录003.lean#L140) · [第 44 条 · 罚款区间](数值规则.lean#L1316) · [第 45 条 · 罚款区间](条文补录003.lean#L153) · [第 46 条 · 责令事项及前提核对](条文补录13701.lean#L587) · [第 47 条 · 责令事项及前提核对](条文补录13701.lean#L605) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 49 条 · 条件许可行为](条文补录901.lean#L1195) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1482) · [第 51 条 · 可选办理方式](条文补录3101.lean#L936) · [第 52 条 · 何时开始施行](条文补录14203.lean#L14) |
| [河北省水文管理条例](原文/河北省水文管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 3 条 · 加强工作](条文补录1701.lean#L376) · [第 4 条 · 直接负责事项](条文补录801.lean#L1046) · [第 5 条 · 并列两项任务](条文补录1101.lean#L884) · [第 6 条 · 义务](行为规范007.lean#L201) · [第 7 条 · 义务](行为规范007.lean#L205) · [第 8 条 · 分句条件义务](条文补录602.lean#L157) · [第 9 条 · 规划方案核对](条文补录1401.lean#L936) · [第 10 条 · 义务](行为规范007.lean#L209) · [第 11 条 · 决定审批主体](条文补录2201.lean#L987) · [第 12 条 · 并列行为核对](条文补录2301.lean#L824) · [第 13 条 · 义务](行为规范007.lean#L213) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L402) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L206) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 17 条 · 适用语境与禁止行为](条文补录13801.lean#L589) · [第 18 条 · 义务](行为规范007.lean#L217) · [第 19 条 · 阶段义务](条文补录501.lean#L1107) · [第 20 条 · 义务](行为规范007.lean#L221) · [第 21 条 · 条件下的两项义务](条文补录602.lean#L170) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 23 条 · 条件禁止](条文补录402.lean#L392) · [24](河北省水文管理条例.lean#L11) · [第 25 条 · 义务](行为规范007.lean#L225) · [第 26 条 · 禁止事项正反记录核对](条文补录9701.lean#L912) · [第 27 条 · 义务](行为规范007.lean#L229) · [28](河北省水文管理条例.lean#L33) · [第 29 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L810) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L183) · [第 31 条 · 罚款区间](数值规则.lean#L1329) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L623) · [第 33 条 · 同版引条前件](条文补录10201.lean#L48) · [第 34 条 · 责令事项核对](条文补录2601.lean#L306) · [第 35 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L181) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1495) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L697) · [第 38 条 · 何时开始施行](条文补录14203.lean#L28) |
| [河北省水污染防治条例](原文/河北省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488) | 66 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1092) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L252) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L696) · [第 4 条 · 及时办理](条文补录1201.lean#L1573) · [第 5 条 · 职责分工事项](条文补录801.lean#L1061) · [6](河北省水污染防治条例.lean#L11) · [第 7 条 · 义务](行为规范007.lean#L236) · [第 8 条 · 义务](行为规范007.lean#L240) · [第 9 条 · 义务](行为规范007.lean#L244) · [第 10 条 · 主体许可行为](条文补录901.lean#L1208) · [第 11 条 · 义务](行为规范007.lean#L248) · [第 12 条 · 义务](行为规范007.lean#L252) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 14 条 · 制定编制主体](条文补录2201.lean#L1000) · [第 15 条 · 分项禁止](条文补录302.lean#L276) · [第 16 条 · 分句条件义务](条文补录602.lean#L196) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 20 条 · 义务](行为规范007.lean#L256) · [21](河北省水污染防治条例.lean#L38) · [第 22 条 · 禁止行为](条文补录003.lean#L166) · [第 23 条 · 义务](行为规范007.lean#L260) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L606) · [第 25 条 · 义务限定核对·行为方式](条文补录10001.lean#L96) · [第 26 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 27 条 · 义务](行为规范007.lean#L264) · [第 28 条 · 义务](行为规范007.lean#L268) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 30 条 · 主语或事项与履行记录](条文补录14810.lean#L30) · [第 31 条 · 义务](行为规范007.lean#L272) · [第 32 条 · 义务](行为规范007.lean#L276) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 34 条 · 义务](行为规范007.lean#L280) · [第 35 条 · 义务](行为规范007.lean#L284) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 37 条 · 标准规范核对](条文补录1401.lean#L949) · [第 38 条 · 义务](行为规范007.lean#L288) · [第 39 条 · 义务](行为规范007.lean#L292) · [第 40 条 · 立即办理](条文补录1201.lean#L1586) · [第 41 条 · 立即办理](条文补录1201.lean#L1599) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 43 条 · 立即办理](条文补录1201.lean#L1612) · [第 44 条 · 义务](行为规范007.lean#L296) · [第 45 条 · 义务](行为规范007.lean#L300) · [第 46 条 · 义务](行为规范007.lean#L304) · [第 47 条 · 义务](行为规范007.lean#L308) · [第 48 条 · 义务](行为规范007.lean#L312) · [第 49 条 · 当时履责分支核对](条文补录3701.lean#L838) · [第 50 条 · 义务](行为规范007.lean#L316) · [第 51 条 · 条件下的两项义务](条文补录602.lean#L209) · [第 52 条 · 分句条件义务](条文补录602.lean#L222) · [第 53 条 · 并列行为核对](条文补录2301.lean#L838) · [第 54 条 · 主语或事项与履行记录](条文补录14810.lean#L48) · [第 55 条 · 义务](行为规范007.lean#L320) · [第 56 条 · 及时办理](条文补录1201.lean#L1625) · [第 57 条 · 并列义务](条文补录402.lean#L405) · [第 58 条 · 公示公开要求](条文补录2401.lean#L362) · [第 59 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L883) · [第 61 条 · 条件义务](条文补录402.lean#L418) · [第 62 条 · 条件义务](条文补录402.lean#L431) · [第 63 条 · 履职行为处分核对](条文补录3401.lean#L292) · [第 64 条 · 罚款区间](数值规则.lean#L1343) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 66 条 · 何时开始施行](条文补录14203.lean#L42) |
| [河北省永定河保护条例](原文/河北省永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6) | 61 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1110) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L267) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 5 条 · 义务](行为规范007.lean#L327) · [第 6 条 · 直接负责事项](条文补录801.lean#L1076) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 8 条 · 义务](行为规范007.lean#L331) · [第 9 条 · 义务](行为规范007.lean#L335) · [第 10 条 · 义务](行为规范007.lean#L339) · [第 11 条 · 义务](行为规范007.lean#L343) · [第 12 条 · 义务](行为规范007.lean#L347) · [第 13 条 · 并列两项任务](条文补录1101.lean#L897) · [第 14 条 · 并列三项任务](条文补录1101.lean#L910) · [第 15 条 · 义务](行为规范007.lean#L351) · [第 16 条 · 义务](行为规范007.lean#L355) · [第 17 条 · 义务](行为规范007.lean#L359) · [第 18 条 · 标准规范核对](条文补录1401.lean#L962) · [第 19 条 · 禁止行为](条文补录003.lean#L189) · [第 20 条 · 义务](行为规范007.lean#L363) · [第 21 条 · 组织职责核对](条文补录2801.lean#L741) · [第 22 条 · 组织职责核对](条文补录2801.lean#L754) · [第 23 条 · 义务](行为规范007.lean#L367) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 25 条 · 义务与禁止](条文补录602.lean#L235) · [26](河北省永定河保护条例.lean#L11) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 28 条 · 并列三项任务](条文补录1101.lean#L923) · [第 29 条 · 义务](行为规范007.lean#L371) · [第 30 条 · 期间履责分支核对](条文补录3701.lean#L852) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L492) · [第 32 条 · 义务](行为规范007.lean#L375) · [第 33 条 · 义务](行为规范007.lean#L379) · [第 34 条 · 义务](行为规范007.lean#L383) · [第 35 条 · 并列原则分项复核](条文补录5901.lean#L311) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L896) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L460) · [38](河北省永定河保护条例.lean#L36) · [第 39 条 · 义务](行为规范007.lean#L387) · [第 40 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 41 条 · 批准或同意等前提](条文补录501.lean#L1120) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 43 条 · 义务](行为规范007.lean#L391) · [第 44 条 · 组织活动](条文补录1701.lean#L389) · [第 45 条 · 义务](行为规范007.lean#L395) · [第 46 条 · 并列四项任务](条文补录1101.lean#L936) · [第 47 条 · 会同办理](条文补录1201.lean#L1638) · [第 48 条 · 义务](行为规范007.lean#L399) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L952) · [第 50 条 · 当时履责分支核对](条文补录3701.lean#L866) · [第 51 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 52 条 · 当时履责分支核对](条文补录3701.lean#L880) · [第 53 条 · 可选组织及规划](条文补录3101.lean#L950) · [第 54 条 · 及时办理](条文补录1201.lean#L1651) · [第 55 条 · 可选行为及其限定核对](条文补录7601.lean#L908) · [第 56 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 57 条 · 义务](行为规范007.lean#L403) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1521) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 60 条 · 另有规定援引核对](条文补录8001.lean#L221) · [第 61 条 · 何时开始施行](条文补录003.lean#L206) |
| [河北省河湖保护和治理条例](原文/河北省河湖保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491) | 57 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1128) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L282) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L623) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L547) · [第 5 条 · 义务](行为规范007.lean#L410) · [第 6 条 · 义务](行为规范007.lean#L414) · [第 7 条 · 义务](行为规范007.lean#L418) · [第 8 条 · 明示途径核对](条文补录2701.lean#L688) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L192) · [第 10 条 · 义务](行为规范007.lean#L422) · [第 11 条 · 义务](行为规范007.lean#L426) · [第 12 条 · 义务](行为规范007.lean#L430) · [第 13 条 · 义务](行为规范007.lean#L434) · [第 14 条 · 义务](行为规范007.lean#L438) · [第 15 条 · 县级以上职责](条文补录702.lean#L560) · [第 16 条 · 义务](行为规范007.lean#L442) · [第 17 条 · 层级履行核对](条文补录4701.lean#L253) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 20 条 · 义务](行为规范007.lean#L446) · [第 21 条 · 义务](行为规范007.lean#L450) · [第 22 条 · 义务](行为规范007.lean#L454) · [第 23 条 · 义务](行为规范007.lean#L458) · [第 24 条 · 义务](行为规范007.lean#L462) · [第 25 条 · 义务](行为规范007.lean#L466) · [第 26 条 · 义务](行为规范007.lean#L470) · [第 27 条 · 义务](行为规范007.lean#L474) · [28](河北省河湖保护和治理条例.lean#L11) · [第 29 条 · 义务](行为规范007.lean#L478) · [第 30 条 · 义务](行为规范007.lean#L482) · [第 31 条 · 义务](行为规范007.lean#L486) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 33 条 · 义务](行为规范007.lean#L490) · [第 34 条 · 义务](行为规范007.lean#L494) · [第 35 条 · 符合要求核对](条文补录3801.lean#L306) · [第 36 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L436) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 39 条 · 禁止行为](条文补录003.lean#L219) · [第 40 条 · 义务](行为规范007.lean#L498) · [41](河北省河湖保护和治理条例.lean#L30) · [第 42 条 · 义务](行为规范007.lean#L502) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 44 条 · 义务](行为规范007.lean#L506) · [第 45 条 · 义务](行为规范007.lean#L510) · [第 46 条 · 义务](行为规范007.lean#L514) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 48 条 · 两类引用要求核对](条文补录5201.lean#L507) · [第 49 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 50 条 · 并列时效核对](条文补录2301.lean#L852) · [第 51 条 · 条件义务](条文补录402.lean#L444) · [第 52 条 · 主体许可行为](条文补录901.lean#L1221) · [第 53 条 · 义务](行为规范007.lean#L518) · [第 54 条 · 列举行为处分核对](条文补录3401.lean#L306) · [第 55 条 · 倍数罚款](条文补录101.lean#L1556) · [第 56 条 · 处理依据转引核对](条文补录13701.lean#L641) · [第 57 条 · 何时开始施行](条文补录14203.lean#L56) |
| [河北省沿海船舶边防治安管理条例](原文/河北省沿海船舶边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53) | 36 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [3](河北省沿海船舶边防治安管理条例.lean#L11) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L453) · [第 5 条 · 直接负责事项](条文补录801.lean#L1091) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L623) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 8 条 · 任一情形](条文补录003.lean#L240) · [第 9 条 · 日数余量](条文补录003.lean#L259) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 11 条 · 条件义务](条文补录402.lean#L457) · [第 12 条 · 日数余量](条文补录003.lean#L272) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 14 条 · 前件合读与选择办理](条文补录15302.lean#L101) · [第 15 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L83) · [第 16 条 · 日数余量](条文补录003.lean#L286) · [第 17 条 · 并列行为核对](条文补录2301.lean#L866) · [第 18 条 · 分句条件义务](条文补录602.lean#L248) · [第 19 条 · 完整引文语境下的履行义务](条文补录17801.lean#L263) · [第 20 条 · 分句条件义务](条文补录602.lean#L261) · [21](河北省沿海船舶边防治安管理条例.lean#L26) · [第 22 条 · 分项核对（非客运船舶载客出海禁令）](条文补录46402.lean#L7) · [第 23 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L117) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L470) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 26 条 · 罚款区间](数值规则.lean#L1356) · [第 27 条 · 任一情形](条文补录003.lean#L299) · [第 28 条 · 罚款区间](条文补录003.lean#L317) · [第 29 条 · 罚款区间](条文补录003.lean#L334) · [第 30 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L58) · [第 31 条 · 数量上限](条文补录101.lean#L1570) · [第 32 条 · 阶段义务](条文补录501.lean#L1133) · [第 33 条 · 分项释义同一对象核对](条文补录9201.lean#L191) · [第 34 条 · 可选行为逐份记录核对](条文补录9101.lean#L462) · [第 35 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L123) · [第 36 条 · 何时开始施行](条文补录14401.lean#L42) |
| [河北省法律援助条例](原文/河北省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1146) · [第 2 条 · 地域和事项](条文补录302.lean#L294) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 义务](行为规范007.lean#L525) · [第 5 条 · 职责分工事项](条文补录801.lean#L1106) · [第 6 条 · 并列三项任务](条文补录1101.lean#L949) · [第 7 条 · 义务](行为规范007.lean#L529) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 9 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L449) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 11 条 · 明示途径核对](条文补录2701.lean#L701) · [第 12 条 · 义务](行为规范007.lean#L533) · [第 13 条 · 并列行为核对](条文补录2301.lean#L880) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L1231) · [第 15 条 · 义务](行为规范007.lean#L537) · [第 16 条 · 义务](行为规范007.lean#L541) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 18 条 · 两项政策用词核对](条文补录14823.lean#L10) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L479) · [第 20 条 · 阶段义务](条文补录501.lean#L1146) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [22](河北省法律援助条例.lean#L11) · [第 23 条 · 任一情形](条文补录003.lean#L347) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L894) · [第 25 条 · 义务](行为规范007.lean#L545) · [第 26 条 · 日数余量](条文补录003.lean#L367) · [第 27 条 · 办理管理主体](条文补录2201.lean#L1013) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L908) · [29](河北省法律援助条例.lean#L44) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L844) · [第 31 条 · 日数余量](条文补录003.lean#L381) · [第 32 条 · 列举情形之一](条文补录302.lean#L311) · [第 33 条 · 列举情形之一](条文补录302.lean#L330) · [第 34 条 · 日数余量](条文补录003.lean#L395) · [第 35 条 · 条件义务](条文补录402.lean#L470) · [第 36 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 37 条 · 单独分句中的履行义务](条文补录16401.lean#L497) · [第 38 条 · 期限余量](数值规则.lean#L1369) · [第 39 条 · 义务](行为规范007.lean#L549) · [第 40 条 · 义务](行为规范007.lean#L553) · [第 41 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [第 42 条 · 条件义务](条文补录402.lean#L483) · [第 43 条 · 追责前提及认定核对](条文补录13701.lean#L659) · [第 44 条 · 义务](行为规范007.lean#L557) · [第 45 条 · 义务](行为规范007.lean#L561) · [第 46 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 47 条 · 罚款上限](条文补录101.lean#L1581) · [第 48 条 · 倍数罚款](条文补录101.lean#L1592) · [第 49 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L138) · [第 50 条 · 何时开始施行](条文补录003.lean#L410) |
| [河北省法治宣传教育条例](原文/河北省法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1164) · [第 2 条 · 地域和事项](条文补录302.lean#L355) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L419) · [第 5 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L130) · [第 6 条 · 义务](行为规范002.lean#L556) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L354) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L992) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 12 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L92) · [第 13 条 · 义务](行为规范002.lean#L560) · [第 14 条 · 义务](行为规范002.lean#L564) · [第 15 条 · 义务](行为规范002.lean#L568) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 17 条 · 义务](行为规范002.lean#L572) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 19 条 · 义务](行为规范002.lean#L576) · [第 20 条 · 并列两项任务](条文补录1101.lean#L962) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 23 条 · 义务](行为规范002.lean#L580) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L1006) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 26 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 27 条 · 并列义务](条文补录402.lean#L496) · [第 28 条 · 义务](行为规范002.lean#L584) · [第 29 条 · 义务](行为规范002.lean#L588) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 31 条 · 义务](行为规范002.lean#L592) · [第 32 条 · 义务](行为规范002.lean#L596) · [第 33 条 · 加强工作](条文补录1701.lean#L402) · [第 34 条 · 义务](行为规范002.lean#L600) · [第 35 条 · 义务](行为规范002.lean#L604) · [第 36 条 · 结合特定情况办理](条文补录1801.lean#L636) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 38 条 · 加强工作](条文补录1701.lean#L415) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L640) · [第 40 条 · 义务](行为规范002.lean#L608) · [第 41 条 · 义务](行为规范002.lean#L612) · [第 42 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L207) · [第 43 条 · 县级以上职责](条文补录702.lean#L573) · [44](河北省法治宣传教育条例.lean#L11) · [45](河北省法治宣传教育条例.lean#L38) · [第 46 条 · 何时开始施行](条文补录14203.lean#L70) |
| [河北省测绘地理信息条例](原文/河北省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243) | 56 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 3 条 · 义务](行为规范007.lean#L568) · [第 4 条 · 直接负责事项](条文补录801.lean#L1121) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 6 条 · 义务](行为规范007.lean#L572) · [第 7 条 · 义务](行为规范007.lean#L576) · [第 8 条 · 义务](行为规范007.lean#L580) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L301) · [第 11 条 · 直接负责事项](条文补录801.lean#L1136) · [第 12 条 · 数量上限](条文补录101.lean#L1606) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 14 条 · 义务](行为规范007.lean#L584) · [第 15 条 · 义务](行为规范007.lean#L588) · [第 16 条 · 义务](行为规范007.lean#L592) · [17](河北省测绘地理信息条例.lean#L11) · [第 18 条 · 工作日数余量](条文补录003.lean#L423) · [第 19 条 · 阶段义务](条文补录501.lean#L1159) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 21 条 · 期限余量](数值规则.lean#L1382) · [第 22 条 · 义务](行为规范007.lean#L596) · [第 23 条 · 征求职责核对](条文补录2801.lean#L780) · [第 24 条 · 规定要求核对](条文补录1401.lean#L975) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 26 条 · 条件义务](条文补录402.lean#L509) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L1172) · [第 28 条 · 条件义务](条文补录402.lean#L522) · [第 29 条 · 明确要求的前件与履行记录](条文补录17201.lean#L338) · [第 30 条 · 规定要求核对](条文补录1401.lean#L988) · [第 31 条 · 条件下的义务与禁止](条文补录602.lean#L274) · [第 32 条 · 普遍禁止](条文补录702.lean#L586) · [第 33 条 · 义务](行为规范007.lean#L600) · [第 34 条 · 义务](行为规范007.lean#L604) · [第 35 条 · 义务](行为规范007.lean#L608) · [第 36 条 · 与字限定与同案行为核对](条文补录8101.lean#L386) · [第 37 条 · 义务](行为规范007.lean#L612) · [第 38 条 · 条件义务](条文补录402.lean#L535) · [第 39 条 · 并列义务](条文补录402.lean#L548) · [第 40 条 · 义务](行为规范007.lean#L616) · [第 41 条 · 单独分句中的禁止行为](条文补录16401.lean#L515) · [第 42 条 · 并列义务](条文补录402.lean#L561) · [第 43 条 · 义务](行为规范007.lean#L620) · [第 44 条 · 并列义务](条文补录402.lean#L574) · [第 45 条 · 义务](行为规范007.lean#L624) · [第 46 条 · 义务](行为规范007.lean#L628) · [第 47 条 · 义务](行为规范007.lean#L632) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 49 条 · 罚款区间](条文补录003.lean#L436) · [50](河北省测绘地理信息条例.lean#L35) · [第 51 条 · 倍数罚款](条文补录101.lean#L1624) · [第 52 条 · 责令事项及前提核对](条文补录13701.lean#L677) · [第 53 条 · 罚款上限](条文补录101.lean#L1641) · [第 54 条 · 倍数罚款](条文补录101.lean#L1656) · [第 55 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 56 条 · 何时开始施行](条文补录14203.lean#L84) |
| [河北省海域使用管理条例](原文/河北省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1182) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [3](河北省海域使用管理条例.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 5 条 · 规划方案核对](条文补录1401.lean#L1001) · [第 6 条 · 依法履行事项核对](条文补录5501.lean#L180) · [第 7 条 · 直接负责事项](条文补录801.lean#L1151) · [第 8 条 · 义务](行为规范007.lean#L639) · [第 9 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 10 条 · 义务](行为规范007.lean#L643) · [11](河北省海域使用管理条例.lean#L28) · [第 12 条 · 阶段义务](条文补录501.lean#L1185) · [第 13 条 · 期限余量](数值规则.lean#L1398) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L624) · [第 15 条 · 分句条件义务](条文补录602.lean#L287) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 17 条 · 义务与禁止](条文补录602.lean#L300) · [第 18 条 · 工作日数余量](条文补录003.lean#L450) · [第 19 条 · 工作日数余量](条文补录003.lean#L465) · [第 20 条 · 任一情形](条文补录003.lean#L478) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L922) · [第 22 条 · 明示条件下不受特定限制](条文补录23201.lean#L92) · [第 23 条 · 完整前件与应办分支](条文补录13201.lean#L147) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L1664) · [第 25 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L198) · [第 26 条 · 条件义务](条文补录402.lean#L587) · [第 27 条 · 先义务后禁止分句核对](条文补录4901.lean#L148) · [第 28 条 · 依法许可事项核对](条文补录5501.lean#L194) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 30 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L156) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 32 条 · 阶段禁止](条文补录501.lean#L1198) · [第 33 条 · 条件义务](条文补录402.lean#L600) · [第 34 条 · 明示途径核对](条文补录2701.lean#L740) · [第 35 条 · 地方行政责任与适用对象的列举](条文补录44101.lean#L7) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 37 条 · 义务](行为规范007.lean#L647) · [第 38 条 · 阶段义务](条文补录501.lean#L1211) · [第 39 条 · 义务](行为规范007.lean#L651) · [第 40 条 · 列举行为行政处分核对](条文补录3401.lean#L320) · [第 41 条 · 倍数罚款](条文补录101.lean#L1670) · [第 42 条 · 罚款区间](条文补录003.lean#L502) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L826) · [第 44 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L72) · [第 45 条 · 何时开始施行](条文补录27401.lean#L14) |
| [河北省消费者权益保护条例](原文/河北省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a) | 72 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1200) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1560) · [第 3 条 · 原则适用核对](条文补录3801.lean#L334) · [第 4 条 · 义务](行为规范007.lean#L658) · [第 5 条 · 并列义务](条文补录402.lean#L613) · [第 6 条 · 条件下的义务与禁止](条文补录602.lean#L313) · [第 7 条 · 义务](行为规范007.lean#L662) · [第 8 条 · 明文权利的行使记录](条文补录19201.lean#L62) · [第 9 条 · 明文权利的行使记录](条文补录19201.lean#L79) · [第 10 条 · 条件下的两项义务](条文补录602.lean#L326) · [第 11 条 · 按项核对权利行使](条文补录9301.lean#L641) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L780) · [第 13 条 · 分句条件义务](条文补录602.lean#L339) · [第 14 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 15 条 · 如实提供](条文补录1201.lean#L1677) · [第 16 条 · 任一情形](条文补录003.lean#L515) · [第 17 条 · 分项禁止](条文补录302.lean#L371) · [第 18 条 · 及时办理](条文补录1201.lean#L1690) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L504) · [第 20 条 · 条件权利行使](条文补录901.lean#L1234) · [第 21 条 · 分项义务](条文补录302.lean#L393) · [第 22 条 · 事后履责分支核对](条文补录3701.lean#L936) · [第 23 条 · 任一情形](条文补录003.lean#L536) · [24](河北省消费者权益保护条例.lean#L11) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 26 条 · 提前量](条文补录101.lean#L1684) · [第 27 条 · 条件权利行使](条文补录901.lean#L1247) · [第 28 条 · 义务](行为规范007.lean#L666) · [第 29 条 · 义务与禁止](条文补录602.lean#L352) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 31 条 · 数量下限](条文补录101.lean#L1698) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 33 条 · 与字限定与同案行为核对](条文补录8101.lean#L401) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 35 条 · 阶段禁止](条文补录501.lean#L1224) · [第 36 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 38 条 · 条件义务](条文补录402.lean#L626) · [第 39 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L533) · [第 40 条 · 任一情形](条文补录003.lean#L555) · [第 41 条 · 条件义务](条文补录402.lean#L639) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 43 条 · 义务](行为规范007.lean#L670) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L657) · [第 45 条 · 逐项可选行为核对](条文补录7901.lean#L66) · [第 46 条 · 邀请职责核对](条文补录2801.lean#L793) · [第 47 条 · 义务](行为规范007.lean#L674) · [48](河北省消费者权益保护条例.lean#L30) · [第 49 条 · 办理程度核对](条文补录2501.lean#L793) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 51 条 · 可选行为逐份记录核对](条文补录9101.lean#L534) · [第 52 条 · 主体许可行为](条文补录901.lean#L1260) · [第 53 条 · 阶段禁止](条文补录501.lean#L1237) · [第 54 条 · 条件义务](条文补录402.lean#L652) · [第 55 条 · 工作日数余量](条文补录003.lean#L574) · [第 56 条 · 日数余量](条文补录003.lean#L587) · [第 57 条 · 期限余量](数值规则.lean#L1411) · [第 58 条 · 可选申请及提议](条文补录3101.lean#L964) · [第 59 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L215) · [第 60 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 61 条 · 明示前提的承办核对](条文补录10601.lean#L267) · [第 62 条 · 前件合读与禁止行为](条文补录15302.lean#L137) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 64 条 · 列举行为处分核对](条文补录3401.lean#L334) · [第 65 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L174) · [第 66 条 · 罚款上限](条文补录101.lean#L1711) · [第 67 条 · 罚款区间](条文补录003.lean#L601) · [第 68 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L100) · [第 69 条 · 处罚条件及认定核对](条文补录13701.lean#L695) · [第 70 条 · 责任转致核对](条文补录3301.lean#L236) · [第 71 条 · 参照执行与事项核对](条文补录8501.lean#L417) · [第 72 条 · 何时开始施行](条文补录14203.lean#L98) |
| [河北省消防条例](原文/河北省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401) | 83 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L191) · [第 2 条 · 地域和事项](条文补录302.lean#L410) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L29) · [第 4 条 · 直接负责事项](条文补录801.lean#L1166) · [第 5 条 · 义务](行为规范007.lean#L681) · [6](河北省消防条例.lean#L11) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L1048) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L1703) · [第 9 条 · 地方活动月的月份和历法](条文补录31101.lean#L8) · [第 10 条 · 义务](行为规范007.lean#L685) · [第 11 条 · 清单义务适用](条文补录2001.lean#L503) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L861) · [第 13 条 · 清单义务适用](条文补录2001.lean#L517) · [第 14 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L641) · [第 15 条 · 清单义务适用](条文补录2001.lean#L531) · [第 16 条 · 清单义务适用](条文补录2001.lean#L545) · [第 17 条 · 直接负责事项](条文补录801.lean#L1181) · [第 18 条 · 清单义务适用](条文补录2001.lean#L559) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1716) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 22 条 · 义务](行为规范007.lean#L689) · [23](河北省消防条例.lean#L36) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 26 条 · 义务](行为规范007.lean#L693) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 28 条 · 日数余量](条文补录003.lean#L616) · [第 29 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L281) · [第 30 条 · 条件禁止](条文补录402.lean#L665) · [第 31 条 · 县级以上职责](条文补录702.lean#L599) · [第 32 条 · 义务](行为规范007.lean#L697) · [第 33 条 · 分句条件义务](条文补录602.lean#L365) · [第 34 条 · 阶段义务](条文补录501.lean#L1250) · [第 35 条 · 公众聚集场所重新申请条件](条文补录40204.lean#L7) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L487) · [第 38 条 · 标准规范核对](条文补录1401.lean#L1014) · [第 39 条 · 义务](行为规范007.lean#L701) · [第 40 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L356) · [第 42 条 · 可选组织及规划](条文补录3101.lean#L978) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 44 条 · 周期办理](条文补录1201.lean#L1729) · [第 45 条 · 义务](行为规范007.lean#L705) · [第 46 条 · 条件义务](条文补录402.lean#L678) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 48 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L198) · [第 49 条 · 义务](行为规范007.lean#L709) · [第 50 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 51 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 52 条 · 同案两步履行核对](条文补录6001.lean#L505) · [第 53 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 54 条 · 县级以上职责](条文补录702.lean#L612) · [第 55 条 · 依指定依据办理](条文补录1201.lean#L1742) · [第 56 条 · 义务](行为规范007.lean#L713) · [第 57 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L93) · [第 58 条 · 组织职责核对](条文补录2801.lean#L806) · [第 59 条 · 阶段义务](条文补录501.lean#L1263) · [第 60 条 · 批准或同意等前提](条文补录501.lean#L1276) · [第 61 条 · 分句条件义务](条文补录602.lean#L378) · [第 62 条 · 根据实际情况办理](条文补录1801.lean#L649) · [第 63 条 · 县级以上职责](条文补录702.lean#L625) · [第 64 条 · 义务](行为规范007.lean#L717) · [第 65 条 · 条件义务](条文补录402.lean#L691) · [第 66 条 · 加强工作](条文补录1701.lean#L428) · [第 67 条 · 社会公开](条文补录1201.lean#L1755) · [第 68 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 69 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L551) · [第 70 条 · 列举情形之一](条文补录302.lean#L426) · [第 71 条 · 罚款区间](条文补录003.lean#L632) · [第 72 条 · 罚款区间](条文补录003.lean#L645) · [第 73 条 · 任一情形](条文补录003.lean#L658) · [第 74 条 · 罚款区间](条文补录003.lean#L673) · [第 75 条 · 罚款区间](条文补录003.lean#L686) · [第 76 条 · 罚款区间](条文补录003.lean#L699) · [第 77 条 · 限期指令核对](条文补录2601.lean#L320) · [第 78 条 · 罚款区间](条文补录003.lean#L716) · [第 79 条 · 罚款区间](条文补录003.lean#L730) · [第 80 条 · 限期指令核对](条文补录2601.lean#L334) · [第 81 条 · 期限余量](数值规则.lean#L1424) · [第 82 条 · 处理依据转引核对](条文补录13701.lean#L713) · [第 83 条 · 何时开始施行](条文补录003.lean#L743) |
| [河北省涉案财物价格认定条例](原文/河北省涉案财物价格认定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1218) · [第 2 条 · 地域和事项](条文补录302.lean#L447) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L369) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1027) · [第 5 条 · 禁止行为与对象同案核对](条文补录7601.lean#L956) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L857) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 9 条 · 法律法规转致](条文补录1001.lean#L1573) · [10](河北省涉案财物价格认定条例.lean#L11) · [第 11 条 · 分项义务](条文补录302.lean#L464) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L391) · [第 13 条 · 列举情形之一](条文补录302.lean#L488) · [第 14 条 · 列举情形择一核对](条文补录4201.lean#L711) · [第 15 条 · 数量下限](条文补录101.lean#L1722) · [第 16 条 · 列举情形之一](条文补录302.lean#L508) · [第 17 条 · 条件义务](条文补录402.lean#L704) · [第 18 条 · 阶段义务](条文补录501.lean#L1289) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L520) · [第 20 条 · 义务](行为规范007.lean#L724) · [第 21 条 · 前件合读与选择办理](条文补录15302.lean#L155) · [第 22 条 · 工作日数余量](条文补录003.lean#L756) · [第 23 条 · 分项义务](条文补录302.lean#L528) · [第 24 条 · 义务](行为规范007.lean#L728) · [第 25 条 · 列举情形之一](条文补录302.lean#L552) · [第 26 条 · 列举情形之一](条文补录302.lean#L571) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [28](河北省涉案财物价格认定条例.lean#L34) · [第 29 条 · 任一情形](条文补录003.lean#L771) · [第 30 条 · 期限余量](数值规则.lean#L1437) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 32 条 · 任一情形](条文补录003.lean#L792) · [第 33 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L143) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L725) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 36 条 · 何时开始施行](条文补录14203.lean#L112) |
| [河北省清真食品管理条例](原文/河北省清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L335) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 3 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L1196) · [第 5 条 · 义务](行为规范007.lean#L735) · [第 6 条 · 全部条件](条文补录003.lean#L811) · [第 7 条 · 义务](行为规范007.lean#L739) · [第 8 条 · 适用语境与履行义务](条文补录14829.lean#L62) · [9](河北省清真食品管理条例.lean#L11) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L964) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L972) · [12](河北省清真食品管理条例.lean#L41) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 14 条 · 两项禁止](条文补录602.lean#L404) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 17 条 · 罚款区间](数值规则.lean#L1450) · [第 18 条 · 分句条件义务](条文补录602.lean#L417) · [第 19 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L521) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L1599) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 22 条 · 列举的两种以上主体身份](条文补录31801.lean#L53) · [第 23 条 · 何时开始施行](条文补录14203.lean#L126) |
| [河北省渔业条例](原文/河北省渔业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1236) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 义务](行为规范007.lean#L746) · [第 4 条 · 义务](行为规范007.lean#L750) · [第 5 条 · 主体许可行为](条文补录901.lean#L1273) · [第 6 条 · 明示前提的承办核对](条文补录10601.lean#L284) · [第 7 条 · 义务](行为规范007.lean#L754) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 9 条 · 义务](行为规范007.lean#L758) · [第 10 条 · 义务](行为规范007.lean#L762) · [第 11 条 · 义务](行为规范007.lean#L766) · [12](河北省渔业条例.lean#L11) · [第 13 条 · 分项义务](条文补录302.lean#L591) · [14](河北省渔业条例.lean#L37) · [第 15 条 · 并列依据核对](条文补录2301.lean#L894) · [第 16 条 · 前件合读与禁止行为](条文补录15302.lean#L173) · [第 17 条 · 经准许或通过后的事项时序](条文补录11201.lean#L156) · [第 18 条 · 全部条件](条文补录003.lean#L828) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 20 条 · 义务](行为规范007.lean#L770) · [第 21 条 · 条件义务](条文补录402.lean#L717) · [第 22 条 · 义务](行为规范007.lean#L774) · [第 23 条 · 义务](行为规范007.lean#L778) · [第 24 条 · 县级以上职责](条文补录702.lean#L638) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 26 条 · 条件禁止](条文补录402.lean#L730) · [第 27 条 · 全部条件](条文补录003.lean#L845) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L552) · [第 30 条 · 分项义务](条文补录302.lean#L612) · [第 31 条 · 义务](行为规范007.lean#L782) · [第 32 条 · 义务](行为规范007.lean#L786) · [第 33 条 · 分句条件义务](条文补录602.lean#L430) · [第 34 条 · 清单义务适用](条文补录2001.lean#L573) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L533) · [第 36 条 · 义务](行为规范007.lean#L790) · [第 37 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L538) · [第 38 条 · 明示办理机关与程序步骤](条文补录29201.lean#L152) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 40 条 · 层级权限核对](条文补录4701.lean#L268) · [第 41 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L555) · [第 42 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 43 条 · 义务](行为规范007.lean#L794) · [第 44 条 · 义务](行为规范007.lean#L798) · [第 45 条 · 普遍禁止](条文补录702.lean#L651) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 47 条 · 义务](行为规范007.lean#L802) · [第 48 条 · 及时办理](条文补录1201.lean#L1768) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L504) · [第 50 条 · 任一情形](条文补录003.lean#L861) · [第 51 条 · 罚款上限](条文补录101.lean#L1734) · [第 52 条 · 罚款上限](条文补录101.lean#L1745) · [第 53 条 · 罚款上限](条文补录101.lean#L1756) · [第 54 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 55 条 · 罚款上限](条文补录101.lean#L1767) · [第 56 条 · 责令事项及前提核对](条文补录13701.lean#L731) · [第 57 条 · 罚款上限](条文补录101.lean#L1778) · [第 58 条 · 罚款区间](条文补录003.lean#L879) · [第 59 条 · 罚款区间](数值规则.lean#L1471) · [第 60 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 61 条 · 何时开始施行](条文补录14203.lean#L140) |
| [河北省渔业船舶管理条例](原文/河北省渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1254) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L431) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L819) · [第 4 条 · 义务](行为规范007.lean#L809) · [第 5 条 · 直接负责事项](条文补录801.lean#L1211) · [第 6 条 · 鼓励职责核对](条文补录2801.lean#L832) · [第 7 条 · 义务](行为规范007.lean#L813) · [第 8 条 · 义务](行为规范007.lean#L817) · [第 9 条 · 条件权利行使](条文补录901.lean#L1286) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 11 条 · 条件义务](条文补录402.lean#L743) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 13 条 · 义务](行为规范007.lean#L821) · [第 14 条 · 分项义务](条文补录302.lean#L633) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L552) · [第 17 条 · 条件义务](条文补录402.lean#L756) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1781) · [第 19 条 · 任一情形](条文补录003.lean#L892) · [第 20 条 · 分句前提与独立义务核查](条文补录19701.lean#L96) · [第 21 条 · 义务](行为规范007.lean#L825) · [22](河北省渔业船舶管理条例.lean#L11) · [第 23 条 · 条件义务](条文补录402.lean#L769) · [第 24 条 · 并列行为核对](条文补录2301.lean#L908) · [第 25 条 · 分项义务](条文补录302.lean#L652) · [第 26 条 · 分句条件禁止](条文补录602.lean#L443) · [第 27 条 · 并列行为核对](条文补录2301.lean#L922) · [第 28 条 · 分句条件义务](条文补录602.lean#L456) · [第 29 条 · 及时办理](条文补录1201.lean#L1794) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 32 条 · 任一情形](条文补录003.lean#L912) · [第 33 条 · 两项禁止](条文补录602.lean#L469) · [第 34 条 · 直接负责事项](条文补录801.lean#L1226) · [第 35 条 · 向特定机关报告或申请](条文补录29201.lean#L170) · [第 36 条 · 并列行为核对](条文补录2301.lean#L936) · [第 37 条 · 义务](行为规范007.lean#L829) · [38](河北省渔业船舶管理条例.lean#L40) · [第 39 条 · 义务](行为规范007.lean#L833) · [第 40 条 · 义务](行为规范007.lean#L837) · [第 41 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 42 条 · 义务](行为规范007.lean#L841) · [第 43 条 · 义务](行为规范007.lean#L845) · [第 44 条 · 义务](行为规范007.lean#L849) · [第 45 条 · 义务](行为规范007.lean#L853) · [第 46 条 · 义务](行为规范007.lean#L857) · [第 47 条 · 义务](行为规范007.lean#L861) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L521) · [第 50 条 · 义务](行为规范007.lean#L865) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 52 条 · 义务](行为规范007.lean#L869) · [第 53 条 · 条件下的两项义务](条文补录602.lean#L482) · [第 54 条 · 及时办理](条文补录1201.lean#L1807) · [第 55 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L348) · [第 57 条 · 罚款区间](条文补录003.lean#L929) · [第 58 条 · 罚款区间](条文补录003.lean#L943) · [第 59 条 · 罚款区间](条文补录003.lean#L956) · [第 60 条 · 罚款区间](条文补录003.lean#L969) · [第 61 条 · 罚款区间](条文补录003.lean#L982) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L569) · [第 63 条 · 罚款区间](数值规则.lean#L1484) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 65 条 · 何时开始施行](条文补录003.lean#L997) |
| [河北省港口条例](原文/河北省港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be) | 76 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1272) · [第 2 条 · 地域和事项](条文补录302.lean#L675) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1040) · [第 4 条 · 义务](行为规范007.lean#L876) · [第 5 条 · 直接负责事项](条文补录801.lean#L1241) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 7 条 · 义务](行为规范007.lean#L880) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L373) · [第 9 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 10 条 · 规划方案核对](条文补录1401.lean#L1053) · [第 11 条 · 阶段义务](条文补录501.lean#L1302) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 13 条 · 前件合读与禁止行为](条文补录15302.lean#L191) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L551) · [第 15 条 · 普遍禁止](条文补录702.lean#L664) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L318) · [第 17 条 · 并列义务](条文补录402.lean#L782) · [18](河北省港口条例.lean#L11) · [第 19 条 · 义务与禁止](条文补录602.lean#L495) · [第 20 条 · 工作日数余量](条文补录003.lean#L1010) · [第 21 条 · 数量上限](条文补录101.lean#L1790) · [第 22 条 · 义务](行为规范007.lean#L884) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1820) · [第 24 条 · 决定审批主体](条文补录2201.lean#L1026) · [第 25 条 · 条件许可行为](条文补录901.lean#L1299) · [26](河北省港口条例.lean#L32) · [第 27 条 · 义务](行为规范007.lean#L888) · [第 28 条 · 分句条件义务](条文补录602.lean#L508) · [第 29 条 · 依指定依据办理](条文补录1202.lean#L13) · [第 30 条 · 征求职责核对](条文补录2801.lean#L845) · [第 31 条 · 并列两项任务](条文补录1101.lean#L975) · [第 32 条 · 并列三项任务](条文补录1101.lean#L988) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 35 条 · 及时办理](条文补录1202.lean#L26) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L658) · [第 37 条 · 分项义务](条文补录302.lean#L691) · [第 38 条 · 期限余量](数值规则.lean#L1497) · [第 39 条 · 提前量](条文补录101.lean#L1802) · [第 40 条 · 依指定依据办理](条文补录1202.lean#L39) · [第 41 条 · 义务](行为规范007.lean#L892) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 43 条 · 分句条件禁止](条文补录602.lean#L521) · [第 44 条 · 义务](行为规范007.lean#L896) · [第 45 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L374) · [第 46 条 · 义务](行为规范007.lean#L900) · [第 47 条 · 义务](行为规范007.lean#L904) · [第 48 条 · 直接负责事项](条文补录801.lean#L1256) · [第 49 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 50 条 · 义务](行为规范007.lean#L908) · [第 51 条 · 义务](行为规范007.lean#L912) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 53 条 · 义务](行为规范007.lean#L916) · [第 54 条 · 义务](行为规范007.lean#L920) · [第 55 条 · 两项禁止](条文补录602.lean#L534) · [第 56 条 · 列举情形之一](条文补录302.lean#L711) · [第 57 条 · 义务](行为规范007.lean#L924) · [第 58 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L10) · [第 59 条 · 义务](行为规范007.lean#L928) · [第 60 条 · 义务](行为规范007.lean#L932) · [第 61 条 · 单独分句中的禁止行为](条文补录16401.lean#L569) · [第 62 条 · 义务](行为规范007.lean#L936) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 64 条 · 列举行为择一核对](条文补录4201.lean#L739) · [第 65 条 · 罚款上限](条文补录101.lean#L1814) · [第 66 条 · 罚款上限](条文补录101.lean#L1827) · [第 67 条 · 罚款区间](条文补录003.lean#L1024) · [第 68 条 · 罚款区间](条文补录003.lean#L1037) · [第 69 条 · 罚款区间](条文补录003.lean#L1050) · [第 70 条 · 罚款上限](条文补录101.lean#L1838) · [第 71 条 · 罚款区间](条文补录003.lean#L1063) · [第 72 条 · 罚款区间](条文补录003.lean#L1076) · [第 73 条 · 法律行政法规转致](条文补录1001.lean#L1638) · [第 74 条 · 定义的属类与限定语核对](条文补录7301.lean#L236) · [第 75 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L93) · [第 76 条 · 何时开始施行](条文补录003.lean#L1089) |
| [河北省港口污染防治条例](原文/河北省港口污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1290) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L445) · [第 3 条 · 原则适用核对](条文补录3801.lean#L362) · [第 4 条 · 义务](行为规范007.lean#L943) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 7 条 · 义务](行为规范007.lean#L947) · [第 8 条 · 义务](行为规范007.lean#L951) · [第 9 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L806) · [第 11 条 · 条件义务](条文补录402.lean#L795) · [第 12 条 · 规划方案核对](条文补录1401.lean#L1079) · [第 13 条 · 并列行为核对](条文补录2301.lean#L950) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 16 条 · 明示并列义务同案核对](条文补录8801.lean#L59) · [17](河北省港口污染防治条例.lean#L11) · [第 18 条 · 义务](行为规范007.lean#L955) · [第 19 条 · 义务](行为规范007.lean#L959) · [第 20 条 · 义务](行为规范007.lean#L963) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L675) · [第 22 条 · 义务](行为规范007.lean#L967) · [第 23 条 · 义务](行为规范007.lean#L971) · [第 24 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 25 条 · 阶段义务](条文补录501.lean#L1315) · [第 26 条 · 义务](行为规范007.lean#L975) · [第 27 条 · 义务](行为规范007.lean#L979) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L819) · [第 29 条 · 分句条件义务](条文补录602.lean#L547) · [第 30 条 · 义务](行为规范007.lean#L983) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 32 条 · 依指定依据办理](条文补录1202.lean#L52) · [第 33 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 34 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 35 条 · 制定文件](条文补录1601.lean#L883) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 37 条 · 可选办理方式](条文补录3101.lean#L992) · [38](河北省港口污染防治条例.lean#L26) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 40 条 · 义务](行为规范007.lean#L987) · [第 41 条 · 主体许可行为](条文补录901.lean#L1312) · [第 42 条 · 义务](行为规范007.lean#L991) · [第 43 条 · 义务](行为规范007.lean#L995) · [第 44 条 · 义务](行为规范007.lean#L999) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L572) · [第 46 条 · 义务](行为规范007.lean#L1003) · [第 47 条 · 条件义务](条文补录402.lean#L808) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1651) · [第 49 条 · 罚款区间](条文补录003.lean#L1102) · [第 50 条 · 罚款区间](条文补录003.lean#L1115) · [第 51 条 · 罚款区间](数值规则.lean#L1510) · [第 52 条 · 处罚条件及认定核对](条文补录13701.lean#L749) · [第 53 条 · 责任转致核对](条文补录3301.lean#L250) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L459) · [第 55 条 · 何时开始施行](条文补录14203.lean#L154) |
| [河北省湿地保护条例](原文/河北省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362) | 56 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 数量上限](条文补录101.lean#L1849) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1105) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 5 条 · 直接负责事项](条文补录801.lean#L1271) · [第 6 条 · 义务](行为规范007.lean#L1010) · [第 7 条 · 各级职责](条文补录702.lean#L677) · [第 8 条 · 各级职责](条文补录702.lean#L690) · [第 9 条 · 会同办理](条文补录1202.lean#L65) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L922) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L1006) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [13](河北省湿地保护条例.lean#L11) · [14](河北省湿地保护条例.lean#L28) · [第 15 条 · 并列行为核对](条文补录2301.lean#L964) · [第 16 条 · 义务](行为规范007.lean#L1014) · [第 17 条 · 义务](行为规范007.lean#L1018) · [第 18 条 · 分句条件义务](条文补录602.lean#L560) · [第 19 条 · 分句条件义务](条文补录602.lean#L573) · [第 20 条 · 数量上限](条文补录101.lean#L1861) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 22 条 · 办理程度核对](条文补录2501.lean#L832) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L538) · [第 24 条 · 义务](行为规范007.lean#L1022) · [第 25 条 · 义务](行为规范007.lean#L1026) · [第 26 条 · 义务](行为规范007.lean#L1030) · [第 27 条 · 擅自行为禁止核对](条文补录15005.lean#L10) · [第 28 条 · 义务](行为规范007.lean#L1034) · [第 29 条 · 义务](行为规范007.lean#L1038) · [第 30 条 · 义务](行为规范007.lean#L1042) · [第 31 条 · 义务](行为规范007.lean#L1046) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 33 条 · 编制文件](条文补录1601.lean#L922) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L842) · [第 35 条 · 及时办理](条文补录1202.lean#L78) · [第 36 条 · 义务](行为规范007.lean#L1050) · [第 37 条 · 义务](行为规范007.lean#L1054) · [第 38 条 · 统筹职责核对](条文补录2801.lean#L858) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 40 条 · 义务](行为规范007.lean#L1058) · [第 41 条 · 义务](行为规范007.lean#L1062) · [第 42 条 · 义务](行为规范007.lean#L1066) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 44 条 · 义务](行为规范007.lean#L1070) · [第 45 条 · 条件下的义务与禁止](条文补录602.lean#L586) · [第 46 条 · 义务](行为规范007.lean#L1074) · [第 47 条 · 义务](行为规范007.lean#L1078) · [第 48 条 · 义务](行为规范007.lean#L1082) · [第 49 条 · 会同职责核对](条文补录2801.lean#L871) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 52 条 · 罚款区间](数值规则.lean#L1523) · [第 53 条 · 处罚条件及认定核对](条文补录13701.lean#L767) · [第 54 条 · 罚款区间](条文补录003.lean#L1128) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L1677) · [第 56 条 · 何时开始施行](条文补录14203.lean#L168) |
| [河北省燃气管理条例](原文/河北省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1) | 61 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L209) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L473) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 4 条 · 义务](行为规范008.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L1286) · [第 6 条 · 义务](行为规范008.lean#L16) · [第 7 条 · 义务](行为规范008.lean#L20) · [第 8 条 · 义务](行为规范008.lean#L24) · [第 9 条 · 义务](行为规范008.lean#L28) · [第 10 条 · 义务](行为规范008.lean#L32) · [第 11 条 · 依规办理核对](条文补录3801.lean#L376) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L992) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 14 条 · 条件禁止](条文补录402.lean#L821) · [第 15 条 · 义务](行为规范008.lean#L36) · [第 16 条 · 义务](行为规范008.lean#L40) · [第 17 条 · 义务](行为规范008.lean#L44) · [第 18 条 · 义务](行为规范008.lean#L48) · [19](河北省燃气管理条例.lean#L11) · [第 20 条 · 工作日数余量](条文补录003.lean#L1141) · [第 21 条 · 并列义务](条文补录402.lean#L834) · [第 22 条 · 任一情形](条文补录003.lean#L1156) · [第 23 条 · 阶段义务](条文补录501.lean#L1328) · [第 24 条 · 义务](行为规范008.lean#L52) · [第 25 条 · 义务](行为规范008.lean#L56) · [第 26 条 · 义务](行为规范008.lean#L60) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 28 条 · 提前量](条文补录101.lean#L1873) · [第 29 条 · 义务](行为规范008.lean#L64) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L599) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L612) · [第 32 条 · 分句条件义务](条文补录602.lean#L625) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 34 条 · 义务](行为规范008.lean#L68) · [第 35 条 · 义务](行为规范008.lean#L72) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L1006) · [第 37 条 · 条件许可行为](条文补录901.lean#L1325) · [第 38 条 · 县级以上职责](条文补录702.lean#L703) · [第 39 条 · 禁止行为](条文补录003.lean#L1174) · [第 40 条 · 期限余量](数值规则.lean#L1536) · [41](河北省燃气管理条例.lean#L44) · [第 42 条 · 义务](行为规范008.lean#L76) · [第 43 条 · 提前量](条文补录101.lean#L1885) · [第 44 条 · 规划方案核对](条文补录1401.lean#L1118) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 46 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 47 条 · 机构身份与职责记录](条文补录13401.lean#L136) · [第 48 条 · 义务](行为规范008.lean#L80) · [第 49 条 · 义务](行为规范008.lean#L84) · [第 50 条 · 立即办理](条文补录1202.lean#L91) · [第 51 条 · 条件下的两项义务](条文补录602.lean#L638) · [第 52 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L108) · [第 53 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L232) · [第 54 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L118) · [第 55 条 · 罚款区间](条文补录003.lean#L1199) · [第 56 条 · 罚款区间](条文补录003.lean#L1213) · [第 57 条 · 罚款区间](条文补录003.lean#L1227) · [第 58 条 · 罚款区间](条文补录003.lean#L1251) · [第 59 条 · 处理依据转引核对](条文补录14808.lean#L29) · [第 60 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 61 条 · 何时开始施行](条文补录003.lean#L1264) |
| [河北省爱国卫生条例](原文/河北省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1308) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L251) · [第 3 条 · 义务](行为规范008.lean#L91) · [第 4 条 · 协作与治理中的角色分配](条文补录34501.lean#L43) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 6 条 · 义务](行为规范008.lean#L95) · [第 7 条 · 义务](行为规范008.lean#L99) · [第 8 条 · 职责分工事项](条文补录801.lean#L1301) · [第 9 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [10](河北省爱国卫生条例.lean#L11) · [第 11 条 · 义务](行为规范008.lean#L103) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1027) · [第 13 条 · 并列义务](条文补录402.lean#L847) · [第 14 条 · 标准规范核对](条文补录1401.lean#L1131) · [第 15 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L113) · [第 16 条 · 周期办理](条文补录1202.lean#L104) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 18 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L170) · [第 19 条 · 义务](行为规范008.lean#L107) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 21 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L675) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L393) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 25 条 · 标准规范核对](条文补录1401.lean#L1144) · [第 26 条 · 结合情形核对](条文补录2701.lean#L766) · [第 27 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L222) · [第 28 条 · 任一情形](条文补录003.lean#L1277) · [29](河北省爱国卫生条例.lean#L25) · [第 30 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L136) · [第 31 条 · 罚款区间](数值规则.lean#L1550) · [第 32 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L589) · [第 33 条 · 及时办理](条文补录1202.lean#L117) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1690) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L858) · [第 36 条 · 何时开始施行](条文补录14203.lean#L182) |
| [河北省献血条例](原文/河北省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L155) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L845) · [第 8 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L24) · [第 9 条 · 义务](行为规范008.lean#L114) · [第 10 条 · 义务](行为规范008.lean#L118) · [第 11 条 · 义务](行为规范008.lean#L122) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [14](河北省献血条例.lean#L11) · [第 15 条 · 逐年办理](条文补录1202.lean#L130) · [第 16 条 · 义务](行为规范008.lean#L126) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 18 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L24) · [第 19 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L320) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L411) · [第 22 条 · 普遍禁止](条文补录702.lean#L716) · [第 23 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L189) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L57) · [第 26 条 · 规定要求核对](条文补录1401.lean#L1157) · [第 27 条 · 日数余量](条文补录003.lean#L1292) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 29 条 · 本地机关的归属和特定职务](条文补录31401.lean#L217) · [第 30 条 · 所引规范类别与依据范围](条文补录31701.lean#L129) · [第 31 条 · 本地与国家依据的并列检查](条文补录32602.lean#L8) · [第 32 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 33 条 · 表彰奖励适用对象核对](条文补录4801.lean#L237) · [第 34 条 · 本省捐献关联的优先权条件](条文补录38201.lean#L7) · [35](河北省献血条例.lean#L27) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L1020) · [第 37 条 · 义务](行为规范008.lean#L130) · [第 38 条 · 义务](行为规范008.lean#L134) · [第 39 条 · 县级以上职责](条文补录702.lean#L729) · [第 40 条 · 明示依据与义务适用事项](条文补录25501.lean#L73) · [第 41 条 · 并列义务](条文补录402.lean#L860) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1703) · [第 43 条 · 明确要求的前件与履行记录](条文补录17201.lean#L429) · [第 44 条 · 罚款区间](条文补录003.lean#L1306) · [第 45 条 · 罚款上限](条文补录101.lean#L1896) · [第 46 条 · 罚款区间](数值规则.lean#L1567) · [第 47 条 · 何时开始施行](条文补录14203.lean#L199) |
| [河北省现代商贸物流发展促进条例](原文/河北省现代商贸物流发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6) | 59 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1326) · [第 2 条 · 地域和事项](条文补录302.lean#L731) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 4 条 · 义务](行为规范008.lean#L141) · [5](河北省现代商贸物流发展促进条例.lean#L11) · [第 6 条 · 义务](行为规范008.lean#L145) · [第 7 条 · 义务](行为规范008.lean#L149) · [第 8 条 · 县级以上职责](条文补录702.lean#L742) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 11 条 · 义务](行为规范008.lean#L153) · [第 12 条 · 义务](行为规范008.lean#L157) · [第 13 条 · 义务](行为规范008.lean#L161) · [第 14 条 · 义务](行为规范008.lean#L165) · [第 15 条 · 加强工作](条文补录1701.lean#L441) · [第 16 条 · 县级以上职责](条文补录702.lean#L755) · [第 17 条 · 义务](行为规范008.lean#L169) · [第 18 条 · 义务](行为规范008.lean#L173) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 21 条 · 支持事项](条文补录1501.lean#L1174) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 24 条 · 县级以上职责](条文补录702.lean#L768) · [第 25 条 · 并列四项任务](条文补录1101.lean#L1053) · [第 26 条 · 政策表述与资格](条文补录1901.lean#L1399) · [第 27 条 · 政策表述与资格](条文补录1901.lean#L1413) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 29 条 · 县级以上职责](条文补录702.lean#L781) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 31 条 · 义务](行为规范008.lean#L177) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 33 条 · 义务](行为规范008.lean#L181) · [第 34 条 · 义务](行为规范008.lean#L185) · [第 35 条 · 义务](行为规范008.lean#L189) · [第 36 条 · 县级以上职责](条文补录702.lean#L794) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 38 条 · 县级以上职责](条文补录702.lean#L807) · [第 39 条 · 并列两项任务](条文补录1101.lean#L1079) · [40](河北省现代商贸物流发展促进条例.lean#L26) · [第 41 条 · 义务](行为规范008.lean#L193) · [第 42 条 · 义务](行为规范008.lean#L197) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L1202) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 45 条 · 义务](行为规范008.lean#L201) · [第 46 条 · 县级以上职责](条文补录702.lean#L820) · [第 47 条 · 义务](行为规范008.lean#L205) · [第 48 条 · 义务与禁止](条文补录602.lean#L651) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 50 条 · 义务](行为规范008.lean#L209) · [第 51 条 · 县级以上职责](条文补录702.lean#L833) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 53 条 · 义务](行为规范008.lean#L213) · [第 54 条 · 义务](行为规范008.lean#L217) · [第 55 条 · 会同职责核对](条文补录2801.lean#L884) · [第 56 条 · 层级履行核对](条文补录4701.lean#L283) · [第 57 条 · 任一情形](条文补录003.lean#L1323) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L1716) · [第 59 条 · 何时开始施行](条文补录003.lean#L1339) |
| [河北省生态环境保护条例](原文/河北省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0) | 81 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1344) · [第 2 条 · 地域和事项](条文补录302.lean#L750) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L846) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L59) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 7 条 · 义务](行为规范008.lean#L224) · [第 8 条 · 义务](行为规范008.lean#L228) · [第 9 条 · 义务](行为规范008.lean#L232) · [第 10 条 · 义务](行为规范008.lean#L236) · [第 11 条 · 义务](行为规范008.lean#L240) · [第 12 条 · 登记备案要求](条文补录2401.lean#L375) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 14 条 · 义务](行为规范008.lean#L244) · [第 15 条 · 加强工作](条文补录1701.lean#L454) · [第 16 条 · 主体许可行为](条文补录901.lean#L1338) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L858) · [第 18 条 · 义务](行为规范008.lean#L248) · [第 19 条 · 任一情形](条文补录003.lean#L1352) · [第 20 条 · 公示公开要求](条文补录2401.lean#L388) · [第 21 条 · 义务](行为规范008.lean#L252) · [第 22 条 · 逐年办理](条文补录1202.lean#L143) · [第 23 条 · 义务](行为规范008.lean#L256) · [第 24 条 · 义务](行为规范008.lean#L260) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 26 条 · 层级履行核对](条文补录4701.lean#L298) · [第 27 条 · 各级职责](条文补录702.lean#L859) · [第 28 条 · 义务](行为规范008.lean#L264) · [第 29 条 · 义务](行为规范008.lean#L268) · [第 30 条 · 义务](行为规范008.lean#L272) · [第 31 条 · 明示途径核对](条文补录2701.lean#L779) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L1216) · [第 33 条 · 义务](行为规范008.lean#L276) · [第 34 条 · 义务](行为规范008.lean#L280) · [第 35 条 · 义务](行为规范008.lean#L284) · [第 36 条 · 义务](行为规范008.lean#L288) · [第 37 条 · 社会公开](条文补录1202.lean#L156) · [第 38 条 · 分句条件禁止](条文补录602.lean#L664) · [第 39 条 · 首项核对办理要求](条文补录17501.lean#L180) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 41 条 · 义务](行为规范008.lean#L292) · [第 42 条 · 义务](行为规范008.lean#L296) · [第 43 条 · 义务](行为规范008.lean#L300) · [第 44 条 · 数量下限](条文补录101.lean#L1907) · [第 45 条 · 并列义务](条文补录402.lean#L873) · [第 46 条 · 并列义务](条文补录402.lean#L886) · [第 47 条 · 义务](行为规范008.lean#L304) · [第 48 条 · 义务](行为规范008.lean#L308) · [第 49 条 · 义务](行为规范008.lean#L312) · [第 50 条 · 义务](行为规范008.lean#L316) · [第 51 条 · 条件义务](条文补录402.lean#L899) · [第 52 条 · 义务](行为规范008.lean#L320) · [第 53 条 · 义务](行为规范008.lean#L324) · [第 54 条 · 义务](行为规范008.lean#L328) · [第 55 条 · 义务与禁止](条文补录602.lean#L677) · [第 56 条 · 义务](行为规范008.lean#L332) · [第 57 条 · 提前量](条文补录101.lean#L1920) · [第 58 条 · 公示公开要求](条文补录2401.lean#L401) · [第 59 条 · 义务](行为规范008.lean#L336) · [第 60 条 · 义务](行为规范008.lean#L340) · [第 61 条 · 条件权利行使](条文补录901.lean#L1351) · [第 62 条 · 条件许可行为](条文补录901.lean#L1364) · [第 63 条 · 制度建设动作核对](条文补录14205.lean#L26) · [第 64 条 · 制度建设动作核对](条文补录14205.lean#L41) · [65](河北省生态环境保护条例.lean#L11) · [第 66 条 · 地方治理明确措施的记录](条文补录21101.lean#L392) · [第 67 条 · 地方治理明确措施的记录](条文补录21101.lean#L411) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 69 条 · 罚款区间](条文补录003.lean#L1370) · [第 70 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L692) · [第 71 条 · 罚款上限](条文补录101.lean#L1933) · [第 72 条 · 罚款区间](条文补录003.lean#L1384) · [第 73 条 · 罚款区间](条文补录003.lean#L1401) · [第 74 条 · 罚款区间](条文补录003.lean#L1414) · [第 75 条 · 罚款区间](条文补录003.lean#L1428) · [第 76 条 · 罚款区间](条文补录003.lean#L1441) · [第 77 条 · 罚款上限](条文补录101.lean#L1946) · [第 78 条 · 罚款区间](数值规则.lean#L1580) · [79](河北省生态环境保护条例.lean#L28) · [第 80 条 · 责任转致核对](条文补录3301.lean#L264) · [第 81 条 · 何时开始施行](条文补录14203.lean#L213) |
| [河北省电信设施建设和保护条例](原文/河北省电信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1362) · [第 2 条 · 地域和事项](条文补录302.lean#L766) · [第 3 条 · 义务](行为规范008.lean#L347) · [第 4 条 · 直接负责事项](条文补录801.lean#L1316) · [第 5 条 · 两项禁止](条文补录602.lean#L690) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 7 条 · 义务](行为规范008.lean#L351) · [第 8 条 · 并列原则核对](条文补录1401.lean#L1170) · [第 9 条 · 义务](行为规范008.lean#L355) · [第 10 条 · 义务](行为规范008.lean#L359) · [第 11 条 · 规划方案核对](条文补录1401.lean#L1183) · [第 12 条 · 分句条件义务](条文补录602.lean#L703) · [13](河北省电信设施建设和保护条例.lean#L11) · [第 14 条 · 义务与禁止](条文补录602.lean#L716) · [15](河北省电信设施建设和保护条例.lean#L36) · [第 16 条 · 日数余量](条文补录003.lean#L1454) · [第 17 条 · 标准规范核对](条文补录1401.lean#L1196) · [第 18 条 · 工作措施与目标分列核对](条文补录14822.lean#L31) · [第 19 条 · 禁止行为](条文补录003.lean#L1467) · [第 20 条 · 办理管理主体](条文补录2201.lean#L1039) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 22 条 · 条件义务](条文补录402.lean#L912) · [第 23 条 · 两项禁止](条文补录602.lean#L729) · [第 24 条 · 义务](行为规范008.lean#L363) · [第 25 条 · 参照事件与行动次序核对](条文补录8201.lean#L71) · [第 26 条 · 条件下的两项禁止](条文补录602.lean#L742) · [第 27 条 · 阶段义务](条文补录501.lean#L1341) · [第 28 条 · 任一情形](条文补录003.lean#L1488) · [第 29 条 · 罚款区间](条文补录003.lean#L1505) · [第 30 条 · 罚款区间](条文补录003.lean#L1523) · [第 31 条 · 罚款区间](数值规则.lean#L1593) · [第 32 条 · 罚款区间](条文补录003.lean#L1536) · [第 33 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L118) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L878) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 36 条 · 何时开始施行](条文补录14203.lean#L227) |
| [河北省电力条例](原文/河北省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1380) · [第 2 条 · 地域和事项](条文补录302.lean#L783) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 义务](行为规范008.lean#L370) · [5](河北省电力条例.lean#L11) · [第 6 条 · 义务](行为规范008.lean#L374) · [第 7 条 · 义务](行为规范008.lean#L378) · [第 8 条 · 义务](行为规范008.lean#L382) · [第 9 条 · 义务](行为规范008.lean#L386) · [第 10 条 · 县级以上职责](条文补录702.lean#L872) · [第 11 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L160) · [第 12 条 · 义务](行为规范008.lean#L390) · [第 13 条 · 规划方案核对](条文补录1401.lean#L1209) · [第 14 条 · 并列行为核对](条文补录2301.lean#L978) · [第 15 条 · 县级以上职责](条文补录702.lean#L885) · [第 16 条 · 义务](行为规范008.lean#L394) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 18 条 · 义务](行为规范008.lean#L398) · [第 19 条 · 义务](行为规范008.lean#L402) · [第 20 条 · 组织实施主体](条文补录2201.lean#L1052) · [第 21 条 · 条件义务](条文补录402.lean#L925) · [第 22 条 · 义务](行为规范008.lean#L406) · [第 23 条 · 义务](行为规范008.lean#L410) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L727) · [第 26 条 · 义务](行为规范008.lean#L414) · [第 27 条 · 标准规范核对](条文补录1401.lean#L1222) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 29 条 · 义务](行为规范008.lean#L418) · [30](河北省电力条例.lean#L27) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L740) · [第 32 条 · 阶段义务](条文补录501.lean#L1354) · [第 33 条 · 义务](行为规范008.lean#L422) · [第 34 条 · 义务](行为规范008.lean#L426) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L792) · [第 36 条 · 义务](行为规范008.lean#L430) · [第 37 条 · 义务](行为规范008.lean#L434) · [第 38 条 · 义务](行为规范008.lean#L438) · [第 39 条 · 义务](行为规范008.lean#L442) · [第 40 条 · 义务](行为规范008.lean#L446) · [第 41 条 · 义务](行为规范008.lean#L450) · [第 42 条 · 工作日数余量](条文补录003.lean#L1552) · [第 43 条 · 义务](行为规范008.lean#L454) · [第 44 条 · 逐项禁令核对](条文补录4301.lean#L300) · [第 45 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 46 条 · 提前量](条文补录101.lean#L1957) · [第 47 条 · 期限余量](数值规则.lean#L1606) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L755) · [第 49 条 · 条件义务](条文补录402.lean#L938) · [第 50 条 · 禁止](行为规范008.lean#L458) · [第 51 条 · 履行时间限定核对](条文补录6201.lean#L186) · [第 52 条 · 日数余量](条文补录003.lean#L1566) · [第 53 条 · 分项禁止](条文补录302.lean#L799) · [第 54 条 · 义务](行为规范008.lean#L462) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 56 条 · 义务](行为规范008.lean#L466) · [第 57 条 · 履行时间限定核对](条文补录6201.lean#L202) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 59 条 · 倍数罚款](条文补录101.lean#L1971) · [第 60 条 · 倍数罚款](条文补录101.lean#L1987) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 62 条 · 罚款区间](条文补录003.lean#L1583) · [第 63 条 · 责任转致核对](条文补录3301.lean#L278) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [第 65 条 · 何时开始施行](条文补录14203.lean#L241) |
| [河北省电动自行车管理条例](原文/河北省电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09) | 50 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L227) · [第 2 条 · 地域和事项](条文补录302.lean#L819) · [第 3 条 · 规定要求核对](条文补录1401.lean#L1235) · [第 4 条 · 义务](行为规范008.lean#L473) · [第 5 条 · 直接负责事项](条文补录801.lean#L1331) · [第 6 条 · 义务](行为规范008.lean#L477) · [第 7 条 · 义务](行为规范008.lean#L481) · [第 8 条 · 标准规范核对](条文补录1401.lean#L1248) · [9](河北省电动自行车管理条例.lean#L11) · [第 10 条 · 条件义务](条文补录402.lean#L951) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L587) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 14 条 · 期限余量](数值规则.lean#L1620) · [15](河北省电动自行车管理条例.lean#L36) · [第 16 条 · 分句条件义务](条文补录602.lean#L768) · [第 17 条 · 分句条件义务](条文补录602.lean#L781) · [第 18 条 · 适用语境与禁止行为](条文补录13801.lean#L691) · [第 19 条 · 两项禁止](条文补录602.lean#L794) · [第 20 条 · 条件义务](条文补录402.lean#L964) · [第 21 条 · 办理管理主体](条文补录2201.lean#L1065) · [第 22 条 · 义务](行为规范008.lean#L485) · [第 23 条 · 年满周岁](条文补录101.lean#L2001) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L236) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L912) · [第 26 条 · 未满周岁](条文补录101.lean#L2019) · [第 27 条 · 县级以上职责](条文补录702.lean#L898) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 31 条 · 义务](行为规范008.lean#L489) · [第 32 条 · 并列四项任务](条文补录1101.lean#L1105) · [第 33 条 · 清单义务适用](条文补录2001.lean#L601) · [第 34 条 · 清单义务适用](条文补录2001.lean#L615) · [第 35 条 · 义务与禁止](条文补录602.lean#L807) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 38 条 · 法律法规转致](条文补录1001.lean#L1755) · [第 39 条 · 罚款区间](条文补录003.lean#L1597) · [第 40 条 · 罚款区间](条文补录003.lean#L1612) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L587) · [第 42 条 · 罚款区间](条文补录003.lean#L1625) · [第 43 条 · 任一情形](条文补录003.lean#L1640) · [第 44 条 · 罚款区间](条文补录003.lean#L1662) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L606) · [第 46 条 · 罚款区间](条文补录003.lean#L1675) · [第 47 条 · 罚款区间](条文补录003.lean#L1688) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 49 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 50 条 · 何时开始施行](条文补录003.lean#L1702) |
| [河北省畜禽屠宰管理条例](原文/河北省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8) | 63 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1398) · [第 2 条 · 地域和事项](条文补录302.lean#L836) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 4 条 · 义务](行为规范008.lean#L496) · [第 5 条 · 直接负责事项](条文补录801.lean#L1346) · [第 6 条 · 义务](行为规范008.lean#L500) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 8 条 · 义务](行为规范008.lean#L504) · [第 9 条 · 并列义务](条文补录402.lean#L977) · [第 10 条 · 全部条件](条文补录003.lean#L1715) · [第 11 条 · 完整引文语境下的选择办理](条文补录17801.lean#L299) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L1020) · [第 13 条 · 普遍禁止](条文补录702.lean#L911) · [第 14 条 · 工作日数余量](条文补录003.lean#L1735) · [第 15 条 · 期限余量](数值规则.lean#L1633) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L948) · [第 17 条 · 地方机构职责与政策事项的具体对应](条文补录43101.lean#L58) · [第 18 条 · 数量下限](条文补录101.lean#L2030) · [第 19 条 · 标准规范核对](条文补录1401.lean#L1261) · [第 20 条 · 明示的遵守事项与依据](条文补录25501.lean#L89) · [第 21 条 · 回收证明的最低保存期](条文补录44201.lean#L6) · [第 22 条 · 数量下限](条文补录101.lean#L2042) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L550) · [第 24 条 · 数量下限](条文补录101.lean#L2061) · [第 25 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L447) · [第 26 条 · 数量下限](条文补录101.lean#L2073) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 29 条 · 数量下限](条文补录101.lean#L2084) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L565) · [第 32 条 · 列举的两种以上主体身份](条文补录31801.lean#L68) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L555) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1274) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 36 条 · 义务](行为规范008.lean#L508) · [第 37 条 · 县级以上职责](条文补录702.lean#L924) · [第 38 条 · 义务](行为规范008.lean#L512) · [第 39 条 · 义务](行为规范008.lean#L516) · [第 40 条 · 义务](行为规范008.lean#L520) · [第 41 条 · 县级以上职责](条文补录702.lean#L937) · [第 42 条 · 义务](行为规范008.lean#L524) · [43](河北省畜禽屠宰管理条例.lean#L11) · [第 44 条 · 义务](行为规范008.lean#L528) · [第 45 条 · 义务](行为规范008.lean#L532) · [第 46 条 · 义务](行为规范008.lean#L536) · [第 47 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L623) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L753) · [49](河北省畜禽屠宰管理条例.lean#L29) · [第 50 条 · 条件下的两项义务](条文补录602.lean#L820) · [第 51 条 · 罚款区间](条文补录003.lean#L1748) · [第 52 条 · 罚款区间](条文补录003.lean#L1767) · [第 53 条 · 罚款区间](条文补录003.lean#L1780) · [第 54 条 · 倍数罚款](条文补录101.lean#L2095) · [第 55 条 · 倍数罚款](条文补录101.lean#L2110) · [第 56 条 · 罚款区间](条文补录003.lean#L1793) · [第 57 条 · 罚款区间](条文补录003.lean#L1806) · [第 58 条 · 倍数罚款](条文补录101.lean#L2124) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1781) · [第 61 条 · 地方机构职责与政策事项的具体对应](条文补录43101.lean#L75) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L874) · [第 63 条 · 何时开始施行](条文补录003.lean#L1819) |
| [河北省知识产权保护和促进条例](原文/河北省知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f) | 68 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1416) · [第 2 条 · 地域和事项](条文补录302.lean#L854) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1287) · [第 4 条 · 义务](行为规范008.lean#L543) · [第 5 条 · 直接负责事项](条文补录801.lean#L1361) · [第 6 条 · 义务与禁止](条文补录602.lean#L833) · [第 7 条 · 义务](行为规范008.lean#L547) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L1286) · [第 11 条 · 义务](行为规范008.lean#L551) · [第 12 条 · 义务](行为规范008.lean#L555) · [第 13 条 · 义务](行为规范008.lean#L559) · [第 14 条 · 分句条件义务](条文补录602.lean#L846) · [第 15 条 · 县级以上职责](条文补录702.lean#L950) · [第 16 条 · 县级以上职责](条文补录702.lean#L963) · [第 17 条 · 县级以上职责](条文补录702.lean#L976) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L708) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 20 条 · 县级以上职责](条文补录702.lean#L989) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L935) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L582) · [第 23 条 · 阶段义务](条文补录501.lean#L1367) · [第 24 条 · 县级以上职责](条文补录702.lean#L1002) · [第 25 条 · 主体许可行为](条文补录901.lean#L1377) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 27 条 · 义务](行为规范008.lean#L563) · [第 28 条 · 会同办理](条文补录1202.lean#L169) · [第 29 条 · 县级以上职责](条文补录702.lean#L1015) · [第 30 条 · 分句条件义务](条文补录602.lean#L859) · [31](河北省知识产权保护和促进条例.lean#L11) · [第 32 条 · 履行方式限定核对](条文补录6201.lean#L218) · [第 33 条 · 县级以上职责](条文补录702.lean#L1028) · [第 34 条 · 县级以上职责](条文补录702.lean#L1041) · [第 35 条 · 义务](行为规范008.lean#L567) · [第 36 条 · 义务](行为规范008.lean#L571) · [第 37 条 · 清单许可适用](条文补录2001.lean#L629) · [第 38 条 · 县级以上职责](条文补录702.lean#L1054) · [第 39 条 · 县级以上职责](条文补录702.lean#L1067) · [第 40 条 · 制度建立和完善分项核对](条文补录14814.lean#L26) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 42 条 · 加强工作](条文补录1701.lean#L467) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 44 条 · 义务](行为规范008.lean#L575) · [第 45 条 · 并列三项任务](条文补录1101.lean#L1144) · [第 46 条 · 阶段义务](条文补录501.lean#L1380) · [第 47 条 · 义务](行为规范008.lean#L579) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 49 条 · 县级以上职责](条文补录702.lean#L1080) · [第 50 条 · 条件许可行为](条文补录901.lean#L1390) · [第 51 条 · 义务](行为规范008.lean#L583) · [52](河北省知识产权保护和促进条例.lean#L61) · [第 53 条 · 义务](行为规范008.lean#L587) · [第 54 条 · 义务](行为规范008.lean#L591) · [第 55 条 · 禁止行为](条文补录003.lean#L1832) · [第 56 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 57 条 · 会同办理](条文补录1202.lean#L182) · [第 58 条 · 鼓励与支持事项](条文补录1501.lean#L1314) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1794) · [第 60 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L640) · [第 61 条 · 处理依据转引核对](条文补录13701.lean#L785) · [第 62 条 · 限期指令核对](条文补录2601.lean#L348) · [第 63 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L174) · [第 64 条 · 任一情形](条文补录003.lean#L1850) · [第 65 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L657) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L1807) · [第 67 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 68 条 · 何时开始施行](条文补录003.lean#L1867) |
| [河北省矿产资源管理条例](原文/河北省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308) | 54 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L1434) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L390) · [第 3 条 · 依指定依据办理](条文补录1202.lean#L195) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 5 条 · 义务](行为规范002.lean#L619) · [第 6 条 · 依指定依据办理](条文补录1202.lean#L208) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 8 条 · 制定编制主体](条文补录2201.lean#L1078) · [第 9 条 · 依指定依据办理](条文补录1202.lean#L221) · [第 10 条 · 义务](行为规范002.lean#L623) · [第 11 条 · 条件义务](条文补录402.lean#L990) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L436) · [第 13 条 · 数量上限](条文补录102.lean#L13) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L890) · [第 15 条 · 并列行为核对](条文补录2301.lean#L992) · [第 16 条 · 法律行政法规转致](条文补录1001.lean#L1820) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L525) · [18](河北省矿产资源管理条例.lean#L11) · [第 19 条 · 数量上限](条文补录102.lean#L25) · [第 20 条 · 义务和禁令分句分别核对](条文补录10301.lean#L268) · [第 21 条 · 两项禁止](条文补录602.lean#L872) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L272) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L1034) · [第 24 条 · 条件义务](条文补录402.lean#L1003) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L725) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [27](河北省矿产资源管理条例.lean#L38) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L906) · [第 30 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 31 条 · 义务](行为规范002.lean#L627) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 33 条 · 义务](行为规范002.lean#L631) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L1068) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 36 条 · 义务](行为规范002.lean#L635) · [第 37 条 · 实际情况和需要核对](条文补录7401.lean#L491) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 39 条 · 分句前提与独立义务核查](条文补录19701.lean#L130) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L767) · [第 41 条 · 司法机关追究分支](条文补录1002.lean#L13) · [第 42 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 43 条 · 罚款上限](条文补录102.lean#L36) · [第 44 条 · 罚款上限](条文补录102.lean#L47) · [第 45 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L154) · [第 46 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L215) · [第 47 条 · 责任承担和处理环节的核对](条文补录32302.lean#L40) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L605) · [第 49 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L623) · [第 50 条 · 决定审批主体](条文补录2201.lean#L1091) · [第 51 条 · 司法机关追究分支](条文补录1002.lean#L39) · [第 52 条 · 条件许可行为](条文补录901.lean#L1403) · [第 53 条 · 义务](行为规范002.lean#L639) · [第 54 条 · 何时开始施行](条文补录14203.lean#L255) |
| [河北省社会信用信息条例](原文/河北省社会信用信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1452) · [第 2 条 · 地域和事项](条文补录302.lean#L879) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 5 条 · 义务](行为规范008.lean#L598) · [第 6 条 · 义务](行为规范008.lean#L602) · [第 7 条 · 义务](行为规范008.lean#L606) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L948) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 11 条 · 社会公开](条文补录1202.lean#L234) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 13 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L73) · [第 14 条 · 义务](行为规范008.lean#L610) · [第 15 条 · 义务与禁止](条文补录602.lean#L885) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L251) · [第 17 条 · 主体许可行为](条文补录901.lean#L1416) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 20 条 · 履行方式限定核对](条文补录6201.lean#L234) · [第 21 条 · 分句条件义务](条文补录602.lean#L898) · [第 22 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L114) · [第 23 条 · 可选行为记录](条文补录9901.lean#L411) · [第 24 条 · 义务](行为规范008.lean#L614) · [25](河北省社会信用信息条例.lean#L11) · [26](河北省社会信用信息条例.lean#L29) · [第 27 条 · 如实提供](条文补录1202.lean#L247) · [第 28 条 · 义务](行为规范008.lean#L618) · [第 29 条 · 义务](行为规范008.lean#L622) · [第 30 条 · 义务](行为规范008.lean#L626) · [第 31 条 · 清单义务适用](条文补录2001.lean#L643) · [第 32 条 · 逐项履行核对](条文补录4301.lean#L316) · [第 33 条 · 义务](行为规范008.lean#L630) · [第 34 条 · 前件合读与选择办理](条文补录15302.lean#L353) · [第 35 条 · 义务](行为规范008.lean#L634) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L1092) · [第 38 条 · 主体许可行为](条文补录901.lean#L1429) · [第 39 条 · 义务](行为规范008.lean#L638) · [第 40 条 · 义务](行为规范008.lean#L642) · [第 41 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 42 条 · 明示主体的整句行使权利](条文补录14901.lean#L181) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L1048) · [第 44 条 · 期限余量](数值规则.lean#L1647) · [第 45 条 · 阶段义务](条文补录501.lean#L1393) · [第 46 条 · 工作日数余量](条文补录003.lean#L1880) · [第 47 条 · 条件义务](条文补录402.lean#L1016) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L781) · [第 49 条 · 罚款区间](条文补录003.lean#L1893) · [第 50 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L641) · [第 51 条 · 定义的属类与限定语核对](条文补录7301.lean#L266) · [第 52 条 · 可选组织及规划](条文补录3101.lean#L1034) · [第 53 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L177) · [第 54 条 · 何时开始施行](条文补录14203.lean#L272) |
| [河北省社区矫正若干规定](原文/河北省社区矫正若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1470) · [2](河北省社区矫正若干规定.lean#L11) · [第 3 条 · 义务](行为规范008.lean#L649) · [第 4 条 · 主体许可行为](条文补录901.lean#L1442) · [第 5 条 · 村居委员会职责](条文补录702.lean#L1093) · [第 6 条 · 义务](行为规范008.lean#L653) · [第 7 条 · 义务](行为规范008.lean#L657) · [第 8 条 · 义务](行为规范008.lean#L661) · [第 9 条 · 义务](行为规范008.lean#L665) · [第 10 条 · 义务](行为规范008.lean#L669) · [第 11 条 · 义务](行为规范008.lean#L673) · [第 12 条 · 义务](行为规范008.lean#L677) · [第 13 条 · 义务](行为规范008.lean#L681) · [第 14 条 · 义务](行为规范008.lean#L685) · [第 15 条 · 义务](行为规范008.lean#L689) · [第 16 条 · 规定要求核对](条文补录1401.lean#L1300) · [第 17 条 · 义务](行为规范008.lean#L693) · [第 18 条 · 义务](行为规范008.lean#L697) · [第 19 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 20 条 · 书面方式](条文补录1202.lean#L260) · [第 21 条 · 条件下的两项义务](条文补录602.lean#L911) · [第 22 条 · 义务](行为规范008.lean#L701) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L1342) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L1048) · [第 25 条 · 条件义务](条文补录402.lean#L1029) · [26](河北省社区矫正若干规定.lean#L29) · [第 27 条 · 义务](行为规范008.lean#L705) · [第 28 条 · 义务](行为规范008.lean#L709) · [第 29 条 · 条件许可行为](条文补录901.lean#L1455) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 31 条 · 义务](行为规范008.lean#L713) · [第 32 条 · 何时开始施行](条文补录003.lean#L1909) |
| [河北省禁止赌博条例](原文/河北省禁止赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b) | 27 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L182) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L487) · [第 3 条 · 以财物为赌注的活动](条文补录38606.lean#L7) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L262) · [5](河北省禁止赌博条例.lean#L11) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L181) · [第 7 条 · 主体权利行使](条文补录901.lean#L1468) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 9 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L47) · [第 10 条 · 任一情形](条文补录003.lean#L1922) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L726) · [第 12 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L194) · [第 13 条 · 违法事由与价格例外](条文补录36101.lean#L7) · [第 14 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L659) · [第 15 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L249) · [第 16 条 · 刑事责任分支](条文补录1002.lean#L52) · [第 17 条 · 打击报复行为的从重处罚](条文补录38607.lean#L7) · [18](河北省禁止赌博条例.lean#L27) · [第 19 条 · 任一情形](条文补录003.lean#L1937) · [第 20 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 21 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L677) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 23 条 · 条件许可行为](条文补录901.lean#L1481) · [第 24 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L211) · [第 25 条 · 地方条文的数额用语与边界](条文补录34901.lean#L9) · [第 26 条 · 指定办理主体与事项](条文补录19601.lean#L95) · [第 27 条 · 何时开始施行](条文补录14203.lean#L286) |
| [河北省禁毒条例](原文/河北省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf) | 61 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 地域和事项](条文补录302.lean#L895) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 4 条 · 县级以上职责](条文补录702.lean#L1106) · [第 5 条 · 义务](行为规范008.lean#L720) · [第 6 条 · 分项义务](条文补录302.lean#L912) · [第 7 条 · 乡镇和街道职责](条文补录702.lean#L1119) · [第 8 条 · 并列义务](条文补录402.lean#L1042) · [9](河北省禁毒条例.lean#L11) · [第 10 条 · 义务](行为规范008.lean#L724) · [第 11 条 · 义务](行为规范008.lean#L728) · [第 12 条 · 义务](行为规范008.lean#L732) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L198) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L215) · [17](河北省禁毒条例.lean#L28) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L572) · [第 19 条 · 义务](行为规范008.lean#L736) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L351) · [第 21 条 · 条文明列的对象与对应事项](条文补录46401.lean#L58) · [第 22 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L193) · [第 23 条 · 明示依据与义务适用事项](条文补录25501.lean#L105) · [第 24 条 · 工作日数余量](条文补录003.lean#L1952) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L589) · [第 26 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L232) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L924) · [第 28 条 · 禁止](行为规范008.lean#L740) · [第 29 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L249) · [第 30 条 · 各级职责](条文补录702.lean#L1132) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L266) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L606) · [第 33 条 · 主体许可行为](条文补录901.lean#L1494) · [第 34 条 · 义务](行为规范008.lean#L744) · [第 35 条 · 义务](行为规范008.lean#L748) · [第 36 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L147) · [第 37 条 · 期限余量](数值规则.lean#L1662) · [第 38 条 · 义务](行为规范008.lean#L752) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L232) · [第 40 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L283) · [第 42 条 · 日数余量](条文补录003.lean#L1966) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 44 条 · 数量上限](条文补录102.lean#L58) · [第 45 条 · 乡镇和街道职责](条文补录702.lean#L1145) · [第 46 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L147) · [第 47 条 · 义务](行为规范008.lean#L756) · [第 48 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L382) · [第 49 条 · 许可条件与方式](条文补录2101.lean#L961) · [第 50 条 · 义务](行为规范008.lean#L760) · [第 51 条 · 义务](行为规范008.lean#L764) · [第 52 条 · 单独分句中的禁止行为](条文补录16401.lean#L587) · [第 53 条 · 首项明确行为的履行义务](条文补录18401.lean#L623) · [第 54 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 55 条 · 罚款区间](条文补录003.lean#L1980) · [第 56 条 · 罚款区间](条文补录003.lean#L1993) · [第 57 条 · 罚款区间](条文补录003.lean#L2007) · [第 58 条 · 罚款区间](条文补录003.lean#L2020) · [第 59 条 · 罚款区间](条文补录003.lean#L2037) · [第 60 条 · 处理依据转引核对](条文补录14808.lean#L47) · [第 61 条 · 何时开始施行](条文补录003.lean#L2050) |
| [河北省种业条例](原文/河北省种业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee) | 87 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15002.lean#L11) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L62) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L805) · [第 4 条 · 义务](行为规范008.lean#L771) · [第 5 条 · 职责分工事项](条文补录801.lean#L1376) · [第 6 条 · 各级职责](条文补录702.lean#L1158) · [第 7 条 · 义务](行为规范008.lean#L775) · [第 8 条 · 会同办理](条文补录1202.lean#L273) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L753) · [第 10 条 · 条件义务](条文补录402.lean#L1055) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L300) · [第 12 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L65) · [第 13 条 · 周期办理](条文补录1202.lean#L286) · [第 14 条 · 条件义务](条文补录402.lean#L1068) · [第 15 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L109) · [第 16 条 · 县级以上职责](条文补录702.lean#L1171) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 18 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 19 条 · 义务](行为规范008.lean#L779) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L371) · [第 21 条 · 义务](行为规范008.lean#L783) · [第 22 条 · 主体许可行为](条文补录901.lean#L1507) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 24 条 · 条件下的两项禁止](条文补录602.lean#L937) · [25](河北省种业条例.lean#L11) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L465) · [第 27 条 · 列举情形之一](条文补录302.lean#L934) · [第 28 条 · 并列义务](条文补录402.lean#L1081) · [第 29 条 · 并列义务](条文补录402.lean#L1094) · [第 30 条 · 义务](行为规范008.lean#L787) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [第 32 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L605) · [第 34 条 · 义务](行为规范008.lean#L791) · [第 35 条 · 义务](行为规范008.lean#L795) · [第 36 条 · 义务](行为规范008.lean#L799) · [37](河北省种业条例.lean#L28) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L623) · [第 39 条 · 义务](行为规范008.lean#L803) · [第 40 条 · 义务](行为规范008.lean#L807) · [第 41 条 · 主语或事项与履行记录](条文补录14810.lean#L66) · [第 42 条 · 县级以上职责](条文补录702.lean#L1184) · [第 43 条 · 义务限定核对·依据或标准](条文补录10001.lean#L201) · [第 44 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L216) · [第 45 条 · 义务](行为规范008.lean#L811) · [第 46 条 · 义务](行为规范008.lean#L815) · [第 47 条 · 义务](行为规范008.lean#L819) · [第 48 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L114) · [第 49 条 · 义务限定核对·依据或标准](条文补录10001.lean#L222) · [第 50 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L239) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 52 条 · 阶段义务](条文补录501.lean#L1406) · [第 53 条 · 另有规定分支的适用入口](条文补录30501.lean#L52) · [第 54 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L262) · [第 55 条 · 地方行政责任与适用对象的列举](条文补录44101.lean#L24) · [第 56 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L483) · [第 57 条 · 同一事项的多项并列要求](条文补录31901.lean#L98) · [第 58 条 · 义务](行为规范008.lean#L823) · [第 59 条 · 义务](行为规范008.lean#L827) · [第 60 条 · 义务](行为规范008.lean#L831) · [第 61 条 · 纳入或列入事项](条文补录1601.lean#L1013) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 63 条 · 鼓励与支持事项](条文补录1501.lean#L1370) · [第 64 条 · 鼓励与支持事项](条文补录1501.lean#L1384) · [第 65 条 · 义务](行为规范008.lean#L835) · [第 66 条 · 条件许可行为](条文补录901.lean#L1520) · [第 67 条 · 义务](行为规范008.lean#L839) · [第 68 条 · 依指定依据办理](条文补录1202.lean#L299) · [第 69 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 70 条 · 办事时间与组织方式的限定](条文补录36403.lean#L29) · [第 71 条 · 义务](行为规范008.lean#L843) · [第 72 条 · 主体许可行为](条文补录901.lean#L1533) · [第 73 条 · 首项明确行为的履行义务](条文补录18401.lean#L640) · [第 74 条 · 县级以上职责](条文补录702.lean#L1197) · [第 75 条 · 义务](行为规范008.lean#L847) · [第 76 条 · 建立与健全事项](条文补录1601.lean#L1026) · [第 77 条 · 县级以上职责](条文补录702.lean#L1210) · [第 78 条 · 义务](行为规范008.lean#L851) · [第 79 条 · 刑事责任分支](条文补录1002.lean#L78) · [第 80 条 · 罚款区间](条文补录003.lean#L2063) · [第 81 条 · 罚款区间](条文补录003.lean#L2076) · [第 82 条 · 罚款区间](数值规则.lean#L1675) · [第 83 条 · 罚款区间](条文补录003.lean#L2089) · [第 84 条 · 责任转致核对](条文补录3301.lean#L292) · [第 85 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L109) · [第 86 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L151) · [第 87 条 · 何时开始施行](条文补录14203.lean#L303) |
| [河北省科学技术普及条例](原文/河北省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L353) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 3 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L228) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 5 条 · 加强工作](条文补录1701.lean#L480) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L1062) · [第 7 条 · 同一事项的多项并列要求](条文补录31901.lean#L113) · [第 8 条 · 并列行为核对](条文补录2301.lean#L1006) · [第 9 条 · 并列行为核对](条文补录2301.lean#L1020) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L580) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L766) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 14 条 · 办理程度核对](条文补录2501.lean#L871) · [第 15 条 · 组织职责核对](条文补录2801.lean#L897) · [第 16 条 · 加强工作](条文补录1701.lean#L493) · [第 17 条 · 分句条件义务](条文补录602.lean#L950) · [18](河北省科学技术普及条例.lean#L11) · [第 19 条 · 义务](行为规范002.lean#L646) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L910) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L714) · [22](河北省科学技术普及条例.lean#L31) · [第 23 条 · 并列行动分别核对](条文补录6001.lean#L595) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L332) · [第 25 条 · 分项义务](条文补录302.lean#L955) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L974) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 28 条 · 义务](行为规范002.lean#L650) · [第 29 条 · 义务](行为规范002.lean#L654) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 31 条 · 义务](行为规范002.lean#L658) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 33 条 · 义务](行为规范002.lean#L662) · [第 34 条 · 义务](行为规范002.lean#L666) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L922) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 37 条 · 义务](行为规范002.lean#L670) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L1076) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L674) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L938) · [第 43 条 · 何时开始施行](条文补录14203.lean#L317) |
| [河北省科学技术进步条例](原文/河北省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1) | 88 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1488) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L501) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1152) · [第 4 条 · 加强工作](条文补录1701.lean#L506) · [第 5 条 · 义务](行为规范008.lean#L858) · [第 6 条 · 义务](行为规范008.lean#L862) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 8 条 · 义务](行为规范008.lean#L866) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 10 条 · 义务](行为规范008.lean#L870) · [第 11 条 · 直接负责事项](条文补录801.lean#L1391) · [第 12 条 · 层级职责核对](条文补录4701.lean#L313) · [第 13 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 14 条 · 层级职责核对](条文补录4701.lean#L328) · [第 15 条 · 义务](行为规范008.lean#L874) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 17 条 · 义务](行为规范008.lean#L878) · [第 18 条 · 义务](行为规范008.lean#L882) · [第 19 条 · 义务](行为规范008.lean#L886) · [第 20 条 · 义务](行为规范008.lean#L890) · [第 21 条 · 义务](行为规范008.lean#L894) · [第 22 条 · 义务](行为规范008.lean#L898) · [第 23 条 · 义务](行为规范008.lean#L902) · [第 24 条 · 义务](行为规范008.lean#L906) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1235) · [第 26 条 · 义务](行为规范008.lean#L910) · [第 27 条 · 义务](行为规范008.lean#L914) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 29 条 · 制定文件](条文补录1601.lean#L1039) · [第 30 条 · 义务](行为规范008.lean#L918) · [第 31 条 · 义务](行为规范008.lean#L922) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L732) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 34 条 · 可选办理方式](条文补录3101.lean#L1090) · [第 35 条 · 义务](行为规范008.lean#L926) · [第 36 条 · 义务](行为规范008.lean#L930) · [第 37 条 · 阶段义务](条文补录501.lean#L1419) · [第 38 条 · 义务](行为规范008.lean#L934) · [第 39 条 · 义务](行为规范008.lean#L938) · [第 40 条 · 条件义务](条文补录402.lean#L1107) · [第 41 条 · 比例下限](条文补录102.lean#L69) · [第 42 条 · 比例上限](条文补录102.lean#L82) · [第 43 条 · 义务](行为规范008.lean#L942) · [第 44 条 · 转引依据与办理记录](条文补录15004.lean#L10) · [第 45 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 46 条 · 比例下限](条文补录102.lean#L95) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 48 条 · 义务](行为规范008.lean#L946) · [第 49 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 51 条 · 可选办理方式](条文补录3101.lean#L1104) · [第 52 条 · 条件许可行为](条文补录901.lean#L1546) · [第 53 条 · 义务](行为规范008.lean#L950) · [第 54 条 · 义务](行为规范008.lean#L954) · [第 55 条 · 义务](行为规范008.lean#L958) · [第 56 条 · 义务](行为规范008.lean#L962) · [第 57 条 · 支持事项](条文补录1501.lean#L1426) · [第 58 条 · 义务](行为规范008.lean#L966) · [第 59 条 · 义务](行为规范008.lean#L970) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 61 条 · 条件义务](条文补录402.lean#L1120) · [第 62 条 · 可选办理依据核对](条文补录6301.lean#L90) · [第 63 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 64 条 · 义务](行为规范008.lean#L974) · [第 65 条 · 义务](行为规范008.lean#L978) · [第 66 条 · 义务](行为规范008.lean#L982) · [第 67 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [68](河北省科学技术进步条例.lean#L11) · [第 69 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 70 条 · 义务](行为规范008.lean#L986) · [第 71 条 · 为字限定与同案行为核对](条文补录14805.lean#L26) · [第 72 条 · 义务](行为规范008.lean#L990) · [第 73 条 · 鼓励事项](条文补录1501.lean#L1468) · [74](河北省科学技术进步条例.lean#L26) · [第 75 条 · 完整引文语境下的履行义务](条文补录17801.lean#L317) · [第 76 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 77 条 · 义务](行为规范008.lean#L994) · [第 78 条 · 义务](行为规范008.lean#L998) · [第 79 条 · 县级以上职责](条文补录702.lean#L1223) · [第 80 条 · 会同办理义务核对](条文补录4401.lean#L92) · [第 81 条 · 义务](行为规范008.lean#L1002) · [第 82 条 · 按明文援引核对办理](条文补录9401.lean#L544) · [第 83 条 · 列举情形择一核对](条文补录4201.lean#L795) · [第 84 条 · 列举情形择一核对](条文补录4201.lean#L809) · [第 85 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L136) · [第 86 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 87 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 88 条 · 何时开始施行](条文补录003.lean#L2103) |
| [河北省租赁房屋治安管理条例](原文/河北省租赁房屋治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L245) · [2](河北省租赁房屋治安管理条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 4 条 · 义务](行为规范008.lean#L1009) · [第 5 条 · 按引导语核对前两项义务](条文补录16301.lean#L929) · [第 6 条 · 直接负责事项](条文补录801.lean#L1406) · [第 7 条 · 职责分工事项](条文补录801.lean#L1421) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L1236) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 10 条 · 期限余量](数值规则.lean#L1688) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L312) · [第 12 条 · 条件义务](条文补录402.lean#L1133) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L946) · [第 15 条 · 数量下限](条文补录102.lean#L110) · [第 16 条 · 分句条件义务](条文补录602.lean#L963) · [第 17 条 · 文书及材料核对](条文补录3001.lean#L194) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L963) · [第 19 条 · 清单义务适用](条文补录2001.lean#L657) · [20](河北省租赁房屋治安管理条例.lean#L32) · [第 21 条 · 条件义务](条文补录402.lean#L1146) · [第 22 条 · 义务](行为规范008.lean#L1013) · [第 23 条 · 义务](行为规范008.lean#L1017) · [第 24 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L691) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L980) · [第 26 条 · 罚款区间](条文补录003.lean#L2116) · [第 27 条 · 罚款区间](条文补录003.lean#L2129) · [第 28 条 · 罚款区间](条文补录003.lean#L2142) · [第 29 条 · 罚款区间](条文补录003.lean#L2155) · [第 30 条 · 罚款区间](条文补录003.lean#L2168) · [第 31 条 · 罚款区间](条文补录003.lean#L2181) · [第 32 条 · 何时开始施行](条文补录003.lean#L2195) |
| [河北省突发事件应对条例](原文/河北省突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L263) · [第 2 条 · 地域和事项](条文补录302.lean#L975) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L306) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L122) · [第 5 条 · 义务](行为规范009.lean#L12) · [第 6 条 · 义务](行为规范009.lean#L16) · [第 7 条 · 义务](行为规范009.lean#L20) · [8](河北省突发事件应对条例.lean#L11) · [第 9 条 · 义务](行为规范009.lean#L24) · [第 10 条 · 义务](行为规范009.lean#L28) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 13 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L79) · [第 14 条 · 条件义务](条文补录402.lean#L1159) · [第 15 条 · 登记备案要求](条文补录2401.lean#L414) · [第 16 条 · 义务](行为规范009.lean#L32) · [第 17 条 · 分句条件义务](条文补录602.lean#L976) · [第 18 条 · 义务](行为规范009.lean#L36) · [第 19 条 · 义务](行为规范009.lean#L40) · [第 20 条 · 义务](行为规范009.lean#L44) · [第 21 条 · 义务](行为规范009.lean#L48) · [第 22 条 · 义务](行为规范009.lean#L52) · [第 23 条 · 义务](行为规范009.lean#L56) · [第 24 条 · 义务](行为规范009.lean#L60) · [第 25 条 · 义务](行为规范009.lean#L64) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L1052) · [第 27 条 · 义务](行为规范009.lean#L68) · [第 28 条 · 义务](行为规范009.lean#L72) · [第 29 条 · 义务](行为规范009.lean#L76) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L610) · [第 31 条 · 义务](行为规范009.lean#L80) · [第 32 条 · 阶段义务](条文补录501.lean#L1432) · [第 33 条 · 分句条件义务](条文补录602.lean#L989) · [第 34 条 · 条件义务](条文补录402.lean#L1172) · [第 35 条 · 义务](行为规范009.lean#L84) · [第 36 条 · 义务](行为规范009.lean#L88) · [第 37 条 · 义务](行为规范009.lean#L92) · [第 38 条 · 条件义务](条文补录402.lean#L1185) · [第 39 条 · 及时办理](条文补录1202.lean#L325) · [第 40 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L245) · [第 41 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L128) · [第 42 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 43 条 · 及时办理](条文补录1202.lean#L338) · [第 44 条 · 可选组织及规划](条文补录3101.lean#L1118) · [45](河北省突发事件应对条例.lean#L33) · [第 46 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L695) · [第 47 条 · 任一情形](条文补录003.lean#L2208) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L823) · [第 49 条 · 何时开始施行](条文补录14203.lean#L334) |
| [河北省终身教育促进条例](原文/河北省终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1506) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L515) · [第 3 条 · 原则适用核对](条文补录3801.lean#L404) · [第 4 条 · 义务](行为规范009.lean#L99) · [第 5 条 · 层级职责核对](条文补录4701.lean#L343) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1482) · [第 7 条 · 终身教育活动周](条文补录39102.lean#L6) · [第 8 条 · 义务](行为规范009.lean#L103) · [第 9 条 · 并列四项任务](条文补录1101.lean#L1261) · [第 10 条 · 层级职责核对](条文补录4701.lean#L358) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1274) · [第 12 条 · 加强工作](条文补录1701.lean#L519) · [第 13 条 · 义务](行为规范009.lean#L107) · [第 14 条 · 义务](行为规范009.lean#L111) · [第 15 条 · 义务](行为规范009.lean#L115) · [第 16 条 · 义务](行为规范009.lean#L119) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 18 条 · 义务](行为规范009.lean#L123) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 20 条 · 义务](行为规范009.lean#L127) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 23 条 · 义务](行为规范009.lean#L131) · [第 24 条 · 普遍禁止](条文补录702.lean#L1249) · [第 25 条 · 办理程度核对](条文补录2501.lean#L884) · [26](河北省终身教育促进条例.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [第 28 条 · 县级以上职责](条文补录702.lean#L1262) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L987) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L923) · [第 31 条 · 义务](行为规范009.lean#L135) · [第 32 条 · 县级以上职责](条文补录702.lean#L1275) · [第 33 条 · 阶段义务](条文补录501.lean#L1445) · [第 34 条 · 期限余量](数值规则.lean#L1705) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L837) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L851) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L803) · [38](河北省终身教育促进条例.lean#L27) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L130) · [第 40 条 · 何时开始施行](条文补录14203.lean#L348) |
| [河北省统计条例](原文/河北省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1524) · [第 2 条 · 地域和事项](条文补录302.lean#L991) · [第 3 条 · 义务](行为规范009.lean#L142) · [第 4 条 · 两项禁止分句核对](条文补录4901.lean#L182) · [第 5 条 · 县级以上职责](条文补录702.lean#L1288) · [第 6 条 · 完整引文语境下的履行义务](条文补录17801.lean#L335) · [第 7 条 · 义务](行为规范009.lean#L146) · [第 8 条 · 县级以上职责](条文补录702.lean#L1301) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 10 条 · 条件禁止](条文补录402.lean#L1198) · [第 11 条 · 期限余量](数值规则.lean#L1718) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L416) · [第 13 条 · 县级以上职责](条文补录702.lean#L1314) · [第 14 条 · 义务](行为规范009.lean#L150) · [15](河北省统计条例.lean#L11) · [第 16 条 · 分句条件义务](条文补录602.lean#L1002) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 18 条 · 义务](行为规范009.lean#L154) · [19](河北省统计条例.lean#L47) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L1000) · [第 21 条 · 义务](行为规范009.lean#L158) · [第 22 条 · 县级以上职责](条文补录702.lean#L1327) · [第 23 条 · 依指定依据办理](条文补录1202.lean#L351) · [第 24 条 · 县级以上职责](条文补录702.lean#L1340) · [第 25 条 · 义务](行为规范009.lean#L162) · [第 26 条 · 县级以上职责](条文补录702.lean#L1353) · [第 27 条 · 一致关系核对](条文补录2701.lean#L818) · [第 28 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L102) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L657) · [第 30 条 · 村居委员会职责](条文补录702.lean#L1366) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L1132) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L1062) · [第 33 条 · 义务](行为规范009.lean#L166) · [第 34 条 · 义务](行为规范009.lean#L170) · [第 35 条 · 依指定依据办理](条文补录1202.lean#L364) · [第 36 条 · 义务](行为规范009.lean#L174) · [第 37 条 · 义务](行为规范009.lean#L178) · [第 38 条 · 书面方式](条文补录1202.lean#L377) · [第 39 条 · 县级以上职责](条文补录702.lean#L1379) · [第 40 条 · 如实提供](条文补录1202.lean#L390) · [第 41 条 · 分句条件义务](条文补录602.lean#L1015) · [第 42 条 · 单独分句中的履行义务](条文补录16401.lean#L641) · [第 43 条 · 列举情形之一](条文补录302.lean#L1007) · [第 44 条 · 列举情形之一](条文补录302.lean#L1028) · [第 45 条 · 罚款区间](条文补录003.lean#L2225) · [第 46 条 · 义务](行为规范009.lean#L182) · [第 47 条 · 刑事责任分支](条文补录1002.lean#L143) · [第 48 条 · 何时开始施行](条文补录14203.lean#L362) |
| [河北省绿化条例](原文/河北省绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d) | 75 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1542) · [第 2 条 · 地域和事项](条文补录302.lean#L1049) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L742) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L1392) · [第 5 条 · 义务](行为规范009.lean#L189) · [第 6 条 · 办理管理主体](条文补录2201.lean#L1104) · [第 7 条 · 并列行为核对](条文补录2301.lean#L1034) · [第 8 条 · 主体权利行使](条文补录901.lean#L1559) · [第 9 条 · 义务](行为规范009.lean#L193) · [第 10 条 · 义务](行为规范009.lean#L197) · [第 11 条 · 义务](行为规范009.lean#L201) · [12](河北省绿化条例.lean#L11) · [第 13 条 · 义务](行为规范009.lean#L205) · [第 14 条 · 义务](行为规范009.lean#L209) · [第 15 条 · 义务](行为规范009.lean#L213) · [第 16 条 · 县级以上职责](条文补录702.lean#L1405) · [第 17 条 · 义务](行为规范009.lean#L217) · [第 18 条 · 数量上限](条文补录102.lean#L122) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 21 条 · 公示公开要求](条文补录2401.lean#L427) · [第 22 条 · 条件义务](条文补录402.lean#L1211) · [第 23 条 · 禁止](行为规范009.lean#L221) · [第 24 条 · 数量下限](条文补录102.lean#L134) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L1076) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L844) · [第 27 条 · 阶段义务](条文补录501.lean#L1458) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1586) · [第 29 条 · 义务](行为规范009.lean#L225) · [第 30 条 · 明示途径核对](条文补录2701.lean#L857) · [第 31 条 · 条件义务](条文补录402.lean#L1224) · [第 32 条 · 阶段义务](条文补录501.lean#L1471) · [第 33 条 · 禁止](行为规范009.lean#L229) · [第 34 条 · 条件下的两项义务](条文补录602.lean#L1028) · [第 35 条 · 条件义务](条文补录402.lean#L1237) · [第 36 条 · 条件义务](条文补录402.lean#L1250) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L897) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L759) · [第 39 条 · 主体许可行为](条文补录901.lean#L1572) · [第 40 条 · 义务](行为规范009.lean#L233) · [第 41 条 · 义务](行为规范009.lean#L237) · [第 42 条 · 办理管理主体](条文补录2201.lean#L1117) · [第 43 条 · 义务](行为规范009.lean#L241) · [第 44 条 · 条件义务](条文补录402.lean#L1263) · [第 45 条 · 禁止行为](条文补录003.lean#L2245) · [第 46 条 · 义务](行为规范009.lean#L245) · [第 47 条 · 义务](行为规范009.lean#L249) · [第 48 条 · 义务](行为规范009.lean#L253) · [第 49 条 · 义务](行为规范009.lean#L257) · [第 50 条 · 义务](行为规范009.lean#L261) · [第 51 条 · 义务](行为规范009.lean#L265) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 53 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 54 条 · 义务](行为规范009.lean#L269) · [第 55 条 · 义务](行为规范009.lean#L273) · [第 56 条 · 义务](行为规范009.lean#L277) · [第 57 条 · 义务](行为规范009.lean#L281) · [第 58 条 · 任一情形](条文补录003.lean#L2266) · [第 59 条 · 倍数罚款](条文补录102.lean#L151) · [第 60 条 · 责令事项及前提核对](条文补录13701.lean#L821) · [第 61 条 · 倍数罚款](条文补录102.lean#L166) · [第 62 条 · 罚款区间](数值规则.lean#L1732) · [第 63 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 64 条 · 责令事项及前提核对](条文补录13701.lean#L839) · [65](河北省绿化条例.lean#L37) · [第 66 条 · 倍数罚款](条文补录102.lean#L181) · [第 67 条 · 倍数罚款](条文补录102.lean#L195) · [第 68 条 · 倍数罚款](条文补录102.lean#L209) · [第 69 条 · 倍数罚款](条文补录102.lean#L223) · [第 70 条 · 明示承办与办理环节](条文补录6501.lean#L954) · [第 71 条 · 罚款区间](条文补录003.lean#L2283) · [第 72 条 · 任一情形](条文补录003.lean#L2296) · [第 73 条 · 刑事责任分支](条文补录1002.lean#L156) · [第 74 条 · 定义的属类与限定语核对](条文补录7301.lean#L281) · [第 75 条 · 何时开始施行](条文补录14203.lean#L376) |
| [河北省网络虚假信息治理若干规定](原文/河北省网络虚假信息治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L173) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L320) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1313) · [第 4 条 · 义务](行为规范009.lean#L288) · [第 5 条 · 义务](行为规范009.lean#L292) · [第 6 条 · 义务](行为规范009.lean#L296) · [第 7 条 · 义务](行为规范009.lean#L300) · [第 8 条 · 义务](行为规范009.lean#L304) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1599) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [11](河北省网络虚假信息治理若干规定.lean#L11) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L1090) · [15](河北省网络虚假信息治理若干规定.lean#L26) · [第 16 条 · 义务](行为规范009.lean#L308) · [第 17 条 · 及时办理](条文补录1202.lean#L403) · [第 18 条 · 义务](行为规范009.lean#L312) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 20 条 · 义务](行为规范009.lean#L316) · [第 21 条 · 完整前件与适用依据分支](条文补录13201.lean#L164) · [第 22 条 · 刑事责任分支](条文补录1002.lean#L169) · [第 23 条 · 刑事责任分支](条文补录1002.lean#L182) · [第 24 条 · 何时开始施行](条文补录003.lean#L2313) |
| [河北省老年人权益保障条例](原文/河北省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1560) · [2](河北省老年人权益保障条例.lean#L11) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L1612) · [第 4 条 · 义务](行为规范002.lean#L677) · [第 5 条 · 义务](行为规范002.lean#L681) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1287) · [第 7 条 · 义务](行为规范002.lean#L685) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L750) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1625) · [第 11 条 · 明文义务的履行记录](条文补录19201.lean#L96) · [12](河北省老年人权益保障条例.lean#L29) · [第 13 条 · 同句分段核对义务与禁止](条文补录14819.lean#L66) · [第 14 条 · 分句条件义务](条文补录602.lean#L1041) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 16 条 · 条件下的两项义务](条文补录602.lean#L1054) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1132) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1638) · [第 19 条 · 条件义务](条文补录402.lean#L1276) · [第 20 条 · 义务](行为规范002.lean#L689) · [第 21 条 · 义务](行为规范002.lean#L693) · [第 22 条 · 义务与禁止](条文补录602.lean#L1067) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 24 条 · 义务](行为规范002.lean#L697) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L301) · [第 26 条 · 支持职责核对](条文补录2801.lean#L936) · [第 27 条 · 县级以上职责](条文补录702.lean#L1418) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 29 条 · 义务](行为规范002.lean#L701) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 31 条 · 义务](行为规范002.lean#L705) · [第 32 条 · 先义务后禁止分句核对](条文补录4901.lean#L199) · [第 33 条 · 义务](行为规范002.lean#L709) · [第 34 条 · 义务](行为规范002.lean#L713) · [第 35 条 · 义务](行为规范002.lean#L717) · [第 36 条 · 义务](行为规范002.lean#L721) · [第 37 条 · 支持事项](条文补录1501.lean#L1538) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L768) · [第 40 条 · 义务](行为规范002.lean#L725) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1566) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 44 条 · 并列行为核对](条文补录2301.lean#L1048) · [第 45 条 · 义务](行为规范002.lean#L729) · [第 46 条 · 义务](行为规范002.lean#L733) · [第 47 条 · 两项义务分句核对](条文补录4901.lean#L216) · [第 48 条 · 义务](行为规范002.lean#L737) · [第 49 条 · 义务](行为规范002.lean#L741) · [第 50 条 · 加强工作](条文补录1701.lean#L532) · [第 51 条 · 义务](行为规范002.lean#L745) · [第 52 条 · 义务](行为规范002.lean#L749) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L195) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L997) · [第 56 条 · 可选申请及提议](条文补录3101.lean#L1146) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L208) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L221) · [第 59 条 · 刑事责任分支](条文补录1002.lean#L234) · [第 60 条 · 何时开始施行](条文补录14203.lean#L390) |
| [河北省节约用水条例](原文/河北省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76) | 76 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1578) · [第 2 条 · 地域和事项](条文补录302.lean#L1066) · [第 3 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L47) · [第 4 条 · 义务](行为规范009.lean#L323) · [第 5 条 · 职责分工事项](条文补录801.lean#L1436) · [第 6 条 · 义务](行为规范009.lean#L327) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L949) · [第 8 条 · 义务](行为规范009.lean#L331) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 义务](行为规范009.lean#L335) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 12 条 · 义务](行为规范009.lean#L339) · [第 13 条 · 义务](行为规范009.lean#L343) · [第 14 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 15 条 · 组织职责核对](条文补录2801.lean#L962) · [第 16 条 · 义务](行为规范009.lean#L347) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 18 条 · 主体许可行为](条文补录901.lean#L1585) · [19](河北省节约用水条例.lean#L11) · [第 20 条 · 义务](行为规范009.lean#L351) · [第 21 条 · 义务](行为规范009.lean#L355) · [第 22 条 · 义务](行为规范009.lean#L359) · [第 23 条 · 主体许可行为](条文补录901.lean#L1598) · [第 24 条 · 义务](行为规范009.lean#L363) · [第 25 条 · 义务](行为规范009.lean#L367) · [第 26 条 · 阶段义务](条文补录501.lean#L1484) · [第 27 条 · 义务](行为规范009.lean#L371) · [第 28 条 · 义务](行为规范009.lean#L375) · [第 29 条 · 地方治理明确措施的记录](条文补录21101.lean#L430) · [第 30 条 · 义务](行为规范009.lean#L379) · [第 31 条 · 义务](行为规范009.lean#L383) · [第 32 条 · 义务](行为规范009.lean#L387) · [第 33 条 · 义务](行为规范009.lean#L391) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1651) · [第 35 条 · 办理程度核对](条文补录2501.lean#L910) · [第 36 条 · 义务](行为规范009.lean#L395) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L1664) · [第 38 条 · 标准规范核对](条文补录1401.lean#L1326) · [第 39 条 · 义务](行为规范009.lean#L399) · [第 40 条 · 义务](行为规范009.lean#L403) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L1078) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L1148) · [第 43 条 · 明示途径核对](条文补录2701.lean#L870) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L1677) · [第 45 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 46 条 · 义务](行为规范009.lean#L407) · [第 47 条 · 义务](行为规范009.lean#L411) · [第 48 条 · 义务](行为规范009.lean#L415) · [第 49 条 · 可选行为及其限定核对](条文补录7601.lean#L1164) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 51 条 · 条件义务](条文补录402.lean#L1289) · [第 52 条 · 义务](行为规范009.lean#L419) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 55 条 · 纳入或列入事项](条文补录1601.lean#L1091) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 57 条 · 义务](行为规范009.lean#L423) · [第 58 条 · 义务](行为规范009.lean#L427) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 60 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 61 条 · 义务](行为规范009.lean#L431) · [第 62 条 · 县级以上职责](条文补录702.lean#L1431) · [第 63 条 · 义务](行为规范009.lean#L435) · [64](河北省节约用水条例.lean#L42) · [第 65 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 66 条 · 义务](行为规范009.lean#L439) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L247) · [第 68 条 · 列举行为择一核对](条文补录4201.lean#L865) · [第 69 条 · 罚款区间](条文补录003.lean#L2326) · [第 70 条 · 罚款区间](数值规则.lean#L1745) · [第 71 条 · 任一情形](条文补录003.lean#L2340) · [第 72 条 · 任一情形](条文补录003.lean#L2356) · [第 73 条 · 及时办理](条文补录1202.lean#L416) · [第 74 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L713) · [第 75 条 · 责任转致核对](条文补录3301.lean#L334) · [第 76 条 · 何时开始施行](条文补录14203.lean#L404) |
| [河北省节约能源条例](原文/河北省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L371) · [第 2 条 · 地域和事项](条文补录302.lean#L1083) · [第 3 条 · 原则适用核对](条文补录3801.lean#L418) · [第 4 条 · 义务](行为规范009.lean#L446) · [第 5 条 · 并列行为核对](条文补录2301.lean#L1062) · [第 6 条 · 县级以上职责](条文补录702.lean#L1444) · [第 7 条 · 义务](行为规范009.lean#L450) · [第 8 条 · 义务](行为规范009.lean#L454) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L1180) · [第 10 条 · 义务](行为规范009.lean#L458) · [第 11 条 · 义务](行为规范009.lean#L462) · [第 12 条 · 义务](行为规范009.lean#L466) · [第 13 条 · 义务](行为规范009.lean#L470) · [第 14 条 · 分句条件禁止](条文补录602.lean#L1080) · [第 15 条 · 义务](行为规范009.lean#L474) · [第 16 条 · 义务](行为规范009.lean#L478) · [第 17 条 · 义务](行为规范009.lean#L482) · [第 18 条 · 义务](行为规范009.lean#L486) · [第 19 条 · 推动职责核对](条文补录2801.lean#L975) · [第 20 条 · 义务](行为规范009.lean#L490) · [第 21 条 · 义务](行为规范009.lean#L494) · [第 22 条 · 义务](行为规范009.lean#L498) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L1104) · [第 24 条 · 义务](行为规范009.lean#L502) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 26 条 · 义务](行为规范009.lean#L506) · [第 27 条 · 县级以上职责](条文补录702.lean#L1457) · [第 28 条 · 遵守执行核对](条文补录3801.lean#L432) · [第 29 条 · 分句条件义务](条文补录602.lean#L1093) · [第 30 条 · 义务](行为规范009.lean#L510) · [第 31 条 · 义务](行为规范009.lean#L514) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 33 条 · 义务](行为规范009.lean#L518) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 35 条 · 主体许可行为](条文补录901.lean#L1611) · [第 36 条 · 义务](行为规范009.lean#L522) · [第 37 条 · 义务](行为规范009.lean#L526) · [第 38 条 · 义务](行为规范009.lean#L530) · [第 39 条 · 义务](行为规范009.lean#L534) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 41 条 · 义务](行为规范009.lean#L538) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 44 条 · 义务](行为规范009.lean#L542) · [第 45 条 · 县级以上职责](条文补录702.lean#L1470) · [第 46 条 · 县级以上职责](条文补录702.lean#L1483) · [第 47 条 · 义务](行为规范009.lean#L546) · [第 48 条 · 多项原则分项复核](条文补录5901.lean#L371) · [49](河北省节约能源条例.lean#L11) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 52 条 · 义务](行为规范009.lean#L550) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L362) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L970) · [第 55 条 · 罚款区间](条文补录003.lean#L2371) · [第 56 条 · 限期指令核对](条文补录2601.lean#L362) · [第 57 条 · 罚款区间](条文补录003.lean#L2384) · [58](河北省节约能源条例.lean#L34) · [第 59 条 · 罚款区间](数值规则.lean#L1761) · [第 60 条 · 何时开始施行](条文补录14203.lean#L418) |
| [河北省行政执法监督条例](原文/河北省行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1596) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L297) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1339) · [第 4 条 · 义务](行为规范009.lean#L557) · [第 5 条 · 直接负责事项](条文补录801.lean#L1451) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L544) · [第 7 条 · 义务](行为规范009.lean#L561) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L453) · [第 9 条 · 制度建立和完善分项核对](条文补录14205.lean#L56) · [第 10 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L262) · [第 11 条 · 明示途径核对](条文补录2701.lean#L883) · [第 12 条 · 义务与禁止](条文补录602.lean#L1106) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L776) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 16 条 · 条件下的两项义务](条文补录602.lean#L1119) · [第 17 条 · 义务](行为规范009.lean#L565) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L1118) · [第 19 条 · 数量下限](条文补录102.lean#L238) · [第 20 条 · 任一情形](条文补录003.lean#L2397) · [第 21 条 · 期限余量](数值规则.lean#L1774) · [22](河北省行政执法监督条例.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L1624) · [第 24 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L120) · [第 25 条 · 清单许可适用](条文补录2001.lean#L671) · [26](河北省行政执法监督条例.lean#L32) · [第 27 条 · 任一情形](条文补录003.lean#L2417) · [第 28 条 · 条件履责分支核对](条文补录14806.lean#L12) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L879) · [第 30 条 · 刑事责任分支](条文补录1002.lean#L260) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L563) · [第 32 条 · 何时开始施行](条文补录003.lean#L2434) |
| [河北省行政许可条例](原文/河北省行政许可条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1614) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L296) · [3](河北省行政许可条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 5 条 · 义务](行为规范002.lean#L756) · [第 6 条 · 义务](行为规范002.lean#L760) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L1132) · [第 10 条 · 义务](行为规范002.lean#L764) · [第 11 条 · 列举情形之一](条文补录302.lean#L1099) · [第 12 条 · 县级以上职责](条文补录702.lean#L1496) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1690) · [第 14 条 · 义务](行为规范002.lean#L768) · [第 15 条 · 义务](行为规范002.lean#L772) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L1132) · [第 17 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L135) · [第 18 条 · 条件义务](条文补录402.lean#L1302) · [19](河北省行政许可条例.lean#L33) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L1013) · [第 21 条 · 义务](行为规范002.lean#L776) · [第 22 条 · 义务](行为规范002.lean#L780) · [第 23 条 · 分句条件义务](条文补录602.lean#L1145) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L1146) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L470) · [第 26 条 · 义务](行为规范002.lean#L784) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L893) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L907) · [第 29 条 · 刑事责任分支](条文补录1002.lean#L273) · [第 30 条 · 刑事责任分支](条文补录1002.lean#L286) · [第 31 条 · 机关承办候选逐项核对](条文补录6601.lean#L170) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L186) · [第 33 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L144) · [第 34 条 · 何时开始施行](条文补录14203.lean#L432) |
| [河北省计量监督管理条例](原文/河北省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1632) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L446) · [第 3 条 · 直接负责事项](条文补录801.lean#L1466) · [第 4 条 · 义务](行为规范009.lean#L572) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L627) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L923) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L431) · [第 11 条 · 主语或事项与履行记录](条文补录14810.lean#L84) · [第 12 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L249) · [第 13 条 · 按项核对明列禁止](条文补录9301.lean#L692) · [第 14 条 · 禁止行为](条文补录003.lean#L2447) · [第 15 条 · 全部条件](条文补录003.lean#L2467) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L786) · [第 17 条 · 期限余量](数值规则.lean#L1788) · [第 18 条 · 阶段义务](条文补录501.lean#L1497) · [第 19 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L266) · [第 20 条 · 分句条件义务](条文补录602.lean#L1158) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [第 23 条 · 主语或事项与履行记录](条文补录14810.lean#L102) · [第 24 条 · 并列行为核对](条文补录2301.lean#L1076) · [25](河北省计量监督管理条例.lean#L11) · [第 26 条 · 义务和禁令分句分别核对](条文补录10301.lean#L284) · [第 27 条 · 同句分段核对义务与义务](条文补录13001.lean#L120) · [第 28 条 · 义务限定核对·依据或标准](条文补录10001.lean#L243) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L659) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 31 条 · 义务](行为规范009.lean#L576) · [第 32 条 · 义务](行为规范009.lean#L580) · [33](河北省计量监督管理条例.lean#L37) · [第 34 条 · 适用语境与行使权利](条文补录13801.lean#L793) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L1703) · [第 36 条 · 日数余量](条文补录003.lean#L2484) · [第 37 条 · 阶段禁止](条文补录501.lean#L1510) · [第 38 条 · 罚款区间](条文补录003.lean#L2497) · [第 39 条 · 罚款区间](条文补录003.lean#L2510) · [第 40 条 · 罚款区间](条文补录003.lean#L2528) · [第 41 条 · 罚款区间](条文补录003.lean#L2543) · [第 42 条 · 倍数罚款](条文补录102.lean#L249) · [第 43 条 · 罚款区间](条文补录003.lean#L2559) · [第 44 条 · 另有规定转致核对](条文补录3301.lean#L348) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L299) · [第 46 条 · 条件许可行为](条文补录901.lean#L1637) · [第 47 条 · 履职行为行政处分核对](条文补录3401.lean#L376) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L312) · [第 49 条 · 何时开始施行](条文补录14203.lean#L446) |
| [河北省退役军人保障条例](原文/河北省退役军人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1) | 76 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L191) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L26) · [第 4 条 · 各级职责](条文补录702.lean#L1509) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L1522) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 7 条 · 义务](行为规范009.lean#L587) · [第 8 条 · 所引规范类别与依据范围](条文补录31701.lean#L159) · [第 9 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L563) · [第 10 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 13 条 · 义务](行为规范009.lean#L591) · [第 14 条 · 义务](行为规范009.lean#L595) · [15](河北省退役军人保障条例.lean#L11) · [第 16 条 · 义务](行为规范009.lean#L599) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L657) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L672) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L702) · [第 21 条 · 义务](行为规范009.lean#L603) · [第 22 条 · 条件义务](条文补录402.lean#L1315) · [第 23 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L156) · [第 24 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L250) · [第 26 条 · 义务](行为规范009.lean#L607) · [第 27 条 · 义务](行为规范009.lean#L611) · [第 28 条 · 义务](行为规范009.lean#L615) · [第 29 条 · 义务](行为规范009.lean#L619) · [第 30 条 · 县级以上职责](条文补录702.lean#L1535) · [第 31 条 · 义务](行为规范009.lean#L623) · [第 32 条 · 县级以上职责](条文补录702.lean#L1548) · [第 33 条 · 县级以上职责](条文补录702.lean#L1561) · [第 34 条 · 县级以上职责](条文补录702.lean#L1574) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L582) · [第 36 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L760) · [第 37 条 · 义务](行为规范009.lean#L627) · [第 38 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L708) · [第 39 条 · 前件合读与选择办理](条文补录15302.lean#L623) · [40](河北省退役军人保障条例.lean#L28) · [第 41 条 · 阶段义务](条文补录501.lean#L1523) · [第 42 条 · 义务](行为规范009.lean#L631) · [第 43 条 · 可选组织及规划](条文补录3101.lean#L1160) · [第 44 条 · 条件许可行为](条文补录901.lean#L1650) · [第 45 条 · 义务](行为规范009.lean#L635) · [第 46 条 · 义务](行为规范009.lean#L639) · [第 47 条 · 并列义务](条文补录402.lean#L1328) · [第 48 条 · 义务](行为规范009.lean#L643) · [第 49 条 · 义务](行为规范009.lean#L647) · [第 50 条 · 制定编制主体](条文补录2201.lean#L1130) · [第 51 条 · 义务](行为规范009.lean#L651) · [第 52 条 · 义务](行为规范009.lean#L655) · [第 53 条 · 分句条件义务](条文补录602.lean#L1171) · [第 54 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L77) · [第 55 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L285) · [第 56 条 · 义务](行为规范009.lean#L659) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L1026) · [第 58 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L413) · [第 59 条 · 义务](行为规范009.lean#L663) · [第 60 条 · 义务](行为规范009.lean#L667) · [第 61 条 · 义务](行为规范009.lean#L671) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 63 条 · 义务](行为规范009.lean#L675) · [第 64 条 · 加强工作力度核对](条文补录2801.lean#L988) · [第 65 条 · 义务](行为规范009.lean#L679) · [第 66 条 · 义务](行为规范009.lean#L683) · [第 67 条 · 义务](行为规范009.lean#L687) · [第 68 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L308) · [第 69 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1014) · [第 70 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L731) · [第 71 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 72 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L749) · [第 73 条 · 刑事责任分支](条文补录1002.lean#L325) · [第 74 条 · 条件许可行为](条文补录901.lean#L1663) · [第 75 条 · 本法规的直接适用与参照](条文补录32603.lean#L8) · [第 76 条 · 何时开始施行](条文补录003.lean#L2572) |
| [河北省道路运输条例](原文/河北省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125) | 71 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1650) · [第 2 条 · 地域和事项](条文补录302.lean#L1117) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1365) · [第 4 条 · 义务](行为规范009.lean#L694) · [第 5 条 · 直接负责事项](条文补录801.lean#L1481) · [第 6 条 · 规定要求核对](条文补录1401.lean#L1378) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 9 条 · 义务](行为规范009.lean#L698) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 11 条 · 条件义务](条文补录402.lean#L1341) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L625) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L85) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L936) · [第 15 条 · 数量上限](条文补录102.lean#L263) · [第 16 条 · 分项禁止](条文补录302.lean#L1134) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L896) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1716) · [第 20 条 · 条件义务](条文补录402.lean#L1354) · [21](河北省道路运输条例.lean#L11) · [第 22 条 · 义务](行为规范009.lean#L702) · [第 23 条 · 条件义务](条文补录402.lean#L1367) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 25 条 · 两类旅游客运的分别管理](条文补录29301.lean#L25) · [第 26 条 · 禁止行为](条文补录004.lean#L14) · [第 27 条 · 数量上限](条文补录102.lean#L274) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L233) · [30](河北省道路运输条例.lean#L27) · [第 31 条 · 禁止行为](条文补录004.lean#L30) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 33 条 · 义务](行为规范009.lean#L706) · [第 34 条 · 义务](行为规范009.lean#L710) · [第 35 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L501) · [第 36 条 · 县级以上职责](条文补录702.lean#L1587) · [第 37 条 · 阶段义务](条文补录501.lean#L1536) · [第 38 条 · 义务](行为规范009.lean#L714) · [第 39 条 · 文书及材料核对](条文补录3001.lean#L207) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 41 条 · 公示公开要求](条文补录2401.lean#L440) · [第 42 条 · 禁止行为](条文补录004.lean#L47) · [第 43 条 · 全部条件](条文补录004.lean#L65) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 45 条 · 义务](行为规范009.lean#L718) · [第 46 条 · 阶段义务](条文补录501.lean#L1549) · [第 47 条 · 义务](行为规范009.lean#L722) · [第 48 条 · 统筹职责核对](条文补录2801.lean#L1001) · [第 49 条 · 义务](行为规范009.lean#L726) · [第 50 条 · 义务](行为规范009.lean#L730) · [第 51 条 · 义务](行为规范009.lean#L734) · [第 52 条 · 义务](行为规范009.lean#L738) · [第 53 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 54 条 · 义务](行为规范009.lean#L742) · [第 55 条 · 分句条件义务](条文补录602.lean#L1184) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L390) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L767) · [第 58 条 · 罚款区间](条文补录004.lean#L82) · [第 59 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L785) · [第 60 条 · 罚款区间](条文补录004.lean#L95) · [第 61 条 · 罚款区间](条文补录004.lean#L108) · [第 62 条 · 罚款区间](条文补录004.lean#L124) · [第 63 条 · 罚款区间](条文补录004.lean#L137) · [第 64 条 · 罚款区间](条文补录004.lean#L150) · [第 65 条 · 罚款区间](条文补录004.lean#L163) · [第 66 条 · 刑事责任分支](条文补录1002.lean#L338) · [第 67 条 · 任一情形](条文补录004.lean#L176) · [第 68 条 · 罚款区间](条文补录004.lean#L192) · [第 69 条 · 罚款区间](数值规则.lean#L1801) · [第 70 条 · 本法规术语与完整定义的双向比对](条文补录15003.lean#L12) · [第 71 条 · 何时开始施行](条文补录14203.lean#L463) |
| [河北省邮政条例](原文/河北省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7) | 59 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1668) · [第 2 条 · 地域和事项](条文补录302.lean#L1155) · [第 3 条 · 县级以上职责](条文补录702.lean#L1600) · [第 4 条 · 义务](行为规范009.lean#L749) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1104) · [第 6 条 · 义务](行为规范009.lean#L753) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L1729) · [第 9 条 · 义务](行为规范009.lean#L757) · [第 10 条 · 义务](行为规范009.lean#L761) · [第 11 条 · 义务](行为规范009.lean#L765) · [第 12 条 · 条件义务](条文补录402.lean#L1380) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1742) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L446) · [第 15 条 · 禁止](行为规范009.lean#L769) · [第 16 条 · 并列义务](条文补录402.lean#L1393) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 18 条 · 日数余量](条文补录004.lean#L205) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L1196) · [第 20 条 · 义务限定核对·依据或标准](条文补录10001.lean#L264) · [第 21 条 · 可选办理方式](条文补录3101.lean#L1174) · [第 22 条 · 义务](行为规范009.lean#L773) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 24 条 · 分项禁止](条文补录302.lean#L1171) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 26 条 · 须事先办理手续](条文补录1301.lean#L1755) · [第 27 条 · 条件义务](条文补录402.lean#L1406) · [28](河北省邮政条例.lean#L11) · [第 29 条 · 提前量](条文补录102.lean#L287) · [第 30 条 · 标准规范核对](条文补录1401.lean#L1391) · [第 31 条 · 签署事项核对](条文补录3001.lean#L220) · [第 32 条 · 分项禁止](条文补录302.lean#L1194) · [第 33 条 · 义务](行为规范009.lean#L777) · [第 34 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 35 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L164) · [第 36 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L725) · [第 37 条 · 规定要求核对](条文补录1401.lean#L1404) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L1160) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 40 条 · 义务](行为规范009.lean#L781) · [第 41 条 · 分项禁止](条文补录302.lean#L1214) · [第 42 条 · 条件义务](条文补录402.lean#L1419) · [第 43 条 · 义务](行为规范009.lean#L785) · [第 44 条 · 数量下限](条文补录102.lean#L299) · [第 45 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 46 条 · 报告报送要求](条文补录2401.lean#L453) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L1174) · [第 48 条 · 期限余量](数值规则.lean#L1814) · [第 49 条 · 义务](行为规范009.lean#L789) · [第 50 条 · 义务](行为规范009.lean#L793) · [第 51 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 52 条 · 列举行为处分核对](条文补录3401.lean#L404) · [第 53 条 · 罚款区间](条文补录004.lean#L220) · [第 54 条 · 罚款区间](条文补录004.lean#L233) · [第 55 条 · 罚款区间](条文补录004.lean#L246) · [第 56 条 · 罚款区间](条文补录004.lean#L259) · [第 57 条 · 限期指令核对](条文补录2601.lean#L376) · [58](河北省邮政条例.lean#L27) · [第 59 条 · 何时开始施行](条文补录14203.lean#L477) |
| [河北省重点建设项目稽察条例](原文/河北省重点建设项目稽察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1686) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 4 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L206) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1768) · [第 7 条 · 全部条件](条文补录004.lean#L273) · [第 8 条 · 分项义务](条文补录302.lean#L1235) · [9](河北省重点建设项目稽察条例.lean#L11) · [第 10 条 · 清单许可适用](条文补录2001.lean#L685) · [第 11 条 · 分项义务](条文补录302.lean#L1257) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1781) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L1188) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 15 条 · 并列行为核对](条文补录2301.lean#L1090) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L1014) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L677) · [第 18 条 · 期限余量](数值规则.lean#L1828) · [第 19 条 · 义务](行为规范009.lean#L800) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L921) · [第 21 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1031) · [第 23 条 · 权利行使对象核对](条文补录2901.lean#L180) · [24](河北省重点建设项目稽察条例.lean#L34) · [第 25 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L529) · [第 27 条 · 可选行为逐份记录核对](条文补录9101.lean#L588) · [第 28 条 · 何时开始施行](条文补录14203.lean#L491) |
| [河北省错案和执法过错责任追究条例](原文/河北省错案和执法过错责任追究条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L281) · [第 2 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 3 条 · 所引规范类别与依据范围](条文补录31701.lean#L174) · [第 4 条 · 原则适用核对](条文补录3801.lean#L460) · [第 5 条 · 并列四项任务](条文补录1101.lean#L1326) · [第 6 条 · 任一情形](条文补录004.lean#L289) · [第 7 条 · 任一情形](条文补录004.lean#L312) · [第 8 条 · 任一情形](条文补录004.lean#L335) · [第 9 条 · 任一情形](条文补录004.lean#L359) · [第 10 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L803) · [第 11 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L821) · [第 12 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L83) · [第 13 条 · 完整前件与指定办理分支](条文补录13201.lean#L181) · [第 14 条 · 用人失职责任的并行追究](条文补录38608.lean#L7) · [第 15 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L839) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L440) · [第 17 条 · 责任承担和处理环节的核对](条文补录32302.lean#L56) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L857) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L732) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 21 条 · 分句条件义务](条文补录602.lean#L1197) · [第 22 条 · 任一情形](条文补录004.lean#L380) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L215) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [25](河北省错案和执法过错责任追究条例.lean#L11) · [第 26 条 · 期限余量](数值规则.lean#L1842) · [第 27 条 · 及时办理](条文补录1202.lean#L429) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L1117) · [29](河北省错案和执法过错责任追究条例.lean#L26) · [第 30 条 · 授权范围和办理记录](条文补录15001.lean#L12) · [第 31 条 · 主体权利行使](条文补录901.lean#L1676) · [第 32 条 · 适用语境与选择办理](条文补录14601.lean#L11) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [第 34 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 35 条 · 何时开始施行](条文补录14203.lean#L505) |
| [河北省长城保护条例](原文/河北省长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7) | 66 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1704) · [第 2 条 · 地域和事项](条文补录302.lean#L1276) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L75) · [第 5 条 · 义务](行为规范009.lean#L807) · [第 6 条 · 义务](行为规范009.lean#L811) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 8 条 · 明文义务的履行记录](条文补录19201.lean#L113) · [第 9 条 · 并列义务](条文补录402.lean#L1432) · [第 10 条 · 义务](行为规范009.lean#L815) · [第 11 条 · 义务](行为规范009.lean#L819) · [12](河北省长城保护条例.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L1104) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 15 条 · 登记备案要求](条文补录2401.lean#L466) · [第 16 条 · 义务](行为规范009.lean#L823) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 18 条 · 义务](行为规范009.lean#L827) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L1202) · [20](河北省长城保护条例.lean#L30) · [第 21 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L101) · [第 22 条 · 义务](行为规范009.lean#L831) · [第 23 条 · 条件下的义务与禁止](条文补录602.lean#L1210) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L695) · [第 25 条 · 义务](行为规范009.lean#L835) · [第 26 条 · 义务](行为规范009.lean#L839) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L348) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1794) · [第 30 条 · 条件义务](条文补录402.lean#L1445) · [第 31 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L74) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L519) · [第 33 条 · 义务](行为规范009.lean#L843) · [第 34 条 · 并列义务](条文补录402.lean#L1458) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L909) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L804) · [第 37 条 · 规划方案核对](条文补录1401.lean#L1417) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1807) · [第 39 条 · 办理程度核对](条文补录2501.lean#L949) · [第 40 条 · 义务](行为规范009.lean#L847) · [第 41 条 · 义务](行为规范009.lean#L851) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 45 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 46 条 · 义务](行为规范009.lean#L855) · [第 47 条 · 义务](行为规范009.lean#L859) · [第 48 条 · 立即办理](条文补录1202.lean#L442) · [第 49 条 · 主体许可行为](条文补录901.lean#L1689) · [第 50 条 · 义务](行为规范009.lean#L863) · [第 51 条 · 阶段义务](条文补录501.lean#L1562) · [第 52 条 · 义务](行为规范009.lean#L867) · [第 53 条 · 义务](行为规范009.lean#L871) · [第 54 条 · 义务](行为规范009.lean#L875) · [第 55 条 · 条件许可行为](条文补录901.lean#L1702) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L935) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L949) · [第 58 条 · 罚款区间](数值规则.lean#L1857) · [第 59 条 · 任一情形](条文补录004.lean#L396) · [第 60 条 · 罚款区间](条文补录004.lean#L413) · [第 61 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L857) · [第 62 条 · 罚款区间](条文补录004.lean#L431) · [第 63 条 · 处理依据转引核对](条文补录13701.lean#L875) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1048) · [第 65 条 · 法律行政法规转致](条文补录1002.lean#L351) · [第 66 条 · 何时开始施行](条文补录004.lean#L445) |
| [河北省防汛避险人员转移条例](原文/河北省防汛避险人员转移条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511) | 36 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L209) · [第 2 条 · 地域和事项](条文补录302.lean#L1294) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 4 条 · 阶段义务](条文补录501.lean#L1575) · [第 5 条 · 县级以上职责](条文补录702.lean#L1613) · [第 6 条 · 义务](行为规范002.lean#L791) · [第 7 条 · 村居委员会职责](条文补录702.lean#L1626) · [第 8 条 · 义务与禁止](条文补录602.lean#L1223) · [第 9 条 · 义务](行为规范002.lean#L795) · [第 10 条 · 阶段义务](条文补录501.lean#L1588) · [第 11 条 · 参加职责核对](条文补录2801.lean#L1027) · [第 12 条 · 义务](行为规范002.lean#L799) · [第 13 条 · 并列四项任务](条文补录1101.lean#L1352) · [第 14 条 · 周期办理](条文补录1202.lean#L455) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 16 条 · 义务](行为规范002.lean#L803) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 19 条 · 分句条件义务](条文补录602.lean#L1236) · [第 20 条 · 及时办理](条文补录1202.lean#L468) · [第 21 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 22 条 · 义务](行为规范002.lean#L807) · [第 23 条 · 办理程度核对](条文补录2501.lean#L962) · [第 24 条 · 条件下的两项义务](条文补录602.lean#L1249) · [第 25 条 · 条件义务](条文补录402.lean#L1471) · [第 26 条 · 各级职责](条文补录702.lean#L1639) · [第 27 条 · 义务](行为规范002.lean#L811) · [第 28 条 · 及时办理](条文补录1202.lean#L481) · [第 29 条 · 乡镇和街道职责](条文补录702.lean#L1652) · [第 30 条 · 条件义务](条文补录402.lean#L1484) · [31](河北省防汛避险人员转移条例.lean#L11) · [32](河北省防汛避险人员转移条例.lean#L30) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L364) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L377) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L543) · [第 36 条 · 何时开始施行](条文补录14203.lean#L522) |
| [河北省防震减灾条例](原文/河北省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179) | 54 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L199) · [第 2 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L537) · [第 3 条 · 义务](行为规范009.lean#L882) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 5 条 · 义务](行为规范009.lean#L886) · [第 6 条 · 义务](行为规范009.lean#L890) · [第 7 条 · 义务](行为规范009.lean#L894) · [第 8 条 · 义务](行为规范009.lean#L898) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 11 条 · 条件义务](条文补录402.lean#L1497) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 13 条 · 条件下的两项义务](条文补录602.lean#L1262) · [第 14 条 · 两项禁止](条文补录602.lean#L1275) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1288) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 17 条 · 立即办理](条文补录1202.lean#L494) · [18](河北省防震减灾条例.lean#L11) · [第 19 条 · 禁止](行为规范009.lean#L902) · [第 20 条 · 义务](行为规范009.lean#L906) · [第 21 条 · 义务](行为规范009.lean#L910) · [第 22 条 · 直接负责事项](条文补录801.lean#L1496) · [第 23 条 · 分项义务](条文补录302.lean#L1310) · [第 24 条 · 义务](行为规范009.lean#L914) · [第 25 条 · 义务](行为规范009.lean#L918) · [第 26 条 · 义务](行为规范009.lean#L922) · [第 27 条 · 普遍禁止](条文补录702.lean#L1665) · [第 28 条 · 义务](行为规范009.lean#L926) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 30 条 · 义务](行为规范009.lean#L930) · [第 31 条 · 义务](行为规范009.lean#L934) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 33 条 · 单独分句中的选择办理](条文补录16401.lean#L713) · [第 34 条 · 事后履责分支核对](条文补录3701.lean#L1188) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L1301) · [第 36 条 · 向特定机关报告或申请](条文补录29201.lean#L188) · [第 37 条 · 并列行为核对](条文补录2301.lean#L1118) · [第 38 条 · 义务](行为规范009.lean#L938) · [第 39 条 · 义务](行为规范009.lean#L942) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [41](河北省防震减灾条例.lean#L28) · [第 42 条 · 并列行为核对](条文补录2301.lean#L1132) · [第 43 条 · 义务](行为规范009.lean#L946) · [第 44 条 · 义务](行为规范009.lean#L950) · [第 45 条 · 义务](行为规范009.lean#L954) · [第 46 条 · 县级以上职责](条文补录702.lean#L1678) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L1143) · [第 48 条 · 义务](行为规范009.lean#L958) · [第 49 条 · 义务](行为规范009.lean#L962) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L963) · [第 51 条 · 罚款区间](条文补录004.lean#L458) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L875) · [第 53 条 · 罚款区间](数值规则.lean#L1874) · [第 54 条 · 何时开始施行](条文补录14203.lean#L539) |
| [河北省非煤矿山综合治理条例](原文/河北省非煤矿山综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1722) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L312) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 4 条 · 义务](行为规范009.lean#L969) · [第 5 条 · 直接负责事项](条文补录801.lean#L1511) · [第 6 条 · 义务](行为规范009.lean#L973) · [第 7 条 · 义务](行为规范009.lean#L977) · [第 8 条 · 义务](行为规范009.lean#L981) · [第 9 条 · 义务](行为规范009.lean#L985) · [第 10 条 · 义务](行为规范009.lean#L989) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 12 条 · 分句条件禁止](条文补录602.lean#L1314) · [第 13 条 · 并列义务](条文补录402.lean#L1510) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L640) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L822) · [第 16 条 · 义务](行为规范009.lean#L993) · [第 17 条 · 并列义务](条文补录402.lean#L1523) · [第 18 条 · 分句条件禁止](条文补录602.lean#L1327) · [第 19 条 · 义务](行为规范009.lean#L997) · [20](河北省非煤矿山综合治理条例.lean#L11) · [第 21 条 · 条件禁止](条文补录402.lean#L1536) · [第 22 条 · 义务](行为规范009.lean#L1001) · [第 23 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 24 条 · 义务](行为规范009.lean#L1005) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1820) · [第 26 条 · 禁止行为](条文补录004.lean#L475) · [第 27 条 · 首项核对办理要求](条文补录17501.lean#L222) · [第 28 条 · 义务](行为规范009.lean#L1009) · [第 29 条 · 义务](行为规范009.lean#L1013) · [第 30 条 · 义务](行为规范009.lean#L1017) · [第 31 条 · 义务](行为规范009.lean#L1021) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 34 条 · 义务](行为规范009.lean#L1025) · [第 35 条 · 义务](行为规范009.lean#L1029) · [36](河北省非煤矿山综合治理条例.lean#L34) · [第 37 条 · 条件义务](条文补录402.lean#L1549) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L1202) · [第 39 条 · 义务](行为规范009.lean#L1033) · [第 40 条 · 义务](行为规范009.lean#L1037) · [第 41 条 · 义务](行为规范009.lean#L1041) · [第 42 条 · 义务](行为规范009.lean#L1045) · [第 43 条 · 义务](行为规范009.lean#L1049) · [第 44 条 · 义务](行为规范009.lean#L1053) · [第 45 条 · 并列义务](条文补录402.lean#L1562) · [第 46 条 · 履职行为处分核对](条文补录3401.lean#L418) · [第 47 条 · 罚款上限](条文补录102.lean#L316) · [第 48 条 · 罚款区间](数值规则.lean#L1887) · [第 49 条 · 罚款上限](条文补录102.lean#L329) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L986) · [第 51 条 · 罚款区间](条文补录004.lean#L494) · [第 52 条 · 罚款区间](条文补录004.lean#L510) · [第 53 条 · 罚款区间](条文补录004.lean#L523) · [第 54 条 · 倍数罚款](条文补录102.lean#L340) · [第 55 条 · 责任转致核对](条文补录3301.lean#L362) · [第 56 条 · 何时开始施行](条文补录14203.lean#L553) |
| [河北省非物质文化遗产条例](原文/河北省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1740) · [第 2 条 · 地域和事项](条文补录302.lean#L1329) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L131) · [第 5 条 · 义务](行为规范010.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L1526) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L747) · [第 8 条 · 义务](行为规范010.lean#L16) · [第 9 条 · 并列义务](条文补录402.lean#L1575) · [第 10 条 · 条件许可行为](条文补录901.lean#L1715) · [第 11 条 · 义务](行为规范010.lean#L20) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L1039) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L1216) · [第 14 条 · 数量下限](条文补录102.lean#L355) · [第 15 条 · 期限余量](数值规则.lean#L1900) · [第 16 条 · 可选行为记录](条文补录9901.lean#L430) · [第 17 条 · 义务](行为规范010.lean#L24) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L364) · [第 20 条 · 分项义务](条文补录302.lean#L1345) · [第 21 条 · 义务](行为规范010.lean#L28) · [第 22 条 · 义务](行为规范010.lean#L32) · [第 23 条 · 义务](行为规范010.lean#L36) · [第 24 条 · 县级以上职责](条文补录702.lean#L1691) · [第 25 条 · 义务](行为规范010.lean#L40) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 27 条 · 义务](行为规范010.lean#L44) · [第 28 条 · 义务](行为规范010.lean#L48) · [第 29 条 · 义务](行为规范010.lean#L52) · [第 30 条 · 会同分工核对](条文补录4401.lean#L108) · [第 31 条 · 公示公开要求](条文补录2401.lean#L479) · [第 32 条 · 清单义务适用](条文补录2001.lean#L699) · [第 33 条 · 分项义务](条文补录302.lean#L1365) · [第 34 条 · 直接禁止行为](条文补录1302.lean#L13) · [第 35 条 · 并列行为核对](条文补录2301.lean#L1146) · [第 36 条 · 义务](行为规范010.lean#L56) · [第 37 条 · 县级以上职责](条文补录702.lean#L1704) · [38](河北省非物质文化遗产条例.lean#L11) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L432) · [40](河北省非物质文化遗产条例.lean#L35) · [第 41 条 · 何时开始施行](条文补录14203.lean#L567) |
| [河北省预算审查监督条例](原文/河北省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L389) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L474) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L280) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L298) · [第 6 条 · 义务](行为规范010.lean#L63) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1169) · [第 8 条 · 义务](行为规范010.lean#L67) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L461) · [11](河北省预算审查监督条例.lean#L11) · [第 12 条 · 期限余量](数值规则.lean#L1913) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L487) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L504) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L521) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L538) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L555) · [第 19 条 · 分项义务](条文补录302.lean#L1385) · [第 20 条 · 通过字限定与同案行为核对](条文补录8101.lean#L476) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L1052) · [第 22 条 · 分项义务](条文补录302.lean#L1405) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L572) · [第 24 条 · 义务](行为规范010.lean#L71) · [第 25 条 · 许可条件与依据](条文补录2101.lean#L1065) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L1216) · [第 27 条 · 义务](行为规范010.lean#L75) · [28](河北省预算审查监督条例.lean#L43) · [第 29 条 · 按项核对列明范围](条文补录9301.lean#L709) · [第 30 条 · 义务](行为规范010.lean#L79) · [第 31 条 · 分项义务](条文补录302.lean#L1426) · [第 32 条 · 列举前两项归类核对](条文补录6101.lean#L589) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L655) · [第 34 条 · 义务](行为规范010.lean#L83) · [第 35 条 · 分项义务](条文补录302.lean#L1446) · [第 36 条 · 列举前两项归类核对](条文补录6101.lean#L606) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L794) · [第 38 条 · 义务](行为规范010.lean#L87) · [第 39 条 · 义务](行为规范010.lean#L91) · [第 40 条 · 义务](行为规范010.lean#L95) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L1340) · [第 42 条 · 义务](行为规范010.lean#L99) · [第 43 条 · 条件下的两项义务](条文补录602.lean#L1353) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L726) · [第 45 条 · 按项核对办理要求](条文补录9301.lean#L743) · [第 46 条 · 条件许可行为](条文补录901.lean#L1728) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L1002) · [第 48 条 · 义务](行为规范010.lean#L103) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L977) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L390) · [第 51 条 · 法律法规转致](条文补录1002.lean#L403) · [第 52 条 · 参照执行与事项核对](条文补录8501.lean#L557) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 54 条 · 何时开始施行](条文补录004.lean#L537) |
| [河北省预防未成年人犯罪条例](原文/河北省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4) | 64 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L299) · [第 2 条 · 地域和事项](条文补录302.lean#L1464) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L670) · [第 4 条 · 两项禁止](条文补录602.lean#L1366) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L811) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L1182) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 10 条 · 县级以上职责](条文补录702.lean#L1717) · [第 11 条 · 立即办理](条文补录1202.lean#L507) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L805) · [第 14 条 · 义务](行为规范010.lean#L110) · [第 15 条 · 义务](行为规范010.lean#L114) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L491) · [第 18 条 · 条件义务](条文补录402.lean#L1588) · [第 19 条 · 任一情形](条文补录004.lean#L550) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 21 条 · 义务](行为规范010.lean#L118) · [第 22 条 · 义务](行为规范010.lean#L122) · [第 23 条 · 及时办理](条文补录1202.lean#L520) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L818) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L1650) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L243) · [第 27 条 · 条件许可行为](条文补录901.lean#L1741) · [第 28 条 · 分句条件义务](条文补录602.lean#L1379) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L1040) · [第 30 条 · 分句条件义务](条文补录602.lean#L1392) · [第 31 条 · 分句条件义务](条文补录602.lean#L1405) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L975) · [第 33 条 · 分句条件义务](条文补录602.lean#L1418) · [第 34 条 · 周期办理](条文补录1202.lean#L533) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L674) · [第 36 条 · 条件义务](条文补录402.lean#L1601) · [第 37 条 · 条件义务](条文补录402.lean#L1614) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L264) · [第 39 条 · 立即办理](条文补录1202.lean#L546) · [第 40 条 · 义务与禁止](条文补录602.lean#L1431) · [第 41 条 · 任一情形](条文补录004.lean#L570) · [第 42 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L742) · [第 43 条 · 义务](行为规范010.lean#L126) · [第 44 条 · 义务](行为规范010.lean#L130) · [第 45 条 · 义务](行为规范010.lean#L134) · [第 46 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 47 条 · 义务](行为规范010.lean#L138) · [第 48 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L63) · [49](河北省预防未成年人犯罪条例.lean#L11) · [第 50 条 · 分句条件义务](条文补录602.lean#L1444) · [第 51 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 52 条 · 适用语境与选择办理](条文补录13801.lean#L810) · [第 53 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 54 条 · 义务](行为规范010.lean#L142) · [第 55 条 · 任一情形](条文补录004.lean#L588) · [56](河北省预防未成年人犯罪条例.lean#L27) · [第 57 条 · 完整引文语境下的选择办理](条文补录17801.lean#L353) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L446) · [第 59 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L893) · [第 60 条 · 责令事项及前提核对](条文补录13701.lean#L893) · [第 61 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L283) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L911) · [第 63 条 · 责任转致核对](条文补录3301.lean#L376) · [第 64 条 · 何时开始施行](条文补录004.lean#L607) |
| [河北省风景名胜区条例](原文/河北省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L407) · [第 2 条 · 地域和事项](条文补录302.lean#L1480) · [第 3 条 · 义务](行为规范010.lean#L149) · [第 4 条 · 县级以上职责](条文补录702.lean#L1730) · [第 5 条 · 义务](行为规范010.lean#L153) · [第 6 条 · 义务](行为规范010.lean#L157) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1212) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 9 条 · 及时办理](条文补录1202.lean#L559) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L1018) · [第 11 条 · 规划方案核对](条文补录1401.lean#L1430) · [12](河北省风景名胜区条例.lean#L11) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1443) · [第 15 条 · 规划方案核对](条文补录1401.lean#L1456) · [第 16 条 · 义务](行为规范010.lean#L161) · [第 17 条 · 义务](行为规范010.lean#L165) · [第 18 条 · 义务](行为规范010.lean#L169) · [第 19 条 · 前件合读与禁止行为](条文补录15302.lean#L767) · [第 20 条 · 分句条件义务](条文补录602.lean#L1457) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L844) · [第 22 条 · 明示途径核对](条文补录2701.lean#L922) · [第 23 条 · 义务](行为规范010.lean#L173) · [第 24 条 · 阶段禁止](条文补录501.lean#L1601) · [第 25 条 · 决定审批主体](条文补录2201.lean#L1143) · [第 26 条 · 协调关系核对](条文补录2701.lean#L935) · [第 27 条 · 义务](行为规范010.lean#L177) · [第 28 条 · 义务](行为规范010.lean#L181) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L988) · [第 30 条 · 义务](行为规范010.lean#L185) · [第 31 条 · 直接禁止行为](条文补录1302.lean#L26) · [第 32 条 · 单独分句中的禁止行为](条文补录16401.lean#L731) · [第 33 条 · 规定要求核对](条文补录1401.lean#L1469) · [第 34 条 · 列举行为处分核对](条文补录3401.lean#L460) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L991) · [第 36 条 · 罚款区间](数值规则.lean#L1927) · [第 37 条 · 罚款区间](条文补录004.lean#L620) · [第 38 条 · 罚款区间](条文补录004.lean#L637) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L911) · [第 40 条 · 罚款区间](条文补录004.lean#L651) · [41](河北省风景名胜区条例.lean#L39) · [第 42 条 · 何时开始施行](条文补录14203.lean#L581) |
| [河北省食品小作坊小餐饮小摊点管理条例](原文/河北省食品小作坊小餐饮小摊点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2) | 66 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L1758) · [第 2 条 · 地域和事项](条文补录302.lean#L1496) · [第 3 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L1743) · [第 5 条 · 直接负责事项](条文补录801.lean#L1541) · [第 6 条 · 并列四项任务](条文补录1101.lean#L1430) · [第 7 条 · 义务](行为规范010.lean#L192) · [第 8 条 · 主体许可行为](条文补录901.lean#L1754) · [第 9 条 · 县级以上职责](条文补录702.lean#L1756) · [10](河北省食品小作坊小餐饮小摊点管理条例.lean#L11) · [第 11 条 · 义务](行为规范010.lean#L196) · [第 12 条 · 分项义务](条文补录302.lean#L1512) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 14 条 · 适用语境与履行义务](条文补录14601.lean#L45) · [第 15 条 · 普遍禁止](条文补录702.lean#L1769) · [第 16 条 · 条件义务](条文补录402.lean#L1627) · [第 17 条 · 公示公开要求](条文补录2401.lean#L492) · [第 18 条 · 数量下限](条文补录102.lean#L370) · [第 19 条 · 条件义务](条文补录402.lean#L1640) · [第 20 条 · 全部条件](条文补录004.lean#L666) · [第 21 条 · 清单义务适用](条文补录2001.lean#L713) · [第 22 条 · 阶段义务](条文补录501.lean#L1614) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L292) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1482) · [第 25 条 · 阶段义务](条文补录501.lean#L1627) · [第 26 条 · 全部条件](条文补录004.lean#L682) · [第 27 条 · 清单义务适用](条文补录2001.lean#L727) · [第 28 条 · 阶段义务](条文补录501.lean#L1640) · [第 29 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1228) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L840) · [第 31 条 · 分项义务](条文补录302.lean#L1537) · [第 32 条 · 乡镇和街道职责](条文补录702.lean#L1782) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L741) · [第 34 条 · 义务](行为规范010.lean#L200) · [第 35 条 · 义务](行为规范010.lean#L204) · [第 36 条 · 立即办理](条文补录1202.lean#L572) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L857) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 39 条 · 推动职责核对](条文补录2801.lean#L1053) · [第 40 条 · 分句条件义务](条文补录602.lean#L1470) · [第 41 条 · 义务](行为规范010.lean#L208) · [第 42 条 · 义务](行为规范010.lean#L212) · [第 43 条 · 义务](行为规范010.lean#L216) · [第 44 条 · 义务](行为规范010.lean#L220) · [第 45 条 · 义务](行为规范010.lean#L224) · [第 46 条 · 逐项可选行为核对](条文补录7901.lean#L103) · [第 47 条 · 立即办理](条文补录1202.lean#L585) · [第 48 条 · 两项禁止](条文补录602.lean#L1483) · [第 49 条 · 可选申请及提议](条文补录3101.lean#L1230) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L1005) · [第 51 条 · 罚款区间](条文补录004.lean#L700) · [第 52 条 · 罚款区间](条文补录004.lean#L715) · [第 53 条 · 罚款区间](条文补录004.lean#L728) · [第 54 条 · 罚款区间](条文补录004.lean#L741) · [第 55 条 · 罚款区间](条文补录004.lean#L755) · [第 56 条 · 罚款区间](条文补录004.lean#L769) · [第 57 条 · 罚款区间](条文补录004.lean#L782) · [第 58 条 · 罚款上限](条文补录102.lean#L383) · [第 59 条 · 罚款区间](条文补录004.lean#L797) · [第 60 条 · 罚款区间](条文补录004.lean#L811) · [第 61 条 · 罚款区间](数值规则.lean#L1940) · [第 62 条 · 罚款区间](条文补录004.lean#L824) · [63](河北省食品小作坊小餐饮小摊点管理条例.lean#L32) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L1034) · [第 65 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L929) · [第 66 条 · 何时开始施行](条文补录004.lean#L837) |
| [河北省食盐加碘消除碘缺乏危害监督管理条例](原文/河北省食盐加碘消除碘缺乏危害监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L425) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L221) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 4 条 · 机构职责及分工核对](条文补录14817.lean#L11) · [第 5 条 · 义务](行为规范002.lean#L818) · [第 6 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L252) · [第 7 条 · 事前手续条件分支](条文补录3501.lean#L69) · [第 8 条 · 标准规范核对](条文补录1401.lean#L1495) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L685) · [第 11 条 · 直接禁止行为](条文补录1302.lean#L39) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L138) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L858) · [第 14 条 · 周期办理](条文补录1202.lean#L598) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1496) · [第 16 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L74) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L1230) · [第 18 条 · 责令事项核对](条文补录2601.lean#L390) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L1050) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L1066) · [21](河北省食盐加碘消除碘缺乏危害监督管理条例.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1002.lean#L416) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L1082) · [24](河北省食盐加碘消除碘缺乏危害监督管理条例.lean#L36) · [第 25 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L179) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L1098) · [第 27 条 · 何时开始施行](条文补录14203.lean#L595) |
| [河北省餐饮服务从业人员佩戴口罩规定](原文/河北省餐饮服务从业人员佩戴口罩规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0) | 9 | [第 1 条 · 地域和事项](条文补录302.lean#L1555) · [2](河北省餐饮服务从业人员佩戴口罩规定.lean#L11) · [第 3 条 · 同句分段核对义务与义务](条文补录13001.lean#L138) · [第 4 条 · 并列行为核对](条文补录2301.lean#L1160) · [第 5 条 · 义务](行为规范010.lean#L231) · [第 6 条 · 条件权利行使](条文补录901.lean#L1767) · [第 7 条 · 罚款区间](数值规则.lean#L1953) · [8](河北省餐饮服务从业人员佩戴口罩规定.lean#L54) · [第 9 条 · 何时开始施行](条文补录14203.lean#L612) |
| [河北雄安新区条例](原文/河北雄安新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155) | 80 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L443) · [第 2 条 · 方针原则的适用记录](条文补录21101.lean#L449) · [第 3 条 · 义务](行为规范010.lean#L238) · [第 4 条 · 义务](行为规范010.lean#L242) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1234) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L762) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L285) · [第 8 条 · 义务](行为规范010.lean#L246) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [第 10 条 · 条件许可行为](条文补录901.lean#L1780) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L876) · [第 12 条 · 义务](行为规范010.lean#L250) · [第 13 条 · 并列义务](条文补录402.lean#L1653) · [第 14 条 · 义务](行为规范010.lean#L254) · [第 15 条 · 义务](行为规范010.lean#L258) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L1066) · [第 17 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 19 条 · 办理程度核对](条文补录2501.lean#L1001) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L1247) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L285) · [第 23 条 · 义务](行为规范010.lean#L262) · [第 24 条 · 推动职责核对](条文补录2801.lean#L1079) · [第 25 条 · 办理程度核对](条文补录2501.lean#L1014) · [第 26 条 · 办理程度核对](条文补录2501.lean#L1027) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L691) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 30 条 · 可选行为记录](条文补录9901.lean#L449) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L1040) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L895) · [第 33 条 · 推进职责核对](条文补录2801.lean#L1092) · [34](河北雄安新区条例.lean#L11) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1260) · [第 37 条 · 明列依据与可选行为核对](条文补录7401.lean#L566) · [第 38 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L89) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L913) · [40](河北雄安新区条例.lean#L27) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 42 条 · 支持职责核对](条文补录2801.lean#L1105) · [第 43 条 · 适用语境与履行义务](条文补录13801.lean#L827) · [第 44 条 · 首项明确行为的履行义务](条文补录18401.lean#L708) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L931) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L1260) · [第 47 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L41) · [第 48 条 · 适用语境与履行义务](条文补录13801.lean#L844) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L1118) · [第 50 条 · 适用语境与履行义务](条文补录13801.lean#L861) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1273) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L1299) · [第 54 条 · 并列行动分别核对](条文补录6001.lean#L700) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L949) · [第 56 条 · 义务限定核对·行为方式](条文补录10001.lean#L306) · [第 57 条 · 推进职责核对](条文补录2801.lean#L1131) · [第 58 条 · 并列依据核对](条文补录2301.lean#L1174) · [第 59 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 60 条 · 主语或事项与履行记录](条文补录10701.lean#L967) · [第 61 条 · 义务](行为规范010.lean#L266) · [第 62 条 · 直接禁止行为](条文补录1302.lean#L52) · [第 63 条 · 加强工作力度核对](条文补录2801.lean#L1144) · [第 64 条 · 义务](行为规范010.lean#L270) · [第 65 条 · 义务](行为规范010.lean#L274) · [第 66 条 · 遵照依据核对](条文补录2701.lean#L948) · [第 67 条 · 义务](行为规范010.lean#L278) · [第 68 条 · 加强工作力度核对](条文补录2801.lean#L1157) · [第 69 条 · 加强工作力度核对](条文补录2801.lean#L1170) · [第 70 条 · 义务限定核对·原则要求](条文补录10001.lean#L327) · [第 71 条 · 直接禁止行为](条文补录1302.lean#L65) · [第 72 条 · 加强工作力度核对](条文补录2801.lean#L1183) · [第 73 条 · 健全或完善事项](条文补录1601.lean#L1312) · [第 74 条 · 遵照依据核对](条文补录2701.lean#L961) · [第 75 条 · 加强工作力度核对](条文补录2801.lean#L1196) · [第 76 条 · 主语或事项与履行记录](条文补录10701.lean#L985) · [第 77 条 · 加强工作力度核对](条文补录2801.lean#L1209) · [第 78 条 · 并列两项任务](条文补录1101.lean#L1443) · [第 79 条 · 分句条件义务](条文补录602.lean#L1509) · [第 80 条 · 何时开始施行](条文补录004.lean#L850) |
| [河北雄安新区轨道快线运营安全条例](原文/河北雄安新区轨道快线运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L1776) · [第 2 条 · 地域和事项](条文补录302.lean#L1574) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 5 条 · 直接负责事项](条文补录801.lean#L1556) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1325) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L468) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 10 条 · 配合职责核对](条文补录2801.lean#L1222) · [第 11 条 · 制定编制主体](条文补录2201.lean#L1169) · [第 12 条 · 前件合读与选择办理](条文补录15302.lean#L839) · [13](河北雄安新区轨道快线运营安全条例.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L878) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L1131) · [第 17 条 · 禁止行为](条文补录004.lean#L863) · [第 18 条 · 义务](行为规范010.lean#L285) · [第 19 条 · 义务](行为规范010.lean#L289) · [第 20 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L96) · [21](河北雄安新区轨道快线运营安全条例.lean#L26) · [第 22 条 · 义务](行为规范010.lean#L293) · [第 23 条 · 条件义务](条文补录402.lean#L1666) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1508) · [第 25 条 · 义务](行为规范010.lean#L297) · [第 26 条 · 义务](行为规范010.lean#L301) · [第 27 条 · 首项核对明列禁止](条文补录17501.lean#L306) · [第 28 条 · 分项禁止](条文补录302.lean#L1590) · [第 29 条 · 义务](行为规范010.lean#L305) · [第 30 条 · 及时办理](条文补录1202.lean#L611) · [第 31 条 · 条件义务](条文补录402.lean#L1679) · [第 32 条 · 及时办理](条文补录1202.lean#L624) · [第 33 条 · 义务](行为规范010.lean#L309) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L474) · [第 35 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 36 条 · 罚款区间](条文补录004.lean#L881) · [第 37 条 · 罚款区间](条文补录004.lean#L901) · [第 38 条 · 罚款区间](数值规则.lean#L1968) · [第 39 条 · 罚款上限](条文补录102.lean#L394) · [第 40 条 · 罚款上限](条文补录102.lean#L407) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L429) · [第 42 条 · 何时开始施行](条文补录004.lean#L919) |
| [白洋淀生态环境治理和保护条例](原文/白洋淀生态环境治理和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5) | 100 | [第 1 条 · 地方制定条款所引依据](条文补录18201.lean#L216) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L488) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1276) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L1235) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L1292) · [第 6 条 · 直接负责事项](条文补录801.lean#L1571) · [第 7 条 · 并列五项任务](条文补录1101.lean#L1469) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1338) · [第 9 条 · 义务](行为规范010.lean#L316) · [第 10 条 · 义务](行为规范010.lean#L320) · [第 11 条 · 义务](行为规范010.lean#L324) · [第 12 条 · 义务](行为规范010.lean#L328) · [第 13 条 · 义务](行为规范010.lean#L332) · [第 14 条 · 义务](行为规范010.lean#L336) · [第 15 条 · 义务](行为规范010.lean#L340) · [第 16 条 · 义务](行为规范010.lean#L344) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L1244) · [第 18 条 · 义务](行为规范010.lean#L348) · [第 19 条 · 办理程度核对](条文补录2501.lean#L1053) · [第 20 条 · 义务](行为规范010.lean#L352) · [第 21 条 · 义务](行为规范010.lean#L356) · [第 22 条 · 义务](行为规范010.lean#L360) · [第 23 条 · 办理程度核对](条文补录2501.lean#L1066) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 26 条 · 依指定依据办理](条文补录1202.lean#L637) · [第 27 条 · 办理程度核对](条文补录2501.lean#L1079) · [第 28 条 · 义务](行为规范010.lean#L364) · [第 29 条 · 义务](行为规范010.lean#L368) · [第 30 条 · 义务](行为规范010.lean#L372) · [第 31 条 · 义务](行为规范010.lean#L376) · [第 32 条 · 义务](行为规范010.lean#L380) · [第 33 条 · 义务](行为规范010.lean#L384) · [第 34 条 · 义务](行为规范010.lean#L388) · [第 35 条 · 义务](行为规范010.lean#L392) · [第 36 条 · 义务](行为规范010.lean#L396) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1351) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 39 条 · 义务](行为规范010.lean#L400) · [第 40 条 · 义务](行为规范010.lean#L404) · [第 41 条 · 义务](行为规范010.lean#L408) · [第 42 条 · 义务](行为规范010.lean#L412) · [第 43 条 · 义务](行为规范010.lean#L416) · [第 44 条 · 单独分句中的履行义务](条文补录16401.lean#L749) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 46 条 · 义务](行为规范010.lean#L420) · [第 47 条 · 义务](行为规范010.lean#L424) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 49 条 · 组织职责核对](条文补录2801.lean#L1248) · [第 50 条 · 义务](行为规范010.lean#L428) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 52 条 · 禁止行为](条文补录004.lean#L932) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L1308) · [第 54 条 · 义务](行为规范010.lean#L432) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L1324) · [第 56 条 · 限定方式与禁止行为](条文补录14829.lean#L79) · [第 57 条 · 义务](行为规范010.lean#L436) · [第 58 条 · 义务](行为规范010.lean#L440) · [第 59 条 · 义务](行为规范010.lean#L444) · [第 60 条 · 义务](行为规范010.lean#L448) · [第 61 条 · 义务](行为规范010.lean#L452) · [第 62 条 · 义务](行为规范010.lean#L456) · [第 63 条 · 义务](行为规范010.lean#L460) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 65 条 · 义务](行为规范010.lean#L464) · [第 66 条 · 义务](行为规范010.lean#L468) · [第 67 条 · 义务](行为规范010.lean#L472) · [第 68 条 · 义务](行为规范010.lean#L476) · [第 69 条 · 义务](行为规范010.lean#L480) · [第 70 条 · 义务](行为规范010.lean#L484) · [第 71 条 · 主体许可行为](条文补录901.lean#L1793) · [第 72 条 · 义务](行为规范010.lean#L488) · [第 73 条 · 义务](行为规范010.lean#L492) · [第 74 条 · 义务](行为规范010.lean#L496) · [第 75 条 · 行动合法性核对](条文补录2501.lean#L1092) · [第 76 条 · 义务](行为规范010.lean#L500) · [第 77 条 · 任一情形](条文补录004.lean#L951) · [第 78 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 79 条 · 义务](行为规范010.lean#L504) · [第 80 条 · 可选申请及提议](条文补录3101.lean#L1258) · [第 81 条 · 义务](行为规范010.lean#L508) · [第 82 条 · 履职行为处分核对](条文补录3401.lean#L488) · [第 83 条 · 罚款区间](条文补录004.lean#L972) · [第 84 条 · 处理依据转引核对](条文补录13701.lean#L929) · [第 85 条 · 罚款区间](条文补录004.lean#L987) · [第 86 条 · 罚款区间](条文补录004.lean#L1002) · [第 87 条 · 罚款区间](条文补录004.lean#L1015) · [第 88 条 · 罚款区间](条文补录004.lean#L1028) · [第 89 条 · 罚款区间](条文补录004.lean#L1041) · [90](白洋淀生态环境治理和保护条例.lean#L11) · [第 91 条 · 罚款区间](条文补录004.lean#L1055) · [第 92 条 · 罚款区间](条文补录004.lean#L1068) · [第 93 条 · 倍数罚款](条文补录102.lean#L418) · [第 94 条 · 罚款区间](条文补录004.lean#L1081) · [第 95 条 · 罚款区间](数值规则.lean#L1981) · [第 96 条 · 罚款区间](条文补录004.lean#L1094) · [第 97 条 · 罚款区间](条文补录004.lean#L1108) · [98](白洋淀生态环境治理和保护条例.lean#L31) · [第 99 条 · 处理依据转引核对](条文补录14808.lean#L65) · [第 100 条 · 何时开始施行](条文补录004.lean#L1121) |
| [衡水湖保护和治理条例](原文/衡水湖保护和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41) | 67 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L227) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L571) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L348) · [第 4 条 · 直接负责事项](条文补录801.lean#L1586) · [第 5 条 · 分项义务](条文补录302.lean#L1619) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1340) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 10 条 · 办理程度核对](条文补录2501.lean#L1105) · [第 11 条 · 义务与禁止](条文补录602.lean#L1522) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L1653) · [14](衡水湖保护和治理条例.lean#L11) · [第 15 条 · 依指定依据办理](条文补录1202.lean#L650) · [第 16 条 · 义务](行为规范010.lean#L515) · [第 17 条 · 义务](行为规范010.lean#L519) · [第 18 条 · 义务](行为规范010.lean#L523) · [第 19 条 · 办理程度核对](条文补录2501.lean#L1118) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1508) · [第 21 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 22 条 · 义务](行为规范010.lean#L527) · [第 23 条 · 直接禁止行为](条文补录1302.lean#L78) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L1147) · [第 25 条 · 义务](行为规范010.lean#L531) · [第 26 条 · 义务](行为规范010.lean#L535) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1065) · [第 28 条 · 义务](行为规范010.lean#L539) · [第 29 条 · 义务](行为规范010.lean#L543) · [第 30 条 · 义务](行为规范010.lean#L547) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L555) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L1356) · [第 33 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 34 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L317) · [第 35 条 · 并列四项任务](条文补录1101.lean#L1534) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L1692) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L725) · [第 38 条 · 直接禁止行为](条文补录1302.lean#L91) · [第 39 条 · 加强工作](条文补录1701.lean#L545) · [第 40 条 · 义务](行为规范010.lean#L551) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L1131) · [第 42 条 · 义务](行为规范010.lean#L555) · [第 43 条 · 义务](行为规范010.lean#L559) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 47 条 · 分句条件义务](条文补录602.lean#L1535) · [第 48 条 · 明示主体的整句履行义务](条文补录15007.lean#L28) · [第 49 条 · 义务](行为规范010.lean#L563) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L1377) · [第 52 条 · 并列义务](条文补录402.lean#L1692) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L442) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L1019) · [第 55 条 · 责令事项核对](条文补录2601.lean#L404) · [第 56 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L759) · [第 57 条 · 处罚条件及认定核对](条文补录13701.lean#L947) · [第 58 条 · 处罚条件及认定核对](条文补录13701.lean#L965) · [59](衡水湖保护和治理条例.lean#L30) · [第 60 条 · 罚款区间](条文补录004.lean#L1134) · [第 61 条 · 罚款区间](条文补录004.lean#L1148) · [第 62 条 · 罚款区间](条文补录004.lean#L1162) · [第 63 条 · 处罚条件及认定核对](条文补录13701.lean#L983) · [第 64 条 · 罚款区间](条文补录004.lean#L1175) · [第 65 条 · 处罚条件及认定核对](条文补录13701.lean#L1001) · [第 66 条 · 罚款区间](数值规则.lean#L1994) · [第 67 条 · 何时开始施行](条文补录14203.lean#L629) |
| [河北省乡镇和街道综合行政执法条例](原文/河北省乡镇和街道综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906e6b5ea5b65) | 待核 | [原文第 45 行](原文/河北省乡镇和街道综合行政执法条例.md?plain=1#L45) · [节选 · 适用范围](条文节选.lean#L8) |
| [河北省人民代表大会常务委员会关于加强人民法院执行工作的决议](原文/河北省人民代表大会常务委员会关于加强人民法院执行工作的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a72b41ac0889) | 待核 | [原文第 33 行](原文/河北省人民代表大会常务委员会关于加强人民法院执行工作的决议.md?plain=1#L33) · [节选 · 行为要求](条文节选.lean#L28) |
| [河北省人民代表大会常务委员会关于加强滦河流域水资源保护和管理的决定](原文/河北省人民代表大会常务委员会关于加强滦河流域水资源保护和管理的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2245533f79) | 待核 | [原文第 48 行](原文/河北省人民代表大会常务委员会关于加强滦河流域水资源保护和管理的决定.md?plain=1#L48) · [节选 · 行为要求](条文节选.lean#L53) |
| [河北省人民代表大会常务委员会关于推进京津冀协同创新共同体建设的决定](原文/河北省人民代表大会常务委员会关于推进京津冀协同创新共同体建设的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca43549196e59) | 待核 | [原文第 31 行](原文/河北省人民代表大会常务委员会关于推进京津冀协同创新共同体建设的决定.md?plain=1#L31) · [节选 · 支持雄安新区创新发展的两项工作](条文节选.lean#L78) |
| [河北省人民代表大会常务委员会关于河北省资源税适用税率、计征方式及免征减征办法的决定](原文/河北省人民代表大会常务委员会关于河北省资源税适用税率、计征方式及免征减征办法的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817467025c017467a8dfb801f2) | 待核 | [原文第 28 行](原文/河北省人民代表大会常务委员会关于河北省资源税适用税率、计征方式及免征减征办法的决定.md?plain=1#L28) · [节选 · 从量计征的部分税目](条文节选.lean#L98) |
| [河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安新区分院人事任免暂行办法](原文/河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安新区分院人事任免暂行办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168834ed0b1197d) | 待核 | [原文第 27 行](原文/河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安新区分院人事任免暂行办法.md?plain=1#L27) · [节选 · 雄安新区分院检察长任免程序](条文节选.lean#L122) |
| [河北省人民代表大会常务委员会关于省重大发展战略法制化的决定](原文/河北省人民代表大会常务委员会关于省重大发展战略法制化的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818917b594b) | 待核 | [原文第 45 行](原文/河北省人民代表大会常务委员会关于省重大发展战略法制化的决定.md?plain=1#L45) · [节选 · 行为要求](条文节选.lean#L142) |
| [河北省人民代表大会常务委员会关于确定廊坊等四个设区的市行使地方立法权的决定](原文/河北省人民代表大会常务委员会关于确定廊坊等四个设区的市行使地方立法权的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280557cf46f5) | 待核 | [原文第 27 行](原文/河北省人民代表大会常务委员会关于确定廊坊等四个设区的市行使地方立法权的决定.md?plain=1#L27) · [节选 · 所列四市立法授权的起始日期](条文节选.lean#L167) |
| [河北省人民代表大会常务委员会关于确定张家口等第二批设区的市开始行使地方立法权的决定](原文/河北省人民代表大会常务委员会关于确定张家口等第二批设区的市开始行使地方立法权的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b411f5c5e) | 待核 | [原文第 29 行](原文/河北省人民代表大会常务委员会关于确定张家口等第二批设区的市开始行使地方立法权的决定.md?plain=1#L29) · [节选 · 自公布之日起算](条文节选.lean#L186) |
| [河北省人民代表大会常务委员会关于落实纾困惠企政策、保护和激发市场主体活力的决定](原文/河北省人民代表大会常务委员会关于落实纾困惠企政策、保护和激发市场主体活力的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175b64fbf39748a) | 待核 | [原文第 37 行](原文/河北省人民代表大会常务委员会关于落实纾困惠企政策、保护和激发市场主体活力的决定.md?plain=1#L37) · [节选 · 行为要求](条文节选.lean#L206) |
| [河北省人民代表大会常务委员会关于贯彻实施《中华人民共和国行政处罚法》的决定](原文/河北省人民代表大会常务委员会关于贯彻实施《中华人民共和国行政处罚法》的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879519e369e) | 待核 | [原文第 35 行](原文/河北省人民代表大会常务委员会关于贯彻实施《中华人民共和国行政处罚法》的决定.md?plain=1#L35) · [节选 · 落入设定行政处罚禁令](条文节选.lean#L231) |
| [河北省公路条例](原文/河北省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e054bd16c0d99) | 待核 | [原文第 52 行](原文/河北省公路条例.md?plain=1#L52) · [节选 · 适用范围](条文节选.lean#L253) |
