# 伊春市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 7 件**　共归档 7 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 280 / 280 个可计条号，其中 273 条涉及具体规则，另有 7 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [伊春市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0)

索引公布日 2024-12-19，施行日 2024-12-19。

> 第十七条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。

[第 17 条 · 市人大常委会在市人大闭会期间对市人大制定法规的部分补充和修改 · 查看 Lean 形式化](伊春市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会在市人大闭会期间对市人大制定法规的部分补充和修改。适用本条权限须处于闭会期间、仅作部分变动且与原法规基本原则相容 -/
def article17MayAmend (inRecess isPartial conflicts : Bool) : Bool :=
  inRecess && isPartial && !conflicts

theorem article17RespectsBasicPrinciples (inRecess isPartial conflicts : Bool)
    (h : article17MayAmend inRecess isPartial conflicts = true) : conflicts = false := by
  cases conflicts <;> simp_all [article17MayAmend]

example : article17MayAmend true true false = true := by decide
example : article17MayAmend true true true = false := by decide
```

</details>

> 第二十四条　立法规划和年度立法计划经常务委员会主任会议（以下简称主任会议）通过后向社会公布，并报送省人民代表大会常务委员会法制工作机构。

[第 24 条 · 立法规划和年度立法计划经主任会议通过后的程序 · 查看 Lean 形式化](伊春市人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法规划和年度立法计划经主任会议通过后的程序。通过后应公开，并报送省人大常委会法制工作机构 -/
def article24Compliant (approved published submitted : Bool) : Bool :=
  !approved || (published && submitted)

theorem article24PublicationAloneInsufficient :
    article24Compliant true true false = false := by decide

example : article24Compliant true true true = true := by decide
example : article24Compliant true false true = false := by decide
```

</details>

> 第六十八条　交付市人民代表大会或者市人民代表大会常务委员会全体会议表决未获得通过的法规案，提案人认为必须制定该地方性法规，可以按照本规定的程序重新提出。

[第 68 条 · 交付市人大或其常委会全体会议表决未获通过的法规案 · 查看 Lean 形式化](伊春市人民代表大会及其常务委员会立法条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付市人大或其常委会全体会议表决未获通过的法规案。提案人认为必须制定且依规定程序时，可以重新提出 -/
def article68MayResubmit (rejected considersNecessary followsProcedure : Bool) : Bool :=
  rejected && considersNecessary && followsProcedure

theorem article68RequiresProcedure (rejected necessary : Bool) :
    article68MayResubmit rejected necessary false = false := by
  simp [article68MayResubmit]

example : article68MayResubmit true true true = true := by decide
example : article68MayResubmit true false true = false := by decide
```

</details>

### [伊春市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d)

索引公布日 2018-10-25，施行日 2020-01-01。

> 第四十八条　对县（市）城乡规划主管部门违法审批的建设项目，市城乡规划主管部门可以直接撤销或者责令其自行撤销行政许可或者批准决定。
> 县（市）城乡规划主管部门依法应当作出行政许可或者批准决定而未作出的，市城乡规划主管部门有权责令其作出准予行政许可决定或者批准决定，也可以建议县（市）人民政府责令其作出准予行政许可或者批准决定。

[第 48 条 · 县（市）城乡规划主管部门作出违法审批或遗漏依法应作决定 · 查看 Lean 形式化](伊春市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）城乡规划主管部门作出违法审批或遗漏依法应作决定。违法审批可以由市主管部门直接撤销或责令县（市）主管部门撤销，遗漏决定可以由市主管部门责令作出或建议县（市）政府责令作出 -/
inductive Article48Response where
  | revokeDirectly
  | orderRevocation
  | orderApproval
  | recommendGovernmentOrder

def article48Authorized (unlawfulApproval omittedRequiredApproval : Bool) :
    Article48Response → Bool
  | .revokeDirectly | .orderRevocation => unlawfulApproval
  | .orderApproval | .recommendGovernmentOrder => omittedRequiredApproval

theorem article48DirectRevocationRequiresUnlawfulApproval
    (unlawfulApproval omittedRequiredApproval : Bool)
    (h : article48Authorized unlawfulApproval omittedRequiredApproval .revokeDirectly = true) :
    unlawfulApproval = true := h

example : article48Authorized false true .recommendGovernmentOrder = true := by decide
example : article48Authorized false true .revokeDirectly = false := by decide
```

</details>

> 第五十四条　违反本条例，在市、县（市）、镇规划区内，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由县级以上人民政府城管执法部门责令停止建设。
> 违法建设工程尚可采取改正措施消除对规划实施影响的，由县级以上人民政府城管执法部门责令限期改正，并处建设工程造价百分之五以上百分之十以下的罚款，改正后应当及时补办相关手续；无法采取改正措施消除影响的，由县级以上人民政府城管执法部门责令限期拆除，逾期不拆除的，由政府责成相关部门依法强制拆除，并处建设工程造价百分之十的罚款；不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之五以上百分之十以下的罚款。
> 前款所称无法采取改正措施消除影响的情形包括：
> （一）占用历史文化街区、各级文物保护单位保护范围用地进行建设的；
> （二）违反建筑间距、建筑退让城市道路红线、建筑退让用地边界等城市规划管理技术规定或者控制性详细规划确定的强制性内容的；
> （三）擅自在建筑物楼顶、退层平台、住宅底层院内进行建设的；
> （四）未按照控制性详细规划建设基础设施、公共服务设施而建设其他设施的；
> （五）法律、法规规定的无法采取改正措施消除影响的其他情形。

[第 54 条 · 规划区内不符合许可条件的建设在可改正时的补办手续 · 查看 Lean 形式化](伊春市城乡规划条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区内不符合许可条件的建设在可改正时的补办手续。无许可证或未按许可证建设，且可改正消除规划影响时，改正后应及时补办 -/
def article54MustCompleteFormalities
    (inPlanningArea hasPermit followedPermit canCorrect corrected : Bool) : Bool :=
  inPlanningArea && (!hasPermit || !followedPermit) && canCorrect && corrected

theorem article54FilingFollowsCorrection (inPlanningArea hasPermit followedPermit canCorrect : Bool) :
    article54MustCompleteFormalities inPlanningArea hasPermit followedPermit canCorrect false = false := by
  simp [article54MustCompleteFormalities]

example : article54MustCompleteFormalities true true false true true = true := by decide
example : article54MustCompleteFormalities true true false true false = false := by decide
```

</details>

### [伊春市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第十六条　绿化工程的养护管理责任，建管交接日前由建设单位负责，建管交接日起由城市绿化行政主管部门或者绿化管理责任单位负责，法律、法规另有规定或者合同另有约定的除外。

[第 16 条 · 建管交接前后的默认养护管理责任 · 查看 Lean 形式化](伊春市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建管交接前后的默认养护管理责任。法律法规另有规定或者合同另有约定时排除默认分工，否则交接日前由建设单位负责，自交接日起由主管部门或者责任单位负责 -/
inductive MaintenanceResponsibility where
  | constructionEntity
  | greeningAuthorityOrResponsibleEntity
  deriving DecidableEq

def defaultMaintenanceResponsibility
    (day handoverDay : Nat) (differentLawOrRegulation differentContract : Bool) :
    Option MaintenanceResponsibility :=
  if differentLawOrRegulation || differentContract then none
  else if day < handoverDay then some .constructionEntity
  else some .greeningAuthorityOrResponsibleEntity

theorem handover_day_begins_post_handover_responsibility
    (day handoverDay : Nat) (reached : handoverDay ≤ day) :
    defaultMaintenanceResponsibility day handoverDay false false =
      some .greeningAuthorityOrResponsibleEntity := by
  simp [defaultMaintenanceResponsibility, Nat.not_lt.mpr reached]

example : defaultMaintenanceResponsibility 9 10 false false = some .constructionEntity := by decide
example : defaultMaintenanceResponsibility 10 10 false false =
    some .greeningAuthorityOrResponsibleEntity := by decide
example : defaultMaintenanceResponsibility 10 10 false true = none := by decide
```

</details>

> 第三十六条　违反本条例第二十一条、第二十二条规定，擅自改变城市绿化用地性质的，或者擅自占用城市绿地、临时占用城市绿地超过批准期限拒不返还的，由城市绿化行政主管部门责令限期退还、恢复绿地，并按照绿地占用、挖掘赔偿费标准处以一至三倍罚款。

[第 36 条 · 违规改变绿化用地性质及占用城市绿地的处理 · 查看 Lean 形式化](伊春市城市绿化条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规改变绿化用地性质及占用城市绿地的处理。符合本条列明的违法情形时，由绿化主管部门责令限期退还、恢复绿地，罚款为赔偿费标准的一至三倍 -/
def greeningLandViolation
    (unauthorizedChange unauthorizedOccupation temporaryOccupation expired refusesReturn : Bool) :
    Bool :=
  unauthorizedChange || unauthorizedOccupation || (temporaryOccupation && expired && refusesReturn)

def greeningLandFine
    (unauthorizedChange unauthorizedOccupation temporaryOccupation expired refusesReturn : Bool)
    (compensationFee fine : Nat) : Prop :=
  greeningLandViolation unauthorizedChange unauthorizedOccupation temporaryOccupation
    expired refusesReturn = true ∧ compensationFee ≤ fine ∧ fine ≤ 3 * compensationFee

theorem temporary_occupation_fine_requires_overstay_and_refusal
    (expired refusesReturn : Bool) (compensationFee fine : Nat) :
    greeningLandFine false false true expired refusesReturn compensationFee fine ↔
      expired = true ∧ refusesReturn = true ∧ compensationFee ≤ fine ∧
        fine ≤ 3 * compensationFee := by
  simp [greeningLandFine, greeningLandViolation, Bool.and_eq_true, and_assoc]

example : greeningLandFine false false true true true 100 300 := by
  unfold greeningLandFine
  decide

example : ¬ greeningLandFine false false true true false 100 200 := by
  unfold greeningLandFine
  decide

example : ¬ greeningLandFine true false false false false 100 301 := by
  unfold greeningLandFine
  decide
```

</details>

### [伊春市废弃食用菌包污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第一条　为了保护和改善生态环境，防治废弃食用菌包污染环境，促进全市食用菌产业可持续发展，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的生态环境目标 · 查看 Lean 形式化](伊春市废弃食用菌包污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的生态环境目标。保护生态环境、改善生态环境和推进生态文明建设均为条文明示的立法目的 -/
inductive EcologicalPurpose where
  | protectEnvironment | improveEnvironment | advanceEcologicalCivilization
  | expandTransportCapacity
  deriving DecidableEq

def isStatedEcologicalPurpose : EcologicalPurpose → Bool
  | .protectEnvironment | .improveEnvironment | .advanceEcologicalCivilization => true
  | .expandTransportCapacity => false

theorem protectionAndImprovementArePurposes :
    isStatedEcologicalPurpose .protectEnvironment = true ∧
    isStatedEcologicalPurpose .improveEnvironment = true := by decide

example : isStatedEcologicalPurpose .advanceEcologicalCivilization = true := rfl
example : isStatedEcologicalPurpose .expandTransportCapacity = false := rfl
```

</details>

> 第八条　市、县（市）区人民政府对在废弃食用菌包污染环境防治工作以及相关的综合利用活动中取得显著成绩的单位和个人，按照国家有关规定给予表彰、奖励。

[第 8 条 · 表彰奖励的行政主体、对象和依据 · 查看 Lean 形式化](伊春市废弃食用菌包污染环境防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励的行政主体、对象和依据。市、县（市）区人民政府对相关活动中取得显著成绩的单位或个人按照国家有关规定给予表彰奖励 -/
inductive GovernmentLevel where
  | city | county | countyLevelCity | district | township

inductive RecognitionRecipient where
  | organization | individual

def localGovernmentCovered : GovernmentLevel → Bool
  | .city | .county | .countyLevelCity | .district => true
  | .township => false

def recognitionUnderNationalRules (government : GovernmentLevel)
    (_recipient : RecognitionRecipient) (distinguishedAchievementInCoveredWork : Bool) : Bool :=
  localGovernmentCovered government && distinguishedAchievementInCoveredWork

theorem listedGovernmentsRecognizeDistinguishedUnits
    (government : GovernmentLevel) (covered : localGovernmentCovered government = true) :
    recognitionUnderNationalRules government .organization true = true := by
  simp [recognitionUnderNationalRules, covered]

example : recognitionUnderNationalRules .countyLevelCity .individual true = true := rfl
example : recognitionUnderNationalRules .district .individual false = false := rfl
example : recognitionUnderNationalRules .township .organization true = false := rfl
```

</details>

> 第十条　市、县（市）区人民政府应当将废弃食用菌包污染环境防治工作纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。

[第 10 条 · 年度报告及其受报机关 · 查看 Lean 形式化](伊春市废弃食用菌包污染环境防治条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度报告及其受报机关。列明层级的政府须将有关工作纳入环境状况和环境保护目标完成情况年度报告，并向本级人大或其常委会报告 -/
inductive AnnualReportRecipient where
  | peoplesCongress | standingCommittee | otherBody

def satisfiesAnnualReportingRule (government : GovernmentLevel)
    (includesWork inEnvironmentalAnnualReport sameLevel : Bool)
    (recipient : AnnualReportRecipient) : Bool :=
  localGovernmentCovered government && includesWork && inEnvironmentalAnnualReport &&
    sameLevel && (match recipient with
      | .peoplesCongress | .standingCommittee => true
      | .otherBody => false)

theorem annualReportToSameLevelStandingCommittee
    (government : GovernmentLevel) (covered : localGovernmentCovered government = true) :
    satisfiesAnnualReportingRule government true true true .standingCommittee = true := by
  simp [satisfiesAnnualReportingRule, covered]

example : satisfiesAnnualReportingRule .city true true true .peoplesCongress = true := rfl
example : satisfiesAnnualReportingRule .district true true false .standingCommittee = false := rfl
```

</details>

> 第二十条　违反本条例第十六条、第十七条规定的，由生态环境主管部门、公安机关依照有关法律法规的规定处罚。

[第 20 条 · 转引条号、处罚机关和依据 · 查看 Lean 形式化](伊春市废弃食用菌包污染环境防治条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转引条号、处罚机关和依据。违反第十六条或第十七条的，由生态环境主管部门、公安机关依有关法律法规处罚 -/
inductive PenaltyAuthority where
  | ecologyAndEnvironment | publicSecurity | other
  deriving DecidableEq

def listedPenaltyAuthorities (violatedArticle : Nat) : List PenaltyAuthority :=
  if violatedArticle = 16 ∨ violatedArticle = 17 then
    [.ecologyAndEnvironment, .publicSecurity]
  else []

def penaltyGovernedByRelevantLaws (violatedArticle : Nat) : Bool :=
  !(listedPenaltyAuthorities violatedArticle).isEmpty

theorem bothReferencedArticlesTriggerPenaltyRule :
    penaltyGovernedByRelevantLaws 16 = true ∧ penaltyGovernedByRelevantLaws 17 = true := by decide

example : listedPenaltyAuthorities 17 = [.ecologyAndEnvironment, .publicSecurity] := by decide
example : penaltyGovernedByRelevantLaws 15 = false := by decide
```

</details>

### [伊春市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f)

索引公布日 2021-08-23，施行日 2021-09-01。

> 第三十条　违反本条例规定的不文明行为，依法应当给予行政处罚的，依照《中华人民共和国治安管理处罚法》《中华人民共和国道路交通安全法》《中华人民共和国环境噪声污染防治法》《黑龙江省城市市容和环境卫生管理条例》《伊春市城市综合管理条例》等相关法律、法规规定，由有关行政执法机关给予相应的行政处罚。

[第 30 条 · 行政处罚的衔接条件 · 查看 Lean 形式化](伊春市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚的衔接条件。对违反本条例的不文明行为，依法应予处罚时，由有关行政执法机关依相关规定给予相应处罚 -/
def conformingCivilConductPenalty
    (violatesOrdinance punishableByLaw competentAuthority matchesApplicableRule : Bool) : Bool :=
  violatesOrdinance && punishableByLaw && competentAuthority && matchesApplicableRule

theorem penalty_requires_applicable_law_and_authority
    (punishableByLaw competentAuthority matchesApplicableRule : Bool) :
    conformingCivilConductPenalty true punishableByLaw competentAuthority matchesApplicableRule = true
      ↔ punishableByLaw = true ∧ competentAuthority = true ∧ matchesApplicableRule = true := by
  simp [conformingCivilConductPenalty, Bool.and_eq_true, and_assoc]

example : conformingCivilConductPenalty true true true true = true := by decide
example : conformingCivilConductPenalty true false true true = false := by decide
example : conformingCivilConductPenalty true true false true = false := by decide
```

</details>

### [伊春市红松保护条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3)

索引公布日 2022-11-07，施行日 2023-01-01。

> 第一条　为了加强对红松的保护，恢复和培育红松资源，突出"红松故乡"特色，根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》等有关法律、法规的规定，结合我市实际，制定本条例。

[第 1 条 · 条例的立法目的 · 查看 Lean 形式化](伊春市红松保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例的立法目的。加强红松保护，恢复和培育红松资源，突出“红松故乡”特色。 -/
inductive Article1Purpose where
  | strengthenProtection
  | restoreResources
  | cultivateResources
  | highlightHometownIdentity
  | expandCommercialHarvest
  deriving DecidableEq

def article1StatesPurpose : Article1Purpose → Bool
  | .strengthenProtection | .restoreResources | .cultivateResources
  | .highlightHometownIdentity => true
  | .expandCommercialHarvest => false

theorem article1_purpose_iff (purpose : Article1Purpose) :
    article1StatesPurpose purpose = true ↔
      purpose = .strengthenProtection ∨ purpose = .restoreResources ∨
      purpose = .cultivateResources ∨ purpose = .highlightHometownIdentity := by
  cases purpose <;> decide

example : article1StatesPurpose .highlightHometownIdentity = true := by decide
example : article1StatesPurpose .expandCommercialHarvest = false := by decide
```

</details>

> 第二条　本市行政区域内（不含城镇规划区）的红松保护活动，适用本条例。

[第 2 条 · 红松保护活动的地域适用范围 · 查看 Lean 形式化](伊春市红松保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红松保护活动的地域适用范围。活动在本市且不在城镇规划区时适用条例 -/
def article2Applies (inCity inUrbanPlanningArea protectsRedPine : Bool) : Bool :=
  inCity && !inUrbanPlanningArea && protectsRedPine

theorem article2ExcludesUrbanPlanningArea (inCity protectsRedPine : Bool) :
    article2Applies inCity true protectsRedPine = false := by
  simp [article2Applies]

example : article2Applies true false true = true := by decide
example : article2Applies false false true = false := by decide
```

</details>

> 第四条　林业和草原行政主管部门主管红松保护工作。
> 生态环境、自然资源、文化旅游、农业农村、交通运输、水务、公安、财政等单位按照各自职责做好红松保护的相关工作。

[第 4 条 · 红松保护工作的行政职责分工 · 查看 Lean 形式化](伊春市红松保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红松保护工作的行政职责分工。林业和草原行政主管部门主管，其他相关单位按自身职责承担相关工作 -/
def article4Responsible (forestryAuthority relatedUnit withinOwnDuties : Bool) : Bool :=
  forestryAuthority || (relatedUnit && withinOwnDuties)

theorem article4OtherAuthorityNeedsAssignedDuty (relatedUnit : Bool) :
    article4Responsible false relatedUnit false = false := by
  simp [article4Responsible]

example : article4Responsible false true true = true := by decide
example : article4Responsible false true false = false := by decide
```

</details>

> 第九条　停止天然红松商业性采伐。

[第 9 条 · 红松的采伐活动 · 查看 Lean 形式化](伊春市红松保护条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红松的采伐活动。停止天然红松商业性采伐。 -/
inductive Article9Origin where
  | natural
  | planted
  deriving DecidableEq

inductive Article9Character where
  | commercial
  | noncommercial
  deriving DecidableEq

def article9RequiresStop (origin : Article9Origin) (character : Article9Character) : Bool :=
  decide (origin = .natural ∧ character = .commercial)

theorem article9_stop_iff (origin : Article9Origin) (character : Article9Character) :
    article9RequiresStop origin character = true ↔
      origin = .natural ∧ character = .commercial := by
  simp [article9RequiresStop]

example : article9RequiresStop .natural .commercial = true := by decide
example : article9RequiresStop .planted .commercial = false := by decide
example : article9RequiresStop .natural .noncommercial = false := by decide
```

</details>

### [伊春市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　本条例所称餐厨废弃物，是指居民日常生活以外的单位和其他生产经营者在食品生产加工、餐饮服务等活动中产生的食物残余和废弃食用油脂等废弃物。

[第 3 条 · 条例适用的餐厨废弃物定义 · 查看 Lean 形式化](伊春市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用的餐厨废弃物定义。将在食品生产加工、餐饮服务等经营活动中产生的同类废弃物纳入，排除居民日常生活所产生的废弃物 -/
def isKitchenWaste
    (householdDailyLife fromBusinessOperator fromQualifyingActivity qualifyingWaste : Bool) :
    Bool :=
  !householdDailyLife && fromBusinessOperator && fromQualifyingActivity && qualifyingWaste

theorem household_daily_waste_is_outside_definition
    (fromBusinessOperator fromQualifyingActivity qualifyingWaste : Bool) :
    isKitchenWaste true fromBusinessOperator fromQualifyingActivity qualifyingWaste = false := by
  simp [isKitchenWaste]

example : isKitchenWaste false true true true = true := by decide
example : isKitchenWaste true false false true = false := by decide
example : isKitchenWaste false true false true = false := by decide
```

</details>

> 第二十二条　本条例自2026年8月15日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [伊春市人民代表大会及其常务委员会立法条例](原文/伊春市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [17](伊春市人民代表大会及其常务委员会立法条例.lean#L11) · [第 18 条 · 主体权利行使](条文补录901.lean#L12) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 明确事项核对](条文补录3001.lean#L12) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L16) · [24](伊春市人民代表大会及其常务委员会立法条例.lean#L26) · [第 25 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 26 条 · 及时办理](条文补录1201.lean#L13) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 29 条 · 可选办理方式](条文补录3101.lean#L26) · [第 30 条 · 并列行为核对](条文补录2301.lean#L26) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 35 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 37 条 · 派员职责核对](条文补录2801.lean#L13) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 41 条 · 过半数](条文补录101.lean#L13) · [第 42 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 43 条 · 条件义务](条文补录401.lean#L28) · [第 44 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 45 条 · 条件义务](条文补录401.lean#L41) · [第 46 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 47 条 · 并列义务](条文补录401.lean#L54) · [第 48 条 · 派员职责核对](条文补录2801.lean#L26) · [第 49 条 · 阶段义务](条文补录501.lean#L15) · [第 50 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 51 条 · 义务](行为规范001.lean#L20) · [第 52 条 · 数量下限](条文补录101.lean#L26) · [第 53 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 54 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 55 条 · 可选决策程序](条文补录3101.lean#L82) · [第 56 条 · 过半数](条文补录101.lean#L37) · [第 57 条 · 可选办理方式](条文补录3101.lean#L96) · [第 58 条 · 义务](行为规范001.lean#L24) · [第 59 条 · 决定审批主体](条文补录2201.lean#L12) · [第 60 条 · 登记备案要求](条文补录2401.lean#L11) · [第 61 条 · 期限余量](数值规则.lean#L11) · [第 62 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 63 条 · 直接负责事项](条文补录801.lean#L11) · [第 64 条 · 义务](行为规范001.lean#L28) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 66 条 · 可选决策程序](条文补录3101.lean#L110) · [第 67 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [68](伊春市人民代表大会及其常务委员会立法条例.lean#L40) · [第 69 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 70 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 71 条 · 义务](行为规范001.lean#L32) · [第 72 条 · 直接负责事项](条文补录801.lean#L26) · [第 73 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 74 条 · 条件义务](条文补录401.lean#L67) · [第 75 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 76 条 · 条件许可行为](条文补录901.lean#L25) · [第 77 条 · 决定审批主体](条文补录2201.lean#L25) · [第 78 条 · 过半数](条文补录101.lean#L52) · [第 79 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 80 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 81 条 · 何时开始施行](条文补录14201.lean#L14) |
| [伊春市城乡规划条例](原文/伊春市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L39) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 普遍义务](条文补录701.lean#L14) · [第 10 条 · 组织实施主体](条文补录2201.lean#L38) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L43) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 会同职责核对](条文补录2801.lean#L52) · [第 16 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 分句条件义务](条文补录601.lean#L27) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 23 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 协调关系核对](条文补录2701.lean#L38) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 协调关系核对](条文补录2701.lean#L51) · [第 27 条 · 义务](行为规范001.lean#L47) · [第 28 条 · 分句条件义务](条文补录601.lean#L40) · [第 29 条 · 报告报送要求](条文补录2401.lean#L24) · [第 30 条 · 数量上限](条文补录101.lean#L65) · [第 31 条 · 条件禁止](条文补录401.lean#L80) · [第 32 条 · 分项义务](条文补录301.lean#L31) · [第 33 条 · 分项义务](条文补录301.lean#L50) · [第 34 条 · 分项义务](条文补录301.lean#L71) · [第 35 条 · 条件义务](条文补录401.lean#L93) · [第 36 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 37 条 · 日数余量](条文补录001.lean#L14) · [第 38 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 39 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 40 条 · 数量下限](条文补录101.lean#L76) · [第 41 条 · 日数余量](条文补录001.lean#L34) · [第 42 条 · 阶段义务](条文补录501.lean#L41) · [第 43 条 · 日数余量](条文补录001.lean#L48) · [第 44 条 · 禁止](行为规范001.lean#L51) · [第 45 条 · 逐年办理](条文补录1201.lean#L26) · [第 46 条 · 逐年办理](条文补录1201.lean#L39) · [第 47 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [48](伊春市城乡规划条例.lean#L11) · [第 49 条 · 义务与禁止](条文补录601.lean#L53) · [第 50 条 · 期限余量](数值规则.lean#L25) · [第 51 条 · 公示公开要求](条文补录2401.lean#L37) · [第 52 条 · 分句条件义务](条文补录601.lean#L66) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L11) · [54](伊春市城乡规划条例.lean#L36) · [第 55 条 · 任一情形](条文补录001.lean#L63) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 57 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 58 条 · 罚款区间](条文补录001.lean#L80) · [第 59 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 60 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 61 条 · 何时开始施行](条文补录14201.lean#L28) |
| [伊春市城市绿化条例](原文/伊春市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 组织开展活动](条文补录1701.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 并列义务](条文补录401.lean#L106) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L58) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L12) · [16](伊春市城市绿化条例.lean#L11) · [第 17 条 · 明确事项核对](条文补录3001.lean#L25) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 20 条 · 义务](行为规范001.lean#L62) · [第 21 条 · 禁止](行为规范001.lean#L66) · [第 22 条 · 数量上限](条文补录101.lean#L89) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 25 条 · 分句条件义务](条文补录601.lean#L92) · [第 26 条 · 条件义务](条文补录401.lean#L132) · [第 27 条 · 日数余量](条文补录001.lean#L93) · [第 28 条 · 义务](行为规范001.lean#L70) · [第 29 条 · 义务](行为规范001.lean#L74) · [第 30 条 · 禁止行为](条文补录001.lean#L106) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 33 条 · 倍数罚款](条文补录101.lean#L102) · [第 34 条 · 限期指令核对](条文补录2601.lean#L12) · [第 35 条 · 限期指令核对](条文补录2601.lean#L26) · [36](伊春市城市绿化条例.lean#L39) · [第 37 条 · 罚款上限](条文补录101.lean#L116) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 39 条 · 罚款区间](数值规则.lean#L39) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 41 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 42 条 · 何时开始施行](条文补录14201.lean#L42) |
| [伊春市废弃食用菌包污染环境防治条例](原文/伊春市废弃食用菌包污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97) | 22 | [1](伊春市废弃食用菌包污染环境防治条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [8](伊春市废弃食用菌包污染环境防治条例.lean#L32) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [10](伊春市废弃食用菌包污染环境防治条例.lean#L60) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 13 条 · 鼓励职责核对](条文补录2801.lean#L78) · [第 14 条 · 及时办理](条文补录1201.lean#L65) · [第 15 条 · 规定要求核对](条文补录1401.lean#L39) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 18 条 · 如实提供](条文补录1201.lean#L78) · [第 19 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [20](伊春市废弃食用菌包污染环境防治条例.lean#L84) · [第 21 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 22 条 · 何时开始施行](条文补录14401.lean#L14) |
| [伊春市文明行为促进条例](原文/伊春市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L81) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L85) · [第 10 条 · 义务](行为规范001.lean#L89) · [第 11 条 · 义务](行为规范001.lean#L93) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 14 条 · 政策表述与事项](条文补录14801.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 并列两项任务](条文补录1101.lean#L26) · [第 17 条 · 并列公开核对](条文补录2301.lean#L82) · [第 18 条 · 条件许可行为](条文补录901.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L97) · [第 20 条 · 并列四项任务](条文补录1101.lean#L39) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 25 条 · 并列两项任务](条文补录1101.lean#L52) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 28 条 · 主体权利行使](条文补录901.lean#L51) · [第 29 条 · 条件权利行使](条文补录901.lean#L64) · [30](伊春市文明行为促进条例.lean#L11) · [第 31 条 · 条件许可行为](条文补录901.lean#L77) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 33 条 · 何时开始施行](条文补录001.lean#L126) |
| [伊春市红松保护条例](原文/伊春市红松保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3) | 19 | [1](伊春市红松保护条例.lean#L52) · [2](伊春市红松保护条例.lean#L11) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [4](伊春市红松保护条例.lean#L26) · [第 5 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [9](伊春市红松保护条例.lean#L79) · [第 10 条 · 义务](行为规范001.lean#L104) · [第 11 条 · 义务](行为规范001.lean#L108) · [第 12 条 · 加强工作](条文补录1701.lean#L38) · [第 13 条 · 分句条件义务](条文补录601.lean#L105) · [第 14 条 · 义务](行为规范001.lean#L112) · [第 15 条 · 周期办理](条文补录1201.lean#L91) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 17 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 19 条 · 何时开始施行](条文补录001.lean#L139) |
| [伊春市餐厨废弃物管理条例](原文/伊春市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](伊春市餐厨废弃物管理条例.lean#L11) · [第 4 条 · 并列四项任务](条文补录1101.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 9 条 · 义务与禁止](条文补录601.lean#L118) · [第 10 条 · 分项义务](条文补录301.lean#L108) · [第 11 条 · 数量上限](条文补录101.lean#L127) · [第 12 条 · 分项义务](条文补录301.lean#L128) · [第 13 条 · 数量下限](条文补录101.lean#L145) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 16 条 · 义务](行为规范001.lean#L119) · [第 17 条 · 义务](行为规范001.lean#L123) · [第 18 条 · 罚款区间](条文补录001.lean#L152) · [第 19 条 · 任一情形](条文补录001.lean#L165) · [第 20 条 · 罚款上限](条文补录101.lean#L157) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L54) · [22](施行日期.lean#L1) |
