# 徐州市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 63 件**　共归档 63 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 2,564 / 2,564 个可计条号，其中 2,501 条涉及具体规则，另有 63 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [徐州市云龙湖风景名胜区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939)

国家库快照版本 4028abcc61277793016127c8564d0939。

> 第六条　风景区规划的编制和审批按照国务院《风景名胜区条例》的规定执行。风景区规划经批准后应当向社会公布。
> 经批准的风景区规划不得擅自修改。确需修改的，由风景区管理机构会同市城乡规划主管部门提出修改建议，征求相关区人民政府、相关单位、公众和专家意见，经市人民政府同意后，依法报请批准或者备案。

[第 6 条 · 第二款已批准规划确需修改时的报请前步骤 · 查看 Lean 形式化](徐州市云龙湖风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款已批准规划确需修改时的报请前步骤。必要修改由风景区管理机构会同市城乡规划主管部门提出修改建议，征求相关区人民政府、相关单位、公众及专家意见，并取得市人民政府同意，再依法报请批准或备案。 -/
def planRevisionReadyForSubmission
    (necessary jointProposal districtConsulted unitsConsulted publicConsulted
      expertsConsulted municipalConsent : Bool) : Bool :=
  necessary && jointProposal && districtConsulted && unitsConsulted &&
    publicConsulted && expertsConsulted && municipalConsent

theorem planRevisionRequiresPublicConsultation :
    planRevisionReadyForSubmission true true true true false true true = false := by decide

example : planRevisionReadyForSubmission true true true true true true true = true := by decide
example : planRevisionReadyForSubmission true true true true true true false = false := by decide
```

</details>

> 第二十七条　在风景区内从事下列活动应当经风景区管理机构审核后，依法办理相关审批手续：
> （一）设置户外广告；
> （二）举办大型游乐促销；
> （三）进行影视拍摄；
> （四）新增石刻；
> （五）开展水上训练比赛；
> （六）其他影响生态和景观的活动。

[第 27 条 · 风景区内列举及兜底活动的审批前置程序 · 查看 Lean 形式化](徐州市云龙湖风景名胜区条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区内列举及兜底活动的审批前置程序。设置户外广告、举办大型游乐促销、进行影视拍摄、新增石刻、开展水上训练比赛，以及其他影响生态和景观的活动，均须先经风景区管理机构审核，再依法办理相关审批手续。 -/
inductive Activity
  | outdoorAdvertising
  | largeRecreationPromotion
  | filming
  | newStoneInscription
  | waterTrainingCompetition
  | other (affectsEcologyAndLandscape : Bool)

def requiresScenicActivityReview (inScenicArea : Bool) (activity : Activity) : Bool :=
  inScenicArea && match activity with
    | .other affectsEcologyAndLandscape => affectsEcologyAndLandscape
    | _ => true

def scenicActivityProcedureCompliant
    (inScenicArea : Bool) (activity : Activity) (reviewBeforeApproval lawfullyApproved : Bool) : Bool :=
  !requiresScenicActivityReview inScenicArea activity || (reviewBeforeApproval && lawfullyApproved)

theorem scenicFilmingRequiresReviewAndApproval :
    requiresScenicActivityReview true .filming = true := by decide

example : scenicActivityProcedureCompliant true .filming true true = true := by decide
example : scenicActivityProcedureCompliant true .filming false true = false := by decide
example : requiresScenicActivityReview true (.other true) = true := by decide
example : requiresScenicActivityReview true (.other false) = false := by decide
```

</details>

> 第二十九条　公安机关道路交通管理部门可以根据风景区道路和客流量的具体情况，对机动车、非机动车采取限制通行、禁止通行等措施，并提前向社会公告。

[第 29 条 · 全文 · 查看 Lean 形式化](徐州市云龙湖风景名胜区条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。交管机关考虑道路与客流，可限制或禁止车辆通行并提前公告。 -/
def scenicTrafficRestriction29 (trafficPolice scenicRoadConditions crowdConsidered motorVehicle nonMotorVehicle announcedInAdvance : Bool) : Bool := trafficPolice && scenicRoadConditions && crowdConsidered && (motorVehicle || nonMotorVehicle) && announcedInAdvance
theorem scenicTrafficRestriction29Positive : scenicTrafficRestriction29 true true true false true true = true := rfl
example : scenicTrafficRestriction29 true true true false true true = true := rfl
example : scenicTrafficRestriction29 true true true false true false = false := rfl
```

</details>

### [徐州市人大常委会关于办理市人大代表建议、批评和意见的办法](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655)

索引公布日 2024-12-09，施行日 2025-02-01。

> 第二条　本办法所称建议、批评和意见包括：代表在市人民代表大会会议期间提出的建议、批评和意见；代表在市人民代表大会闭会期间提出的建议、批评和意见。

[第 2 条 · 代表建议、批评和意见的提出期间 · 查看 Lean 形式化](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见的提出期间。市人大代表在会议期间或者闭会期间提出的建议、批评和意见均纳入办法 -/
inductive SubmissionPeriod where
  | inSession | betweenSessions | outsideCityCongressCalendar

def coveredSubmission (isCityDeputy isSuggestionCriticismOrOpinion : Bool)
    (period : SubmissionPeriod) : Bool :=
  isCityDeputy && isSuggestionCriticismOrOpinion &&
    match period with
    | .inSession | .betweenSessions => true
    | .outsideCityCongressCalendar => false

theorem coveredDuringOrBetweenSessions :
    coveredSubmission true true .inSession = true ∧
    coveredSubmission true true .betweenSessions = true := by decide

example : coveredSubmission true true .betweenSessions = true := by decide
example : coveredSubmission false true .inSession = false := by decide
```

</details>

> 第十三条　承办单位应当按照下列规定办理代表建议、批评和意见：
> （一）符合法律、法规和政策规定，有条件解决的问题，应当及时解决并明确答复代表；
> （二）应当解决但受客观条件限制一时难以解决的问题，应当如实向代表说明情况，并明确办理时限，积极采取措施解决，在妥善解决后再答复代表；
> （三）不符合法律、法规和政策规定，确实不能解决的问题，应当向代表说明原因，作出解释。

[第 13 条 · 受客观条件限制暂难解决的事项 · 查看 Lean 形式化](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受客观条件限制暂难解决的事项。应当如实说明情况、明确办理时限、积极采取措施，并在妥善解决后再作答复。 -/
def delayedResolutionCompliant
    (explainedTruthfully statedDeadline acted repliedAfterResolution : Bool) : Bool :=
  explainedTruthfully && statedDeadline && acted && repliedAfterResolution

theorem delayedResolutionNeedsDeadline (explainedTruthfully acted repliedAfterResolution : Bool) :
    delayedResolutionCompliant explainedTruthfully false acted repliedAfterResolution = false := by
  cases explainedTruthfully <;> rfl

example : delayedResolutionCompliant true true true true = true := rfl
example : delayedResolutionCompliant true true true false = false := rfl
```

</details>

> 第二十条　市人民政府、市中级人民法院、市人民检察院和市人民代表大会常务委员会代表工作机构每年向市人民代表大会常务委员会报告代表建议、批评和意见的办理情况。

[第 20 条 · 向市人大常委会年度报告办理情况 · 查看 Lean 形式化](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向市人大常委会年度报告办理情况。市人民政府、市中级人民法院、市人民检察院和市人大常委会代表工作机构每年负有报告义务 -/
inductive ReportingBody where
  | cityGovernment | intermediateCourt | cityProcuratorate | deputyWorkOffice | other

inductive Recipient where
  | cityStandingCommittee | other

def annualHandlingReportRequired (body : ReportingBody) (recipient : Recipient) : Bool :=
  match body, recipient with
  | .cityGovernment, .cityStandingCommittee
  | .intermediateCourt, .cityStandingCommittee
  | .cityProcuratorate, .cityStandingCommittee
  | .deputyWorkOffice, .cityStandingCommittee => true
  | _, _ => false

theorem fourBodiesReportAnnually :
    annualHandlingReportRequired .cityGovernment .cityStandingCommittee = true ∧
    annualHandlingReportRequired .intermediateCourt .cityStandingCommittee = true ∧
    annualHandlingReportRequired .cityProcuratorate .cityStandingCommittee = true ∧
    annualHandlingReportRequired .deputyWorkOffice .cityStandingCommittee = true := by decide

example : annualHandlingReportRequired .intermediateCourt .cityStandingCommittee = true := by decide
example : annualHandlingReportRequired .cityGovernment .other = false := by decide
```

</details>

> 第二十一条　市人民代表大会常务委员会、市人民政府对办理代表建议、批评和意见工作成绩显著的单位或者个人按照规定予以表彰、奖励。
> 对不认真办理代表建议、批评和意见的单位和个人，应当予以通报批评。
> 对提出建议、批评和意见的代表进行刁难、威胁、打击报复的，由所在单位或者上级机关责令改正，对直接负责的主管人员和其他责任人员依法给予处分，构成犯罪的，依法追究刑事责任。

[第 21 条 · 对提出意见的代表实施刁难、威胁或打击报复 · 查看 Lean 形式化](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对提出意见的代表实施刁难、威胁或打击报复。任一种行为都触发责令改正，构成犯罪时另依法追究刑事责任。 -/
def retaliationConsequences
    (obstructed threatened retaliated constitutesCrime : Bool) : Bool × Bool :=
  let misconduct := obstructed || threatened || retaliated
  (misconduct, misconduct && constitutesCrime)

theorem retaliationTriggersCorrection (constitutesCrime : Bool) :
    retaliationConsequences false false true constitutesCrime = (true, constitutesCrime) := rfl

example : retaliationConsequences false true false false = (true, false) := rfl
example : retaliationConsequences false false false true = (false, false) := rfl
```

</details>

### [徐州市人民代表大会常务委员会执法检查办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1)

索引公布日 2009-08-05。

> 第十条　执法检查组应当通过报纸、网站或者其他新闻媒体向社会公开执法检查事项和执法检查组联系方式，征求公众的意见和建议。

[第 10 条 · 向社会公开并征求意见 · 查看 Lean 形式化](徐州市人民代表大会常务委员会执法检查办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向社会公开并征求意见。执法检查组应通过报纸、网站或者其他新闻媒体公开检查事项及联系方式，并征求公众意见和建议 -/
def inspectionNoticeOK (newspaper website otherNewsMedia publishesSubject publishesContact
    seeksPublicInput : Bool) : Bool :=
  (newspaper || website || otherNewsMedia) && publishesSubject && publishesContact && seeksPublicInput

theorem inspectionNoticeRequiresContact (newspaper website otherNewsMedia publishesSubject
    seeksPublicInput : Bool) :
    inspectionNoticeOK newspaper website otherNewsMedia publishesSubject false seeksPublicInput = false := by
  simp [inspectionNoticeOK]

example : inspectionNoticeOK false true false true true true = true := by decide
example : inspectionNoticeOK true false false true false true = false := by decide
```

</details>

> 第十八条　市人民政府、市中级人民法院或者市人民检察院应当在收到审议意见后三个月内，由其办事机构将研究处理情况征求市人大常委会有关工作机构意见后，向常委会提出报告。必要时，主任会议可以决定提请常委会审议，或者由常委会组织跟踪检查；常委会也可以委托常委会有关工作机构组织跟踪检查。

[第 18 条 · 研究处理情况报告的期限及意见征求 · 查看 Lean 形式化](徐州市人民代表大会常务委员会执法检查办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研究处理情况报告的期限及意见征求。市政府、市中级法院或市检察院的办事机构须在收到审议意见后三个月内向常委会报告，并事先征求常委会有关工作机构意见 -/
def responseReportOK (elapsedMonths : Nat) (consultedBeforeReport : Bool) : Bool :=
  decide (elapsedMonths ≤ 3) && consultedBeforeReport

theorem responseInFourthMonthIsLate (consulted : Bool) :
    responseReportOK 4 consulted = false := by
  simp [responseReportOK]

example : responseReportOK 3 true = true := by decide
example : responseReportOK 2 false = false := by decide
```

</details>

### [徐州市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275)

索引公布日 2025-06-10，施行日 2025-06-10。

> 第二十四条　业主委员会是业主大会的执行机构，由业主大会选举产生，并以其选举产生之日为成立日期。
> 业主委员会由主任、副主任及委员组成，每届任期三至五年，可以连选连任。业主委员会由五至十一人单数组成，具体人数、任期由业主大会议事规则确定。

[第 24 条 · 业主委员会人数和每届任期 · 查看 Lean 形式化](徐州市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会人数和每届任期。业主委员会由五至十一人单数组成，每届任期三至五年。 -/
def committeeSizeAndTermValid (members years : Nat) : Bool :=
  decide (5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 ∧
    3 ≤ years ∧ years ≤ 5)

theorem sevenMemberCommitteeWithinTermBounds (years : Nat)
    (minTerm : 3 ≤ years) (maxTerm : years ≤ 5) :
    committeeSizeAndTermValid 7 years = true := by
  unfold committeeSizeAndTermValid
  exact decide_eq_true (by exact ⟨by decide, by decide, by decide, minTerm, maxTerm⟩)

example : committeeSizeAndTermValid 11 5 = true := by decide
example : committeeSizeAndTermValid 10 5 = false := by decide
example : committeeSizeAndTermValid 11 6 = false := by decide
```

</details>

> 第六十七条　在已设立物业专项维修资金账户的住宅物业管理区域，业主未交存物业专项维修资金或者分户账物业专项维修资金余额不足首期交存额百分之三十的，应当按照国家、省和本市的相关规定及时补交或者续交。

[第 67 条 · 已设立物业专项维修资金账户的住宅物业管理区域 · 查看 Lean 形式化](徐州市住宅物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已设立物业专项维修资金账户的住宅物业管理区域。未交存或分户账余额不足首期交存额百分之三十的，应及时补交或者续交。 -/
def maintenanceContributionDue (accountEstablished hasDeposited : Bool)
    (balance initialAmount : Nat) : Bool :=
  accountEstablished &&
    (!hasDeposited || decide (100 * balance < 30 * initialAmount))

theorem exactThirtyPercentDoesNotTriggerTopUp (balance initialAmount : Nat)
    (threshold : 100 * balance = 30 * initialAmount) :
    maintenanceContributionDue true true balance initialAmount = false := by
  simp [maintenanceContributionDue, threshold]

example : maintenanceContributionDue true true 29 100 = true := by decide
example : maintenanceContributionDue true true 30 100 = false := by decide
example : maintenanceContributionDue true false 30 100 = true := by decide
example : maintenanceContributionDue false false 0 100 = false := by decide
```

</details>

### [徐州市停车场管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75)

索引公布日 2018-08-07，施行日 2018-10-01。

> 第十八条　政府全额投资建设的公共停车场，经验收合格后，纳入城市管理行政主管部门管理。
> 政府全额投资建设的公共停车场和道路停车泊位，纳入年度市政基础设施建设和运行维护管理计划。
> 单独新建的公共停车场，在不改变用地性质、不减少停车泊位的前提下，可以配建附属商业设施，其面积不超过停车场建筑面积的百分之二十。

[第 18 条 · 第三款单独新建公共停车场附属商业设施 · 查看 Lean 形式化](徐州市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款单独新建公共停车场附属商业设施。不改变用地性质、不减少停车泊位时，附属商业设施建筑面积最多为停车场建筑面积的百分之二十，两个面积按同一计量单位表示 -/
def accessoryCommerceAllowed (landUseUnchanged spacesNotReduced : Bool)
    (commercialArea parkingBuildingArea : Nat) : Bool :=
  landUseUnchanged && spacesNotReduced && decide (5 * commercialArea ≤ parkingBuildingArea)

theorem commercialAreaAtOneFifthAllowed (commercialArea : Nat) :
    accessoryCommerceAllowed true true commercialArea (5 * commercialArea) = true := by
  simp [accessoryCommerceAllowed]

example : accessoryCommerceAllowed true true 21 100 = false := by decide
example : accessoryCommerceAllowed true true 20 100 = true := by decide
example : accessoryCommerceAllowed true false 10 100 = false := by decide
```

</details>

> 第二十三条　公共停车场经营管理者不提供合法票据、未实施有效收费（价格）公示或者超过价格主管部门规定的标准收取停车费的，机动车停放者有权拒付停车费。

[第 23 条 · 公共停车场停车费拒付权 · 查看 Lean 形式化](徐州市停车场管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场停车费拒付权。经营管理者缺少合法票据、没有有效收费公示或收费超标准时，机动车停放者有权拒付 -/
def mayRefusePublicParkingFee (legitimateReceipt effectivePriceNotice excessCharge : Bool) : Bool :=
  !legitimateReceipt || !effectivePriceNotice || excessCharge

theorem excessChargeAloneAllowsRefusal :
    mayRefusePublicParkingFee true true true = true := by decide

example : mayRefusePublicParkingFee true false false = true := by decide
example : mayRefusePublicParkingFee false true false = true := by decide
example : mayRefusePublicParkingFee true true false = false := by decide
```

</details>

### [徐州市公共体育设施条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f)

索引公布日 2014-07-31。

> 第十条　配套建设的公共体育设施应当与主体工程同时设计、同时施工、同时投入使用。

[第 10 条 · 配套建设三个阶段的同步要求 · 查看 Lean 形式化](徐州市公共体育设施条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套建设三个阶段的同步要求。配套公共体育设施须与主体工程同时设计、同时施工、同时投入使用。 -/
def supportingFacilitySynchronized (design construction opening : Bool) : Bool :=
  design && (construction && opening)

theorem supportingFacilityRequiresAllStagesSynchronized (design construction opening : Bool) :
    supportingFacilitySynchronized design construction opening = true ↔
      design = true ∧ construction = true ∧ opening = true := by
  simp [supportingFacilitySynchronized]

example : supportingFacilitySynchronized true true true = true := by decide
example : supportingFacilitySynchronized true true false = false := by decide
```

</details>

> 第十六条　机关、学校、社会团体以及其他企事业单位的内部体育设施应当在不影响工作、教学、生产秩序的前提下创造条件向社会开放。

[第 16 条 · 内部体育设施开放的前提 · 查看 Lean 形式化](徐州市公共体育设施条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部体育设施开放的前提。相关单位在不影响工作、教学和生产秩序的前提下，应为内部体育设施向社会开放创造条件。 -/
def mustPreparePublicOpening (coveredOrganization workAffected teachingAffected productionAffected : Bool) : Bool :=
  coveredOrganization && (!workAffected && (!teachingAffected && !productionAffected))

theorem internalFacilityOpeningPreconditions (work teaching production : Bool) :
    mustPreparePublicOpening true work teaching production = true ↔
      work = false ∧ teaching = false ∧ production = false := by
  simp [mustPreparePublicOpening]

example : mustPreparePublicOpening true false false false = true := by decide
example : mustPreparePublicOpening true false true false = false := by decide
example : mustPreparePublicOpening false false false false = false := by decide
```

</details>

### [徐州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9)

索引公布日 2023-01-31，施行日 2023-03-01。

> 第十一条　个人申请养犬的，应当向其住所地的县（市、区）公安部门提出书面申请，并符合下列条件：
> （一）有完全民事行为能力；
> （二）有单独的住房；
> （三）与所在住宅小区物业服务企业签订了遵守小区养犬公约的协议，或者与住所地社区居民委员会签订了养犬责任书；
> （四）所养犬只符合本条例第十条有关犬只数量、品种、标准的规定。

[第 11 条 · 个人申请的条件与文书 · 查看 Lean 形式化](徐州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人申请的条件与文书。书面申请提交住所地的县级公安部门，申请人须有完全民事行为能力、单独住房、两项替代文书至少一项，犬只须符合第十条要求。 -/
def personalDogApplication
    (writtenToLocalPolice fullCapacity separateHome propertyAgreement
      communityUndertaking conformingDog : Bool) : Bool :=
  writtenToLocalPolice && fullCapacity && separateHome &&
    (propertyAgreement || communityUndertaking) && conformingDog

theorem eitherUndertakingSuffices (propertyAgreement communityUndertaking : Bool) :
    personalDogApplication true true true propertyAgreement communityUndertaking true =
      (propertyAgreement || communityUndertaking) := by
  cases propertyAgreement <;> cases communityUndertaking <;> decide

example : personalDogApplication true true true false true true = true := by decide
example : personalDogApplication true true true true false true = true := by decide
example : personalDogApplication true true true false false true = false := by decide
```

</details>

> 第十四条　外来人员携带犬只进入本市的，应当持有免疫证明。
> 外来人员不得携带大型犬和烈性犬进入本市重点管理区，经依法批准的除外。
> 外来人员携带小型观赏犬进入本市超过一个月的，应当办理养犬登记。

[第 14 条 · 外来人员携小型观赏犬的登记 · 查看 Lean 形式化](徐州市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外来人员携小型观赏犬的登记。外来人员携小型观赏犬入市超过一个月须登记。以是否超过一个月作为已核定的期限事实。 -/
def visitorDogRegistrationRequired
    (visitorEnteredWithDog smallCompanionDog longerThanOneMonth : Bool) : Bool :=
  visitorEnteredWithDog && smallCompanionDog && longerThanOneMonth

theorem visitorRegistrationUsesStrictThreshold (longerThanOneMonth : Bool) :
    visitorDogRegistrationRequired true true longerThanOneMonth = longerThanOneMonth := by
  rfl

example : visitorDogRegistrationRequired true true true = true := by decide
example : visitorDogRegistrationRequired true true false = false := by decide
example : visitorDogRegistrationRequired true false true = false := by decide
```

</details>

> 第三十六条　未按本条例规定对犬只进行狂犬病等疾病免疫的，由农业农村部门依照《中华人民共和国动物防疫法》的有关规定处理。

[第 36 条 · 行政处分主体 · 查看 Lean 形式化](徐州市养犬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分主体。未履行犬只免疫行政义务，由农业农村部门依动物防疫法处理。 -/
def dogImmunizationEnforcement36 (dog requiredImmunizationOmitted agricultureDepartment animalEpidemicLaw : Bool) : Bool := dog && requiredImmunizationOmitted && agricultureDepartment && animalEpidemicLaw
theorem dogImmunizationEnforcement36Positive : dogImmunizationEnforcement36 true true true true = true := rfl
example : dogImmunizationEnforcement36 true true true true = true := rfl
example : dogImmunizationEnforcement36 true true false true = false := rfl
```

</details>

### [徐州市农业机械安全监督管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b)

索引公布日 2020-01-15，施行日 2020-03-01。

> 第十条　拖拉机、联合收割机驾驶（操作）人，应当接受有资质的农业机械驾驶（操作）培训机构的专业技术培训，经农业农村部门考试合格，领取驾驶（操作）证后，方可驾驶（操作）相应的农业机械。
> 机动植保机械、机动脱粒机、饲料粉碎机、插秧机、铡草机、微耕机、粮食烘干机等其它危及人身财产安全的农业机械使用（操作）人应当接受农业机械生产者、销售者的专业技术培训后，方可操作使用相应的农业机械。

[第 10 条 · 农业机械驾驶操作资格 · 查看 Lean 形式化](徐州市农业机械安全监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械驾驶操作资格。分别核对拖拉机与联合收割机的培训、考试、领证要求，以及其他危及人身财产安全的农业机械的培训要求 -/
def tractorOrCombineQualified
    (trainedByQualifiedInstitution passedAgricultureDepartmentExam
      receivedCorrespondingCertificate : Bool) : Bool :=
  trainedByQualifiedInstitution && passedAgricultureDepartmentExam &&
    receivedCorrespondingCertificate

def otherHazardousMachineQualified (trainedByProducer trainedBySeller : Bool) : Bool :=
  trainedByProducer || trainedBySeller

theorem tractorOrCombineRequiresCertificate (trained passed : Bool) :
    tractorOrCombineQualified trained passed false = false := by
  cases trained <;> cases passed <;> rfl

example : tractorOrCombineQualified true true true = true ∧
    otherHazardousMachineQualified false true = true := by decide
example : tractorOrCombineQualified true true false = false ∧
    otherHazardousMachineQualified false false = false := by decide
```

</details>

> 第二十条　农业机械在田间、场院等道路外停放或者作业过程中发生的事故，由农业农村部门负责处理；在道路上发生的交通事故，由公安交通管理部门负责处理，农业农村部门予以协助。
> 农业农村部门在处理农业机械事故时，对可能灭失或者以后难以取得的证据，可以依法先行登记保存。
> 农业机械事故的处理按照国家和省有关规定执行。

[第 20 条 · 事故处理分工与证据登记保存 · 查看 Lean 形式化](徐州市农业机械安全监督管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故处理分工与证据登记保存。区分道路交通事故和道路外停放或作业事故的处理机关，道路交通事故由农业农村部门协助处理；农业农村部门处理农机事故时可依法先行登记保存有灭失或者日后取证困难风险的证据 -/
inductive AccidentContext where
  | offRoadWhileParkedOrWorking
  | roadTraffic
  deriving DecidableEq

inductive HandlingDepartment where
  | agricultureAndRuralAffairs
  | publicSecurityTrafficManagement
  deriving DecidableEq

def accidentDepartment : AccidentContext → HandlingDepartment
  | .offRoadWhileParkedOrWorking => .agricultureAndRuralAffairs
  | .roadTraffic => .publicSecurityTrafficManagement

def agricultureAssists : AccidentContext → Bool
  | .offRoadWhileParkedOrWorking => false
  | .roadTraffic => true

def evidencePreservationRisk (mayBeLost difficultToObtainLater : Bool) : Bool :=
  mayBeLost || difficultToObtainLater

theorem difficultToObtainEvidenceMeetsRiskCondition (mayBeLost : Bool) :
    evidencePreservationRisk mayBeLost true = true := by
  cases mayBeLost <;> rfl

example : accidentDepartment .roadTraffic = .publicSecurityTrafficManagement ∧
    agricultureAssists .roadTraffic = true ∧ evidencePreservationRisk false true = true := by decide

example : accidentDepartment .offRoadWhileParkedOrWorking = .agricultureAndRuralAffairs ∧
    evidencePreservationRisk false false = false := by decide
```

</details>

### [徐州市农村公路保护条例](https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72)

索引公布日 2023-01-31，施行日 2023-03-01。

> 第十四条　县（市）、铜山区、贾汪区人民政府应当合理设置卸（驳）载点。
> 对超载、违法超限运输的车辆，公安机关交通管理部门、交通运输主管部门应当责令承运人自行卸（驳）载超载、超限物品；拒不卸（驳）载的，可以组织代为卸（驳）载，所需费用由承运人承担。

[第 14 条 · 农村公路超载或违法超限运输的代为卸载条件 · 查看 Lean 形式化](徐州市农村公路保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路超载或违法超限运输的代为卸载条件。对超载或违法超限运输车辆应责令承运人自行卸载或驳载，承运人拒绝依法责令的自行卸载或驳载时可组织代为实施，费用由承运人承担。 -/
def SubstituteUnloadingPermitted
    (overloaded unlawfullyOverLimit refusedOrderedUnloading : Bool) : Prop :=
  (overloaded = true ∨ unlawfullyOverLimit = true) ∧ refusedOrderedUnloading = true

theorem refusalAllowsSubstituteUnloadingForTransportViolation
    (overloaded unlawfullyOverLimit refusedOrderedUnloading : Bool)
    (refused : refusedOrderedUnloading = true) :
    SubstituteUnloadingPermitted overloaded unlawfullyOverLimit refusedOrderedUnloading ↔
      overloaded = true ∨ unlawfullyOverLimit = true := by
  simp [SubstituteUnloadingPermitted, refused]

example : SubstituteUnloadingPermitted false true true := by
  unfold SubstituteUnloadingPermitted
  decide

example : ¬ SubstituteUnloadingPermitted true false false := by
  unfold SubstituteUnloadingPermitted
  decide
```

</details>

> 第二十三条　违反本条例规定，有下列行为之一的，各级人民政府及其交通运输主管部门应当按照管理权限对责任单位予以通报批评，责令限期整改；情节严重的，对其直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）未按照规定及时筹集农村公路管理、养护自筹资金的；
> （二）截留、挪用、挤占农村公路管理、养护资金的；
> （三）未按照规范要求进行管理、养护，造成农村公路严重损坏，影响安全通行，造成恶劣影响的。

[第 23 条 · 通报批评和限期整改所列的管理养护行为 · 查看 Lean 形式化](徐州市农村公路保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通报批评和限期整改所列的管理养护行为。未按规定及时筹集自筹资金或截留、挪用、挤占养护管理资金可触发该款。未按规范管理或养护的路径须同时造成农村公路严重损坏、影响安全通行并造成恶劣影响。 -/
def RuralRoadRectificationRequired
    (lateFunding improperFundHandling noncompliantMaintenance
      severeDamage impairedSafePassage adverseImpact : Bool) : Prop :=
  lateFunding = true ∨ improperFundHandling = true ∨
    (noncompliantMaintenance = true ∧ severeDamage = true ∧
      impairedSafePassage = true ∧ adverseImpact = true)

theorem maintenanceViolationRequiresAllListedConsequences
    (noncompliantMaintenance severeDamage impairedSafePassage adverseImpact : Bool) :
    RuralRoadRectificationRequired false false noncompliantMaintenance
        severeDamage impairedSafePassage adverseImpact ↔
      noncompliantMaintenance = true ∧ severeDamage = true ∧
        impairedSafePassage = true ∧ adverseImpact = true := by
  simp [RuralRoadRectificationRequired]

example : RuralRoadRectificationRequired false false true true true true := by
  unfold RuralRoadRectificationRequired
  decide

example : ¬ RuralRoadRectificationRequired false false true true true false := by
  unfold RuralRoadRectificationRequired
  decide

example : RuralRoadRectificationRequired false true false false false false := by
  unfold RuralRoadRectificationRequired
  decide
```

</details>

### [徐州市出租汽车客运条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709)

索引公布日 2025-12-08，施行日 2026-03-01。

> 第十四条　从事巡游车经营的个体经营者，应当取得从业资格证和巡游车车辆经营权，并有符合运营要求的车辆及配套设施设备。

[第 14 条 · 巡游车个体经营者条件 · 查看 Lean 形式化](徐州市出租汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡游车个体经营者条件。须取得从业资格证、巡游车车辆经营权，并有符合运营要求的车辆及配套设施设备。 -/
def individualCruisingRequirements
    (qualification operatingRight compliantVehicle compliantFacilities : Bool) : Bool :=
  qualification && operatingRight && compliantVehicle && compliantFacilities

theorem missingCruisingVehicleRight (qualification vehicle facilities : Bool) :
    individualCruisingRequirements qualification false vehicle facilities = false := by
  cases qualification <;> rfl

example : individualCruisingRequirements true true true true = true := by decide
example : individualCruisingRequirements true true true false = false := by decide
```

</details>

> 第二十七条　出租汽车在载客途中，经过依法设置的收费站点所支付的车辆通行费由乘客负担。

[第 27 条 · 全文 · 查看 Lean 形式化](徐州市出租汽车客运条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。载客中通过合法收费站支付的车辆通行费由乘客负担。 -/
def taxiRoadTollPassenger27 (taxi carryingPassenger legallyEstablishedTollStation tollPaid : Bool) : Bool := taxi && carryingPassenger && legallyEstablishedTollStation && tollPaid
theorem taxiRoadTollPassenger27Positive : taxiRoadTollPassenger27 true true true true = true := rfl
example : taxiRoadTollPassenger27 true true true true = true := rfl
example : taxiRoadTollPassenger27 true false true true = false := rfl
```

</details>

> 第三十九条　出租汽车客运经营者和驾驶员因服从统一调度，承担突发事件、抢险救灾以及其他应急运输任务产生的费用和造成的经济损失，依法给予补偿。

[第 39 条 · 全文 · 查看 Lean 形式化](徐州市出租汽车客运条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。运营者或驾驶员服从应急统一调度产生费用或经济损失依法补偿。 -/
def taxiEmergencyCompensation39 (operatorOrDriver unifiedDispatch emergencyTask expenses economicLoss : Bool) : Bool := operatorOrDriver && unifiedDispatch && emergencyTask && (expenses || economicLoss)
theorem taxiEmergencyCompensation39Positive : taxiEmergencyCompensation39 true true true false true = true := rfl
example : taxiEmergencyCompensation39 true true true false true = true := rfl
example : taxiEmergencyCompensation39 true false true false true = false := rfl
```

</details>

> 第四十七条　交通运输主管部门履职过程中，行政相对人应当提供或者确认自己准确的送达地址，并填写送达地址确认书。行政相对人拒绝提供自己的送达地址的，自然人以其户籍登记中的住所地或者经常居住地为送达地址；法人或者其他组织以其工商登记或者其他依法登记、备案的住所地为送达地址。

[第 47 条 · 送达地址确认及拒绝提供时的地址 · 查看 Lean 形式化](徐州市出租汽车客运条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 送达地址确认及拒绝提供时的地址。一般应提供或者确认准确送达地址并填写确认书。拒绝提供时，自然人采用户籍住所地或者经常居住地，法人或者其他组织采用工商登记或者其他依法登记、备案的住所地。 -/
inductive ServiceRecipient where
  | naturalPerson
  | organization

def confirmedServiceAddress (suppliedAccurate confirmedAccurate formFilled : Bool) : Bool :=
  (suppliedAccurate || confirmedAccurate) && formFilled

def refusalAddressAllowed (recipient : ServiceRecipient)
    (householdResidence habitualResidence businessRegisteredResidence
      otherLegallyRegisteredOrFiledResidence : Bool) : Bool :=
  match recipient with
  | .naturalPerson => householdResidence || habitualResidence
  | .organization => businessRegisteredResidence || otherLegallyRegisteredOrFiledResidence

theorem refusingOrganizationUsesRegisteredAddress
    (household habitual business otherRegistrationOrFiling : Bool) :
    refusalAddressAllowed .organization household habitual business otherRegistrationOrFiling =
      (business || otherRegistrationOrFiling) := rfl

example : confirmedServiceAddress false true true = true := by decide
example : confirmedServiceAddress true false false = false := by decide
example : refusalAddressAllowed .naturalPerson false true false false = true := by decide
example : refusalAddressAllowed .organization true true false false = false := by decide
```

</details>

### [徐州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3)

索引公布日 2024-04-03，施行日 2024-05-01。

> 第三十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案、对法规草案的说明及相关资料发给常务委员会组成人员。
> 常务委员会组成人员应当听取人民群众的意见和建议，参加统一组织的调研等活动，认真研究法规草案，做好审议发言准备。
> 常务委员会会议审议地方性法规案时，应当安排必要的时间，保证常务委员会组成人员充分发表意见。

[第 39 条 · 第一款审议材料送达期限 · 查看 Lean 形式化](徐州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款审议材料送达期限。列入常务委员会会议议程且无特殊情况时，法规草案及其说明和相关资料均应至少提前七日发给常务委员会组成人员 -/
def meetsOrdinaryDispatchDeadline
    (onStandingCommitteeAgenda specialCircumstances : Bool)
    (draftLeadDays explanationLeadDays materialsLeadDays : Nat) : Bool :=
  !(onStandingCommitteeAgenda && !specialCircumstances) ||
    (decide (7 ≤ draftLeadDays) && decide (7 ≤ explanationLeadDays) &&
      decide (7 ≤ materialsLeadDays))

theorem ordinaryDispatchNeedsSevenDaysForRelatedMaterials
    (draftLeadDays explanationLeadDays materialsLeadDays : Nat)
    (late : materialsLeadDays < 7) :
    meetsOrdinaryDispatchDeadline true false draftLeadDays explanationLeadDays
      materialsLeadDays = false := by
  simp [meetsOrdinaryDispatchDeadline, Nat.not_le_of_lt late]

example : meetsOrdinaryDispatchDeadline true false 7 7 7 = true := by decide
example : meetsOrdinaryDispatchDeadline true false 8 7 6 = false := by decide
example : meetsOrdinaryDispatchDeadline true true 6 6 6 = true := by decide
```

</details>

> 第五十二条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。

[第 52 条 · 主任会议终止审议裁量 · 查看 Lean 形式化](徐州市制定地方性法规条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任会议终止审议裁量。对已列入常务委员会会议审议的法规案，因重大分歧搁置审议满一年，或暂不付表决满一年且未再次列入议程时，主任会议可以决定终止并报告 -/
inductive ReviewInterruption where
  | shelvedOverMajorDisagreement
  | voteDeferred (relisted : Bool)

def terminationPermitted (enteredStandingCommitteeReview : Bool)
    (interruption : ReviewInterruption) (fullYears : Nat) : Bool :=
  enteredStandingCommitteeReview && decide (1 ≤ fullYears) &&
    match interruption with
    | .shelvedOverMajorDisagreement => true
    | .voteDeferred relisted => !relisted

theorem relistedDeferredBillCannotTerminateOnThatGround
    (enteredStandingCommitteeReview : Bool) (fullYears : Nat) :
    terminationPermitted enteredStandingCommitteeReview (.voteDeferred true) fullYears =
      false := by
  simp [terminationPermitted]

example : terminationPermitted true .shelvedOverMajorDisagreement 1 = true := by decide
example : terminationPermitted true (.voteDeferred false) 1 = true := by decide
example : terminationPermitted true (.voteDeferred false) 0 = false := by decide
example : terminationPermitted true (.voteDeferred true) 1 = false := by decide
```

</details>

### [徐州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a)

索引公布日 2025-04-11，施行日 2025-08-01。

> 第十五条　历史文化街区、名镇、名村、传统村落、历史建筑和文物保护单位应当依法设置相应的保护标志。
> 除国家或者省已设定统一式样的保护标志外，其他保护标志由市人民政府统一规定式样，由所在地的县（市、区）人民政府设置。
> 任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。

[第 15 条 · 保护标志式样与设置 · 查看 Lean 形式化](徐州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护标志式样与设置。国家或者省已设定统一式样时，排除市政府统一规定式样并由所在地县级政府设置的补充安排。 -/
def useLocalSignArrangement (listedProtectedSite nationalDesign provincialDesign : Bool) :
    Bool :=
  listedProtectedSite && !nationalDesign && !provincialDesign

theorem localSignArrangementRequiresNoSuperiorDesign
    (listedProtectedSite nationalDesign provincialDesign : Bool)
    (h : useLocalSignArrangement listedProtectedSite nationalDesign provincialDesign = true) :
    nationalDesign = false ∧ provincialDesign = false := by
  cases nationalDesign <;> cases provincialDesign <;> simp_all [useLocalSignArrangement]

example : useLocalSignArrangement true false false = true := rfl
example : useLocalSignArrangement true false true = false := rfl
```

</details>

> 第五十六条　负有历史文化名城保护监督管理职责的行政机关违法行使职权或者不作为，致使国家利益或者社会公共利益受到侵害的，检察机关可以督促其依法履行职责。
> 对自然人、法人或者非法人组织破坏历史文化遗产等损害国家利益或者社会公共利益的行为，检察机关和有关组织可以依法提起公益诉讼，市、县（市、区）人民政府及其相关部门应当予以支持或者配合。

[第 56 条 · 检察督促履职 · 查看 Lean 形式化](徐州市历史文化名城保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察督促履职。名城保护监督管理机关违法行使职权或者不作为，致国家利益或者社会公共利益受侵害的，检察机关可以督促其依法履职。 -/
def canUrgePerformance (responsibleAgency unlawfulExercise omission
    resultingHarmToStateInterest resultingHarmToPublicInterest : Bool) : Bool :=
  responsibleAgency && (unlawfulExercise || omission) &&
    (resultingHarmToStateInterest || resultingHarmToPublicInterest)

theorem procuratorialSupervisionRequiresResultingHarm
    (responsibleAgency unlawfulExercise omission : Bool) :
    canUrgePerformance responsibleAgency unlawfulExercise omission false false = false := by
  simp [canUrgePerformance]

example : canUrgePerformance true false true false true = true := rfl
example : canUrgePerformance true true false false false = false := rfl
```

</details>

### [徐州市地下水资源管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第七条　取用地下水的单位和个人，应当依法向水行政主管部门申请领取取水许可证。法律、法规规定不需要申请领取取水许可证的除外。

[第 7 条 · 地下水取用单位和个人的取水许可证申请义务及法定例外 · 查看 Lean 形式化](徐州市地下水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水取用单位和个人的取水许可证申请义务及法定例外。地下水取用者应依法向水行政主管部门申请领取取水许可证，法律、法规规定无需申请的情形除外 -/
def groundwaterPermitRule (takesGroundwater statutoryExemption appliedToWaterAuthority : Prop) : Prop :=
  takesGroundwater → ¬ statutoryExemption → appliedToWaterAuthority

theorem groundwaterPermit_application_required
    {takesGroundwater statutoryExemption appliedToWaterAuthority : Prop}
    (compliant : groundwaterPermitRule takesGroundwater statutoryExemption appliedToWaterAuthority)
    (takes : takesGroundwater) (noExemption : ¬ statutoryExemption) :
    appliedToWaterAuthority :=
  compliant takes noExemption

example : groundwaterPermitRule True True False :=
  fun _ noExemption => noExemption trivial

example : ¬ groundwaterPermitRule True False False := by
  intro h
  exact groundwaterPermit_application_required h trivial (fun hExemption => hExemption)
```

</details>

> 第十八条　报废、闲置或者施工未成的深井，所属单位应当向水行政主管部门办理注销取水许可手续，并按照规定采取封填措施，防止地下水污染。

[第 18 条 · 报废、闲置或者施工未成深井所属单位的注销和封填义务 · 查看 Lean 形式化](徐州市地下水资源管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报废、闲置或者施工未成深井所属单位的注销和封填义务。深井报废、闲置或施工未成时，所属单位须向水行政主管部门办理注销取水许可手续，并按规定封填 -/
def deepWellClosureRule
    (retired idle unfinished cancellationWithWaterAuthority sealedAsRequired : Prop) : Prop :=
  retired ∨ idle ∨ unfinished → cancellationWithWaterAuthority ∧ sealedAsRequired

theorem deepWell_closure_requires_both_steps
    {retired idle unfinished cancellationWithWaterAuthority sealedAsRequired : Prop}
    (h : deepWellClosureRule retired idle unfinished cancellationWithWaterAuthority sealedAsRequired)
    (status : retired ∨ idle ∨ unfinished) :
    cancellationWithWaterAuthority ∧ sealedAsRequired :=
  h status

example : deepWellClosureRule False True False True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ deepWellClosureRule True False False True False := by
  intro h
  exact (deepWell_closure_requires_both_steps h (Or.inl trivial)).2

example : ¬ deepWellClosureRule False False True False True := by
  intro h
  exact (deepWell_closure_requires_both_steps h (Or.inr (Or.inr trivial))).1
```

</details>

### [徐州市地名管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第二十条　市、县（市、区）民政部门应当对地名标志的设置、维护、更新进行检查监督，发现下列情形之一的，应当通知设置单位在三十日内完成设置、维护、更新：
> （一）未按照国家规定标准执行的；
> （二）使用非标准地名或者用字不规范的；
> （三）地名已更名，地名标志未改名称的；
> （四）锈蚀、破损、字迹模糊或者残缺不全的；
> （五）设置位置不当的。

[第 20 条 · 地名标志检查发现的问题 · 查看 Lean 形式化](徐州市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地名标志检查发现的问题。民政部门检查发现至少一项列明问题时，应通知设置单位在三十日内完成相关事项 -/
def nameSignNoticeDays (failsNationalStandard nonstandardNameOrText
    stillUsesOldName deterioratedOrIncomplete misplaced : Bool) : Option Nat :=
  if failsNationalStandard || nonstandardNameOrText || stillUsesOldName ||
      deterioratedOrIncomplete || misplaced then some 30 else none

theorem oldNameTriggersThirtyDayNotice (failsNationalStandard nonstandardNameOrText
    deterioratedOrIncomplete misplaced : Bool) :
    nameSignNoticeDays failsNationalStandard nonstandardNameOrText true
      deterioratedOrIncomplete misplaced = some 30 := by
  cases failsNationalStandard <;> cases nonstandardNameOrText <;> rfl

example : nameSignNoticeDays false false false true false = some 30 := rfl
example : nameSignNoticeDays false false false false false = none := rfl
```

</details>

> 第二十三条　经依法批准的地名为标准地名。

[第 23 条 · 全文 · 查看 Lean 形式化](徐州市地名管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。经依法批准的地名认定为标准地名。 -/
def standardPlaceName23 (placeName approved competentLegalProcess : Bool) : Bool := placeName && approved && competentLegalProcess
theorem standardPlaceName23Positive : standardPlaceName23 true true true = true := rfl
example : standardPlaceName23 true true true = true := rfl
example : standardPlaceName23 true true false = false := rfl
```

</details>

> 第二十四条　下列范围内应当使用标准地名：
> （一）地名标志、交通标志、广告牌匾等标识；
> （二）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；
> （三）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；
> （四）辞书等工具类以及教材教辅等学习类公开出版物；
> （五）向社会公开的地图；
> （六）法律、行政法规规定应当使用标准地名的其他情形。
> 鼓励、引导在前款规定范围外规范使用标准地名。

[第 24 条 · 标准地名的强制使用范围 · 查看 Lean 形式化](徐州市地名管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准地名的强制使用范围。区分不同使用场景，并判断其是否被列举或者由法律、行政法规规定 -/
inductive PlaceNameUse where
  | signage | publicPlatformInformation | officialDocumentOrCertificate
  | publicReferenceOrLearningPublication | map | other

def mustUseStandardPlaceName (use : PlaceNameUse)
    (mapPubliclyAvailable otherwiseRequiredByLawOrRegulation : Bool) : Bool :=
  otherwiseRequiredByLawOrRegulation || (match use with
    | .signage | .publicPlatformInformation | .officialDocumentOrCertificate
    | .publicReferenceOrLearningPublication => true
    | .map => mapPubliclyAvailable
    | .other => false)

theorem publicMapRequiresStandardName (otherwiseRequired : Bool) :
    mustUseStandardPlaceName .map true otherwiseRequired = true := by
  cases otherwiseRequired <;> rfl

example : mustUseStandardPlaceName .other false true = true := rfl
example : mustUseStandardPlaceName .map false false = false := rfl
```

</details>

### [徐州市城乡供水条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d)

索引公布日 2015-10-10。

> 第十六条　市、县人民政府应当提出饮用水水源保护区（包括一级保护区、二级保护区）和准保护区划定方案，经批准后向社会公布。
> 市、县人民政府应当建立健全保护饮用水水源的部门联动、协作和重大事项会商机制。

[第 16 条 · 市、县政府的饮用水水源保护区划定和协作义务 · 查看 Lean 形式化](徐州市城乡供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县政府的饮用水水源保护区划定和协作义务。市、县政府应提出包括一级、二级和准保护区的划定方案，批准后向社会公布，并建立健全部门联动、协作和重大事项会商机制 -/
def waterSourceProtectionPlan
    (proposedPrimary proposedSecondary proposedBuffer approved publiclyAnnounced
      interagencyLinkage cooperation majorMatterConsultation : Prop) : Prop :=
  (proposedPrimary ∧ proposedSecondary ∧ proposedBuffer) ∧
  (approved → publiclyAnnounced) ∧
  (interagencyLinkage ∧ cooperation ∧ majorMatterConsultation)

theorem approved_protection_plan_obligations
    {proposedPrimary proposedSecondary proposedBuffer approved publiclyAnnounced
      interagencyLinkage cooperation majorMatterConsultation : Prop}
    (rule : waterSourceProtectionPlan proposedPrimary proposedSecondary proposedBuffer
      approved publiclyAnnounced interagencyLinkage cooperation majorMatterConsultation)
    (hApproved : approved) :
    publiclyAnnounced ∧ (proposedPrimary ∧ proposedSecondary ∧ proposedBuffer) ∧
      (interagencyLinkage ∧ cooperation ∧ majorMatterConsultation) :=
  ⟨rule.2.1 hApproved, rule.1, rule.2.2⟩

example : waterSourceProtectionPlan True True True True True True True True :=
  ⟨⟨trivial, trivial, trivial⟩, fun _ => trivial, ⟨trivial, trivial, trivial⟩⟩

example : ¬ waterSourceProtectionPlan True True True True False True True True := by
  intro rule
  exact (approved_protection_plan_obligations rule trivial).1
```

</details>

> 第二十四条　新建、改造的城乡供水设备、管网应当进行清洗、消毒，经具备法定资质的水质检测机构检验水质合格后，方可投入使用。

[第 24 条 · 全文 · 查看 Lean 形式化](徐州市城乡供水条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。新建改造城乡供水设备管网须清洗消毒并经法定资质机构检测合格。 -/
def waterEquipmentApproval24 (newEquipment alteredNetwork cleaned disinfected qualifiedTester passed : Bool) : Bool := (newEquipment || alteredNetwork) && cleaned && disinfected && qualifiedTester && passed
theorem waterEquipmentApproval24Positive : waterEquipmentApproval24 false true true true true true = true := rfl
example : waterEquipmentApproval24 false true true true true true = true := rfl
example : waterEquipmentApproval24 false true true true false true = false := rfl
```

</details>

> 第三十条　城乡供水设施的保护范围为：
> （一）直径1000毫米以上的供水管（含原水管）中心线两侧各5米；
> （二）直径500毫米以上不足1000毫米的供水管中心线两侧各2米；
> （三）直径100毫米以上不足500毫米的供水管中心线两侧各1米；
> （四）直径100毫米以下的供水管中心线两侧各0.5米；
> （五）窨井、闸阀、消火栓、伸缩器、流量计、压力表、压力自动记录仪外1米；
> （六）立户水表、排水阀、排气阀等其他管线附属设施四周0.5米。

[第 30 条 · 供水管中心线两侧的设施保护距离 · 查看 Lean 形式化](徐州市城乡供水条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水管中心线两侧的设施保护距离。按管径1000、500和100毫米分档，中心线每侧的距离依次为5000、2000、1000和500毫米 -/
def pipeProtectionDistanceMm (diameterMm : Nat) : Nat :=
  if 1000 ≤ diameterMm then 5000
  else if 500 ≤ diameterMm then 2000
  else if 100 ≤ diameterMm then 1000
  else 500

theorem midrange_pipe_protection_distance {diameterMm : Nat}
    (hLower : 500 ≤ diameterMm) (hUpper : diameterMm < 1000) :
    pipeProtectionDistanceMm diameterMm = 2000 := by
  simp [pipeProtectionDistanceMm, Nat.not_le_of_gt hUpper, hLower]

example : pipeProtectionDistanceMm 500 = 2000 := by decide
example : pipeProtectionDistanceMm 999 = 2000 := by decide
example : pipeProtectionDistanceMm 1000 ≠ 2000 := by decide
example : pipeProtectionDistanceMm 100 = 1000 := by decide
example : pipeProtectionDistanceMm 99 = 500 := by decide
```

</details>

### [徐州市城乡网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1)

索引公布日 2022-01-20，施行日 2022-05-01。

> 第七条　网格员是指在网格中从事服务管理工作的人员，包括网格长、专职网格员和兼职网格员。
> 综合网格的网格长和专职网格员是城乡社区工作者的组成部分。
> 城市综合网格应当配备专职网格员，有条件的农村综合网格根据需要配备专职网格员。

[第 7 条 · 城市和农村综合网格配备专职网格员的不同条件 · 查看 Lean 形式化](徐州市城乡网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市和农村综合网格配备专职网格员的不同条件。城市综合网格应当配备专职网格员；农村综合网格在具备条件时根据需要配备 -/
def fullTimeGridStaffingComplies
    (urbanGrid ruralGrid ableToStaff staffingNeeded fullTimeStaffAssigned : Prop) : Prop :=
  (urbanGrid → fullTimeStaffAssigned) ∧
    (ruralGrid → ableToStaff → staffingNeeded → fullTimeStaffAssigned)

theorem urbanGrid_requires_full_time_staff
    {urbanGrid ruralGrid ableToStaff staffingNeeded fullTimeStaffAssigned : Prop}
    (complies : fullTimeGridStaffingComplies urbanGrid ruralGrid ableToStaff
      staffingNeeded fullTimeStaffAssigned)
    (urban : urbanGrid) :
    fullTimeStaffAssigned :=
  complies.1 urban

example : fullTimeGridStaffingComplies False True True False False :=
  ⟨id, fun _ _ need => need⟩

example : ¬ fullTimeGridStaffingComplies True False False False False :=
  fun complies => urbanGrid_requires_full_time_staff complies trivial

example : ¬ fullTimeGridStaffingComplies False True True True False :=
  fun complies => complies.2 trivial trivial trivial
```

</details>

> 第八条　网格长负责组织协调网格内的服务管理工作。网格长应当由城乡社区党组织、村（居）民委员会除主要负责人以外的组成人员或者专职网格员担任，由镇（街道）网格化机构会同城乡社区党组织、村（居）民委员会确定。

[第 8 条 · 网格长任职与职责 · 查看 Lean 形式化](徐州市城乡网格化服务管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格长任职与职责。网格长负责组织协调。符合人选条件者为非主要负责人的规定组织组成人员或专职网格员，由镇街道网格化机构会同城乡社区党组织和村居委会确定。 -/
def gridHeadAppointment (memberOfListedBody principalOfficer fullTimeGridWorker
    townshipGridBody communityPartyBody villageOrResidentCommittee coordinates : Bool) : Bool :=
  ((memberOfListedBody && !principalOfficer) || fullTimeGridWorker) &&
    townshipGridBody && communityPartyBody && villageOrResidentCommittee && coordinates

theorem gridHeadAppointmentIff (memberOfListedBody principalOfficer fullTimeGridWorker
    townshipGridBody communityPartyBody villageOrResidentCommittee coordinates : Bool) :
    gridHeadAppointment memberOfListedBody principalOfficer fullTimeGridWorker
      townshipGridBody communityPartyBody villageOrResidentCommittee coordinates = true ↔
      ((memberOfListedBody = true ∧ principalOfficer = false) ∨ fullTimeGridWorker = true) ∧
      townshipGridBody = true ∧ communityPartyBody = true ∧ villageOrResidentCommittee = true ∧
      coordinates = true := by
  cases principalOfficer <;> simp [gridHeadAppointment, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : gridHeadAppointment true false false true true true true = true := by decide
example : gridHeadAppointment true true false true true true true = false := by decide
example : gridHeadAppointment false false true true false true true = false := by decide
```

</details>

> 第十三条　市、县（市）、区网格化机构应当会同有关部门和单位编制网格服务管理事项清单，报经批准后向社会公布。

[第 13 条 · 网格服务管理事项清单的共同编制、批准与社会公布 · 查看 Lean 形式化](徐州市城乡网格化服务管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格服务管理事项清单的共同编制、批准与社会公布。市、县（市）、区网格化机构会同有关部门和单位编制事项清单，并在批准后向社会公布 -/
def gridListProcedureCompleted
    (preparedJointly approvedBeforePublication publishedToPublic : Prop) : Prop :=
  preparedJointly ∧ approvedBeforePublication ∧ publishedToPublic

theorem publishedGridList_requires_prior_approval
    {preparedJointly approvedBeforePublication publishedToPublic : Prop}
    (prepared : preparedJointly) (published : publishedToPublic) :
    gridListProcedureCompleted preparedJointly approvedBeforePublication publishedToPublic ↔
      approvedBeforePublication :=
  ⟨fun completed => completed.2.1, fun approved => ⟨prepared, approved, published⟩⟩

example : gridListProcedureCompleted True True True :=
  (publishedGridList_requires_prior_approval trivial trivial).mpr trivial

example : ¬ gridListProcedureCompleted True False True :=
  (publishedGridList_requires_prior_approval trivial trivial).mp
```

</details>

### [徐州市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第十条　市人民政府根据发展需要确定的部分镇，其总体规划由所在地的县（市）人民政府审查后报市人民政府审批。
> 城市、镇总体规划确定的规划区范围内的村庄，可以不再单独制定村庄规划。

[第 10 条 · 指定镇总体规划审批和村庄规划例外 · 查看 Lean 形式化](徐州市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定镇总体规划审批和村庄规划例外。市政府确定的镇须经所在地县市政府审查再报市政府审批，城市或镇总体规划确定的规划区内村庄可免单独编制 -/
def designatedTownPlanComplete (cityDesignated countyReviewed cityApproved : Bool) : Bool :=
  cityDesignated && countyReviewed && cityApproved

def separateVillagePlanMayBeOmitted (withinCityPlanArea withinTownPlanArea : Bool) : Bool :=
  withinCityPlanArea || withinTownPlanArea

theorem townPlanningAreaAllowsOmission (withinCityPlanArea : Bool) :
    separateVillagePlanMayBeOmitted withinCityPlanArea true = true := by
  cases withinCityPlanArea <;> rfl

example : designatedTownPlanComplete true true true = true := rfl
example : designatedTownPlanComplete true false true = false := rfl
example : separateVillagePlanMayBeOmitted false false = false := rfl
```

</details>

> 第二十七条　建设单位或者个人在取得建设用地规划许可证后，方可申请办理国有土地使用权证。
> 建设单位或者个人取得建设用地规划许可证后，因转让以出让方式取得的国有土地使用权等原因，致使建设单位或者个人发生变更的，应当持下列材料向自然资源和规划主管部门申请换发建设用地规划许可证：
> （一）国有土地使用权转让证明文件；
> （二）变更后的建设项目批准、核准、备案文件；
> （三）原建设用地规划许可证。
> 转让国有土地使用权不得变更规划条件。

[第 27 条 · 规划许可证前置条件、换发材料及规划条件 · 查看 Lean 形式化](徐州市城乡规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划许可证前置条件、换发材料及规划条件。申请国有土地使用权证须先取得建设用地规划许可证，持证主体变更时须申请换发并提交三类材料，土地使用权转让禁止变更规划条件 -/
/-- 仅核对已提出申请时是否事先取得规划许可证。满足前置条件不代表申请获准。 -/
def landCertificatePrerequisiteMet (applied priorPlanningPermit : Bool) : Bool :=
  !applied || priorPlanningPermit

def mustApplyForPlanningPermitReissue (hasLandUsePlanningPermit applicantChanged : Bool) :
    Bool :=
  hasLandUsePlanningPermit && applicantChanged

def reissueDocumentsComplete (landTransferProof updatedProjectDocument originalPermit : Bool) :
    Bool :=
  landTransferProof && updatedProjectDocument && originalPermit

def transferPreservesPlanningConditions (planningConditionsChanged : Bool) : Bool :=
  !planningConditionsChanged

theorem reissueMissingProjectDocument (transferProof originalPermit : Bool) :
    reissueDocumentsComplete transferProof false originalPermit = false := by
  cases transferProof <;> rfl

example : mustApplyForPlanningPermitReissue true true = true := rfl
example : reissueDocumentsComplete true true true = true := rfl
example : landCertificatePrerequisiteMet true false = false := rfl
example : landCertificatePrerequisiteMet true true = true := rfl
example : landCertificatePrerequisiteMet false false = true := rfl
example : transferPreservesPlanningConditions true = false := rfl
```

</details>

### [徐州市城市地下空间开发利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8)

索引公布日 2024-01-22，施行日 2024-05-01。

> 第二十四条　城市地下空间建设应当依法办理规划许可和施工许可。禁止擅自进行地下空间建设。
> 城市地下空间建设项目经竣工验收合格后方可投入使用。

[第 24 条 · 城市地下空间建设和投用 · 查看 Lean 形式化](徐州市城市地下空间开发利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市地下空间建设和投用。建设需要规划许可和施工许可，投用需要竣工验收合格 -/
def constructionLicensed (planningPermit constructionPermit : Bool) : Bool :=
  planningPermit && constructionPermit

def readyForUseUnderArticle24 (planningPermit constructionPermit passedAcceptance : Bool) : Bool :=
  constructionLicensed planningPermit constructionPermit && passedAcceptance

theorem use_requires_passed_acceptance (p c a : Bool)
    (h : readyForUseUnderArticle24 p c a = true) : a = true := by
  cases a <;> simp_all [readyForUseUnderArticle24]

example : readyForUseUnderArticle24 true true true = true := by decide
example : readyForUseUnderArticle24 true true false = false := by decide
example : readyForUseUnderArticle24 false true true = false := by decide
```

</details>

> 第三十七条　地下空间建设项目推广标准化设计、工厂化生产、装配化施工。
> 在城市交通繁忙区域和环境敏感性区域的地下空间建设项目一般采用非开挖技术施工。

[第 37 条 · 第二款 · 查看 Lean 形式化](徐州市城市地下空间开发利用管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。交通繁忙或环境敏感区域地下空间项目一般采用非开挖施工。 -/
def undergroundConstructionPreference37 (undergroundConstruction busyTrafficArea sensitiveEnvironment trenchlessConstruction : Bool) : Bool := undergroundConstruction && (busyTrafficArea || sensitiveEnvironment) && trenchlessConstruction
theorem undergroundConstructionPreference37Positive : undergroundConstructionPreference37 true false true true = true := rfl
example : undergroundConstructionPreference37 true false true true = true := rfl
example : undergroundConstructionPreference37 true false false true = false := rfl
```

</details>

> 第四十条　具备城市市政基础设施功能，符合国家相关技术标准的地下空间建设项目应当纳入城市市政基础设施管理目录，按照规定向市和县（市、区）人民政府确定的主管部门、管理维护单位办理移交手续。相关主管部门、管理维护单位应当做好监督管理、保养维护工作。

[第 40 条 · 地下空间建设项目纳入目录和办理移交 · 查看 Lean 形式化](徐州市城市地下空间开发利用管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下空间建设项目纳入目录和办理移交。具备城市市政基础设施功能且符合国家相关技术标准的项目须纳入目录并办理移交 -/
def fulfillsListingAndTransfer (municipalFunction meetsStandards listed transferred : Bool) : Bool :=
  !(municipalFunction && meetsStandards) || (listed && transferred)

theorem required_listing_and_transfer (listed transferred : Bool)
    (h : fulfillsListingAndTransfer true true listed transferred = true) :
    listed = true ∧ transferred = true := by
  cases listed <;> cases transferred <;> simp_all [fulfillsListingAndTransfer]

example : fulfillsListingAndTransfer true true true true = true := by decide
example : fulfillsListingAndTransfer true true true false = false := by decide
example : fulfillsListingAndTransfer true false false false = true := by decide
```

</details>

> 第四十七条　因国防、人民防空、防灾减灾以及城市基础设施和公共服务设施建设管理等需要，地下空间管理维护责任人应当依法提供便利、协助。
> 具有人民防空功能的地下空间，应当确保战时能迅速向相关部门和单位提供。

[第 47 条 · 第一款 · 查看 Lean 形式化](徐州市城市地下空间开发利用管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。因法定公共需要，地下空间管理维护责任人依法提供便利协助。 -/
def undergroundCooperationDuty47 (managementResponsible lawfulNeed nationalDefenseOrCivilDefense disasterRiskReduction urbanFacilities publicServices : Bool) : Bool := managementResponsible && lawfulNeed && (nationalDefenseOrCivilDefense || disasterRiskReduction || urbanFacilities || publicServices)
theorem undergroundCooperationDuty47Positive : undergroundCooperationDuty47 true true false false false true = true := rfl
example : undergroundCooperationDuty47 true true false false false true = true := rfl
example : undergroundCooperationDuty47 false true false false false true = false := rfl
```

</details>

### [徐州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37)

国家库快照版本 4028abcc61277793016127cacbf30b37。

> 第十三条　市区主要道路两侧和重要路段、景区内单位和经营者设置夜景灯光，损坏的应当修复。

[第 13 条 · 全文 · 查看 Lean 形式化](徐州市城市市容和环境卫生管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市区规定路段或景区内单位及经营者的夜景灯光损坏应修复。 -/
def nightLightingRepair13 (unitOrBusiness mainRoad importantSection scenicSite damagedNightLighting : Bool) : Bool := unitOrBusiness && (mainRoad || importantSection || scenicSite) && damagedNightLighting
def nightLightingRequired13 (unitOrBusiness mainRoad importantSection scenicSite : Bool) : Bool :=
  unitOrBusiness && (mainRoad || importantSection || scenicSite)

example : nightLightingRequired13 true true false false = true := rfl
example : nightLightingRequired13 true false false false = false := rfl

theorem nightLightingRepair13Positive : nightLightingRepair13 true false false true true = true := rfl
example : nightLightingRepair13 true false false true true = true := rfl
example : nightLightingRepair13 false false false true true = false := rfl
```

</details>

> 第十八条　沿街单位、店面的名牌字号，用字应当规范，橱窗内应当陈列整齐、美观，配有灯饰。

[第 18 条 · 全文 · 查看 Lean 形式化](徐州市城市市容和环境卫生管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。沿街单位店面用字规范、橱窗陈列整齐美观并配灯饰。 -/
def streetDisplayStandards18 (streetFacingPremises properCharacters displayOrderly lighting : Bool) : Bool := streetFacingPremises && properCharacters && displayOrderly && lighting
theorem streetDisplayStandards18Positive : streetDisplayStandards18 true true true true = true := rfl
example : streetDisplayStandards18 true true true true = true := rfl
example : streetDisplayStandards18 true true false true = false := rfl
```

</details>

> 第三十一条　使用音响设备不得违反噪音管理规定；生产、施工作业产生的噪音，不得超过国家规定的标准；在居民区内施工产生噪音妨碍居民生活的，二十二时至次日六时之间不得施工，因抢修、抢险进行的施工除外。

[第 31 条 · 居民区夜间施工 · 查看 Lean 形式化](徐州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民区夜间施工。以小时和分钟判定跨午夜的限制时段，并纳入扰民及抢修抢险例外。 -/
def nightConstructionBan (minuteOfDay : Nat)
    (residential disturbing emergencyRepair emergencyResponse : Bool) : Bool :=
  (minuteOfDay < 1440) && ((1320 ≤ minuteOfDay) || (minuteOfDay < 360)) &&
    residential && disturbing && !emergencyRepair && !emergencyResponse

theorem overnight_construction_ban :
    nightConstructionBan 1320 true true false false = true ∧
    nightConstructionBan 359 true true false false = true ∧
    nightConstructionBan 360 true true false false = false ∧
    nightConstructionBan 1320 true true true false = false ∧
    nightConstructionBan 1320 true true false true = false := by
  decide

example : nightConstructionBan 0 true true false false = true := by decide
example : nightConstructionBan 1320 true false false false = false := by decide
```

</details>

> 第四十一条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请行政复议，也不提起行政诉讼，又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。

[第 41 条 · 行政处罚决定的强制执行申请 · 查看 Lean 形式化](徐州市城市市容和环境卫生管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚决定的强制执行申请。以法定期限已经届满且未申请复议、未起诉、未履行作为作出处罚决定机关向法院申请强制执行的条件。 -/
def applyForCourtEnforcement (deadlinePassed reconsiderationFiled
    lawsuitFiled performed : Bool) : Bool :=
  deadlinePassed && !reconsiderationFiled && !lawsuitFiled && !performed

theorem enforcement_requires_all_conditions (deadlinePassed reconsiderationFiled
    lawsuitFiled performed : Bool) :
    applyForCourtEnforcement deadlinePassed reconsiderationFiled lawsuitFiled performed = true ↔
      deadlinePassed = true ∧ reconsiderationFiled = false ∧ lawsuitFiled = false ∧
        performed = false := by
  cases deadlinePassed <;> cases reconsiderationFiled <;> cases lawsuitFiled <;>
    cases performed <;> decide

example : applyForCourtEnforcement true false false false = true := by decide
example : applyForCourtEnforcement true false true false = false := by decide
```

</details>

### [徐州市城市建筑外立面管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344)

索引公布日 2024-12-09，施行日 2025-02-01。

> 第五条　新建、扩建、改建的建（构）筑物应当保持城市风貌，体现城市特色，其造型、装饰装修等应当与周边环境相协调。
> 现有建（构）筑物应当保持外形完好、整洁，保持设计建造时的形态和色彩，符合街景要求。破损的建（构）筑物外立面应当及时整修。

[第 5 条 · 新建、扩建、改建和现有建构筑物的外立面要求 · 查看 Lean 形式化](徐州市城市建筑外立面管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、扩建、改建和现有建构筑物的外立面要求。新建、扩建、改建须保持城市风貌、体现城市特色并与周边协调；现有建筑须保持完好整洁、原设计形态色彩及符合街景，破损外立面须及时整修 -/
inductive FacadeWork where
  | construction | extension | alteration | existing

def facadeConforms (work : FacadeWork)
    (cityCharacter localFeatures surroundings intact originalAppearance streetView damaged repaired : Bool) : Prop :=
  match work with
  | .construction | .extension | .alteration =>
    cityCharacter = true ∧ localFeatures = true ∧ surroundings = true
  | .existing =>
    intact = true ∧ originalAppearance = true ∧ streetView = true ∧
      (damaged = true → repaired = true)

theorem damagedExistingFacadeRequiresRepair
    (cityCharacter localFeatures surroundings intact originalAppearance streetView damaged repaired : Bool)
    (h : facadeConforms .existing cityCharacter localFeatures surroundings intact originalAppearance streetView damaged repaired)
    (damage : damaged = true) : repaired = true :=
  h.2.2.2 damage

example : facadeConforms .existing false false false true true true true true := by
  unfold facadeConforms
  decide

example : ¬ facadeConforms .existing false false false true true true true false := by
  unfold facadeConforms
  decide
```

</details>

> 第十九条　建（构）筑物和其他设施所有权人是城市建筑外立面的管理责任人；所有权人、使用人、管理人对建筑外立面的管理责任另有约定的，从其约定。
> 管理责任人应当对城市建筑外立面及其附着物进行日常维护和安全检查，对破损、脱落、锈蚀、变色、污浊的，及时修复、清洗、粉刷、更换或者拆除。

[第 19 条 · 城市建筑外立面管理责任人与日常管理 · 查看 Lean 形式化](徐州市城市建筑外立面管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建筑外立面管理责任人与日常管理。管理责任依所有权人、使用人、管理人另有约定的内容确定；无约定则由所有权人承担。日常维护、安全检查，以及有列举缺陷时及时处置，属于责任事项 -/
def facadeManager (owner : Nat) (agreedManager : Option Nat) : Nat :=
  agreedManager.getD owner

def facadeMaintained (routineMaintenance inspection listedDefect promptRemedy : Bool) : Prop :=
  routineMaintenance = true ∧ inspection = true ∧
    (listedDefect = true → promptRemedy = true)

theorem agreementControlsOwnerResponsibility (owner designee : Nat) :
    facadeManager owner (some designee) = owner ↔ designee = owner := by
  rfl

example : facadeManager 2 none = 2 ∧ facadeMaintained true true true true := by
  unfold facadeManager facadeMaintained
  decide

example : facadeManager 2 (some 3) ≠ 2 ∧ ¬ facadeMaintained true true true false := by
  unfold facadeManager facadeMaintained
  decide
```

</details>

### [徐州市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92)

索引公布日 2023-10-11，施行日 2024-01-01。

> 第九条　建设工程项目附属绿化工程应当与主体工程同步规划、同步设计，统一安排绿化工程施工，并在主体工程建成后的第一个绿化季节完成，所需资金列入工程总预算。

[第 9 条 · 建设工程项目附属绿化工程 · 查看 Lean 形式化](徐州市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程项目附属绿化工程。附属绿化工程应当同步规划、同步设计，统一安排施工，在主体完工后的第一个绿化季节完成并计入工程总预算。 -/
def article9Complies (plansTogether designsTogether coordinatedConstruction
    finishesInFirstGreeningSeason includedInTotalBudget : Bool) : Bool :=
  plansTogether && designsTogether && coordinatedConstruction &&
    finishesInFirstGreeningSeason && includedInTotalBudget

theorem article9ScheduleAndBudget (finishesInFirstGreeningSeason includedInTotalBudget : Bool) :
    article9Complies true true true finishesInFirstGreeningSeason includedInTotalBudget =
      (finishesInFirstGreeningSeason && includedInTotalBudget) := by rfl

example : article9Complies true true true true true = true := by decide
example : article9Complies true true true false true = false := by decide
example : article9Complies true true true true false = false := by decide
```

</details>

> 第三十三条　除抢险救灾外，临时占用绿地，大修剪、移植或者砍伐城市树木的，施工单位应当在现场显著位置设立公示牌进行公示。公示牌应当注明批准机关、项目名称、施工期限、施工单位、施工负责人及监督电话。公示期自施工之日起至完工之日止。

[第 33 条 · 城市绿地临时占用和树木施工现场公示 · 查看 Lean 形式化](徐州市城市绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地临时占用和树木施工现场公示。抢险救灾免于本条施工公示；其他列明的施工应有显著公示位置、完整公示信息，并从施工日起公示至完工。 -/
def article33Complies (coveredWork emergencyRescue prominentOnSite approvalAuthority projectName
    constructionPeriod contractor responsiblePerson oversightPhone
    postedFromStartThroughCompletion : Bool) : Bool :=
  !coveredWork || emergencyRescue ||
    (prominentOnSite && approvalAuthority && projectName && constructionPeriod && contractor &&
      responsiblePerson && oversightPhone && postedFromStartThroughCompletion)

theorem article33MissingPhone (emergencyRescue : Bool) :
    article33Complies true emergencyRescue true true true true true true false true =
      emergencyRescue := by cases emergencyRescue <;> rfl

example : article33Complies true false true true true true true true true true = true := by decide
example : article33Complies true false true true true true true true false true = false := by decide
example : article33Complies true true false false false false false false false false = true := by decide
```

</details>

### [徐州市城市重点绿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1)

索引公布日 2023-10-11，施行日 2024-01-01。

> 第六条　主城区主干道上的行道树不得擅自更换。确需更换的，应当由绿地主管部门会同管理养护部门组织听证会，征求专家、群众代表和有关方面的意见后，提出更换方案，经市人民政府批准后方可实施。

[第 6 条 · 主城区主干道行道树确需更换 · 查看 Lean 形式化](徐州市城市重点绿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主城区主干道行道树确需更换。由绿地主管部门会同管理养护部门组织听证并征求意见，再提出方案，经市政府批准后实施。 -/
def treeReplacementAllowed
    (necessary jointHearing opinionsSought planProposed cityApproved : Bool) : Bool :=
  necessary && jointHearing && opinionsSought && planProposed && cityApproved

theorem replacement_requires_municipal_approval (cityApproved : Bool) :
    treeReplacementAllowed true true true true cityApproved = cityApproved := rfl

example : treeReplacementAllowed true true true true true = true := rfl
example : treeReplacementAllowed true false true true true = false := rfl
```

</details>

> 第十条　重点绿地内配套建设的公共建筑及其他设施不得擅自扩建，其性质和用途不得擅自改变。确需扩建或者改变其性质和用途的，由绿地主管部门会同规划管理部门组织论证，征求群众代表、利害关系人和有关方面的意见后，经本级人民政府同意，报同级人大常委会备案。

[第 10 条 · 重点绿地配套公共建筑及其他设施确需扩建或改变性质、用途 · 查看 Lean 形式化](徐州市城市重点绿地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点绿地配套公共建筑及其他设施确需扩建或改变性质、用途。由绿地主管部门会同规划管理部门组织论证并征求意见，取得本级政府同意后报同级人大常委会备案。 -/
def facilityChangeProcedureComplete
    (necessary jointReview opinionsSought governmentAgreed filedAfterConsent : Bool) : Bool :=
  necessary && jointReview && opinionsSought && governmentAgreed && filedAfterConsent

theorem green_space_change_requires_consultation
    (necessary jointReview filedAfterConsent : Bool) :
    facilityChangeProcedureComplete necessary jointReview false true filedAfterConsent = false := by
  cases necessary <;> cases jointReview <;> rfl

example : facilityChangeProcedureComplete true true true true true = true := rfl
example : facilityChangeProcedureComplete true true true true false = false := rfl
```

</details>

### [徐州市基础教育促进条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88)

索引公布日 2022-04-01，施行日 2022-05-01。

> 第十一条　中小学（幼儿园）应当按照标准配齐实验室，音乐、体育、美术等学科功能教室，创客空间以及室内室外学生活动场馆等教育教学设施。接收残疾儿童、少年的中小学（幼儿园）应当按照标准配备融合教育资源教室。
> 中小学应当加强智慧校园建设，完善智慧教学设施，建设面向中小学师生的网络学习空间。
> 中小学（幼儿园）教室应当配备空调、多媒体设备、环保课桌椅和符合省教室照明技术规范的照明系统。

[第 11 条 · 第十一条第一款，中小学和幼儿园的教育教学设施 · 查看 Lean 形式化](徐州市基础教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条第一款，中小学和幼儿园的教育教学设施。应按标准配齐一般教育教学设施。接收残疾儿童、少年的，还应按标准配备融合教育资源教室。 -/
def teachingFacilitiesComply
    (standardFacilities receivesChildrenWithDisabilities standardResourceRoom : Bool) : Bool :=
  standardFacilities && (!receivesChildrenWithDisabilities || standardResourceRoom)

theorem receivingStudentsRequiresResourceRoom (standardResourceRoom : Bool) :
    teachingFacilitiesComply true true standardResourceRoom = standardResourceRoom := by
  cases standardResourceRoom <;> rfl

example : teachingFacilitiesComply true false false = true := rfl
example : teachingFacilitiesComply true true false = false := rfl
example : teachingFacilitiesComply false true true = false := rfl
```

</details>

> 第四十四条　市、县（市）、区人民代表大会常务委员会应当加强对基础教育促进工作的监督，每一届至少听取审议一次人民政府关于基础教育促进工作的专项报告，或者开展一次教育法律法规和本条例实施情况的检查。

[第 44 条 · 第四十四条，本级人大常委会每届监督活动的最低次数 · 查看 Lean 形式化](徐州市基础教育促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十四条，本级人大常委会每届监督活动的最低次数。每一届至少听取审议一次专项报告，或者至少开展一次实施情况检查。 -/
def termOversightComplies (reportsHeardAndReviewed implementationInspections : Nat) : Prop :=
  1 ≤ reportsHeardAndReviewed ∨ 1 ≤ implementationInspections

theorem termOversightFailsExactlyWhenNeitherOccurs (reportsHeardAndReviewed implementationInspections : Nat) :
    ¬ termOversightComplies reportsHeardAndReviewed implementationInspections ↔
      reportsHeardAndReviewed = 0 ∧ implementationInspections = 0 := by
  unfold termOversightComplies
  omega

example : termOversightComplies 1 0 := by unfold termOversightComplies; decide
example : termOversightComplies 0 1 := by unfold termOversightComplies; decide
example : ¬ termOversightComplies 0 0 := by unfold termOversightComplies; decide
```

</details>

### [徐州市堤坝管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第十条　河道堤防应当在确保防洪安全、供水安全的前提下建设护堤林带、护坡草皮、排水沟、挡水子堰、跌水等工程；水库大坝可以种植草皮，不得栽植影响安全的树木。
> 土质较差的堤坝、洪水渗透可能诱发崩塌的堤坝以及重要地段的堤坝，应当进行工程加固处理。

[第 10 条 · 第二款堤坝工程加固 · 查看 Lean 形式化](徐州市堤坝管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款堤坝工程加固。土质较差、洪水渗透可能诱发崩塌、位于重要地段三者满足其一即须加固。 -/
def reinforcementRequired (poorSoil seepageCollapse importantSection : Bool) : Bool :=
  poorSoil || seepageCollapse || importantSection

theorem reinforcement_required_at_important_section (poorSoil seepageCollapse : Bool) :
    reinforcementRequired poorSoil seepageCollapse true = true := by
  cases poorSoil <;> cases seepageCollapse <;> decide

example : reinforcementRequired false true false = true := by decide
example : reinforcementRequired false false false = false := by decide
```

</details>

> 第十八条　违反本条例第十三条第一款规定，未经水行政主管部门同意，砍伐护堤、护岸林木的，由县级以上水行政主管部门责令停止违法行为、采取补救措施，没收违法所得，并可处以砍伐林木价值三倍以下的罚款。

[第 18 条 · 未经同意砍伐护堤护岸林木的裁量罚款 · 查看 Lean 形式化](徐州市堤坝管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经同意砍伐护堤护岸林木的裁量罚款。以同一货币单位的自然数表示金额，本条罚款适用未经同意砍伐受保护林木的情形，罚款不得超过林木价值的三倍。 -/
def unauthorizedFellingFineWithinArticle
    (felledProtectedTrees obtainedConsent : Bool) (treeValue fine : Nat) : Bool :=
  felledProtectedTrees && !obtainedConsent && decide (fine ≤ 3 * treeValue)

theorem unauthorized_felling_fine_cap (felledProtectedTrees obtainedConsent : Bool)
    (treeValue fine : Nat)
    (h : unauthorizedFellingFineWithinArticle felledProtectedTrees obtainedConsent treeValue fine = true) :
    fine ≤ 3 * treeValue := by
  simp [unauthorizedFellingFineWithinArticle] at h
  exact h.2

example : unauthorizedFellingFineWithinArticle true false 100 300 = true := by decide
example : unauthorizedFellingFineWithinArticle true false 100 301 = false := by decide
example : unauthorizedFellingFineWithinArticle true true 100 300 = false := by decide
```

</details>

### [徐州市学前教育管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336)

索引公布日 2006-12-01。

> 第四条　学前教育机构以政府举办为示范，社会力量举办为主体，多种形式，面向全体学龄前儿童。
> 鼓励和支持国家机构以外的社会组织或者个人，利用非国家财政性经费举办民办学前教育机构。允许境外具有法人资格的教育机构与境内具有法人资格的教育机构合作举办学前教育机构。

[第 4 条 · 第二款境内外机构合作举办 · 查看 Lean 形式化](徐州市学前教育管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款境内外机构合作举办。境外和境内的合作方均须为具有法人资格的教育机构 -/
def jointKindergartenEligible (foreignEducationInstitution domesticEducationInstitution
    foreignLegalPerson domesticLegalPerson : Bool) : Bool :=
  foreignEducationInstitution && domesticEducationInstitution &&
    foreignLegalPerson && domesticLegalPerson

theorem jointKindergartenRequiresBothLegalPersons (foreignSchool domesticSchool foreignPerson domesticPerson : Bool)
    (h : jointKindergartenEligible foreignSchool domesticSchool foreignPerson domesticPerson = true) :
    foreignPerson = true ∧ domesticPerson = true := by
  cases foreignSchool <;> cases domesticSchool <;> cases foreignPerson <;> cases domesticPerson <;>
    simp_all [jointKindergartenEligible]

example : jointKindergartenEligible true true true true = true := by decide
example : jointKindergartenEligible true true true false = false := by decide
```

</details>

> 第二十一条　公办学前教育机构收费标准由教育行政部门提出，经同级物价、财政部门审核并报人民政府批准。民办学前教育机构按照不以营利为目的原则，根据办学成本确定收费标准，报所在地物价、教育行政部门备案并公示。

[第 21 条 · 民办学前教育机构收费标准 · 查看 Lean 形式化](徐州市学前教育管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民办学前教育机构收费标准。依非营利原则按办学成本定价，报所在地物价和教育行政部门备案并公示 -/
def privateFeeCompliant (nonprofit costBased priceAuthorityFiled educationAuthorityFiled published : Bool) : Bool :=
  nonprofit && costBased && priceAuthorityFiled && educationAuthorityFiled && published

theorem privateFeeWithoutPublicationFails (nonprofit costBased priceFiled educationFiled : Bool) :
    privateFeeCompliant nonprofit costBased priceFiled educationFiled false = false := by
  simp [privateFeeCompliant]

example : privateFeeCompliant true true true true true = true := by decide
example : privateFeeCompliant true true true false true = false := by decide
```

</details>

### [徐州市安全生产条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f)

索引公布日 2024-12-09，施行日 2025-02-01。

> 第十八条　生产经营单位应当按照有关规定对新进从业人员，离岗时间超过六个月重新上岗或者换岗的人员，从事采用新工艺、新技术、新材料、新设备工作的人员进行上岗前安全操作规程和安全操作技能的教育和培训，未经安全生产教育和培训合格的，不得安排上岗作业或者参与作业。

[第 18 条 · 生产经营单位的上岗前培训 · 查看 Lean 形式化](徐州市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营单位的上岗前培训。新进、离岗超过六个月后重新上岗、换岗或者采用四类新要素工作的人员，应接受上岗前培训。 -/
def needsPreWorkTraining (newWorker returning changedPost usesNewProcess usesNewTechnology
    usesNewMaterials usesNewEquipment : Bool) (monthsAway : Nat) : Bool :=
  newWorker || (returning && decide (6 < monthsAway)) || changedPost ||
    usesNewProcess || usesNewTechnology || usesNewMaterials || usesNewEquipment

theorem exactlySixMonthsAloneDoesNotTriggerTraining :
    needsPreWorkTraining false true false false false false false 6 = false := by decide

example : needsPreWorkTraining false true false false false false false 7 = true := by decide
example : needsPreWorkTraining false false false false false false false 7 = false := by decide
```

</details>

> 第四十三条　较大事故由市人民政府组织事故调查组进行调查，也可以授权或者委托有关部门组织事故调查组进行调查；
> 一般事故由事故发生地县（市、区）人民政府组织事故调查组进行调查，也可以授权或者委托有关部门组织事故调查组进行调查。其中未造成人员死亡、重伤的一般事故，事故发生地县（市、区）人民政府可以委托事故发生单位组织事故调查组进行调查。
> 事故调查组实行组长负责制。

[第 43 条 · 一般事故调查的委托 · 查看 Lean 形式化](徐州市安全生产条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般事故调查的委托。县级人民政府可委托事故发生单位组织调查组的条件包括事故为一般事故，且未造成人员死亡或重伤。 -/
def mayDelegateToAccidentUnit (ordinaryAccident death seriousInjury : Bool) : Bool :=
  ordinaryAccident && !death && !seriousInjury

theorem seriousInjuryPrecludesDelegationToAccidentUnit
    (ordinaryAccident death : Bool) :
    mayDelegateToAccidentUnit ordinaryAccident death true = false := by
  cases ordinaryAccident <;> cases death <;> decide

example : mayDelegateToAccidentUnit true false false = true := by decide
example : mayDelegateToAccidentUnit true true false = false := by decide
```

</details>

### [徐州市山林资源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c)

索引公布日 2009-12-02。

> 第十二条　下列山林应当划定红线保护区：
> （一）森林资源较为丰富的；
> （二）涵养水源的；
> （三）生态环境脆弱的；
> （四）城镇规划区内的；
> （五）高速公路、铁路、国道、一级公路两侧规定范围内的；
> （六）风景名胜区、自然保护区内的；
> （七）对生态环境有重大影响的。

[第 12 条 · 划定红线保护区 · 查看 Lean 形式化](徐州市山林资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定红线保护区。山林具备列举的任一情形即触发划定要求 -/
def redlineRequired (rich water fragile urban transportBuffer scenicOrReserve majorImpact : Bool) : Bool :=
  rich || water || fragile || urban || transportBuffer || scenicOrReserve || majorImpact

theorem redline_of_transport_buffer (rich water fragile urban scenicOrReserve majorImpact : Bool) :
    redlineRequired rich water fragile urban true scenicOrReserve majorImpact = true := by
  simp [redlineRequired, Bool.or_assoc]

example : redlineRequired false false false false true false false = true := by decide
example : redlineRequired false false false false false false false = false := by decide
```

</details>

> 第十八条　山林红线保护区内的坟墓，除依法受到国家特别保护的外，应当逐步迁移或者深埋。
> 市、县（市）、贾汪区人民政府可以规划建设公益性生态纪念林，用于迁移山林红线保护区内的坟墓。

[第 18 条 · 第一款 · 查看 Lean 形式化](徐州市山林资源保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。红线保护区内不受国家依法特别保护的坟墓须逐步迁移或者深埋 -/
def graveDispositionRequired (inRedline nationallyProtected : Bool) : Bool :=
  inRedline && !nationallyProtected

theorem protected_grave_exempt (inRedline : Bool) :
    graveDispositionRequired inRedline true = false := by
  simp [graveDispositionRequired]

example : graveDispositionRequired true false = true := by decide
example : graveDispositionRequired false false = false := by decide
```

</details>

### [徐州市工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第十一条　对违反劳动法律、法规，侵犯劳动者合法权益行为的举报和投诉，工会应当登记受理，及时处理并反馈。
> 在举报人受到打击报复时，工会应当维护其合法权益。

[第 11 条 · 工会处理举报投诉及维护举报人权益 · 查看 Lean 形式化](徐州市工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会处理举报投诉及维护举报人权益。举报投诉涉及违反劳动法律法规且侵犯劳动者合法权益时，工会负登记受理、及时处理和反馈义务。受打击报复的举报人另受权益保护。 -/
def handlingRequired (reportOrComplaint violatesLaborLaw infringesWorkerRights : Bool) : Bool :=
  reportOrComplaint && violatesLaborLaw && infringesWorkerRights

def retaliationProtectionRequired (isReporter suffersRetaliation : Bool) : Bool :=
  isReporter && suffersRetaliation

theorem qualifyingComplaintRequiresHandlingWithoutRetaliation :
    handlingRequired true true true = true ∧ retaliationProtectionRequired true false = false := by
  decide

example : handlingRequired true false true = false := by decide
example : retaliationProtectionRequired true true = true := by decide
```

</details>

> 第二十条　劳动者对用人单位违反劳动法律、法规，侵犯其合法权益行为提起仲裁或者诉讼的，工会应当对其提供支持和帮助。

[第 20 条 · 工会对劳动者仲裁或者诉讼的支持和帮助 · 查看 Lean 形式化](徐州市工会劳动法律监督条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会对劳动者仲裁或者诉讼的支持和帮助。劳动者因用人单位违反劳动法律法规且侵犯其合法权益提起仲裁或诉讼时，工会应当支持和帮助。 -/
def unionSupportRequired (employerViolatesLaborLaw infringesClaimantRights
    workerInitiatesArbitration workerInitiatesLitigation : Bool) : Bool :=
  employerViolatesLaborLaw && infringesClaimantRights &&
    (workerInitiatesArbitration || workerInitiatesLitigation)

theorem arbitrationOrLitigationTriggersUnionSupport :
    unionSupportRequired true true true false = true ∧
    unionSupportRequired true true false true = true := by
  decide

example : unionSupportRequired true true false true = true := by decide
example : unionSupportRequired true false true false = false := by decide
```

</details>

### [徐州市市区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第十二条　配套建设的农贸市场项目，应当与主体项目同步设计、同步建设、同步验收、同步交付使用。

[第 12 条 · 配套建设农贸市场的建设时序 · 查看 Lean 形式化](徐州市市区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套建设农贸市场的建设时序。设计、建设、验收及交付使用四个环节均应与主体项目同步 -/
def marketScheduleComplies (design build accept deliver : Bool) : Bool :=
  design && build && accept && deliver

theorem failsWithDelayedDelivery (design build accept : Bool) :
    marketScheduleComplies design build accept false = false := by
  simp [marketScheduleComplies]

example : marketScheduleComplies true true true true = true := by decide
example : marketScheduleComplies true true false true = false := by decide
```

</details>

> 第十三条　下列事项应当在土地出让招标、拍卖、挂牌文件中载明，并作为土地出让条件在合同中予以明确：
> （一）新建或者配套建设的农贸市场的土地用途、面积、权属等内容；
> （二）农贸市场的土地使用权以及房屋所有权不得擅自分割转让；
> （三）不得擅自改变农贸市场的土地用途。
> 擅自将农贸市场土地使用权以及房屋所有权分割转让或者改变农贸市场土地用途的，相关部门不得办理权属登记。

[第 13 条 · 第二款的权属登记限制 · 查看 Lean 形式化](徐州市市区农贸市场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的权属登记限制。擅自分割转让农贸市场土地使用权及房屋所有权，或者擅自改变土地用途，均阻却相关权属登记 -/
def marketRegistrationBarred (unauthorizedSplitTransfer unauthorizedUseChange : Bool) : Bool :=
  unauthorizedSplitTransfer || unauthorizedUseChange

theorem useChangeBarsRegistration (unauthorizedSplitTransfer : Bool) :
    marketRegistrationBarred unauthorizedSplitTransfer true = true := by
  simp [marketRegistrationBarred]

example : marketRegistrationBarred true false = true := by decide
example : marketRegistrationBarred false false = false := by decide
```

</details>

### [徐州市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第三条　市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 市容和环境卫生管理原则 · 查看 Lean 形式化](徐州市市容和环境卫生管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生管理原则。管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督 -/
structure SanitationGovernance where
  unifiedLeadership : Bool
  tieredResponsibility : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool

def followsManagementPrinciples (work : SanitationGovernance) : Bool :=
  work.unifiedLeadership && work.tieredResponsibility && work.territorialManagement &&
    work.publicParticipation && work.socialOversight

theorem publicParticipationRequired (leadership tiers territorial oversight : Bool) :
    followsManagementPrinciples ⟨leadership, tiers, territorial, false, oversight⟩ = false := by
  cases leadership <;> cases tiers <;> cases territorial <;> rfl

example : followsManagementPrinciples ⟨true, true, true, true, true⟩ = true := by decide
example : followsManagementPrinciples ⟨true, true, true, true, false⟩ = false := by decide
```

</details>

> 第六条　市、县（市）、铜山区、贾汪区市容环卫部门应当根据国土空间规划，会同有关部门组织编制户外广告设施、景观照明设施、停（洗）车场设施、环境卫生设施等市容和环境卫生专项规划，制定市容和环境卫生标准，报同级人民政府批准后实施。

[第 6 条 · 第六条专项规划的报批与实施 · 查看 Lean 形式化](徐州市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条专项规划的报批与实施。以所列市容环卫部门编制的专项规划为前提，实施须经同级人民政府批准 -/
def specialPlanImplementationCleared (submittedToPeerGovernment approvedByPeerGovernment : Bool) : Bool :=
  submittedToPeerGovernment && approvedByPeerGovernment

theorem submissionWithoutApprovalInsufficient :
    specialPlanImplementationCleared true false = false := by
  decide

example : specialPlanImplementationCleared true true = true := by decide
example : specialPlanImplementationCleared false false = false := by decide
```

</details>

> 第三十五条　各类建设项目，应当按照环境卫生设施专项规划和设置标准配套建设环境卫生设施。
> 环境卫生设施应当与主体工程同时设计、同时施工、同时验收、同时投入使用，所需经费纳入建设工程造价。
> 环境卫生设施经验收合格后，方可交付使用。

[第 35 条 · 第三十五条环境卫生设施配套建设与交付 · 查看 Lean 形式化](徐州市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十五条环境卫生设施配套建设与交付。配套设施按专项规划和标准建设，四个阶段与主体工程同时进行，经费计入造价，验收合格方可交付 -/
structure SanitationFacilityWorks where
  followsSpecialPlan : Bool
  meetsPlacementStandards : Bool
  designedTogether : Bool
  builtTogether : Bool
  inspectedTogether : Bool
  putIntoUseTogether : Bool
  costIncludedInProject : Bool
  passedAcceptance : Bool

def facilityWorkAndDeliveryCompliant (works : SanitationFacilityWorks) : Bool :=
  works.followsSpecialPlan && works.meetsPlacementStandards &&
    works.designedTogether && works.builtTogether && works.inspectedTogether &&
    works.putIntoUseTogether && works.costIncludedInProject && works.passedAcceptance

theorem failedAcceptancePreventsFullCompliance (works : SanitationFacilityWorks)
    (failed : works.passedAcceptance = false) :
    facilityWorkAndDeliveryCompliant works = false := by
  simp [facilityWorkAndDeliveryCompliant, failed]

example : facilityWorkAndDeliveryCompliant ⟨true, true, true, true, true, true, true, true⟩ = true := by
  decide
example : facilityWorkAndDeliveryCompliant ⟨true, true, true, true, true, true, true, false⟩ = false := by
  decide
```

</details>

### [徐州市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十条　关闭、闲置或者拆除建筑垃圾处置设施、场所的，应当按照封场绿化、复垦或者平整方案，采取必要措施，防止环境污染。

[第 10 条 · 第十条设施场所关闭、闲置或拆除时的防污染措施 · 查看 Lean 形式化](徐州市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条设施场所关闭、闲置或拆除时的防污染措施。分别把关闭、闲置和拆除作为触发事实，措施须遵照适用的封场绿化、复垦或者平整方案 -/
def pollutionMeasuresRequired (closed idle dismantled : Bool) : Bool :=
  closed || idle || dismantled

theorem idleFacilityRequiresPollutionMeasures (closed dismantled : Bool) :
    pollutionMeasuresRequired closed true dismantled = true := by
  cases closed <;> rfl

example : pollutionMeasuresRequired false false true = true := rfl
example : pollutionMeasuresRequired false false false = false := rfl
```

</details>

> 第二十一条　建筑垃圾应当按照相关标准以及下列要求分类利用：
> （一）工程渣土，用于工程回填、矿坑修复、堆山造景、低洼填平等；
> （二）工程泥浆，经沉淀、晾晒、脱水干化等固化处理后用于工程回填，或者交由建筑垃圾综合利用企业利用；
> （三）工程垃圾、拆除垃圾和装修垃圾交由建筑垃圾综合利用企业利用。
> 依照前款规定无法利用的，应当交由建筑垃圾处置设施、场所处置。

[第 21 条 · 第二十一条第二项及第二款 · 查看 Lean 形式化](徐州市建筑垃圾管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第二项及第二款。可按规定利用的工程泥浆，固化后可用于工程回填，也可交综合利用企业；无法依规定利用的，交处置设施场所 -/
inductive SlurryRoute where
  | backfill
  | utilizationEnterprise
  | disposalFacility
  deriving DecidableEq

def slurryRouteAllowed (usable solidified : Bool) (route : SlurryRoute) : Bool :=
  match route with
  | .backfill => usable && solidified
  | .utilizationEnterprise => usable
  | .disposalFacility => !usable

theorem untreatedUsableSlurryRoute (route : SlurryRoute) :
    slurryRouteAllowed true false route = true ↔ route = .utilizationEnterprise := by
  cases route <;> decide

example : slurryRouteAllowed true true .backfill = true := rfl
example : slurryRouteAllowed true false .backfill = false := rfl
example : slurryRouteAllowed false false .disposalFacility = true := rfl
```

</details>

### [徐州市建筑装饰装修条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第九条　城市建成区内主次道路两侧和重要区域的建（构）筑物外立面装饰装修，其色彩应当符合城市建筑色彩规划和城市建筑色彩控制技术导则，遵守城市建筑色彩管理的相关规定。

[第 9 条 · 城市建成区沿路和重要区域的外立面装修 · 查看 Lean 形式化](徐州市建筑装饰装修条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区沿路和重要区域的外立面装修。受条文约束的外立面色彩须同时符合规划、技术导则及管理规定 -/
def article9ColorConditions (builtUp roadside important facade : Bool)
    (plan guide regulations : Bool) : Bool :=
  !(builtUp && (roadside || important) && facade) || (plan && guide && regulations)

theorem facadeColorRequiresAllThree (roadside important plan guide regulations : Bool)
    (covered : (roadside || important) = true)
    (conditions : article9ColorConditions true roadside important true plan guide regulations = true) :
    (plan && guide && regulations) = true := by
  simpa [article9ColorConditions, covered] using conditions

example : article9ColorConditions true false true true true true true = true := by decide
example : article9ColorConditions true true false true true false true = false := by decide
```

</details>

> 第二十二条　公共建筑装饰装修工程竣工验收前，装修人应当委托具有相应资质的检测机构对室内环境质量进行检测，未经检测或者检测不合格的，不得投入使用。

[第 22 条 · 公共建筑装饰装修工程 · 查看 Lean 形式化](徐州市建筑装饰装修条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共建筑装饰装修工程。在竣工验收前委托具备相应资质的机构检测室内环境质量，未经检测或不合格禁止投入使用 -/
def article22TestingDutyMet (entrustedBeforeAcceptance qualified tested : Bool) : Bool :=
  entrustedBeforeAcceptance && qualified && tested

def article22UseGate (tested passed : Bool) : Bool :=
  tested && passed

theorem useGateRequiresTestingAndPassing (tested passed : Bool)
    (gate : article22UseGate tested passed = true) :
    tested = true ∧ passed = true := by
  simpa [article22UseGate] using gate

example : article22TestingDutyMet true true true = true ∧ article22UseGate true true = true := by decide
example : article22UseGate false true = false ∧ article22UseGate true false = false := by decide
```

</details>

### [徐州市快递条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541)

索引公布日 2023-08-09，施行日 2023-12-01。

> 第三十三条　交寄、收寄快件，应当遵守实名收寄制度。
> 寄件人交寄快件时，拒绝提供身份信息或者提供身份信息不实的，经营快递业务的企业不得收寄。

[第 33 条 · 第二款实名收寄 · 查看 Lean 形式化](徐州市快递条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款实名收寄。拒绝提供身份信息或者提供的信息不实，均禁止收寄。 -/
inductive SenderIdentity where
  | refused
  | inaccurate
  | accurate

def identityBarsAcceptance : SenderIdentity → Bool
  | .refused | .inaccurate => true
  | .accurate => false

theorem rejectedForRefusalOrFalseIdentity (identity : SenderIdentity)
    (h : identity = .refused ∨ identity = .inaccurate) :
    identityBarsAcceptance identity = true := by
  rcases h with h | h <;> subst identity <;> rfl

example : identityBarsAcceptance .inaccurate = true := rfl
example : identityBarsAcceptance .accurate = false := rfl
```

</details>

> 第三十八条　经营快递业务的企业应当按照国家和省有关规定建立快递运单制作、使用、保管、销毁管理制度，采取加密、去标识化等安全技术措施保护用户信息安全。
> 除征得用户书面同意或者法律、行政法规另有规定外，经营快递业务的企业及其从业人员不得将用户身份信息和使用快递服务的信息提供给任何单位或者个人。
> 发生或者可能发生用户信息泄露、丢失等情况时，经营快递业务的企业应当立即采取补救措施，并向邮政管理部门报告，配合相关部门进行调查处理。

[第 38 条 · 第二款用户信息对外提供 · 查看 Lean 形式化](徐州市快递条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款用户信息对外提供。对外提供用户身份或快递服务使用信息的禁令设有用户书面同意和法律、行政法规另有规定两项例外。 -/
inductive ExpressUserInformation where
  | identity
  | serviceUse

def userDataDisclosureBar (_ : ExpressUserInformation)
    (writtenConsent lawOrAdministrativeRegulationProvidesOtherwise : Bool) : Bool :=
  !(writtenConsent || lawOrAdministrativeRegulationProvidesOtherwise)

theorem userDataDisclosureBarWithoutExceptions (information : ExpressUserInformation)
    (writtenConsent legalException : Bool)
    (hc : writtenConsent = false) (he : legalException = false) :
    userDataDisclosureBar information writtenConsent legalException = true := by
  simp [userDataDisclosureBar, hc, he]

example : userDataDisclosureBar .identity false false = true := rfl
example : userDataDisclosureBar .identity true false = false := rfl
example : userDataDisclosureBar .serviceUse false true = false := rfl
```

</details>

### [徐州市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34)

索引公布日 2019-01-09，施行日 2019-03-01。

> 第十一条　房屋所有权人为房屋使用安全责任人。
> 房屋属于国家或者集体所有的，管理人是房屋使用安全责任人。
> 房屋所有权人下落不明或者房屋权属不清的，房屋管理人或者使用人为房屋使用安全责任人。

[第 11 条 · 责任人分配 · 查看 Lean 形式化](徐州市房屋使用安全管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任人分配。通常由所有权人担责；国有或集体房屋由管理人担责；所有权人下落不明或权属不清时可由管理人或使用人担责。模型按已知权属核对。 -/
inductive HouseStatus where
  | ordinary | stateOrCollective | ownerWhereaboutsUnknown | unclearTitle
  deriving DecidableEq

inductive HousingRole where
  | owner | manager | user | other
  deriving DecidableEq

def housingUseResponsible (status : HouseStatus) (role : HousingRole) : Bool :=
  match status with
  | .ordinary => role == .owner
  | .stateOrCollective => role == .manager
  | .ownerWhereaboutsUnknown | .unclearTitle => (role == .manager) || (role == .user)

theorem uncertainTitleResponsiblePerson (role : HousingRole) :
    housingUseResponsible .unclearTitle role = true ↔ role = .manager ∨ role = .user := by
  cases role <;> decide

example : housingUseResponsible .stateOrCollective .manager = true := by decide
example : housingUseResponsible .stateOrCollective .user = false := by decide
example : housingUseResponsible .ownerWhereaboutsUnknown .user = true := by decide
```

</details>

> 第十四条　房屋共有部分的日常管理，委托物业服务企业管理的，物业服务企业应当按照约定承担房屋安全检查、维修养护等日常管理责任；未委托物业服务企业管理的，其安全检查、维修养护等日常管理责任由房屋使用安全责任人依法共同承担。

[第 14 条 · 房屋共有部分的日常管理 · 查看 Lean 形式化](徐州市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋共有部分的日常管理。委托物业服务企业时由其按约定承担日常管理责任；否则由房屋使用安全责任人依法共同承担。 -/
inductive SharedMaintenanceBearer where
  | propertyServiceEnterpriseByAgreement
  | jointBuildingSafetyDutyHolders
  deriving DecidableEq

def sharedMaintenanceBearer (entrusted : Bool) : SharedMaintenanceBearer :=
  if entrusted then .propertyServiceEnterpriseByAgreement else .jointBuildingSafetyDutyHolders

theorem sharedMaintenanceAllocation (entrusted : Bool) :
    (sharedMaintenanceBearer entrusted = .propertyServiceEnterpriseByAgreement ↔ entrusted = true) ∧
    (sharedMaintenanceBearer entrusted = .jointBuildingSafetyDutyHolders ↔ entrusted = false) := by
  cases entrusted <;> decide

example : sharedMaintenanceBearer true = .propertyServiceEnterpriseByAgreement := by decide
example : sharedMaintenanceBearer false ≠ .propertyServiceEnterpriseByAgreement := by decide
```

</details>

> 第三十二条　房屋安全鉴定委托人或者利害关系人对房屋安全鉴定结论有异议的，可以向市房屋安全行政主管部门申请复核。市房屋安全行政主管部门应当自收到复核申请之日起三十日内组织相关专家进行论证，并出具复核意见。
> 危险房屋治理与应急处置

[第 32 条 · 房屋安全鉴定结论复核 · 查看 Lean 形式化](徐州市房屋使用安全管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋安全鉴定结论复核。委托人或者利害关系人对结论有异议时可向市主管部门申请；主管部门收到复核申请后应在三十日内组织专家论证并出具意见。 -/
def mayRequestReview (commissioningParty interestedParty objects : Bool) : Bool :=
  objects && (commissioningParty || interestedParty)

def timelyAgencyReview (expertReviewDay opinionDay : Nat) : Bool :=
  decide (expertReviewDay ≤ 30) && decide (opinionDay ≤ 30)

theorem reviewDeadlineBoundary :
    timelyAgencyReview 30 30 = true ∧
    timelyAgencyReview 31 30 = false ∧ timelyAgencyReview 30 31 = false := by
  decide

example : mayRequestReview false true true = true := by decide
example : mayRequestReview true false false = false := by decide
example : timelyAgencyReview 20 30 = true := by decide
example : timelyAgencyReview 20 31 = false := by decide
```

</details>

### [徐州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二十一条　易产生扬尘污染的工业企业、港口、码头、道路货物运输站（场）的物料堆场以及填埋场、消纳场、预拌混凝土站、预拌砂浆站、水稳拌和站、再生资源回收经营场所等，应当采取下列扬尘污染防治措施：
> （一）划分物料堆放区域和道路的界线，及时清除遗撒的物料，保持物料堆放区域和道路整洁；
> （二）贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石、建筑垃圾等易产生扬尘的物料应当密闭；不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染；
> （三）装卸物料，可以密闭作业的应当密闭，避免作业起尘；不能密闭作业的，采取洒水、喷淋或者其他有效的防尘措施；
> （四）对物料堆场、道路进行硬化处理；在出口处设置车辆冲洗设施，运输车辆冲洗干净后方可出场。

[第 21 条 · 第二项不能密闭的易扬尘物料贮存 · 查看 Lean 形式化](徐州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项不能密闭的易扬尘物料贮存。严密围挡不得低于堆放物高度，同时须有有效覆盖 -/
def unenclosedStorageCompliant (pileHeight barrierHeight : Nat)
    (tightBarrier effectiveCover : Bool) : Bool :=
  decide (pileHeight ≤ barrierHeight) && tightBarrier && effectiveCover

theorem unenclosedStorage_atEqualHeight (height : Nat) :
    unenclosedStorageCompliant height height true true = true := by
  simp [unenclosedStorageCompliant]

example : unenclosedStorageCompliant 5 5 true true = true := by decide
example : unenclosedStorageCompliant 5 4 true true = false := by decide
example : unenclosedStorageCompliant 5 6 true false = false := by decide
```

</details>

> 第二十四条　园林绿化施工和养护，应当采取下列扬尘污染防治措施：
> （一）园林绿化作业土壤不得在道路路面直接堆放，施工和养护作业结束后二十四小时内清运种植土、弃土、垃圾等；不能及时清运的，采取覆盖、洒水抑尘等防尘措施；
> （二）栽植行道树等绿植，种植土低于围挡边石或者道板，高出的泥土及时清除；所挖树穴在二十四小时内不能栽植的，对树穴和种植土采取覆盖等防尘措施；
> （三）对城市道路绿化带、行道树下的裸露地面进行绿化或者透水铺装；
> （四）对道路中心隔离带、分车带以及路边的裸露地面进行绿化，回填土边缘低于路缘石，高出的泥土及时清除。

[第 24 条 · 第一项作业结束后清运种植土、弃土和垃圾 · 查看 Lean 形式化](徐州市扬尘污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项作业结束后清运种植土、弃土和垃圾。二十四小时内清运，不能及时清运时采取覆盖、洒水抑尘等措施 -/
def gardenCleanupCompliant (clearedWithin24Hours cannotClearWithin24Hours
    effectiveDustControl : Bool) : Bool :=
  clearedWithin24Hours || (cannotClearWithin24Hours && effectiveDustControl)

theorem gardenCleanup_noFallback :
    gardenCleanupCompliant false true false = false := by decide

example : gardenCleanupCompliant false true true = true := by decide
example : gardenCleanupCompliant true false false = true := by decide
example : gardenCleanupCompliant false false true = false := by decide
```

</details>

### [徐州市排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十二条　市、县（市、区）人民政府应当规划、建设和管理农村排水与污水处理设施，保障建设资金。
> 毗邻城镇排水管网的村庄，排放污水应当就近接入城镇排水管网；其他村庄应当相对集中建设污水处理设施和管网。
> 市、县（市、区）相关部门应当对农村污水处理设施和管网建设予以指导。

[第 12 条 · 农村村庄污水的接入与设施建设 · 查看 Lean 形式化](徐州市排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村村庄污水的接入与设施建设。毗邻城镇排水管网的村庄应就近接入该管网排放污水，其余村庄应相对集中建设污水处理设施和管网。 -/
inductive VillageWastewaterRoute where
  | nearbyUrbanConnection
  | concentratedFacilitiesAndNetwork
  deriving DecidableEq

def villageWastewaterRoute (adjacentToUrbanNetwork : Bool) : VillageWastewaterRoute :=
  if adjacentToUrbanNetwork then .nearbyUrbanConnection else .concentratedFacilitiesAndNetwork

theorem concentratedFacilitiesIffNotAdjacent (adjacent : Bool) :
    villageWastewaterRoute adjacent = .concentratedFacilitiesAndNetwork ↔ adjacent = false := by
  cases adjacent <;> decide

example : villageWastewaterRoute true = .nearbyUrbanConnection := by decide
example : villageWastewaterRoute false = .concentratedFacilitiesAndNetwork := by decide
example : villageWastewaterRoute false ≠ .nearbyUrbanConnection := by decide
```

</details>

> 第三十条　公共排水与污水处理设施的保护范围为：
> （一）直径六百毫米以上（含六百毫米）的排水管道和污水输送干线管道两侧各五米以内的区域；
> （二）直径六百毫米以下的排水管道两侧各一米以内的区域；
> （三）窨井、泵站、污水处理设施、雨水和再生水利用设施规划红线内的区域；
> 排水河道、排水沟渠保护范围由排水行政主管部门会同规划等部门划定。
> 排水行政主管部门应当对公共排水设施设置保护标识。

[第 30 条 · 非污水输送干线的公共排水管道两侧保护范围 · 查看 Lean 形式化](徐州市排水与污水处理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非污水输送干线的公共排水管道两侧保护范围。直径达到六百毫米的公共排水管道两侧各五米以内属于保护范围，直径不足六百毫米的管道两侧各一米以内属于保护范围。模型的量值以毫米计。 -/
def ordinaryDrainagePipeProtection (diameterMm sideDistanceMm : Nat) : Prop :=
  (600 ≤ diameterMm ∧ sideDistanceMm ≤ 5000) ∨
    (diameterMm < 600 ∧ sideDistanceMm ≤ 1000)

theorem intermediateDistanceProtectedIffDiameterAtLeast600
    (diameterMm sideDistanceMm : Nat) (beyondOneMetre : 1000 < sideDistanceMm)
    (withinFiveMetres : sideDistanceMm ≤ 5000) :
    ordinaryDrainagePipeProtection diameterMm sideDistanceMm ↔ 600 ≤ diameterMm := by
  unfold ordinaryDrainagePipeProtection
  omega

example : ordinaryDrainagePipeProtection 600 5000 := by
  unfold ordinaryDrainagePipeProtection
  decide
example : ¬ ordinaryDrainagePipeProtection 599 1001 := by
  unfold ordinaryDrainagePipeProtection
  decide
```

</details>

### [徐州市数据条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a)

索引公布日 2026-04-13，施行日 2026-07-01。

> 第十四条　市、县（市、区）人民政府及其有关部门应当加强基层数据“一表通”建设，推进基层信息填报渠道整合，拓展信息社会化、自动化采集模式。

[第 14 条 · 基层信息填报工作 · 查看 Lean 形式化](徐州市数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层信息填报工作。以加强基层数据“一表通”建设、推进填报渠道整合及拓展采集模式表述该行政工作。 -/
def grassrootsReportingWork (oneForm channelsIntegrated socialCollection automatedCollection : Bool) : Bool :=
  oneForm && channelsIntegrated && socialCollection && automatedCollection

theorem channelIntegrationRequired (channelsIntegrated : Bool) :
    grassrootsReportingWork true channelsIntegrated true true = channelsIntegrated := by
  cases channelsIntegrated <;> rfl

example : grassrootsReportingWork true true true true = true := by decide
example : grassrootsReportingWork true false true true = false := by decide
```

</details>

> 第十五条　公共管理和服务机构按照法定权限、范围、程序和公共数据目录以及相关标准规范收集公共数据。可以通过共享方式获取的公共数据，不得重复收集。

[第 15 条 · 公共管理和服务机构收集公共数据 · 查看 Lean 形式化](徐州市数据条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共管理和服务机构收集公共数据。将法定权限、范围、程序、公共数据目录和相关标准规范作为收集条件，并排除可以共享获取时的重复收集。 -/
def meetsCollectionRequirements (authority scope procedure catalogue standards shareable repeated : Bool) : Bool :=
  authority && scope && procedure && catalogue && standards && !(shareable && repeated)

theorem sharedDataRepeatBarred (authority scope procedure catalogue standards : Bool) :
    meetsCollectionRequirements authority scope procedure catalogue standards true true = false := by
  simp [meetsCollectionRequirements]

example : meetsCollectionRequirements true true true true true false true = true := by decide
example : meetsCollectionRequirements true true true true true true true = false := by decide
example : meetsCollectionRequirements true true false true true false false = false := by decide
```

</details>

### [徐州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315)

索引公布日 2021-02-02，施行日 2021-03-01。

> 第十九条　市场经营者应当文明经营，遵守下列行为规范：
> （一）不得作虚假或者引人误解的宣传；
> （二）不得价格欺诈；
> （三）不得强迫交易；
> （四）不得制假，不得售卖假冒伪劣产品；
> （五）不得提供低俗、淫秽、色情等文化娱乐产品和服务；
> （六）不得泄露顾客个人信息；
> （七）其他文明经营的行为规范。

[第 19 条 · 市场经营者宣传行为 · 查看 Lean 形式化](徐州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场经营者宣传行为。虚假宣传和引人误解的宣传分别触发本项禁止 -/
def prohibitedPromotion (marketOperator falseClaim misleading : Bool) : Bool :=
  marketOperator && (falseClaim || misleading)

theorem misleadingPromotionProhibited :
    prohibitedPromotion true false true = true := by decide

example : prohibitedPromotion true true false = true := by decide
example : prohibitedPromotion true false false = false := by decide
example : prohibitedPromotion false true true = false := by decide
```

</details>

> 第三十条　县（市）区、镇（街道）、村（社区）应当成立新时代文明实践中心、所、站。
> 城乡社区、公共文化体育设施、机场、车站、政务大厅、医院、景区景点、商业大街等公共场所应当设立志愿服务标准化站点。
> 机场、车站、政务大厅、医院、景区景点、大型商场等公共场所应当设立母婴室，有条件的应当设置第三卫生间。

[第 30 条 · 第三款所列公共场所设施 · 查看 Lean 形式化](徐州市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款所列公共场所设施。列举的公共场所应设母婴室，并在具备条件时设置第三卫生间 -/
inductive FacilityKind where
  | airport | station | governmentHall | hospital | scenicSite | largeMall | other

def expresslyListedFacility : FacilityKind → Bool
  | .airport | .station | .governmentHall | .hospital | .scenicSite | .largeMall => true
  | .other => false

def maternityRoomRequired (kind : FacilityKind) : Bool :=
  expresslyListedFacility kind

def thirdRestroomRequired (kind : FacilityKind) (hasConditions : Bool) : Bool :=
  expresslyListedFacility kind && hasConditions

theorem listedSiteWithConditionsRequiresBoth
    (kind : FacilityKind) (listed : expresslyListedFacility kind = true) :
    maternityRoomRequired kind = true ∧ thirdRestroomRequired kind true = true := by
  simp [maternityRoomRequired, thirdRestroomRequired, listed]

example : thirdRestroomRequired .station true = true := by decide
example : maternityRoomRequired .station = true ∧ thirdRestroomRequired .station false = false := by decide
```

</details>

### [徐州市旅游条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第十四条　国有旅游资源可以实行所有权和经营权相分离，自然人、法人和非法人组织可以通过拍卖、招标等方式取得经营权。

[第 14 条 · 国有旅游资源经营权 · 查看 Lean 形式化](徐州市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有旅游资源经营权。对国有旅游资源，自然人、法人和非法人组织可以通过拍卖、招标等方式取得经营权。 -/
inductive TourismOperatorKind where
  | naturalPerson | legalPerson | unincorporatedOrganization

def tourismOperatingRightNamedPath (stateOwned : Bool)
    (_operator : TourismOperatorKind) (auction bidding : Bool) : Prop :=
  stateOwned = true ∧ (auction = true ∨ bidding = true)

theorem tourismOperatingRightNamedRoute (bidding : Bool)
    (operator : TourismOperatorKind) :
    tourismOperatingRightNamedPath true operator false bidding ↔ bidding = true := by
  simp [tourismOperatingRightNamedPath]

example : tourismOperatingRightNamedPath true .unincorporatedOrganization false true := by
  unfold tourismOperatingRightNamedPath
  decide

example : ¬ tourismOperatingRightNamedPath false .naturalPerson true false := by
  unfold tourismOperatingRightNamedPath
  decide
```

</details>

> 第三十四条　节假日、双休日期间，需要在旅游景区周边增设临时停车场或者临时停车位的，景区管理机构可以向公安交通管理部门或者人民政府确定的停车场管理机构提出申请，公安交通管理部门或者停车场管理机构应当根据情况会同有关单位增设，并根据各自的职责对增设的临时停车场、临时停车位进行监管。

[第 34 条 · 景区周边临时停车申请 · 查看 Lean 形式化](徐州市旅游条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区周边临时停车申请。节假日或双休日期间需要在旅游景区周边增设临时停车场或停车位时，景区管理机构可以向公安交通管理部门或人民政府确定的停车场管理机构申请。 -/
inductive TemporaryParkingRecipient where
  | trafficPolice | designatedParkingAuthority | other
  deriving DecidableEq

def temporaryParkingApplication (holiday weekend nearbyParkingNeeded : Bool)
    (recipient : TemporaryParkingRecipient) : Prop :=
  (holiday = true ∨ weekend = true) ∧ nearbyParkingNeeded = true ∧
    (recipient = .trafficPolice ∨ recipient = .designatedParkingAuthority)

theorem bothTemporaryParkingApplicationRecipients (holiday weekend needed : Bool)
    (period : holiday = true ∨ weekend = true) (need : needed = true) :
    temporaryParkingApplication holiday weekend needed .trafficPolice ∧
      temporaryParkingApplication holiday weekend needed .designatedParkingAuthority :=
  ⟨⟨period, need, Or.inl rfl⟩, ⟨period, need, Or.inr rfl⟩⟩

example : temporaryParkingApplication false true true .designatedParkingAuthority := by
  unfold temporaryParkingApplication
  decide

example : ¬ temporaryParkingApplication true false true .other := by
  unfold temporaryParkingApplication
  decide

example : ¬ temporaryParkingApplication false false true .trafficPolice := by
  unfold temporaryParkingApplication
  decide
```

</details>

### [徐州市无偿献血条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第四条　市、县（市）、区人民政府领导本行政区域内的献血工作，将献血工作纳入精神文明建设内容，保证献血工作经费，建立献血工作联席会议制度，组织开展献血宣传教育，协调有关部门共同做好献血工作。
> 市人民政府以及设立采供血分支机构的县（市）、区人民政府应当根据采供血服务规模合理配备人员、设施和设备。

[第 4 条 · 第二款的人员、设施和设备配置职责 · 查看 Lean 形式化](徐州市无偿献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的人员、设施和设备配置职责。市人民政府和设立采供血分支机构的县（市）、区人民政府承担按服务规模合理配置的职责 -/
def hasAllocationDuty (isMunicipalGovernment hasBranch : Bool) : Bool :=
  isMunicipalGovernment || hasBranch

theorem cityGovernmentAlwaysHasAllocationDuty (hasBranch : Bool) :
    hasAllocationDuty true hasBranch = true := by
  rfl

example : hasAllocationDuty false true = true := by decide
example : hasAllocationDuty false false = false := by decide
```

</details>

> 第六条　市采供血机构是不以营利为目的的公益性组织，具体组织实施献血工作，负责血液的采集、检验、分离、储存和供应等工作，保障采血、供血安全。

[第 6 条 · 机构性质及职责 · 查看 Lean 形式化](徐州市无偿献血条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构性质及职责。市采供血机构是公益性非营利组织，负责组织实施献血，承担条文所列采供血管理职责并保障安全。 -/
def cityBloodServiceMandate (publicBenefitOrganization nonprofit organizesDonation responsibleForCollectionTestingSeparationStorageAndSupply ensuresCollectionAndSupplySafety : Bool) : Bool :=
  publicBenefitOrganization && nonprofit && organizesDonation && responsibleForCollectionTestingSeparationStorageAndSupply && ensuresCollectionAndSupplySafety

theorem cityBloodServiceMandateIff (publicBenefitOrganization nonprofit organizesDonation responsibleForCollectionTestingSeparationStorageAndSupply ensuresCollectionAndSupplySafety : Bool) :
    cityBloodServiceMandate publicBenefitOrganization nonprofit organizesDonation responsibleForCollectionTestingSeparationStorageAndSupply ensuresCollectionAndSupplySafety = true ↔ publicBenefitOrganization = true ∧ nonprofit = true ∧ organizesDonation = true ∧ responsibleForCollectionTestingSeparationStorageAndSupply = true ∧ ensuresCollectionAndSupplySafety = true := by
  simp [cityBloodServiceMandate, Bool.and_eq_true, and_assoc]

example : cityBloodServiceMandate true true true true true = true := by decide
example : cityBloodServiceMandate false true true true true = false := by decide
example : cityBloodServiceMandate true false true true true = false := by decide
example : cityBloodServiceMandate true true false true true = false := by decide
example : cityBloodServiceMandate true true true false true = false := by decide
example : cityBloodServiceMandate true true true true false = false := by decide
```

</details>

> 第九条　报刊、广播、电视、网络等媒体单位应当每年有计划地做好献血公益宣传，免费发布献血公益广告，普及献血法律、法规和科学知识，并积极宣传献血先进事迹。
> 车站、机场、广场、公园、旅游景区、医院等公共场所的管理单位，应当利用其设置的宣传栏、公共视听载体开展献血公益宣传。

[第 9 条 · 第二款列举的公共场所公益宣传 · 查看 Lean 形式化](徐州市无偿献血条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列举的公共场所公益宣传。公共场所管理单位应利用其设置的宣传栏和公共视听载体开展宣传，按两类载体各自是否已经设置判断 -/
inductive PublicityMedium where
  | noticeboard
  | audiovisual

def coveredPublicityMedium (managesPublicVenue hasNoticeboard hasAudiovisual : Bool) :
    PublicityMedium → Bool
  | .noticeboard => managesPublicVenue && hasNoticeboard
  | .audiovisual => managesPublicVenue && hasAudiovisual

theorem installedNoticeboardIsCovered (hasAudiovisual : Bool) :
    coveredPublicityMedium true true hasAudiovisual .noticeboard = true := by
  rfl

example : coveredPublicityMedium true false true .audiovisual = true := by decide
example : coveredPublicityMedium true true false .audiovisual = false := by decide
example : coveredPublicityMedium false true true .noticeboard = false := by decide
```

</details>

> 第十二条　采供血机构对献血者每次采集全血量一般为二百毫升，最多不得超过四百毫升，两次采集间隔不得少于六个月。

[第 12 条 · 第十二条所列的一般数额与强制界限 · 查看 Lean 形式化](徐州市无偿献血条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条所列的一般数额与强制界限。仅比较两次全血记录的条文上限和最小间隔，已确认的正数毫升量及完整月间隔由外部提供。一般数额单独标记，不作为最低量。结果不判断个体适格性或给出医疗建议。 -/
def ordinaryAmount (ml : Nat) : Bool := ml == 200

def withinStatutoryBounds (ml elapsedMonths : Nat) : Bool :=
  decide (ml ≤ 400 ∧ 6 ≤ elapsedMonths)

theorem outsideStatutoryBounds (ml elapsedMonths : Nat) :
    withinStatutoryBounds ml elapsedMonths = false ↔ 400 < ml ∨ elapsedMonths < 6 := by
  simp only [withinStatutoryBounds, decide_eq_false_iff_not]
  omega

example : ordinaryAmount 200 = true := by decide
example : ordinaryAmount 400 = false ∧ withinStatutoryBounds 400 6 = true := by decide
example : withinStatutoryBounds 401 6 = false := by decide
example : withinStatutoryBounds 200 5 = false := by decide
```

</details>

> 第十四条　鼓励公民捐献单采血小板等成分血，采集量和间隔期按照国家卫生健康行政部门的规定执行。

[第 14 条 · 行政规则节选 · 查看 Lean 形式化](徐州市无偿献血条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政规则节选。鼓励公民捐献成分血，数量及间隔依国家卫生健康行政部门规定。 -/
def componentDonationPolicy (citizenDonationEncouraged quantityFollowsNationalHealthRules intervalFollowsNationalHealthRules : Bool) : Bool :=
  citizenDonationEncouraged && quantityFollowsNationalHealthRules && intervalFollowsNationalHealthRules

theorem componentDonationPolicyIff (citizenDonationEncouraged quantityFollowsNationalHealthRules intervalFollowsNationalHealthRules : Bool) :
    componentDonationPolicy citizenDonationEncouraged quantityFollowsNationalHealthRules intervalFollowsNationalHealthRules = true ↔ citizenDonationEncouraged = true ∧ quantityFollowsNationalHealthRules = true ∧ intervalFollowsNationalHealthRules = true := by
  simp [componentDonationPolicy, Bool.and_eq_true, and_assoc]

example : componentDonationPolicy true true true = true := by decide
example : componentDonationPolicy false true true = false := by decide
example : componentDonationPolicy true false true = false := by decide
example : componentDonationPolicy true true false = false := by decide
```

</details>

> 第二十条　献血的血液应当用于医疗临床，不得买卖。

[第 20 条 · 用途与禁买卖 · 查看 Lean 形式化](徐州市无偿献血条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用途与禁买卖。献血血液应当用于医疗临床，禁止买卖。 -/
def donatedBloodUse (clinicalUse boughtOrSold : Bool) : Bool :=
  clinicalUse && !boughtOrSold

theorem donatedBloodUseIff (clinicalUse boughtOrSold : Bool) :
    donatedBloodUse clinicalUse boughtOrSold = true ↔ clinicalUse = true ∧ boughtOrSold = false := by
  cases clinicalUse <;> cases boughtOrSold <;> decide

example : donatedBloodUse true false = true := by decide
example : donatedBloodUse true true = false := by decide
```

</details>

> 第二十三条　符合本条例第二十二条规定条件的，按照下列规定办理免费临床用血手续：
> （一）本人临床用血的，凭本人有效身份证件、无偿献血证，在就诊的医疗机构核销用血费用；
> （二）配偶、父母、子女、兄弟姐妹及配偶的父母临床用血的，还须提供用血者的有效身份证件以及用血者与献血者之间亲属关系的有效证明，在就诊的医疗机构核销用血费用；
> （三）本人、配偶、父母、子女、兄弟姐妹及配偶的父母临床用血，未在就诊医疗机构核销用血费用或者医疗机构不具备核销用血费用条件的，可以凭相应有效证件（证明）、医疗机构用血收据和用血明细单，在市采供血机构报销临床用血费用；
> （四）在非本市医疗机构就诊临床用血的，可以按照第三项规定在市采供血机构报销临床用血费用。

[第 23 条 · 免费用血手续 · 查看 Lean 形式化](徐州市无偿献血条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费用血手续。第二十二条资格作为前提；本地医疗机构核销凭本人证件和献血证，亲属另加用血人身份与亲属关系证明；未核销、无法核销或市外就诊时，可持相应身份关系材料、收据与明细到市采供血机构报销。 -/
inductive BloodFeePatient where
  | donor | spouse | parent | child | sibling | spousesParent | other
  deriving DecidableEq

def bloodFeeDocuments (patient : BloodFeePatient)
    (donorId donorCertificate patientId relationshipProof : Bool) : Bool :=
  match patient with
  | .donor => donorId && donorCertificate
  | .spouse | .parent | .child | .sibling | .spousesParent =>
    donorId && donorCertificate && patientId && relationshipProof
  | .other => false

def hospitalBloodFeeSettlement (eligible isLocal documents : Bool) : Bool :=
  eligible && isLocal && documents

def cityBloodAgencyReimbursement
    (eligible isLocal alreadySettled hospitalCanSettle documents receipt detailedBill : Bool) : Bool :=
  eligible && (!isLocal || !alreadySettled || !hospitalCanSettle) && documents && receipt && detailedBill

theorem relativeHospitalSettlementDocuments (donorId donorCertificate patientId relationshipProof : Bool) :
    bloodFeeDocuments .spouse donorId donorCertificate patientId relationshipProof = true ↔
      donorId = true ∧ donorCertificate = true ∧ patientId = true ∧ relationshipProof = true := by
  simp [bloodFeeDocuments, Bool.and_eq_true, and_assoc]

example : hospitalBloodFeeSettlement true true (bloodFeeDocuments .donor true true false false) = true := by decide
example : hospitalBloodFeeSettlement true true (bloodFeeDocuments .parent true true true false) = false := by decide
example : cityBloodAgencyReimbursement true false false false true true true = true := by decide
example : cityBloodAgencyReimbursement true false false false true false true = false := by decide
```

</details>

### [徐州市景区土地和建筑物管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564)

索引公布日 2016-12-07。

> 第十二条　景区内已建的建筑物及其利用不符合景区规划和本条例规定的，景区所在地人民政府应当制定调整方案，依法进行清理。
> 凡属污染环境、破坏景观和自然风貌，严重妨碍游览活动的建筑物，应当限期治理或者迁出。

[第 12 条 · 第一款景区现有建筑物调整与清理 · 查看 Lean 形式化](徐州市景区土地和建筑物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅核对第一款。nonconforming 由外部对照景区规划和本条例完整判断。
   方案和清理均须由景区所在地人民政府履行，第二款另核。 -/
def adjustmentRequired (inScenicArea alreadyBuilt nonconforming : Bool) : Bool :=
  inScenicArea && alreadyBuilt && nonconforming

def adjustmentComplete (planMade lawfullyCleared : Bool) : Bool :=
  planMade && lawfullyCleared

theorem bothActionsRequired (inScenicArea alreadyBuilt nonconforming planMade lawfullyCleared : Bool) :
    (adjustmentRequired inScenicArea alreadyBuilt nonconforming &&
      adjustmentComplete planMade lawfullyCleared) = true ↔
    inScenicArea = true ∧ alreadyBuilt = true ∧ nonconforming = true ∧
      planMade = true ∧ lawfullyCleared = true := by
  simp [adjustmentRequired, adjustmentComplete, and_assoc]

example : adjustmentRequired true true true = true := by decide
example : adjustmentRequired true false true = false := by decide
example : adjustmentComplete true true = true := by decide
example : adjustmentComplete true false = false := by decide
example : adjustmentComplete false true = false := by decide
```

</details>

> 第十三条　禁止利用景区国有建设用地和建筑物设立不对外开放的餐饮、健身、娱乐等场所，但单位开办供职工就餐的食堂除外。

[第 13 条 · 景区国有建设用地及建筑物的封闭经营场所 · 查看 Lean 形式化](徐州市景区土地和建筑物管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区国有建设用地及建筑物的封闭经营场所。在景区利用国有建设用地和建筑物设立不对外开放的餐饮、健身、娱乐等场所受禁止，单位职工食堂适用例外。 -/
def closedVenueProhibited (usesCoveredLandAndBuildings isCoveredClosedVenue isUnitStaffCanteen : Bool) : Bool :=
  usesCoveredLandAndBuildings && isCoveredClosedVenue && !isUnitStaffCanteen

theorem staffCanteenExemptFromProhibition :
    closedVenueProhibited true true true = false := by decide

example : closedVenueProhibited true true false = true := by decide
example : closedVenueProhibited true false false = false := by decide
```

</details>

### [徐州市村集体经济组织财务管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第七条　监事会成员的任免，应当由村集体经济组织成员大会（以下简称成员大会）或者经选举产生的村集体经济组织成员代表会议（以下简称成员代表会议）以无记名投票的方式表决确定。
> 监事会的负责人由监事会成员推荐产生。

[第 7 条 · 监事会成员任免 · 查看 Lean 形式化](徐州市村集体经济组织财务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监事会成员任免。成员大会或经选举产生的成员代表会议须以无记名投票表决确定成员任免 -/
inductive SupervisoryVoteBody where
  | members
  | representatives (elected : Bool)

def supervisoryVoteConforms (body : SupervisoryVoteBody) (secretBallot : Bool) : Bool :=
  match body with
  | .members => secretBallot
  | .representatives elected => elected && secretBallot

theorem representativesVoteRequiresElection (secretBallot : Bool) :
    supervisoryVoteConforms (.representatives false) secretBallot = false := rfl

example : supervisoryVoteConforms (.representatives true) true = true := rfl
example : supervisoryVoteConforms .members false = false := rfl
```

</details>

> 第十八条　村集体经济组织应当建立集体资产登记、保管、使用、处置等制度，实行台账管理、定期盘点，做到账账、账据、账实相符。固定资产应当按照规定提取折旧费，用于固定资产的购建更新。
> 固定资产、产品物资的变卖和报废处理，除法律、法规另有规定外，应当经成员大会或者成员代表会议讨论决定。

[第 18 条 · 固定资产和产品物资变卖、报废 · 查看 Lean 形式化](徐州市村集体经济组织财务管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定资产和产品物资变卖、报废。法律法规无另行规定时，须由成员大会或者成员代表会议讨论决定 -/
def disposalDecisionConforms (otherLegalRule membersDecided representativesDecided : Bool) :
    Bool :=
  otherLegalRule || membersDecided || representativesDecided

theorem disposalRequiresRepresentativeDecision (representativesDecided : Bool) :
    disposalDecisionConforms false false representativesDecided = true ↔
      representativesDecided = true := Iff.rfl

example : disposalDecisionConforms false true false = true := rfl
example : disposalDecisionConforms false false false = false := rfl
```

</details>

### [徐州市档案条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第九条　机关、团体、企业事业单位和其他组织应当按照下列规定管理或者移交档案：
> （一）按照国家有关规定，定期向档案馆移交档案；
> （二）建立健全电子文件与电子档案的管理制度，加强对电子文件的形成、归档和电子档案的管理；
> （三）向综合档案馆移交档案时，按照有关标准与规范将档案、文件目录和其他检索工具、参考资料以及相对应的机读目录、电子文件一并移交。

[第 9 条 · 第三项综合档案馆移交材料 · 查看 Lean 形式化](徐州市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项综合档案馆移交材料。进入综合档案馆移交情形后，整套材料须包括档案、文件目录、其他检索工具、参考资料、相对应的机读目录和电子文件。各字段以符合有关标准与规范的材料为口径。 -/
def transferPackageComplete
    (archives fileCatalog searchTools references machineCatalog electronicFiles : Bool) : Bool :=
  archives && fileCatalog && searchTools && references && machineCatalog && electronicFiles

theorem missingElectronicFilesMeansIncomplete
    (archives fileCatalog searchTools references machineCatalog : Bool) :
    transferPackageComplete archives fileCatalog searchTools references machineCatalog false = false := by
  simp [transferPackageComplete]

example : transferPackageComplete true true true true true true = true := by decide
example : transferPackageComplete true true false true true true = false := by decide
```

</details>

> 第十六条　地方国家档案馆以及国家机关和具有管理公共事务职能的组织保管的档案，应当依法向社会开放，提供利用。但是应当依法保密或者其他不宜公开的除外。
> 单位和个人可以优先和无偿利用其向地方国家档案馆移交、捐赠的档案。

[第 16 条 · 第一款档案开放的一般义务及例外 · 查看 Lean 形式化](徐州市档案条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款档案开放的一般义务及例外。在本款所列主体保管档案的范围内，以依法保密与其他不宜公开作为两个独立例外。 -/
def publicAccessRequired (coveredCustodian legallySecret otherwiseUnsuitable : Bool) : Bool :=
  coveredCustodian && !legallySecret && !otherwiseUnsuitable

theorem otherNonDisclosureExceptionBlocksPublicAccess (coveredCustodian legallySecret : Bool) :
    publicAccessRequired coveredCustodian legallySecret true = false := by
  simp [publicAccessRequired]

example : publicAccessRequired true false false = true := by decide
example : publicAccessRequired true true false = false := by decide
```

</details>

### [徐州市残疾人保障条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3)

索引公布日 2020-01-15，施行日 2020-05-01。

> 第十三条　鼓励和扶持残疾人参加普通高等教育、成人高等教育和高等教育自学考试。市、县（市）、区人民政府应当对参加普通高等教育以及取得成人高等教育、高等教育自学考试国家证书的残疾学生、低收入残疾人家庭学生，按照相关规定给予奖励。

[第 13 条 · 第二句教育奖励 · 查看 Lean 形式化](徐州市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句教育奖励。对于残疾学生或低收入残疾人家庭学生，参加普通高等教育或取得成人高等教育、高等教育自学考试国家证书之一的，政府按照相关规定给予奖励。 -/
def educationRewardCriteria (disabledStudent lowIncomeDisabledFamily : Bool)
    (ordinaryHigherEducation adultEducationNationalCertificate selfStudyNationalCertificate : Bool) : Bool :=
  (disabledStudent || lowIncomeDisabledFamily) &&
    (ordinaryHigherEducation || adultEducationNationalCertificate || selfStudyNationalCertificate)

theorem selfStudyCertificateQualifies (lowIncomeDisabledFamily adultEducationNationalCertificate : Bool) :
    educationRewardCriteria true lowIncomeDisabledFamily false adultEducationNationalCertificate true = true := by
  simp [educationRewardCriteria]

example : educationRewardCriteria false true true false false = true := by decide
example : educationRewardCriteria true false false false false = false := by decide
```

</details>

> 第十九条　市、县（市）、区人民政府民政部门应当将成年无业、靠家庭供养且无法单独立户的重度残疾人、三级智力残疾人和三级精神残疾人按单人户纳入最低生活保障；将重度残疾人、三级智力残疾人和三级精神残疾人纳入护理补贴发放范围，逐步将四级智力残疾人和四级精神残疾人纳入护理补贴发放范围。

[第 19 条 · 民政部门按单人户纳入最低生活保障 · 查看 Lean 形式化](徐州市残疾人保障条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民政部门按单人户纳入最低生活保障。成年无业、靠家庭供养且无法单独立户的重度残疾人、三级智力残疾人和三级精神残疾人，按单人户纳入最低生活保障。 -/
def singlePersonMinimumIncomeCoverage
    (adult unemployed supportedByFamily unableToEstablishHousehold : Bool)
    (severeDisability gradeThreeIntellectualDisability gradeThreePsychosocialDisability : Bool) : Bool :=
  adult && unemployed && supportedByFamily && unableToEstablishHousehold &&
    (severeDisability || gradeThreeIntellectualDisability || gradeThreePsychosocialDisability)

theorem canEstablishHouseholdExcludesSpecialTreatment
    (adult unemployed supportedByFamily severe intellectual psychosocial : Bool) :
    singlePersonMinimumIncomeCoverage adult unemployed supportedByFamily false severe intellectual
      psychosocial = false := by
  simp [singlePersonMinimumIncomeCoverage]

example : singlePersonMinimumIncomeCoverage true true true true false true false = true := by decide
example : singlePersonMinimumIncomeCoverage true false true true true false false = false := by decide
```

</details>

### [徐州市水路交通运输条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第九条　县（市）、区人民政府应当逐步撤渡建桥。
> 有下列情形之一的渡口应当予以撤销：
> （一）已经完成渡改桥的；
> （二）非因特殊情况，连续停渡一年以上的；
> （三）其他应当予以撤销的情形。
> 撤销的渡口应当按照防洪标准恢复堤防。

[第 9 条 · 渡口撤销 · 查看 Lean 形式化](徐州市水路交通运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渡口撤销。完成渡改桥、非因特殊情况连续停渡一年以上或有其他法定情形的，应撤销渡口。 -/
def ferryClosureRequired (bridgeCompleted special otherGround : Bool)
    (continuousSuspensionMonths : Nat) : Bool :=
  bridgeCompleted || (!special && decide (12 ≤ continuousSuspensionMonths)) || otherGround

theorem specialCircumstancesBlockSuspensionGround (months : Nat) :
    ferryClosureRequired false true false months = false := by
  rfl

example : ferryClosureRequired false false false 12 = true := by decide
example : ferryClosureRequired false false false 11 = false := by decide
example : ferryClosureRequired true true false 0 = true := by decide
```

</details>

> 第二十二条　在内河通航水域或者岸线上从事下列作业、活动，应当依法设置标志、显示信号，并采取相应安全防护措施：
> （一）气象观测、测量、地质调查；
> （二）航道日常养护；
> （三）大面积清除水面漂浮物；
> （四）水上大型群众性活动或者体育比赛；
> （五）施工作业；
> （六）可能影响水路交通安全的其他行为。

[第 22 条 · 全文 · 查看 Lean 形式化](徐州市水路交通运输条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。内河通航水域、岸线上开展规定活动须设标志、显示信号及采取安全措施。 -/
def navigationWorkSafeguards22 (navigableWater shoreline coveredOperation signs signals protectiveMeasures : Bool) : Bool := (navigableWater || shoreline) && coveredOperation && signs && signals && protectiveMeasures
theorem navigationWorkSafeguards22Positive : navigationWorkSafeguards22 false true true true true true = true := rfl
example : navigationWorkSafeguards22 false true true true true true = true := rfl
example : navigationWorkSafeguards22 false true true true false true = false := rfl
```

</details>

> 第三十六条　船舶污染物、废弃物的送交、接收、转运和处理处置应当使用规定的监管与服务信息系统，实行联单闭环管理。
> 船舶污染物、废弃物接入市政管网或者公共转运处置系统的，视同完成处置。

[第 36 条 · 污染物、废弃物处置 · 查看 Lean 形式化](徐州市水路交通运输条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染物、废弃物处置。接入市政管网或者公共转运处置系统的船舶污染物、废弃物视同完成处置。 -/
def shipWasteDeemedDisposed (municipalNetwork publicTransferDisposal : Bool) : Bool :=
  municipalNetwork || publicTransferDisposal

theorem publicSystemSufficesForDeemedDisposal (municipalNetwork : Bool) :
    shipWasteDeemedDisposed municipalNetwork true = true := by
  cases municipalNetwork <;> decide

example : shipWasteDeemedDisposed true false = true := by decide
example : shipWasteDeemedDisposed false false = false := by decide
```

</details>

### [徐州市河湖管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1)

索引公布日 2021-08-10，施行日 2021-10-01。

> 第二十七条　河道保护范围应当根据河道分级分类情况，以管理范围界线外五至十五米为界。
> 湖泊、水库保护范围以管理范围界线外不小于十米为界。

[第 27 条 · 河湖保护范围的外延距离 · 查看 Lean 形式化](徐州市河湖管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖保护范围的外延距离。河道保护范围依分级分类确定，外延距离为五至十五米；湖泊、水库为不小于十米。 -/
inductive WaterbodyKind where
  | river | lake | reservoir

def protectionDistance (kind : WaterbodyKind) (meters : Rat) : Bool :=
  match kind with
  | .river => decide (5 ≤ meters ∧ meters ≤ 15)
  | .lake | .reservoir => decide (10 ≤ meters)

theorem tenMetersMeetsProtectionDistance (kind : WaterbodyKind) :
    protectionDistance kind 10 = true := by
  cases kind <;> decide

example : protectionDistance .river 15 = true := by decide
example : protectionDistance .river 16 = false := by decide
example : protectionDistance .reservoir 9 = false := by decide
```

</details>

> 第四十二条　在河湖管理范围内，确需建设跨河湖、穿河湖、临河湖、穿堤坝的桥梁、码头、道路、渡口、管道、缆线、取水、排水、监测等工程设施的，其工程建设方案、工程位置和界限应当报水行政主管部门批准，但由流域管理机构管理的除外。

[第 42 条 · 河湖管理范围内特定工程设施的报批 · 查看 Lean 形式化](徐州市河湖管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖管理范围内特定工程设施的报批。在管理范围内确需建设条文所列工程设施的，应将建设方案、位置和界限报水行政主管部门批准；由流域管理机构管理的除外。 -/
def requiresWaterAuthorityApproval
    (insideManagementArea necessary coveredType basinManaged : Bool) : Bool :=
  insideManagementArea && necessary && coveredType && !basinManaged

theorem basinAuthorityException (insideManagementArea necessary coveredType : Bool) :
    requiresWaterAuthorityApproval insideManagementArea necessary coveredType true = false := by
  simp [requiresWaterAuthorityApproval]

example : requiresWaterAuthorityApproval true true true false = true := by decide
example : requiresWaterAuthorityApproval false true true false = false := by decide
```

</details>

### [徐州市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0)

索引公布日 2006-01-13。

> 第八条　水行政主管部门或者流域管理机构应当会同国土资源行政主管部门，依据河道采砂规划制定年度采砂方案。年度采砂方案包括采砂范围、开采深度、采砂量、采砂期限、作业方式、作业工具、沿岸堆砂场数量和布局、弃料清除和堆物复平要求等内容。

[第 8 条 · 第一款 · 查看 Lean 形式化](徐州市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。水行政主管部门或者流域管理机构会同国土资源行政主管部门，依据河道采砂规划制定年度方案。 -/
def annualMiningPlanPreparation (waterAuthority basinAgency jointWithLandAuthority basedOnMiningPlan : Bool) : Bool :=
  (waterAuthority || basinAgency) && jointWithLandAuthority && basedOnMiningPlan

theorem basinPlanRequiresJointDraftAndBasis (joint basis : Bool) :
    annualMiningPlanPreparation false true joint basis = (joint && basis) := rfl

example : annualMiningPlanPreparation false true true true = true := rfl
example : annualMiningPlanPreparation true false false true = false := rfl
```

</details>

> 第十条　河道采砂权实行有偿出让。
> 国土资源行政主管部门应当通过招标、拍卖、挂牌等公平竞争方式出让河道采砂权。

[第 10 条 · 全文 · 查看 Lean 形式化](徐州市河道采砂管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。采砂权应有偿出让，且国土资源行政主管部门须采用招标、拍卖、挂牌等公平竞争方式。 -/
inductive MiningRightsTransferMethod where
  | tender | auction | listing | otherFairCompetition | noncompetitive

def isCompetitiveMiningRightsTransfer : MiningRightsTransferMethod → Bool
  | .noncompetitive => false
  | _ => true

def compliantMiningRightsTransfer (compensated : Bool) (method : MiningRightsTransferMethod) : Bool :=
  compensated && isCompetitiveMiningRightsTransfer method

theorem auctionWithoutCompensationFails :
    compliantMiningRightsTransfer false .auction = false := rfl

example : compliantMiningRightsTransfer true .listing = true := rfl
example : compliantMiningRightsTransfer true .noncompetitive = false := rfl
```

</details>

### [徐州市消防救援条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920)

索引公布日 2025-12-08，施行日 2026-02-01。

> 第九条　公共消防设施、消防装备应当与消防安全需要相适应，不足或者不适应实际需要的，消防救援机构应当书面报告本级人民政府，人民政府应当及时组织有关部门增建、改建、配置或者进行技术改造。

[第 9 条 · 第二句 · 查看 Lean 形式化](徐州市消防救援条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。公共消防设施或消防装备不足或者不适应实际需要时，消防救援机构须书面报告本级人民政府。 -/
def writtenReportRequired
    (facilitiesInsufficient facilitiesUnsuitable equipmentInsufficient equipmentUnsuitable : Bool) : Bool :=
  facilitiesInsufficient || facilitiesUnsuitable || equipmentInsufficient || equipmentUnsuitable

theorem equipmentMismatchRequiresWrittenReport (facilitiesInsufficient facilitiesUnsuitable equipmentInsufficient : Bool) :
    writtenReportRequired facilitiesInsufficient facilitiesUnsuitable equipmentInsufficient true = true := by
  simp [writtenReportRequired]

example : writtenReportRequired true false false false = true := by decide
example : writtenReportRequired false false false false = false := by decide
```

</details>

> 第三十一条　对因参加执勤训练、火灾扑救和应急救援等工作受伤、致残或者死亡人员的医疗、抚恤政策，国家综合性消防救援队人员，按照国家有关规定执行；政府专职消防员和单位专职消防队员，按照工伤保险等规定执行；被确认为见义勇为人员的志愿消防队员和其他人员，按照奖励和保护见义勇为人员的规定执行；符合评定烈士条件的，按照国家有关烈士褒扬的规定办理。
> 建立专职消防队和志愿消防队的单位应当为消防队员投保人身意外伤害保险。

[第 31 条 · 第二款 · 查看 Lean 形式化](徐州市消防救援条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。建立专职消防队和志愿消防队的单位应当为消防队员投保人身意外伤害保险。 -/
def accidentInsuranceRequired
    (establishedFullTimeTeam establishedVolunteerTeam isUnitFirefighter : Bool) : Bool :=
  establishedFullTimeTeam && establishedVolunteerTeam && isUnitFirefighter

theorem memberOfUnitWithBothTeamsRequiresInsurance :
    accidentInsuranceRequired true true true = true := by decide

example : accidentInsuranceRequired true true true = true := by decide
example : accidentInsuranceRequired true true false = false := by decide
```

</details>

### [徐州市消防条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88)

索引公布日 2023-10-11，施行日 2024-01-01。

> 第三十条　消防设施维护保养检测、消防安全评估等消防技术服务机构及其执业人员，应当依法开展社会消防技术服务活动，接受消防救援机构的监督管理。
> 建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，应当依法开展消防审验技术服务活动，接受住房和城乡建设部门的监督管理。

[第 30 条 · 两类消防技术服务的行业义务 · 查看 Lean 形式化](徐州市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类消防技术服务的行业义务。消防技术服务与消防审验技术服务均须依法开展，并按业务类别接受对应部门监督管理。 -/
inductive FireServiceKind where
  | socialTechnical
  | constructionReview

def fireServiceCompliant (kind : FireServiceKind)
    (lawfulWork fireRescueOversight housingConstructionOversight : Bool) : Bool :=
  lawfulWork && (match kind with
    | .socialTechnical => fireRescueOversight
    | .constructionReview => housingConstructionOversight)

theorem otherSupervisorInsufficient (lawful : Bool) :
    fireServiceCompliant .socialTechnical lawful false true = false ∧
    fireServiceCompliant .constructionReview lawful true false = false := by
  cases lawful <;> decide

example : fireServiceCompliant .socialTechnical true true false = true := by decide
example : fireServiceCompliant .constructionReview true true false = false := by decide
example : fireServiceCompliant .constructionReview true false true = true := by decide
```

</details>

> 第三十四条　符合条件的政府专职消防救援队登记为事业单位法人。政府专职消防救援队应当与国家综合性消防救援队伍实行统一指挥、统一纪律、统一训练、统一荣誉。
> 建立专职消防队的人民政府应当为消防队队员办理人身意外伤害保险；建立专职消防队的企、事业单位应当为消防队队员办理人身意外伤害保险。

[第 34 条 · 末款专职消防队队员保险 · 查看 Lean 形式化](徐州市消防条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款专职消防队队员保险。建立专职消防队的人民政府、企业或事业单位须为队员办理人身意外伤害保险。 -/
inductive FullTimeTeamOrganizer where
  | government
  | enterprise
  | publicInstitution
  | other

def accidentInsuranceRequired (organizer : FullTimeTeamOrganizer)
    (establishedTeam : Bool) : Bool :=
  establishedTeam && (match organizer with
    | .government | .enterprise | .publicInstitution => true
    | .other => false)

def memberInsuranceCompliant (organizer : FullTimeTeamOrganizer)
    (establishedTeam insuredMember : Bool) : Bool :=
  !accidentInsuranceRequired organizer establishedTeam || insuredMember

theorem uninsuredMemberViolatesDuty :
    memberInsuranceCompliant .government true false = false ∧
    memberInsuranceCompliant .enterprise true false = false ∧
    memberInsuranceCompliant .publicInstitution true false = false := by decide

example : memberInsuranceCompliant .government true true = true := by decide
example : memberInsuranceCompliant .enterprise true false = false := by decide
example : memberInsuranceCompliant .publicInstitution false false = true := by decide
```

</details>

### [徐州市淮海战役红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7)

索引公布日 2025-02-05，施行日 2025-07-01。

> 第二条　淮海战役是解放战争进入重大转折阶段，人民解放军华东野战军、中原野战军以及部分地方武装，在中共中央和中央军委的领导统率下，于一九四八年十一月六日至一九四九年一月十日，在以徐州为中心，东起海州、西止商丘、北至临城、南达淮河的地区与国民党军队进行的一场战略决战，基本解放了长江以北广大地区，为中国人民解放军打过长江去、解放全中国奠定了胜利的基础。
> 本市宣传和弘扬淮海战役革命精神，将淮海战役革命精神作为社会主义精神文明建设的重要内容，树立崇尚英雄、缅怀先烈的良好风尚，发挥淮海战役红色资源固本培元、凝心聚力、铸魂育人、推动发展的社会功能。

[第 2 条 · 革命精神宣传弘扬及红色资源的社会功能 · 查看 Lean 形式化](徐州市淮海战役红色资源保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 革命精神宣传弘扬及红色资源的社会功能。本市宣传弘扬革命精神并纳入精神文明建设，培育崇尚英雄和缅怀先烈的风尚，发挥红色资源的社会功能 -/
structure CivicPromotion where
  promotesSpirit : Bool
  includesInCivicDevelopment : Bool
  honorsHeroes : Bool
  commemoratesMartyrs : Bool
  developsSocialFunctions : Bool

def civicPromotionComplete (action : CivicPromotion) : Bool :=
  action.promotesSpirit && action.includesInCivicDevelopment &&
    action.honorsHeroes && action.commemoratesMartyrs && action.developsSocialFunctions

theorem civilizationInclusionRequired
    (promotes honors commemorates functions : Bool) :
    civicPromotionComplete ⟨promotes, false, honors, commemorates, functions⟩ = false := by
  cases promotes <;> rfl

example : civicPromotionComplete ⟨true, true, true, true, true⟩ = true := by decide
example : civicPromotionComplete ⟨true, true, true, false, true⟩ = false := by decide
```

</details>

> 第二十九条　本市将淮海战役红色资源传承弘扬融入旅游节、书香徐州等文化活动，利用机场、车站以及行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地。

[第 29 条 · 文化活动及公共空间中的传承弘扬 · 查看 Lean 形式化](徐州市淮海战役红色资源保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化活动及公共空间中的传承弘扬。本市将红色资源传承弘扬融入文化活动并利用公共空间拓展宣传阵地 -/
def outreachMeasuresImplemented (integratedIntoCulturalEvents publicSpacesUsedToExpandOutreach : Bool) :
    Bool :=
  integratedIntoCulturalEvents && publicSpacesUsedToExpandOutreach

theorem publicSpaceMeasuresRequired (integrated : Bool) :
    outreachMeasuresImplemented integrated false = false := by
  cases integrated <;> rfl

example : outreachMeasuresImplemented true true = true := by decide
example : outreachMeasuresImplemented false true = false := by decide
```

</details>

> 第三十一条　具备开放条件的淮海战役不可移动红色物质资源，应当按照有关规定，免费或者优惠向社会公众开放，提供陈列展览、展示体验等服务，并运用互联网、大数据等信息技术，推动展览展示方式融合创新。

[第 31 条 · 不可移动红色物质资源的开放服务 · 查看 Lean 形式化](徐州市淮海战役红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动红色物质资源的开放服务。具备开放条件的资源应依法向公众免费或者优惠开放，提供陈列展览、展示体验等服务，并运用信息技术推动展览展示方式融合创新。 -/
def accessDuty (ready publicAccess freeAccess discounted services digitalInnovation : Bool) : Bool :=
  !ready || (publicAccess && (freeAccess || discounted) && services && digitalInnovation)

theorem public_access_requires_services (freeAccess discounted : Bool) :
    accessDuty true true freeAccess discounted false true = false := by
  cases freeAccess <;> cases discounted <;> decide

example : accessDuty true true false true true true = true := by decide
example : accessDuty true true true false true false = false := by decide
example : accessDuty false false false false false false = true := by decide
```

</details>

> 第三十三条　淮海战役红色资源展览展示应当以史实为基础，坚持政治性、思想性、艺术性相统一。展览展示内容和解说词应当确保准确、完整、权威，并按照有关规定履行报批或者备案手续。

[第 33 条 · 红色资源的展览展示 · 查看 Lean 形式化](徐州市淮海战役红色资源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源的展览展示。展览展示应以史实为基础，坚持政治性、思想性、艺术性相统一。内容和解说词应准确、完整、权威，并按适用规定履行报批或备案手续。 -/
inductive ExhibitionProcedure where
  | approval
  | filing

def exhibitionCompliant (historicalBasis unified accurate complete authoritative : Bool)
    (required : ExhibitionProcedure) (approved filed : Bool) : Bool :=
  historicalBasis && unified && accurate && complete && authoritative &&
    (match required with
    | .approval => approved
    | .filing => filed)

theorem exhibition_requires_applicable_procedure (required : ExhibitionProcedure) :
    exhibitionCompliant true true true true true required false false = false := by
  cases required <;> decide

example : exhibitionCompliant true true true true true .filing false true = true := by decide
example : exhibitionCompliant true true true true true .approval false true = false := by decide
example : exhibitionCompliant true true false true true .approval true false = false := by decide
```

</details>

### [徐州市爱国卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b)

国家库快照版本 4028abcc61277793016127cad1680b3b。

> 第五条　每年四月和每周周末为本市爱国卫生月和卫生日。

[第 5 条 · 卫生月和卫生日 · 查看 Lean 形式化](徐州市爱国卫生管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生月和卫生日。每年四月为爱国卫生月，每周周末为卫生日。 -/
def sanitationObservance (month : Nat) (weekend : Bool) : Bool × Bool :=
  (month == 4, weekend)

theorem sanitationObservanceSchedule (month : Nat) (weekend : Bool) :
    (sanitationObservance month weekend).1 = true ↔ month = 4 := by
  simp [sanitationObservance]

example : sanitationObservance 4 true = (true, true) := by decide
example : sanitationObservance 5 false = (false, false) := by decide
example : sanitationObservance 5 true = (false, true) := by decide
```

</details>

> 第六条　消杀老鼠、苍蝇、蚊子、蟑螂等病媒生物所需经费，公共无主地区由各级政府承担，其余的由单位和住户承担。

[第 6 条 · 经费承担 · 查看 Lean 形式化](徐州市爱国卫生管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费承担。公共无主地区的病媒生物防制经费由各级政府承担，其余由单位和住户承担。 -/
inductive VectorControlPayer where
  | governments | organizationsAndHouseholds
  deriving DecidableEq

def vectorControlPayer (publicArea withoutOwner : Bool) : VectorControlPayer :=
  if publicArea && withoutOwner then .governments else .organizationsAndHouseholds

theorem governmentFundingIff (publicArea withoutOwner : Bool) :
    vectorControlPayer publicArea withoutOwner = .governments ↔
      publicArea = true ∧ withoutOwner = true := by
  cases publicArea <;> cases withoutOwner <;> decide

example : vectorControlPayer true true = .governments := by decide
example : vectorControlPayer true false = .organizationsAndHouseholds := by decide
```

</details>

> 第十一条　爱国卫生工作实行目标管理责任制和爱卫会成员单位分工负责制。

[第 11 条 · 工作责任制 · 查看 Lean 形式化](徐州市爱国卫生管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作责任制。工作实行目标管理责任制及爱卫会成员单位分工负责制。 -/
def sanitationAccountability (targetManagementResponsibility assignedCommitteeMemberResponsibilities : Bool) : Bool :=
  targetManagementResponsibility && assignedCommitteeMemberResponsibilities

theorem sanitationAccountabilityIff (targetManagementResponsibility assignedCommitteeMemberResponsibilities : Bool) :
    sanitationAccountability targetManagementResponsibility assignedCommitteeMemberResponsibilities = true ↔ targetManagementResponsibility = true ∧ assignedCommitteeMemberResponsibilities = true := by
  simp [sanitationAccountability, Bool.and_eq_true]

example : sanitationAccountability true true = true := by decide
example : sanitationAccountability false true = false := by decide
example : sanitationAccountability true false = false := by decide
```

</details>

> 第十八条　医院、疗养院、生物制品厂、化学制品厂及其他产生有毒、有害废弃物的单位必须对废弃物进行无害化处理，严禁随意倾倒。

[第 18 条 · 废弃物处置义务 · 查看 Lean 形式化](徐州市爱国卫生管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废弃物处置义务。本条所列单位和其他产生有毒、有害废弃物的单位须对废弃物作无害化处理，严禁随意倾倒。 -/
def coveredWasteDisposal (covered harmlessTreatment arbitraryDumping : Bool) : Bool :=
  !covered || (harmlessTreatment && !arbitraryDumping)

theorem coveredWasteDisposalConditions (harmlessTreatment arbitraryDumping : Bool) :
    coveredWasteDisposal true harmlessTreatment arbitraryDumping = true ↔
    harmlessTreatment = true ∧ arbitraryDumping = false := by
  cases harmlessTreatment <;> cases arbitraryDumping <;> decide

example : coveredWasteDisposal true true false = true := by decide
example : coveredWasteDisposal true true true = false := by decide
```

</details>

> 第二十六条　爱国卫生执法人员执行公务时必须出示执法证件，爱国卫生监督员、检查员应当按照规定佩戴标志。

[第 26 条 · 执法证件与监督检查标志 · 查看 Lean 形式化](徐州市爱国卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法证件与监督检查标志。按人员角色和执行公务状态分别判断出示证件与佩戴标志义务 -/
def mustShowHealthEnforcementCard (isEnforcementOfficer onOfficialDuty : Bool) : Bool :=
  isEnforcementOfficer && onOfficialDuty

def mustWearHealthRoleSign (isSupervisor isInspector : Bool) : Bool :=
  isSupervisor || isInspector

theorem credentialsAndSignsByRole (officer onDuty supervisor inspector : Bool) :
    (mustShowHealthEnforcementCard officer onDuty = true ↔
      officer = true ∧ onDuty = true) ∧
    (mustWearHealthRoleSign supervisor inspector = true ↔
      supervisor = true ∨ inspector = true) := by
  simp [mustShowHealthEnforcementCard, mustWearHealthRoleSign]

example : mustShowHealthEnforcementCard true true = true ∧
    mustWearHealthRoleSign false true = true := by decide
example : mustShowHealthEnforcementCard true false = false ∧
    mustWearHealthRoleSign false false = false := by decide
```

</details>

> 第三十二条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请复议，也不提起诉讼又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。

[第 32 条 · 行政处罚决定的强制执行申请 · 查看 Lean 形式化](徐州市爱国卫生管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚决定的强制执行申请。期限届满且当事人既未申请复议又未提起诉讼并且未履行处罚决定时，由作出处罚决定的机关申请人民法院强制执行 -/
def mustApplyForCourtEnforcement
    (deadlinePassed reviewRequested lawsuitFiled penaltyPerformed : Bool) : Bool :=
  deadlinePassed && !reviewRequested && !lawsuitFiled && !penaltyPerformed

theorem courtEnforcementApplicationConditions
    (expired reviewed sued performed : Bool) :
    mustApplyForCourtEnforcement expired reviewed sued performed = true ↔
      expired = true ∧ reviewed = false ∧ sued = false ∧ performed = false := by
  simp [mustApplyForCourtEnforcement, and_assoc]

example : mustApplyForCourtEnforcement true false false false = true := by decide
example : mustApplyForCourtEnforcement true false true false = false := by decide
example : mustApplyForCourtEnforcement false false false false = false := by decide
```

</details>

### [徐州市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十九条　本市推行净菜上市、洁净农副产品进城。
> 新建面积一万平方米以上的农贸市场、农产品批发市场，应当同步配置果蔬菜皮等有机易腐垃圾就地处理设施。现有面积一万平方米以上的农产品批发市场，应当在本条例实施后三年内完成改造，实现果蔬菜皮等有机易腐垃圾就地处理。

[第 19 条 · 新建市场设施及现有批发市场改造 · 查看 Lean 形式化](徐州市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建市场设施及现有批发市场改造。面积达到一万平方米时，新建农贸或农产品批发市场须同步配置设施，现有农产品批发市场须在条例施行后三年内完成改造以实现就地处理 -/
inductive ProduceMarketKind where
  | farmers | wholesale | other
  deriving DecidableEq

def newProduceMarketComplies (kind : ProduceMarketKind) (areaSqM : Nat)
    (onSiteFacilityInstalledConcurrently : Bool) : Prop :=
  (kind = .farmers ∨ kind = .wholesale) ∧ 10000 ≤ areaSqM →
    onSiteFacilityInstalledConcurrently = true

def existingProduceMarketComplies (kind : ProduceMarketKind) (areaSqM : Nat)
    (retrofitCompletedWithinThreeYears onSiteTreatmentAchieved : Bool) : Prop :=
  kind = .wholesale ∧ 10000 ≤ areaSqM →
    retrofitCompletedWithinThreeYears = true ∧ onSiteTreatmentAchieved = true

theorem atAreaThresholdRequiresFacilityAndTimelyRetrofit :
    ¬ newProduceMarketComplies .farmers 10000 false ∧
    ¬ newProduceMarketComplies .wholesale 10000 false ∧
    ¬ existingProduceMarketComplies .wholesale 10000 false true := by
  unfold newProduceMarketComplies existingProduceMarketComplies
  decide

example : newProduceMarketComplies .wholesale 9999 false := by
  unfold newProduceMarketComplies
  decide

example : existingProduceMarketComplies .wholesale 10000 true true := by
  unfold existingProduceMarketComplies
  decide

example : ¬ existingProduceMarketComplies .wholesale 10000 true false := by
  unfold existingProduceMarketComplies
  decide

example : existingProduceMarketComplies .farmers 10000 false false := by
  unfold existingProduceMarketComplies
  decide
```

</details>

> 第三十二条　生活垃圾处理单位应当按照有关规定和技术规范处理生活垃圾，并遵守下列规定：
> （一）按照规定配备管理、操作人员和生活垃圾处理设施、设备，保证设施、设备正常运行；
> （二）对接收的生活垃圾进行分类处理；
> （三）如实计量、记录每日接收、处置生活垃圾的来源、数量、类别等信息，并录入生活垃圾管理信息系统；
> （四）法律、法规规定的有关生活垃圾处理的其他要求。

[第 32 条 · 处理单位的日常计量、记录及信息系统录入 · 查看 Lean 形式化](徐州市生活垃圾管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理单位的日常计量、记录及信息系统录入。就第三项列明的来源、数量、类别，须如实计量和记录每日接收及处置信息，并录入生活垃圾管理信息系统 -/
structure DailyWasteReporting where
  accuratelyMeasuredAndRecorded : Bool
  receivedSourceQuantityAndCategoryRecorded : Bool
  disposedSourceQuantityAndCategoryRecorded : Bool
  enteredInManagementSystem : Bool

def compliesWithDailyWasteReporting (report : DailyWasteReporting) : Bool :=
  report.accuratelyMeasuredAndRecorded &&
    report.receivedSourceQuantityAndCategoryRecorded &&
    report.disposedSourceQuantityAndCategoryRecorded &&
    report.enteredInManagementSystem

theorem dailyRecordsAloneAreInsufficient (report : DailyWasteReporting)
    (missingEntry : report.enteredInManagementSystem = false) :
    compliesWithDailyWasteReporting report = false := by
  simp [compliesWithDailyWasteReporting, missingEntry]

example : compliesWithDailyWasteReporting ⟨true, true, true, true⟩ = true := by
  decide

example : compliesWithDailyWasteReporting ⟨true, true, false, true⟩ = false := by
  decide

example : compliesWithDailyWasteReporting ⟨true, true, true, false⟩ = false := by
  decide
```

</details>

### [徐州市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8)

索引公布日 2023-01-31，施行日 2023-03-01。

> 第十五条　销售、转让使用过的电梯，应当向购买者或者受让者提供原使用单位的特种设备使用登记注销证明、安全技术档案和检验合格证明。

[第 15 条 · 二手电梯销售转让的证明材料 · 查看 Lean 形式化](徐州市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二手电梯销售转让的证明材料。对已经发生的二手电梯销售或转让，检查三份应提供给买受人或受让人的材料是否齐备。 -/
def usedElevatorDocumentsComplete (cancellation technicalArchive inspectionCertificate : Bool) : Bool :=
  cancellation && technicalArchive && inspectionCertificate

theorem missingCancellationCertificate (technicalArchive inspectionCertificate : Bool) :
    usedElevatorDocumentsComplete false technicalArchive inspectionCertificate = false := by
  rfl

example : usedElevatorDocumentsComplete true true true = true := by decide
example : usedElevatorDocumentsComplete true false true = false := by decide
```

</details>

> 第三十五条　对学校、幼儿园、医院、车站、宾馆、商场、体育场馆、展览馆、公园等公共场所使用的电梯，举办重要会议或者重大活动场所使用的电梯，以及使用年限超过十五年的电梯，特种设备安全监督管理部门应当实施重点安全监督检查。

[第 35 条 · 重点安全监督检查范围 · 查看 Lean 形式化](徐州市电梯安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点安全监督检查范围。公共场所、举办重要会议或重大活动的场所，以及使用年限超过十五年，均可独立触发重点安全监督检查。年限以整年加不足整年的尾数表示。 -/
def priorityInspection (publicVenue importantMeeting majorEvent : Bool)
    (wholeYears : Nat) (hasPartialYear : Bool) : Bool :=
  publicVenue || importantMeeting || majorEvent ||
    (decide (15 < wholeYears) || (wholeYears == 15 && hasPartialYear))

theorem exactlyFifteenYearsWithoutVenueTrigger :
    priorityInspection false false false 15 false = false := by decide

example : priorityInspection false false false 15 true = true := by decide
example : priorityInspection true false false 1 false = true := by decide
example : priorityInspection false false false 14 true = false := by decide
```

</details>

### [徐州市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37)

索引公布日 2023-10-10，施行日 2024-01-01。

> 第二十一条　构建以人民调解为基础，人民调解与行政调解、商事调解、司法调解等优势互补、衔接联动的大调解工作格局。

[第 21 条 · 全文 · 查看 Lean 形式化](徐州市矛盾纠纷预防化解条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。以人民调解为基础，行政、商事、司法调解协同。 -/
def coordinatedMediation21 (peoplesMediationFoundation administrativeMediation commercialMediation judicialMediation coordinated : Bool) : Bool := peoplesMediationFoundation && administrativeMediation && commercialMediation && judicialMediation && coordinated
theorem coordinatedMediation21Positive : coordinatedMediation21 true true true true true = true := rfl
example : coordinatedMediation21 true true true true true = true := rfl
example : coordinatedMediation21 false true true true true = false := rfl
```

</details>

> 第二十六条　当事人经人民调解、行政调解、商事调解等依法设立的调解组织调解，自愿依法达成的民事调解协议，可以向人民法院申请司法确认。经人民法院司法确认后，一方当事人不履行或者不完全履行的，对方当事人可以向人民法院申请执行。
> 未达成调解协议的，经当事人同意，调解组织可以在调解笔录上记载当事人没有争议的事实，由当事人签字或者盖章确认。

[第 26 条 · 第一款的申请执行 · 查看 Lean 形式化](徐州市矛盾纠纷预防化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的申请执行。经法院司法确认的民事调解协议，一方不履行或仅部分履行时，对方可以申请执行。 -/
inductive SettlementPerformance where
  | none | incomplete | full

def mayApplyForExecution (judiciallyConfirmed : Bool) (performance : SettlementPerformance) : Bool :=
  judiciallyConfirmed && (match performance with
    | .none | .incomplete => true
    | .full => false)

theorem confirmedAgreementExecution (confirmed : Bool) (performance : SettlementPerformance) :
    mayApplyForExecution confirmed performance = true ↔
      confirmed = true ∧ (performance = .none ∨ performance = .incomplete) := by
  cases confirmed <;> cases performance <;> simp [mayApplyForExecution]

example : mayApplyForExecution true .incomplete = true := rfl
example : mayApplyForExecution false .none = false := rfl
example : mayApplyForExecution true .full = false := rfl
```

</details>

> 第二十七条　公证机构对于具有给付内容并载明债务人愿意接受强制执行承诺的和解协议、调解协议，经当事人申请可以依法办理具有强制执行效力的债权文书公证。

[第 27 条 · 和解协议及调解协议的债权文书公证 · 查看 Lean 形式化](徐州市矛盾纠纷预防化解条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 和解协议及调解协议的债权文书公证。具有给付内容、载明债务人接受强制执行承诺并经当事人申请的和解协议或调解协议，可以依法办理具有强制执行效力的债权文书公证。 -/
def eligibleForEnforceableNotarization
    (hasPaymentOrPerformance recordsDebtorCommitment partiesApplied : Bool) : Bool :=
  hasPaymentOrPerformance && (recordsDebtorCommitment && partiesApplied)

theorem enforceableNotarizationConditions
    (hasPaymentOrPerformance recordsDebtorCommitment partiesApplied : Bool) :
    eligibleForEnforceableNotarization hasPaymentOrPerformance recordsDebtorCommitment partiesApplied = true ↔
      hasPaymentOrPerformance = true ∧ recordsDebtorCommitment = true ∧ partiesApplied = true := by
  simp [eligibleForEnforceableNotarization, Bool.and_eq_true]

example : eligibleForEnforceableNotarization true true true = true := rfl
example : eligibleForEnforceableNotarization true false true = false := rfl
```

</details>

### [徐州市老年教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f)

索引公布日 2007-07-27。

> 第三条　老年教育是社会公益性事业，是终身教育体系和老龄事业的重要组成部分。

[第 3 条 · 老年教育的公益属性和体系归属 · 查看 Lean 形式化](徐州市老年教育条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老年教育的公益属性和体系归属。老年教育是社会公益性事业，并且是终身教育体系和老龄事业的重要组成部分 -/
inductive EducationAttribute where
  | publicWelfareUndertaking
  | essentialPartOfLifelongEducation
  | essentialPartOfOlderPersonsAffairs
  | commercialUndertaking

def elderEducationAttributes (category : EducationAttribute) : Bool :=
  match category with
  | .publicWelfareUndertaking
  | .essentialPartOfLifelongEducation
  | .essentialPartOfOlderPersonsAffairs => true
  | .commercialUndertaking => false

theorem elderEducationHasAllThreeAttributes :
    elderEducationAttributes .publicWelfareUndertaking = true ∧
    elderEducationAttributes .essentialPartOfLifelongEducation = true ∧
    elderEducationAttributes .essentialPartOfOlderPersonsAffairs = true := by decide

example : elderEducationAttributes .essentialPartOfOlderPersonsAffairs = true := by decide
example : elderEducationAttributes .commercialUndertaking = false := by decide
```

</details>

> 第八条　镇人民政府、街道办事处应当鼓励和扶持社区、村组设置老年教育场所或者与老年教育机构联合设置老年教育辅导站，方便老年人就近学习、活动。

[第 8 条 · 基层老年教育设施的鼓励和扶持 · 查看 Lean 形式化](徐州市老年教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层老年教育设施的鼓励和扶持。镇人民政府和街道办事处应当鼓励和扶持社区、村组设置老年教育场所，或者与老年教育机构联合设置辅导站。 -/
inductive LocalOrganizer where
  | community | villageGroup | other
  deriving DecidableEq

def setupSupportDuty (organizer : LocalOrganizer)
    (educationVenue jointTutoringStation : Prop) : Prop :=
  (organizer = .community ∨ organizer = .villageGroup) ∧
    (educationVenue ∨ jointTutoringStation)

theorem jointTutoringStationSupported (organizer : LocalOrganizer)
    (educationVenue jointTutoringStation : Prop)
    (eligible : organizer = .community ∨ organizer = .villageGroup)
    (joint : jointTutoringStation) :
    setupSupportDuty organizer educationVenue jointTutoringStation :=
  ⟨eligible, Or.inr joint⟩

example : setupSupportDuty .villageGroup False True := by
  unfold setupSupportDuty
  decide
example : ¬ setupSupportDuty .community False False := by
  unfold setupSupportDuty
  decide
```

</details>

> 第十三条　新建、改建、扩建老年教育机构，有关部门应当比照中小学校建设规费减免的规定减免相关费用。
> 有关部门和单位向老年教育机构收取的煤（气）、水、电、供热及检验、检测、鉴定等费用，应当比照向中小学校收费的标准收取。
> 老年教育机构的设施和场所不用于老年教育的，不享受前两款规定的优惠待遇。

[第 13 条 · 老年教育机构建设规费和服务收费优惠 · 查看 Lean 形式化](徐州市老年教育条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老年教育机构建设规费和服务收费优惠。用于老年教育的设施、场所，新建、改建或扩建机构的相关建设规费比照中小学校减免，列明的服务收费比照中小学校收费标准；非老年教育用途排除两类优惠。 -/
def elderEducationConstructionPreference (educationUse constructionProject : Prop) : Prop :=
  educationUse ∧ constructionProject

def elderEducationServiceRate (educationUse coveredService : Prop) : Prop :=
  educationUse ∧ coveredService

theorem nonEducationUseExcludesPreferences (educationUse constructionProject coveredService : Prop)
    (noUse : ¬ educationUse) :
    ¬ elderEducationConstructionPreference educationUse constructionProject ∧
      ¬ elderEducationServiceRate educationUse coveredService :=
  ⟨fun qualifies => noUse qualifies.1, fun qualifies => noUse qualifies.1⟩

example : elderEducationConstructionPreference True True := by
  unfold elderEducationConstructionPreference
  decide
example : ¬ elderEducationServiceRate False True := by
  unfold elderEducationServiceRate
  decide
```

</details>

### [徐州市节约用水条例](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6)

索引公布日 2020-12-09，施行日 2021-01-01。

> 第二十五条　现制现售饮用水经营单位、使用净化水设备并产生尾水的单位，应当安装尾水回收设施，对尾水进行利用，不得直接排入污水管网。

[第 25 条 · 尾水回收与利用 · 查看 Lean 形式化](徐州市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 尾水回收与利用。对现制现售饮用水经营单位和使用净化水设备且产生尾水的单位，检查设施、利用和禁止直排三项要求。 -/
def tailwaterRuleApplies (onSiteWaterSeller usesPurifier generatesTailwater : Bool) : Bool :=
  onSiteWaterSeller || (usesPurifier && generatesTailwater)

def satisfiesTailwaterRule (onSiteWaterSeller usesPurifier generatesTailwater
    installedRecovery reusesTailwater directlyDischargesToSewer : Bool) : Bool :=
  !tailwaterRuleApplies onSiteWaterSeller usesPurifier generatesTailwater ||
    (installedRecovery && reusesTailwater && !directlyDischargesToSewer)

theorem directSewerDischargeViolatesTailwaterRule
    (seller purifier tailwater : Bool)
    (covered : tailwaterRuleApplies seller purifier tailwater = true) :
    satisfiesTailwaterRule seller purifier tailwater true true true = false := by
  simp [satisfiesTailwaterRule, covered]

example : satisfiesTailwaterRule true false false true true false = true := by decide
example : satisfiesTailwaterRule false true true true false false = false := by decide
example : satisfiesTailwaterRule false true false false false true = true := by decide
```

</details>

> 第三十四条　再生水应当纳入水资源统一配置。水行政主管部门应当根据本条例，对有条件使用再生水的，在下达用水计划时，优先配置再生水。对无正当理由未使用或者使用量未达到要求的计划用水户，应当核减其下一年度常规水源的用水计划。

[第 34 条 · 次年常规水源用水计划核减 · 查看 Lean 形式化](徐州市节约用水条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 次年常规水源用水计划核减。检查是否为计划用水户、是否有正当理由，以及是否未使用再生水或使用量未达到要求。 -/
def mustReduceNextConventionalWaterPlan
    (plannedUser justified usedReclaimedWater metUsageRequirement : Bool) : Bool :=
  plannedUser && !justified && (!usedReclaimedWater || !metUsageRequirement)

theorem insufficientReuseStillRequiresReduction :
    mustReduceNextConventionalWaterPlan true false true false = true := by decide

example : mustReduceNextConventionalWaterPlan true false false false = true := by decide
example : mustReduceNextConventionalWaterPlan true true true false = false := by decide
example : mustReduceNextConventionalWaterPlan false false false false = false := by decide
```

</details>

### [徐州市行政执法监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332)

索引公布日 2006-12-01。

> 第五条　市、县（市、区）人民政府及其所属工作部门的工作人员，应当具备下列条件，方可从事行政执法监督工作：
> （一）从事法制工作；
> （二）取得大专以上法律专业学历，或者取得非法律专业本科以上学历；
> （三）经培训合格，取得行政执法监督证。

[第 5 条 · 从事行政执法监督的工作人员 · 查看 Lean 形式化](徐州市行政执法监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从事行政执法监督的工作人员。法制工作、学历与培训持证须同时符合，学历标准依专业区分。 -/
def qualifiesForSupervision (legalWork lawDegree college bachelor trained certified : Bool) : Bool :=
  legalWork && ((lawDegree && college) || (!lawDegree && bachelor)) && trained && certified

theorem supervisionQualificationIff (legalWork lawDegree college bachelor trained certified : Bool) :
    qualifiesForSupervision legalWork lawDegree college bachelor trained certified = true ↔
      legalWork = true ∧ ((lawDegree = true ∧ college = true) ∨
        (lawDegree = false ∧ bachelor = true)) ∧ trained = true ∧ certified = true := by
  cases legalWork <;> cases lawDegree <;> cases college <;> cases bachelor <;>
    cases trained <;> cases certified <;> decide

example : qualifiesForSupervision true true true false true true = true := by decide
example : qualifiesForSupervision true false true false true true = false := by decide
example : qualifiesForSupervision true false true true true false = false := by decide
```

</details>

> 第十九条　不履行法定职责的，政府法制工作机构应当通知限期履行，逾期不履行的，予以通报，并建议有权机关追究有关责任人的责任。

[第 19 条 · 行政执法法定职责未履行的监督 · 查看 Lean 形式化](徐州市行政执法监督条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法法定职责未履行的监督。未履责应通知限期履行；逾期仍未履责则通报并建议有权机关追责。 -/
def mustNotifyPerformance (legalDutyApplies performed : Bool) : Bool :=
  legalDutyApplies && !performed

def mustReportAndRecommendAccountability (deadlineElapsed stillUnperformed : Bool) : Bool :=
  deadlineElapsed && stillUnperformed

theorem escalateUnperformedDutyIff (deadlineElapsed stillUnperformed : Bool) :
    mustReportAndRecommendAccountability deadlineElapsed stillUnperformed = true ↔
      deadlineElapsed = true ∧ stillUnperformed = true := by
  cases deadlineElapsed <;> cases stillUnperformed <;> decide

example : mustNotifyPerformance false false = false := by decide
example : mustNotifyPerformance true true = false := by decide
example : mustNotifyPerformance true false = true ∧
    mustReportAndRecommendAccountability true true = true := by decide
example : mustReportAndRecommendAccountability false true = false := by decide
example : mustReportAndRecommendAccountability true false = false := by decide
```

</details>

### [徐州市质量促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b)

索引公布日 2018-09-28，施行日 2018-11-01。

> 第七条　市、县（市）、区人民政府应当加强对质量工作的组织领导，履行下列质量促进工作职责：
> （一）将质量促进工作纳入国民经济和社会发展规划，制定质量发展政策、规划和年度工作计划；
> （二）建设适应经济社会发展需求的标准、计量、认证认可、检验检测等质量基础设施；
> （三）建立质量人才培养、引进和管理的引导机制与支持政策；
> （四）建立财政保障和激励机制；
> （五）建立和完善质量考评机制；
> （六）依法开展其他质量促进工作。

[第 7 条 · 第七条第一至五项所列职责 · 查看 Lean 形式化](徐州市质量促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第一至五项所列职责。核对规划与年度计划、基础设施、人才政策、财政激励和考评五组明列事项。 -/
def listedQualityDuties (planning infrastructure talent funding appraisal : Bool) : Bool :=
  planning && infrastructure && talent && funding && appraisal

theorem listedQualityDuties_when_all :
    listedQualityDuties true true true true true = true := by decide

example : listedQualityDuties true true true true true = true := by decide
example : listedQualityDuties true true true false true = false := by decide
```

</details>

> 第九条　行业协会以及其他组织应当履行下列责任:
> （一）开展质量宣传教育，提高行业组织质量意识；
> （二）为企事业单位、会员或者组织成员单位提供质量、标准、品牌、人才、信用体系建设等方面的服务；
> （三）受理行业内质量投诉，调解质量纠纷；
> （四）建立行业经营自律规范、自律公约和职业道德准则，履行社会责任；
> （五）法律、法规规定的其他质量工作。

[第 9 条 · 第九条第三项 · 查看 Lean 形式化](徐州市质量促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第三项。行业协会等组织在行业内质量争议处理中承担投诉受理与纠纷调解两项责任。 -/
def qualityComplaintDuty (acceptsComplaints mediatesDisputes : Bool) : Bool :=
  acceptsComplaints && mediatesDisputes

theorem qualityComplaintDuty_requires_mediation (acceptsComplaints : Bool) :
    qualityComplaintDuty acceptsComplaints false = false := by
  cases acceptsComplaints <;> decide

example : qualityComplaintDuty true true = true := by decide
example : qualityComplaintDuty false true = false := by decide
```

</details>

### [徐州市轨道交通条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e)

索引公布日 2019-07-26，施行日 2019-09-01。

> 第十七条　轨道交通建设工程施工对城市交通安全造成影响的，公安机关交通管理部门应当会同住房和城乡建设、交通运输、城市管理等有关主管部门和轨道交通经营单位编制交通疏解方案，避免或者减少对城市交通造成的影响，并将方案提前向社会公告。

[第 17 条 · 交通疏解方案的编制与公告 · 查看 Lean 形式化](徐州市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通疏解方案的编制与公告。施工影响城市交通安全时，公安机关交通管理部门应会同有关主管部门及轨道交通经营单位编制方案并提前公告 -/
def trafficPlanProcedure (affectsTrafficSafety jointlyPrepared announcedInAdvance : Bool) : Bool :=
  !affectsTrafficSafety || (jointlyPrepared && announcedInAdvance)

theorem trafficPlanProcedureWhenAffected (jointlyPrepared announcedInAdvance : Bool) :
    trafficPlanProcedure true jointlyPrepared announcedInAdvance =
      (jointlyPrepared && announcedInAdvance) := rfl

example : trafficPlanProcedure true true true = true := rfl
example : trafficPlanProcedure true true false = false := rfl
example : trafficPlanProcedure true false true = false := rfl
example : trafficPlanProcedure false false false = true := rfl
```

</details>

> 第二十三条　在轨道交通特别保护区内，除下列工程建设项目外，不得进行其他建设活动：
> 依法办理许可手续的市政、交通、水务、园林和人防等工程；
> 应急抢修；
> （三）控制保护区设立前已经取得规划许可的建设项目；
> （四）依法取得规划、建设许可的改建、扩建项目；
> （五）经依法批准的与轨道交通整体设计、融合建设的建设项目。

[第 23 条 · 全文 · 查看 Lean 形式化](徐州市轨道交通条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。特别保护区禁止非列举建设，依法许可等法定项目除外。 -/
def specialRailZoneProhibition23 (specialZone construction licensedPublicWorks emergencyRepair priorPlanningPermit licensedAlteration approvedIntegratedRail : Bool) : Bool := specialZone && construction && !(licensedPublicWorks || emergencyRepair || priorPlanningPermit || licensedAlteration || approvedIntegratedRail)
theorem specialRailZoneProhibition23Positive : specialRailZoneProhibition23 true true false false false false false = true := rfl
example : specialRailZoneProhibition23 true true false false false false false = true := rfl
example : specialRailZoneProhibition23 true true false false false false true = false := rfl
```

</details>

> 第三十二条　轨道交通票价实行政府定价。
> 制定和调整轨道交通票价应当依法进行，广泛听取社会各方面意见。

[第 32 条 · 轨道交通票价制定和调整 · 查看 Lean 形式化](徐州市轨道交通条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轨道交通票价制定和调整。票价实行政府定价，制定和调整均须依法进行并广泛听取社会各方面意见 -/
inductive FareAction where
  | set
  | adjust

def fareProcedure (action : FareAction)
    (governmentPricing lawful broadConsultation : Bool) : Bool :=
  match action with
  | .set | .adjust => governmentPricing && lawful && broadConsultation

theorem fareSettingAndAdjustmentRequirements (action : FareAction)
    (governmentPricing lawful broadConsultation : Bool) :
    fareProcedure action governmentPricing lawful broadConsultation =
      (governmentPricing && lawful && broadConsultation) := by
  cases action <;> rfl

example : fareProcedure .set true true true = true := rfl
example : fareProcedure .adjust true true false = false := rfl
example : fareProcedure .set false true true = false := rfl
```

</details>

### [徐州市集中供热条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202508/t20250805_1191906.shtml)

2025年6月27日修订，2025年7月30日江苏省人大常委会批准。

> 第二十四条　已具备供热条件的住宅小区，用热户数达到小区总户数百分之四十以上的，供热企业应当供热。未达到上述标准的，由供用热双方依法协商达成一致后，可以供热。

[第 24 条 · 全条 · 查看 Lean 形式化](徐州市集中供热条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Result where
  | must | may | undetermined | invalid
  deriving DecidableEq, Repr

def classify (total users : Nat) (agreed : Bool) : Result :=
  if total = 0 ∨ total < users then .invalid
  else if 40 * total ≤ 100 * users then .must
  else if agreed then .may else .undetermined

theorem must_iff (total users : Nat) (agreed : Bool)
    (ht : 0 < total) (hu : users ≤ total) :
    classify total users agreed = .must ↔ (2 * total + 4) / 5 ≤ users := by
  unfold classify
  rw [if_neg (by omega)]
  split
  · simp <;> omega
  · cases agreed <;> simp <;> omega

example : classify 100 40 false = .must := by decide
example : classify 101 40 true = .may ∧ classify 101 40 false = .undetermined := by decide
example : classify 101 41 false = .must ∧ classify 0 0 true = .invalid := by decide
```

</details>

### [徐州市青年发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8)

索引公布日 2026-10-20，施行日 2026-12-01。

> 第二条　本市行政区域内青年发展促进工作适用本条例。
> 本条例所称青年，年龄范围在十四周岁以上、三十五周岁以下。涉及婚姻家庭、未成年人保护、就业创业等领域时，法律、法规、规章和政策另有规定的，适用其规定。

[第 2 条 · 适用范围与年龄 · 查看 Lean 形式化](徐州市青年发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围与年龄。市内青年发展促进工作按十四至三十五周岁（含两端）认定青年，相应领域另有规定时适用该规定 -/
def youthAgeUnderArticle2 (age : Nat) (specialRule : Option Bool) : Bool :=
  specialRule.getD (decide (14 ≤ age ∧ age ≤ 35))

theorem ordinaryYouthAgeIncludesBothBounds :
    youthAgeUnderArticle2 14 none = true ∧ youthAgeUnderArticle2 35 none = true := by
  decide

example : youthAgeUnderArticle2 13 none = false := by decide
example : youthAgeUnderArticle2 36 none = false := by decide
example : youthAgeUnderArticle2 16 (some false) = false := by decide
```

</details>

> 第四十一条　共产主义青年团应当会同有关部门和单位加强青年服务平台建设，整合教育培训、就业创业、社会生活等场景，提升检索功能，及时发布青年发展政策信息。

[第 41 条 · 青年服务平台 · 查看 Lean 形式化](徐州市青年发展促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 青年服务平台。共青团会同有关部门和单位建设平台，整合教育培训、就业创业、社会生活等场景，并提升检索功能、及时发布政策信息 -/
def youthPlatformRequirementsMet
    (jointConstruction education employment social search timelyPublication : Bool) : Bool :=
  jointConstruction && education && employment && social && search && timelyPublication

theorem youthPlatformRequiresSearchImprovement (search : Bool) :
    youthPlatformRequirementsMet true true true true search true = search := by
  cases search <;> rfl

example : youthPlatformRequirementsMet true true true true true true = true := by decide
example : youthPlatformRequirementsMet true true true true false true = false := by decide
```

</details>

> 第四十二条　本条例自2026年12月1日起施行。

[第 42 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [徐州市骆马湖水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二条　本条例适用于本市骆马湖水环境保护区域内的水污染防治、水生态修复以及水环境监督管理等活动。
> 前款所称骆马湖水环境保护区域（以下简称骆马湖区域），包括骆马湖湖区（含水体、湖中岛、湖滩地、堤防及护堤地）以及邳州市、新沂市区域内入湖河流上溯十公里范围内汇水区，具体范围由市人民政府根据依法批准的水生态环境保护规划，结合工作实际划定并公布。
> 法律、法规对骆马湖水环境保护另有规定的，适用其规定。

[第 2 条 · 骆马湖保护区域的划定与公布 · 查看 Lean 形式化](徐州市骆马湖水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骆马湖保护区域的划定与公布。市人民政府应当根据依法批准的水生态环境保护规划、结合工作实际，划定并公布保护区域的具体范围。 -/
def boundaryDesignationComplete
    (basedOnApprovedPlan reflectsActualConditions designated published : Bool) : Bool :=
  basedOnApprovedPlan && reflectsActualConditions && designated && published

theorem boundaryDesignationNeedsPublication (plan actual designated : Bool) :
    boundaryDesignationComplete plan actual designated false = false := by
  simp [boundaryDesignationComplete]

example : boundaryDesignationComplete true true true true = true := by decide
example : boundaryDesignationComplete true true true false = false := by decide
```

</details>

> 第二十八条　骆马湖区域新建、改建、扩建对生态环境有影响的建设项目，应当依法进行生态环境影响评价，并符合国家和省有关生态保护红线、生态环境准入清单、生态环境质量、水域岸线功能分区管控和资源利用的要求。
> 不符合生态环境准入清单的已经建成和在建项目，应当通过整改、搬迁等方式依法退出。

[第 28 条 · 骆马湖区域内建设项目环评义务 · 查看 Lean 形式化](徐州市骆马湖水环境保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骆马湖区域内建设项目环评义务。区域内新建、改建、扩建且对生态环境有影响的建设项目，应依法进行生态环境影响评价。 -/
inductive ProjectChange where
  | newBuild | reconstruction | expansion | other

def requiresAssessment (inRegion hasImpact : Bool) (change : ProjectChange) : Bool :=
  inRegion && hasImpact &&
    (match change with
     | .newBuild | .reconstruction | .expansion => true
     | .other => false)

theorem expansionWithImpactRequiresAssessment :
    requiresAssessment true true .expansion = true := by decide

example : requiresAssessment true true .reconstruction = true := by decide
example : requiresAssessment true false .expansion = false := by decide
```

</details>

### [徐州观音国际机场净空和电磁环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf)

索引公布日 2023-12-08，施行日 2024-02-01。

> 第五条　机场管理机构负责观音机场净空和电磁环境保护日常管理和组织协调，协助市、相关县级人民政府做好相关工作，并接受市人民政府的监督。

[第 5 条 · 机场管理机构职责 · 查看 Lean 形式化](徐州观音国际机场净空和电磁环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机场管理机构职责。机场管理机构的职责包括日常管理、组织协调、协助市和相关县级人民政府以及接受市政府监督 -/
def airportAdministration (dailyManagement coordination helpsCity helpsCounties cityOversight : Bool) : Bool :=
  dailyManagement && coordination && helpsCity && helpsCounties && cityOversight

theorem oversightRequired (dailyManagement coordination helpsCity helpsCounties : Bool) :
    airportAdministration dailyManagement coordination helpsCity helpsCounties false = false := by
  simp [airportAdministration]

example : airportAdministration true true true true true = true := by decide
example : airportAdministration true true true false true = false := by decide
```

</details>

> 第六条　市、相关县级人民政府及其有关部门、镇人民政府、街道办事处和机场管理机构，应当做好观音机场净空和电磁环境保护的宣传工作，提高公众的机场净空和电磁环境安全保护意识。
> 任何单位和个人对破坏观音机场净空和电磁环境的行为，均有权劝阻和举报。接到举报的部门和单位应当及时处置。

[第 6 条 · 宣传及举报处理 · 查看 Lean 形式化](徐州观音国际机场净空和电磁环境保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传及举报处理。有关责任主体履行宣传职责，接到举报的部门和单位及时处置 -/
def outreachAndHandling (outreach receivedReport timelyHandling : Bool) : Bool :=
  outreach && (!receivedReport || timelyHandling)

theorem reportHandlingRequired (outreach : Bool) :
    outreachAndHandling outreach true false = false := by
  simp [outreachAndHandling]

example : outreachAndHandling true false false = true := by decide
example : outreachAndHandling true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [徐州市云龙湖风景名胜区条例](原文/徐州市云龙湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L10) · [6](徐州市云龙湖风景名胜区条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L56) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 10 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L60) · [第 14 条 · 义务](行为规范001.lean#L64) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 16 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 17 条 · 义务](行为规范001.lean#L68) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 19 条 · 分项禁止](条文补录301.lean#L14) · [第 20 条 · 义务](行为规范001.lean#L72) · [第 21 条 · 义务](行为规范001.lean#L76) · [第 22 条 · 义务](行为规范001.lean#L80) · [第 23 条 · 义务](行为规范001.lean#L84) · [第 24 条 · 义务](行为规范001.lean#L88) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 26 条 · 禁止](行为规范001.lean#L92) · [27](徐州市云龙湖风景名胜区条例.lean#L29) · [第 28 条 · 义务](行为规范001.lean#L96) · [29](徐州市云龙湖风景名胜区条例.lean#L75) · [第 30 条 · 清单义务适用](条文补录2001.lean#L13) · [第 31 条 · 任一情形](条文补录001.lean#L14) · [第 32 条 · 罚款区间](条文补录001.lean#L29) · [第 33 条 · 罚款区间](条文补录001.lean#L43) · [第 34 条 · 任一情形](条文补录001.lean#L56) · [第 35 条 · 罚款区间](条文补录001.lean#L80) · [第 36 条 · 罚款区间](数值规则.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L93) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 39 条 · 任一情形](条文补录001.lean#L109) · [第 40 条 · 何时开始施行](条文补录14201.lean#L14) |
| [徐州市人大常委会关于办理市人大代表建议、批评和意见的办法](原文/徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L58) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 8 条 · 任一情形](条文补录001.lean#L125) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 工作日数余量](条文补录001.lean#L141) · [第 11 条 · 期限余量](数值规则.lean#L24) · [第 12 条 · 义务](行为规范001.lean#L103) · [13](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L11) · [第 14 条 · 明示途径核对](条文补录2701.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L107) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 主体许可行为](条文补录901.lean#L12) · [20](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L80) · [21](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L30) · [第 22 条 · 可选行为记录](条文补录9901.lean#L12) · [第 23 条 · 何时开始施行](条文补录14201.lean#L28) |
| [徐州市人民代表大会常务委员会执法检查办法](原文/徐州市人民代表大会常务委员会执法检查办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 主体许可行为](条文补录901.lean#L25) · [第 4 条 · 可选行为记录](条文补录9901.lean#L31) · [第 5 条 · 条件许可行为](条文补录901.lean#L38) · [第 6 条 · 清单职责适用](条文补录2001.lean#L27) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 8 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 9 条 · 期限余量](数值规则.lean#L38) · [10](徐州市人民代表大会常务委员会执法检查办法.lean#L11) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 12 条 · 听取职责核对](条文补录2801.lean#L13) · [第 13 条 · 支持职责核对](条文补录2801.lean#L26) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 15 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [18](徐州市人民代表大会常务委员会执法检查办法.lean#L28) · [第 19 条 · 主体许可行为](条文补录901.lean#L51) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 21 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 22 条 · 及时办理](条文补录1201.lean#L13) · [第 23 条 · 主体许可行为](条文补录901.lean#L64) · [第 24 条 · 何时开始施行](条文补录14201.lean#L45) |
| [徐州市住宅物业管理条例](原文/徐州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L43) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 并列原则核对](条文补录1401.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L114) · [第 10 条 · 条件许可行为](条文补录901.lean#L77) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 12 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 13 条 · 义务](行为规范001.lean#L118) · [第 14 条 · 日数余量](条文补录001.lean#L156) · [第 15 条 · 前件和对应事项之同时办理](条文补录19501.lean#L44) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 日数余量](条文补录001.lean#L172) · [第 18 条 · 日数余量](条文补录001.lean#L187) · [第 19 条 · 办理管理主体](条文补录2201.lean#L25) · [第 20 条 · 日数余量](条文补录001.lean#L203) · [第 21 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 22 条 · 列举情形之一](条文补录301.lean#L60) · [第 23 条 · 及时办理](条文补录1201.lean#L26) · [24](徐州市住宅物业管理条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L122) · [第 26 条 · 日数余量](条文补录001.lean#L224) · [第 27 条 · 条件许可行为](条文补录901.lean#L90) · [第 28 条 · 分项义务](条文补录301.lean#L82) · [第 29 条 · 数量下限](条文补录101.lean#L13) · [第 30 条 · 组织职责核对](条文补录2801.lean#L39) · [第 31 条 · 禁止行为](条文补录001.lean#L245) · [第 32 条 · 书面方式](条文补录1201.lean#L39) · [第 33 条 · 日数余量](条文补录001.lean#L270) · [第 34 条 · 数量下限](条文补录101.lean#L33) · [第 35 条 · 日数余量](条文补录001.lean#L284) · [第 36 条 · 义务](行为规范001.lean#L126) · [第 37 条 · 并列义务](条文补录401.lean#L28) · [第 38 条 · 日数余量](条文补录001.lean#L298) · [第 39 条 · 日数余量](条文补录001.lean#L314) · [第 40 条 · 分句条件义务](条文补录601.lean#L40) · [第 41 条 · 数量上限](条文补录101.lean#L45) · [第 42 条 · 义务](行为规范001.lean#L130) · [第 43 条 · 期限余量](数值规则.lean#L51) · [第 44 条 · 义务](行为规范001.lean#L134) · [第 45 条 · 主体许可行为](条文补录901.lean#L103) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 禁止行为](条文补录001.lean#L335) · [第 48 条 · 义务](行为规范001.lean#L138) · [第 49 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 50 条 · 日数余量](条文补录001.lean#L354) · [第 51 条 · 并列义务](条文补录401.lean#L54) · [第 52 条 · 数量下限](条文补录101.lean#L65) · [第 53 条 · 提前量](条文补录101.lean#L78) · [第 54 条 · 日数余量](条文补录001.lean#L373) · [第 55 条 · 条件许可行为](条文补录901.lean#L116) · [第 56 条 · 业主参与及过半同意](条文补录201.lean#L42) · [第 57 条 · 并列两项任务](条文补录1101.lean#L26) · [第 58 条 · 阶段义务](条文补录501.lean#L28) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 60 条 · 分句条件义务](条文补录601.lean#L53) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 62 条 · 向特定机关报告或申请](条文补录29201.lean#L26) · [第 63 条 · 分项禁止](条文补录301.lean#L105) · [第 64 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 65 条 · 义务](行为规范001.lean#L142) · [第 66 条 · 分句条件义务](条文补录601.lean#L66) · [67](徐州市住宅物业管理条例.lean#L31) · [第 68 条 · 明示途径核对](条文补录2701.lean#L51) · [第 69 条 · 数量下限](条文补录101.lean#L92) · [第 70 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 71 条 · 组织开展职责核对](条文补录2801.lean#L52) · [第 72 条 · 分项义务](条文补录301.lean#L139) · [第 73 条 · 分项义务](条文补录301.lean#L161) · [第 74 条 · 分项义务](条文补录301.lean#L182) · [第 75 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 76 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 77 条 · 任一情形](条文补录001.lean#L391) · [第 78 条 · 罚款区间](条文补录001.lean#L408) · [第 79 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 80 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 81 条 · 何时开始施行](条文补录14201.lean#L59) |
| [徐州市停车场管理条例](原文/徐州市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L149) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 并列义务](条文补录401.lean#L80) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 条件许可行为](条文补录901.lean#L129) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 13 条 · 依规办理核对](条文补录3801.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L12) · [18](徐州市停车场管理条例.lean#L11) · [第 19 条 · 期限余量](数值规则.lean#L65) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [23](徐州市停车场管理条例.lean#L30) · [第 24 条 · 分句条件禁止](条文补录601.lean#L79) · [第 25 条 · 条件权利行使](条文补录901.lean#L142) · [第 26 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 27 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 28 条 · 禁止行为](条文补录001.lean#L424) · [第 29 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 30 条 · 列举情形之一](条文补录301.lean#L203) · [第 31 条 · 数量上限](条文补录101.lean#L111) · [第 32 条 · 义务](行为规范001.lean#L153) · [第 33 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 35 条 · 义务与禁止](条文补录601.lean#L92) · [第 36 条 · 主体权利行使](条文补录901.lean#L155) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L441) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 41 条 · 何时开始施行](条文补录14201.lean#L73) |
| [徐州市公共体育设施条例](原文/徐州市公共体育设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 地域和事项](条文补录301.lean#L224) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L160) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 义务](行为规范001.lean#L164) · [第 8 条 · 结合因素核对](条文补录3801.lean#L26) · [第 9 条 · 标准规范核对](条文补录1401.lean#L39) · [10](徐州市公共体育设施条例.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L38) · [第 12 条 · 分项义务](条文补录301.lean#L240) · [第 13 条 · 义务](行为规范001.lean#L168) · [第 14 条 · 义务](行为规范001.lean#L172) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [16](徐州市公共体育设施条例.lean#L27) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 禁止行为](条文补录001.lean#L460) · [第 19 条 · 组织活动](条文补录1701.lean#L12) · [第 20 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 何时开始施行](条文补录14201.lean#L87) |
| [徐州市养犬管理条例](原文/徐州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 7 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 8 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L476) · [第 10 条 · 条件许可行为](条文补录901.lean#L168) · [11](徐州市养犬管理条例.lean#L11) · [第 12 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 13 条 · 周期办理](条文补录1201.lean#L52) · [14](徐州市养犬管理条例.lean#L35) · [第 15 条 · 分句条件义务](条文补录601.lean#L105) · [第 16 条 · 日数余量](条文补录001.lean#L489) · [第 17 条 · 日数余量](条文补录001.lean#L504) · [第 18 条 · 分项义务](条文补录301.lean#L260) · [第 19 条 · 主体许可行为](条文补录901.lean#L181) · [第 20 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 21 条 · 日数余量](条文补录001.lean#L517) · [第 22 条 · 日数余量](条文补录001.lean#L530) · [第 23 条 · 立即办理](条文补录1201.lean#L65) · [第 24 条 · 期限余量](数值规则.lean#L86) · [第 25 条 · 条件义务](条文补录401.lean#L132) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L179) · [第 28 条 · 罚款区间](条文补录001.lean#L545) · [第 29 条 · 罚款区间](条文补录001.lean#L559) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 罚款上限](条文补录101.lean#L122) · [第 32 条 · 罚款区间](条文补录001.lean#L573) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 34 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L586) · [36](徐州市养犬管理条例.lean#L64) · [第 37 条 · 任一情形](条文补录001.lean#L601) · [第 38 条 · 法律法规转致](条文补录1001.lean#L52) · [第 39 条 · 何时开始施行](条文补录14201.lean#L101) |
| [徐州市农业机械安全监督管理条例](原文/徐州市农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 义务](行为规范001.lean#L186) · [第 7 条 · 机构身份与应办事项记录](条文补录14806.lean#L10) · [第 8 条 · 工作日数余量](条文补录001.lean#L620) · [第 9 条 · 期限余量](数值规则.lean#L99) · [10](徐州市农业机械安全监督管理条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L190) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 禁止行为](条文补录001.lean#L634) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 17 条 · 并列行为核对](条文补录2301.lean#L54) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [20](徐州市农业机械安全监督管理条例.lean#L35) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 23 条 · 任一情形](条文补录001.lean#L651) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 25 条 · 何时开始施行](条文补录14201.lean#L115) |
| [徐州市农村公路保护条例](原文/徐州市农村公路保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L289) · [第 3 条 · 并列义务](条文补录401.lean#L145) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 8 条 · 并列义务](条文补录401.lean#L158) · [第 9 条 · 禁止行为](条文补录001.lean#L667) · [第 10 条 · 禁止](行为规范001.lean#L197) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 13 条 · 直接负责事项](条文补录801.lean#L86) · [14](徐州市农村公路保护条例.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L171) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 及时办理](条文补录1201.lean#L91) · [第 19 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 20 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [23](徐州市农村公路保护条例.lean#L36) · [第 24 条 · 罚款区间](数值规则.lean#L113) · [第 25 条 · 罚款区间](条文补录001.lean#L684) · [第 26 条 · 罚款区间](条文补录001.lean#L699) · [第 27 条 · 法律法规转致](条文补录1001.lean#L65) · [第 28 条 · 何时开始施行](条文补录14201.lean#L129) |
| [徐州市出租汽车客运条例](原文/徐州市出租汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 并列义务](条文补录401.lean#L197) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L204) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L208) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 条件义务](条文补录401.lean#L210) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 制定编制主体](条文补录2201.lean#L51) · [第 13 条 · 全部条件](条文补录001.lean#L712) · [14](徐州市出租汽车客运条例.lean#L11) · [第 15 条 · 全部条件](条文补录001.lean#L731) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 全部条件](条文补录001.lean#L751) · [第 20 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 21 条 · 分项义务](条文补录301.lean#L324) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 24 条 · 分项义务](条文补录301.lean#L351) · [第 25 条 · 任一情形](条文补录001.lean#L770) · [第 26 条 · 条件义务](条文补录401.lean#L223) · [27](徐州市出租汽车客运条例.lean#L66) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 并列公开核对](条文补录2301.lean#L68) · [第 31 条 · 分项义务](条文补录301.lean#L376) · [第 32 条 · 清单义务适用](条文补录2001.lean#L55) · [第 33 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 34 条 · 办理程度核对](条文补录2501.lean#L52) · [第 35 条 · 分项义务](条文补录301.lean#L396) · [第 36 条 · 分项义务](条文补录301.lean#L419) · [第 37 条 · 分项义务](条文补录301.lean#L441) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L64) · [39](徐州市出租汽车客运条例.lean#L76) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 41 条 · 义务](行为规范001.lean#L212) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 43 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 44 条 · 期限余量](数值规则.lean#L126) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 46 条 · 正向行为及其限定核对](条文补录14809.lean#L12) · [47](徐州市出租汽车客运条例.lean#L27) · [第 48 条 · 责令改正主体](条文补录2201.lean#L64) · [第 49 条 · 义务](行为规范001.lean#L216) · [第 50 条 · 法律法规转致](条文补录1001.lean#L78) · [第 51 条 · 罚款区间](条文补录001.lean#L789) · [第 52 条 · 罚款区间](条文补录001.lean#L808) · [第 53 条 · 任一情形](条文补录001.lean#L822) · [第 54 条 · 任一情形](条文补录001.lean#L837) · [第 55 条 · 罚款区间](条文补录001.lean#L859) · [第 56 条 · 罚款区间](条文补录001.lean#L873) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 58 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 59 条 · 何时开始施行](条文补录001.lean#L886) |
| [徐州市制定地方性法规条例](原文/徐州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 法律转致](条文补录1001.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L223) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 办理程度核对](条文补录2501.lean#L65) · [第 13 条 · 报告报送要求](条文补录2401.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L899) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 23 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 数量下限](条文补录101.lean#L133) · [第 26 条 · 听取职责核对](条文补录2801.lean#L65) · [第 27 条 · 派员职责核对](条文补录2801.lean#L78) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 33 条 · 过半数](条文补录101.lean#L146) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 36 条 · 条件许可行为](条文补录901.lean#L194) · [第 37 条 · 条件义务](条文补录401.lean#L236) · [第 38 条 · 决定审批主体](条文补录2201.lean#L77) · [39](徐州市制定地方性法规条例.lean#L11) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 可选行为记录](条文补录9901.lean#L50) · [第 42 条 · 机关与会议行为对应](条文补录29201.lean#L44) · [第 43 条 · 派员职责核对](条文补录2801.lean#L91) · [第 44 条 · 决定审批主体](条文补录2201.lean#L90) · [第 45 条 · 条件义务](条文补录401.lean#L249) · [第 46 条 · 报告报送要求](条文补录2401.lean#L24) · [第 47 条 · 分句条件义务](条文补录601.lean#L157) · [第 48 条 · 数量下限](条文补录101.lean#L159) · [第 49 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 50 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 51 条 · 暂缓表决记录](条文补录9901.lean#L69) · [52](徐州市制定地方性法规条例.lean#L36) · [第 53 条 · 过半数](条文补录101.lean#L171) · [第 54 条 · 可选行为记录](条文补录9901.lean#L88) · [第 55 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 56 条 · 期限余量](数值规则.lean#L142) · [第 57 条 · 机关与会议行为对应](条文补录29201.lean#L62) · [第 58 条 · 日数余量](条文补录001.lean#L914) · [第 59 条 · 阶段义务](条文补录501.lean#L41) · [第 60 条 · 可选程序对象核对](条文补录14202.lean#L12) · [第 61 条 · 日数余量](条文补录001.lean#L930) · [第 62 条 · 日数余量](条文补录001.lean#L945) · [第 63 条 · 阶段义务](条文补录501.lean#L54) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 65 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 66 条 · 加强工作](条文补录1701.lean#L51) · [第 67 条 · 条件义务](条文补录401.lean#L262) · [第 68 条 · 主体许可行为](条文补录901.lean#L207) · [第 69 条 · 报告报送要求](条文补录2401.lean#L37) · [第 70 条 · 周期办理](条文补录1201.lean#L104) · [第 71 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 72 条 · 何时开始施行](条文补录14201.lean#L143) |
| [徐州市历史文化名城保护条例](原文/徐州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L460) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 明示途径核对](条文补录2701.lean#L64) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 11 条 · 规定要求核对](条文补录1401.lean#L78) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 13 条 · 组织活动](条文补录1701.lean#L64) · [第 14 条 · 期限余量](数值规则.lean#L157) · [15](徐州市历史文化名城保护条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L230) · [第 17 条 · 数量下限](条文补录101.lean#L184) · [第 18 条 · 分项义务](条文补录301.lean#L476) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L234) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 周期办理](条文补录1201.lean#L117) · [第 25 条 · 清单义务适用](条文补录2001.lean#L83) · [第 26 条 · 办理程度核对](条文补录2501.lean#L78) · [第 27 条 · 并列义务](条文补录401.lean#L275) · [第 28 条 · 禁止](行为规范001.lean#L238) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 30 条 · 并列依据核对](条文补录2301.lean#L96) · [第 31 条 · 条件义务](条文补录401.lean#L288) · [第 32 条 · 组织活动](条文补录1701.lean#L77) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 34 条 · 禁止行为](条文补录001.lean#L959) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 36 条 · 并列三项任务](条文补录1101.lean#L65) · [第 37 条 · 加强工作](条文补录1701.lean#L90) · [第 38 条 · 层级履行核对](条文补录4701.lean#L13) · [第 39 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 40 条 · 层级履行核对](条文补录4701.lean#L28) · [第 41 条 · 义务](行为规范001.lean#L242) · [第 42 条 · 规划方案核对](条文补录1401.lean#L91) · [第 43 条 · 并列四项任务](条文补录1101.lean#L78) · [第 44 条 · 制定文件](条文补录1601.lean#L90) · [第 45 条 · 加强工作](条文补录1701.lean#L103) · [第 46 条 · 会同办理](条文补录1201.lean#L130) · [第 47 条 · 加强工作](条文补录1701.lean#L116) · [第 48 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 50 条 · 并列两项任务](条文补录1101.lean#L91) · [第 51 条 · 加强工作](条文补录1701.lean#L129) · [第 52 条 · 加强工作](条文补录1701.lean#L142) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 54 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L129) · [56](徐州市历史文化名城保护条例.lean#L31) · [第 57 条 · 法律法规转致](条文补录1001.lean#L117) · [第 58 条 · 罚款上限](条文补录101.lean#L198) · [第 59 条 · 罚款区间](条文补录001.lean#L979) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 62 条 · 何时开始施行](条文补录001.lean#L992) |
| [徐州市地下水资源管理条例](原文/徐州市地下水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L498) · [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [第 4 条 · 义务](行为规范001.lean#L249) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 决定审批主体](条文补录2201.lean#L103) · [7](徐州市地下水资源管理条例.lean#L11) · [第 8 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 11 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 12 条 · 分项义务](条文补录301.lean#L514) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 禁止行为](条文补录001.lean#L1005) · [第 15 条 · 条件义务](条文补录401.lean#L314) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 17 条 · 立即办理](条文补录1201.lean#L156) · [18](徐州市地下水资源管理条例.lean#L33) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 20 条 · 法律法规转致](条文补录1001.lean#L143) · [第 21 条 · 罚款区间](数值规则.lean#L171) · [第 22 条 · 罚款区间](条文补录001.lean#L1022) · [第 23 条 · 何时开始施行](条文补录14201.lean#L160) |
| [徐州市地名管理条例](原文/徐州市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L533) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 分项义务](条文补录301.lean#L549) · [第 6 条 · 条件义务](条文补录401.lean#L327) · [第 7 条 · 制定编制主体](条文补录2201.lean#L116) · [第 8 条 · 制定编制主体](条文补录2201.lean#L129) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 10 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 11 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 12 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 14 条 · 日数余量](条文补录001.lean#L1035) · [第 15 条 · 禁止](行为规范001.lean#L256) · [第 16 条 · 日数余量](条文补录001.lean#L1052) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 18 条 · 期限余量](数值规则.lean#L184) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [20](徐州市地名管理条例.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L1065) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L27) · [23](徐州市地名管理条例.lean#L76) · [24](徐州市地名管理条例.lean#L35) · [第 25 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 26 条 · 法律法规转致](条文补录1001.lean#L156) · [第 27 条 · 限期指令核对](条文补录2601.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L1082) · [第 29 条 · 罚款区间](条文补录001.lean#L1096) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 32 条 · 何时开始施行](条文补录14201.lean#L174) |
| [徐州市城乡供水条例](原文/徐州市城乡供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L575) · [第 3 条 · 推进职责核对](条文补录2801.lean#L104) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L263) · [第 9 条 · 依规办理核对](条文补录3801.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L267) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L117) · [16](徐州市城乡供水条例.lean#L11) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 18 条 · 首项核对明列职责](条文补录17501.lean#L33) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 20 条 · 并列义务](条文补录401.lean#L353) · [第 21 条 · 及时办理](条文补录1201.lean#L169) · [第 22 条 · 义务](行为规范001.lean#L271) · [第 23 条 · 义务](行为规范001.lean#L275) · [24](徐州市城乡供水条例.lean#L79) · [第 25 条 · 数量下限](条文补录101.lean#L209) · [第 26 条 · 并列三项任务](条文补录1101.lean#L104) · [第 27 条 · 办理管理主体](条文补录2201.lean#L142) · [第 28 条 · 分句条件义务](条文补录601.lean#L196) · [第 29 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [30](徐州市城乡供水条例.lean#L41) · [第 31 条 · 义务](行为规范001.lean#L279) · [第 32 条 · 禁止行为](条文补录001.lean#L1109) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 34 条 · 义务](行为规范001.lean#L283) · [第 35 条 · 义务](行为规范001.lean#L287) · [第 36 条 · 期限余量](数值规则.lean#L197) · [第 37 条 · 分句条件义务](条文补录601.lean#L209) · [第 38 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 39 条 · 义务](行为规范001.lean#L291) · [第 40 条 · 义务](行为规范001.lean#L295) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 42 条 · 并列公开核对](条文补录2301.lean#L110) · [第 43 条 · 义务](行为规范001.lean#L299) · [第 44 条 · 禁止行为](条文补录001.lean#L1129) · [第 45 条 · 罚款区间](条文补录001.lean#L1148) · [第 46 条 · 罚款区间](条文补录001.lean#L1162) · [第 47 条 · 责令事项核对](条文补录2601.lean#L26) · [第 48 条 · 罚款区间](条文补录001.lean#L1175) · [第 49 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 50 条 · 罚款区间](条文补录001.lean#L1188) · [第 51 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 52 条 · 首项明确行为的选择办理](条文补录18401.lean#L62) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 54 条 · 何时开始施行](条文补录14201.lean#L188) |
| [徐州市城乡网格化服务管理条例](原文/徐州市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 5 条 · 及时办理](条文补录1201.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L306) · [7](徐州市城乡网格化服务管理条例.lean#L11) · [8](徐州市城乡网格化服务管理条例.lean#L72) · [第 9 条 · 任一情形](条文补录001.lean#L1205) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 11 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [13](徐州市城乡网格化服务管理条例.lean#L40) · [第 14 条 · 并列公开核对](条文补录2301.lean#L124) · [第 15 条 · 分句条件义务](条文补录601.lean#L222) · [第 16 条 · 并列行为核对](条文补录2301.lean#L138) · [第 17 条 · 义务](行为规范001.lean#L310) · [第 18 条 · 义务](行为规范001.lean#L314) · [第 19 条 · 义务](行为规范001.lean#L318) · [第 20 条 · 加强工作](条文补录1701.lean#L168) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 22 条 · 加强工作](条文补录1701.lean#L181) · [第 23 条 · 组织实施主体](条文补录2201.lean#L155) · [第 24 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L30) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 31 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 32 条 · 何时开始施行](条文补录14201.lean#L202) |
| [徐州市城乡规划条例](原文/徐州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L608) · [第 3 条 · 加强工作](条文补录1701.lean#L194) · [第 4 条 · 职责分工事项](条文补录801.lean#L176) · [第 5 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 6 条 · 符合要求核对](条文补录3801.lean#L82) · [第 7 条 · 及时办理](条文补录1201.lean#L195) · [第 8 条 · 规定要求核对](条文补录1401.lean#L104) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [10](徐州市城乡规划条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L325) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 13 条 · 分句条件义务](条文补录601.lean#L235) · [第 14 条 · 规划方案核对](条文补录1401.lean#L117) · [第 15 条 · 分句条件义务](条文补录601.lean#L248) · [第 16 条 · 期限余量](数值规则.lean#L211) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L130) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 20 条 · 并列行为核对](条文补录2301.lean#L152) · [第 21 条 · 条件义务](条文补录401.lean#L366) · [第 22 条 · 阶段义务](条文补录501.lean#L93) · [第 23 条 · 分项义务](条文补录301.lean#L624) · [第 24 条 · 条件义务](条文补录401.lean#L379) · [第 25 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 26 条 · 分句条件禁止](条文补录601.lean#L261) · [27](徐州市城乡规划条例.lean#L31) · [第 28 条 · 分句条件义务](条文补录601.lean#L274) · [第 29 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 30 条 · 分项义务](条文补录301.lean#L646) · [第 31 条 · 义务](行为规范001.lean#L329) · [第 32 条 · 数量上限](条文补录101.lean#L220) · [第 33 条 · 数量上限](条文补录101.lean#L232) · [第 34 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 35 条 · 阶段义务](条文补录501.lean#L106) · [第 36 条 · 工作日数余量](条文补录001.lean#L1224) · [第 37 条 · 工作日数余量](条文补录001.lean#L1239) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 40 条 · 条件禁止](条文补录401.lean#L392) · [第 41 条 · 加强工作](条文补录1701.lean#L207) · [第 42 条 · 义务与禁止](条文补录601.lean#L287) · [第 43 条 · 及时办理](条文补录1201.lean#L208) · [第 44 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 45 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 46 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 49 条 · 限期指令核对](条文补录2601.lean#L40) · [第 50 条 · 条件许可行为](条文补录901.lean#L220) · [第 51 条 · 责令停止事项核对](条文补录14804.lean#L11) · [第 52 条 · 任一情形](条文补录001.lean#L1259) · [第 53 条 · 倍数罚款](条文补录101.lean#L245) · [第 54 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 55 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 56 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 57 条 · 何时开始施行](条文补录14201.lean#L216) |
| [徐州市城市地下空间开发利用管理条例](原文/徐州市城市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L96) · [第 5 条 · 分项义务](条文补录301.lean#L670) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范001.lean#L336) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 10 条 · 会同办理](条文补录1201.lean#L221) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L116) · [第 12 条 · 明确事项核对](条文补录3001.lean#L12) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 14 条 · 明示选择分句的行使与保留](条文补录30201.lean#L9) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 义务](行为规范001.lean#L340) · [第 17 条 · 并列行为核对](条文补录2301.lean#L166) · [第 18 条 · 规划方案核对](条文补录1401.lean#L130) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 20 条 · 法律法规转致](条文补录1001.lean#L221) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L405) · [24](徐州市城市地下空间开发利用管理条例.lean#L11) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 26 条 · 条件义务](条文补录401.lean#L418) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 28 条 · 条件义务](条文补录401.lean#L431) · [第 29 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 30 条 · 条件禁止](条文补录401.lean#L444) · [第 31 条 · 标准规范核对](条文补录1401.lean#L143) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 33 条 · 义务](行为规范001.lean#L344) · [第 34 条 · 规定要求核对](条文补录1401.lean#L156) · [第 35 条 · 及时办理](条文补录1201.lean#L234) · [第 36 条 · 条件义务](条文补录401.lean#L457) · [37](徐州市城市地下空间开发利用管理条例.lean#L58) · [第 38 条 · 及时办理](条文补录1201.lean#L247) · [第 39 条 · 义务](行为规范001.lean#L348) · [40](徐州市城市地下空间开发利用管理条例.lean#L31) · [第 41 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 43 条 · 可选行为记录](条文补录9901.lean#L107) · [第 44 条 · 分项禁止](条文补录301.lean#L690) · [第 45 条 · 清单义务适用](条文补录2001.lean#L111) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L313) · [47](徐州市城市地下空间开发利用管理条例.lean#L69) · [第 48 条 · 法律法规转致](条文补录1001.lean#L234) · [第 49 条 · 罚款区间](数值规则.lean#L226) · [第 50 条 · 限期指令核对](条文补录2601.lean#L54) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 52 条 · 何时开始施行](条文补录001.lean#L1276) |
| [徐州市城市市容和环境卫生管理条例](原文/徐州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L182) · [13](徐州市城市市容和环境卫生管理条例.lean#L62) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 17 条 · 及时办理](条文补录1201.lean#L260) · [18](徐州市城市市容和环境卫生管理条例.lean#L78) · [第 19 条 · 条件义务](条文补录401.lean#L470) · [第 20 条 · 义务](行为规范001.lean#L355) · [第 21 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 23 条 · 义务与禁止](条文补录601.lean#L326) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 27 条 · 同句分段核对义务与禁止](条文补录13001.lean#L48) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 29 条 · 义务](行为规范001.lean#L359) · [第 30 条 · 义务](行为规范001.lean#L363) · [31](徐州市城市市容和环境卫生管理条例.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 33 条 · 条件义务](条文补录401.lean#L483) · [第 34 条 · 罚款区间](数值规则.lean#L244) · [第 35 条 · 罚款区间](条文补录001.lean#L1289) · [第 36 条 · 任一情形](条文补录001.lean#L1302) · [第 37 条 · 任一情形](条文补录001.lean#L1323) · [第 38 条 · 任一情形](条文补录001.lean#L1342) · [第 39 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L260) · [41](徐州市城市市容和环境卫生管理条例.lean#L32) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 44 条 · 何时开始施行](条文补录14201.lean#L230) |
| [徐州市城市建筑外立面管理条例](原文/徐州市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [5](徐州市城市建筑外立面管理条例.lean#L11) · [第 6 条 · 日数余量](条文补录001.lean#L1360) · [第 7 条 · 标准规范核对](条文补录1401.lean#L169) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 9 条 · 数量下限](条文补录101.lean#L259) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 11 条 · 清单义务适用](条文补录2001.lean#L125) · [第 12 条 · 条件义务](条文补录401.lean#L496) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 14 条 · 条件义务](条文补录401.lean#L509) · [第 15 条 · 标准规范核对](条文补录1401.lean#L182) · [第 16 条 · 符合要求核对](条文补录3801.lean#L110) · [第 17 条 · 分句条件义务](条文补录601.lean#L339) · [第 18 条 · 标准规范核对](条文补录1401.lean#L195) · [19](徐州市城市建筑外立面管理条例.lean#L43) · [第 20 条 · 罚款区间](数值规则.lean#L257) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 22 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 23 条 · 何时开始施行](条文补录14201.lean#L247) |
| [徐州市城市绿化条例](原文/徐州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 3 条 · 直接负责事项](条文补录801.lean#L221) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 6 条 · 义务](行为规范001.lean#L370) · [第 7 条 · 比例下限](条文补录101.lean#L272) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [9](徐州市城市绿化条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L522) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L1374) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 17 条 · 禁止](行为规范001.lean#L374) · [第 18 条 · 日数余量](条文补录001.lean#L1388) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 20 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 21 条 · 列举情形之一](条文补录301.lean#L712) · [第 22 条 · 日数余量](条文补录001.lean#L1406) · [第 23 条 · 条件义务](条文补录401.lean#L535) · [第 24 条 · 条件义务](条文补录401.lean#L548) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 26 条 · 条件义务](条文补录401.lean#L561) · [第 27 条 · 日数余量](条文补录001.lean#L1425) · [第 28 条 · 数量下限](条文补录101.lean#L289) · [第 29 条 · 禁止行为](条文补录001.lean#L1438) · [第 30 条 · 义务](行为规范001.lean#L378) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 32 条 · 并列行为核对](条文补录2301.lean#L180) · [33](徐州市城市绿化条例.lean#L29) · [第 34 条 · 加强工作](条文补录1701.lean#L220) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 36 条 · 义务](行为规范001.lean#L382) · [第 37 条 · 义务](行为规范001.lean#L386) · [第 38 条 · 义务](行为规范001.lean#L390) · [第 39 条 · 期限余量](数值规则.lean#L272) · [第 40 条 · 会同办理](条文补录1201.lean#L273) · [第 41 条 · 罚款区间](条文补录001.lean#L1461) · [第 42 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 44 条 · 法律法规转致](条文补录1001.lean#L299) · [第 45 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 46 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 50 条 · 何时开始施行](条文补录18101.lean#L14) |
| [徐州市城市重点绿地保护条例](原文/徐州市城市重点绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 职责分工事项](条文补录801.lean#L236) · [第 4 条 · 条件义务](条文补录401.lean#L574) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [6](徐州市城市重点绿地保护条例.lean#L11) · [第 7 条 · 日数余量](条文补录001.lean#L1484) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [10](徐州市城市重点绿地保护条例.lean#L26) · [第 11 条 · 并列行为核对](条文补录2301.lean#L194) · [第 12 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 13 条 · 禁止行为](条文补录001.lean#L1499) · [第 14 条 · 分句条件义务](条文补录601.lean#L352) · [第 15 条 · 罚款区间](数值规则.lean#L285) · [第 16 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 17 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 18 条 · 任一情形](条文补录001.lean#L1518) · [第 19 条 · 何时开始施行](条文补录14201.lean#L261) |
| [徐州市基础教育促进条例](原文/徐州市基础教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L732) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 7 条 · 支持职责核对](条文补录2801.lean#L117) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 10 条 · 标准规范核对](条文补录1401.lean#L221) · [11](徐州市基础教育促进条例.lean#L11) · [第 12 条 · 加强工作](条文补录1701.lean#L233) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 14 条 · 分项义务](条文补录301.lean#L749) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 开展活动](条文补录1701.lean#L246) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 20 条 · 禁止行为](条文补录001.lean#L1536) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 23 条 · 分句条件义务](条文补录601.lean#L365) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 25 条 · 数量下限](条文补录101.lean#L300) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 28 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 32 条 · 并列三项任务](条文补录1101.lean#L117) · [第 33 条 · 并列三项任务](条文补录1101.lean#L130) · [第 34 条 · 义务与禁止](条文补录601.lean#L378) · [第 35 条 · 义务](行为规范001.lean#L397) · [第 36 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 37 条 · 义务与禁止](条文补录601.lean#L391) · [第 38 条 · 按项核对明列禁止](条文补录9301.lean#L114) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L207) · [第 40 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 41 条 · 并列两项任务](条文补录1101.lean#L143) · [第 42 条 · 并列行为核对](条文补录2301.lean#L222) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L220) · [44](徐州市基础教育促进条例.lean#L30) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 47 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L114) · [第 48 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 50 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 51 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 52 条 · 何时开始施行](条文补录14201.lean#L275) |
| [徐州市堤坝管理条例](原文/徐州市堤坝管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a) | 22 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L769) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 5 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 6 条 · 可选办理方式](条文补录3101.lean#L26) · [第 7 条 · 及时办理](条文补录1201.lean#L286) · [第 8 条 · 义务](行为规范001.lean#L404) · [第 9 条 · 条件权利行使](条文补录901.lean#L233) · [10](徐州市堤坝管理条例.lean#L11) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 12 条 · 分句条件义务](条文补录601.lean#L404) · [第 13 条 · 普遍禁止](条文补录701.lean#L14) · [第 14 条 · 并列行为核对](条文补录2301.lean#L236) · [第 15 条 · 禁止行为](条文补录001.lean#L1556) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 17 条 · 法律法规转致](条文补录1001.lean#L312) · [18](徐州市堤坝管理条例.lean#L27) · [第 19 条 · 罚款区间](数值规则.lean#L299) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 22 条 · 何时开始施行](条文补录14201.lean#L289) |
| [徐州市学前教育管理条例](原文/徐州市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L785) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [4](徐州市学前教育管理条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L411) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L587) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 10 条 · 全部条件](条文补录001.lean#L1575) · [第 11 条 · 分项义务](条文补录301.lean#L804) · [第 12 条 · 期限余量](数值规则.lean#L313) · [第 13 条 · 提前量](条文补录101.lean#L318) · [第 14 条 · 义务与禁止](条文补录601.lean#L417) · [第 15 条 · 义务](行为规范001.lean#L415) · [第 16 条 · 义务](行为规范001.lean#L419) · [第 17 条 · 同句分段核对义务与禁止](条文补录14807.lean#L12) · [第 18 条 · 并列义务](条文补录401.lean#L600) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [21](徐州市学前教育管理条例.lean#L31) · [第 22 条 · 并列行为核对](条文补录2301.lean#L250) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 24 条 · 限期指令核对](条文补录2601.lean#L68) · [第 25 条 · 限期指令核对](条文补录2601.lean#L82) · [第 26 条 · 罚款区间](条文补录001.lean#L1592) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 28 条 · 罚款区间](条文补录001.lean#L1611) · [第 29 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L83) · [第 30 条 · 何时开始施行](条文补录14201.lean#L303) |
| [徐州市安全生产条例](原文/徐州市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L96) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 标准规范核对](条文补录1401.lean#L234) · [第 5 条 · 加强工作](条文补录1701.lean#L259) · [第 6 条 · 职责分工事项](条文补录801.lean#L266) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 并列两项任务](条文补录1101.lean#L156) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L426) · [第 11 条 · 义务](行为规范001.lean#L430) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 14 条 · 条件义务](条文补录401.lean#L613) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 16 条 · 分项义务](条文补录301.lean#L826) · [第 17 条 · 义务](行为规范001.lean#L434) · [18](徐州市安全生产条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L438) · [第 20 条 · 义务](行为规范001.lean#L442) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 22 条 · 禁止](行为规范001.lean#L446) · [第 23 条 · 并列义务](条文补录401.lean#L626) · [第 24 条 · 义务](行为规范001.lean#L450) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 26 条 · 并列两项任务](条文补录1101.lean#L169) · [第 27 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 28 条 · 条件义务](条文补录401.lean#L639) · [第 29 条 · 分项义务](条文补录301.lean#L846) · [第 30 条 · 数量上限](条文补录101.lean#L330) · [第 31 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 32 条 · 并列时效核对](条文补录2301.lean#L264) · [第 33 条 · 数量下限](条文补录101.lean#L344) · [第 34 条 · 层级履行核对](条文补录4701.lean#L43) · [第 35 条 · 分项义务](条文补录301.lean#L867) · [第 36 条 · 分项义务](条文补录301.lean#L890) · [第 37 条 · 并列三项任务](条文补录1101.lean#L182) · [第 38 条 · 职责分工事项](条文补录801.lean#L281) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 41 条 · 阶段义务](条文补录501.lean#L119) · [第 42 条 · 条件许可行为](条文补录901.lean#L246) · [43](徐州市安全生产条例.lean#L27) · [第 44 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 45 条 · 罚款区间](条文补录001.lean#L1624) · [第 46 条 · 罚款区间](数值规则.lean#L328) · [第 47 条 · 罚款区间](条文补录001.lean#L1637) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 50 条 · 何时开始施行](条文补录14201.lean#L317) |
| [徐州市山林资源保护条例](原文/徐州市山林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 5 条 · 义务](行为规范001.lean#L457) · [第 6 条 · 并列义务](条文补录401.lean#L652) · [第 7 条 · 义务](行为规范001.lean#L461) · [第 8 条 · 义务](行为规范001.lean#L465) · [第 9 条 · 组织职责核对](条文补录2801.lean#L143) · [第 10 条 · 条件义务](条文补录401.lean#L665) · [第 11 条 · 义务](行为规范001.lean#L469) · [12](徐州市山林资源保护条例.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 14 条 · 日数余量](条文补录001.lean#L1650) · [第 15 条 · 分句条件义务](条文补录601.lean#L430) · [第 16 条 · 禁止行为](条文补录001.lean#L1665) · [第 17 条 · 义务](行为规范001.lean#L473) · [18](徐州市山林资源保护条例.lean#L33) · [第 19 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 20 条 · 组织活动](条文补录1701.lean#L272) · [第 21 条 · 罚款区间](数值规则.lean#L341) · [第 22 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 24 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 27 条 · 何时开始施行](条文补录14201.lean#L331) |
| [徐州市工会劳动法律监督条例](原文/徐州市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L910) · [第 4 条 · 原则适用核对](条文补录3801.lean#L124) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 6 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 7 条 · 条件许可行为](条文补录901.lean#L259) · [第 8 条 · 全部条件](条文补录001.lean#L1687) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 10 条 · 条件许可行为](条文补录901.lean#L272) · [11](徐州市工会劳动法律监督条例.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L285) · [第 13 条 · 条件权利行使](条文补录901.lean#L298) · [第 14 条 · 数量下限](条文补录101.lean#L355) · [第 15 条 · 期限余量](数值规则.lean#L360) · [第 16 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 17 条 · 完整引文语境下的行使权利](条文补录17801.lean#L29) · [第 18 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 19 条 · 分句条件禁止](条文补录601.lean#L443) · [20](徐州市工会劳动法律监督条例.lean#L30) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 22 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 23 条 · 分句条件义务](条文补录601.lean#L456) · [第 24 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 25 条 · 何时开始施行](条文补录14201.lean#L345) |
| [徐州市市区农贸市场管理条例](原文/徐州市市区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L480) · [第 5 条 · 并列三项任务](条文补录1101.lean#L195) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 制定文件](条文补录1601.lean#L259) · [第 8 条 · 可选行为记录](条文补录9901.lean#L126) · [第 9 条 · 义务](行为规范001.lean#L484) · [第 10 条 · 义务](行为规范001.lean#L488) · [第 11 条 · 条件义务](条文补录401.lean#L678) · [12](徐州市市区农贸市场管理条例.lean#L11) · [13](徐州市市区农贸市场管理条例.lean#L26) · [第 14 条 · 并列行为核对](条文补录2301.lean#L278) · [第 15 条 · 全部条件](条文补录001.lean#L1703) · [第 16 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 17 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 18 条 · 禁止](行为规范001.lean#L492) · [第 19 条 · 义务](行为规范001.lean#L496) · [第 20 条 · 数量下限](条文补录101.lean#L370) · [第 21 条 · 分项义务](条文补录301.lean#L926) · [第 22 条 · 义务](行为规范001.lean#L500) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 分项义务](条文补录301.lean#L952) · [第 25 条 · 分句条件义务](条文补录601.lean#L469) · [第 26 条 · 主体权利行使](条文补录901.lean#L311) · [第 27 条 · 法律法规转致](条文补录1001.lean#L364) · [第 28 条 · 罚款区间](条文补录001.lean#L1719) · [第 29 条 · 罚款区间](条文补录001.lean#L1736) · [第 30 条 · 罚款区间](条文补录001.lean#L1750) · [第 31 条 · 罚款区间](数值规则.lean#L375) · [第 32 条 · 任一情形](条文补录001.lean#L1765) · [第 33 条 · 何时开始施行](条文补录14201.lean#L359) |
| [徐州市市容和环境卫生管理条例](原文/徐州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](徐州市市容和环境卫生管理条例.lean#L68) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 职责分工事项](条文补录801.lean#L296) · [6](徐州市市容和环境卫生管理条例.lean#L11) · [第 7 条 · 加强工作](条文补录1701.lean#L285) · [第 8 条 · 义务](行为规范001.lean#L507) · [第 9 条 · 义务与禁止](条文补录601.lean#L482) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 罚款区间](条文补录001.lean#L1784) · [第 12 条 · 义务](行为规范001.lean#L511) · [第 13 条 · 指导职责核对](条文补录2801.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L515) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 16 条 · 条件义务](条文补录401.lean#L691) · [第 17 条 · 罚款区间](条文补录001.lean#L1804) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 19 条 · 罚款区间](条文补录001.lean#L1819) · [第 20 条 · 罚款区间](数值规则.lean#L388) · [第 21 条 · 禁止行为](条文补录001.lean#L1838) · [第 22 条 · 罚款区间](条文补录001.lean#L1855) · [第 23 条 · 罚款区间](条文补录001.lean#L1872) · [第 24 条 · 罚款区间](条文补录001.lean#L1887) · [第 25 条 · 罚款区间](条文补录001.lean#L1901) · [第 26 条 · 罚款区间](条文补录001.lean#L1915) · [第 27 条 · 罚款区间](条文补录001.lean#L1929) · [第 28 条 · 标准规范核对](条文补录1401.lean#L247) · [第 29 条 · 列举情形之一](条文补录301.lean#L969) · [第 30 条 · 罚款区间](条文补录001.lean#L1944) · [第 31 条 · 罚款区间](条文补录001.lean#L1958) · [第 32 条 · 罚款区间](条文补录001.lean#L1973) · [第 33 条 · 罚款区间](条文补录001.lean#L1991) · [第 34 条 · 罚款区间](条文补录001.lean#L2007) · [35](徐州市市容和环境卫生管理条例.lean#L26) · [第 36 条 · 两项禁止](条文补录601.lean#L495) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 38 条 · 罚款区间](条文补录001.lean#L2022) · [第 39 条 · 罚款区间](条文补录001.lean#L2038) · [第 40 条 · 罚款区间](条文补录001.lean#L2052) · [第 41 条 · 罚款区间](条文补录001.lean#L2067) · [第 42 条 · 罚款区间](条文补录001.lean#L2089) · [第 43 条 · 罚款区间](条文补录001.lean#L2104) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 45 条 · 义务与禁止](条文补录601.lean#L508) · [第 46 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 47 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 49 条 · 义务](行为规范001.lean#L519) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 51 条 · 法律法规转致](条文补录1001.lean#L390) · [第 52 条 · 何时开始施行](条文补录14201.lean#L373) |
| [徐州市建筑垃圾管理条例](原文/徐州市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L995) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 6 条 · 明确事项核对](条文补录3001.lean#L38) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 8 条 · 并列依据核对](条文补录2301.lean#L292) · [第 9 条 · 分项义务](条文补录301.lean#L1013) · [10](徐州市建筑垃圾管理条例.lean#L11) · [第 11 条 · 禁止](行为规范001.lean#L526) · [第 12 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 14 条 · 义务](行为规范001.lean#L530) · [第 15 条 · 义务](行为规范001.lean#L534) · [第 16 条 · 并列行为核对](条文补录2301.lean#L306) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 18 条 · 分项义务](条文补录301.lean#L1035) · [第 19 条 · 义务](行为规范001.lean#L538) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [21](徐州市建筑垃圾管理条例.lean#L26) · [第 22 条 · 分项义务](条文补录301.lean#L1056) · [第 23 条 · 义务](行为规范001.lean#L542) · [第 24 条 · 义务](行为规范001.lean#L546) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 26 条 · 法律法规转致](条文补录1001.lean#L403) · [第 27 条 · 罚款区间](数值规则.lean#L405) · [第 28 条 · 罚款区间](条文补录001.lean#L2124) · [第 29 条 · 何时开始施行](条文补录14201.lean#L387) |
| [徐州市建筑装饰装修条例](原文/徐州市建筑装饰装修条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 5 条 · 义务](行为规范001.lean#L553) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 7 条 · 加强工作](条文补录1701.lean#L311) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [9](徐州市建筑装饰装修条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L704) · [第 11 条 · 禁止行为](条文补录001.lean#L2137) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L263) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 19 条 · 期限余量](数值规则.lean#L418) · [第 20 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 21 条 · 日数余量](条文补录001.lean#L2154) · [22](徐州市建筑装饰装修条例.lean#L29) · [第 23 条 · 日数余量](条文补录001.lean#L2175) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 26 条 · 禁止行为](条文补录001.lean#L2188) · [第 27 条 · 规定要求核对](条文补录1401.lean#L260) · [第 28 条 · 阶段义务](条文补录501.lean#L132) · [第 29 条 · 义务与禁止](条文补录601.lean#L534) · [第 30 条 · 罚款区间](条文补录001.lean#L2205) · [第 31 条 · 罚款区间](条文补录001.lean#L2218) · [第 32 条 · 罚款区间](条文补录001.lean#L2231) · [第 33 条 · 罚款区间](条文补录001.lean#L2244) · [第 34 条 · 法律法规转致](条文补录1001.lean#L416) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 36 条 · 何时开始施行](条文补录14201.lean#L401) |
| [徐州市快递条例](原文/徐州市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L560) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L564) · [第 9 条 · 义务](行为规范001.lean#L568) · [第 10 条 · 义务](行为规范001.lean#L572) · [第 11 条 · 鼓励事项](条文补录1501.lean#L110) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 15 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 19 条 · 加强工作](条文补录1701.lean#L324) · [第 20 条 · 并列五项任务](条文补录1101.lean#L208) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 分句条件禁止](条文补录601.lean#L547) · [第 25 条 · 日数余量](条文补录001.lean#L2257) · [第 26 条 · 制定文件](条文补录1601.lean#L324) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 28 条 · 分项禁止](条文补录301.lean#L1075) · [第 29 条 · 阶段义务](条文补录501.lean#L145) · [第 30 条 · 制定文件](条文补录1601.lean#L337) · [第 31 条 · 期限余量](数值规则.lean#L431) · [第 32 条 · 义务](行为规范001.lean#L576) · [33](徐州市快递条例.lean#L11) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 35 条 · 两类标准或规定的适用分支](条文补录31301.lean#L9) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 37 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [38](徐州市快递条例.lean#L34) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 40 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 42 条 · 鼓励事项](条文补录1501.lean#L138) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 46 条 · 层级履行核对](条文补录4701.lean#L58) · [第 47 条 · 法律法规转致](条文补录1001.lean#L429) · [第 48 条 · 罚款区间](条文补录001.lean#L2271) · [第 49 条 · 罚款区间](条文补录001.lean#L2284) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 51 条 · 何时开始施行](条文补录001.lean#L2297) |
| [徐州市房屋使用安全管理条例](原文/徐州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 分项义务](条文补录301.lean#L1097) · [第 6 条 · 分项义务](条文补录301.lean#L1121) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 10 条 · 义务](行为规范001.lean#L583) · [11](徐州市房屋使用安全管理条例.lean#L64) · [第 12 条 · 配合职责核对](条文补录2801.lean#L195) · [第 13 条 · 义务](行为规范001.lean#L587) · [14](徐州市房屋使用安全管理条例.lean#L11) · [第 15 条 · 禁止行为](条文补录001.lean#L2310) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 17 条 · 分项义务](条文补录301.lean#L1143) · [第 18 条 · 义务](行为规范001.lean#L591) · [第 19 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L45) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 21 条 · 条件义务](条文补录401.lean#L717) · [第 22 条 · 分句条件义务](条文补录601.lean#L560) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 数量下限](条文补录101.lean#L394) · [第 25 条 · 完整前件与应办分支](条文补录14802.lean#L11) · [第 26 条 · 登记备案要求](条文补录2401.lean#L50) · [第 27 条 · 列举情形之一](条文补录301.lean#L1163) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 29 条 · 条件义务](条文补录401.lean#L730) · [第 30 条 · 日数余量](条文补录001.lean#L2331) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [32](徐州市房屋使用安全管理条例.lean#L32) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 34 条 · 及时办理](条文补录1201.lean#L338) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 36 条 · 立即办理](条文补录1201.lean#L351) · [第 37 条 · 数量上限](条文补录101.lean#L406) · [第 38 条 · 直接负责事项](条文补录801.lean#L356) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 43 条 · 罚款区间](条文补录001.lean#L2346) · [第 44 条 · 罚款区间](条文补录001.lean#L2360) · [第 45 条 · 罚款区间](条文补录001.lean#L2373) · [第 46 条 · 罚款区间](数值规则.lean#L445) · [第 47 条 · 罚款区间](条文补录001.lean#L2386) · [第 48 条 · 罚款区间](条文补录001.lean#L2399) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 50 条 · 处分对象及认定核对](条文补录14803.lean#L11) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 52 条 · 何时开始施行](条文补录14201.lean#L415) |
| [徐州市扬尘污染防治条例](原文/徐州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L1186) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 分项义务](条文补录301.lean#L1202) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 7 条 · 主体许可行为](条文补录901.lean#L324) · [第 8 条 · 明示办理机关与程序步骤](条文补录29201.lean#L80) · [第 9 条 · 义务](行为规范001.lean#L598) · [第 10 条 · 义务](行为规范001.lean#L602) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 13 条 · 分项义务](条文补录301.lean#L1221) · [第 14 条 · 分项义务](条文补录301.lean#L1242) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 17 条 · 清单义务适用](条文补录2001.lean#L139) · [第 18 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L60) · [21](徐州市扬尘污染防治条例.lean#L11) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L198) · [第 23 条 · 清单义务适用](条文补录2001.lean#L153) · [24](徐州市扬尘污染防治条例.lean#L32) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 26 条 · 职责分工事项](条文补录801.lean#L371) · [第 27 条 · 明确事项核对](条文补录3001.lean#L51) · [第 28 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L147) · [第 29 条 · 义务](行为规范001.lean#L606) · [第 30 条 · 职责分工事项](条文补录801.lean#L386) · [第 31 条 · 义务](行为规范001.lean#L610) · [第 32 条 · 及时办理](条文补录1201.lean#L377) · [第 33 条 · 并列行为核对](条文补录2301.lean#L320) · [第 34 条 · 义务](行为规范001.lean#L614) · [第 35 条 · 义务](行为规范001.lean#L618) · [第 36 条 · 公示公开要求](条文补录2401.lean#L63) · [第 37 条 · 适用语境与行使权利](条文补录13801.lean#L113) · [第 38 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 39 条 · 并列义务](条文补录401.lean#L743) · [第 40 条 · 层级履行核对](条文补录4701.lean#L73) · [第 41 条 · 法律法规转致](条文补录1001.lean#L455) · [第 42 条 · 罚款区间](条文补录001.lean#L2412) · [第 43 条 · 罚款区间](条文补录001.lean#L2425) · [第 44 条 · 罚款区间](条文补录001.lean#L2440) · [第 45 条 · 罚款区间](条文补录001.lean#L2455) · [第 46 条 · 罚款区间](条文补录001.lean#L2468) · [第 47 条 · 罚款区间](条文补录001.lean#L2481) · [第 48 条 · 罚款区间](数值规则.lean#L458) · [第 49 条 · 罚款区间](条文补录001.lean#L2494) · [第 50 条 · 罚款区间](条文补录001.lean#L2507) · [第 51 条 · 何时开始施行](条文补录14201.lean#L429) |
| [徐州市排水与污水处理条例](原文/徐州市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 3 条 · 职责分工事项](条文补录801.lean#L401) · [第 4 条 · 并列原则核对](条文补录1401.lean#L286) · [第 5 条 · 分句条件义务](条文补录601.lean#L586) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 8 条 · 提前量](条文补录101.lean#L424) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 10 条 · 条件义务](条文补录401.lean#L756) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L338) · [12](徐州市排水与污水处理条例.lean#L11) · [第 13 条 · 规定要求核对](条文补录1401.lean#L299) · [第 14 条 · 并列义务](条文补录401.lean#L769) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 16 条 · 期限余量](数值规则.lean#L471) · [第 17 条 · 制定文件](条文补录1601.lean#L402) · [第 18 条 · 加强工作](条文补录1701.lean#L337) · [第 19 条 · 标准规范核对](条文补录1401.lean#L312) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 21 条 · 并列行为核对](条文补录2301.lean#L334) · [第 22 条 · 义务](行为规范001.lean#L625) · [第 23 条 · 阶段义务](条文补录501.lean#L171) · [第 24 条 · 义务](行为规范001.lean#L629) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 27 条 · 义务](行为规范001.lean#L633) · [第 28 条 · 办理管理主体](条文补录2201.lean#L168) · [第 29 条 · 分项义务](条文补录301.lean#L1262) · [30](徐州市排水与污水处理条例.lean#L34) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 32 条 · 禁止行为](条文补录001.lean#L2520) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 34 条 · 禁止](行为规范001.lean#L637) · [第 35 条 · 义务与禁止](条文补录601.lean#L599) · [第 36 条 · 罚款区间](条文补录001.lean#L2540) · [第 37 条 · 罚款区间](条文补录001.lean#L2553) · [第 38 条 · 罚款区间](条文补录001.lean#L2566) · [第 39 条 · 罚款区间](条文补录001.lean#L2579) · [第 40 条 · 罚款区间](条文补录001.lean#L2594) · [第 41 条 · 罚款区间](条文补录001.lean#L2607) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 43 条 · 法律法规转致](条文补录1001.lean#L481) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 45 条 · 何时开始施行](条文补录14201.lean#L443) |
| [徐州市数据条例](原文/徐州市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L1281) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 加强工作](条文补录1701.lean#L350) · [第 5 条 · 职责分工事项](条文补录801.lean#L416) · [第 6 条 · 可选行为记录](条文补录9901.lean#L145) · [第 7 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 8 条 · 直接负责事项](条文补录801.lean#L431) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 10 条 · 并列四项任务](条文补录1101.lean#L221) · [第 11 条 · 直接负责事项](条文补录801.lean#L446) · [第 12 条 · 义务与禁止](条文补录601.lean#L612) · [第 13 条 · 义务](行为规范001.lean#L644) · [14](徐州市数据条例.lean#L11) · [15](徐州市数据条例.lean#L26) · [第 16 条 · 未满周岁](条文补录101.lean#L438) · [第 17 条 · 鼓励事项](条文补录1501.lean#L152) · [第 18 条 · 义务](行为规范001.lean#L648) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 20 条 · 义务](行为规范001.lean#L652) · [第 21 条 · 可选办理方式](条文补录3101.lean#L40) · [第 22 条 · 义务](行为规范001.lean#L656) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 24 条 · 鼓励事项](条文补录1501.lean#L180) · [第 25 条 · 并列原则核对](条文补录1401.lean#L338) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 27 条 · 条件义务](条文补录401.lean#L782) · [第 28 条 · 鼓励事项](条文补录1501.lean#L194) · [第 29 条 · 加强工作](条文补录1701.lean#L363) · [第 30 条 · 层级履行核对](条文补录4701.lean#L88) · [第 31 条 · 并列两项任务](条文补录1101.lean#L234) · [第 32 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 33 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 37 条 · 支持事项](条文补录1501.lean#L208) · [第 38 条 · 并列四项任务](条文补录1101.lean#L247) · [第 39 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 43 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 45 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 47 条 · 义务](行为规范001.lean#L660) · [第 48 条 · 鼓励事项](条文补录1501.lean#L222) · [第 49 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 51 条 · 法律法规转致](条文补录1001.lean#L507) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 53 条 · 何时开始施行](条文补录001.lean#L2620) |
| [徐州市文明行为促进条例](原文/徐州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L1297) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L428) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 村居委员会职责](条文补录701.lean#L53) · [第 8 条 · 办理程度核对](条文补录2501.lean#L221) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L283) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [19](徐州市文明行为促进条例.lean#L11) · [第 20 条 · 层级履行核对](条文补录4701.lean#L103) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 23 条 · 并列义务](条文补录401.lean#L795) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 25 条 · 并列两项任务](条文补录1101.lean#L260) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [30](徐州市文明行为促进条例.lean#L33) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 32 条 · 加强工作](条文补录1701.lean#L376) · [第 33 条 · 义务](行为规范001.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L16) · [第 35 条 · 义务](行为规范001.lean#L20) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 37 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 39 条 · 义务](行为规范001.lean#L24) · [第 40 条 · 法律法规转致](条文补录1001.lean#L520) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 43 条 · 何时开始施行](条文补录14201.lean#L457) |
| [徐州市旅游条例](原文/徐州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1314) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 10 条 · 层级职责核对](条文补录4701.lean#L118) · [第 11 条 · 并列三项任务](条文补录1101.lean#L273) · [第 12 条 · 鼓励事项](条文补录1501.lean#L292) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L377) · [14](徐州市旅游条例.lean#L11) · [第 15 条 · 鼓励事项](条文补录1501.lean#L306) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 18 条 · 阶段义务](条文补录501.lean#L184) · [第 19 条 · 会同办理](条文补录1201.lean#L403) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 21 条 · 层级履行核对](条文补录4701.lean#L133) · [第 22 条 · 并列行为核对](条文补录2301.lean#L348) · [第 23 条 · 义务](行为规范001.lean#L667) · [第 24 条 · 支持职责核对](条文补录2801.lean#L247) · [第 25 条 · 层级履行核对](条文补录4701.lean#L148) · [第 26 条 · 条件义务](条文补录401.lean#L808) · [第 27 条 · 条件禁止](条文补录401.lean#L821) · [第 28 条 · 期限余量](数值规则.lean#L484) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 30 条 · 数量下限](条文补录101.lean#L451) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L416) · [34](徐州市旅游条例.lean#L36) · [第 35 条 · 鼓励事项](条文补录1501.lean#L320) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 37 条 · 并列两项任务](条文补录1101.lean#L286) · [第 38 条 · 义务](行为规范001.lean#L671) · [第 39 条 · 义务](行为规范001.lean#L675) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 41 条 · 分句条件义务](条文补录601.lean#L625) · [第 42 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 43 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L137) · [第 44 条 · 义务](行为规范001.lean#L679) · [第 45 条 · 如实提供](条文补录1201.lean#L429) · [第 46 条 · 义务](行为规范001.lean#L683) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 48 条 · 义务](行为规范001.lean#L687) · [第 49 条 · 义务](行为规范001.lean#L691) · [第 50 条 · 工作日数余量](条文补录001.lean#L2633) · [第 51 条 · 罚款区间](条文补录001.lean#L2648) · [第 52 条 · 罚款区间](条文补录001.lean#L2661) · [第 53 条 · 罚款区间](条文补录001.lean#L2676) · [第 54 条 · 罚款区间](条文补录001.lean#L2692) · [第 55 条 · 罚款区间](条文补录002.lean#L14) · [第 56 条 · 罚款区间](条文补录002.lean#L27) · [第 57 条 · 任一情形](条文补录002.lean#L41) · [第 58 条 · 何时开始施行](条文补录14201.lean#L471) |
| [徐州市无偿献血条例](原文/徐州市无偿献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60) | 34 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 制度运行与推行核对](条文补录15001.lean#L11) · [4](徐州市无偿献血条例.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [6](徐州市无偿献血条例.lean#L60) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 8 条 · 义务](行为规范001.lean#L698) · [9](徐州市无偿献血条例.lean#L27) · [第 10 条 · 办理程度核对](条文补录2501.lean#L247) · [第 11 条 · 条件义务](条文补录401.lean#L834) · [12](徐州市无偿献血条例.lean#L159) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L307) · [14](徐州市无偿献血条例.lean#L79) · [第 15 条 · 条件义务](条文补录401.lean#L847) · [第 16 条 · 义务](行为规范001.lean#L702) · [第 17 条 · 义务](行为规范001.lean#L706) · [第 18 条 · 义务](行为规范001.lean#L710) · [第 19 条 · 标准规范核对](条文补录1401.lean#L351) · [20](徐州市无偿献血条例.lean#L96) · [第 21 条 · 分项义务](条文补录301.lean#L1330) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [23](徐州市无偿献血条例.lean#L111) · [第 24 条 · 义务](行为规范001.lean#L714) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 26 条 · 普遍禁止](条文补录701.lean#L66) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 28 条 · 明确要求的前件与履行记录](条文补录17201.lean#L30) · [第 29 条 · 罚款区间](条文补录002.lean#L60) · [第 30 条 · 责令事项核对](条文补录2601.lean#L96) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L164) · [第 32 条 · 罚款区间](数值规则.lean#L498) · [第 33 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 34 条 · 何时开始施行](条文补录14201.lean#L485) |
| [徐州市景区土地和建筑物管理条例](原文/徐州市景区土地和建筑物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1350) · [第 3 条 · 职责分工事项](条文补录801.lean#L491) · [第 4 条 · 并列义务](条文补录401.lean#L860) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 6 条 · 明确事项核对](条文补录3001.lean#L64) · [第 7 条 · 分句条件义务](条文补录601.lean#L638) · [第 8 条 · 层级履行核对](条文补录4701.lean#L163) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 10 条 · 数量上限](条文补录101.lean#L462) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L429) · [12](徐州市景区土地和建筑物管理条例.lean#L11) · [13](徐州市景区土地和建筑物管理条例.lean#L37) · [第 14 条 · 条件义务](条文补录401.lean#L873) · [第 15 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 16 条 · 罚款区间](数值规则.lean#L511) · [第 17 条 · 任一情形](条文补录002.lean#L73) · [第 18 条 · 何时开始施行](条文补录14201.lean#L499) |
| [徐州市村集体经济组织财务管理条例](原文/徐州市村集体经济组织财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L442) · [7](徐州市村集体经济组织财务管理条例.lean#L11) · [第 8 条 · 阶段义务](条文补录501.lean#L197) · [第 9 条 · 过半数](条文补录101.lean#L474) · [第 10 条 · 义务](行为规范001.lean#L721) · [第 11 条 · 并列行为核对](条文补录2301.lean#L362) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 14 条 · 义务](行为规范001.lean#L725) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L442) · [18](徐州市村集体经济组织财务管理条例.lean#L32) · [第 19 条 · 普遍禁止](条文补录701.lean#L79) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 23 条 · 义务](行为规范001.lean#L729) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 25 条 · 条件义务](条文补录401.lean#L886) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 27 条 · 期限余量](数值规则.lean#L524) · [第 28 条 · 阶段义务](条文补录501.lean#L210) · [第 29 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 30 条 · 罚款区间](条文补录002.lean#L91) · [第 31 条 · 罚款区间](条文补录002.lean#L113) · [第 32 条 · 分句条件义务](条文补录601.lean#L651) · [第 33 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 34 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 35 条 · 何时开始施行](条文补录14201.lean#L513) |
| [徐州市档案条例](原文/徐州市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1369) · [第 3 条 · 各级职责](条文补录701.lean#L92) · [第 4 条 · 并列行为核对](条文补录2301.lean#L376) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 6 条 · 分项义务](条文补录301.lean#L1386) · [第 7 条 · 义务](行为规范001.lean#L736) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [9](徐州市档案条例.lean#L11) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 11 条 · 日数余量](条文补录002.lean#L126) · [第 12 条 · 登记备案要求](条文补录2401.lean#L76) · [第 13 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 14 条 · 前件和对应事项之同时办理](条文补录19501.lean#L116) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [16](徐州市档案条例.lean#L31) · [第 17 条 · 义务](行为规范001.lean#L740) · [第 18 条 · 义务](行为规范001.lean#L744) · [第 19 条 · 条件权利行使](条文补录901.lean#L337) · [第 20 条 · 法律法规转致](条文补录1001.lean#L559) · [第 21 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 22 条 · 罚款区间](数值规则.lean#L538) · [第 23 条 · 何时开始施行](条文补录14201.lean#L527) |
| [徐州市残疾人保障条例](原文/徐州市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 加强工作](条文补录1701.lean#L389) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 主体权利行使](条文补录901.lean#L350) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 7 条 · 并列义务](条文补录401.lean#L899) · [第 8 条 · 条件许可行为](条文补录901.lean#L363) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 10 条 · 并列三项任务](条文补录1101.lean#L299) · [第 11 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L68) · [13](徐州市残疾人保障条例.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L912) · [第 15 条 · 逐年办理](条文补录1201.lean#L455) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 17 条 · 鼓励事项](条文补录1501.lean#L334) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [19](徐州市残疾人保障条例.lean#L28) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 21 条 · 分句条件义务](条文补录601.lean#L664) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L272) · [第 23 条 · 统筹职责核对](条文补录2801.lean#L260) · [第 24 条 · 普遍禁止](条文补录701.lean#L105) · [第 25 条 · 数量下限](条文补录101.lean#L487) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L506) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 30 条 · 何时开始施行](条文补录14201.lean#L541) |
| [徐州市水路交通运输条例](原文/徐州市水路交通运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L1407) · [第 3 条 · 并列原则核对](条文补录1401.lean#L364) · [第 4 条 · 加强工作](条文补录1701.lean#L402) · [第 5 条 · 职责分工事项](条文补录801.lean#L536) · [第 6 条 · 义务](行为规范001.lean#L751) · [第 7 条 · 义务](行为规范001.lean#L755) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L286) · [9](徐州市水路交通运输条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L759) · [第 11 条 · 义务](行为规范001.lean#L763) · [第 12 条 · 分句条件义务](条文补录601.lean#L677) · [第 13 条 · 义务](行为规范001.lean#L767) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 15 条 · 明确事项核对](条文补录3001.lean#L77) · [第 16 条 · 分项义务](条文补录301.lean#L1424) · [第 17 条 · 分句条件义务](条文补录601.lean#L690) · [第 18 条 · 义务](行为规范001.lean#L771) · [第 19 条 · 分项禁止](条文补录301.lean#L1443) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 21 条 · 义务](行为规范001.lean#L775) · [22](徐州市水路交通运输条例.lean#L59) · [第 23 条 · 义务](行为规范001.lean#L779) · [第 24 条 · 义务](行为规范001.lean#L783) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 26 条 · 条件义务](条文补录401.lean#L925) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 29 条 · 禁止行为](条文补录002.lean#L140) · [第 30 条 · 条件义务](条文补录401.lean#L938) · [第 31 条 · 加强工作](条文补录1701.lean#L415) · [第 32 条 · 义务](行为规范001.lean#L787) · [第 33 条 · 鼓励事项](条文补录1501.lean#L348) · [第 34 条 · 义务](行为规范001.lean#L791) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L26) · [36](徐州市水路交通运输条例.lean#L33) · [第 37 条 · 义务](行为规范001.lean#L795) · [第 38 条 · 层级履行核对](条文补录4701.lean#L178) · [第 39 条 · 并列四项任务](条文补录1101.lean#L312) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 41 条 · 并列三项任务](条文补录1101.lean#L325) · [第 42 条 · 办理程度核对](条文补录2501.lean#L299) · [第 43 条 · 义务](行为规范001.lean#L799) · [第 44 条 · 义务](行为规范001.lean#L803) · [第 45 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 46 条 · 清单职权适用](条文补录2001.lean#L167) · [第 47 条 · 义务](行为规范001.lean#L807) · [第 48 条 · 义务](行为规范001.lean#L811) · [第 49 条 · 配合职责核对](条文补录2801.lean#L273) · [第 50 条 · 义务](行为规范001.lean#L815) · [第 51 条 · 罚款区间](数值规则.lean#L554) · [第 52 条 · 罚款区间](条文补录002.lean#L159) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 54 条 · 法律法规转致](条文补录1001.lean#L585) · [第 55 条 · 何时开始施行](条文补录14201.lean#L555) |
| [徐州市河湖管理条例](原文/徐州市河湖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 6 条 · 职责分工事项](条文补录801.lean#L551) · [第 7 条 · 层级履行核对](条文补录4701.lean#L193) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 11 条 · 公示公开要求](条文补录2401.lean#L89) · [第 12 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L1460) · [第 14 条 · 分项义务](条文补录301.lean#L1480) · [第 15 条 · 明确事项核对](条文补录3001.lean#L90) · [第 16 条 · 义务](行为规范001.lean#L822) · [第 17 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L826) · [第 19 条 · 义务](行为规范001.lean#L830) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 21 条 · 并列三项任务](条文补录1101.lean#L338) · [第 22 条 · 可选办理方式](条文补录3101.lean#L82) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 24 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 25 条 · 组织实施主体](条文补录2201.lean#L181) · [第 26 条 · 可选决策程序](条文补录3101.lean#L96) · [27](徐州市河湖管理条例.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L834) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L533) · [第 32 条 · 义务](行为规范001.lean#L838) · [第 33 条 · 义务](行为规范001.lean#L842) · [第 34 条 · 义务](行为规范001.lean#L846) · [第 35 条 · 义务](行为规范001.lean#L850) · [第 36 条 · 义务](行为规范001.lean#L854) · [第 37 条 · 层级履行核对](条文补录4701.lean#L208) · [第 38 条 · 并列公开核对](条文补录2301.lean#L390) · [第 39 条 · 加强工作](条文补录1701.lean#L441) · [第 40 条 · 义务](行为规范001.lean#L858) · [第 41 条 · 加强工作](条文补录1701.lean#L454) · [42](徐州市河湖管理条例.lean#L33) · [第 43 条 · 分句条件义务](条文补录601.lean#L703) · [第 44 条 · 阶段义务](条文补录501.lean#L223) · [第 45 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 47 条 · 禁止行为](条文补录002.lean#L175) · [第 48 条 · 法律法规转致](条文补录1001.lean#L598) · [第 49 条 · 罚款区间](条文补录002.lean#L195) · [第 50 条 · 罚款区间](条文补录002.lean#L209) · [第 51 条 · 罚款区间](数值规则.lean#L569) · [第 52 条 · 罚款区间](条文补录002.lean#L222) · [第 53 条 · 罚款上限](条文补录101.lean#L501) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 55 条 · 何时开始施行](条文补录14201.lean#L569) |
| [徐州市河道采砂管理条例](原文/徐州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 加强工作](条文补录1701.lean#L467) · [第 4 条 · 明示办理依据和办理记录](条文补录14801.lean#L12) · [第 5 条 · 并列行为核对](条文补录2301.lean#L404) · [第 6 条 · 条件义务](条文补录401.lean#L951) · [第 7 条 · 社会公开](条文补录1201.lean#L468) · [8](徐州市河道采砂管理条例.lean#L11) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [10](徐州市河道采砂管理条例.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L865) · [第 12 条 · 全部条件](条文补录002.lean#L235) · [第 13 条 · 登记备案要求](条文补录2401.lean#L102) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 15 条 · 并列两项任务](条文补录1101.lean#L351) · [第 16 条 · 及时办理](条文补录1201.lean#L481) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 18 条 · 禁止行为](条文补录002.lean#L251) · [第 19 条 · 罚款区间](数值规则.lean#L582) · [第 20 条 · 任一情形](条文补录002.lean#L268) · [第 21 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L611) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 24 条 · 何时开始施行](条文补录14201.lean#L583) |
| [徐州市消防救援条例](原文/徐州市消防救援条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920) | 36 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [9](徐州市消防救援条例.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 11 条 · 阶段义务](条文补录501.lean#L236) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 13 条 · 禁止](行为规范001.lean#L872) · [第 14 条 · 义务](行为规范001.lean#L876) · [第 15 条 · 义务](行为规范001.lean#L880) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 19 条 · 并列义务](条文补录401.lean#L964) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 21 条 · 鼓励事项](条文补录1501.lean#L376) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 25 条 · 条件许可行为](条文补录901.lean#L376) · [第 26 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 27 条 · 立即办理](条文补录1201.lean#L494) · [第 28 条 · 批准或同意等前提](条文补录501.lean#L249) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 30 条 · 办理管理主体](条文补录2201.lean#L194) · [31](徐州市消防救援条例.lean#L27) · [第 32 条 · 普遍禁止](条文补录701.lean#L118) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 34 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 36 条 · 何时开始施行](条文补录002.lean#L284) |
| [徐州市消防条例](原文/徐州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1500) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 4 条 · 分项义务](条文补录301.lean#L1516) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 6 条 · 并列义务](条文补录401.lean#L977) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 8 条 · 会同办理](条文补录1201.lean#L507) · [第 9 条 · 鼓励事项](条文补录1501.lean#L390) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 11 条 · 分句条件义务](条文补录601.lean#L742) · [第 12 条 · 标准规范核对](条文补录1401.lean#L377) · [第 13 条 · 标准规范核对](条文补录1401.lean#L390) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 17 条 · 分句条件义务](条文补录601.lean#L768) · [第 18 条 · 义务](行为规范001.lean#L887) · [第 19 条 · 义务](行为规范001.lean#L891) · [第 20 条 · 并列行为核对](条文补录2301.lean#L418) · [第 21 条 · 并列五项任务](条文补录1101.lean#L364) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 23 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 28 条 · 并列两项任务](条文补录1101.lean#L377) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [30](徐州市消防条例.lean#L11) · [第 31 条 · 并列义务](条文补录401.lean#L990) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L515) · [第 33 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [34](徐州市消防条例.lean#L36) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 37 条 · 义务](行为规范001.lean#L895) · [第 38 条 · 立即办理](条文补录1201.lean#L520) · [第 39 条 · 阶段义务](条文补录501.lean#L262) · [第 40 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 41 条 · 提前量](条文补录101.lean#L512) · [第 42 条 · 条件许可行为](条文补录901.lean#L389) · [第 43 条 · 义务](行为规范001.lean#L899) · [第 44 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 45 条 · 义务](行为规范001.lean#L903) · [第 46 条 · 义务](行为规范001.lean#L907) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 48 条 · 罚款区间](条文补录002.lean#L297) · [第 49 条 · 任一情形](条文补录002.lean#L314) · [第 50 条 · 罚款区间](条文补录002.lean#L330) · [第 51 条 · 罚款区间](数值规则.lean#L601) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 53 条 · 罚款区间](条文补录002.lean#L343) · [第 54 条 · 任一情形](条文补录002.lean#L361) · [第 55 条 · 罚款区间](条文补录002.lean#L377) · [第 56 条 · 罚款区间](条文补录002.lean#L390) · [第 57 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L137) · [第 58 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 59 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 60 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 61 条 · 何时开始施行](条文补录14401.lean#L14) |
| [徐州市淮海战役红色资源保护条例](原文/徐州市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [2](徐州市淮海战役红色资源保护条例.lean#L61) · [第 3 条 · 完整前件与应办分支](条文补录13201.lean#L45) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 8 条 · 直接负责事项](条文补录801.lean#L581) · [第 9 条 · 阶段义务](条文补录501.lean#L275) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 12 条 · 鼓励事项](条文补录1501.lean#L404) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 14 条 · 两项禁止](条文补录601.lean#L794) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 17 条 · 义务](行为规范001.lean#L914) · [第 18 条 · 并列公开核对](条文补录2301.lean#L432) · [第 19 条 · 并列行为核对](条文补录2301.lean#L446) · [第 20 条 · 鼓励事项](条文补录1501.lean#L418) · [第 21 条 · 会同办理](条文补录1201.lean#L533) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 23 条 · 分项义务](条文补录301.lean#L1538) · [第 24 条 · 并列原则核对](条文补录1401.lean#L403) · [第 25 条 · 可选办理方式](条文补录3101.lean#L110) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 27 条 · 鼓励事项](条文补录1501.lean#L432) · [第 28 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [29](徐州市淮海战役红色资源保护条例.lean#L86) · [第 30 条 · 鼓励事项](条文补录1501.lean#L446) · [31](徐州市淮海战役红色资源保护条例.lean#L11) · [第 32 条 · 鼓励事项](条文补录1501.lean#L460) · [33](徐州市淮海战役红色资源保护条例.lean#L27) · [第 34 条 · 鼓励事项](条文补录1501.lean#L474) · [第 35 条 · 义务](行为规范001.lean#L918) · [第 36 条 · 义务](行为规范001.lean#L922) · [第 37 条 · 义务](行为规范001.lean#L926) · [第 38 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 44 条 · 并列分句核对禁止与禁止](条文补录16501.lean#L12) · [第 45 条 · 普遍禁止](条文补录701.lean#L131) · [第 46 条 · 义务](行为规范001.lean#L930) · [第 47 条 · 禁止行为](条文补录002.lean#L403) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 49 条 · 并列四项任务](条文补录1101.lean#L390) · [第 50 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 51 条 · 并列两项任务](条文补录1101.lean#L403) · [第 52 条 · 办理程度核对](条文补录2501.lean#L338) · [第 53 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 54 条 · 法律法规转致](条文补录1001.lean#L637) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 57 条 · 何时开始施行](条文补录002.lean#L422) |
| [徐州市爱国卫生管理条例](原文/徐州市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 义务](行为规范001.lean#L937) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [5](徐州市爱国卫生管理条例.lean#L63) · [6](徐州市爱国卫生管理条例.lean#L79) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 9 条 · 义务](行为规范001.lean#L941) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [11](徐州市爱国卫生管理条例.lean#L99) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 13 条 · 义务](行为规范001.lean#L945) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L558) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L199) · [第 17 条 · 分项义务](条文补录301.lean#L1559) · [18](徐州市爱国卫生管理条例.lean#L115) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 22 条 · 义务](行为规范001.lean#L949) · [第 23 条 · 周期办理](条文补录1201.lean#L546) · [第 24 条 · 并列两项任务](条文补录1101.lean#L416) · [第 25 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [26](徐州市爱国卫生管理条例.lean#L11) · [第 27 条 · 禁止](行为规范001.lean#L953) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 29 条 · 罚款区间](数值规则.lean#L614) · [第 30 条 · 任一情形](条文补录002.lean#L435) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [32](徐州市爱国卫生管理条例.lean#L34) · [第 33 条 · 司法机关追究分支](条文补录1001.lean#L676) · [第 34 条 · 何时开始施行](条文补录14201.lean#L597) |
| [徐州市生活垃圾管理条例](原文/徐州市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1578) · [第 3 条 · 工作措施与目标分列核对](条文补录14808.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [第 6 条 · 职责分工事项](条文补录801.lean#L596) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 8 条 · 义务](行为规范001.lean#L960) · [第 9 条 · 并列两项任务](条文补录1101.lean#L429) · [第 10 条 · 明确事项核对](条文补录3001.lean#L103) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 12 条 · 并列义务](条文补录401.lean#L1003) · [第 13 条 · 条件义务](条文补录401.lean#L1016) · [第 14 条 · 并列三项任务](条文补录1101.lean#L442) · [第 15 条 · 义务](行为规范001.lean#L964) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L559) · [第 17 条 · 可选行为记录](条文补录9901.lean#L164) · [第 18 条 · 义务与禁止](条文补录601.lean#L807) · [19](徐州市生活垃圾管理条例.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 21 条 · 普遍义务](条文补录701.lean#L157) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 23 条 · 可选行为记录](条文补录9901.lean#L183) · [第 24 条 · 分项义务](条文补录301.lean#L1595) · [第 25 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L116) · [第 28 条 · 条件义务](条文补录401.lean#L1029) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 30 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [32](徐州市生活垃圾管理条例.lean#L54) · [第 33 条 · 提前量](条文补录101.lean#L523) · [第 34 条 · 条件义务](条文补录401.lean#L1042) · [第 35 条 · 办理管理主体](条文补录2201.lean#L207) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 37 条 · 义务](行为规范001.lean#L968) · [第 38 条 · 义务](行为规范001.lean#L972) · [第 39 条 · 依规办理核对](条文补录3801.lean#L152) · [第 40 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 41 条 · 及时办理](条文补录1201.lean#L572) · [第 42 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 43 条 · 义务](行为规范001.lean#L976) · [第 44 条 · 及时办理](条文补录1201.lean#L585) · [第 45 条 · 法律法规转致](条文补录1001.lean#L689) · [第 46 条 · 罚款区间](数值规则.lean#L634) · [第 47 条 · 罚款区间](条文补录002.lean#L450) · [第 48 条 · 罚款区间](条文补录002.lean#L467) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 50 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 51 条 · 何时开始施行](条文补录14201.lean#L614) |
| [徐州市电梯安全管理条例](原文/徐州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录301.lean#L1618) · [第 3 条 · 加强工作](条文补录1701.lean#L493) · [第 4 条 · 直接负责事项](条文补录801.lean#L611) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L983) · [第 8 条 · 清单义务适用](条文补录2001.lean#L181) · [第 9 条 · 分项义务](条文补录301.lean#L1634) · [第 10 条 · 数量下限](条文补录101.lean#L534) · [第 11 条 · 条件义务](条文补录401.lean#L1055) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 13 条 · 分句条件禁止](条文补录601.lean#L820) · [第 14 条 · 义务](行为规范001.lean#L987) · [15](徐州市电梯安全管理条例.lean#L11) · [第 16 条 · 日数余量](条文补录002.lean#L481) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 18 条 · 条件义务](条文补录401.lean#L1068) · [第 19 条 · 任一情形](条文补录002.lean#L495) · [第 20 条 · 日数余量](条文补录002.lean#L512) · [第 21 条 · 清单义务适用](条文补录2001.lean#L195) · [第 22 条 · 义务](行为规范001.lean#L991) · [第 23 条 · 日数余量](条文补录002.lean#L527) · [第 24 条 · 数量下限](条文补录101.lean#L548) · [第 25 条 · 分项禁止](条文补录301.lean#L1652) · [第 26 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 28 条 · 并列行为核对](条文补录2301.lean#L460) · [第 29 条 · 清单义务适用](条文补录2001.lean#L209) · [第 30 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 31 条 · 期限余量](数值规则.lean#L647) · [第 32 条 · 工作日数余量](条文补录002.lean#L542) · [第 33 条 · 分句条件义务](条文补录601.lean#L833) · [第 34 条 · 两项禁止](条文补录601.lean#L846) · [35](徐州市电梯安全管理条例.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L995) · [第 37 条 · 义务](行为规范001.lean#L999) · [第 38 条 · 分句条件义务](条文补录601.lean#L859) · [第 39 条 · 立即办理](条文补录1201.lean#L598) · [第 40 条 · 罚款区间](条文补录002.lean#L556) · [第 41 条 · 罚款区间](条文补录002.lean#L570) · [第 42 条 · 限期指令核对](条文补录2601.lean#L110) · [第 43 条 · 罚款区间](条文补录002.lean#L584) · [第 44 条 · 罚款区间](条文补录002.lean#L597) · [第 45 条 · 罚款区间](条文补录002.lean#L610) · [第 46 条 · 罚款区间](条文补录002.lean#L627) · [第 47 条 · 罚款区间](条文补录002.lean#L640) · [第 48 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L216) · [第 49 条 · 罚款区间](条文补录002.lean#L654) · [第 50 条 · 罚款区间](条文补录002.lean#L667) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 52 条 · 法律法规转致](条文补录1001.lean#L715) · [第 53 条 · 排除适用与事项核对](条文补录8501.lean#L123) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 55 条 · 何时开始施行](条文补录14201.lean#L628) |
| [徐州市矛盾纠纷预防化解条例](原文/徐州市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 4 条 · 清单义务适用](条文补录2001.lean#L223) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 7 条 · 义务](行为规范001.lean#L1006) · [第 8 条 · 并列三项任务](条文补录1101.lean#L455) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 10 条 · 加强工作](条文补录1701.lean#L506) · [第 11 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 12 条 · 条件许可行为](条文补录901.lean#L402) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 15 条 · 义务](行为规范001.lean#L1010) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 18 条 · 条件义务](条文补录401.lean#L1081) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [21](徐州市矛盾纠纷预防化解条例.lean#L62) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 23 条 · 并列两项任务](条文补录1101.lean#L468) · [第 24 条 · 可选委托记录](条文补录9901.lean#L202) · [第 25 条 · 支持事项](条文补录1501.lean#L488) · [26](徐州市矛盾纠纷预防化解条例.lean#L11) · [27](徐州市矛盾纠纷预防化解条例.lean#L34) · [第 28 条 · 义务](行为规范001.lean#L1014) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 31 条 · 条件义务](条文补录401.lean#L1094) · [第 32 条 · 并列行动分别核对](条文补录6001.lean#L175) · [第 33 条 · 推动职责核对](条文补录2801.lean#L286) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 35 条 · 并列四项任务](条文补录1101.lean#L481) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 42 条 · 另有规定例外核对](条文补录8001.lean#L146) · [第 43 条 · 数量下限](条文补录101.lean#L569) · [第 44 条 · 义务](行为规范001.lean#L1018) · [第 45 条 · 义务](行为规范001.lean#L1022) · [第 46 条 · 鼓励事项](条文补录1501.lean#L502) · [第 47 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 48 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L50) · [第 49 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 51 条 · 义务](行为规范001.lean#L1026) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 53 条 · 另有规定援引核对](条文补录8001.lean#L161) · [第 54 条 · 何时开始施行](条文补录002.lean#L680) |
| [徐州市老年教育条例](原文/徐州市老年教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1672) · [3](徐州市老年教育条例.lean#L75) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L27) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [8](徐州市老年教育条例.lean#L11) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 10 条 · 分项义务](条文补录301.lean#L1690) · [第 11 条 · 义务](行为规范001.lean#L38) · [第 12 条 · 条件义务](条文补录401.lean#L1107) · [13](徐州市老年教育条例.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L42) · [第 15 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 16 条 · 分项义务](条文补录301.lean#L1710) · [第 17 条 · 普遍禁止](条文补录701.lean#L170) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 19 条 · 限期指令核对](条文补录2601.lean#L124) · [第 20 条 · 层级履行核对](条文补录4701.lean#L223) · [第 21 条 · 何时开始施行](条文补录14201.lean#L642) |
| [徐州市节约用水条例](原文/徐州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和事项](条文补录301.lean#L1733) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 6 条 · 义务](行为规范001.lean#L1033) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 10 条 · 决定审批主体](条文补录2201.lean#L220) · [第 11 条 · 期限余量](数值规则.lean#L660) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 13 条 · 工作日数余量](条文补录002.lean#L693) · [第 14 条 · 义务](行为规范001.lean#L1037) · [第 15 条 · 义务](行为规范001.lean#L1041) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 18 条 · 义务](行为规范001.lean#L1045) · [第 19 条 · 如实提供](条文补录1201.lean#L611) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 22 条 · 条件禁止](条文补录401.lean#L1120) · [第 23 条 · 清单义务适用](条文补录2001.lean#L237) · [第 24 条 · 义务](行为规范001.lean#L1049) · [25](徐州市节约用水条例.lean#L11) · [第 26 条 · 并列两项任务](条文补录1101.lean#L494) · [第 27 条 · 义务](行为规范001.lean#L1053) · [第 28 条 · 义务](行为规范001.lean#L1057) · [第 29 条 · 并列两项任务](条文补录1101.lean#L507) · [第 30 条 · 可选办理方式](条文补录3101.lean#L166) · [第 31 条 · 义务](行为规范001.lean#L1061) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L96) · [34](徐州市节约用水条例.lean#L34) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L131) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 37 条 · 任一情形](条文补录002.lean#L707) · [第 38 条 · 罚款区间](条文补录002.lean#L725) · [第 39 条 · 罚款区间](条文补录002.lean#L740) · [第 40 条 · 罚款区间](条文补录002.lean#L753) · [第 41 条 · 罚款区间](条文补录002.lean#L766) · [第 42 条 · 罚款区间](条文补录002.lean#L779) · [第 43 条 · 罚款区间](条文补录002.lean#L792) · [第 44 条 · 法律法规转致](条文补录1001.lean#L728) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 46 条 · 何时开始施行](条文补录14201.lean#L656) |
| [徐州市行政执法监督条例](原文/徐州市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录301.lean#L1749) · [第 3 条 · 层级职责核对](条文补录4701.lean#L238) · [第 4 条 · 并列三项任务](条文补录1101.lean#L520) · [5](徐州市行政执法监督条例.lean#L11) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 7 条 · 及时办理](条文补录1201.lean#L624) · [第 8 条 · 公示公开要求](条文补录2401.lean#L115) · [第 9 条 · 阶段义务](条文补录501.lean#L288) · [第 10 条 · 义务](行为规范001.lean#L1068) · [第 11 条 · 阶段义务](条文补录501.lean#L301) · [第 12 条 · 义务](行为规范001.lean#L1072) · [第 13 条 · 义务](行为规范001.lean#L1076) · [第 14 条 · 条件许可行为](条文补录901.lean#L415) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 16 条 · 义务与禁止](条文补录601.lean#L872) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 18 条 · 任一情形](条文补录002.lean#L805) · [19](徐州市行政执法监督条例.lean#L33) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 24 条 · 期限余量](数值规则.lean#L676) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 26 条 · 任一情形](条文补录002.lean#L823) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 28 条 · 何时开始施行](条文补录14201.lean#L670) |
| [徐州市质量促进条例](原文/徐州市质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 并列原则核对](条文补录1401.lean#L429) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 6 条 · 职责分工事项](条文补录801.lean#L626) · [7](徐州市质量促进条例.lean#L11) · [第 8 条 · 清单义务适用](条文补录2001.lean#L251) · [9](徐州市质量促进条例.lean#L31) · [第 10 条 · 层级履行核对](条文补录4701.lean#L253) · [第 11 条 · 规定要求核对](条文补录1401.lean#L442) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 14 条 · 义务](行为规范001.lean#L49) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L636) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 19 条 · 并列三项任务](条文补录1101.lean#L533) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 21 条 · 制度运行与推行核对](条文补录14805.lean#L11) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 24 条 · 鼓励事项](条文补录1501.lean#L516) · [第 25 条 · 鼓励事项](条文补录1501.lean#L530) · [第 26 条 · 奖励适用对象核对](条文补录4801.lean#L117) · [第 27 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L9) · [第 28 条 · 何时开始施行](条文补录14201.lean#L684) |
| [徐州市轨道交通条例](原文/徐州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L1083) · [第 5 条 · 直接负责事项](条文补录801.lean#L641) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 7 条 · 并列两项任务](条文补录1101.lean#L546) · [第 8 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 9 条 · 指定主体共同办理的核对](条文补录13901.lean#L129) · [第 10 条 · 征求职责核对](条文补录2801.lean#L325) · [第 11 条 · 义务](行为规范001.lean#L1087) · [第 12 条 · 义务](行为规范001.lean#L1091) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 14 条 · 分句条件义务](条文补录601.lean#L885) · [第 15 条 · 分句条件义务](条文补录601.lean#L898) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L377) · [17](徐州市轨道交通条例.lean#L11) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 19 条 · 阶段义务](条文补录501.lean#L314) · [第 20 条 · 普遍禁止](条文补录701.lean#L183) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 22 条 · 工作日数余量](条文补录002.lean#L839) · [23](徐州市轨道交通条例.lean#L63) · [第 24 条 · 义务](行为规范001.lean#L1095) · [第 25 条 · 可选办理方式](条文补录3101.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L1099) · [第 27 条 · 分项义务](条文补录301.lean#L1768) · [第 28 条 · 分项义务](条文补录301.lean#L1791) · [第 29 条 · 按引导语核对前两项义务](条文补录16301.lean#L385) · [第 30 条 · 义务](行为规范001.lean#L1103) · [第 31 条 · 及时办理](条文补录1201.lean#L637) · [32](徐州市轨道交通条例.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L1107) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 35 条 · 分句条件义务](条文补录601.lean#L911) · [第 36 条 · 前件合读与选择办理](条文补录15301.lean#L695) · [第 37 条 · 禁止行为](条文补录002.lean#L852) · [第 38 条 · 禁止行为](条文补录002.lean#L871) · [第 39 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L402) · [第 40 条 · 条件义务](条文补录401.lean#L1133) · [第 41 条 · 义务](行为规范001.lean#L1111) · [第 42 条 · 义务](行为规范001.lean#L1115) · [第 43 条 · 条件义务](条文补录401.lean#L1146) · [第 44 条 · 并列两项任务](条文补录1101.lean#L559) · [第 45 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 46 条 · 提前量](条文补录101.lean#L583) · [第 47 条 · 条件义务](条文补录401.lean#L1159) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L191) · [第 49 条 · 罚款区间](条文补录002.lean#L896) · [第 50 条 · 罚款区间](条文补录002.lean#L909) · [第 51 条 · 罚款上限](条文补录101.lean#L596) · [第 52 条 · 罚款区间](条文补录002.lean#L933) · [第 53 条 · 罚款区间](数值规则.lean#L689) · [第 54 条 · 罚款区间](条文补录002.lean#L946) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 57 条 · 何时开始施行](条文补录14201.lean#L698) |
| [徐州市集中供热条例](原文/徐州市集中供热条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202508/t20250805_1191906.shtml) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录48101.lean#L41) · [第 2 条 · 地域和事项](条文补录48101.lean#L72) · [第 3 条 · 纳入或列入事项](条文补录48101.lean#L101) · [第 4 条 · 职责分工事项](条文补录48101.lean#L124) · [第 5 条 · 依明示要求办理](条文补录48101.lean#L150) · [第 6 条 · 条件授权分支核对](条文补录48101.lean#L174) · [第 7 条 · 办理事项与权限核对](条文补录48101.lean#L199) · [第 8 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L228) · [第 9 条 · 正向行为及其限定核对](条文补录48101.lean#L258) · [第 10 条 · 条件下的两项义务](条文补录48101.lean#L287) · [第 11 条 · 标准规范核对](条文补录48101.lean#L325) · [第 12 条 · 条件禁止](条文补录48101.lean#L352) · [第 13 条 · 应为事项正反记录核对](条文补录48101.lean#L376) · [第 14 条 · 明示途径核对](条文补录48101.lean#L407) · [第 15 条 · 按项核对办理规定](条文补录48101.lean#L431) · [第 16 条 · 书面办理要求核对](条文补录48101.lean#L457) · [第 17 条 · 条件下的两项义务](条文补录48101.lean#L300) · [第 18 条 · 相邻行为分别核对义务与义务](条文补录48101.lean#L482) · [第 19 条 · 条件义务](条文补录48101.lean#L514) · [第 20 条 · 全部条件](条文补录48101.lean#L552) · [第 21 条 · 适用语境与履行义务](条文补录48101.lean#L580) · [第 22 条 · 清单义务适用](条文补录48101.lean#L609) · [第 23 条 · 禁止行为](条文补录48101.lean#L635) · [24](徐州市集中供热条例.lean#L16) · [第 25 条 · 登记备案要求](条文补录48101.lean#L664) · [第 26 条 · 许可条件与依据](条文补录48101.lean#L688) · [第 27 条 · 许可条件与完整事项](条文补录48101.lean#L712) · [第 28 条 · 条件义务](条文补录48101.lean#L527) · [第 29 条 · 按引导语核对前两项的归属](条文补录48101.lean#L735) · [第 30 条 · 编制文件](条文补录48101.lean#L780) · [第 31 条 · 制定编制主体](条文补录48101.lean#L804) · [第 32 条 · 依规办理核对](条文补录48101.lean#L828) · [第 33 条 · 提前量](条文补录48101.lean#L854) · [第 34 条 · 按引导语核对前两项的归属](条文补录48101.lean#L752) · [第 35 条 · 立即办理](条文补录48101.lean#L877) · [第 36 条 · 法律法规转致](条文补录48101.lean#L902) · [第 37 条 · 责令事项核对](条文补录48101.lean#L926) · [第 38 条 · 罚款区间](条文补录48101.lean#L952) · [第 39 条 · 罚款区间](条文补录48101.lean#L965) · [第 40 条 · 罚款区间](条文补录48101.lean#L978) · [第 41 条 · 罚款区间](条文补录48101.lean#L991) · [第 42 条 · 刑事责任分支](条文补录48101.lean#L1016) · [第 43 条 · 刑事责任分支](条文补录48101.lean#L1029) · [第 44 条 · 何时开始施行](条文补录48101.lean#L1054) |
| [徐州市青年发展促进条例](原文/徐州市青年发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [2](徐州市青年发展促进条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 5 条 · 并列两项任务](条文补录1101.lean#L572) · [第 6 条 · 会同职责核对](条文补录2801.lean#L338) · [第 7 条 · 明示途径核对](条文补录2701.lean#L220) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L132) · [第 10 条 · 引导职责核对](条文补录2801.lean#L351) · [第 11 条 · 鼓励事项](条文补录1501.lean#L544) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L558) · [第 13 条 · 支持事项](条文补录1501.lean#L572) · [第 14 条 · 并列三项任务](条文补录1101.lean#L585) · [第 15 条 · 加强工作](条文补录1701.lean#L519) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L662) · [第 17 条 · 并列两项任务](条文补录1101.lean#L598) · [第 18 条 · 义务](行为规范001.lean#L1122) · [第 19 条 · 加强工作](条文补录1701.lean#L532) · [第 20 条 · 并列两项任务](条文补录1101.lean#L611) · [第 21 条 · 加强工作](条文补录1701.lean#L545) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 23 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 25 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 26 条 · 义务](行为规范001.lean#L1126) · [第 27 条 · 鼓励事项](条文补录1501.lean#L586) · [第 28 条 · 并列三项任务](条文补录1101.lean#L624) · [第 29 条 · 鼓励事项](条文补录1501.lean#L600) · [第 30 条 · 并列两项任务](条文补录1101.lean#L637) · [第 31 条 · 并列三项任务](条文补录1101.lean#L650) · [第 32 条 · 并列两项任务](条文补录1101.lean#L663) · [第 33 条 · 并列两项任务](条文补录1101.lean#L676) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 35 条 · 鼓励事项](条文补录1501.lean#L614) · [第 36 条 · 结合情形核对](条文补录2701.lean#L233) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 38 条 · 引导职责核对](条文补录2801.lean#L364) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 40 条 · 并列四项任务](条文补录1101.lean#L689) · [41](徐州市青年发展促进条例.lean#L28) · [42](施行日期.lean#L1) |
| [徐州市骆马湖水环境保护条例](原文/徐州市骆马湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [2](徐州市骆马湖水环境保护条例.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 8 条 · 义务](行为规范001.lean#L1133) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 并列行为核对](条文补录2301.lean#L474) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 12 条 · 及时办理](条文补录1201.lean#L650) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 14 条 · 义务](行为规范001.lean#L1137) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 16 条 · 组织实施主体](条文补录2201.lean#L233) · [第 17 条 · 分项禁止](条文补录301.lean#L1818) · [第 18 条 · 组织活动](条文补录1701.lean#L558) · [第 19 条 · 义务](行为规范001.lean#L1141) · [第 20 条 · 义务](行为规范001.lean#L1145) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L390) · [第 23 条 · 明示途径核对](条文补录2701.lean#L246) · [第 24 条 · 义务](行为规范001.lean#L1149) · [第 25 条 · 义务](行为规范001.lean#L1153) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L181) · [28](徐州市骆马湖水环境保护条例.lean#L29) · [第 29 条 · 会同办理](条文补录1201.lean#L663) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 31 条 · 周期办理](条文补录1201.lean#L676) · [第 32 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 33 条 · 义务](行为规范001.lean#L1157) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 36 条 · 制度建设动作核对](条文补录7201.lean#L146) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L161) · [第 38 条 · 法律法规转致](条文补录1001.lean#L767) · [第 39 条 · 罚款区间](条文补录002.lean#L959) · [第 40 条 · 罚款区间](条文补录002.lean#L972) · [第 41 条 · 罚款区间](数值规则.lean#L702) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 44 条 · 何时开始施行](条文补录14201.lean#L712) |
| [徐州观音国际机场净空和电磁环境保护条例](原文/徐州观音国际机场净空和电磁环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 3 条 · 义务](行为规范001.lean#L1164) · [第 4 条 · 职责分工事项](条文补录801.lean#L671) · [5](徐州观音国际机场净空和电磁环境保护条例.lean#L11) · [6](徐州观音国际机场净空和电磁环境保护条例.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L1168) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 11 条 · 义务](行为规范001.lean#L1172) · [第 12 条 · 义务](行为规范001.lean#L1176) · [第 13 条 · 并列三项任务](条文补录1101.lean#L702) · [第 14 条 · 并列义务](条文补录401.lean#L1172) · [第 15 条 · 标准规范核对](条文补录1401.lean#L455) · [第 16 条 · 立即办理](条文补录1201.lean#L689) · [第 17 条 · 义务](行为规范001.lean#L1180) · [第 18 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 20 条 · 何时开始施行](条文补录002.lean#L985) |
