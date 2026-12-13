# 昌吉回族自治州地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 19 件合计 **687 条**，0 件条数待核。已开始 19 件，含 544 条规则和 18 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [昌吉回族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c)

按索引 2025-04-30 公布版本，2025-05-01 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](昌吉回族自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [昌吉回族自治州优质农产品生产条例](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd)

索引公布日 2021-06-29，施行日 2021-07-01。

> 第六条　自治州、县（市）农业农村、林业和草原主管部门应当与市场监督、生态环境、自然资源、水利等主管部门建立联席会议制度，定期召开会议，研究解决优质农产品生产中的相关问题。

[第 6 条 · 部门联席会议制度 · 查看 Lean 形式化](昌吉回族自治州优质农产品生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门联席会议制度。自治州、县（市）主管部门须与相关主管部门建立联席会议制度、定期开会并研究解决相关问题。 -/
def article6CoordinationSatisfied (jointSystem regularMeetings addressesIssues : Bool) : Bool :=
  jointSystem && regularMeetings && addressesIssues

theorem regular_meetings_required (regular : Bool) :
    article6CoordinationSatisfied true regular true = regular := by
  simp [article6CoordinationSatisfied]

example : article6CoordinationSatisfied true true true = true := by decide
example : article6CoordinationSatisfied true false true = false := by decide
```

</details>

> 第七条　任何单位和个人都有权对优质农产品生产中的违法行为进行劝阻、投诉和举报。
> 农业农村、林业和草原主管部门应当公布举报电话、投诉网站等，接受举报、投诉，并及时进行处理。

[第 7 条 · 违法行为举报、投诉渠道及处理 · 查看 Lean 形式化](昌吉回族自治州优质农产品生产条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为举报、投诉渠道及处理。主管部门须公布举报电话、投诉网站等，接受举报、投诉并及时处理。 -/
def article7IntakeSatisfied (channelsPublished reportsAccepted complaintsAccepted
    handledPromptly : Bool) : Bool :=
  channelsPublished && reportsAccepted && complaintsAccepted && handledPromptly

theorem intake_requires_timely_handling (prompt : Bool) :
    article7IntakeSatisfied true true true prompt = prompt := by
  simp [article7IntakeSatisfied]

example : article7IntakeSatisfied true true true true = true := by decide
example : article7IntakeSatisfied true true true false = false := by decide
example : article7IntakeSatisfied true true false true = false := by decide
```

</details>

### [昌吉回族自治州促进农作物种子产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67)

索引公布日 2024-06-28，施行日 2024-07-01。

> 第九条　州、县（市）农业农村主管部门应当公布制种合同范本，引导农作物种子生产企业与农户、村民委员会、集体经济组织或者其他组织签订规范的制种合同。

[第 9 条 · 州、县（市）农业农村主管部门的合同规范工作 · 查看 Lean 形式化](昌吉回族自治州促进农作物种子产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）农业农村主管部门的合同规范工作。农业农村主管部门应公布合同范本，并引导企业与农户、村民委员会、集体经济组织或其他组织签订规范合同。 -/
def article9ContractDuties (templatePublished signingGuidanceGiven : Bool) : Bool :=
  templatePublished && signingGuidanceGiven

theorem article9_publication_still_requires_guidance (signingGuidanceGiven : Bool) :
    article9ContractDuties true signingGuidanceGiven = true ↔ signingGuidanceGiven = true := by
  cases signingGuidanceGiven <;> decide

example : article9ContractDuties true true = true := by decide
example : article9ContractDuties true false = false := by decide
```

</details>

> 第十一条　农作物种子生产经营者依法自愿参加种子行业协会。
> 鼓励种子行业协会为成员和行业发展提供信息交流、技术培训、信用建设、市场营销和咨询等服务，按年度开展行业信用评价，评价结果应当向社会公布。
> 种子行业协会应当维护成员合法权益，加强行业自律管理。

[第 11 条 · 种子行业协会的成员权益和行业自律义务 · 查看 Lean 形式化](昌吉回族自治州促进农作物种子产业发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种子行业协会的成员权益和行业自律义务。行业协会应当维护成员合法权益，并加强行业自律管理。 -/
def article11AssociationDuties (memberRightsProtected selfRegulationStrengthened : Bool) : Bool :=
  memberRightsProtected && selfRegulationStrengthened

theorem article11_self_regulation_still_requires_member_protection (memberRightsProtected : Bool) :
    article11AssociationDuties memberRightsProtected true = true ↔ memberRightsProtected = true := by
  cases memberRightsProtected <;> decide

example : article11AssociationDuties true true = true := by decide
example : article11AssociationDuties false true = false := by decide
```

</details>

### [昌吉回族自治州全域旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc)

索引公布日 2021-04-30，施行日 2021-05-01。

> 第十四条　自治州、县（市）人民政府和园区管理机构应当建立规划督查、评估机制，依照法定程序，委托第三方对全域旅游发展规划的实施情况每两年进行一次评估，评估结果报告本级人大常委会。

[第 14 条 · 受委托的规划实施评估及报告 · 查看 Lean 形式化](昌吉回族自治州全域旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受委托的规划实施评估及报告。法定程序下委托第三方，每两年评估一次，结果报本级人大常委会。 -/
def periodicPlanReview
    (years : Nat) (statutoryProcess thirdParty reportedToStandingCommittee : Bool) : Bool :=
  (years == 2) && statutoryProcess && thirdParty && reportedToStandingCommittee

theorem wrongIntervalFailsReview (years : Nat) (procedure thirdParty reported : Bool)
    (h : years ≠ 2) : periodicPlanReview years procedure thirdParty reported = false := by
  simp [periodicPlanReview, h]

example : periodicPlanReview 2 true true true = true := by decide
example : periodicPlanReview 2 true false true = false := by decide
```

</details>

> 第三十五条　国有景区（点）门票价格实行政府定价和指导价。景区（点）应当在醒目位置公布门票价格。鼓励实行门票抵值景区（点）内区域消费、淡季免费开放。
> 景区（点）内不得设置另行收取门票的游览场所和区域。

[第 35 条 · 门票价格公布、另行收费与国有景区价格管理 · 查看 Lean 形式化](昌吉回族自治州全域旅游促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门票价格公布、另行收费与国有景区价格管理。景区须醒目公布门票价格，不得设另收门票的游览区域；国有景区还适用政府定价和指导价制度。 -/
def ticketRequirements
    (publiclyVisible separateTicketArea stateOwned governmentPricingRegime : Bool) : Bool :=
  publiclyVisible && !separateTicketArea && (!stateOwned || governmentPricingRegime)

theorem separateTicketAreaFails (stateOwned governmentPricingRegime : Bool) :
    ticketRequirements true true stateOwned governmentPricingRegime = false := by
  simp [ticketRequirements]

example : ticketRequirements true false true true = true := by decide
example : ticketRequirements true false true false = false := by decide
```

</details>

### [昌吉回族自治州地下水保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae)

索引公布日 2023-08-28，施行日 2023-09-01。

> 第四条　州、县（市）人民政府应当将地下水保护和管理纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。

[第 4 条 · 州、县（市）人民政府 · 查看 Lean 形式化](昌吉回族自治州地下水保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府。地下水保护和管理应纳入本级国民经济和社会发展规划，所需经费应列入本级财政预算 -/
def groundwaterPlanningCompliance (inLocalPlan inLocalBudget : Bool) : Prop :=
  inLocalPlan = true ∧ inLocalBudget = true

theorem groundwaterBudgetRequired (inLocalPlan inLocalBudget : Bool)
    (h : groundwaterPlanningCompliance inLocalPlan inLocalBudget) :
    inLocalBudget = true :=
  h.2

example : groundwaterPlanningCompliance true true := by
  unfold groundwaterPlanningCompliance
  decide

example : ¬ groundwaterPlanningCompliance true false := by
  unfold groundwaterPlanningCompliance
  decide
```

</details>

> 第十一条　县（市）人民政府水行政主管部门应当根据自治区地下水取水总量控制指标、地下水水位控制指标以及地下水需求量和用水结构，制定本行政区域内年度用水总量控制方案和地下水水位控制目标，经本级人民政府批准并报上一级人民政府水行政主管部门备案后组织实施。

[第 11 条 · 县（市）年度用水总量控制方案和地下水水位控制目标的实施前程序 · 查看 Lean 形式化](昌吉回族自治州地下水保护管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）年度用水总量控制方案和地下水水位控制目标的实施前程序。实施前须经本级人民政府批准并向上一级人民政府水行政主管部门备案 -/
def waterControlProcedureComplete (localApproval filedWithSuperiorWaterAuthority : Bool) : Prop :=
  localApproval = true ∧ filedWithSuperiorWaterAuthority = true

theorem approvedAndFiledBeforeImplementation (approval filing : Bool)
    (h : waterControlProcedureComplete approval filing) :
    approval = true ∧ filing = true :=
  h

example : waterControlProcedureComplete true true := by
  unfold waterControlProcedureComplete
  decide

example : ¬ waterControlProcedureComplete true false := by
  unfold waterControlProcedureComplete
  decide
```

</details>

### [昌吉回族自治州城乡人居环境绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff)

索引公布日 2019-12-20，施行日 2020-01-01。

> 第二十七条　县（市）人民政府应当按照上一年度城乡人居环境绿化设施量和绿化养护定额，安排下一年度公共绿化的养护经费，养护经费应当专款专用。
> 县（市）人民政府应当根据行政村管护工作量，配备一到两名林木管护员。林木管护员由县（市）林业和草原主管部门管理，管护员工资从养护经费中列支。

[第 27 条 · 县（市）公共绿化养护经费与行政村管护员配备 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）公共绿化养护经费与行政村管护员配备。次年经费按上年设施量和养护定额安排，专款专用；按村管护工作量配备一至两人，工资从养护经费列支。 -/
def villageMaintenanceCompliant (usesPreviousYearFacilityCount usesMaintenanceQuota
    earmarked wagesFromMaintenanceFunds : Bool) (staffCount : Nat) : Prop :=
  usesPreviousYearFacilityCount = true ∧ usesMaintenanceQuota = true ∧
    earmarked = true ∧ wagesFromMaintenanceFunds = true ∧ 1 ≤ staffCount ∧ staffCount ≤ 2

theorem staffingCannotExceedTwo (staffCount : Nat)
    (h : villageMaintenanceCompliant true true true true staffCount) : staffCount ≤ 2 :=
  h.2.2.2.2.2

example : villageMaintenanceCompliant true true true true 2 := by unfold villageMaintenanceCompliant; decide
example : ¬ villageMaintenanceCompliant true true true true 3 := by unfold villageMaintenanceCompliant; decide
```

</details>

> 第三十二条　任何单位和个人不得擅自占用城市绿地。
> 临时占用城市绿地的期限不得超过一年。因特殊原因确需继续临时占用绿地的，应当提前一个月办理延长临时占用绿地的审批手续，延长时间不得超过一年。占用期满后，应当按照规定期限恢复绿化原状。

[第 32 条 · 通常情形下城市绿地临时占用及其延长 · 查看 Lean 形式化](昌吉回族自治州城乡人居环境绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常情形下城市绿地临时占用及其延长。初次临时占用最长一年；延长须有特殊原因且确需继续，提前一个月办理审批手续，延长最长一年。 -/
def temporaryGreenSpaceExtensionCompliant (specialReason continuedNeed
    filedAtLeastOneMonthBefore : Bool) (initialMonths extendedMonths : Nat) : Prop :=
  specialReason = true ∧ continuedNeed = true ∧ filedAtLeastOneMonthBefore = true ∧
    initialMonths ≤ 12 ∧ extendedMonths ≤ 12

theorem extensionOverOneYearFails (initialMonths extendedMonths : Nat)
    (h : 12 < extendedMonths) :
    ¬ temporaryGreenSpaceExtensionCompliant true true true initialMonths extendedMonths := by
  intro compliant
  exact (Nat.not_le_of_lt h) compliant.2.2.2.2

example : temporaryGreenSpaceExtensionCompliant true true true 12 12 := by unfold temporaryGreenSpaceExtensionCompliant; decide
example : ¬ temporaryGreenSpaceExtensionCompliant true true false 6 3 := by unfold temporaryGreenSpaceExtensionCompliant; decide
```

</details>

### [昌吉回族自治州城乡容貌和环境卫生治理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a)

索引公布日 2023-06-27，施行日 2023-07-01。

> 第三十七条　县（市）城乡容貌和环境卫生主管部门和其他有关主管部门、乡（镇）人民政府、街道办事处应当建立城乡容貌和环境卫生投诉处理机制，设立并公布举报信箱、投诉电话和其他联系方式，及时查处影响城乡容貌和环境卫生的行为。
> 对损害城乡容貌和环境卫生行为的投诉，自受理投诉之日起三十个工作日内将处理意见答复投诉人。

[第 37 条 · 第二款规定的投诉处理意见答复 · 查看 Lean 形式化](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的投诉处理意见答复。对损害城乡容貌和环境卫生行为的投诉，受理后应在三十个工作日内将处理意见答复投诉人。 -/
def complaintReplyMet (sentOpinionToComplainant : Bool) (workingDaysAfterAcceptance : Nat) :
    Prop :=
  sentOpinionToComplainant = true ∧ workingDaysAfterAcceptance ≤ 30

theorem complaintReplyWithinThirtyWorkingDays {sent : Bool} {days : Nat}
    (h : complaintReplyMet sent days) : days ≤ 30 :=
  h.2

example : complaintReplyMet true 30 := by unfold complaintReplyMet; decide

example : ¬ complaintReplyMet true 31 := by unfold complaintReplyMet; decide
```

</details>

> 第四十条　违反本条例第十五条第三款规定的，由城乡容貌和环境卫生主管部门或者其委托的组织责令改正；拒不改正的，处以两百元以上五百元以下罚款。

[第 40 条 · 违反第十五条第三款且拒不改正的罚款 · 查看 Lean 形式化](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十五条第三款且拒不改正的罚款。违反第十五条第三款规定的，先责令改正；拒不改正的，罚款二百元至五百元，含上下限。 -/
def marketFineApplicable
    (violatesMarketRule orderedToCorrect refusesCorrection : Bool) (yuan : Nat) : Prop :=
  violatesMarketRule = true ∧ orderedToCorrect = true ∧ refusesCorrection = true ∧
    200 ≤ yuan ∧ yuan ≤ 500

theorem marketFineRequiresRefusalAfterOrder {violation order refusal : Bool} {yuan : Nat}
    (h : marketFineApplicable violation order refusal yuan) :
    order = true ∧ refusal = true :=
  ⟨h.2.1, h.2.2.1⟩

example : marketFineApplicable true true true 200 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true false 500 := by unfold marketFineApplicable; decide

example : ¬ marketFineApplicable true true true 501 := by unfold marketFineApplicable; decide
```

</details>

### [昌吉回族自治州居住区公共服务配套设施建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091)

索引公布日 2025-09-01，施行日 2025-09-01。

> 第十九条　产权属于政府的居住区公共服务配套设施，建设单位应当在建设项目竣工验收合格后三个月内，按照移交标准以及配建协议办理居住区公共服务配套设施移交手续。

[第 19 条 · 政府产权设施的移交 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府产权设施的移交。项目竣工验收合格后，建设单位应在三个月内按移交标准和配建协议办理设施移交手续。模型只处理已验收合格的政府产权设施，以布尔值表示是否在三个月内办理。 -/
def art19TransferCompliant (withinThreeMonths conformsStandard conformsAgreement : Bool) : Bool :=
  withinThreeMonths && conformsStandard && conformsAgreement

theorem art19LateTransferFails (conformsStandard conformsAgreement : Bool) :
    art19TransferCompliant false conformsStandard conformsAgreement = false := by
  simp [art19TransferCompliant]

example : art19TransferCompliant true true true = true := by decide
example : art19TransferCompliant false true true = false := by decide
example : art19TransferCompliant true true false = false := by decide
```

</details>

> 第二十一条　任何单位和个人有权对违反本条例的行为进行投诉与举报，接收和管理居住区公共服务配套设施的有关部门、乡（镇）人民政府、街道办事处应当公布举报、投诉方式。属于职责范围内的，应当及时处理；不属于职责范围内的，应当及时转交有权处理的部门，并告知举报人或者投诉人。

[第 21 条 · 举报投诉的分流办理 · 查看 Lean 形式化](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉的分流办理。已收到举报或投诉时，职责范围内须及时处理，职责范围外须及时转交有权处理的部门并告知提出人。 -/
def art21HandlingCompliant
    (withinDuties handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    Bool :=
  if withinDuties then handledPromptly
  else referredPromptlyToCompetentDept && notifiedComplainant

theorem art21OutsideDutiesRequiresReferralAndNotice
    (handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    art21HandlingCompliant false handledPromptly referredPromptlyToCompetentDept
        notifiedComplainant = true ↔
      referredPromptlyToCompetentDept = true ∧ notifiedComplainant = true := by
  simp [art21HandlingCompliant]

example : art21HandlingCompliant true true false false = true := by decide
example : art21HandlingCompliant false false true true = true := by decide
example : art21HandlingCompliant false true true false = false := by decide
```

</details>

### [昌吉回族自治州居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7)

索引公布日 2025-06-30，施行日 2025-07-01。

> 第十二条　州、县（市）人民政府应当落实新建居住区人均用地不少于0.1平方米的标准配套建设养老服务设施，并保障同步规划、同步建设、同步验收、同步交付。
> 州、县（市）自然资源、住房和城乡建设部门在并联审查建设方案、联合验收时应当通知民政部门参与。

[第 12 条 · 新建居住区养老设施配建 · 查看 Lean 形式化](昌吉回族自治州居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居住区养老设施配建。按人均不少于0.1平方米配建，并同步规划、建设、验收、交付。面积以十分之一平方米计。 -/
def facilityProvision (residents areaTenths : Nat)
    (plan build inspect handover : Bool) : Bool :=
  decide (residents ≤ areaTenths) && plan && build && inspect && handover

theorem minimumAreaWithAllMilestones (residents : Nat) :
    facilityProvision residents residents true true true true = true := by
  simp [facilityProvision]

example : facilityProvision 100 99 true true true true = false := by decide
example : facilityProvision 100 110 true true true false = false := by decide
```

</details>

> 第十五条　州、县（市）人民政府应当将居家养老服务事业所需经费列入本级财政预算，建立与老年人口增长和居家养老服务发展需求相适应的财政投入机制。州级留成的福利彩票公益金用于养老服务的占比不得低于55%。
> 居家养老服务机构依法享受税收优惠政策，用电、用水、用气、用热以及电视、电话、宽带网络等按照国家和自治区有关居民生活类价格执行。

[第 15 条 · 州级留成福利彩票公益金用途比例 · 查看 Lean 形式化](昌吉回族自治州居家养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州级留成福利彩票公益金用途比例。用于养老服务的占比不得低于55%。以同一单位的金额交叉相乘。 -/
def meetsLotteryShare (retained elderServices : Nat) : Bool :=
  decide (55 * retained ≤ 100 * elderServices)

theorem lotteryShareInclusiveThreshold (units : Nat) :
    meetsLotteryShare (100 * units) (55 * units) = true := by
  simp [meetsLotteryShare, Nat.mul_left_comm]

example : meetsLotteryShare 100 54 = false := by decide
example : meetsLotteryShare 200 111 = true := by decide
```

</details>

### [昌吉回族自治州居民燃气安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4)

索引公布日 2025-09-01，施行日 2025-09-01。

> 第七条　燃气经营企业应当履行法律、法规规定的安全生产管理职责，承担居民燃气安全生产主体责任，依法与居民用户签订书面供用气合同，明确双方权利义务和违约责任。

[第 7 条 · 居民供用气合同 · 查看 Lean 形式化](昌吉回族自治州居民燃气安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民供用气合同。仅刻画依法签订书面合同，并明确双方权利义务和违约责任。 -/
def residentialGasContractRequirements (signedWritten rightsAndDuties breachLiability : Bool) : Bool :=
  signedWritten && rightsAndDuties && breachLiability

theorem missingBreachTermsFails (signedWritten rightsAndDuties : Bool) :
    residentialGasContractRequirements signedWritten rightsAndDuties false = false := by
  cases signedWritten <;> cases rightsAndDuties <;> rfl

example : residentialGasContractRequirements true true true = true := rfl
example : residentialGasContractRequirements false true true = false := rfl
```

</details>

> 第十五条　居民用户有权就燃气收费、经营服务质量等向州、县（市）人民政府市场监管部门、燃气管理部门以及相关部门投诉。
> 燃气管理部门对用户投诉应当自接到投诉之日起七个工作日内予以答复；涉及燃气安全的，应当立即处理。

[第 15 条 · 燃气收费与服务投诉答复 · 查看 Lean 形式化](昌吉回族自治州居民燃气安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气收费与服务投诉答复。仅刻画燃气管理部门对一般用户投诉的七个工作日答复期限，从接到投诉起计。 -/
def ordinaryComplaintReplyTimely (elapsedWorkingDays : Nat) : Prop :=
  elapsedWorkingDays ≤ 7

theorem seventhWorkingDayTimely : ordinaryComplaintReplyTimely 7 := by unfold ordinaryComplaintReplyTimely; decide

example : ordinaryComplaintReplyTimely 5 := by unfold ordinaryComplaintReplyTimely; decide
example : ¬ ordinaryComplaintReplyTimely 8 := by unfold ordinaryComplaintReplyTimely; decide
```

</details>

### [昌吉回族自治州平安建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53)

索引公布日 2024-08-29，施行日 2024-09-01。

> 第十六条　州、县（市）人民政府及相关部门应当完善社会矛盾纠纷多元预防调处化解机制，聚焦源头预防、排查梳理、前端调处、实质解纷、后期修复等重点环节，实施矛盾纠纷全周期管理。
> 司法行政部门应当推进公共法律服务、信访接待与矛盾纠纷调处机构职能整合，拓展律师、公证、司法鉴定、仲裁、人民调解、法律援助等法律服务资源融合，通过一站式公共法律服务推动矛盾纠纷源头化解，为平安建设提供法律服务保障。

[第 16 条 · 第二款公共法律服务行政职责 · 查看 Lean 形式化](昌吉回族自治州平安建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公共法律服务行政职责。司法行政部门应推进三类机构职能整合并拓展法律服务资源融合。 -/
def legalServiceMeasures (legalServices petitionReception disputeResolution resourceIntegration : Bool) : Bool :=
  legalServices && petitionReception && disputeResolution && resourceIntegration

theorem missingIntegrationPreventsCompliance (legalServices petitionReception disputeResolution resources : Bool)
    (h : legalServices = false ∨ petitionReception = false ∨ disputeResolution = false) :
    legalServiceMeasures legalServices petitionReception disputeResolution resources = false := by
  rcases h with h | h | h <;> simp [legalServiceMeasures, h]

example : legalServiceMeasures true true true true = true := by decide
example : legalServiceMeasures true false true true = false := by decide
```

</details>

> 第十八条　州、县（市）人民政府及相关部门应当加强信访问题源头治理，建立健全信访重大问题协调处理、信息预警、应急处置、研判分析、督查督办等工作制度，推进信访预防、受理、办理、监督追责、维护秩序法治化，依法维护人民群众合法权益。
> 信访部门应当畅通和规范公民诉求表达、权益保障渠道，引导公民依法采用信息网络、书信、电话、传真、走访等形式合理表达诉求。

[第 18 条 · 第二款信访部门诉求表达与权益保障渠道 · 查看 Lean 形式化](昌吉回族自治州平安建设促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款信访部门诉求表达与权益保障渠道。信访部门应畅通和规范公民诉求表达、权益保障渠道，并引导公民依法合理表达诉求。 -/
def petitionDepartmentMeasures (expressionOpen expressionRegulated rightsOpen rightsRegulated guidance : Bool) : Bool :=
  expressionOpen && expressionRegulated && rightsOpen && rightsRegulated && guidance

theorem guidanceCannotReplaceChannels (expressionOpen expressionRegulated rightsOpen rightsRegulated : Bool)
    (h : expressionOpen = false ∨ expressionRegulated = false ∨ rightsOpen = false ∨ rightsRegulated = false) :
    petitionDepartmentMeasures expressionOpen expressionRegulated rightsOpen rightsRegulated true = false := by
  rcases h with h | h | h | h <;> simp [petitionDepartmentMeasures, h]

example : petitionDepartmentMeasures true true true true true = true := by decide
example : petitionDepartmentMeasures true true false true true = false := by decide
```

</details>

### [昌吉回族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a)

索引公布日 2026-10-30，施行日 2026-11-01。

> 第四条　自治州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，明确工作目标、任务和要求，所需经费纳入同级财政预算，建立健全文明行为规范实施工作长效机制，推动文明行为促进工作与经济社会协调发展。
> 乡（镇）人民政府、街道办事处应当做好本辖区内的文明行为促进工作。
> 村（居）民委员会应当加强文明行为的宣传和引导，推动将文明行为规范要求纳入村规民约、居民公约，协助做好文明行为促进工作。

[第 4 条 · 自治州、县（市）人民政府的规划、预算及长效机制 · 查看 Lean 形式化](昌吉回族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府的规划、预算及长效机制。同级财政预算应列入所需经费，同时须纳入发展规划、明确目标任务要求并建立健全长效机制。 -/
def meetsGovernmentPlanningRequirements
    (includedInPlan goalsTasksRequirementsSet sameLevelBudget standingMechanism : Prop) : Prop :=
  includedInPlan ∧ goalsTasksRequirementsSet ∧ sameLevelBudget ∧ standingMechanism

theorem planning_requirements_include_same_level_budget
    {includedInPlan goalsTasksRequirementsSet sameLevelBudget standingMechanism : Prop}
    (h : meetsGovernmentPlanningRequirements includedInPlan goalsTasksRequirementsSet
      sameLevelBudget standingMechanism) : sameLevelBudget :=
  h.2.2.1

example : meetsGovernmentPlanningRequirements True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

example : ¬ meetsGovernmentPlanningRequirements True True False True :=
  fun h => planning_requirements_include_same_level_budget h
```

</details>

> 第二十条　任何单位和个人有权对不文明行为提出意见建议，劝阻、投诉、举报不文明行为。
> 自治州、县（市）人民政府及其有关部门、精神文明建设工作机构应当建立统一的投诉举报平台，有关部门接到投诉举报应当及时调查处理。

[第 20 条 · 有关部门接到不文明行为投诉举报后的处理 · 查看 Lean 形式化](昌吉回族自治州文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门接到不文明行为投诉举报后的处理。有关部门接到投诉或举报后应及时调查处理。 -/
def owesTimelyInvestigation
    (receivedComplaint receivedReport isRelevantDepartment : Prop) : Prop :=
  isRelevantDepartment ∧ (receivedComplaint ∨ receivedReport)

theorem report_alone_triggers_investigation
    {receivedComplaint receivedReport isRelevantDepartment : Prop}
    (department : isRelevantDepartment) (report : receivedReport) :
    owesTimelyInvestigation receivedComplaint receivedReport isRelevantDepartment :=
  ⟨department, Or.inr report⟩

example : owesTimelyInvestigation True False True :=
  ⟨True.intro, Or.inl True.intro⟩

example : ¬ owesTimelyInvestigation False False True :=
  fun h => h.2.elim id id
```

</details>

> 第二十八条　本条例自2026年11月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [昌吉回族自治州煤矿安全智能化建设促进条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6)

索引公布日 2024-06-28，施行日 2024-07-01。

> 第四条　州、县（市）人民政府，准东经济技术开发区管委会应当建立协调联动机制，推进解决煤矿安全智能化建设重大问题，督促相关部门履行监督管理职责，鼓励开展煤矿安全智能化建设产学研交流活动，促进自主可控的装备、软件、系统集成示范应用。

[第 4 条 · 州县政府及开发区管委会的部门协调 · 查看 Lean 形式化](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府及开发区管委会的部门协调。有关人民政府和准东经济技术开发区管委会应建立协调联动机制，推动解决重大建设问题，并督促相关部门履行监管职责。 -/
def CoordinationDutiesSatisfied (mechanism issueResolutionPrompt departmentOversight : Prop) : Prop :=
  mechanism ∧ issueResolutionPrompt ∧ departmentOversight

theorem coordinationIncludesDepartmentOversight
    (mechanism issueResolutionPrompt departmentOversight : Prop)
    (compliance : CoordinationDutiesSatisfied mechanism issueResolutionPrompt departmentOversight) :
    departmentOversight :=
  compliance.2.2

example : CoordinationDutiesSatisfied True True True := ⟨trivial, trivial, trivial⟩
example : ¬ CoordinationDutiesSatisfied True True False := fun h => h.2.2
```

</details>

> 第六条　煤矿企业应当加强对安全智能化建设工作的管理，建立健全配套制度，确定安全智能化建设目标和任务，保障智能化项目建设及运行维护资金，落实安全智能化建设主体责任。

[第 6 条 · 企业的智能化项目经费保障 · 查看 Lean 形式化](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业的智能化项目经费保障。煤矿企业须保障项目建设资金和运行维护资金。 -/
def ProjectFundingSatisfied (constructionFunds operationAndMaintenanceFunds : Prop) : Prop :=
  constructionFunds ∧ operationAndMaintenanceFunds

theorem fundingIncludesOperationAndMaintenance
    (constructionFunds operationAndMaintenanceFunds : Prop)
    (compliance : ProjectFundingSatisfied constructionFunds operationAndMaintenanceFunds) :
    operationAndMaintenanceFunds :=
  compliance.2

example : ProjectFundingSatisfied True True := ⟨trivial, trivial⟩
example : ¬ ProjectFundingSatisfied True False := fun h => h.2
```

</details>

### [江布拉克景区保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95)

索引公布日 2018-10-24，施行日 2019-01-01。

> 第八条　景区专项保护规划或详细规划由奇台县人民政府组织编制，经自治州人民政府批准后实施。
> 专项保护规划或详细规划应当纳入城乡规划进行管理。
> 依法批准的专项保护规划或详细规划不得擅自改变。

[第 8 条 · 景区专项保护规划或详细规划的编制与实施 · 查看 Lean 形式化](江布拉克景区保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区专项保护规划或详细规划的编制与实施。由奇台县人民政府组织编制，经自治州人民政府批准后实施 -/
def planningProcedureComplete (preparedByCounty approvedByPrefecture : Bool) : Bool :=
  preparedByCounty && approvedByPrefecture

theorem countyPreparationWithoutPrefectureApprovalInsufficient
    (preparedByCounty : Bool) :
    planningProcedureComplete preparedByCounty false = false := by
  cases preparedByCounty <;> rfl

example : planningProcedureComplete true true = true := rfl
example : planningProcedureComplete false true = false := rfl
example : planningProcedureComplete true false = false := rfl
```

</details>

> 第十七条　公民、法人或者其他组织在景区内开展有关活动依法应当取得行政许可的，可以直接向景区管委会提出申请，由景区管委会转送有关主管部门审批。

[第 17 条 · 景区内依法须取得行政许可的活动 · 查看 Lean 形式化](江布拉克景区保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内依法须取得行政许可的活动。申请人可直接向景区管委会申请，由管委会转送有关主管部门审批 -/
def committeeForwardingRequired (inScenicArea permitRequired filedWithCommittee : Bool) : Bool :=
  inScenicArea && permitRequired && filedWithCommittee

theorem directApplicationForInScenicAreaPermitTriggersForwarding
    (inScenicArea permitRequired filedWithCommittee : Bool)
    (hArea : inScenicArea = true) (hPermit : permitRequired = true)
    (hFiled : filedWithCommittee = true) :
    committeeForwardingRequired inScenicArea permitRequired filedWithCommittee = true := by
  simp [committeeForwardingRequired, hArea, hPermit, hFiled]

example : committeeForwardingRequired true true true = true := rfl
example : committeeForwardingRequired true false true = false := rfl
example : committeeForwardingRequired true true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [昌吉回族自治州人民代表大会及其常务委员会立法条例](原文/昌吉回族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 16 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L13) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 20 条 · 报告报送要求](条文补录2401.lean#L11) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 日数余量](条文补录001.lean#L14) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 28 条 · 决定审批主体](条文补录2201.lean#L12) · [第 29 条 · 决定审批主体](条文补录2201.lean#L25) · [第 30 条 · 决定审批主体](条文补录2201.lean#L38) · [第 31 条 · 条件义务](条文补录401.lean#L15) · [第 32 条 · 过半数](条文补录101.lean#L26) · [第 33 条 · 阶段义务](条文补录501.lean#L15) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 35 条 · 派员职责核对](条文补录2801.lean#L26) · [第 36 条 · 分句条件义务](条文补录601.lean#L40) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [第 38 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [39](昌吉回族自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 可选决策程序](条文补录3101.lean#L68) · [第 44 条 · 可选办理方式](条文补录3101.lean#L82) · [第 45 条 · 日数余量](条文补录001.lean#L27) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 48 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 49 条 · 日数余量](条文补录001.lean#L40) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 51 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 52 条 · 听取职责核对](条文补录2801.lean#L39) · [第 53 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 54 条 · 主体许可行为](条文补录901.lean#L25) · [第 56 条 · 决定审批主体](条文补录2201.lean#L51) · [第 57 条 · 决定审批主体](条文补录2201.lean#L64) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 60 条 · 及时办理](条文补录1201.lean#L13) · [第 61 条 · 分句条件义务](条文补录601.lean#L53) · [第 62 条 · 条件许可行为](条文补录901.lean#L38) · [第 63 条 · 义务](行为规范001.lean#L16) · [第 64 条 · 日数余量](条文补录001.lean#L54) · [第 65 条 · 义务](行为规范001.lean#L20) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 67 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 68 条 · 施行日](条文补录14201.lean#L14) |
| [昌吉回族自治州优质农产品生产条例](原文/昌吉回族自治州优质农产品生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14804.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14023.lean#L10) · [第 5 条 · 机构身份与职责记录](条文补录14023.lean#L28) · [6](昌吉回族自治州优质农产品生产条例.lean#L11) · [7](昌吉回族自治州优质农产品生产条例.lean#L26) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14023.lean#L46) · [第 10 条 · 遵照依据核对](条文补录14004.lean#L12) · [第 11 条 · 机构身份与应办事项记录](条文补录14023.lean#L64) · [第 12 条 · 两项措施逐项核对](条文补录14025.lean#L12) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 17 条 · 限定方式与履行义务](条文补录14032.lean#L11) · [第 18 条 · 指定主体实际经办的核对](条文补录14020.lean#L10) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L28) · [第 21 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 22 条 · 处分对象与直接责任核对](条文补录14008.lean#L11) · [第 23 条 · 处罚条件及认定核对](条文补录14007.lean#L11) · [第 24 条 · 施行日](条文补录14201.lean#L28) |
| [昌吉回族自治州促进农作物种子产业发展条例](原文/昌吉回族自治州促进农作物种子产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 同句分段核对义务与义务](条文补录14024.lean#L12) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [9](昌吉回族自治州促进农作物种子产业发展条例.lean#L11) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [11](昌吉回族自治州促进农作物种子产业发展条例.lean#L26) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 20 条 · 刑事责任分支](条文补录14030.lean#L13) · [第 22 条 · 施行日](条文补录14201.lean#L42) |
| [昌吉回族自治州全域旅游促进条例](原文/昌吉回族自治州全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14018.lean#L12) · [第 5 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L82) · [第 7 条 · 工作措施与目标分列核对](条文补录14025.lean#L31) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 9 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [第 10 条 · 指定事件之后的办理记录](条文补录14013.lean#L10) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L45) · [第 12 条 · 办理场合与履行记录](条文补录14009.lean#L12) · [第 13 条 · 完整前件与应办分支](条文补录14006.lean#L11) · [14](昌吉回族自治州全域旅游促进条例.lean#L11) · [第 15 条 · 主语或事项与履行记录](条文补录14009.lean#L30) · [第 16 条 · 机构身份与应办事项记录](条文补录14023.lean#L100) · [第 17 条 · 两项措施逐项核对](条文补录14025.lean#L50) · [第 18 条 · 两项措施逐项核对](条文补录14025.lean#L69) · [第 19 条 · 工作措施与目标分列核对](条文补录14025.lean#L88) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L62) · [第 21 条 · 适用语境与履行义务](条文补录14032.lean#L79) · [第 22 条 · 适用语境与履行义务](条文补录14032.lean#L96) · [第 23 条 · 适用语境与履行义务](条文补录14032.lean#L113) · [第 24 条 · 两项措施逐项核对](条文补录14025.lean#L107) · [第 25 条 · 两项措施逐项核对](条文补录14025.lean#L126) · [第 27 条 · 机构身份与应办事项记录](条文补录14023.lean#L118) · [第 29 条 · 适用语境与履行义务](条文补录14032.lean#L130) · [第 30 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 31 条 · 适用语境与履行义务](条文补录14032.lean#L147) · [第 33 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 34 条 · 机构身份与应办事项记录](条文补录14023.lean#L136) · [35](昌吉回族自治州全域旅游促进条例.lean#L27) · [第 37 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 38 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 39 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 40 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 41 条 · 两项措施逐项核对](条文补录14025.lean#L145) · [第 42 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [第 43 条 · 指定主体实际经办的核对](条文补录14020.lean#L27) · [第 44 条 · 主语或事项与履行记录](条文补录14009.lean#L48) · [第 45 条 · 正向行为及其限定核对](条文补录14028.lean#L12) · [第 46 条 · 加强工作](条文补录14002.lean#L12) · [第 47 条 · 适用语境与履行义务](条文补录14032.lean#L164) · [第 48 条 · 机构身份与应办事项记录](条文补录14023.lean#L154) · [第 49 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 50 条 · 机构身份与应办事项记录](条文补录14023.lean#L172) · [第 53 条 · 适用语境与履行义务](条文补录14032.lean#L181) · [第 54 条 · 两项措施逐项核对](条文补录14025.lean#L164) · [第 55 条 · 工作措施与目标分列核对](条文补录14025.lean#L183) · [第 56 条 · 处罚条件及认定核对](条文补录14007.lean#L29) · [第 57 条 · 处分对象与直接责任核对](条文补录14008.lean#L27) · [第 58 条 · 施行日](条文补录14201.lean#L56) |
| [昌吉回族自治州地下水保护管理条例](原文/昌吉回族自治州地下水保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [4](昌吉回族自治州地下水保护管理条例.lean#L11) · [第 5 条 · 机构身份与职责记录](条文补录14023.lean#L190) · [第 6 条 · 适用语境与履行义务](条文补录14032.lean#L198) · [第 7 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14032.lean#L215) · [第 9 条 · 机构身份与应办事项记录](条文补录14023.lean#L208) · [第 10 条 · 机构身份与应办事项记录](条文补录14023.lean#L226) · [11](昌吉回族自治州地下水保护管理条例.lean#L32) · [第 12 条 · 机构身份与应办事项记录](条文补录14023.lean#L244) · [第 13 条 · 指定主体实际经办的核对](条文补录14020.lean#L44) · [第 14 条 · 机构身份与应办事项记录](条文补录14023.lean#L262) · [第 15 条 · 适用语境与履行义务](条文补录14032.lean#L232) · [第 16 条 · 完整前件与应办分支](条文补录14006.lean#L28) · [第 17 条 · 逐项禁止与行为发生核对](条文补录14021.lean#L12) · [第 19 条 · 同句分段核对义务与禁止](条文补录14024.lean#L30) · [第 21 条 · 责令事项及前提核对](条文补录14007.lean#L47) · [第 22 条 · 处分对象及认定核对](条文补录14007.lean#L65) · [第 23 条 · 转引依据与办理记录](条文补录14019.lean#L10) · [第 24 条 · 施行日](条文补录14201.lean#L84) |
| [昌吉回族自治州城乡人居环境绿化条例](原文/昌吉回族自治州城乡人居环境绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L41) · [第 4 条 · 机构身份与应办事项记录](条文补录14023.lean#L280) · [第 5 条 · 机构身份与职责记录](条文补录14023.lean#L298) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L316) · [第 7 条 · 机构身份与应办事项记录](条文补录14023.lean#L334) · [第 8 条 · 列明手段与对应事项核对](条文补录14017.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录14032.lean#L249) · [第 10 条 · 正向行为及其限定核对](条文补录14028.lean#L28) · [第 11 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [第 12 条 · 适用语境与履行义务](条文补录14032.lean#L266) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L283) · [第 16 条 · 机构身份与可选事项记录](条文补录14023.lean#L352) · [第 18 条 · 机构身份与应办事项记录](条文补录14023.lean#L370) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L300) · [第 21 条 · 适用语境与履行义务](条文补录14032.lean#L317) · [第 23 条 · 适用语境与履行义务](条文补录14032.lean#L334) · [第 24 条 · 适用语境与禁止行为](条文补录14032.lean#L351) · [第 26 条 · 指定主体实际经办的核对](条文补录14020.lean#L61) · [27](昌吉回族自治州城乡人居环境绿化条例.lean#L11) · [第 28 条 · 转引依据与办理记录](条文补录14019.lean#L26) · [第 29 条 · 转引依据与办理记录](条文补录14019.lean#L42) · [32](昌吉回族自治州城乡人居环境绿化条例.lean#L29) · [第 34 条 · 指定主体实际经办的核对](条文补录14020.lean#L78) · [第 35 条 · 适用语境与选择办理](条文补录14032.lean#L368) · [第 38 条 · 适用语境与履行义务](条文补录14032.lean#L385) · [第 39 条 · 责令事项及前提核对](条文补录14007.lean#L83) · [第 41 条 · 处分对象及认定核对](条文补录14007.lean#L101) · [第 43 条 · 施行日](条文补录14201.lean#L98) |
| [昌吉回族自治州城乡容貌和环境卫生治理条例](原文/昌吉回族自治州城乡容貌和环境卫生治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L56) · [第 4 条 · 机构身份与职责记录](条文补录14023.lean#L388) · [第 5 条 · 机构身份与应办事项记录](条文补录14023.lean#L406) · [第 6 条 · 适用语境与履行义务](条文补录14032.lean#L402) · [第 7 条 · 并列主体的权利行使](条文补录14027.lean#L11) · [第 9 条 · 完整前件与应办分支](条文补录14006.lean#L45) · [第 10 条 · 适用语境与履行义务](条文补录14032.lean#L419) · [第 12 条 · 指定主体实际经办的核对](条文补录14020.lean#L95) · [第 13 条 · 机构身份与应办事项记录](条文补录14023.lean#L424) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L436) · [第 15 条 · 机构身份与应办事项记录](条文补录14023.lean#L442) · [第 17 条 · 同句分段核对义务与禁止](条文补录14024.lean#L48) · [第 18 条 · 触发事实下的义务记录](条文补录14012.lean#L13) · [第 19 条 · 义务和禁令分句分别核对](条文补录14033.lean#L12) · [第 20 条 · 机构身份与应办事项记录](条文补录14023.lean#L460) · [第 21 条 · 机构身份与应办事项记录](条文补录14023.lean#L478) · [第 22 条 · 指定主体实际经办的核对](条文补录14020.lean#L112) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L266) · [第 24 条 · 完整前件与应办分支](条文补录14006.lean#L62) · [第 25 条 · 机构身份与应办事项记录](条文补录14023.lean#L496) · [第 28 条 · 指定主体实际经办的核对](条文补录14020.lean#L129) · [第 29 条 · 同句分段核对义务与禁止](条文补录14024.lean#L66) · [第 30 条 · 适用语境与履行义务](条文补录14032.lean#L453) · [第 31 条 · 完整前件与应办分支](条文补录14006.lean#L79) · [第 32 条 · 机构身份与应办事项记录](条文补录14023.lean#L514) · [第 33 条 · 并列主体的禁止行为](条文补录14027.lean#L26) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L30) · [第 35 条 · 逐项要求的履行记录](条文补录14011.lean#L12) · [第 36 条 · 机构身份与应办事项记录](条文补录14023.lean#L532) · [37](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L11) · [第 38 条 · 处分对象与直接责任核对](条文补录14008.lean#L43) · [40](昌吉回族自治州城乡容貌和环境卫生治理条例.lean#L29) · [第 41 条 · 责令事项及前提核对](条文补录14007.lean#L119) · [第 42 条 · 责令事项及前提核对](条文补录14007.lean#L137) · [第 43 条 · 后续条件和初始情形分开核对](条文补录14005.lean#L48) · [第 45 条 · 处罚条件及认定核对](条文补录14007.lean#L155) · [第 46 条 · 施行日](条文补录14201.lean#L112) |
| [昌吉回族自治州居住区公共服务配套设施建设管理条例](原文/昌吉回族自治州居住区公共服务配套设施建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091) | 25 | [19](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L11) · [21](昌吉回族自治州居住区公共服务配套设施建设管理条例.lean#L27) |
| [昌吉回族自治州居家养老服务条例](原文/昌吉回族自治州居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L71) · [第 4 条 · 适用语境与履行义务](条文补录14032.lean#L470) · [第 5 条 · 机构身份与应办事项记录](条文补录14023.lean#L550) · [第 6 条 · 指定主体实际经办的核对](条文补录14020.lean#L146) · [第 8 条 · 列举事项的分项归属](条文补录14011.lean#L29) · [第 9 条 · 适用语境与履行义务](条文补录14032.lean#L487) · [第 10 条 · 工作措施与目标分列核对](条文补录14025.lean#L202) · [第 11 条 · 机构身份与应办事项记录](条文补录14023.lean#L568) · [12](昌吉回族自治州居家养老服务条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14023.lean#L586) · [第 14 条 · 机构身份与应办事项记录](条文补录14023.lean#L604) · [15](昌吉回族自治州居家养老服务条例.lean#L28) · [第 16 条 · 机构身份与应办事项记录](条文补录14023.lean#L622) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 18 条 · 机构身份与应办事项记录](条文补录14023.lean#L640) · [第 20 条 · 机构身份与应办事项记录](条文补录14023.lean#L658) · [第 21 条 · 机构身份与应办事项记录](条文补录14023.lean#L676) · [第 23 条 · 处分对象及认定核对](条文补录14007.lean#L173) · [第 24 条 · 刑事责任分支](条文补录14030.lean#L26) · [第 25 条 · 责令事项及前提核对](条文补录14007.lean#L191) · [第 26 条 · 转引依据与办理记录](条文补录14019.lean#L58) · [第 27 条 · 施行日](条文补录14201.lean#L154) |
| [昌吉回族自治州居民燃气安全管理条例](原文/昌吉回族自治州居民燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4) | 23 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L86) · [第 3 条 · 机构身份与应办事项记录](条文补录14023.lean#L694) · [第 4 条 · 指定主体实际经办的核对](条文补录14020.lean#L163) · [第 5 条 · 机构身份与应办事项记录](条文补录14023.lean#L712) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L730) · [7](昌吉回族自治州居民燃气安全管理条例.lean#L11) · [第 9 条 · 按项核对办理要求](条文补录14016.lean#L12) · [第 10 条 · 机构身份与应办事项记录](条文补录14023.lean#L748) · [第 13 条 · 完整前件与可选分支](条文补录14006.lean#L96) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L504) · [15](昌吉回族自治州居民燃气安全管理条例.lean#L26) · [第 16 条 · 适用语境与履行义务](条文补录14032.lean#L521) · [第 17 条 · 转引依据与办理记录](条文补录14019.lean#L74) · [第 18 条 · 适用语境与禁止行为](条文补录14032.lean#L538) · [第 20 条 · 处分对象及认定核对](条文补录14007.lean#L209) · [第 21 条 · 责令事项及前提核对](条文补录14007.lean#L227) · [第 22 条 · 转引依据与办理记录](条文补录14019.lean#L90) · [第 23 条 · 施行日](条文补录14201.lean#L168) |
| [昌吉回族自治州平安建设促进条例](原文/昌吉回族自治州平安建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L119) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L101) · [第 3 条 · 并列工作原则逐项记录](条文补录14026.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14032.lean#L555) · [第 5 条 · 适用语境与履行义务](条文补录14032.lean#L572) · [第 6 条 · 机构身份与应办事项记录](条文补录14023.lean#L766) · [第 7 条 · 机构身份与应办事项记录](条文补录14023.lean#L784) · [第 8 条 · 同句分段核对义务与可选行为](条文补录14024.lean#L84) · [第 10 条 · 正向行为及其限定核对](条文补录14805.lean#L12) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L589) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 13 条 · 适用语境与履行义务](条文补录14032.lean#L606) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L623) · [第 15 条 · 适用语境与履行义务](条文补录14032.lean#L640) · [16](昌吉回族自治州平安建设促进条例.lean#L11) · [第 17 条 · 机构身份与应办事项记录](条文补录14023.lean#L802) · [18](昌吉回族自治州平安建设促进条例.lean#L28) · [第 19 条 · 机构身份与应办事项记录](条文补录14023.lean#L820) · [第 20 条 · 机构身份与应办事项记录](条文补录14023.lean#L838) · [第 21 条 · 适用语境与行使权利](条文补录14032.lean#L657) · [第 22 条 · 完整前件与应办分支](条文补录14006.lean#L113) · [第 23 条 · 处分对象及认定核对](条文补录14007.lean#L245) · [第 24 条 · 转引依据与办理记录](条文补录14019.lean#L106) · [第 25 条 · 施行日](条文补录14201.lean#L182) |
| [昌吉回族自治州文明行为促进条例](原文/昌吉回族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L137) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L116) · [4](昌吉回族自治州文明行为促进条例.lean#L11) · [第 5 条 · 属地管辖及办理职责核对](条文补录14022.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录14032.lean#L674) · [第 8 条 · 适用语境与履行义务](条文补录14032.lean#L691) · [第 9 条 · 列举事项的分项归属](条文补录14011.lean#L46) · [第 10 条 · 列举事项的分项归属](条文补录14011.lean#L63) · [第 11 条 · 列举事项的分项归属](条文补录14011.lean#L80) · [第 12 条 · 列举事项的分项归属](条文补录14011.lean#L97) · [第 14 条 · 适用语境与履行义务](条文补录14032.lean#L708) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L283) · [第 17 条 · 列明手段与对应事项核对](条文补录14017.lean#L26) · [第 18 条 · 指定主体实际经办的核对](条文补录14020.lean#L180) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L725) · [20](昌吉回族自治州文明行为促进条例.lean#L34) · [第 21 条 · 办理程度核对](条文补录14029.lean#L13) · [第 26 条 · 处分对象及认定核对](条文补录14007.lean#L263) · [第 27 条 · 追责前提及认定核对](条文补录14007.lean#L281) · [28](施行日期.lean#L1) |
| [昌吉回族自治州煤矿安全智能化建设促进条例](原文/昌吉回族自治州煤矿安全智能化建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6) | 17 | [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L131) · [第 3 条 · 并列工作原则逐项记录](条文补录14026.lean#L29) · [4](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L11) · [6](昌吉回族自治州煤矿安全智能化建设促进条例.lean#L28) · [第 9 条 · 机构身份与应办事项记录](条文补录14023.lean#L856) · [第 10 条 · 两项措施逐项核对](条文补录14025.lean#L221) · [第 11 条 · 可选行为及其限定核对](条文补录14028.lean#L44) · [第 12 条 · 工作措施与目标分列核对](条文补录14025.lean#L240) · [第 13 条 · 工作措施与目标分列核对](条文补录14025.lean#L259) · [第 15 条 · 处分对象及认定核对](条文补录14007.lean#L299) · [第 17 条 · 施行日](条文补录14201.lean#L196) |
| [江布拉克景区保护管理条例](原文/江布拉克景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L155) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14018.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录14014.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14020.lean#L197) · [第 6 条 · 转引依据与办理记录](条文补录14019.lean#L122) · [第 7 条 · 明列事项的承办核对](条文补录14015.lean#L12) · [8](江布拉克景区保护管理条例.lean#L11) · [第 9 条 · 指定事件之后的办理记录](条文补录14013.lean#L26) · [第 10 条 · 机构身份与应办事项记录](条文补录14023.lean#L874) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L742) · [第 12 条 · 同一义务下的连续要求记录](条文补录14001.lean#L300) · [第 13 条 · 机构身份与应办事项记录](条文补录14023.lean#L892) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L317) · [第 16 条 · 明示办理依据和办理记录](条文补录14802.lean#L12) · [17](江布拉克景区保护管理条例.lean#L30) · [第 18 条 · 适用语境与履行义务](条文补录14032.lean#L759) · [第 19 条 · 完整前件与应办分支](条文补录14006.lean#L130) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L776) · [第 21 条 · 适用语境与履行义务](条文补录14032.lean#L793) · [第 22 条 · 责令事项及前提核对](条文补录14007.lean#L317) · [第 24 条 · 处分对象及认定核对](条文补录14007.lean#L335) · [第 26 条 · 转引依据与办理记录](条文补录14019.lean#L138) · [第 27 条 · 施行日](条文补录14201.lean#L210) |
| [昌吉回族自治州人民代表大会议事规则](原文/昌吉回族自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 决定审批主体](条文补录2201.lean#L77) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 8 条 · 比例下限](条文补录101.lean#L39) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 15 条 · 过半数](条文补录101.lean#L52) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 17 条 · 过半数](条文补录101.lean#L68) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 19 条 · 过半数](条文补录101.lean#L95) · [第 20 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 22 条 · 报告报送要求](条文补录2401.lean#L37) · [第 24 条 · 义务](行为规范001.lean#L31) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 31 条 · 义务](行为规范001.lean#L35) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 33 条 · 并列行为核对](条文补录2301.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 36 条 · 并列行为核对](条文补录2301.lean#L26) · [第 37 条 · 主体许可行为](条文补录901.lean#L51) · [第 38 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 39 条 · 主体权利行使](条文补录901.lean#L64) · [第 40 条 · 并列义务](条文补录401.lean#L41) · [第 41 条 · 及时办理](条文补录1201.lean#L26) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 阶段义务](条文补录501.lean#L41) · [第 46 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 48 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 49 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 52 条 · 数量下限](条文补录101.lean#L110) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 56 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 60 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 61 条 · 登记备案要求](条文补录2401.lean#L50) · [第 62 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 63 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 65 条 · 分句条件义务](条文补录601.lean#L66) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 67 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 68 条 · 主体许可行为](条文补录901.lean#L77) · [第 69 条 · 条件义务](条文补录401.lean#L54) · [第 70 条 · 义务](行为规范001.lean#L39) · [第 73 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 74 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 75 条 · 过半数](条文补录101.lean#L122) · [第 78 条 · 过半数](条文补录101.lean#L136) · [第 79 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 80 条 · 公告发布主体](条文补录2201.lean#L90) · [第 81 条 · 及时办理](条文补录1201.lean#L39) · [第 83 条 · 施行日](条文补录001.lean#L67) |
| [昌吉回族自治州全民参与公益活动条例](原文/昌吉回族自治州全民参与公益活动条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 职责分工事项](条文补录801.lean#L11) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 12 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [第 13 条 · 清单权利适用](条文补录2001.lean#L13) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 任一情形](条文补录001.lean#L80) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 18 条 · 普遍禁止](条文补录701.lean#L14) · [第 19 条 · 普遍禁止](条文补录701.lean#L27) · [第 20 条 · 主体许可行为](条文补录901.lean#L90) · [第 22 条 · 义务](行为规范001.lean#L50) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 义务](行为规范001.lean#L58) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 26 条 · 义务](行为规范001.lean#L62) · [第 27 条 · 鼓励事项](条文补录1501.lean#L40) · [第 28 条 · 义务](行为规范001.lean#L66) · [第 29 条 · 鼓励事项](条文补录1501.lean#L54) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 32 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 33 条 · 施行日](条文补录001.lean#L98) |
| [昌吉回族自治州北庭故城遗址保护条例](原文/昌吉回族自治州北庭故城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a) | 27 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L73) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L77) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 鼓励事项](条文补录1501.lean#L68) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 义务](行为规范001.lean#L81) · [第 21 条 · 义务](行为规范001.lean#L85) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 23 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 26 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 27 条 · 施行日](条文补录14201.lean#L70) |
| [昌吉回族自治州城乡规划条例](原文/昌吉回族自治州城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e) | 58 | [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 义务履行逐份记录核对](条文补录14806.lean#L12) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 组织实施主体](条文补录2201.lean#L103) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 11 条 · 分项义务](条文补录301.lean#L36) · [第 12 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 15 条 · 日数余量](条文补录001.lean#L111) · [第 16 条 · 日数余量](条文补录001.lean#L125) · [第 17 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 义务](行为规范001.lean#L92) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 周期办理](条文补录1201.lean#L52) · [第 22 条 · 单项禁止记录核对](条文补录14801.lean#L12) · [第 23 条 · 制定编制主体](条文补录2201.lean#L116) · [第 24 条 · 阶段义务](条文补录501.lean#L54) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 26 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 28 条 · 依规办理核对](条文补录3801.lean#L12) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 31 条 · 条件义务](条文补录401.lean#L80) · [第 32 条 · 期限余量](数值规则.lean#L24) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 34 条 · 阶段义务](条文补录501.lean#L67) · [第 35 条 · 义务](行为规范001.lean#L96) · [第 36 条 · 任一情形](条文补录001.lean#L140) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 38 条 · 条件义务](条文补录401.lean#L93) · [第 39 条 · 阶段义务](条文补录501.lean#L80) · [第 40 条 · 义务](行为规范001.lean#L100) · [第 41 条 · 主体许可行为](条文补录901.lean#L103) · [第 42 条 · 条件许可行为](条文补录901.lean#L116) · [第 43 条 · 分句条件义务](条文补录601.lean#L131) · [第 44 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 45 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [第 48 条 · 数量下限](条文补录101.lean#L150) · [第 49 条 · 倍数罚款](条文补录101.lean#L161) · [第 50 条 · 责令改正主体](条文补录2201.lean#L129) · [第 51 条 · 责令事项核对](条文补录2601.lean#L12) · [第 53 条 · 倍数罚款](条文补录101.lean#L175) · [第 55 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 56 条 · 刑事责任分支](条文补录14807.lean#L13) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 58 条 · 施行日](条文补录14201.lean#L126) |
| [昌吉回族自治州天山天池风景名胜区保护管理条例](原文/昌吉回族自治州天山天池风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 分项义务](条文补录301.lean#L59) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 鼓励事项](条文补录1501.lean#L96) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 12 条 · 规划方案核对](条文补录1401.lean#L39) · [第 13 条 · 及时办理](条文补录1201.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L107) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 禁止行为](条文补录001.lean#L156) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 并列时效核对](条文补录2301.lean#L54) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 29 条 · 施行日](条文补录14201.lean#L140) |
