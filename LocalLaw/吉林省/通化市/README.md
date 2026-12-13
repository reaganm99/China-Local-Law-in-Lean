# 通化市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 863 / 863 个可计条号，其中 845 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [通化市人参产业高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391)

索引公布日 2024-06-03，施行日 2024-08-01。

> 第十一条　市、县两级农业农村主管部门应当依托科研院所、高等院校开展人参种质资源收集、精准鉴定、核心种质研究和优质资源的保护利用工作；对人参良种选育、种苗繁育、标准化种植等进行指导服务。

[第 11 条 · 农业农村主管部门分工 · 查看 Lean 形式化](通化市人参产业高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村主管部门分工。市、县两级农业农村主管部门承担条文所列指导服务。 -/
inductive GinsengDepartmentLevel where
  | city | county | township
def article11GuidanceLevel : GinsengDepartmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem article11_county_department : article11GuidanceLevel .county = true := by decide

example : article11GuidanceLevel .city = true := by decide
example : article11GuidanceLevel .township = false := by decide
```

</details>

> 第十四条　市、县两级农业农村、林业主管部门应当指导人参生产经营者掌握人参重大病、虫、鼠、冻等危害的特点和规律，落实防控措施，提升防控水平。
> 人参生产经营者应当按照相关规定，合理使用投入品，科学开展人参病虫害防治。

[第 14 条 · 主管部门指导分工 · 查看 Lean 形式化](通化市人参产业高质量发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门指导分工。市、县两级农业农村和林业主管部门承担条文所列指导职责。 -/
inductive GinsengAuthorityLevel where
  | city | county | township
inductive GinsengAuthoritySector where
  | agriculture | forestry | transport
def article14Guidance (level : GinsengAuthorityLevel) (sector : GinsengAuthoritySector) : Bool :=
  match level, sector with
  | .township, _ | _, .transport => false
  | _, _ => true

theorem article14_county_forestry : article14Guidance .county .forestry = true := by decide

example : article14Guidance .city .agriculture = true := by decide
example : article14Guidance .county .transport = false := by decide
```

</details>

> 第十六条　积极推进人参药食同源科技研发，鼓励、支持企业和个人与科研机构、高等院校联合研究新技术、新工艺，开发以人参为原料的药品、保健食品、食品、化妆品等产品，延长人参产业链，增加人参产品附加值。

[第 16 条 · 联合研究的合作主体 · 查看 Lean 形式化](通化市人参产业高质量发展条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合研究的合作主体。条例鼓励、支持企业和个人与科研机构或高等院校联合研究。 -/
inductive GinsengApplicant where
  | enterprise | individual | publicAuthority
inductive GinsengResearchPartner where
  | researchInstitute | university | tradeAssociation
def article16Collaboration (applicant : GinsengApplicant) (partner : GinsengResearchPartner) : Bool :=
  match applicant, partner with
  | .publicAuthority, _ | _, .tradeAssociation => false
  | _, _ => true

theorem article16_individual_university : article16Collaboration .individual .university = true := by decide

example : article16Collaboration .enterprise .researchInstitute = true := by decide
example : article16Collaboration .enterprise .tradeAssociation = false := by decide
```

</details>

> 第二十六条　市、县两级人民政府对为通化人参产业高质量发展做出突出贡献的单位和人员，依法授予荣誉称号，给予相应的奖励。

[第 26 条 · 荣誉称号与奖励 · 查看 Lean 形式化](通化市人参产业高质量发展条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 荣誉称号与奖励。市、县两级政府依法向突出贡献的单位或人员授予荣誉并给予奖励。 -/
inductive GinsengAwardAuthority where
  | city | county | township
def article26Reward (level : GinsengAwardAuthority) (outstandingContribution : Bool) : Bool :=
  match level with
  | .city | .county => outstandingContribution
  | .township => false

theorem article26_county_reward : article26Reward .county true = true := by decide

example : article26Reward .city true = true := by decide
example : article26Reward .county false = false := by decide
```

</details>

### [通化市人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef)

索引公布日 2019-12-04，施行日 2020-01-01。

> 第五条　人才工作综合主管部门负责人才发展的统筹规划、政策制定、协调督促和服务保障等工作。
> 人社、发改、教育、科技、文旅、卫健、工信、公安、财政、住建、农业农村等相关职能部门按照职责做好人才工作。
> 工会、共青团、妇女联合会、科学技术协会、文学艺术界联合会、工商业联合会等人民团体以及行业协会等应当发挥自身优势，联系和服务各类人才，做好相关领域的人才工作。

[第 5 条 · 相关职能部门 · 查看 Lean 形式化](通化市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关职能部门。职能部门按职责做好相关人才工作。 -/
def departmentTalentDuty (functionalDepartment withinRemit : Bool) : Bool :=
  functionalDepartment && withinRemit

theorem departmentDutyWithinRemit (withinRemit : Bool) :
    departmentTalentDuty true withinRemit = withinRemit := rfl

example : departmentTalentDuty true true = true := rfl
example : departmentTalentDuty true false = false := rfl
```

</details>

> 第十八条　人才引进应当突出经济社会发展需求导向，不受户籍、地域、身份、学历、人事关系等制约，促进人才资源合理流动和有效配置，提高人才开发使用效益。

[第 18 条 · 人才引进 · 查看 Lean 形式化](通化市人才发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才引进。户籍、地域、身份、学历和人事关系不得制约人才引进。 -/
def freeOfListedTalentConstraints (household region status education personnel : Bool) : Bool :=
  !(household || region || status || education || personnel)

theorem listedConstraintDisqualifies (household region status personnel : Bool) :
    freeOfListedTalentConstraints household region status true personnel = false := by
  cases household <;> cases region <;> cases status <;> rfl

example : freeOfListedTalentConstraints false false false false false = true := rfl
example : freeOfListedTalentConstraints false true false false false = false := rfl
```

</details>

### [通化市人民代表大会常务委员会主任会议工作规则](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e)

索引公布日 2024-04-02，施行日 2024-04-02。

> 第七条　主任会议的议题，由秘书长或者秘书长委托的副秘书长综合主任会议组成人员、专门委员会和常务委员会办事机构、工作机构的意见，提出建议，报请主任或者主任委托主持会议的副主任确定。

[第 7 条 · 议题提出与确定 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议题提出与确定。秘书长或受委托的副秘书长综合规定各方意见提出建议，报主任或受委托主持的副主任确定。 -/
def agendaDetermination (secretary : Bool) (delegatedDeputy : Bool) (adviceCombined : Bool) (proposal : Bool) (director : Bool) (delegatedChair : Bool) : Bool :=
  (secretary || delegatedDeputy) && adviceCombined && proposal && (director || delegatedChair)

theorem agendaDeterminationSpec (secretary : Bool) (delegatedDeputy : Bool) (adviceCombined : Bool) (proposal : Bool) (director : Bool) (delegatedChair : Bool) :
    agendaDetermination secretary delegatedDeputy adviceCombined proposal director delegatedChair = ((secretary || delegatedDeputy) && adviceCombined && proposal && (director || delegatedChair)) := rfl

example : agendaDetermination false true true true false true = true := by decide
example : agendaDetermination false false true true true false = false := by decide
```

</details>

> 第十五条　讨论或者确定市人民代表大会会议的其他准备事项。

[第 15 条 · 市人民代表大会会议筹备 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会会议筹备。讨论或者确定市人民代表大会会议的其他准备事项。 -/
def otherCongressPreparation (otherCongressMeetingPreparation : Bool) (discussed : Bool) (determined : Bool) : Bool :=
  otherCongressMeetingPreparation && (discussed || determined)

theorem otherCongressPreparationSpec (otherCongressMeetingPreparation : Bool) (discussed : Bool) (determined : Bool) :
    otherCongressPreparation otherCongressMeetingPreparation discussed determined = (otherCongressMeetingPreparation && (discussed || determined)) := rfl

example : otherCongressPreparation true false true = true := by decide
example : otherCongressPreparation false true true = false := by decide
```

</details>

> 第二十二条　可以在常务委员会组成人员中提出常务委员会代表资格审查委员会主任委员、副主任委员和委员人选名单草案，提请常务委员会任免。

[第 22 条 · 代表资格审查委员会人选 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表资格审查委员会人选。主任会议可从常委会组成人员中提出三类人选，任免由常委会办理 -/
def maySubmitNomination (chairIsMember viceChairsAreMembers nomineesAreMembers : Bool) : Bool :=
  chairIsMember && viceChairsAreMembers && nomineesAreMembers

theorem nomination_requires_committee_members
    (chair vice members : Bool) :
    maySubmitNomination chair vice members = true ↔
      chair = true ∧ vice = true ∧ members = true := by
  cases chair <;> cases vice <;> cases members <;> decide

example : maySubmitNomination true true true = true := by decide
example : maySubmitNomination true false true = false := by decide
```

</details>

> 第二十三条　研究处理常务委员会会议审议中提出的意见。

[第 23 条 · 常务委员会会议审议意见 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会会议审议意见。研究处理常务委员会会议审议中提出的意见。 -/
def deliberationOpinionHandling (raisedDuringStandingCommitteeDeliberation : Bool) (studied : Bool) (handled : Bool) : Bool :=
  raisedDuringStandingCommitteeDeliberation && studied && handled

theorem deliberationOpinionHandlingSpec (raisedDuringStandingCommitteeDeliberation : Bool) (studied : Bool) (handled : Bool) :
    deliberationOpinionHandling raisedDuringStandingCommitteeDeliberation studied handled = (raisedDuringStandingCommitteeDeliberation && studied && handled) := rfl

example : deliberationOpinionHandling true true true = true := by decide
example : deliberationOpinionHandling false true true = false := by decide
```

</details>

> 第二十九条　可以同意提案人在交付表决前要求撤回已经列入常务委员会会议议程的议案。

[第 29 条 · 撤回已列入常委会会议议程的议案 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤回已列入常委会会议议程的议案。主任会议可在议案交付表决前同意提案人的撤回要求 -/
def mayConsentToWithdrawal (onAgenda beforeSubmissionForVote requestedByProposer : Bool) : Bool :=
  onAgenda && beforeSubmissionForVote && requestedByProposer

theorem withdrawal_requires_agenda_and_request
    (onAgenda beforeVote requested : Bool) :
    mayConsentToWithdrawal onAgenda beforeVote requested = true ↔
      onAgenda = true ∧ beforeVote = true ∧ requested = true := by
  cases onAgenda <;> cases beforeVote <;> cases requested <;> decide

example : mayConsentToWithdrawal true true true = true := by decide
example : mayConsentToWithdrawal true false true = false := by decide
```

</details>

> 第三十二条　将常务委员会会议对各项报告的审议意见，交报告机关研究处理。

[第 32 条 · 报告审议意见交办 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告审议意见交办。将常务委员会会议对报告的审议意见交报告机关研究处理。 -/
def reportOpinionReferral (standingCommitteeOpinionOnReport : Bool) (referredToReportingBody : Bool) (forStudyAndHandling : Bool) : Bool :=
  standingCommitteeOpinionOnReport && referredToReportingBody && forStudyAndHandling

theorem reportOpinionReferralSpec (standingCommitteeOpinionOnReport : Bool) (referredToReportingBody : Bool) (forStudyAndHandling : Bool) :
    reportOpinionReferral standingCommitteeOpinionOnReport referredToReportingBody forStudyAndHandling = (standingCommitteeOpinionOnReport && referredToReportingBody && forStudyAndHandling) := rfl

example : reportOpinionReferral true true true = true := by decide
example : reportOpinionReferral true false true = false := by decide
```

</details>

> 第三十四条　讨论、决定常务委员会执法检查、视察、调查、专题询问等方案，组织市人民代表大会有关专门委员会和常务委员会办事机构、工作机构实施。

[第 34 条 · 监督工作方案 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督工作方案。讨论、决定常务委员会执法检查、视察、调查、专题询问等方案，并组织有关专门委员会及办事机构、工作机构实施。 -/
def oversightPlanHandling (standingCommitteeOversightPlan : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) : Bool :=
  standingCommitteeOversightPlan && discussed && decided && relevantCommittees && offices && workingBodies

theorem oversightPlanHandlingSpec (standingCommitteeOversightPlan : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) :
    oversightPlanHandling standingCommitteeOversightPlan discussed decided relevantCommittees offices workingBodies = (standingCommitteeOversightPlan && discussed && decided && relevantCommittees && offices && workingBodies) := rfl

example : oversightPlanHandling true true true true true true = true := by decide
example : oversightPlanHandling true true true true false true = false := by decide
```

</details>

> 第三十六条　指导、协调市人民代表大会各专门委员会的日常工作。听取各专门委员会关于年度工作计划和重要工作的汇报。

[第 36 条 · 市人大各专门委员会工作 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大各专门委员会工作。指导、协调各专门委员会日常工作，并听取年度工作计划和重要工作的汇报。 -/
def specialCommitteeWork (routineWorkGuided : Bool) (routineWorkCoordinated : Bool) (annualPlansHeard : Bool) (importantWorkHeard : Bool) : Bool :=
  routineWorkGuided && routineWorkCoordinated && annualPlansHeard && importantWorkHeard

theorem specialCommitteeWorkSpec (routineWorkGuided : Bool) (routineWorkCoordinated : Bool) (annualPlansHeard : Bool) (importantWorkHeard : Bool) :
    specialCommitteeWork routineWorkGuided routineWorkCoordinated annualPlansHeard importantWorkHeard = (routineWorkGuided && routineWorkCoordinated && annualPlansHeard && importantWorkHeard) := rfl

example : specialCommitteeWork true true true true = true := by decide
example : specialCommitteeWork true true true false = false := by decide
```

</details>

> 第三十七条　讨论、决定以常务委员会名义召开的会议的方案，组织市人民代表大会有关专门委员会和常务委员会办事机构、工作机构实施。

[第 37 条 · 常务委员会名义召开的会议方案 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会名义召开的会议方案。讨论、决定会议方案，组织有关专门委员会和常务委员会办事机构、工作机构实施。 -/
def meetingPlanHandling (inStandingCommitteeName : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) : Bool :=
  inStandingCommitteeName && discussed && decided && relevantCommittees && offices && workingBodies

theorem meetingPlanHandlingSpec (inStandingCommitteeName : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) :
    meetingPlanHandling inStandingCommitteeName discussed decided relevantCommittees offices workingBodies = (inStandingCommitteeName && discussed && decided && relevantCommittees && offices && workingBodies) := rfl

example : meetingPlanHandling true true true true true true = true := by decide
example : meetingPlanHandling false true true true true true = false := by decide
```

</details>

> 第三十九条　组织市人民代表大会有关专门委员会和常务委员会办事机构办理省人民代表大会常务委员会交付办理的事项。

[第 39 条 · 省人大常委会交付事项 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人大常委会交付事项。组织市人大有关专门委员会和常务委员会办事机构办理交付事项。 -/
def provinciallyAssignedBusiness (assignedByProvincialStandingCommittee : Bool) (relevantMunicipalCommittees : Bool) (organizedStandingCommitteeOffices : Bool) : Bool :=
  assignedByProvincialStandingCommittee && relevantMunicipalCommittees && organizedStandingCommitteeOffices

theorem provinciallyAssignedBusinessSpec (assignedByProvincialStandingCommittee : Bool) (relevantMunicipalCommittees : Bool) (organizedStandingCommitteeOffices : Bool) :
    provinciallyAssignedBusiness assignedByProvincialStandingCommittee relevantMunicipalCommittees organizedStandingCommitteeOffices = (assignedByProvincialStandingCommittee && relevantMunicipalCommittees && organizedStandingCommitteeOffices) := rfl

example : provinciallyAssignedBusiness true true true = true := by decide
example : provinciallyAssignedBusiness true true false = false := by decide
```

</details>

> 第四十条　讨论、决定常务委员会机关建设的重要事项。

[第 40 条 · 常务委员会机关建设 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会机关建设。讨论、决定常务委员会机关建设的重要事项。 -/
def institutionBuildingDecision (standingCommitteeInstitutionBuilding : Bool) (important : Bool) (discussed : Bool) (decided : Bool) : Bool :=
  standingCommitteeInstitutionBuilding && important && discussed && decided

theorem institutionBuildingDecisionSpec (standingCommitteeInstitutionBuilding : Bool) (important : Bool) (discussed : Bool) (decided : Bool) :
    institutionBuildingDecision standingCommitteeInstitutionBuilding important discussed decided = (standingCommitteeInstitutionBuilding && important && discussed && decided) := rfl

example : institutionBuildingDecision true true true true = true := by decide
example : institutionBuildingDecision true false true true = false := by decide
```

</details>

> 第四十一条　处理常务委员会的其他重要日常工作。

[第 41 条 · 常务委员会其余日常工作 · 查看 Lean 形式化](通化市人民代表大会常务委员会主任会议工作规则.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会其余日常工作。处理常务委员会的其他重要日常工作。 -/
def otherRoutineBusiness (standingCommitteeRoutineWork : Bool) (other : Bool) (important : Bool) (handled : Bool) : Bool :=
  standingCommitteeRoutineWork && other && important && handled

theorem otherRoutineBusinessSpec (standingCommitteeRoutineWork : Bool) (other : Bool) (important : Bool) (handled : Bool) :
    otherRoutineBusiness standingCommitteeRoutineWork other important handled = (standingCommitteeRoutineWork && other && important && handled) := rfl

example : otherRoutineBusiness true true true true = true := by decide
example : otherRoutineBusiness true true false true = false := by decide
```

</details>

### [通化市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677)

索引公布日 2024-04-02，施行日 2024-04-02。

> 第十七条　提请常务委员会会议审议的议案，应当在会议召开十日前提交常务委员会。
> 临时召集的常务委员会会议不适用前款规定。
> 向常务委员会提出议案，应当同时提出议案文本和说明。

[第 17 条 · 常委会议案提交期限和随附材料 · 查看 Lean 形式化](通化市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会议案提交期限和随附材料。临时召集的会议免于十日前的提交期限，议案文本与说明仍须同时提交。 -/
def ProposalSubmissionCompliant (temporary hasText hasExplanation : Bool)
    (daysBefore : Nat) : Prop :=
  (temporary = true ∨ 10 ≤ daysBefore) ∧ hasText = true ∧ hasExplanation = true

theorem shortNoticeWithMaterialsIffTemporary (temporary : Bool) (daysBefore : Nat)
    (hShort : daysBefore < 10) :
    ProposalSubmissionCompliant temporary true true daysBefore ↔ temporary = true := by
  constructor
  · intro h
    rcases h.1 with hTemporary | hDeadline
    · exact hTemporary
    · exact False.elim (Nat.not_lt_of_ge hDeadline hShort)
  · intro h
    exact ⟨Or.inl h, rfl, rfl⟩

example : ProposalSubmissionCompliant true true true 9 := by
  unfold ProposalSubmissionCompliant
  decide

example : ¬ ProposalSubmissionCompliant true true false 9 := by
  unfold ProposalSubmissionCompliant
  decide
```

</details>

> 第二十二条　提请批准的国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，也可以同时交其他有关的专门委员会审查，由财政经济委员会向常务委员会会议提出审查结果的报告。有关专门委员会的审查意见印发常务委员会会议。
> 国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查。

[第 22 条 · 财经委员会的初步审查期限与送交对象 · 查看 Lean 形式化](通化市人民代表大会常务委员会议事规则.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财经委员会的初步审查期限与送交对象。适用的草案应当在常委会全体会议审查三十日前交财政经济委员会初步审查。 -/
def PreliminaryReviewSubmissionCompliant (daysBefore : Nat)
    (sentToFinanceCommittee : Bool) : Prop :=
  30 ≤ daysBefore ∧ sentToFinanceCommittee = true

theorem lateOrMissingFinanceSubmission (daysBefore : Nat) (sentToFinanceCommittee : Bool) :
    ¬ PreliminaryReviewSubmissionCompliant daysBefore sentToFinanceCommittee ↔
      daysBefore < 30 ∨ sentToFinanceCommittee = false := by
  unfold PreliminaryReviewSubmissionCompliant
  cases sentToFinanceCommittee <;> simp [Nat.not_le]

example : PreliminaryReviewSubmissionCompliant 30 true := by
  unfold PreliminaryReviewSubmissionCompliant
  decide

example : ¬ PreliminaryReviewSubmissionCompliant 30 false := by
  unfold PreliminaryReviewSubmissionCompliant
  decide

example : ¬ PreliminaryReviewSubmissionCompliant 29 true := by
  unfold PreliminaryReviewSubmissionCompliant
  decide
```

</details>

### [通化市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7)

索引公布日 2024-04-02，施行日 2024-04-02。

> 第三十四条　全市国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。

[第 34 条 · 计划和预算的部分调整 · 查看 Lean 形式化](通化市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划和预算的部分调整。经市人大批准的计划或预算在执行中必须作部分调整时，由市政府提请市人大常委会审查和批准。 -/
def requiresStandingCommitteeReview (approved inExecution necessaryPartialAdjustment : Bool) : Bool :=
  approved && inExecution && necessaryPartialAdjustment

theorem approvedAdjustmentRequiresSubmission (approved : Bool) :
    requiresStandingCommitteeReview approved true true = approved := by
  cases approved <;> rfl

example : requiresStandingCommitteeReview true true true = true := rfl
example : requiresStandingCommitteeReview true true false = false := rfl
```

</details>

### [通化市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5)

索引公布日 2026-03-25，施行日 2026-05-01。

> 第三十八条　通过招投标方式选聘物业服务人，评标委员会应当由招标人代表和物业管理方面的专家组成，成员为五人以上的单数，其中招标人代表以外的物业管理方面的专家不得少于成员总数的三分之二，与投标人有利害关系的人，不得进入相关项目的评标委员会。

[第 38 条 · 通过招投标方式选聘物业服务人时的评标委员会组成 · 查看 Lean 形式化](通化市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通过招投标方式选聘物业服务人时的评标委员会组成。成员仅由招标人代表和物业管理专家组成，总数为五人以上的单数，招标人代表以外的物业管理专家至少占三分之二，且成员均与投标人无利害关系。 -/
def committeeCompliant (members outsideExperts : Nat)
    (eligibleCategories noConflict : Bool) : Prop :=
  eligibleCategories = true ∧ noConflict = true ∧
    5 ≤ members ∧ members % 2 = 1 ∧ 2 * members ≤ 3 * outsideExperts

theorem committee_invalid_below_expert_ratio
    (members outsideExperts : Nat) (eligibleCategories noConflict : Bool)
    (shortfall : 3 * outsideExperts < 2 * members) :
    ¬ committeeCompliant members outsideExperts eligibleCategories noConflict := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.2.2.2.2 shortfall

example : committeeCompliant 5 4 true true := by
  unfold committeeCompliant
  decide

example : ¬ committeeCompliant 5 3 true true := by
  apply committee_invalid_below_expert_ratio
  decide
```

</details>

> 第七十八条　本条例自2026年5月1日起施行。

[第 78 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [通化市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd)

索引公布日 2025-10-09，施行日 2025-10-09。

> 第十二条　养犬登记有效期为登记日至犬只狂犬病免疫有效期届满日。养犬人应当于养犬登记有效期届满前，凭养犬登记证和犬只狂犬病免疫证明向城市管理行政执法部门申请办理延续登记。

[第 12 条 · 登记有效期与延续登记申请 · 查看 Lean 形式化](通化市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记有效期与延续登记申请。养犬登记有效期起于登记日，止于免疫有效期届满日。养犬人在登记有效期届满前，持两种凭证向城市管理行政执法部门申请。免疫有效期届满日取自凭证。 -/
def registrationValid (registered expiration day : Nat) : Bool :=
  decide (registered ≤ day ∧ day ≤ expiration)

def renewalApplication (expiration day : Nat)
    (registrationCertificate immunityCertificate cityEnforcementDepartment : Bool) : Bool :=
  decide (day < expiration) && registrationCertificate && immunityCertificate &&
    cityEnforcementDepartment

theorem registrationEndBoundary (registered expiration : Nat) (h : registered ≤ expiration) :
    registrationValid registered expiration expiration = true ∧
    renewalApplication expiration expiration true true true = false := by
  simp [registrationValid, renewalApplication, h]

example : registrationValid 3 9 3 = true := by decide
example : registrationValid 3 9 10 = false := by decide
example : renewalApplication 9 8 true true true = true := by decide
example : renewalApplication 9 8 true false true = false := by decide
example : renewalApplication 9 9 true true true = false := by decide
```

</details>

> 第十六条　本市市区、各县（市）人民政府所在地城区每户饲养犬只不得超过两只。
> 本市市区、各县（市）人民政府所在地城区禁止饲养、经营列入禁养犬名录的犬只。禁养犬名录由市农业农村主管部门会同市城市管理行政执法部门、公安机关确定，并向社会公布。

[第 16 条 · 第一款户均限养数量 · 查看 Lean 形式化](通化市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款户均限养数量。本市市区和县（市）政府所在地城区，每户限养两只 -/
def exceedsDogLimit (inRegulatedUrbanArea : Bool) (dogCount : Nat) : Bool :=
  inRegulatedUrbanArea && decide (2 < dogCount)

theorem urban_limit_violated_above_two (dogCount : Nat) :
    exceedsDogLimit true dogCount = true ↔ 2 < dogCount := by
  simp [exceedsDogLimit]

example : exceedsDogLimit true 3 = true := by decide
example : exceedsDogLimit true 2 = false := by decide
example : exceedsDogLimit false 3 = false := by decide
```

</details>

> 第三十一条　违反本条例第十六条第一款规定，超过限养数量饲养犬只的，由城市管理行政执法部门责令限期改正；逾期不改正的，由公安机关配合城市管理行政执法部门没收犬只，每超养一只并处五百元罚款。
> 违反本条例第十六条第二款规定，在本市市区、各县（市）人民政府所在地城区饲养、经营列入禁养犬名录犬只的，由城市管理行政执法部门责令限期改正；逾期不改正的，由公安机关配合城市管理行政执法部门没收犬只，并处五百元罚款，三年内不予办理养犬登记。

[第 31 条 · 第一款超限饲养的罚款 · 查看 Lean 形式化](通化市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款超限饲养的罚款。超过限养数量先责令限期改正，逾期不改正时每超养一只并罚五百元 -/
def overLimitFine (inRegulatedUrbanArea overdueWithoutCorrection : Bool)
    (dogCount : Nat) : Option Nat :=
  if exceedsDogLimit inRegulatedUrbanArea dogCount && overdueWithoutCorrection then
    some ((dogCount - 2) * 500)
  else none

theorem over_limit_fine_after_deadline (dogCount : Nat) :
    overLimitFine true true dogCount = some ((dogCount - 2) * 500) ↔ 2 < dogCount := by
  by_cases h : 2 < dogCount <;> simp [overLimitFine, exceedsDogLimit, h]

example : overLimitFine true true 4 = some 1000 := by decide
example : overLimitFine true false 4 = none := by decide
example : overLimitFine true true 2 = none := by decide
```

</details>

### [通化市哈泥河饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第十二条　市人民政府应当按照下列规定，在保护区和准保护区设立标志和设施：
> （一）在一级保护区陆域边界设置隔离、监控设施；
> （二）在二级保护区人员能够进入的陆域区域设置围栏；
> （三）在一级保护区、二级保护区和准保护区的陆域边界，设置明确的地理界标和明显的警示标志。
> 任何组织和个人不得侵占、损毁、涂改或者擅自移动前款规定的标志和设施。

[第 12 条 · 保护区陆域边界的地理界标与警示标志 · 查看 Lean 形式化](通化市哈泥河饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区陆域边界的地理界标与警示标志。一级保护区、二级保护区及准保护区的陆域边界均须设置明确的地理界标与明显的警示标志。本模型限于第三项。 -/
inductive SourceProtectionZone where
  | primary
  | secondary
  | buffer

def BoundarySignsCompliant
    (_zone : SourceProtectionZone) (landBoundary clearMarker conspicuousWarning : Bool) : Prop :=
  landBoundary = true → clearMarker = true ∧ conspicuousWarning = true

theorem landBoundaryMarkerStillRequiresWarning (zone : SourceProtectionZone)
    (conspicuousWarning : Bool) :
    BoundarySignsCompliant zone true true conspicuousWarning ↔ conspicuousWarning = true := by
  constructor
  · intro h
    exact (h rfl).2
  · intro h _
    exact ⟨rfl, h⟩

example : BoundarySignsCompliant .buffer true true true := by
  unfold BoundarySignsCompliant
  decide

example : ¬ BoundarySignsCompliant .secondary true true false := by
  unfold BoundarySignsCompliant
  decide
```

</details>

### [通化市国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c)

索引公布日 2025-10-09，施行日 2025-10-09。

> 第三十一条　对被征收房屋价值的补偿，不得低于房屋征收决定公告之日被征收房屋类似房地产的市场价格。

[第 31 条 · 被征收房屋价值补偿下限 · 查看 Lean 形式化](通化市国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被征收房屋价值补偿下限。价值补偿至少达到征收决定公告日类似房地产的市场价格。 -/
def meetsValueCompensationFloor (announcementMarketPrice compensation : Nat) : Prop :=
  announcementMarketPrice ≤ compensation

theorem higherCompensationMeetsFloor (marketPrice extra : Nat) :
    meetsValueCompensationFloor marketPrice (marketPrice + extra) :=
  Nat.le_add_right marketPrice extra

example : meetsValueCompensationFloor 100 100 := by
  unfold meetsValueCompensationFloor
  decide
example : ¬ meetsValueCompensationFloor 100 99 := by
  unfold meetsValueCompensationFloor
  decide
```

</details>

> 第三十九条　因征收房屋停产停业，且同时符合以下条件的，应当给予停产停业损失补偿：
> （一）不动产权证书记载或者经认定，房屋用途为生产、经营用房等非住宅房屋；
> （二）具有合法、有效的营业执照，且营业场所为被征收房屋；
> （三）房屋征收决定公告之日仍正常生产经营的；
> （四）法律法规等另有规定的除外。

[第 39 条 · 因征收停产停业损失的一般补偿规则 · 查看 Lean 形式化](通化市国有土地上房屋征收与补偿条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因征收停产停业损失的一般补偿规则。征收致停产停业，房屋经证书记载或认定为生产经营等非住宅，执照合法有效且营业场所在被征收房屋，公告日仍正常生产经营，并无法律法规等另有规定时，应给予补偿。 -/
def requiresOrdinaryBusinessLossCompensation
    (causedByExpropriation nonResidential validLicense matchingPremises
      operatingOnAnnouncement specialRule : Bool) : Bool :=
  causedByExpropriation && nonResidential && validLicense && matchingPremises &&
    operatingOnAnnouncement && !specialRule

theorem specialRuleOverridesGeneralCompensation
    (caused nonResidential licensed sameSite operating : Bool) :
    requiresOrdinaryBusinessLossCompensation caused nonResidential licensed sameSite operating true =
      false := by
  simp [requiresOrdinaryBusinessLossCompensation]

example : requiresOrdinaryBusinessLossCompensation true true true true true false = true := rfl
example : requiresOrdinaryBusinessLossCompensation true true true true false false = false := rfl
example : requiresOrdinaryBusinessLossCompensation true true true true true true = false := rfl
```

</details>

> 第四十三条　被征收房屋已经登记的，其性质、用途和建筑面积一般以不动产权证书和不动产登记簿的记载为准，不动产权证书与不动产登记簿不一致的，除有证据证明不动产登记簿确有错误外，以不动产登记簿为准；未经登记的，应当按照市、区人民政府组织有关部门调查、认定、处理的结果进行评估。

[第 43 条 · 已登记且证书与登记簿不一致的房屋 · 查看 Lean 形式化](通化市国有土地上房屋征收与补偿条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已登记且证书与登记簿不一致的房屋。证书与登记簿不一致时，除有证据证明登记簿确有错误外，以登记簿为准。 -/
def registerPrevailsOnConflict (registered conflicting proofOfRegisterError : Bool) : Bool :=
  registered && conflicting && !proofOfRegisterError

theorem conflictingRecordsFollowRegisterAbsentProof (proofOfError : Bool) :
    registerPrevailsOnConflict true true proofOfError = !proofOfError := rfl

example : registerPrevailsOnConflict true true false = true := rfl
example : registerPrevailsOnConflict true true true = false := rfl
```

</details>

### [通化市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46)

索引公布日 2025-10-09，施行日 2025-10-09。

> 第十三条　立法规划和年度立法计划经常务委员会主任会议通过，印发常务委员会会议，并向社会公布。

[第 13 条 · 立法规划和年度立法计划 · 查看 Lean 形式化](通化市地方立法条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法规划和年度立法计划。经常务委员会主任会议通过，印发常务委员会会议，并向社会公布。 -/
def legislativePlanningProcedure (planOrAnnualProgram : Bool) (passedByChairMeeting : Bool) (circulatedToStandingCommitteeMeeting : Bool) (publiclyPublished : Bool) : Bool :=
  planOrAnnualProgram && passedByChairMeeting && circulatedToStandingCommitteeMeeting && publiclyPublished

theorem legislativePlanningProcedureSpec (planOrAnnualProgram : Bool) (passedByChairMeeting : Bool) (circulatedToStandingCommitteeMeeting : Bool) (publiclyPublished : Bool) :
    legislativePlanningProcedure planOrAnnualProgram passedByChairMeeting circulatedToStandingCommitteeMeeting publiclyPublished = (planOrAnnualProgram && passedByChairMeeting && circulatedToStandingCommitteeMeeting && publiclyPublished) := rfl

example : legislativePlanningProcedure true true true true = true := by decide
example : legislativePlanningProcedure true true true false = false := by decide
```

</details>

> 第五十九条　提请市人民代表大会及其常务委员会审议地方性法规的议案必须签署。市人民代表大会主席团提请的，由大会秘书长签署；常务委员会或者常务委员会主任会议提请的，由常务委员会主任或者主任委托的副主任签署；市人民政府提请的，由市长签署；市人民代表大会专门委员会提请的，由主任委员签署；市人民代表大会代表联名、常务委员会组成人员联名提请的，由参与联名人共同签署。

[第 59 条 · 地方性法规议案的签署主体 · 查看 Lean 形式化](通化市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规议案的签署主体。依提请主体确定签署人，主任委托的副主任可签署常务委员会或者主任会议提请的议案，联名提请须由参与联名人共同签署。 -/
inductive Proposer where
  | presidium | standingCommittee | chairsMeeting | government
  | specialCommittee | deputiesJointly | standingMembersJointly

def proposalDulySigned (proposer : Proposer)
    (secretaryGeneral chair delegatedDeputy mayor specialChair jointSigners : Bool) :
    Prop :=
  match proposer with
  | .presidium => secretaryGeneral = true
  | .standingCommittee | .chairsMeeting => chair = true ∨ delegatedDeputy = true
  | .government => mayor = true
  | .specialCommittee => specialChair = true
  | .deputiesJointly | .standingMembersJointly => jointSigners = true

theorem standing_proposal_requires_chair_or_delegated_deputy
    (secretaryGeneral chair delegatedDeputy mayor specialChair jointSigners : Bool)
    (noChair : chair = false) (noDelegatedDeputy : delegatedDeputy = false) :
    ¬ proposalDulySigned .standingCommittee secretaryGeneral chair delegatedDeputy
      mayor specialChair jointSigners := by
  simp [proposalDulySigned, noChair, noDelegatedDeputy]

example : proposalDulySigned .chairsMeeting false false true false false false := by
  exact Or.inr rfl

example : ¬ proposalDulySigned .standingCommittee true false false true true true := by
  exact standing_proposal_requires_chair_or_delegated_deputy
    true false false true true true rfl rfl
```

</details>

> 第六十五条　地方性法规的修改、废止程序，适用本条例第三章、第四章、第五章的有关规定。

[第 65 条 · 地方性法规修改、废止程序 · 查看 Lean 形式化](通化市地方立法条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规修改、废止程序。对修改或废止适用第三章、第四章、第五章的有关规定。章内具体规定是否有关由个案给定。 -/
inductive ProceduralAction where
  | amend | repeal | other

def relevantProcedureApplies (action : ProceduralAction) (chapter : Nat)
    (relevant : Bool) : Bool :=
  match action with
  | .amend | .repeal => decide (3 ≤ chapter ∧ chapter ≤ 5) && relevant
  | .other => false

theorem amendmentAndRepealUseRelevantChapters (chapter : Nat) (relevant : Bool) :
    relevantProcedureApplies .amend chapter relevant =
      (decide (3 ≤ chapter ∧ chapter ≤ 5) && relevant) ∧
    relevantProcedureApplies .repeal chapter relevant =
      (decide (3 ≤ chapter ∧ chapter ≤ 5) && relevant) := ⟨rfl, rfl⟩

example : relevantProcedureApplies .amend 3 true = true := by decide
example : relevantProcedureApplies .repeal 5 true = true := by decide
example : relevantProcedureApplies .repeal 6 true = false := by decide
example : relevantProcedureApplies .amend 4 false = false := by decide
```

</details>

### [通化市城乡规划管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014)

索引公布日 2016-11-17。

> 第三十五条　建设单位或者个人应当按照乡村建设规划许可的规定进行建设，不得随意变更。确需变更的，被许可人应当向作出乡村建设规划许可决定的行政机关提出申请，依法办理变更手续。
> 第5章  监督检查

[第 35 条 · 乡村建设规划许可变更 · 查看 Lean 形式化](通化市城乡规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村建设规划许可变更。确需变更的，由被许可人向原许可决定机关申请并依法办理变更手续 -/
def changeProcedureSatisfied
    (changeNecessary filedByPermitHolder filedWithOriginalAuthority
      followedLegalProcedure : Bool) : Bool :=
  changeNecessary && filedByPermitHolder && filedWithOriginalAuthority && followedLegalProcedure

theorem necessary_change_requires_original_authority
    (filedByHolder originalAuthority procedure : Bool) :
    changeProcedureSatisfied true filedByHolder originalAuthority procedure = true ↔
      filedByHolder = true ∧ originalAuthority = true ∧ procedure = true := by
  cases filedByHolder <;> cases originalAuthority <;> cases procedure <;> decide

example : changeProcedureSatisfied true true true true = true := by decide
example : changeProcedureSatisfied true true false true = false := by decide
```

</details>

> 第四十六条　建设单位或者个人有下列行为之一的，由所在地人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款:
> (一)未经批准进行临时建设的；
> (二)未按照批准内容进行临时建设的；
> (三)临时建筑物、构筑物超过批准期限不拆除的。

[第 46 条 · 违法临时建设的限期拆除 · 查看 Lean 形式化](通化市城乡规划管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法临时建设的限期拆除。未经批准、偏离批准内容或超过批准期限仍不拆除，任一情形触发限期拆除 -/
def requiresTemporaryConstructionRemoval
    (builtWithoutApproval builtContraryToApproval retainedBeyondApprovedPeriod : Bool) : Bool :=
  builtWithoutApproval || builtContraryToApproval || retainedBeyondApprovedPeriod

theorem any_temporary_construction_violation_requires_removal
    (noApproval contrary retained : Bool) :
    requiresTemporaryConstructionRemoval noApproval contrary retained = true ↔
      noApproval = true ∨ contrary = true ∨ retained = true := by
  cases noApproval <;> cases contrary <;> cases retained <;> decide

example : requiresTemporaryConstructionRemoval false false true = true := by decide
example : requiresTemporaryConstructionRemoval false false false = false := by decide
```

</details>

> 第五十二条　在重点片区、特定地块擅自改变建筑立面结构、造型、色调的，由所在地人民政府责成有关部门责令限期改正，拒不执行的，处二千元以上二万元以下的罚款。
> 第7章 　附 则

[第 52 条 · 擅改建筑立面后拒不改正的罚款 · 查看 Lean 形式化](通化市城乡规划管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅改建筑立面后拒不改正的罚款。在重点片区或特定地块擅改建筑立面，经责令限期改正后仍拒不执行，罚款二千至二万元 -/
def facadeFineWithinArticle
    (inDesignatedArea unauthorizedFacadeChange refusedCorrectionOrder : Bool)
    (fine : Nat) : Bool :=
  inDesignatedArea && unauthorizedFacadeChange && refusedCorrectionOrder &&
    decide (2000 ≤ fine ∧ fine ≤ 20000)

theorem facade_fine_inclusive_bounds (fine : Nat) :
    facadeFineWithinArticle true true true fine = true ↔
      2000 ≤ fine ∧ fine ≤ 20000 := by
  simp [facadeFineWithinArticle]

example : facadeFineWithinArticle true true true 2000 = true := by decide
example : facadeFineWithinArticle true true true 20000 = true := by decide
example : facadeFineWithinArticle true true true 20001 = false := by decide
example : facadeFineWithinArticle true true false 2000 = false := by decide
```

</details>

### [通化市城市供热条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734)

索引公布日 2023-04-12，施行日 2023-09-01。

> 第二十九条　用户逾期未缴纳热费的，热经营企业应当向用户发出催缴通知，用户收到催缴通知后在规定期限内仍未缴纳的，热经营企业在不损害其他用户用热权益的情况下，可以根据供热合同约定，对其采取暂缓供热或者停止供热措施。

[第 29 条 · 热费催缴及暂缓或停止供热条件 · 查看 Lean 形式化](通化市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热费催缴及暂缓或停止供热条件。用户逾期未缴费时应发催缴通知。收到通知后规定期限内仍未缴费，且不损害其他用户用热权益的，可依供热合同约定暂缓或停止供热。 -/
def requiresHeatFeeNotice (overdueUnpaid : Bool) : Bool := overdueUnpaid

def mayWithholdHeatForNonpayment
    (overdueUnpaid noticeReceived unpaidAfterNoticeDeadline harmsOtherUsers contractAllows : Bool) :
    Bool :=
  overdueUnpaid && noticeReceived && unpaidAfterNoticeDeadline && !harmsOtherUsers && contractAllows

theorem harmToOtherUsersBarsInterruption (overdue notified unpaid allowed : Bool) :
    mayWithholdHeatForNonpayment overdue notified unpaid true allowed = false := by
  simp [mayWithholdHeatForNonpayment]

example : mayWithholdHeatForNonpayment true true true false true = true := rfl
example : mayWithholdHeatForNonpayment true false true false true = false := rfl
example : mayWithholdHeatForNonpayment true true true true true = false := rfl
```

</details>

### [通化市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第十一条　责任区和责任人按照下列规定确定：
> （一）城市道路、广场、桥梁、地下通道及其附属设施根据职责分工，确定管理养护单位或者清洁作业单位为责任人；
> （二）居民居住区实行物业管理的，物业服务人为责任人；未实行物业管理的，由街道办事处或者社区居民委员会组织专人负责；
> （三）集贸市场、停车场和餐饮服务、批发零售、展览展销、宾馆等场所，经营管理者为责任人；没有经营管理者的，产权所有人为责任人；
> （四）机场、公路、铁路、车站、码头和旅游景点等公共场所，经营管理者为责任人；没有经营管理者的，产权所有人为责任人；
> （五）水域、河道及其沿岸，管理者为责任人；
> （六）各类建筑工地，施工单位为责任人；待建地，建设单位为责任人；停建、缓建的工地没有施工单位的，建设单位为责任人；
> （七）土地收储的，土地收储单位为责任人；
> （八）绿地、公园、公益性的文化体育场所，经营管理者为责任人；
> （九）机关、团体、部队、学校和企业事业等单位的管理区域，该单位为责任人；
> （十）宗教活动场所，管理者为责任人；
> （十一）公共厕所、垃圾转运站及其他环境卫生设施，管理单位或者清洁作业单位为责任人。
> 前款规定以外建筑物、构筑物或者设施、场所，其所有人、管理人和使用人之间约定管理责任的，按照约定确定责任人；没有约定管理责任的，使用人为责任人。

[第 11 条 · 责任区管理约定与使用人补位 · 查看 Lean 形式化](通化市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区管理约定与使用人补位。本条第一款列举之外的场所按约定确定管理责任，无约定时使用人承担责任。 -/
def article11UserFallback (outsideListedCases hasManagementAgreement : Bool) : Bool :=
  outsideListedCases && !hasManagementAgreement

theorem article11_user_fallback : article11UserFallback true false = true := by decide

example : article11UserFallback true false = true := by decide
example : article11UserFallback true true = false := by decide
```

</details>

> 第三十九条　工业垃圾、医疗卫生垃圾及其他易燃、易爆、剧毒、放射性等有毒、有害废弃物，应当按照国家有关规定处置，不得混入生活垃圾收集站和垃圾消纳场所。
> 违反前款规定的，依据国家有关法律法规的规定处理。

[第 39 条 · 生活垃圾场所混入禁止 · 查看 Lean 形式化](通化市城市市容和环境卫生管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾场所混入禁止。本条列明废弃物不得混入生活垃圾收集站或消纳场所。 -/
def article39MixingBan (listedWaste atCollectionStation atDisposalSite : Bool) : Bool :=
  listedWaste && (atCollectionStation || atDisposalSite)

theorem article39_disposal_site_protected : article39MixingBan true false true = true := by decide

example : article39MixingBan true true false = true := by decide
example : article39MixingBan false true true = false := by decide
```

</details>

> 第四十六条　凡不符合城市容貌标准、环境卫生标准的建筑物或者设施，由城市市容和环境卫生主管部门会同自然资源部门，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由城市市容和环境卫生主管部门或者自然资源部门组织强制拆除。

[第 46 条 · 强制拆除的程序条件 · 查看 Lean 形式化](通化市城市市容和环境卫生管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强制拆除的程序条件。不合标准并受限期处理责令后，逾期未依责令办理且经县级以上政府批准，才进入所取强制拆除程序。 -/
def article46RemovalConditions (nonconforming correctionOrder overdueNoncompliance approved : Bool) : Bool :=
  nonconforming && correctionOrder && overdueNoncompliance && approved

theorem article46_approval_required : article46RemovalConditions true true true false = false := by decide

example : article46RemovalConditions true true true true = true := by decide
example : article46RemovalConditions true false true true = false := by decide
```

</details>

> 第四十九条　本条例自2024年11月1日起施行。

[第 49 条 · 何时开始施行 · 查看 Lean 形式化](通化市城市市容和环境卫生管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按公历日期比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article49HasStarted (year month day : Nat) : Bool :=
  decide (year * 10000 + month * 100 + day ≥ 20241101)

theorem article49_prior_day : article49HasStarted 2024 10 31 = false := by decide

example : article49HasStarted 2024 11 1 = true := by decide
example : article49HasStarted 2024 10 31 = false := by decide
```

</details>

### [通化市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83)

索引公布日 2025-10-09，施行日 2025-10-09。

> 第六条　城市管理行政执法部门负责查处城区内违反本条例规定的焚烧祭祀用品行为。
> 民政部门负责查处辖区内殡葬场所违反本条例规定的焚烧祭祀用品行为。
> 林业、公安、应急管理等部门依法履行相关职责。

[第 6 条 · 殡葬场所执法分工 · 查看 Lean 形式化](通化市文明祭祀条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 殡葬场所执法分工。辖区内殡葬场所违反条例焚烧祭祀用品的行为由民政部门查处。 -/
def article6CivilAffairs (inJurisdiction atFuneralSite prohibitedBurning : Bool) : Bool :=
  inJurisdiction && atFuneralSite && prohibitedBurning

theorem article6_civil_affairs_assignment : article6CivilAffairs true true true = true := by decide

example : article6CivilAffairs true true true = true := by decide
example : article6CivilAffairs false true true = false := by decide
```

</details>

> 第十二条　本条例自2020年1月1日起施行。

[第 12 条 · 何时开始施行 · 查看 Lean 形式化](通化市文明祭祀条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按公历日期比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article12HasStarted (year month day : Nat) : Bool :=
  decide (year * 10000 + month * 100 + day ≥ 20200101)

theorem article12_prior_day : article12HasStarted 2019 12 31 = false := by decide

example : article12HasStarted 2020 1 1 = true := by decide
example : article12HasStarted 2019 12 31 = false := by decide
```

</details>

### [通化市浑江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9)

索引公布日 2021-06-02，施行日 2021-07-01。

> 第二十五条　市、县两级人民政府应当对农村污水处理设施统筹规划、建设和管理，逐步扩大污水收集管网覆盖面，推进农村污水集中处理。
> 城镇污水管网能够延伸到农村区域的，应当接入城镇污水管网，进行集中处理。
> 鼓励和支持采用人工湿地、生态沟渠、生物滤池等污水净化和生态治理措施，对未接入城镇污水管网的农村污水进行收集和处理。

[第 25 条 · 第二款所规定的农村污水接管和集中处理 · 查看 Lean 形式化](通化市浑江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所规定的农村污水接管和集中处理。城镇污水管网能够延伸到农村区域时，农村污水应当接入该管网并进行集中处理。 -/
def ruralNetworkRequirement (canExtend connected centrallyTreated : Bool) : Prop :=
  canExtend = true → connected = true ∧ centrallyTreated = true

theorem extendable_network_requires_central_treatment
    (canExtend connected centrallyTreated : Bool)
    (extensionPossible : canExtend = true) (untreated : centrallyTreated = false) :
    ¬ ruralNetworkRequirement canExtend connected centrallyTreated := by
  intro compliant
  have treated := (compliant extensionPossible).2
  rw [untreated] at treated
  contradiction

example : ruralNetworkRequirement true true true := by
  intro _
  exact ⟨rfl, rfl⟩

example : ¬ ruralNetworkRequirement true true false := by
  exact extendable_network_requires_central_treatment true true false rfl rfl

example : ruralNetworkRequirement false false false := by
  intro impossible
  contradiction
```

</details>

### [通化市燃放烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda)

索引公布日 2025-10-09，施行日 2025-10-09。

> 第一条　为了加强烟花爆竹安全管理，保障公共安全和人身财产安全，保护环境，根据《烟花爆竹安全管理条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例列出加强管理、保障公共及人身财产安全、保护环境等目的。 -/
inductive FireworksPurpose where
  | strongerManagement | publicSafety | personalPropertySafety | environmentalProtection | revenue
def article1Purpose : FireworksPurpose → Bool
  | .revenue => false
  | _ => true

theorem article1_environment : article1Purpose .environmentalProtection = true := by decide

example : article1Purpose .publicSafety = true := by decide
example : article1Purpose .revenue = false := by decide
```

</details>

> 第二条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。

[第 2 条 · 行政管理术语适用范围 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L220)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政管理术语适用范围。法定烟花爆竹范围包括制品以及具条示类别且用于其生产的物品 -/
def fireworksRegulatedArticleScope (finishedFireworks listedInputCategory intendedForFireworksProduction : Bool) : Bool :=
  finishedFireworks || (listedInputCategory && intendedForFireworksProduction)

theorem fireworksRegulatedArticleScopeBoundary :
    fireworksRegulatedArticleScope true true true = true ∧ fireworksRegulatedArticleScope false true false = false := by decide

example : fireworksRegulatedArticleScope true true true = true := by decide
example : fireworksRegulatedArticleScope false true false = false := by decide
```

</details>

> 第三条　本市市区内燃放烟花爆竹及相关安全管理活动，适用本条例。
> 集安市、辉南县、柳河县、通化县人民政府可以根据本行政区域实际情况确定禁止或者限制燃放烟花爆竹的时间、地点和种类。

[第 3 条 · 第二款所列政府权限 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列政府权限。集安市、辉南县、柳河县和通化县人民政府可以根据当地实际确定禁限放时间、地点和种类。 -/
inductive FireworksLocalGovernment where
  | jian | huinan | liuhe | tonghuaCounty | dongchang
def article3ListedGovernment : FireworksLocalGovernment → Bool
  | .dongchang => false
  | _ => true

theorem article3_tonghua_county : article3ListedGovernment .tonghuaCounty = true := by decide

example : article3ListedGovernment .liuhe = true := by decide
example : article3ListedGovernment .dongchang = false := by decide
```

</details>

> 第五条　东昌区、二道江区人民政府及其乡（镇）人民政府、街道办事处应当做好烟花爆竹的安全管理工作。
> 居（村）民委员会、业主委员会、物业服务人应当协助做好烟花爆竹的安全管理工作。

[第 5 条 · 管理与协助职责 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理与协助职责。两区及所属乡镇和街道承担管理职责，居村民委员会、业主委员会和物业服务人承担协助职责。 -/
inductive FireworksRole where
  | districtGovernment | townshipGovernment | subdistrictOffice
  | residentsCommittee | ownersCommittee | propertyService
def article5Assists : FireworksRole → Bool
  | .residentsCommittee | .ownersCommittee | .propertyService => true
  | _ => false

theorem article5_property_service_assists : article5Assists .propertyService = true := by decide

example : article5Assists .ownersCommittee = true := by decide
example : article5Assists .subdistrictOffice = false := by decide
```

</details>

> 第六条　国家机关、社会团体、企业事业单位、学校和其他组织应当开展烟花爆竹安全管理相关法律法规的宣传教育。
> 广播电视、报刊等新闻媒体应当做好烟花爆竹安全管理相关法律法规的宣传。

[第 6 条 · 宣传责任 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传责任。法定组织开展宣传教育，新闻媒体做好相关法规宣传。 -/
inductive FireworksPublicityActor where
  | broadcastTelevision | newspaper | school
def article6MediaPublicity : FireworksPublicityActor → Bool
  | .broadcastTelevision | .newspaper => true
  | .school => false

theorem article6_broadcast_media : article6MediaPublicity .broadcastTelevision = true := by decide

example : article6MediaPublicity .newspaper = true := by decide
example : article6MediaPublicity .school = false := by decide
```

</details>

> 第七条　下列地点，禁止燃放烟花爆竹：
> （一）文物保护单位、文物保护点、历史建筑保护范围；
> （二）易燃易爆物品生产、经营、储存、运输单位；
> （三）山林、草原等重点防火区；
> （四）医疗机构、幼儿园、学校、养老机构；
> （五）输变电设施安全防护区；
> （六）车站、码头、机场等交通枢纽，轨道交通以及铁路线路安全保护区；
> （七）市、县两级人民政府规定的其他地点。

[第 7 条 · 学校和幼儿园禁放 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和幼儿园禁放。以学校、幼儿园这两类场所分别作为法定禁放场所。 -/
def article7EducationSiteProhibited (isSchool isKindergarten : Bool) : Bool :=
  isSchool || isKindergarten

theorem article7_school_prohibited : article7EducationSiteProhibited true false = true := by decide

example : article7EducationSiteProhibited false true = true := by decide
example : article7EducationSiteProhibited false false = false := by decide
```

</details>

> 第八条　本市市区内除第七条规定禁止燃放烟花爆竹的地点外，其他区域为限制燃放区。限制燃放区的具体范围由市人民政府依法合理划定，并向社会公布；限制燃放区范围应当根据城市发展实际依法合理调整。
> 在限制燃放区内，自腊月二十三至正月十五期间经应急管理部门依法审批，可以销售个人燃放类烟花爆竹，其他时间禁止销售烟花爆竹。
> 在限制燃放区内下列时间可以燃放烟花爆竹，其他时间禁止燃放烟花爆竹：
> （一）除夕八时至正月初一零时三十分；
> （二）正月初一至初五八时至二十三时；
> （三）正月十五八时至二十三时。

[第 8 条 · 限放区划定与公告 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限放区划定与公告。市政府负责限放区具体范围的依法划定并向社会公布。 -/
def article8DelineationComplete (lawfullyDelineated publiclyAnnounced : Bool) : Bool :=
  lawfullyDelineated && publiclyAnnounced

theorem article8_delineation_requires_publication : article8DelineationComplete true false = false := by decide

example : article8DelineationComplete true true = true := by decide
example : article8DelineationComplete false true = false := by decide
```

</details>

> 第十条　本市市区遇有气象部门发布的六级以上大风、中度以上霾天气预警期间，禁止燃放烟花爆竹。

[第 10 条 · 气象预警期间的禁放 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象预警期间的禁放。气象部门所发布的大风或霾预警达到任一规定档次，市区预警期间适用该款禁放。 -/
def article10WarningBan (urban warningActive qualifyingWind qualifyingHaze : Bool) : Bool :=
  urban && warningActive && (qualifyingWind || qualifyingHaze)

theorem article10_wind_warning_suffices : article10WarningBan true true true false = true := by decide

example : article10WarningBan true true false true = true := by decide
example : article10WarningBan true false true true = false := by decide
```

</details>

> 第十一条　燃放烟花爆竹应当按照燃放说明燃放，不得以危害公共安全和人身、财产安全的方式燃放烟花爆竹。

[第 11 条 · 危害公共、人身或财产安全方式的禁止 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危害公共、人身或财产安全方式的禁止。危害三类安全中任意一类即落入本条所取禁止规则。 -/
def article11DangerousDischarge (risksPublic risksPersonal risksProperty : Bool) : Bool :=
  risksPublic || risksPersonal || risksProperty

theorem article11_property_danger_prohibited : article11DangerousDischarge false false true = true := by decide

example : article11DangerousDischarge true false false = true := by decide
example : article11DangerousDischarge false false false = false := by decide
```

</details>

> 第十二条　禁止携带烟花爆竹搭乘公共交通工具。
> 禁止邮寄烟花爆竹，禁止在托运的行李、包裹、邮件中夹带烟花爆竹。
> 禁止携带烟花爆竹进入本条例规定的禁止燃放烟花爆竹的区域和地点。

[第 12 条 · 公共交通携带与邮寄禁止 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通携带与邮寄禁止。携带烟花爆竹搭乘公共交通工具或邮寄烟花爆竹，均落入所取禁止规则。 -/
def article12TransportBan (carriesOnPublicTransit mailsFireworks : Bool) : Bool :=
  carriesOnPublicTransit || mailsFireworks

theorem article12_mailing_prohibited : article12TransportBan false true = true := by decide

example : article12TransportBan true false = true := by decide
example : article12TransportBan false false = false := by decide
```

</details>

> 第十七条　没收的非法烟花爆竹以及生产、经营企业弃置的废旧烟花爆竹，由公安机关组织销毁、处置。

[第 17 条 · 组织处置的机关 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织处置的机关。非法没收或生产经营企业弃置的相关物品由公安机关组织处置。 -/
def article17PoliceAssignment (confiscatedIllegal discardedByBusiness : Bool) : Bool :=
  confiscatedIllegal || discardedByBusiness

theorem article17_discarded_items_assignment : article17PoliceAssignment false true = true := by decide

example : article17PoliceAssignment true false = true := by decide
example : article17PoliceAssignment false false = false := by decide
```

</details>

> 第十八条　违反本条例规定构成治安管理违法行为的，依照《中华人民共和国治安管理处罚法》有关规定予以处罚；造成国家、集体、个人财产损失或者他人人身伤害的，依法承担民事责任。

[第 18 条 · 民事责任触发条件 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事责任触发条件。违反本条例并导致财产损失或他人人身伤害时，依法承担民事责任。 -/
def article18CivilLiability (violation propertyLoss personalInjury : Bool) : Bool :=
  violation && (propertyLoss || personalInjury)

theorem article18_property_loss : article18CivilLiability true true false = true := by decide

example : article18CivilLiability true false true = true := by decide
example : article18CivilLiability true false false = false := by decide
```

</details>

> 第十九条　有关部门工作人员在烟花爆竹安全管理工作中，滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，由其所在单位或者相关部门给予处分。

[第 19 条 · 有关工作人员处分 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关工作人员处分。有关部门工作人员在管理中发生列明行为且尚不构成犯罪，由所在单位或者相关部门给予处分。 -/
def article19Discipline (coveredStaff listedMisconduct constitutesCrime : Bool) : Bool :=
  coveredStaff && listedMisconduct && !constitutesCrime

theorem article19_criminal_case_outside_rule : article19Discipline true true true = false := by decide

example : article19Discipline true true false = true := by decide
example : article19Discipline true false false = false := by decide
```

</details>

> 第二十条　本条例自2018年2月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](通化市燃放烟花爆竹安全管理条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按公历日期比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article20HasStarted (year month day : Nat) : Bool :=
  decide (year * 10000 + month * 100 + day ≥ 20180201)

theorem article20_prior_day : article20HasStarted 2018 1 31 = false := by decide

example : article20HasStarted 2018 2 1 = true := by decide
example : article20HasStarted 2018 1 31 = false := by decide
```

</details>

### [通化市社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00)

索引公布日 2023-06-02，施行日 2023-07-01。

> 第十九条　社区居民委员会应当对网格排查上报或者群众反映的事项，做好梳理汇总，街道根据问题性质和管理权限，统筹协调相关部门办理，相关职能部门应当主动承接，限时办理并反馈。

[第 19 条 · 社区事项流转与办理 · 查看 Lean 形式化](通化市社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区事项流转与办理。网格排查上报或群众反映均启动事项梳理汇总、街道协调和部门承接、限时办理、反馈的流程。 -/
def CommunityMatterHandlingCompliant
    (gridReported residentReported summarized coordinated accepted resolvedOnTime fedBack : Bool) :
    Prop :=
  (gridReported = true ∨ residentReported = true) →
    summarized = true ∧ coordinated = true ∧ accepted = true ∧
      resolvedOnTime = true ∧ fedBack = true

theorem residentReportRequiresAgencySteps
    (gridReported accepted resolvedOnTime fedBack : Bool) :
    CommunityMatterHandlingCompliant gridReported true true true accepted resolvedOnTime fedBack ↔
      accepted = true ∧ resolvedOnTime = true ∧ fedBack = true := by
  constructor
  · intro h
    exact (h (Or.inr rfl)).2.2
  · intro h _
    exact ⟨rfl, rfl, h⟩

example : CommunityMatterHandlingCompliant false true true true true true true := by
  unfold CommunityMatterHandlingCompliant
  decide

example : ¬ CommunityMatterHandlingCompliant true false true true true true false := by
  unfold CommunityMatterHandlingCompliant
  decide
```

</details>

> 第三十七条　县（市、区）人民政府在公开招聘街道办事处、乡（镇）人民政府事业单位从事社区有关工作的人员时，按照国家、省、市有关规定，可以面向本辖区优秀“社工岗”人员开展专项招聘。

[第 37 条 · 社区专项招聘的适用条件 · 查看 Lean 形式化](通化市社区治理促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区专项招聘的适用条件。县级人民政府公开招聘指定基层事业单位的社区相关岗位时，可按国家、省、市规定面向本辖区优秀社工岗人员开展专项招聘。 -/
def SpecialRecruitmentInScope
    (publicRecruitment designatedInstitution communityWork compliesWithRules
      localCandidate excellentSocialWorkCandidate : Bool) : Prop :=
  publicRecruitment = true ∧ designatedInstitution = true ∧ communityWork = true ∧
    compliesWithRules = true ∧ localCandidate = true ∧ excellentSocialWorkCandidate = true

theorem targetGroupStillRequiresPublicCommunityRecruitment
    (publicRecruitment designatedInstitution communityWork : Bool) :
    SpecialRecruitmentInScope publicRecruitment designatedInstitution communityWork true true true ↔
      publicRecruitment = true ∧ designatedInstitution = true ∧ communityWork = true := by
  constructor
  · intro h
    exact ⟨h.1, h.2.1, h.2.2.1⟩
  · intro h
    exact ⟨h.1, h.2.1, h.2.2, rfl, rfl, rfl⟩

example : SpecialRecruitmentInScope true true true true true true := by
  unfold SpecialRecruitmentInScope
  decide

example : ¬ SpecialRecruitmentInScope true true true true false true := by
  unfold SpecialRecruitmentInScope
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [通化市人参产业高质量发展条例](原文/通化市人参产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 规划方案核对](条文补录1401.lean#L13) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [11](通化市人参产业高质量发展条例.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [14](通化市人参产业高质量发展条例.lean#L27) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [16](通化市人参产业高质量发展条例.lean#L47) · [第 17 条 · 公示公开要求](条文补录2401.lean#L11) · [第 18 条 · 并列两项任务](条文补录1101.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 20 条 · 社会公开](条文补录1201.lean#L13) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 分项禁止](条文补录301.lean#L14) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 并列两项任务](条文补录1101.lean#L39) · [26](通化市人参产业高质量发展条例.lean#L66) · [第 27 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 加强工作](条文补录1701.lean#L25) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 31 条 · 层级履行核对](条文补录4701.lean#L43) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 层级履行核对](条文补录4701.lean#L58) · [第 34 条 · 数量下限](条文补录101.lean#L13) · [第 35 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 36 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 37 条 · 并列两项任务](条文补录1101.lean#L52) · [第 38 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L14) |
| [通化市人才发展促进条例](原文/通化市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [5](通化市人才发展促进条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 11 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 12 条 · 支持事项](条文补录1501.lean#L68) · [第 13 条 · 可选办理方式](条文补录3101.lean#L12) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L10) · [18](通化市人才发展促进条例.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 支持事项](条文补录1501.lean#L82) · [第 22 条 · 鼓励事项](条文补录1501.lean#L96) · [第 23 条 · 义务](行为规范001.lean#L43) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 29 条 · 阶段义务](条文补录501.lean#L15) · [第 30 条 · 条件许可行为](条文补录901.lean#L12) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 32 条 · 可选行为记录](条文补录9901.lean#L31) · [第 33 条 · 主体许可行为](条文补录901.lean#L25) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 40 条 · 并列三项任务](条文补录1101.lean#L65) · [第 41 条 · 义务](行为规范001.lean#L47) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 43 条 · 并列两项任务](条文补录1101.lean#L78) · [第 44 条 · 义务](行为规范001.lean#L51) · [第 45 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 46 条 · 何时开始施行](条文补录001.lean#L27) |
| [通化市人民代表大会常务委员会主任会议工作规则](原文/通化市人民代表大会常务委员会主任会议工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 组织构成及任职来源](条文补录23101.lean#L8) · [第 3 条 · 列明单位的具体履职事项](条文补录23601.lean#L10) · [第 4 条 · 过半数](条文补录101.lean#L24) · [第 5 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 过半数](条文补录101.lean#L38) · [7](通化市人民代表大会常务委员会主任会议工作规则.lean#L55) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 11 条 · 可选办理方式](条文补录3101.lean#L40) · [第 12 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 13 条 · 送交审议或审核与办理记录](条文补录11601.lean#L30) · [第 14 条 · 送交审议或审核与办理记录](条文补录11601.lean#L47) · [15](通化市人民代表大会常务委员会主任会议工作规则.lean#L69) · [第 16 条 · 提请决定与决定记录](条文补录11601.lean#L64) · [第 17 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 18 条 · 送交审议或审核与办理记录](条文补录11601.lean#L81) · [第 19 条 · 送交审议或审核与办理记录](条文补录11601.lean#L98) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [22](通化市人民代表大会常务委员会主任会议工作规则.lean#L11) · [23](通化市人民代表大会常务委员会主任会议工作规则.lean#L83) · [第 24 条 · 提请决定与决定记录](条文补录11601.lean#L115) · [第 25 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 26 条 · 可选决策程序](条文补录3101.lean#L68) · [第 27 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 28 条 · 明示记载内容核对](条文补录3001.lean#L12) · [29](通化市人民代表大会常务委员会主任会议工作规则.lean#L28) · [第 30 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 31 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [32](通化市人民代表大会常务委员会主任会议工作规则.lean#L97) · [第 33 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [34](通化市人民代表大会常务委员会主任会议工作规则.lean#L111) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [36](通化市人民代表大会常务委员会主任会议工作规则.lean#L125) · [37](通化市人民代表大会常务委员会主任会议工作规则.lean#L139) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [39](通化市人民代表大会常务委员会主任会议工作规则.lean#L153) · [40](通化市人民代表大会常务委员会主任会议工作规则.lean#L167) · [41](通化市人民代表大会常务委员会主任会议工作规则.lean#L181) · [第 42 条 · 何时开始施行](条文补录14202.lean#L14) |
| [通化市人民代表大会常务委员会议事规则](原文/通化市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 条件许可行为](条文补录901.lean#L38) · [第 6 条 · 过半数](条文补录101.lean#L52) · [第 7 条 · 决定审批主体](条文补录2201.lean#L12) · [第 8 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 9 条 · 可选决策程序](条文补录3101.lean#L82) · [第 10 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 12 条 · 阶段禁止](条文补录501.lean#L28) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 14 条 · 通知告知要求](条文补录2401.lean#L24) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 期间授权分支核对](条文补录3701.lean#L12) · [17](通化市人民代表大会常务委员会议事规则.lean#L11) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 可选办理方式](条文补录3101.lean#L96) · [第 21 条 · 期间授权分支核对](条文补录3701.lean#L26) · [22](通化市人民代表大会常务委员会议事规则.lean#L41) · [第 23 条 · 可选行为记录](条文补录9901.lean#L50) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 25 条 · 暂缓表决记录](条文补录9901.lean#L69) · [第 26 条 · 报告报送要求](条文补录2401.lean#L37) · [第 27 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [第 28 条 · 可选委托记录](条文补录9901.lean#L88) · [第 29 条 · 报告报送要求](条文补录2401.lean#L50) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 31 条 · 报告报送要求](条文补录2401.lean#L63) · [第 32 条 · 可选行为记录](条文补录9901.lean#L107) · [第 33 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 34 条 · 分句条件义务](条文补录601.lean#L27) · [第 35 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 36 条 · 过半数](条文补录101.lean#L66) · [第 37 条 · 修正案优先表决](条文补录18601.lean#L9) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 40 条 · 公告发布主体](条文补录2201.lean#L25) · [第 41 条 · 何时开始施行](条文补录14202.lean#L31) |
| [通化市人民代表大会议事规则](原文/通化市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7) | 61 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录14204.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 决定审批主体](条文补录2201.lean#L38) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 7 条 · 办理程度核对](条文补录2501.lean#L26) · [第 8 条 · 比例下限](条文补录101.lean#L81) · [第 9 条 · 及时办理](条文补录1201.lean#L39) · [第 10 条 · 决定审批主体](条文补录2201.lean#L51) · [第 11 条 · 可选行为记录](条文补录9901.lean#L126) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 14 条 · 过半数](条文补录101.lean#L96) · [第 15 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 17 条 · 报告报送要求](条文补录2401.lean#L76) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 20 条 · 条件义务](条文补录401.lean#L15) · [第 21 条 · 通过字限定与同案行为核对](条文补录8101.lean#L41) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 23 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 25 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 26 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 阶段义务](条文补录501.lean#L41) · [第 29 条 · 数量上限](条文补录101.lean#L110) · [第 30 条 · 决定审批主体](条文补录2201.lean#L64) · [第 31 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 32 条 · 阶段义务](条文补录501.lean#L54) · [第 33 条 · 义务接收对象核对](条文补录2901.lean#L26) · [34](通化市人民代表大会议事规则.lean#L11) · [第 35 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 36 条 · 可选行为记录](条文补录9901.lean#L145) · [第 37 条 · 数量下限](条文补录101.lean#L121) · [第 38 条 · 如实提供](条文补录1201.lean#L52) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 40 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 44 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 46 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 47 条 · 阶段义务](条文补录501.lean#L67) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 50 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 51 条 · 分句条件义务](条文补录601.lean#L40) · [第 52 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 53 条 · 主体许可行为](条文补录901.lean#L51) · [第 54 条 · 条件义务](条文补录401.lean#L28) · [第 55 条 · 代表发言表决范围](条文补录18601.lean#L26) · [第 56 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 57 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 58 条 · 过半数](条文补录101.lean#L135) · [第 59 条 · 投票表决方式与适用事项](条文补录23101.lean#L27) · [第 60 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 61 条 · 何时开始施行](条文补录14202.lean#L48) |
| [通化市住宅物业管理条例](原文/通化市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 并列义务](条文补录401.lean#L41) · [第 5 条 · 分项义务](条文补录301.lean#L34) · [第 6 条 · 村居委员会职责](条文补录701.lean#L14) · [第 7 条 · 职责分工事项](条文补录801.lean#L26) · [第 8 条 · 并列三项任务](条文补录1101.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L58) · [第 10 条 · 加强工作](条文补录1701.lean#L38) · [第 11 条 · 数量下限](条文补录101.lean#L149) · [第 12 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 13 条 · 计量要求的包含式下限](条文补录11701.lean#L11) · [第 14 条 · 并列三项任务](条文补录1101.lean#L104) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 16 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 19 条 · 过半数](条文补录101.lean#L161) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 21 条 · 条件许可行为](条文补录901.lean#L64) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 23 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 办理程度核对](条文补录2501.lean#L39) · [第 28 条 · 分项义务](条文补录301.lean#L60) · [第 29 条 · 数量上限](条文补录101.lean#L176) · [第 30 条 · 数量下限](条文补录101.lean#L188) · [第 31 条 · 清单义务适用](条文补录2001.lean#L13) · [第 32 条 · 义务](行为规范001.lean#L62) · [第 33 条 · 列举情形之一](条文补录301.lean#L87) · [第 34 条 · 条件许可行为](条文补录901.lean#L77) · [第 35 条 · 列举情形之一](条文补录301.lean#L115) · [第 36 条 · 日数余量](条文补录001.lean#L40) · [第 37 条 · 义务](行为规范001.lean#L66) · [38](通化市住宅物业管理条例.lean#L11) · [第 39 条 · 日数余量](条文补录001.lean#L56) · [第 40 条 · 会同分工核对](条文补录4401.lean#L12) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 42 条 · 条件义务](条文补录401.lean#L54) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 44 条 · 阶段义务](条文补录501.lean#L80) · [第 45 条 · 分句条件义务](条文补录601.lean#L53) · [第 46 条 · 义务](行为规范001.lean#L70) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 48 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 50 条 · 条件义务](条文补录401.lean#L67) · [第 51 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 52 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 53 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 54 条 · 分句条件义务](条文补录601.lean#L79) · [第 55 条 · 分句条件义务](条文补录601.lean#L92) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 57 条 · 义务](行为规范001.lean#L74) · [第 58 条 · 及时办理](条文补录1201.lean#L65) · [第 59 条 · 鼓励事项](条文补录1501.lean#L124) · [第 60 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 61 条 · 并列义务](条文补录401.lean#L80) · [第 62 条 · 义务](行为规范001.lean#L78) · [第 63 条 · 条件义务](条文补录401.lean#L93) · [第 64 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 65 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 66 条 · 条件禁令分支核对](条文补录3701.lean#L68) · [第 67 条 · 罚款区间](条文补录001.lean#L71) · [第 68 条 · 罚款区间](条文补录001.lean#L84) · [第 69 条 · 罚款上限](条文补录101.lean#L204) · [第 70 条 · 罚款区间](条文补录001.lean#L97) · [第 71 条 · 限期指令核对](条文补录2601.lean#L12) · [第 72 条 · 罚款区间](条文补录001.lean#L110) · [第 73 条 · 罚款区间](条文补录001.lean#L123) · [第 74 条 · 罚款区间](条文补录001.lean#L136) · [第 75 条 · 同版引款前件](条文补录10201.lean#L12) · [第 76 条 · 罚款上限](条文补录101.lean#L215) · [第 77 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [78](施行日期.lean#L1) |
| [通化市养犬管理条例](原文/通化市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列五项任务](条文补录1101.lean#L117) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L85) · [第 7 条 · 社会公开](条文补录1201.lean#L78) · [第 8 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L162) · [第 10 条 · 任一情形](条文补录001.lean#L185) · [第 11 条 · 期限余量](数值规则.lean#L24) · [12](通化市养犬管理条例.lean#L58) · [第 13 条 · 日数余量](条文补录001.lean#L202) · [第 14 条 · 义务](行为规范001.lean#L89) · [第 15 条 · 义务](行为规范001.lean#L93) · [16](通化市养犬管理条例.lean#L11) · [第 17 条 · 禁止行为](条文补录001.lean#L215) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 20 条 · 分项义务](条文补录301.lean#L135) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 明示途径核对](条文补录2701.lean#L12) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 25 条 · 通知告知要求](条文补录2401.lean#L89) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 29 条 · 罚款区间](条文补录001.lean#L233) · [第 30 条 · 罚款区间](条文补录001.lean#L246) · [31](通化市养犬管理条例.lean#L28) · [第 32 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 34 条 · 罚款上限](条文补录101.lean#L226) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 36 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 37 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 39 条 · 任一情形](条文补录001.lean#L260) · [第 40 条 · 何时开始施行](条文补录14202.lean#L65) |
| [通化市哈泥河饮用水水源保护条例](原文/通化市哈泥河饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L100) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 7 条 · 协助职责核对](条文补录2801.lean#L13) · [第 8 条 · 并列两项任务](条文补录1101.lean#L130) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [12](通化市哈泥河饮用水水源保护条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L104) · [第 16 条 · 层级履行核对](条文补录4701.lean#L88) · [第 17 条 · 禁止行为](条文补录001.lean#L277) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 19 条 · 分项禁止](条文补录301.lean#L157) · [第 20 条 · 分项禁止](条文补录301.lean#L183) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L108) · [第 25 条 · 义务](行为规范001.lean#L112) · [第 26 条 · 层级履行核对](条文补录4701.lean#L103) · [第 27 条 · 鼓励事项](条文补录1501.lean#L138) · [第 28 条 · 条件义务](条文补录401.lean#L119) · [第 29 条 · 如实提供](条文补录1201.lean#L104) · [第 30 条 · 组织职责核对](条文补录2801.lean#L26) · [第 31 条 · 立即办理](条文补录1201.lean#L117) · [第 32 条 · 立即办理](条文补录1201.lean#L130) · [第 33 条 · 分句条件义务](条文补录601.lean#L105) · [第 34 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 36 条 · 义务](行为规范001.lean#L116) · [第 37 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 38 条 · 罚款区间](条文补录001.lean#L299) · [第 39 条 · 罚款区间](条文补录001.lean#L312) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 41 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L325) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 44 条 · 罚款上限](条文补录101.lean#L239) · [第 45 条 · 罚款区间](条文补录001.lean#L338) · [第 46 条 · 罚款区间](条文补录001.lean#L351) · [第 47 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 48 条 · 罚款区间](条文补录001.lean#L364) · [第 49 条 · 罚款区间](条文补录001.lean#L378) · [第 50 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 51 条 · 罚款区间](条文补录001.lean#L392) · [第 52 条 · 罚款区间](条文补录001.lean#L405) · [第 53 条 · 罚款上限](条文补录101.lean#L250) · [第 54 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 55 条 · 罚款区间](数值规则.lean#L39) · [第 56 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 57 条 · 义务](行为规范001.lean#L120) · [第 58 条 · 何时开始施行](条文补录14202.lean#L79) |
| [通化市国有土地上房屋征收与补偿条例](原文/通化市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 6 条 · 主体许可行为](条文补录901.lean#L90) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L127) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 10 条 · 及时办理](条文补录1201.lean#L143) · [第 11 条 · 分句条件义务](条文补录601.lean#L118) · [第 12 条 · 组织活动](条文补录1701.lean#L51) · [第 13 条 · 数量上限](条文补录101.lean#L261) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 数量下限](条文补录101.lean#L274) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 17 条 · 条件禁止](条文补录401.lean#L132) · [第 18 条 · 日数余量](条文补录001.lean#L418) · [第 19 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L131) · [第 21 条 · 阶段义务](条文补录501.lean#L106) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 数量下限](条文补录101.lean#L294) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 25 条 · 义务](行为规范001.lean#L135) · [第 26 条 · 期限余量](数值规则.lean#L52) · [第 27 条 · 日数余量](条文补录001.lean#L441) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 29 条 · 普遍禁止](条文补录701.lean#L27) · [第 30 条 · 明确事项核对](条文补录3001.lean#L90) · [31](通化市国有土地上房屋征收与补偿条例.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L145) · [第 33 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 35 条 · 前件和对应事项之事后办理](条文补录19501.lean#L44) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 37 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 38 条 · 数量上限](条文补录101.lean#L309) · [39](通化市国有土地上房屋征收与补偿条例.lean#L30) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 41 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 42 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [43](通化市国有土地上房屋征收与补偿条例.lean#L55) · [第 44 条 · 分句条件义务](条文补录601.lean#L131) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 46 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 47 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 49 条 · 条件义务](条文补录401.lean#L158) · [第 50 条 · 附件内容核对](条文补录3001.lean#L103) · [第 51 条 · 阶段义务](条文补录501.lean#L119) · [第 52 条 · 义务](行为规范001.lean#L139) · [第 53 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 55 条 · 转引依据与办理记录](条文补录14204.lean#L26) |
| [通化市地方立法条例](原文/通化市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 7 条 · 义务](行为规范001.lean#L146) · [第 8 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L150) · [第 11 条 · 任一情形](条文补录001.lean#L455) · [第 12 条 · 阶段义务](条文补录501.lean#L132) · [13](通化市地方立法条例.lean#L54) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 报告报送要求](条文补录2401.lean#L102) · [第 16 条 · 可选行为记录](条文补录9901.lean#L164) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 18 条 · 明示途径核对](条文补录2701.lean#L38) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L166) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L180) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 29 条 · 过半数](条文补录101.lean#L326) · [第 30 条 · 过半数](条文补录101.lean#L339) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 32 条 · 条件义务](条文补录401.lean#L171) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 38 条 · 报告报送要求](条文补录2401.lean#L115) · [第 39 条 · 阶段义务](条文补录501.lean#L145) · [第 40 条 · 可选决策程序](条文补录3101.lean#L194) · [第 41 条 · 可选决策程序](条文补录3101.lean#L208) · [第 42 条 · 派员职责核对](条文补录2801.lean#L65) · [第 43 条 · 数量下限](条文补录101.lean#L352) · [第 44 条 · 条件义务](条文补录401.lean#L184) · [第 45 条 · 前置时点下的可选路径记录](条文补录12301.lean#L13) · [第 46 条 · 过半数](条文补录101.lean#L363) · [第 47 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 48 条 · 可选决策程序](条文补录3101.lean#L222) · [第 49 条 · 可选办理方式](条文补录3101.lean#L236) · [第 50 条 · 报告报送要求](条文补录2401.lean#L128) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 52 条 · 文书及材料核对](条文补录3001.lean#L116) · [第 53 条 · 日数余量](条文补录001.lean#L473) · [第 54 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 56 条 · 决定审批主体](条文补录2201.lean#L77) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 58 条 · 过半数](条文补录101.lean#L378) · [59](通化市地方立法条例.lean#L11) · [第 60 条 · 条件义务](条文补录401.lean#L197) · [第 61 条 · 期限余量](数值规则.lean#L66) · [第 62 条 · 主体许可行为](条文补录901.lean#L103) · [第 63 条 · 条件义务](条文补录401.lean#L210) · [第 64 条 · 可选程序对象核对](条文补录2901.lean#L68) · [65](通化市地方立法条例.lean#L68) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 67 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 68 条 · 何时开始施行](条文补录14202.lean#L93) |
| [通化市城乡规划管理条例](原文/通化市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 5 条 · 及时办理](条文补录1201.lean#L156) · [第 6 条 · 明示途径核对](条文补录2701.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L157) · [第 8 条 · 事前履责分支核对](条文补录3701.lean#L138) · [第 9 条 · 决定审批主体](条文补录2201.lean#L90) · [第 10 条 · 规划方案核对](条文补录1401.lean#L52) · [第 11 条 · 组织实施主体](条文补录2201.lean#L103) · [第 12 条 · 阶段义务](条文补录501.lean#L158) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L250) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 15 条 · 符合要求核对](条文补录3801.lean#L12) · [第 16 条 · 制定文件](条文补录1601.lean#L142) · [第 17 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 19 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 20 条 · 条件义务](条文补录401.lean#L223) · [第 21 条 · 规划方案核对](条文补录1401.lean#L65) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 24 条 · 阶段义务](条文补录501.lean#L171) · [第 25 条 · 期限余量](数值规则.lean#L79) · [第 26 条 · 工作日数余量](条文补录001.lean#L488) · [第 27 条 · 符合要求核对](条文补录3801.lean#L26) · [第 28 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 29 条 · 规划方案核对](条文补录1401.lean#L78) · [第 30 条 · 适用语境与履行义务](条文补录14805.lean#L11) · [第 31 条 · 分句条件义务](条文补录601.lean#L157) · [第 32 条 · 条件义务](条文补录401.lean#L236) · [第 33 条 · 条件禁止](条文补录401.lean#L249) · [第 34 条 · 分句条件义务](条文补录601.lean#L170) · [35](通化市城乡规划管理条例.lean#L11) · [第 36 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 39 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 40 条 · 机构身份与应办事项记录](条文补录14803.lean#L28) · [第 41 条 · 责令事项核对](条文补录2601.lean#L26) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 43 条 · 倍数罚款](条文补录101.lean#L392) · [第 44 条 · 责令事项核对](条文补录2601.lean#L40) · [第 45 条 · 责令事项核对](条文补录2601.lean#L54) · [46](通化市城乡规划管理条例.lean#L31) · [第 47 条 · 罚款区间](条文补录001.lean#L503) · [第 48 条 · 罚款区间](条文补录001.lean#L516) · [第 49 条 · 罚款区间](条文补录001.lean#L529) · [第 50 条 · 数量下限](条文补录101.lean#L406) · [第 51 条 · 前件和对应事项之事后办理](条文补录19501.lean#L62) · [52](通化市城乡规划管理条例.lean#L52) · [第 53 条 · 何时开始施行](条文补录14202.lean#L110) |
| [通化市城市供热条例](原文/通化市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L164) · [第 5 条 · 并列义务](条文补录401.lean#L262) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L168) · [第 8 条 · 阶段义务](条文补录501.lean#L184) · [第 9 条 · 义务](行为规范001.lean#L172) · [第 10 条 · 禁止事项正反记录核对](条文补录9701.lean#L172) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 条件禁止](条文补录401.lean#L275) · [第 13 条 · 向字限定与同案行为核对](条文补录8101.lean#L86) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 全部条件](条文补录001.lean#L543) · [第 16 条 · 期限余量](数值规则.lean#L93) · [第 17 条 · 必经手续要求](条文补录3501.lean#L13) · [第 18 条 · 条件义务](条文补录401.lean#L288) · [第 19 条 · 分项义务](条文补录301.lean#L206) · [第 20 条 · 禁止行为](条文补录001.lean#L561) · [第 21 条 · 禁止行为](条文补录001.lean#L581) · [第 22 条 · 条件义务](条文补录401.lean#L301) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 24 条 · 阶段义务](条文补录501.lean#L197) · [第 25 条 · 条件义务](条文补录401.lean#L314) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 27 条 · 任一情形](条文补录001.lean#L599) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [29](通化市城市供热条例.lean#L11) · [第 30 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 31 条 · 可选行为及其限定核对](条文补录7601.lean#L76) · [第 32 条 · 办理管理主体](条文补录2201.lean#L116) · [第 33 条 · 阶段义务](条文补录501.lean#L210) · [第 34 条 · 及时办理](条文补录1201.lean#L169) · [第 35 条 · 义务](行为规范001.lean#L176) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 38 条 · 义务](行为规范001.lean#L180) · [第 39 条 · 组织实施主体](条文补录2201.lean#L129) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 41 条 · 义务](行为规范001.lean#L184) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 43 条 · 罚款区间](条文补录001.lean#L616) · [第 44 条 · 罚款区间](条文补录001.lean#L629) · [第 45 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 46 条 · 罚款区间](条文补录001.lean#L642) · [第 47 条 · 倍数罚款](条文补录101.lean#L418) · [第 48 条 · 罚款区间](条文补录001.lean#L655) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 51 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 52 条 · 何时开始施行](条文补录001.lean#L668) |
| [通化市城市市容和环境卫生管理条例](原文/通化市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L232) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列三项任务](条文补录1101.lean#L156) · [第 7 条 · 并列四项任务](条文补录1101.lean#L169) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 并列义务](条文补录401.lean#L327) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [11](通化市城市市容和环境卫生管理条例.lean#L11) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 15 条 · 罚款区间](条文补录001.lean#L681) · [第 16 条 · 罚款区间](条文补录001.lean#L699) · [第 17 条 · 罚款区间](条文补录001.lean#L713) · [第 18 条 · 罚款区间](条文补录001.lean#L728) · [第 19 条 · 罚款区间](条文补录001.lean#L743) · [第 20 条 · 罚款区间](条文补录001.lean#L758) · [第 21 条 · 罚款区间](条文补录001.lean#L772) · [第 22 条 · 罚款区间](条文补录001.lean#L790) · [第 23 条 · 规划方案核对](条文补录1401.lean#L104) · [第 24 条 · 罚款区间](数值规则.lean#L107) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 26 条 · 罚款区间](条文补录001.lean#L807) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L116) · [第 28 条 · 罚款区间](条文补录001.lean#L824) · [第 29 条 · 罚款区间](条文补录001.lean#L839) · [第 30 条 · 并列三项任务](条文补录1101.lean#L182) · [第 31 条 · 罚款区间](条文补录001.lean#L854) · [第 32 条 · 罚款区间](条文补录001.lean#L870) · [第 33 条 · 罚款区间](条文补录001.lean#L884) · [第 34 条 · 制定编制主体](条文补录2201.lean#L142) · [第 35 条 · 层级履行核对](条文补录4701.lean#L118) · [第 36 条 · 罚款区间](条文补录001.lean#L899) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 38 条 · 罚款区间](条文补录001.lean#L913) · [39](通化市城市市容和环境卫生管理条例.lean#L36) · [第 40 条 · 罚款区间](条文补录001.lean#L928) · [第 41 条 · 义务与禁止](条文补录601.lean#L196) · [第 42 条 · 层级履行核对](条文补录4701.lean#L133) · [第 43 条 · 罚款区间](条文补录001.lean#L946) · [第 44 条 · 条件义务](条文补录401.lean#L340) · [第 45 条 · 罚款区间](条文补录001.lean#L961) · [46](通化市城市市容和环境卫生管理条例.lean#L50) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L39) · [49](通化市城市市容和环境卫生管理条例.lean#L63) |
| [通化市文明祭祀条例](原文/通化市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83) | 12 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [6](通化市文明祭祀条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L191) · [第 8 条 · 义务](行为规范001.lean#L195) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 10 条 · 罚款区间](数值规则.lean#L122) · [第 11 条 · 处分对象及认定核对](条文补录13701.lean#L119) · [12](通化市文明祭祀条例.lean#L26) |
| [通化市浑江流域水环境保护条例](原文/通化市浑江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 7 条 · 义务](行为规范001.lean#L202) · [第 8 条 · 单位及个人监督权核对](条文补录14804.lean#L11) · [第 9 条 · 并列义务](条文补录401.lean#L353) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L131) · [第 11 条 · 并列四项任务](条文补录1101.lean#L195) · [第 12 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 14 条 · 层级履行核对](条文补录4701.lean#L148) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L264) · [第 16 条 · 条件义务](条文补录401.lean#L366) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 18 条 · 分句条件禁止](条文补录601.lean#L209) · [第 19 条 · 数量下限](条文补录101.lean#L432) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 24 条 · 及时办理](条文补录1201.lean#L195) · [25](通化市浑江流域水环境保护条例.lean#L11) · [第 26 条 · 并列两项任务](条文补录1101.lean#L208) · [第 27 条 · 直接负责事项](条文补录801.lean#L86) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 29 条 · 层级履行核对](条文补录4701.lean#L163) · [第 30 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 31 条 · 办理程度核对](条文补录2501.lean#L91) · [第 32 条 · 层级履行核对](条文补录4701.lean#L178) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 34 条 · 罚款区间](数值规则.lean#L137) · [第 35 条 · 罚款区间](条文补录001.lean#L977) · [第 36 条 · 罚款区间](条文补录001.lean#L990) · [第 37 条 · 罚款上限](条文补录101.lean#L444) · [第 38 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L1003) |
| [通化市燃放烟花爆竹安全管理条例](原文/通化市燃放烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda) | 20 | [1](通化市燃放烟花爆竹安全管理条例.lean#L11) · [2](通化市燃放烟花爆竹安全管理条例.lean#L220) · [3](通化市燃放烟花爆竹安全管理条例.lean#L27) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [5](通化市燃放烟花爆竹安全管理条例.lean#L44) · [6](通化市燃放烟花爆竹安全管理条例.lean#L62) · [7](通化市燃放烟花爆竹安全管理条例.lean#L79) · [8](通化市燃放烟花爆竹安全管理条例.lean#L99) · [第 9 条 · 期限余量](数值规则.lean#L150) · [10](通化市燃放烟花爆竹安全管理条例.lean#L117) · [11](通化市燃放烟花爆竹安全管理条例.lean#L130) · [12](通化市燃放烟花爆竹安全管理条例.lean#L143) · [第 13 条 · 罚款区间](条文补录001.lean#L1016) · [第 14 条 · 罚款区间](条文补录001.lean#L1029) · [第 15 条 · 罚款区间](条文补录001.lean#L1042) · [第 16 条 · 罚款区间](条文补录001.lean#L1055) · [17](通化市燃放烟花爆竹安全管理条例.lean#L158) · [18](通化市燃放烟花爆竹安全管理条例.lean#L171) · [19](通化市燃放烟花爆竹安全管理条例.lean#L184) · [20](通化市燃放烟花爆竹安全管理条例.lean#L197) |
| [通化市社区治理促进条例](原文/通化市社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L248) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 义务](行为规范001.lean#L209) · [第 6 条 · 义务](行为规范001.lean#L213) · [第 7 条 · 层级履行核对](条文补录4701.lean#L193) · [第 8 条 · 鼓励事项](条文补录1501.lean#L166) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 11 条 · 层级权限核对](条文补录4701.lean#L208) · [第 12 条 · 并列三项任务](条文补录1101.lean#L221) · [第 13 条 · 层级履行核对](条文补录4701.lean#L223) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 18 条 · 条件义务](条文补录401.lean#L379) · [19](通化市社区治理促进条例.lean#L11) · [第 20 条 · 指导职责核对](条文补录2801.lean#L104) · [第 21 条 · 并列四项任务](条文补录1101.lean#L234) · [第 22 条 · 指导职责核对](条文补录2801.lean#L117) · [第 23 条 · 层级履行核对](条文补录4701.lean#L238) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 25 条 · 并列两项任务](条文补录1101.lean#L247) · [第 26 条 · 协助办理义务核对](条文补录4401.lean#L28) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 30 条 · 并列两项任务](条文补录1101.lean#L260) · [第 31 条 · 并列两项任务](条文补录1101.lean#L273) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 33 条 · 办理程度核对](条文补录2501.lean#L104) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L194) · [37](通化市社区治理促进条例.lean#L41) · [第 38 条 · 周期办理](条文补录1201.lean#L221) · [第 39 条 · 层级履行核对](条文补录4701.lean#L253) · [第 40 条 · 同版引款前件](条文补录10201.lean#L30) · [第 41 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 42 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L10) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 44 条 · 可选参照与事项核对](条文补录8501.lean#L95) · [第 45 条 · 何时开始施行](条文补录001.lean#L1068) |
| [通化市红色旅游促进条例](原文/通化市红色旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L264) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L220) · [第 7 条 · 层级履行核对](条文补录4701.lean#L268) · [第 8 条 · 会同办理](条文补录1201.lean#L234) · [第 9 条 · 层级履行核对](条文补录4701.lean#L283) · [第 10 条 · 结合情形核对](条文补录2701.lean#L77) · [第 11 条 · 会同办理](条文补录1201.lean#L247) · [第 12 条 · 征求职责核对](条文补录2801.lean#L130) · [第 13 条 · 制定文件](条文补录1601.lean#L207) · [第 14 条 · 推动职责核对](条文补录2801.lean#L143) · [第 15 条 · 统筹协调职责核对](条文补录2801.lean#L156) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 并列两项任务](条文补录1101.lean#L286) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 并列两项任务](条文补录1101.lean#L299) · [第 20 条 · 支持职责核对](条文补录2801.lean#L169) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L298) · [第 23 条 · 层级履行核对](条文补录4701.lean#L313) · [第 24 条 · 层级履行核对](条文补录4701.lean#L328) · [第 25 条 · 层级履行核对](条文补录4701.lean#L343) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 27 条 · 义务](行为规范001.lean#L224) · [第 28 条 · 并列两项任务](条文补录1101.lean#L312) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 30 条 · 并列两项任务](条文补录1101.lean#L325) · [第 31 条 · 及时办理](条文补录1201.lean#L260) · [第 32 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 34 条 · 何时开始施行](条文补录001.lean#L1081) |
| [通化市网络虚假信息治理办法](原文/通化市网络虚假信息治理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L280) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 并列四项任务](条文补录1101.lean#L338) · [第 5 条 · 指定主体实际经办的核对](条文补录14205.lean#L10) · [第 6 条 · 并列三项任务](条文补录1101.lean#L351) · [第 7 条 · 履行双限定核对](条文补录6201.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L231) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 11 条 · 禁止](行为规范001.lean#L235) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 13 条 · 分句条件禁止](条文补录601.lean#L222) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 16 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 20 条 · 层级履行核对](条文补录4701.lean#L358) · [第 21 条 · 追责前提及认定核对](条文补录14201.lean#L11) · [第 22 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 23 条 · 罚款区间](条文补录001.lean#L1094) · [第 24 条 · 罚款区间](条文补录001.lean#L1107) · [第 25 条 · 罚款区间](数值规则.lean#L164) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 27 条 · 处分对象及认定核对](条文补录14201.lean#L29) · [第 28 条 · 何时开始施行](条文补录14202.lean#L124) |
