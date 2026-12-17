# 济南市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 83 件**　共归档 83 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 3,343 / 3,343 个可计条号，其中 3,264 条涉及具体规则，另有 79 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [济南市12345市民服务热线条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea)

索引公布日 2018-07-27，施行日 2018-09-01。

> 第三条　自然人、法人或者其他组织使用12345市民服务热线，对涉及本市行政区域内的社会治理和公共服务提出咨询、求助、建议、投诉、举报等事项（以下称热线事项），依法由有关机关和单位处理的活动以及相关热线管理工作，适用本条例。

[第 3 条 · 热线事项处理活动 · 查看 Lean 形式化](济南市12345市民服务热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线事项处理活动。通过热线提出涉及本市社会治理或公共服务的事项，由有关机关和单位依法处理的活动适用本条例。 -/
def hotlineHandlingCovered (viaHotline localMatter governance publicService lawfulHandling : Bool) : Bool :=
  viaHotline && localMatter && (governance || publicService) && lawfulHandling

theorem coveredHotlineHandling (governance publicService : Bool) :
    hotlineHandlingCovered true true governance publicService true =
      (governance || publicService) := by
  cases governance <;> cases publicService <;> decide

example : hotlineHandlingCovered true true false true true = true := by decide
example : hotlineHandlingCovered true false true true true = false := by decide
```

</details>

> 第十条　对市民服务热线工作中涉及的国家秘密、商业秘密、个人隐私及有关个人信息，有关单位和人员应当履行保密义务，不得泄露。

[第 10 条 · 热线工作保密义务 · 查看 Lean 形式化](济南市12345市民服务热线条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线工作保密义务。有关单位和人员应对热线工作涉及的国家秘密、商业秘密、个人隐私及有关个人信息保密。 -/
def hotlineConfidential (inHotlineWork stateSecret tradeSecret privacy personalInfo : Bool) : Bool :=
  inHotlineWork && (stateSecret || tradeSecret || privacy || personalInfo)

theorem tradeSecretProtected : hotlineConfidential true false true false false = true := by
  decide

example : hotlineConfidential true false false false true = true := by decide
example : hotlineConfidential true false false false false = false := by decide
```

</details>

> 第十五条　来电人对其提出的热线事项的办理进度和办理结果享有知情权，但依照法律规定涉及国家秘密、商业秘密、他人隐私的除外。

[第 15 条 · 全文 · 查看 Lean 形式化](济南市12345市民服务热线条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。来电人有权知道自己事项进展结果，国家秘密、商业秘密、他人隐私除外。 -/
def hotlineKnowledgeRight15 (caller ownHotlineMatter progress result stateSecret tradeSecret anotherPersonPrivacy : Bool) : Bool := caller && ownHotlineMatter && (progress || result) && !(stateSecret || tradeSecret || anotherPersonPrivacy)
theorem hotlineKnowledgeRight15Positive : hotlineKnowledgeRight15 true true false true false false false = true := rfl
example : hotlineKnowledgeRight15 true true false true false false false = true := rfl
example : hotlineKnowledgeRight15 true true false true false false true = false := rfl
```

</details>

> 第三十条　经市人民政府办公厅协调仍不能解决或者反复提出、久拖不决的热线事项，应当提交市人民政府常务会议研究处理。

[第 30 条 · 提交市政府常务会议 · 查看 Lean 形式化](济南市12345市民服务热线条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提交市政府常务会议。经市政府办公厅协调仍不能解决，或者反复提出且久拖不决的热线事项应提交常务会议。 -/
def mustSubmitHotlineMatter (officeCoordinated unresolved repeatedlyRaised longPending : Bool) : Bool :=
  (officeCoordinated && unresolved) || (repeatedlyRaised && longPending)

theorem unresolvedAfterCoordinationSuffices (repeatedlyRaised longPending : Bool) :
    mustSubmitHotlineMatter true true repeatedlyRaised longPending = true := by
  rfl

example : mustSubmitHotlineMatter false true true true = true := by decide
example : mustSubmitHotlineMatter false true true false = false := by decide
```

</details>

### [济南市人工影响天气安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009)

索引公布日 2023-12-01，施行日 2024-01-01。

> 第一条　为了规范和加强人工影响天气安全管理，提高安全作业能力，防御和减轻气象灾害，保护和改善生态环境，根据《中华人民共和国气象法》《山东省人工影响天气管理条例》等法律、法规，结合本市实际，制定本规定。

[第 1 条 · 气象灾害减损与生态环境立法目的 · 查看 Lean 形式化](济南市人工影响天气安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象灾害减损与生态环境立法目的。原文并列防御减轻气象灾害与保护改善生态环境。 -/
def weatherEnvironmentalPurposes (reducesWeatherDisasters : Bool) (protectsEnvironment : Bool) : Prop :=
  reducesWeatherDisasters = true ∧ protectsEnvironment = true

theorem weatherEnvironmentalPurposesCharacterization (reducesWeatherDisasters : Bool) (protectsEnvironment : Bool) :
    weatherEnvironmentalPurposes reducesWeatherDisasters protectsEnvironment ↔ reducesWeatherDisasters = true ∧ protectsEnvironment = true := by
  rfl

example : weatherEnvironmentalPurposes true true := by
  unfold weatherEnvironmentalPurposes
  decide

example : ¬ weatherEnvironmentalPurposes true false := by
  unfold weatherEnvironmentalPurposes
  decide
```

</details>

### [济南市企业民主管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be)

索引公布日 2010-03-31。

> 第三十六条　区域、行业职工代表大会通过开展民主管理活动，解决本区域或者行业涉及职工利益的共性问题。

[第 36 条 · 全文 · 查看 Lean 形式化](济南市企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。区域或行业职代会通过民主管理解决共同职工利益。 -/
def regionalEmployeeDemocracy36 (regionalCongress industryCongress democraticManagement commonEmployeeInterest : Bool) : Bool := (regionalCongress || industryCongress) && democraticManagement && commonEmployeeInterest
theorem regionalEmployeeDemocracy36Positive : regionalEmployeeDemocracy36 false true true true = true := rfl
example : regionalEmployeeDemocracy36 false true true true = true := rfl
example : regionalEmployeeDemocracy36 false true true false = false := rfl
```

</details>

### [济南市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b)

索引公布日 2022-01-21，施行日 2022-03-01。

> 第十三条　禁止违反收费目录清单规定，向市场主体收费或者变相收费。禁止违法强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试等活动，禁止向市场主体摊派和强制捐赠。

[第 13 条 · 收费目录清单 · 查看 Lean 形式化](济南市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费目录清单。禁止违反收费目录清单规定向市场主体收费或者变相收费。 -/
def prohibitedCharge (marketEntity violatesFeeList directCharge disguisedCharge : Bool) : Bool :=
  marketEntity && violatesFeeList && (directCharge || disguisedCharge)

theorem disguisedChargeAgainstListProhibited :
    prohibitedCharge true true false true = true := by
  decide

example : prohibitedCharge true true true false = true := by decide
example : prohibitedCharge true false false true = false := by decide
```

</details>

> 第三十八条　市、区县优化营商环境工作机构应当组织实施政务服务"好差评"制度，对政务服务质量进行评价，健全评价、反馈、整改、监督工作机制，强化评价数据综合分析和结果应用。
> 健全政务服务奖惩机制，将政务服务"好差评"情况纳入绩效评价，对在政务服务中不作为、慢作为、乱作为反复被差评、投诉的，依法依规严肃追责。

[第 38 条 · 政务服务差评追责 · 查看 Lean 形式化](济南市优化营商环境条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务差评追责。政务服务中不作为、慢作为、乱作为反复被差评、投诉的，应依法依规追责。 -/
def accountabilityRequired (governmentService omission delay misconduct repeatedPoorRatings repeatedComplaints : Bool) : Bool :=
  governmentService && (omission || delay || misconduct) &&
    (repeatedPoorRatings || repeatedComplaints)

theorem repeatedPoorRatingsForDelay :
    accountabilityRequired true false true false true false = true := by
  decide

example : accountabilityRequired true true false false false true = true := by decide
example : accountabilityRequired true false true false false false = false := by decide
```

</details>

> 第四十二条　深化综合行政执法改革，最大限度减少不必要的行政执法检查事项。除法律、法规和规章另有规定外，同一部门对市场主体实施的多项行政执法检查能够合并进行的，应当合并进行;多个部门对同一市场主体实施行政执法检查的，由同级司法行政部门协调，明确由一个部门组织实施联合检查，检查结果互认共享。

[第 42 条 · 合并与联合检查 · 查看 Lean 形式化](济南市优化营商环境条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合并与联合检查。无法律、法规或规章另行规定时，同部门对市场主体实施的可合并多项检查应当合并，多部门对同一市场主体检查应当协调联合检查。 -/
def mustMergeInspections (exception sameDepartment multipleInspections canMerge : Bool) : Bool :=
  !exception && sameDepartment && multipleInspections && canMerge

def mustCoordinateJointInspection (exception multipleDepartments sameMarketEntity : Bool) : Bool :=
  !exception && multipleDepartments && sameMarketEntity

theorem jointInspectionRequiredByDefault :
    mustCoordinateJointInspection false true true = true := by
  decide

example : mustMergeInspections false true true true = true := by decide
example : mustMergeInspections false true true false = false := by decide
example : mustCoordinateJointInspection true true true = false := by decide
```

</details>

### [济南市促进乡镇企业发展若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73)

索引公布日 2001-08-18。

> 第七条　乡镇企业合法权益受法律保护。任何单位和个人不得有下列行为:
> (一)违法干预乡镇企业的生产经营、撤换企业负责人;
> (二)非法改变乡镇企业的产权关系;
> (三)非法占用或者无偿使用乡镇企业的财产;
> (四)非法向乡镇企业收费、罚款、集资、摊派;
> (五)强迫乡镇企业参加各种学会、研究会等并提供活动经费;
> (六)其它侵害乡镇企业合法权益的行为。

[第 7 条 · 禁止侵害乡镇企业财产 · 查看 Lean 形式化](济南市促进乡镇企业发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止侵害乡镇企业财产。任何单位和个人不得非法占用或无偿使用乡镇企业财产。 -/
def prohibitedPropertyTreatment (townshipEnterpriseProperty illegalOccupation unpaidUse : Bool) : Bool :=
  townshipEnterpriseProperty && (illegalOccupation || unpaidUse)

theorem unpaidUseOfEnterprisePropertyProhibited :
    prohibitedPropertyTreatment true false true = true := by
  decide

example : prohibitedPropertyTreatment true true false = true := by decide
example : prohibitedPropertyTreatment true false false = false := by decide
```

</details>

> 第十一条　以技术等生产要素投资、创办乡镇企业的,其作价金额可占企业注册资本的百分之三十五,另有约定的除外。

[第 11 条 · 全文 · 查看 Lean 形式化](济南市促进乡镇企业发展若干规定.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。以技术等要素创设企业的作价可占资本百分之三十五，另有约定的按约定。 -/
def contributionRateAllowed11 (agreedRate : Option Nat) (observedPercent : Nat) : Bool :=
  decide (observedPercent = agreedRate.getD 35)
theorem technologyContributionRate11 : contributionRateAllowed11 none 35 = true := by decide
example : contributionRateAllowed11 (some 40) 40 = true := by decide
example : contributionRateAllowed11 none 36 = false := by decide
```

</details>

> 第十二条　乡镇企业专业技术人员按照国家统一规定,通过考试或评审取得任职资格的,与国有单位的同类人员同等对待。

[第 12 条 · 全文 · 查看 Lean 形式化](济南市促进乡镇企业发展若干规定.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。乡镇企业专业人员按国家统一规定经考试或评审获资格，与国有同类人员同等待遇。 -/
def townshipTechnicalParity12 (townshipProfessional nationwideRequirements passedExam passedReview qualified : Bool) : Bool := townshipProfessional && nationwideRequirements && (passedExam || passedReview) && qualified
theorem townshipTechnicalParity12Positive : townshipTechnicalParity12 true true false true true = true := rfl
example : townshipTechnicalParity12 true true false true true = true := rfl
example : townshipTechnicalParity12 true true false true false = false := rfl
```

</details>

> 第十六条　符合下列情形之一的,可以申请使用乡镇企业科技开发资金:
> (一)获市以上名牌产品的企业;
> (二)市以上认定的企业技术开发中心;
> (三)列入省以上技术创新计划、技术改造计划项目的企业;
> (四)省认定的高新技术企业、高新技术生长点业;
> (五)承担"星火计划"、"火炬计划"项目的企业;
> (六)通过ISO9000质量体系认证的企业。

[第 16 条 · 乡镇企业科技开发资金申请 · 查看 Lean 形式化](济南市促进乡镇企业发展若干规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇企业科技开发资金申请。规定六项申请资格，具备任一项即可申请使用乡镇企业科技开发资金。 -/
def mayApplyForDevelopmentFunds
    (recognizedBrand recognizedDevelopmentCenter plannedProject provincialRecognition qualifyingProgram iso9000Certification : Bool) :
    Bool :=
  recognizedBrand || recognizedDevelopmentCenter || plannedProject ||
    provincialRecognition || qualifyingProgram || iso9000Certification

theorem qualityCertificationSuffices :
    mayApplyForDevelopmentFunds false false false false false true = true := by
  decide

example : mayApplyForDevelopmentFunds false false true false false false = true := by decide
example : mayApplyForDevelopmentFunds false false false false false false = false := by decide
```

</details>

> 第十九条　对违反第七条规定的,乡镇企业有权拒绝,并可以向乡镇企业行政管理部门、监察、物价、财政、审计等部门举报。有关部门应当责令责任人限期改正,退还有关财物。给乡镇企业造成经济损失的,应当予以赔偿;构成犯罪的,依法追究刑事责任。

[第 19 条 · 侵害后的赔偿与刑事责任 · 查看 Lean 形式化](济南市促进乡镇企业发展若干规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侵害后的赔偿与刑事责任。违反第七条并造成经济损失应赔偿，构成犯罪的依法追究刑事责任。 -/
def enterpriseCompensationRequired (articleSevenViolation economicLoss : Bool) : Bool :=
  articleSevenViolation && economicLoss

def enterpriseCriminalAccountability (articleSevenViolation constitutesCrime : Bool) : Bool :=
  articleSevenViolation && constitutesCrime

theorem economicLossTriggersCompensation :
    enterpriseCompensationRequired true true = true := by
  decide

example : enterpriseCompensationRequired true false = false := by decide
example : enterpriseCriminalAccountability true true = true := by decide
example : enterpriseCriminalAccountability true false = false := by decide
```

</details>

### [济南市保障残疾人合法权益的若干规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07)

索引公布日 2025-08-01，施行日 2025-09-01。

> 第二十八条　卫生健康、教育、公安等部门和残疾人联合会，通过组织设立心理咨询服务室、心理咨询热线、引入专兼职心理工作者等方式，为残疾人及其家庭成员提供心理辅导、情绪疏解等心理健康服务。

[第 28 条 · 服务主体和渠道 · 查看 Lean 形式化](济南市保障残疾人合法权益的若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务主体和渠道。所列部门残联以服务室、热线或工作者方式服务残疾人及家庭。 -/
def disabilityPsychologicalSupport28 (healthEducationPolice disabilityFederation disabledPerson familyMember serviceRoom hotline specialistWorkers : Bool) : Bool := (healthEducationPolice || disabilityFederation) && (disabledPerson || familyMember) && (serviceRoom || hotline || specialistWorkers)
theorem disabilityPsychologicalSupport28Positive : disabilityPsychologicalSupport28 false true false true false true false = true := rfl
example : disabilityPsychologicalSupport28 false true false true false true false = true := rfl
example : disabilityPsychologicalSupport28 false false false true false true false = false := rfl
```

</details>

### [济南市保障老年人合法权益若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e)

索引公布日 2010-11-25。

> 第七条　农历九月初九（重阳节）为本市老人节。

[第 7 条 · 全条 · 查看 Lean 形式化](济南市保障老年人合法权益若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。本市老人节是农历九月初九。 -/
def isSeniorsDay (lunarMonth lunarDay : Nat) : Bool :=
  lunarMonth == 9 && lunarDay == 9

theorem seniorsDayOnDoubleNinth (month day : Nat) :
    isSeniorsDay month day = true ↔ month = 9 ∧ day = 9 := by
  simp [isSeniorsDay]

example : isSeniorsDay 9 9 = true := by decide
example : isSeniorsDay 9 8 = false := by decide
```

</details>

> 第十八条　老年人不承担义务工、劳动积累工和各种集资。农村丧失劳动能力或生活特别困难的老年人以及七十周岁以上的老年人免除村提留、乡统筹费。

[第 18 条 · 全条 · 查看 Lean 形式化](济南市保障老年人合法权益若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。老年人不承担义务工、劳动积累工和集资；农村丧失劳动能力或生活特别困难的老年人，以及年满七十周岁的老年人免除村提留和乡统筹费。 -/
inductive ContributionKind where
  | obligatoryLabor | laborAccumulation | fundraising | villageRetention | townshipPooling
  deriving DecidableEq

def contributionExempt (kind : ContributionKind)
    (isOlderPerson rural unableToWork severeHardship : Bool) (age : Nat) : Bool :=
  isOlderPerson &&
    match kind with
    | .obligatoryLabor | .laborAccumulation | .fundraising => true
    | .villageRetention | .townshipPooling =>
      decide (70 ≤ age) || (rural && (unableToWork || severeHardship))

theorem ageSeventyQualifiesForLocalFeeExemption :
    contributionExempt .villageRetention true false false false 70 = true ∧
    contributionExempt .townshipPooling true false false false 70 = true := by decide

example : contributionExempt .townshipPooling true true false true 69 = true := by decide
example : contributionExempt .villageRetention true true false false 69 = false := by decide
```

</details>

> 第二十条　为老年人提供优待的场所，应当设置"老年人优先"、"老年人优惠"、"老年人免费"、"老年人座席"等明显标志。

[第 20 条 · 全条 · 查看 Lean 形式化](济南市保障老年人合法权益若干规定.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。提供老年人优待的场所须设置明显标志；条文列举优先、优惠、免费和座席等标志。 -/
def satisfiesSignRequirement (offersPreferentialTreatment hasConspicuousSign : Bool) : Bool :=
  !offersPreferentialTreatment || hasConspicuousSign

theorem inconspicuousSignFailsAtPreferentialVenue :
    satisfiesSignRequirement true false = false := by decide

example : satisfiesSignRequirement true true = true := by decide
example : satisfiesSignRequirement false false = true := by decide
```

</details>

### [济南市公共场所治安管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863)

索引公布日 2004-09-23。

> 第一条　为维护公共场所治安秩序、保障公共安全和公民的合法权益，根据《中华人民共和国治安管理处罚条例》和有关法律、法规的规定，结合本市实际，制定本办法。

[第 1 条 · 公共安全及合法权益立法目的 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共安全及合法权益立法目的。保障公共安全和公民合法权益为并列目的。 -/
def publicProtectionPurposes (protectsPublicSafety : Bool) (protectsLawfulRights : Bool) : Prop :=
  protectsPublicSafety = true ∧ protectsLawfulRights = true

theorem publicProtectionPurposesCharacterization (protectsPublicSafety : Bool) (protectsLawfulRights : Bool) :
    publicProtectionPurposes protectsPublicSafety protectsLawfulRights ↔ protectsPublicSafety = true ∧ protectsLawfulRights = true := by
  rfl

example : publicProtectionPurposes true true := by
  unfold publicProtectionPurposes
  decide

example : ¬ publicProtectionPurposes true false := by
  unfold publicProtectionPurposes
  decide
```

</details>

> 第二条　本办法适用于本市行政区域内对外营业或开放的下列公共场所：
> （一）影剧院、俱乐部、录像放映点、音乐厅、卡拉OK厅、曲艺厅、舞厅（场）、夜总会、游艺室、游乐场、电子游戏室；
> （二）文化宫（馆、站）、青（少）年宫、群众艺术馆；
> （三）体育场（馆）、游泳池（馆）、水上娱乐场、赛车场、跑马场、溜冰场、健身房、台球场（室）、武术馆、网球场、保龄球场、高尔夫球场（馆）、营业性射击场（室）；
> （四）博物馆、美术馆、展览馆、图书馆、纪念馆；
> （五）公园、广场、风景游览区、公墓、烈士陵园；
> （六）饭店、酒馆（吧）、氧吧、冷饮店、茶馆（楼）、咖啡馆（厅）、理发店、美容厅、浴室；
> （七）车站、码头、渡口、民用飞机场；
> （八）各类市场及商场（店）；
> （九）用于举办订货会、展览（销）会、物资交流会、灯会、庙会、山会、体育比赛、文艺演出等涉及公共安全活动的临时场所；
> （十）市公安局确定应列入本办法管理的其它公共场所。

[第 2 条 · 图书馆适用范围 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 图书馆适用范围。在本市行政区域内且对外开放的图书馆属于列举场所。 -/
def libraryCovered (withinCity : Bool) (openToPublic : Bool) : Prop :=
  withinCity = true ∧ openToPublic = true

theorem libraryCoveredCharacterization (withinCity : Bool) (openToPublic : Bool) :
    libraryCovered withinCity openToPublic ↔ withinCity = true ∧ openToPublic = true := by
  rfl

example : libraryCovered true true := by
  unfold libraryCovered
  decide

example : ¬ libraryCovered true false := by
  unfold libraryCovered
  decide
```

</details>

> 第三条　市公安局是本市公共场所治安管理的主管机关，县（市、区）公安机关负责对所辖行政区域内公共场所的治安管理。
> 工商行政管理、文化、广播电视、新闻出版、体育、园林、旅游等部门应按照各自职责，配合公安机关做好公共场所的治安管理工作。

[第 3 条 · 县级公安机关的属地管理 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级公安机关的属地管理。以该公共场所在本辖区内为县级公安机关的属地管理条件，分别示例县与区。 -/
def localJurisdiction (withinCounty : Bool) (withinDistrict : Bool) : Prop :=
  withinCounty = true ∨ withinDistrict = true

theorem localJurisdictionCharacterization (withinCounty : Bool) (withinDistrict : Bool) :
    localJurisdiction withinCounty withinDistrict ↔ withinCounty = true ∨ withinDistrict = true := by
  rfl

example : localJurisdiction false true := by
  unfold localJurisdiction
  decide

example : ¬ localJurisdiction false false := by
  unfold localJurisdiction
  decide
```

</details>

> 第五条　对公共场所治安管理按照谁主办，谁负责的原则，实行治安责任制。公共场所经营的法定代表人或主要负责人为本场所的治安责任人，应当对经营的公共场所的安全负责，落实安全措施，维护治安秩序。

[第 5 条 · 经营场所治安责任人身份 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所治安责任人身份。法定代表人或主要负责人为治安责任人。 -/
def responsibleOperator (legalRepresentative : Bool) (principalManager : Bool) : Prop :=
  legalRepresentative = true ∨ principalManager = true

theorem responsibleOperatorCharacterization (legalRepresentative : Bool) (principalManager : Bool) :
    responsibleOperator legalRepresentative principalManager ↔ legalRepresentative = true ∨ principalManager = true := by
  rfl

example : responsibleOperator false true := by
  unfold responsibleOperator
  decide

example : ¬ responsibleOperator false false := by
  unfold responsibleOperator
  decide
```

</details>

> 第七条　公共场所必须符合下列安全规定：
> （一）建（构）筑物和各种设施坚固安全；
> （二）疏散道口畅通；
> （三）符合国家消防有关规定；
> （四）设置明显的导向标志；
> （五）有足够的照明设备和突然停电时的应急措施；
> （六）配备安装必要的报警、监控等安全防范设施；
> （七）危险的路段、部位，设置护栏等安全设施；
> （八）禁止游客、顾客、观众进入的区域，应设置明显标志；
> （九）市公安局依据法律、法规和规章制定的其他有关安全规定。

[第 7 条 · 导向标志及照明要求 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 导向标志及照明要求。选择第四项和第五项中的明显导向标志、足够照明设备。 -/
def signageAndLighting (clearDirectionSigns : Bool) (adequateLighting : Bool) : Prop :=
  clearDirectionSigns = true ∧ adequateLighting = true

theorem signageAndLightingCharacterization (clearDirectionSigns : Bool) (adequateLighting : Bool) :
    signageAndLighting clearDirectionSigns adequateLighting ↔ clearDirectionSigns = true ∧ adequateLighting = true := by
  rfl

example : signageAndLighting true true := by
  unfold signageAndLighting
  decide

example : ¬ signageAndLighting true false := by
  unfold signageAndLighting
  decide
```

</details>

> 第八条　公共场所严禁下列行为：
> （一）打架斗殴、寻衅滋事、侮辱妇女；
> （二）卖淫、嫖娼或者组织、强迫、引诱、容留、介绍他人卖淫嫖娼；
> （三）吸毒、贩毒；
> （四）赌博或者为赌博提供条件；
> （五）算命、测字及其他封建迷信活动；
> （六）制作、复制、出售、出租或者传播淫秽物品；
> （七）非法携带枪支弹药、管制刀具和易燃易爆、剧毒、腐蚀、放射性等危险物品；
> （八）污损文物古迹、古树名木、雕塑、建筑设施；
> （九）进行色情服务或者组织、雇佣、引诱、容留、介绍他人从事色情服务；
> （十）法律、法规规定禁止的其他扰乱社会治安行为。

[第 8 条 · 文物古迹和古树名木保护 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物古迹和古树名木保护。选择第八项中的污损文物古迹或古树名木禁令。 -/
def heritageDamageProhibited (damagesHistoricSite : Bool) (damagesProtectedTree : Bool) : Prop :=
  damagesHistoricSite = true ∨ damagesProtectedTree = true

theorem heritageDamageProhibitedCharacterization (damagesHistoricSite : Bool) (damagesProtectedTree : Bool) :
    heritageDamageProhibited damagesHistoricSite damagesProtectedTree ↔ damagesHistoricSite = true ∨ damagesProtectedTree = true := by
  rfl

example : heritageDamageProhibited false true := by
  unfold heritageDamageProhibited
  decide

example : ¬ heritageDamageProhibited false false := by
  unfold heritageDamageProhibited
  decide
```

</details>

> 第九条　公共场所的经营单位和个体经营者必须遵守下列治安规定：
> （一）建立治安保卫组织、配备治安保卫人员或保安人员。治安保卫、保安人员应当选用思想品德好、具有一定工作能力的人员担任；
> （二）治安责任人和治安保卫或保安人员上岗前应当按照公安机关的要求进行业务培训；
> （三）建立健全各项安全管理规章制度；在醒目位置悬挂张贴顾客、游客或观众须知和有关安全规定；
> （四）文化娱乐、服务场所内禁止设置封闭式包间，包间门离地面一点四至一点八米之间须设置能展示室内整体环境的通体透明玻璃，包间内不得设暗门或反锁；照明度每平方米不得低于五勒克斯；
> （五）核定人员容量，严禁超员；
> （六）禁止醉酒者和精神病患者入场；
> （七）禁止中小学生和学龄前儿童进入的场所应设置明显的禁入标志；
> （八）对场所内发生的违法犯罪行为，应及时制止并向公安机关报告；
> （九）公共场所的营业结束时间超过午夜零时的，应将采取的安全措施报当地公安机关同意；
> （十）应遵守的其他各项治安管理规定。

[第 9 条 · 核定容量与超员判断 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核定容量与超员判断。在核定人员容量后，到场人数严格超过容量即属超员。 -/
def operatorOverCapacity (attendance : Nat) (approvedCapacity : Nat) : Prop :=
  approvedCapacity < attendance

theorem operatorOverCapacityCharacterization (attendance : Nat) (approvedCapacity : Nat) :
    operatorOverCapacity attendance approvedCapacity ↔ attendance > approvedCapacity := by
  rfl

example : operatorOverCapacity 101 100 := by
  unfold operatorOverCapacity
  decide

example : ¬ operatorOverCapacity 100 100 := by
  unfold operatorOverCapacity
  decide
```

</details>

> 第十条　开办营业性射击场（室）的，须经省级人民政府公安机关批准，办理持枪证件，并领取营业执照后，方可从事射击经营活动。

[第 10 条 · 行政许可 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L314)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政许可。经营性场所开办须省级公安批准、办理有关证件并领取营业执照。 -/
def shootingVenueBusinessLicenses10 (commercialVenue provincialPoliceApproval firearmsDocument businessLicense : Bool) : Bool := commercialVenue && provincialPoliceApproval && firearmsDocument && businessLicense
theorem shootingVenueBusinessLicenses10Positive : shootingVenueBusinessLicenses10 true true true true = true := rfl
example : shootingVenueBusinessLicenses10 true true true true = true := rfl
example : shootingVenueBusinessLicenses10 true true false true = false := rfl
```

</details>

> 第十四条　经批准举办的活动，主办单位和个人必须做好以下安全保卫工作：
> （一）对参加活动的人员进行安全教育；
> （二）参加活动人数不得超过核定的容量；临时搭建的设施和使用的电器、照明设备、装饰材料等应当符合规定，并经有关部门鉴定合格；
> （三）活动期间，不得擅自变更活动的项目、内容和日程安排；应当组织足够的治安、保安人员，保障活动的安全；
> （四）按照公安机关要求，设置临时停车场和交通标志，负责组织车辆的停放和管理；
> （五）公安机关提出的其他安全措施。

[第 14 条 · 批准活动的参加人数限制 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准活动的参加人数限制。人数不得超过核定容量，等于容量仍满足本项。 -/
def eventWithinCapacity (attendance : Nat) (approvedCapacity : Nat) : Prop :=
  attendance ≤ approvedCapacity

theorem eventWithinCapacityCharacterization (attendance : Nat) (approvedCapacity : Nat) :
    eventWithinCapacity attendance approvedCapacity ↔ approvedCapacity ≥ attendance := by
  rfl

example : eventWithinCapacity 100 100 := by
  unfold eventWithinCapacity
  decide

example : ¬ eventWithinCapacity 101 100 := by
  unfold eventWithinCapacity
  decide
```

</details>

> 第十五条　对批准举办的活动，公安机关必须做好以下安全保卫工作：
> （一）对场地、设施进行安全检查；
> （二）监制、监发各类票证，核定人员容量；
> （三）需要时派出警力协助主办单位维持治安、交通秩序，做好处置治安事件的应急准备；
> （四）其他安全保卫工作。

[第 15 条 · 批准活动的票证管理与容量核定 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准活动的票证管理与容量核定。第二项涉及监制监发票证与核定人员容量。 -/
def ticketAndCapacityDuties (supervisesTicketing : Bool) (assessesCapacity : Bool) : Prop :=
  supervisesTicketing = true ∧ assessesCapacity = true

theorem ticketAndCapacityDutiesCharacterization (supervisesTicketing : Bool) (assessesCapacity : Bool) :
    ticketAndCapacityDuties supervisesTicketing assessesCapacity ↔ supervisesTicketing = true ∧ assessesCapacity = true := by
  rfl

example : ticketAndCapacityDuties true true := by
  unfold ticketAndCapacityDuties
  decide

example : ¬ ticketAndCapacityDuties true false := by
  unfold ticketAndCapacityDuties
  decide
```

</details>

> 第十六条　执行本办法，符合下列条件之一的，由所在单位、上级主管部门、公安机关或者人民政府给予表彰或奖励：
> （一）认真落实安全和治安防范措施成绩显著的；
> （二）制止违法犯罪行为或抓获违法犯罪分子的；
> （三）积极协助公安机关查破案件的；
> （四）在同治安灾害事故斗争中作出突出贡献的。

[第 16 条 · 协助查破案件的表彰条件 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L240)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协助查破案件的表彰条件。第三项将积极协助公安机关查破案件列为独立条件。 -/
def recognitionForCaseAssistance (activelyAssistedCase : Bool) : Prop :=
  activelyAssistedCase = true

theorem recognitionForCaseAssistanceCharacterization (activelyAssistedCase : Bool) :
    recognitionForCaseAssistance activelyAssistedCase ↔ activelyAssistedCase = true := by
  rfl

example : recognitionForCaseAssistance true := by
  unfold recognitionForCaseAssistance
  decide

example : ¬ recognitionForCaseAssistance false := by
  unfold recognitionForCaseAssistance
  decide
```

</details>

> 第十七条　违反本办法第七条、第十四条规定的，责令限期改正；逾期不改正的，依据《中华人民共和国治安管理处罚条例》第二十条规定予以处罚；对有发生重大治安灾害事故可能的公共场所和活动，责令限期停业整改或者责令停止举办活动。\

[第 17 条 · 进入援引条款处罚程序 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L264)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入援引条款处罚程序。违反第七条或第十四条且逾期不改正。 -/
def citedPenaltyTrigger (coveredViolation : Bool) (uncorrectedAfterDeadline : Bool) : Prop :=
  coveredViolation = true ∧ uncorrectedAfterDeadline = true

theorem citedPenaltyTriggerCharacterization (coveredViolation : Bool) (uncorrectedAfterDeadline : Bool) :
    citedPenaltyTrigger coveredViolation uncorrectedAfterDeadline ↔ coveredViolation = true ∧ uncorrectedAfterDeadline = true := by
  rfl

example : citedPenaltyTrigger true true := by
  unfold citedPenaltyTrigger
  decide

example : ¬ citedPenaltyTrigger true false := by
  unfold citedPenaltyTrigger
  decide
```

</details>

> 第二十六条　本办法自1997年1月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](济南市公共场所治安管理办法.lean#L284)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以 YYYYMMDD 表示可比较日历日期，1997 年 1 月 1 日为起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterStatedStart (calendarDate : Nat) : Prop :=
  19970101 ≤ calendarDate

theorem onOrAfterStatedStartCharacterization (calendarDate : Nat) :
    onOrAfterStatedStart calendarDate ↔ calendarDate ≥ 19970101 := by
  rfl

example : onOrAfterStatedStart 19970101 := by
  unfold onOrAfterStatedStart
  decide

example : ¬ onOrAfterStatedStart 19961231 := by
  unfold onOrAfterStatedStart
  decide
```

</details>

### [济南市公共场所禁止吸烟的规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81)

索引公布日 2010-11-25。

> 第二条　本规定适用于历下区、市中区、槐荫区、天桥区及历城区的洪家楼镇、华山镇、王舍人镇、十六里河镇、党家庄镇、遥墙镇的辖区。
> 前款所列区、镇远离市区的农村，可暂不适用本规定，具体范围由市卫生行政管理部门会同有关区人民政府划定。

[第 2 条 · 地域适用 · 查看 Lean 形式化](济南市公共场所禁止吸烟的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用。辖区按列举范围认定，已划入暂不适用范围的偏远农村适用例外。 -/
def appliesInArea (listedJurisdiction designatedException : Bool) : Bool :=
  listedJurisdiction && !designatedException
theorem designatedRuralExceptionExcluded : appliesInArea true true = false := by decide
example : appliesInArea true false = true := by decide
example : appliesInArea false false = false := by decide
```

</details>

> 第七条　在禁止吸烟的公共场所，公民有权要求吸烟者停止吸烟；有权要求禁止吸烟的公共场所的管理单位履行本规定规定的职责；有权向卫生行政管理部门举报违反本规定的行为。

[第 7 条 · 公民举报权 · 查看 Lean 形式化](济南市公共场所禁止吸烟的规定.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民举报权。公民可向卫生行政管理部门举报违反本规定的行为。 -/
def coveredReport (smokeFreePublicPlace violation healthAuthority : Bool) : Bool :=
  smokeFreePublicPlace && violation && healthAuthority
theorem mayReportViolation : coveredReport true true true = true := by decide
example : coveredReport true true true = true := by decide
example : coveredReport true false true = false := by decide
```

</details>

### [济南市关于集会游行示威的若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a)

国家库快照版本 4028abcc61277793016127e4491a234a。

> 第四条　本市集会、游行、示威的主管机关是集会、游行、示威举行地的区公安分局、县公安局；游行、示威路线经过两个以上区、县的，主管机关为济南市公安局。

[第 4 条 · 行政主管机关 · 查看 Lean 形式化](济南市关于集会游行示威的若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政主管机关。以举行地机关为通常主管机关，跨至少两个区县的游行或示威由市公安局主管。 -/
inductive EventKind where
  | assembly | procession | demonstration

inductive Authority where
  | districtBranch | countyBureau | municipalBureau
  deriving DecidableEq

def competentAuthority (event : EventKind) (districtsAndCounties : Nat)
    (isCounty : Bool) : Authority :=
  match event with
  | .assembly => if isCounty then .countyBureau else .districtBranch
  | .procession | .demonstration =>
    if 2 ≤ districtsAndCounties then .municipalBureau
    else if isCounty then .countyBureau else .districtBranch

theorem crossDistrictHasMunicipalAuthority (n : Nat) (county : Bool) (h : 2 ≤ n) :
    competentAuthority .procession n county = .municipalBureau ∧
    competentAuthority .demonstration n county = .municipalBureau := by
  simp [competentAuthority, h]

example : competentAuthority .procession 2 false = .municipalBureau := by decide
example : competentAuthority .demonstration 1 true ≠ .municipalBureau := by decide
```

</details>

> 第十一条　游行队伍包括游行车辆在道路上行进时，横排最宽为四米，并靠道路右侧行进。

[第 11 条 · 道路行进规则 · 查看 Lean 形式化](济南市关于集会游行示威的若干规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路行进规则。对道路上行进的游行队伍（含车辆）检查横排上限和右侧通行，以厘米表示宽度。 -/
def roadProcessionComplies (widthCm : Nat) (keepsRight : Bool) : Bool :=
  decide (widthCm ≤ 400) && keepsRight

theorem roadProcessionRequiresWidthAndSide (widthCm : Nat) (keepsRight : Bool)
    (h : roadProcessionComplies widthCm keepsRight = true) :
    widthCm ≤ 400 ∧ keepsRight = true := by
  simpa [roadProcessionComplies] using h

example : roadProcessionComplies 400 true = true := by decide
example : roadProcessionComplies 401 true = false := by decide
example : roadProcessionComplies 400 false = false := by decide
```

</details>

> 第十六条　为维持正常的工作、生产秩序，在集会、游行、示威过程中，主管机关可以在下列单位所在地附近设置临时警戒线，未经人民警察许可，不得逾越：
> （一）中国共产党山东省委员会、省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院、济南军区机关、省军区机关和省级其他要害部门；
> （二）中国共产党济南市委员会、市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院、济南军分区机关；
> （三）县、区党政领导机关和驻地军事机关；
> （四）省、市、县、区广播电台、电视台、报社；
> （五）供水、供电、供气、电信和油库、粮库等要害单位。
> 集会、游行、示威的负责人要求越过临时警戒线表达意愿的，经人民警察现场负责人许可，可以推举一至三名代表进入，其他人员不得逾越。
> 临时警戒线为金黄色标志的警戒牌、警戒绳带、警戒栅栏、或者警戒标兵线。

[第 16 条 · 第二款许可和人数 · 查看 Lean 形式化](济南市关于集会游行示威的若干规定.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款许可和人数。现场负责人许可后，可推举一至三名代表进入。 -/
def authorizedEntry16 (eventOrganizerRequested policeApproval : Bool) (representatives : Nat) : Bool :=
  eventOrganizerRequested && policeApproval && decide (1 ≤ representatives ∧ representatives ≤ 3)
theorem representativeCount16 : authorizedEntry16 true true 3 = true := by decide
example : authorizedEntry16 true true 1 = true := by decide
example : authorizedEntry16 true true 4 = false := by decide
example : authorizedEntry16 true false 1 = false := by decide
```

</details>

> 第二十条　本规定自山东省人民代表大会常务委员会批准公布之日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](济南市关于集会游行示威的若干规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以山东省人民代表大会常务委员会批准公布当日作为施行起点，按连续日序数建模。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def assemblyRegulationCommencementReached (approvalAndPublicationDay day : Int) : Bool :=
  decide (approvalAndPublicationDay ≤ day)

theorem assemblyRegulationCommencementBoundary (approvalAndPublicationDay : Int) :
    assemblyRegulationCommencementReached approvalAndPublicationDay
      approvalAndPublicationDay = true ∧
    assemblyRegulationCommencementReached approvalAndPublicationDay
      (approvalAndPublicationDay - 1) = false := by
  simp [assemblyRegulationCommencementReached]
  omega

example : assemblyRegulationCommencementReached 100 100 = true := by decide
example : assemblyRegulationCommencementReached 100 99 = false := by decide
```

</details>

### [济南市农村公路条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6)

索引公布日 2014-09-26。

> 第十一条　县道建设不得低于三级公路技术标准，乡道、村道建设不得低于四级公路技术标准。
> 农村公路防护、排水、交通标志等交通安全设施和其他附属设施应当与主体工程同步设计、同步施工、同步交付使用。

[第 11 条 · 全文 · 查看 Lean 形式化](济南市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。县道不得低于三级，乡村道路不得低于四级，附属设施须同步设计施工交付。 -/
inductive RuralRoad11 where
  | county | township | village
def roadGradeMet11 (road : RuralRoad11) (grade : Nat) : Bool :=
  decide (1 ≤ grade ∧ grade ≤ (match road with | .county => 3 | .township | .village => 4))
def accessoryWorkSynchronized11 (designed built delivered : Bool) : Bool :=
  designed && built && delivered
theorem countyStandard11 : roadGradeMet11 .county 3 = true := by decide
example : roadGradeMet11 .township 4 = true := by decide
example : roadGradeMet11 .county 4 = false := by decide
example : accessoryWorkSynchronized11 true true true = true := rfl
example : accessoryWorkSynchronized11 false true true = false := rfl
```

</details>

### [济南市名泉保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第八条　名泉保护总体规划的主要内容包括：泉水补给区、泉水补给区内的直接补给区、重点渗漏带、汇集出露区以及泉水补给区和汇集出露区内的山体、河流水系的保护范围，直接补给区内的禁止建设区和限制建设区，泉水资源评价，泉水区域环境影响评价，名泉保护目标和措施。

[第 8 条 · 全文 · 查看 Lean 形式化](济南市名泉保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。总体规划列示保护范围及建设分区、资源评价、环境影响评价和目标措施。 -/
def springPlanCompleteness8 (protectedRanges constructionZones resourceEvaluation environmentalEvaluation goals measures : Bool) : Bool := protectedRanges && constructionZones && resourceEvaluation && environmentalEvaluation && goals && measures
theorem springPlanCompleteness8Positive : springPlanCompleteness8 true true true true true true = true := rfl
example : springPlanCompleteness8 true true true true true true = true := rfl
example : springPlanCompleteness8 true true false true true true = false := rfl
```

</details>

### [济南市地名管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1)

索引公布日 2010-11-25。

> 第六条　地名管理应当从本市地名的历史和现状出发，保持地名的相对稳定，对体现当地历史、文化的地名应当予以保护。

[第 6 条 · 地名管理与历史文化保护 · 查看 Lean 形式化](济南市地名管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地名管理与历史文化保护。以历史现状和相对稳定为一般管理要求，对体现当地历史或文化的地名加入保护检查。 -/
def placeNameManagementComplies (considersHistoryAndPresent keepsRelativeStability
    reflectsLocalHistory reflectsLocalCulture protectsName : Bool) : Bool :=
  considersHistoryAndPresent && keepsRelativeStability &&
    (!(reflectsLocalHistory || reflectsLocalCulture) || protectsName)

theorem culturalNameNeedsProtection (considers stable reflectsHistory : Bool) :
    placeNameManagementComplies considers stable reflectsHistory true false = false := by
  simp [placeNameManagementComplies]

example : placeNameManagementComplies true true true false true = true := by decide
example : placeNameManagementComplies true true false true false = false := by decide
```

</details>

> 第三十八条　本办法自2003年10月1日起施行。

[第 38 条 · 施行日期 · 查看 Lean 形式化](济南市地名管理办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。用年月日排序键表达已核定的施行起点，测试2003年10月1日与2003年9月30日。 -/
def placeNamesCommencementReached (dateKey : Nat) : Bool :=
  decide (20031001 ≤ dateKey)

theorem placeNamesStartBoundary :
    placeNamesCommencementReached 20031001 = true ∧
    placeNamesCommencementReached 20030930 = false := by decide

example : placeNamesCommencementReached 20031001 = true := by decide
example : placeNamesCommencementReached 20030930 = false := by decide
```

</details>

### [济南市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e)

按索引 2025-03-24 公布版本，2025-05-01 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](济南市地方立法条例.lean#L13)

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

### [济南市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713)

索引公布日 2017-03-29，施行日 2017-05-01。

> 第十六条　村庄规划的强制性内容包括：禁止和限制建设的地域范围，规划建设用地规模，交通设施、基础设施和公共服务设施用地，自然与历史文化遗产保护等。

[第 16 条 · 全文 · 查看 Lean 形式化](济南市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。村庄规划强制内容包含限禁建范围、用地规模、设施用地和遗产保护。 -/
def villagePlanMandatory16 (prohibitionAndRestrictions landScale facilityLand naturalAndCulturalHeritage : Bool) : Bool := prohibitionAndRestrictions && landScale && facilityLand && naturalAndCulturalHeritage
theorem villagePlanMandatory16Positive : villagePlanMandatory16 true true true true = true := rfl
example : villagePlanMandatory16 true true true true = true := rfl
example : villagePlanMandatory16 true false true true = false := rfl
```

</details>

> 第二十一条　修建性详细规划内容包括：建设条件分析、空间布局、日照分析、景观设计、交通组织方案和设计、市政工程管线规划设计、管线综合和竖向规划设计等。

[第 21 条 · 全文 · 查看 Lean 形式化](济南市城乡规划条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。修建性详规包括条件分析、布局日照景观、交通和管线及竖向设计。 -/
def detailedConstructionPlanning21 (conditions layout daylight landscape traffic utilities verticalDesign : Bool) : Bool := conditions && layout && daylight && landscape && traffic && utilities && verticalDesign
theorem detailedConstructionPlanning21Positive : detailedConstructionPlanning21 true true true true true true true = true := rfl
example : detailedConstructionPlanning21 true true true true true true true = true := rfl
example : detailedConstructionPlanning21 true true false true true true true = false := rfl
```

</details>

> 第九十七条　本条例规定的行政机关实施行政审批管理的期限以工作日计算，不含法定节假日。本条例规定的公示公告期限，按照自然日连续计算。

[第 97 条 · 全文 · 查看 Lean 形式化](济南市城乡规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。审批期限以工作日计，公示公告以连续自然日计。 -/
def statutoryDayCounts97 (approvalDeadline workingDay legalHoliday : Bool) : Bool :=
  !approvalDeadline || (workingDay && !legalHoliday)
theorem noticeCountsHoliday97 : statutoryDayCounts97 false false true = true := rfl
example : statutoryDayCounts97 true true false = true := rfl
example : statutoryDayCounts97 true false true = false := rfl
```

</details>

### [济南市城市公共交通条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212)

索引公布日 2013-11-29。

> 第三十三条　严禁携带易燃、易爆、有毒、放射性、腐蚀性等危险物品进入运营车辆和站台。

[第 33 条 · 全文 · 查看 Lean 形式化](济南市城市公共交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。运营车辆和站台禁止携带法定危险品进入。 -/
def transitHazardousItemBan33 (carriesDangerousItem operatingVehicle platform : Bool) : Bool := carriesDangerousItem && (operatingVehicle || platform)
theorem transitHazardousItemBan33Positive : transitHazardousItemBan33 true false true = true := rfl
example : transitHazardousItemBan33 true false true = true := rfl
example : transitHazardousItemBan33 false false true = false := rfl
```

</details>

### [济南市城市市容管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第三条　本市城市市容管理工作实行统一领导、分级负责、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。管理工作实行统一领导、分级负责、公众参与和社会监督。 -/
def coversPrinciples (unified tiered participation oversight : Bool) : Bool :=
  unified && tiered && participation && oversight
theorem publicOversightRequired : coversPrinciples true true true false = false := by decide
example : coversPrinciples true true true true = true := by decide
example : coversPrinciples true false true true = false := by decide
```

</details>

> 第六条　任何单位和个人都有享受良好城市市容的权利，同时负有维护城市市容的义务；对违反城市市容管理规定的行为有权进行劝阻和举报。

[第 6 条 · 劝阻及举报权 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻及举报权。单位及个人可对违反市容管理规定的行为劝阻及举报。 -/
inductive AppearanceAction where
  | discourage | report
def hasAppearanceRight (violation : Bool) : AppearanceAction → Bool
  | .discourage | .report => violation
theorem violationMayBeReported : hasAppearanceRight true .report = true := by decide
example : hasAppearanceRight true .discourage = true := by decide
example : hasAppearanceRight false .report = false := by decide
```

</details>

> 第十一条　城市市容维护责任人应当按照本条例规定和城市容貌标准做好城市市容维护工作，对在责任范围内发生的损害城市市容的行为，应当予以劝阻、制止，并可以要求城市管理部门依法处理。

[第 11 条 · 责任范围内的行为 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任范围内的行为。责任人应劝阻并制止责任范围内损害市容的行为。 -/
def mustDiscourageAndStop (withinArea damagesAppearance : Bool) : Bool :=
  withinArea && damagesAppearance
theorem dutyForDamageInArea : mustDiscourageAndStop true true = true := by decide
example : mustDiscourageAndStop true true = true := by decide
example : mustDiscourageAndStop false true = false := by decide
```

</details>

> 第十九条　封闭临街建筑物阳台、平台、外走廊的，不得超出原建筑设计外沿，外形、规格、色彩等应当符合城市容貌标准。

[第 19 条 · 临街建筑封闭条件 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街建筑封闭条件。封闭工程不得超出原设计外沿且应符合城市容貌标准。 -/
def enclosureConforms (beyondOriginalEdge meetsAppearanceStandard : Bool) : Bool :=
  !beyondOriginalEdge && meetsAppearanceStandard
theorem originalEdgeRequired : enclosureConforms true true = false := by decide
example : enclosureConforms false true = true := by decide
example : enclosureConforms false false = false := by decide
```

</details>

> 第三十九条　景观照明用电免交用电增容费，其运行电费按照居民生活用电价格计收。

[第 39 条 · 景观照明价格 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景观照明价格。景观照明免增容费，运行电费按居民生活用电价格计收。 -/
def landscapeBillingConforms (capacityFeeCharged residentialRate : Bool) : Bool :=
  !capacityFeeCharged && residentialRate
theorem landscapeLightingResidentialRate : landscapeBillingConforms false false = false := by decide
example : landscapeBillingConforms false true = true := by decide
example : landscapeBillingConforms true true = false := by decide
```

</details>

> 第五十四条　鼓励单位和个人开展城市市容维护志愿服务活动，或者为志愿服务活动提供人员、技术、资金支持。

[第 54 条 · 志愿服务鼓励方式 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务鼓励方式。鼓励直接开展服务或提供人员、技术、资金支持。 -/
def isEncouraged (service personnel technical funding : Bool) : Bool :=
  service || personnel || technical || funding
theorem technicalSupportEncouraged : isEncouraged false false true false = true := by decide
example : isEncouraged true false false false = true := by decide
example : isEncouraged false false false false = false := by decide
```

</details>

> 第六十二条　凡不符合城市容貌标准的建（构）筑物或者设施，由市城市管理主管部门会同市自然资源和规划主管部门责令有关单位和个人限期改造或者拆除；逾期未改造或者拆除的依法予以处理。

[第 62 条 · 逾期处理 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期处理。不符合标准的建构筑物或设施，在所责令期限届满仍未改造或拆除时依法处理。 -/
def triggersFollowUp (nonconforming deadlinePassed remodeled removed : Bool) : Bool :=
  nonconforming && deadlinePassed && !remodeled && !removed
theorem overdueUncorrectedTriggersHandling : triggersFollowUp true true false false = true := by decide
example : triggersFollowUp true true false false = true := by decide
example : triggersFollowUp true true true false = false := by decide
```

</details>

> 第六十五条　县参照本条例执行。

[第 65 条 · 县参照执行 · 查看 Lean 形式化](济南市城市市容管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县参照执行。条例对县规定参照执行。 -/
inductive JurisdictionKind where
  | county | urbanDistrict
def appliesByArticle65Reference : JurisdictionKind → Bool
  | .county => true
  | .urbanDistrict => false
theorem countyCoveredByReference : appliesByArticle65Reference .county = true := by decide
example : appliesByArticle65Reference .county = true := by decide
example : appliesByArticle65Reference .urbanDistrict = false := by decide
```

</details>

### [济南市城市建设档案管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea)

索引公布日 2014-09-26。

> 第六条　城建档案管理机构应当接收、收集下列城建档案:
> （一）各类城市建设工程档案:
> 1.工业、民用建筑工程；
> 2.市政基础设施工程；
> 3.公用基础设施工程；
> 4.城市交通基础设施工程；
> 5.园林绿化、风景名胜建设工程；
> 6.市容环境卫生设施建设工程；
> 7.城市防洪、抗震和环境保护、人防工程；
> 8.军事工程档案资料中，除军事禁区和军事管理区以外的穿越市区的地下管线走向和有关隐蔽工程的位置图；
> 9．其他具有保存价值的城市建设工程档案；
> （二）城乡规划、城乡建设、城市管理、市政公用、园林绿化等城市建设各专业管理部门形成的，具有永久保存价值的业务管理和技术档案；
> （三）有关城市规划、建设和管理的政策、法规、计划、科学研究成果以及城市建设历史等方面的基础资料。

[第 6 条 · 第一项第1至6目和第9目、第二项及第三项 · 查看 Lean 形式化](济南市城市建设档案管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项第1至6目和第9目、第二项及第三项。城建档案管理机构应接收、收集所列工程档案、具有永久保存价值的专业管理档案及有关基础资料。 -/
inductive ArchiveCategory where
  | industrialOrCivilBuilding | municipalInfrastructure | publicUtilityInfrastructure
  | urbanTransportInfrastructure | landscapingOrScenicConstruction | sanitationFacility
  | otherConstruction | professionalManagement | backgroundMaterial
  deriving DecidableEq

def mustCollectArchive (category : ArchiveCategory) (hasRetentionValue permanentValue : Bool) : Bool :=
  match category with
  | .otherConstruction => hasRetentionValue
  | .professionalManagement => permanentValue
  | _ => true

theorem professionalArchivesRequirePermanentValue (retention permanent : Bool) :
    mustCollectArchive .professionalManagement retention permanent = permanent := rfl

example : mustCollectArchive .urbanTransportInfrastructure false false = true := by decide
example : mustCollectArchive .professionalManagement true false = false := by decide
example : mustCollectArchive .otherConstruction false true = false := by decide
```

</details>

### [济南市城市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第二十九条　除下列工程外，特别保护区内不得进行其他建设活动：
> （一）市政公用、交通、绿化、环境卫生、人民防空、水利等公共设施的新建、改建、扩建或者拆除工程，及其应急抢修建设；
> （二）特别保护区划定前已经取得规划许可的建设工程及已有的建（构）筑物的改建、扩建或者拆除工程；
> （三）与城市轨道交通相关的工程建设。

[第 29 条 · 全文 · 查看 Lean 形式化](济南市城市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。特殊保护区禁止其余建设，公共设施工程、已有许可或建筑改扩拆及轨道相关工程除外。 -/
def railSpecialZoneBan29 (specialZone construction publicFacilitiesOrEmergency priorPermitOrExistingModification railProject : Bool) : Bool := specialZone && construction && !(publicFacilitiesOrEmergency || priorPermitOrExistingModification || railProject)
theorem railSpecialZoneBan29Positive : railSpecialZoneBan29 true true false false false = true := rfl
example : railSpecialZoneBan29 true true false false false = true := rfl
example : railSpecialZoneBan29 true true false false true = false := rfl
```

</details>

### [济南市城市集中供热管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3)

索引公布日 2010-11-25。

> 第三十一条　热用户的采暖价格和蒸汽价格按照"成本+税金+微利"的原则实行分类定价，由物价部门依据《中华人民共和国价格法》的有关规定核定并公布执行。

[第 31 条 · 全文 · 查看 Lean 形式化](济南市城市集中供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。热价汽价按成本税金微利分类定价，物价部门依法核定公布。 -/
def heatPriceProcess31 (heatingPrice steamPrice costTaxSmallProfit classification competentPriceAuthority announced : Bool) : Bool := (heatingPrice || steamPrice) && costTaxSmallProfit && classification && competentPriceAuthority && announced
theorem heatPriceProcess31Positive : heatPriceProcess31 false true true true true true = true := rfl
example : heatPriceProcess31 false true true true true true = true := rfl
example : heatPriceProcess31 false true true true true false = false := rfl
```

</details>

### [济南市实施《中华人民共和国红十字会法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb)

索引公布日 2010-11-25。

> 第一条　根据《中华人民共和国红十字会法》，结合本市实际，制定本办法。

[第 1 条 · 制定依据及本市实际 · 查看 Lean 形式化](济南市实施《中华人民共和国红十字会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据及本市实际。该细则条文列明红十字会法为制定依据，并结合本市实际。 -/
def localLegislativeBasis (basedOnRedCrossLaw : Bool) (reflectsLocalConditions : Bool) : Prop :=
  basedOnRedCrossLaw = true ∧ reflectsLocalConditions = true

theorem localLegislativeBasisCharacterization (basedOnRedCrossLaw : Bool) (reflectsLocalConditions : Bool) :
    localLegislativeBasis basedOnRedCrossLaw reflectsLocalConditions ↔ basedOnRedCrossLaw = true ∧ reflectsLocalConditions = true := by
  rfl

example : localLegislativeBasis true true := by
  unfold localLegislativeBasis
  decide

example : ¬ localLegislativeBasis true false := by
  unfold localLegislativeBasis
  decide
```

</details>

> 第二条　市、县（市、区）红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体。

[第 2 条 · 地方组织的行政层级 · 查看 Lean 形式化](济南市实施《中华人民共和国红十字会法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方组织的行政层级。选取市级与县级两类红十字会作为中国红十字会地方组织。 -/
def localRedCrossTier (municipalTier : Bool) (countyTier : Bool) : Prop :=
  municipalTier = true ∨ countyTier = true

theorem localRedCrossTierCharacterization (municipalTier : Bool) (countyTier : Bool) :
    localRedCrossTier municipalTier countyTier ↔ municipalTier = true ∨ countyTier = true := by
  rfl

example : localRedCrossTier false true := by
  unfold localRedCrossTier
  decide

example : ¬ localRedCrossTier false false := by
  unfold localRedCrossTier
  decide
```

</details>

> 第三条　本市红十字会发扬人道主义精神，保护人的生命和健康，为促进和平进步事业服务。

[第 3 条 · 人道主义及和平进步宗旨 · 查看 Lean 形式化](济南市实施《中华人民共和国红十字会法》办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人道主义及和平进步宗旨。条文列明发扬人道主义精神及服务和平进步事业。 -/
def humanitarianPurposes (promotesHumanitarianSpirit : Bool) (servesPeaceAndProgress : Bool) : Prop :=
  promotesHumanitarianSpirit = true ∧ servesPeaceAndProgress = true

theorem humanitarianPurposesCharacterization (promotesHumanitarianSpirit : Bool) (servesPeaceAndProgress : Bool) :
    humanitarianPurposes promotesHumanitarianSpirit servesPeaceAndProgress ↔ promotesHumanitarianSpirit = true ∧ servesPeaceAndProgress = true := by
  rfl

example : humanitarianPurposes true true := by
  unfold humanitarianPurposes
  decide

example : ¬ humanitarianPurposes true false := by
  unfold humanitarianPurposes
  decide
```

</details>

> 第八条　市红十字会积极发展同国（境）内、外地方红十字和红新月组织的友好合作关系。

[第 8 条 · 友好合作对象 · 查看 Lean 形式化](济南市实施《中华人民共和国红十字会法》办法.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 友好合作对象。市红十字会的合作对象包含境内外地方红十字与红新月组织。 -/
def friendlyCooperationPartner (localRedCrossOrganization : Bool) (localRedCrescentOrganization : Bool) : Prop :=
  localRedCrossOrganization = true ∨ localRedCrescentOrganization = true

theorem friendlyCooperationPartnerCharacterization (localRedCrossOrganization : Bool) (localRedCrescentOrganization : Bool) :
    friendlyCooperationPartner localRedCrossOrganization localRedCrescentOrganization ↔ localRedCrossOrganization = true ∨ localRedCrescentOrganization = true := by
  rfl

example : friendlyCooperationPartner false true := by
  unfold friendlyCooperationPartner
  decide

example : ¬ friendlyCooperationPartner false false := by
  unfold friendlyCooperationPartner
  decide
```

</details>

> 第十条　本市红十字会经费的主要来源：
> （一）红十字会会员缴纳的会费；
> （二）接受国内外组织和个人捐赠的款物；
> （三）红十字会的动产和不动产收入；
> （四）同级人民政府的拨款。

[第 10 条 · 会费及同级政府拨款 · 查看 Lean 形式化](济南市实施《中华人民共和国红十字会法》办法.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会费及同级政府拨款。从列举来源中取会费和同级政府拨款两项。 -/
def duesOrGovernmentFunding (memberDues : Bool) (sameLevelGovernmentFunding : Bool) : Prop :=
  memberDues = true ∨ sameLevelGovernmentFunding = true

theorem duesOrGovernmentFundingCharacterization (memberDues : Bool) (sameLevelGovernmentFunding : Bool) :
    duesOrGovernmentFunding memberDues sameLevelGovernmentFunding ↔ memberDues = true ∨ sameLevelGovernmentFunding = true := by
  rfl

example : duesOrGovernmentFunding false true := by
  unfold duesOrGovernmentFunding
  decide

example : ¬ duesOrGovernmentFunding false false := by
  unfold duesOrGovernmentFunding
  decide
```

</details>

> 第十七条　在自然灾害和突发事件中，标有红十字标志执行救助任务的交通、运输工具，通过收费的道路、桥梁、渡口等交通设施时，免交费用，并优先通行；佩戴红十字标志执行救助任务的人员，免费优先使用公用通讯工具。

[第 17 条 · 救助交通运输工具通行待遇条件 · 查看 Lean 形式化](济南市实施《中华人民共和国红十字会法》办法.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助交通运输工具通行待遇条件。在自然灾害或突发事件背景下，通过收费设施的交通运输工具须具有红十字标志并执行救助任务。 -/
def reliefVehiclePassage (hasRedCrossMark : Bool) (onReliefAssignment : Bool) : Prop :=
  hasRedCrossMark = true ∧ onReliefAssignment = true

theorem reliefVehiclePassageCharacterization (hasRedCrossMark : Bool) (onReliefAssignment : Bool) :
    reliefVehiclePassage hasRedCrossMark onReliefAssignment ↔ hasRedCrossMark = true ∧ onReliefAssignment = true := by
  rfl

example : reliefVehiclePassage true true := by
  unfold reliefVehiclePassage
  decide

example : ¬ reliefVehiclePassage true false := by
  unfold reliefVehiclePassage
  decide
```

</details>

> 第二十条　对红十字工作做出显著成绩的先进集体和先进会员、志愿工作者，由市红十字会给予表彰。
> 对本市红十字救助事业和其他人道主义服务活动做出重大贡献者，由市红十字会授予荣誉会员称号，并颁发证书、证章。

[第 20 条 · 荣誉会员授予的贡献条件 · 查看 Lean 形式化](济南市实施《中华人民共和国红十字会法》办法.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 荣誉会员授予的贡献条件。重大贡献可以针对本市红十字救助事业或其他人道主义服务活动。 -/
def honoraryMembershipContribution (majorReliefContribution : Bool) (majorHumanitarianContribution : Bool) : Prop :=
  majorReliefContribution = true ∨ majorHumanitarianContribution = true

theorem honoraryMembershipContributionCharacterization (majorReliefContribution : Bool) (majorHumanitarianContribution : Bool) :
    honoraryMembershipContribution majorReliefContribution majorHumanitarianContribution ↔ majorReliefContribution = true ∨ majorHumanitarianContribution = true := by
  rfl

example : honoraryMembershipContribution false true := by
  unfold honoraryMembershipContribution
  decide

example : ¬ honoraryMembershipContribution false false := by
  unfold honoraryMembershipContribution
  decide
```

</details>

### [济南市山体保护办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6)

索引公布日 2017-12-01，施行日 2018-05-01。

> 第十一条　山体保护规划主要内容包括：山体现状，保护原则、目标和主要任务，重点保护名录及保护控制线，一般保护名录及山体保护范围，管控措施。

[第 11 条 · 全文 · 查看 Lean 形式化](济南市山体保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。山体保护规划包含现状、目标、重点和一般范围及管控措施。 -/
def mountainPlanContents11 (mountainStatus principlesGoalsTasks keyListAndControlLines generalListAndExtent governanceMeasures : Bool) : Bool := mountainStatus && principlesGoalsTasks && keyListAndControlLines && generalListAndExtent && governanceMeasures
theorem mountainPlanContents11Positive : mountainPlanContents11 true true true true true = true := rfl
example : mountainPlanContents11 true true true true true = true := rfl
example : mountainPlanContents11 true true true false true = false := rfl
```

</details>

> 第三十六条　本办法规定的县、区人民政府职责适用于济南高新区管委会、济南市南部山区管委会。

[第 36 条 · 全文 · 查看 Lean 形式化](济南市山体保护办法.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。县区职责同样适用于高新区及南部山区管委会。 -/
def countyMountainDutiesExtend36 (countyDistrictDuty highTechCommittee southernMountainsCommittee : Bool) : Bool := countyDistrictDuty && (highTechCommittee || southernMountainsCommittee)
theorem countyMountainDutiesExtend36Positive : countyMountainDutiesExtend36 true false true = true := rfl
example : countyMountainDutiesExtend36 true false true = true := rfl
example : countyMountainDutiesExtend36 false false true = false := rfl
```

</details>

### [济南市工会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2)

索引公布日 2005-11-25。

> 第五条　维护职工的合法权益是工会的基本职责。

[第 5 条 · 工会基本职责 · 查看 Lean 形式化](济南市工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会基本职责。将维护职工合法权益列为工会的基本职责。 -/
inductive UnionWork where
  | protectLawfulEmployeeRights | organizeStaffRecreation

def establishesBasicDuty : UnionWork → Bool
  | .protectLawfulEmployeeRights => true
  | .organizeStaffRecreation => false

theorem employeeRightsAreBasicDuty :
    establishesBasicDuty .protectLawfulEmployeeRights = true := by rfl

example : establishesBasicDuty .protectLawfulEmployeeRights = true := by decide
example : establishesBasicDuty .organizeStaffRecreation = false := by decide
```

</details>

> 第二十条　工会代表职工与用人单位就涉及劳动用工、劳动报酬、工作时间、休息休假、保险福利、劳动安全与卫生、奖惩、裁员、职工培训等事项进行平等协商，签订集体合同和工资集体协议，并对执行情况进行监督。
> 区域性、行业性工会代表职工与相应的企业组织或者企业代表进行平等协商，签订区域性、行业性集体合同和工资集体协议，并对执行情况进行监督。

[第 20 条 · 集体协商与监督 · 查看 Lean 形式化](济南市工会条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体协商与监督。区分用人单位协商和区域、行业协商的适格对方，并检查平等协商、代表职工、签订两类协议及执行监督。 -/
inductive BargainingLevel where
  | workplace | regional | industry

inductive BargainingParty where
  | employer | enterpriseOrganization | enterpriseRepresentative

def eligibleCounterparty : BargainingLevel → BargainingParty → Bool
  | .workplace, .employer => true
  | .regional, .enterpriseOrganization | .regional, .enterpriseRepresentative => true
  | .industry, .enterpriseOrganization | .industry, .enterpriseRepresentative => true
  | _, _ => false

structure BargainingRecord where
  representsWorkers : Bool
  equalNegotiation : Bool
  collectiveContract : Bool
  collectiveWageAgreement : Bool
  monitorsExecution : Bool

def collectiveProcessComplete (level : BargainingLevel) (party : BargainingParty)
    (record : BargainingRecord) : Bool :=
  eligibleCounterparty level party && record.representsWorkers && record.equalNegotiation &&
    record.collectiveContract && record.collectiveWageAgreement && record.monitorsExecution

theorem collectiveProcessRequiresOversight (level : BargainingLevel) (party : BargainingParty)
    (rep equal contract wage : Bool) :
    collectiveProcessComplete level party ⟨rep, equal, contract, wage, false⟩ = false := by
  simp [collectiveProcessComplete]

example : collectiveProcessComplete .regional .enterpriseRepresentative
    ⟨true, true, true, true, true⟩ = true := by decide
example : collectiveProcessComplete .workplace .enterpriseOrganization
    ⟨true, true, true, true, true⟩ = false := by decide
```

</details>

> 第三十二条　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作。

[第 32 条 · 政府委托的劳模和先进人员工作 · 查看 Lean 形式化](济南市工会条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府委托的劳模和先进人员工作。在政府委托下，模型覆盖工会与有关部门共同行使的评选、表彰、培养、管理。 -/
inductive RecognitionTask where
  | select | commend | cultivate | manage

def jointRecognitionWorkRequired (delegatedByGovernment : Bool) (_task : RecognitionTask) :
    Bool := delegatedByGovernment

theorem jointWorkRequiresDelegation (task : RecognitionTask) :
    jointRecognitionWorkRequired false task = false := by rfl

example : jointRecognitionWorkRequired true .commend = true := by decide
example : jointRecognitionWorkRequired false .manage = false := by decide
```

</details>

> 第三十八条　破产企业工会所有的财产不属于破产财产，不参加破产财产分配，由上一级工会与企业工会共同清理后移交上一级工会。破产企业欠拨的工会经费依法列入企业破产清偿序列，清偿的经费按有关规定上缴上级工会。

[第 38 条 · 破产企业工会财产与欠拨经费 · 查看 Lean 形式化](济南市工会条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破产企业工会财产与欠拨经费。分别记录工会自有财产的归属、分配、清理、移交，以及欠拨经费的清偿和上缴。 -/
inductive UnionResource where
  | unionOwnedProperty | unpaidUnionDues

structure InsolvencyTreatment where
  estateProperty : Bool
  distributedAsEstate : Bool
  jointInventory : Bool
  handoverToNextHigherUnion : Bool
  claimInSettlementSequence : Bool
  paidAmountsRemittedAsPrescribed : Bool

def unionResourceTreatment : UnionResource → InsolvencyTreatment
  | .unionOwnedProperty => ⟨false, false, true, true, false, false⟩
  | .unpaidUnionDues => ⟨false, false, false, false, true, true⟩

theorem unionAssetsAndArrearsFollowDifferentRules :
    (unionResourceTreatment .unionOwnedProperty).distributedAsEstate = false ∧
    (unionResourceTreatment .unpaidUnionDues).claimInSettlementSequence = true :=
  ⟨rfl, rfl⟩

example : (unionResourceTreatment .unionOwnedProperty).jointInventory = true := by decide
example : (unionResourceTreatment .unionOwnedProperty).estateProperty = false := by decide
```

</details>

> 第三十九条　县级以上地方各级总工会的离休、退休人员的待遇与国家机关工作人员同等对待。

[第 39 条 · 离退休待遇 · 查看 Lean 形式化](济南市工会条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离退休待遇。按地方总工会级别和人员类别检查本条同等待遇的适用范围。 -/
inductive PersonnelStatus where
  | veteranRetiree | retiree | active

def receivesGovernmentStaffParity (atLeastCountyLevel : Bool) : PersonnelStatus → Bool
  | .veteranRetiree | .retiree => atLeastCountyLevel
  | .active => false

theorem countyAndAboveRetireesReceiveParity :
    receivesGovernmentStaffParity true .veteranRetiree = true ∧
    receivesGovernmentStaffParity true .retiree = true := ⟨rfl, rfl⟩

example : receivesGovernmentStaffParity true .veteranRetiree = true := by decide
example : receivesGovernmentStaffParity false .retiree = false := by decide
```

</details>

### [济南市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d)

索引公布日 2006-07-28。

> 第十一条　未成年人申请加入志愿服务组织成为志愿者，需经其监护人同意。
> 未成年人参加志愿服务活动需经其监护人同意，并在成年人的指导下进行。

[第 11 条 · 参加活动规则 · 查看 Lean 形式化](济南市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参加活动规则。未成年人加入须监护人同意，参加活动还须成人指导。 -/
def minorVolunteerActivity11 (minor guardianConsent adultGuidance : Bool) : Bool := minor && guardianConsent && adultGuidance
theorem minorVolunteerActivity11Positive : minorVolunteerActivity11 true true true = true := rfl
example : minorVolunteerActivity11 true true true = true := rfl
example : minorVolunteerActivity11 true true false = false := rfl
```

</details>

> 第十八条　志愿服务主要包括帮残助弱、扶贫济困、支教助学、环境资源保护、抢险救灾、救死扶伤、治安防范、法律援助、社区服务和大型社会活动等服务。

[第 18 条 · 全文 · 查看 Lean 形式化](济南市志愿服务条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。志愿服务主要涵盖帮扶、教育、环保、救灾、治安、法援及社区大型活动。 -/
def volunteeringFields18 (volunteering aidAndPoverty education environmental rescue publicSafety legalAid communityOrMajorEvent : Bool) : Bool := volunteering && (aidAndPoverty || education || environmental || rescue || publicSafety || legalAid || communityOrMajorEvent)
theorem volunteeringFields18Positive : volunteeringFields18 true false false false false false true false = true := rfl
example : volunteeringFields18 true false false false false false true false = true := rfl
example : volunteeringFields18 false false false false false false true false = false := rfl
```

</details>

> 第二十条　志愿服务组织根据申请人的申请和实际情况，经确认后提供力所能及的志愿服务；不能提供志愿服务的，及时答复申请人。

[第 20 条 · 全文 · 查看 Lean 形式化](济南市志愿服务条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。组织审核申请，确认后力所能及提供服务，不能提供时及时答复。 -/
def volunteerApplicationResponse20 (organization application circumstancesReviewed confirmedAndCanServe cannotServeAndTimelyReply : Bool) : Bool := organization && application && circumstancesReviewed && (confirmedAndCanServe || cannotServeAndTimelyReply)
theorem volunteerApplicationResponse20Positive : volunteerApplicationResponse20 true true true false true = true := rfl
example : volunteerApplicationResponse20 true true true false true = true := rfl
example : volunteerApplicationResponse20 true true true false false = false := rfl
```

</details>

### [济南市房屋登记条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2)

索引公布日 2009-01-08。

> 第三条　房屋登记簿是房屋权利归属和内容的根据。

[第 3 条 · 权利依据 · 查看 Lean 形式化](济南市房屋登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 权利依据。以登记簿记载确定权利归属及内容 -/
def titleMatchesBook (bookOwner bookContent statedOwner statedContent : Nat) : Bool :=
  bookOwner == statedOwner && bookContent == statedContent

theorem registrationBasis (o c s t : Nat) :
    titleMatchesBook o c s t = true ↔ o = s ∧ c = t := by
  simp [titleMatchesBook, Bool.and_eq_true]

example : titleMatchesBook 1 2 1 2 = true := by decide
example : titleMatchesBook 1 2 1 3 = false := by decide
```

</details>

> 第十九条　房屋所有权证、房屋他项权证和登记证明是权利人享有房屋权利的证明，记载的事项应当与房屋登记簿一致；记载不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。

[第 19 条 · 记载一致及冲突处理 · 查看 Lean 形式化](济南市房屋登记条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 记载一致及冲突处理。证明记载应当与登记簿一致，冲突时有确错证据才排除登记簿优先规则 -/
def certificateRecordConsistent (bookRecord certificateRecord : Nat) : Bool :=
  bookRecord == certificateRecord

def bookControlsConflict (consistent provenBookError : Bool) : Bool :=
  !consistent && !provenBookError

theorem bookPrevails (consistent error : Bool) :
    bookControlsConflict consistent error = true ↔ consistent = false ∧ error = false := by
  cases consistent <;> cases error <;> decide

example : bookControlsConflict (certificateRecordConsistent 1 2) false = true := by decide
example : bookControlsConflict (certificateRecordConsistent 1 2) true = false := by decide
```

</details>

> 第三十三条　申请集体土地上房屋所有权转移登记，受让人不属于该房屋所在地农村集体经济组织成员或者村民的，除法律、法规另有规定外，房屋登记机构不予办理。

[第 33 条 · 集体土地房屋所有权转移登记 · 查看 Lean 形式化](济南市房屋登记条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体土地房屋所有权转移登记。受让人既非当地成员又非当地村民且无法定例外时不予办理 -/
def mustRefuseCollectiveTransfer (member villager statutoryException : Bool) : Bool :=
  !(member || villager || statutoryException)

theorem refuseTransfer (m v e : Bool) :
    mustRefuseCollectiveTransfer m v e = true ↔ m = false ∧ v = false ∧ e = false := by
  cases m <;> cases v <;> cases e <;> decide

example : mustRefuseCollectiveTransfer false false false = true := by decide
example : mustRefuseCollectiveTransfer false true false = false := by decide
example : mustRefuseCollectiveTransfer false false true = false := by decide
```

</details>

### [济南市机动车和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第十六条　在物流园、产业园、工业园、大型商业购物中心、农贸批发市场等物流集散地建设集中式充电桩和快速充电桩，为物流配送新能源机动车在城市通行提供便利。

[第 16 条 · 全文 · 查看 Lean 形式化](济南市机动车和非道路移动机械排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。物流集散地建设集中并快速充电设施便利新能源配送。 -/
def logisticsChargingSite16 (logisticsHub centralizedCharging rapidCharging supportsNewEnergyDistribution : Bool) : Bool := logisticsHub && centralizedCharging && rapidCharging && supportsNewEnergyDistribution
theorem logisticsChargingSite16Positive : logisticsChargingSite16 true true true true = true := rfl
example : logisticsChargingSite16 true true true true = true := rfl
example : logisticsChargingSite16 true false true true = false := rfl
```

</details>

### [济南市村集体财务管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4)

索引公布日 2000-12-22。

> 第三十一条　民主理财小组的职责
> （一）检查监督村集体财务计划的执行情况；
> （二）检查监督财会人员执行财务制度的情况；
> （三）检查监督村集体资金及物资管理的情况；
> （四）检查监督财务公开情况，听取和反映村民对财务管理工作的意见和建议；
> （五）检查农业承包合同及其他经济合同的执行情况。

[第 31 条 · 全文 · 查看 Lean 形式化](济南市村集体财务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。民主理财小组检查计划财制资产公开及合同，听取反映村民意见。 -/
def villageFinanceOversight31 (democraticFinanceGroup checksPlan accountingCompliance assets disclosuresAndFeedback contracts : Bool) : Bool := democraticFinanceGroup && (checksPlan || accountingCompliance || assets || disclosuresAndFeedback || contracts)
theorem villageFinanceOversight31Positive : villageFinanceOversight31 true false false false true false = true := rfl
example : villageFinanceOversight31 true false false false true false = true := rfl
example : villageFinanceOversight31 false false false false true false = false := rfl
```

</details>

### [济南市档案管理若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9)

索引公布日 2000-10-26。

> 第二条　本市行政区域内的单位和个人，均应遵守本规定。

[第 2 条 · 适用对象 · 查看 Lean 形式化](济南市档案管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用对象。本市行政区域的单位与个人均须遵守。 -/
inductive SubjectKind where
  | organization | individual
def mustComply (inCity : Bool) : SubjectKind → Bool
  | .organization | .individual => inCity
theorem localIndividualCovered : mustComply true .individual = true := by decide
example : mustComply true .organization = true := by decide
example : mustComply false .individual = false := by decide
```

</details>

> 第十六条　对有重要价值的档案史料，综合档案馆可以根据其价值征购或者收购，其费用由同级财政在预算内列支。
> 征购、收购和接受捐赠的档案史料归国家所有。

[第 16 条 · 档案史料所有权 · 查看 Lean 形式化](济南市档案管理若干规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案史料所有权。征购、收购、接受捐赠的档案史料归国家所有。 -/
inductive ArchiveTransfer where
  | requisitionPurchase | purchase | acceptedDonation | temporaryCustody
def stateOwnedByTransfer : ArchiveTransfer → Bool
  | .requisitionPurchase | .purchase | .acceptedDonation => true
  | .temporaryCustody => false
theorem donatedArchivesStateOwned : stateOwnedByTransfer .acceptedDonation = true := by decide
example : stateOwnedByTransfer .purchase = true := by decide
example : stateOwnedByTransfer .temporaryCustody = false := by decide
```

</details>

### [济南市森林资源保护管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df)

索引公布日 2012-05-31。

> 第七条　国家所有和集体所有的林地、森林、林木，个人使用的林地和所有的林木，由所在地县（市、区）人民政府登记造册，确认所有权或者使用权，发放林权证书。跨县（市、区）行政区域的林地和林木，由市人民政府确权发证。

[第 7 条 · 全条 · 查看 Lean 形式化](济南市森林资源保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。所列林权通常由所在地县级政府登记确认并发证；跨县级行政区域的林地、林木由市政府确权发证。 -/
inductive ForestProperty where
  | forestLand | forest | trees
  deriving DecidableEq

inductive CertifyingGovernment where
  | localCountyLevel | municipal
  deriving DecidableEq

def certifyingGovernment (property : ForestProperty) (crossesCountyBoundary : Bool) :
    CertifyingGovernment :=
  match property with
  | .forestLand | .trees => if crossesCountyBoundary then .municipal else .localCountyLevel
  | .forest => .localCountyLevel

theorem crossCountyLandAndTreesCertifiedByCity :
    certifyingGovernment .forestLand true = .municipal ∧
    certifyingGovernment .trees true = .municipal := by decide

example : certifyingGovernment .forestLand false = .localCountyLevel := by decide
example : certifyingGovernment .forest true ≠ .municipal := by decide
```

</details>

> 第二十三条　森林、林木发生森林检疫病虫害或大面积森林疫情时，市人民政府应划定疫区、保护区，采取紧急除治措施，防止疫情蔓延，做好救灾工作。

[第 23 条 · 市人民政府划定区域的职责 · 查看 Lean 形式化](济南市森林资源保护管理办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府划定区域的职责。出现条文所述任一情形时，市人民政府须划定疫区和保护区。 -/
def satisfiesAreaDesignationRequirement
    (quarantineIncident widespreadIncident affectedAreaDesignated protectionAreaDesignated : Bool) :
    Bool :=
  !(quarantineIncident || widespreadIncident) ||
    (affectedAreaDesignated && protectionAreaDesignated)

theorem eitherForestEmergencyTriggersBothDesignations
    (quarantineIncident widespreadIncident affectedArea protectionArea : Bool)
    (trigger : (quarantineIncident || widespreadIncident) = true) :
    satisfiesAreaDesignationRequirement quarantineIncident widespreadIncident affectedArea
      protectionArea = (affectedArea && protectionArea) := by
  simp [satisfiesAreaDesignationRequirement, trigger]

example : satisfiesAreaDesignationRequirement false true true true = true := by decide
example : satisfiesAreaDesignationRequirement true false true false = false := by decide
```

</details>

### [济南市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467)

索引公布日 2026-07-24，施行日 2026-09-01。

> 第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展，根据《中华人民共和国气象法》《气象灾害防御条例》《山东省气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 减轻灾害损失与保障生命财产立法目的 · 查看 Lean 形式化](济南市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 减轻灾害损失与保障生命财产立法目的。条文并列气象灾害减损和保障人民生命财产安全。 -/
def weatherDisasterPurposes (reducesDisasterLoss : Bool) (protectsLifeAndProperty : Bool) : Prop :=
  reducesDisasterLoss = true ∧ protectsLifeAndProperty = true

theorem weatherDisasterPurposesCharacterization (reducesDisasterLoss : Bool) (protectsLifeAndProperty : Bool) :
    weatherDisasterPurposes reducesDisasterLoss protectsLifeAndProperty ↔ reducesDisasterLoss = true ∧ protectsLifeAndProperty = true := by
  rfl

example : weatherDisasterPurposes true true := by
  unfold weatherDisasterPurposes
  decide

example : ¬ weatherDisasterPurposes true false := by
  unfold weatherDisasterPurposes
  decide
```

</details>

> 第二十二条　市、区县人民政府以及有关部门和单位应当根据本地气象灾害的特点，有针对性地采取下列气象灾害防御措施：
> （一）建立健全农业气象监测预警系统，根据气象灾害演变趋势，采取有效抗旱、防洪排涝、抢收抢种等措施，避免或者减轻高温、干旱、干热风、暴雨、连阴雨等气象灾害对农业生产造成的损失；
> （二）加强公路、铁路、机场、航道、低空航线等能见度监测设施建设，做好交通疏导、调度和防护等准备工作，减轻大雾、沙尘暴等气象灾害对交通安全的影响；
> （三）加强电力、供水、供气、供暖、通信线路等设施的巡查保护，采取除冰融雪、保温加固等准备措施，避免或者减轻暴雪、结（积）冰、寒潮对生产生活的影响；
> （四）加强防护林、避风避险设施等建设，规范高空作业管理，加固或者拆除户外广告牌匾、光伏板、脚手架等悬挂物、搁置物存在安全隐患的有关设施，做好防风、防沙工作。

[第 22 条 · 农业灾害防御两项职责 · 查看 Lean 形式化](济南市气象灾害防御条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业灾害防御两项职责。第一项要求建立健全农业气象监测预警系统并根据趋势采取有效措施。 -/
def agriculturalWeatherDuties (maintainsMonitoringAndWarning : Bool) (actsOnDisasterTrend : Bool) : Prop :=
  maintainsMonitoringAndWarning = true ∧ actsOnDisasterTrend = true

theorem agriculturalWeatherDutiesCharacterization (maintainsMonitoringAndWarning : Bool) (actsOnDisasterTrend : Bool) :
    agriculturalWeatherDuties maintainsMonitoringAndWarning actsOnDisasterTrend ↔ maintainsMonitoringAndWarning = true ∧ actsOnDisasterTrend = true := by
  rfl

example : agriculturalWeatherDuties true true := by
  unfold agriculturalWeatherDuties
  decide

example : ¬ agriculturalWeatherDuties true false := by
  unfold agriculturalWeatherDuties
  decide
```

</details>

> 第三十四条　市、区县人民政府以及有关部门、气象灾害防御重点单位应当根据气象灾害预警信号级别，立即采取防灾避险、应急处置等措施。

[第 34 条 · 按预警级别立即采取措施 · 查看 Lean 形式化](济南市气象灾害防御条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按预警级别立即采取措施。以符合气象灾害预警信号级别和立即采取为条件。 -/
def immediateWarningResponse (matchesWarningLevel : Bool) (actsImmediately : Bool) : Prop :=
  matchesWarningLevel = true ∧ actsImmediately = true

theorem immediateWarningResponseCharacterization (matchesWarningLevel : Bool) (actsImmediately : Bool) :
    immediateWarningResponse matchesWarningLevel actsImmediately ↔ matchesWarningLevel = true ∧ actsImmediately = true := by
  rfl

example : immediateWarningResponse true true := by
  unfold immediateWarningResponse
  decide

example : ¬ immediateWarningResponse true false := by
  unfold immediateWarningResponse
  decide
```

</details>

> 第三十五条　市、区县人民政府以及有关部门根据气象灾害应急处置需要，依法采取下列一项或者多项应急处置措施：
> （一）标明危险区域，关闭或者限制使用易受气象灾害危害的场所；
> （二）组织营救和救治受害人员，转移、疏散、撤离受到灾害威胁的人员并予以妥善安置，对未成年人、老年人、残疾人、孕产期和哺乳期的妇女、需要及时就医的伤病人员等群体优先转移保护，保障基本生活必需品供应；
> （三）实行交通管制、限制人员流动、封闭管理以及其他控制措施；
> （四）决定临时停工、停业、停课；
> （五）立即抢修被损坏的供水、排水、供电、供气、供热、交通、通信以及加油、充电等公共设施；
> （六）启用应急物资储备和应急避难场所，实施医疗救助和卫生防疫；
> （七）采取措施防止发生气象次生、衍生灾害；
> （八）法律、法规规定的其他必要措施。
> 任何单位和个人应当支持和配合当地人民政府、有关部门采取的气象灾害应急处置措施，不得妨碍救助活动。

[第 35 条 · 支持配合及不得妨碍救助 · 查看 Lean 形式化](济南市气象灾害防御条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持配合及不得妨碍救助。第二款同时要求支持配合应急措施和不得妨碍救助。 -/
def publicEmergencyCooperation (supportsAndCooperates : Bool) (doesNotObstructRescue : Bool) : Prop :=
  supportsAndCooperates = true ∧ doesNotObstructRescue = true

theorem publicEmergencyCooperationCharacterization (supportsAndCooperates : Bool) (doesNotObstructRescue : Bool) :
    publicEmergencyCooperation supportsAndCooperates doesNotObstructRescue ↔ supportsAndCooperates = true ∧ doesNotObstructRescue = true := by
  rfl

example : publicEmergencyCooperation true true := by
  unfold publicEmergencyCooperation
  decide

example : ¬ publicEmergencyCooperation true false := by
  unfold publicEmergencyCooperation
  decide
```

</details>

> 第三十六条　大风、台风、暴雨、暴雪、结（积）冰等红色预警信号生效期间，应当立即采取以下措施防灾避险：
> （一）托育机构、幼儿园、学校等应当按照政府有关规定采取停课等措施；对已经到校的学生，可以在做好安全防护工作后，灵活安排教学活动；
> （二）用人单位应当为在岗工作人员提供必要的避险措施；
> （三）城市轨道交通、公共汽车等运营单位应当适时调整、暂停或者取消班次，妥善安置滞留乘客；
> （四）除直接保障社会公众生产生活运行的单位外，其他单位可以采取临时停工、停产、停业等措施。

[第 36 条 · 教育机构按规定采取停课等措施的触发条件 · 查看 Lean 形式化](济南市气象灾害防御条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育机构按规定采取停课等措施的触发条件。第一项以所列红色预警有效及属于该项所列机构为条件。 -/
def educationRedWarningTrigger (listedRedWarningActive : Bool) (coveredEducationInstitution : Bool) : Prop :=
  listedRedWarningActive = true ∧ coveredEducationInstitution = true

theorem educationRedWarningTriggerCharacterization (listedRedWarningActive : Bool) (coveredEducationInstitution : Bool) :
    educationRedWarningTrigger listedRedWarningActive coveredEducationInstitution ↔ listedRedWarningActive = true ∧ coveredEducationInstitution = true := by
  rfl

example : educationRedWarningTrigger true true := by
  unfold educationRedWarningTrigger
  decide

example : ¬ educationRedWarningTrigger true false := by
  unfold educationRedWarningTrigger
  decide
```

</details>

> 第三十七条　台风、大风预警信号生效期间，建筑物、构筑物以及户外广告牌匾、光伏板等室外设施设备的所有人、管理人或者使用人，应当加强安全检查，采取加固等措施，避免搁置物、悬挂物脱落、坠落；建筑工地应当加强防风安全管理，设置必要的警示标识，落实塔机、脚手架、围挡等设施设备安全防范措施。

[第 37 条 · 室外设施相关主体的检查义务触发条件 · 查看 Lean 形式化](济南市气象灾害防御条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室外设施相关主体的检查义务触发条件。台风或大风预警有效时，适用对象包括室外设施设备所有人、管理人或使用人。 -/
def outdoorInspectionTrigger (typhoonOrWindWarningActive : Bool) (responsibleForOutdoorFacility : Bool) : Prop :=
  typhoonOrWindWarningActive = true ∧ responsibleForOutdoorFacility = true

theorem outdoorInspectionTriggerCharacterization (typhoonOrWindWarningActive : Bool) (responsibleForOutdoorFacility : Bool) :
    outdoorInspectionTrigger typhoonOrWindWarningActive responsibleForOutdoorFacility ↔ typhoonOrWindWarningActive = true ∧ responsibleForOutdoorFacility = true := by
  rfl

example : outdoorInspectionTrigger true true := by
  unfold outdoorInspectionTrigger
  decide

example : ¬ outdoorInspectionTrigger true false := by
  unfold outdoorInspectionTrigger
  decide
```

</details>

> 第三十九条　市、区县人民政府以及有关部门应当根据灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害级别或者作出解除气象灾害应急措施的决定，并向社会公布。

[第 39 条 · 须向社会公布的应急决定 · 查看 Lean 形式化](济南市气象灾害防御条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 须向社会公布的应急决定。调整灾害级别或解除气象灾害应急措施的决定均须公布。 -/
def publishWeatherDecision (adjustsDisasterLevel : Bool) (endsEmergencyMeasures : Bool) : Prop :=
  adjustsDisasterLevel = true ∨ endsEmergencyMeasures = true

theorem publishWeatherDecisionCharacterization (adjustsDisasterLevel : Bool) (endsEmergencyMeasures : Bool) :
    publishWeatherDecision adjustsDisasterLevel endsEmergencyMeasures ↔ adjustsDisasterLevel = true ∨ endsEmergencyMeasures = true := by
  rfl

example : publishWeatherDecision false true := by
  unfold publishWeatherDecision
  decide

example : ¬ publishWeatherDecision false false := by
  unfold publishWeatherDecision
  decide
```

</details>

### [济南市水土保持管理办法](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694)

国家库快照版本 ff8080816f21a161016f227cac580694。

> 第十三条　山区、丘陵区、沿黄风沙地区的水土保持林、水源涵养林、防风固沙林只准进行补植抚育和更新性质的采伐。

[第 13 条 · 全文 · 查看 Lean 形式化](济南市水土保持管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举地区的保持林涵养林及防沙林只准采取补植抚育和更新性质采伐。 -/
def limitedConservationFelling13 (mountain hill yellowRiverSandRegion designatedForest replantingTending renewalFelling : Bool) : Bool := (mountain || hill || yellowRiverSandRegion) && designatedForest && (replantingTending || renewalFelling)
theorem limitedConservationFelling13Positive : limitedConservationFelling13 false false true true false true = true := rfl
example : limitedConservationFelling13 false false true true false true = true := rfl
example : limitedConservationFelling13 false false true true false false = false := rfl
```

</details>

### [济南市献血管理若干规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c)

索引公布日 2001-10-28。

> 第十三条　无偿献血的公民享受法律、法规规定的临床用血优惠。
> 在本市无偿献血公民的父母、子女、配偶及配偶的父母在其献血之日起免费享用献血量等量的临床用血。无偿献血累计二千毫升以上（含二千毫升）的公民，本人可以终身免费享用无限量的临床用血。
> 免费享用临床用血的，凭《无偿献血证》、居民身份证、用血结算单据及能证明用血人与献血人之间关系的证件到原采血机构报销用血费用。

[第 13 条 · 献血人本人终身无限量临床用血优惠 · 查看 Lean 形式化](济南市献血管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血人本人终身无限量临床用血优惠。按累计无偿献血毫升数判断本人终身免费享用无限量临床用血的门槛。 -/
def lifetimeUnlimitedBenefit (unpaidDonationMl : Nat) : Bool :=
  decide (2000 ≤ unpaidDonationMl)

theorem lifetimeBenefitAtThreshold : lifetimeUnlimitedBenefit 2000 = true := by
  decide

example : lifetimeUnlimitedBenefit 2200 = true := by decide
example : lifetimeUnlimitedBenefit 1999 = false := by decide
```

</details>

> 第十四条　对符合下列条件之一的，由市、县（市、区）人民政府和红十字会给予表彰和奖励：
> （一）献血总量累计达一千毫升以上的个人；
> （二）在献血宣传、教育、动员和组织的工作中成绩显著的单位和个人；
> （三）连续二年完成年度献血计划的单位；
> （四）为无偿献血事业捐款十万元以上的单位和五万元以上的个人；
> （五）在本市临床用血出现偏型或因重大意外事故等特殊紧急情况急需大量用血时，为抢救伤病人员无偿献血的公民。

[第 14 条 · 无偿献血事业捐款表彰奖励 · 查看 Lean 形式化](济南市献血管理若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血事业捐款表彰奖励。按捐款主体分别判断其为无偿献血事业捐款的金额是否符合第四项。 -/
def qualifiesForDonationAward (isUnit : Bool) (donatedYuan : Nat) : Bool :=
  decide ((if isUnit then 100000 else 50000) ≤ donatedYuan)

theorem unitAwardAtThreshold : qualifiesForDonationAward true 100000 = true := by
  decide

example : qualifiesForDonationAward false 50000 = true := by decide
example : qualifiesForDonationAward true 99999 = false := by decide
example : qualifiesForDonationAward false 49999 = false := by decide
```

</details>

### [济南市电动自行车消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45)

索引公布日 2025-08-01，施行日 2025-10-01。

> 第三条　电动自行车消防安全管理工作应当坚持注重安全、标本兼治，公众参与、综合治理，服务群众、便民利民的原则。

[第 3 条 · 消防管理行政原则 · 查看 Lean 形式化](济南市电动自行车消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防管理行政原则。管理同时体现安全与标本兼治、公众参与与综合治理、服务群众与便民利民 -/
def satisfiesFireManagementPrinciples (safety rootAndSymptoms participation coordination
    service convenience : Bool) : Bool :=
  safety && rootAndSymptoms && participation && coordination && service && convenience

theorem managementPrinciples (s r p c v b : Bool) :
    satisfiesFireManagementPrinciples s r p c v b = true ↔
      s = true ∧ r = true ∧ p = true ∧ c = true ∧ v = true ∧ b = true := by
  simp [satisfiesFireManagementPrinciples, Bool.and_eq_true, and_assoc]

example : satisfiesFireManagementPrinciples true true true true true true = true := by decide
example : satisfiesFireManagementPrinciples true true false true true true = false := by decide
```

</details>

### [济南市矿产资源管理规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c)

索引公布日 2018-07-27，施行日 2018-07-27。

> 第四条　依法取得矿产资源勘查许可证的单位和个人称为探矿权人。

[第 4 条 · 探矿权人定义 · 查看 Lean 形式化](济南市矿产资源管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探矿权人定义。在单位、个人两个主体类别中，核对其是否依法取得矿产资源勘查许可证。 -/
inductive Explorer where
  | entity | individual

structure ExplorationPermitRecord where
  issued : Bool
  lawfullyObtained : Bool

def isProspector (_subject : Explorer) (permit : ExplorationPermitRecord) : Bool :=
  permit.issued && permit.lawfullyObtained

theorem lawfulPermitEstablishesProspector (subject : Explorer) :
    isProspector subject ⟨true, true⟩ = true := by rfl

example : isProspector .entity ⟨true, true⟩ = true := by decide
example : isProspector .individual ⟨true, false⟩ = false := by decide
```

</details>

> 第十八条　采矿权人必须凭采矿许可证到公安机关办理使用爆炸物品和器材批准手续,经批准后在指定地点购置爆破器材。

[第 18 条 · 行政审批 · 查看 Lean 形式化](济南市矿产资源管理规定.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政审批。采矿权人依法凭采矿许可证办理公安批准手续。 -/
def miningAdministrativeApproval18 (miningRightHolder miningLicense approvedByPolice : Bool) : Bool := miningRightHolder && miningLicense && approvedByPolice
theorem miningAdministrativeApproval18Positive : miningAdministrativeApproval18 true true true = true := rfl
example : miningAdministrativeApproval18 true true true = true := rfl
example : miningAdministrativeApproval18 true true false = false := rfl
```

</details>

### [济南市社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62)

索引公布日 2010-11-25。

> 第三条　社会治安综合治理的任务是动员和组织社会各方面力量，运用政治、法律、行政、经济、文化、教育等手段，惩治和预防违法犯罪，维护社会治安秩序。

[第 3 条 · 治理任务 · 查看 Lean 形式化](济南市社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理任务。同时核对社会力量动员组织、多种手段、惩治与预防违法犯罪及秩序维护 -/
def coversGovernanceTasks (mobilization diverseMeans punishment prevention publicOrder : Bool) : Bool :=
  mobilization && diverseMeans && punishment && prevention && publicOrder

theorem governanceTasks (m d p v o : Bool) :
    coversGovernanceTasks m d p v o = true ↔
      m = true ∧ d = true ∧ p = true ∧ v = true ∧ o = true := by
  simp [coversGovernanceTasks, Bool.and_eq_true, and_assoc]

example : coversGovernanceTasks true true true true true = true := by decide
example : coversGovernanceTasks true true true false true = false := by decide
```

</details>

> 第十六条　生产、储存、运销和使用枪支弹药、易燃易爆、剧毒、贵重物品的单位，应当服从公安机关的管理、检查、监督和指导，确保安全。

[第 16 条 · 依法受公安机关管理 · 查看 Lean 形式化](济南市社会治安综合治理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法受公安机关管理。以原条文所列单位为适用前提，抽象核对管理、检查、监督、指导四项义务 -/
def meetsPoliceOversightDuty (inScope management inspection supervision guidance : Bool) : Bool :=
  !inScope || (management && inspection && supervision && guidance)

theorem administrativeCompliance (m i s g : Bool) :
    meetsPoliceOversightDuty true m i s g = true ↔
      m = true ∧ i = true ∧ s = true ∧ g = true := by
  simp [meetsPoliceOversightDuty, Bool.and_eq_true, and_assoc]

example : meetsPoliceOversightDuty true true true true true = true := by decide
example : meetsPoliceOversightDuty true true false true true = false := by decide
```

</details>

> 第十九条　交通干线、旅游地区、繁华街道、机场、车站、码头等公共场所的治安管理，由公安机关主管，工商、交通、城建、民航、铁路等部门配合。

[第 19 条 · 公共场所行政职责 · 查看 Lean 形式化](济南市社会治安综合治理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所行政职责。符合本条范围的公共场所由公安机关主管，相关部门配合 -/
def meetsPublicPlaceDuty (inScope policeLead departmentsAssist : Bool) : Bool :=
  !inScope || (policeLead && departmentsAssist)

theorem publicPlaceCoordination (lead assist : Bool) :
    meetsPublicPlaceDuty true lead assist = true ↔ lead = true ∧ assist = true := by
  simp [meetsPublicPlaceDuty, Bool.and_eq_true]

example : meetsPublicPlaceDuty true true true = true := by decide
example : meetsPublicPlaceDuty true true false = false := by decide
```

</details>

> 第二十二条　建立健全基层治安保卫委员会、调解委员会、民政委员会，发挥其职能作用，并合理解决工作人员的报酬。

[第 22 条 · 基层委员会及报酬 · 查看 Lean 形式化](济南市社会治安综合治理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层委员会及报酬。同时核对三类委员会、职能发挥与合理解决工作人员报酬 -/
def coversGrassrootsDuties (security mediation civilAffairs functions remuneration : Bool) : Bool :=
  security && mediation && civilAffairs && functions && remuneration

theorem grassrootsCommittees (s m c f r : Bool) :
    coversGrassrootsDuties s m c f r = true ↔
      s = true ∧ m = true ∧ c = true ∧ f = true ∧ r = true := by
  simp [coversGrassrootsDuties, Bool.and_eq_true, and_assoc]

example : coversGrassrootsDuties true true true true true = true := by decide
example : coversGrassrootsDuties true true true true false = false := by decide
```

</details>

> 第三十七条　本条例自山东省人民代表大会常务委员会批准之日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](济南市社会治安综合治理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。题注记载原条例经省人大常委会于一九九三年三月五日批准。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedCommencement (calendarDay : Nat) : Bool :=
  decide (19930305 ≤ calendarDay)

theorem approvalCommencement :
    reachedCommencement 19930305 = true ∧ reachedCommencement 19930304 = false := by
  decide

example : reachedCommencement 19930306 = true := by decide
example : reachedCommencement 19930304 = false := by decide
```

</details>

### [济南市禁止燃放烟花爆竹的规定](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96)

索引公布日 2019-02-12，施行日 2019-05-01。

> 第三条　市、县（区）人民政府负责对禁止燃放烟花爆竹工作的组织领导，建立禁止燃放烟花爆竹工作联席会议制度，综合协调相关重大事项。
> 镇人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入社会治安综合治理范围，负责宣传引导和督促本辖区单位和个人遵守本规定，配合有关部门做好禁止燃放烟花爆竹工作。

[第 3 条 · 政府组织与属地协作 · 查看 Lean 形式化](济南市禁止燃放烟花爆竹的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织与属地协作。市县区负责组织领导、联席会议与重大事项协调，镇街负责纳入治理、宣传督促及部门配合 -/
def coversFireworksGovernance (lead jointMeeting coordination integration outreach supervision
    cooperation : Bool) : Bool :=
  lead && jointMeeting && coordination && integration && outreach && supervision && cooperation

theorem fireworksGovernance (l j c i o s d : Bool) :
    coversFireworksGovernance l j c i o s d = true ↔
      l = true ∧ j = true ∧ c = true ∧ i = true ∧ o = true ∧ s = true ∧ d = true := by
  simp [coversFireworksGovernance, Bool.and_eq_true, and_assoc]

example : coversFireworksGovernance true true true true true true true = true := by decide
example : coversFireworksGovernance true true true false true true true = false := by decide
```

</details>

> 第六条　市、县（区）人民政府根据需要可以划定其他禁止燃放烟花爆竹的区域，并向社会公布。

[第 6 条 · 增划区域及公布 · 查看 Lean 形式化](济南市禁止燃放烟花爆竹的规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增划区域及公布。市县区政府按需要划定的其他区域须向社会公布 -/
def hasPendingAreaPublication (designated publiclyAnnounced : Bool) : Bool :=
  designated && !publiclyAnnounced

theorem additionalAreaPublication (d p : Bool) :
    hasPendingAreaPublication d p = true ↔ d = true ∧ p = false := by
  cases d <;> cases p <;> decide

example : hasPendingAreaPublication true false = true := by decide
example : hasPendingAreaPublication true true = false := by decide
```

</details>

> 第七条　本规定第五条、第六条所述区域之外的下列场所，禁止燃放烟花爆竹：
> （一）机关办公场所；
> （二）文物保护单位；
> （三）车站、码头、飞机场等交通枢纽，高速公路、隧道、高架路、立交桥，轨道交通设施以及铁路线路安全保护区；
> （四）易燃易爆危险物品生产、经营、储存场所；
> （五）输变电设施安全保护区；
> （六）医疗机构、幼儿园、中小学校、福利院、敬老院；
> （七）山林等重点防火区，大中型水库管理区；
> （八）商场、集贸市场、风景名胜区、公园、室内公共娱乐场所、公共文化设施、宗教活动场所；
> （九）高层建筑物、地下建筑物、在建高层建筑物施工现场；
> （十）县（区）人民政府划定并公布的其他场所。
> 前款所列场所，县（区）人民政府应当组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。

[第 7 条 · 区域外所列场所与警示义务 · 查看 Lean 形式化](济南市禁止燃放烟花爆竹的规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域外所列场所与警示义务。第五六条区域外，命中前九类或由县区政府划定并公布的场所，触发本条禁放及警示管理 -/
def coveredVenue (inEarlierArea listedVenue countyDesignated countyPublished : Bool) : Bool :=
  !inEarlierArea && (listedVenue || (countyDesignated && countyPublished))

def meetsVenueWarningDuty (covered uniformSigns safetyNotices prevention : Bool) : Bool :=
  !covered || (uniformSigns && safetyNotices && prevention)

theorem venueWarningDuties (s n p : Bool) :
    meetsVenueWarningDuty true s n p = true ↔ s = true ∧ n = true ∧ p = true := by
  simp [meetsVenueWarningDuty, Bool.and_eq_true, and_assoc]

example : coveredVenue false false true true = true := by decide
example : coveredVenue false false true false = false := by decide
example : meetsVenueWarningDuty true true false true = false := by decide
```

</details>

> 第九条　本规定第五条、第六条、第七条所列的区域、场所（以下统称禁止燃放烟花爆竹区域），不得销售（储存）烟花爆竹。

[第 9 条 · 禁放区域销售储存 · 查看 Lean 形式化](济南市禁止燃放烟花爆竹的规定.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域销售储存。第五六七条所列区域内禁止销售或储存 -/
def isProhibitedSaleOrStorage (article5 article6 article7 sale storage : Bool) : Bool :=
  (article5 || article6 || article7) && (sale || storage)

theorem saleOrStorageInRestrictedArea (a b c s t : Bool) :
    isProhibitedSaleOrStorage a b c s t = true ↔
      (a = true ∨ b = true ∨ c = true) ∧ (s = true ∨ t = true) := by
  simp [isProhibitedSaleOrStorage, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : isProhibitedSaleOrStorage false true false false true = true := by decide
example : isProhibitedSaleOrStorage false false false true true = false := by decide
```

</details>

> 第十四条　违反本规定第九条规定，在禁止燃放烟花爆竹区域销售（储存）烟花爆竹的，由安全生产监督管理部门依法予以处理。

[第 14 条 · 第九条违规处理职责 · 查看 Lean 形式化](济南市禁止燃放烟花爆竹的规定.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条违规处理职责。安监部门依法处理禁放区域内销售储存行为 -/
def triggersSafetySupervision (a5 a6 a7 sale storage : Bool) : Bool :=
  isProhibitedSaleOrStorage a5 a6 a7 sale storage

theorem saleStorageEnforcement (a b c : Bool) :
    triggersSafetySupervision a b c false false = false := by
  simp [triggersSafetySupervision, isProhibitedSaleOrStorage]

example : triggersSafetySupervision true false false true false = true := by decide
example : triggersSafetySupervision true false false false false = false := by decide
```

</details>

> 第十六条　燃放烟花爆竹引起火灾的，由公安部门依照《中华人民共和国消防法》等法律、法规予以处理。

[第 16 条 · 燃放引发火灾的处理职责 · 查看 Lean 形式化](济南市禁止燃放烟花爆竹的规定.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃放引发火灾的处理职责。公安部门依法处理燃放烟花爆竹引起的火灾 -/
def triggersPoliceFireResponse (fire occurredFromFireworks : Bool) : Bool :=
  fire && occurredFromFireworks

theorem fireworksFireEnforcement (f c : Bool) :
    triggersPoliceFireResponse f c = true ↔ f = true ∧ c = true := by
  simp [triggersPoliceFireResponse, Bool.and_eq_true]

example : triggersPoliceFireResponse true true = true := by decide
example : triggersPoliceFireResponse true false = false := by decide
```

</details>

### [济南市科学技术进步条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b)

国家库快照版本 4028abcc612777930161285827b9177b。

> 第二十五条　各专业银行按照国家产业、产品政策扩大科技贷款规模，以高于本市信贷规模的年增长幅度逐年增加。

[第 25 条 · 增长率比较 · 查看 Lean 形式化](济南市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增长率比较。专业银行依产业产品政策扩大科技贷款，年增长幅度须超过本市信贷年增速。 -/
def techGrowthComplies25 (specializedBank policyCompliant : Bool) (tech city : Int) : Bool :=
  specializedBank && policyCompliant && decide (city < tech)
theorem technologyLoanGrowth25 : techGrowthComplies25 true true 8 7 = true := by decide
example : techGrowthComplies25 true true 9 7 = true := by decide
example : techGrowthComplies25 true true 7 7 = false := by decide
```

</details>

### [济南市绩效管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86)

索引公布日 2018-11-30，施行日 2018-12-01。

> 第八条　市和区县人民代表大会常务委员会每年四月底前听取本行政区域上年度绩效管理工作情况的报告。

[第 8 条 · 全文 · 查看 Lean 形式化](济南市绩效管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市、区县人大常委会每年4月底前听取本区域上一年度绩效管理报告。 -/
def reportTimely8 (relevantStandingCommittee ownRegion previousYear : Bool) (month day : Nat) : Bool :=
  relevantStandingCommittee && ownRegion && previousYear &&
    decide (1 ≤ month ∧ 1 ≤ day ∧ (month < 4 ∨ (month = 4 ∧ day ≤ 30)))
theorem aprilReportingBoundary8 : reportTimely8 true true true 4 30 = true := by decide
example : reportTimely8 true true true 4 29 = true := by decide
example : reportTimely8 true true true 5 1 = false := by decide
```

</details>

> 第二十八条　绩效考核结果作为奖励惩戒、职务升降任免、预算管理、编制管理等方面的重要依据。

[第 28 条 · 全文 · 查看 Lean 形式化](济南市绩效管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。考核结果作为奖惩、升降任免、预算及编制管理的重要依据。 -/
def performanceResultBasis28 (assessmentResult rewardOrDiscipline appointmentOrPromotion budget staffing : Bool) : Bool := assessmentResult && (rewardOrDiscipline || appointmentOrPromotion || budget || staffing)
theorem performanceResultBasis28Positive : performanceResultBasis28 true false false true false = true := rfl
example : performanceResultBasis28 true false false true false = true := rfl
example : performanceResultBasis28 false true true true true = false := rfl
```

</details>

> 第三十五条　本条例第二条规定以外的适用和参照《中华人民共和国公务员法》管理的单位、个人，市绩效管理委员会确定的实行绩效管理的企业、事业单位及其相关人员的绩效管理，参照本条例执行。

[第 35 条 · 全文 · 查看 Lean 形式化](济南市绩效管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。第二条占有范围以外，适用参照公务员法管理者及市绩效委员会确定的单位和相关人员参照执行。 -/
def referenceApplication35 (outsideArticleTwo civilServiceLaw committeeDesignatedEntity orRelatedStaff : Bool) : Bool := outsideArticleTwo && (civilServiceLaw || committeeDesignatedEntity || orRelatedStaff)
theorem referenceApplication35Positive : referenceApplication35 true false true false = true := rfl
example : referenceApplication35 true false true false = true := rfl
example : referenceApplication35 false true true true = false := rfl
```

</details>

### [济南市职业技能鉴定管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d)

索引公布日 2009-05-27。

> 第七条　职业技能鉴定机构（以下简称鉴定机构）是经劳动行政部门批准，具体承担对劳动者和符合就业条件的其他人员进行职业技能考核和技术职务考评的机构。

[第 7 条 · 全条 · 查看 Lean 形式化](济南市职业技能鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。鉴定机构须经劳动行政部门批准，承担面向劳动者及符合就业条件的其他人员的职业技能考核与技术职务考评。 -/
def isSkillAssessmentInstitution
    (approvedByLaborAuthority conductsSkillAssessment conductsTechnicalPositionEvaluation : Bool) :
    Bool :=
  approvedByLaborAuthority && conductsSkillAssessment && conductsTechnicalPositionEvaluation

def isAssessmentParticipant (worker otherwiseMeetsEmploymentConditions : Bool) : Bool :=
  worker || otherwiseMeetsEmploymentConditions

theorem laborAuthorityApprovalRequired (skillAssessment positionEvaluation : Bool) :
    isSkillAssessmentInstitution false skillAssessment positionEvaluation = false := rfl

example : isSkillAssessmentInstitution true true true = true := by decide
example : isSkillAssessmentInstitution true true false = false := by decide
example : isAssessmentParticipant false true = true := by decide
example : isAssessmentParticipant false false = false := by decide
```

</details>

### [济南市节约用水条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6)

索引公布日 2020-09-25，施行日 2020-11-01。

> 第三十三条　有下列情形之一的，应当优先使用再生水：
> 1.  城镇绿化、环卫保洁、建筑施工等市政用水；
> 2.  景观水体、生态湿地、河道生态补水等环境用水；
> 3.  冷却用水、洗涤用水、工艺用水等工业生产用水。

[第 33 条 · 全文 · 查看 Lean 形式化](济南市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市政、环境及工业生产等所列用水优先使用再生水。 -/
def reclaimedWaterPriority33 (municipalUse environmentalUse industrialProcessUse : Bool) : Bool := municipalUse || environmentalUse || industrialProcessUse
theorem reclaimedWaterPriority33Positive : reclaimedWaterPriority33 false false true = true := rfl
example : reclaimedWaterPriority33 false false true = true := rfl
example : reclaimedWaterPriority33 false false false = false := rfl
```

</details>

### [济南市防震减灾条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e)

索引公布日 2011-11-25。

> 第一条　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》、《山东省防震减灾条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](济南市防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。档案正文列出防减震灾、生命财产安全和可持续发展目的。 -/
def coversPurposes (disaster lifeProperty sustainability : Bool) : Bool :=
  disaster && lifeProperty && sustainability
theorem purposeNeedsSustainability : coversPurposes true true false = false := by decide
example : coversPurposes true true true = true := by decide
example : coversPurposes true false true = false := by decide
```

</details>

> 第九条　全市地震监测台网由市地震监测台网、县（市、区）地震监测台网组成。
> 专用地震监测台网和有关单位、个人建设的强震动监测设施等社会地震监测台站（点）是全市地震监测台网的补充。

[第 9 条 · 台网组成 · 查看 Lean 形式化](济南市防震减灾条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台网组成。市与县级台网构成全市台网。 -/
inductive NetworkKind where
  | municipal | county | social
def isConstituent : NetworkKind → Bool
  | .municipal | .county => true
  | .social => false
theorem socialStationIsSupplement : isConstituent .social = false := by decide
example : isConstituent .municipal = true := by decide
example : isConstituent .social = false := by decide
```

</details>

> 第十条　全市地震监测台网实行统一规划，分级、分类建设和管理，其建设、改造资金和运行经费列入本级财政预算，日常管理由本级地震工作主管部门负责。

[第 10 条 · 经费预算 · 查看 Lean 形式化](济南市防震减灾条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费预算。建设、改造及运行经费均列入本级财政预算。 -/
def budgetCoversNetwork (construction renovation operation : Bool) : Bool :=
  construction && renovation && operation
theorem operatingBudgetRequired : budgetCoversNetwork true true false = false := by decide
example : budgetCoversNetwork true true true = true := by decide
example : budgetCoversNetwork false true true = false := by decide
```

</details>

> 第十九条　地震灾害预防包括工程性防御措施和非工程性防御措施。

[第 19 条 · 预防措施类型 · 查看 Lean 形式化](济南市防震减灾条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预防措施类型。工程性和非工程性防御措施均属地震灾害预防。 -/
inductive MeasureKind where
  | engineeringDefense | nonEngineeringDefense | postDisasterRecovery
def isPrevention : MeasureKind → Bool
  | .engineeringDefense | .nonEngineeringDefense => true
  | .postDisasterRecovery => false
theorem nonEngineeringDefenseIncluded : isPrevention .nonEngineeringDefense = true := by decide
example : isPrevention .engineeringDefense = true := by decide
example : isPrevention .postDisasterRecovery = false := by decide
```

</details>

### [济南市院前医疗急救条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d)

索引公布日 2020-12-01，施行日 2021-03-01。

> 第七条　本市建立由市急救中心、急救网络医院、市急救中心附设的急救站、急救网络医院附设的急救站构成的院前医疗急救体系，并逐步建立陆地、空中、水上等多种形式相结合的立体化救护网络。

[第 7 条 · 组织构成 · 查看 Lean 形式化](济南市院前医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织构成。院前急救体系包括中心、网络医院及双方附设急救站，并逐步建立立体网络。 -/
def emergencyNetwork7 (cityCenter networkHospital centerStation hospitalStation : Bool) : Bool := cityCenter && networkHospital && centerStation && hospitalStation
theorem emergencyNetwork7Positive : emergencyNetwork7 true true true true = true := rfl
example : emergencyNetwork7 true true true true = true := rfl
example : emergencyNetwork7 true true false true = false := rfl
```

</details>

> 第二十二条　任何个人不得实施恶意拨打"120"号码、谎报呼救信息等非法占用"120"线路资源的行为。

[第 22 条 · 全文 · 查看 Lean 形式化](济南市院前医疗急救条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。任何个人不得恶意拨打、谎报或其他非法占用120线路。 -/
def unlawfulEmergencyCall22 (individual line120 maliciousCall falseEmergency otherIllegalOccupancy : Bool) : Bool := individual && line120 && (maliciousCall || falseEmergency || otherIllegalOccupancy)
theorem unlawfulEmergencyCall22Positive : unlawfulEmergencyCall22 true true false true false = true := rfl
example : unlawfulEmergencyCall22 true true false true false = true := rfl
example : unlawfulEmergencyCall22 true false true false false = false := rfl
```

</details>

> 第三十条　院前医疗急救人员在急救过程中发现患者存在危害自身或者他人人身安全情形的，应当立即报警，请求公安机关依法处置并协助运送患者。

[第 30 条 · 报警程序 · 查看 Lean 形式化](济南市院前医疗急救条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报警程序。急救人员发现人身危险时应立即报警，请求公安处置并协助运送。 -/
def mustRequestPolice30 (preHospitalWorker duringRescue patientEndangersSelf patientEndangersOther : Bool) : Bool := preHospitalWorker && duringRescue && (patientEndangersSelf || patientEndangersOther)
theorem mustRequestPolice30Positive : mustRequestPolice30 true true false true = true := rfl
example : mustRequestPolice30 true true false true = true := rfl
example : mustRequestPolice30 true false true false = false := rfl
```

</details>

> 第三十六条　在确保交通安全的前提下，执行院前医疗急救任务的急救车在行驶过程中不受行驶路线、行驶方向、行驶速度和信号灯的限制，可以在禁停路段临时停放，可以使用高速公路应急车道、消防通道、公交车专用道。

[第 36 条 · 全文 · 查看 Lean 形式化](济南市院前医疗急救条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。执行急救任务且确保交通安全的急救车享有通行限制例外、临时停放及专用通道权限。 -/
def ambulanceTrafficPriority36 (ambulance performingPreHospitalTask trafficSafe roadwayUse : Bool) : Bool := ambulance && performingPreHospitalTask && trafficSafe && roadwayUse
theorem ambulanceTrafficPriority36Positive : ambulanceTrafficPriority36 true true true true = true := rfl
example : ambulanceTrafficPriority36 true true true true = true := rfl
example : ambulanceTrafficPriority36 true true false true = false := rfl
```

</details>

> 第三十七条　急救车执行急救任务时，其他车辆和行人应当让行，不得阻碍急救车通行。其他车辆和行人有条件让行而拒不让行的，院前医疗急救人员可以将车辆或者行人阻碍急救车通行的情形通过视频记录固定证据，经公安交通管理部门核实后，依法进行处罚；因让行或者主动参与救护患者导致违反交通规则的，向公安交通管理部门说明情况，经核实后，可免予行政处罚。

[第 37 条 · 行政程序 · 查看 Lean 形式化](济南市院前医疗急救条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政程序。急救任务中其他车及行人须让行；拒不让行处罚和因让行救护免罚须经核实。 -/
def mustYieldAmbulance37 (emergencyTask otherVehicle pedestrian : Bool) : Bool := emergencyTask && (otherVehicle || pedestrian)
theorem mustYieldAmbulance37Positive : mustYieldAmbulance37 true false true = true := rfl
example : mustYieldAmbulance37 true false true = true := rfl
example : mustYieldAmbulance37 false true true = false := rfl
def refusalPenalty37 (canYield refuses policeVerified : Bool) : Bool := canYield && refuses && policeVerified
def possibleExemption37 (yielded aidedRescue trafficViolation explained verified : Bool) : Bool :=
  (yielded || aidedRescue) && trafficViolation && explained && verified
example : refusalPenalty37 true true true = true := rfl
example : refusalPenalty37 true true false = false := rfl
example : possibleExemption37 false true true true true = true := rfl
example : possibleExemption37 false true true false true = false := rfl
```

</details>

### [济南市黄河流域水资源节约集约利用规定](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09)

索引公布日 2023-01-11，施行日 2023-04-01。

> 第十八条　在公共机构、公共建筑、高耗水行业和服务业以及高效节水灌溉、公共管网漏损控制和水环境治理等项目中，引导和推动用水单位采用合同节水管理。

[第 18 条 · 全文 · 查看 Lean 形式化](济南市黄河流域水资源节约集约利用规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。引导所列机构行业项目采用合同节水管理。 -/
def waterPerformanceContract18 (waterUser publicInstitutionOrBuilding waterIntensiveBusiness efficientIrrigation leakReduction environmentalGovernance : Bool) : Bool := waterUser && (publicInstitutionOrBuilding || waterIntensiveBusiness || efficientIrrigation || leakReduction || environmentalGovernance)
theorem waterPerformanceContract18Positive : waterPerformanceContract18 true false false false true false = true := rfl
example : waterPerformanceContract18 true false false false true false = true := rfl
example : waterPerformanceContract18 false false false false true false = false := rfl
```

</details>

### [济南高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee)

索引公布日 2003-01-12。

> 第五十五条　高新区行政事业性收费的项目、范围、标准、依据和手续，应当予以公开，除国家和省人民政府规定的收费外，任何单位不得向高新区内的企业和其他市场主体收取费用。

[第 55 条 · 收费禁令 · 查看 Lean 形式化](济南高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费禁令。除国家和省政府规定外禁止收费，合法行政事业收费项目范围标准依据手续须公开。 -/
def zoneFeeBar55 (inHighTechZone marketParticipant charge nationallyAuthorized provinciallyAuthorized : Bool) : Bool := inHighTechZone && marketParticipant && charge && !(nationallyAuthorized || provinciallyAuthorized)
theorem zoneFeeBar55Positive : zoneFeeBar55 true true true false false = true := rfl
example : zoneFeeBar55 true true true false false = true := rfl
example : zoneFeeBar55 true true true false true = false := rfl
```

</details>

### [济南市单用途预付卡管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca)

索引公布日 2026-09-24。

> 第三十三条　本条例自2026年12月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [济南市12345市民服务热线条例](原文/济南市12345市民服务热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [3](济南市12345市民服务热线条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L267) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L271) · [10](济南市12345市民服务热线条例.lean#L27) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 职责清单中适用项目的记录](条文补录14204.lean#L12) · [第 13 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 14 条 · 列举事项的分项归属](条文补录14204.lean#L29) · [15](济南市12345市民服务热线条例.lean#L66) · [第 16 条 · 条件权利行使](条文补录901.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 19 条 · 适用语境与行使权利](条文补录14207.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 22 条 · 办理程度核对](条文补录2501.lean#L13) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 28 条 · 任一情形](条文补录001.lean#L14) · [第 29 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [30](济南市12345市民服务热线条例.lean#L41) · [第 31 条 · 义务](行为规范001.lean#L275) · [第 32 条 · 禁止事项正反记录核对](条文补录9701.lean#L32) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 34 条 · 义务](行为规范001.lean#L279) · [第 35 条 · 义务](行为规范001.lean#L283) · [第 36 条 · 义务](行为规范001.lean#L287) · [第 37 条 · 并列行为核对](条文补录2301.lean#L26) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 44 条 · 何时开始施行](条文补录001.lean#L31) |
| [济南市人工影响天气安全管理规定](原文/济南市人工影响天气安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009) | 11 | [1](济南市人工影响天气安全管理规定.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 5 条 · 分项禁止](条文补录301.lean#L47) · [第 6 条 · 任一情形](条文补录001.lean#L44) · [第 7 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 9 条 · 单独分句中的履行义务](条文补录16701.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 何时开始施行](条文补录001.lean#L63) |
| [济南市企业民主管理条例](原文/济南市企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L294) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L298) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 7 条 · 并列依据核对](条文补录2301.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L302) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 10 条 · 数量下限](条文补录101.lean#L26) · [第 11 条 · 主体许可行为](条文补录901.lean#L51) · [第 12 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 13 条 · 比例下限](条文补录101.lean#L39) · [第 14 条 · 期限余量](数值规则.lean#L25) · [第 15 条 · 过半数](条文补录101.lean#L53) · [第 16 条 · 条件义务](条文补录401.lean#L41) · [第 17 条 · 数量下限](条文补录101.lean#L67) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 19 条 · 办理管理主体](条文补录2201.lean#L12) · [第 20 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 22 条 · 清单职权适用](条文补录2001.lean#L13) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 24 条 · 逐项职权核对](条文补录4301.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L306) · [第 26 条 · 过半数](条文补录101.lean#L80) · [第 27 条 · 比例下限](条文补录101.lean#L94) · [第 28 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 29 条 · 分项义务](条文补录301.lean#L68) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 31 条 · 权利行使正反记录核对](条文补录9701.lean#L72) · [第 32 条 · 分项义务](条文补录301.lean#L88) · [第 33 条 · 日数余量](条文补录001.lean#L89) · [第 34 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 35 条 · 可选行为记录](条文补录9901.lean#L12) · [36](济南市企业民主管理条例.lean#L11) · [第 37 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 38 条 · 规定要求核对](条文补录1401.lean#L26) · [第 39 条 · 清单义务适用](条文补录2001.lean#L27) · [第 40 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 41 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 42 条 · 义务](行为规范001.lean#L310) · [第 43 条 · 日数余量](条文补录001.lean#L102) · [第 44 条 · 义务](行为规范001.lean#L314) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 46 条 · 可选行为记录](条文补录9901.lean#L31) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 49 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 51 条 · 符合要求核对](条文补录3801.lean#L12) · [第 52 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 54 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 56 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 57 条 · 阶段义务](条文补录501.lean#L15) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 59 条 · 条件许可行为](条文补录901.lean#L64) · [第 60 条 · 层级履行核对](条文补录4701.lean#L13) · [第 61 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 62 条 · 任一情形](条文补录001.lean#L120) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 64 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 66 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 67 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 68 条 · 何时开始施行](条文补录14202.lean#L14) |
| [济南市优化营商环境条例](原文/济南市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L110) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L321) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 12 条 · 公示公开要求](条文补录2401.lean#L11) · [13](济南市优化营商环境条例.lean#L11) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 15 条 · 社会公开](条文补录1201.lean#L26) · [第 16 条 · 分项禁止](条文补录301.lean#L126) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 21 条 · 两项禁止分句核对](条文补录4901.lean#L12) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 24 条 · 加强工作](条文补录1701.lean#L25) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 26 条 · 并列两项任务](条文补录1101.lean#L26) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 32 条 · 并列两项任务](条文补录1101.lean#L39) · [第 33 条 · 并列两项任务](条文补录1101.lean#L52) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 35 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 37 条 · 条件义务](条文补录401.lean#L54) · [38](济南市优化营商环境条例.lean#L26) · [第 39 条 · 条件禁止](条文补录401.lean#L67) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [42](济南市优化营商环境条例.lean#L43) · [第 43 条 · 义务](行为规范001.lean#L325) · [第 44 条 · 条件义务](条文补录401.lean#L80) · [第 45 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 48 条 · 并列四项任务](条文补录1101.lean#L65) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 50 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 51 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 52 条 · 并列四项任务](条文补录1101.lean#L78) · [第 53 条 · 推进职责核对](条文补录2801.lean#L13) · [第 54 条 · 并列两项任务](条文补录1101.lean#L91) · [第 55 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 56 条 · 并列六项任务](条文补录1101.lean#L104) · [第 57 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 58 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 59 条 · 明示途径核对](条文补录2701.lean#L25) · [第 60 条 · 指定主体实际经办的核对](条文补录14206.lean#L10) · [第 61 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 62 条 · 期限余量](数值规则.lean#L40) · [第 63 条 · 加强工作](条文补录1701.lean#L38) · [第 64 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 65 条 · 处理依据转引核对](条文补录14201.lean#L11) · [第 66 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 67 条 · 单位和所属人员的关联身份](条文补录31801.lean#L8) · [第 68 条 · 责令改正主体](条文补录2201.lean#L25) · [第 69 条 · 何时开始施行](条文补录001.lean#L140) |
| [济南市促进乡镇企业发展若干规定](原文/济南市促进乡镇企业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14206.lean#L27) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [7](济南市促进乡镇企业发展若干规定.lean#L11) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [11](济南市促进乡镇企业发展若干规定.lean#L85) · [12](济南市促进乡镇企业发展若干规定.lean#L96) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 14 条 · 列举事项的分项归属](条文补录14204.lean#L46) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [16](济南市促进乡镇企业发展若干规定.lean#L32) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L132) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L52) · [19](济南市促进乡镇企业发展若干规定.lean#L56) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 21 条 · 何时开始施行](条文补录14202.lean#L28) |
| [济南市保障残疾人合法权益的若干规定](原文/济南市保障残疾人合法权益的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L149) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 比例下限](条文补录101.lean#L108) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 11 条 · 并列三项任务](条文补录1101.lean#L169) · [第 12 条 · 义务](行为规范001.lean#L343) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 办理程度核对](条文补录2501.lean#L78) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 17 条 · 义务](行为规范001.lean#L347) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 比例下限](条文补录101.lean#L122) · [第 20 条 · 义务](行为规范001.lean#L351) · [第 21 条 · 组织开展职责核对](条文补录2801.lean#L26) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 25 条 · 义务](行为规范001.lean#L355) · [第 26 条 · 可选行为记录](条文补录9901.lean#L50) · [第 27 条 · 并列两项任务](条文补录1101.lean#L182) · [28](济南市保障残疾人合法权益的若干规定.lean#L11) · [第 29 条 · 标准规范核对](条文补录1401.lean#L39) · [第 30 条 · 普遍禁止](条文补录701.lean#L27) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 32 条 · 罚款区间](数值规则.lean#L53) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 34 条 · 何时开始施行](条文补录001.lean#L166) |
| [济南市保障老年人合法权益若干规定](原文/济南市保障老年人合法权益若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L165) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [7](济南市保障老年人合法权益若干规定.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 9 条 · 按时办理](条文补录1201.lean#L65) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 可选行为记录](条文补录9901.lean#L69) · [第 13 条 · 普遍禁止](条文补录701.lean#L53) · [第 14 条 · 义务](行为规范001.lean#L19) · [第 15 条 · 义务](行为规范001.lean#L23) · [第 16 条 · 清单权利适用](条文补录2001.lean#L41) · [第 17 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [18](济南市保障老年人合法权益若干规定.lean#L26) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [20](济南市保障老年人合法权益若干规定.lean#L50) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 22 条 · 普遍禁止](条文补录701.lean#L66) · [第 23 条 · 义务](行为规范001.lean#L27) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 27 条 · 行动优先性核对](条文补录2501.lean#L91) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 29 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 33 条 · 何时开始施行](条文补录14202.lean#L42) |
| [济南市公共场所治安管理办法](原文/济南市公共场所治安管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863) | 26 | [1](济南市公共场所治安管理办法.lean#L11) · [2](济南市公共场所治安管理办法.lean#L31) · [3](济南市公共场所治安管理办法.lean#L61) · [第 4 条 · 分项义务](条文补录301.lean#L276) · [5](济南市公共场所治安管理办法.lean#L82) · [第 6 条 · 规定要求核对](条文补录1401.lean#L65) · [7](济南市公共场所治安管理办法.lean#L102) · [8](济南市公共场所治安管理办法.lean#L131) · [9](济南市公共场所治安管理办法.lean#L161) · [10](济南市公共场所治安管理办法.lean#L314) · [第 11 条 · 日数余量](条文补录001.lean#L179) · [第 12 条 · 期限余量](数值规则.lean#L82) · [第 13 条 · 须事先取得批准](条文补录1301.lean#L143) · [14](济南市公共场所治安管理办法.lean#L191) · [15](济南市公共场所治安管理办法.lean#L216) · [16](济南市公共场所治安管理办法.lean#L240) · [17](济南市公共场所治安管理办法.lean#L264) · [第 18 条 · 同版引条前件](条文补录10201.lean#L12) · [第 19 条 · 罚款区间](条文补录001.lean#L192) · [第 20 条 · 罚款区间](条文补录001.lean#L205) · [第 21 条 · 罚款区间](条文补录001.lean#L218) · [第 22 条 · 同版引条前件](条文补录10201.lean#L30) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 24 条 · 条件许可行为](条文补录901.lean#L103) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L104) · [26](济南市公共场所治安管理办法.lean#L284) |
| [济南市公共场所禁止吸烟的规定](原文/济南市公共场所禁止吸烟的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](济南市公共场所禁止吸烟的规定.lean#L11) · [第 3 条 · 同一记录可选事项核对](条文补录14802.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 分项义务](条文补录301.lean#L294) · [7](济南市公共场所禁止吸烟的规定.lean#L23) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 9 条 · 罚款区间](数值规则.lean#L101) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 11 条 · 条件许可行为](条文补录901.lean#L116) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L377) · [第 14 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 15 条 · 何时开始施行](条文补录14202.lean#L73) |
| [济南市关于集会游行示威的若干规定](原文/济南市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a) | 20 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L11) · [第 2 条 · 规定要求核对](条文补录1401.lean#L78) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L156) · [4](济南市关于集会游行示威的若干规定.lean#L11) · [第 5 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 期限余量](数值规则.lean#L115) · [第 10 条 · 并列分句核对可选行为与禁止](条文补录16501.lean#L12) · [11](济南市关于集会游行示威的若干规定.lean#L39) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 13 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 14 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [16](济南市关于集会游行示威的若干规定.lean#L85) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 19 条 · 办理管理主体](条文补录2201.lean#L38) · [20](济南市关于集会游行示威的若干规定.lean#L56) |
| [济南市农村公路条例](原文/济南市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 制定编制主体](条文补录2201.lean#L51) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [11](济南市农村公路条例.lean#L11) · [第 12 条 · 数量下限](条文补录101.lean#L135) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 18 条 · 条件禁止](条文补录401.lean#L145) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 21 条 · 办理管理主体](条文补录2201.lean#L64) · [第 22 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 24 条 · 直接负责事项](条文补录801.lean#L101) · [第 25 条 · 期限余量](数值规则.lean#L129) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 27 条 · 条件义务](条文补录401.lean#L158) · [第 28 条 · 条件义务](条文补录401.lean#L171) · [第 29 条 · 倍数罚款](条文补录101.lean#L146) · [第 30 条 · 罚款上限](条文补录101.lean#L160) · [第 31 条 · 任一情形](条文补录001.lean#L231) · [第 32 条 · 罚款上限](条文补录101.lean#L171) · [第 33 条 · 罚款上限](条文补录101.lean#L182) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 35 条 · 何时开始施行](条文补录14202.lean#L87) |
| [济南市名泉保护条例](原文/济南市名泉保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 5 条 · 并列原则核对](条文补录1401.lean#L143) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 会同办理](条文补录1201.lean#L130) · [8](济南市名泉保护条例.lean#L11) · [第 9 条 · 组织职责核对](条文补录2801.lean#L65) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L103) · [第 12 条 · 数量下限](条文补录101.lean#L236) · [第 13 条 · 阶段禁止](条文补录501.lean#L54) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 15 条 · 义务](行为规范001.lean#L430) · [第 16 条 · 并列两项任务](条文补录1101.lean#L234) · [第 17 条 · 义务](行为规范001.lean#L434) · [第 18 条 · 义务](行为规范001.lean#L438) · [第 19 条 · 义务](行为规范001.lean#L442) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 22 条 · 禁止行为](条文补录001.lean#L380) · [第 23 条 · 禁止行为](条文补录001.lean#L397) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 25 条 · 办理程度核对](条文补录2501.lean#L130) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 27 条 · 阶段义务](条文补录501.lean#L67) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 32 条 · 义务](行为规范001.lean#L446) · [第 33 条 · 义务](行为规范001.lean#L450) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 35 条 · 分项禁止](条文补录301.lean#L391) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 38 条 · 工作日数余量](条文补录001.lean#L412) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 41 条 · 义务](行为规范001.lean#L454) · [第 42 条 · 责任转致核对](条文补录3301.lean#L40) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 44 条 · 罚款区间](数值规则.lean#L162) · [第 45 条 · 责令事项核对](条文补录2601.lean#L12) · [第 46 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 47 条 · 罚款区间](条文补录001.lean#L425) · [第 48 条 · 罚款区间](条文补录001.lean#L438) · [第 49 条 · 罚款区间](条文补录001.lean#L456) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 53 条 · 何时开始施行](条文补录14202.lean#L118) |
| [济南市地名管理办法](原文/济南市地名管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1) | 39 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 2 条 · 地域和事项](条文补录301.lean#L413) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L116) · [6](济南市地名管理办法.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L429) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 9 条 · 比例下限](条文补录101.lean#L248) · [第 10 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 12 条 · 期限余量](数值规则.lean#L175) · [第 13 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 14 条 · 择一事由和适用性核对](条文补录7901.lean#L45) · [第 15 条 · 如实提供](条文补录1201.lean#L143) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 17 条 · 禁止](行为规范001.lean#L461) · [第 18 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 19 条 · 可选办理方式](条文补录3101.lean#L96) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L223) · [第 22 条 · 数量下限](条文补录101.lean#L270) · [第 23 条 · 向字限定与同案行为核对](条文补录8101.lean#L71) · [第 24 条 · 义务](行为规范001.lean#L465) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 29 条 · 义务](行为规范001.lean#L469) · [第 30 条 · 分项义务](条文补录301.lean#L450) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 32 条 · 分句条件义务](条文补录601.lean#L79) · [第 33 条 · 禁止](行为规范001.lean#L473) · [第 34 条 · 任一情形](条文补录001.lean#L472) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L195) · [38](济南市地名管理办法.lean#L28) · [第 39 条 · 转引依据与办理记录](条文补录14205.lean#L10) |
| [济南市地方立法条例](原文/济南市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 12 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 13 条 · 主语或事项与履行记录](条文补录14805.lean#L12) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 17 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L78) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 26 条 · 过半数](条文补录101.lean#L282) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 28 条 · 条件义务](条文补录401.lean#L236) · [第 29 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L166) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 34 条 · 派员职责核对](条文补录2801.lean#L91) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 36 条 · 条件义务](条文补录401.lean#L249) · [第 37 条 · 阶段义务](条文补录501.lean#L80) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [39](济南市地方立法条例.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 过半数](条文补录101.lean#L295) · [第 43 条 · 可选决策程序](条文补录3101.lean#L180) · [第 44 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 45 条 · 可选办理方式](条文补录3101.lean#L194) · [第 46 条 · 阶段义务](条文补录501.lean#L93) · [第 47 条 · 及时办理](条文补录1201.lean#L156) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 49 条 · 登记备案要求](条文补录2401.lean#L37) · [第 50 条 · 阶段义务](条文补录501.lean#L106) · [第 51 条 · 择一事由和适用性核对](条文补录7901.lean#L61) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 53 条 · 决定审批主体](条文补录2201.lean#L77) · [第 54 条 · 过半数](条文补录101.lean#L310) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 56 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 57 条 · 协调关系核对](条文补录2701.lean#L142) · [第 58 条 · 阶段义务](条文补录501.lean#L119) · [第 59 条 · 义务](行为规范001.lean#L480) · [第 60 条 · 并列行为核对](条文补录2301.lean#L54) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 62 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 63 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 64 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 65 条 · 条件义务](条文补录401.lean#L262) · [第 66 条 · 日数余量](条文补录001.lean#L488) · [第 67 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 68 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 69 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 70 条 · 义务](行为规范001.lean#L484) · [第 71 条 · 组织职责核对](条文补录2801.lean#L104) · [第 72 条 · 明列依据与可选行为核对](条文补录7401.lean#L41) · [第 73 条 · 何时开始施行](条文补录14202.lean#L132) |
| [济南市城乡规划条例](原文/济南市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713) | 98 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 普遍义务](条文补录701.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 8 条 · 及时办理](条文补录1201.lean#L169) · [第 9 条 · 机构身份与应办事项记录](条文补录14810.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L491) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 12 条 · 组织实施主体](条文补录2201.lean#L90) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 14 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 15 条 · 阶段义务](条文补录501.lean#L132) · [16](济南市城乡规划条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L495) · [第 18 条 · 组织实施主体](条文补录2201.lean#L103) · [第 19 条 · 明确事项核对](条文补录3001.lean#L25) · [第 20 条 · 主体许可行为](条文补录901.lean#L181) · [21](济南市城乡规划条例.lean#L21) · [第 22 条 · 法律法规转致](条文补录1001.lean#L208) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 24 条 · 法律法规转致](条文补录1001.lean#L221) · [第 25 条 · 组织实施主体](条文补录2201.lean#L116) · [第 26 条 · 数量下限](条文补录101.lean#L323) · [第 27 条 · 转引依据与办理记录](条文补录14807.lean#L10) · [第 28 条 · 并列三项任务](条文补录1101.lean#L247) · [第 29 条 · 实际情况和需要核对](条文补录7401.lean#L56) · [第 30 条 · 并列公开核对](条文补录2301.lean#L68) · [第 31 条 · 组织实施事项](条文补录1701.lean#L103) · [第 32 条 · 正向行为及其限定核对](条文补录14814.lean#L12) · [第 33 条 · 日数余量](条文补录001.lean#L501) · [第 34 条 · 日数余量](条文补录001.lean#L515) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 37 条 · 日数余量](条文补录001.lean#L533) · [第 38 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 39 条 · 分句条件义务](条文补录601.lean#L92) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 41 条 · 日数余量](条文补录001.lean#L547) · [第 42 条 · 完整前件与应办分支](条文补录14804.lean#L11) · [第 43 条 · 日数余量](条文补录001.lean#L563) · [第 44 条 · 日数余量](条文补录001.lean#L585) · [第 45 条 · 日数余量](条文补录001.lean#L599) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 47 条 · 日数余量](条文补录001.lean#L618) · [第 48 条 · 任一情形](条文补录001.lean#L637) · [第 49 条 · 日数余量](条文补录001.lean#L653) · [第 50 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 52 条 · 日数余量](条文补录001.lean#L668) · [第 53 条 · 期限余量](数值规则.lean#L188) · [第 54 条 · 明确事项核对](条文补录3001.lean#L38) · [第 55 条 · 分句条件义务](条文补录601.lean#L105) · [第 56 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 57 条 · 条件义务](条文补录401.lean#L275) · [第 58 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 59 条 · 明确事项核对](条文补录3001.lean#L51) · [第 60 条 · 条件义务](条文补录401.lean#L288) · [第 61 条 · 擅自行为禁止核对](条文补录14809.lean#L10) · [第 62 条 · 数量上限](条文补录101.lean#L339) · [第 63 条 · 条件禁止](条文补录401.lean#L301) · [第 64 条 · 阶段义务](条文补录501.lean#L145) · [第 65 条 · 日数余量](条文补录001.lean#L682) · [第 66 条 · 事后履责分支核对](条文补录3701.lean#L96) · [第 67 条 · 日数余量](条文补录001.lean#L696) · [第 68 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 69 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 70 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 71 条 · 并列行为核对](条文补录2301.lean#L82) · [第 72 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 73 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 74 条 · 办理程度核对](条文补录2501.lean#L156) · [第 75 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 76 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 77 条 · 逐年办理](条文补录1201.lean#L182) · [第 78 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 79 条 · 日数余量](条文补录001.lean#L711) · [第 80 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 81 条 · 办理管理主体](条文补录2201.lean#L129) · [第 82 条 · 分句条件义务](条文补录601.lean#L118) · [第 83 条 · 义务与禁止](条文补录601.lean#L131) · [第 84 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 85 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 86 条 · 日数余量](条文补录001.lean#L729) · [第 87 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 88 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 89 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 90 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 91 条 · 罚款区间](条文补录001.lean#L742) · [第 92 条 · 罚款区间](条文补录001.lean#L755) · [第 93 条 · 罚款区间](条文补录001.lean#L768) · [第 94 条 · 日数余量](条文补录001.lean#L782) · [第 95 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 96 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [97](济南市城乡规划条例.lean#L31) · [第 98 条 · 何时开始施行](条文补录001.lean#L795) |
| [济南市城市公共交通条例](原文/济南市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 4 条 · 并列原则核对](条文补录1401.lean#L182) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 支持职责核对](条文补录2801.lean#L117) · [第 7 条 · 比例下限](条文补录101.lean#L366) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 9 条 · 义务](行为规范001.lean#L529) · [第 10 条 · 分句条件义务](条文补录601.lean#L196) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 12 条 · 条件义务](条文补录401.lean#L392) · [第 13 条 · 阶段义务](条文补录501.lean#L171) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 15 条 · 办理管理主体](条文补录2201.lean#L168) · [第 16 条 · 分句条件义务](条文补录601.lean#L209) · [第 17 条 · 义务](行为规范001.lean#L533) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L390) · [第 19 条 · 日数余量](条文补录001.lean#L847) · [第 20 条 · 决定审批主体](条文补录2201.lean#L181) · [第 21 条 · 条件许可行为](条文补录901.lean#L220) · [第 22 条 · 义务](行为规范001.lean#L537) · [第 23 条 · 义务](行为规范001.lean#L541) · [第 24 条 · 提前量](条文补录101.lean#L379) · [第 25 条 · 义务](行为规范001.lean#L545) · [第 26 条 · 分项义务](条文补录301.lean#L485) · [第 27 条 · 分项义务](条文补录301.lean#L506) · [第 28 条 · 分项义务](条文补录301.lean#L526) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 30 条 · 年满周岁](条文补录101.lean#L390) · [第 31 条 · 年满周岁](条文补录101.lean#L405) · [第 32 条 · 分项义务](条文补录301.lean#L546) · [33](济南市城市公共交通条例.lean#L11) · [第 34 条 · 阶段义务](条文补录501.lean#L184) · [第 35 条 · 义务](行为规范001.lean#L549) · [第 36 条 · 义务](行为规范001.lean#L553) · [第 37 条 · 期限余量](数值规则.lean#L214) · [第 38 条 · 义务](行为规范001.lean#L557) · [第 39 条 · 义务](行为规范001.lean#L561) · [第 40 条 · 义务](行为规范001.lean#L565) · [第 41 条 · 倍数罚款](条文补录101.lean#L419) · [第 42 条 · 罚款区间](条文补录001.lean#L861) · [第 43 条 · 任一情形](条文补录001.lean#L874) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 49 条 · 何时开始施行](条文补录14202.lean#L174) |
| [济南市城市市容管理条例](原文/济南市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [3](济南市城市市容管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L572) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [6](济南市城市市容管理条例.lean#L22) · [第 7 条 · 义务](行为规范001.lean#L576) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [11](济南市城市市容管理条例.lean#L35) · [第 12 条 · 义务](行为规范001.lean#L580) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 17 条 · 禁止](行为规范001.lean#L584) · [第 18 条 · 普遍禁止](条文补录701.lean#L105) · [19](济南市城市市容管理条例.lean#L46) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 21 条 · 及时办理](条文补录1201.lean#L221) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 24 条 · 分句条件义务](条文补录601.lean#L248) · [第 25 条 · 禁止](行为规范001.lean#L588) · [第 26 条 · 及时办理](条文补录1201.lean#L234) · [第 27 条 · 及时办理](条文补录1201.lean#L247) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L416) · [第 29 条 · 分句条件义务](条文补录601.lean#L261) · [第 30 条 · 禁止](行为规范001.lean#L592) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 34 条 · 协调关系核对](条文补录2701.lean#L168) · [第 35 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 36 条 · 条件义务](条文补录401.lean#L405) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 38 条 · 条件义务](条文补录401.lean#L418) · [39](济南市城市市容管理条例.lean#L57) · [第 40 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 41 条 · 分句条件义务](条文补录601.lean#L274) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 46 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 47 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 49 条 · 及时办理](条文补录1201.lean#L260) · [第 50 条 · 义务](行为规范001.lean#L596) · [第 51 条 · 期限余量](数值规则.lean#L227) · [第 52 条 · 并列两项任务](条文补录1101.lean#L273) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [54](济南市城市市容管理条例.lean#L68) · [第 55 条 · 及时办理](条文补录1201.lean#L273) · [第 56 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 57 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 58 条 · 罚款区间](条文补录001.lean#L889) · [第 59 条 · 罚款区间](条文补录001.lean#L904) · [第 60 条 · 罚款区间](条文补录001.lean#L924) · [第 61 条 · 罚款区间](条文补录001.lean#L942) · [62](济南市城市市容管理条例.lean#L79) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L325) · [65](济南市城市市容管理条例.lean#L90) · [第 66 条 · 何时开始施行](条文补录14202.lean#L188) |
| [济南市城市建设档案管理规定](原文/济南市城市建设档案管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L567) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [6](济南市城市建设档案管理规定.lean#L11) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 8 条 · 标准规范核对](条文补录1401.lean#L195) · [第 9 条 · 说明与告知内容核对](条文补录3001.lean#L64) · [第 10 条 · 逐项要求的履行记录](条文补录12801.lean#L46) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 12 条 · 对字限定与同案行为核对](条文补录14803.lean#L11) · [第 13 条 · 选项和义务分句分别核对](条文补录10301.lean#L60) · [第 14 条 · 义务](行为规范001.lean#L603) · [第 15 条 · 必经手续要求](条文补录3501.lean#L13) · [第 16 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L607) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 19 条 · 罚款区间](数值规则.lean#L241) · [第 20 条 · 何时开始施行](条文补录14202.lean#L202) |
| [济南市城市轨道交通条例](原文/济南市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L607) · [第 3 条 · 并列原则核对](条文补录1401.lean#L234) · [第 4 条 · 义务](行为规范001.lean#L637) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 义务](行为规范001.lean#L641) · [第 8 条 · 规定要求核对](条文补录1401.lean#L247) · [第 9 条 · 规划方案核对](条文补录1401.lean#L260) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L181) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 14 条 · 组织实施主体](条文补录2201.lean#L207) · [第 15 条 · 可选行为记录](条文补录9901.lean#L126) · [第 16 条 · 制定编制主体](条文补录2201.lean#L220) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 18 条 · 分句条件义务](条文补录601.lean#L313) · [第 19 条 · 明示途径核对](条文补录2701.lean#L194) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 22 条 · 义务](行为规范001.lean#L645) · [第 23 条 · 分句条件义务](条文补录601.lean#L326) · [第 24 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 25 条 · 及时办理](条文补录1201.lean#L286) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 28 条 · 普遍禁止](条文补录701.lean#L118) · [29](济南市城市轨道交通条例.lean#L11) · [第 30 条 · 工作日数余量](条文补录001.lean#L970) · [第 31 条 · 条件义务](条文补录401.lean#L457) · [第 32 条 · 立即办理](条文补录1201.lean#L312) · [第 33 条 · 为字限定与同案行为核对](条文补录8101.lean#L131) · [第 34 条 · 义务](行为规范001.lean#L649) · [第 35 条 · 义务](行为规范001.lean#L653) · [第 36 条 · 义务](行为规范001.lean#L657) · [第 37 条 · 清单义务适用](条文补录2001.lean#L111) · [第 38 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 39 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 40 条 · 义务与禁止](条文补录601.lean#L339) · [第 41 条 · 会同办理事项与权限核对](条文补录9801.lean#L48) · [第 42 条 · 条件义务](条文补录401.lean#L470) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 44 条 · 义务](行为规范001.lean#L661) · [第 45 条 · 工作日数余量](条文补录001.lean#L991) · [第 46 条 · 义务](行为规范001.lean#L665) · [第 47 条 · 义务](行为规范001.lean#L669) · [第 48 条 · 义务](行为规范001.lean#L673) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 50 条 · 分项禁止](条文补录301.lean#L624) · [第 51 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 52 条 · 义务](行为规范001.lean#L677) · [第 53 条 · 义务](行为规范001.lean#L681) · [第 54 条 · 条件许可行为](条文补录901.lean#L233) · [第 55 条 · 立即办理](条文补录1201.lean#L325) · [第 56 条 · 普遍禁止](条文补录701.lean#L131) · [第 57 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 58 条 · 罚款区间](数值规则.lean#L254) · [第 59 条 · 罚款区间](条文补录001.lean#L1004) · [第 60 条 · 罚款区间](条文补录001.lean#L1020) · [第 61 条 · 罚款区间](条文补录001.lean#L1033) · [第 62 条 · 罚款区间](条文补录001.lean#L1048) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 64 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 65 条 · 何时开始施行](条文补录001.lean#L1061) |
| [济南市城市集中供热管理条例](原文/济南市城市集中供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L266) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 8 条 · 鼓励事项](条文补录1501.lean#L124) · [第 9 条 · 义务](行为规范001.lean#L703) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 12 条 · 规划方案核对](条文补录1401.lean#L273) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 14 条 · 规定要求核对](条文补录1401.lean#L286) · [第 15 条 · 并列义务](条文补录401.lean#L483) · [第 16 条 · 阶段义务](条文补录501.lean#L197) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 18 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 20 条 · 须事先取得同意](条文补录1301.lean#L494) · [第 21 条 · 义务](行为规范001.lean#L707) · [第 22 条 · 义务](行为规范001.lean#L711) · [第 23 条 · 标准规范核对](条文补录1401.lean#L299) · [第 24 条 · 义务](行为规范001.lean#L715) · [第 25 条 · 义务](行为规范001.lean#L719) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 29 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 30 条 · 并列行为核对](条文补录2301.lean#L124) · [31](济南市城市集中供热管理条例.lean#L11) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L250) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 34 条 · 义务](行为规范001.lean#L723) · [第 35 条 · 禁止](行为规范001.lean#L727) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 37 条 · 禁止](行为规范001.lean#L731) · [第 38 条 · 阶段义务](条文补录501.lean#L210) · [第 39 条 · 批准或同意等前提](条文补录501.lean#L223) · [第 40 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 41 条 · 罚款区间](条文补录001.lean#L1074) · [第 42 条 · 罚款区间](条文补录001.lean#L1089) · [第 43 条 · 罚款区间](数值规则.lean#L284) · [第 44 条 · 同版引条前件](条文补录10201.lean#L48) · [第 45 条 · 罚款区间](条文补录001.lean#L1106) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 47 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 49 条 · 条件许可行为](条文补录901.lean#L246) · [第 50 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 51 条 · 义务](行为规范001.lean#L735) · [第 52 条 · 何时开始施行](条文补录14202.lean#L230) |
| [济南市实施《中华人民共和国红十字会法》办法](原文/济南市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb) | 21 | [1](济南市实施《中华人民共和国红十字会法》办法.lean#L11) · [2](济南市实施《中华人民共和国红十字会法》办法.lean#L31) · [3](济南市实施《中华人民共和国红十字会法》办法.lean#L51) · [第 4 条 · 义务](行为规范001.lean#L56) · [第 5 条 · 主体许可行为](条文补录901.lean#L285) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [8](济南市实施《中华人民共和国红十字会法》办法.lean#L71) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L77) · [10](济南市实施《中华人民共和国红十字会法》办法.lean#L91) · [第 11 条 · 并列行为核对](条文补录2301.lean#L138) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 13 条 · 可选办理方式](条文补录3101.lean#L264) · [第 14 条 · 禁止](行为规范001.lean#L60) · [第 15 条 · 并列行为核对](条文补录2301.lean#L152) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [17](济南市实施《中华人民共和国红十字会法》办法.lean#L115) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 19 条 · 规定要求核对](条文补录1401.lean#L364) · [20](济南市实施《中华人民共和国红十字会法》办法.lean#L135) · [第 21 条 · 何时开始施行](条文补录14202.lean#L275) |
| [济南市山体保护办法](原文/济南市山体保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L671) · [第 3 条 · 并列原则核对](条文补录1401.lean#L377) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 6 条 · 直接负责事项](条文补录801.lean#L281) · [第 7 条 · 义务](行为规范001.lean#L811) · [第 8 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 9 条 · 义务](行为规范001.lean#L815) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L220) · [11](济南市山体保护办法.lean#L11) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 13 条 · 期间履责分支核对](条文补录3701.lean#L166) · [第 14 条 · 普遍禁止](条文补录701.lean#L183) · [第 15 条 · 禁止行为](条文补录001.lean#L1152) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 18 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 20 条 · 义务](行为规范001.lean#L819) · [第 21 条 · 及时办理](条文补录1201.lean#L364) · [第 22 条 · 完整前件与指定办理分支](条文补录13201.lean#L79) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 25 条 · 编制文件](条文补录1601.lean#L324) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 27 条 · 所列节点之后的承办核对](条文补录10601.lean#L80) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 29 条 · 义务](行为规范001.lean#L823) · [第 30 条 · 条件义务](条文补录401.lean#L535) · [第 31 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 32 条 · 罚款区间](数值规则.lean#L323) · [第 33 条 · 罚款区间](条文补录001.lean#L1175) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L429) · [36](济南市山体保护办法.lean#L21) · [第 37 条 · 何时开始施行](条文补录001.lean#L1188) |
| [济南市工会条例](原文/济南市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 3 条 · 义务](行为规范001.lean#L830) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [5](济南市工会条例.lean#L11) · [第 6 条 · 列明单位的具体履职事项](条文补录23601.lean#L10) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 9 条 · 分句条件义务](条文补录601.lean#L443) · [第 10 条 · 普遍禁止](条文补录701.lean#L196) · [第 11 条 · 期限余量](数值规则.lean#L336) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 13 条 · 阶段义务](条文补录501.lean#L288) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L247) · [第 15 条 · 阶段禁止](条文补录501.lean#L301) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L412) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 19 条 · 阶段义务](条文补录501.lean#L314) · [20](济南市工会条例.lean#L29) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 24 条 · 条件权利行使](条文补录901.lean#L298) · [第 25 条 · 办理场合与履行记录](条文补录10701.lean#L300) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 27 条 · 行使条件与完整事项](条文补录2101.lean#L103) · [第 28 条 · 组织职责核对](条文补录2801.lean#L156) · [第 29 条 · 禁止事项正反记录核对](条文补录9701.lean#L472) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 31 条 · 义务](行为规范001.lean#L834) · [32](济南市工会条例.lean#L69) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 34 条 · 逐年办理](条文补录1201.lean#L377) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [38](济南市工会条例.lean#L86) · [39](济南市工会条例.lean#L114) · [第 40 条 · 明示公职主体的承办范围](条文补录23601.lean#L32) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 43 条 · 任一情形](条文补录001.lean#L1201) · [第 44 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 46 条 · 何时开始施行](条文补录14401.lean#L14) |
| [济南市志愿服务条例](原文/济南市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 5 条 · 并列原则核对](条文补录1401.lean#L390) · [第 6 条 · 义务](行为规范001.lean#L67) · [第 7 条 · 并列三项任务](条文补录1101.lean#L403) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 9 条 · 清单义务适用](条文补录2001.lean#L125) · [第 10 条 · 清单权利适用](条文补录2001.lean#L139) · [11](济南市志愿服务条例.lean#L11) · [第 12 条 · 社会公开](条文补录1201.lean#L403) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 14 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 15 条 · 社会公开](条文补录1201.lean#L416) · [第 16 条 · 义务](行为规范001.lean#L71) · [第 17 条 · 义务](行为规范001.lean#L75) · [18](济南市志愿服务条例.lean#L22) · [第 19 条 · 向字限定与同案行为核对](条文补录8101.lean#L161) · [20](济南市志愿服务条例.lean#L32) · [第 21 条 · 阶段义务](条文补录501.lean#L366) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 23 条 · 办理管理主体](条文补录2201.lean#L285) · [第 24 条 · 按起止月日核对年度区间](条文补录31101.lean#L8) · [第 25 条 · 鼓励事项](条文补录1501.lean#L166) · [第 26 条 · 条件义务](条文补录401.lean#L665) · [第 27 条 · 义务](行为规范001.lean#L79) · [第 28 条 · 适用语境与选择办理](条文补录13801.lean#L96) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 31 条 · 条件许可行为](条文补录901.lean#L311) · [第 32 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 34 条 · 何时开始施行](条文补录14202.lean#L306) |
| [济南市房屋登记条例](原文/济南市房屋登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2) | 87 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L687) · [3](济南市房屋登记条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 并列原则核对](条文补录1401.lean#L442) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 7 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 11 条 · 主体许可行为](条文补录901.lean#L324) · [第 12 条 · 条件义务](条文补录401.lean#L704) · [第 13 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 14 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 15 条 · 日数余量](条文补录001.lean#L1449) · [第 16 条 · 任一情形](条文补录001.lean#L1463) · [第 17 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 18 条 · 分句条件义务](条文补录601.lean#L586) · [19](济南市房屋登记条例.lean#L26) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 21 条 · 触发事实下的可选路径记录](条文补录12301.lean#L64) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L292) · [第 23 条 · 义务](行为规范001.lean#L903) · [第 24 条 · 任一情形](条文补录001.lean#L1484) · [第 25 条 · 日数余量](条文补录001.lean#L1500) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L112) · [第 27 条 · 分项义务](条文补录301.lean#L704) · [第 28 条 · 分项义务](条文补录301.lean#L728) · [第 29 条 · 工作日数余量](条文补录001.lean#L1515) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 31 条 · 报告报送要求](条文补录2401.lean#L76) · [第 32 条 · 分项义务](条文补录301.lean#L750) · [33](济南市房屋登记条例.lean#L44) · [第 34 条 · 工作日数余量](条文补录001.lean#L1529) · [第 35 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 36 条 · 任一情形](条文补录001.lean#L1542) · [第 37 条 · 条件义务](条文补录401.lean#L717) · [第 38 条 · 工作日数余量](条文补录001.lean#L1560) · [第 39 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 41 条 · 触发事实下的义务记录](条文补录12301.lean#L81) · [第 42 条 · 日数余量](条文补录001.lean#L1573) · [第 43 条 · 工作日数余量](条文补录001.lean#L1586) · [第 44 条 · 触发事实下的义务记录](条文补录12301.lean#L98) · [第 45 条 · 条件义务](条文补录401.lean#L730) · [第 46 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 47 条 · 分项义务](条文补录301.lean#L773) · [第 48 条 · 分项义务](条文补录301.lean#L795) · [第 49 条 · 分项义务](条文补录301.lean#L816) · [第 50 条 · 工作日数余量](条文补录001.lean#L1599) · [第 51 条 · 办理场合下的义务记录](条文补录12301.lean#L115) · [第 52 条 · 分项义务](条文补录301.lean#L838) · [第 53 条 · 分项义务](条文补录301.lean#L857) · [第 54 条 · 并列方式核对](条文补录2301.lean#L180) · [第 55 条 · 任一情形](条文补录001.lean#L1612) · [第 56 条 · 分项义务](条文补录301.lean#L876) · [第 57 条 · 工作日数余量](条文补录001.lean#L1629) · [第 58 条 · 登记备案要求](条文补录2401.lean#L89) · [第 59 条 · 分项义务](条文补录301.lean#L895) · [第 60 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 61 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 62 条 · 分项义务](条文补录301.lean#L912) · [第 63 条 · 分项义务](条文补录301.lean#L933) · [第 64 条 · 分项义务](条文补录301.lean#L954) · [第 65 条 · 条件义务](条文补录401.lean#L743) · [第 66 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 67 条 · 工作日数余量](条文补录001.lean#L1642) · [第 68 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 69 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 70 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 71 条 · 分项义务](条文补录301.lean#L973) · [第 72 条 · 期限余量](数值规则.lean#L386) · [第 73 条 · 完整前件与排除分支](条文补录13201.lean#L96) · [第 74 条 · 前件和对应事项之同时办理](条文补录19501.lean#L98) · [第 75 条 · 条件许可行为](条文补录901.lean#L337) · [第 76 条 · 分项义务](条文补录301.lean#L993) · [第 77 条 · 分项义务](条文补录301.lean#L1012) · [第 78 条 · 工作日数余量](条文补录001.lean#L1655) · [第 79 条 · 日数余量](条文补录001.lean#L1669) · [第 80 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 81 条 · 条件授权分支核对](条文补录3701.lean#L264) · [第 82 条 · 完整前件与排除分支](条文补录13201.lean#L113) · [第 83 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 84 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 85 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 86 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 87 条 · 何时开始施行](条文补录14202.lean#L320) |
| [济南市机动车和非道路移动机械排气污染防治条例](原文/济南市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1124) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L506) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 6 条 · 推进职责核对](条文补录2801.lean#L299) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 9 条 · 加强工作](条文补录1701.lean#L246) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 11 条 · 及时办理](条文补录1201.lean#L494) · [第 12 条 · 适用语境与禁止行为](条文补录13801.lean#L113) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 15 条 · 条件义务](条文补录401.lean#L899) · [16](济南市机动车和非道路移动机械排气污染防治条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L168) · [第 18 条 · 义务](行为规范001.lean#L172) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 20 条 · 加强工作](条文补录1701.lean#L259) · [第 21 条 · 阶段禁止](条文补录501.lean#L418) · [第 22 条 · 条件义务](条文补录401.lean#L912) · [第 23 条 · 并列义务](条文补录401.lean#L925) · [第 24 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L338) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 27 条 · 义务](行为规范001.lean#L176) · [第 28 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 29 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L103) · [第 30 条 · 责任转致核对](条文补录3301.lean#L82) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 34 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 35 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L25) · [第 36 条 · 何时开始施行](条文补录14202.lean#L393) |
| [济南市村集体财务管理条例](原文/济南市村集体财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 办理管理主体](条文补录2201.lean#L324) · [第 3 条 · 职责分工事项](条文补录801.lean#L371) · [第 4 条 · 并列原则核对](条文补录1401.lean#L468) · [第 5 条 · 义务](行为规范001.lean#L183) · [第 6 条 · 义务](行为规范001.lean#L187) · [第 7 条 · 事前履责分支核对](条文补录3701.lean#L292) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 9 条 · 并列行为核对](条文补录2301.lean#L208) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 13 条 · 义务](行为规范001.lean#L191) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 18 条 · 完整引文语境下的选择办理](条文补录17801.lean#L83) · [第 19 条 · 义务](行为规范001.lean#L195) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 21 条 · 先义务后禁止分句核对](条文补录4901.lean#L46) · [第 22 条 · 明确事项核对](条文补录3001.lean#L90) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 24 条 · 另有规定分支的适用入口](条文补录30501.lean#L8) · [第 25 条 · 义务](行为规范001.lean#L199) · [第 26 条 · 义务](行为规范001.lean#L203) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 28 条 · 支持事项](条文补录1501.lean#L222) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 30 条 · 义务](行为规范001.lean#L207) · [31](济南市村集体财务管理条例.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L211) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 34 条 · 并列行为核对](条文补录2301.lean#L222) · [第 35 条 · 分期最低次数核对](条文补录5701.lean#L39) · [第 36 条 · 阶段义务](条文补录501.lean#L431) · [第 37 条 · 义务](行为规范001.lean#L215) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 42 条 · 何时开始施行](条文补录14202.lean#L407) |
| [济南市档案管理若干规定](原文/济南市档案管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [2](济南市档案管理若干规定.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L1065) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 5 条 · 阶段义务](条文补录501.lean#L444) · [第 6 条 · 期限余量](数值规则.lean#L453) · [第 7 条 · 阶段义务](条文补录501.lean#L457) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 9 条 · 按项核对可选方式](条文补录9301.lean#L250) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 11 条 · 按参照援引核对办理](条文补录9401.lean#L88) · [第 12 条 · 办理程度核对](条文补录2501.lean#L351) · [第 13 条 · 鼓励事项](条文补录1501.lean#L236) · [第 14 条 · 明列依据与可选行为核对](条文补录7401.lean#L86) · [第 15 条 · 鼓励事项](条文补录1501.lean#L250) · [16](济南市档案管理若干规定.lean#L24) · [第 17 条 · 签署事项核对](条文补录3001.lean#L103) · [第 18 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L66) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 20 条 · 办理程度核对](条文补录2501.lean#L364) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 23 条 · 何时开始施行](条文补录14202.lean#L421) |
| [济南市森林资源保护管理办法](原文/济南市森林资源保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 转引依据与办理记录](条文补录15001.lean#L10) · [第 3 条 · 直接负责事项](条文补录801.lean#L386) · [第 4 条 · 并列四项任务](条文补录1101.lean#L728) · [第 5 条 · 义务](行为规范001.lean#L1072) · [第 6 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [7](济南市森林资源保护管理办法.lean#L11) · [第 8 条 · 期限余量](数值规则.lean#L471) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L520) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 18 条 · 登记备案要求](条文补录2401.lean#L141) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 20 条 · 义务](行为规范001.lean#L1076) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 22 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L134) · [23](济南市森林资源保护管理办法.lean#L37) · [第 24 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 28 条 · 条件义务](条文补录401.lean#L938) · [第 29 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 30 条 · 条件义务](条文补录401.lean#L951) · [第 31 条 · 阶段义务](条文补录501.lean#L470) · [第 32 条 · 倍数罚款](条文补录101.lean#L492) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 34 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L249) · [第 35 条 · 义务](行为规范001.lean#L1080) · [第 36 条 · 何时开始施行](条文补录14202.lean#L438) |
| [济南市气象灾害防御条例](原文/济南市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467) | 43 | [1](济南市气象灾害防御条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1140) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 加强工作](条文补录1701.lean#L272) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 6 条 · 村居委员会职责](条文补录701.lean#L235) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 11 条 · 条件义务](条文补录401.lean#L964) · [第 12 条 · 并列五项任务](条文补录1101.lean#L741) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 14 条 · 义务](行为规范001.lean#L1087) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 16 条 · 分项义务](条文补录301.lean#L1157) · [第 17 条 · 并列行为核对](条文补录2301.lean#L236) · [第 18 条 · 并列三项任务](条文补录1101.lean#L754) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 20 条 · 义务](行为规范001.lean#L1091) · [第 21 条 · 组织开展活动](条文补录1701.lean#L285) · [22](济南市气象灾害防御条例.lean#L31) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 24 条 · 义务](行为规范001.lean#L1095) · [第 25 条 · 并列三项任务](条文补录1101.lean#L767) · [第 26 条 · 义务](行为规范001.lean#L1099) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 28 条 · 会同办理](条文补录1201.lean#L533) · [第 29 条 · 普遍禁止](条文补录701.lean#L248) · [第 30 条 · 及时办理](条文补录1201.lean#L546) · [第 31 条 · 阶段义务](条文补录501.lean#L483) · [第 32 条 · 并列义务](条文补录401.lean#L977) · [第 33 条 · 及时办理](条文补录1201.lean#L559) · [34](济南市气象灾害防御条例.lean#L55) · [35](济南市气象灾害防御条例.lean#L75) · [36](济南市气象灾害防御条例.lean#L104) · [37](济南市气象灾害防御条例.lean#L128) · [第 38 条 · 分句条件义务](条文补录601.lean#L677) · [39](济南市气象灾害防御条例.lean#L148) · [第 40 条 · 组织职责核对](条文补录2801.lean#L325) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 43 条 · 何时开始施行](条文补录001.lean#L1887) |
| [济南市水土保持管理办法](原文/济南市水土保持管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694) | 31 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 4 条 · 层级履行核对](条文补录4701.lean#L73) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 11 条 · 制定文件](条文补录1601.lean#L571) · [第 12 条 · 逐项禁令核对](条文补录4301.lean#L140) · [13](济南市水土保持管理办法.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 16 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 17 条 · 数量上限](条文补录101.lean#L508) · [第 18 条 · 阶段义务](条文补录501.lean#L509) · [第 19 条 · 条件义务](条文补录401.lean#L1003) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 21 条 · 义务](行为规范001.lean#L1113) · [第 22 条 · 罚款区间](条文补录001.lean#L1913) · [第 23 条 · 罚款区间](数值规则.lean#L504) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 26 条 · 同版引条前件](条文补录10201.lean#L66) · [第 27 条 · 罚款区间](条文补录001.lean#L1927) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 29 条 · 条件许可行为](条文补录901.lean#L454) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 31 条 · 何时开始施行](条文补录14202.lean#L466) |
| [济南市献血管理若干规定](原文/济南市献血管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c) | 15 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 鼓励事项](条文补录1501.lean#L278) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 各级职责](条文补录701.lean#L274) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 8 条 · 如实提供](条文补录1201.lean#L663) · [第 9 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 10 条 · 明列经办方与办理记录](条文补录12401.lean#L117) · [第 11 条 · 报请办理环节与受文机关](条文补录29201.lean#L8) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [13](济南市献血管理若干规定.lean#L11) · [14](济南市献血管理若干规定.lean#L27) · [第 15 条 · 何时开始施行](条文补录14202.lean#L536) |
| [济南市电动自行车消防安全管理规定](原文/济南市电动自行车消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1493) · [3](济南市电动自行车消防安全管理规定.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L339) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 6 条 · 条件义务](条文补录401.lean#L1315) · [第 7 条 · 义务](行为规范002.lean#L102) · [第 8 条 · 标准规范核对](条文补录1401.lean#L559) · [第 9 条 · 阶段义务](条文补录501.lean#L574) · [第 10 条 · 鼓励事项](条文补录1501.lean#L292) · [第 11 条 · 禁止行为](条文补录002.lean#L14) · [第 12 条 · 分句条件义务](条文补录601.lean#L976) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 14 条 · 义务](行为规范002.lean#L106) · [第 15 条 · 并列义务](条文补录401.lean#L1328) · [第 16 条 · 罚款区间](条文补录002.lean#L34) · [第 17 条 · 罚款区间](数值规则.lean#L609) · [第 18 条 · 罚款区间](条文补录002.lean#L48) · [第 19 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L191) · [第 20 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 21 条 · 何时开始施行](条文补录002.lean#L64) |
| [济南市矿产资源管理规定](原文/济南市矿产资源管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14806.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14815.lean#L11) · [第 3 条 · 机构身份与职责记录](条文补录14810.lean#L28) · [4](济南市矿产资源管理规定.lean#L11) · [第 5 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 6 条 · 义务](行为规范002.lean#L160) · [第 7 条 · 规定要求核对](条文补录1401.lean#L585) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 9 条 · 适用语境与履行义务](条文补录14816.lean#L11) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L33) · [第 11 条 · 期限余量](数值规则.lean#L627) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L249) · [第 13 条 · 数量上限](条文补录101.lean#L742) · [第 14 条 · 日数余量](条文补录002.lean#L90) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 17 条 · 并列依据核对](条文补录2301.lean#L320) · [18](济南市矿产资源管理规定.lean#L42) · [第 19 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 22 条 · 罚款上限](条文补录101.lean#L753) · [第 23 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 25 条 · 日数余量](条文补录002.lean#L104) · [第 26 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 28 条 · 何时开始施行](条文补录14202.lean#L578) |
| [济南市社会治安综合治理条例](原文/济南市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [3](济南市社会治安综合治理条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 5 条 · 并列义务](条文补录401.lean#L1341) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L267) · [第 8 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 9 条 · 并列义务](条文补录401.lean#L1354) · [第 10 条 · 直接负责事项](条文补录801.lean#L566) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L222) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 15 条 · 义务](行为规范001.lean#L226) · [16](济南市社会治安综合治理条例.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L230) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L390) · [19](济南市社会治安综合治理条例.lean#L43) · [第 20 条 · 义务](行为规范001.lean#L234) · [第 21 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [22](济南市社会治安综合治理条例.lean#L58) · [第 23 条 · 支持职责核对](条文补录2801.lean#L403) · [第 24 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 26 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L300) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 28 条 · 及时办理](条文补录1201.lean#L767) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 30 条 · 协同原则与两端核对](条文补录14812.lean#L11) · [第 31 条 · 政策表述与资格](条文补录1901.lean#L559) · [第 32 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L284) · [第 33 条 · 前件合读与禁止行为](条文补录15301.lean#L497) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [37](济南市社会治安综合治理条例.lean#L74) |
| [济南市禁止燃放烟花爆竹的规定](原文/济南市禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96) | 19 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1526) · [3](济南市禁止燃放烟花爆竹的规定.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L581) · [第 5 条 · 明列经办方与办理记录](条文补录14801.lean#L27) · [6](济南市禁止燃放烟花爆竹的规定.lean#L29) · [7](济南市禁止燃放烟花爆竹的规定.lean#L44) · [第 8 条 · 阶段禁止](条文补录501.lean#L600) · [9](济南市禁止燃放烟花爆竹的规定.lean#L74) · [第 10 条 · 完整前件与指定办理分支](条文补录14804.lean#L28) · [第 11 条 · 政策表述与事项](条文补录14813.lean#L13) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 13 条 · 罚款区间](条文补录002.lean#L117) · [14](济南市禁止燃放烟花爆竹的规定.lean#L90) · [第 15 条 · 罚款区间](数值规则.lean#L640) · [16](济南市禁止燃放烟花爆竹的规定.lean#L105) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 19 条 · 何时开始施行](条文补录14401.lean#L42) |
| [济南市科学技术进步条例](原文/济南市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L1542) · [第 3 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L337) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 6 条 · 会同办理](条文补录1201.lean#L780) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 9 条 · 义务](行为规范001.lean#L241) · [第 10 条 · 义务](行为规范001.lean#L245) · [第 11 条 · 并列两项任务](条文补录1101.lean#L988) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 17 条 · 鼓励事项](条文补录1501.lean#L334) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 19 条 · 受保护事项及适用前提](条文补录23201.lean#L8) · [第 20 条 · 期间履责分支核对](条文补录3701.lean#L376) · [第 21 条 · 首项明确行为的选择办理](条文补录18401.lean#L164) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 23 条 · 会同办理](条文补录1201.lean#L793) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L923) · [25](济南市科学技术进步条例.lean#L11) · [第 26 条 · 比例下限](条文补录101.lean#L766) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L390) · [第 28 条 · 加强工作](条文补录1701.lean#L363) · [第 29 条 · 义务](行为规范001.lean#L249) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L533) · [第 32 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 33 条 · 处分对象及认定核对](条文补录13701.lean#L209) · [第 34 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 37 条 · 条件许可行为](条文补录901.lean#L545) · [第 38 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 39 条 · 何时开始施行](条文补录14202.lean#L592) |
| [济南市绩效管理条例](原文/济南市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 7 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [8](济南市绩效管理条例.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L167) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 11 条 · 日数余量](条文补录002.lean#L131) · [第 12 条 · 分句条件义务](条文补录601.lean#L1028) · [第 13 条 · 义务](行为规范002.lean#L171) · [第 14 条 · 义务限定核对·实施方](条文补录10001.lean#L96) · [第 15 条 · 工作日数余量](条文补录002.lean#L146) · [第 16 条 · 义务](行为规范002.lean#L175) · [第 17 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 19 条 · 组织实施主体](条文补录2201.lean#L376) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L362) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 24 条 · 决定审批主体](条文补录2201.lean#L389) · [第 25 条 · 义务](行为规范002.lean#L179) · [第 26 条 · 期限余量](数值规则.lean#L653) · [第 27 条 · 义务](行为规范002.lean#L183) · [28](济南市绩效管理条例.lean#L23) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L350) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 33 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 34 条 · 法律法规转致](条文补录1001.lean#L780) · [35](济南市绩效管理条例.lean#L33) · [第 36 条 · 何时开始施行](条文补录002.lean#L160) |
| [济南市职业技能鉴定管理条例](原文/济南市职业技能鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 4 条 · 配合职责核对](条文补录2801.lean#L455) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [7](济南市职业技能鉴定管理条例.lean#L11) · [第 8 条 · 期限余量](数值规则.lean#L681) · [第 9 条 · 义务](行为规范002.lean#L213) · [第 10 条 · 可选行为及其限定核对](条文补录7601.lean#L652) · [第 11 条 · 义务](行为规范002.lean#L217) · [第 12 条 · 主体许可行为](条文补录901.lean#L558) · [第 13 条 · 规定要求核对](条文补录1401.lean#L598) · [第 14 条 · 列举条件择一核对](条文补录4201.lean#L277) · [第 15 条 · 列举条件择一核对](条文补录4201.lean#L291) · [第 16 条 · 列举条件择一核对](条文补录4201.lean#L305) · [第 17 条 · 列举条件择一核对](条文补录4201.lean#L319) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L376) · [第 19 条 · 制定编制主体](条文补录2201.lean#L402) · [第 20 条 · 义务](行为规范002.lean#L221) · [第 21 条 · 数量下限](条文补录101.lean#L810) · [第 22 条 · 义务](行为规范002.lean#L225) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L282) · [第 24 条 · 日数余量](条文补录002.lean#L219) · [第 25 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 26 条 · 任一情形](条文补录002.lean#L232) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L227) · [第 29 条 · 阶段义务](条文补录501.lean#L626) · [第 30 条 · 条件许可行为](条文补录901.lean#L571) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 32 条 · 何时开始施行](条文补录14202.lean#L623) |
| [济南市节约用水条例](原文/济南市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L192) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1053) · [第 8 条 · 义务](行为规范002.lean#L232) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 10 条 · 直接负责事项](条文补录801.lean#L626) · [第 11 条 · 义务](行为规范002.lean#L236) · [第 12 条 · 义务](行为规范002.lean#L240) · [第 13 条 · 条件义务](条文补录401.lean#L1367) · [第 14 条 · 条件许可行为](条文补录901.lean#L584) · [第 15 条 · 义务](行为规范002.lean#L244) · [第 16 条 · 义务](行为规范002.lean#L248) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 18 条 · 组织职责核对](条文补录2801.lean#L468) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L235) · [第 20 条 · 组织活动](条文补录1701.lean#L402) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 22 条 · 清单义务适用](条文补录2001.lean#L195) · [第 23 条 · 义务](行为规范002.lean#L252) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 25 条 · 义务限定核对·原则要求](条文补录10001.lean#L117) · [第 26 条 · 鼓励事项](条文补录1501.lean#L404) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 30 条 · 统筹职责核对](条文补录2801.lean#L494) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L318) · [33](济南市节约用水条例.lean#L11) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 35 条 · 责任转致核对](条文补录3301.lean#L180) · [第 36 条 · 罚款区间](条文补录002.lean#L250) · [第 37 条 · 罚款区间](数值规则.lean#L699) · [第 38 条 · 罚款区间](条文补录002.lean#L268) · [第 39 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L64) · [第 40 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 41 条 · 何时开始施行](条文补录14202.lean#L637) |
| [济南市防震减灾条例](原文/济南市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e) | 50 | [1](济南市防震减灾条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1574) · [第 3 条 · 层级履行核对](条文补录4701.lean#L88) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L131) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L520) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L39) · [9](济南市防震减灾条例.lean#L22) · [10](济南市防震减灾条例.lean#L37) · [第 11 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 12 条 · 登记备案要求](条文补录2401.lean#L154) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 16 条 · 普遍禁止](条文补录701.lean#L378) · [第 17 条 · 普遍禁止](条文补录701.lean#L391) · [第 18 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [19](济南市防震减灾条例.lean#L48) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 22 条 · 直接负责事项](条文补录801.lean#L686) · [第 23 条 · 直接负责事项](条文补录801.lean#L701) · [第 24 条 · 直接负责事项](条文补录801.lean#L716) · [第 25 条 · 并列义务](条文补录401.lean#L1419) · [第 26 条 · 义务](行为规范002.lean#L301) · [第 27 条 · 条件义务](条文补录401.lean#L1432) · [第 28 条 · 加强工作](条文补录1701.lean#L428) · [第 29 条 · 组织活动](条文补录1701.lean#L441) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 31 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L831) · [第 34 条 · 组织开展活动](条文补录1701.lean#L454) · [第 35 条 · 鼓励事项](条文补录1501.lean#L418) · [第 36 条 · 登记备案要求](条文补录2401.lean#L167) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 38 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 39 条 · 前件合读与选择办理](条文补录15301.lean#L605) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L845) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L1158) · [第 42 条 · 并列义务](条文补录401.lean#L1445) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 44 条 · 阶段义务](条文补录501.lean#L691) · [第 45 条 · 罚款区间](数值规则.lean#L738) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [第 47 条 · 罚款区间](条文补录002.lean#L369) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 50 条 · 何时开始施行](条文补录14202.lean#L682) |
| [济南市院前医疗急救条例](原文/济南市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L1590) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 4 条 · 加强工作](条文补录1701.lean#L467) · [第 5 条 · 明示公职主体的承办范围](条文补录23601.lean#L54) · [第 6 条 · 公示公开要求](条文补录2401.lean#L180) · [7](济南市院前医疗急救条例.lean#L11) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 9 条 · 规定要求核对](条文补录1401.lean#L611) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 11 条 · 义务](行为规范002.lean#L308) · [第 12 条 · 清单职责适用](条文补录2001.lean#L209) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 14 条 · 阶段义务](条文补录501.lean#L704) · [第 15 条 · 清单职责适用](条文补录2001.lean#L223) · [第 16 条 · 义务](行为规范002.lean#L312) · [第 17 条 · 周期办理](条文补录1201.lean#L858) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L265) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 21 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L101) · [22](济南市院前医疗急救条例.lean#L21) · [第 23 条 · 义务](行为规范002.lean#L316) · [第 24 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L120) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L138) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L156) · [第 27 条 · 周期办理](条文补录1201.lean#L871) · [第 28 条 · 阶段义务](条文补录501.lean#L717) · [第 29 条 · 义务](行为规范002.lean#L320) · [30](济南市院前医疗急救条例.lean#L31) · [第 31 条 · 义务](行为规范002.lean#L324) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L533) · [第 33 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 34 条 · 公示公开要求](条文补录2401.lean#L193) · [第 35 条 · 首项核对列明范围](条文补录17501.lean#L96) · [36](济南市院前医疗急救条例.lean#L41) · [37](济南市院前医疗急救条例.lean#L51) · [第 38 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 39 条 · 责任转致核对](条文补录3301.lean#L208) · [第 40 条 · 罚款区间](条文补录002.lean#L382) · [第 41 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L29) · [第 42 条 · 罚款区间](数值规则.lean#L751) · [第 43 条 · 罚款区间](条文补录002.lean#L399) · [第 44 条 · 罚款区间](条文补录002.lean#L412) · [第 45 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 46 条 · 何时开始施行](条文补录002.lean#L425) |
| [济南市黄河流域水资源节约集约利用规定](原文/济南市黄河流域水资源节约集约利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L857) · [第 7 条 · 并列原则核对](条文补录1401.lean#L624) · [第 8 条 · 办理程度核对](条文补录2501.lean#L546) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L870) · [第 10 条 · 条件禁止](条文补录401.lean#L1458) · [第 11 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 12 条 · 办理程度核对](条文补录2501.lean#L559) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 16 条 · 并列义务](条文补录401.lean#L1471) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L883) · [18](济南市黄河流域水资源节约集约利用规定.lean#L11) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 20 条 · 罚款区间](数值规则.lean#L764) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 22 条 · 何时开始施行](条文补录002.lean#L438) |
| [济南高新技术产业开发区条例](原文/济南高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee) | 62 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 3 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 4 条 · 义务](行为规范002.lean#L331) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L441) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 10 条 · 可选行为记录](条文补录9901.lean#L183) · [第 11 条 · 条件义务](条文补录401.lean#L1484) · [第 12 条 · 完整引文语境下的选择办理](条文补录17801.lean#L119) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L884) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 15 条 · 主体许可行为](条文补录901.lean#L597) · [第 16 条 · 义务](行为规范002.lean#L335) · [第 17 条 · 义务](行为规范002.lean#L339) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 21 条 · 可选行为记录](条文补录9901.lean#L202) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L415) · [第 24 条 · 办理程度核对](条文补录2501.lean#L572) · [第 25 条 · 鼓励事项](条文补录1501.lean#L446) · [第 26 条 · 办理管理主体](条文补录2201.lean#L428) · [第 27 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 31 条 · 鼓励事项](条文补录1501.lean#L460) · [第 32 条 · 主体许可行为](条文补录901.lean#L610) · [第 33 条 · 主体许可行为](条文补录901.lean#L623) · [第 34 条 · 鼓励事项](条文补录1501.lean#L474) · [第 35 条 · 主体许可行为](条文补录901.lean#L636) · [第 36 条 · 条件义务](条文补录401.lean#L1497) · [第 37 条 · 分句条件义务](条文补录601.lean#L1171) · [第 38 条 · 主体许可行为](条文补录901.lean#L649) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L480) · [第 40 条 · 义务](行为规范002.lean#L343) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 42 条 · 义务和选项分句分别核对](条文补录10301.lean#L124) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 44 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 45 条 · 义务](行为规范002.lean#L347) · [第 46 条 · 可选事项正反记录核对](条文补录9701.lean#L772) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 48 条 · 规划方案核对](条文补录1401.lean#L637) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 51 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 54 条 · 制度运行与推行核对](条文补录7201.lean#L251) · [55](济南高新技术产业开发区条例.lean#L11) · [第 56 条 · 阶段义务](条文补录501.lean#L730) · [第 57 条 · 期限余量](数值规则.lean#L779) · [第 58 条 · 分句条件义务](条文补录601.lean#L1184) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L375) · [第 60 条 · 条件许可行为](条文补录901.lean#L662) · [第 61 条 · 义务](行为规范002.lean#L351) · [第 62 条 · 何时开始施行](条文补录14202.lean#L696) |
| [济南市人民代表大会常务委员会讨论决定重大事项的规定](原文/济南市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 主体许可行为](条文补录901.lean#L25) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 9 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 15 条 · 可选决策程序](条文补录3101.lean#L12) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [第 20 条 · 逐年办理](条文补录1201.lean#L13) · [第 21 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 22 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 23 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L76) |
| [济南市促进企业技术进步条例](原文/济南市促进企业技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L332) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 11 条 · 并列三项任务](条文补录1101.lean#L117) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 13 条 · 并列三项任务](条文补录1101.lean#L130) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 15 条 · 并列四项任务](条文补录1101.lean#L143) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 29 条 · 义务](行为规范001.lean#L336) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 32 条 · 何时开始施行](条文补录001.lean#L153) |
| [济南市停车条例](原文/济南市停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 义务](行为规范001.lean#L362) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 13 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 17 条 · 条件许可行为](条文补录901.lean#L77) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 20 条 · 标准规范核对](条文补录1401.lean#L52) · [第 21 条 · 分项义务](条文补录301.lean#L182) · [第 22 条 · 分项义务](条文补录301.lean#L210) · [第 23 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L97) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 25 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 28 条 · 分项义务](条文补录301.lean#L231) · [第 29 条 · 鼓励事项](条文补录1501.lean#L54) · [第 30 条 · 禁止](行为规范001.lean#L366) · [第 31 条 · 条件义务](条文补录401.lean#L106) · [第 32 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 33 条 · 分项义务](条文补录301.lean#L255) · [第 34 条 · 周期办理](条文补录1201.lean#L78) · [第 35 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 37 条 · 义务](行为规范001.lean#L370) · [第 38 条 · 会同办理](条文补录1201.lean#L91) · [第 39 条 · 主体权利行使](条文补录901.lean#L90) · [第 40 条 · 支持事项](条文补录1501.lean#L68) · [第 41 条 · 责任转致核对](条文补录3301.lean#L12) · [第 42 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 44 条 · 罚款区间](数值规则.lean#L69) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 46 条 · 何时开始施行](条文补录14202.lean#L59) |
| [济南市农村成人教育若干规定](原文/济南市农村成人教育若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388) | 20 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L34) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 同句分段核对权利与义务](条文补录13001.lean#L30) · [第 8 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 10 条 · 主体许可行为](条文补录901.lean#L129) · [第 11 条 · 义务](行为规范001.lean#L38) · [第 12 条 · 规定要求核对](条文补录1401.lean#L91) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 15 条 · 鼓励事项](条文补录1501.lean#L82) · [第 16 条 · 比例下限](条文补录101.lean#L193) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 19 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 20 条 · 何时开始施行](条文补录14202.lean#L101) |
| [济南市单用途预付卡管理条例](原文/济南市单用途预付卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L313) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L384) · [第 5 条 · 义务](行为规范001.lean#L388) · [第 6 条 · 并列两项任务](条文补录1101.lean#L195) · [第 7 条 · 义务](行为规范001.lean#L392) · [第 8 条 · 并列四项任务](条文补录1101.lean#L208) · [第 9 条 · 规定要求核对](条文补录1401.lean#L104) · [第 10 条 · 任一情形](条文补录001.lean#L249) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L268) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 18 条 · 义务](行为规范001.lean#L396) · [第 19 条 · 条件许可行为](条文补录901.lean#L142) · [第 20 条 · 提前量](条文补录101.lean#L211) · [第 21 条 · 义务](行为规范001.lean#L400) · [第 22 条 · 明示途径核对](条文补录2701.lean#L64) · [第 23 条 · 义务](行为规范001.lean#L404) · [第 24 条 · 义务](行为规范001.lean#L408) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 28 条 · 倍数罚款](条文补录101.lean#L222) · [第 29 条 · 罚款区间](条文补录001.lean#L282) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 32 条 · 排除适用与事项核对](条文补录8501.lean#L67) · [33](施行日期.lean#L1) |
| [济南市历史文化名城保护条例](原文/济南市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L330) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 8 条 · 组织开展活动](条文补录1701.lean#L90) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 10 条 · 及时办理](条文补录1201.lean#L104) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L415) · [第 13 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L131) · [第 14 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L197) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 19 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 20 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 分项义务](条文补录301.lean#L346) · [第 22 条 · 办理程度核对](条文补录2501.lean#L117) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 24 条 · 义务](行为规范001.lean#L419) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 27 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 30 条 · 可选行为记录](条文补录9901.lean#L88) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 32 条 · 签署事项核对](条文补录3001.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L423) · [第 34 条 · 条件许可行为](条文补录901.lean#L155) · [第 35 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 39 条 · 分项义务](条文补录301.lean#L368) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 41 条 · 会同办理](条文补录1201.lean#L117) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 43 条 · 协调关系核对](条文补录2701.lean#L90) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 45 条 · 条件义务](条文补录401.lean#L210) · [第 46 条 · 规定要求核对](条文补录1401.lean#L130) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 49 条 · 主体许可行为](条文补录901.lean#L168) · [第 50 条 · 可选办理方式](条文补录3101.lean#L68) · [第 51 条 · 并列两项任务](条文补录1101.lean#L221) · [第 52 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 54 条 · 罚款区间](条文补录001.lean#L295) · [第 55 条 · 罚款区间](数值规则.lean#L149) · [第 56 条 · 罚款区间](条文补录001.lean#L312) · [第 57 条 · 罚款区间](条文补录001.lean#L325) · [第 58 条 · 罚款区间](条文补录001.lean#L341) · [第 59 条 · 罚款区间](条文补录001.lean#L354) · [第 60 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 61 条 · 何时开始施行](条文补录001.lean#L367) |
| [济南市城市中小学校校舍场地管理办法](原文/济南市城市中小学校校舍场地管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37) | 29 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 5 条 · 义务](行为规范001.lean#L45) · [第 6 条 · 擅自行为限制](条文补录1301.lean#L299) · [第 7 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 分句条件义务](条文补录601.lean#L157) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 12 条 · 条件义务](条文补录401.lean#L314) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 18 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 23 条 · 义务](行为规范001.lean#L49) · [第 24 条 · 分句条件义务](条文补录601.lean#L170) · [第 25 条 · 条件许可行为](条文补录901.lean#L194) · [第 26 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 27 条 · 可选参照与事项核对](条文补录8501.lean#L123) · [第 28 条 · 主体许可行为](条文补录901.lean#L207) · [第 29 条 · 何时开始施行](条文补录14202.lean#L146) |
| [济南市城市供水条例](原文/济南市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L469) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 6 条 · 义务](行为规范001.lean#L502) · [第 7 条 · 条件义务](条文补录401.lean#L327) · [第 8 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 11 条 · 阶段义务](条文补录501.lean#L158) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L220) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 14 条 · 义务](行为规范001.lean#L506) · [第 15 条 · 条件义务](条文补录401.lean#L340) · [第 16 条 · 条件义务](条文补录401.lean#L353) · [第 17 条 · 报告报送要求](条文补录2401.lean#L50) · [第 18 条 · 制定编制主体](条文补录2201.lean#L142) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 20 条 · 周期办理](条文补录1201.lean#L195) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L351) · [第 22 条 · 并列两项任务](条文补录1101.lean#L260) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 24 条 · 立即办理](条文补录1201.lean#L208) · [第 25 条 · 符合要求核对](条文补录3801.lean#L40) · [第 26 条 · 并列行为核对](条文补录2301.lean#L110) · [第 27 条 · 义务](行为规范001.lean#L510) · [第 28 条 · 规定要求核对](条文补录1401.lean#L169) · [第 29 条 · 禁止性分句的行为核对](条文补录30201.lean#L32) · [第 30 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 31 条 · 分句条件义务](条文补录601.lean#L183) · [第 32 条 · 制定编制主体](条文补录2201.lean#L155) · [第 33 条 · 条件义务](条文补录401.lean#L366) · [第 34 条 · 条件义务](条文补录401.lean#L379) · [第 35 条 · 提前量](条文补录101.lean#L354) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 37 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 38 条 · 工作日数余量](条文补录001.lean#L808) · [第 39 条 · 义务](行为规范001.lean#L514) · [第 40 条 · 日数余量](条文补录001.lean#L821) · [第 41 条 · 义务](行为规范001.lean#L518) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 44 条 · 义务](行为规范001.lean#L522) · [第 45 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 47 条 · 期限余量](数值规则.lean#L201) · [第 48 条 · 罚款区间](条文补录001.lean#L834) · [第 49 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 52 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 53 条 · 何时开始施行](条文补录14202.lean#L160) |
| [济南市城市更新条例](原文/济南市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L583) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L614) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 鼓励事项](条文补录1501.lean#L96) · [第 7 条 · 义务](行为规范001.lean#L618) · [第 8 条 · 并列三项任务](条文补录1101.lean#L286) · [第 9 条 · 义务](行为规范001.lean#L622) · [第 10 条 · 义务](行为规范001.lean#L626) · [第 11 条 · 并列两项任务](条文补录1101.lean#L299) · [第 12 条 · 清单权利适用](条文补录2001.lean#L69) · [第 13 条 · 清单义务适用](条文补录2001.lean#L83) · [第 14 条 · 清单义务适用](条文补录2001.lean#L97) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 16 条 · 条件义务](条文补录401.lean#L431) · [第 17 条 · 决定审批主体](条文补录2201.lean#L194) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 20 条 · 条件义务](条文补录401.lean#L444) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 27 条 · 义务](行为规范001.lean#L630) · [第 28 条 · 规定要求核对](条文补录1401.lean#L208) · [第 29 条 · 可选办理方式](条文补录3101.lean#L208) · [第 30 条 · 分句条件义务](条文补录601.lean#L287) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 32 条 · 可选行为记录](条文补录9901.lean#L107) · [第 33 条 · 并列两项任务](条文补录1101.lean#L312) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 35 条 · 可选办理方式](条文补录3101.lean#L222) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 37 条 · 规定要求核对](条文补录1401.lean#L221) · [第 38 条 · 并列两项任务](条文补录1101.lean#L325) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 41 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 42 条 · 加强工作](条文补录1701.lean#L129) · [第 43 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 44 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 45 条 · 责任转致核对](条文补录3301.lean#L54) · [第 46 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 47 条 · 何时开始施行](条文补录001.lean#L957) |
| [济南市城市道路井盖设施管理规定](原文/济南市城市道路井盖设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 办理管理主体](条文补录2201.lean#L233) · [第 5 条 · 义务](行为规范001.lean#L688) · [第 6 条 · 义务](行为规范001.lean#L692) · [第 7 条 · 立即办理](条文补录1201.lean#L338) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L696) · [第 10 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 11 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 12 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 13 条 · 罚款区间](数值规则.lean#L271) · [第 14 条 · 条件授权分支核对](条文补录3701.lean#L138) · [第 15 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 16 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 17 条 · 何时开始施行](条文补录14202.lean#L216) |
| [济南市大气污染防治条例](原文/济南市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L655) · [第 3 条 · 并列原则核对](条文补录1401.lean#L312) · [第 4 条 · 村居委员会职责](条文补录701.lean#L144) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 7 条 · 制定编制主体](条文补录2201.lean#L246) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 9 条 · 编制文件](条文补录1601.lean#L285) · [第 10 条 · 义务](行为规范001.lean#L742) · [第 11 条 · 阶段义务](条文补录501.lean#L236) · [第 12 条 · 明示途径核对](条文补录2701.lean#L207) · [第 13 条 · 义务](行为规范001.lean#L746) · [第 14 条 · 义务](行为规范001.lean#L750) · [第 15 条 · 主体许可行为](条文补录901.lean#L259) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 18 条 · 并列三项任务](条文补录1101.lean#L338) · [第 19 条 · 义务](行为规范001.lean#L754) · [第 20 条 · 义务](行为规范001.lean#L758) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 22 条 · 义务](行为规范001.lean#L762) · [第 23 条 · 义务](行为规范001.lean#L766) · [第 24 条 · 义务](行为规范001.lean#L770) · [第 25 条 · 并列两项任务](条文补录1101.lean#L351) · [第 26 条 · 制定文件](条文补录1601.lean#L298) · [第 27 条 · 明确事项核对](条文补录3001.lean#L77) · [第 28 条 · 义务](行为规范001.lean#L774) · [第 29 条 · 同句分段核对义务与禁止](条文补录14811.lean#L12) · [第 30 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 31 条 · 规定要求核对](条文补录1401.lean#L325) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 33 条 · 条件禁止](条文补录401.lean#L496) · [第 34 条 · 义务](行为规范001.lean#L778) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 36 条 · 规定要求核对](条文补录1401.lean#L338) · [第 37 条 · 义务](行为规范001.lean#L782) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 41 条 · 罚款区间](数值规则.lean#L297) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L152) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 44 条 · 何时开始施行](条文补录14202.lean#L247) |
| [济南市妇女权益保障若干规定](原文/济南市妇女权益保障若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 制定文件](条文补录1601.lean#L311) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 5 条 · 可选行为逐份记录核对](条文补录9101.lean#L138) · [第 6 条 · 村居委员会职责](条文补录701.lean#L157) · [第 7 条 · 阶段义务](条文补录501.lean#L249) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 10 条 · 分句条件义务](条文补录601.lean#L352) · [第 11 条 · 阶段义务](条文补录501.lean#L262) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 14 条 · 组织开展活动](条文补录1701.lean#L142) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 16 条 · 义务](行为规范001.lean#L789) · [第 17 条 · 条件下的两项禁止](条文补录601.lean#L365) · [第 18 条 · 分句条件义务](条文补录601.lean#L378) · [第 19 条 · 义务](行为规范001.lean#L793) · [第 20 条 · 逐年办理](条文补录1201.lean#L351) · [第 21 条 · 办理管理主体](条文补录2201.lean#L259) · [第 22 条 · 条件义务](条文补录401.lean#L509) · [第 23 条 · 普遍禁止](条文补录701.lean#L170) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 26 条 · 义务](行为规范001.lean#L797) · [第 27 条 · 分句条件义务](条文补录601.lean#L391) · [第 28 条 · 阶段义务](条文补录501.lean#L275) · [第 29 条 · 层级履行核对](条文补录4701.lean#L28) · [第 30 条 · 权利和选项分句分别核对](条文补录10301.lean#L76) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L54) · [第 32 条 · 期限余量](数值规则.lean#L310) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 35 条 · 何时开始施行](条文补录14202.lean#L261) |
| [济南市宗教事务管理条例](原文/济南市宗教事务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 两项禁止](条文补录601.lean#L404) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 规定要求核对](条文补录1401.lean#L351) · [第 6 条 · 并列三项任务](条文补录1101.lean#L364) · [第 7 条 · 义务](行为规范001.lean#L804) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 9 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 11 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 13 条 · 并列四项任务](条文补录1101.lean#L377) · [第 14 条 · 条件禁止](条文补录401.lean#L522) · [第 15 条 · 登记备案要求](条文补录2401.lean#L63) · [第 16 条 · 任一情形](条文补录001.lean#L1123) · [第 17 条 · 两项禁止](条文补录601.lean#L417) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 21 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 22 条 · 主体许可行为](条文补录901.lean#L272) · [第 23 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 25 条 · 何时开始施行](条文补录001.lean#L1139) |
| [济南市市政设施管理条例](原文/济南市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 7 条 · 可选办理依据核对](条文补录6301.lean#L58) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L841) · [第 10 条 · 义务](行为规范001.lean#L845) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 12 条 · 征求职责核对](条文补录2801.lean#L169) · [第 13 条 · 组织实施主体](条文补录2201.lean#L272) · [第 14 条 · 条件义务](条文补录401.lean#L548) · [第 15 条 · 阶段义务](条文补录501.lean#L327) · [第 16 条 · 义务](行为规范001.lean#L849) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 18 条 · 阶段义务](条文补录501.lean#L340) · [第 19 条 · 及时办理](条文补录1201.lean#L390) · [第 20 条 · 义务](行为规范001.lean#L853) · [第 21 条 · 阶段义务](条文补录501.lean#L353) · [第 22 条 · 条件义务](条文补录401.lean#L561) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 25 条 · 义务](行为规范001.lean#L857) · [第 26 条 · 义务](行为规范001.lean#L861) · [第 27 条 · 禁止](行为规范001.lean#L865) · [第 28 条 · 条件义务](条文补录401.lean#L574) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 31 条 · 工作日数余量](条文补录001.lean#L1224) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 33 条 · 条件义务](条文补录401.lean#L587) · [第 34 条 · 逐项履行和适用性核对](条文补录7901.lean#L96) · [第 35 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L199) · [第 36 条 · 禁止行为](条文补录001.lean#L1238) · [第 37 条 · 提前量](条文补录101.lean#L433) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 41 条 · 义务](行为规范001.lean#L869) · [第 42 条 · 义务](行为规范001.lean#L873) · [第 43 条 · 分句条件义务](条文补录601.lean#L482) · [第 44 条 · 义务](行为规范001.lean#L877) · [第 45 条 · 禁止行为](条文补录001.lean#L1258) · [第 46 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 47 条 · 必经手续要求](条文补录3501.lean#L27) · [第 48 条 · 行动优先性核对](条文补录2501.lean#L260) · [第 49 条 · 条件义务](条文补录401.lean#L600) · [第 50 条 · 条件义务](条文补录401.lean#L613) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 52 条 · 条件义务](条文补录401.lean#L626) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 54 条 · 并列义务](条文补录401.lean#L639) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 56 条 · 并列两项任务](条文补录1101.lean#L390) · [第 57 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 58 条 · 制定文件](条文补录1601.lean#L376) · [第 59 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 60 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 62 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 64 条 · 义务](行为规范001.lean#L881) · [第 65 条 · 条件义务](条文补录401.lean#L652) · [第 66 条 · 义务](行为规范001.lean#L885) · [第 67 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 68 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 69 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 70 条 · 条件授权分支核对](条文补录3701.lean#L222) · [第 71 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 72 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 74 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 75 条 · 罚款区间](数值规则.lean#L351) · [第 76 条 · 任一情形](条文补录001.lean#L1278) · [第 77 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 78 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 79 条 · 何时开始施行](条文补录14202.lean#L292) |
| [济南市户外广告和牌匾标识管理条例](原文/济南市户外广告和牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L132) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 适应关系核对](条文补录2701.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 7 条 · 义务](行为规范001.lean#L892) · [第 8 条 · 标准规范核对](条文补录1401.lean#L403) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 10 条 · 征求职责核对](条文补录2801.lean#L182) · [第 11 条 · 并列行为核对](条文补录2301.lean#L166) · [第 12 条 · 数量下限](条文补录101.lean#L444) · [第 13 条 · 分句条件义务](条文补录601.lean#L534) · [第 14 条 · 任一情形](条文补录001.lean#L1300) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 17 条 · 条件禁止](条文补录401.lean#L678) · [第 18 条 · 前件和对应事项之事前办理](条文补录19501.lean#L80) · [第 19 条 · 规定要求核对](条文补录1401.lean#L416) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 21 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 22 条 · 数量上限](条文补录101.lean#L456) · [第 23 条 · 工作日数余量](条文补录001.lean#L1319) · [第 24 条 · 工作日数余量](条文补录001.lean#L1340) · [第 25 条 · 数量上限](条文补录101.lean#L469) · [第 26 条 · 工作日数余量](条文补录001.lean#L1354) · [第 27 条 · 普遍禁止](条文补录701.lean#L209) · [第 28 条 · 工作日数余量](条文补录001.lean#L1368) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 30 条 · 规定要求核对](条文补录1401.lean#L429) · [第 31 条 · 分句条件禁止](条文补录601.lean#L547) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 33 条 · 分句条件义务](条文补录601.lean#L560) · [第 34 条 · 分句条件义务](条文补录601.lean#L573) · [第 35 条 · 义务](行为规范001.lean#L896) · [第 36 条 · 工作日数余量](条文补录001.lean#L1381) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 39 条 · 条件义务](条文补录401.lean#L691) · [第 40 条 · 期限余量](数值规则.lean#L373) · [第 41 条 · 责任转致核对](条文补录3301.lean#L68) · [第 42 条 · 罚款区间](条文补录001.lean#L1395) · [第 43 条 · 罚款区间](条文补录001.lean#L1410) · [第 44 条 · 罚款区间](条文补录001.lean#L1423) · [第 45 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L83) · [第 46 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 49 条 · 何时开始施行](条文补录001.lean#L1436) |
| [济南市教育督导条例](原文/济南市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 并列两项任务](条文补录1101.lean#L416) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L80) · [第 7 条 · 办理管理主体](条文补录2201.lean#L298) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L130) · [第 9 条 · 逐项职权核对](条文补录4301.lean#L124) · [第 10 条 · 条件义务](条文补录401.lean#L756) · [第 11 条 · 条内完整释义与用语一致性](条文补录19401.lean#L56) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 13 条 · 期限余量](数值规则.lean#L399) · [第 14 条 · 分句条件义务](条文补录601.lean#L599) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 17 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L910) · [第 19 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 21 条 · 何时开始施行](条文补录14202.lean#L334) |
| [济南市数字经济促进条例](原文/济南市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L1032) · [第 3 条 · 并列原则核对](条文补录1401.lean#L455) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 6 条 · 并列两项任务](条文补录1101.lean#L429) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 8 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 9 条 · 义务](行为规范001.lean#L917) · [第 10 条 · 义务](行为规范001.lean#L921) · [第 11 条 · 义务](行为规范001.lean#L925) · [第 12 条 · 义务](行为规范001.lean#L929) · [第 13 条 · 义务](行为规范001.lean#L933) · [第 14 条 · 义务](行为规范001.lean#L937) · [第 15 条 · 正向行为及其限定核对](条文补录14814.lean#L28) · [第 16 条 · 统筹推进职责核对](条文补录2801.lean#L195) · [第 17 条 · 义务](行为规范001.lean#L941) · [第 18 条 · 义务](行为规范001.lean#L945) · [第 19 条 · 并列五项任务](条文补录1101.lean#L442) · [第 20 条 · 义务](行为规范001.lean#L949) · [第 21 条 · 支持职责核对](条文补录2801.lean#L208) · [第 22 条 · 结合情形核对](条文补录2701.lean#L259) · [第 23 条 · 并列四项任务](条文补录1101.lean#L455) · [第 24 条 · 义务](行为规范001.lean#L953) · [第 25 条 · 义务](行为规范001.lean#L957) · [第 26 条 · 义务](行为规范001.lean#L961) · [第 27 条 · 并列四项任务](条文补录1101.lean#L468) · [第 28 条 · 并列六项任务](条文补录1101.lean#L481) · [第 29 条 · 推进职责核对](条文补录2801.lean#L221) · [第 30 条 · 并列三项任务](条文补录1101.lean#L494) · [第 31 条 · 义务](行为规范001.lean#L965) · [第 32 条 · 并列两项任务](条文补录1101.lean#L507) · [第 33 条 · 义务](行为规范001.lean#L969) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 35 条 · 义务](行为规范001.lean#L973) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 37 条 · 主体许可行为](条文补录901.lean#L350) · [第 38 条 · 可选办理方式](条文补录3101.lean#L306) · [第 39 条 · 义务](行为规范001.lean#L977) · [第 40 条 · 义务](行为规范001.lean#L981) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 42 条 · 阶段义务](条文补录501.lean#L379) · [第 43 条 · 办理程度核对](条文补录2501.lean#L286) · [第 44 条 · 义务](行为规范001.lean#L985) · [第 45 条 · 办理程度核对](条文补录2501.lean#L299) · [第 46 条 · 义务](行为规范001.lean#L989) · [第 47 条 · 加强工作](条文补录1701.lean#L181) · [第 48 条 · 推动职责核对](条文补录2801.lean#L234) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 50 条 · 加强工作](条文补录1701.lean#L194) · [第 51 条 · 支持职责核对](条文补录2801.lean#L247) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 53 条 · 并列三项任务](条文补录1101.lean#L520) · [第 54 条 · 并列三项任务](条文补录1101.lean#L533) · [第 55 条 · 并列三项任务](条文补录1101.lean#L546) · [第 56 条 · 义务](行为规范001.lean#L993) · [第 57 条 · 对字限定与同案行为核对](条文补录8101.lean#L176) · [第 58 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 60 条 · 何时开始施行](条文补录001.lean#L1682) |
| [济南市文明养犬管理条例](原文/济南市文明养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 4 条 · 公示公开要求](条文补录2401.lean#L102) · [第 5 条 · 加强工作](条文补录1701.lean#L207) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 并列四项任务](条文补录1101.lean#L559) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 义务](行为规范001.lean#L1000) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 11 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L45) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 13 条 · 期限余量](数值规则.lean#L412) · [第 14 条 · 报告报送要求](条文补录2401.lean#L115) · [第 15 条 · 清单义务适用](条文补录2001.lean#L153) · [第 16 条 · 日数余量](条文补录001.lean#L1695) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 18 条 · 日数余量](条文补录001.lean#L1709) · [第 19 条 · 数量上限](条文补录101.lean#L480) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 21 条 · 义务](行为规范001.lean#L1004) · [第 22 条 · 分项义务](条文补录301.lean#L1049) · [第 23 条 · 条件许可行为](条文补录901.lean#L363) · [第 24 条 · 条件许可行为](条文补录901.lean#L376) · [第 25 条 · 同一记录可选事项核对](条文补录6701.lean#L299) · [第 26 条 · 分项义务](条文补录301.lean#L1068) · [第 27 条 · 条件义务](条文补录401.lean#L769) · [第 28 条 · 立即办理](条文补录1201.lean#L429) · [第 29 条 · 条件义务](条文补录401.lean#L782) · [第 30 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 31 条 · 条件禁止](条文补录401.lean#L795) · [第 32 条 · 行为限制对象与共同例外](条文补录27201.lean#L30) · [第 33 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 34 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L78) · [第 35 条 · 主体许可行为](条文补录901.lean#L389) · [第 36 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L47) · [第 37 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 38 条 · 及时办理](条文补录1201.lean#L442) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 40 条 · 义务](行为规范001.lean#L1008) · [第 41 条 · 条件权利行使](条文补录901.lean#L402) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 43 条 · 罚款区间](条文补录001.lean#L1723) · [第 44 条 · 罚款区间](条文补录001.lean#L1743) · [第 45 条 · 罚款区间](条文补录001.lean#L1758) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 47 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L113) · [第 48 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 50 条 · 何时开始施行](条文补录14401.lean#L28) |
| [济南市文明行为促进条例](原文/济南市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L1092) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L312) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 7 条 · 义务](行为规范001.lean#L1015) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 9 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L130) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L320) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 13 条 · 鼓励事项](条文补录1501.lean#L194) · [第 14 条 · 阶段义务](条文补录501.lean#L392) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 20 条 · 义务](行为规范001.lean#L1019) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 22 条 · 主体许可行为](条文补录901.lean#L415) · [第 23 条 · 义务](行为规范001.lean#L1023) · [第 24 条 · 并列行为核对](条文补录2301.lean#L194) · [第 25 条 · 义务](行为规范001.lean#L1027) · [第 26 条 · 义务](行为规范001.lean#L1031) · [第 27 条 · 义务](行为规范001.lean#L1035) · [第 28 条 · 义务](行为规范001.lean#L1039) · [第 29 条 · 村居委员会职责](条文补录701.lean#L222) · [第 30 条 · 并列两项任务](条文补录1101.lean#L572) · [第 31 条 · 条件许可行为](条文补录901.lean#L428) · [第 32 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L1043) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 35 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 36 条 · 罚款区间](数值规则.lean#L427) · [第 37 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 38 条 · 罚款区间](条文补录001.lean#L1771) · [第 39 条 · 罚款区间](条文补录001.lean#L1784) · [第 40 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 41 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L198) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 45 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L232) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 47 条 · 何时开始施行](条文补录001.lean#L1797) |
| [济南市文物保护规定](原文/济南市文物保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 直接负责事项](条文补录801.lean#L341) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 5 条 · 层级履行核对](条文补录4701.lean#L43) · [第 6 条 · 日数余量](条文补录001.lean#L1810) · [第 7 条 · 登记备案要求](条文补录2401.lean#L128) · [第 8 条 · 义务](行为规范001.lean#L1050) · [第 9 条 · 日数余量](条文补录001.lean#L1824) · [第 10 条 · 期限余量](数值规则.lean#L440) · [第 11 条 · 办理管理主体](条文补录2201.lean#L311) · [第 12 条 · 条件义务](条文补录401.lean#L808) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 14 条 · 条件义务](条文补录401.lean#L821) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 16 条 · 条件义务](条文补录401.lean#L834) · [第 17 条 · 并列义务](条文补录401.lean#L847) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 19 条 · 立即办理](条文补录1201.lean#L455) · [第 20 条 · 义务](行为规范001.lean#L1054) · [第 21 条 · 日数余量](条文补录001.lean#L1837) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 23 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L65) · [第 24 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 26 条 · 条件义务](条文补录401.lean#L860) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L468) · [第 28 条 · 义务](行为规范001.lean#L1058) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 30 条 · 并列两项任务](条文补录1101.lean#L585) · [第 31 条 · 任一情形](条文补录001.lean#L1851) · [第 32 条 · 罚款区间](条文补录001.lean#L1870) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 34 条 · 何时开始施行](条文补录14202.lean#L348) |
| [济南市旅游促进条例](原文/济南市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1108) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 5 条 · 义务](行为规范001.lean#L86) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 7 条 · 义务](行为规范001.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L94) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 10 条 · 义务](行为规范001.lean#L98) · [第 11 条 · 义务](行为规范001.lean#L102) · [第 12 条 · 分句条件义务](条文补录601.lean#L612) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L155) · [第 14 条 · 阶段义务](条文补录501.lean#L405) · [第 15 条 · 并列三项任务](条文补录1101.lean#L598) · [第 16 条 · 并列两项任务](条文补录1101.lean#L611) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 19 条 · 统筹推进职责核对](条文补录2801.lean#L260) · [第 20 条 · 加强工作](条文补录1701.lean#L220) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 22 条 · 并列两项任务](条文补录1101.lean#L624) · [第 23 条 · 条件义务](条文补录401.lean#L873) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 27 条 · 并列三项任务](条文补录1101.lean#L637) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 29 条 · 并列四项任务](条文补录1101.lean#L650) · [第 30 条 · 义务](行为规范001.lean#L106) · [第 31 条 · 并列三项任务](条文补录1101.lean#L663) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 33 条 · 并列两项任务](条文补录1101.lean#L676) · [第 34 条 · 推进职责核对](条文补录2801.lean#L286) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 37 条 · 义务](行为规范001.lean#L110) · [第 38 条 · 并列三项任务](条文补录1101.lean#L689) · [第 39 条 · 义务](行为规范001.lean#L114) · [第 40 条 · 并列两项任务](条文补录1101.lean#L702) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 42 条 · 义务](行为规范001.lean#L118) · [第 43 条 · 义务](行为规范001.lean#L122) · [第 44 条 · 根据实际情况办理](条文补录1801.lean#L259) · [第 45 条 · 加强工作](条文补录1701.lean#L233) · [第 46 条 · 义务](行为规范001.lean#L126) · [第 47 条 · 义务](行为规范001.lean#L130) · [第 48 条 · 并列两项任务](条文补录1101.lean#L715) · [第 49 条 · 前件和对应事项之同时办理](条文补录19501.lean#L134) · [第 50 条 · 义务](行为规范001.lean#L134) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 52 条 · 义务](行为规范001.lean#L138) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 54 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 55 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 56 条 · 义务](行为规范001.lean#L142) · [第 57 条 · 分句条件义务](条文补录601.lean#L625) · [第 58 条 · 健全或完善事项](条文补录1601.lean#L493) · [第 59 条 · 义务](行为规范001.lean#L146) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 61 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 62 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 63 条 · 何时开始施行](条文补录14202.lean#L362) |
| [济南市既有多层住宅增设电梯规定](原文/济南市既有多层住宅增设电梯规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 结合关系核对](条文补录2701.lean#L285) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 并列分句核对义务与禁止](条文补录16501.lean#L30) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 7 条 · 分句条件义务](条文补录601.lean#L638) · [第 8 条 · 按项核对可选方式](条文补录9301.lean#L182) · [第 9 条 · 同一记录可选事项核对](条文补录6701.lean#L363) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 11 条 · 义务](行为规范001.lean#L153) · [第 12 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 13 条 · 义务](行为规范001.lean#L157) · [第 14 条 · 条件义务](条文补录401.lean#L886) · [第 15 条 · 办理场合下的义务记录](条文补录12301.lean#L132) · [第 16 条 · 义务](行为规范001.lean#L161) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L114) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 21 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 22 条 · 何时开始施行](条文补录14202.lean#L376) |
| [济南市水土保持条例](原文/济南市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1179) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 并列两项任务](条文补录1101.lean#L780) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 职责分工事项](条文补录801.lean#L401) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 并列三项任务](条文补录1101.lean#L793) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 11 条 · 协调关系核对](条文补录2701.lean#L337) · [第 12 条 · 编制文件](条文补录1601.lean#L558) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L191) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 19 条 · 分句条件义务](条文补录601.lean#L690) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 21 条 · 并列两项任务](条文补录1101.lean#L806) · [第 22 条 · 并列两项任务](条文补录1101.lean#L819) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 24 条 · 明示途径核对](条文补录2701.lean#L350) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 27 条 · 义务](行为规范001.lean#L1106) · [第 28 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L990) · [第 30 条 · 阶段义务](条文补录501.lean#L496) · [第 31 条 · 主体许可行为](条文补录901.lean#L441) · [第 32 条 · 责任转致核对](条文补录3301.lean#L96) · [第 33 条 · 罚款区间](条文补录001.lean#L1900) · [第 34 条 · 罚款区间](数值规则.lean#L491) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 36 条 · 何时开始施行](条文补录14202.lean#L452) |
| [济南市水资源管理条例](原文/济南市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1195) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 6 条 · 直接负责事项](条文补录801.lean#L431) · [第 7 条 · 并列三项任务](条文补录1101.lean#L832) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 10 条 · 行动优先性核对](条文补录2501.lean#L390) · [第 11 条 · 鼓励事项](条文补录1501.lean#L264) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 13 条 · 并列两项任务](条文补录1101.lean#L845) · [第 14 条 · 行动优先性核对](条文补录2501.lean#L403) · [第 15 条 · 加强工作](条文补录1701.lean#L298) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [第 17 条 · 义务](行为规范001.lean#L1120) · [第 18 条 · 办理程度核对](条文补录2501.lean#L416) · [第 19 条 · 制定编制主体](条文补录2201.lean#L337) · [第 20 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 21 条 · 禁止](行为规范001.lean#L1124) · [第 22 条 · 并列义务](条文补录401.lean#L1016) · [第 23 条 · 明示途径核对](条文补录2701.lean#L363) · [第 24 条 · 义务](行为规范001.lean#L1128) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 27 条 · 适用语境与禁止行为](条文补录13801.lean#L181) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 29 条 · 日数余量](条文补录001.lean#L1940) · [第 30 条 · 任一情形](条文补录001.lean#L1953) · [第 31 条 · 制度运行与推行核对](条文补录14808.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L1029) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 36 条 · 任一情形](条文补录001.lean#L1975) · [第 37 条 · 任一情形](条文补录001.lean#L1992) · [第 38 条 · 责任转致核对](条文补录3301.lean#L110) · [第 39 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 40 条 · 罚款区间](数值规则.lean#L517) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 42 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 43 条 · 何时开始施行](条文补录14202.lean#L480) |
| [济南市河道管理保护条例](原文/济南市河道管理保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d) | 48 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1212) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 6 条 · 职责分工事项](条文补录801.lean#L446) · [第 7 条 · 组织实施主体](条文补录2201.lean#L350) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 10 条 · 规划方案核对](条文补录1401.lean#L481) · [第 11 条 · 条件义务](条文补录401.lean#L1042) · [第 12 条 · 规划方案核对](条文补录1401.lean#L494) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L334) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 15 条 · 条件禁止](条文补录401.lean#L1055) · [第 16 条 · 义务](行为规范001.lean#L1135) · [第 17 条 · 条件义务](条文补录401.lean#L1068) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 20 条 · 条件义务](条文补录401.lean#L1081) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 22 条 · 指定主体共同办理的核对](条文补录13901.lean#L163) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 24 条 · 分项禁止](条文补录301.lean#L1228) · [第 25 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L266) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 29 条 · 并列时效核对](条文补录2301.lean#L250) · [第 30 条 · 禁止行为与对象同案核对](条文补录7601.lean#L572) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 32 条 · 制定文件](条文补录1601.lean#L610) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 34 条 · 周期办理](条文补录1201.lean#L585) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 36 条 · 条件义务](条文补录401.lean#L1094) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 38 条 · 加强工作](条文补录1701.lean#L311) · [第 39 条 · 责任转致核对](条文补录3301.lean#L124) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 41 条 · 任一情形](条文补录001.lean#L2009) · [第 42 条 · 罚款区间](条文补录001.lean#L2025) · [第 43 条 · 任一情形](条文补录001.lean#L2041) · [第 44 条 · 罚款区间](数值规则.lean#L530) · [第 45 条 · 罚款区间](条文补录001.lean#L2060) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 47 条 · 释义及其明列示例核对](条文补录9201.lean#L86) · [第 48 条 · 何时开始施行](条文补录14202.lean#L494) |
| [济南市烟草专卖管理条例](原文/济南市烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 职责分工事项](条文补录801.lean#L461) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 5 条 · 加强工作](条文补录1701.lean#L324) · [第 6 条 · 分句条件禁止](条文补录601.lean#L716) · [第 7 条 · 分句条件禁止](条文补录601.lean#L729) · [第 8 条 · 日数余量](条文补录001.lean#L2073) · [第 9 条 · 并列行为核对](条文补录2301.lean#L264) · [第 10 条 · 两项禁止](条文补录601.lean#L742) · [第 11 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 14 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 15 条 · 分句条件义务](条文补录601.lean#L755) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 18 条 · 及时办理](条文补录1201.lean#L598) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 20 条 · 数量下限](条文补录101.lean#L521) · [第 21 条 · 期限余量](数值规则.lean#L543) · [第 22 条 · 普遍禁止](条文补录701.lean#L261) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 24 条 · 任一情形](条文补录001.lean#L2088) · [第 25 条 · 任一情形](条文补录001.lean#L2104) · [第 26 条 · 任一情形](条文补录001.lean#L2120) · [第 27 条 · 限期指令核对](条文补录2601.lean#L26) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 29 条 · 明示责任条件和处理类别](条文补录32301.lean#L8) · [第 30 条 · 条件许可行为](条文补录901.lean#L467) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 32 条 · 列明范围的单向归入](条文补录19401.lean#L74) · [第 33 条 · 分句条件义务](条文补录601.lean#L768) · [第 34 条 · 何时开始施行](条文补录14202.lean#L508) |
| [济南市燃气管理条例](原文/济南市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 加强工作](条文补录1701.lean#L337) · [第 4 条 · 职责分工事项](条文补录801.lean#L476) · [第 5 条 · 并列三项任务](条文补录1101.lean#L858) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 7 条 · 义务](行为规范001.lean#L1142) · [第 8 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L283) · [第 9 条 · 阶段义务](条文补录501.lean#L522) · [第 10 条 · 规划方案核对](条文补录1401.lean#L507) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L37) · [第 12 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 16 条 · 义务](行为规范001.lean#L1146) · [第 17 条 · 条件义务](条文补录401.lean#L1107) · [第 18 条 · 分句条件义务](条文补录601.lean#L781) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 20 条 · 禁止行为](条文补录001.lean#L2135) · [第 21 条 · 禁止行为](条文补录001.lean#L2154) · [第 22 条 · 义务](行为规范001.lean#L1150) · [第 23 条 · 义务](行为规范001.lean#L1154) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 25 条 · 条件义务](条文补录401.lean#L1120) · [第 26 条 · 分句条件禁止](条文补录601.lean#L794) · [第 27 条 · 阶段义务](条文补录501.lean#L535) · [第 28 条 · 工作日数余量](条文补录001.lean#L2171) · [第 29 条 · 条件义务](条文补录401.lean#L1133) · [第 30 条 · 期限余量](数值规则.lean#L556) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 32 条 · 义务](行为规范001.lean#L1158) · [第 33 条 · 义务](行为规范001.lean#L1162) · [第 34 条 · 禁止行为逐份记录核对](条文补录9101.lean#L390) · [第 35 条 · 条件义务](条文补录401.lean#L1146) · [第 36 条 · 行动合法性核对](条文补录2501.lean#L442) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 38 条 · 立即办理](条文补录1201.lean#L611) · [第 39 条 · 分句条件义务](条文补录601.lean#L807) · [第 40 条 · 义务](行为规范001.lean#L1166) · [第 41 条 · 阶段义务](条文补录501.lean#L548) · [第 42 条 · 罚款区间](条文补录001.lean#L2184) · [第 43 条 · 罚款区间](条文补录001.lean#L2197) · [第 44 条 · 罚款上限](条文补录101.lean#L532) · [第 45 条 · 罚款区间](条文补录001.lean#L2210) · [第 46 条 · 罚款区间](条文补录001.lean#L2223) · [第 47 条 · 罚款区间](条文补录001.lean#L2236) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 50 条 · 何时开始施行](条文补录14202.lean#L522) |
| [济南市物业管理条例](原文/济南市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8) | 95 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L1252) · [第 3 条 · 并列四项任务](条文补录1101.lean#L871) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L1173) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 9 条 · 数量下限](条文补录101.lean#L543) · [第 10 条 · 条件许可行为](条文补录901.lean#L480) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 13 条 · 办理场合下的义务记录](条文补录12301.lean#L149) · [第 14 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 17 条 · 清单义务适用](条文补录2001.lean#L167) · [第 18 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 19 条 · 条件义务](条文补录401.lean#L1159) · [第 20 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 22 条 · 数量上限](条文补录101.lean#L554) · [第 23 条 · 日数余量](条文补录001.lean#L2249) · [第 24 条 · 任一情形](条文补录001.lean#L2266) · [第 25 条 · 日数余量](条文补录001.lean#L2282) · [第 26 条 · 日数余量](条文补录001.lean#L2302) · [第 27 条 · 过半数](条文补录101.lean#L571) · [第 28 条 · 日数余量](条文补录001.lean#L2317) · [第 29 条 · 分项义务](条文补录301.lean#L1270) · [第 30 条 · 同一主体整组行为的行使权利](条文补录17001.lean#L11) · [第 31 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L30) · [第 32 条 · 数量上限](条文补录101.lean#L593) · [第 33 条 · 日数余量](条文补录001.lean#L2332) · [第 34 条 · 过半数](条文补录101.lean#L604) · [第 35 条 · 义务](行为规范001.lean#L1177) · [第 36 条 · 日数余量](条文补录001.lean#L2351) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 38 条 · 列举情形之一](条文补录301.lean#L1298) · [第 39 条 · 任一情形](条文补录001.lean#L2367) · [第 40 条 · 条件义务](条文补录401.lean#L1172) · [第 41 条 · 日数余量](条文补录001.lean#L2390) · [第 42 条 · 列举情形之一](条文补录301.lean#L1317) · [第 43 条 · 数量下限](条文补录101.lean#L619) · [第 44 条 · 数量上限](条文补录101.lean#L632) · [第 45 条 · 义务](行为规范001.lean#L1181) · [第 46 条 · 条件义务](条文补录401.lean#L1185) · [第 47 条 · 义务](行为规范001.lean#L1185) · [第 48 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 49 条 · 义务](行为规范001.lean#L1189) · [第 50 条 · 分句条件义务](条文补录601.lean#L833) · [第 51 条 · 日数余量](条文补录001.lean#L2404) · [第 52 条 · 日数余量](条文补录001.lean#L2418) · [第 53 条 · 并列两项任务](条文补录1101.lean#L884) · [第 54 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 55 条 · 条件义务](条文补录401.lean#L1198) · [第 56 条 · 分项义务](条文补录301.lean#L1335) · [第 57 条 · 禁止行为](条文补录001.lean#L2433) · [第 58 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 59 条 · 立即办理](条文补录1201.lean#L624) · [第 60 条 · 及时办理](条文补录1201.lean#L637) · [第 61 条 · 条件义务](条文补录401.lean#L1211) · [第 62 条 · 义务](行为规范001.lean#L1193) · [第 63 条 · 期限余量](数值规则.lean#L570) · [第 64 条 · 日数余量](条文补录001.lean#L2456) · [第 65 条 · 两项禁止](条文补录601.lean#L846) · [第 66 条 · 条件义务](条文补录401.lean#L1224) · [第 67 条 · 分项禁止](条文补录301.lean#L1356) · [第 68 条 · 条件义务](条文补录401.lean#L1237) · [第 69 条 · 及时办理](条文补录1201.lean#L650) · [第 70 条 · 适用语境与选择办理](条文补录13801.lean#L198) · [第 71 条 · 健全或完善事项](条文补录1601.lean#L662) · [第 72 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 73 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 74 条 · 数量下限](条文补录101.lean#L645) · [第 75 条 · 数量上限](条文补录101.lean#L658) · [第 76 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 77 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 78 条 · 并列行为核对](条文补录2301.lean#L278) · [第 79 条 · 分句条件义务](条文补录601.lean#L859) · [第 80 条 · 分句条件义务](条文补录601.lean#L872) · [第 81 条 · 逐项分工核对](条文补录4301.lean#L172) · [第 82 条 · 分项义务](条文补录301.lean#L1388) · [第 83 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 84 条 · 数量下限](条文补录101.lean#L671) · [第 85 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 86 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 87 条 · 罚款区间](条文补录001.lean#L2474) · [第 88 条 · 罚款区间](条文补录001.lean#L2487) · [第 89 条 · 罚款区间](条文补录001.lean#L2500) · [第 90 条 · 罚款区间](条文补录001.lean#L2513) · [第 91 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 92 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 93 条 · 可选行为记录](条文补录9901.lean#L145) · [第 94 条 · 并列行为核对](条文补录2301.lean#L292) · [第 95 条 · 何时开始施行](条文补录001.lean#L2526) |
| [济南市生活垃圾减量与分类管理条例](原文/济南市生活垃圾减量与分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1410) · [第 3 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 村居委员会职责](条文补录701.lean#L287) · [第 6 条 · 直接负责事项](条文补录801.lean#L521) · [第 7 条 · 义务](行为规范002.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 义务](行为规范002.lean#L16) · [第 10 条 · 并列两项任务](条文补录1101.lean#L897) · [第 11 条 · 义务](行为规范002.lean#L20) · [第 12 条 · 办理程度核对](条文补录2501.lean#L468) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L676) · [第 14 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 15 条 · 义务](行为规范002.lean#L24) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 17 条 · 义务](行为规范002.lean#L28) · [第 18 条 · 条件义务](条文补录401.lean#L1250) · [第 19 条 · 义务](行为规范002.lean#L32) · [第 20 条 · 义务](行为规范002.lean#L36) · [第 21 条 · 办理管理主体](条文补录2201.lean#L363) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 24 条 · 清单义务适用](条文补录2001.lean#L181) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 26 条 · 普遍禁止](条文补录701.lean#L300) · [第 27 条 · 社会公开](条文补录1201.lean#L689) · [第 28 条 · 分句条件义务](条文补录601.lean#L885) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 30 条 · 数量上限](条文补录101.lean#L692) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 32 条 · 分句条件义务](条文补录601.lean#L898) · [第 33 条 · 适用语境与选择办理](条文补录13801.lean#L215) · [第 34 条 · 分项义务](条文补录301.lean#L1427) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 36 条 · 分句条件义务](条文补录601.lean#L911) · [第 37 条 · 义务](行为规范002.lean#L40) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 39 条 · 会同办理](条文补录1201.lean#L702) · [第 40 条 · 编制文件](条文补录1601.lean#L688) · [第 41 条 · 标准规范核对](条文补录1401.lean#L520) · [第 42 条 · 条件义务](条文补录401.lean#L1263) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 44 条 · 并列义务](条文补录401.lean#L1276) · [第 45 条 · 义务](行为规范002.lean#L44) · [第 46 条 · 并列两项任务](条文补录1101.lean#L910) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 48 条 · 并列两项任务](条文补录1101.lean#L923) · [第 49 条 · 责任转致核对](条文补录3301.lean#L152) · [第 50 条 · 罚款区间](条文补录001.lean#L2539) · [第 51 条 · 罚款区间](数值规则.lean#L583) · [第 52 条 · 限期指令核对](条文补录2601.lean#L40) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 54 条 · 何时开始施行](条文补录14202.lean#L550) |
| [济南市电力管理条例](原文/济南市电力管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1448) · [第 3 条 · 并列原则核对](条文补录1401.lean#L533) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 8 条 · 标准规范核对](条文补录1401.lean#L546) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 并列义务](条文补录401.lean#L1289) · [第 11 条 · 义务](行为规范002.lean#L51) · [第 12 条 · 普遍禁止](条文补录701.lean#L326) · [第 13 条 · 并列行为核对](条文补录2301.lean#L306) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 16 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L284) · [第 18 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L131) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 21 条 · 条件义务](条文补录401.lean#L1302) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L715) · [第 23 条 · 并列三项任务](条文补录1101.lean#L936) · [第 24 条 · 义务](行为规范002.lean#L55) · [第 25 条 · 义务](行为规范002.lean#L59) · [第 26 条 · 义务](行为规范002.lean#L63) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L407) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 31 条 · 禁止](行为规范002.lean#L67) · [第 32 条 · 列举禁令的行为命中](条文补录12801.lean#L114) · [第 33 条 · 义务](行为规范002.lean#L71) · [第 34 条 · 任一情形](条文补录001.lean#L2552) · [第 35 条 · 提前量](条文补录101.lean#L712) · [第 36 条 · 工作日数余量](条文补录001.lean#L2575) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 40 条 · 分句条件义务](条文补录601.lean#L950) · [第 41 条 · 分项禁止](条文补录301.lean#L1464) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 44 条 · 经指定机关办理的程序前提](条文补录29201.lean#L26) · [第 45 条 · 条件许可行为](条文补录901.lean#L493) · [第 46 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 47 条 · 期限余量](数值规则.lean#L596) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 49 条 · 义务](行为规范002.lean#L75) · [第 50 条 · 及时办理](条文补录1201.lean#L741) · [第 51 条 · 逐项禁令核对](条文补录4301.lean#L188) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 53 条 · 义务](行为规范002.lean#L79) · [第 54 条 · 义务](行为规范002.lean#L83) · [第 55 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 56 条 · 参照事件与行动次序核对](条文补录8201.lean#L41) · [第 57 条 · 义务](行为规范002.lean#L87) · [第 58 条 · 义务](行为规范002.lean#L91) · [第 59 条 · 义务](行为规范002.lean#L95) · [第 60 条 · 阶段义务](条文补录501.lean#L561) · [第 61 条 · 同版引款前件](条文补录10201.lean#L84) · [第 62 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 63 条 · 责令事项核对](条文补录2601.lean#L54) · [第 64 条 · 责令事项核对](条文补录2601.lean#L68) · [第 65 条 · 同版引条前件](条文补录10201.lean#L102) · [第 66 条 · 同版引款前件](条文补录10201.lean#L120) · [第 67 条 · 罚款上限](条文补录101.lean#L731) · [第 68 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 69 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 70 条 · 罚款区间](条文补录001.lean#L2588) · [第 71 条 · 条件授权分支核对](条文补录3701.lean#L362) · [第 72 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 73 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 74 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 75 条 · 何时开始施行](条文补录14202.lean#L564) |
| [济南市矛盾纠纷预防和多元化解条例](原文/济南市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1510) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L714) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L206) · [第 8 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 9 条 · 义务](行为规范002.lean#L113) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L481) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 12 条 · 义务](行为规范002.lean#L117) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L727) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 15 条 · 义务](行为规范002.lean#L121) · [第 16 条 · 推进职责核对](条文补录2801.lean#L338) · [第 17 条 · 义务](行为规范002.lean#L125) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 19 条 · 并列三项任务](条文补录1101.lean#L949) · [第 20 条 · 鼓励事项](条文补录1501.lean#L306) · [第 21 条 · 条件许可行为](条文补录901.lean#L506) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 23 条 · 加强工作](条文补录1701.lean#L350) · [第 24 条 · 义务](行为规范002.lean#L129) · [第 25 条 · 主体许可行为](条文补录901.lean#L519) · [第 26 条 · 分句条件义务](条文补录601.lean#L989) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 29 条 · 分句条件义务](条文补录601.lean#L1002) · [第 30 条 · 分句条件义务](条文补录601.lean#L1015) · [第 31 条 · 及时办理](条文补录1201.lean#L754) · [第 32 条 · 可选办理方式](条文补录3101.lean#L348) · [第 33 条 · 主体许可行为](条文补录901.lean#L532) · [第 34 条 · 并列三项任务](条文补录1101.lean#L962) · [第 35 条 · 阶段义务](条文补录501.lean#L587) · [第 36 条 · 并列三项任务](条文补录1101.lean#L975) · [第 37 条 · 义务](行为规范002.lean#L133) · [第 38 条 · 健全或完善事项](条文补录1601.lean#L740) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 40 条 · 协调职责核对](条文补录2801.lean#L351) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 42 条 · 义务](行为规范002.lean#L137) · [第 43 条 · 义务](行为规范002.lean#L141) · [第 44 条 · 可选行为记录](条文补录9901.lean#L164) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 46 条 · 义务](行为规范002.lean#L145) · [第 47 条 · 义务](行为规范002.lean#L149) · [第 48 条 · 并列原则核对](条文补录1401.lean#L572) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 50 条 · 义务](行为规范002.lean#L153) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 54 条 · 何时开始施行](条文补录002.lean#L77) |
| [济南市绿化条例](原文/济南市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1558) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 6 条 · 直接负责事项](条文补录801.lean#L596) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 9 条 · 并列五项任务](条文补录1101.lean#L1001) · [第 10 条 · 组织活动](条文补录1701.lean#L376) · [第 11 条 · 分句条件义务](条文补录601.lean#L1041) · [第 12 条 · 列举禁令的行为命中](条文补录12801.lean#L131) · [第 13 条 · 比例下限](条文补录101.lean#L780) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 16 条 · 分句条件义务](条文补录601.lean#L1054) · [第 17 条 · 并列行为核对](条文补录2301.lean#L334) · [第 18 条 · 分句条件义务](条文补录601.lean#L1067) · [第 19 条 · 办理程度核对](条文补录2501.lean#L494) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 22 条 · 鼓励事项](条文补录1501.lean#L348) · [第 23 条 · 并列五项任务](条文补录1101.lean#L1027) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 25 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 26 条 · 阶段义务](条文补录501.lean#L613) · [第 27 条 · 义务](行为规范002.lean#L190) · [第 28 条 · 并列行为核对](条文补录2301.lean#L348) · [第 29 条 · 鼓励事项](条文补录1501.lean#L362) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L182) · [第 31 条 · 义务](行为规范002.lean#L194) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L429) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 35 条 · 制度运行与推行核对](条文补录7201.lean#L221) · [第 36 条 · 禁止](行为规范002.lean#L198) · [第 37 条 · 数量上限](条文补录101.lean#L798) · [第 38 条 · 禁止](行为规范002.lean#L202) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 41 条 · 并列行为核对](条文补录2301.lean#L362) · [第 42 条 · 禁止行为](条文补录002.lean#L173) · [第 43 条 · 义务](行为规范002.lean#L206) · [第 44 条 · 鼓励事项](条文补录1501.lean#L376) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 47 条 · 期限余量](数值规则.lean#L667) · [第 48 条 · 加强工作](条文补录1701.lean#L389) · [第 49 条 · 办理程度核对](条文补录2501.lean#L507) · [第 50 条 · 鼓励事项](条文补录1501.lean#L390) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 52 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 53 条 · 责任转致核对](条文补录3301.lean#L166) · [第 54 条 · 罚款区间](条文补录002.lean#L193) · [第 55 条 · 分句条件义务](条文补录601.lean#L1080) · [第 56 条 · 罚款区间](条文补录002.lean#L206) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 58 条 · 何时开始施行](条文补录14202.lean#L609) |
| [济南市行政审批与监督管理协同联动规定](原文/济南市行政审批与监督管理协同联动规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 5 条 · 义务](行为规范002.lean#L259) · [第 6 条 · 及时办理](条文补录1201.lean#L819) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 9 条 · 阶段义务](条文补录501.lean#L639) · [第 10 条 · 工作日数余量](条文补录002.lean#L281) · [第 11 条 · 义务](行为规范002.lean#L263) · [第 12 条 · 期限余量](数值规则.lean#L712) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L333) · [第 14 条 · 义务](行为规范002.lean#L267) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L199) · [第 17 条 · 工作日数余量](条文补录002.lean#L296) · [第 18 条 · 义务](行为规范002.lean#L271) · [第 19 条 · 义务](行为规范002.lean#L275) · [第 20 条 · 首项明确行为的选择办理](条文补录18401.lean#L181) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L347) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L235) · [第 23 条 · 何时开始施行](条文补录002.lean#L310) |
| [济南市行政村档案管理办法](原文/济南市行政村档案管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 4 条 · 直接负责事项](条文补录801.lean#L641) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 6 条 · 并列行为核对](条文补录2301.lean#L376) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 9 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 10 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L335) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L975) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 19 条 · 列举事迹择一核对](条文补录4201.lean#L361) · [第 20 条 · 本项后果与明列前提下的赔偿和致损归属核对](条文补录19301.lean#L10) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 22 条 · 何时开始施行](条文补录14202.lean#L651) |
| [济南市道路交通安全条例](原文/济南市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 10 条 · 并列行为核对](条文补录2301.lean#L390) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 13 条 · 期限余量](数值规则.lean#L725) · [第 14 条 · 制定编制主体](条文补录2201.lean#L415) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L250) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 19 条 · 分句条件禁止](条文补录601.lean#L1106) · [第 20 条 · 义务](行为规范002.lean#L282) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 22 条 · 直接负责事项](条文补录801.lean#L671) · [第 23 条 · 义务](行为规范002.lean#L286) · [第 24 条 · 条件义务](条文补录401.lean#L1380) · [第 25 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L147) · [第 26 条 · 阶段义务](条文补录501.lean#L652) · [第 27 条 · 逐项禁令核对](条文补录4301.lean#L204) · [第 28 条 · 前件合读与禁止行为](条文补录15301.lean#L569) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 30 条 · 阶段义务](条文补录501.lean#L665) · [第 31 条 · 分句条件义务](条文补录601.lean#L1119) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 33 条 · 任一情形](条文补录002.lean#L323) · [第 34 条 · 任一情形](条文补录002.lean#L339) · [第 35 条 · 禁止事项明示除外核对](条文补录8601.lean#L65) · [第 36 条 · 禁止行为与对象同案核对](条文补录7601.lean#L716) · [第 37 条 · 数量下限](条文补录101.lean#L825) · [第 38 条 · 分句条件义务](条文补录601.lean#L1132) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 40 条 · 未满周岁](条文补录101.lean#L839) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 42 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 43 条 · 分句条件义务](条文补录601.lean#L1145) · [第 44 条 · 条件义务](条文补录401.lean#L1393) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 46 条 · 周期办理](条文补录1201.lean#L832) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 48 条 · 义务](行为规范002.lean#L290) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 50 条 · 乡镇和街道职责](条文补录701.lean#L352) · [第 51 条 · 督促职责核对](条文补录2801.lean#L520) · [第 52 条 · 条件义务](条文补录401.lean#L1406) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 54 条 · 义务](行为规范002.lean#L294) · [第 55 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 56 条 · 阶段义务](条文补录501.lean#L678) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 59 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 62 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 64 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 65 条 · 何时开始施行](条文补录002.lean#L356) |
| [济南市钢结构建筑应用促进条例](原文/济南市钢结构建筑应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d) | 20 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L686) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L256) · [第 5 条 · 义务限定核对·原则要求](条文补录10001.lean#L138) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 7 条 · 推进职责核对](条文补录2801.lean#L533) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 13 条 · 加强工作](条文补录1701.lean#L415) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 16 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 17 条 · 义务](行为规范001.lean#L260) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 19 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 20 条 · 何时开始施行](条文补录14202.lean#L665) |
| [济南市人民代表大会常务委员会关于《济南市人民代表大会常务委员会讨论决定重大事项的规定》等八十件地方性法规适用的决定](原文/济南市人民代表大会常务委员会关于《济南市人民代表大会常务委员会讨论决定重大事项的规定》等八十件地方性法规适用的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979e017b26330) | 待核 | [原文第 31 行](原文/济南市人民代表大会常务委员会关于《济南市人民代表大会常务委员会讨论决定重大事项的规定》等八十件地方性法规适用的决定.md?plain=1#L31) · [节选 · 自公布之日起算](条文节选.lean#L8) |
| [济南市客运出租汽车管理条例](原文/济南市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843b0f7b122359) | 待核 | [原文第 43 行](原文/济南市客运出租汽车管理条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L28) |
| [济南市性病防治条例](原文/济南市性病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285482f913fe) | 待核 | [原文第 110 行](原文/济南市性病防治条例.md?plain=1#L110) · [节选 · 禁止](条文节选.lean#L48) |
