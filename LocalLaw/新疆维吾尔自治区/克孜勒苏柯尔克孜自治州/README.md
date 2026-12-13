# 克孜勒苏柯尔克孜自治州地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **330 条**，0 件条数待核。已开始 10 件，含 282 条规则和 9 条施行日。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [克孜勒苏柯尔克孜自治州乡村环境治理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2)

索引公布日 2020-12-18，施行日 2021-01-01。

> 第七条　任何单位和个人都有义务维护乡村环境治理成果，有权劝阻、举报影响乡村环境治理的行为。
> 县级以上人民政府有关主管部门应当在本行政区域建立投诉举报制度，设立举报信箱，公布投诉电话和其他联系方式，及时查处影响乡村环境治理的行为。

[第 7 条 · 第二款 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。将投诉举报机制、举报信箱、联系方式公开及及时查处作为主管部门的并列义务。 -/
def complaintAdministration (system mailbox phone otherContact promptHandling : Bool) : Bool :=
  system && mailbox && phone && otherContact && promptHandling

theorem complaint_phone_required (system mailbox otherContact promptHandling : Bool) :
    complaintAdministration system mailbox false otherContact promptHandling = false := by
  simp [complaintAdministration]

example : complaintAdministration true true true true true = true := by decide
example : complaintAdministration true true true false true = false := by decide
```

</details>

> 第十一条　县（市）人民政府自然资源主管部门组织编制村庄规划，应当明确乡村环境治理内容，经本级人民政府批准后实施。

[第 11 条 · 村庄规划内容和批准程序 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄规划内容和批准程序。将明确乡村环境治理内容、获本级人民政府批准且批准先于实施作为两项要求。 -/
def villagePlanImplementation
    (environmentContent sameLevelApproval approvalBeforeImplementation : Bool) : Bool :=
  environmentContent && sameLevelApproval && approvalBeforeImplementation

theorem approval_must_precede_implementation (content approved : Bool) :
    villagePlanImplementation content approved false = false := by
  cases content <;> cases approved <;> decide

example : villagePlanImplementation true true true = true := by decide
example : villagePlanImplementation true false true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758)

按索引 2025-04-23 公布版本，2025-05-01 施行。

> 第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 35 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [克孜勒苏柯尔克孜自治州人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5)

索引公布日 2025-04-23，施行日 2025-05-01。

> 第三条　自治州人民代表大会议事活动坚持以人民为中心，发展全过程人民民主，实行民主集中制原则，充分发扬民主，集体行使职权。

[第 3 条 · 集体行使职权 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体行使职权。议事活动中的职权由自治州人民代表大会集体行使。 -/
def collectiveExerciseCompliant (democracyDeliberated collectiveExercise : Bool) : Bool :=
  democracyDeliberated && collectiveExercise

theorem individualExerciseFails (democracyDeliberated : Bool) :
    collectiveExerciseCompliant democracyDeliberated false = false := by
  simp [collectiveExerciseCompliant]

example : collectiveExerciseCompliant true true = true := by decide
example : collectiveExerciseCompliant true false = false := by decide
```

</details>

> 第十三条　主席团第一次会议分两个阶段举行，第一阶段会议由自治州人民代表大会常务委员会主任召集并主持，推选主席团常务主席；第二阶段会议由推选出的主席团常务主席主持。

[第 13 条 · 主席团第一次会议的阶段、召集与主持 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团第一次会议的阶段、召集与主持。第一阶段由自治州人大常委会主任召集和主持，并推选主席团常务主席。第二阶段由推选出的常务主席主持。 -/
def firstPresidiumMeetingCompliant
    (directorConvened directorChaired executiveChairsElected electedChairChaired : Bool) : Bool :=
  directorConvened && directorChaired && executiveChairsElected && electedChairChaired

theorem secondStageRequiresElectedChair (convened chaired elected : Bool) :
    firstPresidiumMeetingCompliant convened chaired elected false = false := by
  simp [firstPresidiumMeetingCompliant]

example : firstPresidiumMeetingCompliant true true true true = true := by decide
example : firstPresidiumMeetingCompliant true true true false = false := by decide
```

</details>

> 第三十五条　自治州国民经济和社会发展计划、自治州预算经自治州人民代表大会批准后，在执行过程中必须作部分调整的，自治州人民政府应当将调整方案提请自治州人民代表大会常务委员会审查和批准。

[第 35 条 · 已经批准的计划或预算在执行中必须部分调整时的提请程序 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已经批准的计划或预算在执行中必须部分调整时的提请程序。自治州人民政府应向自治州人大常委会提请审查和批准调整方案。 -/
def adjustmentFilingCompliant
    (approved implementing partialAdjustmentRequired requestedReview requestedApproval : Bool) :
    Bool :=
  !(approved && implementing && partialAdjustmentRequired) ||
    (requestedReview && requestedApproval)

theorem reviewRequestAloneInsufficient :
    adjustmentFilingCompliant true true true true false = false := by decide

example : adjustmentFilingCompliant true true true true true = true := by decide
example : adjustmentFilingCompliant true true true false true = false := by decide
```

</details>

> 第五十八条　自治州人民代表大会选举产生的自治州人民代表大会常务委员会组成人员，自治州人民政府州长、副州长，自治州监察委员会主任，自治州中级人民法院院长，自治州人民检察院检察长，自治州出席自治区人民代表大会代表，通过的自治州人民代表大会专门委员会组成人员，以自治州人民代表大会公告形式予以公布。

[第 58 条 · 所列选举和通过事项的公布形式 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列选举和通过事项的公布形式。所列选举结果及通过的专门委员会组成人员均以自治州人民代表大会公告公布。 -/
inductive PublicationMatter where
  | standingCommitteeMember | governor | deputyGovernor | supervisionCommissionDirector
  | intermediateCourtPresident | chiefProcurator | regionalCongressDelegate
  | specialCommitteeMember | other
  deriving DecidableEq

def article58PublicationRequired : PublicationMatter → Bool
  | .other => false
  | _ => true

def article58PublicationCompliant (matter : PublicationMatter)
    (publishedByCongressAnnouncement : Bool) : Bool :=
  !article58PublicationRequired matter || publishedByCongressAnnouncement

theorem governorElectionRequiresCongressAnnouncement :
    article58PublicationCompliant .governor false = false := by decide

example : article58PublicationCompliant .specialCommitteeMember true = true := by decide
example : article58PublicationCompliant .regionalCongressDelegate false = false := by decide
```

</details>

> 第六十一条　自治州人民代表大会会议使用国家通用语言文字和柯尔克孜、维吾尔语言文字。

[第 61 条 · 大会会议使用的三种语言文字 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会会议使用的三种语言文字。会议使用国家通用语言文字、柯尔克孜语言文字和维吾尔语言文字。 -/
def meetingLanguagesCompliant (nationalCommon kirgiz uyghur : Bool) : Bool :=
  nationalCommon && kirgiz && uyghur

theorem meetingUsesBothNamedMinorityLanguages (nationalCommon kirgiz uyghur : Bool)
    (compliant : meetingLanguagesCompliant nationalCommon kirgiz uyghur = true) :
    kirgiz = true ∧ uyghur = true := by
  cases nationalCommon <;> cases kirgiz <;> cases uyghur <;>
    simp_all [meetingLanguagesCompliant]

example : meetingLanguagesCompliant true true true = true := by decide
example : meetingLanguagesCompliant true false true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州城市供热管理条例](https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da)

索引公布日 2022-08-24，施行日 2022-10-01。

> 第九条　州、县（市）人民政府住房和城乡建设主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划，组织编制本行政区域城市供热专项规划，报本级人民政府批准后组织实施。
> 经批准的城市供热专项规划，任何单位和个人不得擅自变更；确需变更的，应当依法报原批准机关批准。

[第 9 条 · 经批准的城市供热专项规划变更 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的城市供热专项规划变更。确需变更已经批准的专项规划时，应依法报原批准机关批准。 -/
def heatingPlanChange (necessary submittedLawfully originalAuthorityApproved : Bool) :
    Bool :=
  necessary && submittedLawfully && originalAuthorityApproved

theorem other_authority_cannot_approve_heating_plan_change (submittedLawfully : Bool) :
    heatingPlanChange true submittedLawfully false = false := by
  cases submittedLawfully <;> rfl

example : heatingPlanChange true true true = true := rfl
example : heatingPlanChange false true true = false := rfl
```

</details>

> 第三十二条　具备分户控制条件的热用户可以在每年9月15日前申请停热或者恢复用热。供热企业应当办理相应手续，不得设置限制条件拒绝办理停热或者恢复用热手续。
> 办理停热的热用户应当在供热期开始前向供热企业交纳供热设施运行基础费，供热设施运行基础费不得超过应交纳热费的50％。

[第 32 条 · 停热或恢复申请及停热基础费 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停热或恢复申请及停热基础费。具备分户控制条件的热用户可在九月十五日前提出申请。办理停热的，基础费应在供热期开始前交纳，金额不超过应交热费的一半。 -/
def eligibleHeatingServiceApplication (individualControl : Bool) (month day : Nat) :
    Bool :=
  individualControl && (decide (month < 9) || (decide (month = 9) && decide (day < 15)))

def compliantSuspendedHeatingBaseFee (paidBeforeHeatingSeason : Bool)
    (baseFee requiredHeatingFee : Nat) : Bool :=
  paidBeforeHeatingSeason && decide (2 * baseFee ≤ requiredHeatingFee)

theorem half_heating_charge_meets_base_fee_cap (baseFee : Nat) :
    compliantSuspendedHeatingBaseFee true baseFee (2 * baseFee) = true := by
  simp [compliantSuspendedHeatingBaseFee]

example : eligibleHeatingServiceApplication true 9 14 = true := by decide
example : eligibleHeatingServiceApplication true 9 15 = false := by decide
example : compliantSuspendedHeatingBaseFee true 50 100 = true := by decide
example : compliantSuspendedHeatingBaseFee true 51 100 = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e)

索引公布日 2024-08-13，施行日 2024-08-13。

> 第十三条　社会投资建设的公共停车场、专用停车场，其所有权人可以自行经营管理，也可以委托专业停车场管理单位进行经营管理。
> 政府投资建设的公共停车场、路内停车泊位应当纳入公共资源交易目录，通过招投标等方式确定经营主体。

[第 13 条 · 政府投资停车设施的经营主体确定 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资停车设施的经营主体确定。政府投资建设的公共停车场、路内停车泊位应纳入公共资源交易目录并通过招投标等方式确定经营主体 -/
inductive ParkingKind where
  | publicLot | dedicatedLot | onStreet
  deriving DecidableEq

def publicResourceProcedureApplies (governmentFunded : Bool) (kind : ParkingKind) : Prop :=
  governmentFunded = true ∧ (kind = .publicLot ∨ kind = .onStreet)

def publicResourceProcedureMet (governmentFunded : Bool) (kind : ParkingKind)
    (listed operatorSelectedByTransaction : Bool) : Prop :=
  publicResourceProcedureApplies governmentFunded kind →
    listed = true ∧ operatorSelectedByTransaction = true

theorem publicParkingNeedsDirectory :
    ¬ publicResourceProcedureMet true .publicLot false true := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide

example : publicResourceProcedureMet true .onStreet true true := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide
example : ¬ publicResourceProcedureMet true .onStreet true false := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide
```

</details>

> 第十四条　机动车停放服务费根据不同停车场的性质和特点，分别实行政府指导价和市场调节价。
> 实行政府指导价的，由县（市）人民政府发展和改革部门根据定价权限，会同相关部门制定差别化的停车服务收费标准，报本级人民政府批准后公布实施。
> 实行市场调节价的，由停车场经营者依照价格相关法律、法规，根据市场规律和合理盈利原则确定收费标准，并在醒目位置公示。市场监管部门应当加强监督管理。

[第 14 条 · 政府指导价的收费标准公布实施 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府指导价的收费标准公布实施。政府指导价由县（市）发展和改革部门依定价权限会同相关部门制定差别化标准，经本级政府批准后公布实施 -/
def guidedRateReady (withinAuthority jointlySetDifferentiatedRate approved : Bool) : Bool :=
  withinAuthority && jointlySetDifferentiatedRate && approved

theorem guidedRateRequiresApproval (withinAuthority jointlySetDifferentiatedRate : Bool) :
    guidedRateReady withinAuthority jointlySetDifferentiatedRate false = false := by
  cases withinAuthority <;> cases jointlySetDifferentiatedRate <;> decide

example : guidedRateReady true true true = true := by decide
example : guidedRateReady true false true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e)

索引公布日 2025-10-27，施行日 2025-12-01。

> 第七条　自治州、县（市）人民政府住房和城乡建设主管部门应当会同相关部门，依法编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。

[第 7 条 · 发展规划的批准、实施与备案 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展规划的批准、实施与备案。以批准与组织实施的事件先后顺序及向上一级燃气管理部门备案的状态核验规划流程。 -/
def developmentPlanProcedureMet
    (approvalStep implementationStep : Nat) (filedWithSuperiorGasDepartment : Bool) : Prop :=
  approvalStep < implementationStep ∧ filedWithSuperiorGasDepartment = true

theorem filingDoesNotCurePrematureImplementation
    (approvalStep implementationStep : Nat) (premature : implementationStep ≤ approvalStep) :
    ¬ developmentPlanProcedureMet approvalStep implementationStep true := by
  intro met
  exact (Nat.not_lt_of_ge premature) met.1

example : developmentPlanProcedureMet 1 2 true := by
  unfold developmentPlanProcedureMet
  decide
example : ¬ developmentPlanProcedureMet 1 2 false := by
  unfold developmentPlanProcedureMet
  decide
```

</details>

> 第二十条　县（市）人民政府应当建立燃气救助资金，对优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体，可以给予燃气费用补助，具体办法由县（市）人民政府制定。

[第 20 条 · 燃气费用补助的对象范围 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气费用补助的对象范围。以优抚对象、低保家庭和其他特殊困难群体三类之一判断是否属于可以给予费用补助的对象。 -/
def withinSubsidyRecipientScope
    (preferentialTreatment minimumLivingAllowance otherSpecialHardship : Bool) : Bool :=
  preferentialTreatment || minimumLivingAllowance || otherSpecialHardship

theorem otherSpecialHardshipSuffices (preferentialTreatment minimumLivingAllowance : Bool) :
    withinSubsidyRecipientScope preferentialTreatment minimumLivingAllowance true = true := by
  simp [withinSubsidyRecipientScope]

example : withinSubsidyRecipientScope false false true = true := by decide
example : withinSubsidyRecipientScope false false false = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州绿色矿山建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05)

索引公布日 2024-08-13，施行日 2024-08-13。

> 第八条　新建矿山在采矿权出让时应当将相关绿色矿山建设要求和违约责任纳入出让合同，生产矿山在办理采矿权延续、变更手续时，应当明确绿色矿山建设达标时限和要求。

[第 8 条 · 生产矿山采矿权的延续与变更 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产矿山采矿权的延续与变更。生产矿山办理采矿权延续或变更时，应明确绿色矿山建设达标时限和要求。 -/
def productionMineMustSpecifyDeadlineAndRequirements
    (producingMine renewal change : Bool) : Bool :=
  producingMine && (renewal || change)

theorem changeAloneTriggersProductionMineDuty (producingMine : Bool) :
    productionMineMustSpecifyDeadlineAndRequirements producingMine false true = producingMine := by
  cases producingMine <;> rfl

example : productionMineMustSpecifyDeadlineAndRequirements true true false = true := by decide
example : productionMineMustSpecifyDeadlineAndRequirements true false false = false := by decide
```

</details>

> 第十三条　矿山企业应当落实矿山环境生态修复及边开采、边修复等相关要求，执行矿山开发利用、生态修复、环境保护等方案，按照国家、自治区有关规定，足额计提和规范使用矿山地质环境治理恢复基金。
> 矿山企业应当定期向矿山所在地县级以上自然资源主管部门报告上一年度矿山地质环境治理恢复基金的设立、提取、使用及《矿山地质环境保护与土地复垦方案》执行等情况，并录入全国矿业权人勘查开采信息管理系统。

[第 13 条 · 上一年度情况的报告和录入 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上一年度情况的报告和录入。矿山企业应定期向矿山所在地县级以上自然资源主管部门报告上一年度基金设立、提取、使用和保护与土地复垦方案执行等情况，并录入全国矿业权人勘查开采信息管理系统。 -/
def annualReportingComplies
    (periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered fundUseCovered
      planImplementationCovered enteredInNationalSystem : Bool) : Bool :=
  periodicReportToCompetentDepartment && fundEstablishmentCovered && fundWithdrawalsCovered && fundUseCovered &&
    planImplementationCovered && enteredInNationalSystem

theorem missingSystemEntryFails
    (periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered fundUseCovered
      planImplementationCovered : Bool) :
    annualReportingComplies periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered
      fundUseCovered planImplementationCovered false = false := by
  simp [annualReportingComplies]

example : annualReportingComplies true true true true true true = true := by decide
example : annualReportingComplies true true false true true true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c)

索引公布日 2026-06-10，施行日 2026-07-01。

> 第八条　用人单位应当按照国家和自治区相关法律、法规的规定以及合同约定，按时足额支付农民工工资。
> 用人单位与农民工依法解除或者终止劳动关系的，应当在解除或者终止劳动关系时一次性付清农民工工资。

[第 8 条 · 依法解除或终止农民工劳动关系时的工资结清 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法解除或终止农民工劳动关系时的工资结清。劳动关系依法解除或终止时，用人单位应当一次性付清农民工工资。 -/
inductive EmploymentEnd where
  | lawfulRescission | lawfulTermination
  | other

def finalWageRequirementMet (event : EmploymentEnd)
    (paidAtEnd paidInOnePayment paidInFull : Bool) : Bool :=
  match event with
  | .lawfulRescission | .lawfulTermination =>
    paidAtEnd && paidInOnePayment && paidInFull
  | .other => true

theorem lateSettlementFails :
    finalWageRequirementMet .lawfulTermination false true true = false := rfl

example : finalWageRequirementMet .lawfulRescission true true true = true := rfl
example : finalWageRequirementMet .lawfulRescission true false true = false := rfl
example : finalWageRequirementMet .lawfulTermination true true false = false := rfl
```

</details>

> 第十二条　自治州、县（市）人民政府应当建立健全农民工工资保障应急周转金制度。
> 用人单位一时难以支付拖欠的农民工工资或者欠薪逃匿的，自治州、县（市）人民政府及时动用应急周转金，先行垫付部分工资或者基本生活费，帮助解决被拖欠工资农民工的临时生活困难。
> 对已经垫付的应急周转金，自治州、县（市）人民政府应当依法向拖欠农民工工资的用人单位进行追偿。

[第 12 条 · 农民工欠薪应急周转金的先行垫付和追偿 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农民工欠薪应急周转金的先行垫付和追偿。欠薪暂时难以支付或欠薪逃匿时，政府及时动用周转金先行垫付部分工资或基本生活费。对已垫付的周转金依法向欠薪用人单位追偿。 -/
def wageAdvanceRequired (wagesOverdue temporarilyUnable employerAbsconded : Bool) : Bool :=
  wagesOverdue && (temporarilyUnable || employerAbsconded)

def recoveryRequired (wagesOverdue advancePaid : Bool) : Bool :=
  wagesOverdue && advancePaid

theorem abscondingTriggersAdvance (temporarilyUnable : Bool) :
    wageAdvanceRequired true temporarilyUnable true = true := by
  cases temporarilyUnable <;> rfl

example : wageAdvanceRequired true true false = true := rfl
example : wageAdvanceRequired true false false = false := rfl
example : recoveryRequired true true = true := rfl
example : recoveryRequired true false = false := rfl
```

</details>

> 第十七条　本条例自2026年7月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904)

索引公布日 2023-12-26，施行日 2023-12-26。

> 第十二条　自治州和有关县（市）人民政府及其有关部门应当建立阿图什无花果品牌运营管理制度，完善品牌培育、推介、保护机制，依法保护阿图什无花果地理标志保护产品，加强阿图什无花果区域公用品牌建设，引导和扶持生产经营主体培育企业品牌和产品品牌，对获得国内外有机标准、全球良好农业规范GAP标准、区域公用品牌等认证的阿图什无花果生产经营主体，给予补助或者奖励。

[第 12 条 · 认证补助或奖励 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认证补助或奖励。相关人民政府及其部门对获列明认证的阿图什无花果生产经营主体给予补助或奖励 -/
def owesCertifiedProducerSupport
    (figOperator organic gap regionalBrand otherRecognized : Bool) : Bool :=
  figOperator && (organic || gap || regionalBrand || otherRecognized)

theorem gapCertificationTriggersSupport (organic regionalBrand otherRecognized : Bool) :
    owesCertifiedProducerSupport true organic true regionalBrand otherRecognized = true := by
  cases organic <;> rfl

example : owesCertifiedProducerSupport true false false true false = true := by decide
example : owesCertifiedProducerSupport true false false false false = false := by decide
```

</details>

> 第十八条　自治州和有关县（市）人民政府应当将促进阿图什无花果产业发展经费列入财政预算，加大资本引入，统筹利用相关资金，支持无花果产业发展。
> 鼓励金融机构在信贷、投资等方面对无花果生产经营主体给予支持，鼓励保险机构根据无花果产业发展需要开发保险品种，扩大无花果产业保险覆盖面。

[第 18 条 · 第一款政府财政安排 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府财政安排。自治州和有关县（市）人民政府须将产业发展经费列入财政预算，加大资本引入并统筹利用相关资金 -/
def satisfiesFigFundingDuties
    (autonomousPrefecture relevantCountyOrCity budgeted capitalIncreased fundsCoordinated : Bool) : Bool :=
  !(autonomousPrefecture || relevantCountyOrCity) ||
    (budgeted && capitalIncreased && fundsCoordinated)

theorem coveredBudgetRequiresAppropriation (capitalIncreased fundsCoordinated : Bool) :
    satisfiesFigFundingDuties true false false capitalIncreased fundsCoordinated = false := by
  rfl

example : satisfiesFigFundingDuties false true true true true = true := by decide
example : satisfiesFigFundingDuties false true false true true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定](https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069)

索引公布日 2024-12-18，施行日 2025-01-01。

> 第三条　任何单位和个人有权对违反餐饮服务业环境污染防治的行为进行投诉和举报。接到投诉或者举报的部门，应当按照管理权限及时进行查处，并将处理结果告知投诉人或者举报人。

[第 3 条 · 投诉或举报的部门处理与反馈 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉或举报的部门处理与反馈。接到投诉或举报的部门，应按照管理权限及时查处，并将处理结果告知投诉人或者举报人。 -/
def complaintHandlingCompliant (complaintReceived reportReceived withinAuthority
    timely notified : Bool) : Prop :=
  (complaintReceived = true ∨ reportReceived = true) →
    withinAuthority = true ∧ timely = true ∧ notified = true

theorem unnotifiedReportFailsHandling {complaintReceived withinAuthority timely : Bool} :
    ¬ complaintHandlingCompliant complaintReceived true withinAuthority timely false := by
  intro compliant
  exact Bool.noConfusion (compliant (Or.inr rfl)).2.2

example : complaintHandlingCompliant true false true true true := by
  unfold complaintHandlingCompliant
  decide

example : ¬ complaintHandlingCompliant true false true false true := by
  unfold complaintHandlingCompliant
  decide
```

</details>

> 第四条　餐饮服务业发展规划，应当符合环境功能区和污染防治要求，推进餐饮服务场所与居民住宅楼分离，建设相对独立的餐饮服务场所集聚经营区。
> 具备条件的餐饮服务场所集聚经营区，应当建设专门的油烟集中处理设施。

[第 4 条 · 餐饮服务业发展规划的要求 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮服务业发展规划的要求。餐饮服务业发展规划应当符合环境功能区和污染防治要求，推进餐饮服务场所与居民住宅楼分离，并建设相对独立的集聚经营区。 -/
def cateringPlanCompliant (zoning pollutionPrevention promotesSeparation
    buildsIndependentCluster : Bool) : Prop :=
  zoning = true ∧ pollutionPrevention = true ∧ promotesSeparation = true ∧
    buildsIndependentCluster = true

theorem planMeetsBothEnvironmentalRequirements
    {zoning pollutionPrevention promotesSeparation buildsIndependentCluster : Bool}
    (plan : cateringPlanCompliant zoning pollutionPrevention promotesSeparation
      buildsIndependentCluster) : zoning = true ∧ pollutionPrevention = true :=
  ⟨plan.1, plan.2.1⟩

example : cateringPlanCompliant true true true true := by
  unfold cateringPlanCompliant
  decide

example : ¬ cateringPlanCompliant true true false true := by
  unfold cateringPlanCompliant
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [克孜勒苏柯尔克孜自治州乡村环境治理条例](原文/克孜勒苏柯尔克孜自治州乡村环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2) | 41 | [7](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L11) · [11](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L27) |
| [克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例](原文/克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 13 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 21 条 · 报告报送要求](条文补录2401.lean#L11) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 23 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 24 条 · 日数余量](条文补录001.lean#L29) · [第 25 条 · 分句条件义务](条文补录601.lean#L14) · [第 26 条 · 听取职责核对](条文补录2801.lean#L26) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 决定审批主体](条文补录2201.lean#L12) · [第 30 条 · 决定审批主体](条文补录2201.lean#L25) · [第 31 条 · 决定审批主体](条文补录2201.lean#L38) · [第 32 条 · 条件许可行为](条文补录901.lean#L25) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 34 条 · 报告报送要求](条文补录2401.lean#L24) · [35](克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 36 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 38 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 39 条 · 可选决策程序](条文补录3101.lean#L40) · [第 40 条 · 可选决策程序](条文补录3101.lean#L54) · [第 41 条 · 可选办理方式](条文补录3101.lean#L68) · [第 42 条 · 日数余量](条文补录001.lean#L42) · [第 43 条 · 条件义务](条文补录401.lean#L15) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 45 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 48 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 49 条 · 日数余量](条文补录001.lean#L55) · [第 50 条 · 办理程度核对](条文补录2501.lean#L13) · [第 51 条 · 阶段义务](条文补录501.lean#L15) · [第 52 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 53 条 · 报告报送要求](条文补录2401.lean#L37) · [第 54 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 55 条 · 公示公开要求](条文补录2401.lean#L50) · [第 56 条 · 过半数](条文补录101.lean#L13) · [第 57 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 58 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 59 条 · 及时办理](条文补录1201.lean#L13) · [第 60 条 · 日数余量](条文补录001.lean#L69) · [第 61 条 · 义务](行为规范001.lean#L12) · [第 62 条 · 条件义务](条文补录401.lean#L28) · [第 63 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 65 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 66 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 67 条 · 施行日](条文补录14201.lean#L14) |
| [克孜勒苏柯尔克孜自治州人民代表大会议事规则](原文/克孜勒苏柯尔克孜自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [3](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L11) · [第 4 条 · 决定审批主体](条文补录2201.lean#L51) · [第 5 条 · 比例下限](条文补录101.lean#L26) · [第 6 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 7 条 · 可选行为记录](条文补录9901.lean#L12) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 过半数](条文补录101.lean#L40) · [第 11 条 · 组织职责核对](条文补录2801.lean#L39) · [第 12 条 · 过半数](条文补录101.lean#L54) · [13](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L26) · [第 14 条 · 过半数](条文补录101.lean#L82) · [第 15 条 · 报告报送要求](条文补录2401.lean#L63) · [第 16 条 · 决定审批主体](条文补录2201.lean#L64) · [第 17 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 分句条件义务](条文补录601.lean#L27) · [第 20 条 · 条件许可行为](条文补录901.lean#L38) · [第 21 条 · 决定审批主体](条文补录2201.lean#L77) · [第 22 条 · 办理程度核对](条文补录2501.lean#L39) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 30 条 · 并列行为核对](条文补录2301.lean#L12) · [第 31 条 · 数量上限](条文补录101.lean#L101) · [第 32 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L12) · [35](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L42) · [第 36 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 38 条 · 主体许可行为](条文补录901.lean#L51) · [第 39 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 40 条 · 阶段义务](条文补录501.lean#L41) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 42 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 43 条 · 登记备案要求](条文补录2401.lean#L76) · [第 44 条 · 条件义务](条文补录401.lean#L54) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 48 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 49 条 · 条件义务](条文补录401.lean#L67) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 51 条 · 主体许可行为](条文补录901.lean#L64) · [第 52 条 · 条件义务](条文补录401.lean#L80) · [第 53 条 · 义务](行为规范001.lean#L19) · [第 54 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 55 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 56 条 · 可选行为记录](条文补录9901.lean#L31) · [第 57 条 · 过半数](条文补录101.lean#L114) · [58](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L59) · [第 59 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 60 条 · 及时办理](条文补录1201.lean#L26) · [61](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L84) · [第 62 条 · 行使条件与完整事项](条文补录2101.lean#L77) · [第 63 条 · 施行日](条文补录001.lean#L82) |
| [克孜勒苏柯尔克孜自治州城市供热管理条例](原文/克孜勒苏柯尔克孜自治州城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14025.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14019.lean#L10) · [第 5 条 · 机构身份与职责记录](条文补录14019.lean#L28) · [第 6 条 · 机构身份与应办事项记录](条文补录14019.lean#L46) · [第 7 条 · 机构身份与应办事项记录](条文补录14019.lean#L64) · [第 8 条 · 机构身份与应办事项记录](条文补录14019.lean#L82) · [9](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14019.lean#L100) · [第 11 条 · 适用语境与履行义务](条文补录14025.lean#L28) · [第 12 条 · 适用语境与履行义务](条文补录14025.lean#L45) · [第 13 条 · 主语或事项与履行记录](条文补录14010.lean#L12) · [第 14 条 · 机构身份与应办事项记录](条文补录14019.lean#L118) · [第 15 条 · 转引依据与办理记录](条文补录14016.lean#L10) · [第 16 条 · 按项核对办理规定](条文补录14012.lean#L12) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 20 条 · 限定方式与履行义务](条文补录14025.lean#L62) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 22 条 · 指定主体共同办理的核对](条文补录14017.lean#L10) · [第 23 条 · 指定主体实际经办的核对](条文补录14017.lean#L27) · [第 24 条 · 适用语境与履行义务](条文补录14025.lean#L79) · [第 25 条 · 赔偿和致损归属核对](条文补录14008.lean#L11) · [第 26 条 · 履行时间限定核对](条文补录14003.lean#L10) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 29 条 · 机构身份与应办事项记录](条文补录14019.lean#L136) · [第 30 条 · 同句分段核对义务与义务](条文补录14020.lean#L12) · [第 31 条 · 转引依据与办理记录](条文补录14016.lean#L26) · [32](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L28) · [第 33 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 34 条 · 逐项禁止与行为发生核对](条文补录14018.lean#L12) · [第 35 条 · 责令限期改正事项核对](条文补录14009.lean#L11) · [第 36 条 · 责令事项及前提核对](条文补录14008.lean#L29) · [第 37 条 · 处分对象及认定核对](条文补录14008.lean#L47) · [第 38 条 · 转引依据与办理记录](条文补录14016.lean#L42) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 40 条 · 施行日](条文补录14201.lean#L28) |
| [克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例](原文/克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L29) · [第 2 条 · 排除适用与事项核对](条文补录14005.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录14010.lean#L30) · [第 4 条 · 机构身份与应办事项记录](条文补录14019.lean#L154) · [第 5 条 · 指定主体实际经办的核对](条文补录14017.lean#L44) · [第 6 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录14025.lean#L96) · [第 8 条 · 并列工作原则逐项记录](条文补录14022.lean#L12) · [第 9 条 · 工作措施与目标分列核对](条文补录14021.lean#L12) · [第 10 条 · 适用语境与履行义务](条文补录14025.lean#L113) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L172) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [13](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L11) · [14](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L41) · [第 15 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 16 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 18 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 19 条 · 处分对象及认定核对](条文补录14008.lean#L65) · [第 20 条 · 转引依据与办理记录](条文补录14016.lean#L58) · [第 21 条 · 施行日](条文补录14201.lean#L42) |
| [克孜勒苏柯尔克孜自治州燃气管理条例](原文/克孜勒苏柯尔克孜自治州燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e) | 23 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 机构身份与应办事项记录](条文补录14019.lean#L190) · [第 4 条 · 指定主体实际经办的核对](条文补录14017.lean#L61) · [第 5 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 6 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [7](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L208) · [第 10 条 · 正向行为及其限定核对](条文补录14023.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 13 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 15 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 16 条 · 适用语境与禁止行为](条文补录14025.lean#L130) · [第 17 条 · 指定主体实际经办的核对](条文补录14017.lean#L78) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 19 条 · 分句条件义务](条文补录14006.lean#L14) · [20](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L33) · [第 21 条 · 处分对象及认定核对](条文补录14008.lean#L83) · [第 22 条 · 转引依据与办理记录](条文补录14016.lean#L74) · [第 23 条 · 施行日](条文补录14201.lean#L59) |
| [克孜勒苏柯尔克孜自治州绿色矿山建设促进条例](原文/克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L26) · [第 3 条 · 并列工作原则逐项记录](条文补录14022.lean#L29) · [第 4 条 · 适用语境与履行义务](条文补录14025.lean#L147) · [第 5 条 · 机构身份与应办事项记录](条文补录14019.lean#L226) · [第 6 条 · 机构身份与职责记录](条文补录14019.lean#L244) · [第 7 条 · 机构身份与应办事项记录](条文补录14019.lean#L262) · [8](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L280) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L298) · [第 12 条 · 机构身份与应办事项记录](条文补录14019.lean#L316) · [13](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L27) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 15 条 · 机构身份与应办事项记录](条文补录14019.lean#L334) · [第 16 条 · 指定主体实际经办的核对](条文补录14017.lean#L95) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 18 条 · 适用语境与履行义务](条文补录14025.lean#L164) · [第 19 条 · 适用语境与履行义务](条文补录14025.lean#L181) · [第 20 条 · 机构身份与应办事项记录](条文补录14019.lean#L352) · [第 21 条 · 工作措施与目标分列核对](条文补录14021.lean#L31) · [第 22 条 · 完整前件与适用依据分支](条文补录14007.lean#L11) · [第 23 条 · 同句分段核对权利与义务](条文补录14020.lean#L30) · [第 24 条 · 处分对象及认定核对](条文补录14008.lean#L101) · [第 25 条 · 转引依据与办理记录](条文补录14016.lean#L90) · [第 26 条 · 施行日](条文补录14201.lean#L73) |
| [克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例](原文/克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L41) · [第 3 条 · 主语或事项与履行记录](条文补录14010.lean#L48) · [第 4 条 · 机构身份与应办事项记录](条文补录14019.lean#L370) · [第 5 条 · 可选行为及其限定核对](条文补录14023.lean#L28) · [第 6 条 · 指定主体实际经办的核对](条文补录14017.lean#L112) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [8](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L388) · [第 10 条 · 完整前件与指定办理分支](条文补录14007.lean#L28) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L406) · [12](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L35) · [第 13 条 · 义务中的两项关联记录](条文补录14013.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14025.lean#L198) · [第 15 条 · 列明手段与对应事项核对](条文补录14014.lean#L11) · [第 16 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [17](施行日期.lean#L1) |
| [克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例](原文/克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L56) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14015.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14025.lean#L215) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录14025.lean#L232) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L424) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 主语或事项与履行记录](条文补录14010.lean#L66) · [12](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14019.lean#L442) · [第 14 条 · 适用语境与履行义务](条文补录14025.lean#L249) · [第 15 条 · 适用语境与履行义务](条文补录14025.lean#L266) · [第 16 条 · 适用语境与履行义务](条文补录14025.lean#L283) · [第 17 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [18](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L27) · [第 19 条 · 处分对象及认定核对](条文补录14008.lean#L119) · [第 20 条 · 处罚条件及认定核对](条文补录14008.lean#L137) · [第 21 条 · 施行日](条文补录14201.lean#L90) |
| [克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定](原文/克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069) | 11 | [第 1 条 · 地域边界与适用事项比对](条文补录14024.lean#L71) · [第 2 条 · 指定主体实际经办的核对](条文补录14017.lean#L129) · [3](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L11) · [4](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L34) · [第 5 条 · 完整前件与应办分支](条文补录14007.lean#L45) · [第 6 条 · 同句分段核对义务与禁止](条文补录14020.lean#L48) · [第 7 条 · 同一记录可选事项核对](条文补录14004.lean#L11) · [第 8 条 · 机构身份与应办事项记录](条文补录14019.lean#L460) · [第 9 条 · 机构身份与禁止事项记录](条文补录14019.lean#L478) · [第 10 条 · 转引依据与办理记录](条文补录14016.lean#L106) · [第 11 条 · 施行日](条文补录14201.lean#L107) |
