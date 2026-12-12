# 徐州市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **63 件**。其中 63 件合计 **2,564 条**，0 件条数待核。已开始 63 件，含 1618 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [徐州市人大常委会关于办理市人大代表建议、批评和意见的办法](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655)

索引公布日 2024-12-09，施行日 2025-02-01。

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

索引公布日 2026-10-20。

> 第四十二条　本条例自2026年12月1日起施行。

[第 42 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [徐州市云龙湖风景名胜区条例](原文/徐州市云龙湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939) | 40 | [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [6](徐州市云龙湖风景名胜区条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L56) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L60) · [第 14 条 · 义务](行为规范001.lean#L64) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L68) · [第 19 条 · 分项禁止](条文补录301.lean#L14) · [第 20 条 · 义务](行为规范001.lean#L72) · [第 21 条 · 义务](行为规范001.lean#L76) · [第 22 条 · 义务](行为规范001.lean#L80) · [第 23 条 · 义务](行为规范001.lean#L84) · [第 24 条 · 义务](行为规范001.lean#L88) · [第 26 条 · 禁止](行为规范001.lean#L92) · [27](徐州市云龙湖风景名胜区条例.lean#L29) · [第 28 条 · 义务](行为规范001.lean#L96) · [第 30 条 · 清单义务适用](条文补录2001.lean#L13) · [第 31 条 · 任一情形](条文补录001.lean#L14) · [第 32 条 · 罚款区间](条文补录001.lean#L29) · [第 33 条 · 罚款区间](条文补录001.lean#L43) · [第 34 条 · 任一情形](条文补录001.lean#L56) · [第 35 条 · 罚款区间](条文补录001.lean#L80) · [第 36 条 · 罚款区间](数值规则.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L93) · [第 39 条 · 任一情形](条文补录001.lean#L109) |
| [徐州市人大常委会关于办理市人大代表建议、批评和意见的办法](原文/徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655) | 23 | [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 8 条 · 任一情形](条文补录001.lean#L125) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 工作日数余量](条文补录001.lean#L141) · [第 11 条 · 期限余量](数值规则.lean#L24) · [第 12 条 · 义务](行为规范001.lean#L103) · [13](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L11) · [第 14 条 · 明示途径核对](条文补录2701.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L107) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 主体许可行为](条文补录901.lean#L12) · [21](徐州市人大常委会关于办理市人大代表建议、批评和意见的办法.lean#L30) |
| [徐州市人民代表大会常务委员会执法检查办法](原文/徐州市人民代表大会常务委员会执法检查办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1) | 24 | [第 3 条 · 主体许可行为](条文补录901.lean#L25) · [第 5 条 · 条件许可行为](条文补录901.lean#L38) · [第 6 条 · 清单职责适用](条文补录2001.lean#L27) · [第 9 条 · 期限余量](数值规则.lean#L38) · [10](徐州市人民代表大会常务委员会执法检查办法.lean#L11) · [第 12 条 · 听取职责核对](条文补录2801.lean#L13) · [第 13 条 · 支持职责核对](条文补录2801.lean#L26) · [18](徐州市人民代表大会常务委员会执法检查办法.lean#L28) · [第 19 条 · 主体许可行为](条文补录901.lean#L51) · [第 22 条 · 及时办理](条文补录1201.lean#L13) · [第 23 条 · 主体许可行为](条文补录901.lean#L64) |
| [徐州市住宅物业管理条例](原文/徐州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275) | 81 | [第 2 条 · 地域和事项](条文补录301.lean#L43) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 8 条 · 并列原则核对](条文补录1401.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L114) · [第 10 条 · 条件许可行为](条文补录901.lean#L77) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L118) · [第 14 条 · 日数余量](条文补录001.lean#L156) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 日数余量](条文补录001.lean#L172) · [第 18 条 · 日数余量](条文补录001.lean#L187) · [第 19 条 · 办理管理主体](条文补录2201.lean#L25) · [第 20 条 · 日数余量](条文补录001.lean#L203) · [第 21 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 22 条 · 列举情形之一](条文补录301.lean#L60) · [第 23 条 · 及时办理](条文补录1201.lean#L26) · [24](徐州市住宅物业管理条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L122) · [第 26 条 · 日数余量](条文补录001.lean#L224) · [第 27 条 · 条件许可行为](条文补录901.lean#L90) · [第 28 条 · 分项义务](条文补录301.lean#L82) · [第 29 条 · 数量下限](条文补录101.lean#L13) · [第 30 条 · 组织职责核对](条文补录2801.lean#L39) · [第 31 条 · 禁止行为](条文补录001.lean#L245) · [第 32 条 · 书面方式](条文补录1201.lean#L39) · [第 33 条 · 日数余量](条文补录001.lean#L270) · [第 34 条 · 数量下限](条文补录101.lean#L33) · [第 35 条 · 日数余量](条文补录001.lean#L284) · [第 36 条 · 义务](行为规范001.lean#L126) · [第 37 条 · 并列义务](条文补录401.lean#L28) · [第 38 条 · 日数余量](条文补录001.lean#L298) · [第 39 条 · 日数余量](条文补录001.lean#L314) · [第 40 条 · 分句条件义务](条文补录601.lean#L40) · [第 41 条 · 数量上限](条文补录101.lean#L45) · [第 42 条 · 义务](行为规范001.lean#L130) · [第 43 条 · 期限余量](数值规则.lean#L51) · [第 44 条 · 义务](行为规范001.lean#L134) · [第 45 条 · 主体许可行为](条文补录901.lean#L103) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 禁止行为](条文补录001.lean#L335) · [第 48 条 · 义务](行为规范001.lean#L138) · [第 50 条 · 日数余量](条文补录001.lean#L354) · [第 51 条 · 并列义务](条文补录401.lean#L54) · [第 52 条 · 数量下限](条文补录101.lean#L65) · [第 53 条 · 提前量](条文补录101.lean#L78) · [第 54 条 · 日数余量](条文补录001.lean#L373) · [第 55 条 · 条件许可行为](条文补录901.lean#L116) · [第 56 条 · 业主参与及过半同意](条文补录201.lean#L42) · [第 57 条 · 并列两项任务](条文补录1101.lean#L26) · [第 58 条 · 阶段义务](条文补录501.lean#L28) · [第 60 条 · 分句条件义务](条文补录601.lean#L53) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 63 条 · 分项禁止](条文补录301.lean#L105) · [第 64 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 65 条 · 义务](行为规范001.lean#L142) · [第 66 条 · 分句条件义务](条文补录601.lean#L66) · [67](徐州市住宅物业管理条例.lean#L31) · [第 68 条 · 明示途径核对](条文补录2701.lean#L51) · [第 69 条 · 数量下限](条文补录101.lean#L92) · [第 71 条 · 组织开展职责核对](条文补录2801.lean#L52) · [第 72 条 · 分项义务](条文补录301.lean#L139) · [第 73 条 · 分项义务](条文补录301.lean#L161) · [第 74 条 · 分项义务](条文补录301.lean#L182) · [第 77 条 · 任一情形](条文补录001.lean#L391) · [第 78 条 · 罚款区间](条文补录001.lean#L408) |
| [徐州市停车场管理条例](原文/徐州市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75) | 41 | [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L149) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 并列义务](条文补录401.lean#L80) · [第 10 条 · 条件许可行为](条文补录901.lean#L129) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L12) · [18](徐州市停车场管理条例.lean#L11) · [第 19 条 · 期限余量](数值规则.lean#L65) · [23](徐州市停车场管理条例.lean#L30) · [第 24 条 · 分句条件禁止](条文补录601.lean#L79) · [第 25 条 · 条件权利行使](条文补录901.lean#L142) · [第 28 条 · 禁止行为](条文补录001.lean#L424) · [第 30 条 · 列举情形之一](条文补录301.lean#L203) · [第 31 条 · 数量上限](条文补录101.lean#L111) · [第 32 条 · 义务](行为规范001.lean#L153) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 35 条 · 义务与禁止](条文补录601.lean#L92) · [第 36 条 · 主体权利行使](条文补录901.lean#L155) · [第 38 条 · 罚款区间](条文补录001.lean#L441) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [徐州市公共体育设施条例](原文/徐州市公共体育设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f) | 23 | [第 3 条 · 地域和事项](条文补录301.lean#L224) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L160) · [第 7 条 · 义务](行为规范001.lean#L164) · [第 9 条 · 标准规范核对](条文补录1401.lean#L39) · [10](徐州市公共体育设施条例.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L38) · [第 12 条 · 分项义务](条文补录301.lean#L240) · [第 13 条 · 义务](行为规范001.lean#L168) · [第 14 条 · 义务](行为规范001.lean#L172) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [16](徐州市公共体育设施条例.lean#L27) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 禁止行为](条文补录001.lean#L460) · [第 19 条 · 组织活动](条文补录1701.lean#L12) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) |
| [徐州市养犬管理条例](原文/徐州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9) | 39 | [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 日数余量](条文补录001.lean#L476) · [第 10 条 · 条件许可行为](条文补录901.lean#L168) · [11](徐州市养犬管理条例.lean#L11) · [第 13 条 · 周期办理](条文补录1201.lean#L52) · [14](徐州市养犬管理条例.lean#L35) · [第 15 条 · 分句条件义务](条文补录601.lean#L105) · [第 16 条 · 日数余量](条文补录001.lean#L489) · [第 17 条 · 日数余量](条文补录001.lean#L504) · [第 18 条 · 分项义务](条文补录301.lean#L260) · [第 19 条 · 主体许可行为](条文补录901.lean#L181) · [第 21 条 · 日数余量](条文补录001.lean#L517) · [第 22 条 · 日数余量](条文补录001.lean#L530) · [第 23 条 · 立即办理](条文补录1201.lean#L65) · [第 24 条 · 期限余量](数值规则.lean#L86) · [第 25 条 · 条件义务](条文补录401.lean#L132) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L179) · [第 28 条 · 罚款区间](条文补录001.lean#L545) · [第 29 条 · 罚款区间](条文补录001.lean#L559) · [第 31 条 · 罚款上限](条文补录101.lean#L122) · [第 32 条 · 罚款区间](条文补录001.lean#L573) · [第 35 条 · 罚款区间](条文补录001.lean#L586) · [第 37 条 · 任一情形](条文补录001.lean#L601) · [第 38 条 · 法律法规转致](条文补录1001.lean#L52) |
| [徐州市农业机械安全监督管理条例](原文/徐州市农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b) | 25 | [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 义务](行为规范001.lean#L186) · [第 8 条 · 工作日数余量](条文补录001.lean#L620) · [第 9 条 · 期限余量](数值规则.lean#L99) · [10](徐州市农业机械安全监督管理条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L190) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 禁止行为](条文补录001.lean#L634) · [第 17 条 · 并列行为核对](条文补录2301.lean#L54) · [20](徐州市农业机械安全监督管理条例.lean#L35) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 23 条 · 任一情形](条文补录001.lean#L651) |
| [徐州市农村公路保护条例](原文/徐州市农村公路保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L289) · [第 3 条 · 并列义务](条文补录401.lean#L145) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 8 条 · 并列义务](条文补录401.lean#L158) · [第 9 条 · 禁止行为](条文补录001.lean#L667) · [第 10 条 · 禁止](行为规范001.lean#L197) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 13 条 · 直接负责事项](条文补录801.lean#L86) · [14](徐州市农村公路保护条例.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L171) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 及时办理](条文补录1201.lean#L91) · [23](徐州市农村公路保护条例.lean#L36) · [第 24 条 · 罚款区间](数值规则.lean#L113) · [第 25 条 · 罚款区间](条文补录001.lean#L684) · [第 26 条 · 罚款区间](条文补录001.lean#L699) · [第 27 条 · 法律法规转致](条文补录1001.lean#L65) |
| [徐州市出租汽车客运条例](原文/徐州市出租汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 并列义务](条文补录401.lean#L197) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L204) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L208) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 条件义务](条文补录401.lean#L210) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 制定编制主体](条文补录2201.lean#L51) · [第 13 条 · 全部条件](条文补录001.lean#L712) · [14](徐州市出租汽车客运条例.lean#L11) · [第 15 条 · 全部条件](条文补录001.lean#L731) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [第 19 条 · 全部条件](条文补录001.lean#L751) · [第 21 条 · 分项义务](条文补录301.lean#L324) · [第 24 条 · 分项义务](条文补录301.lean#L351) · [第 25 条 · 任一情形](条文补录001.lean#L770) · [第 26 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 并列公开核对](条文补录2301.lean#L68) · [第 31 条 · 分项义务](条文补录301.lean#L376) · [第 32 条 · 清单义务适用](条文补录2001.lean#L55) · [第 34 条 · 办理程度核对](条文补录2501.lean#L52) · [第 35 条 · 分项义务](条文补录301.lean#L396) · [第 36 条 · 分项义务](条文补录301.lean#L419) · [第 37 条 · 分项义务](条文补录301.lean#L441) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 41 条 · 义务](行为规范001.lean#L212) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 44 条 · 期限余量](数值规则.lean#L126) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L78) · [47](徐州市出租汽车客运条例.lean#L27) · [第 48 条 · 责令改正主体](条文补录2201.lean#L64) · [第 49 条 · 义务](行为规范001.lean#L216) · [第 50 条 · 法律法规转致](条文补录1001.lean#L78) · [第 51 条 · 罚款区间](条文补录001.lean#L789) · [第 52 条 · 罚款区间](条文补录001.lean#L808) · [第 53 条 · 任一情形](条文补录001.lean#L822) · [第 54 条 · 任一情形](条文补录001.lean#L837) · [第 55 条 · 罚款区间](条文补录001.lean#L859) · [第 56 条 · 罚款区间](条文补录001.lean#L873) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 59 条 · 施行日](条文补录001.lean#L886) |
| [徐州市制定地方性法规条例](原文/徐州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3) | 72 | [第 9 条 · 法律转致](条文补录1001.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L223) · [第 12 条 · 办理程度核对](条文补录2501.lean#L65) · [第 13 条 · 报告报送要求](条文补录2401.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L899) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 数量下限](条文补录101.lean#L133) · [第 26 条 · 听取职责核对](条文补录2801.lean#L65) · [第 27 条 · 派员职责核对](条文补录2801.lean#L78) · [第 33 条 · 过半数](条文补录101.lean#L146) · [第 36 条 · 条件许可行为](条文补录901.lean#L194) · [第 37 条 · 条件义务](条文补录401.lean#L236) · [第 38 条 · 决定审批主体](条文补录2201.lean#L77) · [39](徐州市制定地方性法规条例.lean#L11) · [第 43 条 · 派员职责核对](条文补录2801.lean#L91) · [第 44 条 · 决定审批主体](条文补录2201.lean#L90) · [第 45 条 · 条件义务](条文补录401.lean#L249) · [第 46 条 · 报告报送要求](条文补录2401.lean#L24) · [第 47 条 · 分句条件义务](条文补录601.lean#L157) · [第 48 条 · 数量下限](条文补录101.lean#L159) · [52](徐州市制定地方性法规条例.lean#L36) · [第 53 条 · 过半数](条文补录101.lean#L171) · [第 56 条 · 期限余量](数值规则.lean#L142) · [第 58 条 · 日数余量](条文补录001.lean#L914) · [第 59 条 · 阶段义务](条文补录501.lean#L41) · [第 61 条 · 日数余量](条文补录001.lean#L930) · [第 62 条 · 日数余量](条文补录001.lean#L945) · [第 63 条 · 阶段义务](条文补录501.lean#L54) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 66 条 · 加强工作](条文补录1701.lean#L51) · [第 67 条 · 条件义务](条文补录401.lean#L262) · [第 68 条 · 主体许可行为](条文补录901.lean#L207) · [第 69 条 · 报告报送要求](条文补录2401.lean#L37) · [第 70 条 · 周期办理](条文补录1201.lean#L104) · [第 71 条 · 许可条件与完整事项](条文补录2101.lean#L64) |
| [徐州市历史文化名城保护条例](原文/徐州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L460) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 明示途径核对](条文补录2701.lean#L64) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 11 条 · 规定要求核对](条文补录1401.lean#L78) · [第 13 条 · 组织活动](条文补录1701.lean#L64) · [第 14 条 · 期限余量](数值规则.lean#L157) · [15](徐州市历史文化名城保护条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L230) · [第 17 条 · 数量下限](条文补录101.lean#L184) · [第 18 条 · 分项义务](条文补录301.lean#L476) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L234) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 周期办理](条文补录1201.lean#L117) · [第 25 条 · 清单义务适用](条文补录2001.lean#L83) · [第 26 条 · 办理程度核对](条文补录2501.lean#L78) · [第 27 条 · 并列义务](条文补录401.lean#L275) · [第 28 条 · 禁止](行为规范001.lean#L238) · [第 30 条 · 并列依据核对](条文补录2301.lean#L96) · [第 31 条 · 条件义务](条文补录401.lean#L288) · [第 32 条 · 组织活动](条文补录1701.lean#L77) · [第 34 条 · 禁止行为](条文补录001.lean#L959) · [第 36 条 · 并列三项任务](条文补录1101.lean#L65) · [第 37 条 · 加强工作](条文补录1701.lean#L90) · [第 41 条 · 义务](行为规范001.lean#L242) · [第 42 条 · 规划方案核对](条文补录1401.lean#L91) · [第 43 条 · 并列四项任务](条文补录1101.lean#L78) · [第 44 条 · 制定文件](条文补录1601.lean#L90) · [第 45 条 · 加强工作](条文补录1701.lean#L103) · [第 46 条 · 会同办理](条文补录1201.lean#L130) · [第 47 条 · 加强工作](条文补录1701.lean#L116) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 50 条 · 并列两项任务](条文补录1101.lean#L91) · [第 51 条 · 加强工作](条文补录1701.lean#L129) · [第 52 条 · 加强工作](条文补录1701.lean#L142) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 54 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L129) · [56](徐州市历史文化名城保护条例.lean#L31) · [第 57 条 · 法律法规转致](条文补录1001.lean#L117) · [第 58 条 · 罚款上限](条文补录101.lean#L198) · [第 59 条 · 罚款区间](条文补录001.lean#L979) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 62 条 · 施行日](条文补录001.lean#L992) |
| [徐州市地下水资源管理条例](原文/徐州市地下水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L498) · [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [第 4 条 · 义务](行为规范001.lean#L249) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 决定审批主体](条文补录2201.lean#L103) · [7](徐州市地下水资源管理条例.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 12 条 · 分项义务](条文补录301.lean#L514) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 禁止行为](条文补录001.lean#L1005) · [第 15 条 · 条件义务](条文补录401.lean#L314) · [第 17 条 · 立即办理](条文补录1201.lean#L156) · [18](徐州市地下水资源管理条例.lean#L33) · [第 20 条 · 法律法规转致](条文补录1001.lean#L143) · [第 21 条 · 罚款区间](数值规则.lean#L171) · [第 22 条 · 罚款区间](条文补录001.lean#L1022) |
| [徐州市地名管理条例](原文/徐州市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L533) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 分项义务](条文补录301.lean#L549) · [第 6 条 · 条件义务](条文补录401.lean#L327) · [第 7 条 · 制定编制主体](条文补录2201.lean#L116) · [第 8 条 · 制定编制主体](条文补录2201.lean#L129) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 14 条 · 日数余量](条文补录001.lean#L1035) · [第 15 条 · 禁止](行为规范001.lean#L256) · [第 16 条 · 日数余量](条文补录001.lean#L1052) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 18 条 · 期限余量](数值规则.lean#L184) · [20](徐州市地名管理条例.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L1065) · [24](徐州市地名管理条例.lean#L35) · [第 26 条 · 法律法规转致](条文补录1001.lean#L156) · [第 27 条 · 限期指令核对](条文补录2601.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L1082) · [第 29 条 · 罚款区间](条文补录001.lean#L1096) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L169) |
| [徐州市城乡供水条例](原文/徐州市城乡供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L575) · [第 3 条 · 推进职责核对](条文补录2801.lean#L104) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L263) · [第 10 条 · 义务](行为规范001.lean#L267) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L117) · [16](徐州市城乡供水条例.lean#L11) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 20 条 · 并列义务](条文补录401.lean#L353) · [第 21 条 · 及时办理](条文补录1201.lean#L169) · [第 22 条 · 义务](行为规范001.lean#L271) · [第 23 条 · 义务](行为规范001.lean#L275) · [第 25 条 · 数量下限](条文补录101.lean#L209) · [第 26 条 · 并列三项任务](条文补录1101.lean#L104) · [第 27 条 · 办理管理主体](条文补录2201.lean#L142) · [第 28 条 · 分句条件义务](条文补录601.lean#L196) · [30](徐州市城乡供水条例.lean#L41) · [第 31 条 · 义务](行为规范001.lean#L279) · [第 32 条 · 禁止行为](条文补录001.lean#L1109) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 34 条 · 义务](行为规范001.lean#L283) · [第 35 条 · 义务](行为规范001.lean#L287) · [第 36 条 · 期限余量](数值规则.lean#L197) · [第 37 条 · 分句条件义务](条文补录601.lean#L209) · [第 39 条 · 义务](行为规范001.lean#L291) · [第 40 条 · 义务](行为规范001.lean#L295) · [第 42 条 · 并列公开核对](条文补录2301.lean#L110) · [第 43 条 · 义务](行为规范001.lean#L299) · [第 44 条 · 禁止行为](条文补录001.lean#L1129) · [第 45 条 · 罚款区间](条文补录001.lean#L1148) · [第 46 条 · 罚款区间](条文补录001.lean#L1162) · [第 47 条 · 责令事项核对](条文补录2601.lean#L26) · [第 48 条 · 罚款区间](条文补录001.lean#L1175) · [第 50 条 · 罚款区间](条文补录001.lean#L1188) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L182) |
| [徐州市城乡网格化服务管理条例](原文/徐州市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 5 条 · 及时办理](条文补录1201.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L306) · [7](徐州市城乡网格化服务管理条例.lean#L11) · [第 9 条 · 任一情形](条文补录001.lean#L1205) · [13](徐州市城乡网格化服务管理条例.lean#L40) · [第 14 条 · 并列公开核对](条文补录2301.lean#L124) · [第 15 条 · 分句条件义务](条文补录601.lean#L222) · [第 16 条 · 并列行为核对](条文补录2301.lean#L138) · [第 17 条 · 义务](行为规范001.lean#L310) · [第 18 条 · 义务](行为规范001.lean#L314) · [第 19 条 · 义务](行为规范001.lean#L318) · [第 20 条 · 加强工作](条文补录1701.lean#L168) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 22 条 · 加强工作](条文补录1701.lean#L181) · [第 23 条 · 组织实施主体](条文补录2201.lean#L155) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L208) |
| [徐州市城乡规划条例](原文/徐州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8) | 57 | [第 2 条 · 地域和事项](条文补录301.lean#L608) · [第 3 条 · 加强工作](条文补录1701.lean#L194) · [第 4 条 · 职责分工事项](条文补录801.lean#L176) · [第 7 条 · 及时办理](条文补录1201.lean#L195) · [第 8 条 · 规定要求核对](条文补录1401.lean#L104) · [10](徐州市城乡规划条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L325) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 13 条 · 分句条件义务](条文补录601.lean#L235) · [第 14 条 · 规划方案核对](条文补录1401.lean#L117) · [第 15 条 · 分句条件义务](条文补录601.lean#L248) · [第 16 条 · 期限余量](数值规则.lean#L211) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L130) · [第 20 条 · 并列行为核对](条文补录2301.lean#L152) · [第 21 条 · 条件义务](条文补录401.lean#L366) · [第 22 条 · 阶段义务](条文补录501.lean#L93) · [第 23 条 · 分项义务](条文补录301.lean#L624) · [第 24 条 · 条件义务](条文补录401.lean#L379) · [第 26 条 · 分句条件禁止](条文补录601.lean#L261) · [27](徐州市城乡规划条例.lean#L31) · [第 28 条 · 分句条件义务](条文补录601.lean#L274) · [第 30 条 · 分项义务](条文补录301.lean#L646) · [第 31 条 · 义务](行为规范001.lean#L329) · [第 32 条 · 数量上限](条文补录101.lean#L220) · [第 33 条 · 数量上限](条文补录101.lean#L232) · [第 35 条 · 阶段义务](条文补录501.lean#L106) · [第 36 条 · 工作日数余量](条文补录001.lean#L1224) · [第 37 条 · 工作日数余量](条文补录001.lean#L1239) · [第 40 条 · 条件禁止](条文补录401.lean#L392) · [第 41 条 · 加强工作](条文补录1701.lean#L207) · [第 42 条 · 义务与禁止](条文补录601.lean#L287) · [第 43 条 · 及时办理](条文补录1201.lean#L208) · [第 49 条 · 限期指令核对](条文补录2601.lean#L40) · [第 50 条 · 条件许可行为](条文补录901.lean#L220) · [第 52 条 · 任一情形](条文补录001.lean#L1259) · [第 53 条 · 倍数罚款](条文补录101.lean#L245) |
| [徐州市集中供热条例](原文/徐州市集中供热条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202508/t20250805_1191906.shtml) | 44 | [24](徐州市集中供热条例.lean#L16) |
| [徐州市城市地下空间开发利用管理条例](原文/徐州市城市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8) | 52 | [第 5 条 · 分项义务](条文补录301.lean#L670) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范001.lean#L336) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 会同办理](条文补录1201.lean#L221) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L116) · [第 12 条 · 明确事项核对](条文补录3001.lean#L12) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 义务](行为规范001.lean#L340) · [第 17 条 · 并列行为核对](条文补录2301.lean#L166) · [第 18 条 · 规划方案核对](条文补录1401.lean#L130) · [第 20 条 · 法律法规转致](条文补录1001.lean#L221) · [第 23 条 · 条件义务](条文补录401.lean#L405) · [第 26 条 · 条件义务](条文补录401.lean#L418) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 28 条 · 条件义务](条文补录401.lean#L431) · [第 29 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 30 条 · 条件禁止](条文补录401.lean#L444) · [第 31 条 · 标准规范核对](条文补录1401.lean#L143) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 33 条 · 义务](行为规范001.lean#L344) · [第 34 条 · 规定要求核对](条文补录1401.lean#L156) · [第 35 条 · 及时办理](条文补录1201.lean#L234) · [第 36 条 · 条件义务](条文补录401.lean#L457) · [第 38 条 · 及时办理](条文补录1201.lean#L247) · [第 39 条 · 义务](行为规范001.lean#L348) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 44 条 · 分项禁止](条文补录301.lean#L690) · [第 45 条 · 清单义务适用](条文补录2001.lean#L111) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 48 条 · 法律法规转致](条文补录1001.lean#L234) · [第 49 条 · 罚款区间](数值规则.lean#L226) · [第 50 条 · 限期指令核对](条文补录2601.lean#L54) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 52 条 · 施行日](条文补录001.lean#L1276) |
| [徐州市城市市容和环境卫生管理条例](原文/徐州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37) | 44 | [第 7 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 17 条 · 及时办理](条文补录1201.lean#L260) · [第 19 条 · 条件义务](条文补录401.lean#L470) · [第 20 条 · 义务](行为规范001.lean#L355) · [第 23 条 · 义务与禁止](条文补录601.lean#L326) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 29 条 · 义务](行为规范001.lean#L359) · [第 30 条 · 义务](行为规范001.lean#L363) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 33 条 · 条件义务](条文补录401.lean#L483) · [第 34 条 · 罚款区间](数值规则.lean#L244) · [第 35 条 · 罚款区间](条文补录001.lean#L1289) · [第 36 条 · 任一情形](条文补录001.lean#L1302) · [第 37 条 · 任一情形](条文补录001.lean#L1323) · [第 38 条 · 任一情形](条文补录001.lean#L1342) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L273) |
| [徐州市城市建筑外立面管理条例](原文/徐州市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344) | 23 | [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 日数余量](条文补录001.lean#L1360) · [第 7 条 · 标准规范核对](条文补录1401.lean#L169) · [第 9 条 · 数量下限](条文补录101.lean#L259) · [第 11 条 · 清单义务适用](条文补录2001.lean#L125) · [第 12 条 · 条件义务](条文补录401.lean#L496) · [第 14 条 · 条件义务](条文补录401.lean#L509) · [第 15 条 · 标准规范核对](条文补录1401.lean#L182) · [第 17 条 · 分句条件义务](条文补录601.lean#L339) · [第 18 条 · 标准规范核对](条文补录1401.lean#L195) · [第 20 条 · 罚款区间](数值规则.lean#L257) |
| [徐州市城市绿化条例](原文/徐州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92) | 50 | [第 3 条 · 直接负责事项](条文补录801.lean#L221) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 6 条 · 义务](行为规范001.lean#L370) · [第 7 条 · 比例下限](条文补录101.lean#L272) · [第 10 条 · 条件义务](条文补录401.lean#L522) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L1374) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 17 条 · 禁止](行为规范001.lean#L374) · [第 18 条 · 日数余量](条文补录001.lean#L1388) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 21 条 · 列举情形之一](条文补录301.lean#L712) · [第 22 条 · 日数余量](条文补录001.lean#L1406) · [第 23 条 · 条件义务](条文补录401.lean#L535) · [第 24 条 · 条件义务](条文补录401.lean#L548) · [第 26 条 · 条件义务](条文补录401.lean#L561) · [第 27 条 · 日数余量](条文补录001.lean#L1425) · [第 28 条 · 数量下限](条文补录101.lean#L289) · [第 29 条 · 禁止行为](条文补录001.lean#L1438) · [第 30 条 · 义务](行为规范001.lean#L378) · [第 32 条 · 并列行为核对](条文补录2301.lean#L180) · [第 34 条 · 加强工作](条文补录1701.lean#L220) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 36 条 · 义务](行为规范001.lean#L382) · [第 37 条 · 义务](行为规范001.lean#L386) · [第 38 条 · 义务](行为规范001.lean#L390) · [第 39 条 · 期限余量](数值规则.lean#L272) · [第 40 条 · 会同办理](条文补录1201.lean#L273) · [第 41 条 · 罚款区间](条文补录001.lean#L1461) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 44 条 · 法律法规转致](条文补录1001.lean#L299) |
| [徐州市城市重点绿地保护条例](原文/徐州市城市重点绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1) | 19 | [第 3 条 · 职责分工事项](条文补录801.lean#L236) · [第 4 条 · 条件义务](条文补录401.lean#L574) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 7 条 · 日数余量](条文补录001.lean#L1484) · [第 11 条 · 并列行为核对](条文补录2301.lean#L194) · [第 13 条 · 禁止行为](条文补录001.lean#L1499) · [第 14 条 · 分句条件义务](条文补录601.lean#L352) · [第 15 条 · 罚款区间](数值规则.lean#L285) · [第 18 条 · 任一情形](条文补录001.lean#L1518) |
| [徐州市基础教育促进条例](原文/徐州市基础教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L732) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 支持职责核对](条文补录2801.lean#L117) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 10 条 · 标准规范核对](条文补录1401.lean#L221) · [第 12 条 · 加强工作](条文补录1701.lean#L233) · [第 14 条 · 分项义务](条文补录301.lean#L749) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 开展活动](条文补录1701.lean#L246) · [第 20 条 · 禁止行为](条文补录001.lean#L1536) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 23 条 · 分句条件义务](条文补录601.lean#L365) · [第 25 条 · 数量下限](条文补录101.lean#L300) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 32 条 · 并列三项任务](条文补录1101.lean#L117) · [第 33 条 · 并列三项任务](条文补录1101.lean#L130) · [第 34 条 · 义务与禁止](条文补录601.lean#L378) · [第 35 条 · 义务](行为规范001.lean#L397) · [第 37 条 · 义务与禁止](条文补录601.lean#L391) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L207) · [第 41 条 · 并列两项任务](条文补录1101.lean#L143) · [第 42 条 · 并列行为核对](条文补录2301.lean#L222) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L220) |
| [徐州市堤坝管理条例](原文/徐州市堤坝管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a) | 22 | [第 3 条 · 地域和事项](条文补录301.lean#L769) · [第 5 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 6 条 · 可选办理方式](条文补录3101.lean#L26) · [第 7 条 · 及时办理](条文补录1201.lean#L286) · [第 8 条 · 义务](行为规范001.lean#L404) · [第 9 条 · 条件权利行使](条文补录901.lean#L233) · [第 12 条 · 分句条件义务](条文补录601.lean#L404) · [第 13 条 · 普遍禁止](条文补录701.lean#L14) · [第 14 条 · 并列行为核对](条文补录2301.lean#L236) · [第 15 条 · 禁止行为](条文补录001.lean#L1556) · [第 17 条 · 法律法规转致](条文补录1001.lean#L312) · [第 19 条 · 罚款区间](数值规则.lean#L299) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L338) |
| [徐州市学前教育管理条例](原文/徐州市学前教育管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L785) · [第 5 条 · 义务](行为规范001.lean#L411) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 8 条 · 条件义务](条文补录401.lean#L587) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 10 条 · 全部条件](条文补录001.lean#L1575) · [第 11 条 · 分项义务](条文补录301.lean#L804) · [第 12 条 · 期限余量](数值规则.lean#L313) · [第 13 条 · 提前量](条文补录101.lean#L318) · [第 14 条 · 义务与禁止](条文补录601.lean#L417) · [第 15 条 · 义务](行为规范001.lean#L415) · [第 16 条 · 义务](行为规范001.lean#L419) · [第 18 条 · 并列义务](条文补录401.lean#L600) · [第 22 条 · 并列行为核对](条文补录2301.lean#L250) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 24 条 · 限期指令核对](条文补录2601.lean#L68) · [第 25 条 · 限期指令核对](条文补录2601.lean#L82) · [第 26 条 · 罚款区间](条文补录001.lean#L1592) · [第 28 条 · 罚款区间](条文补录001.lean#L1611) |
| [徐州市安全生产条例](原文/徐州市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f) | 50 | [第 4 条 · 标准规范核对](条文补录1401.lean#L234) · [第 5 条 · 加强工作](条文补录1701.lean#L259) · [第 6 条 · 职责分工事项](条文补录801.lean#L266) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 并列两项任务](条文补录1101.lean#L156) · [第 10 条 · 义务](行为规范001.lean#L426) · [第 11 条 · 义务](行为规范001.lean#L430) · [第 14 条 · 条件义务](条文补录401.lean#L613) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 16 条 · 分项义务](条文补录301.lean#L826) · [第 17 条 · 义务](行为规范001.lean#L434) · [第 19 条 · 义务](行为规范001.lean#L438) · [第 20 条 · 义务](行为规范001.lean#L442) · [第 22 条 · 禁止](行为规范001.lean#L446) · [第 23 条 · 并列义务](条文补录401.lean#L626) · [第 24 条 · 义务](行为规范001.lean#L450) · [第 26 条 · 并列两项任务](条文补录1101.lean#L169) · [第 28 条 · 条件义务](条文补录401.lean#L639) · [第 29 条 · 分项义务](条文补录301.lean#L846) · [第 30 条 · 数量上限](条文补录101.lean#L330) · [第 32 条 · 并列时效核对](条文补录2301.lean#L264) · [第 33 条 · 数量下限](条文补录101.lean#L344) · [第 35 条 · 分项义务](条文补录301.lean#L867) · [第 36 条 · 分项义务](条文补录301.lean#L890) · [第 37 条 · 并列三项任务](条文补录1101.lean#L182) · [第 38 条 · 职责分工事项](条文补录801.lean#L281) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 41 条 · 阶段义务](条文补录501.lean#L119) · [第 42 条 · 条件许可行为](条文补录901.lean#L246) · [第 45 条 · 罚款区间](条文补录001.lean#L1624) · [第 46 条 · 罚款区间](数值规则.lean#L328) · [第 47 条 · 罚款区间](条文补录001.lean#L1637) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L351) |
| [徐州市山林资源保护条例](原文/徐州市山林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c) | 27 | [第 5 条 · 义务](行为规范001.lean#L457) · [第 6 条 · 并列义务](条文补录401.lean#L652) · [第 7 条 · 义务](行为规范001.lean#L461) · [第 8 条 · 义务](行为规范001.lean#L465) · [第 9 条 · 组织职责核对](条文补录2801.lean#L143) · [第 10 条 · 条件义务](条文补录401.lean#L665) · [第 11 条 · 义务](行为规范001.lean#L469) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 14 条 · 日数余量](条文补录001.lean#L1650) · [第 15 条 · 分句条件义务](条文补录601.lean#L430) · [第 16 条 · 禁止行为](条文补录001.lean#L1665) · [第 17 条 · 义务](行为规范001.lean#L473) · [第 20 条 · 组织活动](条文补录1701.lean#L272) · [第 21 条 · 罚款区间](数值规则.lean#L341) |
| [徐州市工会劳动法律监督条例](原文/徐州市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a) | 25 | [第 3 条 · 地域和事项](条文补录301.lean#L910) · [第 7 条 · 条件许可行为](条文补录901.lean#L259) · [第 8 条 · 全部条件](条文补录001.lean#L1687) · [第 10 条 · 条件许可行为](条文补录901.lean#L272) · [第 12 条 · 条件许可行为](条文补录901.lean#L285) · [第 13 条 · 条件权利行使](条文补录901.lean#L298) · [第 14 条 · 数量下限](条文补录101.lean#L355) · [第 15 条 · 期限余量](数值规则.lean#L360) · [第 19 条 · 分句条件禁止](条文补录601.lean#L443) · [第 23 条 · 分句条件义务](条文补录601.lean#L456) |
| [徐州市市区农贸市场管理条例](原文/徐州市市区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9) | 33 | [第 4 条 · 义务](行为规范001.lean#L480) · [第 5 条 · 并列三项任务](条文补录1101.lean#L195) · [第 7 条 · 制定文件](条文补录1601.lean#L259) · [第 9 条 · 义务](行为规范001.lean#L484) · [第 10 条 · 义务](行为规范001.lean#L488) · [第 11 条 · 条件义务](条文补录401.lean#L678) · [第 14 条 · 并列行为核对](条文补录2301.lean#L278) · [第 15 条 · 全部条件](条文补录001.lean#L1703) · [第 18 条 · 禁止](行为规范001.lean#L492) · [第 19 条 · 义务](行为规范001.lean#L496) · [第 20 条 · 数量下限](条文补录101.lean#L370) · [第 21 条 · 分项义务](条文补录301.lean#L926) · [第 22 条 · 义务](行为规范001.lean#L500) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 分项义务](条文补录301.lean#L952) · [第 25 条 · 分句条件义务](条文补录601.lean#L469) · [第 26 条 · 主体权利行使](条文补录901.lean#L311) · [第 27 条 · 法律法规转致](条文补录1001.lean#L364) · [第 28 条 · 罚款区间](条文补录001.lean#L1719) · [第 29 条 · 罚款区间](条文补录001.lean#L1736) · [第 30 条 · 罚款区间](条文补录001.lean#L1750) · [第 31 条 · 罚款区间](数值规则.lean#L375) · [第 32 条 · 任一情形](条文补录001.lean#L1765) |
| [徐州市市容和环境卫生管理条例](原文/徐州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59) | 52 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 职责分工事项](条文补录801.lean#L296) · [第 7 条 · 加强工作](条文补录1701.lean#L285) · [第 8 条 · 义务](行为规范001.lean#L507) · [第 9 条 · 义务与禁止](条文补录601.lean#L482) · [第 11 条 · 罚款区间](条文补录001.lean#L1784) · [第 12 条 · 义务](行为规范001.lean#L511) · [第 13 条 · 指导职责核对](条文补录2801.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L515) · [第 16 条 · 条件义务](条文补录401.lean#L691) · [第 17 条 · 罚款区间](条文补录001.lean#L1804) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 19 条 · 罚款区间](条文补录001.lean#L1819) · [第 20 条 · 罚款区间](数值规则.lean#L388) · [第 21 条 · 禁止行为](条文补录001.lean#L1838) · [第 22 条 · 罚款区间](条文补录001.lean#L1855) · [第 23 条 · 罚款区间](条文补录001.lean#L1872) · [第 24 条 · 罚款区间](条文补录001.lean#L1887) · [第 25 条 · 罚款区间](条文补录001.lean#L1901) · [第 26 条 · 罚款区间](条文补录001.lean#L1915) · [第 27 条 · 罚款区间](条文补录001.lean#L1929) · [第 28 条 · 标准规范核对](条文补录1401.lean#L247) · [第 29 条 · 列举情形之一](条文补录301.lean#L969) · [第 30 条 · 罚款区间](条文补录001.lean#L1944) · [第 31 条 · 罚款区间](条文补录001.lean#L1958) · [第 32 条 · 罚款区间](条文补录001.lean#L1973) · [第 33 条 · 罚款区间](条文补录001.lean#L1991) · [第 34 条 · 罚款区间](条文补录001.lean#L2007) · [第 36 条 · 两项禁止](条文补录601.lean#L495) · [第 38 条 · 罚款区间](条文补录001.lean#L2022) · [第 39 条 · 罚款区间](条文补录001.lean#L2038) · [第 40 条 · 罚款区间](条文补录001.lean#L2052) · [第 41 条 · 罚款区间](条文补录001.lean#L2067) · [第 42 条 · 罚款区间](条文补录001.lean#L2089) · [第 43 条 · 罚款区间](条文补录001.lean#L2104) · [第 45 条 · 义务与禁止](条文补录601.lean#L508) · [第 49 条 · 义务](行为规范001.lean#L519) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 51 条 · 法律法规转致](条文补录1001.lean#L390) |
| [徐州市建筑垃圾管理条例](原文/徐州市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L995) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 6 条 · 明确事项核对](条文补录3001.lean#L38) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 8 条 · 并列依据核对](条文补录2301.lean#L292) · [第 9 条 · 分项义务](条文补录301.lean#L1013) · [第 11 条 · 禁止](行为规范001.lean#L526) · [第 12 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 14 条 · 义务](行为规范001.lean#L530) · [第 15 条 · 义务](行为规范001.lean#L534) · [第 16 条 · 并列行为核对](条文补录2301.lean#L306) · [第 18 条 · 分项义务](条文补录301.lean#L1035) · [第 19 条 · 义务](行为规范001.lean#L538) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [第 22 条 · 分项义务](条文补录301.lean#L1056) · [第 23 条 · 义务](行为规范001.lean#L542) · [第 24 条 · 义务](行为规范001.lean#L546) · [第 26 条 · 法律法规转致](条文补录1001.lean#L403) · [第 27 条 · 罚款区间](数值规则.lean#L405) · [第 28 条 · 罚款区间](条文补录001.lean#L2124) |
| [徐州市建筑装饰装修条例](原文/徐州市建筑装饰装修条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce) | 36 | [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 5 条 · 义务](行为规范001.lean#L553) · [第 7 条 · 加强工作](条文补录1701.lean#L311) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 10 条 · 条件义务](条文补录401.lean#L704) · [第 11 条 · 禁止行为](条文补录001.lean#L2137) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 19 条 · 期限余量](数值规则.lean#L418) · [第 21 条 · 日数余量](条文补录001.lean#L2154) · [第 23 条 · 日数余量](条文补录001.lean#L2175) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 26 条 · 禁止行为](条文补录001.lean#L2188) · [第 27 条 · 规定要求核对](条文补录1401.lean#L260) · [第 28 条 · 阶段义务](条文补录501.lean#L132) · [第 29 条 · 义务与禁止](条文补录601.lean#L534) · [第 30 条 · 罚款区间](条文补录001.lean#L2205) · [第 31 条 · 罚款区间](条文补录001.lean#L2218) · [第 32 条 · 罚款区间](条文补录001.lean#L2231) · [第 33 条 · 罚款区间](条文补录001.lean#L2244) · [第 34 条 · 法律法规转致](条文补录1001.lean#L416) |
| [徐州市快递条例](原文/徐州市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541) | 51 | [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L560) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L564) · [第 9 条 · 义务](行为规范001.lean#L568) · [第 10 条 · 义务](行为规范001.lean#L572) · [第 11 条 · 鼓励事项](条文补录1501.lean#L110) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 19 条 · 加强工作](条文补录1701.lean#L324) · [第 20 条 · 并列五项任务](条文补录1101.lean#L208) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 分句条件禁止](条文补录601.lean#L547) · [第 25 条 · 日数余量](条文补录001.lean#L2257) · [第 26 条 · 制定文件](条文补录1601.lean#L324) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 28 条 · 分项禁止](条文补录301.lean#L1075) · [第 29 条 · 阶段义务](条文补录501.lean#L145) · [第 30 条 · 制定文件](条文补录1601.lean#L337) · [第 31 条 · 期限余量](数值规则.lean#L431) · [第 32 条 · 义务](行为规范001.lean#L576) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 42 条 · 鼓励事项](条文补录1501.lean#L138) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 47 条 · 法律法规转致](条文补录1001.lean#L429) · [第 48 条 · 罚款区间](条文补录001.lean#L2271) · [第 49 条 · 罚款区间](条文补录001.lean#L2284) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 51 条 · 施行日](条文补录001.lean#L2297) |
| [徐州市房屋使用安全管理条例](原文/徐州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34) | 52 | [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 分项义务](条文补录301.lean#L1097) · [第 6 条 · 分项义务](条文补录301.lean#L1121) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 10 条 · 义务](行为规范001.lean#L583) · [第 12 条 · 配合职责核对](条文补录2801.lean#L195) · [第 13 条 · 义务](行为规范001.lean#L587) · [第 15 条 · 禁止行为](条文补录001.lean#L2310) · [第 17 条 · 分项义务](条文补录301.lean#L1143) · [第 18 条 · 义务](行为规范001.lean#L591) · [第 21 条 · 条件义务](条文补录401.lean#L717) · [第 22 条 · 分句条件义务](条文补录601.lean#L560) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 数量下限](条文补录101.lean#L394) · [第 26 条 · 登记备案要求](条文补录2401.lean#L50) · [第 27 条 · 列举情形之一](条文补录301.lean#L1163) · [第 29 条 · 条件义务](条文补录401.lean#L730) · [第 30 条 · 日数余量](条文补录001.lean#L2331) · [第 34 条 · 及时办理](条文补录1201.lean#L338) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 36 条 · 立即办理](条文补录1201.lean#L351) · [第 37 条 · 数量上限](条文补录101.lean#L406) · [第 38 条 · 直接负责事项](条文补录801.lean#L356) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 43 条 · 罚款区间](条文补录001.lean#L2346) · [第 44 条 · 罚款区间](条文补录001.lean#L2360) · [第 45 条 · 罚款区间](条文补录001.lean#L2373) · [第 46 条 · 罚款区间](数值规则.lean#L445) · [第 47 条 · 罚款区间](条文补录001.lean#L2386) · [第 48 条 · 罚款区间](条文补录001.lean#L2399) |
| [徐州市扬尘污染防治条例](原文/徐州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L1186) · [第 5 条 · 分项义务](条文补录301.lean#L1202) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 7 条 · 主体许可行为](条文补录901.lean#L324) · [第 9 条 · 义务](行为规范001.lean#L598) · [第 10 条 · 义务](行为规范001.lean#L602) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 13 条 · 分项义务](条文补录301.lean#L1221) · [第 14 条 · 分项义务](条文补录301.lean#L1242) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 17 条 · 清单义务适用](条文补录2001.lean#L139) · [第 23 条 · 清单义务适用](条文补录2001.lean#L153) · [第 26 条 · 职责分工事项](条文补录801.lean#L371) · [第 27 条 · 明确事项核对](条文补录3001.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L606) · [第 30 条 · 职责分工事项](条文补录801.lean#L386) · [第 31 条 · 义务](行为规范001.lean#L610) · [第 32 条 · 及时办理](条文补录1201.lean#L377) · [第 33 条 · 并列行为核对](条文补录2301.lean#L320) · [第 34 条 · 义务](行为规范001.lean#L614) · [第 35 条 · 义务](行为规范001.lean#L618) · [第 36 条 · 公示公开要求](条文补录2401.lean#L63) · [第 39 条 · 并列义务](条文补录401.lean#L743) · [第 41 条 · 法律法规转致](条文补录1001.lean#L455) · [第 42 条 · 罚款区间](条文补录001.lean#L2412) · [第 43 条 · 罚款区间](条文补录001.lean#L2425) · [第 44 条 · 罚款区间](条文补录001.lean#L2440) · [第 45 条 · 罚款区间](条文补录001.lean#L2455) · [第 46 条 · 罚款区间](条文补录001.lean#L2468) · [第 47 条 · 罚款区间](条文补录001.lean#L2481) · [第 48 条 · 罚款区间](数值规则.lean#L458) · [第 49 条 · 罚款区间](条文补录001.lean#L2494) · [第 50 条 · 罚款区间](条文补录001.lean#L2507) |
| [徐州市排水与污水处理条例](原文/徐州市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b) | 45 | [第 3 条 · 职责分工事项](条文补录801.lean#L401) · [第 4 条 · 并列原则核对](条文补录1401.lean#L286) · [第 5 条 · 分句条件义务](条文补录601.lean#L586) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 8 条 · 提前量](条文补录101.lean#L424) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 10 条 · 条件义务](条文补录401.lean#L756) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L338) · [第 13 条 · 规定要求核对](条文补录1401.lean#L299) · [第 14 条 · 并列义务](条文补录401.lean#L769) · [第 16 条 · 期限余量](数值规则.lean#L471) · [第 17 条 · 制定文件](条文补录1601.lean#L402) · [第 18 条 · 加强工作](条文补录1701.lean#L337) · [第 19 条 · 标准规范核对](条文补录1401.lean#L312) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 21 条 · 并列行为核对](条文补录2301.lean#L334) · [第 22 条 · 义务](行为规范001.lean#L625) · [第 23 条 · 阶段义务](条文补录501.lean#L171) · [第 24 条 · 义务](行为规范001.lean#L629) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 27 条 · 义务](行为规范001.lean#L633) · [第 28 条 · 办理管理主体](条文补录2201.lean#L168) · [第 29 条 · 分项义务](条文补录301.lean#L1262) · [第 32 条 · 禁止行为](条文补录001.lean#L2520) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 34 条 · 禁止](行为规范001.lean#L637) · [第 35 条 · 义务与禁止](条文补录601.lean#L599) · [第 36 条 · 罚款区间](条文补录001.lean#L2540) · [第 37 条 · 罚款区间](条文补录001.lean#L2553) · [第 38 条 · 罚款区间](条文补录001.lean#L2566) · [第 39 条 · 罚款区间](条文补录001.lean#L2579) · [第 40 条 · 罚款区间](条文补录001.lean#L2594) · [第 41 条 · 罚款区间](条文补录001.lean#L2607) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 43 条 · 法律法规转致](条文补录1001.lean#L481) |
| [徐州市数据条例](原文/徐州市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L1281) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 加强工作](条文补录1701.lean#L350) · [第 5 条 · 职责分工事项](条文补录801.lean#L416) · [第 8 条 · 直接负责事项](条文补录801.lean#L431) · [第 10 条 · 并列四项任务](条文补录1101.lean#L221) · [第 11 条 · 直接负责事项](条文补录801.lean#L446) · [第 12 条 · 义务与禁止](条文补录601.lean#L612) · [第 13 条 · 义务](行为规范001.lean#L644) · [第 16 条 · 未满周岁](条文补录101.lean#L438) · [第 17 条 · 鼓励事项](条文补录1501.lean#L152) · [第 18 条 · 义务](行为规范001.lean#L648) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 20 条 · 义务](行为规范001.lean#L652) · [第 21 条 · 可选办理方式](条文补录3101.lean#L40) · [第 22 条 · 义务](行为规范001.lean#L656) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 24 条 · 鼓励事项](条文补录1501.lean#L180) · [第 25 条 · 并列原则核对](条文补录1401.lean#L338) · [第 27 条 · 条件义务](条文补录401.lean#L782) · [第 28 条 · 鼓励事项](条文补录1501.lean#L194) · [第 29 条 · 加强工作](条文补录1701.lean#L363) · [第 31 条 · 并列两项任务](条文补录1101.lean#L234) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 37 条 · 支持事项](条文补录1501.lean#L208) · [第 38 条 · 并列四项任务](条文补录1101.lean#L247) · [第 39 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 47 条 · 义务](行为规范001.lean#L660) · [第 48 条 · 鼓励事项](条文补录1501.lean#L222) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 51 条 · 法律法规转致](条文补录1001.lean#L507) · [第 53 条 · 施行日](条文补录001.lean#L2620) |
| [徐州市文明行为促进条例](原文/徐州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L1297) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L428) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 7 条 · 村居委员会职责](条文补录701.lean#L53) · [第 8 条 · 办理程度核对](条文补录2501.lean#L221) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 23 条 · 并列义务](条文补录401.lean#L795) · [第 25 条 · 并列两项任务](条文补录1101.lean#L260) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 32 条 · 加强工作](条文补录1701.lean#L376) · [第 33 条 · 义务](行为规范001.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L16) · [第 35 条 · 义务](行为规范001.lean#L20) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 39 条 · 义务](行为规范001.lean#L24) · [第 40 条 · 法律法规转致](条文补录1001.lean#L520) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L546) |
| [徐州市旅游条例](原文/徐州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L1314) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 11 条 · 并列三项任务](条文补录1101.lean#L273) · [第 12 条 · 鼓励事项](条文补录1501.lean#L292) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 15 条 · 鼓励事项](条文补录1501.lean#L306) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 18 条 · 阶段义务](条文补录501.lean#L184) · [第 19 条 · 会同办理](条文补录1201.lean#L403) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 22 条 · 并列行为核对](条文补录2301.lean#L348) · [第 23 条 · 义务](行为规范001.lean#L667) · [第 24 条 · 支持职责核对](条文补录2801.lean#L247) · [第 26 条 · 条件义务](条文补录401.lean#L808) · [第 27 条 · 条件禁止](条文补录401.lean#L821) · [第 28 条 · 期限余量](数值规则.lean#L484) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 30 条 · 数量下限](条文补录101.lean#L451) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L416) · [第 35 条 · 鼓励事项](条文补录1501.lean#L320) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 37 条 · 并列两项任务](条文补录1101.lean#L286) · [第 38 条 · 义务](行为规范001.lean#L671) · [第 39 条 · 义务](行为规范001.lean#L675) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 41 条 · 分句条件义务](条文补录601.lean#L625) · [第 44 条 · 义务](行为规范001.lean#L679) · [第 45 条 · 如实提供](条文补录1201.lean#L429) · [第 46 条 · 义务](行为规范001.lean#L683) · [第 48 条 · 义务](行为规范001.lean#L687) · [第 49 条 · 义务](行为规范001.lean#L691) · [第 50 条 · 工作日数余量](条文补录001.lean#L2633) · [第 51 条 · 罚款区间](条文补录001.lean#L2648) · [第 52 条 · 罚款区间](条文补录001.lean#L2661) · [第 53 条 · 罚款区间](条文补录001.lean#L2676) · [第 54 条 · 罚款区间](条文补录001.lean#L2692) · [第 55 条 · 罚款区间](条文补录002.lean#L14) · [第 56 条 · 罚款区间](条文补录002.lean#L27) · [第 57 条 · 任一情形](条文补录002.lean#L41) |
| [徐州市无偿献血条例](原文/徐州市无偿献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60) | 34 | [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L698) · [第 10 条 · 办理程度核对](条文补录2501.lean#L247) · [第 11 条 · 条件义务](条文补录401.lean#L834) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 15 条 · 条件义务](条文补录401.lean#L847) · [第 16 条 · 义务](行为规范001.lean#L702) · [第 17 条 · 义务](行为规范001.lean#L706) · [第 18 条 · 义务](行为规范001.lean#L710) · [第 19 条 · 标准规范核对](条文补录1401.lean#L351) · [第 21 条 · 分项义务](条文补录301.lean#L1330) · [第 24 条 · 义务](行为规范001.lean#L714) · [第 26 条 · 普遍禁止](条文补录701.lean#L66) · [第 29 条 · 罚款区间](条文补录002.lean#L60) · [第 30 条 · 责令事项核对](条文补录2601.lean#L96) · [第 32 条 · 罚款区间](数值规则.lean#L498) |
| [徐州市景区土地和建筑物管理条例](原文/徐州市景区土地和建筑物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564) | 18 | [第 2 条 · 地域和事项](条文补录301.lean#L1350) · [第 3 条 · 职责分工事项](条文补录801.lean#L491) · [第 4 条 · 并列义务](条文补录401.lean#L860) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 6 条 · 明确事项核对](条文补录3001.lean#L64) · [第 7 条 · 分句条件义务](条文补录601.lean#L638) · [第 10 条 · 数量上限](条文补录101.lean#L462) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 14 条 · 条件义务](条文补录401.lean#L873) · [第 16 条 · 罚款区间](数值规则.lean#L511) · [第 17 条 · 任一情形](条文补录002.lean#L73) |
| [徐州市村集体经济组织财务管理条例](原文/徐州市村集体经济组织财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01) | 35 | [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 8 条 · 阶段义务](条文补录501.lean#L197) · [第 9 条 · 过半数](条文补录101.lean#L474) · [第 10 条 · 义务](行为规范001.lean#L721) · [第 11 条 · 并列行为核对](条文补录2301.lean#L362) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 14 条 · 义务](行为规范001.lean#L725) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 19 条 · 普遍禁止](条文补录701.lean#L79) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 23 条 · 义务](行为规范001.lean#L729) · [第 25 条 · 条件义务](条文补录401.lean#L886) · [第 27 条 · 期限余量](数值规则.lean#L524) · [第 28 条 · 阶段义务](条文补录501.lean#L210) · [第 30 条 · 罚款区间](条文补录002.lean#L91) · [第 31 条 · 罚款区间](条文补录002.lean#L113) · [第 32 条 · 分句条件义务](条文补录601.lean#L651) |
| [徐州市档案条例](原文/徐州市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L1369) · [第 3 条 · 各级职责](条文补录701.lean#L92) · [第 4 条 · 并列行为核对](条文补录2301.lean#L376) · [第 6 条 · 分项义务](条文补录301.lean#L1386) · [第 7 条 · 义务](行为规范001.lean#L736) · [第 11 条 · 日数余量](条文补录002.lean#L126) · [第 12 条 · 登记备案要求](条文补录2401.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L740) · [第 18 条 · 义务](行为规范001.lean#L744) · [第 19 条 · 条件权利行使](条文补录901.lean#L337) · [第 20 条 · 法律法规转致](条文补录1001.lean#L559) · [第 22 条 · 罚款区间](数值规则.lean#L538) |
| [徐州市残疾人保障条例](原文/徐州市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3) | 30 | [第 2 条 · 加强工作](条文补录1701.lean#L389) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 主体权利行使](条文补录901.lean#L350) · [第 7 条 · 并列义务](条文补录401.lean#L899) · [第 8 条 · 条件许可行为](条文补录901.lean#L363) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 10 条 · 并列三项任务](条文补录1101.lean#L299) · [第 11 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 14 条 · 条件义务](条文补录401.lean#L912) · [第 15 条 · 逐年办理](条文补录1201.lean#L455) · [第 17 条 · 鼓励事项](条文补录1501.lean#L334) · [第 21 条 · 分句条件义务](条文补录601.lean#L664) · [第 23 条 · 统筹职责核对](条文补录2801.lean#L260) · [第 24 条 · 普遍禁止](条文补录701.lean#L105) · [第 25 条 · 数量下限](条文补录101.lean#L487) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L506) |
| [徐州市水路交通运输条例](原文/徐州市水路交通运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L1407) · [第 3 条 · 并列原则核对](条文补录1401.lean#L364) · [第 4 条 · 加强工作](条文补录1701.lean#L402) · [第 5 条 · 职责分工事项](条文补录801.lean#L536) · [第 6 条 · 义务](行为规范001.lean#L751) · [第 7 条 · 义务](行为规范001.lean#L755) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 10 条 · 义务](行为规范001.lean#L759) · [第 11 条 · 义务](行为规范001.lean#L763) · [第 12 条 · 分句条件义务](条文补录601.lean#L677) · [第 13 条 · 义务](行为规范001.lean#L767) · [第 15 条 · 明确事项核对](条文补录3001.lean#L77) · [第 16 条 · 分项义务](条文补录301.lean#L1424) · [第 17 条 · 分句条件义务](条文补录601.lean#L690) · [第 18 条 · 义务](行为规范001.lean#L771) · [第 19 条 · 分项禁止](条文补录301.lean#L1443) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 21 条 · 义务](行为规范001.lean#L775) · [第 23 条 · 义务](行为规范001.lean#L779) · [第 24 条 · 义务](行为规范001.lean#L783) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 26 条 · 条件义务](条文补录401.lean#L925) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 29 条 · 禁止行为](条文补录002.lean#L140) · [第 30 条 · 条件义务](条文补录401.lean#L938) · [第 31 条 · 加强工作](条文补录1701.lean#L415) · [第 32 条 · 义务](行为规范001.lean#L787) · [第 33 条 · 鼓励事项](条文补录1501.lean#L348) · [第 34 条 · 义务](行为规范001.lean#L791) · [第 37 条 · 义务](行为规范001.lean#L795) · [第 39 条 · 并列四项任务](条文补录1101.lean#L312) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 41 条 · 并列三项任务](条文补录1101.lean#L325) · [第 42 条 · 办理程度核对](条文补录2501.lean#L299) · [第 43 条 · 义务](行为规范001.lean#L799) · [第 44 条 · 义务](行为规范001.lean#L803) · [第 46 条 · 清单职权适用](条文补录2001.lean#L167) · [第 47 条 · 义务](行为规范001.lean#L807) · [第 48 条 · 义务](行为规范001.lean#L811) · [第 49 条 · 配合职责核对](条文补录2801.lean#L273) · [第 50 条 · 义务](行为规范001.lean#L815) · [第 51 条 · 罚款区间](数值规则.lean#L554) · [第 52 条 · 罚款区间](条文补录002.lean#L159) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 54 条 · 法律法规转致](条文补录1001.lean#L585) |
| [徐州市河湖管理条例](原文/徐州市河湖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1) | 55 | [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 6 条 · 职责分工事项](条文补录801.lean#L551) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 11 条 · 公示公开要求](条文补录2401.lean#L89) · [第 13 条 · 分项义务](条文补录301.lean#L1460) · [第 14 条 · 分项义务](条文补录301.lean#L1480) · [第 15 条 · 明确事项核对](条文补录3001.lean#L90) · [第 16 条 · 义务](行为规范001.lean#L822) · [第 18 条 · 义务](行为规范001.lean#L826) · [第 19 条 · 义务](行为规范001.lean#L830) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 21 条 · 并列三项任务](条文补录1101.lean#L338) · [第 22 条 · 可选办理方式](条文补录3101.lean#L82) · [第 25 条 · 组织实施主体](条文补录2201.lean#L181) · [第 26 条 · 可选决策程序](条文补录3101.lean#L96) · [第 28 条 · 义务](行为规范001.lean#L834) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L533) · [第 32 条 · 义务](行为规范001.lean#L838) · [第 33 条 · 义务](行为规范001.lean#L842) · [第 34 条 · 义务](行为规范001.lean#L846) · [第 35 条 · 义务](行为规范001.lean#L850) · [第 36 条 · 义务](行为规范001.lean#L854) · [第 38 条 · 并列公开核对](条文补录2301.lean#L390) · [第 39 条 · 加强工作](条文补录1701.lean#L441) · [第 40 条 · 义务](行为规范001.lean#L858) · [第 41 条 · 加强工作](条文补录1701.lean#L454) · [第 43 条 · 分句条件义务](条文补录601.lean#L703) · [第 44 条 · 阶段义务](条文补录501.lean#L223) · [第 47 条 · 禁止行为](条文补录002.lean#L175) · [第 48 条 · 法律法规转致](条文补录1001.lean#L598) · [第 49 条 · 罚款区间](条文补录002.lean#L195) · [第 50 条 · 罚款区间](条文补录002.lean#L209) · [第 51 条 · 罚款区间](数值规则.lean#L569) · [第 52 条 · 罚款区间](条文补录002.lean#L222) · [第 53 条 · 罚款上限](条文补录101.lean#L501) |
| [徐州市河道采砂管理条例](原文/徐州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0) | 24 | [第 3 条 · 加强工作](条文补录1701.lean#L467) · [第 5 条 · 并列行为核对](条文补录2301.lean#L404) · [第 6 条 · 条件义务](条文补录401.lean#L951) · [第 7 条 · 社会公开](条文补录1201.lean#L468) · [第 11 条 · 义务](行为规范001.lean#L865) · [第 12 条 · 全部条件](条文补录002.lean#L235) · [第 13 条 · 登记备案要求](条文补录2401.lean#L102) · [第 15 条 · 并列两项任务](条文补录1101.lean#L351) · [第 16 条 · 及时办理](条文补录1201.lean#L481) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 18 条 · 禁止行为](条文补录002.lean#L251) · [第 19 条 · 罚款区间](数值规则.lean#L582) · [第 20 条 · 任一情形](条文补录002.lean#L268) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L611) |
| [徐州市消防救援条例](原文/徐州市消防救援条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920) | 36 | [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 11 条 · 阶段义务](条文补录501.lean#L236) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 13 条 · 禁止](行为规范001.lean#L872) · [第 14 条 · 义务](行为规范001.lean#L876) · [第 15 条 · 义务](行为规范001.lean#L880) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 19 条 · 并列义务](条文补录401.lean#L964) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 21 条 · 鼓励事项](条文补录1501.lean#L376) · [第 25 条 · 条件许可行为](条文补录901.lean#L376) · [第 27 条 · 立即办理](条文补录1201.lean#L494) · [第 28 条 · 批准或同意等前提](条文补录501.lean#L249) · [第 30 条 · 办理管理主体](条文补录2201.lean#L194) · [第 32 条 · 普遍禁止](条文补录701.lean#L118) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 36 条 · 施行日](条文补录002.lean#L284) |
| [徐州市消防条例](原文/徐州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L1500) · [第 4 条 · 分项义务](条文补录301.lean#L1516) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 6 条 · 并列义务](条文补录401.lean#L977) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 8 条 · 会同办理](条文补录1201.lean#L507) · [第 9 条 · 鼓励事项](条文补录1501.lean#L390) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 11 条 · 分句条件义务](条文补录601.lean#L742) · [第 12 条 · 标准规范核对](条文补录1401.lean#L377) · [第 13 条 · 标准规范核对](条文补录1401.lean#L390) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 17 条 · 分句条件义务](条文补录601.lean#L768) · [第 18 条 · 义务](行为规范001.lean#L887) · [第 19 条 · 义务](行为规范001.lean#L891) · [第 20 条 · 并列行为核对](条文补录2301.lean#L418) · [第 21 条 · 并列五项任务](条文补录1101.lean#L364) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 28 条 · 并列两项任务](条文补录1101.lean#L377) · [第 31 条 · 并列义务](条文补录401.lean#L990) · [第 33 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 37 条 · 义务](行为规范001.lean#L895) · [第 38 条 · 立即办理](条文补录1201.lean#L520) · [第 39 条 · 阶段义务](条文补录501.lean#L262) · [第 41 条 · 提前量](条文补录101.lean#L512) · [第 42 条 · 条件许可行为](条文补录901.lean#L389) · [第 43 条 · 义务](行为规范001.lean#L899) · [第 45 条 · 义务](行为规范001.lean#L903) · [第 46 条 · 义务](行为规范001.lean#L907) · [第 48 条 · 罚款区间](条文补录002.lean#L297) · [第 49 条 · 任一情形](条文补录002.lean#L314) · [第 50 条 · 罚款区间](条文补录002.lean#L330) · [第 51 条 · 罚款区间](数值规则.lean#L601) · [第 53 条 · 罚款区间](条文补录002.lean#L343) · [第 54 条 · 任一情形](条文补录002.lean#L361) · [第 55 条 · 罚款区间](条文补录002.lean#L377) · [第 56 条 · 罚款区间](条文补录002.lean#L390) |
| [徐州市淮海战役红色资源保护条例](原文/徐州市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7) | 57 | [第 8 条 · 直接负责事项](条文补录801.lean#L581) · [第 9 条 · 阶段义务](条文补录501.lean#L275) · [第 12 条 · 鼓励事项](条文补录1501.lean#L404) · [第 14 条 · 两项禁止](条文补录601.lean#L794) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 17 条 · 义务](行为规范001.lean#L914) · [第 18 条 · 并列公开核对](条文补录2301.lean#L432) · [第 19 条 · 并列行为核对](条文补录2301.lean#L446) · [第 20 条 · 鼓励事项](条文补录1501.lean#L418) · [第 21 条 · 会同办理](条文补录1201.lean#L533) · [第 23 条 · 分项义务](条文补录301.lean#L1538) · [第 24 条 · 并列原则核对](条文补录1401.lean#L403) · [第 25 条 · 可选办理方式](条文补录3101.lean#L110) · [第 27 条 · 鼓励事项](条文补录1501.lean#L432) · [第 30 条 · 鼓励事项](条文补录1501.lean#L446) · [第 32 条 · 鼓励事项](条文补录1501.lean#L460) · [第 34 条 · 鼓励事项](条文补录1501.lean#L474) · [第 35 条 · 义务](行为规范001.lean#L918) · [第 36 条 · 义务](行为规范001.lean#L922) · [第 37 条 · 义务](行为规范001.lean#L926) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 45 条 · 普遍禁止](条文补录701.lean#L131) · [第 46 条 · 义务](行为规范001.lean#L930) · [第 47 条 · 禁止行为](条文补录002.lean#L403) · [第 49 条 · 并列四项任务](条文补录1101.lean#L390) · [第 50 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 51 条 · 并列两项任务](条文补录1101.lean#L403) · [第 52 条 · 办理程度核对](条文补录2501.lean#L338) · [第 53 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 54 条 · 法律法规转致](条文补录1001.lean#L637) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 57 条 · 施行日](条文补录002.lean#L422) |
| [徐州市爱国卫生管理条例](原文/徐州市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b) | 34 | [第 2 条 · 义务](行为规范001.lean#L937) · [第 9 条 · 义务](行为规范001.lean#L941) · [第 13 条 · 义务](行为规范001.lean#L945) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L558) · [第 17 条 · 分项义务](条文补录301.lean#L1559) · [第 22 条 · 义务](行为规范001.lean#L949) · [第 23 条 · 周期办理](条文补录1201.lean#L546) · [第 24 条 · 并列两项任务](条文补录1101.lean#L416) · [第 27 条 · 禁止](行为规范001.lean#L953) · [第 29 条 · 罚款区间](数值规则.lean#L614) · [第 30 条 · 任一情形](条文补录002.lean#L435) · [第 33 条 · 司法机关追究分支](条文补录1001.lean#L676) |
| [徐州市生活垃圾管理条例](原文/徐州市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L1578) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [第 6 条 · 职责分工事项](条文补录801.lean#L596) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 8 条 · 义务](行为规范001.lean#L960) · [第 9 条 · 并列两项任务](条文补录1101.lean#L429) · [第 10 条 · 明确事项核对](条文补录3001.lean#L103) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 12 条 · 并列义务](条文补录401.lean#L1003) · [第 13 条 · 条件义务](条文补录401.lean#L1016) · [第 14 条 · 并列三项任务](条文补录1101.lean#L442) · [第 15 条 · 义务](行为规范001.lean#L964) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L559) · [第 18 条 · 义务与禁止](条文补录601.lean#L807) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 21 条 · 普遍义务](条文补录701.lean#L157) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 24 条 · 分项义务](条文补录301.lean#L1595) · [第 25 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 28 条 · 条件义务](条文补录401.lean#L1029) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 33 条 · 提前量](条文补录101.lean#L523) · [第 34 条 · 条件义务](条文补录401.lean#L1042) · [第 35 条 · 办理管理主体](条文补录2201.lean#L207) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 37 条 · 义务](行为规范001.lean#L968) · [第 38 条 · 义务](行为规范001.lean#L972) · [第 41 条 · 及时办理](条文补录1201.lean#L572) · [第 43 条 · 义务](行为规范001.lean#L976) · [第 44 条 · 及时办理](条文补录1201.lean#L585) · [第 45 条 · 法律法规转致](条文补录1001.lean#L689) · [第 46 条 · 罚款区间](数值规则.lean#L634) · [第 47 条 · 罚款区间](条文补录002.lean#L450) · [第 48 条 · 罚款区间](条文补录002.lean#L467) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) |
| [徐州市电梯安全管理条例](原文/徐州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L1618) · [第 3 条 · 加强工作](条文补录1701.lean#L493) · [第 4 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L983) · [第 8 条 · 清单义务适用](条文补录2001.lean#L181) · [第 9 条 · 分项义务](条文补录301.lean#L1634) · [第 10 条 · 数量下限](条文补录101.lean#L534) · [第 11 条 · 条件义务](条文补录401.lean#L1055) · [第 13 条 · 分句条件禁止](条文补录601.lean#L820) · [第 14 条 · 义务](行为规范001.lean#L987) · [第 16 条 · 日数余量](条文补录002.lean#L481) · [第 18 条 · 条件义务](条文补录401.lean#L1068) · [第 19 条 · 任一情形](条文补录002.lean#L495) · [第 20 条 · 日数余量](条文补录002.lean#L512) · [第 21 条 · 清单义务适用](条文补录2001.lean#L195) · [第 22 条 · 义务](行为规范001.lean#L991) · [第 23 条 · 日数余量](条文补录002.lean#L527) · [第 24 条 · 数量下限](条文补录101.lean#L548) · [第 25 条 · 分项禁止](条文补录301.lean#L1652) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 28 条 · 并列行为核对](条文补录2301.lean#L460) · [第 29 条 · 清单义务适用](条文补录2001.lean#L209) · [第 31 条 · 期限余量](数值规则.lean#L647) · [第 32 条 · 工作日数余量](条文补录002.lean#L542) · [第 33 条 · 分句条件义务](条文补录601.lean#L833) · [第 34 条 · 两项禁止](条文补录601.lean#L846) · [第 36 条 · 义务](行为规范001.lean#L995) · [第 37 条 · 义务](行为规范001.lean#L999) · [第 38 条 · 分句条件义务](条文补录601.lean#L859) · [第 39 条 · 立即办理](条文补录1201.lean#L598) · [第 40 条 · 罚款区间](条文补录002.lean#L556) · [第 41 条 · 罚款区间](条文补录002.lean#L570) · [第 42 条 · 限期指令核对](条文补录2601.lean#L110) · [第 43 条 · 罚款区间](条文补录002.lean#L584) · [第 44 条 · 罚款区间](条文补录002.lean#L597) · [第 45 条 · 罚款区间](条文补录002.lean#L610) · [第 46 条 · 罚款区间](条文补录002.lean#L627) · [第 47 条 · 罚款区间](条文补录002.lean#L640) · [第 49 条 · 罚款区间](条文补录002.lean#L654) · [第 50 条 · 罚款区间](条文补录002.lean#L667) · [第 52 条 · 法律法规转致](条文补录1001.lean#L715) |
| [徐州市矛盾纠纷预防化解条例](原文/徐州市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37) | 54 | [第 4 条 · 清单义务适用](条文补录2001.lean#L223) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 7 条 · 义务](行为规范001.lean#L1006) · [第 8 条 · 并列三项任务](条文补录1101.lean#L455) · [第 10 条 · 加强工作](条文补录1701.lean#L506) · [第 12 条 · 条件许可行为](条文补录901.lean#L402) · [第 15 条 · 义务](行为规范001.lean#L1010) · [第 18 条 · 条件义务](条文补录401.lean#L1081) · [第 23 条 · 并列两项任务](条文补录1101.lean#L468) · [第 25 条 · 支持事项](条文补录1501.lean#L488) · [第 28 条 · 义务](行为规范001.lean#L1014) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 31 条 · 条件义务](条文补录401.lean#L1094) · [第 33 条 · 推动职责核对](条文补录2801.lean#L286) · [第 35 条 · 并列四项任务](条文补录1101.lean#L481) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 43 条 · 数量下限](条文补录101.lean#L569) · [第 44 条 · 义务](行为规范001.lean#L1018) · [第 45 条 · 义务](行为规范001.lean#L1022) · [第 46 条 · 鼓励事项](条文补录1501.lean#L502) · [第 51 条 · 义务](行为规范001.lean#L1026) · [第 54 条 · 施行日](条文补录002.lean#L680) |
| [徐州市老年教育条例](原文/徐州市老年教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f) | 21 | [第 2 条 · 地域和事项](条文补录301.lean#L1672) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 10 条 · 分项义务](条文补录301.lean#L1690) · [第 11 条 · 义务](行为规范001.lean#L38) · [第 12 条 · 条件义务](条文补录401.lean#L1107) · [第 14 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 分项义务](条文补录301.lean#L1710) · [第 17 条 · 普遍禁止](条文补录701.lean#L170) · [第 19 条 · 限期指令核对](条文补录2601.lean#L124) |
| [徐州市节约用水条例](原文/徐州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L1733) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 6 条 · 义务](行为规范001.lean#L1033) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 10 条 · 决定审批主体](条文补录2201.lean#L220) · [第 11 条 · 期限余量](数值规则.lean#L660) · [第 13 条 · 工作日数余量](条文补录002.lean#L693) · [第 14 条 · 义务](行为规范001.lean#L1037) · [第 15 条 · 义务](行为规范001.lean#L1041) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 18 条 · 义务](行为规范001.lean#L1045) · [第 19 条 · 如实提供](条文补录1201.lean#L611) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 22 条 · 条件禁止](条文补录401.lean#L1120) · [第 23 条 · 清单义务适用](条文补录2001.lean#L237) · [第 24 条 · 义务](行为规范001.lean#L1049) · [第 26 条 · 并列两项任务](条文补录1101.lean#L494) · [第 27 条 · 义务](行为规范001.lean#L1053) · [第 28 条 · 义务](行为规范001.lean#L1057) · [第 29 条 · 并列两项任务](条文补录1101.lean#L507) · [第 30 条 · 可选办理方式](条文补录3101.lean#L166) · [第 31 条 · 义务](行为规范001.lean#L1061) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 37 条 · 任一情形](条文补录002.lean#L707) · [第 38 条 · 罚款区间](条文补录002.lean#L725) · [第 39 条 · 罚款区间](条文补录002.lean#L740) · [第 40 条 · 罚款区间](条文补录002.lean#L753) · [第 41 条 · 罚款区间](条文补录002.lean#L766) · [第 42 条 · 罚款区间](条文补录002.lean#L779) · [第 43 条 · 罚款区间](条文补录002.lean#L792) · [第 44 条 · 法律法规转致](条文补录1001.lean#L728) |
| [徐州市行政执法监督条例](原文/徐州市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L1749) · [第 4 条 · 并列三项任务](条文补录1101.lean#L520) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 7 条 · 及时办理](条文补录1201.lean#L624) · [第 8 条 · 公示公开要求](条文补录2401.lean#L115) · [第 9 条 · 阶段义务](条文补录501.lean#L288) · [第 10 条 · 义务](行为规范001.lean#L1068) · [第 11 条 · 阶段义务](条文补录501.lean#L301) · [第 12 条 · 义务](行为规范001.lean#L1072) · [第 13 条 · 义务](行为规范001.lean#L1076) · [第 14 条 · 条件许可行为](条文补录901.lean#L415) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 16 条 · 义务与禁止](条文补录601.lean#L872) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 18 条 · 任一情形](条文补录002.lean#L805) · [第 24 条 · 期限余量](数值规则.lean#L676) · [第 26 条 · 任一情形](条文补录002.lean#L823) |
| [徐州市质量促进条例](原文/徐州市质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b) | 28 | [第 3 条 · 并列原则核对](条文补录1401.lean#L429) · [第 6 条 · 职责分工事项](条文补录801.lean#L626) · [第 8 条 · 清单义务适用](条文补录2001.lean#L251) · [第 11 条 · 规定要求核对](条文补录1401.lean#L442) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 14 条 · 义务](行为规范001.lean#L49) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L636) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 19 条 · 并列三项任务](条文补录1101.lean#L533) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 24 条 · 鼓励事项](条文补录1501.lean#L516) · [第 25 条 · 鼓励事项](条文补录1501.lean#L530) |
| [徐州市轨道交通条例](原文/徐州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e) | 57 | [第 4 条 · 义务](行为规范001.lean#L1083) · [第 5 条 · 直接负责事项](条文补录801.lean#L641) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 7 条 · 并列两项任务](条文补录1101.lean#L546) · [第 10 条 · 征求职责核对](条文补录2801.lean#L325) · [第 11 条 · 义务](行为规范001.lean#L1087) · [第 12 条 · 义务](行为规范001.lean#L1091) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 14 条 · 分句条件义务](条文补录601.lean#L885) · [第 15 条 · 分句条件义务](条文补录601.lean#L898) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 19 条 · 阶段义务](条文补录501.lean#L314) · [第 20 条 · 普遍禁止](条文补录701.lean#L183) · [第 22 条 · 工作日数余量](条文补录002.lean#L839) · [第 24 条 · 义务](行为规范001.lean#L1095) · [第 25 条 · 可选办理方式](条文补录3101.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L1099) · [第 27 条 · 分项义务](条文补录301.lean#L1768) · [第 28 条 · 分项义务](条文补录301.lean#L1791) · [第 30 条 · 义务](行为规范001.lean#L1103) · [第 31 条 · 及时办理](条文补录1201.lean#L637) · [第 33 条 · 义务](行为规范001.lean#L1107) · [第 35 条 · 分句条件义务](条文补录601.lean#L911) · [第 37 条 · 禁止行为](条文补录002.lean#L852) · [第 38 条 · 禁止行为](条文补录002.lean#L871) · [第 40 条 · 条件义务](条文补录401.lean#L1133) · [第 41 条 · 义务](行为规范001.lean#L1111) · [第 42 条 · 义务](行为规范001.lean#L1115) · [第 43 条 · 条件义务](条文补录401.lean#L1146) · [第 44 条 · 并列两项任务](条文补录1101.lean#L559) · [第 46 条 · 提前量](条文补录101.lean#L583) · [第 47 条 · 条件义务](条文补录401.lean#L1159) · [第 49 条 · 罚款区间](条文补录002.lean#L896) · [第 50 条 · 罚款区间](条文补录002.lean#L909) · [第 51 条 · 罚款上限](条文补录101.lean#L596) · [第 52 条 · 罚款区间](条文补录002.lean#L933) · [第 53 条 · 罚款区间](数值规则.lean#L689) · [第 54 条 · 罚款区间](条文补录002.lean#L946) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L754) |
| [徐州市青年发展促进条例](原文/徐州市青年发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8) | 42 | [第 4 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 5 条 · 并列两项任务](条文补录1101.lean#L572) · [第 6 条 · 会同职责核对](条文补录2801.lean#L338) · [第 7 条 · 明示途径核对](条文补录2701.lean#L220) · [第 10 条 · 引导职责核对](条文补录2801.lean#L351) · [第 11 条 · 鼓励事项](条文补录1501.lean#L544) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L558) · [第 13 条 · 支持事项](条文补录1501.lean#L572) · [第 14 条 · 并列三项任务](条文补录1101.lean#L585) · [第 15 条 · 加强工作](条文补录1701.lean#L519) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L662) · [第 17 条 · 并列两项任务](条文补录1101.lean#L598) · [第 18 条 · 义务](行为规范001.lean#L1122) · [第 19 条 · 加强工作](条文补录1701.lean#L532) · [第 20 条 · 并列两项任务](条文补录1101.lean#L611) · [第 21 条 · 加强工作](条文补录1701.lean#L545) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 26 条 · 义务](行为规范001.lean#L1126) · [第 27 条 · 鼓励事项](条文补录1501.lean#L586) · [第 28 条 · 并列三项任务](条文补录1101.lean#L624) · [第 29 条 · 鼓励事项](条文补录1501.lean#L600) · [第 30 条 · 并列两项任务](条文补录1101.lean#L637) · [第 31 条 · 并列三项任务](条文补录1101.lean#L650) · [第 32 条 · 并列两项任务](条文补录1101.lean#L663) · [第 33 条 · 并列两项任务](条文补录1101.lean#L676) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 35 条 · 鼓励事项](条文补录1501.lean#L614) · [第 36 条 · 结合情形核对](条文补录2701.lean#L233) · [第 38 条 · 引导职责核对](条文补录2801.lean#L364) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 40 条 · 并列四项任务](条文补录1101.lean#L689) · [42](施行日期.lean#L1) |
| [徐州市骆马湖水环境保护条例](原文/徐州市骆马湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65) | 44 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 8 条 · 义务](行为规范001.lean#L1133) · [第 10 条 · 并列行为核对](条文补录2301.lean#L474) · [第 12 条 · 及时办理](条文补录1201.lean#L650) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 14 条 · 义务](行为规范001.lean#L1137) · [第 16 条 · 组织实施主体](条文补录2201.lean#L233) · [第 17 条 · 分项禁止](条文补录301.lean#L1818) · [第 18 条 · 组织活动](条文补录1701.lean#L558) · [第 19 条 · 义务](行为规范001.lean#L1141) · [第 20 条 · 义务](行为规范001.lean#L1145) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L390) · [第 23 条 · 明示途径核对](条文补录2701.lean#L246) · [第 24 条 · 义务](行为规范001.lean#L1149) · [第 25 条 · 义务](行为规范001.lean#L1153) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 29 条 · 会同办理](条文补录1201.lean#L663) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 31 条 · 周期办理](条文补录1201.lean#L676) · [第 33 条 · 义务](行为规范001.lean#L1157) · [第 38 条 · 法律法规转致](条文补录1001.lean#L767) · [第 39 条 · 罚款区间](条文补录002.lean#L959) · [第 40 条 · 罚款区间](条文补录002.lean#L972) · [第 41 条 · 罚款区间](数值规则.lean#L702) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L780) |
| [徐州观音国际机场净空和电磁环境保护条例](原文/徐州观音国际机场净空和电磁环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf) | 20 | [第 3 条 · 义务](行为规范001.lean#L1164) · [第 4 条 · 职责分工事项](条文补录801.lean#L671) · [第 7 条 · 义务](行为规范001.lean#L1168) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 11 条 · 义务](行为规范001.lean#L1172) · [第 12 条 · 义务](行为规范001.lean#L1176) · [第 13 条 · 并列三项任务](条文补录1101.lean#L702) · [第 14 条 · 并列义务](条文补录401.lean#L1172) · [第 15 条 · 标准规范核对](条文补录1401.lean#L455) · [第 16 条 · 立即办理](条文补录1201.lean#L689) · [第 17 条 · 义务](行为规范001.lean#L1180) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 20 条 · 施行日](条文补录002.lean#L985) |
