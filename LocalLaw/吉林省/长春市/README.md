# 长春市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 95 件**　共归档 95 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 4,222 / 4,222 个可计条号，其中 4,130 条涉及具体规则，另有 92 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [长春净月潭风景名胜区保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5)

索引公布日 2023-12-05，施行日 2023-12-05。

> 第四条　净月潭风景区具体范围为：北起石碑岭—净月潭大坝，南至南大顶子—马家岭，西起甘大山—邰家屯水库—长清公路，东至石碑岭—前罗全背—净月高新技术产业开发区与双阳区边界，面积为96.38平方公里。

[第 4 条 · 景区四至及面积 · 查看 Lean 形式化](长春净月潭风景名胜区保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区四至及面积。按原文列明东南西北界线的地标顺序，以公顷表示面积。 -/
inductive ScenicBoundary where
  | north | south | east | west

def article4Landmarks : ScenicBoundary → List String
  | .north => ["石碑岭", "净月潭大坝"]
  | .south => ["南大顶子", "马家岭"]
  | .west => ["甘大山", "邰家屯水库", "长清公路"]
  | .east => ["石碑岭", "前罗全背", "净月高新技术产业开发区与双阳区边界"]

def article4AreaHectares : Nat := 9638

theorem article4_northBoundaryLandmarks :
    article4Landmarks .north = ["石碑岭", "净月潭大坝"] := rfl

example : (article4Landmarks .east).length = 3 := by decide
example : article4Landmarks .west ≠ article4Landmarks .south := by decide
example : article4AreaHectares = 9638 := rfl
```

</details>

### [长春市人民代表大会专门委员会工作规则](https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50)

索引公布日 2023-04-14，施行日 2023-04-14。

> 第四条　专门委员会由主任委员、副主任委员和委员若干人组成。专门委员会主任委员、副主任委员和委员人选，由主席团在代表中提名，市人民代表大会全体会议通过。市人民代表大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，由主任会议在代表中提名，常务委员会会议通过。
> 专门委员会每届任期同市人民代表大会每届任期相同，履行职责到下届市人民代表大会产生新的专门委员会为止。

[第 4 条 · 闭会期间的个别副主任委员和部分委员任免 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间的个别副主任委员和部分委员任免。闭会期间的常委会任免程序以规定的人选范围、主任会议在代表中提名及常委会会议通过为条件。 -/
def interimCommitteeChange (inRecess eligibleOffice candidateIsDeputy nominatedByChairs approvedByStandingCommittee : Bool) : Bool :=
  inRecess && eligibleOffice && candidateIsDeputy && nominatedByChairs && approvedByStandingCommittee

theorem interimChangeRequiresEligibleOfficeAndNomination (recess office deputy nominated approved : Bool)
    (h : interimCommitteeChange recess office deputy nominated approved = true) :
    recess = true ∧ office = true ∧ nominated = true := by
  cases recess <;> cases office <;> cases deputy <;> cases nominated <;> cases approved <;>
    simp_all [interimCommitteeChange]

example : interimCommitteeChange true true true true true = true := rfl
example : interimCommitteeChange true true true false true = false := rfl
example : interimCommitteeChange true false true true true = false := rfl
```

</details>

> 第七条　专门委员会主任委员主持专门委员会的工作，副主任委员协助主任委员工作。

[第 7 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。主任主持，副主任协助。 -/
def specialCommitteeLeadership7 (chair leads deputy assistsChair : Bool) : Bool := (chair && leads) || (deputy && assistsChair)
theorem specialCommitteeLeadership7Positive : specialCommitteeLeadership7 false false true true = true := rfl
example : specialCommitteeLeadership7 false false true true = true := rfl
example : specialCommitteeLeadership7 false false true false = false := rfl
```

</details>

> 第八条　向主席团或者常务委员会提出属于市人民代表大会或者常务委员会职权范围内与本委员会有关的议案，组织起草有关议案草案。

[第 8 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。专门委员会向主席团或常委会提议案并组织起草，事项须在法定职权且与本委员会有关。 -/
def specialCommitteeLegislation8 (committeeRelated withinCongressOrStandingPowers toPresidium toStandingCommittee organizesDraft : Bool) : Bool := committeeRelated && withinCongressOrStandingPowers && (toPresidium || toStandingCommittee) && organizesDraft
theorem specialCommitteeLegislation8Positive : specialCommitteeLegislation8 true true false true true = true := rfl
example : specialCommitteeLegislation8 true true false true true = true := rfl
example : specialCommitteeLegislation8 true false false true true = false := rfl
```

</details>

> 第九条　审议主席团或者常务委员会交付的议案，提出报告。

[第 9 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。审议主席团、常委会交付议案并报告。 -/
def specialCommitteeBillReview9 (referredByPresidium referredByStandingCommittee bill reviews reports : Bool) : Bool := (referredByPresidium || referredByStandingCommittee) && bill && reviews && reports
theorem specialCommitteeBillReview9Positive : specialCommitteeBillReview9 false true true true true = true := rfl
example : specialCommitteeBillReview9 false true true true true = true := rfl
example : specialCommitteeBillReview9 false true true true false = false := rfl
```

</details>

> 第十二条　承担常务委员会专题询问的具体组织实施工作。

[第 12 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。负责常委会专题询问的组织实施。 -/
def specialCommitteeInquiry12 (standingCommitteeInquiry specificOrganization implementation : Bool) : Bool := standingCommitteeInquiry && specificOrganization && implementation
theorem specialCommitteeInquiry12Positive : specialCommitteeInquiry12 true true true = true := rfl
example : specialCommitteeInquiry12 true true true = true := rfl
example : specialCommitteeInquiry12 false true true = false := rfl
```

</details>

> 第十三条　按照常务委员会工作安排，听取市人民政府工作部门、市监察委员会、市中级人民法院、市人民检察院的专题汇报，提出建议。

[第 13 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依常委会安排听取四类机关专题汇报并提出建议。 -/
def specialCommitteeBriefing13 (standingCommitteeArranged cityDepartment supervisionCommission intermediateCourt cityProcuratorate recommendations : Bool) : Bool := standingCommitteeArranged && (cityDepartment || supervisionCommission || intermediateCourt || cityProcuratorate) && recommendations
theorem specialCommitteeBriefing13Positive : specialCommitteeBriefing13 true false false false true true = true := rfl
example : specialCommitteeBriefing13 true false false false true true = true := rfl
example : specialCommitteeBriefing13 false false false false true true = false := rfl
```

</details>

> 第十五条　研究办理代表议案、建议、批评和意见，负责有关议案、建议、批评和意见的督促办理工作。

[第 15 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。研究处理代表议案及建议批评意见并督办。 -/
def specialCommitteeDeputyItems15 (deputyProposal bill suggestion criticism opinion processing supervision : Bool) : Bool := deputyProposal && (bill || suggestion || criticism || opinion) && processing && supervision
theorem specialCommitteeDeputyItems15Positive : specialCommitteeDeputyItems15 true false false false true true true = true := rfl
example : specialCommitteeDeputyItems15 true false false false true true true = true := rfl
example : specialCommitteeDeputyItems15 false false false false true true true = false := rfl
```

</details>

> 第十六条　审议主席团或者主任会议交付的质询案，听取受质询机关的答复，进行审议、提出报告。

[第 16 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。审议交付质询案、听取答复并报告。 -/
def specialCommitteeInterpellation16 (presidiumReferral chairsMeetingReferral hearsAnswer deliberates reports : Bool) : Bool := (presidiumReferral || chairsMeetingReferral) && hearsAnswer && deliberates && reports
theorem specialCommitteeInterpellation16Positive : specialCommitteeInterpellation16 false true true true true = true := rfl
example : specialCommitteeInterpellation16 false true true true true = true := rfl
example : specialCommitteeInterpellation16 false true false true true = false := rfl
```

</details>

> 第二十条　承担常务委员会视察的具体组织实施工作。

[第 20 条 · 全文 · 查看 Lean 形式化](长春市人民代表大会专门委员会工作规则.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。承办常委会视察组织实施。 -/
def specialCommitteeInspection20 (standingCommitteeInspection specificOrganization implementation : Bool) : Bool := standingCommitteeInspection && specificOrganization && implementation
theorem specialCommitteeInspection20Positive : specialCommitteeInspection20 true true true = true := rfl
example : specialCommitteeInspection20 true true true = true := rfl
example : specialCommitteeInspection20 true true false = false := rfl
```

</details>

### [长春市人民代表大会常务委员会主任会议工作规则](https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1)

索引公布日 2023-04-14，施行日 2023-04-14。

> 第二条　主任会议由常务委员会主任、副主任和秘书长组成。

[第 2 条 · 主任会议组成人员 · 查看 Lean 形式化](长春市人民代表大会常务委员会主任会议工作规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任会议组成人员。主任、副主任和秘书长属于组成人员 -/
inductive MeetingRole where
  | chair | deputyChair | secretaryGeneral | deputySecretaryGeneral | other

def memberByRole : MeetingRole → Bool
  | .chair | .deputyChair | .secretaryGeneral => true
  | .deputySecretaryGeneral | .other => false

theorem deputySecretaryRoleExcluded : memberByRole .deputySecretaryGeneral = false := by decide

example : memberByRole .secretaryGeneral = true := by decide
example : memberByRole .other = false := by decide
```

</details>

> 第八条　主任会议的议题，由秘书长或者秘书长委托的副秘书长综合主任会议组成人员、专门委员会和常务委员会办事机构、工作机构提请审议决定的事项，提出议题建议，报请主任或者主任委托主持会议的副主任确定。

[第 8 条 · 议题提出与确定权限 · 查看 Lean 形式化](长春市人民代表大会常务委员会主任会议工作规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议题提出与确定权限。议题由秘书长或其委托的副秘书长提出并报主任或受委托主持的副主任确定 -/
def meetingAgendaAuthority (proposedBySecretaryOrDelegate confirmedByChairOrPresidingDelegate : Bool) : Bool :=
  proposedBySecretaryOrDelegate && confirmedByChairOrPresidingDelegate

theorem meetingAgendaAuthorityRequiresConfirmedByChairOrPresidingDelegate (proposedBySecretaryOrDelegate : Bool) : meetingAgendaAuthority proposedBySecretaryOrDelegate false = false := by
  cases proposedBySecretaryOrDelegate <;> decide

example : meetingAgendaAuthority true true = true := by decide
example : meetingAgendaAuthority true false = false := by decide
```

</details>

### [长春市人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71)

索引公布日 2023-04-16，施行日 2023-04-16。

> 第二十三条　市人大常委会会议审议提请任命市人民政府秘书长、局长、委员会主任等政府组成人员，市监察委员会副主任，市中级人民法院副院长，市人民检察院副检察长时，拟任命人员应当到会作供职发言。供职发言材料印发常委会会议。
> 市人民代表大会换届后，拟任命的新一届市人民政府组成人员中，继续提名担任原部门领导职务的可以不再作供职发言。

[第 23 条 · 市人大常委会审议市政府组成人员提请任命时的供职发言 · 查看 Lean 形式化](长春市人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会审议市政府组成人员提请任命时的供职发言。市政府组成人员的提请任命经常委会会议审议时原则上到会发言。大会换届后，新一届人员继续提名担任原部门领导职务的可以免作。 -/
def governmentAppointmentSpeechRequired (underReview afterTermChange inNewGovernment renominatedForOriginalDepartmentLeadership : Bool) : Bool :=
  underReview && !(afterTermChange && inNewGovernment && renominatedForOriginalDepartmentLeadership)

theorem governmentSpeechCanBeOmittedIffRenewalConditions (afterChange newGovernment sameDepartment : Bool) :
    governmentAppointmentSpeechRequired true afterChange newGovernment sameDepartment = false ↔
      afterChange = true ∧ newGovernment = true ∧ sameDepartment = true := by
  cases afterChange <;> cases newGovernment <;> cases sameDepartment <;>
    simp [governmentAppointmentSpeechRequired]

example : governmentAppointmentSpeechRequired true true true true = false := rfl
example : governmentAppointmentSpeechRequired true true true false = true := rfl
example : governmentAppointmentSpeechRequired true false true true = true := rfl
```

</details>

### [长春市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c)

索引公布日 2023-04-14，施行日 2023-04-14。

> 第三十五条　对于确定为大会议案，但不列入大会议程的，有关机关应当根据大会通过的关于议案的处理决定办理，在市人民代表大会后，向市人民代表大会常务委员会提出议案办理方案的报告，并在市人民代表大会下次会议举行前，向常务委员会报告议案办理情况，经常务委员会审议通过后，向市人民代表大会下次会议作出书面报告。

[第 35 条 · 确认属于大会议案但未列入大会议程的报告程序 · 查看 Lean 形式化](长春市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确认属于大会议案但未列入大会议程的报告程序。办理机关应按大会处理决定办理，向常委会报告办理方案及进度，经常委会审议通过后向下次大会书面报告。 -/
def deferredMotionWrittenReportReady (recognized omittedFromAgenda followsDecision planReportedAfterMeeting progressReportedBeforeNextMeeting approvedByStandingCommittee : Bool) : Bool :=
  recognized && omittedFromAgenda && followsDecision && planReportedAfterMeeting &&
    progressReportedBeforeNextMeeting && approvedByStandingCommittee

theorem deferredMotionWrittenReportNeedsPriorSteps (decision plan progress approved : Bool)
    (ready : deferredMotionWrittenReportReady true true decision plan progress approved = true) :
    plan = true ∧ progress = true ∧ approved = true := by
  cases decision <;> cases plan <;> cases progress <;> cases approved <;>
    simp_all [deferredMotionWrittenReportReady]

example : deferredMotionWrittenReportReady true true true true true true = true := rfl
example : deferredMotionWrittenReportReady true true true true false true = false := rfl
example : deferredMotionWrittenReportReady true true true true true false = false := rfl
```

</details>

> 第五十二条　补选市人民代表大会常务委员会主任、副主任、秘书长、委员，市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长时，候选人数可以多于应选人数，也可以同应选人数相等。

[第 52 条 · 本条所列职位补选的候选人数下限 · 查看 Lean 形式化](长春市人民代表大会议事规则.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条所列职位补选的候选人数下限。候选人数与应选人数相等或更多均符合本条人数条件。 -/
def byElectionCandidateCountAllowed (candidates seats : Nat) : Prop :=
  seats ≤ candidates

theorem tooFewCandidatesFailByElectionCount (candidates seats : Nat) (h : candidates < seats) :
    ¬ byElectionCandidateCountAllowed candidates seats := by
  exact Nat.not_le_of_gt h

example : byElectionCandidateCountAllowed 2 2 := by
  unfold byElectionCandidateCountAllowed
  decide
example : byElectionCandidateCountAllowed 3 2 := by
  unfold byElectionCandidateCountAllowed
  decide
example : ¬ byElectionCandidateCountAllowed 1 2 := by
  unfold byElectionCandidateCountAllowed
  decide
```

</details>

### [长春市企业负担监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b)

索引公布日 2017-04-14，施行日 2017-04-14。

> 第三条　本条例所称企业，包括在本市行政区域内依法登记注册的各类企业和个体工商户。

[第 3 条 · 企业定义 · 查看 Lean 形式化](长春市企业负担监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业定义。在本市行政区域依法登记注册的企业和个体工商户均纳入定义。 -/
inductive BusinessKind where
  | enterprise | soleTrader | other

def coveredEnterprise (kind : BusinessKind) (withinMunicipality lawfulRegistration : Bool) : Bool :=
  match kind with
  | .enterprise | .soleTrader => withinMunicipality && lawfulRegistration
  | .other => false

theorem registeredLocalSoleTraderIncluded :
    coveredEnterprise .soleTrader true true = true := by decide

example : coveredEnterprise .enterprise true true = true := by decide
example : coveredEnterprise .enterprise true false = false := by decide
example : coveredEnterprise .soleTrader false true = false := by decide
```

</details>

### [长春市伊通河城区段管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f)

索引公布日 2023-04-17，施行日 2023-04-17。

> 第二十六条　在伊通河城区段管理范围内从事其他有损城市市容和环境卫生的行为，依据《长春市市容和环境卫生管理条例》的有关规定予以处罚。

[第 26 条 · 全文 · 查看 Lean 形式化](长春市伊通河城区段管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。伊通河城区段管理区有损市容环卫的其他行为按相关条例处罚。 -/
def yitongSanitationEnforcement26 (urbanYitongManagedArea harmsAppearanceOrSanitation statutoryCitation : Bool) : Bool := urbanYitongManagedArea && harmsAppearanceOrSanitation && statutoryCitation
theorem yitongSanitationEnforcement26Positive : yitongSanitationEnforcement26 true true true = true := rfl
example : yitongSanitationEnforcement26 true true true = true := rfl
example : yitongSanitationEnforcement26 false true true = false := rfl
```

</details>

### [长春市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e)

索引公布日 2024-04-02，施行日 2024-04-02。

> 第十二条　推进经营主体年度报告涉及社保、市场监管、税务等事项的“多报合一”改革。经营主体提交的年度报告涉及政府有关部门已有的信息，政府有关部门应当共享，经营主体无需重复提交。

[第 12 条 · 经营主体年度报告涉及有关政府部门已有信息时的共享与重复提交 · 查看 Lean 形式化](长春市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营主体年度报告涉及有关政府部门已有信息时的共享与重复提交。年度报告涉及部门已有信息的，有关部门共享该信息，经营主体无需重复提交。 -/
def annualReportReuseApplies (inAnnualReport alreadyHeldByDepartment : Bool) : Bool :=
  inAnnualReport && alreadyHeldByDepartment

theorem annualReportReuseRequiresBothConditions (inReport held : Bool) :
    annualReportReuseApplies inReport held = true ↔ inReport = true ∧ held = true := by
  cases inReport <;> cases held <;> simp [annualReportReuseApplies]

example : annualReportReuseApplies true true = true := rfl
example : annualReportReuseApplies true false = false := rfl
example : annualReportReuseApplies false true = false := rfl
```

</details>

> 第二十一条　市、县（市）区人民政府应当将所属部门及乡镇人民政府、街道办事处行使的行政职权及其依据、行使主体、运行流程和相应责任，以权责清单形式在政府网站等载体公布（涉密权责事项除外）。

[第 21 条 · 行政权责清单的公开范围及涉密例外 · 查看 Lean 形式化](长春市优化营商环境条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政权责清单的公开范围及涉密例外。市和县级相关政府对纳入范围的行政权责以清单形式公开，涉密事项除外。 -/
def publicResponsibilityListRequired (inCoveredScope confidential : Bool) : Bool :=
  inCoveredScope && !confidential

theorem confidentialItemsAreExemptFromPublicList (inScope : Bool) :
    publicResponsibilityListRequired inScope true = false := by
  cases inScope <;> rfl

example : publicResponsibilityListRequired true false = true := rfl
example : publicResponsibilityListRequired true true = false := rfl
example : publicResponsibilityListRequired false false = false := rfl
```

</details>

### [长春市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3)

索引公布日 2024-12-03，施行日 2025-01-01。

> 第四条　职工个人缴存的住房公积金和职工所在单位为职工缴存的住房公积金，属于职工个人所有。

[第 4 条 · 住房公积金缴存的归属 · 查看 Lean 形式化](长春市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住房公积金缴存的归属。职工自行缴存或单位为职工缴存的住房公积金均归该职工个人所有。 -/
inductive HousingContribution where
  | employeePaid (employee : Nat)
  | employerPaid (employer employee : Nat)

def article4Owner : HousingContribution → Nat
  | .employeePaid employee => employee
  | .employerPaid _ employee => employee

theorem article4_employerContributionBelongsToEmployee (employer employee : Nat) :
    article4Owner (.employerPaid employer employee) = employee := rfl

example : article4Owner (.employeePaid 3) = 3 := rfl
example : article4Owner (.employerPaid 4 3) ≠ 4 := by decide
```

</details>

> 第二十二条　单位和职工缴存的住房公积金利息和职工支付的住房公积金贷款利息，按照国家规定的利率计算。

[第 22 条 · 缴存利息与贷款利息的利率来源 · 查看 Lean 形式化](长春市住房公积金管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缴存利息与贷款利息的利率来源。单位和职工的缴存利息及职工支付的住房公积金贷款利息均采用国家规定的利率。 -/
inductive HousingInterest where
  | employerDeposit | employeeDeposit | employeeLoan | other

inductive HousingRateSource where
  | national
  deriving DecidableEq

def article22RateSource : HousingInterest → Option HousingRateSource
  | .employerDeposit | .employeeDeposit | .employeeLoan => some .national
  | .other => none

theorem article22_employerDepositUsesNationalRate :
    article22RateSource .employerDeposit = some .national := rfl

example : article22RateSource .employeeLoan = some .national := rfl
example : article22RateSource .other ≠ some .national := by decide
```

</details>

### [长春市供水条例](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678)

索引公布日 2021-12-03，施行日 2021-12-03。

> 第二十九条　新建、扩建、改建的二次供水贮水箱（池）必须采取防腐措施并严格清洗消毒，注水后应当由具有资质的水质检测机构进行全项水质化验，检验合格后，方可投入使用。

[第 29 条 · 全文 · 查看 Lean 形式化](长春市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。二次供水贮水箱池防腐清洗后，须经资质机构全项检测合格才投入使用。 -/
def secondaryWaterTankRelease29 (newTank expandedTank alteredTank protectedAndCleaned qualifiedInspection fullWaterTestsPassed : Bool) : Bool := (newTank || expandedTank || alteredTank) && protectedAndCleaned && qualifiedInspection && fullWaterTestsPassed
theorem secondaryWaterTankRelease29Positive : secondaryWaterTankRelease29 false false true true true true = true := rfl
example : secondaryWaterTankRelease29 false false true true true true = true := rfl
example : secondaryWaterTankRelease29 false false true true true false = false := rfl
```

</details>

### [长春市保护老年人合法权益条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443)

国家库快照版本 4028abcc612777930161282258096443。

> 第五条　每年公历九月一日为长春市老年节。

[第 5 条 · 全文 · 查看 Lean 形式化](长春市保护老年人合法权益条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。每年公历9月1日为市老年节。 -/
def seniorDay5 (month day : Nat) : Bool := decide (month = 9 ∧ day = 1)
theorem seniorDayDate5 : seniorDay5 9 1 = true := by decide
example : seniorDay5 8 31 = false := by decide
example : seniorDay5 9 2 = false := by decide
```

</details>

> 第十二条　保护老年人的房产所有权、租赁权、居住权。
> （一）子女和亲属不得强行挤占老年人的住房；未经老年人同意，子女和亲属不得将产权属于老年人的房屋出卖、出租或者拆除；
> （二）住房发生拆迁、对换、翻建、变更租赁关系等情况时，子女和亲属不得趁机改变老年人应有的居住条件；
> （三）城镇小区开发和房屋改造，对属于社会救济户的老年人，应免收房屋扩大面积款等费用，并在楼层、朝向上给予照顾；
> （四）赡养人不得以任何借口强迫老年人夫妇分居。

[第 12 条 · 第一项后半句 · 查看 Lean 形式化](长春市保护老年人合法权益条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项后半句。子女或亲属未经同意不得出卖、出租或拆除老年人产权房屋 -/
inductive HousingAct where
  | sell | rent | demolish | other
  deriving DecidableEq

def housingDispositionProhibited
    (childOrRelative elderOwned consent : Bool) (action : HousingAct) : Prop :=
  childOrRelative = true ∧ elderOwned = true ∧ consent = false ∧
    (action = .sell ∨ action = .rent ∨ action = .demolish)

theorem unconsented_lease_prohibited (childOrRelative elderOwned consent : Bool)
    (hRelation : childOrRelative = true) (hTitle : elderOwned = true)
    (hConsent : consent = false) :
    housingDispositionProhibited childOrRelative elderOwned consent .rent :=
  ⟨hRelation, hTitle, hConsent, Or.inr (Or.inl rfl)⟩

example : housingDispositionProhibited true true false .rent := by
  unfold housingDispositionProhibited
  decide

example : ¬ housingDispositionProhibited true true true .rent := by
  unfold housingDispositionProhibited
  decide
```

</details>

> 第二十七条　本条例的下列用语含义是：
> （一）本条例所指老年人，是指六十周岁以上（含六十周岁）的公民；
> （二）子女系指婚生子女、非婚生子女、养子女和受老年人抚养教育过的继子女；
> （三）赡养人系指老年人的子女和子女已经死亡的有负担能力的孙子女、外孙子女。

[第 27 条 · 第三项孙子女、外孙子女分支 · 查看 Lean 形式化](长春市保护老年人合法权益条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项孙子女、外孙子女分支。在子女已经死亡时，有负担能力的孙子女、外孙子女属于赡养人 -/
def grandchildSupporter (grandchild childrenDeceased hasCapacity : Bool) : Bool :=
  grandchild && childrenDeceased && hasCapacity

theorem capable_grandchild_when_children_deceased
    (grandchild childrenDeceased hasCapacity : Bool)
    (hRelation : grandchild = true) (hDeath : childrenDeceased = true)
    (hCapacity : hasCapacity = true) :
    grandchildSupporter grandchild childrenDeceased hasCapacity = true := by
  simp [grandchildSupporter, hRelation, hDeath, hCapacity]

example : grandchildSupporter true true true = true := by decide

example : grandchildSupporter true true false = false := by decide
```

</details>

### [长春市公共交通治安管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第一条　为了加强公共交通治安管理，维护公共交通治安秩序，保障公共安全，保护乘客、公共交通经营者及其从业人员合法权益，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以维护公共交通治安秩序和保障公共安全构成条文所列的两项目的。 -/
def transitPurposeRule (protectOrder protectSafety : Bool) : Bool :=
  protectOrder && protectSafety

theorem transitPurpose (protectOrder : Bool) :
    transitPurposeRule protectOrder false = false := by
  simp [transitPurposeRule]

example : transitPurposeRule true true = true := by decide
example : transitPurposeRule true false = false := by decide
example : transitPurposeRule false true = false := by decide
```

</details>

> 第三条　公共交通治安管理应当坚持以人为本、安全第一、预防为主、教育与处罚相结合的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。同时体现预防为主以及教育与处罚相结合的原则。 -/
def transitPrinciplesRule (preventionFirst combineEducationAndSanctions : Bool) : Bool :=
  preventionFirst && combineEducationAndSanctions

theorem transitPrinciples (preventionFirst : Bool) :
    transitPrinciplesRule preventionFirst false = false := by
  simp [transitPrinciplesRule]

example : transitPrinciplesRule true true = true := by decide
example : transitPrinciplesRule true false = false := by decide
example : transitPrinciplesRule false true = false := by decide
```

</details>

> 第四条　市、县（市）、双阳区、九台区人民政府应当加强对本行政区域内公共交通治安管理工作的领导，统筹推进城乡公共交通治安防控体系建设，将应当由政府承担的公共交通治安管理经费列入本级财政预算。

[第 4 条 · 财政预算 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算。属于政府承担的公共交通治安管理经费应当列入本级财政预算。 -/
def localBudgetDutyRule (costBorneByGovernment includedInLocalBudget : Bool) : Bool :=
  !costBorneByGovernment || includedInLocalBudget

theorem localBudgetDuty (includedInLocalBudget : Bool) :
    localBudgetDutyRule true includedInLocalBudget = includedInLocalBudget := by
  simp [localBudgetDutyRule]

example : localBudgetDutyRule true true = true := by decide
example : localBudgetDutyRule true false = false := by decide
example : localBudgetDutyRule false false = true := by decide
```

</details>

> 第五条　市、县（市）、双阳区、九台区公安机关是本行政区域内公共交通治安管理的主管部门，负责公共交通治安管理工作，指导和监督公共交通经营者落实治安管理责任，维护公共交通治安秩序。
> 发展和改革、规划和自然资源、政务服务和数字化建设、文化广播电视和旅游、市场监督管理、应急管理、城市管理、城乡建设、交通运输、财政、教育、网信等部门和消防救援机构应当按照各自职责，做好公共交通治安管理的相关工作。

[第 5 条 · 主管部门职责 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门职责。主管公安机关应指导并监督公共交通经营者落实治安管理责任。 -/
def policeOversightRule (providesGuidance supervisesImplementation : Bool) : Bool :=
  providesGuidance && supervisesImplementation

theorem policeOversight (providesGuidance : Bool) :
    policeOversightRule providesGuidance false = false := by
  simp [policeOversightRule]

example : policeOversightRule true true = true := by decide
example : policeOversightRule true false = false := by decide
example : policeOversightRule false true = false := by decide
```

</details>

> 第七条　公共交通经营者的主要负责人为治安防范责任人。
> 公共交通经营者应当依法履行公共交通治安防范义务，将治安防范工作纳入管理目标，建立健全治安防范制度，落实治安防范措施，保障必需的投入。

[第 7 条 · 经营者管理制度 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者管理制度。经营者将防范工作纳入管理目标，并建立健全相关制度。 -/
def operatorGovernanceRule (inManagementObjectives hasManagementSystem : Bool) : Bool :=
  inManagementObjectives && hasManagementSystem

theorem operatorGovernance (inManagementObjectives : Bool) :
    operatorGovernanceRule inManagementObjectives false = false := by
  simp [operatorGovernanceRule]

example : operatorGovernanceRule true true = true := by decide
example : operatorGovernanceRule true false = false := by decide
example : operatorGovernanceRule false true = false := by decide
```

</details>

> 第十一条　公共交通经营者应当树立运营服从安全的理念，建立治安隐患排查和风险预警机制，落实巡查巡检责任，及时发现、消除可能影响公共交通安全的风险隐患，重大风险隐患应当及时向公安机关、交通运输等部门报告。

[第 11 条 · 重大风险报告 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大风险报告。重大风险隐患应当及时向公安机关、交通运输等部门报告。 -/
def majorRiskReportRule (hasMajorRisk timelyReportToDepartments : Bool) : Bool :=
  !hasMajorRisk || timelyReportToDepartments

theorem majorRiskReport (timelyReportToDepartments : Bool) :
    majorRiskReportRule true timelyReportToDepartments = timelyReportToDepartments := by
  simp [majorRiskReportRule]

example : majorRiskReportRule true true = true := by decide
example : majorRiskReportRule true false = false := by decide
example : majorRiskReportRule false false = true := by decide
```

</details>

> 第十八条　公共交通工具应当依法经检验合格，并按照国家有关标准配备安全锤、灭火器以及紧急报警、安全隔离、车门紧急开启、防盗等技术安全防范设施设备，设置明显的安全警示标志，任何单位和个人不得随意改动。

[第 18 条 · 车辆检验与警示 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆检验与警示。公共交通工具应当依法经检验合格并设置明显的安全警示标志。 -/
def vehicleInspectionAndWarningRule (passedLawfulInspection hasVisibleWarnings : Bool) : Bool :=
  passedLawfulInspection && hasVisibleWarnings

theorem vehicleInspectionAndWarning (passedLawfulInspection : Bool) :
    vehicleInspectionAndWarningRule passedLawfulInspection false = false := by
  simp [vehicleInspectionAndWarningRule]

example : vehicleInspectionAndWarningRule true true = true := by decide
example : vehicleInspectionAndWarningRule true false = false := by decide
example : vehicleInspectionAndWarningRule false true = false := by decide
```

</details>

> 第十九条　城市轨道交通车站、汽车客运站应当配备防毒面具、空气呼吸机、防爆毯、防爆罐、防护服等必要的防护防爆器材和装备。

[第 19 条 · 站点必要防护装备义务 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L297)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 站点必要防护装备义务。轨道交通车站和汽车客运站须配备必要的防护防爆器材。仅建模场所与配置义务。 -/
def publicTransitProtectiveEquipmentCompliance (urbanRailOrPassengerCoachStation necessaryProtectiveAndExplosionProtectionEquipment : Bool) : Bool :=
  !(urbanRailOrPassengerCoachStation) || (necessaryProtectiveAndExplosionProtectionEquipment)
theorem publicTransitProtectiveEquipmentComplianceRequired (necessaryProtectiveAndExplosionProtectionEquipment : Bool) :
    publicTransitProtectiveEquipmentCompliance true necessaryProtectiveAndExplosionProtectionEquipment = true ↔ necessaryProtectiveAndExplosionProtectionEquipment = true := by
  simp [publicTransitProtectiveEquipmentCompliance]
example : publicTransitProtectiveEquipmentCompliance true true = true := by decide
example : publicTransitProtectiveEquipmentCompliance true false = false := by decide
```

</details>

> 第二十条　城市轨道交通车站、汽车客运站应当对进站的人员、物品和公共交通工具实施安全检查。对拒不接受安全检查的，应当拒绝其进站、乘车。对安全检查发现的违禁物品和管制物品，应当予以扣留并立即向公安机关报告；发现涉嫌违法犯罪人员，应当及时向公安机关报告。
> 公安机关应当会同交通运输部门指导公共交通经营者开展安全检查工作，提高安全检查识别能力和效果，并推动落实国家有关安检互认、减少重复安检的规定。

[第 20 条 · 行政机关协作 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机关协作。公安机关会同交通运输部门开展业务指导，并推动落实国家有关安检互认、减少重复安检的规定。 -/
def departmentCoordinationRule (jointOperatorGuidance promotesMutualRecognition : Bool) : Bool :=
  jointOperatorGuidance && promotesMutualRecognition

theorem departmentCoordination (jointOperatorGuidance : Bool) :
    departmentCoordinationRule jointOperatorGuidance false = false := by
  simp [departmentCoordinationRule]

example : departmentCoordinationRule true true = true := by decide
example : departmentCoordinationRule true false = false := by decide
example : departmentCoordinationRule false true = false := by decide
```

</details>

> 第二十一条　单位或者个人在公共交通工具、场站范围内举办或者实施可能引发客流规模聚集、影响公共交通运营治安管理秩序的活动或者行为的，应当征得公共交通经营者的同意，公共交通经营者应当采取相应处置措施，并向公安机关、交通运输等部门报告。举办大型群众性活动的，按照国务院《大型群众性活动安全管理条例》的规定执行。

[第 21 条 · 活动事先同意 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动事先同意。单位或个人在公共交通工具、场站范围内举办或者实施具有条文所述影响的活动或行为，应当取得经营者同意。 -/
def eventConsentRule (qualifyingEvent operatorConsent : Bool) : Bool :=
  !qualifyingEvent || operatorConsent

theorem eventConsent (operatorConsent : Bool) :
    eventConsentRule true operatorConsent = operatorConsent := by
  simp [eventConsentRule]

example : eventConsentRule true true = true := by decide
example : eventConsentRule true false = false := by decide
example : eventConsentRule false false = true := by decide
```

</details>

> 第二十三条　城市轨道交通、公共汽电车等公共交通经营者应当采取措施监测客流状况，遇有客流规模聚集、影响公共交通运营秩序的，应当及时采取疏散乘客和车辆、临时限制客流、临时封站、暂停运营等应急处置措施，同时向公安机关、交通运输等部门报告。

[第 23 条 · 客流情况报告 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客流情况报告。客流规模聚集并影响运营秩序时，经营者同时报告公安机关、交通运输等部门。 -/
def crowdReportRule (crowdDisruptsOperations concurrentReportToDepartments : Bool) : Bool :=
  !crowdDisruptsOperations || concurrentReportToDepartments

theorem crowdReport (concurrentReportToDepartments : Bool) :
    crowdReportRule true concurrentReportToDepartments = concurrentReportToDepartments := by
  simp [crowdReportRule]

example : crowdReportRule true true = true := by decide
example : crowdReportRule true false = false := by decide
example : crowdReportRule false false = true := by decide
```

</details>

> 第二十五条　公共汽电车、出租汽车从业人员应当履行安全注意义务，发现乘客携带违禁物品和管制物品的，应当制止其乘车；制止无效的，及时向公安机关报告。

[第 25 条 · 制止无效后报告 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制止无效后报告。公共汽电车、出租汽车从业人员对条文所指乘车行为制止无效的，应及时报告公安机关。 -/
def driverReportRule (interventionFailed timelyPoliceReport : Bool) : Bool :=
  !interventionFailed || timelyPoliceReport

theorem driverReport (timelyPoliceReport : Bool) :
    driverReportRule true timelyPoliceReport = timelyPoliceReport := by
  simp [driverReportRule]

example : driverReportRule true true = true := by decide
example : driverReportRule true false = false := by decide
example : driverReportRule false false = true := by decide
```

</details>

> 第二十九条　市、县（市）、双阳区、九台区人民政府应当将公共交通治安管理纳入平安建设、诚信体系建设内容，建立公共交通治安管理协调机制，及时协调解决公共交通治安管理中的重大问题。

[第 29 条 · 政府协调机制 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府协调机制。将公共交通治安管理纳入平安建设、诚信体系建设，并建立协调机制。 -/
def governmentCoordinationRule (includedInBothPrograms hasCoordinationMechanism : Bool) : Bool :=
  includedInBothPrograms && hasCoordinationMechanism

theorem governmentCoordination (includedInBothPrograms : Bool) :
    governmentCoordinationRule includedInBothPrograms false = false := by
  simp [governmentCoordinationRule]

example : governmentCoordinationRule true true = true := by decide
example : governmentCoordinationRule true false = false := by decide
example : governmentCoordinationRule false true = false := by decide
```

</details>

> 第三十条　编制公共交通专项规划，应当综合考虑乘客流量、无障碍使用需求、治安状况、地理环境等因素，合理确定治安防范设施设备的建设规模、建设内容和建设水平。

[第 30 条 · 专项规划考量 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L206)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划考量。编制公共交通专项规划时，客流量和无障碍使用需求均须纳入综合考虑。 -/
def planningFactorsRule (considersPassengerVolume considersAccessibility : Bool) : Bool :=
  considersPassengerVolume && considersAccessibility

theorem planningFactors (considersPassengerVolume : Bool) :
    planningFactorsRule considersPassengerVolume false = false := by
  simp [planningFactorsRule]

example : planningFactorsRule true true = true := by decide
example : planningFactorsRule true false = false := by decide
example : planningFactorsRule false true = false := by decide
```

</details>

> 第三十一条　新建、改建或者扩建城市轨道交通建设工程涉及公共安全方面的，应当按照国家有关规定配套建设治安管理的设施设备、场地和用房等，并与城市轨道交通建设工程同步规划、同步设计、同步施工、同步验收、同步投入使用，并加强运行维护管理。

[第 31 条 · 配套项目同步验收 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套项目同步验收。涉及公共安全的城市轨道交通新建、改建或扩建工程，应与其配套治安管理设施同步验收。 -/
def concurrentAcceptanceRule (qualifyingRailProject acceptanceAtSameTime : Bool) : Bool :=
  !qualifyingRailProject || acceptanceAtSameTime

theorem concurrentAcceptance (acceptanceAtSameTime : Bool) :
    concurrentAcceptanceRule true acceptanceAtSameTime = acceptanceAtSameTime := by
  simp [concurrentAcceptanceRule]

example : concurrentAcceptanceRule true true = true := by decide
example : concurrentAcceptanceRule true false = false := by decide
example : concurrentAcceptanceRule false false = true := by decide
```

</details>

> 第三十二条　城市轨道交通工程项目可行性研究和初步设计文件中应当设置公共安全专篇，发展和改革、规划和自然资源等部门在审批时应当以书面形式听取同级公安机关、交通运输部门意见。
> 公共安全专篇内容应当包括公安业务用房、必要的治安管理设施设备、应对治安突发事件处置预案等。

[第 32 条 · 审批书面征求意见 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审批书面征求意见。相关部门审批时，应以书面形式听取同级公安机关和交通运输部门意见。 -/
def writtenConsultationRule (approvalOfRailProjectDocuments consultsBothDepartmentsInWriting : Bool) : Bool :=
  !approvalOfRailProjectDocuments || consultsBothDepartmentsInWriting

theorem writtenConsultation (consultsBothDepartmentsInWriting : Bool) :
    writtenConsultationRule true consultsBothDepartmentsInWriting = consultsBothDepartmentsInWriting := by
  simp [writtenConsultationRule]

example : writtenConsultationRule true true = true := by decide
example : writtenConsultationRule true false = false := by decide
example : writtenConsultationRule false false = true := by decide
```

</details>

> 第三十六条　违反本条例规定，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。

[第 36 条 · 治安管理处罚机关 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安管理处罚机关。违反条例规定且构成违反治安管理行为的，由公安机关依法给予治安管理处罚。 -/
def policeSanctionRule (constitutesPublicOrderViolation lawfulSanctionByPolice : Bool) : Bool :=
  !constitutesPublicOrderViolation || lawfulSanctionByPolice

theorem policeSanction (lawfulSanctionByPolice : Bool) :
    policeSanctionRule true lawfulSanctionByPolice = lawfulSanctionByPolice := by
  simp [policeSanctionRule]

example : policeSanctionRule true true = true := by decide
example : policeSanctionRule true false = false := by decide
example : policeSanctionRule false false = true := by decide
```

</details>

> 第三十七条　公安机关等部门及其工作人员在公共交通治安管理中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分。

[第 37 条 · 工作人员处分 · 查看 Lean 形式化](长春市公共交通治安管理条例.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员处分。管理工作中存在滥用职权、玩忽职守或徇私舞弊的，应依法给予处分。 -/
def officialDisciplineRule (qualifyingMisconduct lawfulDisciplinaryAction : Bool) : Bool :=
  !qualifyingMisconduct || lawfulDisciplinaryAction

theorem officialDiscipline (lawfulDisciplinaryAction : Bool) :
    officialDisciplineRule true lawfulDisciplinaryAction = lawfulDisciplinaryAction := by
  simp [officialDisciplineRule]

example : officialDisciplineRule true true = true := by decide
example : officialDisciplineRule true false = false := by decide
example : officialDisciplineRule false false = true := by decide
```

</details>

### [长春市公园条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8)

2013年6月28日通过，2013年9月27日批准，2021年10月29日修正，2021年11月25日批准，国家库索引公布日2021年12月3日。

> 第三十二条　公园应当每日开放。因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前予以公示。

[第 32 条 · 全文 · 查看 Lean 形式化](长春市公园条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsNoticeRequirement (qualifyingClosure : Bool)
    (seconds : Nat) (noticeGivenInAdvance : Bool) : Prop :=
  (qualifyingClosure = true ∧ 86400 < seconds) → noticeGivenInAdvance = true

theorem long_closure_requires_advance_notice (seconds : Nat) (h : 86400 < seconds)
    (noticeGivenInAdvance : Bool)
    (meets : meetsNoticeRequirement true seconds noticeGivenInAdvance) :
    noticeGivenInAdvance = true :=
  meets ⟨rfl, h⟩

example : meetsNoticeRequirement true 86400 false := by unfold meetsNoticeRequirement; decide
example : ¬ meetsNoticeRequirement true 86401 false := by unfold meetsNoticeRequirement; decide
example : meetsNoticeRequirement true 86401 true := by unfold meetsNoticeRequirement; decide
```

</details>

### [长春市农业技术推广条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557)

索引公布日 1995-02-10。

> 第八条　农业技术推广，实行市、县、乡三级农业技术推广机构与农业科研单位、有关院校、村农业技术服务组织、农民技术人员及群众性科技组织相结合的体系。

[第 8 条 · 农技推广体系 · 查看 Lean 形式化](长春市农业技术推广条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农技推广体系。市县乡机构与农业科研、院校、村服务组织、农民技术人员和群众科技组织组成体系。 -/
def agriculturalExtensionNetwork (municipalCountyTownshipServices researchBodies relevantSchools villageServiceOrganizations farmerTechnicians communityScienceOrganizations : Bool) : Bool :=
  municipalCountyTownshipServices && researchBodies && relevantSchools && villageServiceOrganizations && farmerTechnicians && communityScienceOrganizations

theorem agriculturalExtensionNetworkIff (municipalCountyTownshipServices researchBodies relevantSchools villageServiceOrganizations farmerTechnicians communityScienceOrganizations : Bool) :
    agriculturalExtensionNetwork municipalCountyTownshipServices researchBodies relevantSchools villageServiceOrganizations farmerTechnicians communityScienceOrganizations = true ↔ municipalCountyTownshipServices = true ∧ researchBodies = true ∧ relevantSchools = true ∧ villageServiceOrganizations = true ∧ farmerTechnicians = true ∧ communityScienceOrganizations = true := by
  simp [agriculturalExtensionNetwork, Bool.and_eq_true, and_assoc]

example : agriculturalExtensionNetwork true true true true true true = true := by decide
example : agriculturalExtensionNetwork false true true true true true = false := by decide
example : agriculturalExtensionNetwork true false true true true true = false := by decide
example : agriculturalExtensionNetwork true true false true true true = false := by decide
example : agriculturalExtensionNetwork true true true false true true = false := by decide
example : agriculturalExtensionNetwork true true true true false true = false := by decide
example : agriculturalExtensionNetwork true true true true true false = false := by decide
```

</details>

> 第三十四条　当事人对行政处罚不服的，可在接到处罚通知书之日起十五日内向作出处罚决定的上一级机关申请复议；对复议决定不服的，可在接到复议决定书之日起十五日内向人民法院起诉。当事人也可直接向人民法院起诉。逾期不申请复议，不起诉，又不履行处罚决定的，由作出处罚决定的机关，申请人民法院强制执行。

[第 34 条 · 首句行政复议路径 · 查看 Lean 形式化](长春市农业技术推广条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句行政复议路径。对行政处罚不服可在接到通知书之日起十五日内向作出处罚决定的上一级机关申请复议 -/
def administrativeReviewRoute
    (contestsPenalty toNextHigherAuthority : Bool) (dayNumber : Nat) : Prop :=
  contestsPenalty = true ∧ toNextHigherAuthority = true ∧ 1 ≤ dayNumber ∧ dayNumber ≤ 15

theorem review_on_fifteenth_day (contestsPenalty toNextHigherAuthority : Bool)
    (hContest : contestsPenalty = true) (hAuthority : toNextHigherAuthority = true) :
    administrativeReviewRoute contestsPenalty toNextHigherAuthority 15 :=
  ⟨hContest, hAuthority, by decide, by decide⟩

example : administrativeReviewRoute true true 15 := by
  unfold administrativeReviewRoute
  decide

example : ¬ administrativeReviewRoute true true 16 := by
  unfold administrativeReviewRoute
  decide
```

</details>

> 第三十五条　本条例所指农业技术推广机构包括：各级农业技术推广、植物保护和检疫、土壤肥料、种子管理、林业、水利、水产、农业机械、畜牧兽医、家畜繁育、草原饲料、气象、农村经营管理、农村能源环保等机构。

[第 35 条 · 农技推广机构范围 · 查看 Lean 形式化](长春市农业技术推广条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农技推广机构范围。机构范围涵盖条文明列各类机构，其他相符机构使用开放列举类别。 -/
inductive ExtensionInstitution where
  | extension | plantProtectionAndQuarantine | soilAndFertilizer | seedManagement | forestry | water
  | fisheries | agriculturalMachinery | veterinary | livestockBreeding | grassAndFeed | meteorology
  | ruralManagement | ruralEnergyAndEnvironment | similarInstitution | outsideScope
  deriving DecidableEq
def agriculturalExtensionInstitution (institution : ExtensionInstitution) : Bool :=
  institution != .outsideScope
theorem agriculturalExtensionEnumeratedInstitutions :
    agriculturalExtensionInstitution .seedManagement = true ∧
    agriculturalExtensionInstitution .water = true ∧
    agriculturalExtensionInstitution .meteorology = true := by decide
example : agriculturalExtensionInstitution .fisheries = true := by decide
example : agriculturalExtensionInstitution .outsideScope = false := by decide
```

</details>

### [长春市农业机械管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63)

索引公布日 2021-12-03，施行日 2021-12-03。

> 第八条　林园、畜牧业、水务、市场监督管理、财政、公安、发展改革、交通、国有资产、人社、生态环境等部门，按照各自的职责，做好农业机械管理工作。

[第 8 条 · 农业机械分工 · 查看 Lean 形式化](长春市农业机械管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械分工。所列各部门依职权做好农业机械管理。 -/
def departmentAgriculturalMachineryCompliance (coveredGovernmentDepartment performsApplicableAgriculturalMachineryResponsibilities : Bool) : Bool :=
  !(coveredGovernmentDepartment) || (performsApplicableAgriculturalMachineryResponsibilities)
theorem departmentAgriculturalMachineryComplianceRequired (performsApplicableAgriculturalMachineryResponsibilities : Bool) :
    departmentAgriculturalMachineryCompliance true performsApplicableAgriculturalMachineryResponsibilities = true ↔ performsApplicableAgriculturalMachineryResponsibilities = true := by
  simp [departmentAgriculturalMachineryCompliance]
example : departmentAgriculturalMachineryCompliance true true = true := by decide
example : departmentAgriculturalMachineryCompliance true false = false := by decide
```

</details>

> 第三十五条　实行牌证管理的农业机械应当按照农业机械管理部门的规定接受年度检验，未经年度检验或者年度检验不合格的，不得继续使用。

[第 35 条 · 牌证管理农业机械继续使用 · 查看 Lean 形式化](长春市农业机械管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 牌证管理农业机械继续使用。受牌证管理的农业机械未经年度检验或检验不合格时不得继续使用 -/
inductive AnnualInspection where
  | missing | failed | passed
  deriving DecidableEq

def continuedUseProhibited (subjectToLicensing : Bool) (inspection : AnnualInspection) :
    Prop :=
  subjectToLicensing = true ∧ (inspection = .missing ∨ inspection = .failed)

theorem failed_inspection_bars_continued_use (subjectToLicensing : Bool)
    (hLicensing : subjectToLicensing = true) :
    continuedUseProhibited subjectToLicensing .failed :=
  ⟨hLicensing, Or.inr rfl⟩

example : continuedUseProhibited true .missing := by
  unfold continuedUseProhibited
  decide

example : ¬ continuedUseProhibited true .passed := by
  unfold continuedUseProhibited
  decide
```

</details>

### [长春市农村供水条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace)

索引公布日 2025-04-01，施行日 2025-05-01。

> 第十三条　农村供水工程应当按照规定配备净化消毒设施设备或者采取必要的净化消毒措施。

[第 13 条 · 全文 · 查看 Lean 形式化](长春市农村供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农村供水工程依法配备净化消毒设备或采取必要措施。 -/
def waterSupplyDuty13 (ruralWaterProject legallyEquipped necessaryMeasures : Bool) : Bool := ruralWaterProject && (legallyEquipped || necessaryMeasures)
theorem waterSupplyDuty13Positive : waterSupplyDuty13 true false true = true := rfl
example : waterSupplyDuty13 true false true = true := rfl
example : waterSupplyDuty13 true false false = false := rfl
```

</details>

### [长春市制定地方性法规的规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c)

索引公布日 2003-10-10。

> 第九条　在法规中规定由市人民政府就某项事务另行规定的，市人民政府应当按照要求，在法规公布施行之日起３个月内做出规定，遇有特殊情况，可以延至６个月。

[第 9 条 · 市人民政府依地方性法规另行规定的期限 · 查看 Lean 形式化](长春市制定地方性法规的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府依地方性法规另行规定的期限。自法规公布施行之日起通常三个月内作出规定，特殊情况可延至六个月。 -/
def withinRulemakingDeadline (special : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ 3 ∨ (special = true ∧ elapsedMonths ≤ 6)

theorem late_rule_requires_special_circumstances (special : Bool) (elapsedMonths : Nat)
    (late : 3 < elapsedMonths) (timely : withinRulemakingDeadline special elapsedMonths) :
    special = true ∧ elapsedMonths ≤ 6 := by
  rcases timely with ordinary | extended
  · exact False.elim (Nat.not_le_of_lt late ordinary)
  · exact extended

example : withinRulemakingDeadline true 6 := by
  unfold withinRulemakingDeadline
  decide
example : ¬ withinRulemakingDeadline false 4 := by
  unfold withinRulemakingDeadline
  decide
```

</details>

> 第三十七条　法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付诸表决，交法制委员会和有关的专门委员会进一步审议。

[第 37 条 · 常务委员会暂不将法规案付诸表决 · 查看 Lean 形式化](长春市制定地方性法规的规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会暂不将法规案付诸表决。两次会议审议后仍有重大问题，主任会议提出且全体会议同意时，可以暂不表决并交有关委员会进一步审议。 -/
def mayDeferVote (readings : Nat) (majorIssue proposed plenaryAgrees : Bool) : Prop :=
  readings = 2 ∧ majorIssue = true ∧ proposed = true ∧ plenaryAgrees = true

theorem deferral_requires_plenary_consent (readings : Nat) (majorIssue proposed : Bool)
    (permitted : mayDeferVote readings majorIssue proposed false) : False :=
  Bool.noConfusion permitted.2.2.2

example : mayDeferVote 2 true true true := by
  unfold mayDeferVote
  decide
example : ¬ mayDeferVote 2 true false true := by
  unfold mayDeferVote
  decide
```

</details>

### [长春市动物诊疗机构管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550)

索引公布日 2021-12-03，施行日 2021-12-03。

> 第一条　为了加强动物诊疗机构的管理，规范动物诊疗行为，保障公共卫生安全，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条文目的包括加强动物诊疗机构管理和保障公共卫生安全。 -/
def animalClinicPurposeRule (strengthensInstitutionManagement protectsPublicHealth : Bool) : Bool :=
  strengthensInstitutionManagement && protectsPublicHealth

theorem animalClinicPurpose (strengthensInstitutionManagement : Bool) :
    animalClinicPurposeRule strengthensInstitutionManagement false = false := by
  simp [animalClinicPurposeRule]

example : animalClinicPurposeRule true true = true := by decide
example : animalClinicPurposeRule true false = false := by decide
example : animalClinicPurposeRule false true = false := by decide
```

</details>

> 第三条　本条例所称动物诊疗机构，是指从事动物疾病预防、诊断、治疗和绝育手术、保健等经营性活动的动物医院和动物诊所。
> 本条例所称执业兽医，是指执业兽医师和执业助理兽医师。

[第 3 条 · 执业兽医的法定类别 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执业兽医的法定类别。执业兽医包括执业兽医师和执业助理兽医师。 -/
inductive VeterinaryRole where
  | veterinarian
  | assistantVeterinarian
  | other
def isPracticingVeterinarian : VeterinaryRole → Bool
  | .veterinarian | .assistantVeterinarian => true
  | .other => false

theorem assistantIsVeterinarian :
    isPracticingVeterinarian .assistantVeterinarian = true := rfl

example : isPracticingVeterinarian .veterinarian = true := rfl
example : isPracticingVeterinarian .other = false := rfl
```

</details>

> 第十八条　动物诊疗机构发现动物染疫或者疑似染疫的，应当按照国家规定立即向所在地畜牧兽医主管部门、动物卫生监督机构或者动物疫病预防控制机构报告，并采取隔离和消毒等控制措施，防止动物疫情扩散。
> 动物诊疗机构发现动物患有或者疑似患有国家规定应当扑杀的疫病时，不得擅自进行治疗。

[第 18 条 · 行政报告义务 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政报告义务。发现动物染疫或疑似染疫的动物诊疗机构应立即按国家规定报告当地所列主管或监督防控机构之一。 -/
def animalDiseaseNotificationRule (observedOrSuspectedDisease immediateReportToListedAuthority : Bool) : Bool :=
  !observedOrSuspectedDisease || immediateReportToListedAuthority

theorem animalDiseaseNotification (immediateReportToListedAuthority : Bool) :
    animalDiseaseNotificationRule true immediateReportToListedAuthority = immediateReportToListedAuthority := by
  simp [animalDiseaseNotificationRule]

example : animalDiseaseNotificationRule true true = true := by decide
example : animalDiseaseNotificationRule true false = false := by decide
example : animalDiseaseNotificationRule false false = true := by decide
```

</details>

> 第二十二条　动物诊疗机构兼营宠物用品、宠物食品、宠物美容等项目的，兼营区域与动物诊疗区域应当分别独立设置。

[第 22 条 · 兼营区域独立设置 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兼营区域独立设置。兼营宠物用品等项目的，兼营区域与动物诊疗区域应分别独立设置。 -/
def separateBusinessAreasRule (hasOtherBusiness independentAreas : Bool) : Bool :=
  !hasOtherBusiness || independentAreas

theorem separateBusinessAreas (independentAreas : Bool) :
    separateBusinessAreasRule true independentAreas = independentAreas := by
  simp [separateBusinessAreasRule]

example : separateBusinessAreasRule true true = true := by decide
example : separateBusinessAreasRule true false = false := by decide
example : separateBusinessAreasRule false false = true := by decide
```

</details>

> 第二十四条　动物诊疗机构应当配备下列暂存病死动物、动物病理组织及医疗废弃物的设备，并按照国家有关规定对医疗废弃物进行处理。
> （一）暂存病死动物、动物病理组织的专用设备；
> （二）暂存废弃的医用针、手术刀、玻璃器皿等医用锐器的防渗漏、防锐器穿透的专用包装物或者密闭容器；
> （三）暂存被动物血液、体液、排泄物污染的物品，过期、变质或者被污染的废弃药品以及具有毒性、腐蚀性、易燃易爆性的废弃的化学物品等医疗废弃物的防渗漏的专用包装物或者密闭容器；
> （四）国家规定应当配备的其他设备。

[第 24 条 · 法定义务框架 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定义务框架。动物诊疗机构应配备法定暂存设备并按国家有关规定处理医疗废弃物。 -/
def wasteComplianceRule (hasRequiredStorage compliesWithNationalWasteRules : Bool) : Bool :=
  hasRequiredStorage && compliesWithNationalWasteRules

theorem wasteCompliance (hasRequiredStorage : Bool) :
    wasteComplianceRule hasRequiredStorage false = false := by
  simp [wasteComplianceRule]

example : wasteComplianceRule true true = true := by decide
example : wasteComplianceRule true false = false := by decide
example : wasteComplianceRule false true = false := by decide
```

</details>

> 第二十五条　病死动物、动物病理组织及医疗废弃物的暂存设备应当设置明显的警示标志和防渗漏、防鼠、防蚊蝇等安全措施，并定期消毒和清洁。

[第 25 条 · 暂存设备警示标志 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂存设备警示标志。条文所列暂存设备应设置明显警示标志。 -/
def storageWarningRule (usesCoveredStorage visibleWarningSign : Bool) : Bool :=
  !usesCoveredStorage || visibleWarningSign

theorem storageWarning (visibleWarningSign : Bool) :
    storageWarningRule true visibleWarningSign = visibleWarningSign := by
  simp [storageWarningRule]

example : storageWarningRule true true = true := by decide
example : storageWarningRule true false = false := by decide
example : storageWarningRule false false = true := by decide
```

</details>

> 第二十七条　市、县（市）、双阳区、九台区人民政府应当加强病死动物、动物病理组织及医疗废弃物无害化处理设施建设，对无害化处理的费用给予适当补贴。

[第 27 条 · 政府设施建设及补贴 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府设施建设及补贴。列举的地方政府应加强无害化处理设施建设并对处理费用给予适当补贴。 -/
def governmentWasteSupportRule (strengthensFacilities providesAppropriateSubsidy : Bool) : Bool :=
  strengthensFacilities && providesAppropriateSubsidy

theorem governmentWasteSupport (strengthensFacilities : Bool) :
    governmentWasteSupportRule strengthensFacilities false = false := by
  simp [governmentWasteSupportRule]

example : governmentWasteSupportRule true true = true := by decide
example : governmentWasteSupportRule true false = false := by decide
example : governmentWasteSupportRule false true = false := by decide
```

</details>

> 第三十条　违反本条例规定，动物诊疗场所不再具备本条例第七条规定条件的，由动物卫生监督机构给予警告，责令限期改正；逾期仍达不到规定条件的，由原发证机关收回、注销其动物诊疗许可证。

[第 30 条 · 逾期未改正的许可证处理 · 查看 Lean 形式化](长春市动物诊疗机构管理条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改正的许可证处理。期限届满仍达不到法定条件的，由原发证机关收回、注销其动物诊疗许可证。 -/
def licenceCancellationRule (stillNoncompliantAtDeadline issuingAuthorityRecoversAndCancelsLicence : Bool) : Bool :=
  !stillNoncompliantAtDeadline || issuingAuthorityRecoversAndCancelsLicence

theorem licenceCancellation (issuingAuthorityRecoversAndCancelsLicence : Bool) :
    licenceCancellationRule true issuingAuthorityRecoversAndCancelsLicence = issuingAuthorityRecoversAndCancelsLicence := by
  simp [licenceCancellationRule]

example : licenceCancellationRule true true = true := by decide
example : licenceCancellationRule true false = false := by decide
example : licenceCancellationRule false false = true := by decide
```

</details>

### [长春市危险废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078)

索引公布日 2026-04-02，施行日 2026-05-01。

> 第一条　为了保护和改善生态环境，加强危险废物管理，防治危险废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长春市危险废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在加强危险废物管理并防治危险废物污染环境。 -/
def hazardousWastePurposeRule (strengthensWasteManagement preventsAndControlsPollution : Bool) : Bool :=
  strengthensWasteManagement && preventsAndControlsPollution

theorem hazardousWastePurpose (strengthensWasteManagement : Bool) :
    hazardousWastePurposeRule strengthensWasteManagement false = false := by
  simp [hazardousWastePurposeRule]

example : hazardousWastePurposeRule true true = true := by decide
example : hazardousWastePurposeRule true false = false := by decide
example : hazardousWastePurposeRule false true = false := by decide
```

</details>

> 第四条　市、县（市）区人民政府应当加强对本行政区域内危险废物污染环境防治工作的领导，将危险废物污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划。按照事权划分原则，安排必要的危险废物污染环境防治工作经费和重大传染病疫情等突发事件产生的医疗废物等危险废物应急处置经费。
> 开发区管理机构根据授权，负责本辖区内危险废物污染环境防治工作。

[第 4 条 · 规划纳入 · 查看 Lean 形式化](长春市危险废物污染环境防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划纳入。市、县（市）区人民政府应将危险废物污染环境防治工作纳入国民经济和社会发展规划以及生态环境保护规划。 -/
def planningIntegrationRule (includedInDevelopmentPlan includedInEnvironmentalPlan : Bool) : Bool :=
  includedInDevelopmentPlan && includedInEnvironmentalPlan

theorem planningIntegration (includedInDevelopmentPlan : Bool) :
    planningIntegrationRule includedInDevelopmentPlan false = false := by
  simp [planningIntegrationRule]

example : planningIntegrationRule true true = true := by decide
example : planningIntegrationRule true false = false := by decide
example : planningIntegrationRule false true = false := by decide
```

</details>

> 第八条　任何单位和个人均有权对违反危险废物管理的行为进行举报，有关部门按照相关规定对举报人给予奖励。
> 市、县（市）区人民政府应当对危险废物污染环境防治工作中做出显著成绩的单位和个人，按照国家规定给予表彰、奖励。

[第 8 条 · 政府表彰奖励 · 查看 Lean 形式化](长春市危险废物污染环境防治条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府表彰奖励。单位和个人做出显著成绩的，市、县（市）区人民政府按国家规定给予表彰、奖励。 -/
def recognitionDutyRule (hasOutstandingAchievements recognizedAndRewardedUnderNationalRules : Bool) : Bool :=
  !hasOutstandingAchievements || recognizedAndRewardedUnderNationalRules

theorem recognitionDuty (recognizedAndRewardedUnderNationalRules : Bool) :
    recognitionDutyRule true recognizedAndRewardedUnderNationalRules = recognizedAndRewardedUnderNationalRules := by
  simp [recognitionDutyRule]

example : recognitionDutyRule true true = true := by decide
example : recognitionDutyRule true false = false := by decide
example : recognitionDutyRule false false = true := by decide
```

</details>

> 第十条　建设产生、贮存、利用、处置危险废物的项目，应当依法进行生态环境影响评价，并遵守国家有关建设项目生态环境保护管理的规定。
> 利用、处置危险废物的建设项目，其生态环境影响评价文件内容中还应当包括原材料来源分析。

[第 10 条 · 评价文件内容 · 查看 Lean 形式化](长春市危险废物污染环境防治条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评价文件内容。危险废物利用或处置建设项目的生态环境影响评价文件应包括原材料来源分析。 -/
def rawMaterialAnalysisRule (utilizationOrDisposalProject assessmentAnalyzesRawMaterialSources : Bool) : Bool :=
  !utilizationOrDisposalProject || assessmentAnalyzesRawMaterialSources

theorem rawMaterialAnalysis (assessmentAnalyzesRawMaterialSources : Bool) :
    rawMaterialAnalysisRule true assessmentAnalyzesRawMaterialSources = assessmentAnalyzesRawMaterialSources := by
  simp [rawMaterialAnalysisRule]

example : rawMaterialAnalysisRule true true = true := by decide
example : rawMaterialAnalysisRule true false = false := by decide
example : rawMaterialAnalysisRule false false = true := by decide
```

</details>

> 第十六条　危险废物运输单位应当依法取得相应资质，在运输危险废物的专用车辆上安装卫星定位装置并确保其正常运行，采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
> 市交通运输主管部门应当依法公开本市取得危险废物运输资质的单位和车辆信息。

[第 16 条 · 运输资质信息公开 · 查看 Lean 形式化](长春市危险废物污染环境防治条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输资质信息公开。市交通运输主管部门公开本市取得危险废物运输资质的单位和车辆信息。 -/
def transportDisclosureRule (disclosesQualifiedOperators disclosesQualifiedVehicles : Bool) : Bool :=
  disclosesQualifiedOperators && disclosesQualifiedVehicles

theorem transportDisclosure (disclosesQualifiedOperators : Bool) :
    transportDisclosureRule disclosesQualifiedOperators false = false := by
  simp [transportDisclosureRule]

example : transportDisclosureRule true true = true := by decide
example : transportDisclosureRule true false = false := by decide
example : transportDisclosureRule false true = false := by decide
```

</details>

> 第二十条　动物诊疗机构、乡村兽医和畜禽养殖场、养殖专业户，应当将为防治动物传染病而需要收集和处置的诊疗过程产生的废弃物交由医疗废物集中处置单位进行处置。

[第 20 条 · 废弃物交接 · 查看 Lean 形式化](长春市危险废物污染环境防治条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废弃物交接。有关责任主体应将条文纳入收集处置范围的诊疗废弃物交医疗废物集中处置单位处置。 -/
def wasteHandoffRule (coveredVeterinaryWaste deliveredToCentralDisposalUnit : Bool) : Bool :=
  !coveredVeterinaryWaste || deliveredToCentralDisposalUnit

theorem wasteHandoff (deliveredToCentralDisposalUnit : Bool) :
    wasteHandoffRule true deliveredToCentralDisposalUnit = deliveredToCentralDisposalUnit := by
  simp [wasteHandoffRule]

example : wasteHandoffRule true true = true := by decide
example : wasteHandoffRule true false = false := by decide
example : wasteHandoffRule false false = true := by decide
```

</details>

> 第二十二条　设立实验室的企业、学校、科研机构及其他相关单位应当建立健全实验室产生的危险废物管理制度，加强对危险废物的管理，按照国家有关规定和环境保护标准要求贮存、利用、处置危险废物，不得擅自倾倒、堆放。实验室应当建立危险废物管理台账，危险废物管理人员应当定期对贮存设施、场所进行检查。

[第 22 条 · 实验室管理制度与台账 · 查看 Lean 形式化](长春市危险废物污染环境防治条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实验室管理制度与台账。设立实验室的相关单位应建立健全危险废物管理制度，实验室应建立管理台账。 -/
def laboratoryWasteRecordsRule (hasManagementSystem hasLedger : Bool) : Bool :=
  hasManagementSystem && hasLedger

theorem laboratoryWasteRecords (hasManagementSystem : Bool) :
    laboratoryWasteRecordsRule hasManagementSystem false = false := by
  simp [laboratoryWasteRecordsRule]

example : laboratoryWasteRecordsRule true true = true := by decide
example : laboratoryWasteRecordsRule true false = false := by decide
example : laboratoryWasteRecordsRule false true = false := by decide
```

</details>

### [长春市国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3)

索引公布日 2021-06-03，施行日 2021-07-01。

> 第十九条　在依法拆除被征收房屋的过程中，供水、供电、供气、供热、排水、通信、有线电视等有关单位依法予以配合。

[第 19 条 · 全文 · 查看 Lean 形式化](长春市国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依法拆除被征收房屋中有关公用服务单位依法配合。 -/
def utilityDemolitionCooperation19 (lawfulDemolition expropriatedHouse relevantUtility : Bool) : Bool := lawfulDemolition && expropriatedHouse && relevantUtility
theorem utilityDemolitionCooperation19Positive : utilityDemolitionCooperation19 true true true = true := rfl
example : utilityDemolitionCooperation19 true true true = true := rfl
example : utilityDemolitionCooperation19 false true true = false := rfl
```

</details>

### [长春市地名管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d)

索引公布日 2021-06-03，施行日 2021-06-03。

> 第八条　具有历史文化价值和纪念意义的在用地名不得更名，非在用地名可以按照地域就近原则，在地名命名时优先采用。

[第 8 条 · 在用禁止与非在用优先 · 查看 Lean 形式化](长春市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用禁止与非在用优先。在用且具有历史文化价值和纪念意义的地名禁止更名。非在用地名可就近优先采用。 -/
def historicNameRenameBar8 (inUse historicalCulturalValue commemorativeSignificance : Bool) : Bool := inUse && historicalCulturalValue && commemorativeSignificance
theorem historicNameRenameBar8Positive : historicNameRenameBar8 true true true = true := rfl
example : historicNameRenameBar8 true true true = true := rfl
example : historicNameRenameBar8 false true true = false := rfl
def unusedNamePriority8 (inUse nearby historicalCulturalValue commemorativeSignificance : Bool) : Bool :=
  !inUse && nearby && historicalCulturalValue && commemorativeSignificance
example : unusedNamePriority8 false true true true = true := rfl
example : unusedNamePriority8 false false true true = false := rfl
```

</details>

> 第九条　地名应当保持稳定，除依照法律、法规规定应当更名外，其他需要更改的地名，应当随着社会发展，逐步进行调整。

[第 9 条 · 全文 · 查看 Lean 形式化](长春市地名管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。除依法应更名外，其他需要更改的地名随社会发展逐步调整。 -/
def gradualRenaming9 (requiresChange legallyMandated tracksSocialDevelopment gradual : Bool) : Bool := requiresChange && (legallyMandated || (tracksSocialDevelopment && gradual))
theorem gradualRenaming9Positive : gradualRenaming9 true false true true = true := rfl
example : gradualRenaming9 true false true true = true := rfl
example : gradualRenaming9 true false true false = false := rfl
```

</details>

> 第十六条　门牌号的编排采用距离编码办法，以距离起点的米数确定门牌号。
> 街两侧建筑物的门牌号，东侧为双号，西侧为单号；路两侧建筑物的门牌号，南侧为双号，北侧为单号。

[第 16 条 · 距离和单双号 · 查看 Lean 形式化](长春市地名管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 距离和单双号。门牌依据距起点米数编码，街东偶西奇、路南偶北奇。 -/
inductive AddressSide16 where
  | eastStreet | westStreet | southRoad | northRoad

def addressNumberConforms16 (side : AddressSide16) (distanceMeters encodedNumber : Nat) : Bool :=
  decide (distanceMeters = encodedNumber) &&
    (match side with
     | .eastStreet | .southRoad => decide (encodedNumber % 2 = 0)
     | .westStreet | .northRoad => decide (encodedNumber % 2 = 1))

theorem eastStreetEven16 : addressNumberConforms16 .eastStreet 10 10 = true := by decide
example : addressNumberConforms16 .northRoad 11 11 = true := by decide
example : addressNumberConforms16 .eastStreet 11 11 = false := by decide
example : addressNumberConforms16 .southRoad 10 12 = false := by decide
```

</details>

> 第十九条　地名标志是由政府确认标示地名的牌、碑、匾等法定标志物，是公益性的公共基础设施。

[第 19 条 · 全文 · 查看 Lean 形式化](长春市地名管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。地名标志须经政府确认、标示地名并为公益性公共基础设施。 -/
def officialPlaceSign19 (governmentApproved namesPlace legalMarker publicInfrastructure : Bool) : Bool := governmentApproved && namesPlace && legalMarker && publicInfrastructure
theorem officialPlaceSign19Positive : officialPlaceSign19 true true true true = true := rfl
example : officialPlaceSign19 true true true true = true := rfl
example : officialPlaceSign19 false true true true = false := rfl
```

</details>

### [长春市地震安全性评价管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7)

索引公布日 2023-06-08，施行日 2023-06-08。

> 第一条　为加强对地震安全性评价的管理，防御与减轻地震灾害，保护人民生命和财产安全，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长春市地震安全性评价管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。防御与减轻地震灾害、保护人民生命和财产安全均是条例所列立法目的。 -/
def seismicAssessmentPurposeRule (mitigatesEarthquakeDisasters protectsLivesAndProperty : Bool) : Bool :=
  mitigatesEarthquakeDisasters && protectsLivesAndProperty

theorem seismicAssessmentPurpose (mitigatesEarthquakeDisasters : Bool) :
    seismicAssessmentPurposeRule mitigatesEarthquakeDisasters false = false := by
  simp [seismicAssessmentPurposeRule]

example : seismicAssessmentPurposeRule true true = true := by decide
example : seismicAssessmentPurposeRule true false = false := by decide
example : seismicAssessmentPurposeRule false true = false := by decide
```

</details>

### [长春市城乡社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5)

索引公布日 2022-12-16，施行日 2023-01-01。

> 第九条　充分发挥新闻媒体和网络新媒体作用，广泛宣传社区治理创新做法和突出成效，营造全社会关心、支持和参与社区治理的氛围。

[第 9 条 · 全文 · 查看 Lean 形式化](长春市城乡社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。发挥新闻媒体和网络新媒体作用，宣传治理做法及突出成效。 -/
def communityPublicity9 (newsMedia newMedia innovationResults outcomes : Bool) : Bool := newsMedia && newMedia && innovationResults && outcomes
theorem communityPublicity9Positive : communityPublicity9 true true true true = true := rfl
example : communityPublicity9 true true true true = true := rfl
example : communityPublicity9 true true true false = false := rfl
```

</details>

> 第三十三条　城市社区实行网格长、楼栋长、单元长"三长"联动机制。
> 一般以住宅小区、若干楼院为单元划分网格，并在每个网格设置网格长。
> 网格内每个楼栋、单元确定一名楼栋长、单元长。

[第 33 条 · 全文 · 查看 Lean 形式化](长春市城乡社区治理促进条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市社区三长联动，各网格设网格长，每栋及每单元分别确定一名负责人。 -/
def urbanGridCoordination33 (urbanCommunity gridLeader eachBuildingOneLeader eachUnitOneLeader : Bool) : Bool := urbanCommunity && gridLeader && eachBuildingOneLeader && eachUnitOneLeader
theorem urbanGridCoordination33Positive : urbanGridCoordination33 true true true true = true := rfl
example : urbanGridCoordination33 true true true true = true := rfl
example : urbanGridCoordination33 true true true false = false := rfl
```

</details>

> 第三十八条　农村社区实行"网格长+村民代表"制度，原则上一个村民小组划分为一个网格。
> 农村社区网格长一般由村党组织成员、村民委员会成员或者村民小组长担任，联系若干村民代表，每名村民代表联系若干户村民。

[第 38 条 · 全文 · 查看 Lean 形式化](长春市城乡社区治理促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农村社区原则按村民小组划分，网格长通常由所列主体担任并联系代表，代表联系村民户。 -/
def ruralGridDefault38 (ruralCommunity oneGridOneVillagerGroup partyMember committeeMember groupLeader connectsRepresentatives representativesConnectHouseholds : Bool) : Bool := ruralCommunity && oneGridOneVillagerGroup && (partyMember || committeeMember || groupLeader) && connectsRepresentatives && representativesConnectHouseholds
theorem ruralGridDefault38Positive : ruralGridDefault38 true true false true false true true = true := rfl
example : ruralGridDefault38 true true false true false true true = true := rfl
example : ruralGridDefault38 true true false false false true true = false := rfl
```

</details>

> 第三十九条　本章关于城市社区网格长和楼栋长、单元长职责、工作机制、激励措施的规定，适用于农村社区网格长和村民代表。

[第 39 条 · 全文 · 查看 Lean 形式化](长春市城乡社区治理促进条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市社区网格长等职责、机制和激励规定适用于农村网格长与村民代表。 -/
def crossApplyUrbanGridRules39 (ruralGridLeader villagerRepresentative duties mechanism incentives : Bool) : Bool := (ruralGridLeader || villagerRepresentative) && (duties || mechanism || incentives)
theorem crossApplyUrbanGridRules39Positive : crossApplyUrbanGridRules39 false true false true false = true := rfl
example : crossApplyUrbanGridRules39 false true false true false = true := rfl
example : crossApplyUrbanGridRules39 false true false false false = false := rfl
```

</details>

### [长春市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8)

索引公布日 2010-04-27。

> 第二十九条　选址意见书自核发之日起一年内，建设项目未获得有关部门批准或者核准的，选址意见书自行失效。

[第 29 条 · 全文 · 查看 Lean 形式化](长春市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。核发一年内项目未获批准核准，选址意见书自行失效。 -/
def selectionOpinionExpires29 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (1 ≤ anniversaryReached) && !completedInTime
theorem selectionOpinionExpires29AtDeadline : selectionOpinionExpires29 1 false = true := by decide
example : selectionOpinionExpires29 0 false = false := by decide
example : selectionOpinionExpires29 1 true = false := by decide
```

</details>

> 第三十四条　建设用地规划许可证自核发之日起两年内，建设项目未取得建设用地审批手续的，建设用地规划许可证自行失效。

[第 34 条 · 全文 · 查看 Lean 形式化](长春市城乡规划条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。两年内项目未取得建设用地审批手续，建设用地规划许可证自行失效。 -/
def landPlanningPermitExpires34 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (2 ≤ anniversaryReached) && !completedInTime
theorem landPlanningPermitExpires34AtDeadline : landPlanningPermitExpires34 2 false = true := by decide
example : landPlanningPermitExpires34 1 false = false := by decide
example : landPlanningPermitExpires34 2 true = false := by decide
```

</details>

> 第四十一条　建设工程规划许可证自核发之日起两年内，建设项目未依法取得施工许可证的，建设工程规划许可证自行失效。

[第 41 条 · 全文 · 查看 Lean 形式化](长春市城乡规划条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。两年内项目未依法取得施工许可证，建设工程规划许可证自行失效。 -/
def constructionPlanningPermitExpires41 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (2 ≤ anniversaryReached) && !completedInTime
theorem constructionPlanningPermitExpires41AtDeadline : constructionPlanningPermitExpires41 2 false = true := by decide
example : constructionPlanningPermitExpires41 1 false = false := by decide
example : constructionPlanningPermitExpires41 2 true = false := by decide
```

</details>

> 第六十三条　乡村建设规划许可证自核发之日起一年内，建设项目未取得建设用地批准手续，乡村建设规划许可证自行失效。

[第 63 条 · 全文 · 查看 Lean 形式化](长春市城乡规划条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。一年内项目未取得建设用地批准手续，乡村建设规划许可证自行失效。 -/
def villagePlanningPermitExpires63 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (1 ≤ anniversaryReached) && !completedInTime
theorem villagePlanningPermitExpires63AtDeadline : villagePlanningPermitExpires63 1 false = true := by decide
example : villagePlanningPermitExpires63 0 false = false := by decide
example : villagePlanningPermitExpires63 1 true = false := by decide
```

</details>

### [长春市城市建设档案管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff)

索引公布日 2021-12-02，施行日 2022-01-01。

> 第十九条　开发区的建设工程档案由所在地市、县（市）、双阳区、九台区城建档案管理机构接收；本市中心城区的建设工程跨县（市）、双阳区、九台区的，其建设工程档案由市城建档案管理机构接收。

[第 19 条 · 全文 · 查看 Lean 形式化](长春市城市建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。开发区档案归属地机构，中心城区跨列举区县工程档案由市机构接收。 -/
def constructionArchiveRouting19 (developmentZone competentLocalArchive centralCityProject crossesListedDistrict municipalArchive : Bool) : Bool := (developmentZone && competentLocalArchive) || (centralCityProject && crossesListedDistrict && municipalArchive)
theorem constructionArchiveRouting19Positive : constructionArchiveRouting19 false false true true true = true := rfl
example : constructionArchiveRouting19 false false true true true = true := rfl
example : constructionArchiveRouting19 false false true true false = false := rfl
```

</details>

### [长春市城市管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f)

索引公布日 2020-04-03，施行日 2020-05-01。

> 第二十二条　临时占道管理，应当达到下列要求：
> 1.  无擅自占道堆放物料，设置地桩、地锁等障碍物；
> 2.  无擅自占道经营；
> （三）经批准的临时占道，到期及时清理现场，恢复原状。

[第 22 条 · 经批准临时占道的到期恢复 · 查看 Lean 形式化](长春市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准临时占道的到期恢复。经批准的临时占道，到期后应及时清理现场并恢复原状。 -/
def compliantTemporaryOccupation (approved expired cleanedPromptly restored : Bool) : Prop :=
  approved = true → expired = true → cleanedPromptly = true ∧ restored = true

theorem expired_approved_occupation_requires_restoration
    (approved expired cleanedPromptly restored : Bool)
    (hApproved : approved = true) (hExpired : expired = true)
    (compliant : compliantTemporaryOccupation approved expired cleanedPromptly restored) :
    cleanedPromptly = true ∧ restored = true :=
  compliant hApproved hExpired

example : compliantTemporaryOccupation true true true true := by
  unfold compliantTemporaryOccupation
  decide
example : ¬ compliantTemporaryOccupation true true true false := by
  unfold compliantTemporaryOccupation
  decide
```

</details>

> 第二十七条　清除冰雪管理，应当达到下列要求：
> 1.  明确清除区域责任人；
> 2.  清除后无积冰、无残雪；
> （三）主要街路小雪一日内清除完毕，中雪、大雪三日内清除完毕。

[第 27 条 · 主要街路清除小雪、中雪、大雪的期限 · 查看 Lean 形式化](长春市城市管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要街路清除小雪、中雪、大雪的期限。主要街路小雪一日内清除完毕，中雪、大雪三日内清除完毕。 -/
inductive Snowfall where
  | light | moderate | heavy
  deriving DecidableEq

def withinMainRoadSnowDeadline (fall : Snowfall) (elapsedDays : Nat) : Prop :=
  match fall with
  | .light => elapsedDays ≤ 1
  | .moderate | .heavy => elapsedDays ≤ 3

theorem snow_removal_after_first_day (fall : Snowfall) (elapsedDays : Nat)
    (lateForLight : 1 < elapsedDays) (timely : withinMainRoadSnowDeadline fall elapsedDays) :
    (fall = .moderate ∨ fall = .heavy) ∧ elapsedDays ≤ 3 := by
  cases fall with
  | light => exact False.elim (Nat.not_le_of_lt lateForLight timely)
  | moderate => exact ⟨Or.inl rfl, timely⟩
  | heavy => exact ⟨Or.inr rfl, timely⟩

example : withinMainRoadSnowDeadline .heavy 3 := by
  change 3 ≤ 3
  decide
example : ¬ withinMainRoadSnowDeadline .light 2 := by
  change ¬ (2 ≤ 1)
  decide
```

</details>

### [长春市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1)

索引公布日 2021-12-03，施行日 2021-12-03。

> 第三十五条　在进行园林植物病虫害防治时，不得使用国家明令禁止使用的农药，防止环境污染，保证人畜安全，减少杀伤有益生物。

[第 35 条 · 行政禁令 · 查看 Lean 形式化](长春市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政禁令。园林病虫害防治禁止使用国家明令禁止的农药。 -/
def gardenPesticideBan35 (gardenPestControl pesticideUse expresslyBannedNationally : Bool) : Bool := gardenPestControl && pesticideUse && expresslyBannedNationally
theorem gardenPesticideBan35Positive : gardenPesticideBan35 true true true = true := rfl
example : gardenPesticideBan35 true true true = true := rfl
example : gardenPesticideBan35 true true false = false := rfl
```

</details>

> 第四十七条　城市易地绿化补偿费按照下列标准执行：
> 城市易地绿化补偿费=（建设单位取得该宗土地时每平方米土地出让价格+易地绿化地点每平方米绿地建设费用）×所缺城市绿地面积+每年每平方米城市绿地管理费用×建设单位取得该宗土地的使用年限×所缺城市绿地面积。

[第 47 条 · 全文 · 查看 Lean 形式化](长春市城市绿化条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。补偿为单位土地价加单位绿地建设费乘缺少面积，再加单位年管理费乘土地使用年限及面积。 -/
def greeningCompensation47 (unitLand unitBuild unitAnnualManagement years missingArea : Nat) : Nat :=
  (unitLand + unitBuild) * missingArea + unitAnnualManagement * years * missingArea
theorem greeningCompensationFormula47 : greeningCompensation47 100 20 2 10 3 = 420 := by decide
example : greeningCompensation47 100 20 2 10 0 = 0 := by decide
example : greeningCompensation47 100 20 2 10 3 ≠ 360 := by decide
```

</details>

### [长春市城市节约用水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30)

索引公布日 2011-05-09。

> 第三十四条　严重浪费用水的，除对单位予以处罚外，对单位负责人、直接责任人同时处罚。

[第 34 条 · 全文 · 查看 Lean 形式化](长春市城市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。严重浪费用水同时处罚单位、负责人及直接责任人。 -/
def seriousWasteWaterSanctions34 (seriousWaste unit unitHead directlyResponsible : Bool) : Bool := seriousWaste && (unit || unitHead || directlyResponsible)
theorem seriousWasteWaterSanctions34Positive : seriousWasteWaterSanctions34 true false false true = true := rfl
example : seriousWasteWaterSanctions34 true false false true = true := rfl
example : seriousWasteWaterSanctions34 false false false true = false := rfl
```

</details>

### [长春市学前教育条例](https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42)

索引公布日 2021-06-03，施行日 2021-07-01。

> 第十五条　设立幼儿园应当具备下列条件：
> 1.  符合幼儿园布局规划和学前教育发展需要；
> 2.  举办地点安全、无污染；
> 3.  有符合消防、卫生标准的园舍、设施、设备；
> （四）有符合国家和省从业条件、要求的工作人员；
> （五）有必备的资金和稳定的经费来源；
> （六）法律、法规规定的其他条件。

[第 15 条 · 设立幼儿园的资金及经费来源条件 · 查看 Lean 形式化](长春市学前教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立幼儿园的资金及经费来源条件。设立幼儿园须具备必备资金及稳定经费来源，同时满足本条其他条件。 -/
def meetsKindergartenSetupRequirements
    (layoutAndNeed premises facilities staff funds stableFunding other : Bool) : Prop :=
  layoutAndNeed = true ∧ premises = true ∧ facilities = true ∧ staff = true ∧
  funds = true ∧ stableFunding = true ∧ other = true

theorem funds_without_stable_source_insufficient
    (layoutAndNeed premises facilities staff funds stableFunding other : Bool)
    (unstable : stableFunding = false) :
    ¬ meetsKindergartenSetupRequirements layoutAndNeed premises facilities staff funds stableFunding other := by
  intro eligible
  exact Bool.noConfusion (unstable.symm.trans eligible.2.2.2.2.2.1)

example : meetsKindergartenSetupRequirements true true true true true true true := by
  unfold meetsKindergartenSetupRequirements
  decide
example : ¬ meetsKindergartenSetupRequirements true true true true true false true := by
  unfold meetsKindergartenSetupRequirements
  decide
```

</details>

### [长春市安全生产条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3)

索引公布日 2019-04-09，施行日 2019-05-01。

> 第二十三条　生产经营单位班组长或者现场带班人员应当履行下列安全生产职责：
> （一）布置当班安全生产工作，组织检查作业场所、设施、设备、工具以及防护用品等是否符合要求；
> （二）巡回检查作业环境、安全设施及生产系统，及时排查并按照规定处理事故隐患；
> （三）实施岗位安全标准化作业，模范遵守安全操作规程，纠正和制止不安全行为。

[第 23 条 · 班组和现场带班安全职责 · 查看 Lean 形式化](长春市安全生产条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 班组和现场带班安全职责。安排当班安全、组织和巡回检查、依法处理隐患、标准化作业并纠正制止不安全行为。 -/
def onsiteTeamSafetyResponsibilities (plansShiftSafety organizesWorksiteEquipmentAndGearChecks conductsRegularRounds identifiesAndHandlesHazards standardizesWorkSafety setsProceduralExample correctsAndStopsUnsafeConduct : Bool) : Bool :=
  plansShiftSafety && organizesWorksiteEquipmentAndGearChecks && conductsRegularRounds && identifiesAndHandlesHazards && standardizesWorkSafety && setsProceduralExample && correctsAndStopsUnsafeConduct

theorem onsiteTeamSafetyResponsibilitiesIff (plansShiftSafety organizesWorksiteEquipmentAndGearChecks conductsRegularRounds identifiesAndHandlesHazards standardizesWorkSafety setsProceduralExample correctsAndStopsUnsafeConduct : Bool) :
    onsiteTeamSafetyResponsibilities plansShiftSafety organizesWorksiteEquipmentAndGearChecks conductsRegularRounds identifiesAndHandlesHazards standardizesWorkSafety setsProceduralExample correctsAndStopsUnsafeConduct = true ↔ plansShiftSafety = true ∧ organizesWorksiteEquipmentAndGearChecks = true ∧ conductsRegularRounds = true ∧ identifiesAndHandlesHazards = true ∧ standardizesWorkSafety = true ∧ setsProceduralExample = true ∧ correctsAndStopsUnsafeConduct = true := by
  simp [onsiteTeamSafetyResponsibilities, Bool.and_eq_true, and_assoc]

example : onsiteTeamSafetyResponsibilities true true true true true true true = true := by decide
example : onsiteTeamSafetyResponsibilities false true true true true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true false true true true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true false true true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true false true true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true true false true true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true true true false true = false := by decide
example : onsiteTeamSafetyResponsibilities true true true true true true false = false := by decide
```

</details>

> 第二十六条　取得不带储存设施危险化学品经营许可证的单位，应当将其经营的危险化学品储存在供货单位符合安全条件的场所。

[第 26 条 · 无储存设施许可的储存责任 · 查看 Lean 形式化](长春市安全生产条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无储存设施许可的储存责任。取得不带储存设施危险化学品经营许可时，储存地点为供货方符合安全条件的场所。 -/
def nonStorageChemicalLicenseCompliance (nonStorageLicenseHolder coveredChemicalBeingStored supplierPremises premisesMeetSafetyRequirements : Bool) : Bool :=
  !(nonStorageLicenseHolder && coveredChemicalBeingStored) || (supplierPremises && premisesMeetSafetyRequirements)
theorem nonStorageChemicalLicenseComplianceRequired (supplierPremises premisesMeetSafetyRequirements : Bool) :
    nonStorageChemicalLicenseCompliance true true supplierPremises premisesMeetSafetyRequirements = true ↔ supplierPremises = true ∧ premisesMeetSafetyRequirements = true := by
  simp [nonStorageChemicalLicenseCompliance, Bool.and_eq_true]
example : nonStorageChemicalLicenseCompliance true true true true = true := by decide
example : nonStorageChemicalLicenseCompliance true true false true = false := by decide
```

</details>

> 第三十条　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
> 在矿山、危险化学品、烟花爆竹、道路运输、建筑施工、民用爆炸物品、金属冶炼、渔业生产等高危行业领域强制实施安全生产责任保险制度。
> 鼓励其他生产经营单位投保安全生产责任保险；鼓励保险机构参与生产经营单位的风险评估管控。

[第 30 条 · 生产经营单位的工伤保险义务 · 查看 Lean 形式化](长春市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营单位的工伤保险义务。第一款要求生产经营单位依法参加工伤保险并为从业人员缴纳保险费。 -/
def compliesWithWorkInjuryInsurance
    (productionOperator enrolledLawfully contributionsPaid : Bool) : Prop :=
  productionOperator = true → enrolledLawfully = true ∧ contributionsPaid = true

theorem enrollment_does_not_replace_contributions
    (productionOperator enrolledLawfully contributionsPaid : Bool)
    (operator : productionOperator = true) (unpaid : contributionsPaid = false) :
    ¬ compliesWithWorkInjuryInsurance productionOperator enrolledLawfully contributionsPaid := by
  intro compliant
  exact Bool.noConfusion (unpaid.symm.trans (compliant operator).2)

example : compliesWithWorkInjuryInsurance true true true := by
  unfold compliesWithWorkInjuryInsurance
  decide
example : ¬ compliesWithWorkInjuryInsurance true true false := by
  unfold compliesWithWorkInjuryInsurance
  decide
```

</details>

### [长春市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3)

索引公布日 2021-10-15，施行日 2021-11-01。

> 第十三条　市、县（市）区市政设施主管部门管理的市政设施，其管理、维修养护、应急处置经费应当按照国家有关规定和标准列入财政预算。

[第 13 条 · 主管部门管理的市政设施经费 · 查看 Lean 形式化](长春市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门管理的市政设施经费。设施由市、县（市）区市政设施主管部门管理的，管理、维修养护、应急处置经费应按国家有关规定和标准列入财政预算。 -/
def budgetDutyMet (departmentManaged management maintenance emergency : Bool) : Prop :=
  departmentManaged = true →
    management = true ∧ maintenance = true ∧ emergency = true

theorem maintenanceOmissionFailsBudgetDuty (management emergency : Bool) :
    ¬ budgetDutyMet true management false emergency := by
  intro h
  have missing := (h rfl).2.1
  cases missing

example : budgetDutyMet true true true true := by
  intro _
  exact ⟨rfl, rfl, rfl⟩

example : ¬ budgetDutyMet true true false true :=
  maintenanceOmissionFailsBudgetDuty true true
```

</details>

> 第四十六条　城市道路两侧符合城市照明设施使用条件的电力杆，在不影响其功能的前提下，应当允许其与城市照明设施共用。

[第 46 条 · 道路两侧电力杆共用 · 查看 Lean 形式化](长春市市政设施管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路两侧电力杆共用。符合城市照明设施使用条件且共用不影响功能的道路两侧电力杆，应允许共用。 -/
def mustAllowPoleSharing (roadside meetsLightingConditions preservesFunction : Bool) : Bool :=
  roadside && meetsLightingConditions && preservesFunction

theorem impairedFunctionDoesNotTriggerSharing (roadside : Bool) :
    mustAllowPoleSharing roadside true false = false := by
  cases roadside <;> rfl

example : mustAllowPoleSharing true true true = true := rfl

example : mustAllowPoleSharing true false true = false := rfl
```

</details>

### [长春市房屋登记条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f)

索引公布日 2019-08-15，施行日 2019-08-15。

> 第二十一条　房屋权属证书和登记证明记载的内容与房屋登记簿不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。

[第 21 条 · 全文 · 查看 Lean 形式化](长春市房屋登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。证书或登记证明与登记簿冲突，以登记簿为准，证明确有错误除外。 -/
def registerPriority21 (documentsConflict evidenceRegisterWrong : Bool) : Bool := documentsConflict && !evidenceRegisterWrong
theorem registerPriority21Positive : registerPriority21 true false = true := rfl
example : registerPriority21 true false = true := rfl
example : registerPriority21 true true = false := rfl
```

</details>

> 第四十七条　对符合设立条件的最高额抵押权登记，除应当按本条例第三十八条规定在房屋登记簿上予以记载外，登记机构还应当将最高债权额、债权确定的期间记载于房屋登记簿，并明确记载其为最高额抵押权。

[第 47 条 · 全文 · 查看 Lean 形式化](长春市房屋登记条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。最高额抵押权满足设立条件时另记最高债权额、确定期间和类型。 -/
def securedMaximumRegistration47 (qualifiedMaximumMortgage baseRecord maximumDebtAmount determinationPeriod identifiedAsMaximum : Bool) : Bool := qualifiedMaximumMortgage && baseRecord && maximumDebtAmount && determinationPeriod && identifiedAsMaximum
theorem securedMaximumRegistration47Positive : securedMaximumRegistration47 true true true true true = true := rfl
example : securedMaximumRegistration47 true true true true true = true := rfl
example : securedMaximumRegistration47 true true true false true = false := rfl
```

</details>

### [长春市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0)

索引公布日 2023-04-17，施行日 2023-05-01。

> 第四条　本市应当充分发挥生态、气候、人文、历史、工业、艺术、民俗等旅游资源优势，突出中心区位和国家历史文化名城特色，结合国际汽车城、现代农业城、"双碳"示范城、科技创新城、新型消费城和文化创意城建设，发展全域旅游，促进文旅融合、产业融合、产城融合，培育壮大产业规模，打响长春特色旅游品牌，提升城市吸引力。

[第 4 条 · 全域旅游的资源优势、城市建设结合事项及发展方向 · 查看 Lean 形式化](长春市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全域旅游的资源优势、城市建设结合事项及发展方向。本市应发挥列明的旅游资源优势，突出中心区位和国家历史文化名城特色，结合原文列明的六项城市建设发展全域旅游，并促进三类融合，壮大产业规模、打造长春旅游品牌、提升城市吸引力。 -/
def article4TourismResources : List String :=
  ["生态", "气候", "人文", "历史", "工业", "艺术", "民俗"]

def article4TourismCharacteristics : List String :=
  ["中心区位", "国家历史文化名城"]

def article4CityProjects : List String :=
  ["国际汽车城", "现代农业城", "双碳示范城", "科技创新城", "新型消费城", "文化创意城"]

def article4TourismDirections : List String :=
  ["发展全域旅游", "文旅融合", "产业融合", "产城融合",
   "培育壮大产业规模", "打响长春特色旅游品牌", "提升城市吸引力"]

theorem article4_threeIntegrationDirections :
    (["文旅融合", "产业融合", "产城融合"] : List String).all
      (fun item => article4TourismDirections.contains item) = true := by decide

example : article4TourismResources.contains "民俗" = true := by decide
example : article4CityProjects.contains "双碳示范城" = true := by decide
example : article4TourismDirections.contains "轨道交通融合" = false := by decide
```

</details>

### [长春市无规定动物疫病区建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c)

索引公布日 2023-04-24，施行日 2023-05-01。

> 第一条　为了加强无规定动物疫病区的建设管理，预防、控制、净化、消灭动物疫病，促进养殖业发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的管理与产业目标 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的管理与产业目标。加强建设管理并促进养殖业发展 -/
def zoneManagementPurpose (strengthensManagement promotesHusbandry : Bool) : Bool :=
  strengthensManagement && promotesHusbandry

theorem zoneManagementPurposeRequiresPromotesHusbandry (strengthensManagement : Bool) : zoneManagementPurpose strengthensManagement false = false := by
  cases strengthensManagement <;> decide

example : zoneManagementPurpose true true = true := by decide
example : zoneManagementPurpose true false = false := by decide
```

</details>

> 第三条　本条例所称动物，是指家畜、家禽和人工饲养、捕获的其他动物。
> 本条例所称动物产品，是指动物的肉、生皮、原毛、绒、脏器、脂、血液、精液、卵、胚胎、骨、蹄、头、角、筋以及可能传播动物疫病的奶、蛋等。
> 本条例所称规定动物疫病，是指国家、省规定重点控制或者消灭的动物疫病。
> 本条例所称无规定动物疫病区（以下简称无疫区），是指具有天然屏障或者采取人工措施，在一定期限内没有发生规定的一种或者几种动物疫病，并经国务院农业农村主管部门验收合格的区域。

[第 3 条 · 第一款所称动物的范围 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所称动物的范围。家畜、家禽及人工饲养或捕获的其他动物纳入定义 -/
def animalInScope (livestockOrPoultry otherRaisedOrCaptured : Bool) : Bool :=
  livestockOrPoultry || otherRaisedOrCaptured

theorem animalInScopeRejectsNeither : animalInScope false false = false := by decide

example : animalInScope false true = true := by decide
example : animalInScope false false = false := by decide
```

</details>

> 第四条　市、县（市）区人民政府负责对无疫区建设管理工作的领导，健全动物疫病预防控制机构、动物卫生监督机构和乡（镇）人民政府、涉及畜牧兽医工作的街道办事处的畜牧兽医机构；加强基层动物防疫队伍建设，保障人员编制落实；加强动物防疫体系建设，采取有效措施，稳定基层机构队伍，制定并组织实施动物疫病防治规划。
> 乡（镇）人民政府、涉及畜牧兽医工作的街道办事处负责组织群众做好本辖区内的动物疫病预防与控制工作，居（村）民委员会应当予以协助。

[第 4 条 · 第二款居（村）民委员会职责 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款居（村）民委员会职责。乡镇或有关街道组织辖区工作时，居村民委员会协助 -/
def localCommitteeCooperation (localGovernmentOrganizes committeeAssists : Bool) : Bool :=
  !localGovernmentOrganizes || committeeAssists

theorem localCommitteeCooperationOnTrigger (committeeAssists : Bool) : localCommitteeCooperation true committeeAssists = committeeAssists := by
  cases committeeAssists <;> decide

example : localCommitteeCooperation true true = true := by decide
example : localCommitteeCooperation true false = false := by decide
```

</details>

> 第五条　畜牧兽医主管部门负责本行政区域内无疫区的建设管理工作。
> 市、县（市）区人民政府成立防治动物重大疫病指挥机构，畜牧兽医、发展和改革、公安、财政、交通、卫生健康、林业和园林、市场监管、海关等成员单位按照各自职责做好相关工作。
> 卫生健康和畜牧兽医、野生动物保护等主管部门应当健全人畜共患传染病防治协作机制。
> 市、县（市）、双阳区和九台区动物卫生监督机构，负责动物、动物产品的检疫工作。
> 动物疫病预防控制机构，承担动物疫病的监测、检测、诊断、流行病学调查、疫情报告，以及其他预防、控制、规定动物疫病净化、消灭等技术工作。
> 乡（镇）人民政府、街道办事处的畜牧兽医机构应当配合畜牧兽医主管部门做好本辖区的规定动物疫病预防控制、动物检疫、重大动物疫情处理、畜牧兽医行业政策宣传**、**技术推广等工作，并组织村级动物防疫人员和养殖企业兽医人员做好动物免疫接种、疫情监测和报告。

[第 5 条 · 第一款区域管理职责 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款区域管理职责。畜牧兽医主管部门承担本行政区域的建设管理 -/
def regionalManagementAssignment (isRegionalLivestockAuthority managesZoneConstruction : Bool) : Bool :=
  !isRegionalLivestockAuthority || managesZoneConstruction

theorem regionalManagementAssignmentOnTrigger (managesZoneConstruction : Bool) : regionalManagementAssignment true managesZoneConstruction = managesZoneConstruction := by
  cases managesZoneConstruction <;> decide

example : regionalManagementAssignment true true = true := by decide
example : regionalManagementAssignment true false = false := by decide
```

</details>

> 第六条　市、县（市）区人民政府应当将无疫区建设纳入本级国民经济和社会发展规划及年度计划，并将规定动物疫病预防、监测、控制、净化、消灭、检疫、无害化处理场所、无疫区建设和运行、监督管理以及畜牧兽医医疗卫生津贴所需经费，重大规定动物疫病疫情确认、疫区封锁、扑杀及其补偿、消毒、无害化处理、疫源追踪、疫情监测、物资储备等应急经费列入本级财政预算。

[第 6 条 · 建设纳入规划和计划 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设纳入规划和计划。无疫区建设同时纳入本级发展规划及年度计划 -/
def zonePlansComplete (inDevelopmentPlan inAnnualPlan : Bool) : Bool :=
  inDevelopmentPlan && inAnnualPlan

theorem zonePlansCompleteRequiresInAnnualPlan (inDevelopmentPlan : Bool) : zonePlansComplete inDevelopmentPlan false = false := by
  cases inDevelopmentPlan <;> decide

example : zonePlansComplete true true = true := by decide
example : zonePlansComplete true false = false := by decide
```

</details>

> 第七条　市、县（市）区人民政府及其有关部门应当采取多种形式，广泛宣传无疫区建设管理和动物防疫相关法律、法规，鼓励、支持社会组织、企事业单位等社会力量参与无疫区建设和动物防疫相关活动。
> 市、县（市）区人民政府应当采取措施，鼓励和支持社会力量参与动物防疫活动，动物防疫社会化组织和个人可以依法从事免疫注射、清洗消毒、检测诊断、无害化处理和协助动物检疫等活动。
> 对在无疫区建设管理和动物防疫工作中做出显著贡献的单位和个人，市、县（市）区、乡（镇）人民政府及有关部门应当按照国家和省有关规定给予表彰、奖励。
> 有关单位应当依法为动物防疫人员缴纳工伤保险费。对因参与动物防疫工作致病、致残、死亡的人员，按照国家有关规定给予补助或者抚恤。

[第 7 条 · 第四款工伤保险缴费 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款工伤保险缴费。有关单位依法为动物防疫人员缴纳工伤保险费 -/
def staffInjuryInsurance (isRelevantEmployer paysStaffInjuryInsurance : Bool) : Bool :=
  !isRelevantEmployer || paysStaffInjuryInsurance

theorem staffInjuryInsuranceOnTrigger (paysStaffInjuryInsurance : Bool) : staffInjuryInsurance true paysStaffInjuryInsurance = paysStaffInjuryInsurance := by
  cases paysStaffInjuryInsurance <;> decide

example : staffInjuryInsurance true true = true := by decide
example : staffInjuryInsurance true false = false := by decide
```

</details>

> 第八条　对从事规定动物疫病预防、检疫、监督检查、现场处理疫情以及在工作中接触动物疫病病原体的人员，有关单位应当按照国家规定，采取有效的卫生防护、医疗保健措施，给予畜牧兽医医疗卫生津贴等相关待遇。

[第 8 条 · 津贴等待遇 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 津贴等待遇。符合条款人员范围时有关单位按照国家规定给予津贴等待遇 -/
def staffAllowanceCompliance (workerCovered allowanceProvided : Bool) : Bool :=
  !workerCovered || allowanceProvided

theorem staffAllowanceComplianceOnTrigger (allowanceProvided : Bool) : staffAllowanceCompliance true allowanceProvided = allowanceProvided := by
  cases allowanceProvided <;> decide

example : staffAllowanceCompliance true true = true := by decide
example : staffAllowanceCompliance true false = false := by decide
```

</details>

> 第十条　市、县（市）区人民政府应当根据本行政区域的无疫区建设规划和国家《无规定动物疫病区管理技术规范》规定的标准，建立和完善与无疫区建设管理和运行相适应的兽医系统实验室、人工屏障、冷链体系、追溯体系等基础设施；建设无疫区规定动物疫病防治信息化管理平台。

[第 10 条 · 信息化管理平台建设 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息化管理平台建设。市、县（市）区人民政府应建设规定的信息化管理平台 -/
def zonePlatformDuty (isResponsibleGovernment platformEstablished : Bool) : Bool :=
  !isResponsibleGovernment || platformEstablished

theorem zonePlatformDutyOnTrigger (platformEstablished : Bool) : zonePlatformDuty true platformEstablished = platformEstablished := by
  cases platformEstablished <;> decide

example : zonePlatformDuty true true = true := by decide
example : zonePlatformDuty true false = false := by decide
```

</details>

> 第十二条　在本市行政区域的主要交通入口和动物饲养、交易集中区域的明显位置，设立无疫区警示标志。警示标志由市畜牧兽医主管部门统一规划，所在县（市）区人民政府负责设置、管理。
> 经省人民政府批准，市畜牧兽医主管部门在进出本市行政区域的重要交通入口设立动物卫生监督检查站，作为动物、动物产品输入本市行政区域的指定通道。

[第 12 条 · 第一款警示标志管理分工 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款警示标志管理分工。市主管部门统一规划且所在地政府设置管理 -/
def warningSignAdministration (centrallyPlanned locallyInstalledAndManaged : Bool) : Bool :=
  centrallyPlanned && locallyInstalledAndManaged

theorem warningSignAdministrationRequiresLocallyInstalledAndManaged (centrallyPlanned : Bool) : warningSignAdministration centrallyPlanned false = false := by
  cases centrallyPlanned <;> decide

example : warningSignAdministration true true = true := by decide
example : warningSignAdministration true false = false := by decide
```

</details>

> 第十四条　市、县（市）区人民政府应当按照国家、省有关规定建设动物隔离场，对输入无疫区的相关易感动物以及省外引进的种用、乳用动物进行隔离检疫。

[第 14 条 · 隔离场建设职责 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隔离场建设职责。市、县（市）区人民政府按国家、省有关规定建设动物隔离场 -/
def isolationFacilityDuty (isResponsibleGovernment buildsFacilityUnderRules : Bool) : Bool :=
  !isResponsibleGovernment || buildsFacilityUnderRules

theorem isolationFacilityDutyOnTrigger (buildsFacilityUnderRules : Bool) : isolationFacilityDuty true buildsFacilityUnderRules = buildsFacilityUnderRules := by
  cases buildsFacilityUnderRules <;> decide

example : isolationFacilityDuty true true = true := by decide
example : isolationFacilityDuty true false = false := by decide
```

</details>

> 第十五条　县（市）区、乡（镇）人民政府、相关街道办事处应当加强村级动物防疫员队伍建设，设立村级防疫室，配备相应的防疫设备、器械，对动物防疫员的劳动报酬应当与免疫任务、免疫质量挂钩，与当地收入水平相适应，并按照国家规定采取有效的卫生防护和医疗保健措施。

[第 15 条 · 村级防疫员报酬 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村级防疫员报酬。报酬与免疫任务和质量挂钩，且与当地收入水平相适应 -/
def villageWorkerPayRule (linkedToTasksAndQuality alignedWithLocalIncome : Bool) : Bool :=
  linkedToTasksAndQuality && alignedWithLocalIncome

theorem villageWorkerPayRuleRequiresAlignedWithLocalIncome (linkedToTasksAndQuality : Bool) : villageWorkerPayRule linkedToTasksAndQuality false = false := by
  cases linkedToTasksAndQuality <;> decide

example : villageWorkerPayRule true true = true := by decide
example : villageWorkerPayRule true false = false := by decide
```

</details>

> 第十八条　动物饲养场、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所，应当符合国家有关动物防疫条件规定，由其开办单位或者个人向畜牧兽医主管部门提出申请，并取得动物防疫条件合格证。
> 动物饲养场、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所开办的单位或者个人，应当在每年1月底前将上一年的动物防疫条件情况和防疫制度执行情况向发证机关报告。
> 经营动物、动物产品的集贸市场，应当具备国家规定的动物防疫条件，并接受畜牧兽医主管部门的监督检查。
> 市、县（市）区人民政府应当根据本地情况，决定在城市特定区域禁止家畜家禽活体交易。

[第 18 条 · 第二款年度报告 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款年度报告。每年一月底前向发证机关报告上一年条件和制度执行情况 -/
def annualConditionsReport (containsBothPriorYearTopics sentToIssuerByJanuaryEnd : Bool) : Bool :=
  containsBothPriorYearTopics && sentToIssuerByJanuaryEnd

theorem annualConditionsReportRequiresSentToIssuerByJanuaryEnd (containsBothPriorYearTopics : Bool) : annualConditionsReport containsBothPriorYearTopics false = false := by
  cases containsBothPriorYearTopics <;> decide

example : annualConditionsReport true true = true := by decide
example : annualConditionsReport true false = false := by decide
```

</details>

> 第十九条　动物饲养、屠宰、经营、隔离以及动物产品生产、经营、加工、贮藏等有关场所实行消毒制度。
> 动物交易市场应当在休市后立即进行清理消毒；动物屠宰加工场所、动物产品加工场应当每日进行清空消毒；动物产品冷藏场所应当每月清空消毒一次，冷冻场所应当每六个月至少清空消毒一次，并做好记录，以备监督检查与追溯。

[第 19 条 · 第二款记录要求 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款记录要求。相关场所做好记录供监督检查与追溯 -/
def siteRecordsDuty (isCoveredSite keepsRequiredRecords : Bool) : Bool :=
  !isCoveredSite || keepsRequiredRecords

theorem siteRecordsDutyOnTrigger (keepsRequiredRecords : Bool) : siteRecordsDuty true keepsRequiredRecords = keepsRequiredRecords := by
  cases keepsRequiredRecords <;> decide

example : siteRecordsDuty true true = true := by decide
example : siteRecordsDuty true false = false := by decide
```

</details>

> 第二十二条　本市行政区域内饲养的动物应当实行舍饲圈养或者在划定的区域内放养。饲养家畜家禽的单位和个人，应当采取相应防疫措施，防止动物疫病传播。

[第 22 条 · 第一句饲养方式 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句饲养方式。舍饲圈养或在划定区域内放养 -/
def permittedHusbandryMode (housedOrEnclosed grazesInDesignatedArea : Bool) : Bool :=
  housedOrEnclosed || grazesInDesignatedArea

theorem permittedHusbandryModeRejectsNeither : permittedHusbandryMode false false = false := by decide

example : permittedHusbandryMode false true = true := by decide
example : permittedHusbandryMode false false = false := by decide
```

</details>

> 第二十四条　禁止屠宰、经营、运输下列动物和生产、经营、加工、贮藏、运输下列动物产品：
> （一）封锁疫区内与所发生动物疫病有关的；
> （二）疫区内易感染的；
> （三）依法应当检疫而未经检疫或者检疫不合格的；
> （四）染疫或者疑似染疫的；
> （五）病死或者死因不明的；
> （六）其他不符合国务院农业农村主管部门有关动物防疫规定的。
> 因实施集中无害化处理需要暂存、运输动物和动物产品并按照规定采取防疫措施的，不适用前款规定。

[第 24 条 · 末款禁令例外适用条件 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款禁令例外适用条件。因集中无害化处理需要暂存或运输，且已按规定采取防疫措施 -/
def centralDisposalException (storageOrTransportNeededForCentralDisposal requiredMeasuresTaken : Bool) : Bool :=
  storageOrTransportNeededForCentralDisposal && requiredMeasuresTaken

theorem centralDisposalExceptionRequiresRequiredMeasuresTaken (storageOrTransportNeededForCentralDisposal : Bool) : centralDisposalException storageOrTransportNeededForCentralDisposal false = false := by
  cases storageOrTransportNeededForCentralDisposal <;> decide

example : centralDisposalException true true = true := by decide
example : centralDisposalException true false = false := by decide
```

</details>

> 第二十五条　市、县（市）区人民政府应当根据上级重大动物疫情应急预案和本地区实际，制定本行政区域重大动物疫情的应急预案，报上一级畜牧兽医主管部门备案，并抄送上一级应急管理部门。畜牧兽医主管部门按照不同动物疫病病种、流行特点和危害程度，分别制定实施方案。
> 重大动物疫情应急预案和实施方案根据疫情状况及时调整。

[第 25 条 · 第一款预案报送 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款预案报送。预案报上一级畜牧兽医主管部门备案并抄送上一级应急管理部门 -/
def emergencyPlanFiling (filedWithHigherLivestockAuthority copiedToHigherEmergencyAuthority : Bool) : Bool :=
  filedWithHigherLivestockAuthority && copiedToHigherEmergencyAuthority

theorem emergencyPlanFilingRequiresCopiedToHigherEmergencyAuthority (filedWithHigherLivestockAuthority : Bool) : emergencyPlanFiling filedWithHigherLivestockAuthority false = false := by
  cases filedWithHigherLivestockAuthority <;> decide

example : emergencyPlanFiling true true = true := by decide
example : emergencyPlanFiling true false = false := by decide
```

</details>

> 第二十七条　重大动物疫情发生后，畜牧兽医主管部门应当立即划定疫点、疫区和受威胁区，调查疫源，并向本级人民政府提出启动重大动物疫情应急指挥系统、应急预案和对疫区实行封锁的建议，有关人民政府应当立即作出决定。
> 对重大动物疫情应急处理实行属地管理、分级负责，按照应急预案确定的疫情等级，由市、县（市）区人民政府对疫点、疫区和受威胁区采取相应的应急控制措施。

[第 27 条 · 第一款政府决定程序 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L258)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府决定程序。有关政府收到主管部门的建议后应立即作出决定 -/
def promptGovernmentDecision (receivedDepartmentRecommendation decidedImmediately : Bool) : Bool :=
  !receivedDepartmentRecommendation || decidedImmediately

theorem promptGovernmentDecisionOnTrigger (decidedImmediately : Bool) : promptGovernmentDecision true decidedImmediately = decidedImmediately := by
  cases decidedImmediately <;> decide

example : promptGovernmentDecision true true = true := by decide
example : promptGovernmentDecision true false = false := by decide
```

</details>

> 第三十条　畜牧兽医主管部门，组织开展创建动物疫病净化示范场及无规定动物疫病小区。
> 鼓励从事动物饲养、生产的单位和个人，开展动物疫病及人畜共患传染病净化。

[第 30 条 · 第一款创建组织职责 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L273)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款创建组织职责。主管部门组织示范场及无规定动物疫病小区创建 -/
def demonstrationCreationDuty (isLivestockAuthority organizesBothCreationPrograms : Bool) : Bool :=
  !isLivestockAuthority || organizesBothCreationPrograms

theorem demonstrationCreationDutyOnTrigger (organizesBothCreationPrograms : Bool) : demonstrationCreationDuty true organizesBothCreationPrograms = organizesBothCreationPrograms := by
  cases organizesBothCreationPrograms <;> decide

example : demonstrationCreationDuty true true = true := by decide
example : demonstrationCreationDuty true false = false := by decide
```

</details>

> 第三十二条　输入到无疫区内的动物、动物产品，货主应当按照国务院农业农村主管部门的规定向输入地动物卫生监督机构申报检疫，经检疫合格的，方可进入。

[第 32 条 · 输入申报和准入 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L288)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入申报和准入。货主向输入地动物卫生监督机构申报，检疫合格方可进入 -/
def entryAfterInspection (declaredToDestinationAuthority passedInspection : Bool) : Bool :=
  declaredToDestinationAuthority && passedInspection

theorem entryAfterInspectionRequiresPassedInspection (declaredToDestinationAuthority : Bool) : entryAfterInspection declaredToDestinationAuthority false = false := by
  cases declaredToDestinationAuthority <;> decide

example : entryAfterInspection true true = true := by decide
example : entryAfterInspection true false = false := by decide
```

</details>

> 第三十三条　市、县（市）、双阳区和九台区动物卫生监督机构应当向依法设立的屠宰加工场所派驻（出）官方兽医实施检疫。屠宰加工场所应当提供与检疫工作相适应的官方兽医驻场检疫室、工作室和检疫操作台等设施。
> 进入屠宰加工场所的待宰动物应当附有动物检疫证明并加施有符合规定的畜禽标识。
> 屠宰加工场所应当严格执行动物入场查验登记、待宰巡查等制度，查验进场待宰动物的动物检疫证明和畜禽标识。
> 官方兽医应当检查待宰动物健康状况，在动物屠宰过程中开展同步检疫和必要的实验室疫病检测，并填写屠宰检疫记录。
> 官方兽医应当回收进入屠宰加工场所待宰动物附有的动物检疫证明，并将有关信息上传至动物检疫管理系统。回收的动物检疫证明保存期限不得少于十二个月。

[第 33 条 · 末款检疫证明保存期限 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L302)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款检疫证明保存期限。回收的检疫证明至少保存十二个月 -/
def certificateRetentionMeetsMinimum (months : Nat) : Prop :=
  12 ≤ months

theorem retentionNeedsTwelveMonths (months : Nat)
    (h : certificateRetentionMeetsMinimum months) : 12 ≤ months := h

example : certificateRetentionMeetsMinimum 12 := by unfold certificateRetentionMeetsMinimum; decide
example : ¬ certificateRetentionMeetsMinimum 11 := by unfold certificateRetentionMeetsMinimum; decide
```

</details>

> 第三十四条　经检疫不合格的动物、动物产品，由官方兽医出具检疫处理通知单，货主或者屠宰加工场所应当在畜牧兽医主管部门的监督下按照国家有关规定处理。
> 市、县（市）、双阳区和九台区动物卫生监督机构应当及时向本级畜牧兽医主管部门报告检疫不合格情况。

[第 34 条 · 第二款检疫不合格报告 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L320)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款检疫不合格报告。列举的监督机构及时向本级主管部门报告检疫不合格情况 -/
def failedInspectionReport (isCoveredInspectionFailure reportedPromptlyToSameLevelAuthority : Bool) : Bool :=
  !isCoveredInspectionFailure || reportedPromptlyToSameLevelAuthority

theorem failedInspectionReportOnTrigger (reportedPromptlyToSameLevelAuthority : Bool) : failedInspectionReport true reportedPromptlyToSameLevelAuthority = reportedPromptlyToSameLevelAuthority := by
  cases reportedPromptlyToSameLevelAuthority <;> decide

example : failedInspectionReport true true = true := by decide
example : failedInspectionReport true false = false := by decide
```

</details>

> 第三十五条　经航空、铁路、道路、水路运输动物、动物产品时，托运人托运时应当提供检疫证明；没有检疫证明的，承运人不得承运。
> 从事动物运输的单位、个人以及车辆，应当向所在地县（市）区畜牧兽医主管部门备案，妥善保存行程路线和托运人提供的动物名称、检疫证明编号、数量等信息。
> 运载工具在装载前和卸载后应当及时清洗、消毒。

[第 35 条 · 第一款承运条件 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L335)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款承运条件。所列运输方式承运时须有托运人提供的检疫证明 -/
def animalCarriageCertificate (isCoveredCarriage consignorSuppliedCertificate : Bool) : Bool :=
  !isCoveredCarriage || consignorSuppliedCertificate

theorem animalCarriageCertificateOnTrigger (consignorSuppliedCertificate : Bool) : animalCarriageCertificate true consignorSuppliedCertificate = consignorSuppliedCertificate := by
  cases consignorSuppliedCertificate <;> decide

example : animalCarriageCertificate true true = true := by decide
example : animalCarriageCertificate true false = false := by decide
```

</details>

> 第三十七条　无害化处理场应当建立独立的洗消中心，安装视频监控设备。配备与生产规模相适应的执业兽医或者动物防疫技术人员。对相关人员进行有关法律、法规、专业技术、安全防护等相关知识和技能的培训。

[第 37 条 · 人员培训 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L351)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员培训。无害化处理场对相关人员开展规定培训 -/
def disposalPersonnelTraining (isCoveredWorker receivedRequiredTraining : Bool) : Bool :=
  !isCoveredWorker || receivedRequiredTraining

theorem disposalPersonnelTrainingOnTrigger (receivedRequiredTraining : Bool) : disposalPersonnelTraining true receivedRequiredTraining = receivedRequiredTraining := by
  cases receivedRequiredTraining <;> decide

example : disposalPersonnelTraining true true = true := by decide
example : disposalPersonnelTraining true false = false := by decide
```

</details>

> 第三十九条　在江河、湖泊、水库等水域的动物尸体以及动物产品，由所在地县（市）区人民政府组织打捞收集、处理及溯源。
> 在城市公共场所和乡村的动物尸体以及动物产品，由所在地街道办事处、乡（镇）人民政府组织收集、处理并溯源。
> 在野外环境发现的死亡野生动物，由所在地野生动物保护主管部门收集、处理。
> 在动物诊疗、科研、教学活动中产生的病死动物、动物病理组织和污染物，由动物诊疗机构、科研单位、教学单位负责处理。

[第 39 条 · 第一款水域的组织职责 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L365)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款水域的组织职责。所列水域发现动物尸体或动物产品，由所在地县（市）区政府组织收集、处理及溯源 -/
def waterwayCollectionAssignment (coveredFindingInWaterway countyGovernmentOrganizes : Bool) : Bool :=
  !coveredFindingInWaterway || countyGovernmentOrganizes

theorem waterwayCollectionAssignmentOnTrigger (countyGovernmentOrganizes : Bool) : waterwayCollectionAssignment true countyGovernmentOrganizes = countyGovernmentOrganizes := by
  cases countyGovernmentOrganizes <;> decide

example : waterwayCollectionAssignment true true = true := by decide
example : waterwayCollectionAssignment true false = false := by decide
```

</details>

> 第四十一条　畜牧兽医主管部门根据动物疫病预防、控制需要，经本级人民政府批准，可以在车站、机场等场所派驻官方兽医或者工作人员。

[第 41 条 · 派驻批准 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L382)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派驻批准。主管部门根据防控需要且经本级政府批准，可在所列场所派驻人员 -/
def stationStaffDeployment (deploymentNeeded approvedBySameLevelGovernment : Bool) : Bool :=
  deploymentNeeded && approvedBySameLevelGovernment

theorem stationStaffDeploymentRequiresApprovedBySameLevelGovernment (deploymentNeeded : Bool) : stationStaffDeployment deploymentNeeded false = false := by
  cases deploymentNeeded <;> decide

example : stationStaffDeployment true true = true := by decide
example : stationStaffDeployment true false = false := by decide
```

</details>

> 第四十三条　畜牧兽医主管部门及其工作人员不得从事与动物防疫有关的经营性活动，进行监督检查不得收取任何费用。

[第 43 条 · 监督检查收费禁止 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L396)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查收费禁止。进行监督检查不得收取任何费用 -/
def inspectionFeeCompliance (conductsSupervisoryInspection chargesNoFees : Bool) : Bool :=
  !conductsSupervisoryInspection || chargesNoFees

theorem inspectionFeeComplianceOnTrigger (chargesNoFees : Bool) : inspectionFeeCompliance true chargesNoFees = chargesNoFees := by
  cases chargesNoFees <;> decide

example : inspectionFeeCompliance true true = true := by decide
example : inspectionFeeCompliance true false = false := by decide
```

</details>

> 第五十一条　畜牧兽医主管部门、动物卫生监督机构、动物疫病预防控制机构及其工作人员，以及其他参与动物疫病防控的工作人员，在无规定动物疫病区建设管理和动物防疫工作中，违反法律、法规有关规定的，由本级人民政府或者有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 51 条 · 第一项行政处理 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L410)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项行政处理。列举主体违反法律法规规定时，由本级政府或有关部门责令改正并通报批评 -/
def administrativeResponseComplete (orderedCorrection circulatedCriticism : Bool) : Bool :=
  orderedCorrection && circulatedCriticism

theorem administrativeResponseCompleteRequiresCirculatedCriticism (orderedCorrection : Bool) : administrativeResponseComplete orderedCorrection false = false := by
  cases orderedCorrection <;> decide

example : administrativeResponseComplete true true = true := by decide
example : administrativeResponseComplete true false = false := by decide
```

</details>

> 第五十三条　实验动物防疫有特殊要求的，按照实验动物管理的有关规定执行。

[第 53 条 · 特别管理规定适用 · 查看 Lean 形式化](长春市无规定动物疫病区建设管理条例.lean#L424)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特别管理规定适用。实验动物防疫有特殊要求时，按照实验动物管理有关规定执行 -/
def laboratoryAnimalSpecialRules (hasSpecialRequirements followsLaboratoryAnimalRules : Bool) : Bool :=
  !hasSpecialRequirements || followsLaboratoryAnimalRules

theorem laboratoryAnimalSpecialRulesOnTrigger (followsLaboratoryAnimalRules : Bool) : laboratoryAnimalSpecialRules true followsLaboratoryAnimalRules = followsLaboratoryAnimalRules := by
  cases followsLaboratoryAnimalRules <;> decide

example : laboratoryAnimalSpecialRules true true = true := by decide
example : laboratoryAnimalSpecialRules true false = false := by decide
```

</details>

### [长春市档案安全保护条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32)

索引公布日 2024-04-02，施行日 2024-04-02。

> 第二十条　库房内柜架与墙壁应当保持10厘米以上的距离；每行柜架之间应当留有通道，其间距应当保持60厘米以上（密集架除外）。柜架摆放应当成行地垂直于有窗的墙面。

[第 20 条 · 档案库房柜架的墙距及行间距 · 查看 Lean 形式化](长春市档案安全保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案库房柜架的墙距及行间距。柜架离墙至少十厘米，非密集架的行间通道至少六十厘米。密集架例外仅用于行间距。以自然数厘米建模，不涵盖摆放方向。 -/
def shelfClearancesMet (denseShelves : Bool) (wallCm aisleCm : Nat) : Prop :=
  10 ≤ wallCm ∧ (denseShelves = true ∨ 60 ≤ aisleCm)

theorem ordinaryShelvesMeetMinimumClearance (wallCm aisleCm : Nat)
    (wall : 10 ≤ wallCm) (aisle : 60 ≤ aisleCm) :
    shelfClearancesMet false wallCm aisleCm :=
  ⟨wall, Or.inr aisle⟩

example : shelfClearancesMet false 10 60 := by
  unfold shelfClearancesMet
  decide

example : shelfClearancesMet true 10 59 :=
  ⟨by decide, Or.inl rfl⟩

example : ¬ shelfClearancesMet true 9 60 := by
  unfold shelfClearancesMet
  decide

example : ¬ shelfClearancesMet false 10 59 := by
  unfold shelfClearancesMet
  decide
```

</details>

> 第二十三条　库房应当有防虫、防鼠措施，放置驱虫灭鼠药物，并且按照要求定期更换。

[第 23 条 · 档案库房防虫鼠管理 · 查看 Lean 形式化](长春市档案安全保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案库房防虫鼠管理。库房须采取防虫防鼠措施，配置相关药物并依规定定期换新。 -/
def archivePestControlGovernance (insectPrevention rodentPrevention requiredPestControlProducts replacedOnRequiredSchedule : Bool) : Bool :=
  insectPrevention && rodentPrevention && requiredPestControlProducts && replacedOnRequiredSchedule

theorem archivePestControlGovernanceIff (insectPrevention rodentPrevention requiredPestControlProducts replacedOnRequiredSchedule : Bool) :
    archivePestControlGovernance insectPrevention rodentPrevention requiredPestControlProducts replacedOnRequiredSchedule = true ↔ insectPrevention = true ∧ rodentPrevention = true ∧ requiredPestControlProducts = true ∧ replacedOnRequiredSchedule = true := by
  simp [archivePestControlGovernance, Bool.and_eq_true, and_assoc]

example : archivePestControlGovernance true true true true = true := by decide
example : archivePestControlGovernance false true true true = false := by decide
example : archivePestControlGovernance true false true true = false := by decide
example : archivePestControlGovernance true true false true = false := by decide
example : archivePestControlGovernance true true true false = false := by decide
```

</details>

> 第二十八条　国家规定应当立卷归档的材料，必须按照规定立卷归档，定期向本单位档案机构或者档案管理人员移交，集中管理，任何个人不得据为已有或者擅自处理。

[第 28 条 · 依法应立卷归档材料的单位管理 · 查看 Lean 形式化](长春市档案安全保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法应立卷归档材料的单位管理。国家规定应当立卷归档的材料，应按规定归档、定期向本单位档案机构或档案管理人员移交并集中管理。 -/
def filingDutiesMet (covered filed toOffice toManager centralized : Bool) : Prop :=
  covered = true →
    filed = true ∧ (toOffice = true ∨ toManager = true) ∧ centralized = true

theorem eitherDesignatedRecipientSuffices (toOffice toManager : Bool)
    (recipient : toOffice = true ∨ toManager = true) :
    filingDutiesMet true true toOffice toManager true := by
  intro _
  exact ⟨rfl, recipient, rfl⟩

example : filingDutiesMet true true false true true :=
  eitherDesignatedRecipientSuffices false true (Or.inr rfl)

example : ¬ filingDutiesMet true true false false true := by
  unfold filingDutiesMet
  decide
```

</details>

> 第三十三条　新接收的档案，必须经过除尘消毒后，方可入库。

[第 33 条 · 档案入库先决程序 · 查看 Lean 形式化](长春市档案安全保护条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案入库先决程序。新接收档案入库须先除尘消毒。 -/
def newArchiveAccessionCompliance (newlyReceivedArchive willEnterStorage dustRemovalCompleted disinfectionCompleted : Bool) : Bool :=
  !(newlyReceivedArchive && willEnterStorage) || (dustRemovalCompleted && disinfectionCompleted)
theorem newArchiveAccessionComplianceRequired (dustRemovalCompleted disinfectionCompleted : Bool) :
    newArchiveAccessionCompliance true true dustRemovalCompleted disinfectionCompleted = true ↔ dustRemovalCompleted = true ∧ disinfectionCompleted = true := by
  simp [newArchiveAccessionCompliance, Bool.and_eq_true]
example : newArchiveAccessionCompliance true true true true = true := by decide
example : newArchiveAccessionCompliance true true false true = false := by decide
```

</details>

### [长春市档案征集条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0)

索引公布日 2000-12-11。

> 第六条　档案馆按照本馆保管档案范围的规定开展档案征集工作。对流散在行政区域以外的反映本行政区域内社会历史或者与本馆专业对口的档案，档案馆可以跨区域征集，也可以到境外征集。

[第 6 条 · 辖区外档案的跨区域及境外征集 · 查看 Lean 形式化](长春市档案征集条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区外档案的跨区域及境外征集。辖区外流散档案符合本馆保管范围，且反映本辖区社会历史或与本馆专业对口时，进入该条的跨区域及境外征集分支。 -/
def externalCollectionEligible (withinHoldingsScope scatteredOutsideRegion reflectsLocalHistory
    matchesSpecialty : Bool) : Bool :=
  withinHoldingsScope && scatteredOutsideRegion && (reflectsLocalHistory || matchesSpecialty)

theorem professionalMatchSupportsExternalCollection :
    externalCollectionEligible true true false true = true := rfl

example : externalCollectionEligible true true true false = true := rfl
example : externalCollectionEligible true true false false = false := rfl
example : externalCollectionEligible false true true true = false := rfl
```

</details>

> 第七条　档案馆应当建立档案征集工作信息网络。
> 档案馆征集档案时，必须有两名以上具备专业知识人员参加，与被征集者办理交接手续。

[第 7 条 · 档案馆实际征集时的交接要求 · 查看 Lean 形式化](长春市档案征集条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案馆实际征集时的交接要求。实际征集时，至少两名具备专业知识的人员参加，并与被征集者办理交接手续。 -/
def collectionHandoverComplies (qualifiedParticipants : Nat) (formalitiesCompleted : Bool) :
    Prop :=
  2 ≤ qualifiedParticipants ∧ formalitiesCompleted = true

theorem collectionHandoverRequiresStaffAndFormalities {count : Nat} {completed : Bool}
    (h : collectionHandoverComplies count completed) : 2 ≤ count ∧ completed = true := h

example : collectionHandoverComplies 2 true := by
  unfold collectionHandoverComplies
  decide

example : ¬ collectionHandoverComplies 1 true := by
  unfold collectionHandoverComplies
  decide

example : ¬ collectionHandoverComplies 2 false := by
  unfold collectionHandoverComplies
  decide
```

</details>

> 第十一条　本市行政区域内的国家机构、政党、社会团体、国有企业事业单位，如果有属于本条例第五条规定的档案，必须向有关档案馆移交。

[第 11 条 · 有关单位向档案馆移交的义务 · 查看 Lean 形式化](长春市档案征集条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关单位向档案馆移交的义务。市内国家机构、政党、社会团体、国有企业事业单位持有第五条范围内档案时负有移交义务。第五条归类由外部确认。 -/
inductive HolderKind where
  | stateInstitution | politicalParty | socialOrganization | stateOwnedEntity | other

def archiveTransferRequired (holder : HolderKind) (inCity withinArticleFive : Bool) : Bool :=
  match holder with
  | .stateInstitution | .politicalParty | .socialOrganization | .stateOwnedEntity =>
      inCity && withinArticleFive
  | .other => false

theorem localStateOwnedEntityMustTransfer :
    archiveTransferRequired .stateOwnedEntity true true = true := rfl

example : archiveTransferRequired .politicalParty true true = true := rfl
example : archiveTransferRequired .stateOwnedEntity true false = false := rfl
example : archiveTransferRequired .socialOrganization false true = false := rfl
```

</details>

> 第十二条　属于集体所有、个人所有以及其他不属于国家所有的档案，档案所有者可以向档案馆寄存、捐赠、出卖；向档案馆以外的任何单位或者个人出卖、转让、赠送的，必须报经县级以上档案行政管理部门批准。

[第 12 条 · 非国有档案向档案馆以外主体处分的批准 · 查看 Lean 形式化](长春市档案征集条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有档案向档案馆以外主体处分的批准。非国有档案向档案馆以外主体出卖、转让或赠送时，须经县级以上档案行政管理部门批准。 -/
inductive ArchiveDisposition where
  | sale | transfer | gift | deposit

def archiveDispositionApprovalRequired (nonStateOwned recipientIsArchive : Bool)
    (disposition : ArchiveDisposition) : Bool :=
  match disposition with
  | .sale | .transfer | .gift => nonStateOwned && !recipientIsArchive
  | .deposit => false

theorem externalGiftRequiresApproval :
    archiveDispositionApprovalRequired true false .gift = true := rfl

example : archiveDispositionApprovalRequired true false .sale = true := rfl
example : archiveDispositionApprovalRequired true true .gift = false := rfl
example : archiveDispositionApprovalRequired false false .transfer = false := rfl
```

</details>

> 第十四条　属于集体所有、个人所有以及其他不属于国家所有的档案，档案所有者不愿意捐赠或者出卖，而自己保存和管理又有困难的，可以向档案馆寄存，档案馆应当代为保管。
> 向档案馆寄存档案的，档案馆应当与寄存者签定协议书，并发给寄存证。档案馆不得公布和利用未经寄存者同意的寄存档案。

[第 14 条 · 保存管理困难的非国有档案寄存 · 查看 Lean 形式化](长春市档案征集条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保存管理困难的非国有档案寄存。非国有档案所有者既不愿捐赠也不愿出卖，且自行保存管理有困难时，可以向档案馆寄存。 -/
def ownerMayDepositUnderArticleFourteen
    (nonStateOwned willingToDonate willingToSell difficultToMaintain : Bool) : Bool :=
  nonStateOwned && !willingToDonate && !willingToSell && difficultToMaintain

theorem willingSalePrecludesDepositBranch (difficultToMaintain : Bool) :
    ownerMayDepositUnderArticleFourteen true false true difficultToMaintain = false := rfl

example : ownerMayDepositUnderArticleFourteen true false false true = true := rfl
example : ownerMayDepositUnderArticleFourteen true false false false = false := rfl
example : ownerMayDepositUnderArticleFourteen true true false true = false := rfl
```

</details>

### [长春市森林资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72)

索引公布日 2025-04-06，施行日 2025-04-06。

> 第三十一条　经批准使用的林地发生下列情况之一者，由土地行政主管部门报县级以上人民政府批准收回林地使用权，交原林业行政主管部门用于植树造林：
> （一）用地单位撤销或者迁移的；
> （二）未经原批准机关同意，连续2年未使用的；
> （三）不按批准用途使用的；
> （四）公路、铁路、机场、矿场等经核准报废的。

[第 31 条 · 批准使用的林地连续两年未使用的收回事由 · 查看 Lean 形式化](长春市森林资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准使用的林地连续两年未使用的收回事由。已获准使用的林地，未经原批准机关同意且连续至少两年未使用，构成第二项所列的报批收回事由。 -/
def nonuseRecoveryGround (approvedUse originalAuthorityConsented : Bool)
    (consecutiveUnusedYears : Nat) : Prop :=
  approvedUse = true ∧ originalAuthorityConsented = false ∧ 2 ≤ consecutiveUnusedYears

theorem originalApprovalExcludesNonuseGround (approvedUse : Bool) (years : Nat) :
    ¬ nonuseRecoveryGround approvedUse true years := by
  intro ground
  have inconsistent := ground.2.1
  cases inconsistent

example : nonuseRecoveryGround true false 2 := by
  unfold nonuseRecoveryGround
  decide

example : ¬ nonuseRecoveryGround true false 1 := by
  unfold nonuseRecoveryGround
  decide

example : ¬ nonuseRecoveryGround true true 3 :=
  originalApprovalExcludesNonuseGround true 3
```

</details>

> 第三十九条　运输木材必须持有木材起运地县级以上木材检疫部门核发的植物检疫证书。

[第 39 条 · 木材运输检疫证 · 查看 Lean 形式化](长春市森林资源管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 木材运输检疫证。运输须持起运地县级以上木材检疫部门核发的植物检疫证。 -/
def timberTransportCertificate (hasPlantQuarantineCertificate issuedAtOrigin countyLevelOrHigherTimberAgency : Bool) : Bool :=
  hasPlantQuarantineCertificate && issuedAtOrigin && countyLevelOrHigherTimberAgency
theorem originTimberCertificateRequirements (hasPlantQuarantineCertificate issuedAtOrigin
    countyLevelOrHigherTimberAgency : Bool) :
    timberTransportCertificate hasPlantQuarantineCertificate issuedAtOrigin countyLevelOrHigherTimberAgency = true ↔
    hasPlantQuarantineCertificate = true ∧ issuedAtOrigin = true ∧ countyLevelOrHigherTimberAgency = true := by
  simp [timberTransportCertificate, Bool.and_eq_true, and_assoc]
example : timberTransportCertificate true true true = true := by decide
example : timberTransportCertificate true false true = false := by decide
```

</details>

> 第五十二条　违反本条例第三十七条规定，未完成更新造林任务的，由林业行政主管部门责令限期完成；逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 52 条 · 更新造林逾期罚款 · 查看 Lean 形式化](长春市森林资源管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 更新造林逾期罚款。违反第三十七条未完成更新造林任务并逾期未完成时，可以处未完成任务所需费用二倍以下的罚款。金额按相同最小货币单位表示。 -/
def reforestationFineWithinRule
    (violatedArticle37 incompleteAfterDeadline : Bool) (requiredCost fine : Nat) : Prop :=
  violatedArticle37 = true ∧ incompleteAfterDeadline = true ∧ fine ≤ 2 * requiredCost

theorem doubleCostWithinFineLimit (requiredCost : Nat) :
    reforestationFineWithinRule true true requiredCost (2 * requiredCost) :=
  ⟨rfl, rfl, Nat.le_refl _⟩

example : reforestationFineWithinRule true true 100 200 :=
  doubleCostWithinFineLimit 100

example : ¬ reforestationFineWithinRule true true 100 201 := by
  unfold reforestationFineWithinRule
  decide

example : ¬ reforestationFineWithinRule true false 100 200 := by
  unfold reforestationFineWithinRule
  decide
```

</details>

### [长春市残疾人保障若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd)

索引公布日 2015-03-27。

> 第六条　市、县（市)区人民政府应当有计划地开展残疾预防工作，建立残疾儿童随报及早预防、早筛查、早治疗、早康复的工作机制。
> 针对遗传、疾病、药物、事故、灾害、环境污染和其他致残因素，组织社会力量，采取措施，预防残疾的发生和发展。

[第 6 条 · 残疾预防工作中的政府规划责任 · 查看 Lean 形式化](长春市残疾人保障若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾预防工作中的政府规划责任。市、县（市）区人民政府应有计划地开展残疾预防工作，并针对致残因素组织社会力量采取预防措施 -/
inductive PreventionActor where
  | cityGovernment | countyGovernment | districtGovernment | socialOrganization

def owesPlannedPrevention : PreventionActor → Bool
  | .cityGovernment | .countyGovernment | .districtGovernment => true
  | .socialOrganization => false

theorem countyGovernmentPlansPrevention :
    owesPlannedPrevention .countyGovernment = true := rfl

example : owesPlannedPrevention .districtGovernment = true := rfl
example : owesPlannedPrevention .socialOrganization = false := rfl

def preventionAdministrationSatisfied (actor : PreventionActor)
    (plannedWork socialForcesOrganized preventionMeasuresAdopted : Bool) : Bool :=
  !owesPlannedPrevention actor ||
    (plannedWork && socialForcesOrganized && preventionMeasuresAdopted)

example : preventionAdministrationSatisfied .cityGovernment true true true = true := rfl
example : preventionAdministrationSatisfied .cityGovernment true false true = false := rfl
```

</details>

> 第七条　市、县（市)区人民政府应当建立和完善残疾人康复服务体系，将残疾人康复纳入社会保障制度、基本医疗卫生和基层医疗卫生服务范围，并为残疾人康复提供下列救助和服务：
> （一）将符合规定的残疾人康复医疗项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗制度保障范围，并依托各类专业机构完善残疾人医疗康复服务体系；
> （二）对为贫困残疾人提供康复训练的机构给予补贴；
> （三）对贫困残疾人辅助器具适配、假肢安装或者更换给予补贴；
> （四）对六周岁以下残疾儿童抢救性治疗和康复费用给予全额补贴。对六周岁以上家庭贫困残疾儿童的抢救性治疗和康复费用给予适当补贴；
> （五）享受公共财政支持的康复机构，对接受康复训练的农村"五保"供养对象中的残疾人和享受城乡最低生活保障的残疾人，免收康复训练费；
> （六）城乡基本医疗卫生服务机构，免费为残疾人提供康复指导服务；
> （七）法律、法规规定的其他救助和服务事项。

[第 7 条 · 康复机构补贴及康复训练费减免、辅助器具补贴及免费指导 · 查看 Lean 形式化](长春市残疾人保障若干规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 康复机构补贴及康复训练费减免、辅助器具补贴及免费指导。财政支持的康复机构对接受训练且享受五保供养或城乡低保的残疾人免收训练费。为贫困残疾人提供康复训练的机构享有补贴。贫困残疾人符合条件可获得辅助器具补贴。城乡基本医疗卫生服务机构免费提供康复指导 -/
def trainingFeeWaived
    (publiclyFunded disabled receivingTraining fiveGuarantees minimumIncome : Bool) : Bool :=
  publiclyFunded && disabled && receivingTraining && (fiveGuarantees || minimumIncome)

def trainingProviderSubsidized (providesTraining servesPoorDisabledPeople : Bool) : Bool :=
  providesTraining && servesPoorDisabledPeople

theorem fiveGuaranteesTrainingWaiver :
    trainingFeeWaived true true true true false = true := rfl

example : trainingFeeWaived true true true false true = true := rfl
example : trainingFeeWaived false true true true true = false := rfl
example : trainingProviderSubsidized true true = true := rfl

inductive DeviceSupport where
  | deviceFitting | prosthesisInstallation | prosthesisReplacement | other

def deviceSubsidyEligible (disabled livingInPoverty : Bool) : DeviceSupport → Bool
  | .deviceFitting | .prosthesisInstallation | .prosthesisReplacement =>
    disabled && livingInPoverty
  | .other => false

def freeGuidanceDuty (basicHealthServiceProvider disabled : Bool) : Bool :=
  basicHealthServiceProvider && disabled

example : deviceSubsidyEligible true true .prosthesisReplacement = true := rfl
example : deviceSubsidyEligible false true .prosthesisReplacement = false := rfl
example : freeGuidanceDuty true true = true := rfl
example : freeGuidanceDuty false true = false := rfl
```

</details>

> 第八条　市、县（市)区人民政府应当对残疾人参加城镇居民基本医疗保险或者新型农村合作医疗的费用给予补贴。
> 低保残疾人、农村"五保"残疾人、重度残疾人、低保边缘残疾人参加城镇居民基本医疗保险或者新型农村合作医疗的费用，由当地人民政府全额承担。对经医疗保险报销后承担医疗费仍有困难的，市、县（市)区人民政府按照有关规定给予救助。

[第 8 条 · 残疾人参保补贴与报销后困难救助 · 查看 Lean 形式化](长春市残疾人保障若干规定.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾人参保补贴与报销后困难救助。为参加条款明列制度的残疾人补贴。四类残疾人由当地政府全额承担参保费用。报销后仍有困难的按有关规定救助 -/
inductive InsuranceScheme where
  | urbanResident | ruralCooperative | other

def participationSubsidy (disabled : Bool) : InsuranceScheme → Bool
  | .urbanResident | .ruralCooperative => disabled
  | .other => false

def fullContributionCoverage (disabled : Bool) (scheme : InsuranceScheme)
    (minimumIncome fiveGuarantees severe nearMinimumIncome : Bool) : Bool :=
  participationSubsidy disabled scheme &&
    (minimumIncome || fiveGuarantees || severe || nearMinimumIncome)

def postReimbursementAid (difficulty meetsApplicableRules : Bool) : Bool :=
  difficulty && meetsApplicableRules

theorem severeDisabilityContributionCovered :
    fullContributionCoverage true .urbanResident false false true false = true := rfl

example : fullContributionCoverage true .other true true true true = false := rfl
example : participationSubsidy true .ruralCooperative = true := rfl
example : postReimbursementAid true true = true := rfl
example : postReimbursementAid false true = false := rfl
```

</details>

### [长春市水土保持条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf)

索引公布日 2015-11-26。

> 第一条　为预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障经济社会可持续发展，根据有关法律、[法规](http://www.chinalawedu.com/falvfagui)的规定，结合本市实际，制定本条例。

[第 1 条 · 水土流失治理和水土资源目标 · 查看 Lean 形式化](长春市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土流失治理和水土资源目标。预防治理水土流失并保护和合理利用水土资源 -/
def soilConservationPurpose (preventsAndControlsErosion protectsAndUsesResourcesRationally : Bool) : Bool :=
  preventsAndControlsErosion && protectsAndUsesResourcesRationally

theorem soilConservationPurposeRequiresProtectsAndUsesResourcesRationally (preventsAndControlsErosion : Bool) : soilConservationPurpose preventsAndControlsErosion false = false := by
  cases preventsAndControlsErosion <;> decide

example : soilConservationPurpose true true = true := by decide
example : soilConservationPurpose true false = false := by decide
```

</details>

> 第三十一条　违反本条例规定，水土保持主管部门或者其他依照本条例规定行使监督管理权的部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 31 条 · 接举报不予查处的责任 · 查看 Lean 形式化](长春市水土保持条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接举报不予查处的责任。有监督管理权的部门接到违法举报不予查处时，对直接责任人员依法处分 -/
def uninvestigatedReportDiscipline (responsibleForFailureToInvestigateReport disciplinedUnderLaw : Bool) : Bool :=
  !responsibleForFailureToInvestigateReport || disciplinedUnderLaw

theorem uninvestigatedReportDisciplineOnTrigger (disciplinedUnderLaw : Bool) : uninvestigatedReportDiscipline true disciplinedUnderLaw = disciplinedUnderLaw := by
  cases disciplinedUnderLaw <;> decide

example : uninvestigatedReportDiscipline true true = true := by decide
example : uninvestigatedReportDiscipline true false = false := by decide
```

</details>

### [长春市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65)

索引公布日 2023-10-08，施行日 2023-11-01。

> 第十四条　位于地质灾害易发区、特殊污染源地区内的建设项目，以及不适宜实施海绵城市建设的历史文化保护工程、桥梁、隧道、照明、零星修缮、应急抢险工程、临时建筑、清淤工程、保密工程等建设项目，在建设审批环节，对其海绵城市控制指标可以不作强制性要求，由建设单位根据项目特点因地制宜落实海绵城市建设内容。

[第 14 条 · 全文 · 查看 Lean 形式化](长春市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。法定项目审批时可不强制海绵指标，由建设者因地制宜落实。 -/
def spongeCityException14 (approvalStage geologicalRisk specialPollution unsuitableListedProject siteAdaptation : Bool) : Bool := approvalStage && (geologicalRisk || specialPollution || unsuitableListedProject) && siteAdaptation
theorem spongeCityException14Positive : spongeCityException14 true false false true true = true := rfl
example : spongeCityException14 true false false true true = true := rfl
example : spongeCityException14 true false false true false = false := rfl
```

</details>

### [长春市燃放烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887)

索引公布日 2014-08-06。

> 第三条　各区、乡（镇）人民政府、开发区管委会和街道办事处应当做好烟花爆竹安全管理工作。
> 社区居民委员会、村民委员会、业主委员会或者物业服务企业应当协助做好烟花爆竹安全管理工作。

[第 3 条 · 管理职责分工 · 查看 Lean 形式化](长春市燃放烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理职责分工。列明承担管理职责与承担协助职责的主体。 -/
inductive Organization where
  | districtGovernment | townshipGovernment | developmentZoneCommittee | subdistrictOffice
  | communityResidentsCommittee | villageCommittee | ownersCommittee | propertyServiceEnterprise

inductive SafetyDuty where
  | manage | assist
  deriving DecidableEq

def assignedDuty : Organization → SafetyDuty
  | .districtGovernment | .townshipGovernment | .developmentZoneCommittee | .subdistrictOffice => .manage
  | .communityResidentsCommittee | .villageCommittee | .ownersCommittee | .propertyServiceEnterprise => .assist

theorem managementAndAssistanceAllocation :
    assignedDuty .subdistrictOffice = .manage ∧ assignedDuty .villageCommittee = .assist := by decide

example : assignedDuty .developmentZoneCommittee = .manage := by decide
example : assignedDuty .ownersCommittee ≠ .manage := by decide
```

</details>

> 第四条　本市四环路以内的区域，禁止燃放、经营、储存、运输烟花爆竹。

[第 4 条 · 区域管制 · 查看 Lean 形式化](长春市燃放烟花爆竹安全管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域管制。四环内禁止烟花爆竹燃放经营储存运输。 -/
def urbanFireworkRestrictions4 (withinFourthRing discharge business storage transport : Bool) : Bool := withinFourthRing && (discharge || business || storage || transport)
theorem urbanFireworkRestrictions4Positive : urbanFireworkRestrictions4 true false false true false = true := rfl
example : urbanFireworkRestrictions4 true false false true false = true := rfl
example : urbanFireworkRestrictions4 false false false true false = false := rfl
```

</details>

> 第六条　遇有气象部门发布的6级以上大风以及中度以上霾天气预警信号，禁止燃放烟花爆竹。

[第 6 条 · 预警管制 · 查看 Lean 形式化](长春市燃放烟花爆竹安全管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警管制。气象部门发布6级以上大风或达到法定中度霾预警条件时触发禁放。 -/
def fireworkWeatherBan6 (meteorologicalAuthority moderateHazeOrWorse : Bool) (windLevel : Nat) : Bool :=
  meteorologicalAuthority && (decide (6 ≤ windLevel) || moderateHazeOrWorse)
theorem fireworkWeatherBoundary6 : fireworkWeatherBan6 true false 6 = true := by decide
example : fireworkWeatherBan6 true true 5 = true := by decide
example : fireworkWeatherBan6 true false 5 = false := by decide
```

</details>

> 第九条　禁止携带烟花爆竹搭乘公共交通工具。
> 禁止携带烟花爆竹进入本条例规定的禁止燃放烟花爆竹的区域和地点。

[第 9 条 · 行政禁令 · 查看 Lean 形式化](长春市燃放烟花爆竹安全管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政禁令。禁止携带烟花爆竹搭公共交通或进入禁放地。 -/
def fireworksCarryingBan9 (carriesFireworks takesPublicTransit entersProhibitedArea : Bool) : Bool := carriesFireworks && (takesPublicTransit || entersProhibitedArea)
theorem fireworksCarryingBan9Positive : fireworksCarryingBan9 true false true = true := rfl
example : fireworksCarryingBan9 true false true = true := rfl
example : fireworksCarryingBan9 false false true = false := rfl
```

</details>

> 第十二条　非法运输烟花爆竹的，由公安部门依照国务院《烟花爆竹安全管理条例》的规定予以处罚。

[第 12 条 · 处罚机关 · 查看 Lean 形式化](长春市燃放烟花爆竹安全管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关。对非法运输，由公安部门依照国务院条例处罚。 -/
inductive TransportEnforcementBody where
  | publicSecurity | other

def transportPenaltyAssigned (illegalTransport : Bool) : TransportEnforcementBody → Bool
  | .publicSecurity => illegalTransport
  | .other => false

theorem publicSecurityHandlesIllegalTransport :
    transportPenaltyAssigned true .publicSecurity = true := by decide

example : transportPenaltyAssigned true .other = false := by decide
example : transportPenaltyAssigned false .publicSecurity = false := by decide
```

</details>

> 第十三条　违反本条例规定，非法生产和经营、储存烟花爆竹的，由安全生产监督管理部门、公安部门或者有关部门依法予以处罚。

[第 13 条 · 处罚机关 · 查看 Lean 形式化](长春市燃放烟花爆竹安全管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关。对该条列明的非法生产、经营或储存，安全生产监督管理部门、公安部门或有关部门依法予以处罚。 -/
inductive ListedEnforcementBody where
  | workSafetySupervision | publicSecurity | otherRelevantDepartment | unrelatedDepartment

def listedForPenalty (coveredViolation : Bool) : ListedEnforcementBody → Bool
  | .workSafetySupervision | .publicSecurity | .otherRelevantDepartment => coveredViolation
  | .unrelatedDepartment => false

theorem publicSecurityAmongListedBodies :
    listedForPenalty true .publicSecurity = true := by decide

example : listedForPenalty true .otherRelevantDepartment = true := by decide
example : listedForPenalty true .unrelatedDepartment = false := by decide
example : listedForPenalty false .workSafetySupervision = false := by decide
```

</details>

### [长春市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc)

索引公布日 2019-04-11，施行日 2019-05-01。

> 第二十二条　本市生活垃圾分为以下四类：
> 1.  有害垃圾，指可能对人体健康或者自然环境造成直接或者潜在危害的生活垃圾。包括废电池（镉镍电池、氧化汞电池、铅蓄电池等），废荧光灯管（日光灯管、节能灯等），废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等；
> （二）易腐垃圾，指餐饮经营者、单位食堂等生产过程中产生的餐厨垃圾，居民家庭生活中产生的厨余垃圾和集贸市场产生的易腐性垃圾等有机垃圾。包括蔬菜瓜果垃圾、腐肉、肉碎骨、蛋壳、畜禽产品内脏、废弃食用油脂、剩菜剩饭等；
> （三）可回收物，指适宜回收和资源利用的生活垃圾。包括废塑料、废金属、废包装物、废旧纺织物、废玻璃、废纸塑铝复合包装等；
> （四）其他垃圾，指除有害垃圾、易腐垃圾、可回收物之外的所有生活垃圾的总称。包括被污染的纸张、无法再生的生活用品、烟蒂、尘土等。

[第 22 条 · 全文 · 查看 Lean 形式化](长春市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。生活垃圾分有害、易腐、可回收及其余剩余类。 -/
def householdWasteCategories22 (municipalHouseholdWaste hazardous perishable recyclable residual : Bool) : Bool := municipalHouseholdWaste && (hazardous || perishable || recyclable || residual)
theorem householdWasteCategories22Positive : householdWasteCategories22 true false false false true = true := rfl
example : householdWasteCategories22 true false false false true = true := rfl
example : householdWasteCategories22 false false false false true = false := rfl
```

</details>

> 第三十条　其他垃圾由政府通过招投标方式依法确定的服务企业上门收集，并使用密闭车辆运输至生活垃圾转运站，再由环卫作业单位运输至生活垃圾焚烧发电厂或者生活垃圾填埋场实施无害化处置。

[第 30 条 · 全文 · 查看 Lean 形式化](长春市生活垃圾分类管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。其他垃圾由依法招标企业上门收集密闭运至站，再由环卫单位运至焚烧或填埋设施。 -/
def residualWasteCustody30 (residual tenderedService collectionAtDoor sealedTransportToStation sanitationTransport approvedDestination : Bool) : Bool := residual && tenderedService && collectionAtDoor && sealedTransportToStation && sanitationTransport && approvedDestination
theorem residualWasteCustody30Positive : residualWasteCustody30 true true true true true true = true := rfl
example : residualWasteCustody30 true true true true true true = true := rfl
example : residualWasteCustody30 true true true false true true = false := rfl
```

</details>

> 第三十一条　在未建立餐厨、厨余垃圾末端处理系统区域内的生活垃圾按照有害垃圾、可回收物和其他垃圾（含餐厨垃圾和厨余垃圾）进行分类收集、运输和处置。

[第 31 条 · 全文 · 查看 Lean 形式化](长春市生活垃圾分类管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。未建餐厨厨余末端系统区域使用三分类，餐厨厨余计入其他垃圾。 -/
def threeWasteStreams31 (noTerminalFoodWasteSystem tracksHazardous tracksRecyclables includesKitchenInResidual : Bool) : Bool := noTerminalFoodWasteSystem && tracksHazardous && tracksRecyclables && includesKitchenInResidual
theorem threeWasteStreams31Positive : threeWasteStreams31 true true true true = true := rfl
example : threeWasteStreams31 true true true true = true := rfl
example : threeWasteStreams31 true true true false = false := rfl
```

</details>

### [长春市社会急救医疗管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d)

索引公布日 2025-04-05，施行日 2025-05-01。

> 第七条　工会、共青团、妇联等人民团体，按照各自职责，依法配合或者协同做好社会急救医疗相关工作。

[第 7 条 · 人民团体按照职责配合或者协同的义务 · 查看 Lean 形式化](长春市社会急救医疗管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民团体按照职责配合或者协同的义务。对属于职责范围的工作，依法配合或协同任一方式均可满足该项义务 -/
def groupDutySatisfied (withinDuties lawfulCooperation lawfulCoordination : Bool) : Bool :=
  !withinDuties || lawfulCooperation || lawfulCoordination

theorem lawfulCoordinationSatisfiesDuty :
    groupDutySatisfied true false true = true := rfl

example : groupDutySatisfied true true false = true := rfl
example : groupDutySatisfied true false false = false := rfl
```

</details>

### [长春市社会科学优秀成果奖励条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02)

索引公布日 2012-10-19。

> 第三条　长春市社会科学优秀成果奖（以下简称社会科学优秀成果奖）每二年评审一次，由市人民政府颁奖，为本市社会科学研究领域的最高奖励。

[第 3 条 · 评审周期、颁奖机关与奖励层级 · 查看 Lean 形式化](长春市社会科学优秀成果奖励条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评审周期、颁奖机关与奖励层级。两年评审一次，由市政府颁奖，为该领域全市最高奖励。 -/
inductive AwardAuthority where
  | municipalGovernment | other

def reviewDue (yearsSinceLastReview : Nat) : Bool :=
  yearsSinceLastReview == 2

def designatedAwardAuthority : AwardAuthority → Bool
  | .municipalGovernment => true
  | .other => false

def awardRank (isMunicipalSocialScienceAward : Bool) : Option Nat :=
  if isMunicipalSocialScienceAward then some 1 else none

theorem twoYearReviewByMunicipalGovernment :
    reviewDue 2 = true ∧ designatedAwardAuthority .municipalGovernment = true ∧
    designatedAwardAuthority .other = false := by decide

example : reviewDue 1 = false := by decide
example : awardRank true = some 1 := by decide
```

</details>

> 第十六条　对社会科学优秀成果奖获得者，颁发证书和奖金。

[第 16 条 · 获奖者待遇 · 查看 Lean 形式化](长春市社会科学优秀成果奖励条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获奖者待遇。获奖者同时获颁证书和奖金。 -/
def awardBenefitsSatisfied (winner certificate prizeMoney : Bool) : Bool :=
  !winner || (certificate && prizeMoney)

theorem certificateAloneInsufficient :
    awardBenefitsSatisfied true true false = false := by decide

example : awardBenefitsSatisfied true true true = true := by decide
example : awardBenefitsSatisfied true false true = false := by decide
```

</details>

> 第十八条　有关评审经费和奖励经费，由市政府专项核拨，专款专用。

[第 18 条 · 评审和奖励经费 · 查看 Lean 形式化](长春市社会科学优秀成果奖励条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评审和奖励经费。评审及奖励经费须由市政府专项核拨并专款专用。 -/
inductive Expense where
  | review | award

def compliantFunding (_ : Expense) (municipalAllocation dedicatedAllocation dedicatedUse : Bool) : Bool :=
  municipalAllocation && dedicatedAllocation && dedicatedUse

theorem earmarkedUseRequired (expense : Expense) :
    compliantFunding expense true true false = false := by cases expense <;> decide

example : compliantFunding .review true true true = true := by decide
example : compliantFunding .award false true true = false := by decide
```

</details>

> 第十九条　获得社会科学优秀成果奖后，因知识产权引起纠纷，由获奖作者承担由此引起的法律责任。

[第 19 条 · 获奖后知识产权纠纷责任 · 查看 Lean 形式化](长春市社会科学优秀成果奖励条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获奖后知识产权纠纷责任。获奖后因知识产权产生纠纷的，由获奖作者承担由此产生的法律责任。 -/
inductive LiableParty where
  | winningAuthor
  deriving DecidableEq

def assignedLiability (afterAward ipDispute : Bool) : Option LiableParty :=
  if afterAward && ipDispute then some .winningAuthor else none

theorem winningAuthorBearsIPDisputeLiability :
    assignedLiability true true = some .winningAuthor := by decide

example : assignedLiability true false = none := by decide
example : assignedLiability false true = none := by decide
```

</details>

### [长春市科技创新条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232)

索引公布日 2022-01-18，施行日 2022-02-01。

> 第三十五条　加强军用与民用科学技术协调发展，促进军用与民用科技资源、技术开发需求的互通交流和技术双向转移，发展军民两用技术。

[第 35 条 · 协调目的 · 查看 Lean 形式化](长春市科技创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协调目的。加强军用民用科技的组织协调与资源沟通。 -/
def scienceCoordination35 (municipalSciencePolicy civilScienceCoordination crossSectorResourceCoordination : Bool) : Bool := municipalSciencePolicy && civilScienceCoordination && crossSectorResourceCoordination
theorem scienceCoordination35Positive : scienceCoordination35 true true true = true := rfl
example : scienceCoordination35 true true true = true := rfl
example : scienceCoordination35 true false true = false := rfl
```

</details>

### [长春市精神卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30)

索引公布日 2015-04-21。

> 第五条　精神障碍患者的人格尊严、人身和财产安全不受侵犯。
> 精神障碍患者的教育、劳动、医疗以及从国家和社会获得物质帮助等方面的合法权益受法律保护。

[第 5 条 · 精神障碍患者的人格尊严、安全和合法权益 · 查看 Lean 形式化](长春市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 精神障碍患者的人格尊严、安全和合法权益。区分第一款禁止侵害的事项与第二款明列的合法权益领域 -/
inductive PatientInterest where
  | dignity | personalSafety | propertySafety
  | education | employment | medicalCare | materialAssistance
  | other
  deriving BEq

def nonInfringementInterests : List PatientInterest :=
  [.dignity, .personalSafety, .propertySafety]

def listedRightsAreas : List PatientInterest :=
  [.education, .employment, .medicalCare, .materialAssistance]

theorem materialAssistanceRightsListed :
    listedRightsAreas.contains .materialAssistance = true := by decide

example : nonInfringementInterests.contains .dignity = true := by decide
example : listedRightsAreas.contains .other = false := by decide
```

</details>

### [长春市街道办事处工作条例](https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3)

索引公布日 2022-12-16，施行日 2023-01-01。

> 第三条　街道办事处是县（市）区人民政府的派出机关，在辖区内开展公共服务、公共管理、公共安全等工作，依法履行综合管理、统筹协调、应急处置和行政执法等职责，反映居民的意见和要求。

[第 3 条 · 街道办事处的机关属性、职责及居民意见反映 · 查看 Lean 形式化](长春市街道办事处工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道办事处的机关属性、职责及居民意见反映。县（市）区人民政府设置派出机关；街道办事处在辖区内履职并反映居民意见和要求。 -/
inductive TownshipOfficeDuty where
  | publicService | publicManagement | publicSafety | comprehensiveManagement
  | coordination | emergencyResponse | administrativeEnforcement
  | reflectResidentsOpinions | reflectResidentsRequests
  deriving DecidableEq

def article3OfficeParent (level : String) : Bool :=
  ["县人民政府", "县级市人民政府", "区人民政府"].contains level

def article3PerformsDuty (withinJurisdiction : Bool) (_ : TownshipOfficeDuty) : Bool :=
  withinJurisdiction

theorem article3_reflectResidentsWithinJurisdiction :
    article3PerformsDuty true .reflectResidentsOpinions = true := rfl

example : article3OfficeParent "区人民政府" = true := by decide
example : article3OfficeParent "省人民政府" = false := by decide
example : article3PerformsDuty false .reflectResidentsRequests = false := rfl
```

</details>

> 第二十四条　街道办事处应当配合有关部门在辖区开展社会治安、市场监管、卫生健康、安全生产、市政建设、市容环境、园林绿化、生态环境、公共交通、人民防空、文化市场、森林防火、抢险救灾、耕地保护、物业、水务、燃气、供热、应急、消防等服务管理工作。

[第 24 条 · 辖区内市政建设等一般服务管理事项的配合职责 · 查看 Lean 形式化](长春市街道办事处工作条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区内市政建设等一般服务管理事项的配合职责。街道办事处应配合有关部门开展辖区内市政建设、市容环境、园林绿化、公共交通等服务管理工作。 -/
def article24Cooperation (withinJurisdiction : Bool) (field : String) : Bool :=
  withinJurisdiction &&
    ["市场监管", "市政建设", "市容环境", "园林绿化", "生态环境",
     "公共交通", "文化市场", "耕地保护", "物业", "水务", "供热"].contains field

theorem article24_municipalConstructionWithinJurisdiction :
    article24Cooperation true "市政建设" = true := by decide

example : article24Cooperation true "公共交通" = true := by decide
example : article24Cooperation false "市政建设" = false := by decide
```

</details>

### [长春市陆生野生动物保护条例](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b)

索引公布日 2020-08-28，施行日 2020-10-01。

> 第一条　为了保护陆生野生动物（以下简称野生动物），维护生物多样性和生态平衡，防范重大公共卫生风险，保障人民群众生命健康安全，推进生态文明建设，根据《中华人民共和国野生动物保护法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》等有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 保护目标 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护目标。保护陆生野生动物并维护生物多样性和生态平衡 -/
def wildlifeProtectionPurpose (protectsTerrestrialWildlife maintainsBiodiversityAndBalance : Bool) : Bool :=
  protectsTerrestrialWildlife && maintainsBiodiversityAndBalance

theorem wildlifeProtectionPurposeRequiresMaintainsBiodiversityAndBalance (protectsTerrestrialWildlife : Bool) : wildlifeProtectionPurpose protectsTerrestrialWildlife false = false := by
  cases protectsTerrestrialWildlife <;> decide

example : wildlifeProtectionPurpose true true = true := by decide
example : wildlifeProtectionPurpose true false = false := by decide
```

</details>

> 第二条　本市行政区域内野生动物的保护和管理，适用本条例。
> 本条例规定保护的野生动物，是指国家、省重点保护的野生动物和有重要生态、科学、社会价值的野生动物。
> 前款规定保护的野生动物以外的野生动物，按照本条例规定管理。
> 本条例规定的野生动物及其制品，是指野生动物的整体（含卵、蛋）、部分及其衍生物。

[第 2 条 · 第一款地域和事项范围 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款地域和事项范围。本市行政区域内野生动物保护和管理适用本条例 -/
def wildlifeRulesScope (withinCity concernsWildlifeProtectionOrManagement : Bool) : Bool :=
  withinCity && concernsWildlifeProtectionOrManagement

theorem wildlifeRulesScopeRequiresConcernsWildlifeProtectionOrManagement (withinCity : Bool) : wildlifeRulesScope withinCity false = false := by
  cases withinCity <;> decide

example : wildlifeRulesScope true true = true := by decide
example : wildlifeRulesScope true false = false := by decide
```

</details>

> 第十三条　禁止在野生动物主要生息、繁衍场所堆积、倾倒污染物，经批准建设的项目，其排放污染物不得超过规定的排放标准。

[第 13 条 · 获批项目排放标准 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获批项目排放标准。主要生息、繁衍场所获批建设项目的排放不得超过标准 -/
def approvedProjectDischarge (isApprovedProjectInCoveredHabitat meetsDischargeLimit : Bool) : Bool :=
  !isApprovedProjectInCoveredHabitat || meetsDischargeLimit

theorem approvedProjectDischargeOnTrigger (meetsDischargeLimit : Bool) : approvedProjectDischarge true meetsDischargeLimit = meetsDischargeLimit := by
  cases meetsDischargeLimit <;> decide

example : approvedProjectDischarge true true = true := by decide
example : approvedProjectDischarge true false = false := by decide
```

</details>

> 第十六条　市、县（市）区野生动物保护主管部门、兽医主管部门，应当按照职责分工对野生动物疫源疫病进行监测，组织开展预测、预报等工作，并按照规定制定野生动物疫情应急预案，报同级人民政府批准。
> 市、县（市）区野生动物保护主管部门、兽医主管部门、卫生健康主管部门，应当按照职责分工负责与人畜共患传染病有关的动物传染病的防治管理工作。

[第 16 条 · 第一款预案审批 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款预案审批。主管部门将规定的野生动物疫情应急预案报同级政府批准 -/
def wildlifePlanApprovalDuty (isCoveredEmergencyPlan submittedToSameLevelGovernment : Bool) : Bool :=
  !isCoveredEmergencyPlan || submittedToSameLevelGovernment

theorem wildlifePlanApprovalDutyOnTrigger (submittedToSameLevelGovernment : Bool) : wildlifePlanApprovalDuty true submittedToSameLevelGovernment = submittedToSameLevelGovernment := by
  cases submittedToSameLevelGovernment <;> decide

example : wildlifePlanApprovalDuty true true = true := by decide
example : wildlifePlanApprovalDuty true false = false := by decide
```

</details>

> 第十八条　禁止使用毒药、爆炸物、电击或者电子诱捕装置以及猎套、猎夹、地枪、排铳等工具进行猎捕；禁止使用夜间照明行猎、歼灭性围猎、捣毁巢穴、火攻、烟熏、网捕等方法进行猎捕，但因科学研究确需网捕、电子诱捕的除外。
> 前款规定以外的禁止使用的猎捕工具和方法，由市、县（市）区人民政府规定并公布。

[第 18 条 · 第二款补充禁止事项程序 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款补充禁止事项程序。补充禁止使用的工具和方法由市、县（市）区政府规定并公布 -/
def additionalHuntingRestrictions (setByCoveredGovernment published : Bool) : Bool :=
  setByCoveredGovernment && published

theorem additionalHuntingRestrictionsRequiresPublished (setByCoveredGovernment : Bool) : additionalHuntingRestrictions setByCoveredGovernment false = false := by
  cases setByCoveredGovernment <;> decide

example : additionalHuntingRestrictions true true = true := by decide
example : additionalHuntingRestrictions true false = false := by decide
```

</details>

> 第二十五条　人工繁育国家重点保护野生动物应当有利于物种保护及其科学研究，不得破坏野外种群资源，并根据野生动物习性确保其具有必要的活动空间和生息繁衍、卫生健康条件，具备与其繁育目的、种类、发展规模相适应的场所、设施、技术，符合有关技术标准和防疫要求，不得虐待野生动物。

[第 25 条 · 国家重点保护动物人工繁育保护要求 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家重点保护动物人工繁育保护要求。繁育应有利于物种保护及其科研并避免破坏野外种群 -/
def breedingConservationRequirements (supportsConservationAndResearch preservesWildPopulations : Bool) : Bool :=
  supportsConservationAndResearch && preservesWildPopulations

theorem breedingConservationRequirementsRequiresPreservesWildPopulations (supportsConservationAndResearch : Bool) : breedingConservationRequirements supportsConservationAndResearch false = false := by
  cases supportsConservationAndResearch <;> decide

example : breedingConservationRequirements true true = true := by decide
example : breedingConservationRequirements true false = false := by decide
```

</details>

> 第二十六条　人工繁育野生动物应当遵守城市建设、环境保护和公共安全等有关规定。

[第 26 条 · 建设和环境规定 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设和环境规定。人工繁育同时遵守城市建设和环境保护相关规定 -/
def breedingConstructionAndEnvironment (followsUrbanConstructionRules followsEnvironmentalRules : Bool) : Bool :=
  followsUrbanConstructionRules && followsEnvironmentalRules

theorem breedingConstructionAndEnvironmentRequiresFollowsEnvironmentalRules (followsUrbanConstructionRules : Bool) : breedingConstructionAndEnvironment followsUrbanConstructionRules false = false := by
  cases followsUrbanConstructionRules <;> decide

example : breedingConstructionAndEnvironment true true = true := by decide
example : breedingConstructionAndEnvironment true false = false := by decide
```

</details>

> 第二十八条　人工繁育野生动物的单位和个人，应当依法获取野生动物，不得擅自人工繁育非法获取的野生动物。

[第 28 条 · 取得来源合法性 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取得来源合法性。人工繁育单位和个人必须依法获取野生动物 -/
def breedingAcquisitionDuty (acquiredForArtificialBreeding lawfullyObtained : Bool) : Bool :=
  !acquiredForArtificialBreeding || lawfullyObtained

theorem breedingAcquisitionDutyOnTrigger (lawfullyObtained : Bool) : breedingAcquisitionDuty true lawfullyObtained = lawfullyObtained := by
  cases lawfullyObtained <;> decide

example : breedingAcquisitionDuty true true = true := by decide
example : breedingAcquisitionDuty true false = false := by decide
```

</details>

> 第二十九条　因科研、药用、展示等特殊情况，需要对野生动物进行非食用性利用的，应当按照国家有关规定实行严格审批和检疫检验。

[第 29 条 · 非食用利用审批 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非食用利用审批。特殊情况确需非食用性利用须按照国家规定实行严格审批 -/
def nonFoodUseApproval (isCoveredSpecialNonFoodUse strictApprovalUnderNationalRules : Bool) : Bool :=
  !isCoveredSpecialNonFoodUse || strictApprovalUnderNationalRules

theorem nonFoodUseApprovalOnTrigger (strictApprovalUnderNationalRules : Bool) : nonFoodUseApproval true strictApprovalUnderNationalRules = strictApprovalUnderNationalRules := by
  cases strictApprovalUnderNationalRules <;> decide

example : nonFoodUseApproval true true = true := by decide
example : nonFoodUseApproval true false = false := by decide
```

</details>

> 第三十二条　野生动物保护主管部门对依法没收的野生动物及其制品，除应当放生的以外，应当按照国家和省的有关规定处理。

[第 32 条 · 没收后非放生处理 · 查看 Lean 形式化](长春市陆生野生动物保护条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 没收后非放生处理。依法没收且不属应当放生的情形按国家和省有关规定处理 -/
def confiscationHandling (lawfullyConfiscatedAndNotForRelease handledUnderNationalAndProvincialRules : Bool) : Bool :=
  !lawfullyConfiscatedAndNotForRelease || handledUnderNationalAndProvincialRules

theorem confiscationHandlingOnTrigger (handledUnderNationalAndProvincialRules : Bool) : confiscationHandling true handledUnderNationalAndProvincialRules = handledUnderNationalAndProvincialRules := by
  cases handledUnderNationalAndProvincialRules <;> decide

example : confiscationHandling true true = true := by decide
example : confiscationHandling true false = false := by decide
```

</details>

### [长春市预算审查监督条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b)

索引公布日 2004-06-17。

> 第二条　长春市人民代表大会常务委员会（以下简称市人大常委会）监督市级总预算的执行；审查和批准市本级预算调整方案；审查和批准市本级决算；撤销长春市人民政府（以下简称市人民政府）和下一级人民代表大会及其常务委员会关于预算、决算的不适当的决定、命令和决议。
> 长春市人民代表大会财政经济委员会（以下简称市人大财经委员会）负责对市本级预算初步方案、预算调整方案、决算草案进行初步审查；承担监督预算执行的具体工作；办理预算审查监督方面的有关事项。

[第 2 条 · 各机构预算审查监督职责 · 查看 Lean 形式化](长春市预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各机构预算审查监督职责。区分市人大常委会的监督与决定权限及市人大财经委员会的初步审查与具体监督职责。 -/
inductive BudgetBody where
  | standingCommittee | financeCommittee

inductive BudgetTask where
  | superviseTotalBudget | approveAdjustment | approveFinalAccounts
  | revokeImproperBudgetDecision | preliminaryBudget | preliminaryAdjustment
  | preliminaryFinalAccounts | concreteSupervision | relatedMatters

def responsible : BudgetBody → BudgetTask → Bool
  | .standingCommittee, .superviseTotalBudget | .standingCommittee, .approveAdjustment
  | .standingCommittee, .approveFinalAccounts | .standingCommittee, .revokeImproperBudgetDecision => true
  | .financeCommittee, .preliminaryBudget | .financeCommittee, .preliminaryAdjustment
  | .financeCommittee, .preliminaryFinalAccounts | .financeCommittee, .concreteSupervision
  | .financeCommittee, .relatedMatters => true
  | _, _ => false

theorem finalAccountsReviewAllocation :
    responsible .standingCommittee .approveFinalAccounts = true ∧
    responsible .financeCommittee .preliminaryFinalAccounts = true := by decide

example : responsible .financeCommittee .concreteSupervision = true := by decide
example : responsible .financeCommittee .approveAdjustment = false := by decide
```

</details>

> 第五条　一切组织和个人，对违反预算法律、法规的行为有权向市人大常委会或者其他有关国家机关进行检举、揭发和控告，任何人不得压制和打击报复。

[第 5 条 · 违法预算行为举报与保护 · 查看 Lean 形式化](长春市预算审查监督条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法预算行为举报与保护。组织、个人可向市人大常委会或其他有关国家机关举报违法预算行为，禁止压制或报复。 -/
inductive Reporter where
  | organization | individual

inductive Recipient where
  | standingCommittee | otherRelevantStateAgency | unrelated

def mayReport (_ : Reporter) (recipient : Recipient) (budgetViolation : Bool) : Bool :=
  match recipient with
  | .standingCommittee | .otherRelevantStateAgency => budgetViolation
  | .unrelated => false

def prohibitedResponse (suppression retaliation : Bool) : Bool :=
  suppression || retaliation

theorem bothReporterTypesMayReport (reporter : Reporter) :
    mayReport reporter .standingCommittee true = true := by cases reporter <;> decide

example : mayReport .organization .otherRelevantStateAgency true = true := by decide
example : mayReport .individual .unrelated true = false := by decide
example : prohibitedResponse false true = true := by decide
example : prohibitedResponse false false = false := by decide
```

</details>

### [长春市预防和制止家庭暴力条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820)

索引公布日 2021-06-03，施行日 2021-06-03。

> 第十一条　公安派出所、司法所、居民委员会、村民委员会、基层妇女联合会，应当依法做好家庭纠纷的调解工作，及时疏导和化解家庭纠纷，预防和减少家庭暴力行为的发生。

[第 11 条 · 全文 · 查看 Lean 形式化](长春市预防和制止家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。基层五类单位依法及时调解疏导家庭纠纷。 -/
def familyDisputeMediation11 (policeStation judicialOffice residentsCommittee villageCommittee womensFederation familyDispute : Bool) : Bool := (policeStation || judicialOffice || residentsCommittee || villageCommittee || womensFederation) && familyDispute
theorem familyDisputeMediation11Positive : familyDisputeMediation11 false true false false false true = true := rfl
example : familyDisputeMediation11 false true false false false true = true := rfl
example : familyDisputeMediation11 false false false false false true = false := rfl
```

</details>

> 第十四条　家庭暴力受害人及其法定代理人、近亲属可以向加害人或者受害人所在单位、居民委员会、村民委员会、工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会投诉、反映或者求助。
> 家庭暴力受害人及其法定代理人、近亲属也可以向公安机关报案或者依法向人民法院起诉。
> 单位、个人发现正在发生的家庭暴力行为，有权及时劝阻，也可以向公安机关报案。

[第 14 条 · 受害人及当事人程序 · 查看 Lean 形式化](长春市预防和制止家庭暴力条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受害人及当事人程序。家庭暴力受害人、法定代理人或近亲属可向列举组织求助、向公安报案或依法起诉。 -/
def victimProtectionChannels14 (victim legalAgent closeRelative helpOrganization policeReport courtClaim : Bool) : Bool := (victim || legalAgent || closeRelative) && (helpOrganization || policeReport || courtClaim)
theorem victimProtectionChannels14Positive : victimProtectionChannels14 false false true false false true = true := rfl
example : victimProtectionChannels14 false false true false false true = true := rfl
example : victimProtectionChannels14 false false false true true true = false := rfl
def witnessMayAct14 (unit individual ongoingViolence dissuade reportPolice : Bool) : Bool :=
  (unit || individual) && ongoingViolence && (dissuade || reportPolice)
example : witnessMayAct14 false true true false true = true := rfl
example : witnessMayAct14 false true false false true = false := rfl
```

</details>

> 第二十三条　加害人经告诫后拒不改正，再次实施家庭暴力且受害人不同意调解的，公安机关应当依法予以处罚。

[第 23 条 · 全文 · 查看 Lean 形式化](长春市预防和制止家庭暴力条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。告诫后拒改再施家庭暴力且受害人不同意调解，公安机关依法处罚。 -/
def policePenalty23 (warned refusesCorrection repeatedViolence victimObjectsToMediation police : Bool) : Bool := warned && refusesCorrection && repeatedViolence && victimObjectsToMediation && police
theorem policePenalty23Positive : policePenalty23 true true true true true = true := rfl
example : policePenalty23 true true true true true = true := rfl
example : policePenalty23 true true true false true = false := rfl
```

</details>

### [长春汽车经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883)

索引公布日 2014-04-22。

> 第四条　汽开区的管辖区域为东起普阳街、长沈铁路，南接公主岭市范家屯镇，西至西新开河，北到景阳大路、支农路、长春西湖。

[第 4 条 · 汽开区管辖区域的四至 · 查看 Lean 形式化](长春汽车经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汽开区管辖区域的四至。按方位列出原文的地理标志 -/
inductive BoundaryDirection where
  | east | south | west | north

def boundaryLandmarks : BoundaryDirection → List String
  | .east => ["普阳街", "长沈铁路"]
  | .south => ["公主岭市范家屯镇"]
  | .west => ["西新开河"]
  | .north => ["景阳大路", "支农路", "长春西湖"]

theorem northBoundaryIncludesWestLake :
    (boundaryLandmarks .north).contains "长春西湖" = true := by decide

example : (boundaryLandmarks .east).contains "长沈铁路" = true := by decide
example : (boundaryLandmarks .west).contains "长春西湖" = false := by decide
```

</details>

### [长春高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1)

索引公布日 2003-08-26。

> 第四十四条　高新区管委会负责高新区内国有土地使用权出让、划拨、登记的前期工作，以及国土资源监督检查和行政处罚工作。

[第 44 条 · 全文 · 查看 Lean 形式化](长春高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。管委会负责辖区国有土地出让划拨登记前期工作及监管行政处罚。 -/
def developmentZoneLandAuthority44 (managementCommittee withinZone allocationPreparation conveyancePreparation registrationPreparation oversight punishment : Bool) : Bool := managementCommittee && withinZone && (allocationPreparation || conveyancePreparation || registrationPreparation || oversight || punishment)
theorem developmentZoneLandAuthority44Positive : developmentZoneLandAuthority44 true true false false false true false = true := rfl
example : developmentZoneLandAuthority44 true true false false false true false = true := rfl
example : developmentZoneLandAuthority44 true false false false false true false = false := rfl
```

</details>

### [长春市知识产权保护与促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059)

索引公布日 2026-08-05。

> 第五十条　本条例自2026年9月1日起施行。

[第 50 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [长春净月潭风景名胜区保护管理条例](原文/长春净月潭风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [4](长春净月潭风景名胜区保护管理条例.lean#L11) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L265) · [第 8 条 · 分句条件义务](条文补录601.lean#L14) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 并列义务](条文补录401.lean#L28) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 23 条 · 规定要求核对](条文补录1401.lean#L13) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 26 条 · 并列公开核对](条文补录2301.lean#L26) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 28 条 · 分项禁止](条文补录301.lean#L14) · [第 29 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 31 条 · 罚款区间](条文补录001.lean#L14) · [第 32 条 · 罚款区间](条文补录001.lean#L27) · [第 33 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L40) · [第 36 条 · 罚款区间](条文补录001.lean#L53) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 38 条 · 何时开始施行](条文补录14203.lean#L14) |
| [长春市人民代表大会专门委员会工作规则](原文/长春市人民代表大会专门委员会工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [4](长春市人民代表大会专门委员会工作规则.lean#L11) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 6 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [7](长春市人民代表大会专门委员会工作规则.lean#L40) · [8](长春市人民代表大会专门委员会工作规则.lean#L50) · [9](长春市人民代表大会专门委员会工作规则.lean#L60) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 制定编制主体](条文补录2201.lean#L25) · [12](长春市人民代表大会专门委员会工作规则.lean#L70) · [13](长春市人民代表大会专门委员会工作规则.lean#L80) · [第 14 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [15](长春市人民代表大会专门委员会工作规则.lean#L90) · [16](长春市人民代表大会专门委员会工作规则.lean#L100) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L27) · [20](长春市人民代表大会专门委员会工作规则.lean#L110) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 22 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 24 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 25 条 · 条件许可行为](条文补录901.lean#L25) · [第 26 条 · 过半数](条文补录101.lean#L27) · [第 27 条 · 义务](行为规范001.lean#L12) · [第 28 条 · 过半数](条文补录101.lean#L41) · [第 29 条 · 条件许可行为](条文补录901.lean#L38) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 31 条 · 义务](行为规范001.lean#L16) · [第 32 条 · 加强工作](条文补录1701.lean#L116) · [第 33 条 · 义务](行为规范001.lean#L20) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 36 条 · 加强工作](条文补录1701.lean#L129) · [第 37 条 · 何时开始施行](条文补录14203.lean#L42) |
| [长春市人民代表大会常务委员会主任会议工作规则](原文/长春市人民代表大会常务委员会主任会议工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](长春市人民代表大会常务委员会主任会议工作规则.lean#L11) · [第 3 条 · 过半数](条文补录101.lean#L54) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 5 条 · 条件许可行为](条文补录901.lean#L51) · [第 6 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 7 条 · 过半数](条文补录101.lean#L68) · [8](长春市人民代表大会常务委员会主任会议工作规则.lean#L28) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 义务](行为规范001.lean#L27) · [第 13 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 15 条 · 事后授权分支核对](条文补录3701.lean#L40) · [第 16 条 · 何时开始施行](条文补录14203.lean#L59) |
| [长春市人民代表大会常务委员会人事任免办法](原文/长春市人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14204.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 4 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 5 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 6 条 · 提请或提名与具体人事事项](条文补录23101.lean#L8) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 9 条 · 提请或提名与具体人事事项](条文补录23101.lean#L27) · [第 10 条 · 提请或提名与具体人事事项](条文补录23101.lean#L46) · [第 11 条 · 提请或提名与具体人事事项](条文补录23101.lean#L65) · [第 12 条 · 提请或提名与具体人事事项](条文补录23101.lean#L84) · [第 13 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 15 条 · 提请或提名与具体人事事项](条文补录23101.lean#L103) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 主体许可行为](条文补录901.lean#L64) · [第 18 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 派员职责核对](条文补录2801.lean#L130) · [第 22 条 · 决定审批主体](条文补录2201.lean#L38) · [23](长春市人民代表大会常务委员会人事任免办法.lean#L11) · [第 24 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 28 条 · 明示办理机关与程序步骤](条文补录29201.lean#L26) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 30 条 · 期限余量](数值规则.lean#L37) · [第 31 条 · 公告发布主体](条文补录2201.lean#L51) · [第 32 条 · 公告发布主体](条文补录2201.lean#L64) · [第 33 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 34 条 · 投票表决方式与适用事项](条文补录23101.lean#L122) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 36 条 · 过半数](条文补录101.lean#L81) · [第 37 条 · 何时开始施行](条文补录14203.lean#L76) |
| [长春市人民代表大会议事规则](原文/长春市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c) | 77 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14204.lean#L29) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 义务](行为规范001.lean#L41) · [第 6 条 · 决定审批主体](条文补录2201.lean#L116) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 8 条 · 比例下限](条文补录101.lean#L108) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 14 条 · 组织构成及任职来源](条文补录23101.lean#L141) · [第 15 条 · 过半数](条文补录101.lean#L121) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [第 17 条 · 报告报送要求](条文补录2401.lean#L63) · [第 18 条 · 会议承办候选逐项核对](条文补录6601.lean#L26) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 21 条 · 条件义务](条文补录401.lean#L93) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 27 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 32 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 33 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [35](长春市人民代表大会议事规则.lean#L11) · [第 36 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 37 条 · 数量上限](条文补录101.lean#L144) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 39 条 · 报告报送要求](条文补录2401.lean#L76) · [第 40 条 · 阶段义务](条文补录501.lean#L41) · [第 41 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [第 42 条 · 报告报送要求](条文补录2401.lean#L89) · [第 43 条 · 层级履行核对](条文补录4701.lean#L148) · [第 44 条 · 报告报送要求](条文补录2401.lean#L102) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 46 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 47 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 48 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 49 条 · 数量下限](条文补录101.lean#L155) · [第 50 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L25) · [52](长春市人民代表大会议事规则.lean#L30) · [第 53 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 54 条 · 提请决定与决定记录](条文补录11601.lean#L30) · [第 55 条 · 登记备案要求](条文补录2401.lean#L115) · [第 56 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 59 条 · 条件许可行为](条文补录901.lean#L116) · [第 60 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 61 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 62 条 · 分句条件义务](条文补录601.lean#L53) · [第 63 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 64 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 65 条 · 主体许可行为](条文补录901.lean#L129) · [第 66 条 · 条件义务](条文补录401.lean#L106) · [第 67 条 · 义务](行为规范001.lean#L45) · [第 68 条 · 代表发言表决范围](条文补录18601.lean#L26) · [第 69 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 70 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 71 条 · 过半数](条文补录101.lean#L167) · [第 72 条 · 过半数](条文补录101.lean#L181) · [第 73 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 74 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 75 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 76 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 77 条 · 何时开始施行](条文补录14203.lean#L107) |
| [长春市企业负担监督管理条例](原文/长春市企业负担监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [3](长春市企业负担监督管理条例.lean#L11) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 条件禁令分支核对](条文补录3701.lean#L166) · [第 7 条 · 条件权利行使](条文补录901.lean#L142) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 12 条 · 数量上限](条文补录101.lean#L195) · [第 13 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 15 条 · 期限余量](数值规则.lean#L50) · [第 16 条 · 如实提供](条文补录1201.lean#L78) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 20 条 · 罚款区间](条文补录001.lean#L187) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 23 条 · 何时开始施行](条文补录14203.lean#L124) |
| [长春市伊通河城区段管理条例](原文/长春市伊通河城区段管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L329) · [第 6 条 · 义务](行为规范001.lean#L333) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 8 条 · 协调关系核对](条文补录2701.lean#L51) · [第 9 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L180) · [第 13 条 · 标准规范核对](条文补录1401.lean#L52) · [第 14 条 · 义务](行为规范001.lean#L337) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 禁止](行为规范001.lean#L341) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 禁止行为](条文补录001.lean#L200) · [第 20 条 · 禁止](行为规范001.lean#L345) · [第 21 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 22 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 23 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 24 条 · 罚款上限](条文补录101.lean#L207) · [第 25 条 · 罚款区间](数值规则.lean#L64) · [26](长春市伊通河城区段管理条例.lean#L11) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 28 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 29 条 · 何时开始施行](条文补录14203.lean#L138) |
| [长春市优化营商环境条例](原文/长春市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L82) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 11 条 · 义务](行为规范001.lean#L52) · [12](长春市优化营商环境条例.lean#L11) · [第 13 条 · 公示公开要求](条文补录2401.lean#L128) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L79) · [21](长春市优化营商环境条例.lean#L27) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 23 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 24 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 25 条 · 机构身份与应办事项记录](条文补录14809.lean#L10) · [第 26 条 · 加强工作](条文补录1701.lean#L155) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 28 条 · 禁止事项正反记录核对](条文补录9701.lean#L172) · [第 29 条 · 阶段义务](条文补录501.lean#L67) · [第 30 条 · 层级履行核对](条文补录4701.lean#L163) · [第 31 条 · 及时办理](条文补录1201.lean#L104) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L140) · [第 33 条 · 办理程度核对](条文补录2501.lean#L52) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 35 条 · 义务](行为规范001.lean#L56) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 37 条 · 义务](行为规范001.lean#L60) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 39 条 · 义务](行为规范001.lean#L64) · [第 40 条 · 义务](行为规范001.lean#L68) · [第 41 条 · 并列五项任务](条文补录1101.lean#L169) · [第 42 条 · 加强工作](条文补录1701.lean#L168) · [第 43 条 · 加强工作](条文补录1701.lean#L181) · [第 44 条 · 并列四项任务](条文补录1101.lean#L182) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 46 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 47 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 48 条 · 分项禁止](条文补录301.lean#L99) · [第 49 条 · 层级履行核对](条文补录4701.lean#L178) · [第 50 条 · 义务](行为规范001.lean#L72) · [第 51 条 · 义务](行为规范001.lean#L76) · [第 52 条 · 义务](行为规范001.lean#L80) · [第 53 条 · 并列两项任务](条文补录1101.lean#L195) · [第 54 条 · 并列三项任务](条文补录1101.lean#L208) · [第 55 条 · 支持职责核对](条文补录2801.lean#L156) · [第 56 条 · 层级履行核对](条文补录4701.lean#L193) · [第 57 条 · 促进职责核对](条文补录2801.lean#L169) · [第 58 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 59 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 60 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 61 条 · 并列五项任务](条文补录1101.lean#L221) · [第 62 条 · 并列四项任务](条文补录1101.lean#L234) · [第 63 条 · 义务](行为规范001.lean#L84) · [第 64 条 · 并列三项任务](条文补录1101.lean#L247) · [第 65 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 66 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 67 条 · 义务](行为规范001.lean#L88) · [第 68 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 69 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 71 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 72 条 · 会同办理](条文补录1201.lean#L117) · [第 73 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 74 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 75 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 76 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 77 条 · 加强工作](条文补录1701.lean#L194) · [第 78 条 · 及时办理](条文补录1201.lean#L130) · [第 79 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 80 条 · 条件许可行为](条文补录901.lean#L155) · [第 81 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 82 条 · 处分对象及认定核对](条文补录14805.lean#L11) · [第 83 条 · 何时开始施行](条文补录14203.lean#L152) |
| [长春市住房公积金管理条例](原文/长春市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L118) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [4](长春市住房公积金管理条例.lean#L11) · [第 5 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L352) · [第 7 条 · 比例下限](条文补录101.lean#L221) · [第 8 条 · 分项义务](条文补录301.lean#L134) · [第 9 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 11 条 · 主体权利行使](条文补录901.lean#L168) · [第 12 条 · 义务](行为规范001.lean#L356) · [第 13 条 · 日数余量](条文补录001.lean#L219) · [第 14 条 · 日数余量](条文补录001.lean#L232) · [第 15 条 · 日数余量](条文补录001.lean#L246) · [第 16 条 · 期限余量](数值规则.lean#L77) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 日数余量](条文补录001.lean#L259) · [第 19 条 · 可选办理方式](条文补录3101.lean#L180) · [第 20 条 · 任一情形](条文补录001.lean#L274) · [第 21 条 · 日数余量](条文补录001.lean#L290) · [22](长春市住房公积金管理条例.lean#L30) · [第 23 条 · 义务](行为规范001.lean#L360) · [第 24 条 · 列举情形之一](条文补录301.lean#L159) · [第 25 条 · 日数余量](条文补录001.lean#L305) · [第 26 条 · 全部条件](条文补录001.lean#L319) · [第 27 条 · 数量上限](条文补录101.lean#L242) · [第 28 条 · 日数余量](条文补录001.lean#L339) · [第 29 条 · 条件禁止](条文补录401.lean#L158) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L158) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L176) · [第 33 条 · 义务](行为规范001.lean#L364) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 35 条 · 两项禁止](条文补录601.lean#L92) · [第 36 条 · 条件义务](条文补录401.lean#L171) · [第 37 条 · 并列行为核对](条文补录2301.lean#L40) · [第 38 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L12) · [第 39 条 · 罚款区间](条文补录001.lean#L353) · [第 40 条 · 条件许可行为](条文补录901.lean#L181) · [第 41 条 · 刑事责任分支](条文补录14817.lean#L13) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 43 条 · 罚款区间](条文补录001.lean#L366) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 45 条 · 何时开始施行](条文补录001.lean#L379) |
| [长春市供水条例](原文/长春市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L183) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 7 条 · 并列两项任务](条文补录1101.lean#L260) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 9 条 · 鼓励事项](条文补录1501.lean#L124) · [第 10 条 · 统筹协调职责核对](条文补录2801.lean#L208) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 14 条 · 条件义务](条文补录401.lean#L184) · [第 15 条 · 规定要求核对](条文补录1401.lean#L78) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 18 条 · 制定编制主体](条文补录2201.lean#L129) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 20 条 · 分项禁止](条文补录301.lean#L199) · [第 21 条 · 禁止](行为规范001.lean#L371) · [第 22 条 · 阶段义务](条文补录501.lean#L80) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 24 条 · 普遍禁止](条文补录701.lean#L40) · [第 25 条 · 义务限定核对·时机与频次](条文补录10001.lean#L75) · [第 26 条 · 决定审批主体](条文补录2201.lean#L142) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L156) · [29](长春市供水条例.lean#L11) · [第 30 条 · 数量下限](条文补录101.lean#L253) · [第 31 条 · 会同办理](条文补录1201.lean#L156) · [第 32 条 · 义务](行为规范001.lean#L375) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 34 条 · 义务](行为规范001.lean#L379) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L383) · [第 37 条 · 义务](行为规范001.lean#L387) · [第 38 条 · 条件许可行为](条文补录901.lean#L194) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L194) · [第 40 条 · 期限余量](数值规则.lean#L90) · [第 41 条 · 条件义务](条文补录401.lean#L197) · [第 42 条 · 擅自行为限制](条文补录1301.lean#L169) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 44 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 45 条 · 条件许可行为](条文补录901.lean#L207) · [第 46 条 · 条件义务](条文补录401.lean#L210) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 48 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 50 条 · 并列两项任务](条文补录1101.lean#L273) · [第 51 条 · 直接负责事项](条文补录801.lean#L116) · [第 52 条 · 义务](行为规范001.lean#L391) · [第 53 条 · 义务](行为规范001.lean#L395) · [第 54 条 · 决定审批主体](条文补录2201.lean#L155) · [第 55 条 · 罚款区间](条文补录001.lean#L392) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 57 条 · 任一情形](条文补录001.lean#L408) · [第 58 条 · 罚款区间](条文补录001.lean#L426) · [第 59 条 · 任一情形](条文补录001.lean#L439) · [第 60 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 64 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 65 条 · 本法规术语与完整定义的双向比对](条文补录14808.lean#L12) · [第 66 条 · 何时开始施行](条文补录14203.lean#L166) |
| [长春市保护老年人合法权益条例](原文/长春市保护老年人合法权益条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 受保护事项及适用前提](条文补录23201.lean#L8) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L248) · [5](长春市保护老年人合法权益条例.lean#L75) · [第 6 条 · 义务](行为规范001.lean#L95) · [第 7 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 10 条 · 分项义务](条文补录301.lean#L240) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [12](长春市保护老年人合法权益条例.lean#L11) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 16 条 · 办理管理主体](条文补录2201.lean#L168) · [第 17 条 · 受保护事项及适用前提](条文补录23201.lean#L29) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 22 条 · 义务](行为规范001.lean#L99) · [第 23 条 · 办理程度核对](条文补录2501.lean#L91) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [27](长春市保护老年人合法权益条例.lean#L43) · [第 28 条 · 何时开始施行](条文补录14203.lean#L180) |
| [长春市公共交通治安管理条例](原文/长春市公共交通治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a) | 38 | [1](长春市公共交通治安管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L297) · [3](长春市公共交通治安管理条例.lean#L27) · [4](长春市公共交通治安管理条例.lean#L43) · [5](长春市公共交通治安管理条例.lean#L59) · [第 6 条 · 义务](行为规范001.lean#L433) · [7](长春市公共交通治安管理条例.lean#L76) · [第 8 条 · 义务](行为规范001.lean#L437) · [第 9 条 · 义务](行为规范001.lean#L441) · [第 10 条 · 义务](行为规范001.lean#L445) · [11](长春市公共交通治安管理条例.lean#L93) · [第 12 条 · 规定要求核对](条文补录1401.lean#L104) · [第 13 条 · 义务](行为规范001.lean#L449) · [第 14 条 · 义务](行为规范001.lean#L453) · [第 15 条 · 义务](行为规范001.lean#L457) · [第 16 条 · 义务](行为规范001.lean#L461) · [第 17 条 · 义务](行为规范001.lean#L465) · [18](长春市公共交通治安管理条例.lean#L109) · [19](长春市公共交通治安管理条例.lean#L297) · [20](长春市公共交通治安管理条例.lean#L125) · [21](长春市公共交通治安管理条例.lean#L142) · [第 22 条 · 条件义务](条文补录401.lean#L249) · [23](长春市公共交通治安管理条例.lean#L158) · [第 24 条 · 分项义务](条文补录301.lean#L316) · [25](长春市公共交通治安管理条例.lean#L174) · [第 26 条 · 分项义务](条文补录301.lean#L336) · [第 27 条 · 鼓励事项](条文补录1501.lean#L194) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L157) · [29](长春市公共交通治安管理条例.lean#L190) · [30](长春市公共交通治安管理条例.lean#L206) · [31](长春市公共交通治安管理条例.lean#L222) · [32](长春市公共交通治安管理条例.lean#L238) · [第 33 条 · 条件义务](条文补录401.lean#L262) · [第 34 条 · 义务](行为规范001.lean#L469) · [第 35 条 · 罚款区间](数值规则.lean#L117) · [36](长春市公共交通治安管理条例.lean#L255) · [37](长春市公共交通治安管理条例.lean#L271) · [第 38 条 · 何时开始施行](条文补录001.lean#L485) |
| [长春市公园条例](原文/长春市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 公告发布主体](条文补录2201.lean#L194) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 鼓励事项](条文补录1501.lean#L208) · [第 7 条 · 层级履行核对](条文补录4701.lean#L298) · [第 8 条 · 义务](行为规范001.lean#L476) · [第 9 条 · 鼓励事项](条文补录1501.lean#L222) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 分项义务](条文补录301.lean#L361) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 14 条 · 并列行为核对](条文补录2301.lean#L110) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 义务](行为规范001.lean#L480) · [第 17 条 · 并列行为核对](条文补录2301.lean#L124) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 19 条 · 条件义务](条文补录401.lean#L275) · [第 20 条 · 规划方案核对](条文补录1401.lean#L130) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 分项义务](条文补录301.lean#L381) · [第 24 条 · 分项义务](条文补录301.lean#L401) · [第 25 条 · 分项义务](条文补录301.lean#L428) · [第 26 条 · 义务](行为规范001.lean#L484) · [第 27 条 · 义务](行为规范001.lean#L488) · [第 28 条 · 义务](行为规范001.lean#L492) · [第 29 条 · 可选行为记录](条文补录9901.lean#L69) · [第 30 条 · 禁止行为](条文补录001.lean#L498) · [第 31 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L96) · [32](长春市公园条例.lean#L15) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 34 条 · 义务](行为规范001.lean#L496) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L302) · [第 36 条 · 条件义务](条文补录401.lean#L301) · [第 37 条 · 鼓励事项](条文补录1501.lean#L236) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 39 条 · 罚款上限](条文补录101.lean#L277) · [第 40 条 · 罚款上限](条文补录101.lean#L288) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 44 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 45 条 · 何时开始施行](条文补录14203.lean#L211) |
| [长春市农业技术推广条例](原文/长春市农业技术推广条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 4 条 · 清单义务适用](条文补录2001.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L121) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [8](长春市农业技术推广条例.lean#L43) · [第 9 条 · 领导关系与事项归属](条文补录23201.lean#L50) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 11 条 · 比例下限](条文补录101.lean#L342) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 16 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 19 条 · 义务](行为规范001.lean#L125) · [第 20 条 · 义务](行为规范001.lean#L129) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L320) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 23 条 · 普遍禁止](条文补录701.lean#L92) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 29 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 30 条 · 办理管理主体](条文补录2201.lean#L207) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 32 条 · 赔偿和致损归属核对](条文补录13701.lean#L47) · [第 33 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [34](长春市农业技术推广条例.lean#L11) · [35](长春市农业技术推广条例.lean#L63) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 37 条 · 何时开始施行](条文补录14203.lean#L225) |
| [长春市农业机械管理条例](原文/长春市农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14205.lean#L12) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 5 条 · 层级履行核对](条文补录4701.lean#L328) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [8](长春市农业机械管理条例.lean#L47) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 全部条件](条文补录001.lean#L680) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L131) · [第 13 条 · 规定要求核对](条文补录1401.lean#L143) · [第 14 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L117) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 17 条 · 全部条件](条文补录001.lean#L696) · [第 18 条 · 并列行为核对](条文补录2301.lean#L152) · [第 19 条 · 义务](行为规范001.lean#L573) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 21 条 · 完整引文语境下的行使权利](条文补录17801.lean#L65) · [第 22 条 · 必经手续要求](条文补录3501.lean#L27) · [第 23 条 · 标准规范核对](条文补录1401.lean#L156) · [第 24 条 · 制定编制主体](条文补录2201.lean#L220) · [第 25 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 27 条 · 并列三项任务](条文补录1101.lean#L429) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 29 条 · 同句分段核对义务与禁止](条文补录14206.lean#L12) · [第 30 条 · 义务限定核对·行为方式](条文补录10001.lean#L138) · [第 31 条 · 直接负责事项](条文补录801.lean#L176) · [第 32 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 34 条 · 日数余量](条文补录001.lean#L713) · [35](长春市农业机械管理条例.lean#L11) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 37 条 · 阶段义务](条文补录501.lean#L119) · [第 38 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 39 条 · 标准规范核对](条文补录1401.lean#L169) · [第 40 条 · 倍数罚款](条文补录101.lean#L356) · [第 41 条 · 罚款区间](数值规则.lean#L157) · [第 42 条 · 罚款区间](条文补录001.lean#L727) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 44 条 · 罚款区间](条文补录001.lean#L740) · [第 45 条 · 罚款区间](条文补录001.lean#L754) · [第 46 条 · 列举情形之一](条文补录301.lean#L509) · [第 47 条 · 任一情形](条文补录001.lean#L767) · [第 48 条 · 任一情形](条文补录001.lean#L782) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 52 条 · 分句条件义务](条文补录601.lean#L209) · [第 53 条 · 日数余量](条文补录001.lean#L798) · [第 54 条 · 何时开始施行](条文补录18101.lean#L14) |
| [长春市农村供水条例](原文/长春市农村供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 5 条 · 义务](行为规范001.lean#L580) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 并列三项任务](条文补录1101.lean#L442) · [第 8 条 · 层级履行核对](条文补录4701.lean#L343) · [第 9 条 · 义务](行为规范001.lean#L584) · [第 10 条 · 规划方案核对](条文补录1401.lean#L182) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 12 条 · 规定要求核对](条文补录1401.lean#L195) · [13](长春市农村供水条例.lean#L11) · [第 14 条 · 办理程度核对](条文补录2501.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L588) · [第 16 条 · 义务](行为规范001.lean#L592) · [第 17 条 · 可选行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 制定文件](条文补录1601.lean#L376) · [第 19 条 · 决定审批主体](条文补录2201.lean#L233) · [第 20 条 · 签署事项核对](条文补录3001.lean#L90) · [第 21 条 · 义务](行为规范001.lean#L596) · [第 22 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 23 条 · 提前量](条文补录101.lean#L370) · [第 24 条 · 分项义务](条文补录301.lean#L531) · [第 25 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L30) · [第 26 条 · 义务](行为规范001.lean#L600) · [第 27 条 · 义务](行为规范001.lean#L604) · [第 28 条 · 义务](行为规范001.lean#L608) · [第 29 条 · 法律法规转致](条文补录1001.lean#L247) · [第 30 条 · 罚款区间](数值规则.lean#L170) · [第 31 条 · 任一情形](条文补录001.lean#L812) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 34 条 · 何时开始施行](条文补录001.lean#L829) |
| [长春市制定地方性法规的规定](原文/长春市制定地方性法规的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L338) · [第 6 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [9](长春市制定地方性法规的规定.lean#L11) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 13 条 · 前件和对应事项之事前办理](条文补录19501.lean#L152) · [第 14 条 · 派员职责核对](条文补录2801.lean#L338) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 18 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 20 条 · 过半数](条文补录101.lean#L399) · [第 21 条 · 日数余量](条文补录001.lean#L899) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 24 条 · 条件义务](条文补录401.lean#L457) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 27 条 · 条件许可行为](条文补录901.lean#L285) · [第 28 条 · 派员职责核对](条文补录2801.lean#L351) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 30 条 · 条件义务](条文补录401.lean#L470) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 32 条 · 阶段义务](条文补录501.lean#L132) · [第 33 条 · 听取职责核对](条文补录2801.lean#L364) · [第 34 条 · 可选行为记录](条文补录9901.lean#L88) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [37](长春市制定地方性法规的规定.lean#L33) · [第 38 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 39 条 · 过半数](条文补录101.lean#L412) · [第 40 条 · 期限余量](数值规则.lean#L200) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 42 条 · 择一事由和适用性核对](条文补录7901.lean#L30) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 44 条 · 决定审批主体](条文补录2201.lean#L246) · [第 45 条 · 所据情况和办理记录](条文补录10901.lean#L80) · [第 46 条 · 过半数](条文补录101.lean#L425) · [第 47 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 48 条 · 并列行为核对](条文补录2301.lean#L180) · [第 49 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 51 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 52 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 53 条 · 及时办理](条文补录1201.lean#L273) · [第 54 条 · 条件义务](条文补录401.lean#L483) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 56 条 · 何时开始施行](条文补录14203.lean#L256) |
| [长春市动物诊疗机构管理条例](原文/长春市动物诊疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550) | 36 | [1](长春市动物诊疗机构管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L610) · [3](长春市动物诊疗机构管理条例.lean#L27) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 6 条 · 并列行为核对](条文补录2301.lean#L194) · [第 7 条 · 全部条件](条文补录001.lean#L912) · [第 8 条 · 条件义务](条文补录401.lean#L496) · [第 9 条 · 工作日数余量](条文补录001.lean#L932) · [第 10 条 · 条件义务](条文补录401.lean#L509) · [第 11 条 · 义务](行为规范001.lean#L646) · [第 12 条 · 登记备案要求](条文补录2401.lean#L167) · [第 13 条 · 义务](行为规范001.lean#L650) · [第 14 条 · 数量下限](条文补录101.lean#L439) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 16 条 · 义务](行为规范001.lean#L654) · [第 17 条 · 义务与禁止](条文补录601.lean#L222) · [18](长春市动物诊疗机构管理条例.lean#L47) · [第 19 条 · 义务](行为规范001.lean#L658) · [第 20 条 · 条件义务](条文补录401.lean#L522) · [第 21 条 · 义务](行为规范001.lean#L662) · [22](长春市动物诊疗机构管理条例.lean#L64) · [第 23 条 · 义务](行为规范001.lean#L666) · [24](长春市动物诊疗机构管理条例.lean#L80) · [25](长春市动物诊疗机构管理条例.lean#L100) · [第 26 条 · 义务](行为规范001.lean#L670) · [27](长春市动物诊疗机构管理条例.lean#L116) · [第 28 条 · 罚款区间](条文补录001.lean#L945) · [第 29 条 · 罚款区间](条文补录001.lean#L958) · [30](长春市动物诊疗机构管理条例.lean#L132) · [第 31 条 · 罚款上限](条文补录101.lean#L450) · [第 32 条 · 罚款区间](数值规则.lean#L213) · [第 33 条 · 罚款区间](条文补录001.lean#L973) · [第 34 条 · 罚款区间](条文补录001.lean#L986) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 36 条 · 何时开始施行](条文补录14203.lean#L273) |
| [长春市危险废物污染环境防治条例](原文/长春市危险废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078) | 24 | [1](长春市危险废物污染环境防治条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L626) · [第 3 条 · 普遍义务](条文补录701.lean#L105) · [4](长春市危险废物污染环境防治条例.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 义务](行为规范001.lean#L677) · [第 7 条 · 鼓励事项](条文补录1501.lean#L376) · [8](长春市危险废物污染环境防治条例.lean#L44) · [第 9 条 · 义务](行为规范001.lean#L681) · [10](长春市危险废物污染环境防治条例.lean#L61) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L312) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 13 条 · 分句条件义务](条文补录601.lean#L235) · [第 14 条 · 及时办理](条文补录1201.lean#L299) · [第 15 条 · 工作日数余量](条文补录001.lean#L999) · [16](长春市危险废物污染环境防治条例.lean#L78) · [第 17 条 · 标准规范核对](条文补录1401.lean#L234) · [第 18 条 · 义务](行为规范001.lean#L685) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L415) · [20](长春市危险废物污染环境防治条例.lean#L95) · [第 21 条 · 义务](行为规范001.lean#L689) · [22](长春市危险废物污染环境防治条例.lean#L111) · [第 23 条 · 罚款区间](数值规则.lean#L226) · [第 24 条 · 何时开始施行](条文补录001.lean#L1014) |
| [长春市国有土地上房屋征收与补偿条例](原文/长春市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 分项义务](条文补录301.lean#L693) · [第 6 条 · 分项义务](条文补录301.lean#L714) · [第 7 条 · 分项义务](条文补录301.lean#L734) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 10 条 · 主体许可行为](条文补录901.lean#L298) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L374) · [第 12 条 · 分句条件义务](条文补录601.lean#L274) · [第 13 条 · 组织活动](条文补录1701.lean#L324) · [第 14 条 · 数量上限](条文补录101.lean#L465) · [第 15 条 · 阶段义务](条文补录501.lean#L145) · [第 16 条 · 数量下限](条文补录101.lean#L478) · [第 17 条 · 条件禁止](条文补录401.lean#L574) · [第 18 条 · 日数余量](条文补录001.lean#L1040) · [19](长春市国有土地上房屋征收与补偿条例.lean#L11) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L392) · [第 21 条 · 阶段义务](条文补录501.lean#L158) · [第 22 条 · 禁止](行为规范001.lean#L734) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 24 条 · 期限余量](数值规则.lean#L266) · [第 25 条 · 条件义务](条文补录401.lean#L587) · [第 26 条 · 义务](行为规范001.lean#L738) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 28 条 · 机构身份与应办事项记录](条文补录14809.lean#L28) · [第 29 条 · 制定文件](条文补录1601.lean#L454) · [第 30 条 · 条件义务](条文补录401.lean#L600) · [第 31 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 32 条 · 义务](行为规范001.lean#L742) · [第 33 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 34 条 · 普遍禁止](条文补录701.lean#L144) · [第 35 条 · 附件内容核对](条文补录3001.lean#L116) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 39 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 40 条 · 何时开始施行](条文补录001.lean#L1066) |
| [长春市地名管理条例](原文/长春市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L758) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 4 条 · 职责分工事项](条文补录801.lean#L296) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 分项义务](条文补录301.lean#L774) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [8](长春市地名管理条例.lean#L11) · [9](长春市地名管理条例.lean#L25) · [第 10 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 11 条 · 阶段义务](条文补录501.lean#L171) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 13 条 · 公示公开要求](条文补录2401.lean#L180) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 15 条 · 普遍禁止](条文补录701.lean#L157) · [16](长春市地名管理条例.lean#L35) · [第 17 条 · 清单义务适用](条文补录2001.lean#L83) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [19](长春市地名管理条例.lean#L55) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 21 条 · 标准规范核对](条文补录1401.lean#L299) · [第 22 条 · 分项禁止](条文补录301.lean#L792) · [第 23 条 · 任一情形](条文补录001.lean#L1079) · [第 24 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 26 条 · 规定要求核对](条文补录1401.lean#L312) · [第 27 条 · 清单义务适用](条文补录2001.lean#L97) · [第 28 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 29 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L45) · [第 30 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 31 条 · 义务](行为规范001.lean#L749) · [第 32 条 · 何时开始施行](条文补录14203.lean#L315) |
| [长春市地震安全性评价管理条例](原文/长春市地震安全性评价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7) | 17 | [1](长春市地震安全性评价管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L812) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 并列行为核对](条文补录2301.lean#L222) · [第 6 条 · 全部条件](条文补录001.lean#L1097) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 8 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L756) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 11 条 · 并列义务](条文补录401.lean#L613) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 14 条 · 任一情形](条文补录001.lean#L1112) · [第 15 条 · 罚款区间](数值规则.lean#L281) · [第 16 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 17 条 · 何时开始施行](条文补录14203.lean#L329) |
| [长春市城乡社区治理促进条例](原文/长春市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 清单义务适用](条文补录2001.lean#L111) · [第 5 条 · 加强工作](条文补录1701.lean#L337) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 村居委员会职责](条文补录701.lean#L170) · [第 8 条 · 鼓励事项](条文补录1501.lean#L418) · [9](长春市城乡社区治理促进条例.lean#L11) · [第 10 条 · 层级履行核对](条文补录4701.lean#L373) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L403) · [第 12 条 · 义务](行为规范001.lean#L763) · [第 13 条 · 阶段义务](条文补录501.lean#L184) · [第 14 条 · 鼓励事项](条文补录1501.lean#L432) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 16 条 · 并列两项任务](条文补录1101.lean#L481) · [第 17 条 · 义务和选项分句分别核对](条文补录10301.lean#L76) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 19 条 · 并列两项任务](条文补录1101.lean#L494) · [第 20 条 · 并列三项任务](条文补录1101.lean#L507) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L480) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 24 条 · 并列两项任务](条文补录1101.lean#L520) · [第 25 条 · 村居委员会职责](条文补录701.lean#L183) · [第 26 条 · 并列四项任务](条文补录1101.lean#L533) · [第 27 条 · 村居委员会职责](条文补录701.lean#L196) · [第 28 条 · 层级履行核对](条文补录4701.lean#L388) · [第 29 条 · 指导职责核对](条文补录2801.lean#L416) · [第 30 条 · 加强工作](条文补录1701.lean#L350) · [第 31 条 · 并列三项任务](条文补录1101.lean#L546) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L429) · [33](长春市城乡社区治理促进条例.lean#L21) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 35 条 · 清单职责适用](条文补录2001.lean#L125) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 37 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [38](长春市城乡社区治理促进条例.lean#L33) · [39](长春市城乡社区治理促进条例.lean#L44) · [第 40 条 · 义务](行为规范001.lean#L767) · [第 41 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 44 条 · 义务](行为规范001.lean#L771) · [第 45 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 46 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L30) · [第 47 条 · 会议承办候选逐项核对](条文补录6601.lean#L58) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 49 条 · 何时开始施行](条文补录001.lean#L1127) |
| [长春市城乡规划条例](原文/长春市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L828) · [第 3 条 · 职责分工事项](条文补录801.lean#L341) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 5 条 · 制定文件](条文补录1601.lean#L532) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 7 条 · 普遍义务](条文补录701.lean#L209) · [第 8 条 · 期限余量](数值规则.lean#L294) · [第 9 条 · 主体权利行使](条文补录901.lean#L311) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 11 条 · 并列两项任务](条文补录1101.lean#L559) · [第 12 条 · 制定编制主体](条文补录2201.lean#L272) · [第 13 条 · 组织实施主体](条文补录2201.lean#L285) · [第 14 条 · 法律法规转致](条文补录1001.lean#L312) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L236) · [第 16 条 · 阶段义务](条文补录501.lean#L197) · [第 17 条 · 组织实施主体](条文补录2201.lean#L298) · [第 18 条 · 规划方案核对](条文补录1401.lean#L325) · [第 19 条 · 义务](行为规范001.lean#L778) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 21 条 · 直接负责事项](条文补录801.lean#L356) · [第 22 条 · 数量下限](条文补录101.lean#L498) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 24 条 · 列举情形之一](条文补录301.lean#L846) · [第 25 条 · 列举情形之一](条文补录301.lean#L868) · [第 26 条 · 数量下限](条文补录101.lean#L510) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 28 条 · 日数余量](条文补录001.lean#L1140) · [29](长春市城乡规划条例.lean#L11) · [第 30 条 · 日数余量](条文补录001.lean#L1154) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 32 条 · 条件义务](条文补录401.lean#L626) · [第 33 条 · 日数余量](条文补录001.lean#L1168) · [34](长春市城乡规划条例.lean#L22) · [第 35 条 · 阶段义务](条文补录501.lean#L210) · [第 36 条 · 分句条件义务](条文补录601.lean#L313) · [第 37 条 · 条件禁止](条文补录401.lean#L639) · [第 38 条 · 禁止](行为规范001.lean#L782) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 40 条 · 日数余量](条文补录001.lean#L1183) · [41](长春市城乡规划条例.lean#L33) · [第 42 条 · 数量下限](条文补录101.lean#L527) · [第 43 条 · 日数余量](条文补录001.lean#L1199) · [第 44 条 · 标准规范核对](条文补录1401.lean#L338) · [第 45 条 · 标准规范核对](条文补录1401.lean#L351) · [第 46 条 · 条件义务](条文补录401.lean#L652) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L410) · [第 49 条 · 条件义务](条文补录401.lean#L665) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 52 条 · 日数余量](条文补录001.lean#L1213) · [第 53 条 · 数量下限](条文补录101.lean#L538) · [第 54 条 · 义务限定核对·依据或标准](条文补录10001.lean#L201) · [第 55 条 · 阶段义务](条文补录501.lean#L223) · [第 56 条 · 日数余量](条文补录001.lean#L1229) · [第 57 条 · 日数余量](条文补录001.lean#L1243) · [第 58 条 · 义务](行为规范001.lean#L786) · [第 59 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 60 条 · 向字限定与同案行为核对](条文补录8101.lean#L86) · [第 61 条 · 日数余量](条文补录001.lean#L1258) · [第 62 条 · 日数余量](条文补录001.lean#L1275) · [63](长春市城乡规划条例.lean#L44) · [第 64 条 · 日数余量](条文补录001.lean#L1290) · [第 65 条 · 加强工作](条文补录1701.lean#L363) · [第 66 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 67 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 68 条 · 义务与禁止](条文补录601.lean#L326) · [第 69 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L119) · [第 70 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 71 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 72 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 73 条 · 倍数罚款](条文补录101.lean#L551) · [第 74 条 · 罚款区间](条文补录001.lean#L1306) · [第 75 条 · 罚款区间](条文补录001.lean#L1319) · [第 76 条 · 罚款区间](条文补录001.lean#L1332) · [第 77 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 78 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 79 条 · 责令事项核对](条文补录2601.lean#L40) · [第 80 条 · 任一情形](条文补录001.lean#L1345) · [第 81 条 · 数量下限](条文补录101.lean#L571) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 83 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 84 条 · 何时开始施行](条文补录14203.lean#L343) |
| [长春市城市建设档案管理条例](原文/长春市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L1073) · [第 3 条 · 并列原则核对](条文补录1401.lean#L403) · [第 4 条 · 职责分工事项](条文补录801.lean#L431) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 6 条 · 加强工作](条文补录1701.lean#L376) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 10 条 · 分项义务](条文补录301.lean#L1090) · [第 11 条 · 规定要求核对](条文补录1401.lean#L416) · [第 12 条 · 日数余量](条文补录001.lean#L1701) · [第 13 条 · 义务限定核对·接收方](条文补录10001.lean#L222) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 15 条 · 及时办理](条文补录1201.lean#L377) · [第 16 条 · 工作日数余量](条文补录001.lean#L1716) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [19](长春市城市建设档案管理条例.lean#L11) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 22 条 · 义务](行为规范001.lean#L862) · [第 23 条 · 义务](行为规范001.lean#L866) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 25 条 · 分项义务](条文补录301.lean#L1110) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L597) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L299) · [第 28 条 · 义务](行为规范001.lean#L870) · [第 29 条 · 可选办理方式](条文补录3101.lean#L250) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 31 条 · 罚款区间](条文补录001.lean#L1729) · [第 32 条 · 罚款区间](数值规则.lean#L353) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 36 条 · 何时开始施行](条文补录001.lean#L1747) |
| [长春市城市管理条例](原文/长春市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 6 条 · 加强工作](条文补录1701.lean#L389) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 8 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L926) · [第 13 条 · 办理程度核对](条文补录2501.lean#L182) · [第 14 条 · 清单义务适用](条文补录2001.lean#L195) · [第 15 条 · 清单义务适用](条文补录2001.lean#L209) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 18 条 · 分项义务](条文补录301.lean#L1289) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 20 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [22](长春市城市管理条例.lean#L11) · [第 23 条 · 清单义务适用](条文补录2001.lean#L223) · [第 24 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L250) · [第 25 条 · 清单义务适用](条文补录2001.lean#L237) · [第 26 条 · 清单义务适用](条文补录2001.lean#L251) · [27](长春市城市管理条例.lean#L36) · [第 28 条 · 逐项要求的履行记录](条文补录12801.lean#L46) · [第 29 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 30 条 · 清单义务适用](条文补录2001.lean#L265) · [第 31 条 · 逐项履行和适用性核对](条文补录7901.lean#L64) · [第 32 条 · 及时办理](条文补录1201.lean#L403) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 34 条 · 清单义务适用](条文补录2001.lean#L279) · [第 35 条 · 分句条件义务](条文补录601.lean#L547) · [第 36 条 · 制定编制主体](条文补录2201.lean#L350) · [第 37 条 · 并列两项任务](条文补录1101.lean#L598) · [第 38 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 39 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 40 条 · 义务](行为规范001.lean#L930) · [第 41 条 · 并列三项任务](条文补录1101.lean#L611) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 44 条 · 义务](行为规范001.lean#L934) · [第 45 条 · 义务](行为规范001.lean#L938) · [第 46 条 · 义务](行为规范001.lean#L942) · [第 47 条 · 条件许可行为](条文补录901.lean#L337) · [第 48 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 50 条 · 任一情形](条文补录001.lean#L2058) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 53 条 · 可选参照与事项核对](条文补录8501.lean#L151) · [第 54 条 · 何时开始施行](条文补录001.lean#L2076) |
| [长春市城市绿化条例](原文/长春市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 6 条 · 加强工作](条文补录1701.lean#L402) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 9 条 · 义务](行为规范001.lean#L949) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 11 条 · 义务](行为规范001.lean#L953) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 13 条 · 登记备案要求](条文补录2401.lean#L193) · [第 14 条 · 数量下限](条文补录101.lean#L692) · [第 15 条 · 条件义务](条文补录401.lean#L821) · [第 16 条 · 办理管理主体](条文补录2201.lean#L363) · [第 17 条 · 阶段义务](条文补录501.lean#L314) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 19 条 · 同句分段核对义务与禁止](条文补录13001.lean#L48) · [第 20 条 · 加强工作](条文补录1701.lean#L415) · [第 21 条 · 办理管理主体](条文补录2201.lean#L376) · [第 22 条 · 义务](行为规范001.lean#L957) · [第 23 条 · 义务](行为规范001.lean#L961) · [第 24 条 · 向特定机关报告或申请](条文补录29201.lean#L44) · [第 25 条 · 分句条件义务](条文补录601.lean#L573) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L335) · [第 27 条 · 条件义务](条文补录401.lean#L834) · [第 28 条 · 禁止行为](条文补录001.lean#L2089) · [第 29 条 · 义务](行为规范001.lean#L965) · [第 30 条 · 普遍禁止](条文补录701.lean#L222) · [第 31 条 · 禁止](行为规范001.lean#L969) · [第 32 条 · 禁止](行为规范001.lean#L973) · [第 33 条 · 列举情形之一](条文补录301.lean#L1309) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [35](长春市城市绿化条例.lean#L11) · [第 36 条 · 禁止行为与对象同案核对](条文补录7601.lean#L380) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 38 条 · 罚款上限](条文补录101.lean#L714) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 40 条 · 罚款区间](条文补录001.lean#L2111) · [第 41 条 · 罚款区间](条文补录001.lean#L2125) · [第 42 条 · 责令事项核对](条文补录2601.lean#L82) · [第 43 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 44 条 · 罚款上限](条文补录101.lean#L725) · [第 45 条 · 罚款区间](数值规则.lean#L412) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L390) · [47](长春市城市绿化条例.lean#L21) · [第 48 条 · 同版术语与属类核对](条文补录15004.lean#L12) · [第 49 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 51 条 · 可选参照与事项核对](条文补录8501.lean#L179) · [第 52 条 · 何时开始施行](条文补录14203.lean#L416) |
| [长春市城市节约用水管理条例](原文/长春市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 3 条 · 义务](行为规范001.lean#L980) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L984) · [第 7 条 · 职责分工事项](条文补录801.lean#L521) · [第 8 条 · 义务](行为规范001.lean#L988) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 12 条 · 决定审批主体](条文补录2201.lean#L389) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 14 条 · 条件义务](条文补录401.lean#L847) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 16 条 · 义务](行为规范001.lean#L992) · [第 17 条 · 义务](行为规范001.lean#L996) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 19 条 · 义务](行为规范001.lean#L1000) · [第 20 条 · 事前手续条件分支](条文补录3501.lean#L55) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 22 条 · 条件禁止](条文补录401.lean#L860) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 26 条 · 须事先取得批准](条文补录1301.lean#L520) · [第 27 条 · 义务](行为规范001.lean#L1004) · [第 28 条 · 分句条件义务](条文补录601.lean#L599) · [第 29 条 · 义务](行为规范001.lean#L1008) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 32 条 · 义务](行为规范001.lean#L1012) · [第 33 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [34](长春市城市节约用水管理条例.lean#L11) · [第 35 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 36 条 · 期限余量](数值规则.lean#L425) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 39 条 · 何时开始施行](条文补录18101.lean#L31) |
| [长春市学前教育条例](原文/长春市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 6 条 · 机构身份与职责记录](条文补录14809.lean#L46) · [第 7 条 · 义务](行为规范001.lean#L1026) · [第 8 条 · 阶段义务](条文补录501.lean#L353) · [第 9 条 · 分句条件义务](条文补录601.lean#L638) · [第 10 条 · 普遍禁止](条文补录701.lean#L261) · [第 11 条 · 义务](行为规范001.lean#L1030) · [第 12 条 · 鼓励职责核对](条文补录2801.lean#L455) · [第 13 条 · 支持职责核对](条文补录2801.lean#L468) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [15](长春市学前教育条例.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 17 条 · 条件义务](条文补录401.lean#L873) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L740) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L416) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 21 条 · 条件义务](条文补录401.lean#L886) · [第 22 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 26 条 · 适用语境与履行义务](条文补录14818.lean#L11) · [第 27 条 · 分句条件义务](条文补录601.lean#L651) · [第 28 条 · 先义务后禁止分句核对](条文补录4901.lean#L80) · [第 29 条 · 义务](行为规范001.lean#L1034) · [第 30 条 · 义务](行为规范001.lean#L1038) · [第 31 条 · 义务限定核对·依据或标准](条文补录10001.lean#L243) · [第 32 条 · 适用语境与履行义务](条文补录14818.lean#L28) · [第 33 条 · 比例下限](条文补录101.lean#L736) · [第 34 条 · 并列两项任务](条文补录1101.lean#L650) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 37 条 · 支持职责核对](条文补录2801.lean#L481) · [第 38 条 · 并列两项任务](条文补录1101.lean#L663) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 40 条 · 机构身份与应办事项记录](条文补录14809.lean#L64) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 42 条 · 限期指令核对](条文补录2601.lean#L96) · [第 43 条 · 倍数罚款](条文补录101.lean#L750) · [第 44 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 45 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 48 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 49 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 50 条 · 何时开始施行](条文补录001.lean#L2164) |
| [长春市安全生产条例](原文/长春市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L1045) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 6 条 · 明示公共机构与工作事项核对](条文补录15002.lean#L10) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 8 条 · 义务](行为规范001.lean#L1049) · [第 9 条 · 义务](行为规范001.lean#L1053) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L494) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 12 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L57) · [第 13 条 · 义务](行为规范001.lean#L1057) · [第 14 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 15 条 · 义务](行为规范001.lean#L1061) · [第 16 条 · 义务](行为规范001.lean#L1065) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L267) · [第 18 条 · 分项义务](条文补录301.lean#L1347) · [第 19 条 · 分句条件义务](条文补录601.lean#L664) · [第 20 条 · 分项义务](条文补录301.lean#L1366) · [第 21 条 · 分项禁止](条文补录301.lean#L1391) · [第 22 条 · 首项核对列明范围](条文补录17501.lean#L54) · [23](长春市安全生产条例.lean#L46) · [第 24 条 · 清单义务适用](条文补录2001.lean#L293) · [第 25 条 · 义务](行为规范001.lean#L1069) · [26](长春市安全生产条例.lean#L70) · [第 27 条 · 义务](行为规范001.lean#L1073) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 29 条 · 单类引用要求核对](条文补录14803.lean#L12) · [30](长春市安全生产条例.lean#L11) · [第 31 条 · 禁止行为](条文补录001.lean#L2177) · [第 32 条 · 分项义务](条文补录301.lean#L1411) · [第 33 条 · 分句条件义务](条文补录601.lean#L677) · [第 34 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 35 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 36 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 37 条 · 义务](行为规范001.lean#L1077) · [第 38 条 · 义务](行为规范001.lean#L1081) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 40 条 · 分项义务](条文补录301.lean#L1439) · [第 41 条 · 义务](行为规范001.lean#L1085) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 43 条 · 义务](行为规范001.lean#L1089) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 48 条 · 加强工作](条文补录1701.lean#L441) · [第 49 条 · 逐项分工核对](条文补录4301.lean#L76) · [第 50 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L284) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 52 条 · 公示公开要求](条文补录2401.lean#L206) · [第 53 条 · 并列三项任务](条文补录1101.lean#L676) · [第 54 条 · 义务](行为规范001.lean#L1093) · [第 55 条 · 条件义务](条文补录401.lean#L899) · [第 56 条 · 条件义务](条文补录401.lean#L912) · [第 57 条 · 立即办理](条文补录1201.lean#L442) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 59 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 60 条 · 罚款区间](数值规则.lean#L452) · [第 61 条 · 罚款区间](条文补录001.lean#L2197) · [第 62 条 · 罚款区间](条文补录001.lean#L2217) · [第 63 条 · 罚款区间](条文补录001.lean#L2230) · [第 64 条 · 罚款区间](条文补录001.lean#L2245) · [第 65 条 · 罚款区间](条文补录001.lean#L2258) · [第 66 条 · 罚款区间](条文补录001.lean#L2273) · [第 67 条 · 任一情形](条文补录001.lean#L2289) · [第 68 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 69 条 · 何时开始施行](条文补录001.lean#L2308) |
| [长春市市政设施管理条例](原文/长春市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1693) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L581) · [第 5 条 · 并列两项任务](条文补录1101.lean#L767) · [第 6 条 · 义务](行为规范001.lean#L1130) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 11 条 · 阶段义务](条文补录501.lean#L431) · [第 12 条 · 义务和禁令分句分别核对](条文补录10301.lean#L108) · [13](长春市市政设施管理条例.lean#L11) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L585) · [第 15 条 · 协调关系核对](条文补录2701.lean#L220) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 19 条 · 经指定机关办理的程序前提](条文补录29201.lean#L62) · [第 20 条 · 分句条件禁止](条文补录601.lean#L807) · [第 21 条 · 分句条件义务](条文补录601.lean#L820) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 23 条 · 分项义务](条文补录301.lean#L1709) · [第 24 条 · 条件义务](条文补录401.lean#L1003) · [第 25 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 26 条 · 明示途径核对](条文补录2701.lean#L233) · [第 27 条 · 条件禁止](条文补录401.lean#L1016) · [第 28 条 · 工作日数余量](条文补录002.lean#L381) · [第 29 条 · 标准规范核对](条文补录1401.lean#L468) · [第 30 条 · 逐项履行和适用性核对](条文补录7901.lean#L120) · [第 31 条 · 分项禁止](条文补录301.lean#L1730) · [第 32 条 · 会同办理许可核对](条文补录4401.lean#L28) · [第 33 条 · 阶段义务](条文补录501.lean#L444) · [第 34 条 · 并列义务](条文补录401.lean#L1029) · [第 35 条 · 经指定机关办理的程序前提](条文补录29201.lean#L80) · [第 36 条 · 条件义务](条文补录401.lean#L1042) · [第 37 条 · 义务](行为规范001.lean#L1134) · [第 38 条 · 禁止行为](条文补录002.lean#L395) · [第 39 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 40 条 · 规定要求核对](条文补录1401.lean#L481) · [第 41 条 · 当时履责分支核对](条文补录3701.lean#L348) · [第 42 条 · 义务](行为规范001.lean#L1138) · [第 43 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 45 条 · 阶段义务](条文补录501.lean#L457) · [46](长春市市政设施管理条例.lean#L33) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 49 条 · 工作日数余量](条文补录002.lean#L418) · [第 50 条 · 禁止行为](条文补录002.lean#L432) · [第 51 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [第 52 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 53 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 54 条 · 必经手续要求](条文补录3501.lean#L69) · [第 55 条 · 义务](行为规范001.lean#L1142) · [第 56 条 · 阶段义务](条文补录501.lean#L470) · [第 57 条 · 分句条件义务](条文补录601.lean#L846) · [第 58 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 59 条 · 义务](行为规范001.lean#L1146) · [第 60 条 · 义务](行为规范001.lean#L1150) · [第 61 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L113) · [第 62 条 · 并列行为核对](条文补录2301.lean#L334) · [第 63 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 64 条 · 条件义务](条文补录401.lean#L1055) · [第 65 条 · 禁止](行为规范001.lean#L1154) · [第 66 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 67 条 · 限期指令核对](条文补录2601.lean#L138) · [第 68 条 · 限期指令核对](条文补录2601.lean#L152) · [第 69 条 · 罚款区间](条文补录002.lean#L455) · [第 70 条 · 罚款上限](条文补录101.lean#L814) · [第 71 条 · 罚款上限](条文补录101.lean#L833) · [第 72 条 · 任一情形](条文补录002.lean#L472) · [第 73 条 · 罚款区间](条文补录002.lean#L490) · [第 74 条 · 罚款区间](条文补录002.lean#L512) · [第 75 条 · 罚款区间](条文补录002.lean#L526) · [第 76 条 · 罚款区间](数值规则.lean#L492) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 79 条 · 何时开始施行](条文补录002.lean#L539) |
| [长春市房屋登记条例](原文/长春市房屋登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f) | 83 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L1758) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 义务](行为规范001.lean#L1161) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 7 条 · 登记备案要求](条文补录2401.lean#L219) · [第 8 条 · 列举情形之一](条文补录301.lean#L1774) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L482) · [第 10 条 · 条件义务](条文补录401.lean#L1068) · [第 11 条 · 条件义务](条文补录401.lean#L1081) · [第 12 条 · 条件义务](条文补录401.lean#L1094) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 14 条 · 义务](行为规范001.lean#L1165) · [第 15 条 · 阶段义务](条文补录501.lean#L483) · [第 16 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 17 条 · 分句条件义务](条文补录601.lean#L859) · [第 18 条 · 条件许可行为](条文补录901.lean#L350) · [第 19 条 · 义务](行为规范001.lean#L1169) · [第 20 条 · 办理场合下的义务记录](条文补录12301.lean#L47) · [21](长春市房屋登记条例.lean#L11) · [第 22 条 · 阶段义务](条文补录501.lean#L496) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L142) · [第 24 条 · 列举情形之一](条文补录301.lean#L1798) · [第 25 条 · 条件义务](条文补录401.lean#L1107) · [第 26 条 · 分项义务](条文补录301.lean#L1822) · [第 27 条 · 前件和对应事项之同时办理](条文补录19501.lean#L188) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 30 条 · 触发事实下的义务记录](条文补录12301.lean#L64) · [第 31 条 · 任一情形](条文补录002.lean#L552) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 34 条 · 期限余量](数值规则.lean#L505) · [第 35 条 · 触发事实下的可选路径记录](条文补录12301.lean#L81) · [第 36 条 · 分项义务](条文补录301.lean#L1844) · [第 37 条 · 分项义务](条文补录301.lean#L1867) · [第 38 条 · 列举前两项分别核对](条文补录6101.lean#L130) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 40 条 · 清单义务适用](条文补录2001.lean#L321) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 43 条 · 分项义务](条文补录301.lean#L1890) · [第 44 条 · 分项义务](条文补录301.lean#L1910) · [第 45 条 · 分项义务](条文补录301.lean#L1930) · [第 46 条 · 分项义务](条文补录301.lean#L1952) · [47](长春市房屋登记条例.lean#L21) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 49 条 · 分项义务](条文补录301.lean#L1969) · [第 50 条 · 分项义务](条文补录301.lean#L1991) · [第 51 条 · 分项义务](条文补录301.lean#L2013) · [第 52 条 · 条件许可行为](条文补录901.lean#L363) · [第 53 条 · 分项义务](条文补录301.lean#L2033) · [第 54 条 · 并列行为核对](条文补录2301.lean#L348) · [第 55 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 56 条 · 列举情形之一](条文补录301.lean#L2054) · [第 57 条 · 分项义务](条文补录302.lean#L14) · [第 58 条 · 分项义务](条文补录302.lean#L36) · [第 59 条 · 分项义务](条文补录302.lean#L58) · [第 60 条 · 分项义务](条文补录302.lean#L79) · [第 61 条 · 分项义务](条文补录302.lean#L101) · [第 62 条 · 书面方式](条文补录1201.lean#L468) · [第 63 条 · 分项义务](条文补录302.lean#L122) · [第 64 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 65 条 · 日数余量](条文补录002.lean#L571) · [第 66 条 · 条件授权分支核对](条文补录3701.lean#L390) · [第 67 条 · 分句条件义务](条文补录601.lean#L872) · [第 68 条 · 选择分支的明文例外](条文补录11501.lean#L12) · [第 69 条 · 阶段义务](条文补录501.lean#L509) · [第 70 条 · 条件义务](条文补录401.lean#L1120) · [第 71 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 72 条 · 分项义务](条文补录302.lean#L141) · [第 73 条 · 触发事实下的义务记录](条文补录12301.lean#L98) · [第 74 条 · 分项义务](条文补录302.lean#L163) · [第 75 条 · 分项义务](条文补录302.lean#L186) · [第 76 条 · 可选行为及其限定核对](条文补录7601.lean#L524) · [第 77 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 79 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 80 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 81 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 82 条 · 可选参照与事项核对](条文补录8501.lean#L221) · [第 83 条 · 何时开始施行](条文补录14203.lean#L458) |
| [长春市旅游促进条例](原文/长春市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和事项](条文补录302.lean#L240) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [4](长春市旅游促进条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 6 条 · 直接负责事项](条文补录801.lean#L641) · [第 7 条 · 义务](行为规范001.lean#L1176) · [第 8 条 · 义务](行为规范001.lean#L1180) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L259) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L404) · [第 11 条 · 并列两项任务](条文补录1101.lean#L793) · [第 12 条 · 义务](行为规范001.lean#L1184) · [第 13 条 · 层级履行核对](条文补录4701.lean#L508) · [第 14 条 · 层级履行核对](条文补录4701.lean#L523) · [第 15 条 · 层级履行核对](条文补录4701.lean#L538) · [第 16 条 · 引导职责核对](条文补录2801.lean#L520) · [第 17 条 · 并列三项任务](条文补录1101.lean#L806) · [第 18 条 · 层级履行核对](条文补录4701.lean#L553) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L518) · [第 20 条 · 并列四项任务](条文补录1101.lean#L819) · [第 21 条 · 并列四项任务](条文补录1101.lean#L832) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 24 条 · 并列两项任务](条文补录1101.lean#L845) · [第 25 条 · 促进职责核对](条文补录2801.lean#L533) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 27 条 · 支持事项](条文补录1501.lean#L502) · [第 28 条 · 推动职责核对](条文补录2801.lean#L546) · [第 29 条 · 加强工作](条文补录1701.lean#L480) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 31 条 · 层级履行核对](条文补录4701.lean#L568) · [第 32 条 · 鼓励事项](条文补录1501.lean#L516) · [第 33 条 · 鼓励职责核对](条文补录2801.lean#L559) · [第 34 条 · 并列两项任务](条文补录1101.lean#L858) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 36 条 · 结合情形核对](条文补录2701.lean#L272) · [第 37 条 · 鼓励职责核对](条文补录2801.lean#L572) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 39 条 · 鼓励事项](条文补录1501.lean#L530) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 41 条 · 义务](行为规范001.lean#L1188) · [第 42 条 · 义务](行为规范001.lean#L1192) · [第 43 条 · 层级履行核对](条文补录4701.lean#L583) · [第 44 条 · 结合情形核对](条文补录2701.lean#L285) · [第 45 条 · 并列三项任务](条文补录1101.lean#L871) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 47 条 · 条件义务](条文补录401.lean#L1198) · [第 48 条 · 逐项履行和适用性核对](条文补录7901.lean#L178) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L844) · [第 50 条 · 义务](行为规范001.lean#L1196) · [第 51 条 · 并列三项任务](条文补录1101.lean#L884) · [第 52 条 · 罚款区间](数值规则.lean#L538) · [第 53 条 · 罚款区间](条文补录002.lean#L631) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 56 条 · 何时开始施行](条文补录002.lean#L644) |
| [长春市无规定动物疫病区建设管理条例](原文/长春市无规定动物疫病区建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c) | 54 | [1](长春市无规定动物疫病区建设管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L256) · [3](长春市无规定动物疫病区建设管理条例.lean#L25) · [4](长春市无规定动物疫病区建设管理条例.lean#L41) · [5](长春市无规定动物疫病区建设管理条例.lean#L56) · [6](长春市无规定动物疫病区建设管理条例.lean#L75) · [7](长春市无规定动物疫病区建设管理条例.lean#L89) · [8](长春市无规定动物疫病区建设管理条例.lean#L106) · [第 9 条 · 层级履行核对](条文补录4701.lean#L598) · [10](长春市无规定动物疫病区建设管理条例.lean#L120) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [12](长春市无规定动物疫病区建设管理条例.lean#L134) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L641) · [14](长春市无规定动物疫病区建设管理条例.lean#L149) · [15](长春市无规定动物疫病区建设管理条例.lean#L163) · [第 16 条 · 条件义务](条文补录401.lean#L1211) · [第 17 条 · 并列两项任务](条文补录1101.lean#L897) · [18](长春市无规定动物疫病区建设管理条例.lean#L177) · [19](长春市无规定动物疫病区建设管理条例.lean#L194) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 21 条 · 数量下限](条文补录101.lean#L874) · [22](长春市无规定动物疫病区建设管理条例.lean#L209) · [第 23 条 · 分句条件义务](条文补录601.lean#L898) · [24](长春市无规定动物疫病区建设管理条例.lean#L222) · [25](长春市无规定动物疫病区建设管理条例.lean#L243) · [第 26 条 · 条件义务](条文补录401.lean#L1224) · [27](长春市无规定动物疫病区建设管理条例.lean#L258) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 29 条 · 禁止](行为规范001.lean#L1203) · [30](长春市无规定动物疫病区建设管理条例.lean#L273) · [第 31 条 · 条件义务](条文补录401.lean#L1237) · [32](长春市无规定动物疫病区建设管理条例.lean#L288) · [33](长春市无规定动物疫病区建设管理条例.lean#L302) · [34](长春市无规定动物疫病区建设管理条例.lean#L320) · [35](长春市无规定动物疫病区建设管理条例.lean#L335) · [第 36 条 · 普遍禁止](条文补录701.lean#L326) · [37](长春市无规定动物疫病区建设管理条例.lean#L351) · [第 38 条 · 数量下限](条文补录101.lean#L886) · [39](长春市无规定动物疫病区建设管理条例.lean#L365) · [第 40 条 · 义务](行为规范001.lean#L1207) · [41](长春市无规定动物疫病区建设管理条例.lean#L382) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L659) · [43](长春市无规定动物疫病区建设管理条例.lean#L396) · [第 44 条 · 罚款区间](条文补录002.lean#L657) · [第 45 条 · 罚款区间](条文补录002.lean#L670) · [第 46 条 · 罚款区间](条文补录002.lean#L688) · [第 47 条 · 罚款区间](条文补录002.lean#L701) · [第 48 条 · 罚款区间](条文补录002.lean#L714) · [第 49 条 · 罚款区间](数值规则.lean#L551) · [第 50 条 · 倍数罚款](条文补录101.lean#L897) · [51](长春市无规定动物疫病区建设管理条例.lean#L410) · [第 52 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [53](长春市无规定动物疫病区建设管理条例.lean#L424) · [第 54 条 · 何时开始施行](条文补录002.lean#L727) |
| [长春市档案安全保护条例](原文/长春市档案安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录302.lean#L395) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 适用语境与履行义务](条文补录14207.lean#L11) · [第 5 条 · 层级履行核对](条文补录4701.lean#L613) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 8 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L857) · [第 10 条 · 义务](行为规范002.lean#L47) · [第 11 条 · 为字限定与同案行为核对](条文补录8101.lean#L131) · [第 12 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L259) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L83) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L232) · [第 17 条 · 周期办理](条文补录1201.lean#L494) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L250) · [20](长春市档案安全保护条例.lean#L11) · [第 21 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 22 条 · 阶段义务](条文补录501.lean#L535) · [23](长春市档案安全保护条例.lean#L71) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L536) · [第 25 条 · 适用语境与履行义务](条文补录14207.lean#L28) · [第 26 条 · 并列行为核对](条文补录2301.lean#L390) · [第 27 条 · 条件义务](条文补录401.lean#L1276) · [28](长春市档案安全保护条例.lean#L39) · [第 29 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L554) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L507) · [33](长春市档案安全保护条例.lean#L89) · [第 34 条 · 分项义务](条文补录302.lean#L411) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 36 条 · 并列主体禁令核对](条文补录14815.lean#L11) · [第 37 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 38 条 · 罚款区间](数值规则.lean#L586) · [第 39 条 · 处分对象及认定核对](条文补录14202.lean#L11) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 42 条 · 何时开始施行](条文补录14203.lean#L500) |
| [长春市档案征集条例](原文/长春市档案征集条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 3 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [第 4 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 5 条 · 列举的两种以上主体身份](条文补录31801.lean#L53) · [6](长春市档案征集条例.lean#L11) · [7](长春市档案征集条例.lean#L27) · [第 8 条 · 加强工作](条文补录1701.lean#L493) · [第 9 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 10 条 · 直接负责事项](条文补录801.lean#L656) · [11](长春市档案征集条例.lean#L52) · [12](长春市档案征集条例.lean#L73) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [14](长春市档案征集条例.lean#L94) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L418) · [第 17 条 · 前件和对应事项之事后办理](条文补录19501.lean#L206) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 21 条 · 条件许可行为](条文补录901.lean#L376) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 23 条 · 何时开始施行](条文补录14203.lean#L517) |
| [长春市森林资源管理条例](原文/长春市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L246) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L74) · [第 4 条 · 各级职责](条文补录701.lean#L339) · [第 5 条 · 各级职责](条文补录701.lean#L352) · [第 6 条 · 直接负责事项](条文补录801.lean#L671) · [第 7 条 · 义务](行为规范002.lean#L54) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L132) · [第 9 条 · 义务](行为规范002.lean#L58) · [第 10 条 · 义务](行为规范002.lean#L62) · [第 11 条 · 办理管理主体](条文补录2201.lean#L441) · [第 12 条 · 标准规范核对](条文补录1401.lean#L520) · [第 13 条 · 义务](行为规范002.lean#L66) · [第 14 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 20 条 · 明示办理主体与职责范围](条文补录27201.lean#L30) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 22 条 · 义务](行为规范002.lean#L70) · [第 23 条 · 层级职责核对](条文补录4701.lean#L628) · [第 24 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 25 条 · 条件许可行为](条文补录901.lean#L389) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L663) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 28 条 · 分项义务](条文补录302.lean#L430) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 30 条 · 义务](行为规范002.lean#L74) · [31](长春市森林资源管理条例.lean#L11) · [第 32 条 · 数量上限](条文补录101.lean#L926) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 34 条 · 义务](行为规范002.lean#L78) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 36 条 · 可选行为记录](条文补录9901.lean#L126) · [第 37 条 · 义务](行为规范002.lean#L82) · [第 38 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [39](长春市森林资源管理条例.lean#L75) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 41 条 · 普遍禁止](条文补录701.lean#L365) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 43 条 · 罚款区间](条文补录002.lean#L806) · [第 44 条 · 罚款区间](条文补录002.lean#L819) · [第 45 条 · 罚款区间](数值规则.lean#L604) · [第 46 条 · 倍数罚款](条文补录101.lean#L939) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 48 条 · 同版引条前件](条文补录10201.lean#L12) · [第 49 条 · 责令事项核对](条文补录2601.lean#L222) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L689) · [52](长春市森林资源管理条例.lean#L41) · [第 53 条 · 同版引款前件](条文补录10201.lean#L30) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 55 条 · 罚款区间](条文补录002.lean#L832) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 58 条 · 何时开始施行](条文补录14203.lean#L534) |
| [长春市残疾人保障若干规定](原文/长春市残疾人保障若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd) | 20 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L264) · [第 2 条 · 地域和事项](条文补录302.lean#L449) · [第 3 条 · 将字限定与同案行为核对](条文补录8101.lean#L146) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 5 条 · 办理要求中的列举方式核对](条文补录9001.lean#L56) · [6](长春市残疾人保障若干规定.lean#L11) · [7](长春市残疾人保障若干规定.lean#L38) · [8](长春市残疾人保障若干规定.lean#L80) · [第 9 条 · 支持事项](条文补录1501.lean#L544) · [第 10 条 · 行动优先性核对](条文补录2501.lean#L247) · [第 11 条 · 并列义务](条文补录401.lean#L1289) · [第 12 条 · 条件义务](条文补录401.lean#L1302) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 14 条 · 义务和义务分句分别核对](条文补录10301.lean#L124) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 16 条 · 普遍禁止](条文补录701.lean#L378) · [第 17 条 · 制定编制主体](条文补录2201.lean#L454) · [第 18 条 · 任一情形](条文补录002.lean#L846) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 20 条 · 何时开始施行](条文补录14203.lean#L551) |
| [长春市水土保持条例](原文/长春市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf) | 32 | [1](长春市水土保持条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 加强工作](条文补录1701.lean#L558) · [第 4 条 · 直接负责事项](条文补录801.lean#L686) · [第 5 条 · 会同办理](条文补录1201.lean#L533) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 9 条 · 按项核对明列禁止](条文补录9301.lean#L216) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 11 条 · 普遍禁止](条文补录701.lean#L404) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 15 条 · 数量上限](条文补录101.lean#L1012) · [第 16 条 · 分句条件义务](条文补录601.lean#L976) · [第 17 条 · 明示途径核对](条文补录2701.lean#L311) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L298) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 20 条 · 条件义务](条文补录401.lean#L1315) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L989) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 23 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L1328) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 26 条 · 罚款区间](条文补录002.lean#L878) · [第 27 条 · 罚款区间](条文补录002.lean#L893) · [第 28 条 · 罚款区间](数值规则.lean#L633) · [第 29 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 30 条 · 罚款区间](条文补录002.lean#L908) · [31](长春市水土保持条例.lean#L25) · [第 32 条 · 何时开始施行](条文补录14203.lean#L565) |
| [长春市海绵城市建设管理条例](原文/长春市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录302.lean#L519) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 并列两项任务](条文补录1101.lean#L962) · [第 7 条 · 并列三项任务](条文补录1101.lean#L975) · [第 8 条 · 义务](行为规范002.lean#L130) · [第 9 条 · 办理程度核对](条文补录2501.lean#L286) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 12 条 · 标准规范核对](条文补录1401.lean#L572) · [第 13 条 · 义务](行为规范002.lean#L134) · [14](长春市海绵城市建设管理条例.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L1393) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L250) · [第 17 条 · 阶段义务](条文补录501.lean#L574) · [第 18 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 19 条 · 制定文件](条文补录1601.lean#L935) · [第 20 条 · 禁止](行为规范002.lean#L138) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L948) · [第 23 条 · 条件下的义务与禁止](条文补录601.lean#L1041) · [第 24 条 · 义务](行为规范002.lean#L142) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 27 条 · 并列行为核对](条文补录2301.lean#L432) · [第 28 条 · 法律法规转致](条文补录1001.lean#L806) · [第 29 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L227) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 32 条 · 何时开始施行](条文补录002.lean#L975) |
| [长春市燃放烟花爆竹安全管理条例](原文/长春市燃放烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887) | 17 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 直接负责事项](条文补录801.lean#L746) · [3](长春市燃放烟花爆竹安全管理条例.lean#L11) · [4](长春市燃放烟花爆竹安全管理条例.lean#L82) · [第 5 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [6](长春市燃放烟花爆竹安全管理条例.lean#L92) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L587) · [第 8 条 · 分项义务](条文补录302.lean#L536) · [9](长春市燃放烟花爆竹安全管理条例.lean#L103) · [第 10 条 · 罚款区间](条文补录002.lean#L988) · [第 11 条 · 罚款区间](数值规则.lean#L672) · [12](长春市燃放烟花爆竹安全管理条例.lean#L35) · [13](长春市燃放烟花爆竹安全管理条例.lean#L53) · [第 14 条 · 罚款上限](条文补录101.lean#L1038) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 17 条 · 何时开始施行](条文补录14401.lean#L14) |
| [长春市生活垃圾分类管理条例](原文/长春市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L280) · [第 5 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 6 条 · 直接负责事项](条文补录801.lean#L776) · [第 7 条 · 村居委员会职责](条文补录701.lean#L430) · [第 8 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 9 条 · 义务](行为规范002.lean#L184) · [第 10 条 · 义务](行为规范002.lean#L188) · [第 11 条 · 义务](行为规范002.lean#L192) · [第 12 条 · 层级履行核对](条文补录4701.lean#L718) · [第 13 条 · 制定编制主体](条文补录2201.lean#L467) · [第 14 条 · 明确事项核对](条文补录3001.lean#L181) · [第 15 条 · 义务](行为规范002.lean#L196) · [第 16 条 · 标准规范核对](条文补录1401.lean#L650) · [第 17 条 · 通知告知要求](条文补录2401.lean#L232) · [第 18 条 · 层级履行核对](条文补录4701.lean#L733) · [第 19 条 · 办理程度核对](条文补录2501.lean#L299) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 21 条 · 义务](行为规范002.lean#L200) · [22](长春市生活垃圾分类管理条例.lean#L11) · [第 23 条 · 分句条件义务](条文补录601.lean#L1119) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 25 条 · 分项义务](条文补录302.lean#L625) · [第 26 条 · 条件义务](条文补录401.lean#L1523) · [第 27 条 · 义务](行为规范002.lean#L204) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [30](长春市生活垃圾分类管理条例.lean#L25) · [31](长春市生活垃圾分类管理条例.lean#L35) · [第 32 条 · 数量上限](条文补录101.lean#L1108) · [第 33 条 · 分项义务](条文补录302.lean#L650) · [第 34 条 · 层级履行核对](条文补录4701.lean#L748) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 36 条 · 鼓励事项](条文补录1501.lean#L572) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 39 条 · 会同办理](条文补录1201.lean#L585) · [第 40 条 · 清单义务适用](条文补录2001.lean#L335) · [第 41 条 · 并列义务](条文补录401.lean#L1536) · [第 42 条 · 将字限定与同案行为核对](条文补录8101.lean#L191) · [第 43 条 · 并列义务](条文补录401.lean#L1549) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 45 条 · 义务](行为规范002.lean#L208) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 47 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 48 条 · 社会公开](条文补录1201.lean#L598) · [第 49 条 · 罚款上限](条文补录101.lean#L1130) · [第 50 条 · 责令事项核对](条文补录2601.lean#L264) · [第 51 条 · 罚款区间](数值规则.lean#L699) · [第 52 条 · 罚款区间](条文补录002.lean#L1231) · [第 53 条 · 罚款区间](条文补录002.lean#L1252) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 56 条 · 何时开始施行](条文补录002.lean#L1270) |
| [长春市社会急救医疗管理条例](原文/长春市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d) | 48 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录302.lean#L777) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 4 条 · 并列原则核对](条文补录1401.lean#L702) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1078) · [第 6 条 · 职责分工事项](条文补录801.lean#L821) · [7](长春市社会急救医疗管理条例.lean#L11) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L1091) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 13 条 · 分项义务](条文补录302.lean#L793) · [第 14 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L101) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 18 条 · 周期办理](条文补录1201.lean#L611) · [第 19 条 · 分项义务](条文补录302.lean#L816) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 21 条 · 义务](行为规范002.lean#L341) · [第 22 条 · 义务](行为规范002.lean#L345) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 24 条 · 列举情形之一](条文补录302.lean#L835) · [第 25 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L48) · [第 26 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 27 条 · 主体许可行为](条文补录901.lean#L441) · [第 28 条 · 义务](行为规范002.lean#L349) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 31 条 · 阶段义务](条文补录501.lean#L639) · [第 32 条 · 义务](行为规范002.lean#L353) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 35 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 37 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L138) · [第 38 条 · 条件许可行为](条文补录901.lean#L454) · [第 39 条 · 义务](行为规范002.lean#L357) · [第 40 条 · 禁止行为](条文补录002.lean#L1451) · [第 41 条 · 义务](行为规范002.lean#L361) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 44 条 · 倍数罚款](条文补录101.lean#L1159) · [第 45 条 · 首项核对列明范围](条文补录17501.lean#L222) · [第 46 条 · 罚款区间](数值规则.lean#L744) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L138) · [第 48 条 · 何时开始施行](条文补录002.lean#L1472) |
| [长春市社会科学优秀成果奖励条例](原文/长春市社会科学优秀成果奖励条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [3](长春市社会科学优秀成果奖励条例.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L264) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 6 条 · 数量下限](条文补录101.lean#L1173) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 8 条 · 数量下限](条文补录101.lean#L1187) · [第 9 条 · 数量下限](条文补录101.lean#L1199) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L243) · [第 11 条 · 任一情形](条文补录002.lean#L1485) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L301) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L875) · [第 15 条 · 期限余量](数值规则.lean#L757) · [16](长春市社会科学优秀成果奖励条例.lean#L36) · [第 17 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [18](长春市社会科学优秀成果奖励条例.lean#L50) · [19](长春市社会科学优秀成果奖励条例.lean#L67) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 21 条 · 履职行为行政处分核对](条文补录3401.lean#L152) · [第 22 条 · 何时开始施行](条文补录14203.lean#L610) |
| [长春市科技创新条例](原文/长春市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232) | 81 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L282) · [第 2 条 · 地域和事项](条文补录302.lean#L856) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 5 条 · 并列义务](条文补录401.lean#L1575) · [第 6 条 · 直接负责事项](条文补录801.lean#L836) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 8 条 · 义务](行为规范001.lean#L186) · [第 9 条 · 层级履行核对](条文补录4701.lean#L763) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 11 条 · 并列五项任务](条文补录1101.lean#L1118) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 13 条 · 支持职责核对](条文补录2801.lean#L676) · [第 14 条 · 支持事项](条文补录1501.lean#L656) · [第 15 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 18 条 · 工作措施与目标分列核对](条文补录15003.lean#L12) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L198) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L572) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 22 条 · 并列五项任务](条文补录1101.lean#L1144) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 24 条 · 可选行为记录](条文补录9901.lean#L145) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 27 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 28 条 · 并列四项任务](条文补录1101.lean#L1157) · [第 29 条 · 支持职责核对](条文补录2801.lean#L689) · [第 30 条 · 层级履行核对](条文补录4701.lean#L778) · [第 31 条 · 并列依据核对](条文补录2301.lean#L460) · [第 32 条 · 支持职责核对](条文补录2801.lean#L702) · [第 33 条 · 并列四项任务](条文补录1101.lean#L1170) · [第 34 条 · 支持职责核对](条文补录2801.lean#L715) · [35](长春市科技创新条例.lean#L11) · [第 36 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 37 条 · 鼓励职责核对](条文补录2801.lean#L728) · [第 38 条 · 层级履行核对](条文补录4701.lean#L793) · [第 39 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 40 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 41 条 · 鼓励事项](条文补录1501.lean#L670) · [第 42 条 · 鼓励事项](条文补录1501.lean#L684) · [第 43 条 · 义务](行为规范001.lean#L190) · [第 44 条 · 层级履行核对](条文补录4701.lean#L808) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L1117) · [第 46 条 · 加强工作](条文补录1701.lean#L610) · [第 47 条 · 两项措施逐项核对](条文补录10401.lean#L221) · [第 48 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 49 条 · 并列两项任务](条文补录1101.lean#L1222) · [第 50 条 · 鼓励事项](条文补录1501.lean#L698) · [第 51 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 52 条 · 并列五项任务](条文补录1101.lean#L1235) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 54 条 · 鼓励职责核对](条文补录2801.lean#L741) · [第 55 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L1130) · [第 57 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L66) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 60 条 · 并列三项任务](条文补录1101.lean#L1261) · [第 61 条 · 鼓励事项](条文补录1501.lean#L712) · [第 62 条 · 层级履行核对](条文补录4701.lean#L823) · [第 63 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 64 条 · 建立与健全事项](条文补录1601.lean#L1143) · [第 65 条 · 推动职责核对](条文补录2801.lean#L754) · [第 66 条 · 明示途径核对](条文补录2701.lean#L350) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 68 条 · 支持事项](条文补录1501.lean#L726) · [第 69 条 · 并列义务](条文补录401.lean#L1588) · [第 70 条 · 同案履行及禁止核对](条文补录6001.lean#L295) · [第 71 条 · 鼓励职责核对](条文补录2801.lean#L767) · [第 72 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 73 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 74 条 · 义务](行为规范001.lean#L194) · [第 75 条 · 并列三项任务](条文补录1101.lean#L1274) · [第 76 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 77 条 · 会同办理](条文补录1201.lean#L624) · [第 78 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 79 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 80 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 81 条 · 何时开始施行](条文补录14401.lean#L31) |
| [长春市精神卫生条例](原文/长春市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录302.lean#L872) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [5](长春市精神卫生条例.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1156) · [第 7 条 · 主体许可行为](条文补录901.lean#L467) · [第 8 条 · 制定文件](条文补录1601.lean#L1169) · [第 9 条 · 明示途径核对](条文补录2701.lean#L363) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 11 条 · 及时办理](条文补录1201.lean#L637) · [第 12 条 · 可选行为记录](条文补录9901.lean#L164) · [第 13 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 16 条 · 周期办理](条文补录1201.lean#L650) · [第 17 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 18 条 · 协助职责核对](条文补录2801.lean#L780) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 20 条 · 义务](行为规范002.lean#L368) · [第 21 条 · 分项义务](条文补录302.lean#L888) · [第 22 条 · 义务](行为规范002.lean#L372) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L156) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L174) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 28 条 · 义务](行为规范002.lean#L376) · [第 29 条 · 并列三项任务](条文补录1101.lean#L1300) · [第 30 条 · 并列原则核对](条文补录1401.lean#L715) · [第 31 条 · 义务](行为规范002.lean#L380) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 33 条 · 禁止](行为规范002.lean#L384) · [第 34 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 35 条 · 并列义务](条文补录401.lean#L1601) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 37 条 · 罚款区间](条文补录002.lean#L1502) · [第 38 条 · 罚款区间](数值规则.lean#L770) · [第 39 条 · 责令事项核对](条文补录2601.lean#L278) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 42 条 · 何时开始施行](条文补录14401.lean#L45) |
| [长春市街道办事处工作条例](原文/长春市街道办事处工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录302.lean#L1072) · [3](长春市街道办事处工作条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 层级履行核对](条文补录4701.lean#L898) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L471) · [第 9 条 · 职责分工事项](条文补录801.lean#L896) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 11 条 · 健全或完善事项](条文补录1601.lean#L1234) · [第 12 条 · 义务](行为规范002.lean#L424) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L626) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L355) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 16 条 · 配合职责核对](条文补录2801.lean#L845) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 18 条 · 配合职责核对](条文补录2801.lean#L858) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 21 条 · 鼓励支持职责核对](条文补录2801.lean#L871) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 23 条 · 推进职责核对](条文补录2801.lean#L884) · [24](长春市街道办事处工作条例.lean#L35) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 26 条 · 机构身份与应办事项记录](条文补录13401.lean#L82) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L1247) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L897) · [第 30 条 · 分句条件义务](条文补录601.lean#L1288) · [第 31 条 · 义务](行为规范002.lean#L428) · [第 32 条 · 办理程度核对](条文补录2501.lean#L377) · [第 33 条 · 促进职责核对](条文补录2801.lean#L910) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L1260) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 37 条 · 指导职责核对](条文补录2801.lean#L923) · [第 38 条 · 通知告知要求](条文补录2401.lean#L258) · [第 39 条 · 并列行动分别核对](条文补录6001.lean#L370) · [第 40 条 · 听取职责核对](条文补录2801.lean#L936) · [第 41 条 · 义务](行为规范002.lean#L432) · [第 42 条 · 加强工作](条文补录1701.lean#L688) · [第 43 条 · 义务](行为规范002.lean#L436) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L1273) · [第 45 条 · 义务](行为规范002.lean#L440) · [第 46 条 · 条件义务](条文补录401.lean#L1757) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 48 条 · 首项明确行为的行使权利](条文补录18401.lean#L113) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 50 条 · 何时开始施行](条文补录002.lean#L1839) |
| [长春市陆生野生动物保护条例](原文/长春市陆生野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b) | 44 | [1](长春市陆生野生动物保护条例.lean#L11) · [2](长春市陆生野生动物保护条例.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 加强工作](条文补录1701.lean#L701) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1469) · [第 6 条 · 奖励适用对象核对](条文补录4801.lean#L162) · [第 7 条 · 职责分工事项](条文补录801.lean#L956) · [第 8 条 · 及时办理](条文补录1201.lean#L845) · [第 9 条 · 并列四项任务](条文补录1101.lean#L1482) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 11 条 · 组织活动](条文补录1701.lean#L714) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [13](长春市陆生野生动物保护条例.lean#L42) · [第 14 条 · 阶段义务](条文补录501.lean#L730) · [第 15 条 · 阶段义务](条文补录501.lean#L743) · [16](长春市陆生野生动物保护条例.lean#L56) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [18](长春市陆生野生动物保护条例.lean#L71) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 21 条 · 及时办理](条文补录1201.lean#L858) · [第 22 条 · 明示途径核对](条文补录2701.lean#L428) · [第 23 条 · 并列分句核对义务与禁止](条文补录16501.lean#L30) · [第 24 条 · 条件义务](条文补录402.lean#L54) · [25](长春市陆生野生动物保护条例.lean#L86) · [26](长春市陆生野生动物保护条例.lean#L100) · [第 27 条 · 义务](行为规范002.lean#L516) · [28](长春市陆生野生动物保护条例.lean#L114) · [29](长春市陆生野生动物保护条例.lean#L128) · [第 30 条 · 规定要求核对](条文补录1401.lean#L806) · [第 31 条 · 禁止行为](条文补录002.lean#L2014) · [32](长春市陆生野生动物保护条例.lean#L142) · [第 33 条 · 层级履行核对](条文补录4701.lean#L913) · [第 34 条 · 义务](行为规范002.lean#L520) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L516) · [第 36 条 · 及时办理](条文补录1201.lean#L871) · [第 37 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 40 条 · 罚款区间](数值规则.lean#L852) · [第 41 条 · 倍数罚款](条文补录101.lean#L1326) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 44 条 · 何时开始施行](条文补录002.lean#L2032) |
| [长春市预算审查监督条例](原文/长春市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [2](长春市预算审查监督条例.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L971) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L212) · [5](长春市预算审查监督条例.lean#L40) · [第 6 条 · 义务](行为规范002.lean#L527) · [第 7 条 · 逐项履行和适用性核对](条文补录7901.lean#L199) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 9 条 · 同一记录可选事项核对](条文补录6701.lean#L411) · [第 10 条 · 及时办理](条文补录1201.lean#L884) · [第 11 条 · 义务](行为规范002.lean#L531) · [第 12 条 · 期限余量](数值规则.lean#L866) · [第 13 条 · 义务](行为规范002.lean#L535) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 15 条 · 义务](行为规范002.lean#L539) · [第 16 条 · 义务](行为规范002.lean#L543) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L249) · [第 18 条 · 主体许可行为](条文补录901.lean#L506) · [第 19 条 · 义务](行为规范002.lean#L547) · [第 20 条 · 并列原则核对](条文补录1401.lean#L819) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 24 条 · 事后履责分支核对](条文补录3701.lean#L530) · [第 25 条 · 义务](行为规范002.lean#L551) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 27 条 · 义务](行为规范002.lean#L555) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 29 条 · 加强工作](条文补录1701.lean#L727) · [第 30 条 · 何时开始施行](条文补录14203.lean#L683) |
| [长春市预防和制止家庭暴力条例](原文/长春市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录302.lean#L1164) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 4 条 · 条件义务](条文补录402.lean#L67) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L508) · [第 6 条 · 直接负责事项](条文补录801.lean#L986) · [第 7 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1299) · [第 9 条 · 鼓励支持职责核对](条文补录2801.lean#L962) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [11](长春市预防和制止家庭暴力条例.lean#L11) · [第 12 条 · 义务](行为规范002.lean#L562) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [14](长春市预防和制止家庭暴力条例.lean#L21) · [第 15 条 · 及时办理](条文补录1201.lean#L897) · [第 16 条 · 分句条件禁止](条文补录601.lean#L1353) · [第 17 条 · 义务](行为规范002.lean#L566) · [第 18 条 · 条件义务](条文补录402.lean#L80) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 20 条 · 期限余量](数值规则.lean#L879) · [第 21 条 · 义务](行为规范002.lean#L570) · [第 22 条 · 日数余量](条文补录002.lean#L2045) · [23](长春市预防和制止家庭暴力条例.lean#L37) · [第 24 条 · 及时办理](条文补录1201.lean#L910) · [第 25 条 · 明确事项核对](条文补录3001.lean#L207) · [第 26 条 · 义务](行为规范002.lean#L574) · [第 27 条 · 阶段义务](条文补录501.lean#L756) · [第 28 条 · 阶段义务](条文补录501.lean#L769) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 30 条 · 制定文件](条文补录1601.lean#L1325) · [第 31 条 · 条件义务](条文补录402.lean#L93) · [第 32 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 33 条 · 分句条件义务](条文补录601.lean#L1366) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 35 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L209) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 37 条 · 非家庭成员共同生活关系的参照条件](条文补录29301.lean#L8) · [第 38 条 · 何时开始施行](条文补录14401.lean#L59) |
| [长春汽车经济技术开发区条例](原文/长春汽车经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [4](长春汽车经济技术开发区条例.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 6 条 · 义务](行为规范001.lean#L239) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 8 条 · 清单职权适用](条文补录2001.lean#L377) · [第 9 条 · 义务限定核对·依据或标准](条文补录10001.lean#L306) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L1091) · [第 11 条 · 并列原则核对](条文补录1401.lean#L845) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L1001) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L327) · [第 14 条 · 阶段禁止](条文补录501.lean#L782) · [第 15 条 · 条件义务](条文补录402.lean#L106) · [第 16 条 · 条件义务](条文补录402.lean#L119) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L1364) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L352) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 20 条 · 鼓励事项](条文补录1501.lean#L824) · [第 21 条 · 并列行为核对](条文补录2301.lean#L502) · [第 22 条 · 并列行为核对](条文补录2301.lean#L516) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 24 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L416) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L644) · [第 31 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L177) · [第 32 条 · 何时开始施行](条文补录14203.lean#L711) |
| [长春高新技术产业开发区条例](原文/长春高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L376) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 7 条 · 义务](行为规范001.lean#L246) · [第 8 条 · 义务](行为规范001.lean#L250) · [第 9 条 · 清单职权适用](条文补录2001.lean#L405) · [第 10 条 · 公示公开要求](条文补录2401.lean#L271) · [第 11 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 13 条 · 义务](行为规范001.lean#L254) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 15 条 · 可选办理方式](条文补录3101.lean#L320) · [第 16 条 · 规定要求核对](条文补录1401.lean#L858) · [第 17 条 · 先义务后禁止分句核对](条文补录4901.lean#L148) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 19 条 · 主体许可行为](条文补录901.lean#L532) · [第 20 条 · 可选办理方式](条文补录3101.lean#L334) · [第 21 条 · 主体许可行为](条文补录901.lean#L545) · [第 22 条 · 义务和义务分句分别核对](条文补录10301.lean#L156) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 26 条 · 鼓励事项](条文补录1501.lean#L852) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 28 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 29 条 · 条件许可行为](条文补录901.lean#L558) · [第 30 条 · 主体许可行为](条文补录901.lean#L571) · [第 31 条 · 主体许可行为](条文补录901.lean#L584) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L572) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 35 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 38 条 · 各级职责](条文补录701.lean#L534) · [第 39 条 · 行动优先性核对](条文补录2501.lean#L442) · [第 40 条 · 条件许可行为](条文补录901.lean#L597) · [第 41 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 42 条 · 义务](行为规范001.lean#L258) · [第 43 条 · 组织实施主体](条文补录2201.lean#L545) · [44](长春高新技术产业开发区条例.lean#L11) · [第 45 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 48 条 · 规划方案核对](条文补录1401.lean#L871) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 52 条 · 处理依据转引核对](条文补录13701.lean#L263) · [第 53 条 · 何时开始施行](条文补录14203.lean#L725) |
| [长春市专利管理条例](原文/长春市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 职责分工事项](条文补录801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L272) · [第 5 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L276) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L66) · [第 10 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 14 条 · 任一情形](条文补录001.lean#L80) · [第 15 条 · 条件义务](条文补录401.lean#L54) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 20 条 · 主体许可行为](条文补录901.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L45) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 24 条 · 任一情形](条文补录001.lean#L101) · [第 25 条 · 日数余量](条文补录001.lean#L118) · [第 26 条 · 日数余量](条文补录001.lean#L131) · [第 27 条 · 并列原则核对](条文补录1401.lean#L26) · [第 28 条 · 倍数罚款](条文补录101.lean#L13) · [第 29 条 · 罚款区间](条文补录001.lean#L148) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 32 条 · 何时开始施行](条文补录14203.lean#L28) |
| [长春市乡村振兴促进条例](原文/长春市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7) | 61 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 实施事项](条文补录1701.lean#L12) · [第 12 条 · 层级履行核对](条文补录4701.lean#L43) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 支持职责核对](条文补录2801.lean#L39) · [第 18 条 · 并列三项任务](条文补录1101.lean#L13) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 20 条 · 鼓励事项](条文补录1501.lean#L40) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 23 条 · 层级履行核对](条文补录4701.lean#L58) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 支持事项](条文补录1501.lean#L54) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 27 条 · 义务](行为规范001.lean#L283) · [第 28 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 29 条 · 并列四项任务](条文补录1101.lean#L39) · [第 30 条 · 加强工作](条文补录1701.lean#L38) · [第 31 条 · 并列四项任务](条文补录1101.lean#L52) · [第 32 条 · 组织职责核对](条文补录2801.lean#L65) · [第 33 条 · 并列四项任务](条文补录1101.lean#L65) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 37 条 · 推动职责核对](条文补录2801.lean#L78) · [第 38 条 · 并列两项任务](条文补录1101.lean#L78) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 40 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L287) · [第 42 条 · 并列两项任务](条文补录1101.lean#L91) · [第 43 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 44 条 · 加强工作](条文补录1701.lean#L51) · [第 45 条 · 组织开展活动](条文补录1701.lean#L64) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L68) · [第 47 条 · 并列四项任务](条文补录1101.lean#L104) · [第 48 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 49 条 · 推动职责核对](条文补录2801.lean#L91) · [第 50 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 51 条 · 并列三项任务](条文补录1101.lean#L117) · [第 52 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 54 条 · 层级履行核对](条文补录4701.lean#L73) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 56 条 · 推进职责核对](条文补录2801.lean#L104) · [第 57 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 58 条 · 报告报送要求](条文补录2401.lean#L11) · [第 59 条 · 职责分工事项](条文补录801.lean#L56) · [第 60 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 61 条 · 何时开始施行](条文补录001.lean#L161) |
| [长春市人才发展促进条例](原文/长春市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L65) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 清单职责适用](条文补录2001.lean#L13) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 义务](行为规范001.lean#L294) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 办理程度核对](条文补录2501.lean#L26) · [第 11 条 · 加强工作](条文补录1701.lean#L77) · [第 12 条 · 层级履行核对](条文补录4701.lean#L88) · [第 13 条 · 并列两项任务](条文补录1101.lean#L130) · [第 14 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 17 条 · 可选办理方式](条文补录3101.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L86) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 24 条 · 义务](行为规范001.lean#L298) · [第 25 条 · 义务](行为规范001.lean#L302) · [第 26 条 · 义务](行为规范001.lean#L306) · [第 27 条 · 义务](行为规范001.lean#L310) · [第 28 条 · 义务](行为规范001.lean#L314) · [第 29 条 · 推动职责核对](条文补录2801.lean#L117) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 31 条 · 加强工作](条文补录1701.lean#L90) · [第 32 条 · 义务](行为规范001.lean#L318) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L322) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 38 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L104) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 44 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 48 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 49 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 50 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 51 条 · 政策表述与事项](条文补录14813.lean#L13) · [第 52 条 · 层级履行核对](条文补录4701.lean#L118) · [第 53 条 · 并列六项任务](条文补录1101.lean#L143) · [第 54 条 · 层级履行核对](条文补录4701.lean#L133) · [第 55 条 · 组织活动](条文补录1701.lean#L103) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 57 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 58 条 · 鼓励事项](条文补录1501.lean#L110) · [第 59 条 · 并列两项任务](条文补录1101.lean#L156) · [第 60 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 61 条 · 正向行为及其限定核对](条文补录14816.lean#L12) · [第 62 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 65 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 66 条 · 何时开始施行](条文补录001.lean#L174) |
| [长春市人民代表大会常务委员会议事规则](原文/长春市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 义务](行为规范001.lean#L34) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L122) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 条件许可行为](条文补录901.lean#L77) · [第 8 条 · 决定审批主体](条文补录2201.lean#L77) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 办理管理主体](条文补录2201.lean#L90) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 20 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 23 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 24 条 · 可选办理方式](条文补录3101.lean#L82) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 26 条 · 条件许可行为](条文补录901.lean#L90) · [第 27 条 · 可选行为记录](条文补录9901.lean#L31) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 报告报送要求](条文补录2401.lean#L24) · [第 31 条 · 条件许可行为](条文补录901.lean#L103) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 35 条 · 报告报送要求](条文补录2401.lean#L37) · [第 36 条 · 报告报送要求](条文补录2401.lean#L50) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 38 条 · 及时办理](条文补录1201.lean#L26) · [第 39 条 · 可选行为记录](条文补录9901.lean#L50) · [第 40 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 41 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 42 条 · 分句条件义务](条文补录601.lean#L40) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 过半数](条文补录101.lean#L94) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 47 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 49 条 · 公告发布主体](条文补录2201.lean#L103) · [第 50 条 · 及时办理](条文补录1201.lean#L39) · [第 51 条 · 可选办理方式](条文补录3101.lean#L110) · [第 52 条 · 及时办理](条文补录1201.lean#L52) · [第 53 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 54 条 · 何时开始施行](条文补录14203.lean#L90) |
| [长春市促进中小企业发展条例](原文/长春市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L223) · [第 3 条 · 加强工作](条文补录1701.lean#L220) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L402) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L406) · [第 9 条 · 义务](行为规范001.lean#L410) · [第 10 条 · 义务](行为规范001.lean#L414) · [第 11 条 · 层级履行核对](条文补录4701.lean#L223) · [第 12 条 · 并列义务](条文补录401.lean#L223) · [第 13 条 · 层级履行核对](条文补录4701.lean#L238) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 层级履行核对](条文补录4701.lean#L253) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 18 条 · 义务](行为规范001.lean#L418) · [第 19 条 · 主体许可行为](条文补录901.lean#L220) · [第 20 条 · 支持事项](条文补录1501.lean#L138) · [第 21 条 · 加强工作](条文补录1701.lean#L233) · [第 22 条 · 并列三项任务](条文补录1101.lean#L286) · [第 23 条 · 加强工作](条文补录1701.lean#L246) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L212) · [第 26 条 · 并列三项任务](条文补录1101.lean#L299) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 29 条 · 支持事项](条文补录1501.lean#L152) · [第 30 条 · 并列义务](条文补录401.lean#L236) · [第 31 条 · 层级履行核对](条文补录4701.lean#L268) · [第 32 条 · 并列行为核对](条文补录2301.lean#L54) · [第 33 条 · 义务](行为规范001.lean#L422) · [第 34 条 · 义务](行为规范001.lean#L426) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L230) · [第 36 条 · 推动职责核对](条文补录2801.lean#L234) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 38 条 · 支持事项](条文补录1501.lean#L166) · [第 39 条 · 及时办理](条文补录1201.lean#L182) · [第 40 条 · 两项禁止](条文补录601.lean#L105) · [第 41 条 · 义务与禁止](条文补录601.lean#L118) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 43 条 · 期限余量](数值规则.lean#L104) · [第 44 条 · 任一情形](条文补录001.lean#L454) · [第 45 条 · 何时开始施行](条文补录001.lean#L472) |
| [长春市全民健身条例](原文/长春市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 并列行为核对](条文补录2301.lean#L68) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 规划方案核对](条文补录1401.lean#L91) · [第 12 条 · 条件许可行为](条文补录901.lean#L233) · [第 13 条 · 两项禁止](条文补录601.lean#L131) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L266) · [第 15 条 · 办理管理主体](条文补录2201.lean#L181) · [第 16 条 · 禁止](行为规范001.lean#L106) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 18 条 · 分项义务](条文补录301.lean#L277) · [第 19 条 · 两项禁止](条文补录601.lean#L144) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 三类体育活动举办频率](条文补录29401.lean#L8) · [第 22 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L284) · [第 24 条 · 数量下限](条文补录101.lean#L265) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 26 条 · 村居委员会职责](条文补录701.lean#L53) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 29 条 · 义务](行为规范001.lean#L110) · [第 30 条 · 义务](行为规范001.lean#L114) · [第 31 条 · 层级履行核对](条文补录4701.lean#L283) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 33 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 34 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L47) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 38 条 · 何时开始施行](条文补录14203.lean#L197) |
| [长春市养犬管理条例](原文/长春市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 3 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 4 条 · 并列四项任务](条文补录1101.lean#L312) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 协助职责核对](条文补录2801.lean#L247) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 9 条 · 并列义务](条文补录401.lean#L314) · [第 10 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 11 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 12 条 · 登记备案要求](条文补录2401.lean#L141) · [第 13 条 · 全部条件](条文补录001.lean#L519) · [第 14 条 · 分项义务](条文补录301.lean#L450) · [第 15 条 · 工作日数余量](条文补录001.lean#L536) · [第 16 条 · 分句条件义务](条文补录601.lean#L183) · [第 17 条 · 日数余量](条文补录001.lean#L550) · [第 18 条 · 期限余量](数值规则.lean#L130) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 20 条 · 分项义务](条文补录301.lean#L470) · [第 21 条 · 禁止行为](条文补录001.lean#L566) · [第 22 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L97) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 24 条 · 条件许可行为](条文补录901.lean#L246) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 26 条 · 普遍禁止](条文补录701.lean#L79) · [第 27 条 · 条件义务](条文补录401.lean#L327) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 29 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 30 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 31 条 · 加强工作](条文补录1701.lean#L259) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 34 条 · 日数余量](条文补录001.lean#L585) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 36 条 · 义务](行为规范001.lean#L503) · [第 37 条 · 条件义务](条文补录401.lean#L340) · [第 38 条 · 罚款区间](条文补录001.lean#L600) · [第 39 条 · 罚款区间](条文补录001.lean#L623) · [第 40 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 43 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 44 条 · 何时开始施行](条文补录001.lean#L636) |
| [长春市养老服务条例](原文/长春市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46) | 85 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L492) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 并列三项任务](条文补录1101.lean#L325) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 7 条 · 义务](行为规范001.lean#L510) · [第 8 条 · 义务](行为规范001.lean#L514) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [第 11 条 · 义务](行为规范001.lean#L518) · [第 12 条 · 条件许可行为](条文补录901.lean#L259) · [第 13 条 · 依规办理核对](条文补录3801.lean#L40) · [第 14 条 · 办理场合下的义务记录](条文补录12301.lean#L13) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L353) · [第 17 条 · 许可条件与方式](条文补录2101.lean#L181) · [第 18 条 · 支持事项](条文补录1501.lean#L250) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 20 条 · 并列三项任务](条文补录1101.lean#L338) · [第 21 条 · 并列两项任务](条文补录1101.lean#L351) · [第 22 条 · 义务](行为规范001.lean#L522) · [第 23 条 · 支持职责核对](条文补录2801.lean#L260) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 26 条 · 登记备案要求](条文补录2401.lean#L154) · [第 27 条 · 条件义务](条文补录401.lean#L366) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 29 条 · 层级履行核对](条文补录4701.lean#L313) · [第 30 条 · 支持事项](条文补录1501.lean#L264) · [第 31 条 · 会同办理](条文补录1201.lean#L208) · [第 32 条 · 开展活动](条文补录1701.lean#L272) · [第 33 条 · 义务](行为规范001.lean#L526) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 37 条 · 期限余量](数值规则.lean#L143) · [第 38 条 · 义务](行为规范001.lean#L530) · [第 39 条 · 推进职责核对](条文补录2801.lean#L273) · [第 40 条 · 义务](行为规范001.lean#L534) · [第 41 条 · 分句条件义务](条文补录601.lean#L196) · [第 42 条 · 义务](行为规范001.lean#L538) · [第 43 条 · 义务](行为规范001.lean#L542) · [第 44 条 · 条件义务](条文补录401.lean#L379) · [第 45 条 · 义务](行为规范001.lean#L546) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 47 条 · 并列三项任务](条文补录1101.lean#L364) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 50 条 · 并列三项任务](条文补录1101.lean#L377) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 53 条 · 鼓励事项](条文补录1501.lean#L292) · [第 54 条 · 并列两项任务](条文补录1101.lean#L390) · [第 55 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 56 条 · 义务](行为规范001.lean#L550) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 58 条 · 并列两项任务](条文补录1101.lean#L403) · [第 59 条 · 禁止](行为规范001.lean#L554) · [第 60 条 · 禁止行为](条文补录001.lean#L649) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 62 条 · 并列义务](条文补录401.lean#L392) · [第 63 条 · 义务](行为规范001.lean#L558) · [第 64 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 65 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 66 条 · 并列义务](条文补录401.lean#L405) · [第 67 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 68 条 · 比例下限](条文补录101.lean#L299) · [第 69 条 · 鼓励事项](条文补录1501.lean#L334) · [第 70 条 · 义务](行为规范001.lean#L562) · [第 71 条 · 并列四项任务](条文补录1101.lean#L416) · [第 72 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 73 条 · 义务](行为规范001.lean#L566) · [第 74 条 · 并列行为核对](条文补录2301.lean#L138) · [第 75 条 · 周期办理](条文补录1201.lean#L221) · [第 76 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 77 条 · 组织活动](条文补录1701.lean#L285) · [第 78 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 79 条 · 法律法规转致](条文补录1001.lean#L169) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 81 条 · 罚款上限](条文补录101.lean#L312) · [第 82 条 · 罚款上限](条文补录101.lean#L323) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 84 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 85 条 · 何时开始施行](条文补录001.lean#L667) |
| [长春市农村环境治理条例](原文/长春市农村环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L554) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L418) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 12 条 · 会同办理](条文补录1201.lean#L260) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 14 条 · 标准规范核对](条文补录1401.lean#L208) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 17 条 · 义务](行为规范001.lean#L615) · [第 18 条 · 并列义务](条文补录401.lean#L431) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 20 条 · 条件义务](条文补录401.lean#L444) · [第 21 条 · 义务](行为规范001.lean#L619) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 23 条 · 义务](行为规范001.lean#L623) · [第 24 条 · 义务](行为规范001.lean#L627) · [第 25 条 · 分项义务](条文补录301.lean#L571) · [第 26 条 · 义务](行为规范001.lean#L631) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L165) · [第 28 条 · 并列行为核对](条文补录2301.lean#L166) · [第 29 条 · 义务](行为规范001.lean#L635) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 32 条 · 并列三项任务](条文补录1101.lean#L455) · [第 33 条 · 条件许可行为](条文补录901.lean#L272) · [第 34 条 · 规定要求核对](条文补录1401.lean#L221) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 36 条 · 分项禁止](条文补录301.lean#L591) · [第 37 条 · 推进职责核对](条文补录2801.lean#L312) · [第 38 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 39 条 · 义务](行为规范001.lean#L639) · [第 40 条 · 并列两项任务](条文补录1101.lean#L468) · [第 41 条 · 组织职责核对](条文补录2801.lean#L325) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 44 条 · 鼓励事项](条文补录1501.lean#L362) · [第 45 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 47 条 · 罚款区间](条文补录001.lean#L842) · [第 48 条 · 罚款区间](条文补录001.lean#L855) · [第 49 条 · 罚款区间](条文补录001.lean#L873) · [第 50 条 · 罚款区间](条文补录001.lean#L886) · [第 51 条 · 罚款上限](条文补录101.lean#L385) · [第 52 条 · 罚款区间](数值规则.lean#L187) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 54 条 · 何时开始施行](条文补录14203.lean#L242) |
| [长春市历史文化名城保护条例](原文/长春市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L643) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 会同办理事项与权限核对](条文补录9801.lean#L84) · [第 7 条 · 直接负责事项](条文补录801.lean#L266) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 9 条 · 支持事项](条文补录1501.lean#L390) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 结合关系核对](条文补录2701.lean#L103) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 13 条 · 组织开展活动](条文补录1701.lean#L311) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 16 条 · 义务](行为规范001.lean#L696) · [第 17 条 · 期限余量](数值规则.lean#L239) · [第 18 条 · 组织实施主体](条文补录2201.lean#L259) · [第 19 条 · 明确事项核对](条文补录3001.lean#L103) · [第 20 条 · 分句条件义务](条文补录601.lean#L248) · [第 21 条 · 及时办理](条文补录1201.lean#L312) · [第 22 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 23 条 · 一致关系核对](条文补录2701.lean#L116) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 25 条 · 清单义务适用](条文补录2001.lean#L69) · [第 26 条 · 逐项分工核对](条文补录4301.lean#L44) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 28 条 · 规划方案核对](条文补录1401.lean#L260) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 30 条 · 分项义务](条文补录301.lean#L659) · [第 31 条 · 规定要求核对](条文补录1401.lean#L273) · [第 32 条 · 协调关系核对](条文补录2701.lean#L129) · [第 33 条 · 条件义务](条文补录401.lean#L535) · [第 34 条 · 禁止](行为规范001.lean#L700) · [第 35 条 · 并列行为核对](条文补录2301.lean#L208) · [第 36 条 · 条件义务](条文补录401.lean#L548) · [第 37 条 · 条件义务](条文补录401.lean#L561) · [第 38 条 · 普遍禁止](条文补录701.lean#L118) · [第 39 条 · 义务限定核对·行为方式](条文补录10001.lean#L180) · [第 40 条 · 义务](行为规范001.lean#L704) · [第 41 条 · 义务](行为规范001.lean#L708) · [第 42 条 · 推动职责核对](条文补录2801.lean#L377) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 44 条 · 层级履行核对](条文补录4701.lean#L358) · [第 45 条 · 政策表述与方式](条文补录1901.lean#L377) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 51 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 52 条 · 何时开始施行](条文补录14203.lean#L287) |
| [长春市反餐饮浪费条例](原文/长春市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L677) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 5 条 · 义务](行为规范001.lean#L715) · [第 6 条 · 义务](行为规范001.lean#L719) · [第 7 条 · 村居委员会职责](条文补录701.lean#L131) · [第 8 条 · 办理程度核对](条文补录2501.lean#L130) · [第 9 条 · 会同办理](条文补录1201.lean#L325) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 11 条 · 分句条件义务](条文补录601.lean#L261) · [第 12 条 · 鼓励事项](条文补录1501.lean#L404) · [第 13 条 · 义务](行为规范001.lean#L723) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 16 条 · 前件与履行记录](条文补录10701.lean#L356) · [第 17 条 · 义务](行为规范001.lean#L727) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 19 条 · 及时办理](条文补录1201.lean#L338) · [第 20 条 · 责任转致核对](条文补录3301.lean#L26) · [第 21 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 22 条 · 责令事项核对](条文补录2601.lean#L12) · [第 23 条 · 罚款区间](数值规则.lean#L253) · [第 24 条 · 责令事项核对](条文补录2601.lean#L26) · [第 25 条 · 罚款区间](条文补录001.lean#L1027) · [第 26 条 · 何时开始施行](条文补录14203.lean#L301) |
| [长春市城市供热管理条例](原文/长春市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 并列原则核对](条文补录1401.lean#L364) · [第 4 条 · 并列三项任务](条文补录1101.lean#L572) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 并列义务](条文补录401.lean#L678) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 9 条 · 义务](行为规范001.lean#L793) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 11 条 · 义务](行为规范001.lean#L797) · [第 12 条 · 禁止事项正反记录核对](条文补录9701.lean#L312) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 14 条 · 义务](行为规范001.lean#L801) · [第 15 条 · 分句条件义务](条文补录601.lean#L339) · [第 16 条 · 阶段义务](条文补录501.lean#L236) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L428) · [第 19 条 · 清单义务适用](条文补录2001.lean#L139) · [第 20 条 · 日数余量](条文补录001.lean#L1361) · [第 21 条 · 制定编制主体](条文补录2201.lean#L311) · [第 22 条 · 全部条件](条文补录001.lean#L1376) · [第 23 条 · 期限余量](数值规则.lean#L307) · [第 24 条 · 义务](行为规范001.lean#L805) · [第 25 条 · 阶段禁止](条文补录501.lean#L249) · [第 26 条 · 条件义务](条文补录401.lean#L691) · [第 27 条 · 义务](行为规范001.lean#L809) · [第 28 条 · 分句条件义务](条文补录601.lean#L352) · [第 29 条 · 禁止行为](条文补录001.lean#L1395) · [第 30 条 · 义务](行为规范001.lean#L813) · [第 31 条 · 条件义务](条文补录401.lean#L704) · [第 32 条 · 阶段义务](条文补录501.lean#L262) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 34 条 · 并列行为核对](条文补录2301.lean#L236) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 36 条 · 条件义务](条文补录401.lean#L730) · [第 37 条 · 禁止行为](条文补录001.lean#L1414) · [第 38 条 · 条件义务](条文补录401.lean#L743) · [第 39 条 · 任一情形](条文补录001.lean#L1434) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L446) · [第 41 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 43 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 45 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 46 条 · 阶段义务](条文补录501.lean#L275) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 48 条 · 义务](行为规范001.lean#L817) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 50 条 · 义务](行为规范001.lean#L821) · [第 51 条 · 阶段义务](条文补录501.lean#L288) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 53 条 · 罚款区间](条文补录001.lean#L1451) · [第 54 条 · 限期指令核对](条文补录2601.lean#L54) · [第 55 条 · 罚款区间](条文补录001.lean#L1464) · [第 56 条 · 罚款区间](条文补录001.lean#L1477) · [第 57 条 · 倍数罚款](条文补录101.lean#L583) · [第 58 条 · 罚款区间](条文补录001.lean#L1490) · [第 59 条 · 罚款区间](条文补录001.lean#L1503) · [第 60 条 · 罚款区间](条文补录001.lean#L1522) · [第 61 条 · 罚款区间](条文补录001.lean#L1535) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 63 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 64 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 65 条 · 何时开始施行](条文补录14203.lean#L357) |
| [长春市城市公共汽电车客运管理条例](原文/长春市城市公共汽电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L890) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 4 条 · 职责分工事项](条文补录801.lean#L386) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 6 条 · 鼓励事项](条文补录1501.lean#L446) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 8 条 · 义务](行为规范001.lean#L828) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 10 条 · 分句条件义务](条文补录601.lean#L378) · [第 11 条 · 并列行为核对](条文补录2301.lean#L250) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 13 条 · 数量上限](条文补录101.lean#L597) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 15 条 · 清单义务适用](条文补录2001.lean#L153) · [第 16 条 · 规定要求核对](条文补录1401.lean#L377) · [第 17 条 · 义务](行为规范001.lean#L832) · [第 18 条 · 义务](行为规范001.lean#L836) · [第 19 条 · 数量上限](条文补录101.lean#L614) · [第 20 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 21 条 · 事后授权分支核对](条文补录3701.lean#L278) · [第 22 条 · 及时办理](条文补录1201.lean#L351) · [第 23 条 · 提前量](条文补录101.lean#L626) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 25 条 · 明确事项核对](条文补录3001.lean#L129) · [第 26 条 · 分项义务](条文补录301.lean#L908) · [第 27 条 · 鼓励事项](条文补录1501.lean#L460) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 33 条 · 分项义务](条文补录301.lean#L931) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 35 条 · 分项义务](条文补录301.lean#L956) · [第 36 条 · 分项禁止](条文补录301.lean#L981) · [第 37 条 · 义务](行为规范001.lean#L840) · [第 38 条 · 两项禁止](条文补录601.lean#L391) · [第 39 条 · 条件下的义务与禁止](条文补录601.lean#L404) · [第 40 条 · 义务](行为规范001.lean#L844) · [第 41 条 · 并列三项任务](条文补录1101.lean#L585) · [第 42 条 · 义务](行为规范001.lean#L848) · [第 43 条 · 并列公开核对](条文补录2301.lean#L264) · [第 44 条 · 罚款区间](条文补录001.lean#L1551) · [第 45 条 · 罚款区间](条文补录001.lean#L1565) · [第 46 条 · 罚款区间](数值规则.lean#L320) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 48 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 49 条 · 何时开始施行](条文补录001.lean#L1581) |
| [长春市城市客运出租汽车管理条例](原文/长春市城市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 适应关系核对](条文补录2701.lean#L142) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 7 条 · 职责分工事项](条文补录801.lean#L416) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 9 条 · 制定编制主体](条文补录2201.lean#L324) · [第 10 条 · 义务](行为规范001.lean#L855) · [第 11 条 · 全部条件](条文补录001.lean#L1594) · [第 12 条 · 全部条件](条文补录001.lean#L1613) · [第 13 条 · 全部条件](条文补录001.lean#L1629) · [第 14 条 · 期限余量](数值规则.lean#L340) · [第 15 条 · 条件许可行为](条文补录901.lean#L324) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 17 条 · 规定要求核对](条文补录1401.lean#L390) · [第 18 条 · 分项义务](条文补录301.lean#L1002) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 20 条 · 分项义务](条文补录301.lean#L1026) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 23 条 · 分项义务](条文补录301.lean#L1051) · [第 24 条 · 任一情形](条文补录001.lean#L1645) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 29 条 · 日数余量](条文补录001.lean#L1663) · [第 30 条 · 罚款区间](条文补录001.lean#L1677) · [第 31 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 32 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 34 条 · 何时开始施行](条文补录14203.lean#L371) |
| [长春市城市房地产交易管理条例](原文/长春市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L1130) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 职责分工事项](条文补录801.lean#L446) · [第 5 条 · 比例下限](条文补录101.lean#L638) · [第 6 条 · 条件义务](条文补录401.lean#L756) · [第 7 条 · 并列行为核对](条文补录2301.lean#L278) · [第 8 条 · 日数余量](条文补录001.lean#L1760) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 10 条 · 义务](行为规范001.lean#L877) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L199) · [第 16 条 · 清单义务适用](条文补录2001.lean#L167) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 18 条 · 条件禁止](条文补录401.lean#L769) · [第 19 条 · 日数余量](条文补录001.lean#L1773) · [第 20 条 · 分项义务](条文补录301.lean#L1147) · [第 21 条 · 全部条件](条文补录001.lean#L1794) · [第 22 条 · 义务](行为规范001.lean#L881) · [第 23 条 · 日数余量](条文补录001.lean#L1814) · [第 24 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 25 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 26 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 29 条 · 义务与禁止](条文补录601.lean#L443) · [第 30 条 · 日数余量](条文补录001.lean#L1831) · [第 31 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 32 条 · 依法行权事项核对](条文补录5501.lean#L26) · [第 33 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L216) · [第 34 条 · 清单义务适用](条文补录2001.lean#L181) · [第 35 条 · 条件义务](条文补录401.lean#L782) · [第 36 条 · 并列行为核对](条文补录2301.lean#L292) · [第 37 条 · 另有约定援引核对](条文补录8001.lean#L26) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 40 条 · 义务](行为规范001.lean#L885) · [第 41 条 · 期限余量](数值规则.lean#L366) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 43 条 · 分项义务](条文补录301.lean#L1166) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 45 条 · 责令事项核对](条文补录2601.lean#L68) · [第 46 条 · 罚款上限](条文补录101.lean#L653) · [第 47 条 · 罚款区间](条文补录001.lean#L1844) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 49 条 · 何时开始施行](条文补录001.lean#L1857) |
| [长春市城市房地产开发经营管理条例](原文/长春市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 直接负责事项](条文补录801.lean#L461) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 5 条 · 义务](行为规范001.lean#L892) · [第 6 条 · 直接负责事项](条文补录801.lean#L476) · [第 7 条 · 数量下限](条文补录101.lean#L664) · [第 8 条 · 日数余量](条文补录001.lean#L1870) · [第 9 条 · 工作日数余量](条文补录001.lean#L1887) · [第 10 条 · 工作日数余量](条文补录001.lean#L1900) · [第 11 条 · 工作日数余量](条文补录001.lean#L1920) · [第 12 条 · 日数余量](条文补录001.lean#L1933) · [第 13 条 · 义务](行为规范001.lean#L896) · [第 14 条 · 行动优先性核对](条文补录2501.lean#L169) · [第 15 条 · 分句条件义务](条文补录601.lean#L469) · [第 16 条 · 义务](行为规范001.lean#L900) · [第 17 条 · 并列义务](条文补录401.lean#L795) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 19 条 · 工作日数余量](条文补录001.lean#L1946) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 条件禁止](条文补录401.lean#L808) · [第 22 条 · 阶段义务](条文补录501.lean#L301) · [第 23 条 · 分句条件义务](条文补录601.lean#L482) · [第 24 条 · 分项义务](条文补录301.lean#L1188) · [第 25 条 · 工作日数余量](条文补录001.lean#L1964) · [第 26 条 · 书面方式](条文补录1201.lean#L390) · [第 27 条 · 分句条件义务](条文补录601.lean#L495) · [第 28 条 · 日数余量](条文补录001.lean#L1988) · [第 29 条 · 制定编制主体](条文补录2201.lean#L337) · [第 30 条 · 期限余量](数值规则.lean#L386) · [第 31 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 32 条 · 罚款区间](条文补录001.lean#L2002) · [第 33 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 34 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 35 条 · 何时开始施行](条文补录14203.lean#L388) |
| [长春市城市房屋安全管理条例](原文/长春市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 义务](行为规范001.lean#L907) · [第 5 条 · 职责分工事项](条文补录801.lean#L491) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 9 条 · 分项禁止](条文补录301.lean#L1206) · [第 10 条 · 义务](行为规范001.lean#L911) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 15 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 16 条 · 分项义务](条文补录301.lean#L1228) · [第 17 条 · 日数余量](条文补录001.lean#L2015) · [第 18 条 · 规定要求核对](条文补录1401.lean#L429) · [第 19 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 21 条 · 数量上限](条文补录101.lean#L680) · [第 22 条 · 分句条件义务](条文补录601.lean#L521) · [第 23 条 · 义务](行为规范001.lean#L915) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 25 条 · 分项义务](条文补录301.lean#L1246) · [第 26 条 · 分项义务](条文补录301.lean#L1266) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 28 条 · 义务](行为规范001.lean#L919) · [第 29 条 · 罚款区间](条文补录001.lean#L2031) · [第 30 条 · 罚款区间](数值规则.lean#L399) · [第 31 条 · 罚款区间](条文补录001.lean#L2045) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 33 条 · 可选参照与事项核对](条文补录8501.lean#L137) · [第 34 条 · 何时开始施行](条文补录14203.lean#L402) |
| [长春市妇女权益保障条例](原文/长春市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1331) · [第 3 条 · 并列行为核对](条文补录2301.lean#L306) · [第 4 条 · 层级履行核对](条文补录4701.lean#L403) · [第 5 条 · 职责分工事项](条文补录801.lean#L536) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 9 条 · 义务](行为规范001.lean#L1019) · [第 10 条 · 并列两项任务](条文补录1101.lean#L624) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 13 条 · 加强工作](条文补录1701.lean#L428) · [第 14 条 · 村居委员会职责](条文补录701.lean#L235) · [第 15 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L79) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L320) · [第 21 条 · 支持事项](条文补录1501.lean#L474) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L727) · [第 24 条 · 并列六项任务](条文补录1101.lean#L637) · [第 25 条 · 办理程度核对](条文补录2501.lean#L195) · [第 26 条 · 层级履行核对](条文补录4701.lean#L418) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 28 条 · 阶段义务](条文补录501.lean#L327) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 30 条 · 层级履行核对](条文补录4701.lean#L433) · [第 31 条 · 明示途径核对](条文补录2701.lean#L181) · [第 32 条 · 阶段禁止](条文补录501.lean#L340) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 34 条 · 前件合读与禁止行为](条文补录15301.lean#L407) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 36 条 · 层级履行核对](条文补录4701.lean#L448) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 38 条 · 日数余量](条文补录001.lean#L2138) · [第 39 条 · 分句条件义务](条文补录601.lean#L625) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 42 条 · 期限余量](数值规则.lean#L439) · [第 43 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L2151) |
| [长春市客运出租汽车管理条例](原文/长春市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1457) · [第 3 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 4 条 · 适应关系核对](条文补录2701.lean#L194) · [第 5 条 · 职责分工事项](条文补录801.lean#L551) · [第 6 条 · 并列两项任务](条文补录1101.lean#L689) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 8 条 · 义务](行为规范001.lean#L1100) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L80) · [第 11 条 · 日数余量](条文补录001.lean#L2321) · [第 12 条 · 数量上限](条文补录101.lean#L764) · [第 13 条 · 数量上限](条文补录101.lean#L780) · [第 14 条 · 条件义务](条文补录401.lean#L925) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L117) · [第 16 条 · 日数余量](条文补录001.lean#L2334) · [第 17 条 · 义务](行为规范001.lean#L1104) · [第 18 条 · 分项义务](条文补录301.lean#L1473) · [第 19 条 · 条件义务](条文补录401.lean#L938) · [第 20 条 · 任一情形](条文补录001.lean#L2349) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 22 条 · 分项义务](条文补录301.lean#L1492) · [第 23 条 · 分句条件义务](条文补录601.lean#L703) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 25 条 · 分项义务](条文补录301.lean#L1514) · [第 26 条 · 日数余量](条文补录001.lean#L2367) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 28 条 · 任一情形](条文补录001.lean#L2381) · [第 29 条 · 分项义务](条文补录301.lean#L1537) · [第 30 条 · 分项义务](条文补录301.lean#L1559) · [第 31 条 · 逐项履行和适用性核对](条文补录7901.lean#L99) · [第 32 条 · 提前量](条文补录101.lean#L791) · [第 33 条 · 分项义务](条文补录301.lean#L1584) · [第 34 条 · 分项义务](条文补录301.lean#L1615) · [第 35 条 · 分项义务](条文补录301.lean#L1633) · [第 36 条 · 完整前件与可选分支](条文补录14804.lean#L11) · [第 37 条 · 列举情形之一](条文补录301.lean#L1653) · [第 38 条 · 任一情形](条文补录001.lean#L2398) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 40 条 · 两项禁止](条文补录601.lean#L716) · [第 41 条 · 制定文件](条文补录1601.lean#L792) · [第 42 条 · 同句分段核对义务与义务](条文补录13001.lean#L66) · [第 43 条 · 并列五项任务](条文补录1101.lean#L702) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 45 条 · 义务](行为规范001.lean#L1108) · [第 46 条 · 期限余量](数值规则.lean#L465) · [第 47 条 · 并列两项任务](条文补录1101.lean#L715) · [第 48 条 · 完整前件与应办分支](条文补录14804.lean#L28) · [第 49 条 · 义务](行为规范001.lean#L1112) · [第 50 条 · 义务](行为规范001.lean#L1116) · [第 51 条 · 罚款区间](条文补录001.lean#L2418) · [第 52 条 · 罚款区间](条文补录001.lean#L2440) · [第 53 条 · 限期指令核对](条文补录2601.lean#L110) · [第 54 条 · 限期指令核对](条文补录2601.lean#L124) · [第 55 条 · 罚款区间](条文补录001.lean#L2454) · [第 56 条 · 罚款区间](条文补录001.lean#L2467) · [第 57 条 · 罚款区间](条文补录001.lean#L2481) · [第 58 条 · 罚款区间](条文补录001.lean#L2494) · [第 59 条 · 罚款区间](条文补录001.lean#L2508) · [第 60 条 · 罚款区间](条文补录001.lean#L2525) · [第 61 条 · 罚款区间](条文补录001.lean#L2538) · [第 62 条 · 罚款区间](条文补录001.lean#L2558) · [第 63 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 66 条 · 何时开始施行](条文补录001.lean#L2571) |
| [长春市少数民族权益保障条例](原文/长春市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 5 条 · 并列义务](条文补录401.lean#L951) · [第 6 条 · 义务](行为规范001.lean#L136) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 9 条 · 阶段义务](条文补录501.lean#L366) · [第 10 条 · 可选行为记录](条文补录9901.lean#L107) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L464) · [第 12 条 · 义务](行为规范001.lean#L140) · [第 13 条 · 阶段义务](条文补录501.lean#L379) · [第 14 条 · 两项禁止](条文补录601.lean#L729) · [第 15 条 · 义务](行为规范001.lean#L144) · [第 16 条 · 层级履行核对](条文补录4701.lean#L463) · [第 17 条 · 及时办理](条文补录1201.lean#L455) · [第 18 条 · 阶段义务](条文补录501.lean#L392) · [第 19 条 · 可选办理方式](条文补录3101.lean#L264) · [第 20 条 · 义务](行为规范001.lean#L148) · [第 21 条 · 义务](行为规范001.lean#L152) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 23 条 · 义务](行为规范001.lean#L156) · [第 24 条 · 义务](行为规范001.lean#L160) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 26 条 · 明列依据与可选行为核对](条文补录7401.lean#L146) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L311) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 30 条 · 并列两项任务](条文补录1101.lean#L728) · [第 31 条 · 层级履行核对](条文补录4701.lean#L478) · [第 32 条 · 义务](行为规范001.lean#L164) · [第 33 条 · 组织职责核对](条文补录2801.lean#L507) · [第 34 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 37 条 · 阶段禁止](条文补录501.lean#L405) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 39 条 · 普遍禁止](条文补录701.lean#L287) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 42 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 46 条 · 何时开始施行](条文补录14203.lean#L430) |
| [长春市市容和环境卫生管理条例](原文/长春市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 4 条 · 并列两项任务](条文补录1101.lean#L741) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 6 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 并列两项任务](条文补录1101.lean#L754) · [第 8 条 · 加强工作](条文补录1701.lean#L454) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 13 条 · 决定审批主体](条文补录2201.lean#L402) · [第 14 条 · 清单义务适用](条文补录2001.lean#L307) · [第 15 条 · 罚款区间](条文补录001.lean#L2584) · [第 16 条 · 义务](行为规范001.lean#L1123) · [第 17 条 · 罚款区间](条文补录001.lean#L2599) · [第 18 条 · 条件义务](条文补录401.lean#L964) · [第 19 条 · 阶段义务](条文补录501.lean#L418) · [第 20 条 · 条件义务](条文补录401.lean#L977) · [第 21 条 · 罚款区间](条文补录002.lean#L14) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 23 条 · 规定要求核对](条文补录1401.lean#L442) · [第 24 条 · 罚款区间](条文补录002.lean#L31) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 26 条 · 罚款区间](条文补录002.lean#L47) · [第 27 条 · 罚款区间](条文补录002.lean#L65) · [第 28 条 · 分句条件义务](条文补录601.lean#L742) · [第 29 条 · 明示并列义务同案核对](条文补录14807.lean#L11) · [第 30 条 · 分项义务](条文补录301.lean#L1675) · [第 31 条 · 并列行为核对](条文补录2301.lean#L320) · [第 32 条 · 罚款区间](条文补录002.lean#L80) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 34 条 · 条件义务](条文补录401.lean#L990) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 36 条 · 标准规范核对](条文补录1401.lean#L455) · [第 37 条 · 罚款区间](条文补录002.lean#L95) · [第 38 条 · 罚款区间](条文补录002.lean#L110) · [第 39 条 · 加强工作](条文补录1701.lean#L467) · [第 40 条 · 罚款区间](数值规则.lean#L478) · [第 41 条 · 罚款区间](条文补录002.lean#L128) · [第 42 条 · 罚款区间](条文补录002.lean#L142) · [第 43 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 44 条 · 制定编制主体](条文补录2201.lean#L415) · [第 45 条 · 罚款区间](条文补录002.lean#L158) · [第 46 条 · 罚款区间](条文补录002.lean#L172) · [第 47 条 · 罚款区间](条文补录002.lean#L191) · [第 48 条 · 罚款区间](条文补录002.lean#L205) · [第 49 条 · 罚款区间](条文补录002.lean#L220) · [第 50 条 · 罚款区间](条文补录002.lean#L236) · [第 51 条 · 罚款区间](条文补录002.lean#L252) · [第 52 条 · 罚款区间](条文补录002.lean#L266) · [第 53 条 · 罚款区间](条文补录002.lean#L280) · [第 54 条 · 罚款区间](条文补录002.lean#L295) · [第 55 条 · 罚款区间](条文补录002.lean#L309) · [第 56 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L96) · [第 57 条 · 普遍义务](条文补录701.lean#L300) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 59 条 · 罚款区间](条文补录002.lean#L323) · [第 60 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 61 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 62 条 · 分句条件义务](条文补录601.lean#L755) · [第 63 条 · 罚款区间](条文补录002.lean#L338) · [第 64 条 · 罚款区间](条文补录002.lean#L352) · [第 65 条 · 罚款区间](条文补录002.lean#L366) · [第 66 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 67 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 70 条 · 何时开始施行](条文补录14203.lean#L444) |
| [长春市散装水泥管理条例](原文/长春市散装水泥管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录302.lean#L208) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L611) · [第 5 条 · 义务](行为规范001.lean#L171) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 7 条 · 义务](行为规范001.lean#L175) · [第 8 条 · 比例下限](条文补录101.lean#L849) · [第 9 条 · 规定要求核对](条文补录1401.lean#L494) · [第 10 条 · 明示途径核对](条文补录2701.lean#L246) · [第 11 条 · 规划方案核对](条文补录1401.lean#L507) · [第 12 条 · 条件义务](条文补录401.lean#L1133) · [第 13 条 · 并列义务](条文补录401.lean#L1146) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 15 条 · 择一事由和适用性核对](条文补录7901.lean#L160) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 19 条 · 义务](行为规范001.lean#L179) · [第 20 条 · 限期指令核对](条文补录2601.lean#L166) · [第 21 条 · 限期指令核对](条文补录2601.lean#L180) · [第 22 条 · 限期指令核对](条文补录2601.lean#L194) · [第 23 条 · 责令事项核对](条文补录2601.lean#L208) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 25 条 · 何时开始施行](条文补录14203.lean#L472) |
| [长春市文物保护条例](原文/长春市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录302.lean#L224) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 4 条 · 直接负责事项](条文补录801.lean#L626) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L831) · [第 7 条 · 并列两项任务](条文补录1101.lean#L780) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L500) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 10 条 · 条件义务](条文补录401.lean#L1159) · [第 11 条 · 层级履行核对](条文补录4701.lean#L493) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 14 条 · 并列行为核对](条文补录2301.lean#L362) · [第 15 条 · 并列义务](条文补录401.lean#L1172) · [第 16 条 · 决定审批主体](条文补录2201.lean#L428) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L116) · [第 18 条 · 分句条件义务](条文补录601.lean#L885) · [第 19 条 · 并列义务](条文补录401.lean#L1185) · [第 20 条 · 阶段禁止](条文补录501.lean#L522) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L611) · [第 23 条 · 工作日数余量](条文补录002.lean#L585) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 25 条 · 鼓励事项](条文补录1501.lean#L488) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L215) · [第 28 条 · 罚款上限](条文补录101.lean#L863) · [第 29 条 · 罚款区间](数值规则.lean#L525) · [第 30 条 · 罚款区间](条文补录002.lean#L600) · [第 31 条 · 罚款区间](条文补录002.lean#L618) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 33 条 · 何时开始施行](条文补录14203.lean#L486) |
| [长春市机动车停车场管理条例](原文/长春市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 分项义务](条文补录302.lean#L272) · [第 7 条 · 两项措施逐项核对](条文补录14812.lean#L12) · [第 8 条 · 义务](行为规范002.lean#L16) · [第 9 条 · 适应关系核对](条文补录2701.lean#L298) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 11 条 · 义务](行为规范002.lean#L24) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 13 条 · 比例下限](条文补录101.lean#L911) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L677) · [第 15 条 · 可选办理方式](条文补录3101.lean#L278) · [第 16 条 · 分句条件义务](条文补录601.lean#L911) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 18 条 · 期限余量](数值规则.lean#L564) · [第 19 条 · 分句条件义务](条文补录601.lean#L924) · [第 20 条 · 并列行为核对](条文补录2301.lean#L376) · [第 21 条 · 分项义务](条文补录302.lean#L293) · [第 22 条 · 分项义务](条文补录302.lean#L316) · [第 23 条 · 条件义务](条文补录401.lean#L1250) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L235) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L695) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 27 条 · 义务](行为规范002.lean#L28) · [第 28 条 · 分项义务](条文补录302.lean#L337) · [第 29 条 · 列举情形之一](条文补录302.lean#L355) · [第 30 条 · 条件义务](条文补录401.lean#L1263) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 32 条 · 分项义务](条文补录302.lean#L375) · [第 33 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 34 条 · 禁止](行为规范002.lean#L32) · [第 35 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L45) · [第 36 条 · 义务](行为规范002.lean#L36) · [第 37 条 · 并列三项任务](条文补录1101.lean#L910) · [第 38 条 · 义务](行为规范002.lean#L40) · [第 39 条 · 并列主体的权利行使](条文补录14814.lean#L11) · [第 40 条 · 罚款区间](条文补录002.lean#L740) · [第 41 条 · 罚款区间](条文补录002.lean#L754) · [第 42 条 · 罚款区间](条文补录002.lean#L767) · [第 43 条 · 罚款区间](条文补录002.lean#L780) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 45 条 · 可选参照与事项核对](条文补录8501.lean#L249) · [第 46 条 · 何时开始施行](条文补录002.lean#L793) |
| [长春市气象灾害防御条例](原文/长春市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1) | 55 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 6 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 8 条 · 鼓励支持职责核对](条文补录2801.lean#L585) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 11 条 · 组织活动](条文补录1701.lean#L506) · [第 12 条 · 明确事项核对](条文补录3001.lean#L142) · [第 13 条 · 层级履行核对](条文补录4701.lean#L643) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 15 条 · 层级履行核对](条文补录4701.lean#L658) · [第 16 条 · 组织活动](条文补录1701.lean#L519) · [第 17 条 · 组织职责核对](条文补录2801.lean#L598) · [第 18 条 · 及时办理](条文补录1201.lean#L520) · [第 19 条 · 并列两项任务](条文补录1101.lean#L923) · [第 20 条 · 禁止](行为规范002.lean#L89) · [第 21 条 · 并列四项任务](条文补录1101.lean#L936) · [第 22 条 · 并列三项任务](条文补录1101.lean#L949) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 24 条 · 加强工作](条文补录1701.lean#L532) · [第 25 条 · 规定要求核对](条文补录1401.lean#L533) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L767) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 29 条 · 加强工作](条文补录1701.lean#L545) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L950) · [第 31 条 · 鼓励事项](条文补录1501.lean#L558) · [第 32 条 · 标准规范核对](条文补录1401.lean#L546) · [第 33 条 · 层级履行核对](条文补录4701.lean#L673) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L611) · [第 35 条 · 两项禁止](条文补录601.lean#L963) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 37 条 · 阶段义务](条文补录501.lean#L548) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 40 条 · 层级履行核对](条文补录4701.lean#L688) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 42 条 · 组织职责核对](条文补录2801.lean#L624) · [第 43 条 · 根据实际情况办理](条文补录1801.lean#L285) · [第 44 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 45 条 · 层级履行核对](条文补录4701.lean#L703) · [第 46 条 · 并列行为核对](条文补录2301.lean#L404) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 48 条 · 罚款上限](条文补录101.lean#L954) · [第 49 条 · 罚款上限](条文补录101.lean#L965) · [第 50 条 · 罚款上限](条文补录101.lean#L976) · [第 51 条 · 罚款上限](条文补录101.lean#L990) · [第 52 条 · 罚款上限](条文补录101.lean#L1001) · [第 53 条 · 罚款区间](数值规则.lean#L617) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 55 条 · 何时开始施行](条文补录002.lean#L865) |
| [长春市水资源管理条例](原文/长春市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录302.lean#L465) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 并重原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 6 条 · 制定文件](条文补录1601.lean#L883) · [第 7 条 · 职责分工事项](条文补录801.lean#L701) · [第 8 条 · 规定要求核对](条文补录1401.lean#L559) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 11 条 · 义务](行为规范002.lean#L96) · [第 12 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L474) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 15 条 · 明确事项核对](条文补录3001.lean#L155) · [第 16 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 17 条 · 所列节点之后的承办核对](条文补录10601.lean#L114) · [第 18 条 · 义务](行为规范002.lean#L100) · [第 19 条 · 义务](行为规范002.lean#L104) · [第 20 条 · 条件义务](条文补录401.lean#L1341) · [第 21 条 · 任一情形](条文补录002.lean#L921) · [第 22 条 · 并列行为核对](条文补录2301.lean#L418) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 24 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L702) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 30 条 · 义务](行为规范002.lean#L108) · [第 31 条 · 文书及材料核对](条文补录3001.lean#L168) · [第 32 条 · 义务](行为规范002.lean#L112) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 34 条 · 条件许可行为](条文补录901.lean#L402) · [第 35 条 · 限期指令核对](条文补录2601.lean#L236) · [第 36 条 · 责令事项核对](条文补录2601.lean#L250) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 39 条 · 罚款区间](数值规则.lean#L646) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 43 条 · 何时开始施行](条文补录18101.lean#L48) |
| [长春市永久基本农田保护条例](原文/长春市永久基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 地域和事项](条文补录302.lean#L481) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 6 条 · 义务](行为规范002.lean#L119) · [第 7 条 · 完整引文语境下的行使权利](条文补录17801.lean#L83) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L147) · [第 9 条 · 条件义务](条文补录401.lean#L1354) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 14 条 · 普遍禁止](条文补录701.lean#L417) · [第 15 条 · 阶段禁止](条文补录501.lean#L561) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 17 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L96) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 19 条 · 禁止行为](条文补录002.lean#L939) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 21 条 · 义务](行为规范002.lean#L123) · [第 22 条 · 所据情况和办理记录](条文补录10901.lean#L131) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 24 条 · 并列义务](条文补录401.lean#L1367) · [第 25 条 · 条件义务](条文补录401.lean#L1380) · [第 26 条 · 向字限定与同案行为核对](条文补录8101.lean#L176) · [第 27 条 · 分项义务](条文补录302.lean#L497) · [第 28 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 29 条 · 适用语境与行使权利](条文补录13801.lean#L181) · [第 30 条 · 立即办理](条文补录1201.lean#L546) · [第 31 条 · 义务与禁止](条文补录601.lean#L1028) · [第 32 条 · 任一情形](条文补录002.lean#L958) · [第 33 条 · 倍数罚款](条文补录101.lean#L1024) · [第 34 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 35 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 36 条 · 责令事项及前提核对](条文补录13701.lean#L209) · [第 37 条 · 罚款区间](数值规则.lean#L659) · [第 38 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 41 条 · 可选行为逐份记录核对](条文补录9101.lean#L174) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 43 条 · 何时开始施行](条文补录14203.lean#L579) |
| [长春市燃气管理条例](原文/长春市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 3 条 · 并列原则核对](条文补录1401.lean#L585) · [第 4 条 · 并列三项任务](条文补录1101.lean#L988) · [第 5 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 7 条 · 义务](行为规范002.lean#L149) · [第 8 条 · 义务](行为规范002.lean#L153) · [第 9 条 · 机构职责及分工核对](条文补录8401.lean#L41) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L974) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L1054) · [第 12 条 · 及时办理](条文补录1201.lean#L559) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L636) · [第 14 条 · 规定要求核对](条文补录1401.lean#L598) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L1067) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 17 条 · 全部条件](条文补录002.lean#L1001) · [第 18 条 · 并列原则核对](条文补录1401.lean#L611) · [第 19 条 · 日数余量](条文补录002.lean#L1020) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L283) · [第 21 条 · 禁止行为](条文补录002.lean#L1033) · [第 22 条 · 事前手续条件分支](条文补录3501.lean#L97) · [第 23 条 · 条件义务](条文补录401.lean#L1406) · [第 24 条 · 征求职责核对](条文补录2801.lean#L637) · [第 25 条 · 提前量](条文补录101.lean#L1049) · [第 26 条 · 条件义务](条文补录401.lean#L1419) · [第 27 条 · 义务](行为规范002.lean#L157) · [第 28 条 · 分项义务](条文补录302.lean#L555) · [第 29 条 · 并列义务](条文补录401.lean#L1432) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 31 条 · 数量下限](条文补录101.lean#L1061) · [第 32 条 · 义务](行为规范002.lean#L161) · [第 33 条 · 并列义务](条文补录401.lean#L1445) · [第 34 条 · 首项核对明列禁止](条文补录17501.lean#L180) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L488) · [第 36 条 · 义务](行为规范002.lean#L165) · [第 37 条 · 两项禁止](条文补录601.lean#L1080) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 39 条 · 条件义务](条文补录401.lean#L1458) · [第 40 条 · 条件义务](条文补录401.lean#L1471) · [第 41 条 · 条件义务](条文补录401.lean#L1484) · [第 42 条 · 标准规范核对](条文补录1401.lean#L624) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 44 条 · 分项义务](条文补录302.lean#L581) · [第 45 条 · 分项义务](条文补录302.lean#L603) · [第 46 条 · 条件下的义务与禁止](条文补录601.lean#L1093) · [第 47 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 48 条 · 禁止行为](条文补录002.lean#L1053) · [第 49 条 · 期限余量](数值规则.lean#L685) · [第 50 条 · 条件义务](条文补录401.lean#L1497) · [第 51 条 · 加强工作](条文补录1701.lean#L571) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 53 条 · 义务](行为规范002.lean#L169) · [第 54 条 · 规定要求核对](条文补录1401.lean#L637) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L1000) · [第 56 条 · 立即办理](条文补录1201.lean#L572) · [第 57 条 · 阶段义务](条文补录501.lean#L600) · [第 58 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 59 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 60 条 · 义务](行为规范002.lean#L173) · [第 61 条 · 义务](行为规范002.lean#L177) · [第 62 条 · 义务与禁止](条文补录601.lean#L1106) · [第 63 条 · 条件义务](条文补录401.lean#L1510) · [第 64 条 · 罚款区间](条文补录002.lean#L1075) · [第 65 条 · 罚款区间](条文补录002.lean#L1088) · [第 66 条 · 罚款区间](条文补录002.lean#L1101) · [第 67 条 · 罚款区间](条文补录002.lean#L1114) · [第 68 条 · 罚款区间](条文补录002.lean#L1134) · [第 69 条 · 罚款区间](条文补录002.lean#L1147) · [第 70 条 · 罚款上限](条文补录101.lean#L1077) · [第 71 条 · 罚款区间](条文补录002.lean#L1160) · [第 72 条 · 罚款区间](条文补录002.lean#L1178) · [第 73 条 · 罚款区间](条文补录002.lean#L1191) · [第 74 条 · 罚款区间](条文补录002.lean#L1205) · [第 75 条 · 罚款上限](条文补录101.lean#L1088) · [第 76 条 · 罚款区间](条文补录002.lean#L1218) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 78 条 · 释义及其明列示例核对](条文补录9201.lean#L101) · [第 79 条 · 可选参照与事项核对](条文补录8501.lean#L277) · [第 80 条 · 何时开始施行](条文补录27401.lean#L14) |
| [长春市电梯安全管理条例](原文/长春市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L291) · [第 3 条 · 加强工作](条文补录1701.lean#L584) · [第 4 条 · 直接负责事项](条文补录801.lean#L791) · [第 5 条 · 规定要求核对](条文补录1401.lean#L663) · [第 6 条 · 鼓励事项](条文补录1501.lean#L586) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L650) · [第 8 条 · 义务](行为规范002.lean#L215) · [第 9 条 · 义务](行为规范002.lean#L219) · [第 10 条 · 数量下限](条文补录101.lean#L1141) · [第 11 条 · 义务](行为规范002.lean#L223) · [第 12 条 · 阶段义务](条文补录501.lean#L613) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 14 条 · 日数余量](条文补录002.lean#L1283) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L1145) · [第 16 条 · 按项核对明列禁止](条文补录9301.lean#L267) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 18 条 · 义务](行为规范002.lean#L227) · [第 19 条 · 期限余量](数值规则.lean#L716) · [第 20 条 · 分项义务](条文补录302.lean#L671) · [第 21 条 · 分句条件义务](条文补录601.lean#L1158) · [第 22 条 · 并列行为核对](条文补录2301.lean#L446) · [第 23 条 · 义务](行为规范002.lean#L231) · [第 24 条 · 条件义务](条文补录401.lean#L1562) · [第 25 条 · 分项禁止](条文补录302.lean#L689) · [第 26 条 · 并列原则核对](条文补录1401.lean#L676) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 28 条 · 分项义务](条文补录302.lean#L712) · [第 29 条 · 分句条件义务](条文补录601.lean#L1184) · [第 30 条 · 分句条件义务](条文补录601.lean#L1197) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 33 条 · 分项义务](条文补录302.lean#L733) · [第 34 条 · 清单禁止适用](条文补录2001.lean#L349) · [第 35 条 · 任一情形](条文补录002.lean#L1300) · [第 36 条 · 阶段义务](条文补录501.lean#L626) · [第 37 条 · 义务](行为规范002.lean#L235) · [第 38 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 39 条 · 前件合读与选择办理](条文补录15301.lean#L857) · [第 40 条 · 义务](行为规范002.lean#L239) · [第 41 条 · 义务](行为规范002.lean#L243) · [第 42 条 · 任一情形](条文补录002.lean#L1318) · [第 43 条 · 条件许可行为](条文补录901.lean#L415) · [第 44 条 · 制定文件](条文补录1601.lean#L1026) · [第 45 条 · 任一情形](条文补录002.lean#L1334) · [第 46 条 · 罚款区间](条文补录002.lean#L1351) · [第 47 条 · 罚款区间](条文补录002.lean#L1364) · [第 48 条 · 任一情形](条文补录002.lean#L1377) · [第 49 条 · 罚款区间](条文补录002.lean#L1399) · [第 50 条 · 任一情形](条文补录002.lean#L1415) · [第 51 条 · 任一情形](条文补录002.lean#L1435) · [第 52 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 53 条 · 何时开始施行](条文补录14203.lean#L596) |
| [长春市知识产权保护与促进条例](原文/长春市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录302.lean#L752) · [第 3 条 · 并列原则核对](条文补录1401.lean#L689) · [第 4 条 · 加强工作](条文补录1701.lean#L597) · [第 5 条 · 职责分工事项](条文补录801.lean#L806) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L1039) · [第 10 条 · 义务](行为规范002.lean#L250) · [第 11 条 · 义务](行为规范002.lean#L254) · [第 12 条 · 义务](行为规范002.lean#L258) · [第 13 条 · 义务](行为规范002.lean#L262) · [第 14 条 · 条件许可行为](条文补录901.lean#L428) · [第 15 条 · 义务](行为规范002.lean#L266) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 17 条 · 义务](行为规范002.lean#L270) · [第 18 条 · 可选行为记录](条文补录14810.lean#L12) · [第 19 条 · 义务](行为规范002.lean#L274) · [第 20 条 · 义务](行为规范002.lean#L278) · [第 21 条 · 义务](行为规范002.lean#L282) · [第 22 条 · 义务](行为规范002.lean#L286) · [第 23 条 · 义务](行为规范002.lean#L290) · [第 24 条 · 义务](行为规范002.lean#L294) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 26 条 · 义务](行为规范002.lean#L298) · [第 27 条 · 义务](行为规范002.lean#L302) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 29 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 31 条 · 并列四项任务](条文补录1101.lean#L1066) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L628) · [第 34 条 · 义务](行为规范002.lean#L306) · [第 35 条 · 义务](行为规范002.lean#L310) · [第 36 条 · 鼓励事项](条文补录1501.lean#L642) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1065) · [第 38 条 · 义务](行为规范002.lean#L314) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 40 条 · 义务](行为规范002.lean#L318) · [第 41 条 · 义务](行为规范002.lean#L322) · [第 42 条 · 义务](行为规范002.lean#L326) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 44 条 · 义务](行为规范002.lean#L330) · [第 45 条 · 并列五项任务](条文补录1101.lean#L1092) · [第 46 条 · 义务](行为规范002.lean#L334) · [第 47 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L713) · [50](施行日期.lean#L1) |
| [长春市统计管理条例](原文/长春市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L300) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 3 条 · 地域和事项](条文补录302.lean#L911) · [第 4 条 · 职责分工事项](条文补录801.lean#L851) · [第 5 条 · 加强工作](条文补录1701.lean#L623) · [第 6 条 · 加强工作](条文补录1701.lean#L636) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 8 条 · 分项禁止](条文补录302.lean#L927) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 11 条 · 义务](行为规范002.lean#L391) · [第 12 条 · 机构身份与应办事项记录](条文补录14809.lean#L82) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L337) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 15 条 · 加强工作](条文补录1701.lean#L649) · [第 16 条 · 周期办理](条文补录1201.lean#L663) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 19 条 · 义务](行为规范002.lean#L395) · [第 20 条 · 期限余量](数值规则.lean#L783) · [第 21 条 · 条件义务](条文补录401.lean#L1614) · [第 22 条 · 组织实施主体](条文补录2201.lean#L480) · [第 23 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [第 24 条 · 条件义务](条文补录401.lean#L1627) · [第 25 条 · 列举情形之一](条文补录302.lean#L947) · [第 26 条 · 会同办理](条文补录1201.lean#L676) · [第 27 条 · 可选办理方式](条文补录3101.lean#L292) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 29 条 · 义务](行为规范002.lean#L399) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 31 条 · 机构身份与可选事项记录](条文补录14809.lean#L100) · [第 32 条 · 条件义务](条文补录401.lean#L1640) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L793) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L1210) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 38 条 · 法律法规转致](条文补录1001.lean#L884) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 40 条 · 同句分段核对义务与可选行为](条文补录14811.lean#L12) · [第 41 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L590) · [第 43 条 · 数量下限](条文补录101.lean#L1211) · [第 44 条 · 如实提供](条文补录1201.lean#L702) · [第 45 条 · 会同办理](条文补录1201.lean#L715) · [第 46 条 · 同句分段核对可选行为与可选行为](条文补录14811.lean#L30) · [第 47 条 · 罚款上限](条文补录101.lean#L1229) · [第 48 条 · 罚款区间](条文补录002.lean#L1516) · [第 49 条 · 处分对象及实施权限核对](条文补录8701.lean#L75) · [第 50 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L96) · [第 51 条 · 何时开始施行](条文补录002.lean#L1536) |
| [长春市老年人权益保障条例](原文/长春市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录302.lean#L967) · [第 3 条 · 并列义务](条文补录401.lean#L1653) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L443) · [第 5 条 · 会同办理](条文补录1201.lean#L728) · [第 6 条 · 明示途径核对](条文补录2701.lean#L376) · [第 7 条 · 层级履行核对](条文补录4701.lean#L838) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 9 条 · 分句条件义务](条文补录601.lean#L1223) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 11 条 · 周期办理](条文补录1201.lean#L741) · [第 12 条 · 及时办理](条文补录1201.lean#L754) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 14 条 · 阶段义务](条文补录501.lean#L652) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 16 条 · 明文义务的履行记录](条文补录19201.lean#L28) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 19 条 · 鼓励事项](条文补录1501.lean#L740) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L351) · [第 21 条 · 制定编制主体](条文补录2201.lean#L493) · [第 22 条 · 年满周岁](条文补录101.lean#L1240) · [第 23 条 · 义务与禁止](条文补录601.lean#L1236) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L456) · [第 25 条 · 义务](行为规范001.lean#L201) · [第 26 条 · 分句条件义务](条文补录601.lean#L1249) · [第 27 条 · 阶段义务](条文补录501.lean#L665) · [第 28 条 · 明示途径核对](条文补录2701.lean#L389) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 30 条 · 义务](行为规范001.lean#L205) · [第 31 条 · 义务](行为规范001.lean#L209) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L469) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 34 条 · 鼓励事项](条文补录1501.lean#L754) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 36 条 · 禁止](行为规范001.lean#L213) · [第 37 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 39 条 · 条件许可行为](条文补录901.lean#L480) · [第 40 条 · 鼓励事项](条文补录1501.lean#L768) · [第 41 条 · 标准规范核对](条文补录1401.lean#L728) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L767) · [第 43 条 · 鼓励事项](条文补录1501.lean#L782) · [第 44 条 · 并列三项任务](条文补录1101.lean#L1352) · [第 45 条 · 条件义务](条文补录401.lean#L1666) · [第 46 条 · 乡镇和街道职责](条文补录701.lean#L482) · [第 47 条 · 鼓励事项](条文补录1501.lean#L796) · [第 48 条 · 层级履行核对](条文补录4701.lean#L853) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 50 条 · 主体权利行使](条文补录901.lean#L493) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 52 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L147) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 54 条 · 责令事项核对](条文补录2601.lean#L292) · [第 55 条 · 何时开始施行](条文补录14203.lean#L627) |
| [长春市肉品管理条例](原文/长春市肉品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L318) · [第 2 条 · 地域和事项](条文补录302.lean#L984) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 4 条 · 加强工作](条文补录1701.lean#L662) · [第 5 条 · 直接负责事项](条文补录801.lean#L866) · [第 6 条 · 阶段义务](条文补录501.lean#L678) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 10 条 · 周期办理](条文补录1201.lean#L780) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 12 条 · 禁止](行为规范002.lean#L406) · [第 13 条 · 符合要求核对](条文补录3801.lean#L152) · [第 14 条 · 明示办理主体与职责范围](条文补录27201.lean#L51) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 17 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L78) · [第 18 条 · 期限余量](数值规则.lean#L797) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L264) · [第 21 条 · 分句条件义务](条文补录601.lean#L1275) · [第 22 条 · 分项义务](条文补录302.lean#L1000) · [第 23 条 · 登记备案要求](条文补录2401.lean#L245) · [第 24 条 · 条件义务](条文补录401.lean#L1679) · [第 25 条 · 按引导语核对前两项义务](条文补录16301.lean#L368) · [第 26 条 · 分项义务](条文补录302.lean#L1020) · [第 27 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L74) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1365) · [第 29 条 · 数量下限](条文补录101.lean#L1253) · [第 30 条 · 数量下限](条文补录101.lean#L1265) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 32 条 · 立即办理](条文补录1201.lean#L793) · [第 33 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 34 条 · 罚款区间](条文补录002.lean#L1549) · [第 35 条 · 罚款区间](条文补录002.lean#L1563) · [第 36 条 · 罚款区间](条文补录002.lean#L1576) · [第 37 条 · 罚款区间](条文补录002.lean#L1589) · [第 38 条 · 罚款区间](条文补录002.lean#L1604) · [第 39 条 · 罚款区间](条文补录002.lean#L1620) · [第 40 条 · 罚款区间](条文补录002.lean#L1634) · [第 41 条 · 罚款区间](条文补录002.lean#L1647) · [第 42 条 · 罚款区间](条文补录002.lean#L1660) · [第 43 条 · 罚款区间](条文补录002.lean#L1673) · [第 44 条 · 罚款区间](条文补录002.lean#L1689) · [第 45 条 · 罚款区间](条文补录002.lean#L1705) · [第 46 条 · 罚款区间](条文补录002.lean#L1718) · [第 47 条 · 罚款区间](条文补录002.lean#L1731) · [第 48 条 · 罚款区间](条文补录002.lean#L1744) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 51 条 · 何时开始施行](条文补录002.lean#L1757) |
| [长春市节约用水条例](原文/长春市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录302.lean#L1039) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 4 条 · 并列原则核对](条文补录1401.lean#L741) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 8 条 · 层级履行核对](条文补录4701.lean#L868) · [第 9 条 · 决定审批主体](条文补录2201.lean#L506) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 12 条 · 文书及材料核对](条文补录3001.lean#L194) · [第 13 条 · 义务](行为规范002.lean#L413) · [第 14 条 · 期限余量](数值规则.lean#L811) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L325) · [第 16 条 · 工作日数余量](条文补录002.lean#L1770) · [第 17 条 · 条件义务](条文补录401.lean#L1692) · [第 18 条 · 条件义务](条文补录401.lean#L1705) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 23 条 · 工作日数余量](条文补录002.lean#L1785) · [第 24 条 · 阶段义务](条文补录501.lean#L691) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L806) · [第 26 条 · 条件义务](条文补录401.lean#L1718) · [第 27 条 · 加强工作](条文补录1701.lean#L675) · [第 28 条 · 义务](行为规范002.lean#L417) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 31 条 · 条件义务](条文补录401.lean#L1731) · [第 32 条 · 可选办理方式](条文补录3101.lean#L306) · [第 33 条 · 鼓励事项](条文补录1501.lean#L810) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L608) · [第 36 条 · 条件义务](条文补录401.lean#L1744) · [第 37 条 · 政策表述与资格](条文补录1901.lean#L867) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L364) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L1208) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 41 条 · 层级履行核对](条文补录4701.lean#L883) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L1221) · [第 43 条 · 罚款区间](条文补录002.lean#L1800) · [第 44 条 · 罚款区间](条文补录002.lean#L1813) · [第 45 条 · 罚款区间](条文补录002.lean#L1826) · [第 46 条 · 倍数罚款](条文补录101.lean#L1276) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 48 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 49 条 · 何时开始施行](条文补录14203.lean#L641) |
| [长春市节约能源条例](原文/长春市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和事项](条文补录302.lean#L1056) · [第 3 条 · 并列原则核对](条文补录1401.lean#L754) · [第 4 条 · 职责分工事项](条文补录801.lean#L881) · [第 5 条 · 鼓励支持职责核对](条文补录2801.lean#L819) · [第 6 条 · 并列行为核对](条文补录2301.lean#L474) · [第 7 条 · 义务](行为规范001.lean#L220) · [第 8 条 · 清单义务适用](条文补录2001.lean#L363) · [第 9 条 · 义务](行为规范001.lean#L224) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 12 条 · 义务](行为规范001.lean#L228) · [第 13 条 · 义务](行为规范001.lean#L232) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 15 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 16 条 · 周期办理](条文补录1201.lean#L806) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L340) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L832) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 23 条 · 责令事项核对](条文补录2601.lean#L306) · [第 24 条 · 罚款上限](条文补录101.lean#L1290) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 27 条 · 何时开始施行](条文补录14203.lean#L655) |
| [长春市轨道交通管理条例](原文/长春市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域和事项](条文补录302.lean#L1088) · [第 3 条 · 并列原则核对](条文补录1401.lean#L767) · [第 4 条 · 义务](行为规范002.lean#L447) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 6 条 · 并列义务](条文补录401.lean#L1770) · [第 7 条 · 制定编制主体](条文补录2201.lean#L519) · [第 8 条 · 适用语境与履行义务](条文补录14818.lean#L45) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 10 条 · 组织实施主体](条文补录2201.lean#L532) · [第 11 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 12 条 · 明示同意或批准门槛核对](条文补录6901.lean#L25) · [第 13 条 · 并列义务](条文补录401.lean#L1783) · [第 14 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 16 条 · 规定要求核对](条文补录1401.lean#L780) · [第 17 条 · 义务](行为规范002.lean#L451) · [第 18 条 · 普遍禁止](条文补录701.lean#L495) · [第 19 条 · 条件义务](条文补录401.lean#L1796) · [第 20 条 · 条件义务](条文补录401.lean#L1809) · [第 21 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 22 条 · 指定事件之后的办理记录](条文补录14806.lean#L10) · [第 23 条 · 义务](行为规范002.lean#L455) · [第 24 条 · 义务](行为规范002.lean#L459) · [第 25 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L96) · [第 26 条 · 义务](行为规范002.lean#L463) · [第 27 条 · 义务](行为规范002.lean#L467) · [第 28 条 · 批准或同意等前提](条文补录501.lean#L704) · [第 29 条 · 义务与禁止](条文补录601.lean#L1301) · [第 30 条 · 分句条件义务](条文补录601.lean#L1314) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 32 条 · 禁止行为](条文补录002.lean#L1852) · [第 33 条 · 分项禁止](条文补录302.lean#L1104) · [第 34 条 · 义务和义务分句分别核对](条文补录10301.lean#L140) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L385) · [第 36 条 · 机构身份与应办事项记录](条文补录14809.lean#L118) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 39 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 40 条 · 立即办理](条文补录1201.lean#L819) · [第 41 条 · 对字限定与同案行为核对](条文补录14802.lean#L11) · [第 42 条 · 会同办理](条文补录1201.lean#L832) · [第 43 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 46 条 · 分句条件义务](条文补录601.lean#L1340) · [第 47 条 · 适用语境与履行义务](条文补录14818.lean#L62) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 49 条 · 任一情形](条文补录002.lean#L1876) · [第 50 条 · 任一情形](条文补录002.lean#L1891) · [第 51 条 · 罚款上限](条文补录101.lean#L1302) · [第 52 条 · 同版引款前件](条文补录10201.lean#L48) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 54 条 · 罚款区间](条文补录002.lean#L1906) · [第 55 条 · 罚款区间](数值规则.lean#L825) · [第 56 条 · 处分对象及认定核对](条文补录14805.lean#L29) · [第 57 条 · 何时开始施行](条文补录48102.lean#L14) |
| [长春市辽河流域协同保护条例](原文/长春市辽河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d) | 22 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L731) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 义务](行为规范002.lean#L474) · [第 4 条 · 直接负责事项](条文补录801.lean#L911) · [第 5 条 · 与字限定与同案行为核对](条文补录8101.lean#L206) · [第 6 条 · 当时履责分支核对](条文补录3701.lean#L502) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 9 条 · 义务](行为规范002.lean#L478) · [第 10 条 · 义务](行为规范002.lean#L482) · [第 11 条 · 制度建立和完善分项核对](条文补录7201.lean#L146) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 13 条 · 义务](行为规范002.lean#L486) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 15 条 · 组织职责核对](条文补录2801.lean#L949) · [第 16 条 · 条件义务](条文补录401.lean#L1822) · [第 17 条 · 并列四项任务](条文补录1101.lean#L1443) · [第 18 条 · 适用语境与履行义务](条文补录14818.lean#L79) · [第 19 条 · 并列三项任务](条文补录1101.lean#L1456) · [第 20 条 · 办理程度核对](条文补录2501.lean#L403) · [第 21 条 · 法律法规转致](条文补录1001.lean#L1014) · [第 22 条 · 何时开始施行](条文补录002.lean#L1919) |
| [长春市邮政条例](原文/长春市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域和事项](条文补录302.lean#L1128) · [第 3 条 · 直接负责事项](条文补录801.lean#L926) · [第 4 条 · 并列行为核对](条文补录2301.lean#L488) · [第 5 条 · 直接负责事项](条文补录801.lean#L941) · [第 6 条 · 并列义务](条文补录402.lean#L15) · [第 7 条 · 标准规范核对](条文补录1401.lean#L793) · [第 8 条 · 阶段义务](条文补录501.lean#L717) · [第 9 条 · 义务](行为规范002.lean#L493) · [第 10 条 · 数量下限](条文补录101.lean#L1313) · [第 11 条 · 必经手续要求](条文补录3501.lean#L111) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L285) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 14 条 · 条件义务](条文补录402.lean#L28) · [第 15 条 · 义务](行为规范002.lean#L497) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L215) · [第 17 条 · 义务](行为规范002.lean#L501) · [第 18 条 · 义务](行为规范002.lean#L505) · [第 19 条 · 条件义务](条文补录402.lean#L41) · [第 20 条 · 分项禁止](条文补录302.lean#L1144) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 23 条 · 义务](行为规范002.lean#L509) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 26 条 · 同句分段核对可选行为与义务](条文补录14811.lean#L48) · [第 27 条 · 为字限定与同案行为核对](条文补录8101.lean#L221) · [第 28 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 29 条 · 期限余量](数值规则.lean#L838) · [第 30 条 · 限期指令核对](条文补录2601.lean#L320) · [第 31 条 · 罚款区间](条文补录002.lean#L1932) · [第 32 条 · 罚款区间](条文补录002.lean#L1946) · [第 33 条 · 罚款区间](条文补录002.lean#L1960) · [第 34 条 · 罚款区间](条文补录002.lean#L1974) · [第 35 条 · 罚款区间](条文补录002.lean#L1987) · [第 36 条 · 罚款区间](条文补录002.lean#L2000) · [第 37 条 · 追责前提及认定核对](条文补录13701.lean#L245) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 39 条 · 何时开始施行](条文补录14203.lean#L669) |
| [长春市饮用水水源保护条例](原文/长春市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录302.lean#L1180) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 4 条 · 并列原则核对](条文补录1401.lean#L832) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1338) · [第 6 条 · 直接负责事项](条文补录801.lean#L1001) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 8 条 · 鼓励职责核对](条文补录2801.lean#L975) · [第 9 条 · 会同办理](条文补录1201.lean#L923) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 13 条 · 普遍禁止](条文补录701.lean#L521) · [第 14 条 · 加强工作](条文补录1701.lean#L740) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 17 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 18 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 19 条 · 明列经办方与办理记录](条文补录15001.lean#L12) · [第 20 条 · 分项义务](条文补录302.lean#L1196) · [第 21 条 · 组织开展职责核对](条文补录2801.lean#L988) · [第 22 条 · 按项核对明列禁止](条文补录9301.lean#L335) · [第 23 条 · 分项禁止](条文补录302.lean#L1215) · [第 24 条 · 加强工作](条文补录1701.lean#L753) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 26 条 · 义务](行为规范002.lean#L581) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 28 条 · 机构身份与应办事项记录](条文补录13401.lean#L100) · [第 29 条 · 职责分工事项](条文补录801.lean#L1016) · [第 30 条 · 制定文件](条文补录1601.lean#L1351) · [第 31 条 · 罚款区间](数值规则.lean#L893) · [第 32 条 · 罚款区间](条文补录002.lean#L2058) · [第 33 条 · 罚款区间](条文补录002.lean#L2074) · [第 34 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 35 条 · 罚款区间](条文补录002.lean#L2087) · [第 36 条 · 罚款区间](条文补录002.lean#L2100) · [第 37 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L45) · [第 38 条 · 任一情形](条文补录002.lean#L2113) · [第 39 条 · 任一情形](条文补录002.lean#L2130) · [第 40 条 · 倍数罚款](条文补录101.lean#L1340) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 42 条 · 罚款区间](条文补录002.lean#L2145) · [第 43 条 · 任一情形](条文补录002.lean#L2158) · [第 44 条 · 何时开始施行](条文补录14203.lean#L697) |
| [长春莲花山生态旅游度假区管理条例](原文/长春莲花山生态旅游度假区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 5 条 · 清单职权适用](条文补录2001.lean#L391) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 7 条 · 主体许可行为](条文补录901.lean#L519) · [第 8 条 · 阶段禁止](条文补录501.lean#L795) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 10 条 · 阶段义务](条文补录501.lean#L808) · [第 11 条 · 条件义务](条文补录402.lean#L132) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 13 条 · 义务](行为规范002.lean#L588) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L441) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L1145) · [第 18 条 · 阶段义务](条文补录501.lean#L821) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 20 条 · 协调关系核对](条文补录2701.lean#L454) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L108) · [第 22 条 · 禁止行为](条文补录002.lean#L2175) · [第 23 条 · 义务](行为规范002.lean#L592) · [第 24 条 · 义务](行为规范002.lean#L596) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 26 条 · 鼓励事项](条文补录1501.lean#L838) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L376) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 29 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L192) · [第 30 条 · 单独分句中的选择办理](条文补录16401.lean#L245) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 33 条 · 何时开始施行](条文补录002.lean#L2200) |
| [长春市农作物秸秆露天禁烧和综合利用管理条例](原文/长春市农作物秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600aed0563053) | 待核 | [原文第 76 行](原文/长春市农作物秸秆露天禁烧和综合利用管理条例.md?plain=1#L76) · [节选 · 行为要求](条文节选.lean#L8) |
| [长春市文明行为促进条例](原文/长春市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278b4b56674b6) | 待核 | [原文第 43 行](原文/长春市文明行为促进条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L33) |
| [长春市物业管理条例](原文/长春市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b34d642610ce) | 待核 | [原文第 43 行](原文/长春市物业管理条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L53) |
