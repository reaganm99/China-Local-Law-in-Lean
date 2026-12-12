# 无锡市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **76 件**。其中 74 件合计 **3,572 条**，2 件条数待核。已开始 74 件，含 2372 条规则和 29 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [无锡市不动产登记条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134)

索引公布日 2020-10-10，施行日 2021-01-01。

> 第二十二条　单建地下空间建设项目，可以单独办理建设用地使用权和房屋等建筑物、构筑物所有权首次登记。
> 和地面建筑一并建设的结建地下空间建设项目，可以与其地上部分一并办理建设用地使用权和房屋等建筑物、构筑物所有权首次登记。

[第 22 条 · 地下空间首次登记方式 · 查看 Lean 形式化](无锡市不动产登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下空间首次登记方式。单建地下空间建设项目可以单独办理首次登记，与地面建筑一并建设的结建地下空间建设项目可以随地上部分一并办理首次登记。 -/
def undergroundInitialRegistration (standalone registerSeparately : Bool) : Prop :=
  (standalone = true ∧ registerSeparately = true) ∨
    (standalone = false ∧ registerSeparately = false)

theorem undergroundProjectRegistrationRoute (standalone registerSeparately : Bool) :
    undergroundInitialRegistration standalone registerSeparately ↔
      standalone = registerSeparately := by
  cases standalone <;> cases registerSeparately <;> simp [undergroundInitialRegistration]

example : undergroundInitialRegistration false false := by
  unfold undergroundInitialRegistration
  decide

example : ¬ undergroundInitialRegistration true false := by
  unfold undergroundInitialRegistration
  decide
```

</details>

> 第二十八条　集体土地所有权登记，按照下列规定提出申请：
> （一）土地属于村（社区）农民集体所有的，由村（社区）集体经济组织或者村（居）民委员会提出申请；
> （二）土地分别属于村内两个以上农民集体所有的，由村内各该集体经济组织或者村民小组提出申请；
> （三）土地属于镇（街道）农民集体所有的，由镇（街道）集体经济组织提出申请。

[第 28 条 · 集体土地所有权登记申请主体 · 查看 Lean 形式化](无锡市不动产登记条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体土地所有权登记申请主体。村或社区农民集体的申请主体为集体经济组织或村（居）民委员会，村内多个农民集体分别所有的由各该经济组织或村民小组申请，镇或街道农民集体的由该级集体经济组织申请。 -/
inductive CollectiveLandOwnershipLevel where
  | villageOrCommunity | separateWithinVillage | townOrSubdistrict

inductive CollectiveLandApplicant where
  | villageEconomy | residentsCommittee | respectiveEconomy | villagersGroup | townEconomy
  deriving DecidableEq

def collectiveLandRegistrationApplicant :
    CollectiveLandOwnershipLevel → CollectiveLandApplicant → Prop
  | .villageOrCommunity, applicant =>
    applicant = .villageEconomy ∨ applicant = .residentsCommittee
  | .separateWithinVillage, applicant =>
    applicant = .respectiveEconomy ∨ applicant = .villagersGroup
  | .townOrSubdistrict, applicant =>
    applicant = .townEconomy

theorem townCollectiveApplicant (level : CollectiveLandOwnershipLevel)
    (applicant : CollectiveLandApplicant)
    (eligible : collectiveLandRegistrationApplicant level applicant) :
    level = .townOrSubdistrict ↔ applicant = .townEconomy := by
  cases level <;> cases applicant <;> simp_all [collectiveLandRegistrationApplicant]

example : collectiveLandRegistrationApplicant .separateWithinVillage .villagersGroup := by
  unfold collectiveLandRegistrationApplicant
  decide

example : ¬ collectiveLandRegistrationApplicant .villageOrCommunity .villagersGroup := by
  unfold collectiveLandRegistrationApplicant
  decide
```

</details>

### [无锡市义务教育均衡发展条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51)

索引公布日 2014-01-16，施行日 2014-05-01。

> 第十一条　市、县级市、区人民政府应当根据残疾适龄儿童、少年的数量和分布状况，按照国家和省有关规定设置特殊教育学校（班），保障残疾适龄儿童、少年接受并完成义务教育。
> 具有接受普通教育能力的残疾适龄儿童、少年可以就读特殊教育学校（班），或者在普通学校随班就读；学校不得拒收。

[第 11 条 · 第二款关于就读选择及不得拒收的规定 · 查看 Lean 形式化](无锡市义务教育均衡发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款关于就读选择及不得拒收的规定。具有接受普通教育能力的残疾适龄儿童、少年可就读特殊教育学校（班）或在普通学校随班就读 -/
inductive SchoolingOption where
  | specialEducation
  | ordinaryClass

def schoolingOptionProtected
    (isSchoolAge hasDisability canReceiveOrdinaryEducation : Bool) :
    SchoolingOption → Bool
  | .specialEducation => isSchoolAge && hasDisability && canReceiveOrdinaryEducation
  | .ordinaryClass => isSchoolAge && hasDisability && canReceiveOrdinaryEducation

theorem bothSchoolingOptionsProtected :
    schoolingOptionProtected true true true .specialEducation = true ∧
    schoolingOptionProtected true true true .ordinaryClass = true := by decide

example : schoolingOptionProtected true true true .ordinaryClass = true := by decide
example : schoolingOptionProtected false true true .ordinaryClass = false := by decide
example : schoolingOptionProtected true true false .specialEducation = false := by decide
```

</details>

> 第十二条　县级市、区人民政府应当保障来锡人员随行子女平等接受义务教育的权利。
> 符合条件的来锡人员随行子女在居住地接受义务教育，由其父母或者其他监护人按照规定向居住地县级市、区教育行政部门申请就读，县级市、区教育行政部门应当统筹安排，以公办学校为主接收入学。

[第 12 条 · 第二款的入学申请路径 · 查看 Lean 形式化](无锡市义务教育均衡发展条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的入学申请路径。符合条件的来锡人员随行子女由父母或其他监护人按规定向居住地县级市、区教育行政部门申请就读，由该部门统筹安排 -/
inductive ApplicantRole where
  | parent
  | otherGuardian
  | otherPerson

def applicationRoute (eligibleAccompanyingChild followsProcedure
    isEducationDepartmentForResidence : Bool) : ApplicantRole → Bool
  | .parent | .otherGuardian =>
      eligibleAccompanyingChild && followsProcedure && isEducationDepartmentForResidence
  | .otherPerson => false

theorem otherGuardianMayUseLocalApplicationRoute :
    applicationRoute true true true .otherGuardian = true := by decide

example : applicationRoute true true true .parent = true := by decide
example : applicationRoute true true false .parent = false := by decide
example : applicationRoute true true true .otherPerson = false := by decide
```

</details>

### [无锡市产品质量监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f)

索引公布日 2004-06-25。

> 第十条　产品质量监督行政执法人员，必须经培训考核合格，取得行政执法资格。对产品质量进行监督检查时，应当有两名以上的行政执法人员参加，并出示有效的执法证件，按照规定的程序行使监督检查权。
> 对不符合前款规定的监督检查，被检查者有权拒绝。

[第 10 条 · 产品质量监督检查及拒绝权 · 查看 Lean 形式化](无锡市产品质量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产品质量监督检查及拒绝权。监督检查须由至少两名经培训考核合格且取得执法资格的人员参加，出示有效执法证件并遵守程序。不符合任一要求时被检查者有权拒绝。 -/
def inspectionRefusable (officers : Nat) (trainingPassed qualified validCredentials procedureFollowed : Bool) : Bool :=
  !(decide (2 ≤ officers) && trainingPassed && qualified && validCredentials && procedureFollowed)

theorem oneOfficerAllowsRefusal :
    inspectionRefusable 1 true true true true = true := by decide

example : inspectionRefusable 2 true true false true = true := by decide
example : inspectionRefusable 2 true true true true = false := by decide
```

</details>

> 第二十二条　销售的进口产品，应当用中文标明产品名称、产地以及进口商或者总经销者名称、地址；可能危及人体健康和人身、财产安全或者对使用、维护有特殊要求的产品，应当附有中文说明书；限期使用的产品，应当有中文注明的失效日期；用进口散件组装或者分装的产品，应当在产品或者包装上用中文注明组装或者分装厂的厂名、厂址。

[第 22 条 · 销售进口产品的中文标注义务 · 查看 Lean 形式化](无锡市产品质量监督管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售进口产品的中文标注义务。中文基础标注须含产品名称、产地以及进口商或总经销者名称与地址。安全风险或使用维护特殊要求触发中文说明书义务，限期使用触发中文失效日期义务，进口散件组装或分装触发中文厂名厂址义务。 -/
def importedProductLabelsComply
    (chineseName chineseOrigin chineseImporterOrDistributorNameAndAddress
      safetyRisk specialUseOrMaintenance chineseInstructions limitedLife chineseExpiry
      assembledFromImportedPartsOrRepacked chineseFactoryNameAndAddress : Bool) : Bool :=
  chineseName && chineseOrigin && chineseImporterOrDistributorNameAndAddress &&
    (!(safetyRisk || specialUseOrMaintenance) || chineseInstructions) &&
    (!limitedLife || chineseExpiry) &&
    (!assembledFromImportedPartsOrRepacked || chineseFactoryNameAndAddress)

theorem unsafeProductRequiresChineseInstructions :
    importedProductLabelsComply true true true true false false false true false true = false := by decide

example : importedProductLabelsComply true true true false false false false false false false = true := by decide
example : importedProductLabelsComply true true true false false false true false false false = false := by decide
example : importedProductLabelsComply true true true false false false false false true false = false := by decide
```

</details>

### [无锡市企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb)

索引公布日 2011-03-24，施行日 2011-06-01。

> 第八条　实行计件工资制的企业，应当协商劳动定额。协商确定的劳动定额标准，应当使本企业同岗位百分之九十以上的职工在法定工作时间内能够完成。

[第 8 条 · 计件工资制的劳动定额达标比例 · 查看 Lean 形式化](无锡市企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计件工资制的劳动定额达标比例。同岗位职工中能在法定工作时间内完成定额的人数须达到百分之九十以上 -/
def quotaCompletionMeetsThreshold (total completing : Nat) : Prop :=
  0 < total ∧ completing ≤ total ∧ 9 * total ≤ 10 * completing

theorem quotaAllowsExactlyNinetyPercent (total completing : Nat)
    (nonempty : 0 < total) (exactly : 9 * total = 10 * completing) :
    quotaCompletionMeetsThreshold total completing := by
  unfold quotaCompletionMeetsThreshold
  omega

example : quotaCompletionMeetsThreshold 10 9 := by unfold quotaCompletionMeetsThreshold; decide
example : ¬ quotaCompletionMeetsThreshold 10 8 := by unfold quotaCompletionMeetsThreshold; decide
```

</details>

> 第十五条　职工方和企业方可以聘请本企业以外的有关专业人员作为本方的顾问列席协商会议，但聘请人数不得超过本方协商代表的三分之一。

[第 15 条 · 各方顾问聘请人数上限 · 查看 Lean 形式化](无锡市企业工资集体协商条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各方顾问聘请人数上限。聘请本企业以外有关专业人员列席协商时，人数不得超过本方协商代表人数的三分之一 -/
def advisersWithinLimit (representatives advisers : Nat) : Prop :=
  3 * advisers ≤ representatives

theorem advisersAtLimit (advisers : Nat) :
    advisersWithinLimit (3 * advisers) advisers ∧
      ¬ advisersWithinLimit (3 * advisers) (advisers + 1) := by
  unfold advisersWithinLimit
  omega

example : advisersWithinLimit 8 2 := by unfold advisersWithinLimit; decide
example : ¬ advisersWithinLimit 8 3 := by unfold advisersWithinLimit; decide
```

</details>

### [无锡市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60)

索引公布日 2025-04-09，施行日 2025-04-09。

> 第三十七条　政务服务事项应当按照国家和省有关规定纳入一体化政务服务平台办理，实行一网通办，法律、法规另有规定的除外。
> 有多个办理渠道的政务服务事项，市场主体有权自主选择办理渠道，除法律、法规另有规定外，不得限定办理渠道。

[第 37 条 · 第二款市场主体选择办理渠道 · 查看 Lean 形式化](无锡市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款市场主体选择办理渠道。政务服务事项有多个办理渠道时，在无法律或法规另有规定的情形下，不得限定市场主体的办理渠道。 -/
def channelChoiceProtected (channels : Nat) (statutoryOverride : Bool) : Prop :=
  2 ≤ channels ∧ statutoryOverride = false

theorem multipleChannelsWithoutOverrideProtectChoice (additional : Nat) :
    channelChoiceProtected (additional + 2) false := by
  exact ⟨by omega, rfl⟩

example : channelChoiceProtected 2 false := by unfold channelChoiceProtected; decide
example : ¬ channelChoiceProtected 1 false := by unfold channelChoiceProtected; decide
example : ¬ channelChoiceProtected 2 true := by unfold channelChoiceProtected; decide
```

</details>

> 第四十条　市、县级市、区人民政府及其有关部门核发的电子证照类资料应当向电子证照库实时全面归集，法律、法规另有规定的除外。
> 电子证照与纸质证照、电子印章与实物印章、电子档案与纸质档案具有同等法律效力，法律、行政法规另有规定的除外。
> 推进电子证照、电子印章、电子档案在政务服务等领域的应用，能够提供电子证照的免于提交纸质证照，但依法需要收回证照原件的除外。

[第 40 条 · 第三款电子证照替代纸质证照 · 查看 Lean 形式化](无锡市优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款电子证照替代纸质证照。能够提供电子证照时，免于提交纸质证照。依法需要收回证照原件的，适用例外。 -/
def paperCertificateWaived (electronicAvailable originalRecoveryRequired : Bool) : Bool :=
  electronicAvailable && !originalRecoveryRequired

theorem originalRecoveryBarsPaperWaiver (electronicAvailable : Bool) :
    paperCertificateWaived electronicAvailable true = false := by
  simp [paperCertificateWaived]

example : paperCertificateWaived true false = true := by decide
example : paperCertificateWaived false false = false := by decide
```

</details>

### [无锡市低空经济发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f)

索引公布日 2025-08-05，施行日 2025-10-01。

> 第二十条　低空航空器实名登记和操控员身份识别按照国家有关规定执行。市低空飞行服务平台可以依托国家无人驾驶航空器一体化综合监管服务平台获取有关信息的，不得要求重复登记。

[第 20 条 · 市级平台避免重复登记 · 查看 Lean 形式化](无锡市低空经济发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级平台避免重复登记。市低空飞行服务平台可依托国家无人驾驶航空器一体化综合监管服务平台获取有关信息时，不得要求重复登记。 -/
def violatesDuplicateRegistrationBan (canRetrieveNationalInformation requestsDuplicateRegistration : Bool) : Bool :=
  canRetrieveNationalInformation && requestsDuplicateRegistration

theorem retrievableNationalInformationBarsDuplicateRegistration (canRetrieveNationalInformation : Bool) :
    violatesDuplicateRegistrationBan canRetrieveNationalInformation true = canRetrieveNationalInformation := by
  simp [violatesDuplicateRegistrationBan]

example : violatesDuplicateRegistrationBan true true = true := by decide
example : violatesDuplicateRegistrationBan true false = false := by decide
```

</details>

> 第二十一条　单位或者个人开展低空飞行活动，依法需要提出飞行计划申报的，应当依照法律、法规的规定向有权部门提出。飞行计划申报的材料和时限，按照国家有关规定执行。
> 通过市低空飞行服务平台提出飞行计划申报的，平台应当及时反馈有权部门的审批结果。

[第 21 条 · 第二款市级平台审批结果反馈 · 查看 Lean 形式化](无锡市低空经济发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款市级平台审批结果反馈。通过市低空飞行服务平台提出申报时，平台应当及时反馈有权部门的审批结果。 -/
def violatesDecisionFeedbackDuty (submittedViaCityPlatform competentAuthorityDecisionIssued timelyFeedback : Bool) : Bool :=
  submittedViaCityPlatform && competentAuthorityDecisionIssued && !timelyFeedback

theorem cityPlatformTimelyFeedbackSatisfiesDuty (submittedViaCityPlatform competentAuthorityDecisionIssued : Bool) :
    violatesDecisionFeedbackDuty submittedViaCityPlatform competentAuthorityDecisionIssued true = false := by
  simp [violatesDecisionFeedbackDuty]

example : violatesDecisionFeedbackDuty true true false = true := by decide
example : violatesDecisionFeedbackDuty false true false = false := by decide
```

</details>

### [无锡市体育经营活动管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第八条　大型体育赛事活动组织者应当和参与者协商投保体育意外伤害保险，高危险性体育赛事活动组织者应当投保体育意外伤害保险，高危险性体育项目经营者应当投保体育意外伤害保险和场所责任保险。
> 鼓励其他体育经营活动经营者投保体育意外伤害保险和场所责任保险。

[第 8 条 · 体育经营保险 · 查看 Lean 形式化](无锡市体育经营活动管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育经营保险。大型赛事组织者须与参与者协商投保体育意外伤害险，高危险性赛事组织者须投保该险，高危险性项目经营者须投保该险及场所责任险。 -/
def sportsInsuranceDuties (largeEventOrganizer highRiskEventOrganizer
    highRiskProjectOperator : Bool) : Bool × Bool × Bool :=
  (largeEventOrganizer, highRiskEventOrganizer || highRiskProjectOperator,
    highRiskProjectOperator)

theorem highRiskProjectRequiresBothPolicies (largeEventOrganizer highRiskEventOrganizer : Bool) :
    sportsInsuranceDuties largeEventOrganizer highRiskEventOrganizer true =
      (largeEventOrganizer, true, true) := by
  cases highRiskEventOrganizer <;> rfl

example : sportsInsuranceDuties true true false = (true, true, false) := by decide
example : sportsInsuranceDuties true false false = (true, false, false) := by decide
```

</details>

> 第十条　经营者应当为参加体育活动的老年人、残疾人等提供必要帮助。
> 经营者向未成年人提供服务时，应当采取适合未成年人身心特点的管理措施，必要时要求监护人陪同或者签署知情同意书。

[第 10 条 · 未成年人体育经营服务 · 查看 Lean 形式化](无锡市体育经营活动管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人体育经营服务。向未成年人提供服务应采取适龄管理措施，必要时要求监护人陪同或者签署知情同意书。 -/
def minorSportsServiceComplies (minorService ageAppropriateManagement guardianMeasureNecessary
    guardianAccompanies guardianSignsConsent : Bool) : Bool :=
  !minorService ||
    (ageAppropriateManagement &&
      (!guardianMeasureNecessary || guardianAccompanies || guardianSignsConsent))

theorem necessaryGuardianMeasureNeedsEitherAlternative (accompanies signsConsent : Bool) :
    minorSportsServiceComplies true true true accompanies signsConsent =
      (accompanies || signsConsent) := by
  rfl

example : minorSportsServiceComplies true true true false true = true := by decide
example : minorSportsServiceComplies true true true false false = false := by decide
example : minorSportsServiceComplies true false false true true = false := by decide
```

</details>

### [无锡市供水条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07)

索引公布日 2021-10-09，施行日 2022-01-01。

> 第十六条　新建居民住宅的二次供水设施，建设单位应当委托供水企业等具有相应资质的单位组织实施建设。
> 新建居民住宅的二次供水设施，经验收合格后，建设单位应当与供水企业签订委托管理协议，并按照市、县级市城市供水经营服务性收费标准有关规定向供水企业支付费用。

[第 16 条 · 新建居民住宅二次供水设施 · 查看 Lean 形式化](无锡市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居民住宅二次供水设施。建设阶段应委托具备资质的单位；验收合格后应与供水企业签订委托管理协议，并按规定支付费用。 -/
def secondaryWaterRequirements
    (qualifiedCommission accepted managementAgreement feesPaidAsRequired : Bool) : Bool :=
  qualifiedCommission && (!accepted || (managementAgreement && feesPaidAsRequired))

theorem acceptedSecondaryWaterRequirements (qualifiedCommission managementAgreement feesPaidAsRequired : Bool) :
    secondaryWaterRequirements qualifiedCommission true managementAgreement feesPaidAsRequired = true ↔
      qualifiedCommission = true ∧ managementAgreement = true ∧ feesPaidAsRequired = true := by
  simp [secondaryWaterRequirements, Bool.and_eq_true]

example : secondaryWaterRequirements true true true true = true := by decide
example : secondaryWaterRequirements true true true false = false := by decide
```

</details>

> 第四十八条　计划用水户需要调整用水计划指标，具备下列条件的，可以向供水行政主管部门提出申请：
> （一）已制定节水计划；
> （二）已实施节水管理及技术措施；
> （三）用水量未达到水表额定流量；
> （四）法律、法规规定的其他条件。

[第 48 条 · 计划用水指标调整申请 · 查看 Lean 形式化](无锡市供水条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划用水指标调整申请。计划用水户有调整需求，且已制定节水计划、已实施节水管理及技术措施、用水量低于水表额定流量并符合其他法定条件时，可向供水行政主管部门申请。 -/
def mayApplyToAdjustWaterPlan
    (needsAdjustment hasPlan managementImplemented technicalMeasuresImplemented otherConditions : Bool)
    (usage ratedFlow : Rat) : Bool :=
  needsAdjustment && hasPlan && managementImplemented && technicalMeasuresImplemented &&
    decide (usage < ratedFlow) && otherConditions

theorem ratedFlowBarsAdjustmentApplication (ratedFlow : Rat) :
    mayApplyToAdjustWaterPlan true true true true true ratedFlow ratedFlow = false := by
  simp [mayApplyToAdjustWaterPlan]

example : mayApplyToAdjustWaterPlan true true true true true 9 10 = true := by decide
example : mayApplyToAdjustWaterPlan true true false true true 9 10 = false := by decide
```

</details>

### [无锡市促进中小企业转型发展条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81)

索引公布日 2020-12-09，施行日 2021-01-01。

> 第二十条　中小企业建立的技术研究开发机构，被国家、省认定为工程研究中心、工程技术研究中心、制造业创新中心、企业技术中心或者博士后科研工作站的，可以按照规定向发展改革、科技、工业和信息化、人力资源社会保障部门申请奖励。

[第 20 条 · 全文 · 查看 Lean 形式化](无锡市促进中小企业转型发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。中小企业建立的技术研发机构经国家或者省认定为所列机构类型之一，可以按规定申请奖励。 -/
inductive TechnologyRecognitionLevel where
  | national | provincial | other

inductive TechnologyInstitutionKind where
  | engineeringResearch | engineeringTechnologyResearch | manufacturingInnovation
  | enterpriseTechnology | postdoctoralStation | other

def eligibleTechnologyRecognition : TechnologyRecognitionLevel → TechnologyInstitutionKind → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => true

def mayApplyForTechnologyReward (establishedBySme meetsRules : Bool)
    (level : TechnologyRecognitionLevel) (kind : TechnologyInstitutionKind) : Bool :=
  establishedBySme && meetsRules && eligibleTechnologyRecognition level kind

theorem provincialEnterpriseCenterRequiresSmeAndRules (sme rules : Bool) :
    mayApplyForTechnologyReward sme rules .provincial .enterpriseTechnology = (sme && rules) := by
  simp [mayApplyForTechnologyReward, eligibleTechnologyRecognition]

example : mayApplyForTechnologyReward true true .national .postdoctoralStation = true := rfl
example : mayApplyForTechnologyReward true true .other .engineeringResearch = false := rfl
```

</details>

> 第三十六条　政府采购在同等条件下应当优先向中小企业购买产品和服务，按照国家规定预留中小企业采购份额，不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视性待遇。
> 符合规定条件的小型微型企业产品，在政府采购评审中应当给予一定比例的价格扣除。
> 小型微型企业在企业联合体中协议合同金额达到百分之三十以上的，在政府采购评审中可以按照规定给予联合体相应比例的价格扣除。

[第 36 条 · 第三款 · 查看 Lean 形式化](无锡市促进中小企业转型发展条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。政府采购评审中，小微企业在联合体中的协议合同金额达到百分之三十，方可按规定给予联合体相应价格扣除。 -/
def mayDeductConsortiumPrice (inGovernmentProcurementReview meetsRules : Bool)
    (smallMicroAgreedAmount totalAmount : Nat) : Prop :=
  inGovernmentProcurementReview = true ∧ meetsRules = true ∧
    0 < totalAmount ∧ 30 * totalAmount ≤ 100 * smallMicroAgreedAmount

theorem consortiumAtThirtyPercent (units : Nat) (positive : 0 < units) :
    mayDeductConsortiumPrice true true (3 * units) (10 * units) := by
  unfold mayDeductConsortiumPrice
  exact ⟨rfl, rfl, by omega, by omega⟩

example : mayDeductConsortiumPrice true true 30 100 := by
  unfold mayDeductConsortiumPrice
  decide
example : ¬ mayDeductConsortiumPrice true true 29 100 := by
  unfold mayDeductConsortiumPrice
  decide
```

</details>

### [无锡市促进行业协会发展条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab)

索引公布日 2014-05-28。

> 第七条　行业协会实行自愿入会原则。
> 行业协会应当设定统一的入会标准，保证不同区域、部门、经济类型、经营规模的经济组织享有平等的入会权利。
> 同一行业内依法成立，承认本行业协会章程并愿意交纳会费的经济组织，经申请批准均可成为行业协会会员；个体工商户、农村承包经营户、合伙人以及与这一行业有关的高等院校、科研院所等单位也可以依照章程的规定申请加入该行业协会。

[第 7 条 · 第二款 · 查看 Lean 形式化](无锡市促进行业协会发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。行业协会须设定统一入会标准，并保证经济组织不因区域、部门、经济类型或经营规模而在入会权利上受到差别对待。 -/
def admissionDutyMet
    (uniformStandard regionalEquality departmentEquality economicTypeEquality sizeEquality : Bool) : Bool :=
  uniformStandard && regionalEquality && departmentEquality && economicTypeEquality && sizeEquality

theorem sizeBasedInequalityFailsAdmissionDuty
    (uniformStandard regionalEquality departmentEquality economicTypeEquality : Bool) :
    admissionDutyMet uniformStandard regionalEquality departmentEquality economicTypeEquality false = false := by
  simp [admissionDutyMet]

example : admissionDutyMet true true true true true = true := by decide
example : admissionDutyMet false true true true true = false := by decide
```

</details>

> 第二十条　行业协会会员不得利用其经营规模、市场份额等优势，限制其他会员在行业协会中发挥作用。

[第 20 条 · 全文 · 查看 Lean 形式化](无锡市促进行业协会发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。行业协会会员不得利用经营规模、市场份额等优势限制其他会员在协会中发挥作用。 -/
def associationMemberConductProhibited
    (isMember usedScaleAdvantage usedMarketShareAdvantage usedOtherAdvantage
     therebyRestrictedOtherMemberParticipation : Bool) : Bool :=
  isMember && (usedScaleAdvantage || usedMarketShareAdvantage || usedOtherAdvantage) &&
    therebyRestrictedOtherMemberParticipation

theorem marketShareUsedToRestrictParticipationIsProhibited
    (usedScaleAdvantage usedOtherAdvantage : Bool) :
    associationMemberConductProhibited true usedScaleAdvantage true usedOtherAdvantage true = true := by
  simp [associationMemberConductProhibited]

example : associationMemberConductProhibited true false false true true = true := by decide
example : associationMemberConductProhibited true true true true false = false := by decide
```

</details>

### [无锡市公共交通条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf)

索引公布日 2016-03-30，施行日 2016-06-01。

> 第八条　市、县级市交通运输行政主管部门应当会同城乡规划、建设、国土、公安、环境保护等部门，根据城市总体规划和土地利用总体规划编制公共交通规划，报本级人民政府批准后实施。
> 县级市公共交通规划应当报市交通运输行政主管部门备案。

[第 8 条 · 公共交通规划批准和备案 · 查看 Lean 形式化](无锡市公共交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通规划批准和备案。市、县级市公共交通规划须经本级人民政府批准后实施。县级市规划另须报市交通运输行政主管部门备案。 -/
inductive TransitPlanningLevel where
  | city
  | countyLevelCity

def transitApprovalAndFilingSatisfied (level : TransitPlanningLevel)
    (approvedBeforeImplementation filedWithCityTransportAuthority : Bool) : Bool :=
  approvedBeforeImplementation && (match level with
    | .city => true
    | .countyLevelCity => filedWithCityTransportAuthority)

theorem countyApprovalDoesNotDischargeFiling (filed : Bool) :
    transitApprovalAndFilingSatisfied .countyLevelCity true filed = filed := by
  cases filed <;> decide

example : transitApprovalAndFilingSatisfied .countyLevelCity true true = true := by decide
example : transitApprovalAndFilingSatisfied .countyLevelCity true false = false := by decide
example : transitApprovalAndFilingSatisfied .city true false = true := by decide
example : transitApprovalAndFilingSatisfied .countyLevelCity false true = false := by decide
```

</details>

> 第十二条　新建、改建或者扩建交通枢纽、商业中心、住宅小区、产业集中区、旅游景点、学校、医院等人员密集场所，需要配套建设公共交通设施的，应当在规划条件中明确；规划条件应当作为土地出让合同或者划拨决定书的附件，并不得擅自变更。

[第 12 条 · 人员密集场所配套公交设施规划条件 · 查看 Lean 形式化](无锡市公共交通条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员密集场所配套公交设施规划条件。人员密集场所的新建、改建或扩建需要配套公交设施的，须在规划条件中明确，规划条件须附于适用的供地文书且不得擅自变更。 -/
def transitFacilityPlanningApplies (constructionOrAlterationOrExpansion
    crowdedSite needsSupportingTransitFacilities : Bool) : Bool :=
  constructionOrAlterationOrExpansion && crowdedSite && needsSupportingTransitFacilities

def transitFacilityPlanningCompliant (projectWork crowdedSite needsFacilities
    statedInPlanningConditions attachedToApplicableLandDocument unauthorizedChange : Bool) :
    Bool :=
  !transitFacilityPlanningApplies projectWork crowdedSite needsFacilities ||
    (statedInPlanningConditions && attachedToApplicableLandDocument && !unauthorizedChange)

theorem missingLandDocumentAttachmentFails (unauthorizedChange : Bool) :
    transitFacilityPlanningCompliant true true true true false unauthorizedChange = false := by
  cases unauthorizedChange <;> decide

example : transitFacilityPlanningCompliant true true true true true false = true := by decide
example : transitFacilityPlanningCompliant true true true true true true = false := by decide
example : transitFacilityPlanningCompliant true true false false false false = true := by decide
```

</details>

### [无锡市公路条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5)

索引公布日 2023-04-10，施行日 2023-06-01。

> 第六条　国道、省道的监督管理由市交通运输主管部门负责，也可以根据实际需要依法委托县级市、区交通运输主管部门具体实施；县道、乡道的监督管理由县级市、区交通运输主管部门负责；村道的管理由镇人民政府、街道办事处负责。
> 交通运输主管部门所属的交通运输综合执法机构具体承担公路行政处罚以及与行政处罚相关的行政检查、行政强制等执法职能。

[第 6 条 · 各类公路的监管和管理职责 · 查看 Lean 形式化](无锡市公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各类公路的监管和管理职责。国道、省道由市交通运输主管部门监管，可按实际需要依法委托县级市、区交通运输主管部门具体实施。县道、乡道由县级市、区交通运输主管部门监管，村道由镇人民政府、街道办事处管理。 -/
inductive RoadClass where
  | national
  | provincial
  | county
  | township
  | village

inductive ImplementingBody where
  | municipalTransport
  | countyOrDistrictTransport
  | townGovernmentOrSubdistrict
  deriving DecidableEq

def implementingBody (road : RoadClass) (needed lawfullyEntrusted : Bool) : ImplementingBody :=
  match road with
  | .national | .provincial =>
      if needed && lawfullyEntrusted then .countyOrDistrictTransport else .municipalTransport
  | .county | .township => .countyOrDistrictTransport
  | .village => .townGovernmentOrSubdistrict

theorem village_road_assignment_is_local (needed lawfullyEntrusted : Bool) :
    implementingBody .village needed lawfullyEntrusted = .townGovernmentOrSubdistrict := rfl

example : implementingBody .provincial true true = .countyOrDistrictTransport := by decide
example : implementingBody .national true false ≠ .countyOrDistrictTransport := by decide
```

</details>

> 第十七条　规划建设轨道交通、城市道路、河道、管道、线缆等各类设施涉及上跨、下穿或者并行于规划公路的，应当征求交通运输主管部门意见，符合公路工程技术标准和相关规定的几何尺寸和净空要求，并按照有关规定预留公路改建和扩建空间。

[第 17 条 · 与规划公路交叉或者并行的设施规划建设 · 查看 Lean 形式化](无锡市公路条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与规划公路交叉或者并行的设施规划建设。规划建设的设施上跨、下穿或并行于规划公路时，应征求交通运输主管部门意见，满足规定的几何尺寸与净空要求，并按规定预留公路改建和扩建空间。 -/
def facilityPlanningCompliant (over under parallel consulted dimensions clearance reserved : Bool) : Bool :=
  !(over || under || parallel) || (consulted && dimensions && clearance && reserved)

theorem related_facility_requires_consultation (over under parallel : Bool)
    (related : (over || under || parallel) = true) :
    facilityPlanningCompliant over under parallel false true true true = false := by
  simp [facilityPlanningCompliant, related]

example : facilityPlanningCompliant false true false true true true true = true := by decide
example : facilityPlanningCompliant true false false true true false true = false := by decide
example : facilityPlanningCompliant false false false false false false false = true := by decide
```

</details>

### [无锡市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003)

索引公布日 2010-12-11，施行日 2008-03-01。

> 第九条　市、不设区的市、区人民政府和新区管理委员会根据需要，可以在重大节假日和重大活动期间，划定禁止遛犬的区域和时间段，并向社会公告。
> 居民委员会、村民委员会、住宅小区业主委员会，可以在本居住区设定禁止遛犬的区域和时间段，并予以公示。

[第 9 条 · 禁止遛犬区域和时段的公告与公示 · 查看 Lean 形式化](无锡市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止遛犬区域和时段的公告与公示。有权人民政府或新区管理委员会根据需要在重大节假日或重大活动期间作出划定时应向社会公告，居住区有权组织在本居住区作出设定时应公示 -/
def requiresPublicAnnouncement
    (authorizedPublicAuthority needed majorHoliday majorEvent designated : Bool) : Bool :=
  authorizedPublicAuthority && needed && (majorHoliday || majorEvent) && designated

def requiresResidentialPosting
    (authorizedResidentialCommittee withinOwnResidentialArea designated : Bool) : Bool :=
  authorizedResidentialCommittee && withinOwnResidentialArea && designated

theorem dogWalkingRestrictionsDisclosureConditions
    (authority needed holiday event publicDesignation committee ownArea residentialDesignation : Bool) :
    (requiresPublicAnnouncement authority needed holiday event publicDesignation = true ↔
      authority = true ∧ needed = true ∧ (holiday = true ∨ event = true) ∧
        publicDesignation = true) ∧
    (requiresResidentialPosting committee ownArea residentialDesignation = true ↔
      committee = true ∧ ownArea = true ∧ residentialDesignation = true) := by
  simp [requiresPublicAnnouncement, requiresResidentialPosting, and_assoc]

example : requiresPublicAnnouncement true true false true true = true ∧
    requiresResidentialPosting true true true = true := by decide
example : requiresPublicAnnouncement true true true false false = false ∧
    requiresResidentialPosting true false true = false := by decide
```

</details>

> 第十八条　养犬人应当缴纳管理服务费。具体标准由市人民政府制定，报省物价、财政部门批准。
> 养犬管理服务费由公安部门征收，集中上缴国库，纳入财政预算管理。
> 犬只免疫费按照省物价、财政部门批准的标准执行。

[第 18 条 · 管理服务费标准与征收入库 · 查看 Lean 形式化](无锡市养犬管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理服务费标准与征收入库。市人民政府制定具体标准并报省物价及财政部门批准，公安部门征收费用并集中上缴国库，纳入财政预算管理 -/
def managementFeeStandardStepsComplete
    (setByCityGovernment approvedByProvincialPriceDepartment
      approvedByProvincialFinanceDepartment : Bool) : Bool :=
  setByCityGovernment && approvedByProvincialPriceDepartment &&
    approvedByProvincialFinanceDepartment

def managementFeeRevenueStepsComplete
    (collectedByPolice paidCentrallyIntoTreasury includedInFiscalBudget : Bool) : Bool :=
  collectedByPolice && paidCentrallyIntoTreasury && includedInFiscalBudget

theorem dogManagementFeeAdministrationConditions
    (city price finance police treasury budget : Bool) :
    (managementFeeStandardStepsComplete city price finance = true ↔
      city = true ∧ price = true ∧ finance = true) ∧
    (managementFeeRevenueStepsComplete police treasury budget = true ↔
      police = true ∧ treasury = true ∧ budget = true) := by
  simp [managementFeeStandardStepsComplete, managementFeeRevenueStepsComplete, and_assoc]

example : managementFeeStandardStepsComplete true true true = true ∧
    managementFeeRevenueStepsComplete true true true = true := by decide
example : managementFeeStandardStepsComplete true true false = false ∧
    managementFeeRevenueStepsComplete true false true = false := by decide
```

</details>

### [无锡市出租汽车管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2)

索引公布日 2006-06-08。

> 第十六条　客运、货运出租汽车应当在批准的经营范围和核定的区域内从事经营活动。

[第 16 条 · 客运、货运出租汽车的经营活动 · 查看 Lean 形式化](无锡市出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运、货运出租汽车的经营活动。经营活动须同时落在批准的经营范围和核定的区域内 -/
def taxiOperationComplies (withinApprovedScope withinApprovedArea : Bool) : Bool :=
  withinApprovedScope && withinApprovedArea

theorem approvedScopeCannotReplaceApprovedArea (withinApprovedScope : Bool) :
    taxiOperationComplies withinApprovedScope false = false := by
  simp [taxiOperationComplies]

example : taxiOperationComplies true true = true := by decide

example : taxiOperationComplies true false = false := by decide

example : taxiOperationComplies false true = false := by decide
```

</details>

> 第二十四条　有下列情况之一的，乘客、用户可以拒绝支付车费：
> （一）出租汽车驾驶员不按照规定使用计价器或者拒绝使用电子货币收费系统的；
> （二）出租汽车驾驶员不出具有效车费发票的；
> （三）出租汽车在起步费里程内发生故障，无法完成运送服务的。

[第 24 条 · 乘客、用户拒付车费的法定情形 · 查看 Lean 形式化](无锡市出租汽车管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乘客、用户拒付车费的法定情形。计价器使用违规、拒绝电子货币收费、未出具有效车费发票，或者在起步费里程内发生故障且无法完成运送，均可触发本条拒付权 -/
def mayRefuseTaxiFare (meterMisused electronicPaymentRefused validInvoiceIssued
    breakdownWithinInitialFareDistance serviceUnableToFinishDueToBreakdown : Bool) :
    Bool :=
  meterMisused || electronicPaymentRefused || !validInvoiceIssued ||
    (breakdownWithinInitialFareDistance && serviceUnableToFinishDueToBreakdown)

theorem breakdownGroundRequiresBothConditions (withinDistance unableToFinish : Bool) :
    mayRefuseTaxiFare false false true withinDistance unableToFinish =
      (withinDistance && unableToFinish) := by
  rfl

example : mayRefuseTaxiFare false false true true true = true := by decide

example : mayRefuseTaxiFare false false true false true = false := by decide

example : mayRefuseTaxiFare false false true true false = false := by decide

example : mayRefuseTaxiFare false false false false false = true := by decide

example : mayRefuseTaxiFare false true true false false = true := by decide
```

</details>

### [无锡市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a)

索引公布日 2024-04-03，施行日 2024-04-15。

> 第三十九条　涉及全市经济社会发展大局、与人民群众利益密切相关或者属于创制性的法规草案，经主任会议决定，可以在常务委员会会议审议通过前，对法规草案的主要制度设计、出台时机、施行效果以及实施后可能遇到的问题等进行评估。

[第 39 条 · 通过前评估的许可条件 · 查看 Lean 形式化](无锡市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通过前评估的许可条件。草案满足三类情形中的至少一种，经主任会议决定后，可在常委会审议通过前开展评估。 -/
def prePassageAssessmentAllowed (citywideDevelopment closelyAffectsPublic originalLegislation
    directorsDecided beforePassage : Bool) : Bool :=
  (citywideDevelopment || closelyAffectsPublic || originalLegislation) &&
    directorsDecided && beforePassage

theorem assessmentNeedsQualifyingDraft (directorsDecided beforePassage : Bool) :
    prePassageAssessmentAllowed false false false directorsDecided beforePassage = false := by
  rfl

example : prePassageAssessmentAllowed false false true true true = true := by decide
example : prePassageAssessmentAllowed true false false false true = false := by decide
example : prePassageAssessmentAllowed false true false true false = false := by decide
```

</details>

> 第四十七条　列入市人民代表大会或者常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团或者主任会议同意，并向大会或者常务委员会报告，对该法规案的审议即行终止。

[第 47 条 · 法规案撤回与终止审议 · 查看 Lean 形式化](无锡市制定地方性法规条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案撤回与终止审议。按列入议程的会议区分同意机关和报告对象，并要求在交付表决前由提案人请求撤回并书面说明理由。 -/
inductive WithdrawalAgenda where
  | congress
  | standingCommittee

def reviewEndsOnWithdrawal (agenda : WithdrawalAgenda) (beforeVote proposerRequests
    writtenReasons presidiumAgrees directorsAgree reportedToCongress reportedToCommittee : Bool) : Bool :=
  beforeVote && proposerRequests && writtenReasons &&
    (match agenda with
    | .congress => presidiumAgrees && reportedToCongress
    | .standingCommittee => directorsAgree && reportedToCommittee)

theorem congressAgendaRequiresPresidiumApproval
    (beforeVote proposerRequests writtenReasons reportedToCongress reportedToCommittee : Bool) :
    reviewEndsOnWithdrawal .congress beforeVote proposerRequests writtenReasons false true
      reportedToCongress reportedToCommittee = false := by
  simp [reviewEndsOnWithdrawal]

example : reviewEndsOnWithdrawal .congress true true true true false true false = true := by decide
example : reviewEndsOnWithdrawal .standingCommittee true true true false true false true = true := by decide
example : reviewEndsOnWithdrawal .standingCommittee true true true false true true false = false := by decide
```

</details>

### [无锡市发展规划条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第二十条　发展改革部门在衔接审查时，重点审查是否与本级发展规划明确的经济和社会发展方向、目标任务、指标体系、生产力和空间布局要求、基础设施、重要资源开发利用保护以及相关政策措施等相符合。
> 县级市、区发展规划草案与市发展规划以及相关重点专项规划相抵触的，专项规划、区域规划草案与同级发展规划、相关上位规划相抵触的，应当修改。

[第 20 条 · 第二款的规划草案抵触与修改 · 查看 Lean 形式化](无锡市发展规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的规划草案抵触与修改。县级市、区发展规划草案以市发展规划与相关重点专项规划为参照，专项、区域规划草案以同级发展规划与相关上位规划为参照。草案与适用规划相抵触，应当修改。 -/
inductive DraftKind where
  | countyOrDistrictDevelopment | specialOrRegional

def draftRequiresRevision (kind : DraftKind)
    (cityDevelopment keySpecial sameLevelDevelopment higherLevel : Bool) : Bool :=
  match kind with
  | .countyOrDistrictDevelopment => cityDevelopment || keySpecial
  | .specialOrRegional => sameLevelDevelopment || higherLevel

theorem draftRevisionFollowsConflict (kind : DraftKind)
    (cityDevelopment keySpecial sameLevelDevelopment higherLevel : Bool) :
    draftRequiresRevision kind cityDevelopment keySpecial sameLevelDevelopment higherLevel = true ↔
      (kind = .countyOrDistrictDevelopment ∧ (cityDevelopment = true ∨ keySpecial = true)) ∨
      (kind = .specialOrRegional ∧ (sameLevelDevelopment = true ∨ higherLevel = true)) := by
  cases kind <;> simp [draftRequiresRevision, Bool.or_eq_true]

example : draftRequiresRevision .countyOrDistrictDevelopment false true false false = true := rfl
example : draftRequiresRevision .specialOrRegional false false false true = true := rfl
example : draftRequiresRevision .specialOrRegional true true false false = false := rfl
```

</details>

> 第三十五条　市、县级市、区人民政府以及有关部门应当加强对发展规划以及专项规划、区域规划编制和实施的监督检查。除法律、法规另有规定或者涉及国家秘密外，监督检查情况应当依法公开。

[第 35 条 · 监督检查情况的公开义务 · 查看 Lean 形式化](无锡市发展规划条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查情况的公开义务。监督检查情况应当依法公开，法律、法规另有规定或者涉及国家秘密的情形除外。 -/
def inspectionDisclosureRequired (otherLegalRule involvesStateSecrets : Bool) : Bool :=
  !otherLegalRule && !involvesStateSecrets

theorem inspectionDisclosureAbsentExceptions (otherLegalRule involvesStateSecrets : Bool) :
    inspectionDisclosureRequired otherLegalRule involvesStateSecrets = true ↔
      otherLegalRule = false ∧ involvesStateSecrets = false := by
  cases otherLegalRule <;> cases involvesStateSecrets <;> decide

example : inspectionDisclosureRequired false false = true := rfl
example : inspectionDisclosureRequired true false = false := rfl
example : inspectionDisclosureRequired false true = false := rfl
```

</details>

### [无锡市各级人民代表大会常务委员会监督司法工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e)

索引公布日 2010-12-11，施行日 1999-08-01。

> 第十五条　人大常委会受理公民、法人和其他组织对司法机关及其工作人员的申诉、控告和检举，并根据情况交司法机关直接处理；或者转交司法机关处理，并要求在两个月内报告处理结果，不能按期处理完毕的，应当说明情况。

[第 15 条 · 交办申诉、控告、检举后的处理报告 · 查看 Lean 形式化](无锡市各级人民代表大会常务委员会监督司法工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交办申诉、控告、检举后的处理报告。常委会转交司法机关处理并要求报告结果时，期限为两个月；不能按期处理完毕的，应当说明情况。 -/
def handlingReportTimely (referredWithReportRequest : Prop) (elapsedMonths : Nat) : Prop :=
  referredWithReportRequest ∧ elapsedMonths ≤ 2

def handlingExplanationDuty (referredWithReportRequest completedWithinDeadline : Prop) : Prop :=
  referredWithReportRequest ∧ ¬ completedWithinDeadline

theorem unfinishedReportRequiresExplanation
    (referredWithReportRequest completedWithinDeadline : Prop)
    (referred : referredWithReportRequest) (unfinished : ¬ completedWithinDeadline) :
    handlingExplanationDuty referredWithReportRequest completedWithinDeadline :=
  ⟨referred, unfinished⟩

example : handlingReportTimely True 2 ∧ handlingExplanationDuty True False := by
  unfold handlingReportTimely handlingExplanationDuty
  decide
example : ¬ handlingReportTimely True 3 ∧ ¬ handlingExplanationDuty False False := by
  unfold handlingReportTimely handlingExplanationDuty
  decide
```

</details>

> 第二十二条　司法机关及其工作人员，拒绝、妨碍人大常委会依法监督的，同级人大常委会可以分别情况，作出以下处理：
> （一）责成有关机关负责人作出书面检查，并限期纠正；
> （二）责成有关机关对直接责任人员作出处理；
> （三）对由人大常委会任命的人员，依法作出免去或者撤销职务的决定；
> （四）对由人民代表大会选举产生的人员，依法提出罢免案。

[第 22 条 · 拒绝或妨碍依法监督时与任职来源有关的措施 · 查看 Lean 形式化](无锡市各级人民代表大会常务委员会监督司法工作条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒绝或妨碍依法监督时与任职来源有关的措施。发生拒绝或妨碍依法监督时，经常委会任命的人员可依法免去或撤销职务，经人民代表大会选举产生的人员可依法提出罢免案。 -/
def officeRemovalPermitted (refusalOrObstruction appointedByStandingCommittee lawful : Prop) : Prop :=
  refusalOrObstruction ∧ appointedByStandingCommittee ∧ lawful

def recallProposalPermitted (refusalOrObstruction electedByCongress lawful : Prop) : Prop :=
  refusalOrObstruction ∧ electedByCongress ∧ lawful

theorem electedOfficialRecallProposalPermitted (refusalOrObstruction electedByCongress lawful : Prop)
    (interference : refusalOrObstruction) (elected : electedByCongress) (legal : lawful) :
    recallProposalPermitted refusalOrObstruction electedByCongress lawful :=
  ⟨interference, elected, legal⟩

example : officeRemovalPermitted True True True := by
  unfold officeRemovalPermitted
  decide
example : ¬ recallProposalPermitted True False True := by
  unfold recallProposalPermitted
  decide
```

</details>

### [无锡市和美乡村条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7)

索引公布日 2024-01-29，施行日 2024-05-01。

> 第十二条　生态环境、住房城乡建设、水利、文广旅游等部门可以根据本级人民政府和美乡村建设的目标任务，编制相关专项规划或者指导意见，细化政策举措并组织实施。

[第 12 条 · 相关专项规划或指导意见 · 查看 Lean 形式化](无锡市和美乡村条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关专项规划或指导意见。列举部门可依据本级政府确定的和美乡村建设目标任务，编制相关专项规划或者指导意见。对其他部门的情形留待本模型范围之外。 -/
inductive ListedVillagePlanningDepartment where
  | ecologyEnvironment
  | housingUrbanRuralDevelopment
  | waterResources
  | cultureBroadcastingTourism

inductive VillagePlanningInstrument where
  | specialPlan
  | guidanceOpinion

def article12SupportsCompilation (_department : ListedVillagePlanningDepartment)
    (_instrument : VillagePlanningInstrument) (basedOnSameLevelGovernmentTasks : Bool) :
    Bool :=
  basedOnSameLevelGovernmentTasks

theorem listedDepartmentMayChooseEitherInstrument (department : ListedVillagePlanningDepartment) :
    article12SupportsCompilation department .specialPlan true = true ∧
      article12SupportsCompilation department .guidanceOpinion true = true := by
  exact ⟨rfl, rfl⟩

example : article12SupportsCompilation .waterResources .guidanceOpinion true = true := by decide
example : article12SupportsCompilation .ecologyEnvironment .specialPlan false = false := by decide
```

</details>

> 第二十三条　镇人民政府、街道办事处应当推进农村公共厕所建设和户厕改造，加强农村厕所改造与生活污水处理的有效衔接，在污水管网覆盖地区建设下水道式水冲厕所，在污水管网尚未覆盖的地区设置生态厕所，保持农村无害化卫生户厕全覆盖，推进厕所污物无害化处理和资源化利用。

[第 23 条 · 农村厕所建设方式 · 查看 Lean 形式化](无锡市和美乡村条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村厕所建设方式。以污水管网是否覆盖为条件，分别选择下水道式水冲厕所和生态厕所。 -/
inductive VillageToiletType where
  | sewerConnectedFlush
  | ecological
  deriving DecidableEq

def requiredVillageToiletType (hasSewerCoverage : Bool) : VillageToiletType :=
  if hasSewerCoverage then .sewerConnectedFlush else .ecological

theorem ecologicalToiletIffNoSewerCoverage (hasSewerCoverage : Bool) :
    requiredVillageToiletType hasSewerCoverage = .ecological ↔ hasSewerCoverage = false := by
  cases hasSewerCoverage <;> decide

example : requiredVillageToiletType false = .ecological := by decide
example : requiredVillageToiletType true ≠ .ecological := by decide
```

</details>

### [无锡市地名管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2)

索引公布日 2023-12-12，施行日 2023-12-12。

> 第八条　城市道路和桥梁等市政设施的通名按照省有关规定和下列规范命名：
> （一）长度、宽度符合规定标准的主干道路可以称为大道，长度、宽度符合规定标准的兼具商业功能的道路可以称为大街，其他道路称为路、街、巷、弄；
> （二）长度或者跨径符合规定标准的桥梁可以称为大桥，其他桥梁称为桥。

[第 8 条 · 城市桥梁的通名 · 查看 Lean 形式化](无锡市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市桥梁的通名。按省有关规定，桥长或跨径达到规定标准时可称为大桥。 -/
def satisfiesLargeBridgeDimensions (lengthMeetsStandard spanMeetsStandard : Bool) : Bool :=
  lengthMeetsStandard || spanMeetsStandard

theorem largeBridgeDimensionsIff (lengthMeetsStandard spanMeetsStandard : Bool) :
    satisfiesLargeBridgeDimensions lengthMeetsStandard spanMeetsStandard = true ↔
      lengthMeetsStandard = true ∨ spanMeetsStandard = true := by
  cases lengthMeetsStandard <;> cases spanMeetsStandard <;> decide

example : satisfiesLargeBridgeDimensions true false = true := by decide
example : satisfiesLargeBridgeDimensions false true = true := by decide
example : satisfiesLargeBridgeDimensions false false = false := by decide
```

</details>

> 第二十六条　地名更名应当符合地名命名的规定和规范要求。
> 地名更名应当从严控制，可更名可不更名、当地群众又难以接受的，不得更名。

[第 26 条 · 地名更名 · 查看 Lean 形式化](无锡市地名管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地名更名。须符合命名规定及规范要求，且可更可不更而当地群众难以接受时不得更名。 -/
def passesRenamingChecks (conforms optional hardForLocalsToAccept : Bool) : Bool :=
  conforms && !(optional && hardForLocalsToAccept)

theorem renamingPassesChecksIff (conforms optional hardForLocalsToAccept : Bool) :
    passesRenamingChecks conforms optional hardForLocalsToAccept = true ↔
      conforms = true ∧ (optional = false ∨ hardForLocalsToAccept = false) := by
  cases conforms <;> cases optional <;> cases hardForLocalsToAccept <;> decide

example : passesRenamingChecks true true false = true := by decide
example : passesRenamingChecks true true true = false := by decide
example : passesRenamingChecks false false false = false := by decide
```

</details>

### [无锡市城市照明条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783)

索引公布日 2014-07-25，施行日 2014-10-01。

> 第十五条　新建、改建、扩建工程项目需要配套建设城市照明设施的，应当与主体工程同步设计、施工、验收，所需费用纳入建设成本。

[第 15 条 · 第十五条配套照明设施建设 · 查看 Lean 形式化](无锡市城市照明条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条配套照明设施建设。新建、改建、扩建项目需要配套建设城市照明设施时，设计、施工和验收须与主体工程同步，费用纳入建设成本。 -/
inductive LightingProjectKind where
  | newConstruction | renovation | expansion | other

def checksSupportingLighting (kind : LightingProjectKind)
    (requiresLighting syncDesign syncConstruction syncAcceptance costsIncluded : Bool) : Bool :=
  match kind with
  | .newConstruction | .renovation | .expansion =>
      !requiresLighting || (syncDesign && syncConstruction && syncAcceptance && costsIncluded)
  | .other => true

theorem requiredExpansionLighting_checks_cost (costsIncluded : Bool) :
    checksSupportingLighting .expansion true true true true costsIncluded = costsIncluded := by
  cases costsIncluded <;> decide

example : checksSupportingLighting .renovation true true true true true = true := by decide
example : checksSupportingLighting .newConstruction true true true false true = false := by decide
example : checksSupportingLighting .expansion false false false false false = true := by decide
```

</details>

> 第二十一条　城市照明设施符合下列条件的，可以移交相应城市照明管理机构管理：
> （一）符合城市照明专项规划以及有关标准；
> （二）设施完好并正常运行；
> （三）提供必要的维护、运行条件；
> （四）提供完整的竣工验收备案资料；
> （五）市、县级市、区人民政府规定的其他条件。
> 符合前款规定条件的，相应的城市照明管理机构应当予以接收。

[第 21 条 · 第二十一条设施移交与接收 · 查看 Lean 形式化](无锡市城市照明条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条设施移交与接收。将规划与标准、完好与正常运行、维护运行条件、完整备案资料和政府规定的其他条件作为移交条件。 -/
def transferLighting (conforms intactAndRunning maintenanceConditions completeRecords
    otherGovernmentConditions : Bool) : Bool :=
  conforms && intactAndRunning && maintenanceConditions && completeRecords &&
    otherGovernmentConditions

theorem transferLighting_requires_records :
    transferLighting true true true false true = false := by decide

example : transferLighting true true true true true = true := by decide
example : transferLighting true false true true true = false := by decide
```

</details>

### [无锡市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389)

索引公布日 2022-10-10，施行日 2022-10-10。

> 第十条　城市绿化规划应当安排与城市性质、规模和发展需要相适应的绿化用地面积。在城市新建区域，城市绿地应当不低于总用地面积的百分之三十；在旧城改造区域，城市绿地应当不低于总用地面积的百分之二十五。
> 高速公路、铁路、国道、省道、主要河道两侧的绿化要求，执行国家和省有关建设标准。

[第 10 条 · 新建和旧城改造区域绿地规划比例 · 查看 Lean 形式化](无锡市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建和旧城改造区域绿地规划比例。新建区域绿地至少占总用地的百分之三十，旧城改造区域至少占百分之二十五 -/
inductive PlanningArea where
  | newDevelopment
  | oldCityRenewal

def minimumGreenPercent : PlanningArea → Nat
  | .newDevelopment => 30
  | .oldCityRenewal => 25

def meetsGreenMinimum (area : PlanningArea) (green total : Nat) : Prop :=
  minimumGreenPercent area * total ≤ 100 * green

theorem greenSpaceMeetsRegionalMinimum (area : PlanningArea) (green total : Nat) :
    meetsGreenMinimum area green total ↔
      (match area with
       | .newDevelopment => 30 * total ≤ 100 * green
       | .oldCityRenewal => 25 * total ≤ 100 * green) := by
  cases area <;> rfl

example : meetsGreenMinimum .newDevelopment 30 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide
example : ¬ meetsGreenMinimum .newDevelopment 29 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide
example : meetsGreenMinimum .oldCityRenewal 25 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide
example : ¬ meetsGreenMinimum .oldCityRenewal 24 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide
```

</details>

> 第十五条　对公园绿地、防护绿地、广场绿地和城市道路绿地，建设单位应当将绿化工程设计方案报送市、县级市城市绿化行政主管部门。对十公顷以上公园绿地、一公顷以上广场绿地、主要景观道路的绿化工程设计方案，市、县级市城市绿化行政主管部门应当会同相关部门，组织专家论证，并广泛听取社会公众意见。

[第 15 条 · 绿化工程设计方案专家论证和公众意见 · 查看 Lean 形式化](无锡市城市绿化管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化工程设计方案专家论证和公众意见。十公顷以上公园绿地、一公顷以上广场绿地以及主要景观道路的绿化工程设计方案触发论证与征求意见义务 -/
inductive DesignProject where
  | park (squareMetres : Nat)
  | square (squareMetres : Nat)
  | road (majorLandscapeRoad : Bool)
  | protectiveGreenSpace

def requiresReviewAndConsultation : DesignProject → Bool
  | .park area => decide (100000 ≤ area)
  | .square area => decide (10000 ≤ area)
  | .road major => major
  | .protectiveGreenSpace => false

theorem reviewAndConsultationTriggers (project : DesignProject) :
    requiresReviewAndConsultation project = true ↔
      (match project with
       | .park area => 100000 ≤ area
       | .square area => 10000 ≤ area
       | .road major => major = true
       | .protectiveGreenSpace => False) := by
  cases project <;> simp [requiresReviewAndConsultation]

example : requiresReviewAndConsultation (.park 100000) = true := rfl
example : requiresReviewAndConsultation (.park 99999) = false := rfl
example : requiresReviewAndConsultation (.square 10000) = true := rfl
example : requiresReviewAndConsultation (.square 9999) = false := rfl
example : requiresReviewAndConsultation (.road true) = true := rfl
example : requiresReviewAndConsultation (.road false) = false := rfl
```

</details>

### [无锡市城市道路管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90)

索引公布日 2023-12-12，施行日 2023-12-12。

> 第十四条　政府投资的城市道路的养护、维修工作，应当依法通过招投标等形式确定养护、维修作业单位，市政行政主管部门应当与养护、维修作业单位签订养护、维修作业合同。

[第 14 条 · 政府投资城市道路养护维修 · 查看 Lean 形式化](无锡市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资城市道路养护维修。养护维修作业单位须经招投标等合法形式确定，市政行政主管部门须与之签订养护维修作业合同 -/
def governmentRoadMaintenanceRequirementsMet (lawfulSelection municipalContract : Bool) :
    Bool :=
  lawfulSelection && municipalContract

theorem governmentRoadMaintenanceRequiresSelectionAndContract
    (lawfulSelection municipalContract : Bool)
    (h : governmentRoadMaintenanceRequirementsMet lawfulSelection municipalContract = true) :
    lawfulSelection = true ∧ municipalContract = true := by
  cases lawfulSelection <;> cases municipalContract <;> simp_all [governmentRoadMaintenanceRequirementsMet]

example : governmentRoadMaintenanceRequirementsMet true true = true := by decide
example : governmentRoadMaintenanceRequirementsMet true false = false := by decide
```

</details>

> 第三十三条　严格限制在城市道路规划红线范围内设置门前台阶、坡道及其他开设路口的行为。确需在城市道路上修筑出入通道口的，应当提交自然资源规划部门审定通过的有关设计文件，到公安交通管理部门、市政行政主管部门办理有关手续，并按照批准的要求进行修筑。

[第 33 条 · 确需修筑城市道路出入通道口 · 查看 Lean 形式化](无锡市城市道路管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需修筑城市道路出入通道口。确需修筑时应提交经自然资源规划部门审定的设计文件，向公安交通管理、市政行政主管两部门办理手续，并按批准要求修筑 -/
def requiredRoadAccessRequirementsMet
    (approvedDesign trafficProcedure municipalProcedure followsApproval : Bool) : Bool :=
  approvedDesign && trafficProcedure && municipalProcedure && followsApproval

theorem requiredRoadAccessNeedsBothProcedures
    (trafficProcedure municipalProcedure : Bool) :
    requiredRoadAccessRequirementsMet true trafficProcedure municipalProcedure true =
      (trafficProcedure && municipalProcedure) := by
  cases trafficProcedure <;> cases municipalProcedure <;> rfl

example : requiredRoadAccessRequirementsMet true true true true = true := by decide
example : requiredRoadAccessRequirementsMet true false true true = false := by decide
example : requiredRoadAccessRequirementsMet true true false true = false := by decide
```

</details>

### [无锡市外送快餐卫生管理规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf)

国家库快照版本 4028abcc6127779301612884de373cdf。

> 第五条　外送快餐生产经营实行卫生责任告知与承诺制度。
> 食品药品监督管理部门应当在外送快餐生产经营者申请集体用餐配送食品经营许可时，以书面形式告知其在生产经营活动中必须遵守的相关法律法规；外送快餐生产经营者应当对其所供外送快餐的卫生安全向食品药品监督管理部门作出书面承诺。

[第 5 条 · 集体用餐配送食品经营许可申请阶段的书面告知 · 查看 Lean 形式化](无锡市外送快餐卫生管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体用餐配送食品经营许可申请阶段的书面告知。外送快餐生产经营者申请集体用餐配送食品经营许可时，食品药品监督管理部门应书面告知生产经营中必须遵守的相关法律法规。 -/
def noticeRequirementMet
    (deliveryOperator appliesForGroupMealLicence written coversApplicableRules : Bool) : Bool :=
  !(deliveryOperator && appliesForGroupMealLicence) || (written && coversApplicableRules)

theorem oralNoticeInsufficientForCoveredApplication :
    noticeRequirementMet true true false true = false := by decide

example : noticeRequirementMet true true true true = true := by decide
example : noticeRequirementMet true true true false = false := by decide
```

</details>

> 第十五条　外送快餐必须在其运输包装的显著位置标出品名、生产单位及地址、生产日期及时间、保质期限、保存条件和食用方法等，不得含有虚假内容。

[第 15 条 · 外送快餐运输包装标识 · 查看 Lean 形式化](无锡市外送快餐卫生管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外送快餐运输包装标识。运输包装须在显著位置标出条文列示的信息，且标识不得含有虚假内容。 -/
def meetsListedPackageLabelRequirements
    (prominent name producerAndAddress productionDateAndTime shelfLife
      storageConditions consumptionInstructions containsFalseContent : Bool) : Bool :=
  prominent && name && producerAndAddress && productionDateAndTime && shelfLife &&
    storageConditions && consumptionInstructions && !containsFalseContent

theorem falseContentDefeatsPackageLabelCompliance :
    meetsListedPackageLabelRequirements true true true true true true true true = false := by decide

example :
    meetsListedPackageLabelRequirements true true true true true true true false = true := by decide
example :
    meetsListedPackageLabelRequirements false true true true true true true false = false := by decide
```

</details>

### [无锡市大运河梁溪河滨水公共空间条例](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671)

索引公布日 2023-01-31，施行日 2023-03-01。

> 第八条　市人民政府、两河沿岸区人民政府、园区管理机构应当建立与滨水公共空间规划、建设、开放、保护和管理工作相适应的经费保障机制。

[第 8 条 · 经费保障 · 查看 Lean 形式化](无锡市大运河梁溪河滨水公共空间条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费保障。市人民政府、两河沿岸区人民政府、园区管理机构分别建立与五项工作相适应的经费保障机制 -/
def fundingCoverage (planning construction opening protection management : Bool) : Bool :=
  planning && construction && opening && protection && management

theorem openingFundingRequired (planning construction protection management : Bool) :
    fundingCoverage planning construction false protection management = false := by
  simp [fundingCoverage]

example : fundingCoverage true true true true true = true := by decide
example : fundingCoverage true true false true true = false := by decide
```

</details>

> 第三十六条　市人民政府、两河沿岸区人民政府应当对滨水公共空间专项规划的实施情况进行监督检查，向本级人民代表大会常务委员会报告滨水公共空间规划、建设、开放、保护和管理情况。

[第 36 条 · 专项规划监督和报告 · 查看 Lean 形式化](无锡市大运河梁溪河滨水公共空间条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划监督和报告。市和沿岸区政府应当检查专项规划实施情况，并向本级人大常委会报告五项工作情况 -/
def governmentOversight (inspected reportedToSameLevelCommittee
    planning construction opening protection management : Bool) : Bool :=
  inspected && reportedToSameLevelCommittee && planning && construction && opening &&
    protection && management

theorem sameLevelReportRequired (planning construction opening protection management : Bool) :
    governmentOversight true false planning construction opening protection management = false := by
  simp [governmentOversight]

example : governmentOversight true true true true true true true = true := by decide
example : governmentOversight false true true true true true true = false := by decide
```

</details>

### [无锡市奖励和保护见义勇为人员条例](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05)

索引公布日 2019-01-21，施行日 2019-03-01。

> 第二十二条　市、县级市、区人民政府可以对见义勇为人员给予下列单项或者多项奖励：
> （一）嘉奖；
> （二）记功；
> （三）授予见义勇为称号；
> （四）颁发奖金；
> （五）其他奖励。
> 对见义勇为人员奖励的具体标准，由市公安机关会同有关部门、市见义勇为基金会拟定，报市人民政府批准。

[第 22 条 · 无锡市见义勇为人员奖励具体标准的拟定和报批 · 查看 Lean 形式化](无锡市奖励和保护见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无锡市见义勇为人员奖励具体标准的拟定和报批。奖励具体标准由市公安机关会同有关部门和市见义勇为基金会拟定，并报市人民政府批准 -/
def rewardStandardsProcedure
    (settingStandards draftedByCityPolice relevantDepartmentsParticipated foundationParticipated
      submittedToCityGovernment : Prop) : Prop :=
  settingStandards →
    draftedByCityPolice ∧ relevantDepartmentsParticipated ∧ foundationParticipated ∧
      submittedToCityGovernment

theorem rewardStandards_require_joint_drafting_and_submission
    {settingStandards draftedByCityPolice relevantDepartmentsParticipated foundationParticipated
      submittedToCityGovernment : Prop}
    (h : rewardStandardsProcedure settingStandards draftedByCityPolice relevantDepartmentsParticipated
      foundationParticipated submittedToCityGovernment) (hSetting : settingStandards) :
    draftedByCityPolice ∧ relevantDepartmentsParticipated ∧ foundationParticipated ∧
      submittedToCityGovernment :=
  h hSetting

example : rewardStandardsProcedure True True True True True :=
  fun _ => ⟨trivial, trivial, trivial, trivial⟩

example : ¬ rewardStandardsProcedure True True True False True := by
  intro h
  exact (rewardStandards_require_joint_drafting_and_submission h trivial).2.2.1
```

</details>

> 第二十七条　奖励见义勇为人员应当公开进行，将见义勇为人员名单和事迹向社会公布，授予称号的应当按照规定向社会公示。涉及国家秘密、保护见义勇为人员及其家属人身安全等情况需要保密的除外。

[第 27 条 · 无锡市见义勇为奖励公开、公布、公示义务及保密例外 · 查看 Lean 形式化](无锡市奖励和保护见义勇为人员条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无锡市见义勇为奖励公开、公布、公示义务及保密例外。无需保密时，奖励应公开进行，名单和事迹应向社会公布。授予称号的还须按规定公示 -/
def rewardDisclosureProcedure
    (rewarding awardsTitle confidentialityRequired publicProcess namesPublished deedsPublished
      titlePublicizedAsRequired : Prop) : Prop :=
  rewarding → ¬ confidentialityRequired →
    publicProcess ∧ namesPublished ∧ deedsPublished ∧ (awardsTitle → titlePublicizedAsRequired)

theorem publicTitleAward_requires_all_disclosures
    {rewarding awardsTitle confidentialityRequired publicProcess namesPublished deedsPublished
      titlePublicizedAsRequired : Prop}
    (h : rewardDisclosureProcedure rewarding awardsTitle confidentialityRequired publicProcess
      namesPublished deedsPublished titlePublicizedAsRequired)
    (hReward : rewarding) (hTitle : awardsTitle) (hPublic : ¬ confidentialityRequired) :
    publicProcess ∧ namesPublished ∧ deedsPublished ∧ titlePublicizedAsRequired :=
  let disclosure := h hReward hPublic
  ⟨disclosure.1, disclosure.2.1, disclosure.2.2.1, disclosure.2.2.2 hTitle⟩

example : rewardDisclosureProcedure True True True False False False False :=
  fun _ hPublic => False.elim (hPublic trivial)

example : ¬ rewardDisclosureProcedure True True False True True True False := by
  intro h
  exact (publicTitleAward_requires_all_disclosures h trivial trivial id).2.2.2
```

</details>

### [无锡市安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693)

索引公布日 2023-06-08，施行日 2023-07-01。

> 第五十一条　各级人民政府、相关部门和机构实行领导干部安全生产责任制，主要负责人负全面领导责任，分管负责人负综合监管领导责任，其他负责人对分管范围内安全生产工作负直接领导责任。
> 领导干部安全生产责任追究应当按照权责一致、尽职免责、失职追责的原则，根据领导干部的岗位职责、责任清单、履职情况、履职条件等因素确定相应责任。

[第 51 条 · 第一款，领导责任的岗位分配 · 查看 Lean 形式化](无锡市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，领导责任的岗位分配。主要负责人负全面领导责任，分管负责人负综合监管领导责任，其他负责人负分管范围内的直接领导责任 -/
inductive SafetyLeadershipRole where
  | principal | supervising | other

inductive SafetyLeadershipDuty where
  | overall | integratedSupervision | direct
  deriving DecidableEq

def safetyLeadershipDuty (role : SafetyLeadershipRole) (withinPortfolio : Bool) :
    Option SafetyLeadershipDuty :=
  match role with
  | .principal => some .overall
  | .supervising => some .integratedSupervision
  | .other => if withinPortfolio then some .direct else none

theorem otherLeaderDirectDutyFollowsPortfolio (withinPortfolio : Bool) :
    safetyLeadershipDuty .other withinPortfolio = some .direct ↔ withinPortfolio = true := by
  cases withinPortfolio <;> decide

example : safetyLeadershipDuty .supervising false = some .integratedSupervision := by decide
example : safetyLeadershipDuty .other false ≠ some .direct := by decide
```

</details>

> 第五十三条　县级市、区、镇人民政府、街道办事处、开发区（园区）管理机构主要负责人，应当每季度向上一级人民政府或者设立派出机关（机构）的人民政府提交安全生产履职报告。

[第 53 条 · 安全生产履职报告的频率和受报机关 · 查看 Lean 形式化](无锡市安全生产条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全生产履职报告的频率和受报机关。条文所列机关、机构的主要负责人，应每季度向上一级人民政府或者设立派出机关（机构）的人民政府提交报告 -/
inductive SafetyReportRecipient where
  | higherGovernment | establishingGovernment | other

def quarterlySafetyReportSatisfied (eachQuarter : Bool) (recipient : SafetyReportRecipient) : Bool :=
  match recipient with
  | .higherGovernment | .establishingGovernment => eachQuarter
  | .other => false

theorem otherRecipientFailsQuarterlyReport (eachQuarter : Bool) :
    quarterlySafetyReportSatisfied eachQuarter .other = false := by
  rfl

example : quarterlySafetyReportSatisfied true .establishingGovernment = true := by decide
example : quarterlySafetyReportSatisfied false .higherGovernment = false := by decide
```

</details>

### [无锡市宜兴紫砂保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3)

索引公布日 2026-08-14，施行日 2026-10-01。

> 第九条　市、宜兴市自然资源规划部门应当会同有关部门，组织开展宜兴紫砂矿产资源调查，建立资源档案。
> 宜兴市自然资源规划部门应当根据宜兴紫砂矿产资源调查情况，组织编制宜兴紫砂矿产资源保护开采规划，划定宜兴紫砂矿产资源保护区，按照规定报经批准后实施。

[第 9 条 · 宜兴紫砂矿产资源保护开采规划 · 查看 Lean 形式化](无锡市宜兴紫砂保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宜兴紫砂矿产资源保护开采规划。根据资源调查组织编制规划并划定保护区，按规定报经批准后实施 -/
def planImplementationRequirements (basedOnSurvey protectionZoneDelimited approvalObtained : Bool) : Bool :=
  basedOnSurvey && protectionZoneDelimited && approvalObtained

theorem planCannotProceedWithoutApproval (survey zone : Bool) :
    planImplementationRequirements survey zone false = false := by
  simp [planImplementationRequirements]

example : planImplementationRequirements true true true = true := by decide
example : planImplementationRequirements true false true = false := by decide
```

</details>

> 第二十五条　宜兴紫砂陶制品的产品本体、收藏证书、销售页面载明的制作者应当与实际制作者相符。禁止在未向消费者明确披露的情况下，将委托他人制作的宜兴紫砂陶制品以本人名义作为制作者进行销售。
> 电子商务经营者应当真实、全面提供宜兴紫砂陶制品的原料来源、制作工艺、销售情况、用户评价、曾获荣誉、资格资质等信息，不得作虚假或者引人误解的宣传，欺骗、误导消费者。

[第 25 条 · 委托制作紫砂陶制品的销售 · 查看 Lean 形式化](无锡市宜兴紫砂保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托制作紫砂陶制品的销售。禁止将委托他人制作的制品以本人名义作为制作者进行销售而未向消费者明确披露 -/
def undisclosedCommissionedSale (commissioned listedSellerAsMaker clearlyDisclosed : Bool) : Bool :=
  commissioned && listedSellerAsMaker && !clearlyDisclosed

theorem clearDisclosureAvoidsConcealmentProhibition (commissioned sellerAsMaker : Bool) :
    undisclosedCommissionedSale commissioned sellerAsMaker true = false := by
  simp [undisclosedCommissionedSale]

example : undisclosedCommissionedSale true true false = true := by decide
example : undisclosedCommissionedSale true false false = false := by decide
example : undisclosedCommissionedSale true true true = false := by decide
```

</details>

### [无锡市实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502)

索引公布日 2004-06-23。

> 第四条　本市集会、游行、示威的主管机关是市和区、县（市）公安机关。
> 在区、县（市）范围内举行集会、游行、示威，由举行地的城市公安分局和县（市）公安局主管；游行、示威路线和集会地点跨两个以上区、县（市）的，由市公安局主管。

[第 4 条 · 第四条第二款 · 查看 Lean 形式化](无锡市实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条第二款。按举行范围在市级与属地主管机关间分配行政管辖。 -/
inductive AssemblyAuthority where
  | city
  | local
  deriving DecidableEq

def assemblyAuthority (districts : Nat) : Option AssemblyAuthority :=
  match districts with
  | 0 => none
  | 1 => some .local
  | _ + 2 => some .city

theorem crossDistrictJurisdiction (additionalDistricts : Nat) :
    assemblyAuthority (additionalDistricts + 2) = some .city := by
  rfl

example : assemblyAuthority 1 = some .local := by decide
example : assemblyAuthority 1 ≠ some .city := by decide
```

</details>

> 第五条　举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。依照《中华人民共和国集会游行示威法》有关规定不需申请的除外。

[第 5 条 · 第五条 · 查看 Lean 形式化](无锡市实施《中华人民共和国集会游行示威法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条。核对一般适用情形下的申请和获许可要求，并保留上位法规定的免申请例外。 -/
def assemblyProcedureSatisfied (exempt appliedToCompetentAuthority permissionGranted : Bool) : Bool :=
  exempt || (appliedToCompetentAuthority && permissionGranted)

theorem ordinaryApplicationNeedsPermission (applied permitted : Bool) :
    assemblyProcedureSatisfied false applied permitted = true ↔
      applied = true ∧ permitted = true := by
  simp [assemblyProcedureSatisfied]

example : assemblyProcedureSatisfied true false false = true := by decide
example : assemblyProcedureSatisfied false true false = false := by decide
```

</details>

### [无锡市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7)

索引公布日 2024-04-03，施行日 2024-05-01。

> 第十二条　镇人民政府、街道办事处应当至少配置一个建筑面积不少于一千平方米的综合性养老服务中心，在城市社区和农村社区至少配置一个建筑面积分别不少于三百平方米、一百五十平方米的社区养老服务站。

[第 12 条 · 综合性中心与社区站的建筑面积及最低数量 · 查看 Lean 形式化](无锡市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合性中心与社区站的建筑面积及最低数量。综合性中心至少一个且建筑面积不少于一千平方米，城市站和农村站分别至少一个达到各自面积标准 -/
def facilityCoverage (centers urbanStations ruralStations : List Nat) : Bool :=
  centers.any (fun area => decide (1000 ≤ area)) &&
  urbanStations.any (fun area => decide (300 ≤ area)) &&
  ruralStations.any (fun area => decide (150 ≤ area))

theorem minimumFacilityAreasSuffice (center urban rural : Nat)
    (hc : 1000 ≤ center) (hu : 300 ≤ urban) (hr : 150 ≤ rural) :
    facilityCoverage [center] [urban] [rural] = true := by
  simp [facilityCoverage, hc, hu, hr]

example : facilityCoverage [1000] [300] [150] = true := by decide
example : facilityCoverage [1000] [299] [150, 150] = false := by decide
example : facilityCoverage [] [300] [150] = false := by decide
```

</details>

> 第十四条　新建住宅区配套建设社区居家养老服务设施的，应当依法纳入供应地块的规划条件，并在国有建设用地使用权出让合同或者划拨决定书中明确配套建设、移交的条件和要求。

[第 14 条 · 新建住宅区配套设施的规划和用地文书 · 查看 Lean 形式化](无锡市居家养老服务条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅区配套设施的规划和用地文书。须纳入地块规划条件并由出让合同或划拨决定书明确配建、移交条件与要求 -/
def facilitiesDocumented
    (includedInPlanning contractSpecifies allocationSpecifies : Bool) : Bool :=
  includedInPlanning && (contractSpecifies || allocationSpecifies)

theorem landInstrumentsCannotReplacePlanning (contract allocation : Bool) :
    facilitiesDocumented false contract allocation = false := rfl

example : facilitiesDocumented true true false = true := by decide
example : facilitiesDocumented true false true = true := by decide
example : facilitiesDocumented true false false = false := by decide
```

</details>

### [无锡市轨道交通条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191547.shtml)

2020年8月27日市人大常委会通过修正决定，9月25日省人大常委会批准。

> 第三十七条　轨道交通发生故障或者发现存在影响轨道交通运营安全的隐患时，轨道交通经营单位应当采取相应措施，排除障碍、恢复安全运营。
> 无法及时恢复安全运营的，轨道交通经营单位应当组织乘客疏散和换乘，并向社会公布，同时报告市交通运输部门。乘客有权持有效乘车票证要求轨道交通经营单位按照原票价退还票款。

[第 37 条 · 第一、二款中的退票条件 · 查看 Lean 形式化](无锡市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条。按第二款接续第一款两类起因的读法建模。
hazard 限于已发现的影响运营安全的隐患。cannotResume 表示无法及时恢复安全运营，
不擅自给“及时”设置分钟数。只讨论持有效票证要求按原票价退款的权利。 -/
def refundRequest (fault hazard cannotResume validTicket : Prop) : Prop :=
  (fault ∨ hazard) ∧ cannotResume ∧ validTicket

theorem hazardWithoutFault (fault hazard cannotResume validTicket : Prop) (h : ¬ fault) :
    refundRequest fault hazard cannotResume validTicket ↔ hazard ∧ cannotResume ∧ validTicket := by
  simp [refundRequest, h]

example : refundRequest False True True True := by simp [refundRequest]
```

</details>

> 第三十八条　轨道交通经营单位应当建立乘客投诉受理制度，及时受理乘客投诉。对受理的乘客投诉，轨道交通经营单位应当在七个工作日内处理完毕，并将处理结果告知乘客。
> 轨道交通运营主管部门应当建立乘客投诉受理处理制度，及时受理乘客投诉。对乘客投诉自受理之日起十五个工作日内，应当将处理结果告知乘客。

[第 38 条 · 第一、二款中的工作日期限 · 查看 Lean 形式化](无锡市轨道交通条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十八条。分别以各自受理为起点，工作日天数由外部日历和计日规则提供。
只比较经营单位处理投诉和主管部门告知处理结果的时限，不合并为一个期限。 -/
def operatorWindow (workDays : Nat) : Prop := workDays ≤ 7
def regulatorWindow (workDays : Nat) : Prop := workDays ≤ 15

theorem replyWindows (days : Nat) :
    (¬ operatorWindow days ∧ regulatorWindow days) ↔ 8 ≤ days ∧ days ≤ 15 := by
  unfold operatorWindow regulatorWindow
  omega

example : ¬ operatorWindow 8 ∧ regulatorWindow 8 := by simp [operatorWindow, regulatorWindow]
```

</details>

### [无锡市水资源节约利用条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a)

索引公布日 2026-10-20。

> 第三十八条　本条例自2026年12月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [无锡市不动产登记条例](原文/无锡市不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134) | 71 | [第 3 条 · 并列四项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L234) · [第 6 条 · 分句条件义务](条文补录601.lean#L14) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 9 条 · 列举情形之一](条文补录301.lean#L14) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [第 14 条 · 数量下限](条文补录101.lean#L13) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L238) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L26) · [22](无锡市不动产登记条例.lean#L11) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L27) · [28](无锡市不动产登记条例.lean#L34) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 34 条 · 条件许可行为](条文补录901.lean#L12) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 37 条 · 条件许可行为](条文补录901.lean#L38) · [第 38 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 39 条 · 条件许可行为](条文补录901.lean#L51) · [第 41 条 · 条件义务](条文补录401.lean#L54) · [第 42 条 · 条件义务](条文补录401.lean#L67) · [第 43 条 · 列举情形之一](条文补录301.lean#L34) · [第 44 条 · 列举情形之一](条文补录301.lean#L55) · [第 45 条 · 条件许可行为](条文补录901.lean#L64) · [第 46 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 47 条 · 任一情形](条文补录001.lean#L14) · [第 49 条 · 分句条件义务](条文补录601.lean#L40) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 53 条 · 日数余量](条文补录001.lean#L32) · [第 55 条 · 阶段义务](条文补录501.lean#L15) · [第 56 条 · 义务](行为规范001.lean#L242) · [第 60 条 · 义务](行为规范001.lean#L246) · [第 62 条 · 条件义务](条文补录401.lean#L80) · [第 63 条 · 条件义务](条文补录401.lean#L93) · [第 65 条 · 任一情形](条文补录001.lean#L47) · [第 66 条 · 工作日数余量](条文补录001.lean#L65) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [无锡市义务教育均衡发展条例](原文/无锡市义务教育均衡发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L77) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 条件义务](条文补录401.lean#L106) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 10 条 · 两项禁止](条文补录601.lean#L66) · [11](无锡市义务教育均衡发展条例.lean#L11) · [12](无锡市义务教育均衡发展条例.lean#L35) · [第 13 条 · 制定文件](条文补录1601.lean#L25) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 规定要求核对](条文补录1401.lean#L13) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 并列三项任务](条文补录1101.lean#L26) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 23 条 · 并列四项任务](条文补录1101.lean#L39) · [第 24 条 · 并列五项任务](条文补录1101.lean#L52) · [第 25 条 · 义务与禁止](条文补录601.lean#L79) · [第 26 条 · 加强工作](条文补录1701.lean#L25) · [第 27 条 · 并列三项任务](条文补录1101.lean#L65) · [第 29 条 · 加强工作](条文补录1701.lean#L38) · [第 30 条 · 推动职责核对](条文补录2801.lean#L13) · [第 31 条 · 并列义务](条文补录401.lean#L119) · [第 32 条 · 并列义务](条文补录401.lean#L132) · [第 33 条 · 制定文件](条文补录1601.lean#L38) · [第 34 条 · 并列义务](条文补录401.lean#L145) · [第 35 条 · 会同办理](条文补录1201.lean#L13) · [第 38 条 · 任一情形](条文补录001.lean#L78) · [第 40 条 · 条件义务](条文补录401.lean#L158) · [第 41 条 · 施行日](条文补录001.lean#L95) |
| [无锡市产品质量监督管理条例](原文/无锡市产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f) | 41 | [第 2 条 · 法律法规转致](条文补录1001.lean#L26) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 数量上限](条文补录101.lean#L33) · [10](无锡市产品质量监督管理条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L253) · [第 13 条 · 及时办理](条文补录1201.lean#L26) · [第 14 条 · 日数余量](条文补录001.lean#L108) · [第 15 条 · 义务](行为规范001.lean#L257) · [第 16 条 · 日数余量](条文补录001.lean#L122) · [第 18 条 · 义务](行为规范001.lean#L261) · [第 19 条 · 条件权利行使](条文补录901.lean#L77) · [第 20 条 · 规定要求核对](条文补录1401.lean#L26) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [22](无锡市产品质量监督管理条例.lean#L26) · [第 23 条 · 附件内容核对](条文补录3001.lean#L12) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 31 条 · 罚款区间](数值规则.lean#L25) · [第 37 条 · 罚款区间](条文补录001.lean#L136) · [第 38 条 · 办理管理主体](条文补录2201.lean#L12) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 40 条 · 条件许可行为](条文补录901.lean#L90) |
| [无锡市企业工资集体协商条例](原文/无锡市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb) | 51 | [第 5 条 · 义务](行为规范001.lean#L268) · [第 6 条 · 义务](行为规范001.lean#L272) · [第 7 条 · 清单义务适用](条文补录2001.lean#L13) · [8](无锡市企业工资集体协商条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [15](无锡市企业工资集体协商条例.lean#L28) · [第 16 条 · 分项义务](条文补录301.lean#L94) · [第 17 条 · 规定要求核对](条文补录1401.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L276) · [第 19 条 · 义务与禁止](条文补录601.lean#L105) · [第 20 条 · 日数余量](条文补录001.lean#L149) · [第 21 条 · 义务](行为规范001.lean#L280) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 工作日数余量](条文补录001.lean#L163) · [第 25 条 · 日数余量](条文补录001.lean#L179) · [第 26 条 · 期限余量](数值规则.lean#L38) · [第 27 条 · 禁止行为](条文补录001.lean#L192) · [第 28 条 · 周期办理](条文补录1201.lean#L39) · [第 29 条 · 数量上限](条文补录101.lean#L46) · [第 30 条 · 任一情形](条文补录001.lean#L210) · [第 32 条 · 组织实施主体](条文补录2201.lean#L25) · [第 33 条 · 日数余量](条文补录001.lean#L226) · [第 35 条 · 义务](行为规范001.lean#L284) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L288) · [第 41 条 · 日数余量](条文补录001.lean#L241) · [第 42 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 43 条 · 责令事项核对](条文补录2601.lean#L12) · [第 44 条 · 罚款区间](条文补录001.lean#L255) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 48 条 · 分句条件义务](条文补录601.lean#L118) · [第 51 条 · 施行日](条文补录001.lean#L270) |
| [无锡市优化营商环境条例](原文/无锡市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60) | 87 | [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 4 条 · 并列四项任务](条文补录1101.lean#L78) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L295) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L299) · [第 14 条 · 义务与禁止](条文补录601.lean#L131) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 17 条 · 工作日数余量](条文补录001.lean#L283) · [第 18 条 · 并列三项任务](条文补录1101.lean#L91) · [第 19 条 · 义务与禁止](条文补录601.lean#L144) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 并列四项任务](条文补录1101.lean#L104) · [第 24 条 · 并列四项任务](条文补录1101.lean#L117) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 会同办理](条文补录1201.lean#L52) · [第 27 条 · 并列五项任务](条文补录1101.lean#L130) · [第 29 条 · 公示公开要求](条文补录2401.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L303) · [第 31 条 · 义务与禁止](条文补录601.lean#L157) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 34 条 · 并列五项任务](条文补录1101.lean#L143) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L307) · [37](无锡市优化营商环境条例.lean#L11) · [第 39 条 · 统筹推进职责核对](条文补录2801.lean#L26) · [40](无锡市优化营商环境条例.lean#L28) · [第 41 条 · 鼓励事项](条文补录1501.lean#L12) · [第 42 条 · 期限余量](数值规则.lean#L51) · [第 43 条 · 可选办理方式](条文补录3101.lean#L110) · [第 46 条 · 义务](行为规范001.lean#L311) · [第 47 条 · 义务](行为规范001.lean#L315) · [第 48 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 51 条 · 并列义务](条文补录401.lean#L171) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 55 条 · 并列义务](条文补录401.lean#L184) · [第 56 条 · 及时办理](条文补录1201.lean#L65) · [第 57 条 · 条件禁止](条文补录401.lean#L197) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 59 条 · 分句条件义务](条文补录601.lean#L170) · [第 60 条 · 加强工作](条文补录1701.lean#L64) · [第 61 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 62 条 · 推进职责核对](条文补录2801.lean#L39) · [第 65 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 66 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 67 条 · 并列五项任务](条文补录1101.lean#L156) · [第 68 条 · 并列四项任务](条文补录1101.lean#L169) · [第 70 条 · 加强工作](条文补录1701.lean#L77) · [第 73 条 · 数量下限](条文补录101.lean#L58) · [第 74 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 75 条 · 并列三项任务](条文补录1101.lean#L182) · [第 76 条 · 并列两项任务](条文补录1101.lean#L195) · [第 77 条 · 并列三项任务](条文补录1101.lean#L208) · [第 79 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 81 条 · 办理程度核对](条文补录2501.lean#L65) · [第 82 条 · 义务](行为规范001.lean#L319) · [第 84 条 · 法律法规转致](条文补录1001.lean#L65) |
| [无锡市低空经济发展促进条例](原文/无锡市低空经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L326) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 加强工作](条文补录1701.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L330) · [第 9 条 · 义务](行为规范001.lean#L334) · [第 10 条 · 义务](行为规范001.lean#L338) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L342) · [第 15 条 · 义务](行为规范001.lean#L346) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L350) · [第 18 条 · 义务](行为规范001.lean#L354) · [第 19 条 · 义务](行为规范001.lean#L358) · [20](无锡市低空经济发展促进条例.lean#L11) · [21](无锡市低空经济发展促进条例.lean#L26) · [第 22 条 · 并列两项任务](条文补录1101.lean#L221) · [第 23 条 · 支持事项](条文补录1501.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L362) · [第 25 条 · 义务](行为规范001.lean#L366) · [第 26 条 · 并列三项任务](条文补录1101.lean#L234) · [第 27 条 · 并列两项任务](条文补录1101.lean#L247) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 义务](行为规范001.lean#L370) · [第 31 条 · 并列四项任务](条文补录1101.lean#L260) · [第 32 条 · 并列两项任务](条文补录1101.lean#L273) · [第 33 条 · 并列两项任务](条文补录1101.lean#L286) · [第 34 条 · 支持职责核对](条文补录2801.lean#L65) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 38 条 · 并列四项任务](条文补录1101.lean#L299) · [第 39 条 · 鼓励事项](条文补录1501.lean#L54) · [第 40 条 · 加强工作](条文补录1701.lean#L103) · [第 42 条 · 鼓励事项](条文补录1501.lean#L68) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 44 条 · 会同办理](条文补录1201.lean#L78) · [第 45 条 · 义务](行为规范001.lean#L374) · [第 47 条 · 鼓励事项](条文补录1501.lean#L96) · [第 48 条 · 条件许可行为](条文补录901.lean#L103) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 50 条 · 义务](行为规范001.lean#L378) · [第 52 条 · 立即办理](条文补录1201.lean#L91) · [第 53 条 · 法律法规转致](条文补录1001.lean#L78) · [第 54 条 · 施行日](条文补录001.lean#L297) |
| [无锡市体育经营活动管理条例](原文/无锡市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2) | 25 | [第 2 条 · 地域和事项](条文补录301.lean#L147) · [第 3 条 · 职责分工事项](条文补录801.lean#L101) · [第 4 条 · 全部条件](条文补录001.lean#L310) · [第 5 条 · 分项义务](条文补录301.lean#L164) · [第 6 条 · 并列行为核对](条文补录2301.lean#L54) · [8](无锡市体育经营活动管理条例.lean#L11) · [第 9 条 · 规定要求核对](条文补录1401.lean#L65) · [10](无锡市体育经营活动管理条例.lean#L30) · [第 11 条 · 期限余量](数值规则.lean#L65) · [第 13 条 · 分项义务](条文补录301.lean#L186) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L312) · [第 17 条 · 职责分工事项](条文补录801.lean#L116) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 21 条 · 协助职责核对](条文补录2801.lean#L78) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 25 条 · 施行日](条文补录001.lean#L328) |
| [无锡市供水条例](原文/无锡市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07) | 65 | [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 7 条 · 组织开展活动](条文补录1701.lean#L116) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 规划方案核对](条文补录1401.lean#L91) · [第 12 条 · 分句条件义务](条文补录601.lean#L196) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 15 条 · 条件义务](条文补录401.lean#L210) · [16](无锡市供水条例.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L223) · [第 18 条 · 义务](行为规范001.lean#L385) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 20 条 · 并列三项任务](条文补录1101.lean#L325) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L389) · [第 24 条 · 义务](行为规范001.lean#L393) · [第 25 条 · 规定要求核对](条文补录1401.lean#L104) · [第 28 条 · 工作日数余量](条文补录001.lean#L341) · [第 29 条 · 及时办理](条文补录1201.lean#L104) · [第 32 条 · 条件义务](条文补录401.lean#L236) · [第 33 条 · 义务](行为规范001.lean#L397) · [第 34 条 · 条件义务](条文补录401.lean#L249) · [第 35 条 · 并列公开核对](条文补录2301.lean#L68) · [第 36 条 · 主体许可行为](条文补录901.lean#L116) · [第 37 条 · 条件许可行为](条文补录901.lean#L129) · [第 39 条 · 义务](行为规范001.lean#L401) · [第 40 条 · 条件义务](条文补录401.lean#L262) · [第 41 条 · 提前量](条文补录101.lean#L70) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 45 条 · 条件义务](条文补录401.lean#L275) · [第 47 条 · 并列行为核对](条文补录2301.lean#L82) · [48](无锡市供水条例.lean#L29) · [第 49 条 · 义务](行为规范001.lean#L405) · [第 50 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 51 条 · 分句条件义务](条文补录601.lean#L222) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 54 条 · 义务](行为规范001.lean#L409) · [第 55 条 · 法律法规转致](条文补录1001.lean#L91) · [第 56 条 · 罚款区间](条文补录001.lean#L355) · [第 57 条 · 罚款区间](数值规则.lean#L79) · [第 58 条 · 罚款区间](条文补录001.lean#L371) · [第 59 条 · 罚款区间](条文补录001.lean#L384) · [第 60 条 · 罚款区间](条文补录001.lean#L397) · [第 61 条 · 罚款区间](条文补录001.lean#L410) · [第 62 条 · 罚款区间](条文补录001.lean#L423) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [无锡市促进中小企业转型发展条例](原文/无锡市促进中小企业转型发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L221) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 7 条 · 并列三项任务](条文补录1101.lean#L338) · [第 8 条 · 并列两项任务](条文补录1101.lean#L351) · [第 9 条 · 并列两项任务](条文补录1101.lean#L364) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 11 条 · 明示途径核对](条文补录2701.lean#L90) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 会同办理](条文补录1201.lean#L117) · [第 15 条 · 支持事项](条文补录1501.lean#L124) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 17 条 · 并列三项任务](条文补录1101.lean#L377) · [第 18 条 · 鼓励事项](条文补录1501.lean#L138) · [第 19 条 · 支持事项](条文补录1501.lean#L152) · [20](无锡市促进中小企业转型发展条例.lean#L11) · [第 21 条 · 鼓励事项](条文补录1501.lean#L166) · [第 22 条 · 鼓励事项](条文补录1501.lean#L180) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 25 条 · 支持事项](条文补录1501.lean#L208) · [第 26 条 · 鼓励事项](条文补录1501.lean#L222) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 30 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 34 条 · 鼓励事项](条文补录1501.lean#L236) · [第 35 条 · 支持事项](条文补录1501.lean#L250) · [36](无锡市促进中小企业转型发展条例.lean#L39) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 38 条 · 义务](行为规范001.lean#L416) · [第 42 条 · 义务](行为规范001.lean#L420) · [第 43 条 · 义务](行为规范001.lean#L424) · [第 44 条 · 义务](行为规范001.lean#L428) · [第 45 条 · 义务](行为规范001.lean#L432) · [第 46 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 47 条 · 并列行为核对](条文补录2301.lean#L96) · [第 48 条 · 期限余量](数值规则.lean#L92) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L117) |
| [无锡市促进行业协会发展条例](原文/无锡市促进行业协会发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab) | 24 | [第 4 条 · 义务](行为规范001.lean#L439) · [第 6 条 · 义务](行为规范001.lean#L443) · [7](无锡市促进行业协会发展条例.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 主体许可行为](条文补录901.lean#L142) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L447) · [第 16 条 · 义务](行为规范001.lean#L451) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 18 条 · 义务](行为规范001.lean#L455) · [第 19 条 · 禁止行为](条文补录001.lean#L436) · [20](无锡市促进行业协会发展条例.lean#L30) · [第 21 条 · 条件许可行为](条文补录901.lean#L155) |
| [无锡市公共交通条例](原文/无锡市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf) | 64 | [第 2 条 · 地域和事项](条文补录301.lean#L238) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L103) · [8](无锡市公共交通条例.lean#L11) · [第 9 条 · 并列原则核对](条文补录1401.lean#L130) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 分句条件义务](条文补录601.lean#L235) · [12](无锡市公共交通条例.lean#L36) · [第 14 条 · 通知告知要求](条文补录2401.lean#L24) · [第 15 条 · 禁止](行为规范001.lean#L462) · [第 17 条 · 义务](行为规范001.lean#L466) · [第 19 条 · 分项义务](条文补录301.lean#L255) · [第 20 条 · 规划方案核对](条文补录1401.lean#L143) · [第 21 条 · 分句条件义务](条文补录601.lean#L248) · [第 22 条 · 分句条件义务](条文补录601.lean#L261) · [第 23 条 · 义务](行为规范001.lean#L470) · [第 24 条 · 提前量](条文补录101.lean#L82) · [第 25 条 · 提前量](条文补录101.lean#L95) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 29 条 · 普遍禁止](条文补录701.lean#L27) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 32 条 · 周期办理](条文补录1201.lean#L143) · [第 33 条 · 禁止行为](条文补录001.lean#L454) · [第 34 条 · 义务](行为规范001.lean#L474) · [第 35 条 · 并列三项任务](条文补录1101.lean#L390) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 38 条 · 立即办理](条文补录1201.lean#L156) · [第 40 条 · 加强工作](条文补录1701.lean#L142) · [第 41 条 · 鼓励事项](条文补录1501.lean#L264) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 45 条 · 会同办理](条文补录1201.lean#L169) · [第 46 条 · 义务](行为规范001.lean#L478) · [第 49 条 · 义务](行为规范001.lean#L482) · [第 50 条 · 并列四项任务](条文补录1101.lean#L403) · [第 51 条 · 推进职责核对](条文补录2801.lean#L117) · [第 52 条 · 义务](行为规范001.lean#L486) · [第 53 条 · 日数余量](条文补录001.lean#L471) · [第 54 条 · 任一情形](条文补录001.lean#L485) · [第 55 条 · 罚款区间](数值规则.lean#L106) · [第 56 条 · 罚款区间](条文补录001.lean#L502) · [第 57 条 · 罚款区间](条文补录001.lean#L515) · [第 59 条 · 罚款区间](条文补录001.lean#L528) · [第 60 条 · 罚款区间](条文补录001.lean#L541) · [第 61 条 · 任一情形](条文补录001.lean#L554) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L130) |
| [无锡市公路条例](原文/无锡市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5) | 67 | [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [6](无锡市公路条例.lean#L11) · [第 7 条 · 办理管理主体](条文补录2201.lean#L38) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L493) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 12 条 · 并列两项任务](条文补录1101.lean#L416) · [第 13 条 · 办理管理主体](条文补录2201.lean#L51) · [第 14 条 · 办理程度核对](条文补录2501.lean#L117) · [第 15 条 · 直接负责事项](条文补录801.lean#L146) · [第 16 条 · 数量下限](条文补录101.lean#L107) · [17](无锡市公路条例.lean#L43) · [第 18 条 · 办理程度核对](条文补录2501.lean#L130) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 20 条 · 并列义务](条文补录401.lean#L288) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 并列义务](条文补录401.lean#L301) · [第 24 条 · 组织实施主体](条文补录2201.lean#L64) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 33 条 · 并列四项任务](条文补录1101.lean#L429) · [第 34 条 · 鼓励事项](条文补录1501.lean#L278) · [第 36 条 · 数量下限](条文补录101.lean#L121) · [第 37 条 · 数量下限](条文补录101.lean#L135) · [第 39 条 · 并列三项任务](条文补录1101.lean#L442) · [第 41 条 · 标准规范核对](条文补录1401.lean#L156) · [第 42 条 · 立即办理](条文补录1201.lean#L208) · [第 43 条 · 阶段义务](条文补录501.lean#L67) · [第 45 条 · 阶段禁止](条文补录501.lean#L80) · [第 47 条 · 及时办理](条文补录1201.lean#L221) · [第 48 条 · 义务](行为规范001.lean#L497) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 50 条 · 并列三项任务](条文补录1101.lean#L455) · [第 54 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 55 条 · 分句条件义务](条文补录601.lean#L300) · [第 57 条 · 提前量](条文补录101.lean#L148) · [第 58 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 59 条 · 加强工作](条文补录1701.lean#L168) · [第 60 条 · 义务](行为规范001.lean#L501) · [第 61 条 · 法律法规转致](条文补录1001.lean#L143) · [第 62 条 · 罚款区间](数值规则.lean#L119) · [第 63 条 · 罚款区间](条文补录001.lean#L570) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L156) |
| [无锡市养犬管理条例](原文/无锡市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003) | 45 | [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 并列两项任务](条文补录1101.lean#L468) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L130) · [9](无锡市养犬管理条例.lean#L11) · [第 10 条 · 全部条件](条文补录001.lean#L584) · [第 11 条 · 全部条件](条文补录001.lean#L600) · [第 13 条 · 条件义务](条文补录401.lean#L314) · [第 15 条 · 期限余量](数值规则.lean#L132) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L143) · [18](无锡市养犬管理条例.lean#L39) · [第 20 条 · 全部条件](条文补录001.lean#L616) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 28 条 · 日数余量](条文补录001.lean#L632) · [第 32 条 · 直接负责事项](条文补录801.lean#L176) · [第 36 条 · 义务](行为规范001.lean#L508) · [第 37 条 · 罚款区间](条文补录001.lean#L648) · [第 39 条 · 罚款区间](条文补录001.lean#L669) · [第 40 条 · 罚款区间](条文补录001.lean#L686) · [第 42 条 · 任一情形](条文补录001.lean#L699) |
| [无锡市出租汽车管理条例](原文/无锡市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2) | 46 | [第 5 条 · 并列原则核对](条文补录1401.lean#L169) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 义务](行为规范001.lean#L515) · [第 8 条 · 条件义务](条文补录401.lean#L327) · [第 9 条 · 制定编制主体](条文补录2201.lean#L77) · [第 11 条 · 全部条件](条文补录001.lean#L714) · [第 14 条 · 日数余量](条文补录001.lean#L733) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L156) · [16](无锡市出租汽车管理条例.lean#L11) · [第 18 条 · 分项义务](条文补录301.lean#L293) · [第 19 条 · 分项义务](条文补录301.lean#L314) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 任一情形](条文补录001.lean#L748) · [第 22 条 · 任一情形](条文补录001.lean#L766) · [第 23 条 · 任一情形](条文补录001.lean#L783) · [24](无锡市出租汽车管理条例.lean#L29) · [第 25 条 · 义务](行为规范001.lean#L519) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L152) · [第 29 条 · 阶段义务](条文补录501.lean#L93) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 32 条 · 日数余量](条文补录001.lean#L799) · [第 33 条 · 分句条件义务](条文补录601.lean#L339) · [第 34 条 · 立即办理](条文补录1201.lean#L234) · [第 36 条 · 条件义务](条文补录401.lean#L340) · [第 38 条 · 罚款区间](条文补录001.lean#L812) · [第 39 条 · 罚款区间](条文补录001.lean#L826) · [第 40 条 · 罚款区间](数值规则.lean#L151) · [第 41 条 · 罚款区间](条文补录001.lean#L839) · [第 42 条 · 罚款区间](条文补录001.lean#L854) · [第 43 条 · 罚款区间](条文补录001.lean#L871) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L169) |
| [无锡市制定地方性法规条例](原文/无锡市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a) | 63 | [第 7 条 · 分句条件义务](条文补录601.lean#L352) · [第 10 条 · 办理程度核对](条文补录2501.lean#L156) · [第 11 条 · 分句条件义务](条文补录601.lean#L365) · [第 12 条 · 日数余量](条文补录001.lean#L884) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 15 条 · 并列行为核对](条文补录2301.lean#L110) · [第 17 条 · 条件义务](条文补录401.lean#L353) · [第 18 条 · 数量下限](条文补录101.lean#L160) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 决定审批主体](条文补录2201.lean#L90) · [第 22 条 · 报告报送要求](条文补录2401.lean#L37) · [第 23 条 · 派员职责核对](条文补录2801.lean#L130) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L180) · [第 25 条 · 过半数](条文补录101.lean#L174) · [第 29 条 · 制定编制主体](条文补录2201.lean#L103) · [第 30 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 31 条 · 派员职责核对](条文补录2801.lean#L143) · [第 32 条 · 邀请职责核对](条文补录2801.lean#L156) · [第 33 条 · 数量下限](条文补录101.lean#L187) · [第 34 条 · 义务](行为规范001.lean#L526) · [第 35 条 · 报告报送要求](条文补录2401.lean#L50) · [第 38 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [39](无锡市制定地方性法规条例.lean#L11) · [第 41 条 · 条件义务](条文补录401.lean#L379) · [第 42 条 · 报告报送要求](条文补录2401.lean#L63) · [第 43 条 · 过半数](条文补录101.lean#L198) · [第 44 条 · 可选决策程序](条文补录3101.lean#L222) · [第 45 条 · 可选决策程序](条文补录3101.lean#L236) · [47](无锡市制定地方性法规条例.lean#L29) · [第 49 条 · 日数余量](条文补录001.lean#L900) · [第 50 条 · 期限余量](数值规则.lean#L164) · [第 52 条 · 日数余量](条文补录001.lean#L913) · [第 53 条 · 阶段义务](条文补录501.lean#L106) · [第 54 条 · 数量下限](条文补录101.lean#L211) · [第 56 条 · 加强工作](条文补录1701.lean#L181) · [第 57 条 · 义务](行为规范001.lean#L530) · [第 58 条 · 条件义务](条文补录401.lean#L392) · [第 59 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 60 条 · 主体许可行为](条文补录901.lean#L168) · [第 62 条 · 及时办理](条文补录1201.lean#L247) |
| [无锡市发展规划条例](原文/无锡市发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L338) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 并列两项任务](条文补录1101.lean#L481) · [第 9 条 · 分句条件禁止](条文补录601.lean#L378) · [第 10 条 · 条件义务](条文补录401.lean#L405) · [第 11 条 · 条件义务](条文补录401.lean#L418) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 13 条 · 规定要求核对](条文补录1401.lean#L182) · [第 14 条 · 组织实施主体](条文补录2201.lean#L116) · [第 15 条 · 征求职责核对](条文补录2801.lean#L169) · [第 16 条 · 分句条件义务](条文补录601.lean#L391) · [第 17 条 · 条件禁止](条文补录401.lean#L431) · [第 18 条 · 分句条件义务](条文补录601.lean#L404) · [第 19 条 · 工作日数余量](条文补录001.lean#L929) · [20](无锡市发展规划条例.lean#L11) · [第 22 条 · 期限余量](数值规则.lean#L178) · [第 23 条 · 阶段义务](条文补录501.lean#L119) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 26 条 · 加强工作](条文补录1701.lean#L194) · [第 27 条 · 组织实施主体](条文补录2201.lean#L129) · [第 28 条 · 加强工作](条文补录1701.lean#L207) · [第 29 条 · 鼓励事项](条文补录1501.lean#L292) · [第 30 条 · 组织实施主体](条文补录2201.lean#L142) · [第 32 条 · 明确事项核对](条文补录3001.lean#L25) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L182) · [35](无锡市发展规划条例.lean#L37) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 39 条 · 施行日](条文补录001.lean#L942) |
| [无锡市各级人民代表大会常务委员会监督司法工作条例](原文/无锡市各级人民代表大会常务委员会监督司法工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e) | 24 | [第 5 条 · 决定审批主体](条文补录2201.lean#L155) · [第 7 条 · 并列行为核对](条文补录2301.lean#L124) · [第 8 条 · 条件许可行为](条文补录901.lean#L181) · [第 9 条 · 阶段义务](条文补录501.lean#L132) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L250) · [第 12 条 · 并列行为核对](条文补录2301.lean#L138) · [第 13 条 · 主体许可行为](条文补录901.lean#L194) · [15](无锡市各级人民代表大会常务委员会监督司法工作条例.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L444) · [第 17 条 · 及时办理](条文补录1201.lean#L260) · [第 19 条 · 报告报送要求](条文补录2401.lean#L76) · [第 20 条 · 报告报送要求](条文补录2401.lean#L89) · [第 21 条 · 可选决策程序](条文补录3101.lean#L264) · [22](无锡市各级人民代表大会常务委员会监督司法工作条例.lean#L35) · [第 23 条 · 司法机关追究分支](条文补录1001.lean#L195) · [第 24 条 · 施行日](条文补录001.lean#L955) |
| [无锡市和美乡村条例](原文/无锡市和美乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7) | 67 | [第 2 条 · 地域和事项](条文补录301.lean#L355) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L537) · [第 7 条 · 义务](行为规范001.lean#L541) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 10 条 · 期限余量](数值规则.lean#L192) · [第 11 条 · 义务](行为规范001.lean#L545) · [12](无锡市和美乡村条例.lean#L11) · [第 13 条 · 鼓励事项](条文补录1501.lean#L306) · [第 14 条 · 义务](行为规范001.lean#L549) · [第 15 条 · 组织活动](条文补录1701.lean#L220) · [第 16 条 · 义务](行为规范001.lean#L553) · [第 17 条 · 义务](行为规范001.lean#L557) · [第 18 条 · 义务](行为规范001.lean#L561) · [第 19 条 · 义务](行为规范001.lean#L565) · [第 20 条 · 并列两项任务](条文补录1101.lean#L494) · [第 21 条 · 分句条件义务](条文补录601.lean#L417) · [第 22 条 · 义务](行为规范001.lean#L569) · [23](无锡市和美乡村条例.lean#L39) · [第 24 条 · 阶段义务](条文补录501.lean#L145) · [第 25 条 · 加强工作](条文补录1701.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L573) · [第 27 条 · 义务](行为规范001.lean#L577) · [第 28 条 · 义务](行为规范001.lean#L581) · [第 29 条 · 义务](行为规范001.lean#L585) · [第 30 条 · 并列行为核对](条文补录2301.lean#L152) · [第 31 条 · 义务](行为规范001.lean#L589) · [第 33 条 · 并列三项任务](条文补录1101.lean#L507) · [第 35 条 · 义务](行为规范001.lean#L593) · [第 36 条 · 明示途径核对](条文补录2701.lean#L103) · [第 37 条 · 义务](行为规范001.lean#L597) · [第 38 条 · 义务](行为规范001.lean#L601) · [第 39 条 · 义务](行为规范001.lean#L605) · [第 43 条 · 义务](行为规范001.lean#L609) · [第 44 条 · 并列两项任务](条文补录1101.lean#L520) · [第 45 条 · 义务](行为规范001.lean#L613) · [第 48 条 · 义务](行为规范001.lean#L617) · [第 49 条 · 义务](行为规范001.lean#L621) · [第 50 条 · 义务](行为规范001.lean#L625) · [第 52 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 53 条 · 义务](行为规范001.lean#L629) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 56 条 · 比例下限](条文补录101.lean#L224) · [第 57 条 · 义务](行为规范001.lean#L633) · [第 58 条 · 并列三项任务](条文补录1101.lean#L533) · [第 59 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 60 条 · 并列两项任务](条文补录1101.lean#L546) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 62 条 · 义务](行为规范001.lean#L637) · [第 63 条 · 周期办理](条文补录1201.lean#L273) · [第 64 条 · 周期办理](条文补录1201.lean#L286) · [第 65 条 · 法律法规转致](条文补录1001.lean#L208) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 67 条 · 施行日](条文补录001.lean#L968) |
| [无锡市地名管理条例](原文/无锡市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2) | 59 | [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 分项义务](条文补录301.lean#L371) · [8](无锡市地名管理条例.lean#L11) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 13 条 · 分项义务](条文补录301.lean#L397) · [第 18 条 · 制定编制主体](条文补录2201.lean#L168) · [第 23 条 · 期限余量](数值规则.lean#L207) · [第 24 条 · 日数余量](条文补录001.lean#L981) · [26](无锡市地名管理条例.lean#L30) · [第 27 条 · 任一情形](条文补录001.lean#L994) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 32 条 · 规定要求核对](条文补录1401.lean#L195) · [第 35 条 · 条件义务](条文补录401.lean#L457) · [第 36 条 · 义务](行为规范001.lean#L644) · [第 38 条 · 义务](行为规范001.lean#L648) · [第 39 条 · 可选组织及规划](条文补录3101.lean#L292) · [第 42 条 · 条件义务](条文补录401.lean#L470) · [第 44 条 · 标准规范核对](条文补录1401.lean#L208) · [第 45 条 · 任一情形](条文补录001.lean#L1013) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 49 条 · 义务](行为规范001.lean#L652) · [第 50 条 · 条件义务](条文补录401.lean#L483) · [第 51 条 · 分句条件义务](条文补录601.lean#L443) · [第 52 条 · 鼓励事项](条文补录1501.lean#L320) · [第 53 条 · 法律法规转致](条文补录1001.lean#L234) · [第 54 条 · 罚款区间](条文补录001.lean#L1032) · [第 55 条 · 限期指令核对](条文补录2601.lean#L26) · [第 56 条 · 罚款区间](条文补录001.lean#L1047) |
| [无锡市城市照明条例](原文/无锡市城市照明条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783) | 51 | [第 4 条 · 义务](行为规范001.lean#L659) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 13 条 · 分项义务](条文补录301.lean#L416) · [15](无锡市城市照明条例.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L496) · [第 17 条 · 义务](行为规范001.lean#L663) · [第 18 条 · 条件义务](条文补录401.lean#L509) · [第 19 条 · 条件禁止](条文补录401.lean#L522) · [第 20 条 · 义务](行为规范001.lean#L667) · [21](无锡市城市照明条例.lean#L34) · [第 22 条 · 制定编制主体](条文补录2201.lean#L181) · [第 23 条 · 义务](行为规范001.lean#L671) · [第 24 条 · 条件义务](条文补录401.lean#L535) · [第 26 条 · 分句条件义务](条文补录601.lean#L456) · [第 27 条 · 分句条件义务](条文补录601.lean#L469) · [第 28 条 · 禁止行为](条文补录001.lean#L1060) · [第 29 条 · 阶段义务](条文补录501.lean#L158) · [第 30 条 · 及时办理](条文补录1201.lean#L299) · [第 31 条 · 并列两项任务](条文补录1101.lean#L559) · [第 32 条 · 明示途径核对](条文补录2701.lean#L116) · [第 33 条 · 义务](行为规范001.lean#L675) · [第 34 条 · 义务](行为规范001.lean#L679) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 38 条 · 义务](行为规范001.lean#L683) · [第 40 条 · 义务](行为规范001.lean#L687) · [第 41 条 · 义务](行为规范001.lean#L691) · [第 42 条 · 罚款区间](条文补录001.lean#L1079) · [第 43 条 · 罚款区间](条文补录001.lean#L1092) · [第 44 条 · 罚款区间](条文补录001.lean#L1105) · [第 45 条 · 罚款区间](数值规则.lean#L221) · [第 46 条 · 罚款区间](条文补录001.lean#L1118) · [第 47 条 · 罚款区间](条文补录001.lean#L1131) · [第 48 条 · 罚款区间](条文补录001.lean#L1144) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 51 条 · 施行日](条文补录001.lean#L1160) |
| [无锡市城市绿化管理条例](原文/无锡市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389) | 41 | [第 3 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 义务](行为规范001.lean#L698) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 8 条 · 组织活动](条文补录1701.lean#L246) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L129) · [10](无锡市城市绿化管理条例.lean#L11) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 12 条 · 条件义务](条文补录401.lean#L548) · [第 13 条 · 数量上限](条文补录101.lean#L239) · [第 14 条 · 阶段义务](条文补录501.lean#L171) · [15](无锡市城市绿化管理条例.lean#L48) · [第 17 条 · 办理程度核对](条文补录2501.lean#L195) · [第 18 条 · 并列义务](条文补录401.lean#L561) · [第 19 条 · 并列三项任务](条文补录1101.lean#L572) · [第 21 条 · 条件义务](条文补录401.lean#L574) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 23 条 · 制定编制主体](条文补录2201.lean#L194) · [第 24 条 · 期限余量](数值规则.lean#L234) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L306) · [第 26 条 · 指导职责核对](条文补录2801.lean#L182) · [第 27 条 · 工作日数余量](条文补录001.lean#L1173) · [第 28 条 · 数量下限](条文补录101.lean#L253) · [第 32 条 · 并列义务](条文补录401.lean#L587) · [第 34 条 · 任一情形](条文补录001.lean#L1188) · [第 35 条 · 倍数罚款](条文补录101.lean#L267) · [第 36 条 · 分句条件义务](条文补录601.lean#L482) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L273) |
| [无锡市城市道路管理条例](原文/无锡市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90) | 45 | [第 3 条 · 地域和事项](条文补录301.lean#L435) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 8 条 · 并列行为核对](条文补录2301.lean#L166) · [第 9 条 · 并列行为核对](条文补录2301.lean#L180) · [第 10 条 · 协调关系核对](条文补录2701.lean#L155) · [第 11 条 · 征求职责核对](条文补录2801.lean#L195) · [第 12 条 · 条件禁止](条文补录401.lean#L600) · [第 13 条 · 义务](行为规范001.lean#L705) · [14](无锡市城市道路管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L709) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 18 条 · 条件义务](条文补录401.lean#L613) · [第 20 条 · 并列义务](条文补录401.lean#L626) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 22 条 · 禁止行为](条文补录001.lean#L1206) · [第 23 条 · 期限余量](数值规则.lean#L247) · [第 24 条 · 条件义务](条文补录401.lean#L639) · [第 25 条 · 分句条件义务](条文补录601.lean#L495) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 28 条 · 条件下的两项禁止](条文补录601.lean#L508) · [第 29 条 · 数量上限](条文补录101.lean#L285) · [第 31 条 · 列举情形之一](条文补录301.lean#L451) · [第 32 条 · 条件义务](条文补录401.lean#L652) · [33](无锡市城市道路管理条例.lean#L29) · [第 34 条 · 分项义务](条文补录301.lean#L471) · [第 35 条 · 义务](行为规范001.lean#L713) · [第 38 条 · 分句条件义务](条文补录601.lean#L521) · [第 39 条 · 罚款区间](条文补录001.lean#L1224) · [第 40 条 · 罚款区间](条文补录001.lean#L1237) · [第 41 条 · 任一情形](条文补录001.lean#L1253) · [第 42 条 · 法律法规转致](条文补录1001.lean#L286) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L299) |
| [无锡市外送快餐卫生管理规定](原文/无锡市外送快餐卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf) | 26 | [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 条件义务](条文补录401.lean#L665) · [5](无锡市外送快餐卫生管理规定.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 7 条 · 义务](行为规范001.lean#L720) · [第 9 条 · 分项义务](条文补录301.lean#L491) · [第 11 条 · 分项义务](条文补录301.lean#L510) · [第 12 条 · 分项义务](条文补录301.lean#L528) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L260) · [15](无锡市外送快餐卫生管理规定.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L724) · [第 19 条 · 义务](行为规范001.lean#L728) · [第 20 条 · 分项义务](条文补录301.lean#L547) · [第 21 条 · 条件权利行使](条文补录901.lean#L207) · [第 22 条 · 义务](行为规范001.lean#L732) · [第 23 条 · 罚款区间](数值规则.lean#L262) · [第 24 条 · 罚款区间](条文补录001.lean#L1268) |
| [无锡市大运河梁溪河滨水公共空间条例](原文/无锡市大运河梁溪河滨水公共空间条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671) | 50 | [第 4 条 · 义务](行为规范001.lean#L739) · [第 5 条 · 分项义务](条文补录301.lean#L571) · [第 6 条 · 义务](行为规范001.lean#L743) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L298) · [8](无锡市大运河梁溪河滨水公共空间条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L747) · [第 10 条 · 义务](行为规范001.lean#L751) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 12 条 · 阶段义务](条文补录501.lean#L184) · [第 13 条 · 义务](行为规范001.lean#L755) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 20 条 · 并列两项任务](条文补录1101.lean#L585) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 27 条 · 条件义务](条文补录401.lean#L678) · [第 28 条 · 鼓励事项](条文补录1501.lean#L334) · [第 30 条 · 条件义务](条文补录401.lean#L691) · [第 31 条 · 分句条件义务](条文补录601.lean#L534) · [第 32 条 · 禁止行为](条文补录001.lean#L1281) · [第 33 条 · 组织开展职责核对](条文补录2801.lean#L234) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 并列义务](条文补录401.lean#L704) · [36](无锡市大运河梁溪河滨水公共空间条例.lean#L26) · [第 39 条 · 义务](行为规范001.lean#L759) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 42 条 · 协调关系核对](条文补录2701.lean#L181) · [第 43 条 · 法律法规转致](条文补录1001.lean#L312) · [第 46 条 · 罚款区间](数值规则.lean#L281) · [第 47 条 · 责令事项核对](条文补录2601.lean#L40) · [第 48 条 · 责令事项核对](条文补录2601.lean#L54) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L325) |
| [无锡市奖励和保护见义勇为人员条例](原文/无锡市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05) | 60 | [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 6 条 · 职责分工事项](条文补录801.lean#L311) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 9 条 · 鼓励事项](条文补录1501.lean#L348) · [第 10 条 · 免费办理](条文补录1201.lean#L338) · [第 13 条 · 任一情形](条文补录001.lean#L1306) · [第 14 条 · 条件义务](条文补录401.lean#L717) · [第 17 条 · 分句条件义务](条文补录601.lean#L547) · [第 18 条 · 期限余量](数值规则.lean#L294) · [第 20 条 · 条件许可行为](条文补录901.lean#L220) · [第 21 条 · 周期办理](条文补录1201.lean#L351) · [22](无锡市奖励和保护见义勇为人员条例.lean#L11) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [27](无锡市奖励和保护见义勇为人员条例.lean#L45) · [第 28 条 · 条件义务](条文补录401.lean#L730) · [第 32 条 · 分句条件义务](条文补录601.lean#L560) · [第 35 条 · 逐年办理](条文补录1201.lean#L364) · [第 36 条 · 行动优先性核对](条文补录2501.lean#L208) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L221) · [第 39 条 · 条件义务](条文补录401.lean#L743) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 46 条 · 及时办理](条文补录1201.lean#L377) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 49 条 · 鼓励事项](条文补录1501.lean#L362) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L364) |
| [无锡市安全生产条例](原文/无锡市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693) | 84 | [第 4 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 7 条 · 明确事项核对](条文补录3001.lean#L38) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 11 条 · 义务](行为规范001.lean#L766) · [第 14 条 · 分项义务](条文补录301.lean#L608) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 17 条 · 分项义务](条文补录301.lean#L631) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 19 条 · 义务](行为规范001.lean#L770) · [第 20 条 · 义务](行为规范001.lean#L774) · [第 21 条 · 分项义务](条文补录301.lean#L649) · [第 22 条 · 数量下限](条文补录101.lean#L298) · [第 23 条 · 义务](行为规范001.lean#L778) · [第 26 条 · 分句条件义务](条文补录601.lean#L586) · [第 27 条 · 分项义务](条文补录301.lean#L671) · [第 28 条 · 义务与禁止](条文补录601.lean#L599) · [第 32 条 · 禁止行为](条文补录001.lean#L1324) · [第 33 条 · 义务](行为规范001.lean#L782) · [第 34 条 · 数量下限](条文补录101.lean#L311) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 37 条 · 清单义务适用](条文补录2001.lean#L27) · [第 39 条 · 分项义务](条文补录301.lean#L692) · [第 40 条 · 义务](行为规范001.lean#L786) · [第 41 条 · 并列公开核对](条文补录2301.lean#L194) · [第 42 条 · 义务](行为规范001.lean#L790) · [第 45 条 · 统筹职责核对](条文补录2801.lean#L260) · [第 48 条 · 义务](行为规范001.lean#L794) · [第 49 条 · 义务](行为规范001.lean#L798) · [第 50 条 · 普遍禁止](条文补录701.lean#L40) · [51](无锡市安全生产条例.lean#L11) · [第 52 条 · 义务](行为规范001.lean#L802) · [53](无锡市安全生产条例.lean#L38) · [第 54 条 · 义务](行为规范001.lean#L806) · [第 56 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 57 条 · 村居委员会职责](条文补录701.lean#L53) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 59 条 · 义务](行为规范001.lean#L810) · [第 60 条 · 义务](行为规范001.lean#L814) · [第 61 条 · 鼓励事项](条文补录1501.lean#L376) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 63 条 · 鼓励事项](条文补录1501.lean#L390) · [第 64 条 · 条件许可行为](条文补录901.lean#L233) · [第 65 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 67 条 · 数量下限](条文补录101.lean#L327) · [第 68 条 · 义务](行为规范001.lean#L818) · [第 69 条 · 阶段义务](条文补录501.lean#L197) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 71 条 · 立即办理](条文补录1201.lean#L403) · [第 72 条 · 可选委托、授权及邀请](条文补录3101.lean#L320) · [第 73 条 · 并列公开核对](条文补录2301.lean#L208) · [第 75 条 · 普遍禁止](条文补录701.lean#L66) · [第 76 条 · 义务](行为规范001.lean#L822) · [第 77 条 · 法律法规转致](条文补录1001.lean#L377) · [第 78 条 · 罚款区间](数值规则.lean#L307) · [第 79 条 · 罚款区间](条文补录001.lean#L1345) · [第 80 条 · 罚款区间](条文补录001.lean#L1358) · [第 81 条 · 罚款区间](条文补录001.lean#L1371) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 83 条 · 法律法规转致](条文补录1001.lean#L403) · [第 84 条 · 施行日](条文补录001.lean#L1384) |
| [无锡市宜兴紫砂保护条例](原文/无锡市宜兴紫砂保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3) | 30 | [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 加强工作](条文补录1701.lean#L259) · [第 5 条 · 并列两项任务](条文补录1101.lean#L598) · [第 6 条 · 并列两项任务](条文补录1101.lean#L611) · [第 7 条 · 义务](行为规范001.lean#L829) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L299) · [9](无锡市宜兴紫砂保护条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L756) · [第 11 条 · 义务](行为规范001.lean#L833) · [第 12 条 · 并列两项任务](条文补录1101.lean#L624) · [第 14 条 · 鼓励事项](条文补录1501.lean#L404) · [第 15 条 · 支持事项](条文补录1501.lean#L418) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 19 条 · 并列两项任务](条文补录1101.lean#L637) · [第 20 条 · 并列两项任务](条文补录1101.lean#L650) · [第 21 条 · 并列三项任务](条文补录1101.lean#L663) · [第 22 条 · 并列三项任务](条文补录1101.lean#L676) · [第 23 条 · 义务](行为规范001.lean#L837) · [第 24 条 · 禁止行为](条文补录001.lean#L1397) · [25](无锡市宜兴紫砂保护条例.lean#L27) · [第 26 条 · 并列三项任务](条文补录1101.lean#L689) · [第 27 条 · 法律法规转致](条文补录1001.lean#L416) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 30 条 · 施行日](条文补录001.lean#L1416) |
| [无锡市实施《中华人民共和国集会游行示威法》办法](原文/无锡市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502) | 25 | [第 3 条 · 义务](行为规范001.lean#L844) · [4](无锡市实施《中华人民共和国集会游行示威法》办法.lean#L11) · [5](无锡市实施《中华人民共和国集会游行示威法》办法.lean#L35) · [第 6 条 · 分项义务](条文补录301.lean#L714) · [第 7 条 · 分句条件义务](条文补录601.lean#L638) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 9 条 · 列举情形之一](条文补录301.lean#L738) · [第 10 条 · 任一情形](条文补录001.lean#L1429) · [第 11 条 · 条件许可行为](条文补录901.lean#L246) · [第 12 条 · 及时办理](条文补录1201.lean#L416) · [第 13 条 · 禁止](行为规范001.lean#L848) · [第 15 条 · 登记备案要求](条文补录2401.lean#L102) · [第 18 条 · 任一情形](条文补录001.lean#L1446) · [第 20 条 · 任一情形](条文补录001.lean#L1463) · [第 24 条 · 办理管理主体](条文补录2201.lean#L207) |
| [无锡市居家养老服务条例](原文/无锡市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L759) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 5 条 · 支持事项](条文补录1501.lean#L446) · [第 6 条 · 村居委员会职责](条文补录701.lean#L79) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 10 条 · 分句条件义务](条文补录601.lean#L664) · [第 11 条 · 分句条件义务](条文补录601.lean#L677) · [12](无锡市居家养老服务条例.lean#L11) · [14](无锡市居家养老服务条例.lean#L30) · [第 15 条 · 阶段义务](条文补录501.lean#L210) · [第 16 条 · 禁止](行为规范001.lean#L855) · [第 17 条 · 义务](行为规范001.lean#L859) · [第 18 条 · 支持事项](条文补录1501.lean#L460) · [第 20 条 · 公示公开要求](条文补录2401.lean#L115) · [第 22 条 · 并列三项任务](条文补录1101.lean#L702) · [第 23 条 · 鼓励事项](条文补录1501.lean#L474) · [第 24 条 · 村居委员会职责](条文补录701.lean#L92) · [第 25 条 · 鼓励支持职责核对](条文补录2801.lean#L273) · [第 26 条 · 并列四项任务](条文补录1101.lean#L715) · [第 28 条 · 义务](行为规范001.lean#L863) · [第 29 条 · 支持职责核对](条文补录2801.lean#L286) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 36 条 · 并列两项任务](条文补录1101.lean#L728) · [第 37 条 · 组织开展活动](条文补录1701.lean#L272) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 41 条 · 标准规范核对](条文补录1401.lean#L234) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L488) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 44 条 · 义务](行为规范001.lean#L867) · [第 45 条 · 加强工作](条文补录1701.lean#L285) · [第 46 条 · 并列三项任务](条文补录1101.lean#L741) · [第 48 条 · 并列两项任务](条文补录1101.lean#L754) · [第 49 条 · 并列两项任务](条文补录1101.lean#L767) · [第 50 条 · 并列两项任务](条文补录1101.lean#L780) · [第 51 条 · 义务](行为规范001.lean#L871) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 53 条 · 法律法规转致](条文补录1001.lean#L442) · [第 54 条 · 罚款区间](条文补录001.lean#L1480) · [第 55 条 · 罚款区间](数值规则.lean#L320) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 58 条 · 施行日](条文补录001.lean#L1494) |
| [无锡市轨道交通条例](原文/无锡市轨道交通条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191547.shtml) | 63 | [37](无锡市轨道交通条例.lean#L11) · [38](无锡市轨道交通条例.lean#L28) |
| [无锡市工会劳动法律监督条例](原文/无锡市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L776) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 8 条 · 分项义务](条文补录301.lean#L792) · [第 12 条 · 参加职责核对](条文补录2801.lean#L299) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 17 条 · 及时办理](条文补录1201.lean#L429) · [第 18 条 · 两项禁止](条文补录601.lean#L690) · [第 19 条 · 数量下限](条文补录101.lean#L339) · [第 20 条 · 义务](行为规范001.lean#L878) · [第 21 条 · 条件许可行为](条文补录901.lean#L259) · [第 27 条 · 施行日](条文补录001.lean#L1507) |
| [无锡市市容和环境卫生管理条例](原文/无锡市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9) | 54 | [第 2 条 · 公告发布主体](条文补录2201.lean#L220) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 普遍义务](条文补录701.lean#L105) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 11 条 · 分句条件义务](条文补录601.lean#L703) · [第 13 条 · 规定要求核对](条文补录1401.lean#L247) · [第 14 条 · 两项禁止](条文补录601.lean#L716) · [第 15 条 · 规定要求核对](条文补录1401.lean#L260) · [第 17 条 · 义务](行为规范001.lean#L885) · [第 18 条 · 禁止](行为规范001.lean#L889) · [第 19 条 · 义务](行为规范001.lean#L893) · [第 20 条 · 义务](行为规范001.lean#L897) · [第 21 条 · 鼓励事项](条文补录1501.lean#L502) · [第 22 条 · 义务](行为规范001.lean#L901) · [第 23 条 · 义务](行为规范001.lean#L905) · [第 24 条 · 规划方案核对](条文补录1401.lean#L273) · [第 25 条 · 条件义务](条文补录401.lean#L769) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 29 条 · 义务](行为规范001.lean#L909) · [第 31 条 · 免费办理](条文补录1201.lean#L442) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 34 条 · 明示途径核对](条文补录2701.lean#L220) · [第 35 条 · 义务](行为规范001.lean#L913) · [第 37 条 · 禁止行为](条文补录001.lean#L1520) · [第 38 条 · 并列行为核对](条文补录2301.lean#L222) · [第 39 条 · 加强工作](条文补录1701.lean#L298) · [第 40 条 · 义务](行为规范001.lean#L917) · [第 41 条 · 义务](行为规范001.lean#L921) · [第 42 条 · 义务](行为规范001.lean#L925) · [第 43 条 · 义务](行为规范001.lean#L929) · [第 44 条 · 条件许可行为](条文补录901.lean#L272) · [第 45 条 · 加强工作](条文补录1701.lean#L311) · [第 46 条 · 义务](行为规范001.lean#L933) · [第 47 条 · 法律法规转致](条文补录1001.lean#L468) · [第 48 条 · 罚款区间](条文补录001.lean#L1538) · [第 49 条 · 罚款区间](条文补录001.lean#L1552) · [第 50 条 · 罚款区间](条文补录001.lean#L1565) · [第 51 条 · 罚款区间](数值规则.lean#L334) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L481) |
| [无锡市建筑垃圾管理条例](原文/无锡市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L811) · [第 4 条 · 并列四项任务](条文补录1101.lean#L793) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 并列行为核对](条文补录2301.lean#L236) · [第 8 条 · 分句条件义务](条文补录601.lean#L729) · [第 9 条 · 阶段义务](条文补录501.lean#L223) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 11 条 · 规定要求核对](条文补录1401.lean#L286) · [第 14 条 · 义务](行为规范001.lean#L940) · [第 15 条 · 义务](行为规范001.lean#L944) · [第 17 条 · 条件义务](条文补录401.lean#L782) · [第 18 条 · 条件义务](条文补录401.lean#L795) · [第 19 条 · 义务](行为规范001.lean#L948) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L455) · [第 21 条 · 阶段义务](条文补录501.lean#L236) · [第 23 条 · 分项义务](条文补录301.lean#L827) · [第 25 条 · 条件义务](条文补录401.lean#L808) · [第 26 条 · 及时办理](条文补录1201.lean#L468) · [第 27 条 · 数量上限](条文补录101.lean#L353) · [第 28 条 · 分项义务](条文补录301.lean#L846) · [第 29 条 · 标准规范核对](条文补录1401.lean#L299) · [第 30 条 · 提前量](条文补录101.lean#L377) · [第 31 条 · 并列行为核对](条文补录2301.lean#L250) · [第 32 条 · 鼓励事项](条文补录1501.lean#L530) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 34 条 · 义务](行为规范001.lean#L952) · [第 35 条 · 加强工作](条文补录1701.lean#L324) · [第 36 条 · 义务](行为规范001.lean#L956) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 38 条 · 分句条件义务](条文补录601.lean#L742) · [第 39 条 · 法律法规转致](条文补录1001.lean#L494) · [第 40 条 · 罚款区间](数值规则.lean#L347) |
| [无锡市建设工程安全生产管理条例](原文/无锡市建设工程安全生产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394) | 55 | [第 3 条 · 并列四项任务](条文补录1101.lean#L806) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 10 条 · 义务](行为规范001.lean#L963) · [第 11 条 · 条件义务](条文补录401.lean#L821) · [第 14 条 · 义务](行为规范001.lean#L967) · [第 15 条 · 义务](行为规范001.lean#L971) · [第 16 条 · 义务](行为规范001.lean#L975) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 19 条 · 阶段义务](条文补录501.lean#L249) · [第 20 条 · 并列行为核对](条文补录2301.lean#L264) · [第 22 条 · 义务](行为规范001.lean#L979) · [第 23 条 · 并列三项任务](条文补录1101.lean#L819) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 25 条 · 义务](行为规范001.lean#L983) · [第 29 条 · 义务](行为规范001.lean#L987) · [第 31 条 · 义务](行为规范001.lean#L991) · [第 32 条 · 提前量](条文补录101.lean#L389) · [第 33 条 · 义务](行为规范001.lean#L995) · [第 34 条 · 义务](行为规范001.lean#L999) · [第 35 条 · 义务](行为规范001.lean#L1003) · [第 37 条 · 阶段义务](条文补录501.lean#L262) · [第 38 条 · 义务](行为规范001.lean#L1007) · [第 40 条 · 义务](行为规范001.lean#L1011) · [第 41 条 · 义务](行为规范001.lean#L1015) · [第 42 条 · 并列两项任务](条文补录1101.lean#L832) · [第 43 条 · 义务](行为规范001.lean#L1019) · [第 44 条 · 义务](行为规范001.lean#L1023) · [第 45 条 · 并列义务](条文补录401.lean#L834) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 48 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 51 条 · 罚款区间](条文补录001.lean#L1579) · [第 52 条 · 罚款区间](数值规则.lean#L361) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L507) |
| [无锡市建设工程质量管理条例](原文/无锡市建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31) | 73 | [第 3 条 · 加强工作](条文补录1701.lean#L337) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 主体许可行为](条文补录901.lean#L285) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 10 条 · 义务](行为规范001.lean#L1030) · [第 11 条 · 鼓励事项](条文补录1501.lean#L544) · [第 12 条 · 义务](行为规范001.lean#L1034) · [第 15 条 · 条件义务](条文补录401.lean#L847) · [第 17 条 · 并列义务](条文补录401.lean#L860) · [第 20 条 · 并列行为核对](条文补录2301.lean#L278) · [第 21 条 · 并列行为核对](条文补录2301.lean#L292) · [第 22 条 · 签署事项核对](条文补录3001.lean#L51) · [第 24 条 · 并列行为核对](条文补录2301.lean#L306) · [第 26 条 · 义务](行为规范001.lean#L1038) · [第 27 条 · 义务](行为规范001.lean#L1042) · [第 28 条 · 条件义务](条文补录401.lean#L873) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 31 条 · 条件禁止](条文补录401.lean#L886) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 33 条 · 分句条件禁止](条文补录601.lean#L781) · [第 35 条 · 并列行为核对](条文补录2301.lean#L320) · [第 36 条 · 分句条件义务](条文补录601.lean#L794) · [第 38 条 · 清单义务适用](条文补录2001.lean#L41) · [第 39 条 · 义务](行为规范001.lean#L1046) · [第 40 条 · 条件许可行为](条文补录901.lean#L298) · [第 41 条 · 分句条件义务](条文补录601.lean#L807) · [第 42 条 · 阶段义务](条文补录501.lean#L275) · [第 43 条 · 阶段义务](条文补录501.lean#L288) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 46 条 · 阶段义务](条文补录501.lean#L301) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 49 条 · 阶段义务](条文补录501.lean#L314) · [第 50 条 · 义务](行为规范001.lean#L1050) · [第 51 条 · 组织活动](条文补录1701.lean#L350) · [第 53 条 · 义务](行为规范001.lean#L1054) · [第 54 条 · 义务](行为规范001.lean#L1058) · [第 57 条 · 清单许可适用](条文补录2001.lean#L55) · [第 61 条 · 义务](行为规范001.lean#L1062) · [第 65 条 · 法律法规转致](条文补录1001.lean#L520) · [第 66 条 · 罚款区间](数值规则.lean#L374) · [第 67 条 · 罚款区间](条文补录001.lean#L1594) · [第 68 条 · 任一情形](条文补录001.lean#L1607) · [第 69 条 · 任一情形](条文补录001.lean#L1623) · [第 70 条 · 任一情形](条文补录001.lean#L1638) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L533) |
| [无锡市开发区人大工作条例](原文/无锡市开发区人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4) | 24 | [第 8 条 · 阶段义务](条文补录501.lean#L327) · [第 10 条 · 加强工作](条文补录1701.lean#L363) · [第 12 条 · 加强工作](条文补录1701.lean#L376) · [第 13 条 · 并列三项任务](条文补录1101.lean#L845) · [第 15 条 · 加强工作](条文补录1701.lean#L389) · [第 17 条 · 邀请职责核对](条文补录2801.lean#L312) · [第 19 条 · 逐年办理](条文补录1201.lean#L494) · [第 20 条 · 推动职责核对](条文补录2801.lean#L325) · [第 21 条 · 加强工作](条文补录1701.lean#L402) · [第 22 条 · 并列五项任务](条文补录1101.lean#L858) · [第 24 条 · 施行日](条文补录001.lean#L1653) |
| [无锡市房屋安全管理条例](原文/无锡市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b) | 53 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范001.lean#L1069) · [第 9 条 · 义务与禁止](条文补录601.lean#L820) · [第 10 条 · 条件义务](条文补录401.lean#L899) · [第 12 条 · 分句条件义务](条文补录601.lean#L833) · [第 15 条 · 禁止行为](条文补录001.lean#L1666) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L364) · [第 17 条 · 阶段义务](条文补录501.lean#L340) · [第 21 条 · 加强工作](条文补录1701.lean#L428) · [第 24 条 · 日数余量](条文补录001.lean#L1682) · [第 25 条 · 义务](行为规范001.lean#L1073) · [第 26 条 · 期限余量](数值规则.lean#L387) · [第 27 条 · 及时办理](条文补录1201.lean#L507) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L846) · [第 33 条 · 条件许可行为](条文补录901.lean#L311) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 35 条 · 并列三项任务](条文补录1101.lean#L871) · [第 36 条 · 鼓励事项](条文补录1501.lean#L558) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 39 条 · 义务](行为规范001.lean#L1077) · [第 40 条 · 分句条件义务](条文补录601.lean#L859) · [第 41 条 · 义务](行为规范001.lean#L1081) · [第 42 条 · 义务](行为规范001.lean#L1085) · [第 43 条 · 法律法规转致](条文补录1001.lean#L546) · [第 44 条 · 罚款区间](条文补录001.lean#L1696) · [第 45 条 · 罚款区间](条文补录001.lean#L1709) · [第 46 条 · 罚款区间](条文补录001.lean#L1722) · [第 47 条 · 罚款区间](条文补录001.lean#L1735) · [第 48 条 · 罚款区间](条文补录001.lean#L1748) · [第 49 条 · 罚款区间](条文补录001.lean#L1761) · [第 50 条 · 罚款区间](条文补录001.lean#L1774) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L559) |
| [无锡市排水管理条例](原文/无锡市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7) | 47 | [第 4 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 义务](行为规范001.lean#L1092) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 9 条 · 义务](行为规范001.lean#L1096) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 12 条 · 加强工作](条文补录1701.lean#L441) · [第 13 条 · 分句条件义务](条文补录601.lean#L872) · [第 14 条 · 期限余量](数值规则.lean#L401) · [第 15 条 · 义务](行为规范001.lean#L1100) · [第 16 条 · 条件义务](条文补录401.lean#L912) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 19 条 · 条件义务](条文补录401.lean#L925) · [第 20 条 · 直接负责事项](条文补录801.lean#L416) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L520) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 分句条件义务](条文补录601.lean#L885) · [第 27 条 · 可选申请及提议](条文补录3101.lean#L334) · [第 28 条 · 条件义务](条文补录401.lean#L938) · [第 29 条 · 义务](行为规范001.lean#L1104) · [第 31 条 · 义务](行为规范001.lean#L1108) · [第 32 条 · 分项义务](条文补录301.lean#L866) · [第 34 条 · 阶段义务](条文补录501.lean#L353) · [第 35 条 · 立即办理](条文补录1201.lean#L533) · [第 36 条 · 条件义务](条文补录401.lean#L951) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L898) · [第 39 条 · 义务](行为规范001.lean#L1112) · [第 40 条 · 提前量](条文补录101.lean#L402) · [第 41 条 · 阶段义务](条文补录501.lean#L366) · [第 42 条 · 并列三项任务](条文补录1101.lean#L884) · [第 43 条 · 周期办理](条文补录1201.lean#L546) · [第 44 条 · 法律法规转致](条文补录1001.lean#L572) · [第 45 条 · 责令事项核对](条文补录2601.lean#L68) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L12) |
| [无锡市教育督导条例](原文/无锡市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L889) · [第 4 条 · 加强工作](条文补录1701.lean#L454) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 9 条 · 义务](行为规范001.lean#L1119) · [第 14 条 · 义务](行为规范001.lean#L1123) · [第 16 条 · 条件义务](条文补录401.lean#L964) · [第 18 条 · 义务](行为规范001.lean#L1127) · [第 19 条 · 期限余量](数值规则.lean#L415) · [第 21 条 · 义务](行为规范001.lean#L1131) · [第 22 条 · 义务](行为规范001.lean#L1135) · [第 26 条 · 义务](行为规范001.lean#L1139) · [第 27 条 · 分句条件义务](条文补录601.lean#L911) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 31 条 · 施行日](条文补录001.lean#L1787) |
| [无锡市数字化转型促进条例](原文/无锡市数字化转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677) | 55 | [第 4 条 · 义务](行为规范001.lean#L1146) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 7 条 · 支持事项](条文补录1501.lean#L586) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 9 条 · 并列两项任务](条文补录1101.lean#L897) · [第 10 条 · 并列三项任务](条文补录1101.lean#L910) · [第 12 条 · 并列三项任务](条文补录1101.lean#L923) · [第 13 条 · 加强工作](条文补录1701.lean#L467) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 15 条 · 推进职责核对](条文补录2801.lean#L338) · [第 17 条 · 会同办理](条文补录1201.lean#L559) · [第 18 条 · 推进职责核对](条文补录2801.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L977) · [第 20 条 · 促进职责核对](条文补录2801.lean#L364) · [第 21 条 · 推动职责核对](条文补录2801.lean#L377) · [第 22 条 · 支持职责核对](条文补录2801.lean#L390) · [第 23 条 · 明示途径核对](条文补录2701.lean#L259) · [第 24 条 · 明示途径核对](条文补录2701.lean#L272) · [第 26 条 · 并列四项任务](条文补录1101.lean#L936) · [第 27 条 · 推动职责核对](条文补录2801.lean#L403) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 29 条 · 并列三项任务](条文补录1101.lean#L949) · [第 30 条 · 义务](行为规范001.lean#L1150) · [第 31 条 · 义务](行为规范001.lean#L1154) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 33 条 · 推动职责核对](条文补录2801.lean#L416) · [第 34 条 · 并列五项任务](条文补录1101.lean#L962) · [第 35 条 · 义务](行为规范001.lean#L1158) · [第 38 条 · 推动职责核对](条文补录2801.lean#L429) · [第 40 条 · 统筹职责核对](条文补录2801.lean#L442) · [第 41 条 · 并列两项任务](条文补录1101.lean#L975) · [第 42 条 · 义务](行为规范001.lean#L1162) · [第 43 条 · 会同办理](条文补录1201.lean#L572) · [第 44 条 · 制定文件](条文补录1601.lean#L506) · [第 45 条 · 并列两项任务](条文补录1101.lean#L988) · [第 46 条 · 并列四项任务](条文补录1101.lean#L1001) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 48 条 · 并列三项任务](条文补录1101.lean#L1027) · [第 49 条 · 并列四项任务](条文补录1101.lean#L1040) · [第 50 条 · 并列三项任务](条文补录1101.lean#L1053) · [第 52 条 · 周期办理](条文补录1201.lean#L585) · [第 53 条 · 法律法规转致](条文补录1001.lean#L598) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 55 条 · 施行日](条文补录001.lean#L1800) |
| [无锡市数据条例](原文/无锡市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L906) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 办理程度核对](条文补录2501.lean#L234) · [第 9 条 · 并列五项任务](条文补录1101.lean#L1066) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 11 条 · 义务](行为规范002.lean#L12) · [第 12 条 · 义务](行为规范002.lean#L16) · [第 14 条 · 义务](行为规范002.lean#L20) · [第 15 条 · 分句条件义务](条文补录601.lean#L924) · [第 16 条 · 阶段义务](条文补录501.lean#L379) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 20 条 · 义务](行为规范002.lean#L24) · [第 21 条 · 及时办理](条文补录1201.lean#L598) · [第 22 条 · 义务](行为规范002.lean#L28) · [第 23 条 · 义务](行为规范002.lean#L32) · [第 24 条 · 鼓励事项](条文补录1501.lean#L614) · [第 25 条 · 义务](行为规范002.lean#L36) · [第 26 条 · 任一情形](条文补录001.lean#L1813) · [第 28 条 · 明示途径核对](条文补录2701.lean#L285) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 32 条 · 并列五项任务](条文补录1101.lean#L1105) · [第 33 条 · 支持职责核对](条文补录2801.lean#L455) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 42 条 · 鼓励事项](条文补录1501.lean#L628) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 45 条 · 义务](行为规范002.lean#L40) · [第 46 条 · 条件许可行为](条文补录901.lean#L324) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 49 条 · 施行日](条文补录001.lean#L1829) |
| [无锡市文明行为促进条例](原文/无锡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L922) · [第 3 条 · 健全或完善事项](条文补录1601.lean#L519) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 5 条 · 分项义务](条文补录301.lean#L939) · [第 6 条 · 并列义务](条文补录401.lean#L990) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 组织职责核对](条文补录2801.lean#L468) · [第 9 条 · 组织开展职责核对](条文补录2801.lean#L481) · [第 10 条 · 并列义务](条文补录401.lean#L1003) · [第 11 条 · 鼓励事项](条文补录1501.lean#L642) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 15 条 · 鼓励事项](条文补录1501.lean#L656) · [第 16 条 · 鼓励事项](条文补录1501.lean#L670) · [第 18 条 · 鼓励事项](条文补录1501.lean#L684) · [第 19 条 · 鼓励事项](条文补录1501.lean#L698) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 21 条 · 鼓励事项](条文补录1501.lean#L712) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 23 条 · 周期办理](条文补录1201.lean#L637) · [第 24 条 · 义务](行为规范001.lean#L16) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 26 条 · 条件权利行使](条文补录901.lean#L337) · [第 27 条 · 条件许可行为](条文补录901.lean#L350) · [第 28 条 · 公示公开要求](条文补录2401.lean#L128) · [第 29 条 · 义务](行为规范001.lean#L20) · [第 30 条 · 推进职责核对](条文补录2801.lean#L494) · [第 31 条 · 义务](行为规范001.lean#L24) · [第 32 条 · 义务](行为规范001.lean#L28) · [第 33 条 · 明示途径核对](条文补录2701.lean#L298) · [第 34 条 · 义务](行为规范001.lean#L32) · [第 35 条 · 义务](行为规范001.lean#L36) · [第 36 条 · 加强工作](条文补录1701.lean#L493) · [第 37 条 · 义务](行为规范001.lean#L40) · [第 38 条 · 义务](行为规范001.lean#L44) · [第 40 条 · 村居委员会职责](条文补录701.lean#L118) · [第 41 条 · 可选委托、授权及邀请](条文补录3101.lean#L348) · [第 42 条 · 义务](行为规范001.lean#L48) · [第 43 条 · 办理程度核对](条文补录2501.lean#L247) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L558) · [第 46 条 · 义务](行为规范001.lean#L52) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 48 条 · 条件权利行使](条文补录901.lean#L363) · [第 49 条 · 条件许可行为](条文补录901.lean#L376) |
| [无锡市旅游业促进条例](原文/无锡市旅游业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L961) · [第 4 条 · 加强工作](条文补录1701.lean#L506) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L129) · [第 11 条 · 条件义务](条文补录401.lean#L1016) · [第 12 条 · 规划方案核对](条文补录1401.lean#L312) · [第 13 条 · 推进职责核对](条文补录2801.lean#L507) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L520) · [第 15 条 · 鼓励事项](条文补录1501.lean#L726) · [第 16 条 · 支持职责核对](条文补录2801.lean#L533) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 18 条 · 推动职责核对](条文补录2801.lean#L546) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 21 条 · 义务](行为规范002.lean#L47) · [第 23 条 · 支持事项](条文补录1501.lean#L740) · [第 24 条 · 鼓励事项](条文补录1501.lean#L754) · [第 25 条 · 鼓励事项](条文补录1501.lean#L768) · [第 26 条 · 支持事项](条文补录1501.lean#L782) · [第 28 条 · 义务](行为规范002.lean#L51) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 33 条 · 义务](行为规范002.lean#L55) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 35 条 · 义务](行为规范002.lean#L59) · [第 36 条 · 义务](行为规范002.lean#L63) · [第 37 条 · 义务](行为规范002.lean#L67) · [第 38 条 · 义务](行为规范002.lean#L71) · [第 39 条 · 义务](行为规范002.lean#L75) · [第 40 条 · 义务](行为规范002.lean#L79) · [第 41 条 · 分句条件义务](条文补录601.lean#L937) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 43 条 · 义务](行为规范002.lean#L83) · [第 44 条 · 公示公开要求](条文补录2401.lean#L141) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L796) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 48 条 · 施行日](条文补录001.lean#L1842) |
| [无锡市旅游市场条例](原文/无锡市旅游市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L978) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 5 条 · 加强工作](条文补录1701.lean#L519) · [第 6 条 · 分项义务](条文补录301.lean#L994) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 9 条 · 禁止行为](条文补录001.lean#L1855) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L950) · [第 12 条 · 分句条件义务](条文补录601.lean#L963) · [第 13 条 · 条件义务](条文补录401.lean#L1029) · [第 14 条 · 分句条件义务](条文补录601.lean#L976) · [第 15 条 · 社会公开](条文补录1201.lean#L650) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 18 条 · 禁止行为](条文补录001.lean#L1877) · [第 19 条 · 义务与禁止](条文补录601.lean#L989) · [第 23 条 · 直接负责事项](条文补录801.lean#L476) · [第 24 条 · 义务](行为规范002.lean#L90) · [第 25 条 · 义务](行为规范002.lean#L94) · [第 27 条 · 义务](行为规范002.lean#L98) · [第 28 条 · 并列义务](条文补录401.lean#L1042) · [第 30 条 · 制定文件](条文补录1601.lean#L584) · [第 31 条 · 直接负责事项](条文补录801.lean#L491) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L597) · [第 34 条 · 义务](行为规范002.lean#L102) · [第 35 条 · 分句条件禁止](条文补录601.lean#L1002) · [第 37 条 · 法律法规转致](条文补录1001.lean#L650) · [第 38 条 · 罚款区间](数值规则.lean#L437) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L663) |
| [无锡市档案管理条例](原文/无锡市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab) | 40 | [第 3 条 · 地域和事项](条文补录301.lean#L1016) · [第 4 条 · 加强工作](条文补录1701.lean#L532) · [第 5 条 · 义务](行为规范002.lean#L109) · [第 8 条 · 并列行为核对](条文补录2301.lean#L334) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 12 条 · 义务](行为规范002.lean#L113) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 14 条 · 义务](行为规范002.lean#L117) · [第 17 条 · 义务](行为规范002.lean#L121) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 24 条 · 及时办理](条文补录1201.lean#L663) · [第 25 条 · 义务](行为规范002.lean#L125) · [第 26 条 · 鼓励事项](条文补录1501.lean#L810) · [第 27 条 · 并列义务](条文补录401.lean#L1055) · [第 28 条 · 义务](行为规范002.lean#L129) · [第 29 条 · 并列行为核对](条文补录2301.lean#L348) · [第 30 条 · 分句条件义务](条文补录601.lean#L1028) · [第 31 条 · 条件许可行为](条文补录901.lean#L389) · [第 33 条 · 鼓励事项](条文补录1501.lean#L824) · [第 34 条 · 列举情形之一](条文补录301.lean#L1032) · [第 35 条 · 限期指令核对](条文补录2601.lean#L82) · [第 36 条 · 责令事项核对](条文补录2601.lean#L96) · [第 37 条 · 罚款区间](数值规则.lean#L450) · [第 38 条 · 法律法规转致](条文补录1001.lean#L676) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L689) |
| [无锡市检察举报条例](原文/无锡市检察举报条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab) | 32 | [第 4 条 · 义务](行为规范002.lean#L136) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 8 条 · 鼓励事项](条文补录1501.lean#L838) · [第 9 条 · 数量上限](条文补录101.lean#L413) · [第 11 条 · 如实提供](条文补录1201.lean#L676) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L64) · [第 18 条 · 数量上限](条文补录101.lean#L424) · [第 19 条 · 条件义务](条文补录401.lean#L1068) · [第 23 条 · 阶段禁止](条文补录501.lean#L392) · [第 32 条 · 施行日](条文补录001.lean#L1895) |
| [无锡市残疾人保护条例](原文/无锡市残疾人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985) | 61 | [第 4 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 5 条 · 义务](行为规范002.lean#L143) · [第 7 条 · 义务](行为规范002.lean#L147) · [第 8 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 9 条 · 免费办理](条文补录1201.lean#L689) · [第 11 条 · 义务](行为规范002.lean#L151) · [第 12 条 · 义务](行为规范002.lean#L155) · [第 13 条 · 加强工作](条文补录1701.lean#L545) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 15 条 · 义务](行为规范002.lean#L159) · [第 16 条 · 义务](行为规范002.lean#L163) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 18 条 · 义务](行为规范002.lean#L167) · [第 19 条 · 组织职责核对](条文补录2801.lean#L559) · [第 20 条 · 义务](行为规范002.lean#L171) · [第 22 条 · 义务](行为规范002.lean#L175) · [第 23 条 · 鼓励事项](条文补录1501.lean#L852) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L572) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 27 条 · 逐年办理](条文补录1201.lean#L702) · [第 28 条 · 义务](行为规范002.lean#L179) · [第 29 条 · 义务](行为规范002.lean#L183) · [第 30 条 · 义务](行为规范002.lean#L187) · [第 31 条 · 分句条件义务](条文补录601.lean#L1041) · [第 32 条 · 义务](行为规范002.lean#L191) · [第 33 条 · 义务](行为规范002.lean#L195) · [第 34 条 · 义务](行为规范002.lean#L199) · [第 37 条 · 逐年办理](条文补录1201.lean#L715) · [第 38 条 · 条件义务](条文补录401.lean#L1081) · [第 39 条 · 义务](行为规范002.lean#L203) · [第 40 条 · 义务](行为规范002.lean#L207) · [第 41 条 · 并列行为核对](条文补录2301.lean#L362) · [第 42 条 · 义务](行为规范002.lean#L211) · [第 43 条 · 并列行为核对](条文补录2301.lean#L376) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 46 条 · 行动优先性核对](条文补录2501.lean#L273) · [第 47 条 · 明示途径核对](条文补录2701.lean#L311) · [第 49 条 · 义务](行为规范002.lean#L215) · [第 51 条 · 比例下限](条文补录101.lean#L435) · [第 53 条 · 阶段义务](条文补录501.lean#L405) · [第 54 条 · 周期办理](条文补录1201.lean#L728) · [第 56 条 · 禁止](行为规范002.lean#L219) · [第 57 条 · 任一情形](条文补录001.lean#L1908) · [第 58 条 · 任一情形](条文补录001.lean#L1927) · [第 59 条 · 责令事项核对](条文补录2601.lean#L110) |
| [无锡市水土保持规定](原文/无锡市水土保持规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1) | 18 | [第 3 条 · 职责分工事项](条文补录801.lean#L506) · [第 6 条 · 编制文件](条文补录1601.lean#L623) · [第 7 条 · 义务](行为规范002.lean#L226) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L362) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 15 条 · 主体权利行使](条文补录901.lean#L402) · [第 16 条 · 罚款区间](条文补录001.lean#L1946) · [第 17 条 · 罚款区间](数值规则.lean#L466) · [第 18 条 · 施行日](条文补录001.lean#L1960) |
| [无锡市水环境保护条例](原文/无锡市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0) | 66 | [第 2 条 · 地域和事项](条文补录301.lean#L1051) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 7 条 · 义务](行为规范002.lean#L233) · [第 8 条 · 义务](行为规范002.lean#L237) · [第 9 条 · 义务](行为规范002.lean#L241) · [第 10 条 · 义务](行为规范002.lean#L245) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 14 条 · 规定要求核对](条文补录1401.lean#L325) · [第 15 条 · 义务](行为规范002.lean#L249) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 17 条 · 鼓励事项](条文补录1501.lean#L866) · [第 21 条 · 禁止](行为规范002.lean#L253) · [第 22 条 · 并列行为核对](条文补录2301.lean#L390) · [第 24 条 · 义务](行为规范002.lean#L257) · [第 25 条 · 义务](行为规范002.lean#L261) · [第 26 条 · 阶段义务](条文补录501.lean#L418) · [第 27 条 · 立即办理](条文补录1201.lean#L741) · [第 28 条 · 义务](行为规范002.lean#L265) · [第 29 条 · 鼓励事项](条文补录1501.lean#L880) · [第 30 条 · 分句条件义务](条文补录601.lean#L1054) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 34 条 · 并列义务](条文补录401.lean#L1094) · [第 36 条 · 并列行为核对](条文补录2301.lean#L404) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 38 条 · 会同办理](条文补录1201.lean#L754) · [第 41 条 · 分项义务](条文补录301.lean#L1067) · [第 42 条 · 并列时效核对](条文补录2301.lean#L418) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1235) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 48 条 · 组织活动](条文补录1701.lean#L558) · [第 50 条 · 并列四项任务](条文补录1101.lean#L1248) · [第 51 条 · 制定文件](条文补录1601.lean#L649) · [第 52 条 · 条件义务](条文补录401.lean#L1107) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L1067) · [第 55 条 · 并列义务](条文补录401.lean#L1120) · [第 56 条 · 义务](行为规范002.lean#L269) · [第 57 条 · 主体权利行使](条文补录901.lean#L415) · [第 58 条 · 直接负责事项](条文补录801.lean#L536) · [第 60 条 · 义务](行为规范002.lean#L273) · [第 62 条 · 法律法规转致](条文补录1001.lean#L702) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 64 条 · 罚款区间](数值规则.lean#L479) · [第 65 条 · 条件许可行为](条文补录901.lean#L428) |
| [无锡市水资源节约利用条例](原文/无锡市水资源节约利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L1086) · [第 4 条 · 加强工作](条文补录1701.lean#L571) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 7 条 · 义务](行为规范002.lean#L280) · [第 10 条 · 工作日数余量](条文补录001.lean#L1973) · [第 11 条 · 条件义务](条文补录401.lean#L1133) · [第 12 条 · 阶段义务](条文补录501.lean#L431) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 14 条 · 条件禁止](条文补录401.lean#L1146) · [第 15 条 · 条件义务](条文补录401.lean#L1159) · [第 19 条 · 义务](行为规范002.lean#L284) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 21 条 · 加强工作](条文补录1701.lean#L584) · [第 22 条 · 主体许可行为](条文补录901.lean#L441) · [第 23 条 · 义务](行为规范002.lean#L288) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 27 条 · 条件义务](条文补录401.lean#L1172) · [第 28 条 · 明示途径核对](条文补录2701.lean#L324) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 30 条 · 并列行为核对](条文补录2301.lean#L432) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 32 条 · 周期办理](条文补录1201.lean#L767) · [第 33 条 · 日数余量](条文补录001.lean#L1987) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 35 条 · 法律法规转致](条文补录1001.lean#L728) · [第 36 条 · 罚款区间](条文补录001.lean#L2000) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L741) · [38](施行日期.lean#L1) |
| [无锡市河道管理条例](原文/无锡市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802) | 50 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 4 条 · 加强工作](条文补录1701.lean#L597) · [第 5 条 · 职责分工事项](条文补录801.lean#L551) · [第 8 条 · 主体权利行使](条文补录901.lean#L454) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L894) · [第 10 条 · 义务](行为规范002.lean#L295) · [第 11 条 · 分句条件义务](条文补录601.lean#L1080) · [第 12 条 · 义务](行为规范002.lean#L299) · [第 13 条 · 加强工作](条文补录1701.lean#L610) · [第 14 条 · 规划方案核对](条文补录1401.lean#L338) · [第 15 条 · 义务](行为规范002.lean#L303) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 17 条 · 组织实施主体](条文补录2201.lean#L233) · [第 18 条 · 义务](行为规范002.lean#L307) · [第 19 条 · 义务](行为规范002.lean#L311) · [第 23 条 · 统筹职责核对](条文补录2801.lean#L585) · [第 24 条 · 义务](行为规范002.lean#L315) · [第 25 条 · 并列义务](条文补录401.lean#L1185) · [第 26 条 · 组织实施主体](条文补录2201.lean#L246) · [第 27 条 · 义务](行为规范002.lean#L319) · [第 28 条 · 阶段义务](条文补录501.lean#L444) · [第 32 条 · 条件义务](条文补录401.lean#L1198) · [第 33 条 · 条件义务](条文补录401.lean#L1211) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 35 条 · 标准规范核对](条文补录1401.lean#L351) · [第 37 条 · 标准规范核对](条文补录1401.lean#L364) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 39 条 · 条件义务](条文补录401.lean#L1224) · [第 41 条 · 加强工作](条文补录1701.lean#L623) · [第 42 条 · 规划方案核对](条文补录1401.lean#L377) · [第 43 条 · 规定要求核对](条文补录1401.lean#L390) · [第 44 条 · 规划方案核对](条文补录1401.lean#L403) · [第 46 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 47 条 · 罚款区间](条文补录001.lean#L2013) · [第 48 条 · 罚款区间](数值规则.lean#L492) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 50 条 · 施行日](条文补录001.lean#L2027) |
| [无锡市测绘管理条例](原文/无锡市测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc) | 43 | [第 3 条 · 加强工作](条文补录1701.lean#L636) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 7 条 · 直接负责事项](条文补录801.lean#L566) · [第 8 条 · 会同办理](条文补录1201.lean#L780) · [第 9 条 · 会同办理](条文补录1201.lean#L793) · [第 10 条 · 标准规范核对](条文补录1401.lean#L416) · [第 12 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 13 条 · 条件义务](条文补录401.lean#L1237) · [第 14 条 · 期限余量](数值规则.lean#L505) · [第 17 条 · 禁止](行为规范002.lean#L326) · [第 18 条 · 普遍禁止](条文补录701.lean#L131) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 20 条 · 义务](行为规范002.lean#L330) · [第 22 条 · 工作日数余量](条文补录001.lean#L2040) · [第 25 条 · 义务](行为规范002.lean#L334) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 27 条 · 义务](行为规范002.lean#L338) · [第 28 条 · 义务](行为规范002.lean#L342) · [第 31 条 · 义务](行为规范002.lean#L346) · [第 32 条 · 义务](行为规范002.lean#L350) · [第 33 条 · 列举情形之一](条文补录301.lean#L1104) · [第 34 条 · 职责分工事项](条文补录801.lean#L581) · [第 35 条 · 日数余量](条文补录001.lean#L2053) · [第 37 条 · 条件义务](条文补录401.lean#L1250) · [第 38 条 · 法律法规转致](条文补录1001.lean#L767) · [第 39 条 · 罚款区间](条文补录001.lean#L2068) · [第 40 条 · 罚款区间](条文补录001.lean#L2081) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L780) |
| [无锡市海绵城市建设管理条例](原文/无锡市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L1124) · [第 4 条 · 加强工作](条文补录1701.lean#L649) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1287) · [第 10 条 · 分句条件义务](条文补录601.lean#L1119) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 12 条 · 义务](行为规范002.lean#L357) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 15 条 · 阶段义务](条文补录501.lean#L457) · [第 16 条 · 阶段义务](条文补录501.lean#L470) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 18 条 · 阶段义务](条文补录501.lean#L483) · [第 21 条 · 两项禁止](条文补录601.lean#L1145) · [第 24 条 · 阶段义务](条文补录501.lean#L496) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L376) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 28 条 · 并列义务](条文补录401.lean#L1263) · [第 29 条 · 明确事项核对](条文补录3001.lean#L77) · [第 30 条 · 禁止](行为规范002.lean#L361) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 34 条 · 并列三项任务](条文补录1101.lean#L1313) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 39 条 · 法律法规转致](条文补录1001.lean#L793) · [第 40 条 · 罚款区间](数值规则.lean#L519) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 43 条 · 施行日](条文补录001.lean#L2094) |
| [无锡市消防条例](原文/无锡市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L1142) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 7 条 · 义务](行为规范002.lean#L368) · [第 8 条 · 义务](行为规范002.lean#L372) · [第 11 条 · 分项义务](条文补录301.lean#L1158) · [第 17 条 · 并列六项任务](条文补录1101.lean#L1326) · [第 18 条 · 分项义务](条文补录301.lean#L1185) · [第 19 条 · 分项义务](条文补录301.lean#L1204) · [第 20 条 · 义务](行为规范002.lean#L376) · [第 21 条 · 分句条件义务](条文补录601.lean#L1158) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 23 条 · 条件义务](条文补录401.lean#L1276) · [第 24 条 · 鼓励事项](条文补录1501.lean#L908) · [第 25 条 · 两项禁止](条文补录601.lean#L1171) · [第 26 条 · 周期办理](条文补录1201.lean#L806) · [第 29 条 · 规定要求核对](条文补录1401.lean#L429) · [第 30 条 · 规定要求核对](条文补录1401.lean#L442) · [第 31 条 · 条件义务](条文补录401.lean#L1289) · [第 32 条 · 义务](行为规范002.lean#L380) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 39 条 · 可选办理方式](条文补录3101.lean#L390) · [第 40 条 · 并列义务](条文补录401.lean#L1302) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 42 条 · 数量下限](条文补录101.lean#L448) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 44 条 · 标准规范核对](条文补录1401.lean#L455) · [第 45 条 · 并列三项任务](条文补录1101.lean#L1352) · [第 47 条 · 义务](行为规范002.lean#L384) · [第 48 条 · 阶段义务](条文补录501.lean#L509) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L701) · [第 50 条 · 条件义务](条文补录401.lean#L1315) · [第 52 条 · 可选委托、授权及邀请](条文补录3101.lean#L404) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 54 条 · 法律法规转致](条文补录1001.lean#L819) · [第 55 条 · 罚款区间](条文补录001.lean#L2107) · [第 56 条 · 罚款区间](条文补录001.lean#L2120) · [第 57 条 · 罚款区间](数值规则.lean#L532) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 59 条 · 施行日](条文补录001.lean#L2134) |
| [无锡市湿地保护条例](原文/无锡市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a) | 56 | [第 2 条 · 地域和事项](条文补录301.lean#L1224) · [第 5 条 · 加强工作](条文补录1701.lean#L662) · [第 7 条 · 直接负责事项](条文补录801.lean#L611) · [第 8 条 · 义务](行为规范002.lean#L391) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1365) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 11 条 · 并列行为核对](条文补录2301.lean#L446) · [第 12 条 · 条件义务](条文补录401.lean#L1328) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L494) · [第 15 条 · 明确事项核对](条文补录3001.lean#L90) · [第 21 条 · 办理程度核对](条文补录2501.lean#L351) · [第 24 条 · 制定编制主体](条文补录2201.lean#L259) · [第 25 条 · 义务](行为规范002.lean#L395) · [第 26 条 · 标准规范核对](条文补录1401.lean#L468) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1391) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 32 条 · 禁止行为](条文补录001.lean#L2147) · [第 33 条 · 禁止行为](条文补录001.lean#L2164) · [第 35 条 · 统筹协调职责核对](条文补录2801.lean#L598) · [第 36 条 · 条件义务](条文补录401.lean#L1341) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 39 条 · 阶段义务](条文补录501.lean#L522) · [第 40 条 · 工作日数余量](条文补录001.lean#L2185) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L714) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 43 条 · 职责分工事项](条文补录801.lean#L626) · [第 44 条 · 义务](行为规范002.lean#L399) · [第 45 条 · 义务](行为规范002.lean#L403) · [第 46 条 · 义务](行为规范002.lean#L407) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 48 条 · 并列义务](条文补录401.lean#L1354) · [第 49 条 · 法律法规转致](条文补录1001.lean#L845) · [第 50 条 · 罚款区间](条文补录001.lean#L2200) · [第 51 条 · 责令事项核对](条文补录2601.lean#L124) · [第 52 条 · 罚款区间](条文补录001.lean#L2213) · [第 53 条 · 罚款区间](数值规则.lean#L545) · [第 54 条 · 罚款区间](条文补录001.lean#L2226) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L858) |
| [无锡市燃气管理条例](原文/无锡市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139) | 65 | [第 3 条 · 并列原则核对](条文补录1401.lean#L481) · [第 4 条 · 加强工作](条文补录1701.lean#L675) · [第 5 条 · 直接负责事项](条文补录801.lean#L641) · [第 6 条 · 义务](行为规范002.lean#L414) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L535) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L727) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L181) · [第 14 条 · 规定要求核对](条文补录1401.lean#L494) · [第 17 条 · 期限余量](数值规则.lean#L558) · [第 18 条 · 义务](行为规范002.lean#L418) · [第 19 条 · 办理管理主体](条文补录2201.lean#L272) · [第 20 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 21 条 · 全部条件](条文补录001.lean#L2239) · [第 22 条 · 清单义务适用](条文补录2001.lean#L69) · [第 23 条 · 义务](行为规范002.lean#L422) · [第 24 条 · 禁止行为](条文补录001.lean#L2257) · [第 28 条 · 条件义务](条文补录401.lean#L1367) · [第 29 条 · 义务](行为规范002.lean#L426) · [第 30 条 · 义务](行为规范002.lean#L430) · [第 31 条 · 鼓励事项](条文补录1501.lean#L922) · [第 34 条 · 禁止行为](条文补录001.lean#L2280) · [第 36 条 · 并列义务](条文补录401.lean#L1380) · [第 37 条 · 分项义务](条文补录301.lean#L1240) · [第 38 条 · 分句条件义务](条文补录601.lean#L1184) · [第 39 条 · 日数余量](条文补录001.lean#L2304) · [第 41 条 · 义务](行为规范002.lean#L434) · [第 42 条 · 工作日数余量](条文补录001.lean#L2318) · [第 43 条 · 阶段义务](条文补录501.lean#L548) · [第 44 条 · 协助职责核对](条文补录2801.lean#L611) · [第 45 条 · 并列行为核对](条文补录2301.lean#L460) · [第 46 条 · 义务](行为规范002.lean#L438) · [第 47 条 · 立即办理](条文补录1201.lean#L832) · [第 48 条 · 义务](行为规范002.lean#L442) · [第 49 条 · 义务](行为规范002.lean#L446) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1443) · [第 51 条 · 并列义务](条文补录401.lean#L1393) · [第 52 条 · 义务](行为规范002.lean#L450) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 55 条 · 义务](行为规范002.lean#L454) · [第 56 条 · 条件义务](条文补录401.lean#L1406) · [第 59 条 · 日数余量](条文补录001.lean#L2332) · [第 60 条 · 法律法规转致](条文补录1001.lean#L871) · [第 61 条 · 罚款区间](条文补录001.lean#L2346) · [第 62 条 · 罚款区间](条文补录001.lean#L2360) · [第 63 条 · 罚款区间](条文补录001.lean#L2377) · [第 64 条 · 罚款区间](条文补录001.lean#L2390) · [第 65 条 · 施行日](条文补录001.lean#L2403) |
| [无锡市物业管理条例](原文/无锡市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d) | 72 | [第 2 条 · 地域和事项](条文补录301.lean#L1259) · [第 3 条 · 并列五项任务](条文补录1101.lean#L1456) · [第 4 条 · 职责分工事项](条文补录801.lean#L656) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1469) · [第 6 条 · 并列行为核对](条文补录2301.lean#L474) · [第 7 条 · 义务](行为规范002.lean#L461) · [第 8 条 · 日数余量](条文补录001.lean#L2416) · [第 9 条 · 分句条件义务](条文补录601.lean#L1197) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 11 条 · 期限余量](数值规则.lean#L571) · [第 12 条 · 义务](行为规范002.lean#L465) · [第 13 条 · 义务](行为规范002.lean#L469) · [第 15 条 · 书面方式](条文补录1201.lean#L845) · [第 16 条 · 日数余量](条文补录001.lean#L2431) · [第 17 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 19 条 · 比例下限](条文补录101.lean#L460) · [第 20 条 · 日数余量](条文补录001.lean#L2445) · [第 21 条 · 义务](行为规范002.lean#L473) · [第 22 条 · 数量上限](条文补录101.lean#L475) · [第 26 条 · 义务](行为规范002.lean#L477) · [第 27 条 · 阶段义务](条文补录501.lean#L561) · [第 28 条 · 阶段禁止](条文补录501.lean#L574) · [第 29 条 · 分句条件义务](条文补录601.lean#L1210) · [第 30 条 · 阶段义务](条文补录501.lean#L587) · [第 31 条 · 并列义务](条文补录401.lean#L1419) · [第 32 条 · 条件义务](条文补录401.lean#L1432) · [第 33 条 · 登记备案要求](条文补录2401.lean#L154) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 37 条 · 日数余量](条文补录001.lean#L2459) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1223) · [第 39 条 · 条件义务](条文补录401.lean#L1445) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 44 条 · 义务](行为规范002.lean#L481) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L624) · [第 46 条 · 义务](行为规范002.lean#L485) · [第 47 条 · 擅自行为限制](条文补录1301.lean#L507) · [第 48 条 · 数量上限](条文补录101.lean#L487) · [第 50 条 · 直接负责事项](条文补录801.lean#L671) · [第 51 条 · 义务](行为规范002.lean#L489) · [第 54 条 · 公示公开要求](条文补录2401.lean#L167) · [第 58 条 · 分句条件义务](条文补录601.lean#L1236) · [第 59 条 · 职责分工事项](条文补录801.lean#L686) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 64 条 · 组织实施主体](条文补录2201.lean#L285) · [第 66 条 · 罚款区间](条文补录001.lean#L2474) · [第 67 条 · 罚款区间](条文补录001.lean#L2487) · [第 68 条 · 罚款区间](条文补录001.lean#L2500) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 71 条 · 义务](行为规范002.lean#L493) |
| [无锡市献血条例](原文/无锡市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L1275) · [第 4 条 · 加强工作](条文补录1701.lean#L688) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 6 条 · 鼓励事项](条文补录1501.lean#L936) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L364) · [第 8 条 · 阶段义务](条文补录501.lean#L600) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 13 条 · 义务](行为规范001.lean#L59) · [第 14 条 · 义务](行为规范001.lean#L63) · [第 17 条 · 鼓励事项](条文补录1501.lean#L950) · [第 18 条 · 分项义务](条文补录301.lean#L1291) · [第 21 条 · 并列方式核对](条文补录2301.lean#L488) · [第 25 条 · 及时办理](条文补录1201.lean#L858) · [第 28 条 · 并列原则核对](条文补录1401.lean#L507) · [第 32 条 · 鼓励事项](条文补录1501.lean#L964) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 38 条 · 条件许可行为](条文补录901.lean#L467) · [第 39 条 · 法律法规转致](条文补录1001.lean#L897) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L910) |
| [无锡市生态补偿条例](原文/无锡市生态补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L1312) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1495) · [第 5 条 · 直接负责事项](条文补录801.lean#L701) · [第 8 条 · 鼓励事项](条文补录1501.lean#L978) · [第 9 条 · 制定编制主体](条文补录2201.lean#L298) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 12 条 · 义务](行为规范002.lean#L500) · [第 14 条 · 义务](行为规范002.lean#L504) · [第 15 条 · 条件禁止](条文补录401.lean#L1458) · [第 16 条 · 期限余量](数值规则.lean#L585) · [第 17 条 · 工作日数余量](条文补录001.lean#L2515) · [第 18 条 · 义务与禁止](条文补录601.lean#L1249) · [第 19 条 · 义务](行为规范002.lean#L508) · [第 20 条 · 义务](行为规范002.lean#L512) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 22 条 · 并列义务](条文补录401.lean#L1471) · [第 23 条 · 分句条件义务](条文补录601.lean#L1262) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L936) |
| [无锡市生活垃圾分类管理条例](原文/无锡市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1) | 63 | [第 2 条 · 地域和事项](条文补录301.lean#L1329) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 6 条 · 直接负责事项](条文补录801.lean#L716) · [第 8 条 · 许可条件与方式](条文补录2101.lean#L194) · [第 9 条 · 鼓励事项](条文补录1501.lean#L992) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 13 条 · 条件义务](条文补录401.lean#L1484) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L1275) · [第 15 条 · 两项禁止](条文补录601.lean#L1288) · [第 18 条 · 义务](行为规范002.lean#L519) · [第 19 条 · 普遍义务](条文补录701.lean#L144) · [第 21 条 · 分项义务](条文补录301.lean#L1347) · [第 22 条 · 各级职责](条文补录701.lean#L157) · [第 28 条 · 办理程度核对](条文补录2501.lean#L377) · [第 29 条 · 分项义务](条文补录301.lean#L1368) · [第 30 条 · 义务](行为规范002.lean#L523) · [第 32 条 · 义务](行为规范002.lean#L527) · [第 34 条 · 分句条件义务](条文补录601.lean#L1301) · [第 37 条 · 义务](行为规范002.lean#L531) · [第 38 条 · 并列三项任务](条文补录1101.lean#L1508) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 40 条 · 办理程度核对](条文补录2501.lean#L390) · [第 41 条 · 义务](行为规范002.lean#L535) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 45 条 · 组织开展职责核对](条文补录2801.lean#L637) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L831) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 48 条 · 义务](行为规范002.lean#L539) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1534) · [第 52 条 · 并列义务](条文补录401.lean#L1497) · [第 53 条 · 义务](行为规范002.lean#L543) · [第 55 条 · 法律法规转致](条文补录1001.lean#L949) · [第 56 条 · 罚款区间](条文补录001.lean#L2529) · [第 57 条 · 罚款区间](条文补录002.lean#L14) · [第 58 条 · 罚款区间](数值规则.lean#L600) · [第 59 条 · 任一情形](条文补录002.lean#L29) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L962) |
| [无锡市电梯安全管理条例](原文/无锡市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661) | 65 | [第 2 条 · 地域和事项](条文补录301.lean#L1390) · [第 3 条 · 加强工作](条文补录1701.lean#L701) · [第 4 条 · 直接负责事项](条文补录801.lean#L731) · [第 5 条 · 规定要求核对](条文补录1401.lean#L520) · [第 6 条 · 义务](行为规范002.lean#L550) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 9 条 · 义务](行为规范002.lean#L554) · [第 10 条 · 条件义务](条文补录401.lean#L1510) · [第 11 条 · 数量下限](条文补录101.lean#L501) · [第 12 条 · 清单义务适用](条文补录2001.lean#L83) · [第 14 条 · 阶段义务](条文补录501.lean#L613) · [第 15 条 · 阶段义务](条文补录501.lean#L626) · [第 16 条 · 数量下限](条文补录101.lean#L513) · [第 20 条 · 规定要求核对](条文补录1401.lean#L533) · [第 22 条 · 期限余量](数值规则.lean#L613) · [第 23 条 · 分句条件义务](条文补录601.lean#L1314) · [第 24 条 · 并列义务](条文补录401.lean#L1523) · [第 25 条 · 条件禁止](条文补录401.lean#L1536) · [第 26 条 · 列举情形之一](条文补录301.lean#L1407) · [第 27 条 · 日数余量](条文补录002.lean#L46) · [第 29 条 · 条件许可行为](条文补录901.lean#L480) · [第 31 条 · 日数余量](条文补录002.lean#L60) · [第 32 条 · 数量下限](条文补录101.lean#L525) · [第 33 条 · 须事先取得同意](条文补录1301.lean#L520) · [第 34 条 · 任一情形](条文补录002.lean#L73) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 37 条 · 并列行为核对](条文补录2301.lean#L502) · [第 38 条 · 分句条件义务](条文补录601.lean#L1327) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 40 条 · 义务](行为规范002.lean#L558) · [第 41 条 · 制定文件](条文补录1601.lean#L857) · [第 42 条 · 义务](行为规范002.lean#L562) · [第 44 条 · 立即办理](条文补录1201.lean#L871) · [第 45 条 · 条件义务](条文补录401.lean#L1549) · [第 46 条 · 义务](行为规范002.lean#L566) · [第 48 条 · 义务](行为规范002.lean#L570) · [第 49 条 · 义务](行为规范002.lean#L574) · [第 50 条 · 并列三项任务](条文补录1101.lean#L1547) · [第 51 条 · 义务](行为规范002.lean#L578) · [第 53 条 · 义务](行为规范002.lean#L582) · [第 54 条 · 法律法规转致](条文补录1001.lean#L975) · [第 55 条 · 罚款区间](条文补录002.lean#L90) · [第 56 条 · 罚款区间](条文补录002.lean#L103) · [第 57 条 · 罚款区间](条文补录002.lean#L116) · [第 58 条 · 罚款区间](条文补录002.lean#L129) · [第 59 条 · 罚款区间](条文补录002.lean#L143) · [第 60 条 · 罚款区间](条文补录002.lean#L156) · [第 61 条 · 罚款区间](条文补录002.lean#L169) · [第 62 条 · 罚款区间](条文补录002.lean#L182) · [第 63 条 · 罚款区间](条文补录002.lean#L195) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L988) |
| [无锡市知识产权促进和保护条例](原文/无锡市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L1427) · [第 4 条 · 加强工作](条文补录1701.lean#L714) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 9 条 · 义务](行为规范002.lean#L589) · [第 12 条 · 义务](行为规范002.lean#L593) · [第 13 条 · 义务](行为规范002.lean#L597) · [第 14 条 · 义务](行为规范002.lean#L601) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1599) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1612) · [第 22 条 · 义务](行为规范002.lean#L605) · [第 23 条 · 义务](行为规范002.lean#L609) · [第 24 条 · 义务](行为规范002.lean#L613) · [第 25 条 · 义务](行为规范002.lean#L617) · [第 26 条 · 义务](行为规范002.lean#L621) · [第 27 条 · 直接负责事项](条文补录801.lean#L746) · [第 28 条 · 义务](行为规范002.lean#L625) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 30 条 · 义务](行为规范002.lean#L629) · [第 31 条 · 义务](行为规范002.lean#L633) · [第 33 条 · 义务](行为规范002.lean#L637) · [第 34 条 · 义务](行为规范002.lean#L641) · [第 35 条 · 义务](行为规范002.lean#L645) · [第 36 条 · 义务](行为规范002.lean#L649) · [第 37 条 · 义务](行为规范002.lean#L653) · [第 38 条 · 义务](行为规范002.lean#L657) · [第 39 条 · 义务](行为规范002.lean#L661) · [第 40 条 · 义务](行为规范002.lean#L665) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 43 条 · 义务](行为规范002.lean#L669) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 45 条 · 施行日](条文补录002.lean#L208) |
| [无锡市社会医疗机构管理条例](原文/无锡市社会医疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2) | 38 | [第 3 条 · 义务](行为规范001.lean#L70) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 并列义务](条文补录401.lean#L1562) · [第 7 条 · 义务](行为规范001.lean#L74) · [第 8 条 · 分项义务](条文补录301.lean#L1444) · [第 9 条 · 条件禁止](条文补录401.lean#L1575) · [第 10 条 · 条件义务](条文补录401.lean#L1588) · [第 15 条 · 禁止](行为规范001.lean#L78) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 17 条 · 义务](行为规范001.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L86) · [第 22 条 · 列举情形之一](条文补录301.lean#L1465) · [第 23 条 · 义务](行为规范001.lean#L90) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 29 条 · 法律法规转致](条文补录1001.lean#L1001) · [第 30 条 · 倍数罚款](条文补录101.lean#L545) · [第 31 条 · 罚款上限](条文补录101.lean#L559) · [第 32 条 · 罚款上限](条文补录101.lean#L570) · [第 33 条 · 倍数罚款](条文补录101.lean#L581) · [第 34 条 · 责令事项核对](条文补录2601.lean#L138) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1014) |
| [无锡市社会治理促进条例](原文/无锡市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b) | 75 | [第 2 条 · 地域和事项](条文补录301.lean#L1488) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L883) · [第 5 条 · 职责分工事项](条文补录801.lean#L776) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 8 条 · 义务](行为规范001.lean#L97) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1638) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 13 条 · 组织活动](条文补录1701.lean#L727) · [第 14 条 · 义务](行为规范001.lean#L101) · [第 17 条 · 条件权利行使](条文补录901.lean#L493) · [第 18 条 · 义务](行为规范001.lean#L105) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 21 条 · 直接负责事项](条文补录801.lean#L791) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 23 条 · 两项禁止](条文补录601.lean#L1353) · [第 25 条 · 义务](行为规范001.lean#L109) · [第 27 条 · 义务](行为规范001.lean#L113) · [第 28 条 · 义务](行为规范001.lean#L117) · [第 30 条 · 并列义务](条文补录401.lean#L1601) · [第 31 条 · 会同办理](条文补录1201.lean#L884) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 35 条 · 义务](行为规范001.lean#L121) · [第 37 条 · 听取职责核对](条文补录2801.lean#L650) · [第 38 条 · 义务](行为规范001.lean#L125) · [第 39 条 · 义务](行为规范001.lean#L129) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 41 条 · 义务](行为规范001.lean#L133) · [第 42 条 · 分句条件义务](条文补录601.lean#L1366) · [第 46 条 · 组织开展职责核对](条文补录2801.lean#L663) · [第 48 条 · 条件义务](条文补录401.lean#L1614) · [第 49 条 · 并列义务](条文补录401.lean#L1627) · [第 50 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 51 条 · 并列义务](条文补录401.lean#L1640) · [第 52 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 53 条 · 引导职责核对](条文补录2801.lean#L689) · [第 55 条 · 擅自行为限制](条文补录1301.lean#L546) · [第 56 条 · 并列两项任务](条文补录1101.lean#L1690) · [第 57 条 · 义务](行为规范001.lean#L137) · [第 59 条 · 义务](行为规范001.lean#L141) · [第 61 条 · 义务](行为规范001.lean#L145) · [第 62 条 · 加强工作力度核对](条文补录2801.lean#L702) · [第 64 条 · 依指定依据办理](条文补录1201.lean#L897) · [第 66 条 · 根据实际情况办理](条文补录1801.lean#L493) · [第 67 条 · 加强工作](条文补录1701.lean#L740) · [第 68 条 · 义务](行为规范001.lean#L149) · [第 70 条 · 义务](行为规范001.lean#L153) · [第 71 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 72 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 73 条 · 义务](行为规范001.lean#L157) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L1027) |
| [无锡市社区戒毒康复条例](原文/无锡市社区戒毒康复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b) | 39 | [第 4 条 · 办理程度核对](条文补录2501.lean#L442) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 11 条 · 义务](行为规范002.lean#L676) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 17 条 · 期限余量](数值规则.lean#L627) · [第 18 条 · 阶段义务](条文补录501.lean#L639) · [第 20 条 · 义务](行为规范002.lean#L680) · [第 21 条 · 义务](行为规范002.lean#L684) · [第 22 条 · 及时办理](条文补录1201.lean#L910) · [第 25 条 · 条件义务](条文补录401.lean#L1653) · [第 26 条 · 义务](行为规范002.lean#L688) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 32 条 · 义务](行为规范002.lean#L692) · [第 33 条 · 义务](行为规范002.lean#L696) · [第 34 条 · 义务](行为规范002.lean#L700) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 38 条 · 任一情形](条文补录002.lean#L221) |
| [无锡市禁止燃放烟花爆竹条例](原文/无锡市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5) | 16 | [第 4 条 · 直接负责事项](条文补录801.lean#L821) · [第 8 条 · 分项义务](条文补录301.lean#L1504) · [第 10 条 · 分句条件义务](条文补录601.lean#L1392) · [第 11 条 · 法律法规转致](条文补录1001.lean#L1040) · [第 12 条 · 罚款区间](数值规则.lean#L641) · [第 13 条 · 罚款区间](条文补录002.lean#L237) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L1053) |
| [无锡市科技创新促进条例](原文/无锡市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0) | 74 | [第 4 条 · 并列四项任务](条文补录1101.lean#L1703) · [第 6 条 · 义务](行为规范001.lean#L164) · [第 7 条 · 直接负责事项](条文补录801.lean#L836) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 9 条 · 义务](行为规范001.lean#L168) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L922) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L935) · [第 18 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1716) · [第 21 条 · 义务](行为规范001.lean#L172) · [第 25 条 · 主体许可行为](条文补录901.lean#L506) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1729) · [第 29 条 · 并列依据核对](条文补录2301.lean#L516) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1742) · [第 31 条 · 支持事项](条文补录1501.lean#L1118) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1755) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 36 条 · 阶段义务](条文补录501.lean#L652) · [第 37 条 · 支持事项](条文补录1501.lean#L1146) · [第 38 条 · 健全或完善事项](条文补录1601.lean#L948) · [第 40 条 · 并列三项任务](条文补录1101.lean#L1768) · [第 41 条 · 义务](行为规范001.lean#L176) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1781) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 45 条 · 加强工作](条文补录1701.lean#L753) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 47 条 · 支持事项](条文补录1501.lean#L1160) · [第 48 条 · 并列两项任务](条文补录1101.lean#L1794) · [第 49 条 · 并列三项任务](条文补录1101.lean#L1807) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 51 条 · 会同办理](条文补录1201.lean#L923) · [第 52 条 · 支持事项](条文补录1501.lean#L1174) · [第 53 条 · 支持事项](条文补录1501.lean#L1188) · [第 54 条 · 并列三项任务](条文补录1101.lean#L1820) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 56 条 · 并列五项任务](条文补录1102.lean#L13) · [第 58 条 · 并列三项任务](条文补录1102.lean#L26) · [第 60 条 · 根据实际情况办理](条文补录1801.lean#L519) · [第 61 条 · 支持事项](条文补录1501.lean#L1202) · [第 62 条 · 支持事项](条文补录1501.lean#L1216) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 65 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 66 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 67 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 70 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 72 条 · 义务](行为规范001.lean#L180) · [第 73 条 · 义务](行为规范001.lean#L184) |
| [无锡市精神卫生条例](原文/无锡市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L1524) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1000) · [第 5 条 · 职责分工事项](条文补录801.lean#L851) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L1013) · [第 8 条 · 组织开展活动](条文补录1701.lean#L766) · [第 12 条 · 义务](行为规范002.lean#L707) · [第 13 条 · 义务](行为规范002.lean#L711) · [第 14 条 · 义务](行为规范002.lean#L715) · [第 15 条 · 义务](行为规范002.lean#L719) · [第 17 条 · 义务](行为规范002.lean#L723) · [第 18 条 · 全部条件](条文补录002.lean#L250) · [第 19 条 · 分项义务](条文补录301.lean#L1540) · [第 20 条 · 义务](行为规范002.lean#L727) · [第 21 条 · 并列原则核对](条文补录1401.lean#L546) · [第 24 条 · 条件义务](条文补录401.lean#L1666) · [第 25 条 · 主体许可行为](条文补录901.lean#L519) · [第 26 条 · 条件义务](条文补录401.lean#L1679) · [第 27 条 · 义务](行为规范002.lean#L731) · [第 28 条 · 义务](行为规范002.lean#L735) · [第 30 条 · 并列三项任务](条文补录1102.lean#L39) · [第 31 条 · 义务](行为规范002.lean#L739) · [第 33 条 · 组织职责核对](条文补录2801.lean#L715) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L1026) · [第 36 条 · 并列三项任务](条文补录1102.lean#L52) · [第 37 条 · 并列四项任务](条文补录1102.lean#L65) · [第 42 条 · 法律法规转致](条文补录1001.lean#L1066) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 45 条 · 施行日](条文补录002.lean#L267) |
| [无锡市职业教育条例](原文/无锡市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9) | 48 | [第 6 条 · 直接负责事项](条文补录801.lean#L866) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 10 条 · 义务](行为规范002.lean#L746) · [第 11 条 · 支持事项](条文补录1501.lean#L1286) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 13 条 · 支持事项](条文补录1501.lean#L1300) · [第 15 条 · 义务](行为规范002.lean#L750) · [第 16 条 · 义务](行为规范002.lean#L754) · [第 17 条 · 支持事项](条文补录1501.lean#L1314) · [第 18 条 · 义务](行为规范002.lean#L758) · [第 19 条 · 并列两项任务](条文补录1102.lean#L78) · [第 20 条 · 加强工作](条文补录1701.lean#L779) · [第 21 条 · 义务](行为规范002.lean#L762) · [第 22 条 · 并列三项任务](条文补录1102.lean#L91) · [第 23 条 · 支持职责核对](条文补录2801.lean#L728) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 31 条 · 各级职责](条文补录701.lean#L170) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 33 条 · 义务](行为规范002.lean#L766) · [第 34 条 · 义务](行为规范002.lean#L770) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 38 条 · 并列义务](条文补录401.lean#L1692) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L1078) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 48 条 · 施行日](条文补录002.lean#L280) |
| [无锡市蔬菜基地条例](原文/无锡市蔬菜基地条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65) | 37 | [第 4 条 · 义务](行为规范002.lean#L777) · [第 7 条 · 义务](行为规范002.lean#L781) · [第 8 条 · 并列义务](条文补录401.lean#L1705) · [第 9 条 · 义务](行为规范002.lean#L785) · [第 11 条 · 义务](行为规范002.lean#L789) · [第 12 条 · 各级职责](条文补录701.lean#L183) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 14 条 · 义务](行为规范002.lean#L793) · [第 15 条 · 义务](行为规范002.lean#L797) · [第 16 条 · 义务](行为规范002.lean#L801) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 20 条 · 义务](行为规范002.lean#L805) · [第 21 条 · 明确事项核对](条文补录3001.lean#L103) · [第 22 条 · 禁止行为](条文补录002.lean#L293) · [第 23 条 · 禁止](行为规范002.lean#L809) · [第 25 条 · 办理程度核对](条文补录2501.lean#L455) · [第 29 条 · 并列义务](条文补录401.lean#L1718) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 31 条 · 罚款区间](条文补录002.lean#L311) · [第 32 条 · 罚款区间](条文补录002.lean#L324) · [第 33 条 · 罚款区间](条文补录002.lean#L337) · [第 34 条 · 罚款区间](数值规则.lean#L654) · [第 35 条 · 法律法规转致](条文补录1001.lean#L1118) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1131) |
| [无锡市蠡湖景区条例](原文/无锡市蠡湖景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4) | 37 | [第 3 条 · 并列原则核对](条文补录1401.lean#L559) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 5 条 · 分项义务](条文补录301.lean#L1562) · [第 7 条 · 会同办理](条文补录1201.lean#L962) · [第 8 条 · 明确事项核对](条文补录3001.lean#L116) · [第 10 条 · 登记备案要求](条文补录2401.lean#L180) · [第 11 条 · 并列行为核对](条文补录2301.lean#L530) · [第 12 条 · 条件禁止](条文补录401.lean#L1731) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1405) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 15 条 · 义务](行为规范002.lean#L816) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 17 条 · 义务](行为规范002.lean#L820) · [第 19 条 · 义务](行为规范002.lean#L824) · [第 21 条 · 分项禁止](条文补录301.lean#L1584) · [第 23 条 · 义务](行为规范002.lean#L828) · [第 24 条 · 明示途径核对](条文补录2701.lean#L428) · [第 25 条 · 义务](行为规范002.lean#L832) · [第 26 条 · 及时办理](条文补录1201.lean#L975) · [第 27 条 · 义务](行为规范002.lean#L836) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 31 条 · 罚款区间](数值规则.lean#L667) · [第 32 条 · 任一情形](条文补录002.lean#L350) · [第 34 条 · 法律法规转致](条文补录1001.lean#L1144) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1157) |
| [无锡市车联网发展促进条例](原文/无锡市车联网发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L1609) · [第 4 条 · 义务](行为规范001.lean#L191) · [第 5 条 · 直接负责事项](条文补录801.lean#L881) · [第 6 条 · 义务](行为规范001.lean#L195) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 8 条 · 义务](行为规范001.lean#L199) · [第 9 条 · 义务](行为规范001.lean#L203) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L468) · [第 11 条 · 推进职责核对](条文补录2801.lean#L741) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 18 条 · 制定编制主体](条文补录2201.lean#L311) · [第 19 条 · 支持事项](条文补录1501.lean#L1370) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 21 条 · 并列三项任务](条文补录1102.lean#L104) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 24 条 · 并列三项任务](条文补录1102.lean#L117) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1398) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 29 条 · 并列三项任务](条文补录1102.lean#L130) · [第 30 条 · 义务](行为规范001.lean#L207) · [第 31 条 · 明确事项核对](条文补录3001.lean#L129) · [第 32 条 · 并列三项任务](条文补录1102.lean#L143) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 34 条 · 并列两项任务](条文补录1102.lean#L156) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 36 条 · 义务](行为规范001.lean#L211) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 40 条 · 义务](行为规范001.lean#L215) · [第 41 条 · 规定要求核对](条文补录1401.lean#L572) · [第 42 条 · 并列行为核对](条文补录2301.lean#L544) · [第 44 条 · 义务](行为规范001.lean#L219) · [第 45 条 · 并列三项任务](条文补录1102.lean#L169) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L754) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1426) · [第 48 条 · 义务](行为规范001.lean#L223) · [第 49 条 · 义务](行为规范001.lean#L227) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 52 条 · 依明示要求办理](条文补录1801.lean#L597) |
| [无锡市锡剧保护传承条例](原文/无锡市锡剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0) | 25 | [第 2 条 · 地域和事项](条文补录301.lean#L1625) · [第 5 条 · 加强工作](条文补录1701.lean#L792) · [第 6 条 · 义务](行为规范002.lean#L843) · [第 8 条 · 义务](行为规范002.lean#L847) · [第 9 条 · 义务](行为规范002.lean#L851) · [第 10 条 · 义务](行为规范002.lean#L855) · [第 11 条 · 义务](行为规范002.lean#L859) · [第 12 条 · 并列两项任务](条文补录1102.lean#L182) · [第 13 条 · 并列三项任务](条文补录1102.lean#L195) · [第 14 条 · 支持职责核对](条文补录2801.lean#L767) · [第 15 条 · 义务](行为规范002.lean#L863) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L1104) · [第 17 条 · 并列六项任务](条文补录1102.lean#L208) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 20 条 · 加强工作](条文补录1701.lean#L805) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 24 条 · 义务](行为规范002.lean#L867) · [第 25 条 · 施行日](条文补录002.lean#L366) |
| [无锡市预防职务犯罪条例](原文/无锡市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758) | 28 | [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 9 条 · 义务](行为规范002.lean#L874) · [第 10 条 · 并列义务](条文补录401.lean#L1744) · [第 12 条 · 义务](行为规范002.lean#L878) · [第 13 条 · 义务](行为规范002.lean#L882) · [第 14 条 · 并列两项任务](条文补录1102.lean#L221) · [第 15 条 · 义务](行为规范002.lean#L886) · [第 16 条 · 禁止](行为规范002.lean#L890) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L1143) · [第 19 条 · 义务](行为规范002.lean#L894) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 22 条 · 加强工作](条文补录1701.lean#L818) · [第 24 条 · 义务](行为规范002.lean#L898) · [第 25 条 · 并列行为核对](条文补录2301.lean#L558) · [第 28 条 · 施行日](条文补录002.lean#L379) |
| [无锡市养老机构条例](原文/无锡市养老机构条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b8ce7c006f) | 待核 | — |
| [无锡市历史文化遗产保护条例](原文/无锡市历史文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4416e0524) | 待核 | — |
