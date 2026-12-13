# 鞍山市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 36 件**　共归档 36 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,390 / 1,390 个可计条号，其中 1,354 条涉及具体规则，另有 36 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鞍山市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a)

索引公布日 2025-04-11，施行日 2025-05-01。

> 第九条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和辽宁省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。

[第 9 条 · 市级地方性法规制定的事项范围及上位规范约束 · 查看 Lean 形式化](鞍山市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级地方性法规制定的事项范围及上位规范约束。在符合本市具体情况和实际需要且不与上位规范抵触的前提下，法律另有事项范围规定时从其规定。 -/
def subjectWithinLegislativeScope (localNeed noConflict usualScope : Bool)
    (statutoryScope : Option Bool) : Bool :=
  localNeed && noConflict && statutoryScope.getD usualScope

theorem statutoryScopeOverridesDefault (localNeed noConflict : Bool) :
    subjectWithinLegislativeScope localNeed noConflict true (some false) = false := by
  simp [subjectWithinLegislativeScope]

example : subjectWithinLegislativeScope true true true none = true := by decide
example : subjectWithinLegislativeScope true false false (some true) = false := by decide
```

</details>

> 第十六条　市人民政府提出的立法建议项目，应当由市司法行政部门汇总市人民政府各职能部门的意见，经市人民政府常务会议讨论通过后，报送常务委员会。

[第 16 条 · 市人民政府立法建议项目报送程序 · 查看 Lean 形式化](鞍山市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府立法建议项目报送程序。市司法行政部门汇总各职能部门意见，经市政府常务会议讨论通过后报送常委会。 -/
def readyForSubmission (opinionsCompiled approvedByExecutiveMeeting : Bool) : Bool :=
  opinionsCompiled && approvedByExecutiveMeeting

theorem compilationAloneDoesNotQualify (opinionsCompiled approvedByExecutiveMeeting : Bool)
    (h : approvedByExecutiveMeeting = false) :
    readyForSubmission opinionsCompiled approvedByExecutiveMeeting = false := by
  simp [readyForSubmission, h]

example : readyForSubmission true true = true := by decide
example : readyForSubmission false true = false := by decide
```

</details>

> 第五十九条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 59 条 · 未获通过的地方性法规案的重新提出 · 查看 Lean 形式化](鞍山市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的地方性法规案的重新提出。提案人认为必须制定的未通过法规案，可以依法重新提出；未获市人民代表大会通过的法规案应提请该大会审议决定。 -/
inductive PreviousVote
  | rejectedByCongress
  | rejectedByStandingCommittee
  | adopted

def congressReviewRequiredOnRenewal
    (vote : PreviousVote) (sponsorConsidersNecessary lawfulRenewal : Bool) : Bool :=
  match vote with
  | .rejectedByCongress => sponsorConsidersNecessary && lawfulRenewal
  | _ => false

theorem renewedRejectedCongressBillGoesToCongress (vote : PreviousVote)
    (hv : vote = .rejectedByCongress) (necessary lawful : Bool)
    (hn : necessary = true) (hl : lawful = true) :
    congressReviewRequiredOnRenewal vote necessary lawful = true := by
  simp [congressReviewRequiredOnRenewal, hv, hn, hl]

example : congressReviewRequiredOnRenewal .rejectedByCongress true true = true := by decide
example : congressReviewRequiredOnRenewal .rejectedByStandingCommittee true true = false :=
  by decide
```

</details>

### [鞍山市人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a)

索引公布日 2016-02-01，施行日 2016-03-01。

> 第三条　下列重大事项，应当提请市人民代表大会常务委员会审议，并由市人民代表大会常务委员会作出相应的决议、决定：
> （一）保证宪法、法律、法规和上级人民代表大会及其常务委员会以及本级人民代表大会决议、决定的遵守和执行的重大措施；
> （二）推进依法治市，加强社会主义民主法制建设的重大部署及措施；
> （三）维护公共安全和社会稳定的重大措施；
> （四）区域发展总体规划及变更；
> （五）人民代表大会交付审议并作出决议、决定的重大事项；
> （六）市人民代表大会闭会期间，对市人民代表大会代表逮捕或者刑事审判以及采取法律规定的其他限制人身自由措施的事项；
> （七）市人民政府、市中级人民法院、市人民检察院提请审议并作出决议、决定的其他重大事项；
> （八）法律、法规规定应当由市人民代表大会常务委员会讨论、决定的其他重大事项。

[第 3 条 · 第四项 · 查看 Lean 形式化](鞍山市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。区域发展总体规划及其变更均属提请审议范围 -/
def planningSubmission (overallPlan amendment : Bool) : Bool :=
  overallPlan || amendment

theorem planningSubmissionAccepts : planningSubmission false true = true := rfl

example : planningSubmission false true = true := rfl
example : planningSubmission false false = false := rfl
```

</details>

> 第四条　下列重大事项，应当向市人民代表大会常务委员会报告，市人民代表大会常务委员会会议可以进行审议，并可以作出相应的决议、决定：
> （一）由市本级财政性资金投入的单项投资金额较大的公共设施建设项目和对本市经济发展、环境资源保护有重大影响的工程项目的立项和建设情况；
> （二）执行市人民代表大会及其常务委员会决议、决定的情况；
> （三）办理市人民代表大会代表提出的议案、批评、意见和建议的情况；
> （四）执行法律、行政法规、地方性法规和开展重要的执法检查的情况；
> （五）重大突发事件、重大自然灾害、特大事故的处理情况；
> （六）城市重要的公益设施、安全设施的建设保护情况，主要河流、土壤、空气等环境保护和矿产、森林、水等资源保护情况，市级以上风景名胜区、历史文物古迹、自然保护区和非物质文化遗产的保护情况；
> （七）大宗土地出让；
> （八）本地区重大发展战略的确定和实施情况；
> （九）教育、科技、文化、卫生等社会事业发展的重大措施；
> （十）民政、民族工作的重大措施；
> （十一）市国有资产监督管理、保值增值、出让转让等重要情况；
> （十二）同人民群众生产生活密切相关的教育、医疗、社会保障、公用事业、劳动就业等重大改革措施的方案以及重大民生工程实施；
> （十三）与人民群众利益密切相关的水、燃气、供暖、公共交通、数字电视等影响广泛的公用事业服务价格调整的方案；
> （十四）地方国家机关廉政建设情况以及对市人民代表大会及其常务委员会选举或者任命的国家机关工作人员违法、违纪的处理情况；
> （十五）市人民政府、市中级人民法院和市人民检察院认为需要报告的其他重大事项；
> （十六）市人民代表大会常务委员会认为应当听取报告并可以作出决议、决定的其他事项；
> （十七）法律、法规规定应当向市人民代表大会常务委员会报告的其他重大事项。

[第 4 条 · 第二、三、七项 · 查看 Lean 形式化](鞍山市人民代表大会常务委员会讨论决定重大事项的规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三、七项。决议执行、代表意见办理和大宗土地出让属于报告事项 -/
def reportsDue (resolutionExecution representativeMatters bulkLandGrant : Bool) : Bool :=
  resolutionExecution || representativeMatters || bulkLandGrant

theorem reportsDueAccepts : reportsDue false false true = true := rfl

example : reportsDue false false true = true := rfl
example : reportsDue false false false = false := rfl
```

</details>

> 第十九条　对应当报请市人民代表大会常务委员会讨论、决定的重大事项不报告或者越权作出决定的，或者对市人民代表大会常务委员会作出的决议、决定不执行的，市人民代表大会常务委员会组成人员可以依法提出询问、质询，必要时市人民代表大会常务委员会可以依法组织关于特定问题的调查委员会进行调查，可以根据具体情况责令变更、依法撤销有关机关越权作出的决定，或者在职权范围内依法作出相关决议、决定。

[第 19 条 · 监督程序 · 查看 Lean 形式化](鞍山市人民代表大会常务委员会讨论决定重大事项的规定.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督程序。应报事项未报告、越权决定或不执行常委会决定时，组成人员可依法询问质询 -/
def groundsForQuestioning (omittedRequiredReport exceededAuthority failedExecution : Bool) : Bool :=
  omittedRequiredReport || exceededAuthority || failedExecution

theorem groundsForQuestioningAccepts : groundsForQuestioning false false true = true := rfl

example : groundsForQuestioning false false true = true := rfl
example : groundsForQuestioning false false false = false := rfl
```

</details>

### [鞍山市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3)

索引公布日 2021-10-25，施行日 2021-11-01。

> 第六十五条　各级机关和有关部门、单位违反本条例规定，有损害营商环境行为的，由有关机关根据有关规定给予相应处理；受到责任追究的，取消当年评先评优资格。
> 各级机关和有关部门、单位工作人员违反本条例规定，受到责令限期整改、责令书面检查、公开道歉、通报批评、诫勉谈话、停职检查、调离工作岗位责任追究的，取消当年评先评优资格；受到引咎辞职、责令辞职、免职责任追究的，年度考核评为不称职，一年内不得重新担任与其原任职务相当的领导职务。

[第 65 条 · 工作人员受到责任追究后的年度考核和任职限制 · 查看 Lean 形式化](鞍山市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员受到责任追究后的年度考核和任职限制。引咎辞职、责令辞职或者免职触发年度考核不称职，并在一年内限制担任相当领导职务。 -/
def resignationOrRemoval (voluntaryResignation orderedResignation removal : Bool) : Bool :=
  voluntaryResignation || orderedResignation || removal

-- 三种措施均限于本条规定的工作人员责任追究。
def unsatisfactoryAssessment (voluntaryResignation orderedResignation removal : Bool) : Bool :=
  voluntaryResignation || orderedResignation || removal

def equivalentOfficeBar (qualifyingMeasure withinOneYear equivalentOffice : Bool) : Bool :=
  qualifyingMeasure && withinOneYear && equivalentOffice

theorem assessment_and_reappointment_restriction
    (voluntaryResignation orderedResignation removal : Bool)
    (h : resignationOrRemoval voluntaryResignation orderedResignation removal = true) :
    unsatisfactoryAssessment voluntaryResignation orderedResignation removal = true ∧
    equivalentOfficeBar (resignationOrRemoval voluntaryResignation orderedResignation removal)
      true true = true := by
  exact ⟨h, by simp [equivalentOfficeBar, h]⟩

example : unsatisfactoryAssessment false false false = false := rfl

example : equivalentOfficeBar (resignationOrRemoval false true false) true true = true := by decide
example : equivalentOfficeBar (resignationOrRemoval false true false) false true = false := by decide
example : equivalentOfficeBar (resignationOrRemoval false false true) true false = false := by decide
```

</details>

> 第六十六条　各级机关和有关部门、单位及其工作人员在优化营商环境、推进深化改革中探索试验、敢于担当，工作中出现失误错误，但符合下列条件之一的，对有关单位和个人不作负面评价，免予追究责任：
> （一）符合国家和省确定的改革方向；
> （二）未违反法律、法规禁止性、义务性规定；
> （三）决策程序符合法律、法规规定；
> （四）勤勉尽责、未牟取私利；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 66 条 · 改革探索失误的免责 · 查看 Lean 形式化](鞍山市优化营商环境条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革探索失误的免责。优化营商环境和深化改革中的担当探索发生失误，符合五项情形之一即不作负面评价、免予追责。 -/
def reformTrialExemption (trialError reformDirection noBreachOfBanOrDuty lawfulProcedure
    diligent noPrivateGain recoveredLoss removedIllEffect preventedHarm : Bool) : Bool :=
  trialError && (reformDirection || noBreachOfBanOrDuty || lawfulProcedure ||
    (diligent && noPrivateGain) || recoveredLoss || removedIllEffect || preventedHarm)

theorem diligent_and_disinterested_trial_qualifies
    (direction lawfulAct procedure recovered removed prevented : Bool) :
    reformTrialExemption true direction lawfulAct procedure true true
      recovered removed prevented = true := by
  simp [reformTrialExemption]

example : reformTrialExemption true false false false false false false false true = true := by decide
example : reformTrialExemption true false false false true false false false false = false := by decide
example : reformTrialExemption false true true true true true true true true = false := by decide
```

</details>

### [鞍山市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0)

索引公布日 2023-01-04，施行日 2023-01-04。

> 第四条　本市行政区域内的下列单位（以下统称单位）应当为其在职职工缴存住房公积金：
> （一）国家机关、事业单位；
> （二）国有企业、城镇集体企业；
> （三）城镇私营企业及其他城镇企业或者经济组织；
> （四）社会团体、民办非企业单位；
> （五）外国和港、澳、台以及外省、市的企业和其他组织常驻本市的分支机构或者代表机构。

[第 4 条 · 单位为在职职工缴存住房公积金 · 查看 Lean 形式化](鞍山市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位为在职职工缴存住房公积金。在本市行政区域内的列明单位应为在职职工缴存。第五项还要求外地或境外企业、组织的分支机构或者代表机构常驻本市。 -/
inductive UnitKind where
  | publicBody
  | stateOrUrbanCollectiveEnterprise
  | urbanEnterpriseOrEconomicOrganization
  | associationOrNonEnterpriseUnit
  | outsideBranchOrRepresentativeOffice
  | other

def coveredUnit (kind : UnitKind) (permanentlyBasedInCity : Bool) : Bool :=
  match kind with
  | .outsideBranchOrRepresentativeOffice => permanentlyBasedInCity
  | .other => false
  | _ => true

def mustContribute (kind : UnitKind) (inCity currentEmployee permanentlyBasedInCity : Bool) : Bool :=
  inCity && currentEmployee && coveredUnit kind permanentlyBasedInCity

theorem outsideOfficeCoverage (currentEmployee permanentlyBasedInCity : Bool) :
    mustContribute .outsideBranchOrRepresentativeOffice true currentEmployee permanentlyBasedInCity =
      (currentEmployee && permanentlyBasedInCity) := by
  rfl

example : mustContribute .outsideBranchOrRepresentativeOffice true true true = true := by decide
example : mustContribute .outsideBranchOrRepresentativeOffice true true false = false := by decide
example : mustContribute .publicBody true false false = false := by decide
```

</details>

> 第十六条　职工个人住房公积金月缴存额为职工缴存基数乘以职工住房公积金缴存比例。单位为职工缴存的住房公积金月缴存额为职工缴存基数乘以单位住房公积金缴存比例。

[第 16 条 · 职工与单位各自的住房公积金月缴存额 · 查看 Lean 形式化](鞍山市住房公积金管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工与单位各自的住房公积金月缴存额。分别以职工缴存基数乘以个人及单位缴存比例。比例由分子和正分母表示，结果保留为精确分数，条文未规定舍入。 -/
structure Rate where
  numerator : Nat
  denominator : Nat
  positive : 0 < denominator

def exactAmount (base : Nat) (rate : Rate) : Nat × Nat :=
  (base * rate.numerator, rate.denominator)

def monthlyContributions (base : Nat) (workerRate employerRate : Rate) :
    (Nat × Nat) × (Nat × Nat) :=
  (exactAmount base workerRate, exactAmount base employerRate)

theorem employerRateDoesNotChangeWorkerAmount (base : Nat) (worker first second : Rate) :
    (monthlyContributions base worker first).1 = (monthlyContributions base worker second).1 ∧
    (monthlyContributions base worker second).2 = exactAmount base second := by
  exact ⟨rfl, rfl⟩

example : monthlyContributions 5000 ⟨7, 100, by decide⟩ ⟨12, 100, by decide⟩ =
    ((35000, 100), (60000, 100)) := by decide
example : monthlyContributions 5000 ⟨7, 100, by decide⟩ ⟨12, 100, by decide⟩ ≠
    ((60000, 100), (35000, 100)) := by decide
```

</details>

> 第十八条　新参加工作的职工从参加工作的第二个月开始缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。
> 单位新调入的职工从调入单位发放工资之日起缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。

[第 18 条 · 新参加工作及新调入职工的起缴与金额 · 查看 Lean 形式化](鞍山市住房公积金管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新参加工作及新调入职工的起缴与金额。新参加工作从第二个月起缴；新调入从调入单位发放工资之日起缴。起缴后的月额为本人当月工资乘个人比例，以精确分数表示，月份和日期使用同一时间尺度内的顺序值。 -/
def newWorkerAmount (employmentMonth currentMonth wage : Nat) (rate : Rate) :
    Option (Nat × Nat) :=
  if employmentMonth < currentMonth then some (exactAmount wage rate) else none

def transferWorkerAmount (firstPayrollDay currentDay wage : Nat) (rate : Rate) :
    Option (Nat × Nat) :=
  if firstPayrollDay ≤ currentDay then some (exactAmount wage rate) else none

theorem contributionStartBoundaries (month day wage : Nat) (rate : Rate) :
    newWorkerAmount month month wage rate = none ∧
    transferWorkerAmount day day wage rate = some (exactAmount wage rate) := by
  simp [newWorkerAmount, transferWorkerAmount]

example : newWorkerAmount 5 6 4000 ⟨8, 100, by decide⟩ = some (32000, 100) := by decide
example : newWorkerAmount 5 5 4000 ⟨8, 100, by decide⟩ = none := by decide
example : transferWorkerAmount 20 20 6000 ⟨8, 100, by decide⟩ = some (48000, 100) := by decide
example : transferWorkerAmount 20 19 6000 ⟨8, 100, by decide⟩ = none := by decide
```

</details>

> 第四十条　违反本条例的规定，采取伪造凭证等欺骗手段提取住房公积金的，由市管理中心追回。

[第 40 条 · 市管理中心追回欺骗提取的住房公积金 · 查看 Lean 形式化](鞍山市住房公积金管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市管理中心追回欺骗提取的住房公积金。违反本条例并通过伪造凭证等欺骗手段实际提取住房公积金的，由市管理中心追回。 -/
def cityCenterRecovery (violatesRegulation fraudulentMeans actualWithdrawal : Bool) : Bool :=
  violatesRegulation && fraudulentMeans && actualWithdrawal

theorem recoveryRequiresWithdrawal (violation fraud : Bool) :
    cityCenterRecovery violation fraud false = false := by
  simp [cityCenterRecovery]

example : cityCenterRecovery true true true = true := by decide
example : cityCenterRecovery true false true = false := by decide
example : cityCenterRecovery true true false = false := by decide
```

</details>

### [鞍山市促进中小企业发展条例](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329)

索引公布日 2023-01-04，施行日 2023-01-04。

> 第十四条　法律、行政法规没有明令禁止进入的行业和领域以及国家承诺对外开放的行业和领域，中小企业均可以平等进入。

[第 14 条 · 中小企业平等进入 · 查看 Lean 形式化](鞍山市促进中小企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小企业平等进入。中小企业在未被法律和行政法规明令禁止进入，或者国家承诺对外开放的行业和领域享有平等进入资格 -/
def mayEnterEqually (isSme prohibitedByLaw prohibitedByAdministrativeRegulation
    openingCommitment : Bool) : Bool :=
  isSme && (!(prohibitedByLaw || prohibitedByAdministrativeRegulation) ||
    openingCommitment)

theorem openingCommitmentAllowsEqualEntry (byLaw byRegulation : Bool) :
    mayEnterEqually true byLaw byRegulation true = true := by
  cases byLaw <;> cases byRegulation <;> rfl

example : mayEnterEqually true false false false = true := rfl
example : mayEnterEqually true false true false = false := rfl
example : mayEnterEqually false false false true = false := rfl
```

</details>

### [鞍山市劳动争议调解条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8)

国家库快照版本 4028abcc61277793016127fbf4b83ce8。

> 第九条　企业劳动争议调解委员会由职工代表和企业代表组成，代表人数为三人以上的单数。职工代表由工会成员担任或者由全体职工推举产生，企业代表由企业负责人指定。企业代表人数不得超过调解委员会成员总数的三分之一，女职工人数较多的单位，调解委员会成员中应当有女职工代表。企业劳动争议调解委员会主任由工会成员或者双方推举的人员担任。
> 企业劳动争议调解委员会接受用人单位所在市、县（市）区总工会和劳动争议仲裁机构的指导。

[第 9 条 · 企业劳动争议调解委员会组成 · 查看 Lean 形式化](鞍山市劳动争议调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业劳动争议调解委员会组成。人数为三人以上的单数，企业代表不超过总人数三分之一，女职工较多时须有女职工代表。 -/
def validMediationCommittee (workers enterprise : Nat)
    (manyWomen hasWomanWorkerRepresentative : Bool) : Bool :=
  let total := workers + enterprise
  (decide (3 ≤ total)) && (total % 2 == 1) &&
    (decide (3 * enterprise ≤ total)) &&
    (!manyWomen || hasWomanWorkerRepresentative)

theorem twoOfFiveExceedsEnterpriseLimit (manyWomen hasWoman : Bool) :
    validMediationCommittee 3 2 manyWomen hasWoman = false := by
  cases manyWomen <;> cases hasWoman <;> decide

example : validMediationCommittee 2 1 true true = true := by decide
example : validMediationCommittee 2 1 true false = false := by decide
```

</details>

### [鞍山市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd)

索引公布日 2014-05-12。

> 第四十二条　未经规划条件核实或者经核实不符合规划条件的建设工程，建设单位（个人）不得组织竣工验收和投入使用，建设主管部门和其他有关部门不得办理竣工验收备案，房产管理部门不得办理房屋产权登记手续。

[第 42 条 · 建设工程的规划核实 · 查看 Lean 形式化](鞍山市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程的规划核实。未经规划条件核实，或者经核实不符合规划条件，触发本条所列限制。 -/
inductive PlanningVerification where
  | unverified | nonconforming | conforming

def barsCompletionAndRegistration : PlanningVerification → Bool
  | .unverified | .nonconforming => true
  | .conforming => false

theorem conforming_verification_avoids_bar (status : PlanningVerification)
    (h : status = .conforming) : barsCompletionAndRegistration status = false := by
  subst status
  rfl

example : barsCompletionAndRegistration .unverified = true := by rfl
example : barsCompletionAndRegistration .nonconforming = true := by rfl
example : barsCompletionAndRegistration .conforming = false := by rfl
```

</details>

### [鞍山市城市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43)

2024年5月20日公布，2024年7月1日施行。

> 第十二条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证住宅用户的卧室、起居室（厅）昼夜温度不低于十八摄氏度，其他部位的温度应当符合设计规范标准要求。
> 非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。

[第 12 条 · 第一款（住宅用户卧室、起居室的最低温度） · 查看 Lean 形式化](鞍山市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只考察住宅的卧室和起居室。室温以十分之一摄氏度为单位。
单次读数达到最低温度并不能证明昼夜达标。 -/
def belowMinimum (heatingSeason forceMajeure userCause : Bool) (temperature : Int) : Prop :=
  heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ ¬ (180 ≤ temperature)

theorem below_minimum_iff (heatingSeason forceMajeure userCause : Bool) (temperature : Int) :
    belowMinimum heatingSeason forceMajeure userCause temperature ↔
      heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ temperature < 180 := by
  simp [belowMinimum]

example : belowMinimum true false false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false false 180 := by simp [belowMinimum]
example : ¬ belowMinimum true true false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false true 179 := by simp [belowMinimum]
example : ¬ belowMinimum false false false 179 := by simp [belowMinimum]
```

</details>

### [鞍山市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285)

索引公布日 2023-01-04，施行日 2023-01-04。

> 第十三条　任何单位和个人因建设等需要在沿街设置临时建筑物或其它设施的，必须按规定的造型和指定的地点设置，由市容和环境卫生行政主管部门、公安交通管理部门核发临时占道许可证，交纳占道费后，方可施工。
> 经批准设置的临时建筑物，须按市容和环境卫生行政主管部门规定的标准和要求进行景点式美化，保持其整洁完好。不准超占面积或在外设置柜台、堆放物品。

[第 13 条 · 沿街临时设施施工前置条件 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿街临时设施施工前置条件。按规定造型、在指定地点设置，取得临时占道许可证并缴纳占道费后方可施工。 -/
def canStartTemporaryWork (requiredDesign designatedLocation permitIssued occupationFeePaid : Bool) :
    Bool :=
  requiredDesign && designatedLocation && permitIssued && occupationFeePaid

theorem unpaid_occupation_fee_blocks_work (design location permit : Bool) :
    canStartTemporaryWork design location permit false = false := by
  simp [canStartTemporaryWork]

example : canStartTemporaryWork true true true true = true := by decide
example : canStartTemporaryWork true true false true = false := by decide
```

</details>

> 第十六条　经批准设置的机动车、非机动车停（存）车场，要设立明显界限标志，场内车辆摆放整齐。

[第 16 条 · 获批停车存车场的标界和车辆摆放 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获批停车存车场的标界和车辆摆放。经批准设置的机动车或非机动车停车场设明显界限并整齐摆放车辆 -/
def approvedParkingLotOrganization (approvedParkingLot visibleBoundaries orderlyVehicles : Bool) : Bool :=
  approvedParkingLot && visibleBoundaries && orderlyVehicles

theorem approvedParkingLotOrganizationBoundary :
    approvedParkingLotOrganization true true true = true ∧ approvedParkingLotOrganization true true false = false := by decide

example : approvedParkingLotOrganization true true true = true := by decide
example : approvedParkingLotOrganization true true false = false := by decide
```

</details>

> 第十八条　道路两侧的草坪、花坛、街心游园、植物小品及其它绿化设施应保持美观完好，缺株枯死或设施破损的，产权单位和责任单位应及时补植、修整。

[第 18 条 · 道路绿化缺损修复义务 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路绿化缺损修复义务。道路两侧绿化设施缺株枯死或破损时产权和责任单位及时补植修整 -/
def roadsideLandscapeRepairRequired (roadsideLandscape deadOrMissingPlants damagedFacility responsibleOrOwnerUnit : Bool) : Bool :=
  roadsideLandscape && (deadOrMissingPlants || damagedFacility) && responsibleOrOwnerUnit

theorem roadsideLandscapeRepairRequiredBoundary :
    roadsideLandscapeRepairRequired true true true true = true ∧ roadsideLandscapeRepairRequired true true true false = false := by decide

example : roadsideLandscapeRepairRequired true true true true = true := by decide
example : roadsideLandscapeRepairRequired true true true false = false := by decide
```

</details>

> 第二十七条　清掏下水道、工程井、窨井的单位，应将污物立即运走；安装电柱、标志杆、广告牌等产生的残土，安装单位或个人应及时清除；栽植、整修树木花草遗留的渣土、枝叶等，栽植、整修单位应当天清除。

[第 27 条 · 三类作业的清除时限 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类作业的清除时限。清掏井道的污物应立即运走，安装作业残土应及时清除，栽植整修遗留物应当天清除。 -/
inductive MunicipalWork where
  | wellCleaning | fixtureInstallation | gardening

def removalOnTime (work : MunicipalWork) (immediate timely sameDay : Bool) : Bool :=
  match work with
  | .wellCleaning => immediate
  | .fixtureInstallation => timely
  | .gardening => sameDay

theorem well_waste_requires_immediate_removal (timely sameDay : Bool) :
    removalOnTime .wellCleaning false timely sameDay = false := rfl

example : removalOnTime .gardening false false true = true := by decide
example : removalOnTime .wellCleaning false true true = false := by decide
```

</details>

> 第三十二条　鞍山市城市市区内各医院、屠宰、生物制品厂等单位的含细菌病毒垃圾，必须由市有毒有菌垃圾焚烧管理站统一清运和焚烧处理，并按规定交纳清运、焚烧处理费。县人民政府应根据当地实际，采取措施，对含细菌病毒的垃圾进行统一处理。

[第 32 条 · 市区所列单位的统一清运处理费 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区所列单位的统一清运处理费。鞍山市城市市区的所列单位就其管理范围内的垃圾依法缴纳清运处理费用 -/
def regulatedSanitationWasteFee (urbanArea listedUnit coveredWaste removalOrDisposalFeeUnderRules : Bool) : Bool :=
  urbanArea && listedUnit && coveredWaste && removalOrDisposalFeeUnderRules

theorem regulatedSanitationWasteFeeBoundary :
    regulatedSanitationWasteFee true true true true = true ∧ regulatedSanitationWasteFee true true true false = false := by decide

example : regulatedSanitationWasteFee true true true true = true := by decide
example : regulatedSanitationWasteFee true true true false = false := by decide
```

</details>

> 第三十三条　各单位的厕所和化粪池要及时清掏、清扫，无清掏能力的，可委托市容和环境卫生行政主管部门有偿服务。医疗单位的粪便，必须进行无害化处理，经市容和环境卫生行政主管部门、卫生防疫部门鉴定后方可排放。
> 掏运粪便的人员与车辆要服从管理，做到及时清掏，作业现场要清理干净，保持粪便清运车整洁。
> 任何单位和个人都不准在市区内擅自设置临时垃圾排放场和储粪点。

[第 33 条 · 限制擅设市区临时垃圾排放和储粪点 · 查看 Lean 形式化](鞍山市城市市容和环境卫生管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制擅设市区临时垃圾排放和储粪点。单位和个人未经允许不得在市区设置条列场点 -/
def unauthorizedUrbanDisposalSiteProhibited (withinUrbanArea unitOrPerson temporaryDump wasteStorageSite authorized : Bool) : Bool :=
  withinUrbanArea && unitOrPerson && (temporaryDump || wasteStorageSite) && !authorized

theorem unauthorizedUrbanDisposalSiteProhibitedBoundary :
    unauthorizedUrbanDisposalSiteProhibited true true true true false = true ∧ unauthorizedUrbanDisposalSiteProhibited true true true true true = false := by decide

example : unauthorizedUrbanDisposalSiteProhibited true true true true false = true := by decide
example : unauthorizedUrbanDisposalSiteProhibited true true true true true = false := by decide
```

</details>

### [鞍山市城市房产管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a)

国家库快照版本 4028abcc61277793016127fa61f03b2a。

> 第十六条　承租公有住宅房屋，承租人在租赁期限内外迁或死亡，其共同居住两年以上的家庭成员有本市常住户口，在不超过本人住房限额标准的情况下，根据相应的政策，可以申请办理更名手续。

[第 16 条 · 公有住宅承租人更名申请 · 查看 Lean 形式化](鞍山市城市房产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公有住宅承租人更名申请。承租期内原承租人外迁或死亡时，共同居住满两年、有本市常住户口、未超过本人住房限额且符合相应政策的家庭成员可申请更名。 -/
def canRequestPublicHousingRename (publicHome withinLease movedOut deceased familyMember : Bool)
    (yearsTogether : Nat) (localRegistration withinHousingLimit policyAllows : Bool) : Bool :=
  publicHome && withinLease && (movedOut || deceased) && familyMember &&
    decide (2 ≤ yearsTogether) && localRegistration && withinHousingLimit && policyAllows

theorem less_than_two_years_blocks_renaming
    (years : Nat) (h : years < 2) (registration limit policy : Bool) :
    canRequestPublicHousingRename true true false true true years registration limit policy =
      false := by
  simp [canRequestPublicHousingRename, Nat.not_le.mpr h]

example : canRequestPublicHousingRename true true false true true 2 true true true = true := by decide
example : canRequestPublicHousingRename true true true false true 1 true true true = false := by decide
```

</details>

> 第二十一条　凡商品住房和公有住房出售后都应当建立"住宅共用部位、共用设施设备维修基金"。
> "住宅共用部位、共用设施设备维修基金"专项用于住宅共用部位、共用设施设备保修期满后的大修、更新、改造。

[第 21 条 · 住宅维修基金专项用途 · 查看 Lean 形式化](鞍山市城市房产管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅维修基金专项用途。商品住房和公有住房出售后建立维修基金，专项用于共用部位或共用设施设备保修期满后的大修、更新、改造。 -/
inductive CommonRepairWork where
  | majorOverhaul | renewal | renovation | routineRepair

def eligibleFundUse (sharedPart sharedEquipment warrantyExpired : Bool)
    (work : CommonRepairWork) : Bool :=
  (sharedPart || sharedEquipment) && warrantyExpired &&
    (match work with
     | .majorOverhaul | .renewal | .renovation => true
     | .routineRepair => false)

theorem warranty_must_expire_before_fund_use (part equipment : Bool) (work : CommonRepairWork) :
    eligibleFundUse part equipment false work = false := by
  simp [eligibleFundUse]

example : eligibleFundUse false true true .renewal = true := by decide
example : eligibleFundUse true false true .routineRepair = false := by decide
```

</details>

> 第三十八条　违反本条例第二十三条、第二十四条、第二十五条规定造成房屋设施损坏或严重影响房屋安全的，由房产行政主管部门责令责任人赔偿损失，并处以房产价值5%\~10%的罚款。

[第 38 条 · 赔偿及房产价值比例罚款 · 查看 Lean 形式化](鞍山市城市房产管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿及房产价值比例罚款。违反第二十三至二十五条之一造成房屋设施损坏或严重影响安全的，责令赔偿并处房产价值百分之五至十罚款 -/
def propertyDamageFineEligible (listedViolation damageOrSeriousHazard : Bool) (ratePerMille : Nat) : Bool :=
  listedViolation && damageOrSeriousHazard && decide (50 ≤ ratePerMille ∧ ratePerMille ≤ 100)

theorem propertyFineRateBounds :
    propertyDamageFineEligible true true 50 = true ∧
    propertyDamageFineEligible true true 100 = true ∧
    propertyDamageFineEligible true true 101 = false := by decide

example : propertyDamageFineEligible true true 75 = true := by decide
example : propertyDamageFineEligible true false 75 = false := by decide
```

</details>

> 第四十四条　海城市、台安县、岫岩满族自治县参照执行本条例。

[第 44 条 · 参照执行的行政区 · 查看 Lean 形式化](鞍山市城市房产管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行的行政区。海城市、台安县及岫岩满族自治县参照执行本条例 -/
inductive ReferenceTerritory where
  | haicheng | taian | xiuyan | other

def propertyRegulationAppliesByReference : ReferenceTerritory → Bool
  | .other => false
  | _ => true

theorem propertyReferenceTerritory :
    propertyRegulationAppliesByReference .taian = true ∧
    propertyRegulationAppliesByReference .other = false := by decide

example : propertyRegulationAppliesByReference .haicheng = true := by decide
example : propertyRegulationAppliesByReference .other = false := by decide
```

</details>

### [鞍山市城镇燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0)

索引公布日 2021-04-19，施行日 2021-05-01。

> 第十五条　在市政燃气管网覆盖范围内，除具有应急调峰储备功能的供气设施外，不得新建瓶组站、供应站、气化站等区域性供气设施，已建成的区域性供气设施，燃气经营许可期满后，应当停止使用。

[第 15 条 · 市政燃气管网覆盖范围内的区域性供气设施 · 查看 Lean 形式化](鞍山市城镇燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政燃气管网覆盖范围内的区域性供气设施。覆盖范围内的新建区域性供气设施受禁止，应急调峰储备设施属于新建限制的例外。 -/
def barsNewRegionalSupplyFacility (withinCoverage reserveFunction : Bool) : Bool :=
  withinCoverage && !reserveFunction

theorem reserve_function_exempts_new_construction (withinCoverage : Bool) :
    barsNewRegionalSupplyFacility withinCoverage true = false := by
  cases withinCoverage <;> rfl

example : barsNewRegionalSupplyFacility true false = true := by rfl
example : barsNewRegionalSupplyFacility true true = false := by rfl
example : barsNewRegionalSupplyFacility false false = false := by rfl
```

</details>

### [鞍山市城镇绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9)

索引公布日 2018-12-05，施行日 2019-01-01。

> 第三十条　符合下列条件之一的树木，经城镇绿化行政主管部门批准，树木所有者应当及时砍伐、更新、移植；按照有关规定需要缴纳补偿费的，还应当缴纳补偿费：
> （一）树木发生严重病虫害，已无法挽救或者自然枯死的；
> （二）树木严重倾斜，妨碍交通或者危及人身、建筑物或其他设施安全的；
> （三）树龄、树貌已达到更新期的；
> （四）发生检疫性病虫害，可能危及其他植物的；
> （五）因树木生长抚育需要的；
> （六）建设工程用地范围内无法保留的；
> （七）法律、法规规定的其他情形。

[第 30 条 · 符合列举情形并经主管部门批准的树木及其所有者 · 查看 Lean 形式化](鞍山市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合列举情形并经主管部门批准的树木及其所有者。严重病虫害无法挽救或自然枯死、严重倾斜且有法定影响、达到更新期、检疫性病虫害可能危及其他植物、抚育需要、工程用地内无法保留或法律法规规定的其他情形，任一项可满足情形门槛。经批准后触发及时处置义务，按有关规定需缴费的还须缴费。 -/
structure TreeConditionFacts where
  severeUnrecoverablePestOrDisease : Bool
  naturallyDead : Bool
  severelyLeaning : Bool
  obstructsTrafficOrEndangersSafety : Bool
  dueForRenewal : Bool
  quarantinePestOrDisease : Bool
  mayEndangerOtherPlants : Bool
  cultivationNeeds : Bool
  cannotRetainOnProjectSite : Bool
  otherStatutoryCondition : Bool

def treeEligibleForAction (facts : TreeConditionFacts) : Bool :=
  facts.severeUnrecoverablePestOrDisease || facts.naturallyDead ||
    (facts.severelyLeaning && facts.obstructsTrafficOrEndangersSafety) ||
    facts.dueForRenewal || (facts.quarantinePestOrDisease && facts.mayEndangerOtherPlants) ||
    facts.cultivationNeeds || facts.cannotRetainOnProjectSite || facts.otherStatutoryCondition

def treeOwnerActionRequired (facts : TreeConditionFacts) (approved : Bool) : Bool :=
  treeEligibleForAction facts && approved

def treeOwnerFeeRequired (facts : TreeConditionFacts) (approved feeRequiredByRules : Bool) : Bool :=
  treeOwnerActionRequired facts approved && feeRequiredByRules

theorem approvedEligibleTreeRequiresBothWhenFeeApplicable (facts : TreeConditionFacts)
    (eligible : treeEligibleForAction facts = true) :
    treeOwnerActionRequired facts true = true ∧ treeOwnerFeeRequired facts true true = true := by
  simp [treeOwnerFeeRequired, treeOwnerActionRequired, eligible]

example : treeOwnerFeeRequired
    ⟨false, true, false, false, false, false, false, false, false, false⟩ true true = true := by decide
example : treeOwnerActionRequired
    ⟨false, false, true, false, false, false, false, false, false, false⟩ true = false := by decide
example : treeOwnerFeeRequired
    ⟨false, true, false, false, false, false, false, false, false, false⟩ false true = false := by decide
```

</details>

> 第三十七条　城镇绿地管理单位，必须加强责任区的护林防火工作，落实安全防范措施，及时发现和消除隐患，杜绝火灾事故的发生。

[第 37 条 · 城镇绿地管理单位及其责任区 · 查看 Lean 形式化](鞍山市城镇绿化条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿地管理单位及其责任区。管理单位须在责任区加强护林防火、落实防范措施并及时发现和消除隐患，以防止火灾事故。 -/
def greenSpaceFirePreventionCompliance
    (forestFireWorkStrengthened precautionsImplemented
      hazardsIdentifiedPromptly hazardsRemovedPromptly : Bool) : Bool :=
  forestFireWorkStrengthened && precautionsImplemented &&
    hazardsIdentifiedPromptly && hazardsRemovedPromptly

theorem failureToRemoveHazardsDefeatsFirePreventionCompliance
    (forestFireWorkStrengthened precautionsImplemented : Bool) :
    greenSpaceFirePreventionCompliance forestFireWorkStrengthened precautionsImplemented true false =
      false := by
  simp [greenSpaceFirePreventionCompliance]

example : greenSpaceFirePreventionCompliance true true true true = true := by decide
example : greenSpaceFirePreventionCompliance true true true false = false := by decide
```

</details>

### [鞍山市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8)

索引公布日 2022-04-29，施行日 2022-04-29。

> 第三十九条　违反本条例规定的行为，由生态环境主管部门及其他有关部门依照《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》及有关法律法规的规定予以处罚。
> 违法行为涉嫌构成犯罪，依法需要追究刑事责任的，应当移送司法机关。

[第 39 条 · 第二款 · 查看 Lean 形式化](鞍山市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。涉嫌构成犯罪且依法需要追究刑事责任的违法行为，应移送司法机关。 -/
def referralRequired (suspectedCrime criminalLiabilityRequired : Bool) : Bool :=
  suspectedCrime && criminalLiabilityRequired

theorem referralRequiredWhenBothConditionsHold (suspectedCrime criminalLiabilityRequired : Bool)
    (hs : suspectedCrime = true) (hl : criminalLiabilityRequired = true) :
    referralRequired suspectedCrime criminalLiabilityRequired = true := by
  simp [referralRequired, hs, hl]

example : referralRequired true true = true := by decide
example : referralRequired true false = false := by decide
```

</details>

### [鞍山市志愿服务条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208)

索引公布日 2020-05-18，施行日 2020-05-18。

> 第八条　每年3月5日当周为志愿服务宣传周。

[第 8 条 · 志愿服务宣传周 · 查看 Lean 形式化](鞍山市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务宣传周。按给定年度周历，以包含三月五日的一周为宣传周。 -/
def volunteerPublicityWeek (weekOfMarchFive week : Nat) : Bool :=
  week == weekOfMarchFive

theorem followingWeekExcluded (week : Nat) :
    volunteerPublicityWeek week (week + 1) = false := by
  simp [volunteerPublicityWeek, Nat.succ_ne_self]

example : volunteerPublicityWeek 10 10 = true := by decide
example : volunteerPublicityWeek 10 9 = false := by decide
```

</details>

> 第三十一条　国家机关、社会团体、企业事业单位、大专院校和其他组织在招录公务员、招聘员工、招生时，鼓励其在同等条件下优先录用、聘用、录取有良好表现的志愿者。

[第 31 条 · 招录、招聘及招生时的优先鼓励 · 查看 Lean 形式化](鞍山市志愿服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招录、招聘及招生时的优先鼓励。在同等条件下，鼓励优先选择表现良好的志愿者。 -/
def encouragedVolunteerPreference (equalConditions goodVolunteerRecord : Bool) : Bool :=
  equalConditions && goodVolunteerRecord

theorem equalConditionsRequiredForPreference (record : Bool) :
    encouragedVolunteerPreference false record = false := rfl

example : encouragedVolunteerPreference true true = true := by decide
example : encouragedVolunteerPreference true false = false := by decide
```

</details>

> 第三十五条　建立志愿服务时间储蓄和回馈制度，志愿者需要帮助时，可按本人志愿服务累计时间换取适当时间的回馈服务。

[第 35 条 · 按累计志愿服务时间换取回馈服务 · 查看 Lean 形式化](鞍山市志愿服务条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按累计志愿服务时间换取回馈服务。志愿者需要帮助且有累计服务时间时，可以按照累计时间申请适当的回馈服务。 -/
def mayRequestReturnService (needsHelp : Bool) (accumulatedHours : Nat) : Bool :=
  needsHelp && (accumulatedHours > 0)

theorem needForHelpRequired (hours : Nat) :
    mayRequestReturnService false hours = false := rfl

example : mayRequestReturnService true 4 = true := by decide
example : mayRequestReturnService true 0 = false := by decide
```

</details>

> 第三十六条　违反本条例规定，利用志愿服务组织名义、志愿者身份、志愿服务标识进行营利性活动的，由民政、市场监管、公安等部门按照各自职责予以制止，并依法追究法律责任;构成犯罪的，依法追究刑事责任。

[第 36 条 · 利用志愿服务名义等开展营利活动的制止 · 查看 Lean 形式化](鞍山市志愿服务条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用志愿服务名义等开展营利活动的制止。违法利用志愿服务组织名义、志愿者身份或标识开展营利活动，由有职责的部门制止。 -/
def stopVolunteerMisuse (nameUsed identityUsed markUsed forProfit hasJurisdiction : Bool) :
    Bool :=
  (nameUsed || identityUsed || markUsed) && forProfit && hasJurisdiction

theorem forProfitUseOfMarkTriggersIntervention :
    stopVolunteerMisuse false false true true true = true := rfl

example : stopVolunteerMisuse true false false true true = true := by decide
example : stopVolunteerMisuse false true false false true = false := by decide
```

</details>

### [鞍山市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第四条　扬尘污染防治遵循政府主导、污染者负责、部门监管、属地管理、防治结合、协同控制、公众参与的原则。

[第 4 条 · 扬尘污染防治原则 · 查看 Lean 形式化](鞍山市扬尘污染防治条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治原则。防治工作遵循政府主导、污染者负责、部门监管、属地管理、防治结合、协同控制和公众参与。 -/
def dustControlPrinciples (governmentLead polluterResponsible agencyOversight territorialManagement
    preventionAndControl coordinatedControl publicParticipation : Bool) : Bool :=
  governmentLead && polluterResponsible && agencyOversight && territorialManagement &&
    preventionAndControl && coordinatedControl && publicParticipation

theorem polluterResponsibilityIsRequired (polluter : Bool) :
    dustControlPrinciples true polluter true true true true true = polluter := by
  cases polluter <;> rfl

example : dustControlPrinciples true true true true true true true = true := by decide
example : dustControlPrinciples true true true true true true false = false := by decide
```

</details>

> 第二十二条　建（构）筑物拆除施工，除遵守本条例第二十一条规定外，还应当遵守下列防尘规定：
> （一）拆除房屋或者进行房屋爆破，应当对被拆除或者被爆破的房屋采取洒水或者喷淋等防尘措施；人工拆除房屋时，实行洒水或者喷淋措施可能导致房屋结构疏松而危及施工人员安全的除外；
> （二）建筑垃圾应当集中堆放，不得在工地围挡外堆放；建筑垃圾清运、装卸作业时应当采取洒水、喷淋等抑尘措施。

[第 22 条 · 第二项的拆除施工建筑垃圾管理 · 查看 Lean 形式化](鞍山市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的拆除施工建筑垃圾管理。拆除施工建筑垃圾集中堆放且不得放到工地围挡外，清运或装卸时采取抑尘措施。 -/
def meetsDemolitionWasteRequirements
    (centralized outsideBarrier transporting loadingOrUnloading suppressed : Bool) : Bool :=
  centralized && !outsideBarrier &&
    (!(transporting || loadingOrUnloading) || suppressed)

theorem handling_without_suppression_fails
    (centralized outsideBarrier transporting loadingOrUnloading : Bool)
    (h : (transporting || loadingOrUnloading) = true) :
    meetsDemolitionWasteRequirements centralized outsideBarrier transporting
      loadingOrUnloading false = false := by
  unfold meetsDemolitionWasteRequirements
  rw [h]
  simp

example : meetsDemolitionWasteRequirements true false true false true = true := by rfl
example : meetsDemolitionWasteRequirements true false false true false = false := by rfl
example : meetsDemolitionWasteRequirements true true false false false = false := by rfl
```

</details>

### [鞍山市政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8)

索引公布日 2025-12-17，施行日 2026-01-01。

> 第三条　热线工作坚持以人民为中心，遵循党委领导、政府负责、部门协同、社会参与、主动治理、高效快捷的原则。

[第 3 条 · 热线工作原则 · 查看 Lean 形式化](鞍山市政务服务便民热线条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线工作原则。热线工作以人民为中心，并遵循党委领导、政府负责、部门协同、社会参与、主动治理和高效快捷原则。 -/
def hotlinePrinciples
    (peopleCentered partyLeadership governmentResponsibility departmentCoordination
      socialParticipation proactiveGovernance promptEfficiency : Bool) : Bool :=
  peopleCentered && partyLeadership && governmentResponsibility && departmentCoordination &&
    socialParticipation && proactiveGovernance && promptEfficiency

theorem principlesNeedPromptEfficiency (prompt : Bool) :
    hotlinePrinciples true true true true true true prompt = prompt := rfl

example : hotlinePrinciples true true true true true true true = true := by decide
example : hotlinePrinciples true true true false true true true = false := by decide
```

</details>

> 第六条　市、县（市）区人民政府有关部门、县（市）区人民政府派出机构、乡镇人民政府、街道办事处以及承担公共服务职能的单位等是诉求事项的承办单位，依法履行诉求办理职责。

[第 6 条 · 热线诉求事项承办单位 · 查看 Lean 形式化](鞍山市政务服务便民热线条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线诉求事项承办单位。条文明示的各级部门、派出机构、乡镇政府、街道办事处及承担公共服务职能的单位，须依法办理其承办的诉求事项。“等”所含其他主体须另有认定。 -/
inductive UnitKind where
  | municipalDepartment | countyLevelDepartment | countyLevelDispatchedAgency
  | townshipGovernment | subdistrictOffice | publicServiceUnit | other

def lawfulProcessingDuty (kind : UnitKind) (otherwiseRecognized assigned : Bool) : Bool :=
  match kind with
  | .other => otherwiseRecognized && assigned
  | _ => assigned

theorem assignedPublicServiceUnitMustProcess (otherwiseRecognized : Bool) :
    lawfulProcessingDuty .publicServiceUnit otherwiseRecognized true = true := rfl

example : lawfulProcessingDuty .countyLevelDispatchedAgency false true = true := by decide
example : lawfulProcessingDuty .other false true = false := by decide
example : lawfulProcessingDuty .townshipGovernment false false = false := by decide
```

</details>

> 第十三条　热线诉求办理实行工单运行管理制度。热线工作人员应当认真听取诉求人陈述，使用规范用语耐心解答，引导诉求人明确诉求内容，全面、准确记录诉求提出时间、诉求事项、联系方式、保密事项等要素，形成诉求工单，并为诉求人查询办理进度和办理结果提供便利。
> 对热线工作人员态度生硬、作风粗暴、敷衍塞责等不规范的服务行为，诉求人有权投诉举报。

[第 13 条 · 热线诉求工单列明的记录要素 · 查看 Lean 形式化](鞍山市政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线诉求工单列明的记录要素。聚焦条文明列的四项，工单记录包括诉求提出时间、诉求事项、联系方式和保密事项。 -/
def listedWorkOrderFieldsComplete (time matter contact confidentiality : Bool) : Bool :=
  time && matter && contact && confidentiality

theorem missingContactPreventsCompleteRecord (time matter confidentiality : Bool) :
    listedWorkOrderFieldsComplete time matter false confidentiality = false := by
  simp [listedWorkOrderFieldsComplete]

example : listedWorkOrderFieldsComplete true true true true = true := by decide
example : listedWorkOrderFieldsComplete true true false true = false := by decide
```

</details>

### [鞍山市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7)

索引公布日 2025-01-10，施行日 2025-03-01。

> 第十八条　市、县（市）气象主管机构及其所属的气象台站应当提升短时临近灾害性天气的预报预警能力，应用人工智能、大数据、数值预报等技术，分区制作动态实时灾害性天气警报和气象灾害预警信号，提高灾害性天气预报、警报的准确率和时效性。

[第 18 条 · 气象预报预警职责 · 查看 Lean 形式化](鞍山市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象预报预警职责。市、县及县级市气象主管机构和所属气象台站须提升短时临近预报预警能力，应用技术分区制作动态实时警报与预警信号，并提高预报和警报的准确率、时效性 -/
inductive WeatherBody where
  | cityAuthority | countyAuthority | countyLevelCityAuthority
  | stationAffiliatedWithCity | stationAffiliatedWithCounty
  | stationAffiliatedWithCountyLevelCity | other

def isResponsibleBody : WeatherBody → Bool
  | .other => false
  | _ => true

structure WarningMeasures where
  improvesNowcastingAndWarning : Bool
  appliesForecastingTechnology : Bool
  makesDynamicRealTimeRegionalWeatherAlerts : Bool
  makesDynamicRealTimeRegionalDisasterSignals : Bool
  improvesForecastAndAlertAccuracy : Bool
  improvesForecastAndAlertTimeliness : Bool

def fulfillsWarningDuty (body : WeatherBody) (measures : WarningMeasures) : Bool :=
  !isResponsibleBody body ||
    (measures.improvesNowcastingAndWarning &&
     measures.appliesForecastingTechnology &&
     measures.makesDynamicRealTimeRegionalWeatherAlerts &&
     measures.makesDynamicRealTimeRegionalDisasterSignals &&
     measures.improvesForecastAndAlertAccuracy &&
     measures.improvesForecastAndAlertTimeliness)

theorem missingRegionalSignalsLeavesDutyUnfulfilled (body : WeatherBody)
    (measures : WarningMeasures) (responsible : isResponsibleBody body = true)
    (missing : measures.makesDynamicRealTimeRegionalDisasterSignals = false) :
    fulfillsWarningDuty body measures = false := by
  simp [fulfillsWarningDuty, responsible, missing]

example : fulfillsWarningDuty .stationAffiliatedWithCountyLevelCity
    ⟨true, true, true, true, true, true⟩ = true := rfl
example : fulfillsWarningDuty .countyAuthority
    ⟨true, true, true, false, true, true⟩ = false := rfl
```

</details>

### [鞍山市水土保持条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd)

索引公布日 2023-01-04，施行日 2023-01-04。

> 第一条　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、泥石流、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展，依据《中华人民共和国水土保持法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](鞍山市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。同时纳入防治流失与保护利用资源的目的 -/
def resourcePurposes (prevention treatment conservation reasonableUse : Bool) : Bool :=
  prevention && treatment && conservation && reasonableUse

theorem resourcePurposesAccepts : resourcePurposes true true true true = true := rfl

example : resourcePurposes true true true true = true := rfl
example : resourcePurposes true true true false = false := rfl
```

</details>

> 第八条　市、县水行政主管部门水土保持工作的职责：
> （一）宣传贯彻水土保持法律、法规，查处违反水土保持法律、法规行为；
> （二）组织编制、实施水土保持规划和年度计划；
> （三）审批和监督实施水土保持方案，验收水土保持工程设施；
> （四）组织研究、推广普及水土保持科学技术，培养水土保持专业人才,
> 提高水土保持科技化应用水平；
> （五）监测、报告水土流失状况及动态，建立健全水土保持档案；
> （六）依法收缴水土保持补偿费；
> （七）管理水土保持设备物资和资金使用。

[第 8 条 · 第二项 · 查看 Lean 形式化](鞍山市水土保持条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。主管部门组织编制并实施水土保持规划和年度计划 -/
def planningDuty (planDraft planApply annualDraft annualApply : Bool) : Bool :=
  planDraft && planApply && annualDraft && annualApply

theorem planningDutyAccepts : planningDuty true true true true = true := rfl

example : planningDuty true true true true = true := rfl
example : planningDuty true true false true = false := rfl
```

</details>

> 第十二条　禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的活动：
> （一）容易发生水土流失的沟壑边坡、沟头上部及山脊地带；
> （二）水库库区周边地带；
> （三）严重沙化区；
> （四）崩塌、滑坡危险区及泥石流易发区；
> （五）重大基础设施管理和保护范围；
> （六）湿地区域;
> （七）法律、法规规定的其他禁止区域。
> 前款所列区域的具体范围，由县（市）区人民政府划定并公告。

[第 12 条 · 第二款 · 查看 Lean 形式化](鞍山市水土保持条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。县（市）区人民政府划定并公告区域 -/
def designatedAndAnnounced (localGovernment designated announced : Bool) : Bool :=
  localGovernment && designated && announced

theorem designatedAndAnnouncedAccepts : designatedAndAnnounced true true true = true := rfl

example : designatedAndAnnounced true true true = true := rfl
example : designatedAndAnnounced true true false = false := rfl
```

</details>

> 第二十条　海城市东部山区和岫岩县以水源涵养、保土为主，加强坡耕地、蚕场、板栗园、参场、沟壑等治理，采取封育保护，严格控制矿山开发，采取预防保护、生态修复和综合治理措施。增强保持水土能力，加强沟头防护和治理，修筑各类工程和植物谷坊，稳坡阻滑，配套建设植物过滤带，推广沼气、太阳能综合利用等减少薪柴砍伐的新能源建设，控制泥石流灾害发生。

[第 20 条 · 治理重点 · 查看 Lean 形式化](鞍山市水土保持条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理重点。条文列举海城东部山区和岫岩县作为治理地区 -/
def priorityRegion (easternHaicheng xiuyan : Bool) : Bool :=
  easternHaicheng || xiuyan

theorem priorityRegionAccepts : priorityRegion false true = true := rfl

example : priorityRegion false true = true := rfl
example : priorityRegion false false = false := rfl
```

</details>

> 第二十六条　违反本条例规定，在容易发生水土流失的沟壑边坡、沟头上部及山脊地带，水库库区周边地带，严重沙化区，崩塌、滑坡危险区及泥石流易发区等禁止区域内，从事取土、挖砂、采石等活动造成水土流失的，由水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，并按照下列标准处罚：
> （一）对个人取土、挖砂、采石二十立方米以下的处一千元罚款；超过二十立方米的处每立方米五十元罚款，罚款最高不得超过一万元；
> （二）对单位取土、挖砂、采石二百立方米以下的处二万元罚款；超过二百立方米的处每立方米一百元罚款，罚款最高不得超过二十万元。

[第 26 条 · 个人和单位罚款标准 · 查看 Lean 形式化](鞍山市水土保持条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人和单位罚款标准。按身份、体积分档并应用最高限额 -/
def fine (individual : Bool) (volume : Nat) : Nat :=
  if individual then
    if volume ≤ 20 then 1000 else min (volume * 50) 10000
  else
    if volume ≤ 200 then 20000 else min (volume * 100) 200000

theorem individualAboveThreshold : fine true 21 = 1050 := rfl

example : fine true 20 = 1000 := rfl
example : fine false 200 = 20000 := rfl
example : fine true 300 = 10000 := rfl
example : fine false 2500 = 200000 := rfl
```

</details>

> 第二十九条　本条例自2016年1月1日起施行。1997年5月16日鞍山市第十一届人民代表大会常务委员会第三十一次会议通过，1997年7月26日辽宁省第八届人民代表大会常委会第二十九次会议批准的《鞍山市实施〈中华人民共和国水土保持法〉规定》同时废止。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](鞍山市水土保持条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用年月日八位数比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromStart (date : Nat) : Bool := decide (20160101 ≤ date)

theorem startsOnDate : fromStart 20160101 = true := rfl

example : fromStart 20160101 = true := rfl
example : fromStart 20151231 = false := rfl
```

</details>

### [鞍山市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212)

索引公布日 2022-12-29，施行日 2023-06-01。

> 第三十七条　业主对其建筑物专有部分享有占有、使用、收益和处分的权利；对专有部分以外的共有部分享有共有和共同管理的权利，并承担相应的义务，不得以放弃权利为由不履行义务。
> 物业服务企业根据物业服务合同约定和有关法律、法规规定，利用物业管理区域内业主共有部分、共用设施设备进行经营的收入，去除合理成本后，收益归全体业主共同所有。

[第 37 条 · 第二款 · 查看 Lean 形式化](鞍山市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。物业服务企业依合同和有关法规范利用共有资源经营，合理成本扣除后的收益归全体业主共同所有。 -/
def jointProceeds (governedSharedPropertyBusiness : Bool) (revenue reasonableCosts : Nat) :
    Option Nat :=
  if governedSharedPropertyBusiness then some (revenue - reasonableCosts) else none

theorem jointProceedsAfterReasonableCosts (revenue costs : Nat)
    (h : costs < revenue) :
    ∃ surplus, jointProceeds true revenue costs = some surplus ∧ surplus + costs = revenue := by
  exact ⟨revenue - costs, rfl, Nat.sub_add_cancel (Nat.le_of_lt h)⟩

example : jointProceeds true 100 30 = some 70 := by decide
example : jointProceeds false 100 30 = none := by decide
```

</details>

> 第四十八条
> 违反本条例的规定，挪用专项维修资金的，由县级以上住房和城乡建设行政主管部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。

[第 48 条 · 行政执法中的并处罚款数额上限 · 查看 Lean 形式化](鞍山市物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法中的并处罚款数额上限。对违反本条例规定挪用专项维修资金的行为，主管部门可以并处挪用数额二倍以下的罚款。 -/
def fineWithinMisappropriationCap (amount fine : Nat) : Prop :=
  fine ≤ 2 * amount

theorem fineAboveTwiceAmountExceedsCap (amount fine : Nat) (h : 2 * amount < fine) :
    ¬ fineWithinMisappropriationCap amount fine := by
  exact Nat.not_le_of_gt h

example : fineWithinMisappropriationCap 250 500 := by
  unfold fineWithinMisappropriationCap
  decide
example : ¬ fineWithinMisappropriationCap 250 501 := by
  unfold fineWithinMisappropriationCap
  decide
```

</details>

> 第五十一条　本条例自2023年6月1日起施行。

[第 51 条 · 何时开始施行 · 查看 Lean 形式化](鞍山市物业管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。从2023年6月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def propertyManagementEffective (date : Nat) : Bool :=
  decide (20230601 ≤ date)

theorem propertyManagementEffectiveBoundary :
    propertyManagementEffective 20230601 = true ∧ propertyManagementEffective 20230531 = false := by decide

example : propertyManagementEffective 20230601 = true := by decide
example : propertyManagementEffective 20230531 = false := by decide
```

</details>

### [鞍山市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第四条　本市生活垃圾分为以下四类：
> （一）可回收物，是指未污染的适宜回收和资源利用的生活废弃物，主要包括纸类、塑料、玻璃、木材、金属和布料等；
> （二）有害垃圾，是指含有对人体健康或者自然环境造成直接危害或者潜在危害的生活废弃物，主要包括废电池、废电子产品、废灯管灯泡、废水银温度计、过期药品、过期日用化学品等；
> （三）厨余垃圾，是指易腐烂、含有有机质的生活废弃物，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等。主要包括食材废料、剩菜剩饭、骨头、菜根菜叶、果皮、废弃食用油脂等；
> （四）其他垃圾，是指除可回收物、有害垃圾和厨余垃圾外的生活废弃物。

[第 4 条 · 其他垃圾的剩余类别 · 查看 Lean 形式化](鞍山市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾的剩余类别。生活废弃物依其是否属于前三类确定能否归入其他垃圾。 -/
def isOtherHouseholdWaste (recyclable hazardous kitchen : Bool) : Bool :=
  !(recyclable || hazardous || kitchen)

theorem kitchenWasteExcludedFromOther (r h : Bool) :
    isOtherHouseholdWaste r h true = false := by cases r <;> cases h <;> decide

example : isOtherHouseholdWaste false false false = true := by decide
example : isOtherHouseholdWaste true false false = false := by decide
```

</details>

### [鞍山市矿山地质环境治理恢复条例](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750)

索引公布日 2020-04-16，施行日 2020-05-01。

> 第四条　矿山地质环境治理恢复应当坚持“谁开发谁保护、谁破坏谁治理、谁投资谁受益”的原则，建立“政府主导、政策扶持、社会参与、开发式治理、市场化运作”的工作机制。

[第 4 条 · 治理恢复的责任及受益原则 · 查看 Lean 形式化](鞍山市矿山地质环境治理恢复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理恢复的责任及受益原则。开发者负保护责任，破坏者负治理责任，投资者为受益者。 -/
def restorationRoles (developer damager investor : Bool) : Bool × Bool × Bool :=
  (developer, damager, investor)

theorem developer_and_damager_have_both_duties (investor : Bool) :
    (restorationRoles true true investor).1 = true ∧
    (restorationRoles true true investor).2.1 = true := by
  exact ⟨rfl, rfl⟩

example : restorationRoles true true true = (true, true, true) := by decide
example : restorationRoles false false true ≠ (true, false, true) := by decide
```

</details>

> 第十条　市、县（市）人民政府自然资源主管部门负责本行政区域内的矿山地质环境调查评价工作，并应当会同农业农村、生态环境、水利、财政、公安等部门，结合矿山地质环境调查评价结果，编制本行政区域内矿山地质环境治理恢复规划，由省自然资源厅、省林业和草原局联合组织专家评审通过后，报本级人民政府批准实施。

[第 10 条 · 矿山治理恢复规划的编制和批准程序 · 查看 Lean 形式化](鞍山市矿山地质环境治理恢复条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿山治理恢复规划的编制和批准程序。自然资源主管部门会同相关部门结合调查评价结果编制规划，由省自然资源厅和省林草局联合组织专家评审通过，再报本级人民政府批准实施。 -/
def restorationPlanMayProceed (basedOnSurvey jointlyPrepared jointlyOrganizedReview
    expertReviewPassed localGovernmentApproved : Bool) : Bool :=
  basedOnSurvey && jointlyPrepared && jointlyOrganizedReview &&
    expertReviewPassed && localGovernmentApproved

theorem expert_review_required_for_plan_implementation (survey preparation joint : Bool) :
    restorationPlanMayProceed survey preparation joint false true = false := by
  simp [restorationPlanMayProceed]

example : restorationPlanMayProceed true true true true true = true := by decide
example : restorationPlanMayProceed true true false true true = false := by decide
```

</details>

### [鞍山市矿山扬尘污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45)

索引公布日 2024-06-27，施行日 2024-07-01。

> 第十三条　本规定所称易产生扬尘物料是指：破碎后的菱镁矿（粉）、破碎后的滑石矿（粉）、破碎后的白云石、破碎后的铁矿石、破碎后的岩石、铁精粉、铁尾矿、煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、生石灰、烧结矿、球团矿、焦炭、矿渣粉、生料、矿渣、硅石、石灰石、熟料、水渣、钢渣、脱硫灰、除尘灰、渣土等。

[第 13 条 · 明确列举的物料 · 查看 Lean 形式化](鞍山市矿山扬尘污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明确列举的物料。区分明列物料与其余情形，对条文的开放列举不作穷尽认定 -/
inductive Material where
  | crushedMagnesite | crushedTalc | crushedDolomite | crushedIronOre
  | crushedRock | ironConcentrate | ironTailings | coal | coalGangue
  | coalSlag | coalAsh | cement | lime | gypsum | sandAndSoil | quicklime
  | sinter | pellets | coke | slagPowder | rawMeal | slag | silicaRock
  | limestone | clinker | granulatedSlag | steelSlag | desulfurizationAsh
  | collectedDust | spoil | other

def isExpresslyListed : Material → Bool
  | .other => false
  | _ => true

theorem crushedIronOreIsListed : isExpresslyListed .crushedIronOre = true := rfl

example : isExpresslyListed .ironTailings = true := rfl
example : isExpresslyListed .other = false := rfl
```

</details>

### [鞍山市社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6)

国家库快照版本 4028abcc61277793016127fbe2593cd6。

> 第一条　为了加强社会治安综合治理，维护社会和谐稳定，强化社会建设和管理，保障和促进全市经济社会发展，根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》和《辽宁省社会治安综合治理条例》等有关法律法规，结合我市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。纳入维护社会和谐稳定、强化社会建设和管理的目的 -/
def governancePurposes (stability development management : Bool) : Bool :=
  stability && development && management

theorem governancePurposesAccepts : governancePurposes true true true = true := rfl

example : governancePurposes true true true = true := rfl
example : governancePurposes true true false = false := rfl
```

</details>

> 第三条　社会治安综合治理是全社会长期的共同任务，应当动员和组织全社会的力量，运用政治、法律、行政、经济、文化、教育等多种手段，维护社会治安秩序，化解社会矛盾纠纷，预防和减少违法犯罪，促进社会建设和管理。

[第 3 条 · 工作组织 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作组织。认定全社会共同任务的范围和持续性 -/
def commonTask (societyWide longTerm : Bool) : Bool :=
  societyWide && longTerm

theorem commonTaskAccepts : commonTask true true = true := rfl

example : commonTask true true = true := rfl
example : commonTask true false = false := rfl
```

</details>

> 第四条　社会治安综合治理坚持打击和防范相结合、预防工作为主，专门机关和群众路线相结合、发动和依靠群众的方针，实行谁主管谁负责和属地管理原则。

[第 4 条 · 管理原则 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。实行主管负责和属地管理 -/
def managementPrinciples (responsibleAuthority territorial : Bool) : Bool :=
  responsibleAuthority && territorial

theorem managementPrinciplesAccepts : managementPrinciples true true = true := rfl

example : managementPrinciples true true = true := rfl
example : managementPrinciples false true = false := rfl
```

</details>

> 第六条　社会治安综合治理实行领导责任制，本地区、本部门、本单位主要领导对社会治安综合治理工作负全面责任，主管领导负直接责任。

[第 6 条 · 领导责任 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领导责任。主要领导负全面责任，主管领导负直接责任 -/
def leadersAssigned (principalOverall supervisingDirect : Bool) : Bool :=
  principalOverall && supervisingDirect

theorem leadersAssignedAccepts : leadersAssigned true true = true := rfl

example : leadersAssigned true true = true := rfl
example : leadersAssigned true false = false := rfl
```

</details>

> 第七条　机关、团体、企事业单位以及其他组织各负其责、密切配合、共同参与，确保社会治安综合治理措施的落实。

[第 7 条 · 组织协作 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织协作。组织各负其责、密切配合、共同参与 -/
def participation (responsibility cooperation participation : Bool) : Bool :=
  responsibility && cooperation && participation

theorem participationAccepts : participation true true true = true := rfl

example : participation true true true = true := rfl
example : participation true true false = false := rfl
```

</details>

> 第八条　社会治安综合治理的主要任务：
> （一）打击各种危害社会的违法犯罪活动，依法惩处严重危害社会治安的刑事犯罪
> 分子；
> （二）加强社会治安综合治理基层基础建设，建立和完善治安防控体系，严密社会管理，预防和减少违法犯罪；
> （三）建立健全人民调解、行政调解、司法调解、仲裁调解联动工作机制，加强矛盾纠纷排查调处工作，化解社会矛盾，消除不安定因素；
> （四）依法推进流动人口服务和管理工作的规范化、信息化、社会化建设，保障流动人口的合法权益；
> （五）教育、挽救和改造违法犯罪人员，做好刑满释放和解除劳动教养人员的帮教安置工作，预防和减少重新犯罪；
> （六）加强法制宣传教育，强化对公民特别是青少年进行法制教育和行为规范教育，提高公民道德素质，增强法制观念；
> （七）组织开展平安创建活动，奖励和保护见义勇为行为，营造维护治安人人有责的社会氛围；
> （八）法律、法规规定的社会治安综合治理的其他任务。

[第 8 条 · 第三项 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。联动机制涵盖人民、行政、司法和仲裁调解 -/
def mediationLinkage (people administrative judicial arbitration : Bool) : Bool :=
  people && administrative && judicial && arbitration

theorem mediationLinkageAccepts : mediationLinkage true true true true = true := rfl

example : mediationLinkage true true true true = true := rfl
example : mediationLinkage true true true false = false := rfl
```

</details>

> 第十二条　机关、团体、企事业单位和其他组织应当设立社会治安综合治理机构或者指定具体部门负责，配备专职或者兼职工作人员，履行下列职责:
> （一）宣传、贯彻社会治安综合治理的有关法律、法规和政策，开展对本单位人员的法制教育；
> （二）协助司法机关、行政执法机关依法执行公务；
> （三）加强治安防范，预防案件和事故的发生；
> （四）排查调处矛盾纠纷，预防和减少矛盾纠纷的发生；
> （五）对本单位违法犯罪人员的教育、挽救、改造工作；
> （六）协助有关部门做好本单位的刑满释放人员和解除劳动教养人员教育、管理工作；
> （七）参加所在地的社会治安综合治理；
> （八）向所在地社会治安综合治理委员会报告社会治安综合治理工作，提出建议；
> （九）参与所在地的平安建设。

[第 12 条 · 组织和配员 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织和配员。机构可设立或指定，工作人员可专职或兼职 -/
def staffedOrganization (established designated fullTime partTime : Bool) : Bool :=
  (established || designated) && (fullTime || partTime)

theorem staffedOrganizationAccepts : staffedOrganization false true false true = true := rfl

example : staffedOrganization false true false true = true := rfl
example : staffedOrganization true false false false = false := rfl
```

</details>

> 第十三条　人民法院、人民检察院和公安、司法行政、国家安全等部门，除履行法律法规规定的职责外，在社会治安综合治理工作中还应当开展下列工作：
> （一）本条例第十二条规定的有关工作；
> （二）加强人民调解、行政调解、司法调解工作；
> （三）结合办案对社会治安综合治理工作提出建议和意见，督促有关单位加强管理，消除隐患；
> （四）制定应急预案，依法处置危害社会治安和社会稳定的突发性事件。

[第 13 条 · 第二项 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。应加强人民、行政、司法三类调解 -/
def threeMediationDuties (people administrative judicial : Bool) : Bool :=
  people && administrative && judicial

theorem threeMediationDutiesAccepts : threeMediationDuties true true true = true := rfl

example : threeMediationDuties true true true = true := rfl
example : threeMediationDuties true false true = false := rfl
```

</details>

> 第十四条　家庭有义务参与社会治安综合治理，处理好成员之间的关系和邻里关系，加强对未成年子女的思想道德教育、法制教育和安全教育，增强防范意识，提高防范能力。

[第 14 条 · 关系处理 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 关系处理。处理家庭成员与邻里两类关系 -/
def familyRelations (household neighborhood : Bool) : Bool :=
  household && neighborhood

theorem familyRelationsAccepts : familyRelations true true = true := rfl

example : familyRelations true true = true := rfl
example : familyRelations true false = false := rfl
```

</details>

> 第十七条　机关、团体、企事业单位和其他组织应当对本单位的社会治安综合治理工作安排必要的经费。

[第 17 条 · 经费安排 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费安排。列举组织应对本单位工作安排必要经费 -/
def budgetDuty (agency association enterpriseOrInstitution otherOrganization : Bool) : Bool :=
  agency || association || enterpriseOrInstitution || otherOrganization

theorem budgetDutyAccepts : budgetDuty false false false true = true := rfl

example : budgetDuty false false false true = true := rfl
example : budgetDuty false false false false = false := rfl
```

</details>

> 第二十条　文化、新闻出版、广播电视等部门应当坚持正确的舆论导向，采取多种形式加强对社会治安综合治理和平安建设的宣传。

[第 20 条 · 宣传对象 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传对象。宣传同时覆盖综合治理和平安建设 -/
def publicityScope (governance peaceBuilding : Bool) : Bool :=
  governance && peaceBuilding

theorem publicityScopeAccepts : publicityScope true true = true := rfl

example : publicityScope true true = true := rfl
example : publicityScope true false = false := rfl
```

</details>

> 第二十一条　社会治安综合治理工作实行奖惩制度和一票否决权制。各地区、机关、团体、企事业单位和其他组织将社会治安综合治理责任制落实情况作为单位评选综合性荣誉称号和主要领导、主管领导、治安责任人评选先进、晋职晋级的重要依据，并征求同级社会治安综合治理机构的意见。

[第 21 条 · 评选程序 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评选程序。考虑责任制落实情况并征求同级机构意见 -/
def selectionProcedure (consideredImplementation consultedPeerBody : Bool) : Bool :=
  consideredImplementation && consultedPeerBody

theorem selectionProcedureAccepts : selectionProcedure true true = true := rfl

example : selectionProcedure true true = true := rfl
example : selectionProcedure true false = false := rfl
```

</details>

> 第二十二条　在社会治安综合治理工作中成绩显著，符合下列条件之一的地区、单位及其主要领导、主管领导和治安责任人，由人民政府和社会治安综合治理委员会给予表彰和奖励：
> （一）全面落实社会治安综合治理工作领导责任制和各项工作措施，工作成效显著的；
> （二）在打击犯罪、治安防范、人民调解、法制宣传、治安管理和安置帮教等社会治安综合治理工作中，成绩突出的；
> （三）本地区社会治安持续稳定，刑事案件发案率下降，没有发生重大恶性案件，社会丑恶现象得到遏制的；
> （四）本单位坚持把社会治安综合治理工作制度化，内部治安秩序良好，没有发生刑事案件，干部职工没有违法犯罪的；
> （五）在社会治安综合治理中做出其他突出贡献的。

[第 22 条 · 显著成绩及条件 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L189)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 显著成绩及条件。成绩显著且符合任一列举条件时纳入表彰奖励范围 -/
def recognitionCriteria (marked first second third fourth fifth : Bool) : Bool :=
  marked && (first || second || third || fourth || fifth)

theorem recognitionCriteriaAccepts : recognitionCriteria true false false false false true = true := rfl

example : recognitionCriteria true false false false false true = true := rfl
example : recognitionCriteria true false false false false false = false := rfl
```

</details>

> 第二十三条　在社会治安综合治理工作中，有下列情况之一的地区和单位，经县级以上社会治安综合治理委员会决定，当年不得评选综合性荣誉称号；其主要领导、主管领导和治安责任人，当年不得评选先进、晋职晋级，并视情节由有关部门依照规定给予行政处分和行政处罚：
> （一）因领导工作不力，社会治安综合治理组织机构不健全，造成本地区、本单位治安秩序严重混乱的；
> （二）社会治安综合治理措施不落实，发生重大刑事案件或者重大治安灾害事故，致使国家、集体财产和人民群众的生命财产遭受重大损失的；
> （三）本地区、本部门、本单位不履行社会治安综合治理工作职责，在当年社会治安综合治理工作考核不达标的；
> （四）发生重大刑事案件或者重大治安灾害事故有意隐瞒不报、作虚假报告或者有其他弄虚作假行为的；
> （五）其他不落实社会治安综合治理措施，造成严重后果的。
> 机关、团体、企事业单位以及其他组织和公民在社会治安综合治理工作中弄虚作假、骗取荣誉的，由批准机关撤销荣誉称号，并追究有关责任人的责任。

[第 23 条 · 撤销荣誉 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤销荣誉。综合治理工作中弄虚作假骗取荣誉，由批准机关撤销 -/
def honorRevocation (falsehood obtainedHonor approvingBody : Bool) : Bool :=
  falsehood && obtainedHonor && approvingBody

theorem honorRevocationAccepts : honorRevocation true true true = true := rfl

example : honorRevocation true true true = true := rfl
example : honorRevocation true true false = false := rfl
```

</details>

> 第二十四条　本条例自2011年5月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](鞍山市社会治安综合治理条例.lean#L226)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用年月日八位数比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromStart (date : Nat) : Bool := decide (20110501 ≤ date)

theorem startsOnDate : fromStart 20110501 = true := rfl

example : fromStart 20110501 = true := rfl
example : fromStart 20110430 = false := rfl
```

</details>

### [鞍山市科学技术进步条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e)

国家库快照版本 4028abcc61277793016127fb73e73c5e。

> 第三条　本市科学技术进步工作坚持科学发展观，面向经济建设和社会发展，实行自主创新、重点跨越、支撑发展、引领未来的指导方针，鼓励科学技术研究开发，推动应用科学技术改造传统产业，推进农业科学技术进步，发展高新技术产业和社会事业。

[第 3 条 · 科技进步工作的方针 · 查看 Lean 形式化](鞍山市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技进步工作的方针。同时实行自主创新、重点跨越、支撑发展、引领未来四项方针。 -/
def scienceGuidelines (innovation breakthroughs support future : Bool) : Bool :=
  innovation && breakthroughs && support && future

theorem futureGuidanceRequired (i b s : Bool) :
    scienceGuidelines i b s false = false := by cases i <;> cases b <;> cases s <;> decide

example : scienceGuidelines true true true true = true := by decide
example : scienceGuidelines true false true true = false := by decide
```

</details>

> 第二十一条　市人民政府通过设立专利申报补助资金等方式鼓励本市单位、个人申报国内外专利，支持企业单位制定实施知识产权战略。
> 市人民政府通过设立资助专利技术产业化项目等方式鼓励专利技术的实施。

[第 21 条 · 市人民政府专利申报补助 · 查看 Lean 形式化](鞍山市科学技术进步条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府专利申报补助。本市单位和个人申报国内或国外专利均在鼓励范围之内，资金补助为鼓励方式之一。 -/
inductive PatentApplicant where
  | localUnit | localIndividual | outsideCity

inductive PatentFiling where
  | domestic | foreign | none

def encouragedPatentFiling : PatentApplicant → PatentFiling → Bool
  | .outsideCity, _ => false
  | _, .none => false
  | _, _ => true

theorem localIndividualForeignFilingCovered :
    encouragedPatentFiling .localIndividual .foreign = true := rfl

example : encouragedPatentFiling .localUnit .domestic = true := by decide
example : encouragedPatentFiling .outsideCity .foreign = false := by decide
```

</details>

> 第四十四条　市科技专项资金是政府财政预算安排的引导性资金，应当主要用于下列事项的投入：
> （一）对实现国家战略、保障安全、促进本市重点产业和战略性新兴产业发展具有重要作用的科学技术研究开发；
> （二）为在本市实施的国家"863"项目、国家工程技术研究中心等国家级和省级重大科学技术项目提供配套支持；
> （三）为从事公益性研究的科学技术研究开发机构提供运行保障；
> （四）支持建设科学技术基础设施、购置科学技术仪器设备以及建设完善创业孵化服务和研发公共服务平台，开展科技创新活动；
> （五）支持科学技术成果和专利的应用转化、关键技术攻关产业化、产学研联盟、国际科技合作、海外学子创业、社会事业、软科学研究和科技型中小企业的技术创新活动；
> （六）支持农业新品种、新技术的研究开发及推广应用；
> （七）支持科学技术基础研究和科学技术人才培养；
> （八）支持科学技术普及；
> （九）对符合条件的科技项目予以扶持；
> （十）其他与国家、省和本市经济社会发展相关的科学技术进步工作。
> 县（市）区科技专项资金的使用方向，依据市科技专项资金的投入，结合本地区实际情况确定。

[第 44 条 · 县市区科技专项资金的使用方向 · 查看 Lean 形式化](鞍山市科学技术进步条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市区科技专项资金的使用方向。使用方向的确定依据市级专项资金投入，并结合本地区实际情况。 -/
def districtFundingDirection (basedOnCityFunding reflectsLocalConditions : Bool) :
    Bool :=
  basedOnCityFunding && reflectsLocalConditions

theorem cityFundingAloneInsufficient :
    districtFundingDirection true false = false := rfl

example : districtFundingDirection true true = true := by decide
example : districtFundingDirection false true = false := by decide
```

</details>

### [鞍山市节约用水条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923)

索引公布日 2006-10-16。

> 第二十六条　加强和推广使用中水回用和雨水收集设施的规划和配套建设，鼓励和提倡有条件的居民小区和其他建设项目配套建设中水回用设施。

[第 26 条 · 节水设施规划及配套建设 · 查看 Lean 形式化](鞍山市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节水设施规划及配套建设。中水回用、雨水收集设施均纳入加强和推广的规划与配套建设范围；有条件的居民小区及其他建设项目受到配套建设中水回用设施的鼓励 -/
inductive WaterFacility where
  | reclaimedWaterReuse | rainwaterCollection | other

inductive ConstructionSite where
  | residentialCommunity | otherConstructionProject | other

def planningAndSupportingConstructionPromoted : WaterFacility → Bool
  | .reclaimedWaterReuse | .rainwaterCollection => true
  | .other => false

def supportingConstructionEncouraged
    (site : ConstructionSite) (facility : WaterFacility)
    (hasSuitableConditions : Bool) : Bool :=
  match site, facility with
  | .residentialCommunity, .reclaimedWaterReuse
  | .otherConstructionProject, .reclaimedWaterReuse => hasSuitableConditions
  | _, _ => false

theorem eligibleOtherProjectAndRainwaterPlanning :
    supportingConstructionEncouraged .otherConstructionProject .reclaimedWaterReuse true =
      true ∧ planningAndSupportingConstructionPromoted .rainwaterCollection = true :=
  ⟨rfl, rfl⟩

example : supportingConstructionEncouraged .residentialCommunity .reclaimedWaterReuse true =
    true := rfl
example : supportingConstructionEncouraged .residentialCommunity .reclaimedWaterReuse false =
    false := rfl
example : supportingConstructionEncouraged .residentialCommunity .rainwaterCollection true =
    false := rfl
```

</details>

### [鞍山市预防和制止家庭暴力办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47)

索引公布日 2008-06-17。

> 第一条　为了预防和制止家庭暴力，建立平等、和睦、文明的家庭关系，促进社会和谐，根据有关法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。家庭关系建设同时体现平等、和睦、文明 -/
def familyRelationshipPurpose (equality harmony civility : Bool) : Bool :=
  equality && harmony && civility

theorem familyRelationshipPurposeAccepts : familyRelationshipPurpose true true true = true := rfl

example : familyRelationshipPurpose true true true = true := rfl
example : familyRelationshipPurpose true true false = false := rfl
```

</details>

> 第五条　妇联、公安、民政、司法等部门应当相互配合，在各自的职责范围内做好预防和制止家庭暴力工作，化解家庭矛盾，为受害人提供必要的救助。

[第 5 条 · 部门分工 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门分工。部门在职责范围内相互配合 -/
def coordinatedDuty (withinDuties cooperating : Bool) : Bool :=
  withinDuties && cooperating

theorem coordinatedDutyAccepts : coordinatedDuty true true = true := rfl

example : coordinatedDuty true true = true := rfl
example : coordinatedDuty false true = false := rfl
```

</details>

> 第八条　公安派出所、基层妇联组织、司法所、村（居）民委员会、家庭暴力行为人所在单位、受害人所在单位对家庭暴力的投诉应当受理，保存证据；需要移送的应当移送，接收单位不得拒绝、推诿。

[第 8 条 · 投诉移送 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉移送。属于需要移送的投诉时应移送，接收单位不得拒绝或推诿 -/
def transferHandled (needed transferred refused evaded : Bool) : Bool :=
  !needed || (transferred && !refused && !evaded)

theorem transferHandledAccepts : transferHandled true true false false = true := rfl

example : transferHandled true true false false = true := rfl
example : transferHandled true true false true = false := rfl
```

</details>

> 第十一条　市、县（市）家庭暴力避救中心应当对遭受家庭暴力的受害人提出的避救申请进行审核，对确需避救的，应当提供食宿和必要的心理疏导、法律咨询等帮助，对受害人状况如实记录。

[第 11 条 · 申请处理 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请处理。避救中心审核申请并如实记录受害人状况 -/
def applicationHandled (reviewed accuratelyRecorded : Bool) : Bool :=
  reviewed && accuratelyRecorded

theorem applicationHandledAccepts : applicationHandled true true = true := rfl

example : applicationHandled true true = true := rfl
example : applicationHandled true false = false := rfl
```

</details>

> 第十二条　教育行政部门和学校、幼儿园、托儿所应当强化对未成年人监护的职责，开展预防和制止家庭暴力教育。
> 未成年人遭受家庭暴力的，其所在学校、幼儿园、托儿所应当提供帮助、保护和心理疏导，对家庭暴力行为人进行劝阻和教育，必要时向公安机关报案。

[第 12 条 · 教育工作 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育工作。教育行政部门及相关机构强化监护职责并开展教育 -/
def educationDuty (guardianshipStrengthened educationProvided : Bool) : Bool :=
  guardianshipStrengthened && educationProvided

theorem educationDutyAccepts : educationDuty true true = true := rfl

example : educationDuty true true = true := rfl
example : educationDuty true false = false := rfl
```

</details>

> 第十三条　司法所、基层妇联组织、村（居）民委员会、家庭暴力行为人所在单位、受害人所在单位，对家庭暴力的举报、控告和救助请求不及时处理，对家庭暴力行为不及时调解劝阻，或者应当向公安机关报告而不报告的，有关部门应当对责任人给予批评教育。

[第 13 条 · 责任处理触发 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任处理触发。三类履职缺失任一项触发批评教育 -/
def criticismGround (lateRequest lateMediation omittedRequiredReport : Bool) : Bool :=
  lateRequest || lateMediation || omittedRequiredReport

theorem criticismGroundAccepts : criticismGround false false true = true := rfl

example : criticismGround false false true = true := rfl
example : criticismGround false false false = false := rfl
```

</details>

> 第十四条　公安派出所家庭暴力投诉站对家庭暴力的投诉和举报不及时处理的，有关部门应当视情节轻重，给予责任人批评教育或者行政处分。

[第 14 条 · 处理机关程序 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理机关程序。投诉站不及时处理时，按情节选择批评教育或行政处分 -/
def responseToDelay (late weighedSeverity criticism sanction : Bool) : Bool :=
  late && weighedSeverity && (criticism || sanction)

theorem responseToDelayAccepts : responseToDelay true true false true = true := rfl

example : responseToDelay true true false true = true := rfl
example : responseToDelay true false true false = false := rfl
```

</details>

> 第十五条　本办法自2008年8月1日起施行。

[第 15 条 · 何时开始施行 · 查看 Lean 形式化](鞍山市预防和制止家庭暴力办法.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用年月日八位数比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromStart (date : Nat) : Bool := decide (20080801 ≤ date)

theorem startsOnDate : fromStart 20080801 = true := rfl

example : fromStart 20080801 = true := rfl
example : fromStart 20080731 = false := rfl
```

</details>

### [鞍山玉佛山风景名胜区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5)

索引公布日 2008-10-15。

> 第二十三条　在风景区内禁止下列活动:
> （一）开山、采石、挖沙、取土、开矿、修坟立碑等破坏景观、植被和地形地貌的活动；
> （二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （三）放养畜禽、捕猎野生动物或者擅自捕捞水生动植物；
> （四）在规定的营业区域外擅自搭棚、设摊、设点、占道经营以及在景物周围圈占摄影位置、取景收费；
> （五）倒卖风景区各类门票（证）。

[第 23 条 · 第四项和第五项中的经营活动和门票（证）倒卖 · 查看 Lean 形式化](鞍山玉佛山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项和第五项中的经营活动和门票（证）倒卖。风景区内，在规定营业区域外擅自以条文列举的方式经营，以及倒卖风景区门票（证），均在禁止之列。 -/
def barsScenicAreaCommerce (insideScenicArea outsideTradingZone
    unauthorizedListedBusiness ticketScalping : Bool) : Bool :=
  insideScenicArea && ((outsideTradingZone && unauthorizedListedBusiness) || ticketScalping)

theorem ticket_scalping_triggers_scenic_area_prohibition
    (outsideTradingZone unauthorizedListedBusiness : Bool) :
    barsScenicAreaCommerce true outsideTradingZone unauthorizedListedBusiness true = true := by
  simp [barsScenicAreaCommerce]

example : barsScenicAreaCommerce true true true false = true := by rfl
example : barsScenicAreaCommerce true false true false = false := by rfl
example : barsScenicAreaCommerce false true true true = false := by rfl
```

</details>

### [鞍山高新技术产业开发区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b)

索引公布日 2002-11-29，施行日 2002-12-16。

> 第一条　为加快高新技术产业开发区建设与发展，根据《中华人民共和国科学技术进步法》和国务院有关规定，结合我市实际制定本条例。

[第 1 条 · 高新区建设与发展 · 查看 Lean 形式化](鞍山高新技术产业开发区管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区建设与发展。制定目的为加快高新区建设与发展，依据科学技术进步法和国务院有关规定，并结合鞍山市实际。 -/
def draftingFramework (acceleratesConstructionAndDevelopment scienceLaw stateCouncilRules localContext : Bool) : Bool :=
  acceleratesConstructionAndDevelopment && scienceLaw && stateCouncilRules && localContext

theorem purposeNeedsLocalContext (purpose law rules : Bool) :
    draftingFramework purpose law rules false = false := by
  simp [draftingFramework]

example : draftingFramework true true true true = true := by decide
example : draftingFramework true true false true = false := by decide
```

</details>

> 第九条　银行、保险、证券、信托等金融机构经中国人民银行鞍山市分行批准，可在高新区设立分支机构，办理有关业务，为高新区企业提供金融服务。

[第 9 条 · 在高新区设立金融分支机构 · 查看 Lean 形式化](鞍山高新技术产业开发区管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在高新区设立金融分支机构。银行、保险、证券、信托及其他金融机构经中国人民银行鞍山市分行批准，可在高新区设立分支机构办理有关业务，为区内企业提供金融服务。 -/
inductive Applicant where
  | bank | insurer | securities | trust | otherFinancial | nonfinancial

def branchPermission (applicant : Applicant) (anshanPbcApproval inZone relatedBusiness zoneEnterpriseService : Bool) : Bool :=
  match applicant with
  | .nonfinancial => false
  | _ => anshanPbcApproval && inZone && relatedBusiness && zoneEnterpriseService

theorem branchRequiresAnshanApproval (applicant : Applicant) (inZone business service : Bool) :
    branchPermission applicant false inZone business service = false := by
  cases applicant <;> rfl

example : branchPermission .trust true true true true = true := by decide
example : branchPermission .bank false true true true = false := by decide
example : branchPermission .nonfinancial true true true true = false := by decide
```

</details>

> 第十二条　高新区可建立会计事务所、审计事务所、律师事务所和其他咨询、服务机构。

[第 12 条 · 高新区可建立的机构 · 查看 Lean 形式化](鞍山高新技术产业开发区管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区可建立的机构。高新区可建立会计、审计、律师事务所及其他咨询、服务机构。 -/
inductive Office where
  | accounting | auditing | law | otherConsulting | otherService | unrelated

def mayEstablish (inZone : Bool) (office : Office) : Bool :=
  match office with
  | .unrelated => false
  | _ => inZone

theorem accountingOfficeInZone (inZone : Bool) :
    mayEstablish inZone .accounting = inZone := rfl

example : mayEstablish true .otherService = true := by decide
example : mayEstablish false .law = false := by decide
example : mayEstablish true .unrelated = false := by decide
```

</details>

> 第十三条　高新区管委会和市政府有关行政管理部门应当简化行政审批手续，有关行政审批条件、标准、时限和程序应当公开。

[第 13 条 · 行政审批事项公开 · 查看 Lean 形式化](鞍山高新技术产业开发区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政审批事项公开。管委会及市政府有关行政管理部门应当公开审批条件、标准、时限和程序。 -/
def approvalDisclosureComplete (conditions standards deadlines procedures : Bool) : Bool :=
  conditions && standards && deadlines && procedures

theorem missingProcedurePreventsFullDisclosure (conditions standards deadlines : Bool) :
    approvalDisclosureComplete conditions standards deadlines false = false := by
  simp [approvalDisclosureComplete]

example : approvalDisclosureComplete true true true true = true := by decide
example : approvalDisclosureComplete true true true false = false := by decide
```

</details>

### [鞍山市城市道路挖掘管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2)

索引公布日 2025-12-17。

> 第三十三条　本条例自2026年5月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [鞍山市人民代表大会及其常务委员会立法条例](原文/鞍山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L149) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [9](鞍山市人民代表大会及其常务委员会立法条例.lean#L11) · [第 10 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 11 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 14 条 · 直接负责事项](条文补录801.lean#L11) · [第 15 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [16](鞍山市人民代表大会及其常务委员会立法条例.lean#L27) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 义务](行为规范001.lean#L153) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 征求职责核对](条文补录2801.lean#L13) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 28 条 · 派员职责核对](条文补录2801.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 32 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 36 条 · 条件义务](条文补录401.lean#L28) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 41 条 · 阶段义务](条文补录501.lean#L28) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 44 条 · 派员职责核对](条文补录2801.lean#L39) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 47 条 · 阶段义务](条文补录501.lean#L41) · [第 48 条 · 数量下限](条文补录101.lean#L26) · [第 49 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 50 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 51 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 52 条 · 过半数](条文补录101.lean#L41) · [第 53 条 · 可选决策程序](条文补录3101.lean#L68) · [第 54 条 · 可选办理方式](条文补录3101.lean#L82) · [第 55 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 56 条 · 期限余量](数值规则.lean#L11) · [第 57 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [59](鞍山市人民代表大会及其常务委员会立法条例.lean#L43) · [第 60 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 61 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 62 条 · 过半数](条文补录101.lean#L56) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 64 条 · 决定审批主体](条文补录2201.lean#L12) · [第 65 条 · 列举情形之一](条文补录301.lean#L14) · [第 66 条 · 日数余量](条文补录001.lean#L14) · [第 67 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 68 条 · 主体权利行使](条文补录901.lean#L12) · [第 69 条 · 条件义务](条文补录401.lean#L41) · [第 70 条 · 主体许可行为](条文补录901.lean#L25) · [第 71 条 · 何时开始施行](条文补录14202.lean#L14) |
| [鞍山市人民代表大会常务委员会讨论决定重大事项的规定](原文/鞍山市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [3](鞍山市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [4](鞍山市人民代表大会常务委员会讨论决定重大事项的规定.lean#L32) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 8 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 10 条 · 分项义务](条文补录301.lean#L35) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 13 条 · 可选行为记录](条文补录9901.lean#L12) · [第 14 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 15 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 18 条 · 主体许可行为](条文补录901.lean#L38) · [19](鞍山市人民代表大会常务委员会讨论决定重大事项的规定.lean#L62) · [第 20 条 · 条件许可行为](条文补录901.lean#L51) · [第 21 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 22 条 · 何时开始施行](条文补录14202.lean#L28) |
| [鞍山市优化营商环境条例](原文/鞍山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 履行双限定核对](条文补录6201.lean#L10) · [第 8 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 9 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 10 条 · 数量上限](条文补录101.lean#L72) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 12 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 并列三项任务](条文补录1101.lean#L13) · [第 15 条 · 并列两项任务](条文补录1101.lean#L26) · [第 16 条 · 分项禁止](条文补录301.lean#L71) · [第 17 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 18 条 · 并列两项任务](条文补录1101.lean#L39) · [第 19 条 · 主体许可行为](条文补录901.lean#L64) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L160) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 两项禁止](条文补录601.lean#L27) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 30 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 并列行为核对](条文补录2301.lean#L12) · [第 33 条 · 期限余量](数值规则.lean#L29) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 38 条 · 日数余量](条文补录001.lean#L27) · [第 39 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 40 条 · 分句条件义务](条文补录601.lean#L40) · [第 41 条 · 阶段义务](条文补录501.lean#L67) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 43 条 · 义务](行为规范001.lean#L164) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 45 条 · 分项禁止](条文补录301.lean#L89) · [第 46 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 47 条 · 加强工作](条文补录1701.lean#L12) · [第 48 条 · 义务](行为规范001.lean#L168) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 50 条 · 义务](行为规范001.lean#L172) · [第 51 条 · 并列两项任务](条文补录1101.lean#L65) · [第 52 条 · 阶段禁止](条文补录501.lean#L80) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 54 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 55 条 · 加强工作](条文补录1701.lean#L25) · [第 56 条 · 义务](行为规范001.lean#L176) · [第 57 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 58 条 · 并列三项任务](条文补录1101.lean#L78) · [第 59 条 · 义务](行为规范001.lean#L180) · [第 60 条 · 义务](行为规范001.lean#L184) · [第 61 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 62 条 · 加强工作](条文补录1701.lean#L38) · [第 63 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 64 条 · 触发事实下的可选路径记录](条文补录14204.lean#L13) · [65](鞍山市优化营商环境条例.lean#L11) · [66](鞍山市优化营商环境条例.lean#L41) · [第 67 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 68 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 69 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 70 条 · 何时开始施行](条文补录001.lean#L43) |
| [鞍山市住房公积金管理条例](原文/鞍山市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](鞍山市住房公积金管理条例.lean#L11) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 比例下限](条文补录101.lean#L85) · [第 7 条 · 分项义务](条文补录301.lean#L136) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 主体权利行使](条文补录901.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L191) · [第 11 条 · 日数余量](条文补录001.lean#L56) · [第 12 条 · 日数余量](条文补录001.lean#L69) · [第 13 条 · 日数余量](条文补录001.lean#L82) · [第 14 条 · 日数余量](条文补录001.lean#L95) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [16](鞍山市住房公积金管理条例.lean#L57) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [18](鞍山市住房公积金管理条例.lean#L84) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 21 条 · 日数余量](条文补录001.lean#L109) · [第 22 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 23 条 · 及时办理](条文补录1201.lean#L26) · [第 24 条 · 期限余量](数值规则.lean#L43) · [第 25 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 26 条 · 日数余量](条文补录001.lean#L123) · [第 27 条 · 日数余量](条文补录001.lean#L136) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 30 条 · 可选办理方式](条文补录3101.lean#L110) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 会同分工核对](条文补录4401.lean#L12) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 34 条 · 逐年办理](条文补录1201.lean#L39) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L195) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 38 条 · 罚款区间](条文补录001.lean#L150) · [第 39 条 · 罚款区间](条文补录001.lean#L163) · [40](鞍山市住房公积金管理条例.lean#L108) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 45 条 · 何时开始施行](条文补录14202.lean#L42) |
| [鞍山市促进中小企业发展条例](原文/鞍山市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 层级履行核对](条文补录4701.lean#L28) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 推进职责核对](条文补录2801.lean#L78) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L23) · [第 13 条 · 鼓励事项](条文补录1501.lean#L12) · [14](鞍山市促进中小企业发展条例.lean#L11) · [第 15 条 · 可选行为记录](条文补录9901.lean#L31) · [第 16 条 · 主体许可行为](条文补录901.lean#L90) · [第 17 条 · 及时办理](条文补录1201.lean#L52) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 22 条 · 并列两项任务](条文补录1101.lean#L91) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 义务](行为规范001.lean#L27) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L31) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 29 条 · 加强工作](条文补录1701.lean#L51) · [第 30 条 · 办理程度核对](条文补录2501.lean#L52) · [第 31 条 · 鼓励事项](条文补录1501.lean#L54) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 36 条 · 何时开始施行](条文补录14202.lean#L56) |
| [鞍山市劳动争议调解条例](原文/鞍山市劳动争议调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 4 条 · 分项义务](条文补录301.lean#L161) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 按项核对可选方式](条文补录9301.lean#L80) · [第 8 条 · 条件许可行为](条文补录901.lean#L103) · [9](鞍山市劳动争议调解条例.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L179) · [第 11 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 12 条 · 周期办理](条文补录1201.lean#L65) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 工作日数余量](条文补录001.lean#L176) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 17 条 · 可选承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 列举情形之一](条文补录301.lean#L198) · [第 20 条 · 办理程度核对](条文补录2501.lean#L65) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 22 条 · 及时办理](条文补录1201.lean#L78) · [第 23 条 · 期限余量](数值规则.lean#L56) · [第 24 条 · 如实提供](条文补录1201.lean#L91) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 27 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 29 条 · 何时开始施行](条文补录14401.lean#L14) |
| [鞍山市城乡规划条例](原文/鞍山市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 制定编制主体](条文补录2201.lean#L38) · [第 6 条 · 层级履行核对](条文补录4701.lean#L73) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 8 条 · 各级职责](条文补录701.lean#L27) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 12 条 · 组织实施主体](条文补录2201.lean#L51) · [第 13 条 · 日数余量](条文补录001.lean#L332) · [第 14 条 · 条件义务](条文补录401.lean#L184) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L228) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 标准规范核对](条文补录1401.lean#L39) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 规定要求核对](条文补录1401.lean#L52) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 24 条 · 任一情形](条文补录001.lean#L347) · [第 25 条 · 日数余量](条文补录001.lean#L369) · [第 26 条 · 规划方案核对](条文补录1401.lean#L65) · [第 27 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 28 条 · 义务](行为规范001.lean#L232) · [第 29 条 · 遵照依据核对](条文补录14801.lean#L12) · [第 30 条 · 工作日数余量](条文补录001.lean#L383) · [第 31 条 · 数量下限](条文补录101.lean#L118) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 33 条 · 工作日数余量](条文补录001.lean#L400) · [第 34 条 · 日数余量](条文补录001.lean#L422) · [第 35 条 · 依规办理核对](条文补录3801.lean#L26) · [第 36 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 37 条 · 条件义务](条文补录401.lean#L197) · [第 38 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 39 条 · 日数余量](条文补录001.lean#L437) · [第 40 条 · 工作日数余量](条文补录001.lean#L450) · [第 41 条 · 日数余量](条文补录001.lean#L466) · [42](鞍山市城乡规划条例.lean#L11) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 44 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 45 条 · 义务](行为规范001.lean#L236) · [第 46 条 · 层级履行核对](条文补录4701.lean#L88) · [第 47 条 · 义务与禁止](条文补录601.lean#L131) · [第 48 条 · 义务与禁止](条文补录601.lean#L144) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 53 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 55 条 · 期限余量](数值规则.lean#L96) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 57 条 · 责令事项及前提核对](条文补录14201.lean#L11) · [第 58 条 · 条件义务](条文补录401.lean#L210) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 60 条 · 何时开始施行](条文补录14202.lean#L70) |
| [鞍山市城市供热条例](原文/鞍山市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L217) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 两项措施逐项核对](条文补录15001.lean#L12) · [第 6 条 · 分句条件义务](条文补录601.lean#L170) · [第 7 条 · 条件禁止](条文补录401.lean#L223) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 9 条 · 条件义务](条文补录401.lean#L236) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L119) · [12](鞍山市城市供热条例.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 禁止行为](条文补录001.lean#L486) · [第 15 条 · 日数余量](条文补录001.lean#L505) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L249) · [第 18 条 · 数量下限](条文补录101.lean#L132) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [第 20 条 · 禁止行为](条文补录001.lean#L520) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L152) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 23 条 · 分项禁止](条文补录301.lean#L233) · [第 24 条 · 义务](行为规范001.lean#L243) · [第 25 条 · 组织实施主体](条文补录2201.lean#L64) · [第 26 条 · 可选委托记录](条文补录9901.lean#L69) · [第 27 条 · 条件义务](条文补录401.lean#L262) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 29 条 · 普遍禁止](条文补录701.lean#L40) · [第 30 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 31 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 33 条 · 义务](行为规范001.lean#L247) · [第 34 条 · 列举情形之一](条文补录301.lean#L255) · [第 35 条 · 日数余量](条文补录001.lean#L539) · [第 36 条 · 法律法规转致](条文补录1001.lean#L65) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 42 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 43 条 · 何时开始施行](条文补录001.lean#L552) |
| [鞍山市城市市容和环境卫生管理条例](原文/鞍山市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 8 条 · 必经手续要求](条文补录3501.lean#L13) · [第 9 条 · 禁止](行为规范001.lean#L254) · [第 10 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 11 条 · 及时办理](条文补录1201.lean#L104) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [13](鞍山市城市市容和环境卫生管理条例.lean#L11) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 15 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [16](鞍山市城市市容和环境卫生管理条例.lean#L58) · [第 17 条 · 事前手续条件分支](条文补录3501.lean#L27) · [18](鞍山市城市市容和环境卫生管理条例.lean#L72) · [第 19 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 20 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 21 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 22 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L51) · [第 24 条 · 并列行为核对](条文补录2301.lean#L82) · [第 25 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L28) · [第 26 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [27](鞍山市城市市容和环境卫生管理条例.lean#L28) · [第 28 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 29 条 · 数量下限](条文补录101.lean#L145) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 31 条 · 办理管理主体](条文补录2201.lean#L77) · [32](鞍山市城市市容和环境卫生管理条例.lean#L86) · [33](鞍山市城市市容和环境卫生管理条例.lean#L100) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 35 条 · 禁止](行为规范001.lean#L258) · [第 36 条 · 任一情形](条文补录001.lean#L565) · [第 37 条 · 任一情形](条文补录001.lean#L584) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 44 条 · 同版引款前件](条文补录10201.lean#L12) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 47 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 48 条 · 何时开始施行](条文补录14202.lean#L84) |
| [鞍山市城市房产管理条例](原文/鞍山市城市房产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 3 条 · 规定要求核对](条文补录1401.lean#L91) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 9 条 · 及时办理](条文补录1201.lean#L117) · [第 10 条 · 条件义务](条文补录401.lean#L275) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L166) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 14 条 · 普遍禁止](条文补录701.lean#L53) · [第 15 条 · 任一情形](条文补录001.lean#L602) · [16](鞍山市城市房产管理条例.lean#L11) · [第 17 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 18 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 20 条 · 分句前提与独立行权核查](条文补录19701.lean#L11) · [21](鞍山市城市房产管理条例.lean#L30) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 24 条 · 赔偿和致损归属核对](条文补录13701.lean#L47) · [第 25 条 · 赔偿和致损归属核对](条文补录13701.lean#L65) · [第 26 条 · 登记备案要求](条文补录2401.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L265) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 29 条 · 主体许可行为](条文补录901.lean#L129) · [第 30 条 · 条件禁令分支核对](条文补录3701.lean#L96) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 32 条 · 罚款区间](数值规则.lean#L109) · [第 33 条 · 同版引条前件](条文补录10201.lean#L30) · [第 34 条 · 罚款区间](条文补录001.lean#L624) · [第 35 条 · 罚款区间](条文补录001.lean#L637) · [第 36 条 · 罚款上限](条文补录101.lean#L158) · [第 37 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [38](鞍山市城市房产管理条例.lean#L63) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 40 条 · 罚款区间](条文补录001.lean#L651) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [44](鞍山市城市房产管理条例.lean#L79) · [第 45 条 · 何时开始施行](条文补录14202.lean#L101) |
| [鞍山市城镇燃气管理条例](原文/鞍山市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 并列义务](条文补录401.lean#L314) · [第 6 条 · 并列原则核对](条文补录1401.lean#L104) · [第 7 条 · 加强工作](条文补录1701.lean#L103) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 依规办理核对](条文补录3801.lean#L68) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 规定要求核对](条文补录1401.lean#L117) · [第 13 条 · 期限余量](数值规则.lean#L122) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [15](鞍山市城镇燃气管理条例.lean#L11) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 17 条 · 义务](行为规范001.lean#L291) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 19 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 21 条 · 条件义务](条文补录401.lean#L327) · [第 22 条 · 义务](行为规范001.lean#L295) · [第 23 条 · 义务](行为规范001.lean#L299) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 25 条 · 义务](行为规范001.lean#L303) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 27 条 · 提前量](条文补录101.lean#L209) · [第 28 条 · 义务](行为规范001.lean#L307) · [第 29 条 · 逐项履行和适用性核对](条文补录7901.lean#L84) · [第 30 条 · 义务](行为规范001.lean#L311) · [第 31 条 · 并列两项任务](条文补录1101.lean#L117) · [第 32 条 · 分项义务](条文补录301.lean#L298) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 34 条 · 条件义务](条文补录401.lean#L340) · [第 35 条 · 工作日数余量](条文补录001.lean#L693) · [第 36 条 · 义务](行为规范001.lean#L315) · [第 37 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 39 条 · 条件义务](条文补录401.lean#L353) · [第 40 条 · 阶段义务](条文补录501.lean#L171) · [第 41 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 42 条 · 分项义务](条文补录301.lean#L318) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 44 条 · 义务](行为规范001.lean#L319) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 46 条 · 义务](行为规范001.lean#L323) · [第 47 条 · 两项禁止](条文补录601.lean#L248) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 49 条 · 条件义务](条文补录401.lean#L366) · [第 50 条 · 制定文件](条文补录1601.lean#L155) · [第 51 条 · 义务](行为规范001.lean#L327) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 53 条 · 立即办理](条文补录1201.lean#L156) · [第 54 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 55 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 56 条 · 罚款区间](条文补录001.lean#L707) · [第 57 条 · 罚款上限](条文补录101.lean#L222) · [第 58 条 · 法律法规转致](条文补录1001.lean#L143) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 60 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 61 条 · 何时开始施行](条文补录14202.lean#L115) |
| [鞍山市城镇绿化条例](原文/鞍山市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 7 条 · 主体许可行为](条文补录901.lean#L155) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 并列义务](条文补录401.lean#L379) · [第 10 条 · 会同办理](条文补录1201.lean#L169) · [第 11 条 · 条件义务](条文补录401.lean#L392) · [第 12 条 · 阶段义务](条文补录501.lean#L184) · [第 13 条 · 征求职责核对](条文补录2801.lean#L104) · [第 14 条 · 阶段义务](条文补录501.lean#L197) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 期限余量](数值规则.lean#L136) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 20 条 · 鼓励事项](条文补录1501.lean#L68) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 23 条 · 办理管理主体](条文补录2201.lean#L90) · [第 24 条 · 并列义务](条文补录401.lean#L405) · [第 25 条 · 禁止](行为规范001.lean#L334) · [第 26 条 · 禁止](行为规范001.lean#L338) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 28 条 · 禁止](行为规范001.lean#L342) · [第 29 条 · 书面方式](条文补录1201.lean#L182) · [30](鞍山市城镇绿化条例.lean#L11) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 32 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 33 条 · 禁止行为](条文补录001.lean#L724) · [第 34 条 · 条件义务](条文补录401.lean#L418) · [第 35 条 · 加强工作](条文补录1701.lean#L116) · [第 36 条 · 义务](行为规范001.lean#L346) · [37](鞍山市城镇绿化条例.lean#L59) · [第 38 条 · 限期指令核对](条文补录2601.lean#L26) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 40 条 · 分句条件义务](条文补录601.lean#L274) · [第 41 条 · 罚款区间](条文补录001.lean#L744) · [第 42 条 · 倍数罚款](条文补录101.lean#L236) · [第 43 条 · 同版引条前件](条文补录10201.lean#L48) · [第 44 条 · 任一情形](条文补录001.lean#L757) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 47 条 · 何时开始施行](条文补录14401.lean#L28) |
| [鞍山市大气污染防治条例](原文/鞍山市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L38) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 条件禁止](条文补录401.lean#L431) · [第 9 条 · 标准规范核对](条文补录1401.lean#L130) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 11 条 · 层级履行核对](条文补录4701.lean#L118) · [第 12 条 · 义务](行为规范001.lean#L42) · [第 13 条 · 逐年办理](条文补录1201.lean#L195) · [第 14 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 16 条 · 社会公开](条文补录1201.lean#L208) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 18 条 · 义务](行为规范001.lean#L50) · [第 19 条 · 义务](行为规范001.lean#L54) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 25 条 · 提前量](条文补录101.lean#L250) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 27 条 · 主体许可行为](条文补录901.lean#L168) · [第 28 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 29 条 · 标准规范核对](条文补录1401.lean#L143) · [第 30 条 · 层级履行核对](条文补录4701.lean#L133) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 33 条 · 及时办理](条文补录1201.lean#L221) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 35 条 · 层级履行核对](条文补录4701.lean#L148) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 37 条 · 义务](行为规范001.lean#L58) · [第 38 条 · 并列义务](条文补录401.lean#L444) · [39](鞍山市大气污染防治条例.lean#L11) · [第 40 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 41 条 · 何时开始施行](条文补录14202.lean#L129) |
| [鞍山市志愿服务条例](原文/鞍山市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [8](鞍山市志愿服务条例.lean#L11) · [第 9 条 · 并列行为核对](条文补录2301.lean#L110) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 11 条 · 及时办理](条文补录1201.lean#L260) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 13 条 · 义务](行为规范001.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L69) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 18 条 · 鼓励事项](条文补录1501.lean#L138) · [第 19 条 · 适应关系核对](条文补录2701.lean#L38) · [第 20 条 · 普遍禁止](条文补录701.lean#L92) · [第 21 条 · 按项核对择一事由](条文补录9301.lean#L148) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 23 条 · 阶段义务](条文补录501.lean#L236) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 25 条 · 阶段义务](条文补录501.lean#L249) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 27 条 · 禁止](行为规范001.lean#L73) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 29 条 · 鼓励事项](条文补录1501.lean#L152) · [第 30 条 · 社会公开](条文补录1201.lean#L273) · [31](鞍山市志愿服务条例.lean#L26) · [第 32 条 · 将字限定与同案行为核对](条文补录8101.lean#L86) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [35](鞍山市志愿服务条例.lean#L40) · [36](鞍山市志愿服务条例.lean#L54) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 38 条 · 何时开始施行](条文补录14401.lean#L42) |
| [鞍山市扬尘污染防治条例](原文/鞍山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L353) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [4](鞍山市扬尘污染防治条例.lean#L46) · [第 5 条 · 层级职责核对](条文补录4701.lean#L178) · [第 6 条 · 指定主体实际经办的核对](条文补录14206.lean#L10) · [第 7 条 · 公示公开要求](条文补录2401.lean#L24) · [第 8 条 · 义务](行为规范001.lean#L353) · [第 9 条 · 义务](行为规范001.lean#L357) · [第 10 条 · 义务](行为规范001.lean#L361) · [第 11 条 · 并列公开核对](条文补录2301.lean#L124) · [第 12 条 · 条件禁令分支核对](条文补录3701.lean#L124) · [第 13 条 · 义务](行为规范001.lean#L365) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 15 条 · 义务](行为规范001.lean#L369) · [第 16 条 · 分项义务](条文补录301.lean#L369) · [第 17 条 · 分项义务](条文补录301.lean#L389) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 20 条 · 阶段义务](条文补录501.lean#L262) · [第 21 条 · 数量下限](条文补录101.lean#L262) · [22](鞍山市扬尘污染防治条例.lean#L11) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 清单义务适用](条文补录2001.lean#L83) · [第 25 条 · 分句条件义务](条文补录601.lean#L313) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 28 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 29 条 · 清单义务适用](条文补录2001.lean#L97) · [第 30 条 · 罚款区间](条文补录001.lean#L809) · [第 31 条 · 罚款区间](条文补录001.lean#L823) · [第 32 条 · 罚款区间](条文补录001.lean#L836) · [第 33 条 · 罚款区间](条文补录001.lean#L849) · [第 34 条 · 罚款区间](条文补录001.lean#L863) · [第 35 条 · 限期指令核对](条文补录2601.lean#L40) · [第 36 条 · 罚款区间](条文补录001.lean#L876) · [第 37 条 · 限期指令核对](条文补录2601.lean#L54) · [第 38 条 · 罚款区间](数值规则.lean#L151) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 41 条 · 法律法规转致](条文补录1001.lean#L169) · [第 42 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 43 条 · 何时开始施行](条文补录14202.lean#L143) |
| [鞍山市政务服务便民热线条例](原文/鞍山市政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [3](鞍山市政务服务便民热线条例.lean#L37) · [第 4 条 · 层级职责核对](条文补录4701.lean#L193) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [6](鞍山市政务服务便民热线条例.lean#L54) · [第 7 条 · 加强工作](条文补录1701.lean#L129) · [第 8 条 · 明示途径核对](条文补录2701.lean#L51) · [第 9 条 · 适用语境与选择办理](条文补录13801.lean#L96) · [第 10 条 · 如实提供](条文补录1201.lean#L286) · [第 11 条 · 条件义务](条文补录401.lean#L457) · [第 12 条 · 陈述事项逐项核实](条文补录25101.lean#L12) · [13](鞍山市政务服务便民热线条例.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L339) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 16 条 · 清单义务适用](条文补录2001.lean#L111) · [第 17 条 · 数量上限](条文补录101.lean#L283) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 19 条 · 义务](行为规范001.lean#L387) · [第 20 条 · 任一情形](条文补录001.lean#L907) · [第 21 条 · 义务](行为规范001.lean#L391) · [第 22 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 23 条 · 义务](行为规范001.lean#L395) · [第 24 条 · 义务](行为规范001.lean#L399) · [第 25 条 · 义务](行为规范001.lean#L403) · [第 26 条 · 义务](行为规范001.lean#L407) · [第 27 条 · 义务](行为规范001.lean#L411) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 29 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 31 条 · 任一情形](条文补录001.lean#L925) · [第 32 条 · 何时开始施行](条文补录14202.lean#L171) |
| [鞍山市气象灾害防御条例](原文/鞍山市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L604) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 并列三项任务](条文补录1101.lean#L143) · [第 8 条 · 加强工作](条文补录1701.lean#L142) · [第 9 条 · 层级履行核对](条文补录4701.lean#L208) · [第 10 条 · 组织活动](条文补录1701.lean#L155) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 12 条 · 分项义务](条文补录301.lean#L622) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 14 条 · 制定文件](条文补录1601.lean#L285) · [第 15 条 · 并列义务](条文补录401.lean#L483) · [第 16 条 · 期限余量](数值规则.lean#L179) · [第 17 条 · 加强工作](条文补录1701.lean#L168) · [18](鞍山市气象灾害防御条例.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 20 条 · 及时办理](条文补录1201.lean#L312) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 22 条 · 并列义务](条文补录401.lean#L496) · [第 23 条 · 及时办理](条文补录1201.lean#L325) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) · [第 25 条 · 组织活动](条文补录1701.lean#L181) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 27 条 · 义务与禁止](条文补录601.lean#L378) · [第 28 条 · 鼓励事项](条文补录1501.lean#L222) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 30 条 · 义务](行为规范001.lean#L437) · [第 31 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 32 条 · 罚款上限](条文补录101.lean#L294) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 35 条 · 何时开始施行](条文补录001.lean#L957) |
| [鞍山市水土保持条例](原文/鞍山市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd) | 29 | [1](鞍山市水土保持条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L80) · [第 5 条 · 义务](行为规范001.lean#L84) · [第 6 条 · 办理管理主体](条文补录2201.lean#L116) · [第 7 条 · 职责分工事项](条文补录801.lean#L236) · [8](鞍山市水土保持条例.lean#L24) · [第 9 条 · 义务](行为规范001.lean#L88) · [第 10 条 · 条件义务](条文补录401.lean#L509) · [第 11 条 · 义务](行为规范001.lean#L92) · [12](鞍山市水土保持条例.lean#L45) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 14 条 · 数量上限](条文补录101.lean#L308) · [第 15 条 · 分项义务](条文补录301.lean#L645) · [第 16 条 · 并列行为核对](条文补录2301.lean#L138) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 18 条 · 义务](行为规范001.lean#L96) · [第 19 条 · 义务](行为规范001.lean#L100) · [20](鞍山市水土保持条例.lean#L66) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 22 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L104) · [第 24 条 · 开展活动](条文补录1701.lean#L194) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [26](鞍山市水土保持条例.lean#L79) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 28 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [29](鞍山市水土保持条例.lean#L99) |
| [鞍山市物业管理条例](原文/鞍山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 并列依据核对](条文补录2301.lean#L152) · [第 5 条 · 并列三项任务](条文补录1101.lean#L156) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 8 条 · 清单义务适用](条文补录2001.lean#L125) · [第 9 条 · 鼓励事项](条文补录1501.lean#L236) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 义务](行为规范001.lean#L444) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 13 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 14 条 · 清单义务适用](条文补录2001.lean#L139) · [第 15 条 · 日数余量](条文补录001.lean#L970) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L216) · [第 18 条 · 数量上限](条文补录101.lean#L321) · [第 19 条 · 分项禁止](条文补录301.lean#L663) · [第 20 条 · 期限余量](数值规则.lean#L193) · [第 21 条 · 数量下限](条文补录101.lean#L344) · [第 22 条 · 列举情形之一](条文补录301.lean#L684) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 24 条 · 日数余量](条文补录001.lean#L987) · [第 25 条 · 日数余量](条文补录001.lean#L1003) · [第 26 条 · 制定编制主体](条文补录2201.lean#L129) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 28 条 · 条件禁止](条文补录401.lean#L522) · [第 29 条 · 鼓励事项](条文补录1501.lean#L250) · [第 30 条 · 条件许可行为](条文补录901.lean#L181) · [第 31 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 32 条 · 数量下限](条文补录101.lean#L364) · [第 33 条 · 分项禁止](条文补录301.lean#L704) · [第 34 条 · 阶段禁止](条文补录501.lean#L275) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 36 条 · 数量上限](条文补录101.lean#L387) · [37](鞍山市物业管理条例.lean#L11) · [第 38 条 · 分项禁止](条文补录301.lean#L731) · [第 39 条 · 义务](行为规范001.lean#L448) · [第 40 条 · 义务](行为规范001.lean#L452) · [第 41 条 · 制定编制主体](条文补录2201.lean#L142) · [第 42 条 · 并列行为核对](条文补录2301.lean#L166) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 44 条 · 并列两项任务](条文补录1101.lean#L169) · [第 45 条 · 鼓励事项](条文补录1501.lean#L264) · [第 46 条 · 并列三项任务](条文补录1101.lean#L182) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L208) · [48](鞍山市物业管理条例.lean#L29) · [第 49 条 · 限期指令核对](条文补录2601.lean#L68) · [第 50 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [51](鞍山市物业管理条例.lean#L59) · [第 52 条 · 参照依据与可比性记录](条文补录14205.lean#L10) |
| [鞍山市生活垃圾分类管理条例](原文/鞍山市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 依指定依据办理](条文补录1201.lean#L338) · [4](鞍山市生活垃圾分类管理条例.lean#L11) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 6 条 · 义务](行为规范001.lean#L459) · [第 7 条 · 直接负责事项](条文补录801.lean#L251) · [第 8 条 · 义务](行为规范001.lean#L463) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 10 条 · 鼓励事项](条文补录1501.lean#L278) · [第 11 条 · 制定编制主体](条文补录2201.lean#L155) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 14 条 · 义务](行为规范001.lean#L467) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 16 条 · 禁止](行为规范001.lean#L471) · [第 17 条 · 并列两项任务](条文补录1101.lean#L195) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L535) · [第 20 条 · 义务与禁止](条文补录601.lean#L391) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 22 条 · 加强工作](条文补录1701.lean#L207) · [第 23 条 · 义务](行为规范001.lean#L475) · [第 24 条 · 义务](行为规范001.lean#L479) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L763) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 29 条 · 分项义务](条文补录301.lean#L783) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 31 条 · 分项义务](条文补录301.lean#L806) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 35 条 · 义务](行为规范001.lean#L483) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 37 条 · 法律法规转致](条文补录1001.lean#L221) · [第 38 条 · 罚款区间](数值规则.lean#L206) · [第 39 条 · 罚款区间](条文补录001.lean#L1018) · [第 40 条 · 罚款区间](条文补录001.lean#L1032) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 42 条 · 何时开始施行](条文补录14202.lean#L185) |
| [鞍山市矿山地质环境治理恢复条例](原文/鞍山市矿山地质环境治理恢复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L826) · [4](鞍山市矿山地质环境治理恢复条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L513) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 9 条 · 加强工作](条文补录1701.lean#L220) · [10](鞍山市矿山地质环境治理恢复条例.lean#L27) · [第 11 条 · 规划方案核对](条文补录1401.lean#L182) · [第 12 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 14 条 · 义务](行为规范001.lean#L517) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 18 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 20 条 · 条件许可行为](条文补录901.lean#L194) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 23 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 24 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 25 条 · 报告报送要求](条文补录2401.lean#L50) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 29 条 · 罚款上限](条文补录101.lean#L400) · [第 30 条 · 限期指令核对](条文补录2601.lean#L82) · [第 31 条 · 罚款上限](条文补录101.lean#L411) · [第 32 条 · 罚款区间](数值规则.lean#L235) · [第 33 条 · 何时开始施行](条文补录14202.lean#L213) |
| [鞍山市矿山扬尘污染防治规定](原文/鞍山市矿山扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L842) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L524) · [第 7 条 · 义务](行为规范001.lean#L528) · [第 8 条 · 分句条件义务](条文补录601.lean#L430) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 10 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L532) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L273) · [13](鞍山市矿山扬尘污染防治规定.lean#L11) · [第 14 条 · 何时开始施行](条文补录001.lean#L1045) |
| [鞍山市社会治安综合治理条例](原文/鞍山市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6) | 24 | [1](鞍山市社会治安综合治理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [3](鞍山市社会治安综合治理条例.lean#L24) · [4](鞍山市社会治安综合治理条例.lean#L37) · [第 5 条 · 义务](行为规范001.lean#L111) · [6](鞍山市社会治安综合治理条例.lean#L50) · [7](鞍山市社会治安综合治理条例.lean#L63) · [8](鞍山市社会治安综合治理条例.lean#L76) · [第 9 条 · 分项义务](条文补录301.lean#L859) · [第 10 条 · 分项义务](条文补录301.lean#L881) · [第 11 条 · 分项义务](条文补录301.lean#L906) · [12](鞍山市社会治安综合治理条例.lean#L98) · [13](鞍山市社会治安综合治理条例.lean#L120) · [14](鞍山市社会治安综合治理条例.lean#L137) · [第 15 条 · 义务](行为规范001.lean#L115) · [第 16 条 · 义务](行为规范001.lean#L119) · [17](鞍山市社会治安综合治理条例.lean#L150) · [第 18 条 · 逐年办理](条文补录1201.lean#L377) · [第 19 条 · 义务](行为规范001.lean#L123) · [20](鞍山市社会治安综合治理条例.lean#L163) · [21](鞍山市社会治安综合治理条例.lean#L176) · [22](鞍山市社会治安综合治理条例.lean#L189) · [23](鞍山市社会治安综合治理条例.lean#L207) · [24](鞍山市社会治安综合治理条例.lean#L226) |
| [鞍山市科学技术进步条例](原文/鞍山市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L926) · [3](鞍山市科学技术进步条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 并列两项任务](条文补录1101.lean#L221) · [第 6 条 · 层级履行核对](条文补录4701.lean#L238) · [第 7 条 · 并列五项任务](条文补录1101.lean#L234) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 10 条 · 组织活动](条文补录1701.lean#L233) · [第 11 条 · 支持职责核对](条文补录2801.lean#L156) · [第 12 条 · 层级履行核对](条文补录4701.lean#L253) · [第 13 条 · 义务](行为规范001.lean#L539) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L169) · [第 15 条 · 并列两项任务](条文补录1101.lean#L247) · [第 16 条 · 鼓励事项](条文补录1501.lean#L292) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 并列两项任务](条文补录1101.lean#L260) · [第 20 条 · 并列三项任务](条文补录1101.lean#L273) · [21](鞍山市科学技术进步条例.lean#L25) · [第 22 条 · 办理管理主体](条文补录2201.lean#L207) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 24 条 · 义务](行为规范001.lean#L543) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 27 条 · 并列四项任务](条文补录1101.lean#L286) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 30 条 · 义务](行为规范001.lean#L547) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 35 条 · 鼓励支持职责核对](条文补录2801.lean#L182) · [第 36 条 · 明示途径核对](条文补录2701.lean#L64) · [第 37 条 · 为字限定与同案行为核对](条文补录8101.lean#L116) · [第 38 条 · 并列义务](条文补录401.lean#L587) · [第 39 条 · 层级履行核对](条文补录4701.lean#L268) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 42 条 · 层级履行核对](条文补录4701.lean#L283) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [44](鞍山市科学技术进步条例.lean#L48) · [第 45 条 · 分项义务](条文补录301.lean#L942) · [第 46 条 · 普遍禁止](条文补录701.lean#L144) · [第 47 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 48 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 52 条 · 任一情形](条文补录001.lean#L1058) · [第 53 条 · 何时开始施行](条文补录14202.lean#L227) |
| [鞍山市节约用水条例](原文/鞍山市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923) | 36 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L964) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L554) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范001.lean#L558) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 9 条 · 期限余量](数值规则.lean#L248) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 11 条 · 并列两项任务](条文补录1101.lean#L299) · [第 12 条 · 清单义务适用](条文补录2001.lean#L153) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 并列行为核对](条文补录2301.lean#L194) · [第 16 条 · 周期办理](条文补录1201.lean#L390) · [第 17 条 · 明示途径核对](条文补录2701.lean#L103) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 19 条 · 办理程度核对](条文补录2501.lean#L130) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 23 条 · 并列两项任务](条文补录1101.lean#L312) · [第 24 条 · 层级履行核对](条文补录4701.lean#L298) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L143) · [26](鞍山市节约用水条例.lean#L11) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 30 条 · 任一情形](条文补录001.lean#L1075) · [第 31 条 · 罚款区间](条文补录001.lean#L1091) · [第 32 条 · 罚款区间](条文补录001.lean#L1104) · [第 33 条 · 罚款区间](条文补录001.lean#L1117) · [第 34 条 · 罚款区间](条文补录001.lean#L1130) · [第 35 条 · 罚款区间](条文补录001.lean#L1143) · [第 36 条 · 何时开始施行](条文补录14202.lean#L241) |
| [鞍山市预防和制止家庭暴力办法](原文/鞍山市预防和制止家庭暴力办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47) | 15 | [1](鞍山市预防和制止家庭暴力办法.lean#L11) · [第 2 条 · 直接负责事项](条文补录801.lean#L356) · [第 3 条 · 并列义务](条文补录401.lean#L600) · [第 4 条 · 义务](行为规范001.lean#L130) · [5](鞍山市预防和制止家庭暴力办法.lean#L24) · [第 6 条 · 义务](行为规范001.lean#L134) · [第 7 条 · 义务](行为规范001.lean#L138) · [8](鞍山市预防和制止家庭暴力办法.lean#L37) · [第 9 条 · 分句条件义务](条文补录601.lean#L469) · [第 10 条 · 义务](行为规范001.lean#L142) · [11](鞍山市预防和制止家庭暴力办法.lean#L50) · [12](鞍山市预防和制止家庭暴力办法.lean#L63) · [13](鞍山市预防和制止家庭暴力办法.lean#L77) · [14](鞍山市预防和制止家庭暴力办法.lean#L90) · [15](鞍山市预防和制止家庭暴力办法.lean#L103) |
| [鞍山玉佛山风景名胜区条例](原文/鞍山玉佛山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 4 条 · 依规办理核对](条文补录3801.lean#L138) · [第 5 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 6 条 · 条件义务](条文补录401.lean#L613) · [第 7 条 · 义务](行为规范001.lean#L584) · [第 8 条 · 同句分段核对禁止与义务](条文补录13001.lean#L30) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 10 条 · 及时办理](条文补录1201.lean#L403) · [第 11 条 · 适用语境与履行义务](条文补录14207.lean#L11) · [第 12 条 · 制定文件](条文补录1601.lean#L441) · [第 13 条 · 义务限定核对·共同参与](条文补录10001.lean#L75) · [第 14 条 · 条件义务](条文补录401.lean#L626) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 17 条 · 依规办理核对](条文补录3801.lean#L152) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 20 条 · 规定要求核对](条文补录1401.lean#L195) · [第 21 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [23](鞍山玉佛山风景名胜区条例.lean#L11) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 25 条 · 罚款区间](条文补录001.lean#L1156) · [第 26 条 · 罚款区间](数值规则.lean#L278) · [第 27 条 · 罚款区间](条文补录001.lean#L1169) · [第 28 条 · 罚款区间](条文补录001.lean#L1186) · [第 29 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 30 条 · 罚款区间](条文补录001.lean#L1199) · [第 31 条 · 何时开始施行](条文补录14202.lean#L269) |
| [鞍山高新技术产业开发区管理条例](原文/鞍山高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b) | 27 | [1](鞍山高新技术产业开发区管理条例.lean#L36) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [9](鞍山高新技术产业开发区管理条例.lean#L51) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 11 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [12](鞍山高新技术产业开发区管理条例.lean#L72) · [13](鞍山高新技术产业开发区管理条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L288) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 16 条 · 期限余量](数值规则.lean#L291) · [第 17 条 · 前件合读与行使权利](条文补录15301.lean#L155) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 20 条 · 鼓励事项](条文补录1501.lean#L320) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 25 条 · 条件许可行为](条文补录901.lean#L207) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 27 条 · 何时开始施行](条文补录14202.lean#L283) |
| [鞍山市古树名木保护条例](原文/鞍山市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L202) · [第 7 条 · 可选办理方式](条文补录3101.lean#L152) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 9 条 · 义务](行为规范001.lean#L206) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 11 条 · 条件义务](条文补录401.lean#L119) · [第 12 条 · 主体许可行为](条文补录901.lean#L116) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 条件禁止](条文补录401.lean#L132) · [第 15 条 · 义务](行为规范001.lean#L210) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 18 条 · 阶段义务](条文补录501.lean#L93) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 义务](行为规范001.lean#L214) · [第 21 条 · 罚款区间](数值规则.lean#L69) · [第 22 条 · 罚款区间](条文补录001.lean#L192) · [第 23 条 · 分句条件义务](条文补录601.lean#L92) · [第 24 条 · 罚款区间](条文补录001.lean#L205) · [第 25 条 · 罚款区间](条文补录001.lean#L221) · [第 26 条 · 罚款区间](条文补录001.lean#L237) · [第 27 条 · 分句条件义务](条文补录601.lean#L105) · [第 28 条 · 罚款区间](条文补录001.lean#L250) · [第 29 条 · 任一情形](条文补录001.lean#L263) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 何时开始施行](条文补录001.lean#L280) |
| [鞍山市地方铁路管理条例](原文/鞍山市地方铁路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 6 条 · 阶段义务](条文补录501.lean#L106) · [第 7 条 · 并列义务](条文补录401.lean#L145) · [第 8 条 · 期限余量](数值规则.lean#L82) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 可选行为记录](条文补录9901.lean#L50) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 禁止](行为规范001.lean#L221) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 规定要求核对](条文补录1401.lean#L13) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 24 条 · 罚款上限](条文补录101.lean#L106) · [第 25 条 · 罚款区间](条文补录001.lean#L293) · [第 26 条 · 罚款区间](条文补录001.lean#L306) · [第 27 条 · 何时开始施行](条文补录001.lean#L319) |
| [鞍山市城市道路挖掘管理条例](原文/鞍山市城市道路挖掘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L272) · [第 6 条 · 阶段义务](条文补录501.lean#L145) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 9 条 · 工作日数余量](条文补录001.lean#L664) · [第 10 条 · 工作日数余量](条文补录001.lean#L679) · [第 11 条 · 义务](行为规范001.lean#L276) · [第 12 条 · 分句条件义务](条文补录601.lean#L222) · [第 13 条 · 列举情形之一](条文补录301.lean#L278) · [第 14 条 · 条件义务](条文补录401.lean#L288) · [第 15 条 · 阶段义务](条文补录501.lean#L158) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 17 条 · 清单义务适用](条文补录2001.lean#L55) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L68) · [第 19 条 · 立即办理](条文补录1201.lean#L130) · [第 20 条 · 及时办理](条文补录1201.lean#L143) · [第 21 条 · 数量下限](条文补录101.lean#L169) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L280) · [第 24 条 · 义务](行为规范001.lean#L284) · [第 25 条 · 主体权利行使](条文补录901.lean#L142) · [第 26 条 · 加强工作](条文补录1701.lean#L77) · [第 27 条 · 条件义务](条文补录401.lean#L301) · [第 28 条 · 罚款上限](条文补录101.lean#L182) · [第 29 条 · 罚款上限](条文补录101.lean#L198) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [33](施行日期.lean#L1) |
| [鞍山市工业遗产保护条例](原文/鞍山市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 会同办理](条文补录1201.lean#L234) · [第 9 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L287) · [第 12 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 13 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 14 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L62) · [第 15 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 16 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 19 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 22 条 · 禁止行为](条文补录001.lean#L777) · [第 23 条 · 并列行为核对](条文补录2301.lean#L96) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 25 条 · 及时办理](条文补录1201.lean#L247) · [第 26 条 · 阶段义务](条文补录501.lean#L210) · [第 27 条 · 阶段义务](条文补录501.lean#L223) · [第 28 条 · 层级履行核对](条文补录4701.lean#L163) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 鼓励事项](条文补录1501.lean#L110) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 鼓励事项](条文补录1501.lean#L124) · [第 33 条 · 机构身份与应办事项记录](条文补录14803.lean#L28) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 何时开始施行](条文补录001.lean#L796) |
| [鞍山市技术市场促进条例](原文/鞍山市技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 职责分工事项](条文补录801.lean#L176) · [第 4 条 · 并列三项任务](条文补录1101.lean#L130) · [第 5 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 6 条 · 禁止行为](条文补录001.lean#L889) · [第 7 条 · 签署事项核对](条文补录3001.lean#L12) · [第 8 条 · 直接负责事项](条文补录801.lean#L191) · [第 9 条 · 报告报送要求](条文补录2401.lean#L37) · [第 10 条 · 义务](行为规范001.lean#L376) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 13 条 · 可选办理依据核对](条文补录6301.lean#L42) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 15 条 · 期限余量](数值规则.lean#L164) · [第 16 条 · 可选办理依据核对](条文补录6301.lean#L58) · [第 17 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 18 条 · 可选办理方式](条文补录3101.lean#L194) · [第 19 条 · 制定编制主体](条文补录2201.lean#L103) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 22 条 · 鼓励事项](条文补录1501.lean#L166) · [第 23 条 · 鼓励事项](条文补录1501.lean#L180) · [第 24 条 · 可选行为记录](条文补录9901.lean#L88) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 26 条 · 义务](行为规范001.lean#L380) · [第 27 条 · 同版引条前件](条文补录10201.lean#L66) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 30 条 · 何时开始施行](条文补录14202.lean#L157) |
| [鞍山市文明行为促进条例](原文/鞍山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L407) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 义务](行为规范001.lean#L418) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 10 条 · 分项义务](条文补录301.lean#L423) · [第 11 条 · 分项义务](条文补录301.lean#L444) · [第 12 条 · 分项义务](条文补录301.lean#L472) · [第 13 条 · 分项义务](条文补录301.lean#L495) · [第 14 条 · 分项义务](条文补录301.lean#L520) · [第 15 条 · 分项义务](条文补录301.lean#L544) · [第 16 条 · 分项义务](条文补录301.lean#L564) · [第 17 条 · 分项义务](条文补录301.lean#L585) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 19 条 · 鼓励事项](条文补录1501.lean#L194) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 鼓励事项](条文补录1501.lean#L208) · [第 23 条 · 机构身份与应办事项记录](条文补录14803.lean#L46) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 31 条 · 义务](行为规范001.lean#L422) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 34 条 · 义务](行为规范001.lean#L426) · [第 35 条 · 义务](行为规范001.lean#L430) · [第 36 条 · 办理要求中的列举方式核对](条文补录9001.lean#L26) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 39 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 41 条 · 办理依据核对](条文补录3801.lean#L96) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 43 条 · 可选委托、授权及邀请](条文补录3101.lean#L208) · [第 44 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 45 条 · 并列义务](条文补录401.lean#L470) · [第 46 条 · 会同办理](条文补录1201.lean#L299) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 50 条 · 何时开始施行](条文补录001.lean#L944) |
| [鞍山市矿产资源保护条例](原文/鞍山市矿产资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 规定要求核对](条文补录1401.lean#L169) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 办理管理主体](条文补录2201.lean#L168) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 8 条 · 并列行为核对](条文补录2301.lean#L180) · [第 9 条 · 义务](行为规范001.lean#L490) · [第 10 条 · 分句条件义务](条文补录601.lean#L404) · [第 11 条 · 条件义务](条文补录401.lean#L548) · [第 12 条 · 条件义务](条文补录401.lean#L561) · [第 13 条 · 条件义务](条文补录401.lean#L574) · [第 14 条 · 期限余量](数值规则.lean#L219) · [第 15 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 16 条 · 义务](行为规范001.lean#L494) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 19 条 · 组织实施主体](条文补录2201.lean#L181) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 22 条 · 层级履行核对](条文补录4701.lean#L223) · [第 23 条 · 义务](行为规范001.lean#L498) · [第 24 条 · 义务](行为规范001.lean#L502) · [第 25 条 · 义务](行为规范001.lean#L506) · [第 26 条 · 并列三项任务](条文补录1101.lean#L208) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 28 条 · 组织实施主体](条文补录2201.lean#L194) · [第 29 条 · 列举行为行政处分核对](条文补录3401.lean#L54) · [第 30 条 · 法律法规转致](条文补录1001.lean#L247) · [第 31 条 · 何时开始施行](条文补录14202.lean#L199) |
| [鞍山市节约能源条例](原文/鞍山市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L980) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 职责分工事项](条文补录801.lean#L341) · [第 6 条 · 分句条件禁止](条文补录601.lean#L456) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 8 条 · 义务](行为规范001.lean#L565) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 10 条 · 义务](行为规范001.lean#L569) · [第 11 条 · 办理程度核对](条文补录2501.lean#L156) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 13 条 · 义务限定核对·所涉对象](条文补录10001.lean#L54) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 16 条 · 报告报送要求](条文补录2401.lean#L63) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 18 条 · 义务](行为规范001.lean#L573) · [第 19 条 · 义务](行为规范001.lean#L577) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 21 条 · 同版引条前件](条文补录10201.lean#L84) · [第 22 条 · 责令事项核对](条文补录2601.lean#L96) · [第 23 条 · 同版引条前件](条文补录10201.lean#L102) · [第 24 条 · 责令事项核对](条文补录2601.lean#L110) · [第 25 条 · 罚款区间](数值规则.lean#L265) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 29 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 30 条 · 何时开始施行](条文补录14202.lean#L255) |
