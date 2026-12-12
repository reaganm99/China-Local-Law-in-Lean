# 山西省地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **216 件**。其中 205 件合计 **8,559 条**，11 件条数待核。已开始 205 件，含 3725 条规则和 96 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [山西省人口和计划生育条例](https://wjw.shanxi.gov.cn/zfxxgk/fdzdgknr/flfg/dfxfg/202505/t20250509_9831056.shtml)

2021年9月29日第二次修订。

> 第二十五条第二款　符合本条例规定生育且子女不满三周岁的，夫妻双方所在单位分别给予每年十五日的育儿假。……

[第 25 条 · 第二款 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def annual (lawful : Bool) (months : Nat) : Option (Nat × Nat) :=
  if lawful = true ∧ months < 3 * 12 then some (15, 15) else none

theorem both_iff (lawful : Bool) (months : Nat) :
    annual lawful months = some (15, 15) ↔ lawful = true ∧ months ≤ 35 := by
  simp [annual]
  omega

example : annual true 35 = some (15, 15) := by decide
example : annual true 36 = none ∧ annual false 35 = none := by decide
```

</details>

### [山西省人民代表大会及其常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f)

索引公布日 2017-09-29，施行日 2017-09-29。

> 第八条　省人民代表大会主席团、常务委员会、各专门委员会，省人民政府、省高级人民法院、省人民检察院，省人民代表大会代表十人以上联名或者一个以上代表团，可以向省人民代表大会提出属于其职权范围内的重大事项的议案或者报告。
> 常务委员会主任会议、各专门委员会，省人民政府、省高级人民法院、省人民检察院，常务委员会组成人员五人以上联名可以向常务委员会提出属于其职权范围内的重大事项的议案或者报告。

[第 8 条 · 代表和常委会组成人员联名提出重大事项议案或者报告 · 查看 Lean 形式化](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表和常委会组成人员联名提出重大事项议案或者报告。人大代表十人联名、常委会组成人员五人联名，事项须分别属于接收机关职权范围。 -/
def assemblyJointSubmission (withinPower : Bool) (representatives : Nat) : Bool :=
  withinPower && decide (10 ≤ representatives)

def committeeJointSubmission (withinPower : Bool) (members : Nat) : Bool :=
  withinPower && decide (5 ≤ members)

theorem five_members_may_submit : committeeJointSubmission true 5 = true := by decide

example : assemblyJointSubmission true 10 = true := by decide
example : assemblyJointSubmission true 9 = false := by decide
example : committeeJointSubmission true 4 = false := by decide
example : committeeJointSubmission false 5 = false := by decide
```

</details>

> 第九条　提请省人民代表大会或者常务委员会讨论、决定的重大事项的议案或者报告，应当包括以下主要内容：
> （一）基本情况；
> （二）有关的法律、法规、规章和政策依据；
> （三）有关的决策方案及其说明；
> （四）有关的统计数据、调查分析等资料。

[第 9 条 · 重大事项议案或者报告的主要内容 · 查看 Lean 形式化](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案或者报告的主要内容。主要内容包括基本情况、有关法律政策等依据、决策方案及说明、统计数据与调查分析等资料。 -/
def hasRequiredContent (background basis proposal materials : Bool) : Bool :=
  background && basis && proposal && materials

theorem missing_materials_fails (background basis proposal : Bool) :
    hasRequiredContent background basis proposal false = false := by
  cases background <;> cases basis <;> cases proposal <;> decide

example : hasRequiredContent true true true true = true := by decide
example : hasRequiredContent true false true true = false := by decide
```

</details>

> 第十一条　省人民代表大会及其常务委员会对专业性、技术性较强的重大事项，应当组织专家、专业机构进行论证和评估；对社会关注度高的重大事项，应当公开相关信息、进行解释说明，可以通过网络、报刊等媒体向社会公开征求意见。

[第 11 条 · 重大事项的论证、评估和公开说明 · 查看 Lean 形式化](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项的论证、评估和公开说明。专业性或技术性较强的重大事项触发专家、专业机构论证评估，社会关注度高的重大事项触发公开信息及解释说明。 -/
def majorMatterDuties (specialized highPublicAttention : Bool) : Bool × Bool :=
  (specialized, highPublicAttention)

def satisfiesMajorMatterDuties (specialized highPublicAttention evaluated explained : Bool) :
    Bool :=
  let duties := majorMatterDuties specialized highPublicAttention
  (!duties.1 || evaluated) && (!duties.2 || explained)

theorem both_duties_apply (evaluated explained : Bool) :
    satisfiesMajorMatterDuties true true evaluated explained = (evaluated && explained) := by
  rfl

example : satisfiesMajorMatterDuties false true false true = true := by decide
example : satisfiesMajorMatterDuties true true true false = false := by decide
```

</details>

### [山西省人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396)

索引公布日 2023-05-26，施行日 2023-05-26。

> 第十一条　提请常务委员会决定任命、任命、批准任命的地方国家机关工作人员，如果两次提名未获通过，不得再提名其为同一职务的人选。

[第 11 条 · 再次提名限制 · 查看 Lean 形式化](山西省人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再次提名限制。两次或以上未获通过时限制同一职务的再次提名。 -/
def renominationBlocked (failed : Nat) (sameOffice : Bool) : Bool :=
  sameOffice && decide (2 ≤ failed)

theorem sameOfficeBlockedAfterTwo (failed : Nat) (h : 2 ≤ failed) :
    renominationBlocked failed true = true := by simp [renominationBlocked, h]

example : renominationBlocked 2 true = true := by decide
example : renominationBlocked 1 true = false := by decide
example : renominationBlocked 2 false = false := by decide
```

</details>

> 第十二条　提请常务委员会任免地方国家机关工作人员，提请机关应当在常务委员会会议召开十日前将人事任免案报送常务委员会。
> 提请常务委员会会议审议的人事任免案，应当附有拟任免人员的工作简历、任免理由等书面材料；属于合并、增设机构或者机构名称改变的，还应当附有有关机关的批准或者决定文件；提请批准任免的，应当附选举结果报告、接受辞职和罢免的决定及表决结果报告。

[第 12 条 · 报送时限和材料 · 查看 Lean 形式化](山西省人民代表大会常务委员会人事任免办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报送时限和材料。核验十日前报送、简历、任免理由及其余书面材料，并在相应情形核验机构文件或批准任免所需报告材料。 -/
def submissionReady (leadDays : Nat)
    (resume reasons otherMaterials institutionChanged institutionDocument
      approvalRequested approvalMaterials : Bool) : Bool :=
  decide (10 ≤ leadDays) && resume && reasons && otherMaterials &&
    (!institutionChanged || institutionDocument) && (!approvalRequested || approvalMaterials)

theorem missingInstitutionDocumentFails (days : Nat) (a b c d e : Bool) :
    submissionReady days a b c true false d e = false := by simp [submissionReady]

example : submissionReady 10 true true true true true true true = true := by decide
example : submissionReady 9 true true true true true true true = false := by decide
example : submissionReady 10 true true true false false true false = false := by decide
```

</details>

> 第二十六条　常务委员会决定任命、任命、批准任命的地方国家机关工作人员，因工作变动或者不符合有关法律规定情形的，应当由常务委员会免职后，再行办理离职或者退休手续；在任职期间去世的，原提请任命的机关应当及时报常务委员会备案。

[第 26 条 · 离职退休顺序和在任去世备案 · 查看 Lean 形式化](山西省人民代表大会常务委员会人事任免办法.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离职退休顺序和在任去世备案。对规定范围内的工作人员，因工作变动或不符合法律规定情形时要求先免职再办手续，在任去世时要求原提请机关及时备案。 -/
def departureOrderSatisfied (workChange legallyIneligible removedFirst : Bool) : Bool :=
  (!(workChange || legallyIneligible)) || removedFirst

def deathFilingSatisfied (diedInOffice originalAgencyTimelyFiled : Bool) : Bool :=
  !diedInOffice || originalAgencyTimelyFiled

theorem workChangeWithoutRemovalFails (legallyIneligible : Bool) :
    departureOrderSatisfied true legallyIneligible false = false := by
  simp [departureOrderSatisfied]

example : departureOrderSatisfied false true true = true := by decide
example : departureOrderSatisfied false true false = false := by decide
example : deathFilingSatisfied true false = false := by decide
example : deathFilingSatisfied true true = true := by decide
```

</details>

### [山西省人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b)

索引公布日 2024-01-27，施行日 2024-01-27。

> 第六条　代表大会会议每年至少举行一次，一般于每年第一季度举行。会议召开的日期由省人民代表大会常务委员会（以下简称常务委员会）决定并予以公布。
> 遇有特殊情况，常务委员会可以决定提前或者推迟召开会议。提前或者推迟召开会议的日期不能在当次会议上决定的，常务委员会可以另行决定，或者授权常务委员会主任会议决定并予以公布。
> 常务委员会认为必要，或者经过五分之一以上代表提议，可以临时召开代表大会会议。

[第 6 条 · 临时召开代表大会会议的启动条件 · 查看 Lean 形式化](山西省人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时召开代表大会会议的启动条件。常委会认为必要或五分之一以上代表提议，可以临时召开会议。 -/
def specialMeetingAllowed (committeeDeemsNecessary : Bool) (proposers total : Nat) : Bool :=
  committeeDeemsNecessary || decide (total ≤ 5 * proposers)

theorem specialMeetingOfCommittee (proposers total : Nat) :
    specialMeetingAllowed true proposers total = true := by
  rfl

example : specialMeetingAllowed false 20 100 = true := by decide
example : specialMeetingAllowed false 19 100 = false := by decide
```

</details>

> 第二十九条　代表十人以上联名可以对列入会议议程的议案或者准备交付大会表决的决议草案提出书面修正案，由主席团决定是否提交代表团审议和提请全体会议表决。

[第 29 条 · 书面修正案的提出条件 · 查看 Lean 形式化](山西省人民代表大会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面修正案的提出条件。十名以上代表联名可就已列入议程的议案或者准备交付表决的决议草案提出书面修正案。 -/
def writtenAmendmentAllowed (signers : Nat) (isWritten onAgenda readyDraftResolution : Bool) : Bool :=
  decide (10 ≤ signers) && isWritten && (onAgenda || readyDraftResolution)

theorem amendmentNeedsTen (signers : Nat) (isWritten onAgenda readyDraftResolution : Bool)
    (tooFew : signers < 10) :
    writtenAmendmentAllowed signers isWritten onAgenda readyDraftResolution = false := by
  have belowThreshold : ¬ 10 ≤ signers := Nat.not_le_of_lt tooFew
  simp [writtenAmendmentAllowed, belowThreshold]

example : writtenAmendmentAllowed 10 true false true = true := by decide
example : writtenAmendmentAllowed 11 true false false = false := by decide
```

</details>

> 第五十九条　主席团认为必要时，可以召开全体会议进行大会发言。
> 代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名；临时要求发言的，应当经大会执行主席同意。
> 代表在全体会议上发言的，每人可以就同一议题发言两次，每次不超过十分钟；经大会执行主席同意，可以适当延长发言时间。

[第 59 条 · 全体会议同一议题发言的次数和时间 · 查看 Lean 形式化](山西省人民代表大会议事规则.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议同一议题发言的次数和时间。同一议题每人至多发言两次，每次至多十分钟，经大会执行主席同意可以延长时间。 -/
def plenarySpeechWithinLimits
    (priorSpeeches minutes : Nat) (extensionApproved : Bool) : Bool :=
  decide (priorSpeeches < 2) && (decide (minutes ≤ 10) || extensionApproved)

theorem extensionDoesNotPermitThirdSpeech (minutes : Nat) :
    plenarySpeechWithinLimits 2 minutes true = false := by
  rfl

example : plenarySpeechWithinLimits 1 11 true = true := by decide
example : plenarySpeechWithinLimits 1 11 false = false := by decide
```

</details>

### [山西省各级人民代表大会常务委员会监督司法工作办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8)

索引公布日 2016-05-31。

> 第八条　各级人民代表大会内务司法委员会或者常务委员会有关工作机构应当在常务委员会听取和审议司法专项工作报告二十日前就有关事项组织调研，调研报告印发常务委员会会议。
> 调研可以采取听取专项汇报、召开座谈会、个别走访、随机抽查、实地察看、专家论证等多种形式进行。

[第 8 条 · 司法专项工作报告听取审议前的调研时限 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法专项工作报告听取审议前的调研时限。以内务司法委员会或有关工作机构为适用主体，调研须在报告听取审议至少二十日前组织。 -/
def researchLeadTime (daysBefore : Nat) : Bool := decide (20 ≤ daysBefore)

theorem research_lead_time_short (daysBefore : Nat) (h : daysBefore < 20) :
    researchLeadTime daysBefore = false := by
  simp [researchLeadTime, Nat.not_le.mpr h]

example : researchLeadTime 20 = true := by decide
example : researchLeadTime 19 = false := by decide
```

</details>

> 第九条　常务委员会听取和审议司法专项工作报告后，主任会议可以决定进行满意度测评。
> 常务委员会全体组成人员过半数对司法专项工作报告不满意的，常务委员会责成报告机关限期整改并重新报告。

[第 9 条 · 满意度测评后限期整改并重新报告的触发条件 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 满意度测评后限期整改并重新报告的触发条件。对司法专项工作报告不满意的人数超过常务委员会全体组成人员的一半。 -/
def rectificationRequired (dissatisfied total : Nat) : Bool :=
  decide (total < 2 * dissatisfied)

theorem half_does_not_trigger_rectification (dissatisfied total : Nat)
    (h : total = 2 * dissatisfied) : rectificationRequired dissatisfied total = false := by
  simp [rectificationRequired, h]

example : rectificationRequired 11 20 = true := by decide
example : rectificationRequired 10 20 = false := by decide
example : rectificationRequired 10 19 = true := by decide
```

</details>

> 第十一条　常务委员会对属于其职权范围内涉及司法工作的重大事项，需要作出决定、决议，但有关重大事实不清的，可以依据有关法律、法规的规定组织特定问题调查委员会。
> 特定问题调查委员会应当向常务委员会提出调查报告，作为常务委员会作出相应决议、决定和处理意见的依据。

[第 11 条 · 组成特定问题调查委员会的条内情形 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组成特定问题调查委员会的条内情形。涉及司法工作的重大事项属于常委会职权范围，需要作出决定或决议，且有关重大事实不清。 -/
def investigationCondition (withinPowers majorJudicialMatter decisionNeeded factsUnclear : Bool) :
    Bool := withinPowers && majorJudicialMatter && decisionNeeded && factsUnclear

theorem investigation_requires_unclear_material_facts
    (withinPowers majorJudicialMatter decisionNeeded : Bool) :
    investigationCondition withinPowers majorJudicialMatter decisionNeeded false = false := by
  simp [investigationCondition]

example : investigationCondition true true true true = true := by decide
example : investigationCondition false true true true = false := by decide
example : investigationCondition true true true false = false := by decide
```

</details>

> 第十八条　常务委员会监督司法工作情况应当通过公报、网络、报刊、广播、电视、新闻发布会等途径向社会公开，接受人大代表和社会各界的监督，但涉及国家机密、商业秘密、个人隐私和其他不宜公开的事项除外。

[第 18 条 · 司法工作监督情况的公开义务与例外 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法工作监督情况的公开义务与例外。公开义务排除涉及国家机密、商业秘密、个人隐私和其他不宜公开的事项。 -/
def disclosureRequired (stateSecret tradeSecret privacy otherwiseUnsuitable : Bool) : Bool :=
  !(stateSecret || tradeSecret || privacy || otherwiseUnsuitable)

theorem disclosure_exceptions_remove_duty (stateSecret tradeSecret privacy otherwiseUnsuitable : Bool)
    (h : (stateSecret || tradeSecret || privacy || otherwiseUnsuitable) = true) :
    disclosureRequired stateSecret tradeSecret privacy otherwiseUnsuitable = false := by
  simp [disclosureRequired, h]

example : disclosureRequired false false false false = true := by decide
example : disclosureRequired false true false false = false := by decide
example : disclosureRequired false false false true = false := by decide
```

</details>

### [山西省实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4)

索引公布日 1998-11-30，施行日 1999-01-01。

> 第九条　人民防空经费由县级以上人民政府和社会共同负担。
> 县级以上人民政府负担的人民防空经费，根据国家有关规定，由人民防空行政主管部门编制年度计划，按规定程序批准后，列入同级财政年度预算予以保障。
> 社会负担的人民防空经费，其具体筹措和使用管理办法，由省人民政府另行制定。

[第 9 条 · 政府负担经费的财政预算 · 查看 Lean 形式化](山西省实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府负担经费的财政预算。县级以上人民政府负担的经费，由主管部门编制年度计划，经规定程序批准后列入同级财政年度预算。 -/
def meetsAnnualBudgetEntryConditions
    (governmentShare planPreparedByCompetentDepartment approvedByProcedure sameLevel : Bool) : Bool :=
  governmentShare && planPreparedByCompetentDepartment && approvedByProcedure && sameLevel

theorem annualBudgetEntry_requires_procedural_approval (share prepared sameLevel : Bool) :
    meetsAnnualBudgetEntryConditions share prepared false sameLevel = false := by
  cases share <;> cases prepared <;> rfl

example : meetsAnnualBudgetEntryConditions true true true true = true := rfl
example : meetsAnnualBudgetEntryConditions true true true false = false := rfl
```

</details>

> 第三十四条　县级以上人民防空行政主管部门应根据国家人民防空行政主管部门制定的群众防空组织训练大纲，制定本行政区域的训练计划，并组织实施。
> 群众防空组织脱产训练期间的工资、奖金和福利，按在岗人员同等对待。

[第 34 条 · 脱产训练期间的工资、奖金和福利 · 查看 Lean 形式化](山西省实施《中华人民共和国人民防空法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 脱产训练期间的工资、奖金和福利。群众防空组织人员脱产训练期间，其工资、奖金和福利按在岗人员同等对待。 -/
def meetsTrainingCompensationRule
    (memberInFullTimeTraining equalPay equalBonus equalBenefits : Bool) : Bool :=
  !(memberInFullTimeTraining) || (equalPay && equalBonus && equalBenefits)

theorem fullTimeTrainingPay_requires_equal_benefits (pay bonus : Bool) :
    meetsTrainingCompensationRule true pay bonus false = false := by
  cases pay <;> cases bonus <;> rfl

example : meetsTrainingCompensationRule true true true true = true := rfl
example : meetsTrainingCompensationRule true true true false = false := rfl
```

</details>

### [山西省实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504)

索引公布日 1995-05-18，施行日 1995-05-18。

> 第五条　居民会议由居民委员会召集和主持。18周岁以上居民参加的会议、户代表会议，每年至少举行两次，居民小组代表会议每年至少举行四次。

[第 5 条 · 年度居民会议次数 · 查看 Lean 形式化](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度居民会议次数。居民会议中，居民小组代表会议每年最少四次，年满十八周岁的居民参加的会议和户代表会议每年最少两次。 -/
inductive ResidentsMeetingKind where
  | adultResidents
  | householdRepresentatives
  | groupRepresentatives

def meetsAnnualMeetingMinimum (kind : ResidentsMeetingKind) (meetings : Nat) : Bool :=
  match kind with
  | .adultResidents | .householdRepresentatives => decide (2 ≤ meetings)
  | .groupRepresentatives => decide (4 ≤ meetings)

theorem group_representatives_need_four_meetings :
    meetsAnnualMeetingMinimum .groupRepresentatives 4 = true := by decide

example : meetsAnnualMeetingMinimum .groupRepresentatives 3 = false := by decide
example : meetsAnnualMeetingMinimum .householdRepresentatives 2 = true := by decide
```

</details>

> 第八条　居民委员会成员应由热心为居民服务、依法办事、作风民主、不谋私利、有一定办事能力的人担任。
> 居民委员会成员的职数一般按下列规定设置:居民300户以下的设5人;301户至500户的设7人;501户以上的设9人。
> 多民族居住地区，居民委员会中应当有人数较少的民族的成员。

[第 8 条 · 居民委员会一般职数 · 查看 Lean 形式化](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会一般职数。三百户及以下设五人，三百零一户至五百户设七人，五百零一户起设九人。 -/
def standardCommitteeSeats (households : Nat) : Nat :=
  if households ≤ 300 then 5 else if households ≤ 500 then 7 else 9

theorem three_hundred_one_households_have_seven_seats :
    standardCommitteeSeats 301 = 7 := by decide

example : standardCommitteeSeats 300 = 5 := by decide
example : standardCommitteeSeats 500 = 7 := by decide
example : standardCommitteeSeats 501 = 9 := by decide
```

</details>

> 第十四条　居民委员会成员的选举，采用无记名投票的方式进行。
> 居民委员会成员的选举，必须由18周岁以上的居民过半数、户代表的过半数或者三分之二以上的居民小组代表参加，方为有效。候选人获得过半数选票，始得当选。
> 当选证书由当地人民政府民政主管部门颁发。

[第 14 条 · 选举出席和当选票数 · 查看 Lean 形式化](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举出席和当选票数。居民或户代表参加须严格过半，居民小组代表参加须达到三分之二，候选人须取得过半数选票。 -/
def meetsElectionAttendance (groupRepresentatives : Bool) (present eligible : Nat) : Bool :=
  if groupRepresentatives then decide (2 * eligible ≤ 3 * present)
  else decide (eligible < 2 * present)

def meetsCandidateVoteThreshold (votesFor totalVotes : Nat) : Bool :=
  decide (totalVotes < 2 * votesFor)

theorem six_of_nine_group_representatives_meet_quorum :
    meetsElectionAttendance true 6 9 = true := by decide

example : meetsElectionAttendance true 5 9 = false := by decide
example : meetsElectionAttendance false 5 10 = false := by decide
example : meetsCandidateVoteThreshold 4 6 = true := by decide
example : meetsCandidateVoteThreshold 3 6 = false := by decide
```

</details>

### [山西省科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5)

索引公布日 1998-01-05，施行日 1998-01-05。

> 第七条　省、市（地）、县（市、区）应建立科协。省科协由省级学会和市（地）科协组成;市（地）科协由市（地）级学会和县（市、区）科协组成;县（市、区）科协由县（市、区）级学会和基层科协组成。
> 县级以上科协机关工作人员参照《国家公务员暂行条例》进行管理。

[第 7 条 · 地方科协层级与组成 · 查看 Lean 形式化](山西省科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方科协层级与组成。省、市（地）、县（市、区）各自建立科协，同级学会与下一级科协构成该级科协。 -/
inductive AssociationLevel where
  | province | prefecture | county | grassroots
  deriving DecidableEq

def establishmentRequired : AssociationLevel → Bool
  | .province | .prefecture | .county => true
  | .grassroots => false

def composition : AssociationLevel → Option (AssociationLevel × AssociationLevel)
  | .province => some (.province, .prefecture)
  | .prefecture => some (.prefecture, .county)
  | .county => some (.county, .grassroots)
  | .grassroots => none

theorem county_association_composition :
    composition .county = some (.county, .grassroots) := rfl

example : establishmentRequired .prefecture = true := by decide
example : composition .province ≠ some (.province, .county) := by decide
```

</details>

> 第二十三条　县级以上人民政府应根据当地经济、科学技术和社会发展的需要，保障科学技术馆、青少年科学技术活动中心等科学技术普及设施的建设，充分发挥其示范作用。

[第 23 条 · 地方科普设施建设保障 · 查看 Lean 形式化](山西省科学技术协会条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方科普设施建设保障。按当地经济、科技和社会发展的需要，由县级以上政府保障科学技术馆、青少年科学技术活动中心等科普设施建设。 -/
inductive FacilityKind where
  | scienceMuseum | youthScienceCenter | otherScienceEducation | unrelated

structure DevelopmentNeeds where
  economic : Bool
  scientific : Bool
  social : Bool

def constructionSafeguardRequired (countyOrAbove : Bool) (facility : FacilityKind)
    (needs : DevelopmentNeeds) : Bool :=
  let scienceEducation := match facility with
    | .unrelated => false
    | _ => true
  countyOrAbove && scienceEducation && (needs.economic || needs.scientific || needs.social)

theorem county_government_safeguards_needed_science_museum (needs : DevelopmentNeeds)
    (h : (needs.economic || needs.scientific || needs.social) = true) :
    constructionSafeguardRequired true .scienceMuseum needs = true := by
  simpa [constructionSafeguardRequired] using h

example : constructionSafeguardRequired true .youthScienceCenter ⟨false, true, false⟩ = true := by decide
example : constructionSafeguardRequired false .scienceMuseum ⟨true, true, true⟩ = false := by decide
example : constructionSafeguardRequired true .unrelated ⟨true, true, true⟩ = false := by decide
```

</details>

### [山西省组织实施宪法宣誓办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4)

索引公布日 2015-11-26。

> 第二条　本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者任命、决定任命、批准任命的国家工作人员，以及各级人民政府、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。

[第 2 条 · 就职时公开宣誓 · 查看 Lean 形式化](山西省组织实施宪法宣誓办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就职时公开宣誓。条文所列机关依所列方式产生的国家工作人员，在就职时应当公开宣誓。 -/
def publicOathDue (stateWorker coveredSelection takingOffice : Bool) : Bool :=
  stateWorker && coveredSelection && takingOffice

theorem oathRequiresTakingOffice (stateWorker coveredSelection : Bool) :
    publicOathDue stateWorker coveredSelection false = false := by
  cases stateWorker <;> cases coveredSelection <;> rfl

example : publicOathDue true true true = true := rfl
example : publicOathDue true false true = false := rfl
```

</details>

> 第八条　设区的市、县（市、区）人民代表大会及其常务委员会选举或者任命、决定任命、批准任命的国家工作人员，乡（镇）人民代表大会选举的国家工作人员，在依照法定程序产生后，分别由选举或者任命、决定任命的机关参照本办法组织进行宪法宣誓。
> 县级以上人民政府及其部门、人民法院、人民检察院以及乡镇人民政府任命的国家工作人员，在就职时进行宪法宣誓，宣誓仪式由任命机关组织。

[第 8 条 · 县级以上有关机关和乡镇政府任命人员的宣誓 · 查看 Lean 形式化](山西省组织实施宪法宣誓办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上有关机关和乡镇政府任命人员的宣誓。对第二款适用范围内任命的国家工作人员，由任命机关在就职时组织宣誓。 -/
def appointmentCeremonyConditions (coveredAppointment takingOffice : Bool)
    (appointingAuthority organizingAuthority : Nat) : Prop :=
  coveredAppointment = true ∧ takingOffice = true ∧ organizingAuthority = appointingAuthority

theorem differentOrganizerFails {coveredAppointment takingOffice : Bool}
    {appointingAuthority organizingAuthority : Nat}
    (h : organizingAuthority ≠ appointingAuthority) :
    ¬ appointmentCeremonyConditions coveredAppointment takingOffice
      appointingAuthority organizingAuthority :=
  fun conditions => h conditions.2.2

example : appointmentCeremonyConditions true true 1 1 := by
  unfold appointmentCeremonyConditions; decide
example : ¬ appointmentCeremonyConditions true true 1 2 := by
  unfold appointmentCeremonyConditions; decide
```

</details>

> 第九条　宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
> 宣誓仪式可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由负责组织宣誓仪式的机关指定一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。
> 负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。

[第 9 条 · 宣誓场所和集体宣誓 · 查看 Lean 形式化](山西省组织实施宪法宣誓办法.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣誓场所和集体宣誓。场所须庄重严肃并悬挂国旗或者国徽。集体宣誓由组织机关指定一人领誓，领誓人和其他宣誓人须分别符合规定动作。 -/
def groupOathConditions (solemn flag emblem leaderActions groupActions : Bool)
    (designatedLeaders : Nat) : Prop :=
  solemn = true ∧ (flag = true ∨ emblem = true) ∧ designatedLeaders = 1 ∧
    leaderActions = true ∧ groupActions = true

theorem twoLeadersFail (solemn flag emblem leaderActions groupActions : Bool) :
    ¬ groupOathConditions solemn flag emblem leaderActions groupActions 2 :=
  fun h => (by decide : (2 : Nat) ≠ 1) h.2.2.1

example : groupOathConditions true false true true true 1 := by
  unfold groupOathConditions; decide
example : ¬ groupOathConditions true false false true true 1 := by
  unfold groupOathConditions; decide
```

</details>

### [山西省规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfe9e4b97431f)

索引公布日 2021-07-29，施行日 2021-07-29。

> 第二条　对违反行政管理秩序的行为，尚未制定法律、行政法规和地方性法规,山西省人民政府、设区的市人民政府制定规章需要设定罚款的，适用本规定。
> 对违反行政管理秩序的行为，法律、行政法规和地方性法规已经作出罚款规定，规章需要作具体规定的，应当在法律、行政法规和地方性法规规定的罚款幅度范围内作出规定。

[第 2 条 · 上位规范已规定罚款时地方政府规章细化罚款 · 查看 Lean 形式化](山西省规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上位规范已规定罚款时地方政府规章细化罚款。地方政府规章作具体规定时，罚款幅度须处于上位规范规定的范围内。 -/
def fineRangeWithin (higherLow higherHigh ruleLow ruleHigh : Nat) : Prop :=
  higherLow ≤ ruleLow ∧ ruleLow ≤ ruleHigh ∧ ruleHigh ≤ higherHigh

theorem specificRangeWithinHigherRange {higherLow higherHigh ruleLow ruleHigh : Nat}
    (h : fineRangeWithin higherLow higherHigh ruleLow ruleHigh) :
    higherLow ≤ ruleHigh ∧ ruleLow ≤ higherHigh :=
  ⟨Nat.le_trans h.1 h.2.1, Nat.le_trans h.2.1 h.2.2⟩

example : fineRangeWithin 500 5000 1000 4000 := by unfold fineRangeWithin; decide
example : ¬ fineRangeWithin 500 5000 1000 5001 := by unfold fineRangeWithin; decide
```

</details>

> 第三条　规章对公民、法人和其他组织非经营活动中违反行政管理秩序的行为设定罚款，对公民不得超过二千元，对法人和其他组织不得超过一万元。
> 规章对公民、法人和其他组织经营活动中违反行政管理秩序的行为设定罚款，不得超过五万元，但是对涉及矿山企业安全生产、公共安全、生态环境保护、有限自然资源开发利用以及直接关系公民人身健康、生命财产安全方面违反行政管理秩序的行为，可以设定不得超过二十万元的罚款。

[第 3 条 · 地方政府规章对经营和非经营活动设定罚款的限额 · 查看 Lean 形式化](山西省规章设定罚款限额规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府规章对经营和非经营活动设定罚款的限额。非经营活动按主体区分二千元和一万元，经营活动通常五万元，对条文列举领域可至二十万元。 -/
def fineCap (business citizen listedField : Bool) : Nat :=
  if business then
    if listedField then 200000 else 50000
  else
    if citizen then 2000 else 10000

theorem listedFieldRaisesBusinessCap (citizen : Bool) :
    fineCap true citizen false < fineCap true citizen true := by cases citizen <;> decide

example : 200000 ≤ fineCap true false true := by decide
example : ¬ 2001 ≤ fineCap false true true := by decide
example : fineCap false false false = 10000 := by decide
```

</details>

> 第四条　对违反行政管理秩序的同一行为，设区的市人民政府制定的规章设定的罚款数额，不得超过省人民政府制定的规章设定的罚款数额。

[第 4 条 · 省政府与设区的市政府规章均就同一行为设定罚款 · 查看 Lean 形式化](山西省规章设定罚款限额规定.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省政府与设区的市政府规章均就同一行为设定罚款。设区的市政府规章所定数额不得超过省政府规章所定数额。 -/
def cityFineWithinProvince (provinceFine cityFine : Nat) : Prop :=
  cityFine ≤ provinceFine

theorem cityMaySetEqualAmount (provinceFine : Nat) :
    cityFineWithinProvince provinceFine provinceFine := Nat.le_refl _

example : cityFineWithinProvince 5000 5000 := by unfold cityFineWithinProvince; decide
example : ¬ cityFineWithinProvince 5000 5001 := by unfold cityFineWithinProvince; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [山西省人口和计划生育条例](原文/山西省人口和计划生育条例.md) | [法源](https://wjw.shanxi.gov.cn/zfxxgk/fdzdgknr/flfg/dfxfg/202505/t20250509_9831056.shtml) | 48 | [25](山西省人口和计划生育条例.lean#L16) |
| [山西省人民代表大会及其常务委员会讨论、决定重大事项的规定](原文/山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f) | 17 | [8](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L11) · [9](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L30) · [11](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L49) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) |
| [山西省人民代表大会常务委员会人事任免办法](原文/山西省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396) | 38 | [第 10 条 · 阶段义务](条文补录501.lean#L93) · [11](山西省人民代表大会常务委员会人事任免办法.lean#L11) · [12](山西省人民代表大会常务委员会人事任免办法.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L144) · [第 22 条 · 阶段义务](条文补录501.lean#L106) · [第 24 条 · 阶段义务](条文补录501.lean#L119) · [26](山西省人民代表大会常务委员会人事任免办法.lean#L45) · [第 27 条 · 主体许可行为](条文补录901.lean#L155) · [第 29 条 · 条件义务](条文补录401.lean#L184) |
| [山西省人民代表大会议事规则](原文/山西省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b) | 68 | [6](山西省人民代表大会议事规则.lean#L11) · [第 27 条 · 条件许可行为](条文补录901.lean#L246) · [29](山西省人民代表大会议事规则.lean#L28) · [第 32 条 · 阶段义务](条文补录501.lean#L145) · [第 34 条 · 阶段义务](条文补录501.lean#L158) · [第 50 条 · 条件义务](条文补录401.lean#L223) · [第 53 条 · 条件许可行为](条文补录901.lean#L259) · [第 55 条 · 条件义务](条文补录401.lean#L236) · [第 56 条 · 条件义务](条文补录401.lean#L249) · [59](山西省人民代表大会议事规则.lean#L45) · [第 66 条 · 分句条件义务](条文补录601.lean#L222) |
| [山西省各级人民代表大会常务委员会监督司法工作办法](原文/山西省各级人民代表大会常务委员会监督司法工作办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8) | 21 | [8](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L11) · [9](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L26) · [11](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L43) · [18](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L61) |
| [山西省实施《中华人民共和国人民防空法》办法](原文/山西省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4) | 45 | [9](山西省实施《中华人民共和国人民防空法》办法.lean#L11) · [34](山西省实施《中华人民共和国人民防空法》办法.lean#L29) |
| [山西省实施《中华人民共和国城市居民委员会组织法》办法](原文/山西省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504) | 27 | [5](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [8](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L32) · [14](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49) · [第 20 条 · 各级职责](条文补录701.lean#L859) · [第 25 条 · 直接负责事项](条文补录801.lean#L671) |
| [山西省科学技术协会条例](原文/山西省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5) | 26 | [7](山西省科学技术协会条例.lean#L11) · [23](山西省科学技术协会条例.lean#L37) |
| [山西省组织实施宪法宣誓办法](原文/山西省组织实施宪法宣誓办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4) | 10 | [2](山西省组织实施宪法宣誓办法.lean#L11) · [8](山西省组织实施宪法宣誓办法.lean#L26) · [9](山西省组织实施宪法宣誓办法.lean#L48) |
| [山西省规章设定罚款限额规定](原文/山西省规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfe9e4b97431f) | 5 | [2](山西省规章设定罚款限额规定.lean#L11) · [3](山西省规章设定罚款限额规定.lean#L28) · [4](山西省规章设定罚款限额规定.lean#L47) |
| [山西省一枚印章管审批条例](原文/山西省一枚印章管审批条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范002.lean#L87) · [第 7 条 · 义务](行为规范002.lean#L91) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 义务](行为规范002.lean#L95) · [第 15 条 · 义务](行为规范002.lean#L99) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 并列义务](条文补录401.lean#L41) · [第 24 条 · 义务](行为规范002.lean#L103) · [第 26 条 · 义务](行为规范002.lean#L107) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 29 条 · 施行日](条文补录001.lean#L14) |
| [山西省万家寨引黄工程保护条例](原文/山西省万家寨引黄工程保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7) | 25 | [第 9 条 · 义务](行为规范002.lean#L114) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 14 条 · 义务](行为规范002.lean#L118) · [第 19 条 · 罚款区间](条文补录001.lean#L27) · [第 20 条 · 罚款区间](条文补录001.lean#L40) · [第 21 条 · 罚款区间](数值规则.lean#L11) |
| [山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例](原文/山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b) | 13 | [第 3 条 · 义务](行为规范002.lean#L125) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 13 条 · 施行日](条文补录001.lean#L53) |
| [山西省专利实施和保护条例](原文/山西省专利实施和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7) | 35 | [第 2 条 · 义务](行为规范002.lean#L132) · [第 4 条 · 义务](行为规范002.lean#L136) · [第 5 条 · 义务](行为规范002.lean#L140) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 比例下限](条文补录101.lean#L13) · [第 15 条 · 义务](行为规范002.lean#L144) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 任一情形](条文补录001.lean#L66) · [第 21 条 · 义务](行为规范002.lean#L148) · [第 22 条 · 义务](行为规范002.lean#L152) · [第 24 条 · 义务](行为规范002.lean#L156) · [第 27 条 · 直接负责事项](条文补录801.lean#L11) · [第 29 条 · 全部条件](条文补录001.lean#L88) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [山西省中医药条例](原文/山西省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 义务](行为规范001.lean#L20) · [第 8 条 · 义务](行为规范001.lean#L24) · [第 10 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L36) · [第 18 条 · 义务](行为规范001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L44) · [第 21 条 · 县级以上职责](条文补录701.lean#L14) · [第 22 条 · 义务](行为规范001.lean#L48) · [第 25 条 · 义务](行为规范001.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L56) · [第 27 条 · 义务](行为规范001.lean#L60) · [第 28 条 · 义务](行为规范001.lean#L64) · [第 29 条 · 义务](行为规范001.lean#L68) · [第 30 条 · 义务](行为规范001.lean#L72) · [第 31 条 · 义务](行为规范001.lean#L76) · [第 34 条 · 义务](行为规范001.lean#L80) · [第 35 条 · 义务](行为规范001.lean#L84) · [第 36 条 · 义务](行为规范001.lean#L88) · [第 37 条 · 义务](行为规范001.lean#L92) · [第 39 条 · 义务](行为规范001.lean#L96) · [第 40 条 · 义务](行为规范001.lean#L100) · [第 41 条 · 义务](行为规范001.lean#L104) · [第 42 条 · 义务](行为规范001.lean#L108) · [第 43 条 · 义务](行为规范001.lean#L112) · [第 44 条 · 义务](行为规范001.lean#L116) · [第 45 条 · 义务](行为规范001.lean#L120) · [第 46 条 · 义务](行为规范001.lean#L124) · [第 47 条 · 义务](行为规范001.lean#L128) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L65) |
| [山西省乡村振兴促进条例](原文/山西省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1) | 49 | [第 2 条 · 各级职责](条文补录701.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L135) · [第 7 条 · 义务](行为规范001.lean#L139) · [第 8 条 · 义务](行为规范001.lean#L143) · [第 9 条 · 义务](行为规范001.lean#L147) · [第 10 条 · 义务](行为规范001.lean#L151) · [第 11 条 · 义务](行为规范001.lean#L155) · [第 12 条 · 义务](行为规范001.lean#L159) · [第 13 条 · 义务](行为规范001.lean#L163) · [第 14 条 · 义务](行为规范001.lean#L167) · [第 15 条 · 义务](行为规范001.lean#L171) · [第 16 条 · 义务](行为规范001.lean#L175) · [第 17 条 · 义务](行为规范001.lean#L179) · [第 18 条 · 义务](行为规范001.lean#L183) · [第 19 条 · 义务](行为规范001.lean#L187) · [第 20 条 · 主体许可行为](条文补录901.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L191) · [第 23 条 · 义务](行为规范001.lean#L195) · [第 24 条 · 义务](行为规范001.lean#L199) · [第 26 条 · 义务](行为规范001.lean#L203) · [第 27 条 · 义务](行为规范001.lean#L207) · [第 28 条 · 义务](行为规范001.lean#L211) · [第 29 条 · 义务](行为规范001.lean#L215) · [第 30 条 · 义务](行为规范001.lean#L219) · [第 34 条 · 义务](行为规范001.lean#L223) · [第 35 条 · 义务](行为规范001.lean#L227) · [第 36 条 · 义务](行为规范001.lean#L231) · [第 37 条 · 义务](行为规范001.lean#L235) · [第 39 条 · 义务](行为规范001.lean#L239) · [第 41 条 · 义务](行为规范001.lean#L243) · [第 42 条 · 义务](行为规范001.lean#L247) · [第 43 条 · 义务](行为规范001.lean#L251) · [第 44 条 · 义务](行为规范001.lean#L255) · [第 45 条 · 义务](行为规范001.lean#L259) · [第 46 条 · 义务](行为规范001.lean#L263) · [第 47 条 · 义务](行为规范001.lean#L267) |
| [山西省乡镇人民代表大会工作条例](原文/山西省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff) | 54 | [第 9 条 · 数量下限](条文补录101.lean#L31) · [第 10 条 · 比例下限](条文补录101.lean#L43) · [第 11 条 · 条件许可行为](条文补录901.lean#L25) · [第 19 条 · 分句条件义务](条文补录601.lean#L53) · [第 29 条 · 过半数](条文补录101.lean#L57) · [第 30 条 · 数量上限](条文补录101.lean#L71) · [第 32 条 · 分项义务](条文补录301.lean#L70) · [第 37 条 · 分项义务](条文补录301.lean#L96) · [第 41 条 · 直接负责事项](条文补录801.lean#L56) · [第 46 条 · 义务](行为规范002.lean#L163) · [第 47 条 · 条件许可行为](条文补录901.lean#L38) · [第 49 条 · 条件权利行使](条文补录901.lean#L51) · [第 51 条 · 过半数](条文补录101.lean#L84) · [第 52 条 · 过半数](条文补录101.lean#L97) · [第 54 条 · 施行日](条文补录001.lean#L106) |
| [山西省五台山文化景观保护条例](原文/山西省五台山文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3) | 37 | [第 4 条 · 义务](行为规范002.lean#L170) · [第 5 条 · 并列义务](条文补录401.lean#L67) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 主体权利行使](条文补录901.lean#L64) · [第 10 条 · 义务](行为规范002.lean#L174) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 18 条 · 义务](行为规范002.lean#L178) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 20 条 · 普遍禁止](条文补录701.lean#L53) · [第 32 条 · 义务](行为规范002.lean#L182) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L78) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 罚款区间](条文补录001.lean#L119) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 37 条 · 施行日](条文补录001.lean#L132) |
| [山西省人力资源市场条例](原文/山西省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 3 条 · 义务](行为规范002.lean#L189) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范002.lean#L193) · [第 7 条 · 义务](行为规范002.lean#L197) · [第 9 条 · 义务](行为规范002.lean#L201) · [第 10 条 · 义务](行为规范002.lean#L205) · [第 11 条 · 义务](行为规范002.lean#L209) · [第 12 条 · 义务](行为规范002.lean#L213) · [第 13 条 · 义务](行为规范002.lean#L217) · [第 14 条 · 义务](行为规范002.lean#L221) · [第 15 条 · 义务](行为规范002.lean#L225) · [第 16 条 · 义务](行为规范002.lean#L229) · [第 17 条 · 义务](行为规范002.lean#L233) · [第 18 条 · 义务](行为规范002.lean#L237) · [第 19 条 · 义务](行为规范002.lean#L241) · [第 22 条 · 主体许可行为](条文补录901.lean#L77) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 禁止行为](条文补录001.lean#L145) · [第 29 条 · 禁止行为](条文补录001.lean#L165) · [第 31 条 · 义务](行为规范002.lean#L245) · [第 32 条 · 义务](行为规范002.lean#L249) · [第 34 条 · 义务](行为规范002.lean#L253) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 36 条 · 罚款区间](数值规则.lean#L50) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 38 条 · 施行日](条文补录001.lean#L188) |
| [山西省人工影响天气管理条例](原文/山西省人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L133) · [第 3 条 · 义务](行为规范002.lean#L260) · [第 6 条 · 义务](行为规范002.lean#L264) · [第 9 条 · 义务](行为规范002.lean#L268) · [第 11 条 · 义务](行为规范002.lean#L272) · [第 12 条 · 全部条件](条文补录001.lean#L201) · [第 13 条 · 义务](行为规范002.lean#L276) · [第 14 条 · 全部条件](条文补录001.lean#L219) · [第 15 条 · 列举情形之一](条文补录301.lean#L150) · [第 19 条 · 义务](行为规范002.lean#L280) · [第 20 条 · 义务](行为规范002.lean#L284) · [第 22 条 · 义务](行为规范002.lean#L288) · [第 23 条 · 条件许可行为](条文补录901.lean#L90) · [第 24 条 · 义务](行为规范002.lean#L292) · [第 25 条 · 义务](行为规范002.lean#L296) · [第 26 条 · 义务](行为规范002.lean#L300) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 30 条 · 分项禁止](条文补录301.lean#L172) · [第 31 条 · 义务](行为规范002.lean#L304) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L130) · [第 33 条 · 罚款区间](数值规则.lean#L63) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 35 条 · 施行日](条文补录001.lean#L238) |
| [山西省人才市场管理条例](原文/山西省人才市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7) | 46 | [第 4 条 · 义务](行为规范002.lean#L311) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 11 条 · 期限余量](数值规则.lean#L76) · [第 12 条 · 条件禁止](条文补录401.lean#L80) · [第 14 条 · 义务](行为规范002.lean#L315) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 22 条 · 主体许可行为](条文补录901.lean#L103) · [第 29 条 · 阶段义务](条文补录501.lean#L67) · [第 31 条 · 禁止](行为规范002.lean#L319) · [第 33 条 · 义务](行为规范002.lean#L323) · [第 35 条 · 工作日数余量](条文补录001.lean#L251) · [第 36 条 · 条件权利行使](条文补录901.lean#L116) · [第 37 条 · 条件义务](条文补录401.lean#L106) · [第 38 条 · 条件义务](条文补录401.lean#L119) · [第 40 条 · 罚款区间](条文补录001.lean#L265) |
| [山西省人民代表大会代表建议、批评和意见的提出和处理办法](原文/山西省人民代表大会代表建议、批评和意见的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a) | 49 | [第 4 条 · 并列义务](条文补录401.lean#L132) · [第 9 条 · 义务](行为规范002.lean#L330) · [第 10 条 · 任一情形](条文补录001.lean#L285) · [第 12 条 · 义务](行为规范002.lean#L334) · [第 14 条 · 比例下限](条文补录101.lean#L112) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 期限余量](数值规则.lean#L92) · [第 21 条 · 义务](行为规范002.lean#L338) · [第 22 条 · 义务](行为规范002.lean#L342) · [第 24 条 · 义务](行为规范002.lean#L346) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 义务](行为规范002.lean#L350) · [第 30 条 · 数量上限](条文补录101.lean#L125) · [第 32 条 · 条件义务](条文补录401.lean#L171) · [第 33 条 · 义务](行为规范002.lean#L354) · [第 34 条 · 任一情形](条文补录001.lean#L305) · [第 35 条 · 义务](行为规范002.lean#L358) · [第 38 条 · 分句条件义务](条文补录601.lean#L105) · [第 41 条 · 阶段义务](条文补录501.lean#L80) · [第 42 条 · 义务](行为规范002.lean#L362) · [第 43 条 · 义务](行为规范002.lean#L366) · [第 44 条 · 分句条件义务](条文补录601.lean#L118) · [第 49 条 · 施行日](条文补录001.lean#L321) |
| [山西省人民代表大会代表议案的提出和处理办法](原文/山西省人民代表大会代表议案的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696) | 27 | [第 8 条 · 分项义务](条文补录301.lean#L190) · [第 11 条 · 义务](行为规范002.lean#L373) · [第 12 条 · 过半数](条文补录101.lean#L137) · [第 13 条 · 义务](行为规范002.lean#L377) · [第 16 条 · 条件许可行为](条文补录901.lean#L129) · [第 25 条 · 条件许可行为](条文补录901.lean#L142) · [第 27 条 · 施行日](条文补录001.lean#L334) |
| [山西省人民代表大会常务委员会工作条例](原文/山西省人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c) | 53 | [第 11 条 · 条件许可行为](条文补录901.lean#L168) · [第 15 条 · 主体许可行为](条文补录901.lean#L181) · [第 16 条 · 主体许可行为](条文补录901.lean#L194) · [第 22 条 · 阶段义务](条文补录501.lean#L132) · [第 27 条 · 条件许可行为](条文补录901.lean#L207) · [第 29 条 · 过半数](条文补录101.lean#L151) · [第 31 条 · 义务](行为规范001.lean#L274) · [第 33 条 · 主体许可行为](条文补录901.lean#L220) |
| [山西省人民代表大会常务委员会组成人员守则](原文/山西省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b) | 21 | [第 4 条 · 义务](行为规范001.lean#L281) · [第 5 条 · 义务](行为规范001.lean#L285) · [第 6 条 · 义务](行为规范001.lean#L289) · [第 8 条 · 义务](行为规范001.lean#L293) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 分句条件义务](条文补录601.lean#L157) · [第 11 条 · 并列义务](条文补录401.lean#L210) · [第 12 条 · 义务](行为规范001.lean#L297) · [第 14 条 · 义务](行为规范001.lean#L301) · [第 18 条 · 义务](行为规范001.lean#L305) · [第 19 条 · 义务与禁止](条文补录601.lean#L170) · [第 20 条 · 义务](行为规范001.lean#L309) |
| [山西省人民代表大会常务委员会议事规则](原文/山西省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d) | 54 | [第 6 条 · 条件许可行为](条文补录901.lean#L233) · [第 7 条 · 过半数](条文补录101.lean#L164) · [第 11 条 · 分句条件义务](条文补录601.lean#L183) · [第 17 条 · 义务](行为规范001.lean#L316) · [第 20 条 · 分句条件义务](条文补录601.lean#L196) · [第 44 条 · 分句条件义务](条文补录601.lean#L209) · [第 52 条 · 义务](行为规范001.lean#L320) |
| [山西省人民防空工程建设条例](原文/山西省人民防空工程建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e) | 26 | [第 7 条 · 义务](行为规范002.lean#L384) · [第 12 条 · 日数余量](条文补录001.lean#L347) · [第 19 条 · 阶段义务](条文补录501.lean#L171) · [第 20 条 · 日数余量](条文补录001.lean#L367) · [第 21 条 · 期限余量](数值规则.lean#L105) · [第 23 条 · 罚款上限](条文补录101.lean#L178) |
| [山西省企业工资集体协商条例](原文/山西省企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f) | 44 | [第 3 条 · 义务](行为规范002.lean#L391) · [第 4 条 · 义务](行为规范002.lean#L395) · [第 7 条 · 数量下限](条文补录101.lean#L189) · [第 8 条 · 过半数](条文补录101.lean#L201) · [第 11 条 · 分项义务](条文补录301.lean#L208) · [第 13 条 · 分句条件义务](条文补录601.lean#L235) · [第 14 条 · 义务](行为规范002.lean#L399) · [第 15 条 · 义务与禁止](条文补录601.lean#L248) · [第 20 条 · 日数余量](条文补录001.lean#L380) · [第 22 条 · 义务与禁止](条文补录601.lean#L261) · [第 25 条 · 过半数](条文补录101.lean#L217) · [第 26 条 · 日数余量](条文补录001.lean#L394) · [第 27 条 · 期限余量](数值规则.lean#L118) · [第 28 条 · 日数余量](条文补录001.lean#L408) · [第 32 条 · 任一情形](条文补录001.lean#L421) · [第 33 条 · 任一情形](条文补录001.lean#L438) · [第 38 条 · 日数余量](条文补录001.lean#L455) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 44 条 · 施行日](条文补录001.lean#L468) |
| [山西省企业投资项目承诺制规定](原文/山西省企业投资项目承诺制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f) | 29 | [第 4 条 · 义务](行为规范002.lean#L406) · [第 5 条 · 分项义务](条文补录301.lean#L229) · [第 6 条 · 义务](行为规范002.lean#L410) · [第 7 条 · 义务](行为规范002.lean#L414) · [第 8 条 · 义务](行为规范002.lean#L418) · [第 10 条 · 义务](行为规范002.lean#L422) · [第 11 条 · 阶段义务](条文补录501.lean#L184) · [第 12 条 · 义务](行为规范002.lean#L426) · [第 13 条 · 义务](行为规范002.lean#L430) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 义务](行为规范002.lean#L434) · [第 21 条 · 义务](行为规范002.lean#L438) · [第 22 条 · 直接负责事项](条文补录801.lean#L116) · [第 24 条 · 义务](行为规范002.lean#L442) · [第 29 条 · 施行日](条文补录001.lean#L481) |
| [山西省企业权益保护条例](原文/山西省企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L250) · [第 3 条 · 义务](行为规范001.lean#L327) · [第 5 条 · 义务](行为规范001.lean#L331) · [第 6 条 · 义务](行为规范001.lean#L335) · [第 9 条 · 主体权利行使](条文补录901.lean#L272) · [第 10 条 · 条件权利行使](条文补录901.lean#L285) · [第 16 条 · 阶段义务](条文补录501.lean#L197) · [第 18 条 · 主体权利行使](条文补录901.lean#L298) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 23 条 · 法律行政法规转致](条文补录1001.lean#L182) |
| [山西省企业民主管理条例](原文/山西省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L266) · [第 3 条 · 义务](行为规范001.lean#L342) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L346) · [第 11 条 · 过半数](条文补录101.lean#L232) · [第 17 条 · 主体许可行为](条文补录901.lean#L311) · [第 22 条 · 过半数](条文补录101.lean#L247) · [第 23 条 · 阶段义务](条文补录501.lean#L210) · [第 33 条 · 义务](行为规范001.lean#L350) |
| [山西省企业集体合同条例](原文/山西省企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8) | 41 | [第 11 条 · 比例下限](条文补录101.lean#L260) · [第 12 条 · 日数余量](条文补录001.lean#L494) · [第 15 条 · 比例下限](条文补录101.lean#L276) · [第 17 条 · 直接负责事项](条文补录801.lean#L146) · [第 18 条 · 日数余量](条文补录001.lean#L507) · [第 25 条 · 提前量](条文补录101.lean#L290) · [第 28 条 · 期限余量](数值规则.lean#L131) · [第 29 条 · 日数余量](条文补录001.lean#L520) |
| [山西省优化营商环境条例](原文/山西省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232) | 59 | [第 3 条 · 义务](行为规范002.lean#L449) · [第 4 条 · 义务](行为规范002.lean#L453) · [第 6 条 · 义务](行为规范002.lean#L457) · [第 8 条 · 义务](行为规范002.lean#L461) · [第 9 条 · 义务](行为规范002.lean#L465) · [第 12 条 · 义务](行为规范002.lean#L469) · [第 14 条 · 任一情形](条文补录001.lean#L533) · [第 15 条 · 分项义务](条文补录301.lean#L282) · [第 17 条 · 义务](行为规范002.lean#L473) · [第 19 条 · 条件义务](条文补录401.lean#L275) · [第 20 条 · 义务](行为规范002.lean#L477) · [第 21 条 · 义务](行为规范002.lean#L481) · [第 23 条 · 主体许可行为](条文补录901.lean#L324) · [第 24 条 · 义务](行为规范002.lean#L485) · [第 25 条 · 义务](行为规范002.lean#L489) · [第 26 条 · 义务](行为规范002.lean#L493) · [第 27 条 · 义务](行为规范002.lean#L497) · [第 28 条 · 条件义务](条文补录401.lean#L288) · [第 29 条 · 义务](行为规范002.lean#L501) · [第 30 条 · 义务](行为规范002.lean#L505) · [第 33 条 · 义务](行为规范002.lean#L509) · [第 34 条 · 义务](行为规范002.lean#L513) · [第 36 条 · 各级职责](条文补录701.lean#L66) · [第 39 条 · 义务](行为规范002.lean#L517) · [第 40 条 · 义务](行为规范002.lean#L521) · [第 41 条 · 义务](行为规范002.lean#L525) · [第 45 条 · 义务](行为规范002.lean#L529) · [第 46 条 · 分句条件义务](条文补录601.lean#L287) · [第 48 条 · 普遍禁止](条文补录701.lean#L79) · [第 49 条 · 期限余量](数值规则.lean#L144) · [第 50 条 · 义务](行为规范002.lean#L533) · [第 51 条 · 义务](行为规范002.lean#L537) · [第 52 条 · 条件下的义务与禁止](条文补录601.lean#L300) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 59 条 · 施行日](条文补录001.lean#L550) |
| [山西省传统村落保护条例](原文/山西省传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L302) · [第 4 条 · 义务](行为规范002.lean#L544) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 8 条 · 义务](行为规范002.lean#L548) · [第 11 条 · 阶段义务](条文补录501.lean#L223) · [第 12 条 · 期限余量](数值规则.lean#L158) · [第 14 条 · 普遍禁止](条文补录701.lean#L92) · [第 22 条 · 条件义务](条文补录401.lean#L301) · [第 25 条 · 义务](行为规范002.lean#L552) · [第 27 条 · 条件义务](条文补录401.lean#L314) · [第 28 条 · 县级以上职责](条文补录701.lean#L105) · [第 30 条 · 义务](行为规范002.lean#L556) · [第 31 条 · 义务](行为规范002.lean#L560) · [第 32 条 · 村居委员会职责](条文补录701.lean#L118) · [第 35 条 · 义务](行为规范002.lean#L564) · [第 36 条 · 义务](行为规范002.lean#L568) · [第 38 条 · 义务](行为规范002.lean#L572) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L208) · [第 41 条 · 罚款区间](条文补录001.lean#L563) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 44 条 · 施行日](条文补录001.lean#L577) |
| [山西省体育发展条例](原文/山西省体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf) | 60 | [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 4 条 · 义务](行为规范002.lean#L579) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范002.lean#L583) · [第 7 条 · 义务](行为规范002.lean#L587) · [第 11 条 · 义务](行为规范002.lean#L591) · [第 12 条 · 义务](行为规范002.lean#L595) · [第 13 条 · 村居委员会职责](条文补录701.lean#L131) · [第 14 条 · 义务](行为规范002.lean#L599) · [第 15 条 · 义务](行为规范002.lean#L603) · [第 17 条 · 义务](行为规范002.lean#L607) · [第 18 条 · 义务](行为规范002.lean#L611) · [第 19 条 · 义务](行为规范002.lean#L615) · [第 20 条 · 县级以上职责](条文补录701.lean#L144) · [第 21 条 · 义务](行为规范002.lean#L619) · [第 22 条 · 义务](行为规范002.lean#L623) · [第 23 条 · 义务](行为规范002.lean#L627) · [第 24 条 · 县级以上职责](条文补录701.lean#L157) · [第 25 条 · 义务](行为规范002.lean#L631) · [第 26 条 · 义务](行为规范002.lean#L635) · [第 27 条 · 义务](行为规范002.lean#L639) · [第 29 条 · 义务](行为规范002.lean#L643) · [第 31 条 · 义务](行为规范002.lean#L647) · [第 32 条 · 县级以上职责](条文补录701.lean#L170) · [第 34 条 · 义务](行为规范002.lean#L651) · [第 35 条 · 义务](行为规范002.lean#L655) · [第 36 条 · 义务](行为规范002.lean#L659) · [第 37 条 · 义务](行为规范002.lean#L663) · [第 40 条 · 义务](行为规范002.lean#L667) · [第 42 条 · 义务](行为规范002.lean#L671) · [第 43 条 · 义务](行为规范002.lean#L675) · [第 44 条 · 义务](行为规范002.lean#L679) · [第 48 条 · 数量下限](条文补录101.lean#L301) · [第 55 条 · 县级以上职责](条文补录701.lean#L183) · [第 56 条 · 条件义务](条文补录401.lean#L327) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L234) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 60 条 · 施行日](条文补录001.lean#L590) |
| [山西省体育设施条例](原文/山西省体育设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02) | 29 | [第 4 条 · 义务](行为规范002.lean#L686) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范002.lean#L690) · [第 10 条 · 义务](行为规范002.lean#L694) · [第 14 条 · 期限余量](数值规则.lean#L172) · [第 15 条 · 义务](行为规范002.lean#L698) · [第 16 条 · 义务](行为规范002.lean#L702) · [第 21 条 · 义务](行为规范002.lean#L706) |
| [山西省供热管理条例](原文/山西省供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L335) · [第 4 条 · 义务](行为规范002.lean#L713) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 8 条 · 分句条件义务](条文补录601.lean#L313) · [第 12 条 · 条件义务](条文补录401.lean#L340) · [第 14 条 · 全部条件](条文补录001.lean#L603) · [第 15 条 · 义务](行为规范002.lean#L717) · [第 17 条 · 日数余量](条文补录001.lean#L621) · [第 21 条 · 日数余量](条文补录001.lean#L636) · [第 22 条 · 任一情形](条文补录001.lean#L651) · [第 23 条 · 义务](行为规范002.lean#L721) · [第 26 条 · 义务](行为规范002.lean#L725) · [第 29 条 · 期限余量](数值规则.lean#L185) · [第 30 条 · 禁止](行为规范002.lean#L729) · [第 31 条 · 禁止行为](条文补录001.lean#L667) · [第 32 条 · 禁止行为](条文补录001.lean#L688) · [第 33 条 · 阶段义务](条文补录501.lean#L236) · [第 34 条 · 条件义务](条文补录401.lean#L353) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 42 条 · 并列义务](条文补录401.lean#L366) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L260) · [第 45 条 · 罚款区间](条文补录001.lean#L707) · [第 47 条 · 任一情形](条文补录001.lean#L720) · [第 48 条 · 罚款区间](条文补录001.lean#L736) · [第 49 条 · 罚款区间](条文补录001.lean#L751) · [第 50 条 · 罚款区间](条文补录001.lean#L764) · [第 51 条 · 罚款区间](条文补录001.lean#L780) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 55 条 · 施行日](条文补录001.lean#L797) |
| [山西省促进中小企业发展条例](原文/山西省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2) | 28 | [第 3 条 · 义务](行为规范002.lean#L736) · [第 5 条 · 义务](行为规范002.lean#L740) · [第 6 条 · 义务](行为规范002.lean#L744) · [第 7 条 · 义务](行为规范002.lean#L748) · [第 8 条 · 义务](行为规范002.lean#L752) · [第 9 条 · 义务](行为规范002.lean#L756) · [第 10 条 · 义务](行为规范002.lean#L760) · [第 11 条 · 主体许可行为](条文补录901.lean#L337) · [第 12 条 · 义务](行为规范002.lean#L764) · [第 13 条 · 义务](行为规范002.lean#L768) · [第 14 条 · 期限余量](数值规则.lean#L200) · [第 15 条 · 条件义务](条文补录401.lean#L379) · [第 16 条 · 义务](行为规范002.lean#L772) · [第 17 条 · 义务](行为规范002.lean#L776) · [第 18 条 · 义务](行为规范002.lean#L780) · [第 20 条 · 义务](行为规范002.lean#L784) · [第 21 条 · 义务](行为规范002.lean#L788) · [第 22 条 · 义务](行为规范002.lean#L792) · [第 23 条 · 义务](行为规范002.lean#L796) · [第 24 条 · 义务](行为规范002.lean#L800) · [第 25 条 · 义务](行为规范002.lean#L804) · [第 26 条 · 县级以上职责](条文补录701.lean#L196) · [第 27 条 · 义务](行为规范002.lean#L808) |
| [山西省促进科技成果转化条例](原文/山西省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337) | 39 | [第 11 条 · 义务](行为规范002.lean#L815) · [第 12 条 · 义务](行为规范002.lean#L819) · [第 19 条 · 条件义务](条文补录401.lean#L392) · [第 21 条 · 条件许可行为](条文补录901.lean#L350) · [第 23 条 · 义务](行为规范002.lean#L823) · [第 24 条 · 县级以上职责](条文补录701.lean#L209) · [第 26 条 · 普遍禁止](条文补录701.lean#L222) · [第 31 条 · 主体许可行为](条文补录901.lean#L363) · [第 32 条 · 比例下限](条文补录101.lean#L314) · [第 34 条 · 倍数罚款](条文补录101.lean#L332) · [第 35 条 · 倍数罚款](条文补录101.lean#L346) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 39 条 · 施行日](条文补录001.lean#L810) |
| [山西省促进雁门关农牧交错带发展条例](原文/山西省促进雁门关农牧交错带发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L353) · [第 5 条 · 义务](行为规范002.lean#L830) · [第 7 条 · 义务](行为规范002.lean#L834) · [第 11 条 · 义务](行为规范002.lean#L838) · [第 12 条 · 分句条件义务](条文补录601.lean#L339) · [第 13 条 · 义务](行为规范002.lean#L842) · [第 18 条 · 分句条件禁止](条文补录601.lean#L352) · [第 22 条 · 义务](行为规范002.lean#L846) · [第 36 条 · 主体许可行为](条文补录901.lean#L376) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L312) · [第 39 条 · 罚款区间](条文补录001.lean#L823) · [第 40 条 · 罚款区间](数值规则.lean#L214) · [第 43 条 · 施行日](条文补录001.lean#L836) |
| [山西省保障和促进县域医疗卫生一体化办法](原文/山西省保障和促进县域医疗卫生一体化办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864) | 32 | [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 15 条 · 数量下限](条文补录101.lean#L360) · [第 18 条 · 义务](行为规范002.lean#L853) · [第 19 条 · 义务](行为规范002.lean#L857) · [第 20 条 · 义务](行为规范002.lean#L861) · [第 22 条 · 县级以上职责](条文补录701.lean#L235) · [第 25 条 · 县级以上职责](条文补录701.lean#L248) · [第 27 条 · 义务](行为规范002.lean#L865) · [第 31 条 · 义务](行为规范002.lean#L869) · [第 32 条 · 施行日](条文补录001.lean#L849) |
| [山西省信息化促进条例](原文/山西省信息化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L369) · [第 3 条 · 义务](行为规范002.lean#L876) · [第 6 条 · 义务](行为规范002.lean#L880) · [第 7 条 · 义务](行为规范002.lean#L884) · [第 8 条 · 义务](行为规范002.lean#L888) · [第 9 条 · 普遍禁止](条文补录701.lean#L261) · [第 14 条 · 数量下限](条文补录101.lean#L372) · [第 16 条 · 义务](行为规范002.lean#L892) · [第 18 条 · 义务](行为规范002.lean#L896) · [第 20 条 · 主体权利行使](条文补录901.lean#L389) · [第 21 条 · 义务](行为规范002.lean#L900) · [第 22 条 · 义务](行为规范002.lean#L904) · [第 27 条 · 义务](行为规范002.lean#L908) · [第 29 条 · 义务](行为规范002.lean#L912) · [第 30 条 · 义务](行为规范002.lean#L916) · [第 32 条 · 义务](行为规范002.lean#L920) · [第 33 条 · 义务](行为规范002.lean#L924) · [第 34 条 · 义务](行为规范002.lean#L928) · [第 37 条 · 义务](行为规范002.lean#L932) · [第 38 条 · 义务](行为规范002.lean#L936) · [第 39 条 · 义务](行为规范002.lean#L940) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 46 条 · 义务](行为规范002.lean#L944) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L325) · [第 48 条 · 倍数罚款](条文补录101.lean#L384) · [第 50 条 · 罚款区间](数值规则.lean#L227) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L338) |
| [山西省全民阅读促进条例](原文/山西省全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d) | 33 | [第 3 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 义务](行为规范002.lean#L951) · [第 6 条 · 义务](行为规范002.lean#L955) · [第 7 条 · 义务](行为规范002.lean#L959) · [第 8 条 · 义务](行为规范002.lean#L963) · [第 14 条 · 义务](行为规范002.lean#L967) · [第 15 条 · 义务](行为规范002.lean#L971) · [第 16 条 · 义务](行为规范002.lean#L975) · [第 18 条 · 义务](行为规范002.lean#L979) · [第 21 条 · 义务](行为规范002.lean#L983) · [第 22 条 · 义务](行为规范002.lean#L987) · [第 28 条 · 义务](行为规范002.lean#L991) · [第 30 条 · 义务](行为规范002.lean#L995) · [第 32 条 · 义务](行为规范002.lean#L999) · [第 33 条 · 施行日](条文补录001.lean#L862) |
| [山西省公共图书馆条例](原文/山西省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L385) · [第 4 条 · 义务](行为规范002.lean#L1006) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 义务](行为规范002.lean#L1010) · [第 7 条 · 义务](行为规范002.lean#L1014) · [第 10 条 · 义务](行为规范002.lean#L1018) · [第 12 条 · 条件义务](条文补录401.lean#L405) · [第 13 条 · 义务](行为规范002.lean#L1022) · [第 19 条 · 期限余量](数值规则.lean#L240) · [第 20 条 · 各级职责](条文补录701.lean#L274) · [第 21 条 · 分句条件义务](条文补录601.lean#L378) · [第 26 条 · 义务](行为规范002.lean#L1026) · [第 27 条 · 主体许可行为](条文补录901.lean#L402) · [第 30 条 · 数量下限](条文补录101.lean#L398) · [第 34 条 · 县级以上职责](条文补录701.lean#L287) · [第 35 条 · 义务](行为规范002.lean#L1030) · [第 36 条 · 义务](行为规范002.lean#L1034) · [第 37 条 · 义务](行为规范002.lean#L1038) · [第 39 条 · 分项义务](条文补录301.lean#L401) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L351) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 45 条 · 施行日](条文补录001.lean#L875) |
| [山西省公共文化服务保障条例](原文/山西省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L420) · [第 4 条 · 义务](行为规范002.lean#L1045) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 8 条 · 禁止](行为规范002.lean#L1049) · [第 9 条 · 条件义务](条文补录401.lean#L418) · [第 12 条 · 义务](行为规范002.lean#L1053) · [第 13 条 · 义务](行为规范002.lean#L1057) · [第 14 条 · 义务](行为规范002.lean#L1061) · [第 15 条 · 数量下限](条文补录101.lean#L415) · [第 17 条 · 义务](行为规范002.lean#L1065) · [第 18 条 · 义务](行为规范002.lean#L1069) · [第 21 条 · 县级以上职责](条文补录701.lean#L300) · [第 23 条 · 义务](行为规范002.lean#L1073) · [第 24 条 · 义务](行为规范002.lean#L1077) · [第 25 条 · 义务](行为规范002.lean#L1081) · [第 26 条 · 义务](行为规范002.lean#L1085) · [第 27 条 · 义务](行为规范002.lean#L1089) · [第 28 条 · 义务](行为规范002.lean#L1093) · [第 29 条 · 主体许可行为](条文补录901.lean#L415) · [第 30 条 · 义务](行为规范002.lean#L1097) · [第 31 条 · 义务](行为规范002.lean#L1101) · [第 32 条 · 义务](行为规范002.lean#L1105) · [第 33 条 · 义务](行为规范002.lean#L1109) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L390) · [第 35 条 · 倍数罚款](条文补录101.lean#L428) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 37 条 · 施行日](条文补录001.lean#L888) |
| [山西省公路条例](原文/山西省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61) | 68 | [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 11 条 · 义务](行为规范003.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L249) · [第 13 条 · 期限余量](数值规则.lean#L254) · [第 14 条 · 条件义务](条文补录401.lean#L431) · [第 17 条 · 义务](行为规范003.lean#L16) · [第 19 条 · 阶段义务](条文补录501.lean#L262) · [第 20 条 · 义务](行为规范003.lean#L20) · [第 21 条 · 阶段义务](条文补录501.lean#L275) · [第 25 条 · 条件义务](条文补录401.lean#L444) · [第 27 条 · 普遍禁止](条文补录701.lean#L313) · [第 28 条 · 义务与禁止](条文补录601.lean#L391) · [第 29 条 · 阶段义务](条文补录501.lean#L288) · [第 30 条 · 并列义务](条文补录401.lean#L457) · [第 33 条 · 义务](行为规范003.lean#L24) · [第 40 条 · 条件义务](条文补录401.lean#L470) · [第 44 条 · 日数余量](条文补录001.lean#L901) · [第 46 条 · 条件义务](条文补录401.lean#L483) · [第 47 条 · 义务](行为规范003.lean#L28) · [第 48 条 · 并列义务](条文补录401.lean#L496) · [第 49 条 · 并列义务](条文补录401.lean#L509) · [第 50 条 · 义务](行为规范003.lean#L32) · [第 53 条 · 主体许可行为](条文补录901.lean#L428) · [第 55 条 · 条件下的义务与禁止](条文补录601.lean#L404) · [第 58 条 · 罚款区间](条文补录001.lean#L915) · [第 59 条 · 罚款区间](条文补录001.lean#L928) · [第 60 条 · 罚款区间](条文补录001.lean#L941) · [第 61 条 · 罚款区间](条文补录001.lean#L954) · [第 62 条 · 罚款区间](条文补录001.lean#L969) · [第 65 条 · 罚款区间](条文补录001.lean#L982) |
| [山西省军事设施保护条例](原文/山西省军事设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L436) · [第 7 条 · 义务](行为规范003.lean#L39) · [第 12 条 · 义务](行为规范003.lean#L43) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L416) · [第 28 条 · 施行日](条文补录001.lean#L995) |
| [山西省农业机械化条例](原文/山西省农业机械化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955) | 45 | [第 3 条 · 义务](行为规范003.lean#L50) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 义务](行为规范003.lean#L54) · [第 7 条 · 义务](行为规范003.lean#L58) · [第 8 条 · 义务](行为规范003.lean#L62) · [第 9 条 · 义务](行为规范003.lean#L66) · [第 10 条 · 并列义务](条文补录401.lean#L522) · [第 11 条 · 义务](行为规范003.lean#L70) · [第 13 条 · 县级以上职责](条文补录701.lean#L326) · [第 17 条 · 义务](行为规范003.lean#L74) · [第 18 条 · 义务](行为规范003.lean#L78) · [第 21 条 · 义务](行为规范003.lean#L82) · [第 22 条 · 县级以上职责](条文补录701.lean#L339) · [第 26 条 · 义务](行为规范003.lean#L86) · [第 28 条 · 义务](行为规范003.lean#L90) · [第 29 条 · 义务](行为规范003.lean#L94) · [第 30 条 · 义务](行为规范003.lean#L98) · [第 33 条 · 义务](行为规范003.lean#L102) · [第 34 条 · 义务](行为规范003.lean#L106) · [第 36 条 · 期限余量](数值规则.lean#L269) · [第 38 条 · 条件禁止](条文补录401.lean#L535) · [第 39 条 · 义务](行为规范003.lean#L110) · [第 41 条 · 罚款区间](条文补录001.lean#L1008) · [第 42 条 · 罚款区间](条文补录001.lean#L1021) · [第 43 条 · 罚款区间](条文补录001.lean#L1034) |
| [山西省农产品质量安全条例](原文/山西省农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L452) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 县级以上职责](条文补录701.lean#L352) · [第 7 条 · 义务](行为规范003.lean#L117) · [第 8 条 · 义务](行为规范003.lean#L121) · [第 9 条 · 义务](行为规范003.lean#L125) · [第 11 条 · 义务](行为规范003.lean#L129) · [第 15 条 · 普遍禁止](条文补录701.lean#L365) · [第 18 条 · 数量下限](条文补录101.lean#L445) · [第 20 条 · 县级以上职责](条文补录701.lean#L378) · [第 22 条 · 义务](行为规范003.lean#L133) · [第 23 条 · 禁止行为](条文补录001.lean#L1047) · [第 26 条 · 条件义务](条文补录401.lean#L548) · [第 29 条 · 分句条件禁止](条文补录601.lean#L417) · [第 30 条 · 分句条件义务](条文补录601.lean#L430) · [第 32 条 · 义务](行为规范003.lean#L137) · [第 34 条 · 县级以上职责](条文补录701.lean#L391) · [第 35 条 · 期限余量](数值规则.lean#L284) · [第 36 条 · 义务](行为规范003.lean#L141) · [第 38 条 · 县级以上职责](条文补录701.lean#L404) · [第 39 条 · 条件义务](条文补录401.lean#L561) · [第 40 条 · 义务](行为规范003.lean#L145) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L429) · [第 42 条 · 罚款区间](条文补录001.lean#L1066) · [第 43 条 · 罚款区间](条文补录001.lean#L1081) · [第 44 条 · 罚款区间](条文补录001.lean#L1094) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 46 条 · 施行日](条文补录001.lean#L1109) |
| [山西省农作物种子条例](原文/山西省农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L468) · [第 3 条 · 义务](行为规范003.lean#L152) · [第 4 条 · 义务](行为规范003.lean#L156) · [第 6 条 · 义务](行为规范003.lean#L160) · [第 7 条 · 条件义务](条文补录401.lean#L574) · [第 10 条 · 义务](行为规范003.lean#L164) · [第 13 条 · 分句条件禁止](条文补录601.lean#L443) · [第 14 条 · 全部条件](条文补录001.lean#L1122) · [第 19 条 · 任一情形](条文补录001.lean#L1141) · [第 21 条 · 条件下的两项禁止](条文补录601.lean#L456) · [第 24 条 · 列举情形之一](条文补录301.lean#L485) · [第 31 条 · 义务](行为规范003.lean#L168) · [第 33 条 · 义务](行为规范003.lean#L172) · [第 34 条 · 义务](行为规范003.lean#L176) · [第 35 条 · 义务](行为规范003.lean#L180) · [第 36 条 · 义务](行为规范003.lean#L184) · [第 37 条 · 义务](行为规范003.lean#L188) · [第 38 条 · 义务](行为规范003.lean#L192) · [第 39 条 · 义务](行为规范003.lean#L196) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L455) · [第 41 条 · 罚款区间](数值规则.lean#L300) · [第 42 条 · 罚款区间](条文补录001.lean#L1158) · [第 43 条 · 罚款区间](条文补录001.lean#L1171) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L468) |
| [山西省农民专业合作社条例](原文/山西省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L507) · [第 3 条 · 义务](行为规范001.lean#L357) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 两项禁止](条文补录601.lean#L469) · [第 8 条 · 条件义务](条文补录401.lean#L587) · [第 14 条 · 义务](行为规范001.lean#L361) · [第 18 条 · 义务](行为规范001.lean#L365) · [第 23 条 · 义务](行为规范001.lean#L369) · [第 25 条 · 义务](行为规范001.lean#L373) |
| [山西省农民工权益保护条例](原文/山西省农民工权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0) | 47 | [第 3 条 · 义务](行为规范003.lean#L203) · [第 5 条 · 禁止](行为规范003.lean#L207) · [第 6 条 · 条件权利行使](条文补录901.lean#L441) · [第 8 条 · 义务](行为规范003.lean#L211) · [第 11 条 · 数量上限](条文补录101.lean#L462) · [第 12 条 · 义务](行为规范003.lean#L215) · [第 13 条 · 并列义务](条文补录401.lean#L600) · [第 17 条 · 义务与禁止](条文补录601.lean#L482) · [第 18 条 · 义务](行为规范003.lean#L219) · [第 19 条 · 义务](行为规范003.lean#L223) · [第 20 条 · 义务](行为规范003.lean#L227) · [第 21 条 · 禁止](行为规范003.lean#L231) · [第 22 条 · 各级职责](条文补录701.lean#L417) · [第 23 条 · 义务](行为规范003.lean#L235) · [第 24 条 · 义务](行为规范003.lean#L239) · [第 28 条 · 义务](行为规范003.lean#L243) · [第 31 条 · 义务](行为规范003.lean#L247) · [第 32 条 · 义务](行为规范003.lean#L251) · [第 33 条 · 义务](行为规范003.lean#L255) · [第 44 条 · 罚款区间](数值规则.lean#L313) |
| [山西省创新驱动高质量发展条例](原文/山西省创新驱动高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb) | 53 | [第 3 条 · 义务](行为规范003.lean#L262) · [第 4 条 · 义务](行为规范003.lean#L266) · [第 6 条 · 义务](行为规范003.lean#L270) · [第 7 条 · 义务](行为规范003.lean#L274) · [第 8 条 · 义务](行为规范003.lean#L278) · [第 10 条 · 义务](行为规范003.lean#L282) · [第 11 条 · 义务](行为规范003.lean#L286) · [第 14 条 · 主体许可行为](条文补录901.lean#L454) · [第 15 条 · 义务](行为规范003.lean#L290) · [第 16 条 · 义务](行为规范003.lean#L294) · [第 21 条 · 义务](行为规范003.lean#L298) · [第 24 条 · 义务](行为规范003.lean#L302) · [第 25 条 · 义务](行为规范003.lean#L306) · [第 27 条 · 义务](行为规范003.lean#L310) · [第 28 条 · 义务](行为规范003.lean#L314) · [第 30 条 · 义务](行为规范003.lean#L318) · [第 31 条 · 义务](行为规范003.lean#L322) · [第 35 条 · 义务](行为规范003.lean#L326) · [第 36 条 · 主体许可行为](条文补录901.lean#L467) · [第 37 条 · 义务](行为规范003.lean#L330) · [第 39 条 · 义务](行为规范003.lean#L334) · [第 41 条 · 义务](行为规范003.lean#L338) · [第 43 条 · 主体许可行为](条文补录901.lean#L480) · [第 46 条 · 义务](行为规范003.lean#L342) · [第 47 条 · 义务](行为规范003.lean#L346) · [第 48 条 · 义务](行为规范003.lean#L350) · [第 49 条 · 义务](行为规范003.lean#L354) · [第 51 条 · 义务](行为规范003.lean#L358) · [第 52 条 · 义务](行为规范003.lean#L362) · [第 53 条 · 施行日](条文补录001.lean#L1184) |
| [山西省制造业高质量发展促进条例](原文/山西省制造业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686) | 43 | [第 4 条 · 义务](行为规范003.lean#L369) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范003.lean#L373) · [第 7 条 · 义务](行为规范003.lean#L377) · [第 8 条 · 义务](行为规范003.lean#L381) · [第 9 条 · 义务](行为规范003.lean#L385) · [第 10 条 · 义务](行为规范003.lean#L389) · [第 11 条 · 义务](行为规范003.lean#L393) · [第 12 条 · 义务](行为规范003.lean#L397) · [第 13 条 · 义务](行为规范003.lean#L401) · [第 14 条 · 义务](行为规范003.lean#L405) · [第 18 条 · 义务](行为规范003.lean#L409) · [第 19 条 · 义务](行为规范003.lean#L413) · [第 20 条 · 义务](行为规范003.lean#L417) · [第 21 条 · 义务](行为规范003.lean#L421) · [第 22 条 · 义务](行为规范003.lean#L425) · [第 25 条 · 义务](行为规范003.lean#L429) · [第 26 条 · 义务](行为规范003.lean#L433) · [第 27 条 · 义务](行为规范003.lean#L437) · [第 29 条 · 义务](行为规范003.lean#L441) · [第 30 条 · 义务](行为规范003.lean#L445) · [第 31 条 · 义务](行为规范003.lean#L449) · [第 33 条 · 义务](行为规范003.lean#L453) · [第 34 条 · 义务](行为规范003.lean#L457) · [第 35 条 · 县级以上职责](条文补录701.lean#L430) · [第 36 条 · 义务](行为规范003.lean#L461) · [第 37 条 · 义务](行为规范003.lean#L465) · [第 39 条 · 义务](行为规范003.lean#L469) · [第 40 条 · 分句条件义务](条文补录601.lean#L495) · [第 41 条 · 义务](行为规范003.lean#L473) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 43 条 · 施行日](条文补录001.lean#L1197) |
| [山西省动物防疫条例](原文/山西省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L523) · [第 6 条 · 义务](行为规范003.lean#L480) · [第 8 条 · 义务](行为规范003.lean#L484) · [第 10 条 · 阶段义务](条文补录501.lean#L301) · [第 11 条 · 条件禁止](条文补录401.lean#L613) · [第 14 条 · 提前量](条文补录101.lean#L475) · [第 17 条 · 数量下限](条文补录101.lean#L488) · [第 19 条 · 数量下限](条文补录101.lean#L501) · [第 21 条 · 义务](行为规范003.lean#L488) · [第 22 条 · 数量下限](条文补录101.lean#L513) · [第 27 条 · 列举情形之一](条文补录301.lean#L539) · [第 30 条 · 罚款区间](数值规则.lean#L326) · [第 31 条 · 罚款区间](条文补录001.lean#L1210) · [第 32 条 · 罚款区间](条文补录001.lean#L1223) |
| [山西省劳动合同条例](原文/山西省劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21) | 44 | [第 3 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 义务](行为规范003.lean#L495) · [第 14 条 · 数量下限](条文补录101.lean#L527) · [第 17 条 · 条件义务](条文补录401.lean#L626) · [第 18 条 · 义务](行为规范003.lean#L499) · [第 20 条 · 数量下限](条文补录101.lean#L538) · [第 22 条 · 义务](行为规范003.lean#L503) · [第 28 条 · 提前量](条文补录101.lean#L550) · [第 32 条 · 日数余量](条文补录001.lean#L1236) · [第 34 条 · 义务](行为规范003.lean#L507) · [第 35 条 · 期限余量](数值规则.lean#L339) · [第 38 条 · 年满周岁](条文补录101.lean#L573) |
| [山西省历史文化名城名镇名村保护条例](原文/山西省历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L558) · [第 4 条 · 村居委员会职责](条文补录701.lean#L443) · [第 5 条 · 职责分工事项](条文补录801.lean#L371) · [第 6 条 · 县级以上职责](条文补录701.lean#L456) · [第 8 条 · 义务](行为规范003.lean#L514) · [第 10 条 · 全部条件](条文补录001.lean#L1250) · [第 12 条 · 分项义务](条文补录301.lean#L574) · [第 16 条 · 主体许可行为](条文补录901.lean#L493) · [第 19 条 · 分句条件义务](条文补录601.lean#L508) · [第 24 条 · 阶段义务](条文补录501.lean#L314) · [第 25 条 · 列举情形之一](条文补录301.lean#L595) · [第 26 条 · 义务](行为规范003.lean#L518) · [第 29 条 · 县级以上职责](条文补录701.lean#L469) · [第 35 条 · 分项义务](条文补录301.lean#L616) · [第 39 条 · 条件义务](条文补录401.lean#L639) · [第 40 条 · 义务](行为规范003.lean#L522) · [第 45 条 · 义务](行为规范003.lean#L526) · [第 46 条 · 义务](行为规范003.lean#L530) · [第 48 条 · 义务](行为规范003.lean#L534) · [第 49 条 · 主体权利行使](条文补录901.lean#L506) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L494) · [第 52 条 · 罚款区间](数值规则.lean#L352) · [第 54 条 · 施行日](条文补录001.lean#L1266) |
| [山西省反不正当竞争条例](原文/山西省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82) | 20 | [第 2 条 · 地域和事项](条文补录301.lean#L637) · [第 4 条 · 义务](行为规范003.lean#L541) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L482) · [第 7 条 · 义务](行为规范003.lean#L545) · [第 8 条 · 义务](行为规范003.lean#L549) · [第 10 条 · 条件义务](条文补录401.lean#L652) · [第 12 条 · 条件义务](条文补录401.lean#L665) · [第 13 条 · 条件义务](条文补录401.lean#L678) · [第 14 条 · 义务](行为规范003.lean#L553) · [第 15 条 · 义务](行为规范003.lean#L557) · [第 16 条 · 条件义务](条文补录401.lean#L691) · [第 17 条 · 义务](行为规范003.lean#L561) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 20 条 · 施行日](条文补录001.lean#L1279) |
| [山西省各级人民代表大会常务委员会专题询问办法](原文/山西省各级人民代表大会常务委员会专题询问办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2) | 16 | [第 6 条 · 义务](行为规范003.lean#L568) · [第 7 条 · 义务](行为规范003.lean#L572) · [第 8 条 · 义务](行为规范003.lean#L576) · [第 12 条 · 日数余量](条文补录001.lean#L1292) · [第 13 条 · 期限余量](数值规则.lean#L365) · [第 14 条 · 义务](行为规范003.lean#L580) |
| [山西省各级人民代表大会常务委员会规范性文件备案审查条例](原文/山西省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d) | 43 | [第 13 条 · 日数余量](条文补录001.lean#L1305) · [第 14 条 · 义务](行为规范003.lean#L587) · [第 18 条 · 日数余量](条文补录001.lean#L1321) · [第 19 条 · 日数余量](条文补录001.lean#L1337) · [第 22 条 · 任一情形](条文补录001.lean#L1351) · [第 23 条 · 任一情形](条文补录001.lean#L1371) · [第 26 条 · 日数余量](条文补录001.lean#L1390) · [第 27 条 · 任一情形](条文补录001.lean#L1403) · [第 29 条 · 义务](行为规范003.lean#L591) · [第 30 条 · 期限余量](数值规则.lean#L378) · [第 31 条 · 日数余量](条文补录001.lean#L1422) · [第 32 条 · 日数余量](条文补录001.lean#L1437) · [第 39 条 · 日数余量](条文补录001.lean#L1456) · [第 40 条 · 条件义务](条文补录401.lean#L704) · [第 43 条 · 施行日](条文补录001.lean#L1470) |
| [山西省各级人民代表大会选举实施细则](原文/山西省各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346) | 65 | [第 7 条 · 条件义务](条文补录401.lean#L717) · [第 8 条 · 日数余量](条文补录001.lean#L1483) · [第 12 条 · 数量上限](条文补录101.lean#L584) · [第 28 条 · 年满周岁](条文补录101.lean#L599) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 31 条 · 期限余量](数值规则.lean#L392) · [第 37 条 · 数量下限](条文补录101.lean#L613) · [第 40 条 · 普遍禁止](条文补录701.lean#L495) · [第 42 条 · 义务](行为规范003.lean#L598) · [第 43 条 · 过半数](条文补录101.lean#L624) · [第 46 条 · 数量上限](条文补录101.lean#L639) · [第 52 条 · 禁止](行为规范003.lean#L602) · [第 59 条 · 条件义务](条文补录401.lean#L730) |
| [山西省哲学社会科学普及条例](原文/山西省哲学社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L653) · [第 5 条 · 义务](行为规范003.lean#L609) · [第 6 条 · 义务](行为规范003.lean#L613) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L508) · [第 12 条 · 主体许可行为](条文补录901.lean#L519) · [第 14 条 · 义务](行为规范003.lean#L617) · [第 18 条 · 义务](行为规范003.lean#L621) · [第 19 条 · 义务](行为规范003.lean#L625) · [第 20 条 · 义务](行为规范003.lean#L629) · [第 23 条 · 义务](行为规范003.lean#L633) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 29 条 · 施行日](条文补录001.lean#L1507) |
| [山西省国有土地上房屋征收与补偿条例](原文/山西省国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L669) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 义务](行为规范003.lean#L640) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 10 条 · 数量上限](条文补录101.lean#L653) · [第 11 条 · 日数余量](条文补录001.lean#L1520) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 14 条 · 数量下限](条文补录101.lean#L665) · [第 16 条 · 日数余量](条文补录001.lean#L1535) · [第 18 条 · 条件义务](条文补录401.lean#L743) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 20 条 · 分项义务](条文补录301.lean#L685) · [第 21 条 · 数量上限](条文补录101.lean#L678) · [第 23 条 · 条件义务](条文补录401.lean#L756) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 28 条 · 条件许可行为](条文补录901.lean#L532) · [第 30 条 · 分句条件义务](条文补录601.lean#L586) · [第 32 条 · 分句条件义务](条文补录601.lean#L599) · [第 33 条 · 主体许可行为](条文补录901.lean#L545) · [第 35 条 · 义务](行为规范003.lean#L644) · [第 36 条 · 并列义务](条文补录401.lean#L769) · [第 37 条 · 分项义务](条文补录301.lean#L703) · [第 40 条 · 义务](行为规范003.lean#L648) · [第 41 条 · 期限余量](数值规则.lean#L405) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L585) |
| [山西省土地整治条例](原文/山西省土地整治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076) | 37 | [第 4 条 · 职责分工事项](条文补录801.lean#L416) · [第 10 条 · 全部条件](条文补录001.lean#L1549) · [第 13 条 · 阶段义务](条文补录501.lean#L327) · [第 15 条 · 分句条件义务](条文补录601.lean#L612) · [第 17 条 · 数量下限](条文补录101.lean#L689) · [第 18 条 · 义务](行为规范003.lean#L655) · [第 20 条 · 条件义务](条文补录401.lean#L782) · [第 26 条 · 职责分工事项](条文补录801.lean#L431) · [第 27 条 · 义务](行为规范003.lean#L659) · [第 28 条 · 条件义务](条文补录401.lean#L795) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L598) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 37 条 · 施行日](条文补录001.lean#L1566) |
| [山西省土壤污染防治条例](原文/山西省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L724) · [第 3 条 · 义务](行为规范003.lean#L666) · [第 9 条 · 义务](行为规范003.lean#L670) · [第 10 条 · 义务](行为规范003.lean#L674) · [第 11 条 · 义务](行为规范003.lean#L678) · [第 12 条 · 分项义务](条文补录301.lean#L740) · [第 19 条 · 义务](行为规范003.lean#L682) · [第 20 条 · 义务](行为规范003.lean#L686) · [第 25 条 · 条件义务](条文补录401.lean#L808) · [第 32 条 · 义务](行为规范003.lean#L690) · [第 33 条 · 义务](行为规范003.lean#L694) · [第 34 条 · 义务](行为规范003.lean#L698) · [第 35 条 · 义务](行为规范003.lean#L702) · [第 37 条 · 义务](行为规范003.lean#L706) · [第 39 条 · 义务](行为规范003.lean#L710) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L637) · [第 42 条 · 罚款区间](数值规则.lean#L419) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 45 条 · 施行日](条文补录001.lean#L1579) |
| [山西省地方志工作条例](原文/山西省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c) | 22 | [第 3 条 · 义务](行为规范001.lean#L380) · [第 5 条 · 义务](行为规范001.lean#L384) · [第 6 条 · 普遍禁止](条文补录701.lean#L521) · [第 13 条 · 义务](行为规范001.lean#L388) · [第 14 条 · 义务](行为规范001.lean#L392) |
| [山西省地方病防治条例](原文/山西省地方病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L761) · [第 4 条 · 义务](行为规范003.lean#L717) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范003.lean#L721) · [第 7 条 · 义务](行为规范003.lean#L725) · [第 9 条 · 义务](行为规范003.lean#L729) · [第 10 条 · 义务](行为规范003.lean#L733) · [第 14 条 · 义务](行为规范003.lean#L737) · [第 16 条 · 县级以上职责](条文补录701.lean#L534) · [第 18 条 · 义务](行为规范003.lean#L741) · [第 19 条 · 义务](行为规范003.lean#L745) · [第 21 条 · 义务](行为规范003.lean#L749) · [第 22 条 · 义务](行为规范003.lean#L753) · [第 23 条 · 县级以上职责](条文补录701.lean#L547) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 26 条 · 施行日](条文补录001.lean#L1592) |
| [山西省地方立法条例](原文/山西省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4) | 105 | [第 10 条 · 并列义务](条文补录401.lean#L821) · [第 16 条 · 义务](行为规范003.lean#L760) · [第 17 条 · 直接负责事项](条文补录801.lean#L461) · [第 19 条 · 分句条件义务](条文补录601.lean#L625) · [第 21 条 · 阶段义务](条文补录501.lean#L340) · [第 26 条 · 主体许可行为](条文补录901.lean#L558) · [第 33 条 · 过半数](条文补录101.lean#L705) · [第 36 条 · 条件许可行为](条文补录901.lean#L571) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 43 条 · 条件义务](条文补录401.lean#L834) · [第 50 条 · 分句条件义务](条文补录601.lean#L651) · [第 51 条 · 条件义务](条文补录401.lean#L847) · [第 52 条 · 数量下限](条文补录101.lean#L718) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 60 条 · 过半数](条文补录101.lean#L729) · [第 61 条 · 主体许可行为](条文补录901.lean#L584) · [第 65 条 · 阶段义务](条文补录501.lean#L353) · [第 72 条 · 过半数](条文补录101.lean#L744) · [第 73 条 · 期限余量](数值规则.lean#L432) · [第 80 条 · 过半数](条文补录101.lean#L757) · [第 83 条 · 条件禁止](条文补录401.lean#L860) · [第 87 条 · 任一情形](条文补录001.lean#L1605) · [第 89 条 · 日数余量](条文补录001.lean#L1623) · [第 91 条 · 日数余量](条文补录001.lean#L1636) · [第 96 条 · 日数余量](条文补录001.lean#L1650) · [第 97 条 · 条件义务](条文补录401.lean#L873) · [第 100 条 · 日数余量](条文补录001.lean#L1665) · [第 104 条 · 义务](行为规范003.lean#L764) |
| [山西省地质灾害防治条例](原文/山西省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58) | 34 | [第 3 条 · 义务](行为规范003.lean#L771) · [第 4 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 县级以上职责](条文补录701.lean#L560) · [第 7 条 · 义务](行为规范003.lean#L775) · [第 8 条 · 义务](行为规范003.lean#L779) · [第 10 条 · 义务](行为规范003.lean#L783) · [第 11 条 · 义务](行为规范003.lean#L787) · [第 12 条 · 义务](行为规范003.lean#L791) · [第 13 条 · 义务](行为规范003.lean#L795) · [第 19 条 · 条件许可行为](条文补录901.lean#L597) · [第 20 条 · 义务](行为规范003.lean#L799) · [第 23 条 · 义务](行为规范003.lean#L803) · [第 28 条 · 义务](行为规范003.lean#L807) · [第 29 条 · 法律法规转致](条文补录1001.lean#L676) · [第 30 条 · 罚款区间](数值规则.lean#L445) |
| [山西省城乡垃圾管理条例](原文/山西省城乡垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587) | 60 | [第 2 条 · 地域和事项](条文补录301.lean#L778) · [第 4 条 · 义务](行为规范003.lean#L814) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 义务](行为规范003.lean#L818) · [第 15 条 · 条件义务](条文补录401.lean#L886) · [第 18 条 · 义务](行为规范003.lean#L822) · [第 26 条 · 分项义务](条文补录301.lean#L795) · [第 27 条 · 义务](行为规范003.lean#L826) · [第 28 条 · 条件义务](条文补录401.lean#L899) · [第 29 条 · 义务](行为规范003.lean#L830) · [第 32 条 · 义务](行为规范003.lean#L834) · [第 34 条 · 义务](行为规范003.lean#L838) · [第 43 条 · 义务](行为规范003.lean#L842) · [第 46 条 · 并列义务](条文补录401.lean#L912) · [第 47 条 · 分项义务](条文补录301.lean#L815) · [第 48 条 · 义务](行为规范003.lean#L846) · [第 49 条 · 义务](行为规范003.lean#L850) · [第 50 条 · 条件许可行为](条文补录901.lean#L610) · [第 52 条 · 义务](行为规范003.lean#L854) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L689) · [第 54 条 · 罚款区间](条文补录001.lean#L1678) · [第 55 条 · 罚款区间](条文补录001.lean#L1691) · [第 56 条 · 罚款区间](条文补录001.lean#L1704) · [第 57 条 · 罚款区间](数值规则.lean#L458) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L702) |
| [山西省城乡居民补充养老保险条例](原文/山西省城乡居民补充养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6) | 25 | [第 3 条 · 义务](行为规范003.lean#L861) · [第 5 条 · 条件义务](条文补录401.lean#L925) · [第 6 条 · 义务](行为规范003.lean#L865) · [第 8 条 · 义务](行为规范003.lean#L869) · [第 11 条 · 村居委员会职责](条文补录701.lean#L573) · [第 13 条 · 义务](行为规范003.lean#L873) · [第 15 条 · 条件许可行为](条文补录901.lean#L623) · [第 19 条 · 并列义务](条文补录401.lean#L938) · [第 20 条 · 义务](行为规范003.lean#L877) · [第 23 条 · 倍数罚款](条文补录101.lean#L771) · [第 25 条 · 施行日](条文补录001.lean#L1717) |
| [山西省城乡环境综合治理条例](原文/山西省城乡环境综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7) | 66 | [第 3 条 · 义务](行为规范003.lean#L884) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 义务](行为规范003.lean#L888) · [第 10 条 · 义务](行为规范003.lean#L892) · [第 11 条 · 义务](行为规范003.lean#L896) · [第 12 条 · 义务](行为规范003.lean#L900) · [第 14 条 · 分项义务](条文补录301.lean#L835) · [第 15 条 · 义务](行为规范003.lean#L904) · [第 16 条 · 义务](行为规范003.lean#L908) · [第 17 条 · 义务](行为规范003.lean#L912) · [第 19 条 · 义务](行为规范003.lean#L916) · [第 24 条 · 条件禁止](条文补录401.lean#L951) · [第 25 条 · 主体许可行为](条文补录901.lean#L636) · [第 31 条 · 义务](行为规范003.lean#L920) · [第 32 条 · 禁止行为](条文补录001.lean#L1730) · [第 38 条 · 普遍禁止](条文补录701.lean#L586) · [第 41 条 · 条件下的义务与禁止](条文补录601.lean#L677) · [第 45 条 · 条件义务](条文补录401.lean#L964) · [第 46 条 · 义务](行为规范003.lean#L924) · [第 49 条 · 义务](行为规范003.lean#L928) · [第 51 条 · 县级以上职责](条文补录701.lean#L599) · [第 52 条 · 义务](行为规范003.lean#L932) · [第 54 条 · 义务](行为规范003.lean#L936) · [第 55 条 · 禁止行为](条文补录001.lean#L1749) · [第 56 条 · 法律行政法规转致](条文补录1001.lean#L715) · [第 57 条 · 罚款区间](条文补录001.lean#L1767) · [第 58 条 · 罚款区间](条文补录001.lean#L1780) · [第 59 条 · 罚款区间](条文补录001.lean#L1793) · [第 60 条 · 罚款区间](条文补录001.lean#L1810) · [第 61 条 · 罚款区间](条文补录001.lean#L1825) · [第 62 条 · 罚款区间](条文补录001.lean#L1838) · [第 63 条 · 罚款区间](数值规则.lean#L471) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L741) |
| [山西省城市供水和节约用水管理条例](原文/山西省城市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f) | 42 | [第 5 条 · 义务](行为规范003.lean#L943) · [第 6 条 · 县级以上职责](条文补录701.lean#L612) · [第 9 条 · 期限余量](数值规则.lean#L484) · [第 10 条 · 任一情形](条文补录001.lean#L1851) · [第 15 条 · 义务](行为规范003.lean#L947) · [第 16 条 · 义务](行为规范003.lean#L951) · [第 17 条 · 义务](行为规范003.lean#L955) · [第 19 条 · 提前量](条文补录101.lean#L785) · [第 20 条 · 义务](行为规范003.lean#L959) · [第 24 条 · 义务](行为规范003.lean#L963) · [第 25 条 · 县级以上职责](条文补录701.lean#L625) · [第 26 条 · 义务](行为规范003.lean#L967) · [第 27 条 · 义务与禁止](条文补录601.lean#L690) · [第 32 条 · 日数余量](条文补录001.lean#L1870) · [第 34 条 · 罚款区间](条文补录001.lean#L1883) · [第 35 条 · 罚款区间](条文补录001.lean#L1900) · [第 37 条 · 罚款区间](条文补录001.lean#L1919) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L754) |
| [山西省城市房地产交易管理条例](原文/山西省城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e) | 52 | [第 4 条 · 县级以上职责](条文补录701.lean#L638) · [第 7 条 · 工作日数余量](条文补录001.lean#L1932) · [第 9 条 · 日数余量](条文补录001.lean#L1945) · [第 19 条 · 条件义务](条文补录401.lean#L977) · [第 20 条 · 日数余量](条文补录001.lean#L1958) · [第 21 条 · 日数余量](条文补录001.lean#L1972) · [第 26 条 · 阶段义务](条文补录501.lean#L366) · [第 36 条 · 期限余量](数值规则.lean#L498) · [第 38 条 · 条件禁止](条文补录401.lean#L990) · [第 39 条 · 条件义务](条文补录401.lean#L1003) · [第 42 条 · 条件义务](条文补录401.lean#L1016) · [第 49 条 · 倍数罚款](条文补录101.lean#L797) |
| [山西省城市更新条例](原文/山西省城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L855) · [第 4 条 · 义务](行为规范003.lean#L974) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 7 条 · 义务](行为规范003.lean#L978) · [第 8 条 · 义务](行为规范003.lean#L982) · [第 11 条 · 条件义务](条文补录401.lean#L1029) · [第 13 条 · 分句条件义务](条文补录601.lean#L703) · [第 14 条 · 阶段义务](条文补录501.lean#L379) · [第 16 条 · 义务](行为规范003.lean#L986) · [第 17 条 · 义务](行为规范003.lean#L990) · [第 19 条 · 分项义务](条文补录301.lean#L872) · [第 23 条 · 县级以上职责](条文补录701.lean#L651) · [第 24 条 · 义务](行为规范003.lean#L994) · [第 25 条 · 条件义务](条文补录401.lean#L1042) · [第 27 条 · 条件义务](条文补录401.lean#L1055) · [第 28 条 · 条件义务](条文补录401.lean#L1068) · [第 29 条 · 义务](行为规范003.lean#L998) · [第 30 条 · 义务](行为规范003.lean#L1002) · [第 39 条 · 县级以上职责](条文补录701.lean#L664) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L767) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 42 条 · 施行日](条文补录001.lean#L1989) |
| [山西省外商投资企业工会条例](原文/山西省外商投资企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a) | 39 | [第 8 条 · 阶段义务](条文补录501.lean#L392) · [第 14 条 · 阶段禁止](条文补录501.lean#L405) · [第 15 条 · 阶段禁止](条文补录501.lean#L418) · [第 23 条 · 阶段义务](条文补录501.lean#L431) · [第 32 条 · 义务](行为规范001.lean#L399) |
| [山西省外来投资促进条例](原文/山西省外来投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659) | 34 | [第 4 条 · 义务](行为规范003.lean#L1009) · [第 5 条 · 义务](行为规范003.lean#L1013) · [第 6 条 · 义务](行为规范003.lean#L1017) · [第 7 条 · 义务](行为规范003.lean#L1021) · [第 8 条 · 义务](行为规范003.lean#L1025) · [第 9 条 · 义务](行为规范003.lean#L1029) · [第 11 条 · 义务](行为规范003.lean#L1033) · [第 12 条 · 义务](行为规范003.lean#L1037) · [第 13 条 · 义务](行为规范003.lean#L1041) · [第 14 条 · 义务](行为规范003.lean#L1045) · [第 15 条 · 义务](行为规范003.lean#L1049) · [第 16 条 · 义务](行为规范003.lean#L1053) · [第 17 条 · 义务与禁止](条文补录601.lean#L716) · [第 18 条 · 条件义务](条文补录401.lean#L1081) · [第 21 条 · 条件下的两项禁止](条文补录601.lean#L729) · [第 22 条 · 期限余量](数值规则.lean#L511) · [第 23 条 · 条件许可行为](条文补录901.lean#L649) · [第 24 条 · 义务](行为规范003.lean#L1057) · [第 25 条 · 义务](行为规范003.lean#L1061) · [第 26 条 · 义务](行为规范003.lean#L1065) · [第 27 条 · 义务](行为规范003.lean#L1069) · [第 28 条 · 分句条件义务](条文补录601.lean#L742) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 34 条 · 施行日](条文补录001.lean#L2002) |
| [山西省大数据发展应用促进条例](原文/山西省大数据发展应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L898) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 义务](行为规范003.lean#L1076) · [第 13 条 · 义务](行为规范003.lean#L1080) · [第 14 条 · 义务](行为规范003.lean#L1084) · [第 15 条 · 义务](行为规范003.lean#L1088) · [第 16 条 · 义务](行为规范003.lean#L1092) · [第 17 条 · 义务](行为规范003.lean#L1096) · [第 21 条 · 义务](行为规范003.lean#L1100) · [第 29 条 · 义务](行为规范003.lean#L1104) · [第 31 条 · 义务](行为规范003.lean#L1108) · [第 33 条 · 义务](行为规范003.lean#L1112) · [第 34 条 · 施行日](条文补录001.lean#L2015) |
| [山西省大气污染防治条例](原文/山西省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L915) · [第 3 条 · 义务](行为规范004.lean#L12) · [第 5 条 · 义务](行为规范004.lean#L16) · [第 9 条 · 义务](行为规范004.lean#L20) · [第 10 条 · 主体许可行为](条文补录901.lean#L662) · [第 13 条 · 条件禁止](条文补录401.lean#L1094) · [第 15 条 · 义务](行为规范004.lean#L24) · [第 16 条 · 直接负责事项](条文补录801.lean#L551) · [第 19 条 · 并列义务](条文补录401.lean#L1107) · [第 20 条 · 义务](行为规范004.lean#L28) · [第 23 条 · 义务](行为规范004.lean#L32) · [第 25 条 · 义务](行为规范004.lean#L36) · [第 26 条 · 义务](行为规范004.lean#L40) · [第 27 条 · 义务](行为规范004.lean#L44) · [第 29 条 · 条件义务](条文补录401.lean#L1120) · [第 31 条 · 义务](行为规范004.lean#L48) · [第 32 条 · 义务](行为规范004.lean#L52) · [第 33 条 · 义务](行为规范004.lean#L56) · [第 36 条 · 义务](行为规范004.lean#L60) · [第 38 条 · 义务](行为规范004.lean#L64) · [第 40 条 · 义务](行为规范004.lean#L68) · [第 41 条 · 义务](行为规范004.lean#L72) · [第 43 条 · 义务](行为规范004.lean#L76) · [第 44 条 · 义务](行为规范004.lean#L80) · [第 46 条 · 分句条件义务](条文补录601.lean#L755) · [第 51 条 · 义务](行为规范004.lean#L84) · [第 53 条 · 义务](行为规范004.lean#L88) · [第 54 条 · 分句条件义务](条文补录601.lean#L768) · [第 55 条 · 义务](行为规范004.lean#L92) · [第 57 条 · 倍数罚款](条文补录101.lean#L811) · [第 59 条 · 罚款区间](数值规则.lean#L526) · [第 60 条 · 罚款区间](条文补录001.lean#L2028) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 62 条 · 施行日](条文补录001.lean#L2041) |
| [山西省女职工劳动保护条例](原文/山西省女职工劳动保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L931) · [第 3 条 · 义务](行为规范004.lean#L99) · [第 5 条 · 分项义务](条文补录301.lean#L947) · [第 7 条 · 义务](行为规范004.lean#L103) · [第 9 条 · 义务](行为规范004.lean#L107) · [第 10 条 · 义务](行为规范004.lean#L111) · [第 15 条 · 分句条件义务](条文补录601.lean#L781) · [第 16 条 · 未满周岁](条文补录101.lean#L825) · [第 17 条 · 数量上限](条文补录101.lean#L839) · [第 18 条 · 义务](行为规范004.lean#L115) · [第 25 条 · 期限余量](数值规则.lean#L539) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L819) |
| [山西省学校安全条例](原文/山西省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L968) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L677) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 义务](行为规范004.lean#L122) · [第 13 条 · 直接负责事项](条文补录801.lean#L581) · [第 14 条 · 义务](行为规范004.lean#L126) · [第 17 条 · 义务](行为规范004.lean#L130) · [第 18 条 · 义务](行为规范004.lean#L134) · [第 20 条 · 义务](行为规范004.lean#L138) · [第 22 条 · 义务](行为规范004.lean#L142) · [第 23 条 · 义务](行为规范004.lean#L146) · [第 24 条 · 条件禁止](条文补录401.lean#L1133) · [第 26 条 · 并列义务](条文补录401.lean#L1146) · [第 27 条 · 义务](行为规范004.lean#L150) · [第 28 条 · 义务](行为规范004.lean#L154) · [第 29 条 · 义务](行为规范004.lean#L158) · [第 30 条 · 义务](行为规范004.lean#L162) · [第 31 条 · 义务](行为规范004.lean#L166) · [第 32 条 · 义务](行为规范004.lean#L170) · [第 33 条 · 义务](行为规范004.lean#L174) · [第 34 条 · 义务](行为规范004.lean#L178) · [第 35 条 · 义务](行为规范004.lean#L182) · [第 37 条 · 义务](行为规范004.lean#L186) · [第 38 条 · 义务](行为规范004.lean#L190) · [第 39 条 · 义务](行为规范004.lean#L194) · [第 40 条 · 义务](行为规范004.lean#L198) · [第 41 条 · 义务](行为规范004.lean#L202) · [第 42 条 · 义务](行为规范004.lean#L206) · [第 43 条 · 阶段义务](条文补录501.lean#L444) · [第 44 条 · 义务](行为规范004.lean#L210) · [第 46 条 · 阶段义务](条文补录501.lean#L457) · [第 48 条 · 义务](行为规范004.lean#L214) · [第 49 条 · 分句条件义务](条文补录601.lean#L794) · [第 52 条 · 法律行政法规转致](条文补录1001.lean#L832) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 58 条 · 施行日](条文补录001.lean#L2054) |
| [山西省安全生产条例](原文/山西省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c) | 74 | [第 2 条 · 地域及另有规定](条文补录301.lean#L986) · [第 4 条 · 义务](行为规范004.lean#L221) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 7 条 · 义务](行为规范004.lean#L225) · [第 11 条 · 义务](行为规范004.lean#L229) · [第 12 条 · 禁止行为](条文补录001.lean#L2067) · [第 14 条 · 数量下限](条文补录101.lean#L850) · [第 17 条 · 期限余量](数值规则.lean#L552) · [第 19 条 · 义务](行为规范004.lean#L233) · [第 20 条 · 义务](行为规范004.lean#L237) · [第 25 条 · 分句条件义务](条文补录601.lean#L807) · [第 29 条 · 并列义务](条文补录401.lean#L1159) · [第 33 条 · 义务](行为规范004.lean#L241) · [第 35 条 · 义务与禁止](条文补录601.lean#L820) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 43 条 · 分句条件义务](条文补录601.lean#L846) · [第 49 条 · 分项义务](条文补录301.lean#L1004) · [第 50 条 · 数量下限](条文补录101.lean#L864) · [第 55 条 · 义务](行为规范004.lean#L245) · [第 56 条 · 分项义务](条文补录301.lean#L1025) · [第 58 条 · 分项义务](条文补录301.lean#L1047) · [第 60 条 · 义务](行为规范004.lean#L249) · [第 64 条 · 义务](行为规范004.lean#L253) · [第 65 条 · 义务](行为规范004.lean#L257) · [第 67 条 · 法律行政法规转致](条文补录1001.lean#L884) · [第 68 条 · 义务](行为规范004.lean#L261) · [第 70 条 · 法律行政法规转致](条文补录1001.lean#L897) · [第 71 条 · 罚款区间](条文补录001.lean#L2084) · [第 72 条 · 罚款区间](条文补录001.lean#L2097) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 74 条 · 施行日](条文补录001.lean#L2112) |
| [山西省宗教事务条例](原文/山西省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3) | 29 | [第 3 条 · 两项禁止](条文补录601.lean#L859) · [第 5 条 · 义务](行为规范004.lean#L268) · [第 8 条 · 分句条件义务](条文补录601.lean#L872) · [第 10 条 · 数量上限](条文补录101.lean#L876) · [第 11 条 · 阶段义务](条文补录501.lean#L470) · [第 13 条 · 期限余量](数值规则.lean#L568) · [第 17 条 · 义务](行为规范004.lean#L272) · [第 18 条 · 条件义务](条文补录401.lean#L1172) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 22 条 · 两项禁止](条文补录601.lean#L898) · [第 23 条 · 普遍禁止](条文补录701.lean#L690) · [第 25 条 · 义务](行为规范004.lean#L276) · [第 28 条 · 义务](行为规范004.lean#L280) · [第 29 条 · 施行日](条文补录001.lean#L2125) |
| [山西省实施《中华人民共和国义务教育法》办法](原文/山西省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09) | 62 | [第 4 条 · 县级以上职责](条文补录701.lean#L703) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 义务](行为规范001.lean#L406) · [第 9 条 · 县级以上职责](条文补录701.lean#L716) · [第 11 条 · 禁止](行为规范001.lean#L410) · [第 12 条 · 义务](行为规范001.lean#L414) · [第 13 条 · 年满周岁](条文补录101.lean#L889) · [第 18 条 · 分句条件义务](条文补录601.lean#L911) · [第 19 条 · 义务](行为规范001.lean#L418) · [第 22 条 · 县级以上职责](条文补录701.lean#L729) · [第 24 条 · 义务](行为规范001.lean#L422) · [第 25 条 · 义务](行为规范001.lean#L426) · [第 31 条 · 义务](行为规范001.lean#L430) · [第 32 条 · 义务](行为规范001.lean#L434) · [第 33 条 · 禁止](行为规范001.lean#L438) · [第 34 条 · 两项禁止](条文补录601.lean#L924) · [第 35 条 · 禁止](行为规范001.lean#L442) · [第 36 条 · 义务](行为规范001.lean#L446) · [第 37 条 · 义务](行为规范001.lean#L450) · [第 40 条 · 禁止](行为规范001.lean#L454) · [第 41 条 · 禁止](行为规范001.lean#L458) · [第 43 条 · 义务](行为规范001.lean#L462) · [第 44 条 · 义务](行为规范001.lean#L466) · [第 45 条 · 义务](行为规范001.lean#L470) · [第 47 条 · 义务](行为规范001.lean#L474) · [第 48 条 · 义务](行为规范001.lean#L478) · [第 49 条 · 义务](行为规范001.lean#L482) · [第 50 条 · 各级职责](条文补录701.lean#L742) · [第 51 条 · 义务](行为规范001.lean#L486) · [第 52 条 · 义务](行为规范001.lean#L490) · [第 53 条 · 义务](行为规范001.lean#L494) · [第 54 条 · 义务](行为规范001.lean#L498) · [第 55 条 · 禁止](行为规范001.lean#L502) · [第 56 条 · 义务](行为规范001.lean#L506) |
| [山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede) | 50 | [第 4 条 · 分项义务](条文补录301.lean#L1068) · [第 8 条 · 条件义务](条文补录401.lean#L1185) · [第 9 条 · 主体许可行为](条文补录901.lean#L675) · [第 10 条 · 义务](行为规范004.lean#L287) · [第 17 条 · 条件权利行使](条文补录901.lean#L688) · [第 18 条 · 条件权利行使](条文补录901.lean#L701) · [第 21 条 · 数量下限](条文补录101.lean#L902) · [第 22 条 · 主体许可行为](条文补录901.lean#L714) · [第 26 条 · 主体许可行为](条文补录901.lean#L727) · [第 30 条 · 分项义务](条文补录301.lean#L1092) · [第 36 条 · 义务](行为规范004.lean#L291) · [第 41 条 · 义务](行为规范004.lean#L295) · [第 44 条 · 义务与禁止](条文补录601.lean#L937) · [第 45 条 · 列举情形之一](条文补录301.lean#L1112) · [第 46 条 · 任一情形](条文补录001.lean#L2138) · [第 47 条 · 条件义务](条文补录401.lean#L1198) · [第 48 条 · 条件义务](条文补录401.lean#L1211) · [第 50 条 · 施行日](条文补录001.lean#L2158) |
| [山西省实施《中华人民共和国农业技术推广法》办法](原文/山西省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L1131) · [第 3 条 · 义务](行为规范004.lean#L302) · [第 4 条 · 职责分工事项](条文补录801.lean#L626) · [第 7 条 · 县级以上职责](条文补录701.lean#L755) · [第 9 条 · 义务](行为规范004.lean#L306) · [第 12 条 · 义务](行为规范004.lean#L310) · [第 13 条 · 义务](行为规范004.lean#L314) · [第 15 条 · 义务](行为规范004.lean#L318) · [第 16 条 · 义务](行为规范004.lean#L322) · [第 18 条 · 义务](行为规范004.lean#L326) · [第 19 条 · 义务](行为规范004.lean#L330) · [第 23 条 · 义务](行为规范004.lean#L334) · [第 26 条 · 义务](行为规范004.lean#L338) · [第 27 条 · 义务](行为规范004.lean#L342) · [第 28 条 · 义务](行为规范004.lean#L346) · [第 29 条 · 县级以上职责](条文补录701.lean#L768) · [第 31 条 · 义务](行为规范004.lean#L350) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L923) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 37 条 · 施行日](条文补录001.lean#L2171) |
| [山西省实施《中华人民共和国农村土地承包法》办法](原文/山西省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L1147) · [第 4 条 · 直接负责事项](条文补录801.lean#L641) · [第 5 条 · 义务](行为规范004.lean#L357) · [第 6 条 · 义务](行为规范004.lean#L361) · [第 8 条 · 义务与禁止](条文补录601.lean#L950) · [第 9 条 · 条件义务](条文补录401.lean#L1224) · [第 10 条 · 任一情形](条文补录001.lean#L2184) · [第 11 条 · 工作日数余量](条文补录001.lean#L2202) · [第 12 条 · 数量上限](条文补录101.lean#L914) · [第 14 条 · 条件义务](条文补录401.lean#L1237) · [第 15 条 · 期限余量](数值规则.lean#L582) · [第 20 条 · 条件义务](条文补录401.lean#L1250) · [第 24 条 · 义务](行为规范004.lean#L365) · [第 25 条 · 义务](行为规范004.lean#L369) · [第 27 条 · 义务](行为规范004.lean#L373) · [第 28 条 · 义务](行为规范004.lean#L377) · [第 32 条 · 施行日](条文补录001.lean#L2222) |
| [山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976) | 47 | [第 7 条 · 义务](行为规范004.lean#L384) · [第 11 条 · 义务](行为规范004.lean#L388) · [第 16 条 · 阶段义务](条文补录501.lean#L483) · [第 19 条 · 条件义务](条文补录401.lean#L1263) · [第 20 条 · 条件义务](条文补录401.lean#L1276) · [第 22 条 · 义务](行为规范004.lean#L392) · [第 27 条 · 期限余量](数值规则.lean#L596) · [第 30 条 · 日数余量](条文补录001.lean#L2235) · [第 32 条 · 数量下限](条文补录101.lean#L930) · [第 34 条 · 条件义务](条文补录401.lean#L1289) · [第 37 条 · 义务](行为规范004.lean#L396) · [第 39 条 · 日数余量](条文补录001.lean#L2251) · [第 41 条 · 义务](行为规范004.lean#L400) · [第 46 条 · 义务](行为规范004.lean#L404) |
| [山西省实施《中华人民共和国国家通用语言文字法》办法](原文/山西省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407) | 28 | [第 3 条 · 各级职责](条文补录701.lean#L781) · [第 6 条 · 义务](行为规范001.lean#L513) · [第 8 条 · 义务](行为规范001.lean#L517) · [第 9 条 · 义务](行为规范001.lean#L521) · [第 12 条 · 阶段义务](条文补录501.lean#L496) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L963) |
| [山西省实施《中华人民共和国国防动员法》办法](原文/山西省实施《中华人民共和国国防动员法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L1163) · [第 4 条 · 义务](行为规范004.lean#L411) · [第 6 条 · 义务](行为规范004.lean#L415) · [第 8 条 · 分项义务](条文补录301.lean#L1179) · [第 12 条 · 义务](行为规范004.lean#L419) · [第 13 条 · 义务](行为规范004.lean#L423) · [第 20 条 · 普遍禁止](条文补录701.lean#L794) · [第 22 条 · 义务](行为规范004.lean#L427) · [第 24 条 · 义务](行为规范004.lean#L431) · [第 31 条 · 义务](行为规范004.lean#L435) · [第 33 条 · 义务](行为规范004.lean#L439) · [第 34 条 · 义务](行为规范004.lean#L443) · [第 35 条 · 义务](行为规范004.lean#L447) · [第 40 条 · 义务](行为规范004.lean#L451) · [第 46 条 · 义务](行为规范004.lean#L455) · [第 52 条 · 罚款区间](数值规则.lean#L610) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L975) |
| [山西省实施《中华人民共和国国防教育法》办法](原文/山西省实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41) | 26 | [第 13 条 · 义务](行为规范001.lean#L528) · [第 14 条 · 义务](行为规范001.lean#L532) · [第 17 条 · 义务](行为规范001.lean#L536) · [第 19 条 · 县级以上职责](条文补录701.lean#L807) · [第 22 条 · 义务](行为规范001.lean#L540) · [第 23 条 · 义务](行为规范001.lean#L544) |
| [山西省实施《中华人民共和国土地管理法》办法](原文/山西省实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562) | 48 | [第 3 条 · 义务](行为规范004.lean#L462) · [第 4 条 · 职责分工事项](条文补录801.lean#L656) · [第 6 条 · 禁止](行为规范004.lean#L466) · [第 7 条 · 义务](行为规范004.lean#L470) · [第 8 条 · 义务](行为规范004.lean#L474) · [第 12 条 · 各级职责](条文补录701.lean#L820) · [第 14 条 · 义务](行为规范004.lean#L478) · [第 16 条 · 县级以上职责](条文补录701.lean#L833) · [第 17 条 · 普遍禁止](条文补录701.lean#L846) · [第 19 条 · 义务](行为规范004.lean#L482) · [第 23 条 · 条件义务](条文补录401.lean#L1302) · [第 25 条 · 数量下限](条文补录101.lean#L942) · [第 27 条 · 数量下限](条文补录101.lean#L956) · [第 29 条 · 条件义务](条文补录401.lean#L1315) · [第 30 条 · 期限余量](数值规则.lean#L623) · [第 32 条 · 分句条件禁止](条文补录601.lean#L976) · [第 33 条 · 日数余量](条文补录001.lean#L2264) · [第 34 条 · 义务](行为规范004.lean#L486) · [第 37 条 · 数量下限](条文补录101.lean#L969) · [第 42 条 · 义务](行为规范004.lean#L490) · [第 45 条 · 罚款区间](条文补录001.lean#L2278) · [第 48 条 · 施行日](条文补录001.lean#L2295) |
| [山西省实施《中华人民共和国妇女权益保障法》办法](原文/山西省实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d) | 64 | [第 3 条 · 义务](行为规范004.lean#L497) · [第 5 条 · 义务](行为规范004.lean#L501) · [第 6 条 · 分项义务](条文补录301.lean#L1204) · [第 8 条 · 各级职责](条文补录701.lean#L872) · [第 11 条 · 义务](行为规范004.lean#L505) · [第 12 条 · 义务](行为规范004.lean#L509) · [第 13 条 · 义务](行为规范004.lean#L513) · [第 15 条 · 主体权利行使](条文补录901.lean#L740) · [第 16 条 · 阶段义务](条文补录501.lean#L509) · [第 20 条 · 禁止行为](条文补录001.lean#L2308) · [第 22 条 · 普遍禁止](条文补录701.lean#L885) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 24 条 · 义务](行为规范004.lean#L517) · [第 25 条 · 义务](行为规范004.lean#L521) · [第 28 条 · 义务](行为规范004.lean#L525) · [第 29 条 · 分句条件义务](条文补录601.lean#L1002) · [第 31 条 · 义务](行为规范004.lean#L529) · [第 32 条 · 义务](行为规范004.lean#L533) · [第 33 条 · 义务](行为规范004.lean#L537) · [第 34 条 · 未满周岁](条文补录101.lean#L987) · [第 36 条 · 义务与禁止](条文补录601.lean#L1015) · [第 37 条 · 条件许可行为](条文补录901.lean#L753) · [第 39 条 · 义务](行为规范004.lean#L541) · [第 40 条 · 义务](行为规范004.lean#L545) · [第 42 条 · 义务](行为规范004.lean#L549) · [第 43 条 · 分句条件义务](条文补录601.lean#L1028) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 47 条 · 普遍禁止](条文补录701.lean#L898) · [第 48 条 · 义务](行为规范004.lean#L553) · [第 49 条 · 禁止](行为规范004.lean#L557) · [第 50 条 · 普遍禁止](条文补录701.lean#L911) · [第 53 条 · 分句条件义务](条文补录601.lean#L1054) · [第 57 条 · 义务](行为规范004.lean#L561) · [第 58 条 · 义务](行为规范004.lean#L565) · [第 59 条 · 义务](行为规范004.lean#L569) · [第 60 条 · 义务](行为规范004.lean#L573) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 64 条 · 施行日](条文补录001.lean#L2326) |
| [山西省实施《中华人民共和国工会法》办法](原文/山西省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16) | 48 | [第 6 条 · 县级以上职责](条文补录701.lean#L924) · [第 9 条 · 县级以上职责](条文补录701.lean#L937) · [第 11 条 · 期限余量](数值规则.lean#L637) · [第 12 条 · 义务](行为规范004.lean#L580) · [第 14 条 · 义务](行为规范004.lean#L584) · [第 16 条 · 数量上限](条文补录101.lean#L1000) · [第 17 条 · 义务](行为规范004.lean#L588) · [第 18 条 · 工作日数余量](条文补录001.lean#L2339) · [第 22 条 · 数量上限](条文补录101.lean#L1012) · [第 24 条 · 条件义务](条文补录401.lean#L1328) · [第 29 条 · 日数余量](条文补录001.lean#L2354) · [第 31 条 · 条件禁止](条文补录401.lean#L1341) · [第 33 条 · 义务](行为规范004.lean#L592) · [第 34 条 · 分句条件义务](条文补录601.lean#L1067) · [第 41 条 · 义务](行为规范004.lean#L596) · [第 43 条 · 两项禁止](条文补录601.lean#L1080) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1001) |
| [山西省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/山西省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11) | 18 | [第 2 条 · 义务](行为规范004.lean#L603) · [第 4 条 · 期限余量](数值规则.lean#L651) · [第 7 条 · 条件义务](条文补录401.lean#L1354) · [第 12 条 · 条件禁止](条文补录401.lean#L1367) |
| [山西省实施《中华人民共和国教师法》办法](原文/山西省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf) | 34 | [第 11 条 · 普遍禁止](条文补录701.lean#L950) · [第 15 条 · 义务](行为规范001.lean#L551) |
| [山西省实施《中华人民共和国村民委员会组织法》办法](原文/山西省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b) | 39 | [第 5 条 · 义务](行为规范004.lean#L610) · [第 7 条 · 分项义务](条文补录301.lean#L1225) · [第 8 条 · 义务](行为规范004.lean#L614) · [第 9 条 · 比例下限](条文补录101.lean#L1024) · [第 10 条 · 提前量](条文补录101.lean#L1038) · [第 16 条 · 任一情形](条文补录001.lean#L2367) · [第 17 条 · 过半数](条文补录101.lean#L1050) · [第 24 条 · 分句条件义务](条文补录601.lean#L1106) · [第 25 条 · 日数余量](条文补录001.lean#L2387) · [第 28 条 · 期限余量](数值规则.lean#L665) · [第 29 条 · 义务](行为规范004.lean#L618) · [第 30 条 · 日数余量](条文补录001.lean#L2404) · [第 31 条 · 日数余量](条文补录001.lean#L2418) · [第 32 条 · 日数余量](条文补录001.lean#L2436) · [第 33 条 · 义务](行为规范004.lean#L622) · [第 34 条 · 义务](行为规范004.lean#L626) |
| [山西省实施《中华人民共和国森林法》办法](原文/山西省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d) | 48 | [第 20 条 · 义务](行为规范004.lean#L633) · [第 25 条 · 县级以上职责](条文补录701.lean#L963) · [第 28 条 · 义务](行为规范004.lean#L637) · [第 30 条 · 各级职责](条文补录701.lean#L976) · [第 31 条 · 义务](行为规范004.lean#L641) · [第 33 条 · 义务](行为规范004.lean#L645) · [第 34 条 · 义务](行为规范004.lean#L649) · [第 35 条 · 各级职责](条文补录701.lean#L989) · [第 36 条 · 义务](行为规范004.lean#L653) · [第 37 条 · 普遍禁止](条文补录701.lean#L1002) · [第 39 条 · 禁止](行为规范004.lean#L657) · [第 40 条 · 倍数罚款](条文补录101.lean#L1064) · [第 41 条 · 罚款区间](数值规则.lean#L678) · [第 45 条 · 条件许可行为](条文补录901.lean#L766) |
| [山西省实施《中华人民共和国民办教育促进法》办法](原文/山西省实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950) | 37 | [第 3 条 · 义务](行为规范004.lean#L664) · [第 4 条 · 义务](行为规范004.lean#L668) · [第 8 条 · 主体许可行为](条文补录901.lean#L779) · [第 10 条 · 义务](行为规范004.lean#L672) · [第 13 条 · 数量上限](条文补录101.lean#L1083) · [第 14 条 · 期限余量](数值规则.lean#L691) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L522) · [第 16 条 · 义务](行为规范004.lean#L676) · [第 17 条 · 义务](行为规范004.lean#L680) · [第 25 条 · 两项禁止](条文补录601.lean#L1119) · [第 26 条 · 义务](行为规范004.lean#L684) · [第 27 条 · 分句条件义务](条文补录601.lean#L1132) · [第 28 条 · 主体许可行为](条文补录901.lean#L792) · [第 30 条 · 普遍禁止](条文补录701.lean#L1015) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1145) |
| [山西省实施《中华人民共和国渔业法》办法](原文/山西省实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L1251) · [第 9 条 · 条件义务](条文补录401.lean#L1380) · [第 16 条 · 条件禁止](条文补录401.lean#L1393) · [第 18 条 · 条件许可行为](条文补录901.lean#L805) · [第 19 条 · 条件义务](条文补录401.lean#L1406) · [第 20 条 · 县级以上职责](条文补录701.lean#L1028) · [第 21 条 · 条件义务](条文补录401.lean#L1419) · [第 24 条 · 义务](行为规范004.lean#L691) · [第 28 条 · 条件许可行为](条文补录901.lean#L818) · [第 31 条 · 罚款上限](条文补录101.lean#L1096) · [第 32 条 · 罚款上限](条文补录101.lean#L1107) · [第 34 条 · 罚款上限](条文补录101.lean#L1118) · [第 35 条 · 罚款上限](条文补录101.lean#L1129) · [第 36 条 · 任一情形](条文补录001.lean#L2450) · [第 37 条 · 罚款上限](条文补录101.lean#L1140) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1014) |
| [山西省实施《中华人民共和国科学技术普及法》办法](原文/山西省实施《中华人民共和国科学技术普及法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188) | 29 | [第 5 条 · 义务](行为规范001.lean#L558) · [第 6 条 · 义务](行为规范001.lean#L562) · [第 7 条 · 职责分工事项](条文补录801.lean#L686) · [第 12 条 · 普遍禁止](条文补录701.lean#L1041) · [第 15 条 · 义务](行为规范001.lean#L566) · [第 16 条 · 义务](行为规范001.lean#L570) · [第 18 条 · 义务](行为规范001.lean#L574) · [第 20 条 · 数量下限](条文补录101.lean#L1151) · [第 21 条 · 义务](行为规范001.lean#L578) · [第 22 条 · 条件许可行为](条文补录901.lean#L831) |
| [山西省实施《中华人民共和国老年人权益保障法》办法](原文/山西省实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670) | 49 | [第 4 条 · 义务](行为规范004.lean#L698) · [第 5 条 · 义务](行为规范004.lean#L702) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1054) · [第 7 条 · 县级以上职责](条文补录701.lean#L1067) · [第 11 条 · 义务](行为规范004.lean#L706) · [第 17 条 · 义务](行为规范004.lean#L710) · [第 19 条 · 义务](行为规范004.lean#L714) · [第 23 条 · 义务](行为规范004.lean#L718) · [第 26 条 · 义务](行为规范004.lean#L722) · [第 27 条 · 分句条件义务](条文补录601.lean#L1158) · [第 30 条 · 义务](行为规范004.lean#L726) · [第 31 条 · 义务](行为规范004.lean#L730) · [第 32 条 · 义务](行为规范004.lean#L734) · [第 33 条 · 义务](行为规范004.lean#L738) · [第 38 条 · 义务](行为规范004.lean#L742) · [第 45 条 · 罚款区间](数值规则.lean#L704) · [第 46 条 · 罚款区间](条文补录001.lean#L2466) |
| [山西省实施《中华人民共和国职业教育法》办法](原文/山西省实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L1267) · [第 3 条 · 义务](行为规范004.lean#L749) · [第 5 条 · 职责分工事项](条文补录801.lean#L701) · [第 10 条 · 义务](行为规范004.lean#L753) · [第 11 条 · 义务](行为规范004.lean#L757) · [第 17 条 · 义务](行为规范004.lean#L761) · [第 18 条 · 义务](行为规范004.lean#L765) · [第 20 条 · 义务](行为规范004.lean#L769) · [第 21 条 · 县级以上职责](条文补录701.lean#L1080) · [第 24 条 · 义务](行为规范004.lean#L773) · [第 25 条 · 义务](行为规范004.lean#L777) · [第 26 条 · 义务](行为规范004.lean#L781) · [第 27 条 · 义务](行为规范004.lean#L785) · [第 29 条 · 义务](行为规范004.lean#L789) · [第 33 条 · 义务](行为规范004.lean#L793) · [第 34 条 · 义务](行为规范004.lean#L797) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 38 条 · 施行日](条文补录001.lean#L2479) |
| [山西省实施《中华人民共和国道路交通安全法》办法](原文/山西省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1) | 94 | [第 3 条 · 义务](行为规范004.lean#L804) · [第 4 条 · 义务](行为规范004.lean#L808) · [第 5 条 · 义务](行为规范004.lean#L812) · [第 6 条 · 直接负责事项](条文补录801.lean#L716) · [第 8 条 · 义务](行为规范004.lean#L816) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1171) · [第 21 条 · 义务](行为规范004.lean#L820) · [第 24 条 · 阶段义务](条文补录501.lean#L535) · [第 26 条 · 条件义务](条文补录401.lean#L1432) · [第 29 条 · 禁止](行为规范004.lean#L824) · [第 31 条 · 条件义务](条文补录401.lean#L1445) · [第 34 条 · 阶段义务](条文补录501.lean#L548) · [第 35 条 · 条件义务](条文补录401.lean#L1458) · [第 37 条 · 禁止](行为规范004.lean#L828) · [第 46 条 · 阶段义务](条文补录501.lean#L561) · [第 48 条 · 义务](行为规范004.lean#L832) · [第 50 条 · 义务](行为规范004.lean#L836) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L1184) · [第 53 条 · 分句条件义务](条文补录601.lean#L1197) · [第 58 条 · 义务](行为规范004.lean#L840) · [第 60 条 · 义务](行为规范004.lean#L844) · [第 61 条 · 日数余量](条文补录001.lean#L2492) · [第 63 条 · 禁止](行为规范004.lean#L848) · [第 64 条 · 义务](行为规范004.lean#L852) · [第 80 条 · 罚款区间](数值规则.lean#L717) · [第 89 条 · 罚款区间](条文补录001.lean#L2506) |
| [山西省实施《中华人民共和国野生动物保护法》办法](原文/山西省实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1) | 37 | [第 3 条 · 并列义务](条文补录401.lean#L1471) · [第 11 条 · 义务](行为规范004.lean#L859) · [第 12 条 · 条件义务](条文补录401.lean#L1484) · [第 17 条 · 条件义务](条文补录401.lean#L1497) · [第 18 条 · 阶段义务](条文补录501.lean#L574) · [第 22 条 · 条件义务](条文补录401.lean#L1510) · [第 26 条 · 罚款区间](条文补录001.lean#L2520) · [第 27 条 · 罚款区间](条文补录002.lean#L14) · [第 28 条 · 罚款区间](条文补录002.lean#L27) · [第 29 条 · 罚款区间](数值规则.lean#L731) · [第 31 条 · 倍数罚款](条文补录101.lean#L1168) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L1040) |
| [山西省实施《中华人民共和国集会游行示威法》办法](原文/山西省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450) | 32 | [第 6 条 · 禁止](行为规范004.lean#L866) · [第 9 条 · 条件义务](条文补录401.lean#L1523) · [第 10 条 · 条件权利行使](条文补录901.lean#L844) · [第 12 条 · 任一情形](条文补录002.lean#L40) · [第 13 条 · 任一情形](条文补录002.lean#L58) · [第 14 条 · 期限余量](数值规则.lean#L744) · [第 20 条 · 条件禁止](条文补录401.lean#L1536) · [第 23 条 · 任一情形](条文补录002.lean#L75) |
| [山西省实施《中华人民共和国高等教育法》办法](原文/山西省实施《中华人民共和国高等教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L1283) · [第 6 条 · 职责分工事项](条文补录801.lean#L731) · [第 9 条 · 义务](行为规范004.lean#L873) · [第 10 条 · 义务](行为规范004.lean#L877) · [第 12 条 · 义务](行为规范004.lean#L881) · [第 13 条 · 义务](行为规范004.lean#L885) · [第 15 条 · 义务](行为规范004.lean#L889) · [第 16 条 · 义务](行为规范004.lean#L893) · [第 17 条 · 义务](行为规范004.lean#L897) · [第 18 条 · 义务](行为规范004.lean#L901) · [第 19 条 · 义务](行为规范004.lean#L905) · [第 20 条 · 义务](行为规范004.lean#L909) · [第 21 条 · 义务](行为规范004.lean#L913) · [第 23 条 · 义务](行为规范004.lean#L917) · [第 24 条 · 义务](行为规范004.lean#L921) · [第 25 条 · 义务](行为规范004.lean#L925) · [第 26 条 · 义务](行为规范004.lean#L929) · [第 27 条 · 义务](行为规范004.lean#L933) · [第 28 条 · 县级以上职责](条文补录701.lean#L1093) · [第 29 条 · 义务](行为规范004.lean#L937) · [第 32 条 · 义务](行为规范004.lean#L941) · [第 33 条 · 义务](行为规范004.lean#L945) · [第 36 条 · 义务](行为规范004.lean#L949) · [第 39 条 · 义务](行为规范004.lean#L953) · [第 41 条 · 施行日](条文补录002.lean#L91) |
| [山西省家庭教育促进条例](原文/山西省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095) | 37 | [第 5 条 · 义务](行为规范001.lean#L585) · [第 7 条 · 直接负责事项](条文补录801.lean#L746) · [第 8 条 · 义务](行为规范001.lean#L589) · [第 11 条 · 分项义务](条文补录301.lean#L1299) · [第 13 条 · 列举情形之一](条文补录301.lean#L1318) · [第 14 条 · 义务](行为规范001.lean#L593) · [第 15 条 · 义务](行为规范001.lean#L597) · [第 17 条 · 义务](行为规范001.lean#L601) · [第 18 条 · 义务](行为规范001.lean#L605) · [第 19 条 · 县级以上职责](条文补录701.lean#L1106) · [第 20 条 · 义务](行为规范001.lean#L609) · [第 21 条 · 县级以上职责](条文补录701.lean#L1119) · [第 22 条 · 主体许可行为](条文补录901.lean#L857) · [第 23 条 · 义务](行为规范001.lean#L613) · [第 31 条 · 义务](行为规范001.lean#L617) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1066) |
| [山西省家庭暴力预防和处置办法](原文/山西省家庭暴力预防和处置办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907) | 25 | [第 3 条 · 义务](行为规范001.lean#L624) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1132) · [第 8 条 · 义务](行为规范001.lean#L628) · [第 9 条 · 义务](行为规范001.lean#L632) · [第 10 条 · 义务](行为规范001.lean#L636) · [第 11 条 · 主体许可行为](条文补录901.lean#L870) · [第 13 条 · 县级以上职责](条文补录701.lean#L1145) · [第 19 条 · 数量上限](条文补录101.lean#L1182) · [第 20 条 · 数量上限](条文补录101.lean#L1194) · [第 21 条 · 义务](行为规范001.lean#L640) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1079) |
| [山西省小杂粮保护促进条例](原文/山西省小杂粮保护促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L1337) · [第 4 条 · 义务](行为规范004.lean#L960) · [第 5 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 义务](行为规范004.lean#L964) · [第 7 条 · 义务](行为规范004.lean#L968) · [第 10 条 · 直接负责事项](条文补录801.lean#L776) · [第 11 条 · 义务](行为规范004.lean#L972) · [第 13 条 · 义务](行为规范004.lean#L976) · [第 14 条 · 义务](行为规范004.lean#L980) · [第 15 条 · 义务](行为规范004.lean#L984) · [第 16 条 · 义务](行为规范004.lean#L988) · [第 17 条 · 义务](行为规范004.lean#L992) · [第 18 条 · 义务](行为规范004.lean#L996) · [第 19 条 · 义务](行为规范004.lean#L1000) · [第 21 条 · 县级以上职责](条文补录701.lean#L1158) · [第 22 条 · 义务](行为规范004.lean#L1004) · [第 23 条 · 义务](行为规范004.lean#L1008) · [第 24 条 · 义务](行为规范004.lean#L1012) · [第 25 条 · 义务](行为规范004.lean#L1016) · [第 27 条 · 义务](行为规范004.lean#L1020) · [第 28 条 · 县级以上职责](条文补录701.lean#L1171) · [第 30 条 · 义务](行为规范004.lean#L1024) · [第 31 条 · 义务](行为规范004.lean#L1028) · [第 34 条 · 施行日](条文补录002.lean#L104) |
| [山西省就业促进条例](原文/山西省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181) | 36 | [第 3 条 · 义务](行为规范004.lean#L1035) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1184) · [第 5 条 · 义务](行为规范004.lean#L1039) · [第 6 条 · 义务](行为规范004.lean#L1043) · [第 7 条 · 义务](行为规范004.lean#L1047) · [第 8 条 · 义务](行为规范004.lean#L1051) · [第 12 条 · 义务](行为规范004.lean#L1055) · [第 13 条 · 义务](行为规范004.lean#L1059) · [第 14 条 · 义务](行为规范004.lean#L1063) · [第 15 条 · 义务](行为规范004.lean#L1067) · [第 16 条 · 主体许可行为](条文补录901.lean#L883) · [第 17 条 · 义务](行为规范004.lean#L1071) · [第 18 条 · 义务](行为规范004.lean#L1075) · [第 21 条 · 期限余量](数值规则.lean#L757) · [第 22 条 · 日数余量](条文补录002.lean#L117) · [第 23 条 · 条件许可行为](条文补录901.lean#L896) · [第 24 条 · 义务](行为规范004.lean#L1079) · [第 26 条 · 义务](行为规范004.lean#L1083) · [第 28 条 · 义务](行为规范004.lean#L1087) · [第 32 条 · 罚款区间](条文补录002.lean#L131) · [第 33 条 · 罚款区间](条文补录002.lean#L144) · [第 34 条 · 罚款区间](条文补录002.lean#L157) |
| [山西省工程建设项目招标投标条例](原文/山西省工程建设项目招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L1353) · [第 8 条 · 条件义务](条文补录401.lean#L1549) · [第 10 条 · 禁止](行为规范004.lean#L1094) · [第 11 条 · 条件义务](条文补录401.lean#L1562) · [第 12 条 · 数量下限](条文补录101.lean#L1208) · [第 14 条 · 两项禁止](条文补录601.lean#L1210) · [第 17 条 · 普遍禁止](条文补录701.lean#L1197) · [第 18 条 · 主体许可行为](条文补录901.lean#L909) · [第 21 条 · 条件义务](条文补录401.lean#L1575) · [第 22 条 · 期限余量](数值规则.lean#L774) · [第 23 条 · 日数余量](条文补录002.lean#L170) · [第 25 条 · 日数余量](条文补录002.lean#L184) · [第 26 条 · 义务](行为规范004.lean#L1098) · [第 30 条 · 义务](行为规范004.lean#L1102) · [第 31 条 · 义务](行为规范004.lean#L1106) · [第 33 条 · 罚款区间](条文补录002.lean#L204) |
| [山西省平安建设条例](原文/山西省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L1369) · [第 4 条 · 义务](行为规范001.lean#L647) · [第 5 条 · 义务](行为规范001.lean#L651) · [第 7 条 · 分项义务](条文补录301.lean#L1386) · [第 8 条 · 义务](行为规范001.lean#L655) · [第 9 条 · 分项义务](条文补录301.lean#L1408) · [第 11 条 · 义务](行为规范001.lean#L659) · [第 12 条 · 义务](行为规范001.lean#L663) · [第 13 条 · 义务](行为规范001.lean#L667) · [第 14 条 · 义务](行为规范001.lean#L671) · [第 16 条 · 义务](行为规范001.lean#L675) · [第 20 条 · 义务](行为规范001.lean#L679) · [第 21 条 · 义务](行为规范001.lean#L683) · [第 23 条 · 义务](行为规范001.lean#L687) · [第 24 条 · 义务](行为规范001.lean#L691) · [第 25 条 · 义务](行为规范001.lean#L695) · [第 26 条 · 义务](行为规范001.lean#L699) · [第 27 条 · 义务](行为规范001.lean#L703) · [第 30 条 · 义务](行为规范001.lean#L707) · [第 32 条 · 义务](行为规范001.lean#L711) · [第 35 条 · 义务](行为规范001.lean#L715) · [第 36 条 · 义务](行为规范001.lean#L719) · [第 37 条 · 义务](行为规范001.lean#L723) · [第 38 条 · 义务](行为规范001.lean#L727) · [第 39 条 · 义务](行为规范001.lean#L731) · [第 40 条 · 义务](行为规范001.lean#L735) · [第 41 条 · 义务](行为规范001.lean#L739) · [第 42 条 · 义务](行为规范001.lean#L743) · [第 43 条 · 义务](行为规范001.lean#L747) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1092) |
| [山西省平遥古城保护条例](原文/山西省平遥古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6) | 50 | [第 5 条 · 直接负责事项](条文补录801.lean#L791) · [第 12 条 · 条件义务](条文补录401.lean#L1588) · [第 14 条 · 禁止行为](条文补录002.lean#L217) · [第 16 条 · 义务](行为规范005.lean#L12) · [第 17 条 · 禁止行为](条文补录002.lean#L235) · [第 23 条 · 义务](行为规范005.lean#L16) · [第 24 条 · 义务](行为规范005.lean#L20) · [第 25 条 · 义务](行为规范005.lean#L24) · [第 28 条 · 义务](行为规范005.lean#L28) · [第 36 条 · 义务](行为规范005.lean#L32) · [第 38 条 · 义务](行为规范005.lean#L36) · [第 39 条 · 义务](行为规范005.lean#L40) · [第 40 条 · 义务](行为规范005.lean#L44) · [第 41 条 · 条件义务](条文补录401.lean#L1601) · [第 42 条 · 义务](行为规范005.lean#L48) · [第 43 条 · 义务](行为规范005.lean#L52) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L1105) · [第 46 条 · 罚款区间](条文补录002.lean#L252) · [第 47 条 · 罚款区间](条文补录002.lean#L268) · [第 48 条 · 罚款区间](数值规则.lean#L788) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 50 条 · 施行日](条文补录002.lean#L281) |
| [山西省康养产业促进条例](原文/山西省康养产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce) | 23 | [第 4 条 · 义务](行为规范005.lean#L59) · [第 5 条 · 义务](行为规范005.lean#L63) · [第 6 条 · 义务](行为规范005.lean#L67) · [第 7 条 · 义务](行为规范005.lean#L71) · [第 9 条 · 条件许可行为](条文补录901.lean#L922) · [第 10 条 · 义务](行为规范005.lean#L75) · [第 11 条 · 义务](行为规范005.lean#L79) · [第 12 条 · 义务](行为规范005.lean#L83) · [第 20 条 · 义务](行为规范005.lean#L87) · [第 21 条 · 义务](行为规范005.lean#L91) · [第 23 条 · 施行日](条文补录002.lean#L294) |
| [山西省建筑市场管理条例](原文/山西省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L1431) · [第 3 条 · 直接负责事项](条文补录801.lean#L806) · [第 5 条 · 义务](行为规范005.lean#L98) · [第 6 条 · 义务](行为规范005.lean#L102) · [第 9 条 · 普遍禁止](条文补录701.lean#L1210) · [第 10 条 · 分句条件禁止](条文补录601.lean#L1223) · [第 14 条 · 禁止行为](条文补录002.lean#L307) · [第 15 条 · 禁止行为](条文补录002.lean#L330) · [第 16 条 · 禁止行为](条文补录002.lean#L348) · [第 17 条 · 禁止行为](条文补录002.lean#L368) · [第 20 条 · 义务与禁止](条文补录601.lean#L1236) · [第 21 条 · 并列义务](条文补录401.lean#L1614) · [第 22 条 · 条件义务](条文补录401.lean#L1627) · [第 25 条 · 禁止行为](条文补录002.lean#L386) · [第 26 条 · 义务](行为规范005.lean#L106) · [第 27 条 · 期限余量](数值规则.lean#L801) · [第 28 条 · 禁止](行为规范005.lean#L110) · [第 29 条 · 并列义务](条文补录401.lean#L1640) · [第 30 条 · 数量上限](条文补录101.lean#L1219) · [第 32 条 · 日数余量](条文补录002.lean#L407) · [第 33 条 · 日数余量](条文补录002.lean#L420) · [第 34 条 · 数量上限](条文补录101.lean#L1230) · [第 35 条 · 禁止行为](条文补录002.lean#L434) · [第 36 条 · 义务](行为规范005.lean#L114) · [第 37 条 · 义务](行为规范005.lean#L118) · [第 41 条 · 义务](行为规范005.lean#L122) · [第 42 条 · 条件义务](条文补录401.lean#L1653) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L1131) · [第 45 条 · 罚款区间](条文补录002.lean#L453) · [第 46 条 · 罚款区间](条文补录002.lean#L467) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 49 条 · 施行日](条文补录002.lean#L482) |
| [山西省建设工程勘察设计管理条例](原文/山西省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L1449) · [第 3 条 · 直接负责事项](条文补录801.lean#L821) · [第 4 条 · 日数余量](条文补录002.lean#L495) · [第 5 条 · 期限余量](数值规则.lean#L815) · [第 9 条 · 分句条件禁止](条文补录601.lean#L1249) · [第 10 条 · 全部条件](条文补录002.lean#L510) · [第 11 条 · 条件义务](条文补录401.lean#L1666) · [第 12 条 · 日数余量](条文补录002.lean#L526) · [第 13 条 · 分项义务](条文补录301.lean#L1466) · [第 15 条 · 条件义务](条文补录401.lean#L1679) · [第 19 条 · 阶段义务](条文补录501.lean#L587) · [第 23 条 · 分项义务](条文补录301.lean#L1487) · [第 24 条 · 条件义务](条文补录401.lean#L1692) · [第 27 条 · 并列义务](条文补录401.lean#L1705) · [第 28 条 · 条件义务](条文补录401.lean#L1718) · [第 29 条 · 条件义务](条文补录401.lean#L1731) · [第 32 条 · 义务](行为规范005.lean#L129) · [第 34 条 · 义务](行为规范005.lean#L133) · [第 37 条 · 罚款区间](条文补录002.lean#L540) · [第 38 条 · 罚款区间](条文补录002.lean#L553) · [第 39 条 · 倍数罚款](条文补录101.lean#L1243) · [第 41 条 · 罚款区间](条文补录002.lean#L566) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1157) · [第 44 条 · 倍数罚款](条文补录101.lean#L1260) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1183) |
| [山西省建设工程抗震设防条例](原文/山西省建设工程抗震设防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L1508) · [第 4 条 · 义务](行为规范005.lean#L140) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [第 6 条 · 义务](行为规范005.lean#L144) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 10 条 · 期限余量](数值规则.lean#L828) · [第 17 条 · 分句条件义务](条文补录601.lean#L1275) · [第 19 条 · 分句条件禁止](条文补录601.lean#L1288) · [第 20 条 · 分句条件义务](条文补录601.lean#L1301) · [第 21 条 · 义务](行为规范005.lean#L148) · [第 22 条 · 义务](行为规范005.lean#L152) · [第 25 条 · 条件下的两项禁止](条文补录601.lean#L1314) · [第 26 条 · 义务](行为规范005.lean#L156) · [第 28 条 · 义务](行为规范005.lean#L160) · [第 35 条 · 罚款区间](条文补录002.lean#L583) · [第 36 条 · 任一情形](条文补录002.lean#L596) · [第 37 条 · 罚款区间](条文补录002.lean#L612) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1209) |
| [山西省开发区条例](原文/山西省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L1524) · [第 5 条 · 直接负责事项](条文补录801.lean#L851) · [第 7 条 · 县级以上职责](条文补录701.lean#L1223) · [第 14 条 · 分项义务](条文补录301.lean#L1541) · [第 15 条 · 义务](行为规范001.lean#L754) · [第 21 条 · 义务](行为规范001.lean#L758) · [第 26 条 · 义务](行为规范001.lean#L762) · [第 27 条 · 义务](行为规范001.lean#L766) · [第 30 条 · 义务](行为规范001.lean#L770) · [第 34 条 · 义务](行为规范001.lean#L774) · [第 35 条 · 县级以上职责](条文补录701.lean#L1236) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1222) |
| [山西省征兵工作条例](原文/山西省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e) | 34 | [第 3 条 · 地域和事项](条文补录301.lean#L1564) · [第 8 条 · 义务](行为规范005.lean#L167) · [第 10 条 · 年满周岁](条文补录101.lean#L1277) · [第 12 条 · 条件许可行为](条文补录901.lean#L935) · [第 15 条 · 义务](行为规范005.lean#L171) · [第 22 条 · 阶段义务](条文补录501.lean#L600) · [第 24 条 · 数量下限](条文补录101.lean#L1290) · [第 29 条 · 主体许可行为](条文补录901.lean#L948) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1235) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 34 条 · 施行日](条文补录002.lean#L625) |
| [山西省律师执业条例](原文/山西省律师执业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7) | 32 | [第 5 条 · 义务](行为规范005.lean#L178) · [第 15 条 · 期限余量](数值规则.lean#L841) · [第 23 条 · 阶段义务](条文补录501.lean#L613) · [第 29 条 · 条件许可行为](条文补录901.lean#L961) · [第 30 条 · 条件许可行为](条文补录901.lean#L974) |
| [山西省志愿服务条例](原文/山西省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L1580) · [第 3 条 · 义务](行为规范005.lean#L185) · [第 4 条 · 直接负责事项](条文补录801.lean#L866) · [第 7 条 · 分项义务](条文补录301.lean#L1596) · [第 8 条 · 条件义务](条文补录401.lean#L1744) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 10 条 · 分项义务](条文补录301.lean#L1620) · [第 11 条 · 义务](行为规范005.lean#L189) · [第 13 条 · 主体许可行为](条文补录901.lean#L987) · [第 15 条 · 义务](行为规范005.lean#L193) · [第 20 条 · 条件义务](条文补录401.lean#L1757) · [第 21 条 · 阶段义务](条文补录501.lean#L626) · [第 24 条 · 义务](行为规范005.lean#L197) · [第 25 条 · 义务](行为规范005.lean#L201) · [第 28 条 · 义务](行为规范005.lean#L205) · [第 29 条 · 阶段义务](条文补录501.lean#L639) · [第 31 条 · 施行日](条文补录002.lean#L638) |
| [山西省慈善事业促进条例](原文/山西省慈善事业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761) | 38 | [第 3 条 · 义务](行为规范005.lean#L212) · [第 6 条 · 义务](行为规范005.lean#L216) · [第 7 条 · 义务](行为规范005.lean#L220) · [第 8 条 · 义务](行为规范005.lean#L224) · [第 10 条 · 义务](行为规范005.lean#L228) · [第 13 条 · 义务](行为规范005.lean#L232) · [第 15 条 · 义务](行为规范005.lean#L236) · [第 16 条 · 条件许可行为](条文补录901.lean#L1000) · [第 18 条 · 义务](行为规范005.lean#L240) · [第 19 条 · 义务](行为规范005.lean#L244) · [第 28 条 · 义务](行为规范005.lean#L248) · [第 29 条 · 义务](行为规范005.lean#L252) · [第 31 条 · 义务](行为规范005.lean#L256) · [第 38 条 · 施行日](条文补录002.lean#L651) |
| [山西省技术市场管理条例](原文/山西省技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d) | 39 | [第 22 条 · 义务](行为规范005.lean#L263) · [第 26 条 · 日数余量](条文补录002.lean#L664) · [第 33 条 · 罚款区间](数值规则.lean#L854) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 37 条 · 日数余量](条文补录002.lean#L678) |
| [山西省抗旱条例](原文/山西省抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f) | 38 | [第 4 条 · 县级以上职责](条文补录701.lean#L1249) · [第 5 条 · 职责分工事项](条文补录801.lean#L881) · [第 7 条 · 义务](行为规范005.lean#L270) · [第 8 条 · 义务](行为规范005.lean#L274) · [第 9 条 · 义务](行为规范005.lean#L278) · [第 10 条 · 义务](行为规范005.lean#L282) · [第 11 条 · 义务](行为规范005.lean#L286) · [第 12 条 · 义务](行为规范005.lean#L290) · [第 13 条 · 义务](行为规范005.lean#L294) · [第 14 条 · 义务](行为规范005.lean#L298) · [第 15 条 · 义务](行为规范005.lean#L302) · [第 17 条 · 义务](行为规范005.lean#L306) · [第 18 条 · 义务](行为规范005.lean#L310) · [第 19 条 · 义务](行为规范005.lean#L314) · [第 20 条 · 禁止](行为规范005.lean#L318) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L1353) · [第 27 条 · 义务](行为规范005.lean#L322) · [第 28 条 · 义务](行为规范005.lean#L326) · [第 29 条 · 义务](行为规范005.lean#L330) · [第 31 条 · 义务](行为规范005.lean#L334) · [第 34 条 · 罚款区间](条文补录002.lean#L691) · [第 35 条 · 罚款区间](数值规则.lean#L871) · [第 36 条 · 罚款区间](条文补录002.lean#L704) |
| [山西省政务数据管理与应用办法](原文/山西省政务数据管理与应用办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54) | 25 | [第 4 条 · 义务](行为规范001.lean#L781) · [第 5 条 · 义务](行为规范001.lean#L785) · [第 8 条 · 并列义务](条文补录401.lean#L1770) · [第 9 条 · 义务](行为规范001.lean#L789) · [第 11 条 · 义务](行为规范001.lean#L793) · [第 15 条 · 义务](行为规范001.lean#L797) · [第 18 条 · 阶段义务](条文补录501.lean#L652) · [第 20 条 · 义务](行为规范001.lean#L801) · [第 21 条 · 并列义务](条文补录401.lean#L1783) · [第 22 条 · 义务](行为规范001.lean#L805) |
| [山西省教育督导条例](原文/山西省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3) | 29 | [第 3 条 · 义务](行为规范005.lean#L341) · [第 9 条 · 任一情形](条文补录002.lean#L717) · [第 12 条 · 义务](行为规范005.lean#L345) · [第 13 条 · 义务](行为规范005.lean#L349) · [第 16 条 · 义务](行为规范005.lean#L353) · [第 18 条 · 数量下限](条文补录101.lean#L1302) · [第 20 条 · 提前量](条文补录101.lean#L1316) · [第 21 条 · 期限余量](数值规则.lean#L884) · [第 22 条 · 义务](行为规范005.lean#L357) · [第 23 条 · 日数余量](条文补录002.lean#L734) · [第 25 条 · 日数余量](条文补录002.lean#L748) · [第 26 条 · 任一情形](条文补录002.lean#L761) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 29 条 · 施行日](条文补录002.lean#L780) |
| [山西省数字经济促进条例](原文/山西省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88) | 64 | [第 2 条 · 地域和事项](条文补录301.lean#L1645) · [第 3 条 · 义务](行为规范005.lean#L364) · [第 4 条 · 直接负责事项](条文补录801.lean#L896) · [第 5 条 · 义务](行为规范005.lean#L368) · [第 6 条 · 义务](行为规范005.lean#L372) · [第 7 条 · 义务](行为规范005.lean#L376) · [第 8 条 · 义务](行为规范005.lean#L380) · [第 11 条 · 义务](行为规范005.lean#L384) · [第 12 条 · 义务](行为规范005.lean#L388) · [第 13 条 · 义务](行为规范005.lean#L392) · [第 15 条 · 义务](行为规范005.lean#L396) · [第 16 条 · 义务](行为规范005.lean#L400) · [第 18 条 · 义务](行为规范005.lean#L404) · [第 20 条 · 义务](行为规范005.lean#L408) · [第 21 条 · 义务](行为规范005.lean#L412) · [第 22 条 · 义务](行为规范005.lean#L416) · [第 23 条 · 义务](行为规范005.lean#L420) · [第 27 条 · 义务](行为规范005.lean#L424) · [第 28 条 · 义务](行为规范005.lean#L428) · [第 30 条 · 义务](行为规范005.lean#L432) · [第 31 条 · 义务](行为规范005.lean#L436) · [第 32 条 · 义务](行为规范005.lean#L440) · [第 33 条 · 义务](行为规范005.lean#L444) · [第 34 条 · 义务](行为规范005.lean#L448) · [第 39 条 · 义务](行为规范005.lean#L452) · [第 41 条 · 县级以上职责](条文补录701.lean#L1262) · [第 42 条 · 义务](行为规范005.lean#L456) · [第 43 条 · 义务](行为规范005.lean#L460) · [第 44 条 · 义务](行为规范005.lean#L464) · [第 45 条 · 义务](行为规范005.lean#L468) · [第 46 条 · 义务](行为规范005.lean#L472) · [第 49 条 · 义务](行为规范005.lean#L476) · [第 51 条 · 义务](行为规范005.lean#L480) · [第 52 条 · 义务](行为规范005.lean#L484) · [第 53 条 · 义务](行为规范005.lean#L488) · [第 54 条 · 义务](行为规范005.lean#L492) · [第 59 条 · 义务](行为规范005.lean#L496) · [第 60 条 · 义务](行为规范005.lean#L500) · [第 61 条 · 义务](行为规范005.lean#L504) · [第 64 条 · 施行日](条文补录002.lean#L793) |
| [山西省整沟治理促进条例](原文/山西省整沟治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59) | 22 | [第 4 条 · 义务](行为规范005.lean#L511) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范005.lean#L515) · [第 7 条 · 义务](行为规范005.lean#L519) · [第 13 条 · 分句条件义务](条文补录601.lean#L1366) · [第 16 条 · 条件义务](条文补录401.lean#L1796) · [第 22 条 · 施行日](条文补录002.lean#L806) |
| [山西省文物保护条例](原文/山西省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L1662) · [第 6 条 · 义务](行为规范005.lean#L526) · [第 7 条 · 义务](行为规范005.lean#L530) · [第 8 条 · 义务](行为规范005.lean#L534) · [第 10 条 · 义务](行为规范005.lean#L538) · [第 11 条 · 义务](行为规范005.lean#L542) · [第 18 条 · 义务](行为规范005.lean#L546) · [第 24 条 · 义务](行为规范005.lean#L550) · [第 25 条 · 条件义务](条文补录401.lean#L1809) · [第 26 条 · 义务](行为规范005.lean#L554) · [第 27 条 · 义务](行为规范005.lean#L558) · [第 28 条 · 义务](行为规范005.lean#L562) · [第 29 条 · 分句条件义务](条文补录601.lean#L1379) · [第 32 条 · 义务](行为规范005.lean#L566) · [第 33 条 · 义务](行为规范005.lean#L570) · [第 34 条 · 条件义务](条文补录401.lean#L1822) · [第 35 条 · 数量上限](条文补录101.lean#L1334) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 37 条 · 条件义务](条文补录402.lean#L15) · [第 39 条 · 两项禁止](条文补录601.lean#L1405) · [第 40 条 · 日数余量](条文补录002.lean#L819) · [第 41 条 · 日数余量](条文补录002.lean#L834) · [第 43 条 · 义务](行为规范005.lean#L574) · [第 45 条 · 义务](行为规范005.lean#L578) · [第 46 条 · 义务](行为规范005.lean#L582) · [第 47 条 · 义务](行为规范005.lean#L586) · [第 48 条 · 义务](行为规范005.lean#L590) · [第 49 条 · 义务](行为规范005.lean#L594) · [第 53 条 · 义务](行为规范005.lean#L598) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L1300) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 59 条 · 罚款区间](条文补录002.lean#L848) · [第 60 条 · 罚款区间](数值规则.lean#L898) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1326) |
| [山西省旅游发展促进条例](原文/山西省旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L1678) · [第 5 条 · 义务](行为规范005.lean#L605) · [第 6 条 · 义务](行为规范005.lean#L609) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1275) · [第 8 条 · 义务](行为规范005.lean#L613) · [第 9 条 · 义务](行为规范005.lean#L617) · [第 10 条 · 义务](行为规范005.lean#L621) · [第 11 条 · 义务](行为规范005.lean#L625) · [第 12 条 · 县级以上职责](条文补录701.lean#L1288) · [第 13 条 · 义务](行为规范005.lean#L629) · [第 14 条 · 义务](行为规范005.lean#L633) · [第 15 条 · 义务](行为规范005.lean#L637) · [第 18 条 · 义务](行为规范005.lean#L641) · [第 19 条 · 义务](行为规范005.lean#L645) · [第 20 条 · 义务](行为规范005.lean#L649) · [第 22 条 · 义务](行为规范005.lean#L653) · [第 23 条 · 义务](行为规范005.lean#L657) · [第 24 条 · 义务](行为规范005.lean#L661) · [第 25 条 · 县级以上职责](条文补录701.lean#L1301) · [第 34 条 · 义务](行为规范005.lean#L665) · [第 35 条 · 义务](行为规范005.lean#L669) · [第 39 条 · 义务](行为规范005.lean#L673) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L1418) · [第 45 条 · 义务](行为规范005.lean#L677) · [第 46 条 · 义务](行为规范005.lean#L681) · [第 47 条 · 施行日](条文补录002.lean#L861) |
| [山西省旅游条例](原文/山西省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538) | 62 | [第 7 条 · 县级以上职责](条文补录701.lean#L1314) · [第 9 条 · 义务](行为规范005.lean#L688) · [第 12 条 · 义务](行为规范005.lean#L692) · [第 13 条 · 义务](行为规范005.lean#L696) · [第 14 条 · 义务](行为规范005.lean#L700) · [第 15 条 · 义务](行为规范005.lean#L704) · [第 17 条 · 义务](行为规范005.lean#L708) · [第 22 条 · 比例下限](条文补录101.lean#L1347) · [第 27 条 · 禁止](行为规范005.lean#L712) · [第 28 条 · 义务](行为规范005.lean#L716) · [第 29 条 · 主体许可行为](条文补录901.lean#L1013) · [第 30 条 · 阶段禁止](条文补录501.lean#L665) · [第 31 条 · 义务](行为规范005.lean#L720) · [第 32 条 · 义务](行为规范005.lean#L724) · [第 33 条 · 义务](行为规范005.lean#L728) · [第 34 条 · 义务](行为规范005.lean#L732) · [第 39 条 · 条件义务](条文补录402.lean#L28) · [第 50 条 · 条件下的两项义务](条文补录601.lean#L1431) · [第 52 条 · 期限余量](数值规则.lean#L911) · [第 53 条 · 数量下限](条文补录101.lean#L1360) · [第 55 条 · 罚款区间](条文补录002.lean#L874) · [第 56 条 · 罚款区间](条文补录002.lean#L887) · [第 57 条 · 罚款区间](条文补录002.lean#L900) · [第 58 条 · 罚款区间](条文补录002.lean#L914) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1339) |
| [山西省无线电管理条例](原文/山西省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L1694) · [第 3 条 · 义务](行为规范005.lean#L739) · [第 4 条 · 直接负责事项](条文补录801.lean#L926) · [第 8 条 · 义务](行为规范005.lean#L743) · [第 9 条 · 日数余量](条文补录002.lean#L927) · [第 10 条 · 数量上限](条文补录101.lean#L1372) · [第 11 条 · 条件义务](条文补录402.lean#L41) · [第 15 条 · 条件义务](条文补录402.lean#L54) · [第 16 条 · 日数余量](条文补录002.lean#L942) · [第 17 条 · 分句条件义务](条文补录601.lean#L1444) · [第 18 条 · 义务](行为规范005.lean#L747) · [第 23 条 · 期限余量](数值规则.lean#L924) · [第 24 条 · 条件禁止](条文补录402.lean#L67) · [第 26 条 · 义务](行为规范005.lean#L751) · [第 27 条 · 阶段义务](条文补录501.lean#L678) · [第 29 条 · 条件许可行为](条文补录901.lean#L1026) · [第 36 条 · 并列义务](条文补录402.lean#L80) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L1352) · [第 38 条 · 罚款区间](条文补录002.lean#L956) · [第 39 条 · 罚款区间](条文补录002.lean#L969) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1365) |
| [山西省未成年人保护条例](原文/山西省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919) | 62 | [第 3 条 · 分项义务](条文补录301.lean#L1710) · [第 4 条 · 义务](行为规范005.lean#L758) · [第 9 条 · 分句条件义务](条文补录601.lean#L1457) · [第 11 条 · 未满周岁](条文补录101.lean#L1385) · [第 12 条 · 义务](行为规范005.lean#L762) · [第 14 条 · 分句条件义务](条文补录601.lean#L1470) · [第 15 条 · 条件义务](条文补录402.lean#L93) · [第 16 条 · 数量下限](条文补录101.lean#L1399) · [第 18 条 · 义务](行为规范005.lean#L766) · [第 21 条 · 义务](行为规范005.lean#L770) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 23 条 · 义务](行为规范005.lean#L774) · [第 25 条 · 条件义务](条文补录402.lean#L106) · [第 26 条 · 任一情形](条文补录002.lean#L982) · [第 30 条 · 分句条件义务](条文补录601.lean#L1496) · [第 31 条 · 批准或同意等前提](条文补录501.lean#L691) · [第 34 条 · 义务](行为规范005.lean#L778) · [第 37 条 · 义务](行为规范005.lean#L782) · [第 38 条 · 义务](行为规范005.lean#L786) · [第 39 条 · 义务](行为规范005.lean#L790) · [第 41 条 · 义务](行为规范005.lean#L794) · [第 42 条 · 义务](行为规范005.lean#L798) · [第 43 条 · 义务](行为规范005.lean#L802) · [第 44 条 · 县级以上职责](条文补录701.lean#L1327) · [第 45 条 · 义务](行为规范005.lean#L806) · [第 46 条 · 义务](行为规范005.lean#L810) · [第 47 条 · 日数余量](条文补录002.lean#L1006) · [第 49 条 · 条件义务](条文补录402.lean#L119) · [第 52 条 · 条件义务](条文补录402.lean#L132) · [第 53 条 · 条件义务](条文补录402.lean#L145) · [第 54 条 · 义务](行为规范005.lean#L814) · [第 55 条 · 分句条件义务](条文补录601.lean#L1509) · [第 56 条 · 义务](行为规范005.lean#L818) · [第 57 条 · 义务](行为规范005.lean#L822) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1378) · [第 60 条 · 罚款区间](数值规则.lean#L938) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 62 条 · 施行日](条文补录002.lean#L1020) |
| [山西省机关运行保障条例](原文/山西省机关运行保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17) | 45 | [第 8 条 · 义务](行为规范005.lean#L829) · [第 9 条 · 义务](行为规范005.lean#L833) · [第 11 条 · 条件义务](条文补录402.lean#L158) · [第 12 条 · 条件义务](条文补录402.lean#L171) · [第 14 条 · 义务](行为规范005.lean#L837) · [第 15 条 · 义务](行为规范005.lean#L841) · [第 16 条 · 义务](行为规范005.lean#L845) · [第 17 条 · 分句条件义务](条文补录601.lean#L1522) · [第 19 条 · 分句条件义务](条文补录601.lean#L1535) · [第 20 条 · 条件义务](条文补录402.lean#L184) · [第 22 条 · 义务](行为规范005.lean#L849) · [第 27 条 · 义务](行为规范005.lean#L853) · [第 31 条 · 义务](行为规范005.lean#L857) · [第 32 条 · 义务](行为规范005.lean#L861) · [第 33 条 · 义务](行为规范005.lean#L865) · [第 35 条 · 期限余量](数值规则.lean#L951) · [第 36 条 · 义务](行为规范005.lean#L869) · [第 37 条 · 义务](行为规范005.lean#L873) · [第 38 条 · 义务](行为规范005.lean#L877) · [第 39 条 · 义务](行为规范005.lean#L881) · [第 40 条 · 职责分工事项](条文补录801.lean#L941) · [第 41 条 · 义务](行为规范005.lean#L885) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1404) |
| [山西省村民委员会选举办法](原文/山西省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828) | 59 | [第 6 条 · 义务](行为规范005.lean#L892) · [第 8 条 · 义务](行为规范005.lean#L896) · [第 11 条 · 条件义务](条文补录402.lean#L197) · [第 13 条 · 年满周岁](条文补录101.lean#L1411) · [第 16 条 · 期限余量](数值规则.lean#L964) · [第 17 条 · 日数余量](条文补录002.lean#L1033) · [第 25 条 · 并列义务](条文补录402.lean#L210) · [第 28 条 · 条件许可行为](条文补录901.lean#L1039) · [第 33 条 · 义务](行为规范005.lean#L900) · [第 35 条 · 数量上限](条文补录101.lean#L1423) · [第 41 条 · 日数余量](条文补录002.lean#L1049) · [第 42 条 · 日数余量](条文补录002.lean#L1062) · [第 43 条 · 日数余量](条文补录002.lean#L1076) · [第 44 条 · 义务](行为规范005.lean#L904) · [第 45 条 · 分句条件义务](条文补录601.lean#L1548) · [第 51 条 · 日数余量](条文补录002.lean#L1089) |
| [山西省林木种子条例](原文/山西省林木种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L1731) · [第 3 条 · 直接负责事项](条文补录801.lean#L956) · [第 4 条 · 义务](行为规范005.lean#L911) · [第 5 条 · 义务](行为规范005.lean#L915) · [第 9 条 · 义务](行为规范005.lean#L919) · [第 10 条 · 禁止](行为规范005.lean#L923) · [第 15 条 · 工作日数余量](条文补录002.lean#L1108) · [第 17 条 · 义务](行为规范005.lean#L927) · [第 18 条 · 主体许可行为](条文补录901.lean#L1052) · [第 23 条 · 义务](行为规范005.lean#L931) · [第 24 条 · 罚款区间](数值规则.lean#L979) |
| [山西省标准化条例](原文/山西省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402) | 44 | [第 3 条 · 义务](行为规范005.lean#L938) · [第 4 条 · 分项义务](条文补录301.lean#L1748) · [第 5 条 · 分项义务](条文补录301.lean#L1774) · [第 6 条 · 义务](行为规范005.lean#L942) · [第 10 条 · 阶段义务](条文补录501.lean#L704) · [第 12 条 · 分句条件义务](条文补录601.lean#L1561) · [第 13 条 · 日数余量](条文补录002.lean#L1121) · [第 14 条 · 期限余量](数值规则.lean#L992) · [第 15 条 · 主体许可行为](条文补录901.lean#L1065) · [第 20 条 · 义务](行为规范005.lean#L946) · [第 24 条 · 数量上限](条文补录101.lean#L1438) · [第 26 条 · 义务](行为规范005.lean#L950) · [第 27 条 · 义务](行为规范005.lean#L954) · [第 34 条 · 义务](行为规范005.lean#L958) · [第 35 条 · 义务](行为规范005.lean#L962) · [第 39 条 · 义务](行为规范005.lean#L966) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L1417) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 44 条 · 施行日](条文补录002.lean#L1135) |
| [山西省档案管理条例](原文/山西省档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L1797) · [第 3 条 · 各级职责](条文补录701.lean#L1340) · [第 4 条 · 义务](行为规范005.lean#L973) · [第 7 条 · 分项义务](条文补录301.lean#L1813) · [第 9 条 · 义务](行为规范005.lean#L977) · [第 12 条 · 义务](行为规范005.lean#L981) · [第 15 条 · 义务](行为规范005.lean#L985) · [第 18 条 · 禁止](行为规范005.lean#L989) · [第 25 条 · 义务](行为规范005.lean#L993) · [第 31 条 · 条件义务](条文补录402.lean#L223) · [第 33 条 · 义务](行为规范005.lean#L997) · [第 34 条 · 义务](行为规范005.lean#L1001) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L1443) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 38 条 · 施行日](条文补录002.lean#L1148) |
| [山西省森林公园条例](原文/山西省森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4) | 42 | [第 4 条 · 义务](行为规范005.lean#L1008) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 7 条 · 义务](行为规范005.lean#L1012) · [第 11 条 · 全部条件](条文补录002.lean#L1161) · [第 12 条 · 分项义务](条文补录301.lean#L1835) · [第 13 条 · 期限余量](数值规则.lean#L1006) · [第 14 条 · 分句条件义务](条文补录601.lean#L1574) · [第 15 条 · 任一情形](条文补录002.lean#L1179) · [第 18 条 · 分句条件义务](条文补录601.lean#L1587) · [第 19 条 · 条件义务](条文补录402.lean#L236) · [第 23 条 · 义务](行为规范005.lean#L1016) · [第 26 条 · 义务](行为规范005.lean#L1020) · [第 28 条 · 禁止行为](条文补录002.lean#L1196) · [第 30 条 · 条件禁止](条文补录402.lean#L249) · [第 31 条 · 义务](行为规范005.lean#L1024) · [第 36 条 · 义务](行为规范005.lean#L1028) · [第 38 条 · 罚款区间](条文补录002.lean#L1218) · [第 39 条 · 罚款区间](条文补录002.lean#L1231) · [第 40 条 · 罚款区间](条文补录002.lean#L1244) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1469) |
| [山西省残疾人保障条例](原文/山西省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132) | 49 | [第 3 条 · 义务](行为规范001.lean#L812) · [第 5 条 · 义务](行为规范001.lean#L816) · [第 7 条 · 义务](行为规范001.lean#L820) · [第 9 条 · 义务](行为规范001.lean#L824) · [第 13 条 · 义务](行为规范001.lean#L828) · [第 14 条 · 义务](行为规范001.lean#L832) · [第 15 条 · 义务](行为规范001.lean#L836) · [第 16 条 · 义务](行为规范001.lean#L840) · [第 17 条 · 义务](行为规范001.lean#L844) · [第 18 条 · 义务](行为规范001.lean#L848) · [第 19 条 · 条件义务](条文补录402.lean#L262) · [第 20 条 · 并列义务](条文补录402.lean#L275) · [第 21 条 · 义务](行为规范001.lean#L852) · [第 23 条 · 义务](行为规范001.lean#L856) · [第 26 条 · 义务](行为规范001.lean#L860) · [第 27 条 · 义务](行为规范001.lean#L864) · [第 29 条 · 义务](行为规范001.lean#L868) · [第 31 条 · 条件义务](条文补录402.lean#L288) · [第 35 条 · 义务](行为规范001.lean#L872) · [第 37 条 · 义务](行为规范001.lean#L876) · [第 38 条 · 义务](行为规范001.lean#L880) · [第 40 条 · 义务](行为规范001.lean#L884) · [第 43 条 · 义务](行为规范001.lean#L888) · [第 44 条 · 各级职责](条文补录701.lean#L1353) |
| [山西省民用建筑节能条例](原文/山西省民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a) | 57 | [第 5 条 · 义务](行为规范005.lean#L1035) · [第 7 条 · 县级以上职责](条文补录701.lean#L1366) · [第 10 条 · 义务](行为规范005.lean#L1039) · [第 14 条 · 义务](行为规范005.lean#L1043) · [第 16 条 · 义务](行为规范005.lean#L1047) · [第 17 条 · 义务](行为规范005.lean#L1051) · [第 31 条 · 县级以上职责](条文补录701.lean#L1379) · [第 35 条 · 义务](行为规范005.lean#L1055) · [第 38 条 · 义务](行为规范005.lean#L1059) · [第 39 条 · 义务](行为规范005.lean#L1063) · [第 40 条 · 义务](行为规范005.lean#L1067) · [第 42 条 · 条件义务](条文补录402.lean#L301) · [第 45 条 · 罚款区间](条文补录002.lean#L1257) · [第 47 条 · 罚款区间](条文补录002.lean#L1273) · [第 48 条 · 罚款区间](条文补录002.lean#L1286) · [第 49 条 · 罚款区间](数值规则.lean#L1020) · [第 50 条 · 罚款区间](条文补录002.lean#L1299) · [第 51 条 · 罚款区间](条文补录002.lean#L1314) · [第 52 条 · 罚款区间](条文补录002.lean#L1327) · [第 53 条 · 罚款区间](条文补录002.lean#L1340) |
| [山西省民营经济发展促进条例](原文/山西省民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b) | 51 | [第 4 条 · 义务](行为规范006.lean#L12) · [第 5 条 · 县级以上职责](条文补录701.lean#L1392) · [第 6 条 · 义务](行为规范006.lean#L16) · [第 8 条 · 义务](行为规范006.lean#L20) · [第 9 条 · 义务](行为规范006.lean#L24) · [第 10 条 · 义务](行为规范006.lean#L28) · [第 11 条 · 县级以上职责](条文补录701.lean#L1405) · [第 14 条 · 义务](行为规范006.lean#L32) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L1600) · [第 18 条 · 义务](行为规范006.lean#L36) · [第 19 条 · 义务](行为规范006.lean#L40) · [第 20 条 · 数量上限](条文补录101.lean#L1451) · [第 21 条 · 义务](行为规范006.lean#L44) · [第 22 条 · 义务](行为规范006.lean#L48) · [第 23 条 · 义务](行为规范006.lean#L52) · [第 24 条 · 义务](行为规范006.lean#L56) · [第 26 条 · 义务](行为规范006.lean#L60) · [第 27 条 · 义务](行为规范006.lean#L64) · [第 28 条 · 义务](行为规范006.lean#L68) · [第 29 条 · 义务](行为规范006.lean#L72) · [第 31 条 · 义务](行为规范006.lean#L76) · [第 34 条 · 义务](行为规范006.lean#L80) · [第 35 条 · 义务](行为规范006.lean#L84) · [第 36 条 · 义务](行为规范006.lean#L88) · [第 37 条 · 县级以上职责](条文补录701.lean#L1418) · [第 40 条 · 任一情形](条文补录002.lean#L1353) · [第 41 条 · 普遍禁止](条文补录701.lean#L1431) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L1613) · [第 44 条 · 义务](行为规范006.lean#L92) · [第 45 条 · 义务](行为规范006.lean#L96) · [第 46 条 · 分句条件义务](条文补录601.lean#L1626) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L1482) · [第 48 条 · 任一情形](条文补录002.lean#L1371) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1495) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 51 条 · 施行日](条文补录002.lean#L1389) |
| [山西省气候资源开发利用和保护条例](原文/山西省气候资源开发利用和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145) | 25 | [第 4 条 · 义务](行为规范006.lean#L103) · [第 5 条 · 县级以上职责](条文补录701.lean#L1444) · [第 6 条 · 义务](行为规范006.lean#L107) · [第 7 条 · 义务](行为规范006.lean#L111) · [第 8 条 · 义务](行为规范006.lean#L115) · [第 10 条 · 义务](行为规范006.lean#L119) · [第 11 条 · 义务](行为规范006.lean#L123) · [第 13 条 · 义务](行为规范006.lean#L127) · [第 14 条 · 义务](行为规范006.lean#L131) · [第 21 条 · 期限余量](数值规则.lean#L1033) · [第 23 条 · 罚款区间](条文补录002.lean#L1402) |
| [山西省气象条例](原文/山西省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af) | 27 | [第 4 条 · 直接负责事项](条文补录801.lean#L986) · [第 6 条 · 义务](行为规范006.lean#L138) · [第 8 条 · 义务](行为规范006.lean#L142) · [第 15 条 · 义务](行为规范006.lean#L146) · [第 19 条 · 义务](行为规范006.lean#L150) · [第 21 条 · 义务](行为规范006.lean#L154) · [第 22 条 · 并列义务](条文补录402.lean#L314) · [第 24 条 · 罚款区间](数值规则.lean#L1046) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1521) |
| [山西省气象灾害防御条例](原文/山西省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988) | 34 | [第 4 条 · 义务](行为规范006.lean#L161) · [第 5 条 · 县级以上职责](条文补录701.lean#L1457) · [第 6 条 · 义务](行为规范006.lean#L165) · [第 7 条 · 义务](行为规范006.lean#L169) · [第 9 条 · 义务](行为规范006.lean#L173) · [第 11 条 · 义务](行为规范006.lean#L177) · [第 12 条 · 义务](行为规范006.lean#L181) · [第 13 条 · 义务](行为规范006.lean#L185) · [第 14 条 · 义务](行为规范006.lean#L189) · [第 15 条 · 普遍禁止](条文补录701.lean#L1470) · [第 16 条 · 义务](行为规范006.lean#L193) · [第 18 条 · 义务](行为规范006.lean#L197) · [第 19 条 · 两项禁止](条文补录601.lean#L1639) · [第 21 条 · 阶段义务](条文补录501.lean#L717) · [第 23 条 · 义务](行为规范006.lean#L201) · [第 24 条 · 义务](行为规范006.lean#L205) · [第 28 条 · 阶段义务](条文补录501.lean#L730) · [第 30 条 · 罚款区间](条文补录002.lean#L1415) · [第 31 条 · 罚款区间](条文补录002.lean#L1430) · [第 32 条 · 罚款区间](数值规则.lean#L1064) |
| [山西省水工程管理条例](原文/山西省水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec) | 34 | [第 3 条 · 直接负责事项](条文补录801.lean#L1001) · [第 7 条 · 直接负责事项](条文补录801.lean#L1016) · [第 31 条 · 期限余量](数值规则.lean#L1080) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1534) |
| [山西省水污染防治条例](原文/山西省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L1853) · [第 4 条 · 义务](行为规范006.lean#L212) · [第 5 条 · 职责分工事项](条文补录801.lean#L1031) · [第 7 条 · 义务](行为规范006.lean#L216) · [第 8 条 · 义务](行为规范006.lean#L220) · [第 9 条 · 县级以上职责](条文补录701.lean#L1483) · [第 11 条 · 义务](行为规范006.lean#L224) · [第 12 条 · 义务](行为规范006.lean#L228) · [第 14 条 · 义务](行为规范006.lean#L232) · [第 15 条 · 条件义务](条文补录402.lean#L327) · [第 18 条 · 义务](行为规范006.lean#L236) · [第 19 条 · 县级以上职责](条文补录701.lean#L1496) · [第 20 条 · 条件义务](条文补录402.lean#L340) · [第 21 条 · 义务](行为规范006.lean#L240) · [第 24 条 · 义务](行为规范006.lean#L244) · [第 27 条 · 义务](行为规范006.lean#L248) · [第 28 条 · 义务](行为规范006.lean#L252) · [第 33 条 · 义务](行为规范006.lean#L256) · [第 34 条 · 阶段义务](条文补录501.lean#L743) · [第 35 条 · 义务](行为规范006.lean#L260) · [第 36 条 · 义务](行为规范006.lean#L264) · [第 37 条 · 义务](行为规范006.lean#L268) · [第 38 条 · 义务](行为规范006.lean#L272) · [第 39 条 · 分句条件禁止](条文补录601.lean#L1652) · [第 43 条 · 义务](行为规范006.lean#L276) · [第 44 条 · 分项禁止](条文补录301.lean#L1869) · [第 45 条 · 分项禁止](条文补录302.lean#L14) · [第 46 条 · 禁止行为](条文补录002.lean#L1445) · [第 47 条 · 义务](行为规范006.lean#L280) · [第 51 条 · 阶段义务](条文补录501.lean#L756) · [第 52 条 · 分句条件义务](条文补录601.lean#L1665) · [第 53 条 · 县级以上职责](条文补录701.lean#L1509) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L1547) · [第 56 条 · 罚款区间](数值规则.lean#L1093) · [第 57 条 · 罚款区间](条文补录002.lean#L1462) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1560) · [第 59 条 · 施行日](条文补录002.lean#L1479) |
| [山西省水资源管理条例](原文/山西省水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae) | 56 | [第 2 条 · 地域和事项](条文补录302.lean#L36) · [第 3 条 · 直接负责事项](条文补录801.lean#L1046) · [第 11 条 · 义务](行为规范006.lean#L287) · [第 14 条 · 义务](行为规范006.lean#L291) · [第 15 条 · 义务](行为规范006.lean#L295) · [第 16 条 · 县级以上职责](条文补录701.lean#L1522) · [第 17 条 · 任一情形](条文补录002.lean#L1492) · [第 18 条 · 义务](行为规范006.lean#L299) · [第 19 条 · 分句条件义务](条文补录601.lean#L1678) · [第 20 条 · 义务](行为规范006.lean#L303) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L1691) · [第 23 条 · 义务](行为规范006.lean#L307) · [第 26 条 · 分句条件义务](条文补录601.lean#L1704) · [第 27 条 · 期限余量](数值规则.lean#L1106) · [第 28 条 · 条件义务](条文补录402.lean#L353) · [第 29 条 · 分句条件义务](条文补录601.lean#L1717) · [第 30 条 · 任一情形](条文补录002.lean#L1508) · [第 31 条 · 条件义务](条文补录402.lean#L366) · [第 34 条 · 义务](行为规范006.lean#L311) · [第 36 条 · 分句条件义务](条文补录601.lean#L1730) · [第 39 条 · 分句条件义务](条文补录601.lean#L1743) · [第 43 条 · 义务](行为规范006.lean#L315) · [第 44 条 · 义务](行为规范006.lean#L319) · [第 45 条 · 义务](行为规范006.lean#L323) · [第 46 条 · 义务](行为规范006.lean#L327) · [第 48 条 · 县级以上职责](条文补录701.lean#L1535) · [第 51 条 · 任一情形](条文补录002.lean#L1526) · [第 53 条 · 罚款区间](条文补录002.lean#L1541) · [第 54 条 · 罚款区间](条文补录002.lean#L1554) |
| [山西省永久性生态公益林保护条例](原文/山西省永久性生态公益林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9) | 41 | [第 3 条 · 地域和事项](条文补录302.lean#L54) · [第 5 条 · 县级以上职责](条文补录701.lean#L1548) · [第 6 条 · 直接负责事项](条文补录801.lean#L1061) · [第 7 条 · 禁止](行为规范006.lean#L334) · [第 8 条 · 义务](行为规范006.lean#L338) · [第 19 条 · 禁止行为](条文补录002.lean#L1567) · [第 21 条 · 义务](行为规范006.lean#L342) · [第 22 条 · 义务](行为规范006.lean#L346) · [第 24 条 · 义务](行为规范006.lean#L350) · [第 28 条 · 义务](行为规范006.lean#L354) · [第 34 条 · 义务](行为规范006.lean#L358) · [第 36 条 · 义务](行为规范006.lean#L362) · [第 37 条 · 义务](行为规范006.lean#L366) · [第 38 条 · 任一情形](条文补录002.lean#L1586) |
| [山西省汾河中上游流域水资源管理和水环境保护条例](原文/山西省汾河中上游流域水资源管理和水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e) | 24 | [第 5 条 · 职责分工事项](条文补录801.lean#L1076) · [第 9 条 · 义务](行为规范006.lean#L373) · [第 19 条 · 罚款区间](数值规则.lean#L1119) · [第 20 条 · 罚款区间](条文补录002.lean#L1604) · [第 21 条 · 罚款区间](条文补录002.lean#L1617) |
| [山西省汾河流域水污染防治条例](原文/山西省汾河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99) | 37 | [第 3 条 · 直接负责事项](条文补录801.lean#L1091) · [第 8 条 · 义务](行为规范006.lean#L380) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1756) · [第 10 条 · 义务](行为规范006.lean#L384) · [第 12 条 · 义务](行为规范006.lean#L388) · [第 14 条 · 义务](行为规范006.lean#L392) · [第 15 条 · 义务](行为规范006.lean#L396) · [第 19 条 · 阶段义务](条文补录501.lean#L769) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 30 条 · 罚款区间](条文补录002.lean#L1630) · [第 31 条 · 罚款区间](条文补录002.lean#L1643) · [第 33 条 · 罚款区间](条文补录002.lean#L1656) · [第 34 条 · 罚款区间](数值规则.lean#L1132) |
| [山西省汾河流域生态修复与保护条例](原文/山西省汾河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83) | 50 | [第 5 条 · 义务](行为规范006.lean#L403) · [第 6 条 · 义务](行为规范006.lean#L407) · [第 8 条 · 义务](行为规范006.lean#L411) · [第 13 条 · 义务](行为规范006.lean#L415) · [第 16 条 · 义务](行为规范006.lean#L419) · [第 21 条 · 义务](行为规范006.lean#L423) · [第 22 条 · 义务](行为规范006.lean#L427) · [第 23 条 · 义务](行为规范006.lean#L431) · [第 25 条 · 义务](行为规范006.lean#L435) · [第 27 条 · 义务](行为规范006.lean#L439) · [第 29 条 · 县级以上职责](条文补录701.lean#L1561) · [第 30 条 · 义务](行为规范006.lean#L443) · [第 32 条 · 义务](行为规范006.lean#L447) · [第 33 条 · 义务](行为规范006.lean#L451) · [第 34 条 · 义务](行为规范006.lean#L455) · [第 38 条 · 义务](行为规范006.lean#L459) · [第 41 条 · 义务](行为规范006.lean#L463) · [第 42 条 · 义务](行为规范006.lean#L467) · [第 43 条 · 义务](行为规范006.lean#L471) · [第 44 条 · 义务](行为规范006.lean#L475) · [第 46 条 · 罚款区间](数值规则.lean#L1145) · [第 47 条 · 罚款区间](条文补录002.lean#L1674) |
| [山西省河道管理条例](原文/山西省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e) | 37 | [第 2 条 · 地域和事项](条文补录302.lean#L70) · [第 4 条 · 义务](行为规范006.lean#L482) · [第 5 条 · 直接负责事项](条文补录801.lean#L1106) · [第 8 条 · 义务](行为规范006.lean#L486) · [第 9 条 · 义务](行为规范006.lean#L490) · [第 12 条 · 义务](行为规范006.lean#L494) · [第 14 条 · 义务](行为规范006.lean#L498) · [第 15 条 · 分句条件义务](条文补录601.lean#L1782) · [第 17 条 · 普遍禁止](条文补录701.lean#L1574) · [第 21 条 · 分句条件义务](条文补录601.lean#L1795) · [第 23 条 · 义务](行为规范006.lean#L502) · [第 28 条 · 义务](行为规范006.lean#L506) · [第 29 条 · 义务](行为规范006.lean#L510) · [第 30 条 · 义务](行为规范006.lean#L514) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1573) · [第 32 条 · 罚款区间](条文补录002.lean#L1687) · [第 33 条 · 罚款区间](数值规则.lean#L1158) · [第 34 条 · 罚款区间](条文补录002.lean#L1700) · [第 35 条 · 罚款区间](条文补录002.lean#L1713) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 37 条 · 施行日](条文补录002.lean#L1727) |
| [山西省泉域水资源保护条例](原文/山西省泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f) | 35 | [第 4 条 · 义务](行为规范006.lean#L521) · [第 5 条 · 直接负责事项](条文补录801.lean#L1121) · [第 8 条 · 义务](行为规范006.lean#L525) · [第 11 条 · 条件义务](条文补录402.lean#L379) · [第 15 条 · 期限余量](数值规则.lean#L1171) · [第 16 条 · 分项禁止](条文补录302.lean#L86) · [第 17 条 · 直接负责事项](条文补录801.lean#L1136) · [第 19 条 · 义务](行为规范006.lean#L529) · [第 24 条 · 义务](行为规范006.lean#L533) · [第 26 条 · 义务](行为规范006.lean#L537) · [第 27 条 · 义务](行为规范006.lean#L541) · [第 28 条 · 县级以上职责](条文补录701.lean#L1587) · [第 29 条 · 义务](行为规范006.lean#L545) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L1599) · [第 31 条 · 罚款区间](条文补录002.lean#L1740) · [第 32 条 · 罚款区间](条文补录002.lean#L1753) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 35 条 · 施行日](条文补录002.lean#L1766) |
| [山西省法律援助条例](原文/山西省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6) | 42 | [第 3 条 · 义务](行为规范006.lean#L552) · [第 4 条 · 直接负责事项](条文补录801.lean#L1151) · [第 5 条 · 义务](行为规范006.lean#L556) · [第 7 条 · 义务](行为规范006.lean#L560) · [第 8 条 · 义务](行为规范006.lean#L564) · [第 12 条 · 任一情形](条文补录002.lean#L1779) · [第 13 条 · 日数余量](条文补录002.lean#L1799) · [第 14 条 · 期限余量](数值规则.lean#L1184) · [第 22 条 · 日数余量](条文补录002.lean#L1813) · [第 24 条 · 日数余量](条文补录002.lean#L1827) · [第 25 条 · 日数余量](条文补录002.lean#L1841) · [第 28 条 · 任一情形](条文补录002.lean#L1858) · [第 29 条 · 日数余量](条文补录002.lean#L1879) · [第 30 条 · 日数余量](条文补录002.lean#L1893) · [第 31 条 · 义务](行为规范006.lean#L568) · [第 33 条 · 主体许可行为](条文补录901.lean#L1078) · [第 34 条 · 日数余量](条文补录002.lean#L1907) · [第 36 条 · 义务](行为规范006.lean#L572) · [第 37 条 · 义务](行为规范006.lean#L576) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1625) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1638) · [第 42 条 · 施行日](条文补录002.lean#L1929) |
| [山西省消费者权益保护条例](原文/山西省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57) | 47 | [第 4 条 · 义务](行为规范006.lean#L583) · [第 9 条 · 条件义务](条文补录402.lean#L392) · [第 14 条 · 阶段义务](条文补录501.lean#L782) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L1808) · [第 20 条 · 提前量](条文补录101.lean#L1469) · [第 21 条 · 条件义务](条文补录402.lean#L405) · [第 22 条 · 日数余量](条文补录002.lean#L1942) · [第 25 条 · 义务](行为规范006.lean#L587) · [第 26 条 · 义务](行为规范006.lean#L591) · [第 27 条 · 义务](行为规范006.lean#L595) · [第 28 条 · 义务](行为规范006.lean#L599) · [第 30 条 · 义务](行为规范006.lean#L603) · [第 31 条 · 县级以上职责](条文补录701.lean#L1600) · [第 32 条 · 分项义务](条文补录302.lean#L109) · [第 35 条 · 义务](行为规范006.lean#L607) · [第 36 条 · 分项义务](条文补录302.lean#L130) · [第 37 条 · 工作日数余量](条文补录002.lean#L1957) · [第 38 条 · 期限余量](数值规则.lean#L1197) · [第 39 条 · 条件许可行为](条文补录901.lean#L1091) · [第 41 条 · 禁止](行为规范006.lean#L611) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1651) · [第 43 条 · 罚款区间](条文补录002.lean#L1971) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1677) · [第 47 条 · 施行日](条文补录002.lean#L1984) |
| [山西省消防条例](原文/山西省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1) | 64 | [第 2 条 · 地域和事项](条文补录302.lean#L149) · [第 3 条 · 县级以上职责](条文补录701.lean#L1613) · [第 7 条 · 村居委员会职责](条文补录701.lean#L1626) · [第 8 条 · 义务](行为规范006.lean#L618) · [第 12 条 · 义务](行为规范006.lean#L622) · [第 13 条 · 义务](行为规范006.lean#L626) · [第 14 条 · 义务](行为规范006.lean#L630) · [第 15 条 · 义务](行为规范006.lean#L634) · [第 23 条 · 两项禁止](条文补录601.lean#L1821) · [第 24 条 · 条件义务](条文补录402.lean#L418) · [第 26 条 · 分句条件义务](条文补录602.lean#L14) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L1639) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L27) · [第 32 条 · 分句条件义务](条文补录602.lean#L40) · [第 34 条 · 义务](行为规范006.lean#L638) · [第 35 条 · 阶段禁止](条文补录501.lean#L795) · [第 37 条 · 义务](行为规范006.lean#L642) · [第 43 条 · 义务](行为规范006.lean#L646) · [第 47 条 · 条件义务](条文补录402.lean#L431) · [第 48 条 · 义务](行为规范006.lean#L650) · [第 52 条 · 阶段禁止](条文补录501.lean#L808) · [第 53 条 · 义务](行为规范006.lean#L654) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L1690) · [第 59 条 · 罚款区间](条文补录002.lean#L1997) · [第 60 条 · 罚款区间](条文补录002.lean#L2010) · [第 61 条 · 罚款区间](条文补录002.lean#L2023) · [第 62 条 · 期限余量](数值规则.lean#L1211) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1703) · [第 64 条 · 施行日](条文补录002.lean#L2036) |
| [山西省涉及国家安全事项建设项目管理条例](原文/山西省涉及国家安全事项建设项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b) | 32 | [第 2 条 · 地域和事项](条文补录302.lean#L165) · [第 4 条 · 义务](行为规范006.lean#L661) · [第 6 条 · 义务](行为规范006.lean#L665) · [第 8 条 · 直接负责事项](条文补录801.lean#L1166) · [第 10 条 · 分项义务](条文补录302.lean#L182) · [第 15 条 · 日数余量](条文补录002.lean#L2049) · [第 16 条 · 条件许可行为](条文补录901.lean#L1104) · [第 17 条 · 期限余量](数值规则.lean#L1224) · [第 19 条 · 条件义务](条文补录402.lean#L444) · [第 20 条 · 义务](行为规范006.lean#L669) · [第 21 条 · 分句条件义务](条文补录602.lean#L53) · [第 26 条 · 条件义务](条文补录402.lean#L457) · [第 28 条 · 义务](行为规范006.lean#L673) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L1716) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 32 条 · 施行日](条文补录002.lean#L2063) |
| [山西省清真食品监督管理条例](原文/山西省清真食品监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03) | 26 | [第 2 条 · 地域和事项](条文补录302.lean#L205) · [第 4 条 · 普遍义务](条文补录701.lean#L1652) · [第 5 条 · 直接负责事项](条文补录801.lean#L1181) · [第 8 条 · 条件许可行为](条文补录901.lean#L1117) · [第 12 条 · 期限余量](数值规则.lean#L1238) · [第 20 条 · 罚款区间](条文补录002.lean#L2076) · [第 21 条 · 罚款区间](条文补录002.lean#L2089) · [第 23 条 · 罚款区间](条文补录002.lean#L2102) · [第 24 条 · 罚款区间](条文补录002.lean#L2115) |
| [山西省湿地保护条例](原文/山西省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8) | 39 | [第 3 条 · 义务](行为规范006.lean#L680) · [第 6 条 · 义务](行为规范006.lean#L684) · [第 7 条 · 义务](行为规范006.lean#L688) · [第 15 条 · 义务](行为规范006.lean#L692) · [第 17 条 · 义务](行为规范006.lean#L696) · [第 19 条 · 分句条件义务](条文补录602.lean#L66) · [第 20 条 · 义务](行为规范006.lean#L700) · [第 21 条 · 义务](行为规范006.lean#L704) · [第 23 条 · 比例下限](条文补录101.lean#L1480) · [第 26 条 · 禁止行为](条文补录002.lean#L2128) · [第 27 条 · 义务](行为规范006.lean#L708) · [第 28 条 · 义务](行为规范006.lean#L712) · [第 29 条 · 义务](行为规范006.lean#L716) · [第 30 条 · 义务](行为规范006.lean#L720) · [第 31 条 · 义务](行为规范006.lean#L724) · [第 32 条 · 义务](行为规范006.lean#L728) · [第 33 条 · 义务](行为规范006.lean#L732) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L1742) · [第 36 条 · 罚款区间](数值规则.lean#L1251) · [第 37 条 · 罚款区间](条文补录002.lean#L2144) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 39 条 · 施行日](条文补录002.lean#L2157) |
| [山西省煤炭清洁高效利用促进条例](原文/山西省煤炭清洁高效利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a) | 29 | [第 4 条 · 义务](行为规范006.lean#L739) · [第 5 条 · 直接负责事项](条文补录801.lean#L1196) · [第 9 条 · 义务](行为规范006.lean#L743) · [第 10 条 · 义务](行为规范006.lean#L747) · [第 13 条 · 义务](行为规范006.lean#L751) · [第 14 条 · 义务](行为规范006.lean#L755) · [第 16 条 · 义务](行为规范006.lean#L759) · [第 25 条 · 义务](行为规范006.lean#L763) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 29 条 · 施行日](条文补录002.lean#L2170) |
| [山西省燃气管理条例](原文/山西省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0) | 58 | [第 4 条 · 义务](行为规范006.lean#L770) · [第 5 条 · 县级以上职责](条文补录701.lean#L1665) · [第 6 条 · 义务](行为规范006.lean#L774) · [第 7 条 · 义务](行为规范006.lean#L778) · [第 8 条 · 义务](行为规范006.lean#L782) · [第 14 条 · 期限余量](数值规则.lean#L1264) · [第 15 条 · 义务](行为规范006.lean#L786) · [第 16 条 · 义务](行为规范006.lean#L790) · [第 17 条 · 义务](行为规范006.lean#L794) · [第 18 条 · 分句条件义务](条文补录602.lean#L79) · [第 19 条 · 义务](行为规范006.lean#L798) · [第 20 条 · 义务](行为规范006.lean#L802) · [第 21 条 · 义务](行为规范006.lean#L806) · [第 26 条 · 义务](行为规范006.lean#L810) · [第 27 条 · 两项禁止](条文补录602.lean#L92) · [第 29 条 · 义务](行为规范006.lean#L814) · [第 30 条 · 义务](行为规范006.lean#L818) · [第 33 条 · 禁止行为](条文补录002.lean#L2183) · [第 34 条 · 禁止行为](条文补录002.lean#L2206) · [第 36 条 · 工作日数余量](条文补录002.lean#L2224) · [第 37 条 · 条件义务](条文补录402.lean#L470) · [第 38 条 · 条件义务](条文补录402.lean#L483) · [第 39 条 · 义务](行为规范006.lean#L822) · [第 41 条 · 禁止](行为规范006.lean#L826) · [第 42 条 · 义务](行为规范006.lean#L830) · [第 43 条 · 义务](行为规范006.lean#L834) · [第 44 条 · 分句条件义务](条文补录602.lean#L105) · [第 46 条 · 阶段义务](条文补录501.lean#L821) · [第 48 条 · 县级以上职责](条文补录701.lean#L1678) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L1781) · [第 50 条 · 罚款区间](条文补录002.lean#L2237) · [第 51 条 · 罚款区间](条文补录002.lean#L2250) · [第 52 条 · 罚款区间](条文补录002.lean#L2264) · [第 53 条 · 罚款区间](条文补录002.lean#L2277) · [第 54 条 · 罚款区间](条文补录002.lean#L2290) · [第 55 条 · 罚款区间](条文补录002.lean#L2303) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1794) |
| [山西省物业管理条例](原文/山西省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694) | 77 | [第 3 条 · 义务](行为规范006.lean#L841) · [第 4 条 · 职责分工事项](条文补录801.lean#L1211) · [第 5 条 · 义务](行为规范006.lean#L845) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L118) · [第 9 条 · 义务](行为规范006.lean#L849) · [第 10 条 · 义务](行为规范006.lean#L853) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 13 条 · 日数余量](条文补录002.lean#L2316) · [第 14 条 · 期限余量](数值规则.lean#L1289) · [第 15 条 · 日数余量](条文补录002.lean#L2332) · [第 16 条 · 数量上限](条文补录101.lean#L1499) · [第 17 条 · 日数余量](条文补录002.lean#L2347) · [第 18 条 · 日数余量](条文补录002.lean#L2365) · [第 19 条 · 分项禁止](条文补录302.lean#L221) · [第 20 条 · 日数余量](条文补录002.lean#L2387) · [第 26 条 · 日数余量](条文补录002.lean#L2405) · [第 27 条 · 数量上限](条文补录101.lean#L1522) · [第 31 条 · 日数余量](条文补录002.lean#L2419) · [第 32 条 · 条件义务](条文补录402.lean#L496) · [第 33 条 · 日数余量](条文补录002.lean#L2433) · [第 35 条 · 义务](行为规范006.lean#L857) · [第 36 条 · 条件下的义务与禁止](条文补录602.lean#L131) · [第 37 条 · 义务与禁止](条文补录602.lean#L144) · [第 38 条 · 主体许可行为](条文补录901.lean#L1130) · [第 41 条 · 条件义务](条文补录402.lean#L509) · [第 42 条 · 提前量](条文补录101.lean#L1534) · [第 43 条 · 日数余量](条文补录002.lean#L2448) · [第 44 条 · 数量上限](条文补录101.lean#L1547) · [第 45 条 · 阶段义务](条文补录501.lean#L834) · [第 47 条 · 日数余量](条文补录002.lean#L2469) · [第 49 条 · 义务](行为规范006.lean#L861) · [第 52 条 · 分项禁止](条文补录302.lean#L246) · [第 55 条 · 数量上限](条文补录101.lean#L1559) · [第 56 条 · 义务](行为规范006.lean#L865) · [第 57 条 · 义务](行为规范006.lean#L869) · [第 58 条 · 阶段义务](条文补录501.lean#L847) · [第 59 条 · 义务](行为规范006.lean#L873) · [第 61 条 · 义务](行为规范006.lean#L877) · [第 62 条 · 分项义务](条文补录302.lean#L277) · [第 63 条 · 义务](行为规范006.lean#L881) · [第 65 条 · 义务](行为规范006.lean#L885) · [第 66 条 · 法律行政法规转致](条文补录1001.lean#L1807) · [第 67 条 · 任一情形](条文补录002.lean#L2484) · [第 68 条 · 任一情形](条文补录002.lean#L2502) · [第 69 条 · 倍数罚款](条文补录101.lean#L1572) · [第 70 条 · 罚款区间](条文补录002.lean#L2522) · [第 71 条 · 倍数罚款](条文补录101.lean#L1586) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 74 条 · 数量下限](条文补录101.lean#L1600) · [第 77 条 · 施行日](条文补录003.lean#L14) |
| [山西省生态环境保护条例](原文/山西省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1) | 70 | [第 2 条 · 地域和事项](条文补录302.lean#L298) · [第 4 条 · 村居委员会职责](条文补录701.lean#L1691) · [第 5 条 · 职责分工事项](条文补录801.lean#L1226) · [第 6 条 · 义务](行为规范001.lean#L895) · [第 7 条 · 义务](行为规范001.lean#L899) · [第 8 条 · 义务](行为规范001.lean#L903) · [第 11 条 · 并列义务](条文补录402.lean#L522) · [第 12 条 · 县级以上职责](条文补录701.lean#L1704) · [第 13 条 · 义务](行为规范001.lean#L907) · [第 15 条 · 义务](行为规范001.lean#L911) · [第 16 条 · 义务](行为规范001.lean#L915) · [第 19 条 · 义务](行为规范001.lean#L919) · [第 20 条 · 直接负责事项](条文补录801.lean#L1241) · [第 21 条 · 义务](行为规范001.lean#L923) · [第 23 条 · 义务](行为规范001.lean#L927) · [第 24 条 · 义务](行为规范001.lean#L931) · [第 29 条 · 义务](行为规范001.lean#L935) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L157) · [第 32 条 · 分句条件禁止](条文补录602.lean#L170) · [第 35 条 · 义务](行为规范001.lean#L939) · [第 38 条 · 义务](行为规范001.lean#L943) · [第 40 条 · 义务](行为规范001.lean#L947) · [第 41 条 · 条件义务](条文补录402.lean#L535) · [第 42 条 · 义务](行为规范001.lean#L951) · [第 43 条 · 义务](行为规范001.lean#L955) · [第 45 条 · 义务](行为规范001.lean#L959) · [第 47 条 · 义务](行为规范001.lean#L963) · [第 48 条 · 义务](行为规范001.lean#L967) · [第 49 条 · 义务](行为规范001.lean#L971) · [第 50 条 · 义务](行为规范001.lean#L975) · [第 53 条 · 义务](行为规范001.lean#L979) · [第 54 条 · 义务](行为规范001.lean#L983) · [第 55 条 · 分句条件义务](条文补录602.lean#L183) · [第 56 条 · 义务](行为规范001.lean#L987) · [第 58 条 · 义务](行为规范001.lean#L991) · [第 59 条 · 义务](行为规范001.lean#L995) · [第 60 条 · 义务](行为规范001.lean#L999) · [第 61 条 · 义务](行为规范001.lean#L1003) · [第 62 条 · 义务](行为规范001.lean#L1007) · [第 65 条 · 义务](行为规范001.lean#L1011) · [第 66 条 · 义务](行为规范001.lean#L1015) · [第 68 条 · 法律行政法规转致](条文补录1002.lean#L13) · [第 69 条 · 刑事责任分支](条文补录1002.lean#L26) |
| [山西省电力设施保护条例](原文/山西省电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e) | 37 | [第 2 条 · 地域和事项](条文补录302.lean#L314) · [第 4 条 · 主体许可行为](条文补录901.lean#L1143) · [第 5 条 · 职责分工事项](条文补录801.lean#L1256) · [第 12 条 · 普遍禁止](条文补录701.lean#L1717) · [第 14 条 · 分句条件义务](条文补录602.lean#L196) · [第 18 条 · 分句条件义务](条文补录602.lean#L209) · [第 19 条 · 分句条件义务](条文补录602.lean#L222) · [第 21 条 · 提前量](条文补录101.lean#L1618) · [第 22 条 · 日数余量](条文补录003.lean#L27) · [第 23 条 · 任一情形](条文补录003.lean#L41) · [第 24 条 · 分项禁止](条文补录302.lean#L331) · [第 27 条 · 分项义务](条文补录302.lean#L352) · [第 29 条 · 数量下限](条文补录101.lean#L1634) · [第 30 条 · 罚款区间](数值规则.lean#L1303) · [第 33 条 · 罚款区间](条文补录003.lean#L59) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L39) · [第 37 条 · 施行日](条文补录003.lean#L72) |
| [山西省电动自行车管理条例](原文/山西省电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2) | 46 | [第 2 条 · 地域和事项](条文补录302.lean#L370) · [第 4 条 · 义务](行为规范006.lean#L892) · [第 6 条 · 义务](行为规范006.lean#L896) · [第 7 条 · 义务](行为规范006.lean#L900) · [第 10 条 · 义务](行为规范006.lean#L904) · [第 15 条 · 日数余量](条文补录003.lean#L85) · [第 16 条 · 义务](行为规范006.lean#L908) · [第 18 条 · 日数余量](条文补录003.lean#L104) · [第 19 条 · 期限余量](数值规则.lean#L1316) · [第 20 条 · 年满周岁](条文补录101.lean#L1647) · [第 21 条 · 禁止行为](条文补录003.lean#L117) · [第 22 条 · 并列义务](条文补录402.lean#L548) · [第 23 条 · 条件义务](条文补录402.lean#L561) · [第 25 条 · 分句条件义务](条文补录602.lean#L235) · [第 30 条 · 义务](行为规范006.lean#L912) · [第 31 条 · 义务](行为规范006.lean#L916) · [第 37 条 · 法律行政法规转致](条文补录1002.lean#L52) · [第 38 条 · 阶段义务](条文补录501.lean#L860) · [第 40 条 · 任一情形](条文补录003.lean#L140) · [第 41 条 · 罚款区间](条文补录003.lean#L158) · [第 43 条 · 义务与禁止](条文补录602.lean#L248) · [第 44 条 · 罚款区间](条文补录003.lean#L172) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 46 条 · 施行日](条文补录003.lean#L187) |
| [山西省畜禽屠宰管理条例](原文/山西省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f) | 43 | [第 2 条 · 地域和事项](条文补录302.lean#L387) · [第 4 条 · 义务](行为规范006.lean#L923) · [第 5 条 · 直接负责事项](条文补录801.lean#L1271) · [第 7 条 · 义务](行为规范006.lean#L927) · [第 9 条 · 全部条件](条文补录003.lean#L200) · [第 10 条 · 日数余量](条文补录003.lean#L221) · [第 11 条 · 日数余量](条文补录003.lean#L236) · [第 13 条 · 数量下限](条文补录101.lean#L1666) · [第 17 条 · 数量下限](条文补录101.lean#L1678) · [第 18 条 · 数量下限](条文补录101.lean#L1695) · [第 19 条 · 数量下限](条文补录101.lean#L1707) · [第 21 条 · 数量下限](条文补录101.lean#L1718) · [第 23 条 · 数量下限](条文补录101.lean#L1729) · [第 25 条 · 期限余量](数值规则.lean#L1331) · [第 26 条 · 县级以上职责](条文补录701.lean#L1730) · [第 28 条 · 义务](行为规范006.lean#L931) · [第 29 条 · 义务](行为规范006.lean#L935) · [第 30 条 · 法律行政法规转致](条文补录1002.lean#L78) · [第 31 条 · 倍数罚款](条文补录101.lean#L1745) · [第 32 条 · 罚款区间](条文补录003.lean#L252) · [第 33 条 · 罚款区间](条文补录003.lean#L265) · [第 34 条 · 罚款区间](条文补录003.lean#L283) · [第 35 条 · 倍数罚款](条文补录101.lean#L1761) · [第 36 条 · 倍数罚款](条文补录101.lean#L1777) · [第 37 条 · 罚款区间](条文补录003.lean#L296) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 43 条 · 施行日](条文补录003.lean#L309) |
| [山西省知识产权保护工作条例](原文/山西省知识产权保护工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827) | 44 | [第 3 条 · 义务](行为规范006.lean#L942) · [第 4 条 · 直接负责事项](条文补录801.lean#L1286) · [第 5 条 · 义务](行为规范006.lean#L946) · [第 9 条 · 义务](行为规范006.lean#L950) · [第 10 条 · 义务](行为规范006.lean#L954) · [第 11 条 · 义务](行为规范006.lean#L958) · [第 14 条 · 义务](行为规范006.lean#L962) · [第 15 条 · 义务](行为规范006.lean#L966) · [第 16 条 · 义务](行为规范006.lean#L970) · [第 17 条 · 义务](行为规范006.lean#L974) · [第 18 条 · 义务](行为规范006.lean#L978) · [第 19 条 · 县级以上职责](条文补录701.lean#L1743) · [第 20 条 · 义务](行为规范006.lean#L982) · [第 22 条 · 义务](行为规范006.lean#L986) · [第 23 条 · 义务](行为规范006.lean#L990) · [第 24 条 · 义务](行为规范006.lean#L994) · [第 28 条 · 义务](行为规范006.lean#L998) · [第 31 条 · 分句条件义务](条文补录602.lean#L261) · [第 33 条 · 批准或同意等前提](条文补录501.lean#L873) · [第 35 条 · 义务](行为规范006.lean#L1002) · [第 36 条 · 义务](行为规范006.lean#L1006) · [第 40 条 · 义务](行为规范006.lean#L1010) · [第 42 条 · 义务](行为规范006.lean#L1014) · [第 43 条 · 义务](行为规范006.lean#L1018) · [第 44 条 · 施行日](条文补录003.lean#L322) |
| [山西省矿产资源管理条例](原文/山西省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa) | 47 | [第 5 条 · 义务](行为规范006.lean#L1025) · [第 6 条 · 直接负责事项](条文补录801.lean#L1301) · [第 10 条 · 日数余量](条文补录003.lean#L335) · [第 11 条 · 义务](行为规范006.lean#L1029) · [第 13 条 · 条件义务](条文补录402.lean#L574) · [第 17 条 · 阶段义务](条文补录501.lean#L886) · [第 18 条 · 数量上限](条文补录101.lean#L1792) · [第 20 条 · 日数余量](条文补录003.lean#L351) · [第 22 条 · 条件义务](条文补录402.lean#L587) · [第 24 条 · 条件义务](条文补录402.lean#L600) · [第 26 条 · 义务](行为规范006.lean#L1033) · [第 28 条 · 阶段义务](条文补录501.lean#L899) · [第 29 条 · 义务](行为规范006.lean#L1037) · [第 30 条 · 普遍禁止](条文补录701.lean#L1756) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L274) · [第 33 条 · 分句条件义务](条文补录602.lean#L287) · [第 35 条 · 期限余量](数值规则.lean#L1345) · [第 36 条 · 罚款上限](条文补录101.lean#L1806) · [第 37 条 · 日数余量](条文补录003.lean#L366) · [第 41 条 · 罚款上限](条文补录101.lean#L1817) · [第 43 条 · 罚款上限](条文补录101.lean#L1828) |
| [山西省社会信用条例](原文/山西省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L405) · [第 5 条 · 义务](行为规范006.lean#L1044) · [第 6 条 · 分项义务](条文补录302.lean#L421) · [第 9 条 · 条件义务](条文补录402.lean#L613) · [第 17 条 · 义务](行为规范006.lean#L1048) · [第 21 条 · 义务](行为规范006.lean#L1052) · [第 28 条 · 列举情形之一](条文补录302.lean#L443) · [第 33 条 · 义务](行为规范006.lean#L1056) · [第 35 条 · 义务](行为规范006.lean#L1060) · [第 39 条 · 条件义务](条文补录402.lean#L626) · [第 40 条 · 条件义务](条文补录402.lean#L639) · [第 42 条 · 期限余量](数值规则.lean#L1358) · [第 43 条 · 条件下的两项义务](条文补录602.lean#L300) · [第 44 条 · 禁止行为](条文补录003.lean#L379) · [第 46 条 · 义务](行为规范006.lean#L1064) · [第 47 条 · 义务](行为规范006.lean#L1068) · [第 49 条 · 施行日](条文补录003.lean#L397) |
| [山西省社区居家养老服务条例](原文/山西省社区居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1) | 37 | [第 4 条 · 义务](行为规范006.lean#L1075) · [第 5 条 · 直接负责事项](条文补录801.lean#L1316) · [第 8 条 · 义务](行为规范006.lean#L1079) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L1769) · [第 12 条 · 县级以上职责](条文补录701.lean#L1782) · [第 13 条 · 条件义务](条文补录402.lean#L652) · [第 15 条 · 县级以上职责](条文补录701.lean#L1795) · [第 16 条 · 义务](行为规范006.lean#L1083) · [第 17 条 · 义务](行为规范006.lean#L1087) · [第 20 条 · 县级以上职责](条文补录701.lean#L1808) · [第 23 条 · 义务](行为规范006.lean#L1091) · [第 26 条 · 县级以上职责](条文补录701.lean#L1821) · [第 28 条 · 义务](行为规范006.lean#L1095) · [第 29 条 · 义务](行为规范006.lean#L1099) · [第 30 条 · 义务](行为规范006.lean#L1103) · [第 31 条 · 法律行政法规转致](条文补录1002.lean#L104) · [第 32 条 · 倍数罚款](条文补录101.lean#L1839) · [第 33 条 · 倍数罚款](条文补录101.lean#L1853) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L130) · [第 37 条 · 施行日](条文补录003.lean#L410) |
| [山西省禁止公共场所随地吐痰的规定](原文/山西省禁止公共场所随地吐痰的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4) | 18 | [第 2 条 · 地域和事项](条文补录302.lean#L466) · [第 5 条 · 义务](行为规范006.lean#L1110) · [第 6 条 · 义务](行为规范006.lean#L1114) · [第 10 条 · 义务](行为规范006.lean#L1118) · [第 12 条 · 主体许可行为](条文补录901.lean#L1156) · [第 13 条 · 县级以上职责](条文补录702.lean#L14) · [第 14 条 · 义务](行为规范006.lean#L1122) · [第 15 条 · 罚款区间](数值规则.lean#L1371) · [第 17 条 · 义务](行为规范006.lean#L1126) · [第 18 条 · 施行日](条文补录003.lean#L423) |
| [山西省禁毒条例](原文/山西省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e) | 48 | [第 6 条 · 并列义务](条文补录402.lean#L665) · [第 7 条 · 义务](行为规范007.lean#L12) · [第 9 条 · 义务](行为规范007.lean#L16) · [第 10 条 · 义务](行为规范007.lean#L20) · [第 12 条 · 义务](行为规范007.lean#L24) · [第 15 条 · 义务](行为规范007.lean#L28) · [第 20 条 · 期限余量](数值规则.lean#L1388) · [第 21 条 · 禁止](行为规范007.lean#L32) · [第 25 条 · 条件义务](条文补录402.lean#L678) · [第 29 条 · 禁止](行为规范007.lean#L36) · [第 32 条 · 义务](行为规范007.lean#L40) · [第 34 条 · 分句条件义务](条文补录602.lean#L313) · [第 35 条 · 分句条件义务](条文补录602.lean#L326) · [第 38 条 · 义务](行为规范007.lean#L44) · [第 40 条 · 义务](行为规范007.lean#L48) · [第 42 条 · 义务](行为规范007.lean#L52) · [第 44 条 · 义务](行为规范007.lean#L56) · [第 45 条 · 法律行政法规转致](条文补录1002.lean#L143) · [第 46 条 · 罚款区间](条文补录003.lean#L436) · [第 47 条 · 刑事责任分支](条文补录1002.lean#L156) · [第 48 条 · 施行日](条文补录003.lean#L451) |
| [山西省禁牧轮牧休牧条例](原文/山西省禁牧轮牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863) | 25 | [第 4 条 · 义务](行为规范007.lean#L63) · [第 5 条 · 直接负责事项](条文补录801.lean#L1331) · [第 9 条 · 义务](行为规范007.lean#L67) · [第 12 条 · 义务](行为规范007.lean#L71) · [第 13 条 · 义务](行为规范007.lean#L75) · [第 14 条 · 义务](行为规范007.lean#L79) · [第 16 条 · 义务](行为规范007.lean#L83) · [第 17 条 · 义务](行为规范007.lean#L87) · [第 18 条 · 义务](行为规范007.lean#L91) · [第 22 条 · 罚款区间](数值规则.lean#L1402) · [第 23 条 · 刑事责任分支](条文补录1002.lean#L169) · [第 25 条 · 施行日](条文补录003.lean#L464) |
| [山西省私营企业工会条例](原文/山西省私营企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656) | 33 | [第 2 条 · 地域和事项](条文补录302.lean#L482) · [第 5 条 · 义务](行为规范001.lean#L1022) · [第 7 条 · 义务](行为规范001.lean#L1026) · [第 16 条 · 义务](行为规范001.lean#L1030) · [第 20 条 · 条件义务](条文补录402.lean#L691) · [第 27 条 · 义务](行为规范001.lean#L1034) · [第 28 条 · 条件义务](条文补录402.lean#L704) · [第 30 条 · 司法机关追究分支](条文补录1002.lean#L182) |
| [山西省科学技术进步条例](原文/山西省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c) | 65 | [第 2 条 · 地域和事项](条文补录302.lean#L498) · [第 4 条 · 义务](行为规范007.lean#L98) · [第 6 条 · 义务](行为规范007.lean#L102) · [第 7 条 · 义务](行为规范007.lean#L106) · [第 9 条 · 义务](行为规范007.lean#L110) · [第 10 条 · 义务](行为规范007.lean#L114) · [第 11 条 · 义务](行为规范007.lean#L118) · [第 14 条 · 义务](行为规范007.lean#L122) · [第 15 条 · 义务](行为规范007.lean#L126) · [第 19 条 · 主体许可行为](条文补录901.lean#L1169) · [第 20 条 · 义务](行为规范007.lean#L130) · [第 22 条 · 义务](行为规范007.lean#L134) · [第 23 条 · 义务](行为规范007.lean#L138) · [第 24 条 · 义务](行为规范007.lean#L142) · [第 25 条 · 义务](行为规范007.lean#L146) · [第 26 条 · 义务](行为规范007.lean#L150) · [第 28 条 · 义务](行为规范007.lean#L154) · [第 29 条 · 义务](行为规范007.lean#L158) · [第 30 条 · 义务](行为规范007.lean#L162) · [第 31 条 · 义务](行为规范007.lean#L166) · [第 34 条 · 义务](行为规范007.lean#L170) · [第 35 条 · 义务](行为规范007.lean#L174) · [第 36 条 · 义务](行为规范007.lean#L178) · [第 37 条 · 义务](行为规范007.lean#L182) · [第 39 条 · 义务](行为规范007.lean#L186) · [第 41 条 · 义务](行为规范007.lean#L190) · [第 42 条 · 义务](行为规范007.lean#L194) · [第 43 条 · 义务](行为规范007.lean#L198) · [第 44 条 · 义务](行为规范007.lean#L202) · [第 45 条 · 义务](行为规范007.lean#L206) · [第 46 条 · 义务](行为规范007.lean#L210) · [第 47 条 · 义务](行为规范007.lean#L214) · [第 48 条 · 义务](行为规范007.lean#L218) · [第 49 条 · 义务](行为规范007.lean#L222) · [第 50 条 · 义务](行为规范007.lean#L226) · [第 51 条 · 义务](行为规范007.lean#L230) · [第 52 条 · 义务](行为规范007.lean#L234) · [第 53 条 · 义务](行为规范007.lean#L238) · [第 54 条 · 县级以上职责](条文补录702.lean#L27) · [第 56 条 · 义务](行为规范007.lean#L242) · [第 57 条 · 义务](行为规范007.lean#L246) · [第 58 条 · 义务](行为规范007.lean#L250) · [第 60 条 · 县级以上职责](条文补录702.lean#L40) · [第 61 条 · 义务](行为规范007.lean#L254) · [第 62 条 · 义务](行为规范007.lean#L258) · [第 63 条 · 义务](行为规范007.lean#L262) · [第 64 条 · 义务](行为规范007.lean#L266) · [第 65 条 · 施行日](条文补录003.lean#L477) |
| [山西省科技创新促进条例](原文/山西省科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0) | 37 | [第 4 条 · 义务](行为规范001.lean#L1041) · [第 5 条 · 直接负责事项](条文补录801.lean#L1346) · [第 6 条 · 义务](行为规范001.lean#L1045) · [第 7 条 · 义务](行为规范001.lean#L1049) · [第 9 条 · 分句条件义务](条文补录602.lean#L339) · [第 11 条 · 主体许可行为](条文补录901.lean#L1182) · [第 13 条 · 义务](行为规范001.lean#L1053) · [第 27 条 · 比例下限](条文补录101.lean#L1867) · [第 29 条 · 义务](行为规范001.lean#L1057) · [第 30 条 · 义务](行为规范001.lean#L1061) · [第 31 条 · 义务](行为规范001.lean#L1065) · [第 33 条 · 义务](行为规范001.lean#L1069) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L195) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L208) |
| [山西省突发事件应对条例](原文/山西省突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab) | 48 | [第 2 条 · 地域和事项](条文补录302.lean#L514) · [第 6 条 · 义务](行为规范002.lean#L12) · [第 7 条 · 乡镇和街道职责](条文补录702.lean#L53) · [第 9 条 · 义务](行为规范002.lean#L16) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 11 条 · 义务](行为规范002.lean#L24) · [第 15 条 · 义务](行为规范002.lean#L28) · [第 18 条 · 义务](行为规范002.lean#L32) · [第 21 条 · 义务](行为规范002.lean#L36) · [第 22 条 · 义务](行为规范002.lean#L40) · [第 23 条 · 义务](行为规范002.lean#L44) · [第 26 条 · 义务](行为规范002.lean#L48) · [第 28 条 · 义务](行为规范002.lean#L52) · [第 29 条 · 县级以上职责](条文补录702.lean#L66) · [第 30 条 · 条件义务](条文补录402.lean#L717) · [第 32 条 · 义务](行为规范002.lean#L56) · [第 33 条 · 义务](行为规范002.lean#L60) · [第 34 条 · 条件义务](条文补录402.lean#L730) · [第 37 条 · 义务](行为规范002.lean#L64) · [第 38 条 · 数量下限](条文补录101.lean#L1884) · [第 39 条 · 普遍禁止](条文补录702.lean#L79) · [第 40 条 · 义务](行为规范002.lean#L68) · [第 41 条 · 义务](行为规范002.lean#L72) · [第 44 条 · 义务](行为规范002.lean#L76) · [第 45 条 · 义务](行为规范002.lean#L80) |
| [山西省粮食安全保障条例](原文/山西省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L530) · [第 5 条 · 直接负责事项](条文补录801.lean#L1361) · [第 8 条 · 义务](行为规范007.lean#L273) · [第 9 条 · 义务](行为规范007.lean#L277) · [第 10 条 · 义务](行为规范007.lean#L281) · [第 11 条 · 义务](行为规范007.lean#L285) · [第 12 条 · 义务](行为规范007.lean#L289) · [第 14 条 · 义务](行为规范007.lean#L293) · [第 15 条 · 义务](行为规范007.lean#L297) · [第 17 条 · 义务](行为规范007.lean#L301) · [第 19 条 · 义务](行为规范007.lean#L305) · [第 20 条 · 分项义务](条文补录302.lean#L546) · [第 21 条 · 义务](行为规范007.lean#L309) · [第 22 条 · 义务](行为规范007.lean#L313) · [第 23 条 · 义务](行为规范007.lean#L317) · [第 24 条 · 列举情形之一](条文补录302.lean#L568) · [第 25 条 · 义务](行为规范007.lean#L321) · [第 26 条 · 义务](行为规范007.lean#L325) · [第 27 条 · 义务](行为规范007.lean#L329) · [第 28 条 · 义务](行为规范007.lean#L333) · [第 29 条 · 义务](行为规范007.lean#L337) · [第 30 条 · 义务](行为规范007.lean#L341) · [第 32 条 · 普遍禁止](条文补录702.lean#L92) · [第 34 条 · 义务](行为规范007.lean#L345) · [第 35 条 · 义务](行为规范007.lean#L349) · [第 36 条 · 义务](行为规范007.lean#L353) · [第 38 条 · 条件义务](条文补录402.lean#L743) · [第 40 条 · 义务](行为规范007.lean#L357) · [第 41 条 · 义务](行为规范007.lean#L361) · [第 43 条 · 义务](行为规范007.lean#L365) · [第 44 条 · 县级以上职责](条文补录702.lean#L105) · [第 45 条 · 阶段义务](条文补录501.lean#L912) · [第 47 条 · 法律行政法规转致](条文补录1002.lean#L221) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L234) · [第 50 条 · 施行日](条文补录003.lean#L490) |
| [山西省红十字会条例](原文/山西省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L588) · [第 4 条 · 义务](行为规范007.lean#L372) · [第 19 条 · 义务](行为规范007.lean#L376) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L925) · [第 24 条 · 条件义务](条文补录402.lean#L756) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L352) · [第 31 条 · 义务](行为规范007.lean#L380) · [第 32 条 · 义务](行为规范007.lean#L384) · [第 35 条 · 义务](行为规范007.lean#L388) · [第 38 条 · 义务](行为规范007.lean#L392) · [第 39 条 · 义务](行为规范007.lean#L396) · [第 40 条 · 义务](行为规范007.lean#L400) · [第 42 条 · 义务](行为规范007.lean#L404) · [第 45 条 · 法律行政法规转致](条文补录1002.lean#L247) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L260) · [第 49 条 · 施行日](条文补录003.lean#L503) |
| [山西省红色文化遗址保护利用条例](原文/山西省红色文化遗址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c) | 38 | [第 2 条 · 地域和事项](条文补录302.lean#L604) · [第 5 条 · 义务](行为规范007.lean#L411) · [第 6 条 · 义务](行为规范007.lean#L415) · [第 7 条 · 职责分工事项](条文补录801.lean#L1376) · [第 8 条 · 义务](行为规范007.lean#L419) · [第 9 条 · 县级以上职责](条文补录702.lean#L118) · [第 17 条 · 禁止行为](条文补录003.lean#L516) · [第 21 条 · 分项义务](条文补录302.lean#L620) · [第 24 条 · 义务](行为规范007.lean#L423) · [第 26 条 · 义务](行为规范007.lean#L427) · [第 30 条 · 义务](行为规范007.lean#L431) · [第 32 条 · 法律行政法规转致](条文补录1002.lean#L273) · [第 33 条 · 罚款区间](数值规则.lean#L1415) · [第 34 条 · 罚款区间](条文补录003.lean#L536) · [第 35 条 · 罚款区间](条文补录003.lean#L549) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L286) · [第 37 条 · 刑事责任分支](条文补录1002.lean#L299) · [第 38 条 · 施行日](条文补录003.lean#L562) |
| [山西省经济林发展条例](原文/山西省经济林发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274) | 34 | [第 2 条 · 地域和事项](条文补录302.lean#L642) · [第 4 条 · 义务](行为规范007.lean#L438) · [第 5 条 · 职责分工事项](条文补录801.lean#L1391) · [第 8 条 · 义务](行为规范007.lean#L442) · [第 9 条 · 义务](行为规范007.lean#L446) · [第 10 条 · 义务](行为规范007.lean#L450) · [第 11 条 · 义务](行为规范007.lean#L454) · [第 12 条 · 义务](行为规范007.lean#L458) · [第 13 条 · 义务](行为规范007.lean#L462) · [第 14 条 · 义务](行为规范007.lean#L466) · [第 15 条 · 义务](行为规范007.lean#L470) · [第 16 条 · 义务](行为规范007.lean#L474) · [第 18 条 · 主体许可行为](条文补录901.lean#L1195) · [第 23 条 · 义务](行为规范007.lean#L478) · [第 24 条 · 义务](行为规范007.lean#L482) · [第 25 条 · 义务](行为规范007.lean#L486) · [第 27 条 · 义务](行为规范007.lean#L490) · [第 28 条 · 义务](行为规范007.lean#L494) · [第 29 条 · 义务](行为规范007.lean#L498) · [第 31 条 · 义务](行为规范007.lean#L502) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L312) · [第 34 条 · 施行日](条文补录003.lean#L575) |
| [山西省统计条例](原文/山西省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d) | 35 | [第 2 条 · 地域和事项](条文补录302.lean#L659) · [第 3 条 · 义务](行为规范007.lean#L509) · [第 5 条 · 义务](行为规范007.lean#L513) · [第 6 条 · 义务](行为规范007.lean#L517) · [第 10 条 · 禁止](行为规范007.lean#L521) · [第 11 条 · 义务](行为规范007.lean#L525) · [第 12 条 · 义务](行为规范007.lean#L529) · [第 13 条 · 义务](行为规范007.lean#L533) · [第 14 条 · 期限余量](数值规则.lean#L1428) · [第 15 条 · 义务](行为规范007.lean#L537) · [第 16 条 · 并列义务](条文补录402.lean#L769) · [第 17 条 · 义务](行为规范007.lean#L541) · [第 18 条 · 义务](行为规范007.lean#L545) · [第 19 条 · 县级以上职责](条文补录702.lean#L131) · [第 20 条 · 义务](行为规范007.lean#L549) · [第 21 条 · 县级以上职责](条文补录702.lean#L144) · [第 23 条 · 主体许可行为](条文补录901.lean#L1208) · [第 25 条 · 直接负责事项](条文补录801.lean#L1406) · [第 28 条 · 县级以上职责](条文补录702.lean#L157) · [第 29 条 · 分句条件义务](条文补录602.lean#L365) · [第 30 条 · 分句条件义务](条文补录602.lean#L378) · [第 33 条 · 罚款区间](条文补录003.lean#L588) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L325) |
| [山西省绿色建筑发展条例](原文/山西省绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4) | 48 | [第 2 条 · 地域和事项](条文补录302.lean#L675) · [第 3 条 · 义务](行为规范007.lean#L556) · [第 4 条 · 直接负责事项](条文补录801.lean#L1421) · [第 8 条 · 义务](行为规范007.lean#L560) · [第 10 条 · 阶段义务](条文补录501.lean#L938) · [第 11 条 · 县级以上职责](条文补录702.lean#L170) · [第 15 条 · 义务](行为规范007.lean#L564) · [第 16 条 · 分句条件义务](条文补录602.lean#L391) · [第 17 条 · 义务](行为规范007.lean#L568) · [第 19 条 · 条件许可行为](条文补录901.lean#L1221) · [第 21 条 · 义务](行为规范007.lean#L572) · [第 25 条 · 义务](行为规范007.lean#L576) · [第 26 条 · 分项义务](条文补录302.lean#L692) · [第 27 条 · 条件义务](条文补录402.lean#L782) · [第 28 条 · 义务](行为规范007.lean#L580) · [第 37 条 · 义务](行为规范007.lean#L584) · [第 38 条 · 义务](行为规范007.lean#L588) · [第 39 条 · 法律行政法规转致](条文补录1002.lean#L338) · [第 40 条 · 罚款区间](数值规则.lean#L1442) · [第 42 条 · 罚款区间](条文补录003.lean#L601) · [第 44 条 · 罚款区间](条文补录003.lean#L614) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L351) · [第 48 条 · 施行日](条文补录003.lean#L627) |
| [山西省节约用水条例](原文/山西省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4) | 45 | [第 2 条 · 地域和事项](条文补录302.lean#L713) · [第 4 条 · 义务](行为规范007.lean#L595) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L183) · [第 6 条 · 义务](行为规范007.lean#L599) · [第 7 条 · 义务](行为规范007.lean#L603) · [第 10 条 · 义务](行为规范007.lean#L607) · [第 11 条 · 义务](行为规范007.lean#L611) · [第 13 条 · 条件禁止](条文补录402.lean#L795) · [第 14 条 · 任一情形](条文补录003.lean#L640) · [第 15 条 · 条件许可行为](条文补录901.lean#L1234) · [第 19 条 · 义务](行为规范007.lean#L615) · [第 20 条 · 义务](行为规范007.lean#L619) · [第 21 条 · 义务](行为规范007.lean#L623) · [第 22 条 · 义务](行为规范007.lean#L627) · [第 23 条 · 义务](行为规范007.lean#L631) · [第 26 条 · 义务](行为规范007.lean#L635) · [第 31 条 · 义务](行为规范007.lean#L639) · [第 32 条 · 义务](行为规范007.lean#L643) · [第 35 条 · 义务](行为规范007.lean#L647) · [第 36 条 · 义务](行为规范007.lean#L651) · [第 39 条 · 义务](行为规范007.lean#L655) · [第 40 条 · 义务](行为规范007.lean#L659) · [第 41 条 · 法律行政法规转致](条文补录1002.lean#L364) · [第 42 条 · 罚款区间](条文补录003.lean#L660) · [第 43 条 · 罚款区间](数值规则.lean#L1455) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L377) · [第 45 条 · 施行日](条文补录003.lean#L675) |
| [山西省节约能源条例](原文/山西省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352) | 42 | [第 2 条 · 地域和事项](条文补录302.lean#L730) · [第 4 条 · 义务](行为规范007.lean#L666) · [第 9 条 · 义务](行为规范007.lean#L670) · [第 11 条 · 义务](行为规范007.lean#L674) · [第 15 条 · 义务](行为规范007.lean#L678) · [第 16 条 · 义务](行为规范007.lean#L682) · [第 18 条 · 义务](行为规范007.lean#L686) · [第 19 条 · 分句条件禁止](条文补录602.lean#L404) · [第 20 条 · 分句条件义务](条文补录602.lean#L417) · [第 21 条 · 义务](行为规范007.lean#L690) · [第 22 条 · 义务](行为规范007.lean#L694) · [第 24 条 · 义务](行为规范007.lean#L698) · [第 25 条 · 义务](行为规范007.lean#L702) · [第 26 条 · 义务](行为规范007.lean#L706) · [第 27 条 · 义务](行为规范007.lean#L710) · [第 28 条 · 义务](行为规范007.lean#L714) · [第 34 条 · 义务](行为规范007.lean#L718) · [第 35 条 · 义务](行为规范007.lean#L722) · [第 38 条 · 法律行政法规转致](条文补录1002.lean#L390) · [第 39 条 · 罚款区间](数值规则.lean#L1468) · [第 40 条 · 罚款区间](条文补录003.lean#L688) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L403) · [第 42 条 · 施行日](条文补录003.lean#L701) |
| [山西省行政执法条例](原文/山西省行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39) | 39 | [第 5 条 · 义务](行为规范007.lean#L729) · [第 6 条 · 义务](行为规范007.lean#L733) · [第 10 条 · 任一情形](条文补录003.lean#L714) · [第 13 条 · 期限余量](数值规则.lean#L1481) · [第 14 条 · 分句条件义务](条文补录602.lean#L430) · [第 15 条 · 条件义务](条文补录402.lean#L808) · [第 17 条 · 条件义务](条文补录402.lean#L821) · [第 18 条 · 义务](行为规范007.lean#L737) · [第 19 条 · 县级以上职责](条文补录702.lean#L196) · [第 20 条 · 阶段义务](条文补录501.lean#L951) · [第 21 条 · 义务](行为规范007.lean#L741) · [第 22 条 · 义务](行为规范007.lean#L745) · [第 23 条 · 义务](行为规范007.lean#L749) · [第 26 条 · 数量下限](条文补录101.lean#L1897) · [第 28 条 · 日数余量](条文补录003.lean#L730) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L443) · [第 31 条 · 义务](行为规范007.lean#L753) · [第 32 条 · 义务](行为规范007.lean#L757) · [第 34 条 · 数量下限](条文补录101.lean#L1910) · [第 35 条 · 工作日数余量](条文补录003.lean#L752) · [第 39 条 · 施行日](条文补录003.lean#L767) |
| [山西省见义勇为人员保护和奖励条例](原文/山西省见义勇为人员保护和奖励条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b) | 33 | [第 10 条 · 期限余量](数值规则.lean#L1500) · [第 11 条 · 义务](行为规范007.lean#L764) · [第 12 条 · 条件义务](条文补录402.lean#L834) · [第 26 条 · 并列义务](条文补录402.lean#L847) |
| [山西省警务辅助人员条例](原文/山西省警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e) | 33 | [第 5 条 · 义务](行为规范007.lean#L771) · [第 6 条 · 直接负责事项](条文补录801.lean#L1436) · [第 9 条 · 年满周岁](条文补录101.lean#L1931) · [第 10 条 · 任一情形](条文补录003.lean#L780) · [第 14 条 · 义务](行为规范007.lean#L775) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L456) · [第 17 条 · 分项义务](条文补录302.lean#L746) · [第 19 条 · 义务](行为规范007.lean#L779) · [第 20 条 · 义务](行为规范007.lean#L783) · [第 21 条 · 条件义务](条文补录402.lean#L860) · [第 22 条 · 条件义务](条文补录402.lean#L873) · [第 23 条 · 义务](行为规范007.lean#L787) · [第 24 条 · 义务](行为规范007.lean#L791) · [第 25 条 · 义务](行为规范007.lean#L795) · [第 29 条 · 列举情形之一](条文补录302.lean#L766) · [第 30 条 · 法律行政法规转致](条文补录1002.lean#L416) · [第 31 条 · 刑事责任分支](条文补录1002.lean#L429) |
| [山西省计算机信息系统安全保护条例](原文/山西省计算机信息系统安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de) | 28 | [第 3 条 · 义务](行为规范007.lean#L802) · [第 4 条 · 分项义务](条文补录302.lean#L789) · [第 6 条 · 义务](行为规范007.lean#L806) · [第 9 条 · 分句条件禁止](条文补录602.lean#L469) · [第 11 条 · 阶段义务](条文补录501.lean#L964) · [第 12 条 · 义务](行为规范007.lean#L810) · [第 13 条 · 期限余量](数值规则.lean#L1513) · [第 16 条 · 阶段义务](条文补录501.lean#L977) · [第 17 条 · 工作日数余量](条文补录003.lean#L799) · [第 18 条 · 分句条件义务](条文补录602.lean#L482) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L495) · [第 20 条 · 义务](行为规范007.lean#L814) · [第 24 条 · 法律行政法规转致](条文补录1002.lean#L442) · [第 25 条 · 罚款区间](条文补录003.lean#L814) |
| [山西省计量监督管理条例](原文/山西省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11) | 36 | [第 5 条 · 义务](行为规范007.lean#L821) · [第 9 条 · 期限余量](数值规则.lean#L1526) · [第 10 条 · 义务与禁止](条文补录602.lean#L508) · [第 11 条 · 普遍禁止](条文补录702.lean#L209) · [第 25 条 · 义务](行为规范007.lean#L825) · [第 31 条 · 日数余量](条文补录003.lean#L827) |
| [山西省通信设施建设与保护条例](原文/山西省通信设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d) | 45 | [第 2 条 · 地域和事项](条文补录302.lean#L814) · [第 4 条 · 义务](行为规范007.lean#L832) · [第 5 条 · 直接负责事项](条文补录801.lean#L1451) · [第 6 条 · 义务](行为规范007.lean#L836) · [第 7 条 · 普遍禁止](条文补录702.lean#L222) · [第 8 条 · 义务](行为规范007.lean#L840) · [第 12 条 · 义务](行为规范007.lean#L844) · [第 14 条 · 分句条件义务](条文补录602.lean#L521) · [第 17 条 · 日数余量](条文补录003.lean#L840) · [第 19 条 · 条件义务](条文补录402.lean#L886) · [第 21 条 · 义务](行为规范007.lean#L848) · [第 22 条 · 条件义务](条文补录402.lean#L899) · [第 30 条 · 禁止行为](条文补录003.lean#L854) · [第 32 条 · 禁止行为](条文补录003.lean#L872) · [第 33 条 · 条件义务](条文补录402.lean#L912) · [第 34 条 · 分句条件义务](条文补录602.lean#L534) · [第 35 条 · 两项禁止](条文补录602.lean#L547) · [第 38 条 · 法律行政法规转致](条文补录1002.lean#L455) · [第 39 条 · 罚款区间](条文补录003.lean#L892) · [第 40 条 · 任一情形](条文补录003.lean#L905) · [第 41 条 · 罚款区间](数值规则.lean#L1539) · [第 42 条 · 罚款区间](条文补录003.lean#L920) · [第 43 条 · 罚款区间](条文补录003.lean#L933) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L468) · [第 45 条 · 施行日](条文补录003.lean#L946) |
| [山西省道路运输条例](原文/山西省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8) | 52 | [第 2 条 · 地域和事项](条文补录302.lean#L831) · [第 3 条 · 条件义务](条文补录402.lean#L925) · [第 4 条 · 义务](行为规范007.lean#L855) · [第 5 条 · 义务](行为规范007.lean#L859) · [第 8 条 · 义务](行为规范007.lean#L863) · [第 9 条 · 义务](行为规范007.lean#L867) · [第 10 条 · 义务](行为规范007.lean#L871) · [第 11 条 · 条件下的义务与禁止](条文补录602.lean#L560) · [第 13 条 · 并列义务](条文补录402.lean#L938) · [第 14 条 · 阶段义务](条文补录501.lean#L990) · [第 15 条 · 义务](行为规范007.lean#L875) · [第 16 条 · 分句条件义务](条文补录602.lean#L573) · [第 17 条 · 义务](行为规范007.lean#L879) · [第 18 条 · 条件义务](条文补录402.lean#L951) · [第 19 条 · 义务](行为规范007.lean#L883) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L586) · [第 21 条 · 分项义务](条文补录302.lean#L848) · [第 22 条 · 分项义务](条文补录302.lean#L868) · [第 23 条 · 义务](行为规范007.lean#L887) · [第 24 条 · 禁止行为](条文补录003.lean#L959) · [第 25 条 · 义务](行为规范007.lean#L891) · [第 26 条 · 条件义务](条文补录402.lean#L964) · [第 27 条 · 义务](行为规范007.lean#L895) · [第 30 条 · 分项义务](条文补录302.lean#L888) · [第 31 条 · 义务](行为规范007.lean#L899) · [第 32 条 · 义务](行为规范007.lean#L903) · [第 33 条 · 义务](行为规范007.lean#L907) · [第 38 条 · 义务](行为规范007.lean#L911) · [第 39 条 · 义务](行为规范007.lean#L915) · [第 41 条 · 义务](行为规范007.lean#L919) · [第 42 条 · 禁止行为](条文补录003.lean#L979) · [第 43 条 · 分句条件禁止](条文补录602.lean#L599) · [第 47 条 · 日数余量](条文补录003.lean#L998) · [第 48 条 · 法律行政法规转致](条文补录1002.lean#L481) · [第 49 条 · 罚款区间](数值规则.lean#L1552) · [第 51 条 · 刑事责任分支](条文补录1002.lean#L494) · [第 52 条 · 施行日](条文补录003.lean#L1011) |
| [山西省邮政条例](原文/山西省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a) | 44 | [第 2 条 · 地域和事项](条文补录302.lean#L910) · [第 3 条 · 义务](行为规范007.lean#L926) · [第 4 条 · 直接负责事项](条文补录801.lean#L1466) · [第 5 条 · 义务](行为规范007.lean#L930) · [第 7 条 · 义务](行为规范007.lean#L934) · [第 8 条 · 义务](行为规范007.lean#L938) · [第 11 条 · 阶段义务](条文补录501.lean#L1003) · [第 14 条 · 两项禁止](条文补录602.lean#L612) · [第 15 条 · 提前量](条文补录101.lean#L1948) · [第 16 条 · 期限余量](数值规则.lean#L1565) · [第 18 条 · 阶段义务](条文补录501.lean#L1016) · [第 22 条 · 义务](行为规范007.lean#L942) · [第 24 条 · 义务](行为规范007.lean#L946) · [第 25 条 · 工作日数余量](条文补录003.lean#L1024) · [第 27 条 · 两项禁止](条文补录602.lean#L625) · [第 28 条 · 工作日数余量](条文补录003.lean#L1038) · [第 29 条 · 工作日数余量](条文补录003.lean#L1051) · [第 32 条 · 义务](行为规范007.lean#L950) · [第 37 条 · 罚款区间](条文补录003.lean#L1065) · [第 39 条 · 罚款区间](条文补录003.lean#L1078) · [第 40 条 · 罚款区间](条文补录003.lean#L1095) · [第 41 条 · 罚款区间](条文补录003.lean#L1108) · [第 42 条 · 罚款区间](条文补录003.lean#L1121) |
| [山西省防震减灾条例](原文/山西省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587) | 53 | [第 4 条 · 直接负责事项](条文补录801.lean#L1481) · [第 11 条 · 分项义务](条文补录302.lean#L926) · [第 17 条 · 普遍禁止](条文补录702.lean#L235) · [第 18 条 · 两项禁止](条文补录602.lean#L638) · [第 40 条 · 普遍禁止](条文补录702.lean#L248) · [第 44 条 · 任一情形](条文补录003.lean#L1134) · [第 46 条 · 罚款区间](条文补录003.lean#L1154) · [第 47 条 · 罚款区间](数值规则.lean#L1580) · [第 48 条 · 任一情形](条文补录003.lean#L1167) · [第 49 条 · 任一情形](条文补录003.lean#L1182) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L507) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L520) |
| [山西省非物质文化遗产条例](原文/山西省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771) | 36 | [第 2 条 · 地域和事项](条文补录302.lean#L945) · [第 4 条 · 义务](行为规范007.lean#L957) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L261) · [第 7 条 · 义务](行为规范007.lean#L961) · [第 9 条 · 主体许可行为](条文补录901.lean#L1247) · [第 11 条 · 义务](行为规范007.lean#L965) · [第 12 条 · 义务](行为规范007.lean#L969) · [第 13 条 · 条件许可行为](条文补录901.lean#L1260) · [第 14 条 · 义务](行为规范007.lean#L973) · [第 17 条 · 义务](行为规范007.lean#L977) · [第 19 条 · 义务](行为规范007.lean#L981) · [第 21 条 · 义务](行为规范007.lean#L985) · [第 22 条 · 义务](行为规范007.lean#L989) · [第 23 条 · 义务](行为规范007.lean#L993) · [第 28 条 · 义务](行为规范007.lean#L997) · [第 30 条 · 义务](行为规范007.lean#L1001) · [第 31 条 · 义务](行为规范007.lean#L1005) · [第 32 条 · 义务](行为规范007.lean#L1009) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L533) · [第 36 条 · 施行日](条文补录003.lean#L1198) |
| [山西省预算审查监督条例](原文/山西省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab) | 50 | [第 4 条 · 义务](行为规范007.lean#L1016) · [第 5 条 · 义务](行为规范007.lean#L1020) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L651) · [第 10 条 · 义务](行为规范007.lean#L1024) · [第 11 条 · 义务](行为规范007.lean#L1028) · [第 13 条 · 义务](行为规范007.lean#L1032) · [第 15 条 · 条件许可行为](条文补录901.lean#L1273) · [第 16 条 · 期限余量](数值规则.lean#L1593) · [第 18 条 · 义务](行为规范007.lean#L1036) · [第 20 条 · 阶段义务](条文补录501.lean#L1029) · [第 23 条 · 县级以上职责](条文补录702.lean#L274) · [第 26 条 · 义务](行为规范007.lean#L1040) · [第 32 条 · 义务](行为规范007.lean#L1044) · [第 35 条 · 义务](行为规范007.lean#L1048) · [第 37 条 · 分项义务](条文补录302.lean#L969) · [第 38 条 · 县级以上职责](条文补录702.lean#L287) · [第 39 条 · 义务](行为规范007.lean#L1052) · [第 40 条 · 义务](行为规范007.lean#L1056) · [第 42 条 · 阶段义务](条文补录501.lean#L1042) · [第 44 条 · 义务](行为规范007.lean#L1060) · [第 45 条 · 分项义务](条文补录302.lean#L991) · [第 46 条 · 义务](行为规范007.lean#L1064) · [第 48 条 · 义务](行为规范007.lean#L1068) |
| [山西省预防和制止餐饮浪费规定](原文/山西省预防和制止餐饮浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1) | 26 | [第 2 条 · 地域和事项](条文补录302.lean#L1011) · [第 5 条 · 义务](行为规范007.lean#L1075) · [第 15 条 · 条件义务](条文补录402.lean#L977) · [第 18 条 · 义务](行为规范007.lean#L1079) · [第 21 条 · 县级以上职责](条文补录702.lean#L300) · [第 25 条 · 罚款区间](数值规则.lean#L1607) · [第 26 条 · 施行日](条文补录003.lean#L1211) |
| [山西省预防未成年人犯罪条例](原文/山西省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0) | 53 | [第 2 条 · 地域和事项](条文补录302.lean#L1027) · [第 5 条 · 分项义务](条文补录302.lean#L1043) · [第 12 条 · 义务](行为规范008.lean#L12) · [第 14 条 · 义务](行为规范008.lean#L16) · [第 17 条 · 条件义务](条文补录402.lean#L990) · [第 23 条 · 条件许可行为](条文补录901.lean#L1286) · [第 25 条 · 义务](行为规范008.lean#L20) · [第 26 条 · 义务](行为规范008.lean#L24) · [第 27 条 · 条件义务](条文补录402.lean#L1003) · [第 28 条 · 分句条件义务](条文补录602.lean#L664) · [第 32 条 · 义务](行为规范008.lean#L28) · [第 33 条 · 义务](行为规范008.lean#L32) · [第 34 条 · 义务](行为规范008.lean#L36) · [第 35 条 · 县级以上职责](条文补录702.lean#L313) · [第 38 条 · 年满周岁](条文补录101.lean#L1959) · [第 40 条 · 分句条件义务](条文补录602.lean#L677) · [第 42 条 · 义务](行为规范008.lean#L40) · [第 44 条 · 义务](行为规范008.lean#L44) · [第 46 条 · 分句条件义务](条文补录602.lean#L690) · [第 48 条 · 义务](行为规范008.lean#L48) · [第 49 条 · 乡镇和街道职责](条文补录702.lean#L326) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L546) · [第 53 条 · 施行日](条文补录003.lean#L1224) |
| [山西省预防职务犯罪工作条例](原文/山西省预防职务犯罪工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688) | 34 | [第 5 条 · 直接负责事项](条文补录801.lean#L1496) · [第 17 条 · 义务](行为规范008.lean#L55) · [第 18 条 · 阶段义务](条文补录501.lean#L1055) · [第 20 条 · 义务](行为规范008.lean#L59) · [第 21 条 · 义务](行为规范008.lean#L63) · [第 23 条 · 义务](行为规范008.lean#L67) · [第 24 条 · 义务](行为规范008.lean#L71) · [第 26 条 · 期限余量](数值规则.lean#L1620) · [第 28 条 · 并列义务](条文补录402.lean#L1016) · [第 29 条 · 义务](行为规范008.lean#L75) |
| [山西省风景名胜区条例](原文/山西省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07) | 51 | [第 2 条 · 地域和事项](条文补录302.lean#L1065) · [第 4 条 · 义务](行为规范008.lean#L82) · [第 6 条 · 义务](行为规范008.lean#L86) · [第 7 条 · 义务](行为规范008.lean#L90) · [第 13 条 · 阶段义务](条文补录501.lean#L1068) · [第 16 条 · 条件禁止](条文补录402.lean#L1029) · [第 22 条 · 义务](行为规范008.lean#L94) · [第 25 条 · 并列义务](条文补录402.lean#L1042) · [第 26 条 · 义务](行为规范008.lean#L98) · [第 33 条 · 期限余量](数值规则.lean#L1634) · [第 36 条 · 条件义务](条文补录402.lean#L1055) · [第 39 条 · 义务](行为规范008.lean#L102) · [第 43 条 · 两项禁止](条文补录602.lean#L703) · [第 45 条 · 罚款区间](条文补录003.lean#L1237) · [第 46 条 · 罚款区间](条文补录003.lean#L1254) |
| [山西省食品小作坊小经营店小摊点管理条例](原文/山西省食品小作坊小经营店小摊点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468) | 47 | [第 2 条 · 地域和事项](条文补录302.lean#L1081) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L339) · [第 7 条 · 直接负责事项](条文补录801.lean#L1511) · [第 8 条 · 义务](行为规范008.lean#L109) · [第 11 条 · 日数余量](条文补录003.lean#L1267) · [第 12 条 · 数量下限](条文补录101.lean#L1972) · [第 17 条 · 全部条件](条文补录003.lean#L1282) · [第 18 条 · 分项义务](条文补录302.lean#L1097) · [第 19 条 · 工作日数余量](条文补录003.lean#L1299) · [第 20 条 · 分项义务](条文补录302.lean#L1117) · [第 21 条 · 分句条件义务](条文补录602.lean#L716) · [第 24 条 · 日数余量](条文补录003.lean#L1313) · [第 26 条 · 分项义务](条文补录302.lean#L1135) · [第 27 条 · 全部条件](条文补录003.lean#L1326) · [第 28 条 · 期限余量](数值规则.lean#L1649) · [第 30 条 · 分项义务](条文补录302.lean#L1154) · [第 39 条 · 罚款区间](条文补录003.lean#L1341) · [第 40 条 · 罚款区间](条文补录003.lean#L1355) · [第 41 条 · 罚款区间](条文补录003.lean#L1369) · [第 42 条 · 罚款区间](条文补录003.lean#L1385) · [第 43 条 · 罚款区间](条文补录003.lean#L1398) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L559) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L572) |
| [山西省高速公路管理条例](原文/山西省高速公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311) | 61 | [第 2 条 · 地域和事项](条文补录302.lean#L1172) · [第 7 条 · 两项禁止](条文补录602.lean#L729) · [第 8 条 · 义务](行为规范008.lean#L116) · [第 9 条 · 分句条件义务](条文补录602.lean#L742) · [第 12 条 · 义务](行为规范008.lean#L120) · [第 13 条 · 条件义务](条文补录402.lean#L1068) · [第 17 条 · 义务](行为规范008.lean#L124) · [第 19 条 · 义务](行为规范008.lean#L128) · [第 20 条 · 义务](行为规范008.lean#L132) · [第 22 条 · 禁止行为](条文补录003.lean#L1411) · [第 24 条 · 条件权利行使](条文补录901.lean#L1299) · [第 25 条 · 义务](行为规范008.lean#L136) · [第 26 条 · 义务](行为规范008.lean#L140) · [第 27 条 · 义务](行为规范008.lean#L144) · [第 29 条 · 并列义务](条文补录402.lean#L1081) · [第 30 条 · 义务](行为规范008.lean#L148) · [第 32 条 · 普遍禁止](条文补录702.lean#L352) · [第 33 条 · 批准或同意等前提](条文补录501.lean#L1081) · [第 36 条 · 义务](行为规范008.lean#L152) · [第 38 条 · 条件义务](条文补录402.lean#L1094) · [第 39 条 · 分句条件义务](条文补录602.lean#L755) · [第 40 条 · 义务](行为规范008.lean#L156) · [第 42 条 · 义务](行为规范008.lean#L160) · [第 44 条 · 县级以上职责](条文补录702.lean#L365) · [第 45 条 · 义务](行为规范008.lean#L164) · [第 46 条 · 义务](行为规范008.lean#L168) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L768) · [第 50 条 · 分句条件义务](条文补录602.lean#L781) · [第 51 条 · 分句条件义务](条文补录602.lean#L794) · [第 54 条 · 义务](行为规范008.lean#L172) · [第 55 条 · 义务](行为规范008.lean#L176) · [第 56 条 · 法律行政法规转致](条文补录1002.lean#L585) · [第 57 条 · 倍数罚款](条文补录101.lean#L1989) · [第 58 条 · 罚款区间](数值规则.lean#L1662) · [第 60 条 · 刑事责任分支](条文补录1002.lean#L598) · [第 61 条 · 施行日](条文补录003.lean#L1429) |
| [山西省黄河流域生态保护和高质量发展条例](原文/山西省黄河流域生态保护和高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b) | 77 | [第 4 条 · 义务](行为规范008.lean#L183) · [第 7 条 · 义务](行为规范008.lean#L187) · [第 8 条 · 义务](行为规范008.lean#L191) · [第 10 条 · 义务](行为规范008.lean#L195) · [第 11 条 · 义务](行为规范008.lean#L199) · [第 14 条 · 条件禁止](条文补录402.lean#L1107) · [第 17 条 · 义务](行为规范008.lean#L203) · [第 18 条 · 义务](行为规范008.lean#L207) · [第 19 条 · 义务](行为规范008.lean#L211) · [第 20 条 · 义务](行为规范008.lean#L215) · [第 21 条 · 义务](行为规范008.lean#L219) · [第 22 条 · 义务](行为规范008.lean#L223) · [第 23 条 · 义务](行为规范008.lean#L227) · [第 24 条 · 义务](行为规范008.lean#L231) · [第 25 条 · 义务](行为规范008.lean#L235) · [第 26 条 · 义务](行为规范008.lean#L239) · [第 28 条 · 义务](行为规范008.lean#L243) · [第 29 条 · 义务](行为规范008.lean#L247) · [第 32 条 · 义务](行为规范008.lean#L251) · [第 34 条 · 义务](行为规范008.lean#L255) · [第 36 条 · 义务](行为规范008.lean#L259) · [第 37 条 · 义务](行为规范008.lean#L263) · [第 38 条 · 义务](行为规范008.lean#L267) · [第 40 条 · 义务](行为规范008.lean#L271) · [第 41 条 · 义务](行为规范008.lean#L275) · [第 42 条 · 义务](行为规范008.lean#L279) · [第 44 条 · 义务](行为规范008.lean#L283) · [第 46 条 · 义务](行为规范008.lean#L287) · [第 47 条 · 县级以上职责](条文补录702.lean#L378) · [第 48 条 · 义务](行为规范008.lean#L291) · [第 49 条 · 义务](行为规范008.lean#L295) · [第 50 条 · 义务](行为规范008.lean#L299) · [第 51 条 · 义务](行为规范008.lean#L303) · [第 52 条 · 义务](行为规范008.lean#L307) · [第 53 条 · 义务](行为规范008.lean#L311) · [第 54 条 · 义务](行为规范008.lean#L315) · [第 56 条 · 义务](行为规范008.lean#L319) · [第 57 条 · 义务](行为规范008.lean#L323) · [第 58 条 · 义务](行为规范008.lean#L327) · [第 59 条 · 义务](行为规范008.lean#L331) · [第 60 条 · 义务](行为规范008.lean#L335) · [第 61 条 · 义务](行为规范008.lean#L339) · [第 62 条 · 义务](行为规范008.lean#L343) · [第 63 条 · 义务](行为规范008.lean#L347) · [第 64 条 · 义务](行为规范008.lean#L351) · [第 65 条 · 义务](行为规范008.lean#L355) · [第 66 条 · 义务](行为规范008.lean#L359) · [第 67 条 · 义务](行为规范008.lean#L363) · [第 68 条 · 义务](行为规范008.lean#L367) · [第 69 条 · 义务](行为规范008.lean#L371) · [第 70 条 · 义务](行为规范008.lean#L375) · [第 71 条 · 义务](行为规范008.lean#L379) · [第 74 条 · 义务](行为规范008.lean#L383) · [第 75 条 · 法律行政法规转致](条文补录1002.lean#L611) · [第 76 条 · 刑事责任分支](条文补录1002.lean#L624) · [第 77 条 · 施行日](条文补录003.lean#L1442) |
| [山西省人民代表大会常务委员会关于加强吕梁山区生态保护和修复促进高质量发展的决定](原文/山西省人民代表大会常务委员会关于加强吕梁山区生态保护和修复促进高质量发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8f2c0a0300) | 待核 | — |
| [山西省人民代表大会常务委员会关于因地制宜发展新质生产力的决定](原文/山西省人民代表大会常务委员会关于因地制宜发展新质生产力的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a141fd66e3e93) | 待核 | — |
| [山西省人民代表大会常务委员会关于在全省省级以上开发区推广山西转型综合改革示范区授权经验的决定](原文/山西省人民代表大会常务委员会关于在全省省级以上开发区推广山西转型综合改革示范区授权经验的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168277c123001d0) | 待核 | — |
| [山西省人民代表大会常务委员会关于山西转型综合改革示范区行政管理事项的决定](原文/山西省人民代表大会常务委员会关于山西转型综合改革示范区行政管理事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163d43f03356d6b) | 待核 | — |
| [山西省人民代表大会常务委员会关于禁止野外用火的决定](原文/山西省人民代表大会常务委员会关于禁止野外用火的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8ab9cc02de) | 待核 | — |
| [山西省人民代表大会常务委员会关于资源税具体适用税率等有关事项的决定](原文/山西省人民代表大会常务委员会关于资源税具体适用税率等有关事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818faab35d018fc1fbc1c455f0) | 待核 | — |
| [山西省农业生产托管服务条例](原文/山西省农业生产托管服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8dc65a1a1791) | 待核 | — |
| [山西省减少污染物排放条例](原文/山西省减少污染物排放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe9ad1a3c5b) | 待核 | — |
| [山西省固体废物污染环境防治条例](原文/山西省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad26f28814aa) | 待核 | — |
| [山西省循环经济促进条例](原文/山西省循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f631443681) | 待核 | — |
| [山西老陈醋保护条例](原文/山西老陈醋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8dc2dc41174d) | 待核 | — |
