# 无锡市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 76 件**　共归档 76 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 3,572 / 3,572 个可计条号，其中 3,499 条涉及具体规则，另有 73 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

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

> 第七十条　本条例实施前制作的不动产登记簿、核发的各类不动产权属证书、登记证明继续有效。

[第 70 条 · 原登记及证书效力 · 查看 Lean 形式化](无锡市不动产登记条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原登记及证书效力。实施前制作登记簿和核发权属证书、登记证明继续有效。 -/
inductive RegistrationRecord where
  | register | ownershipCertificate | registrationProof | other
  deriving DecidableEq
def legacyRegistrationValidity (record : RegistrationRecord) (creationDate commencementDate : Nat) : Bool :=
  (record != .other) && decide (creationDate < commencementDate)
theorem legacyRealEstateRecordsIff (creationDate commencementDate : Nat) :
    legacyRegistrationValidity .registrationProof creationDate commencementDate = true ↔
    creationDate < commencementDate := by simp [legacyRegistrationValidity]
example : legacyRegistrationValidity .register 9 10 = true := by decide
example : legacyRegistrationValidity .ownershipCertificate 10 10 = false := by decide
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

> 第二十五条　产品质量达不到规定标准等级，仍具有使用价值并符合保障人体健康和人身、财产安全要求的，除国家另有规定的外应当在产品或者其包装的显著位置标明"处理品"字样，方可出厂或者销售。

[第 25 条 · 处理品出厂销售条件 · 查看 Lean 形式化](无锡市产品质量监督管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理品出厂销售条件。不达等级仍有用且满足安全的产品，国家没有另行规定时，显著标明处理品后才可出厂销售。 -/
def subgradeProductReleaseAllowed (belowGrade useful safe nationalException prominentMark : Bool) : Bool :=
  belowGrade && useful && safe && !nationalException && prominentMark
theorem subgradeProductReleaseConditions (useful safe prominentMark : Bool) :
    subgradeProductReleaseAllowed true useful safe false prominentMark = true ↔
    useful = true ∧ safe = true ∧ prominentMark = true := by
  simp [subgradeProductReleaseAllowed, Bool.and_eq_true, and_assoc]
example : subgradeProductReleaseAllowed true true true false true = true := by decide
example : subgradeProductReleaseAllowed true true true false false = false := by decide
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

> 第四十六条　经批准设立的临时交通卫生检疫站、动物防疫监督检查站，应当在满足卫生检疫、动物疫病控制需要的同时，保障公路安全，减少对公路通行的影响。
> 禁止在高架路段、大中型桥梁等可能影响公路安全的区域设置检疫防疫检查站。

[第 46 条 · 公路站点安全 · 查看 Lean 形式化](无锡市公路条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路站点安全。经批准的临时检疫防疫站须兼顾防疫需求和公路安全通行，不得设于可能影响安全的地点。 -/
def highwayCheckpointCompliance (approved meetsHealthNeeds protectsRoadSafety minimizesTrafficImpact unsafeArea : Bool) : Bool :=
  !unsafeArea && (!approved || (meetsHealthNeeds && protectsRoadSafety && minimizesTrafficImpact))
theorem roadSafetyStationLocationRestriction (approved meetsHealthNeeds protectsRoadSafety minimizesTrafficImpact : Bool) :
    highwayCheckpointCompliance approved meetsHealthNeeds protectsRoadSafety minimizesTrafficImpact true = false := by
  simp [highwayCheckpointCompliance]
example : highwayCheckpointCompliance true true true true false = true := by decide
example : highwayCheckpointCompliance true true true true true = false := by decide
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

> 第三十三条　卫生行政管理部门负责人用狂犬病疫苗的供应；做好人用狂犬病疫苗注射和狂犬病患者诊治以及人患狂犬病疫情预防监控的管理工作。

[第 33 条 · 卫生部门行政职责 · 查看 Lean 形式化](无锡市养犬管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生部门行政职责。主管部门负责疫苗供应、接种与诊治管理，管理人患狂犬病疫情预防监控。 -/
def rabiesHealthAuthorityResponsibilities (vaccineSupply managesVaccination managesDiagnosisAndCare managesPreventionAndMonitoring : Bool) : Bool :=
  vaccineSupply && managesVaccination && managesDiagnosisAndCare && managesPreventionAndMonitoring

theorem rabiesHealthAuthorityResponsibilitiesIff (vaccineSupply managesVaccination managesDiagnosisAndCare managesPreventionAndMonitoring : Bool) :
    rabiesHealthAuthorityResponsibilities vaccineSupply managesVaccination managesDiagnosisAndCare managesPreventionAndMonitoring = true ↔ vaccineSupply = true ∧ managesVaccination = true ∧ managesDiagnosisAndCare = true ∧ managesPreventionAndMonitoring = true := by
  simp [rabiesHealthAuthorityResponsibilities, Bool.and_eq_true, and_assoc]

example : rabiesHealthAuthorityResponsibilities true true true true = true := by decide
example : rabiesHealthAuthorityResponsibilities false true true true = false := by decide
example : rabiesHealthAuthorityResponsibilities true false true true = false := by decide
example : rabiesHealthAuthorityResponsibilities true true false true = false := by decide
example : rabiesHealthAuthorityResponsibilities true true true false = false := by decide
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

> 第三十一条　按照规定程序批准的地名，以及本条例实施前经市、县级市地名主管部门普查、补查认定，编入地名工具书并仍在使用的地名为标准地名。

[第 31 条 · 标准地名认定 · 查看 Lean 形式化](无锡市地名管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准地名认定。规定程序批准地名为标准；施行前经市级县级市地名主管部门普查补查认定并编入工具书、仍使用者亦属标准。 -/
def standardPlaceName (approvedUnderProcedure recognizedBeforeEffective includedInReference stillUsed : Bool) : Bool :=
  approvedUnderProcedure || (recognizedBeforeEffective && includedInReference && stillUsed)
theorem legacyPlaceNameConditions (recognizedBeforeEffective includedInReference stillUsed : Bool) :
    standardPlaceName false recognizedBeforeEffective includedInReference stillUsed = true ↔
    recognizedBeforeEffective = true ∧ includedInReference = true ∧ stillUsed = true := by
  simp [standardPlaceName, Bool.and_eq_true, and_assoc]
example : standardPlaceName false true true true = true := by decide
example : standardPlaceName false true true false = false := by decide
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

> 第十条　外送快餐生产加工场所及其设备设施应当符合下列卫生要求：
> （一）有与供应方式、品种、数量相适应的粗加工、切配、烹饪、分装、快餐贮存、餐具和食品容器清洗消毒以及主副食原料、杂物存放等场所，场所的设计布局符合生进熟出的单一流向要求；
> （二）荤食品与蔬菜的粗加工场所分间或者分区布局；
> （三）快餐分装间、贮存间必须配有降温设施、温度计、清洗消毒水池和空气消毒设施，室内温度不得高于摄氏二十五度；
> （四）有与供应方式、品种、数量相适应的食品用工具、设备和设施；
> （五）用于生熟食品的工具、容器有明显区分标志，做到分区存放、分开使用、用后洗净、保持清洁；
> （六）肉类、水产品、蔬菜的清洗水池分设专用，并配有专用货架、操作台;
> （七）餐具和食品容器清洗消毒间的水池不少于三只，配有与餐具、容器数量和大小相适应的消毒设施，有专用密闭餐具保洁柜和食品容器保洁柜或者货架。

[第 10 条 · 场所行政卫生条件 · 查看 Lean 形式化](无锡市外送快餐卫生管理规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所行政卫生条件。快餐分装及贮存间不得超过25摄氏度，餐具和食品容器清洗消毒间至少设三个池。 -/
def hygieneMeasurements10 (packingCelsius storageCelsius : Int) (washBasins : Nat) : Bool :=
  decide (packingCelsius ≤ 25 ∧ storageCelsius ≤ 25 ∧ 3 ≤ washBasins)

theorem foodPremisesMinimum10 : hygieneMeasurements10 25 25 3 = true := by decide
example : hygieneMeasurements10 24 25 3 = true := by decide
example : hygieneMeasurements10 25 26 3 = false := by decide
example : hygieneMeasurements10 25 25 2 = false := by decide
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

> 第二十九条　滨水公共空间应当全时段对社会公众开放，因重大活动、大客流、生产生活、教学科研或者自然灾害、事故灾难、公共卫生等突发事件需要临时封闭的除外。
> 滨水公共空间客流实施动态监测、报告、预警和社会发布等制度，必要时采取限流、分流、禁行等应急措施。

[第 29 条 · 滨水开放与临时封闭 · 查看 Lean 形式化](无锡市大运河梁溪河滨水公共空间条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滨水开放与临时封闭。全时开放，所列原因需要临时封闭时除外；动态监测报告预警发布，必要时可采取应急措施。 -/
def waterfrontClosureCompliance (needsTemporaryClosureForListedReason allHoursOpen : Bool) : Bool :=
  needsTemporaryClosureForListedReason || allHoursOpen
def waterfrontCrowdGovernance (monitor report warning publicRelease emergencyMeasuresWhenNecessary : Bool) : Bool :=
  monitor && report && warning && publicRelease && emergencyMeasuresWhenNecessary
theorem waterfrontOpeningDefault (allHoursOpen : Bool) :
    waterfrontClosureCompliance false allHoursOpen = true ↔ allHoursOpen = true := by rfl
example : waterfrontClosureCompliance true false = true := by decide
example : waterfrontClosureCompliance false false = false := by decide
example : waterfrontCrowdGovernance true true true false true = false := by decide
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

> 第二十四条　矿山、危险化学品、烟花爆竹、交通运输、建筑施工、民用爆炸物品、金属冶炼、渔业生产等高危行业、领域的生产经营单位应当投保安全生产责任保险。
> 鼓励城市综合体、商场、网吧、公共娱乐场所、商品交易市场、公用高层建筑等场所的所有权人或者经营单位，使用电梯、瓶装液化石油气、大型游乐设施的单位，以及大型群众性活动承办单位等投保安全生产责任保险。

[第 24 条 · 责任保险义务及鼓励 · 查看 Lean 形式化](无锡市安全生产条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任保险义务及鼓励。高危行业须投保安全生产责任保险，另列一般场所和单位为鼓励对象。 -/
inductive InsuranceTreatment where
  | required | encouraged | outsideScope
  deriving DecidableEq
def workSafetyInsuranceTreatment (highRiskSector otherListedVenueOrOperator : Bool) : InsuranceTreatment :=
  if highRiskSector then .required else if otherListedVenueOrOperator then .encouraged else .outsideScope
theorem insuranceMandatoryForHighRisk (otherListedVenueOrOperator : Bool) :
    workSafetyInsuranceTreatment true otherListedVenueOrOperator = .required := by rfl
example : workSafetyInsuranceTreatment true false = .required := by decide
example : workSafetyInsuranceTreatment false true ≠ .required := by decide
```

</details>

> 第二十五条　生产经营单位雇佣他人提供劳务或者接受其他单位委托培训人员从事作业活动的，应当对其进行岗位安全操作规程和安全操作技能的教育和培训，提供必要的劳动防护用品。

[第 25 条 · 劳务人员岗位培训 · 查看 Lean 形式化](无锡市安全生产条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳务人员岗位培训。雇佣劳务或接受委托培训作业人员时，须培训岗位规程及技能并提供必要防护用品。 -/
def laborSafetyTraining (coveredHiredOrEntrustedWorker operatingRulesEducation safetySkillsTraining necessaryProtectiveEquipment : Bool) : Bool :=
  !(coveredHiredOrEntrustedWorker) || (operatingRulesEducation && safetySkillsTraining && necessaryProtectiveEquipment)
theorem laborSafetyTrainingRequired (operatingRulesEducation safetySkillsTraining necessaryProtectiveEquipment : Bool) :
    laborSafetyTraining true operatingRulesEducation safetySkillsTraining necessaryProtectiveEquipment = true ↔ operatingRulesEducation = true ∧ safetySkillsTraining = true ∧ necessaryProtectiveEquipment = true := by
  simp [laborSafetyTraining, Bool.and_eq_true, and_assoc]
example : laborSafetyTraining true true true true = true := by decide
example : laborSafetyTraining true false true true = false := by decide
```

</details>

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

### [无锡市工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b)

索引公布日 2006-10-01，施行日 2007-01-01。

> 第十五条　工会对违反劳动法律、法规，侵犯劳动者合法权益行为的举报和投诉，应当登记受理，并及时调查处理。

[第 15 条 · 举报和投诉的登记受理与调查处理 · 查看 Lean 形式化](无锡市工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报和投诉的登记受理与调查处理。举报或投诉涉及违反劳动法律法规且侵犯劳动者合法权益时，工会应登记受理并及时调查处理。 -/
def complaintSteps (reportOrComplaint violatesLaborLaw infringesRights : Bool) : Bool × Bool :=
  let required := reportOrComplaint && violatesLaborLaw && infringesRights
  (required, required)

theorem qualifyingComplaintRequiresBothSteps :
    complaintSteps true true true = (true, true) := rfl

example : complaintSteps true true false = (false, false) := rfl
example : complaintSteps true false true = (false, false) := rfl
```

</details>

> 第二十三条　用人单位违反本条例的规定，阻挠工会劳动法律监督工作、拒绝工会劳动法律监督员进行监督检查和调查、取证，或者对工会劳动法律监督员和举报人打击报复的，工会可以向有关行政部门提出《工会劳动法律监督建议书》，由有关行政部门责令改正，并视情节轻重，依法作出处理。

[第 23 条 · 工会提出监督建议书 · 查看 Lean 形式化](无锡市工会劳动法律监督条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会提出监督建议书。用人单位违反条例，阻挠监督、拒绝监督检查或调查取证、或者打击报复时，工会可以提出监督建议书。 -/
def mayRecommendCorrection
    (violatesRegulation obstructsSupervision refusesInspectionOrInvestigation retaliates : Bool) :
    Bool :=
  violatesRegulation && (obstructsSupervision || refusesInspectionOrInvestigation || retaliates)

theorem retaliationSufficesForRecommendation :
    mayRecommendCorrection true false false true = true := rfl

example : mayRecommendCorrection true true false false = true := rfl
example : mayRecommendCorrection true false false false = false := rfl
```

</details>

### [无锡市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　市容环卫管理工作坚持以人为本、城乡统筹、绿色低碳、共治共享的理念，遵循统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 市容环卫管理理念和原则 · 查看 Lean 形式化](无锡市市容和环境卫生管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环卫管理理念和原则。分别登记四项管理理念和五项工作原则。将公众参与作为原则，将共治共享作为理念。 -/
inductive ManagementValue where
  | peopleCentered | urbanRuralCoordination | greenLowCarbon | sharedGovernance
  | unifiedLeadership | tieredResponsibility | territorialManagement
  | publicParticipation | societalOversight
  deriving DecidableEq

def managementConcepts : List ManagementValue :=
  [.peopleCentered, .urbanRuralCoordination, .greenLowCarbon, .sharedGovernance]

def managementPrinciples : List ManagementValue :=
  [.unifiedLeadership, .tieredResponsibility, .territorialManagement,
   .publicParticipation, .societalOversight]

theorem participationAndSharedGovernance :
    ManagementValue.publicParticipation ∈ managementPrinciples ∧
    ManagementValue.sharedGovernance ∈ managementConcepts := by
  decide

example : ManagementValue.greenLowCarbon ∈ managementConcepts := by decide
example : ManagementValue.greenLowCarbon ∉ managementPrinciples := by decide
```

</details>

> 第十二条　县级市、区城市管理部门或者镇人民政府、街道办事处应当将市容环卫责任区的具体范围和责任要求告知市容环卫责任人，对市容环卫责任人履行市容环卫责任开展监督检查，并提供支持和保障。

[第 12 条 · 责任区告知和监督 · 查看 Lean 形式化](无锡市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区告知和监督。对条文列明的机关检查告知范围、告知责任要求、监督检查、支持及保障五项事实 -/
structure ResponsibilityAreaAdministration where
  informedScope : Bool
  informedRequirements : Bool
  inspectedPerformance : Bool
  providedSupport : Bool
  providedSafeguards : Bool

def responsibilityAreaAdministrationComplete (actions : ResponsibilityAreaAdministration) : Bool :=
  actions.informedScope && actions.informedRequirements && actions.inspectedPerformance &&
  actions.providedSupport && actions.providedSafeguards

theorem missingRequirementsMeansIncomplete (actions : ResponsibilityAreaAdministration)
    (missing : actions.informedRequirements = false) :
    responsibilityAreaAdministrationComplete actions = false := by
  simp [responsibilityAreaAdministrationComplete, missing]

example : responsibilityAreaAdministrationComplete ⟨true, true, true, true, true⟩ = true := by decide
example : responsibilityAreaAdministrationComplete ⟨true, false, true, true, true⟩ = false := by decide
```

</details>

> 第十六条　沿街和公共广场周围建（构）筑物内的经营者应当按照市容环卫责任要求履行相应责任，不得违反市容环卫、道路通行等规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品。
> 县级市、区、镇人民政府和街道办事处可以根据需要，确定并公布允许超出门窗、外墙进行店外经营、作业或者展示商品的区域范围、时段、业态，明确经营者的市容环卫责任等管理要求。

[第 16 条 · 店外经营安排的公布要素 · 查看 Lean 形式化](无锡市市容和环境卫生管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 店外经营安排的公布要素。针对条文列明的机关依需要作出店外经营安排的情形，核对公布的区域、时段、业态及明确的管理要求 -/
def outdoorArrangementComplete (areaPublished hoursPublished businessTypesPublished
    managementRequirementsSpecified : Bool) : Bool :=
  areaPublished && hoursPublished && businessTypesPublished && managementRequirementsSpecified

theorem outdoorArrangementMissingHours (area business requirements : Bool) :
    outdoorArrangementComplete area false business requirements = false := by
  simp [outdoorArrangementComplete]

example : outdoorArrangementComplete true true true true = true := by decide
example : outdoorArrangementComplete true false true true = false := by decide
```

</details>

### [无锡市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十二条　禁止在下列区域建设建筑垃圾填埋场所：
> （一）自然保护区；
> （二）饮用水水源保护区；
> （三）永久基本农田保护区；
> （四）河流、湖泊、水库保护范围；
> （五）法律、法规规定的其他禁止建设的区域。

[第 12 条 · 建筑垃圾填埋场所选址 · 查看 Lean 形式化](无锡市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾填埋场所选址。拟建场所位于任一列举保护区、保护范围或其他法定禁建区域，即触发本条禁建规则。 -/
def landfillSiteProhibited (natureReserve waterSource farmland riverLakeReservoir otherProhibited : Bool) : Bool :=
  natureReserve || waterSource || farmland || riverLakeReservoir || otherProhibited

theorem drinkingWaterAreaProhibitsLandfill (natureReserve farmland riverLakeReservoir otherProhibited : Bool) :
    landfillSiteProhibited natureReserve true farmland riverLakeReservoir otherProhibited = true := by
  cases natureReserve <;> rfl

example : landfillSiteProhibited false true false false false = true := rfl
example : landfillSiteProhibited false false false false false = false := rfl
```

</details>

> 第十六条　工程施工单位应当加强施工现场管理，落实下列建筑垃圾污染环境防治措施：
> （一）分类收集、贮存建筑垃圾，不得混入生活垃圾或者其他固体废弃物；
> （二）对临时贮存的建筑垃圾采取覆盖、压实等防尘措施；
> （三）按照规定设置视频监控、计量称重等设备；
> （四）记录建筑垃圾的产生量与种类、贮存地点、清运时间、运输单位、清运量、终端去向等情况；
> （五）法律、法规规定的其他措施。

[第 16 条 · 施工现场分类收贮与临时贮存防尘 · 查看 Lean 形式化](无锡市建筑垃圾管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场分类收贮与临时贮存防尘。分类收集、贮存不得混入生活垃圾或其他固体废弃物，临时贮存还须采取防尘措施。仅模型化第一项和第二项。 -/
def sortingAndDustControlMet (sortedCollectionAndStorage mixedHousehold mixedOtherSolid temporary dustControl : Bool) : Bool :=
  sortedCollectionAndStorage && !mixedHousehold && !mixedOtherSolid && (!temporary || dustControl)

theorem temporaryStorageWithoutDustControlFails (sortedCollectionAndStorage mixedHousehold mixedOtherSolid : Bool) :
    sortingAndDustControlMet sortedCollectionAndStorage mixedHousehold mixedOtherSolid true false = false := by
  cases sortedCollectionAndStorage <;> cases mixedHousehold <;> cases mixedOtherSolid <;> rfl

example : sortingAndDustControlMet true false false true true = true := rfl
example : sortingAndDustControlMet true true false true true = false := rfl
```

</details>

### [无锡市建设工程安全生产管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394)

索引公布日 2022-10-10，施行日 2022-10-10。

> 第七条　建设单位承担建设工程安全生产的首要责任，对勘察、设计、施工、工程监理等单位的安全生产工作统一协调、管理，定期进行安全检查，发现安全问题的，应当及时督促整改。
> 采用政府和社会资本合作等模式建设的轨道交通工程等建设工程，应当在项目实施前采取书面约定的方式明确建设单位。

[第 7 条 · 第七条第二款采用政府和社会资本合作等模式的项目书面约定 · 查看 Lean 形式化](无锡市建设工程安全生产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第二款采用政府和社会资本合作等模式的项目书面约定。适用该款的项目须在实施前以书面约定明确建设单位 -/
def designationRequirementMet (coveredProject : Bool)
    (designatedBeforeImplementation writtenAgreement : Bool) : Prop :=
  coveredProject = true →
    designatedBeforeImplementation = true ∧ writtenAgreement = true

theorem writtenDesignationBeforeImplementation
    (before written : Bool) :
    designationRequirementMet true before written ↔
      before = true ∧ written = true := by
  simp [designationRequirementMet]

example : designationRequirementMet true true true := by
  simp [designationRequirementMet]
example : ¬ designationRequirementMet true true false := by
  simp [designationRequirementMet]
example : ¬ designationRequirementMet true false true := by
  simp [designationRequirementMet]
```

</details>

> 第十二条　建设单位在编制工程概（预）算时，应当依据国家、省的标准和住房城乡建设部门测定的费率，确定工程作业环境、安全防护和文明施工所需的费用，在工程合同中予以明确并足额按时拨付。
> 对因工程变更所增加或者减少的安全措施费用，在符合招投标文件、施工合同的前提下，经建设单位、工程监理单位认可，审计机构在建设工程项目审计中应当予以确认。

[第 12 条 · 第十二条第二款工程变更费用的项目审计确认 · 查看 Lean 形式化](无锡市建设工程安全生产管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第二款工程变更费用的项目审计确认。审计机构对因工程变更增减的安全措施费用，在符合招投标文件和施工合同且获建设单位与工程监理单位认可时，应予确认 -/
def auditConfirmationRequired (safetyCostChangedByProjectChange : Bool)
    (tenderDocumentsMet contractMet ownerApproved supervisorApproved : Bool) : Bool :=
  safetyCostChangedByProjectChange && tenderDocumentsMet && contractMet &&
    ownerApproved && supervisorApproved

theorem confirmApprovedCompliantChange (changed : Bool) :
    auditConfirmationRequired changed true true true true = changed := by
  simp [auditConfirmationRequired]

example : auditConfirmationRequired true true true true true = true := by decide
example : auditConfirmationRequired true true true true false = false := by decide
example : auditConfirmationRequired true true false true true = false := by decide
```

</details>

### [无锡市建设工程质量管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31)

索引公布日 2020-05-18，施行日 2020-08-01。

> 第十九条　建筑材料、建筑构配件和设备的生产、供应单位对产品质量负责，应当在进场时提供真实、有效和完整的质量证明文件。

[第 19 条 · 建筑材料、建筑构配件和设备进场时的质量证明文件 · 查看 Lean 形式化](无锡市建设工程质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑材料、建筑构配件和设备进场时的质量证明文件。生产、供应单位提供的质量证明文件须同时真实、有效、完整。 -/
def qualityDocumentsQualified (authentic valid complete : Bool) : Bool :=
  authentic && valid && complete

theorem qualityDocumentsRequiredProperties (authentic valid complete : Bool)
    (h : qualityDocumentsQualified authentic valid complete = true) :
    authentic = true ∧ valid = true ∧ complete = true := by
  cases authentic <;> cases valid <;> cases complete <;> simp_all [qualityDocumentsQualified]

example : qualityDocumentsQualified true true true = true := rfl
example : qualityDocumentsQualified true true false = false := rfl
```

</details>

> 第三十七条　依法应当申请建设工程施工许可的，建设单位应当在开工前按照基本建设程序依法申请领取施工许可证。建设单位领取施工许可证后，施工单位方可进行施工。
> 施工许可证领取后，建设单位或者施工单位变更的，建设单位应当重新申请领取施工许可证。

[第 37 条 · 依法应当申请施工许可的建设工程 · 查看 Lean 形式化](无锡市建设工程质量管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法应当申请施工许可的建设工程。领取施工许可证是施工的前提，领证后建设单位或者施工单位变更的，建设单位应重新申请领证。 -/
def reapplicationRequired (permitReceived developerChanged contractorChanged : Bool) : Bool :=
  permitReceived && (developerChanged || contractorChanged)

theorem permitReapplicationOnEitherPartyChange (developerChanged contractorChanged : Bool)
    (h : developerChanged = true ∨ contractorChanged = true) :
    reapplicationRequired true developerChanged contractorChanged = true := by
  cases developerChanged <;> cases contractorChanged <;> simp_all [reapplicationRequired]

example : reapplicationRequired true false true = true := rfl
example : reapplicationRequired true false false = false := rfl
```

</details>

### [无锡市开发区人大工作条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4)

索引公布日 2026-06-08，施行日 2026-07-01。

> 第十一条　市、县级市、区人民代表大会常务委员会每年选择若干关系开发区改革发展稳定和群众切身利益、社会普遍关注的重大问题，有计划地安排听取和审议本级人民政府有关专项工作报告。
> 市、县级市、区人民代表大会常务委员会听取和审议开发区专项工作报告前，本级人民代表大会开发区委员会等有关专门委员会或者常务委员会工作机构应当进行专题调查研究，提出报告并印发常务委员会会议。

[第 11 条 · 开发区专项工作报告审议前的准备 · 查看 Lean 形式化](无锡市开发区人大工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区专项工作报告审议前的准备。听取和审议前，有关机构应调查研究、提出报告并印发常委会会议。 -/
def reportPreparation (investigated submitted circulated : Bool) : Bool :=
  investigated && submitted && circulated

theorem report_preparation_requires_all_steps (investigated submitted circulated : Bool) :
    reportPreparation investigated submitted circulated = true ↔
      investigated = true ∧ submitted = true ∧ circulated = true := by
  cases investigated <;> cases submitted <;> cases circulated <;> decide

example : reportPreparation true true true = true := by decide
example : reportPreparation true true false = false := by decide
```

</details>

> 第二十三条　本条例所称开发区，包括经国务院批准设立的国家级经济技术开发区、高新技术产业开发区和省人民政府批准设立的省级经济开发区、高新技术产业开发区。
> 涉及本市行政区域内经国务院和省人民政府批准设立的其他类型园区的人大工作，可以参照本条例执行。

[第 23 条 · 本条例所称开发区的类型 · 查看 Lean 形式化](无锡市开发区人大工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例所称开发区的类型。国家级经济技术开发区或高新区由国务院批准，省级经济开发区或高新区由省政府批准。 -/
inductive ZoneKind where
  | nationalEconomicTechnical | nationalHighTech | provincialEconomic
  | provincialHighTech | other

inductive Approver where
  | stateCouncil | province | other

def coveredZone : ZoneKind → Approver → Bool
  | .nationalEconomicTechnical, .stateCouncil
  | .nationalHighTech, .stateCouncil
  | .provincialEconomic, .province
  | .provincialHighTech, .province => true
  | _, _ => false

theorem high_tech_zone_requires_matching_approval :
    coveredZone .nationalHighTech .province = false ∧
    coveredZone .provincialHighTech .stateCouncil = false := by decide

example : coveredZone .provincialHighTech .province = true := by decide
example : coveredZone .other .stateCouncil = false := by decide
```

</details>

### [无锡市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b)

索引公布日 2021-10-09，施行日 2022-01-01。

> 第八条　房屋安全责任人应当承担下列房屋安全责任：
> 按照规划、设计的要求和房屋权属证明记载的用途合理使用房屋；
> （二）定期检查、维护房屋及附属物，及时消除安全隐患；
> （三）按照规定委托房屋安全鉴定；
> （四）治理危险房屋；
> （五）监督房屋使用人安全使用房屋；
> （六）法律、法规规定的其他房屋安全责任。

[第 8 条 · 全文 · 查看 Lean 形式化](无锡市房屋安全管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。房屋责任人须履行合理使用、定检维护、消除隐患、依法委托鉴定、治理危险房屋和监督使用等责任。 -/
def buildingDutyMet8 (responsible usesAsApproved inspection maintenance hazardRemoval appraisal dangerousBuildingTreatment supervises otherLegalDuties : Bool) : Bool := responsible && usesAsApproved && inspection && maintenance && hazardRemoval && appraisal && dangerousBuildingTreatment && supervises && otherLegalDuties
theorem buildingDutyMet8Positive : buildingDutyMet8 true true true true true true true true true = true := rfl
example : buildingDutyMet8 true true true true true true true true true = true := rfl
example : buildingDutyMet8 true true true true true false true true true = false := rfl
```

</details>

> 第十四条　房屋装修涉及改建、扩建或者改变外立面，依法需要办理建设工程规划许可、建筑工程施工许可等手续的，应当按照相关规定办理。

[第 14 条 · 房屋装修涉及改建、扩建或改变外立面，且依法需要办理相关手续 · 查看 Lean 形式化](无锡市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋装修涉及改建、扩建或改变外立面，且依法需要办理相关手续。用布尔参数抽象工程类型及是否依法需要办理规划许可、施工许可等手续。符合工程类型与法定要求两类条件时，触发本条的办理义务。 -/
def triggersRenovationProcedures (reconstruction extension facadeChange legallyRequired : Bool) : Bool :=
  (reconstruction || extension || facadeChange) && legallyRequired

theorem facadeChangeRequiresApplicableProcedures
    (reconstruction extension : Bool) :
    triggersRenovationProcedures reconstruction extension true true = true := by
  cases reconstruction <;> cases extension <;> decide

example : triggersRenovationProcedures false true false true = true := by decide
example : triggersRenovationProcedures false false true false = false := by decide
example : triggersRenovationProcedures false false false true = false := by decide
```

</details>

> 第二十条　非住宅装修投资额或者建筑面积在国家和省规定标准以下，按照本条例住宅装修规定执行。
> 其他非住宅装修的管理，按照国家和省、市有关规定执行。

[第 20 条 · 非住宅装修是否适用本条例住宅装修规定 · 查看 Lean 形式化](无锡市房屋安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非住宅装修是否适用本条例住宅装修规定。用两个布尔参数表示投资额、建筑面积分别是否符合国家和省规定的相应标准以下条件。两者之一成立时，按照本条例住宅装修规定执行。 -/
def nonResidentialRenovationUsesResidentialRules
    (investmentWithinStandards areaWithinStandards : Bool) : Bool :=
  investmentWithinStandards || areaWithinStandards

theorem qualifyingAreaSufficesForResidentialRules (investmentWithinStandards : Bool) :
    nonResidentialRenovationUsesResidentialRules investmentWithinStandards true = true := by
  cases investmentWithinStandards <;> decide

example : nonResidentialRenovationUsesResidentialRules true false = true := by decide
example : nonResidentialRenovationUsesResidentialRules false true = true := by decide
example : nonResidentialRenovationUsesResidentialRules false false = false := by decide
```

</details>

### [无锡市排水管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十二条　核发排水许可证应当具备下列条件：
> （一）污水排放口的设置符合排水规划的要求。
> （二）排入公共排水设施的水质符合国家、行业和省有关标准的规定。
> （三）已按照规定建设相应的污水管网和预处理设施。
> （四）已按照规定在排放口设置便于采样和水量计量的专用检测井和计量设备；实行排污许可重点管理的排水户已安装主要水污染排放自动监测设备。
> （五）法律、法规规定的其他条件。

[第 22 条 · 排水许可证核发条件 · 查看 Lean 形式化](无锡市排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排水许可证核发条件。核发须符合规划、水质、管网与预处理、检测井与计量设备及其他法定条件，重点管理排水户另须安装规定的自动监测设备。 -/
def Article22PermitConditions
    (outletMeetsPlan waterMeetsStandards sewerAndPretreatmentBuilt
      samplingWellAndMeterInstalled keyPermitManagement automaticMonitorInstalled
      otherLegalConditionsMet : Bool) : Bool :=
  outletMeetsPlan && waterMeetsStandards && sewerAndPretreatmentBuilt &&
    samplingWellAndMeterInstalled && (!keyPermitManagement || automaticMonitorInstalled) &&
    otherLegalConditionsMet

theorem automaticMonitorRequiredForKeyPermitApplicant (keyPermitManagement : Bool) :
    Article22PermitConditions true true true true keyPermitManagement false true =
      !keyPermitManagement := by
  cases keyPermitManagement <;> rfl

example : Article22PermitConditions true true true true true true true = true := by rfl
example : Article22PermitConditions true true true true true false true = false := by rfl
example : Article22PermitConditions true true true false false false true = false := by rfl
```

</details>

> 第二十五条　因建设施工需要向公共排水设施临时排放污水的，排水许可证的有效期由排水行政主管部门根据排水状况具体确定，最长不得超过施工期限。

[第 25 条 · 施工临时排水许可有效期 · 查看 Lean 形式化](无锡市排水管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工临时排水许可有效期。因施工向公共排水设施临时排放污水时，主管部门根据排水状况确定许可证有效期，最长为施工期限。 -/
def Article25TemporaryPermitPeriod
    (determinedByDrainageAuthorityBasedOnConditions : Bool)
    (permitPeriod constructionPeriod : Nat) : Bool :=
  determinedByDrainageAuthorityBasedOnConditions && decide (permitPeriod ≤ constructionPeriod)

theorem temporaryPermitMayMatchConstructionPeriod (constructionPeriod : Nat) :
    Article25TemporaryPermitPeriod true constructionPeriod constructionPeriod = true := by
  simp [Article25TemporaryPermitPeriod]

example : Article25TemporaryPermitPeriod true 4 4 = true := by rfl
example : Article25TemporaryPermitPeriod true 5 4 = false := by rfl
example : Article25TemporaryPermitPeriod false 3 4 = false := by rfl
```

</details>

### [无锡市教育督导条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186)

索引公布日 2024-01-29，施行日 2024-05-01。

> 第十七条　教育督导的基本形式为综合督导、专项督导、经常性督导和随访督导。
> 教育督导主管部门对被督导单位每三至五年实施一次全面系统的综合督导。学校校（园）长任期结束综合督导按照国家有关规定实施。
> 教育督导主管部门可以根据需要，对被督导单位的单项或者多项事项进行专项督导。
> 教育督导主管部门应当指派督学对学校每月至少开展一次经常性督导。
> 教育督导主管部门应当不定期地到被督导单位了解情况、听取意见，开展随访督导。

[第 17 条 · 学校经常性督导与普通综合督导 · 查看 Lean 形式化](无锡市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校经常性督导与普通综合督导。学校每月至少开展一次经常性督导，普通综合督导每三至五年实施一次。 -/
def schoolSupervisionFrequencyMet (yearsBetween monthlyVisits : Nat) : Prop :=
  3 ≤ yearsBetween ∧ yearsBetween ≤ 5 ∧ 1 ≤ monthlyVisits

theorem schoolSupervisionFrequencies (yearsBetween monthlyVisits : Nat)
    (minimumGap : 3 ≤ yearsBetween) (maximumGap : yearsBetween ≤ 5)
    (monthlyMinimum : 1 ≤ monthlyVisits) :
    schoolSupervisionFrequencyMet yearsBetween monthlyVisits :=
  ⟨minimumGap, maximumGap, monthlyMinimum⟩

example : schoolSupervisionFrequencyMet 5 1 := by
  unfold schoolSupervisionFrequencyMet
  decide

example : ¬ schoolSupervisionFrequencyMet 4 0 := by
  unfold schoolSupervisionFrequencyMet
  decide

example : ¬ schoolSupervisionFrequencyMet 6 2 := by
  unfold schoolSupervisionFrequencyMet
  decide
```

</details>

> 第二十三条　综合督导、专项督导结束后，教育督导主管部门向本级人民政府提交督导报告，同时报上一级教育督导主管部门备案。
> 经常性督导、随访督导结果由督学按照有关规定报告教育督导主管部门。
> 督导结果应当以适当方式及时向社会公布。

[第 23 条 · 督导结束后的报告与备案 · 查看 Lean 形式化](无锡市教育督导条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督导结束后的报告与备案。综合督导和专项督导结束后的报告同时涉及本级政府和上一级教育督导主管部门。 -/
inductive SupervisionForm where
  | comprehensive | special | regular | followUp

def formalReportProcedureMet (form : SupervisionForm)
    (submittedToGovernment filedWithUpperDepartment : Bool) : Bool :=
  match form with
  | .comprehensive | .special => submittedToGovernment && filedWithUpperDepartment
  | .regular | .followUp => false

theorem missingUpperFiling (form : SupervisionForm) (submittedToGovernment : Bool) :
    formalReportProcedureMet form submittedToGovernment false = false := by
  cases form <;> cases submittedToGovernment <;> rfl

example : formalReportProcedureMet .comprehensive true true = true := rfl
example : formalReportProcedureMet .special true false = false := rfl
```

</details>

### [无锡市数字化转型促进条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677)

索引公布日 2023-06-08，施行日 2023-07-01。

> 第二十五条　市、县级市、区人民政府及其有关部门应当在风险可控前提下推动发展数字金融，提升移动支付、资产交易、支付清算、登记托管、交易监管等关键环节智能化水平，充分发挥产业、金融、数据优势。推动建设城市级小微金融平台和供应链金融体系。

[第 25 条 · 第一句数字金融发展职责 · 查看 Lean 形式化](无锡市数字化转型促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句数字金融发展职责。市、县级市、区人民政府及其有关部门在风险可控前提下推动发展数字金融 -/
def mustPromoteDigitalFinance
    (listedGovernment relevantDepartment controllableRisk : Bool) : Bool :=
  (listedGovernment || relevantDepartment) && controllableRisk

theorem listedActorTriggersDigitalFinanceDutyWithControlledRisk
    (listedGovernment relevantDepartment : Bool)
    (listed : (listedGovernment || relevantDepartment) = true) :
    mustPromoteDigitalFinance listedGovernment relevantDepartment true = true := by
  simp [mustPromoteDigitalFinance, listed]

example : mustPromoteDigitalFinance false true true = true := by decide
example : mustPromoteDigitalFinance true false false = false := by decide
```

</details>

> 第五十一条　市、县级市、区人民政府应当创新监管理念和方式，提升监管技术手段，建立数字化转型创新创业容错免责机制，对数字化转型领域的新产业、新技术、新业态、新模式实行包容审慎监管；对在数字化转型促进工作中出现失误或者偏差的有关部门及其工作人员，符合规定条件且勤勉尽责、未牟取私利的，不作负面评价。

[第 51 条 · 末句评价例外 · 查看 Lean 形式化](无锡市数字化转型促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末句评价例外。数字化转型促进工作中的有关部门及其工作人员发生失误或偏差，符合规定条件、勤勉尽责且未牟取私利的，不作负面评价 -/
def noNegativeEvaluation
    (coveredWorkError meetsPrescribedConditions diligent soughtPrivateGain : Bool) : Bool :=
  coveredWorkError && meetsPrescribedConditions && diligent && !soughtPrivateGain

theorem noNegativeEvaluationRequiresAllSafeguards
    (meetsPrescribedConditions diligent soughtPrivateGain : Bool) :
    noNegativeEvaluation true meetsPrescribedConditions diligent soughtPrivateGain = true ↔
      meetsPrescribedConditions = true ∧ diligent = true ∧ soughtPrivateGain = false := by
  cases meetsPrescribedConditions <;> cases diligent <;> cases soughtPrivateGain <;> decide

example : noNegativeEvaluation true true true false = true := by decide
example : noNegativeEvaluation true true true true = false := by decide
```

</details>

### [无锡市数据条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24)

索引公布日 2025-06-09，施行日 2025-08-01。

> 第十三条　财政资金保障运行的公共管理和服务机构因履行法定职责、提供公共服务需要，按照有关规定采购公共数据以外的数据的，由数据主管部门会同有关部门统筹采购。
> 统筹采购的数据可以共享的，不得重复采购。

[第 13 条 · 非公共数据采购统筹 · 查看 Lean 形式化](无锡市数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非公共数据采购统筹。财政资金保障运行的公共管理和服务机构按规定因履职或服务需要采购非公共数据时，由数据主管部门会同有关部门统筹采购。已统筹采购的数据可共享时不得重复采购。 -/
def requiresCoordinatedPurchase (fiscallySupported publicBody statutoryDuty publicService compliant nonPublic : Bool) : Bool :=
  fiscallySupported && publicBody && (statutoryDuty || publicService) && compliant && nonPublic

def repeatPurchaseBarred (alreadyCoordinated shareable : Bool) : Bool :=
  alreadyCoordinated && shareable

theorem sharedCoordinatedDataBarsRepeatPurchase :
    repeatPurchaseBarred true true = true := by decide

example : requiresCoordinatedPurchase true true false true true true = true := by decide
example : requiresCoordinatedPurchase true true true false true false = false := by decide
example : repeatPurchaseBarred true false = false := by decide
```

</details>

> 第十九条　数据主管部门依托公共数据平台实施公共数据的统一管理，依法、安全、有序开展公共数据共享开放活动。

[第 19 条 · 公共数据管理 · 查看 Lean 形式化](无锡市数据条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共数据管理。主管部门依托公共数据平台统一管理，依法、安全、有序共享开放。 -/
def publicDataPlatformGovernance (competentDataAuthority reliesOnPublicDataPlatform unifiedManagement lawfulSharingAndOpening safeSharingAndOpening orderlySharingAndOpening : Bool) : Bool :=
  competentDataAuthority && reliesOnPublicDataPlatform && unifiedManagement && lawfulSharingAndOpening && safeSharingAndOpening && orderlySharingAndOpening

theorem publicDataPlatformGovernanceIff (competentDataAuthority reliesOnPublicDataPlatform unifiedManagement lawfulSharingAndOpening safeSharingAndOpening orderlySharingAndOpening : Bool) :
    publicDataPlatformGovernance competentDataAuthority reliesOnPublicDataPlatform unifiedManagement lawfulSharingAndOpening safeSharingAndOpening orderlySharingAndOpening = true ↔ competentDataAuthority = true ∧ reliesOnPublicDataPlatform = true ∧ unifiedManagement = true ∧ lawfulSharingAndOpening = true ∧ safeSharingAndOpening = true ∧ orderlySharingAndOpening = true := by
  simp [publicDataPlatformGovernance, Bool.and_eq_true, and_assoc]

example : publicDataPlatformGovernance true true true true true true = true := by decide
example : publicDataPlatformGovernance false true true true true true = false := by decide
example : publicDataPlatformGovernance true false true true true true = false := by decide
example : publicDataPlatformGovernance true true false true true true = false := by decide
example : publicDataPlatformGovernance true true true false true true = false := by decide
example : publicDataPlatformGovernance true true true true false true = false := by decide
example : publicDataPlatformGovernance true true true true true false = false := by decide
```

</details>

> 第二十九条　数据流通主体通过合法使用开发数据资源、转让数据权益、经营数据产品获得收益的权利依法受到保护。

[第 29 条 · 收益权保护条件 · 查看 Lean 形式化](无锡市数据条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收益权保护条件。数据主体合法使用开发、转让权益或经营产品所获收益权依法保护。 -/
def dataIncomeProtection (dataCirculationParticipant lawfulActivity incomeFromResourceUseDevelopmentTransferOrProductBusiness : Bool) : Bool :=
  dataCirculationParticipant && lawfulActivity && incomeFromResourceUseDevelopmentTransferOrProductBusiness

theorem dataIncomeProtectionIff (dataCirculationParticipant lawfulActivity incomeFromResourceUseDevelopmentTransferOrProductBusiness : Bool) :
    dataIncomeProtection dataCirculationParticipant lawfulActivity incomeFromResourceUseDevelopmentTransferOrProductBusiness = true ↔ dataCirculationParticipant = true ∧ lawfulActivity = true ∧ incomeFromResourceUseDevelopmentTransferOrProductBusiness = true := by
  simp [dataIncomeProtection, Bool.and_eq_true, and_assoc]

example : dataIncomeProtection true true true = true := by decide
example : dataIncomeProtection false true true = false := by decide
example : dataIncomeProtection true false true = false := by decide
example : dataIncomeProtection true true false = false := by decide
```

</details>

> 第四十三条　市、县级市、区人民政府应当设立由有关部门、科研机构、高等学校、企业等方面专家组成的数据专家委员会，为数据相关活动提供决策咨询。

[第 43 条 · 数据专家委员会设置及咨询 · 查看 Lean 形式化](无锡市数据条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数据专家委员会设置及咨询。市、县级市、区人民政府应当设立由有关部门、科研机构、高等学校、企业等方面专家组成的数据专家委员会，为数据相关活动提供决策咨询。 -/
inductive GovernmentTier where
  | city | countyLevelCity | district | township

def committeeRequired : GovernmentTier → Bool
  | .city | .countyLevelCity | .district => true
  | .township => false

def performsCommitteeDuty (tier : GovernmentTier)
    (established consultingOnData : Bool) : Bool :=
  !committeeRequired tier || (established && consultingOnData)

theorem districtGovernmentHasCommitteeDuty (established consultingOnData : Bool) :
    performsCommitteeDuty .district established consultingOnData = (established && consultingOnData) := rfl

example : performsCommitteeDuty .countyLevelCity true true = true := by decide
example : performsCommitteeDuty .city true false = false := by decide
```

</details>

### [无锡市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303)

索引公布日 2018-12-30，施行日 2019-03-05。

> 第四十四条　因文明行为受到表彰的信息或者因不文明行为受到处罚的信息，有关部门应当依法录入公共信用信息系统。

[第 44 条 · 有关部门录入公共信用信息 · 查看 Lean 形式化](无锡市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门录入公共信用信息。文明行为表彰信息与不文明行为处罚信息，任有其一均触发依法录入公共信用信息系统的义务。 -/
def mustEnterPublicCreditInformation
    (commendedForCivilConduct punishedForUncivilConduct : Bool) : Bool :=
  commendedForCivilConduct || punishedForUncivilConduct

theorem punishedUncivilConductRequiresEntry :
    mustEnterPublicCreditInformation false true = true := rfl

example : mustEnterPublicCreditInformation true false = true := rfl
example : mustEnterPublicCreditInformation false false = false := rfl
```

</details>

> 第五十条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的，有关行政主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，有关行政主管部门应当从轻、减轻或者免予处罚。

[第 50 条 · 有关行政主管部门安排社会服务及处理罚款 · 查看 Lean 形式化](无锡市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关行政主管部门安排社会服务及处理罚款。对依本条例应受罚款且自愿参加相关社会服务的违法行为人，有关行政主管部门可按规定安排服务。行为人参加并完成相应服务后，部门应当从轻、减轻或者免予处罚。 -/
def mayArrangeCivilConductService
    (fineRequiredUnderOrdinance volunteersForRelatedService : Bool) : Bool :=
  fineRequiredUnderOrdinance && volunteersForRelatedService

def mustGrantCivilConductPenaltyRelief
    (fineRequiredUnderOrdinance volunteersForRelatedService participated completed : Bool) :
    Bool :=
  mayArrangeCivilConductService fineRequiredUnderOrdinance volunteersForRelatedService &&
    participated && completed

theorem participationWithoutCompletionDoesNotTriggerRelief
    (fineRequiredUnderOrdinance volunteersForRelatedService : Bool) :
    mustGrantCivilConductPenaltyRelief
      fineRequiredUnderOrdinance volunteersForRelatedService true false = false := by
  simp [mustGrantCivilConductPenaltyRelief]

example : mayArrangeCivilConductService true false = false := rfl
example : mustGrantCivilConductPenaltyRelief true true true true = true := rfl
example : mustGrantCivilConductPenaltyRelief true true false true = false := rfl
```

</details>

### [无锡市旅游业促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777)

索引公布日 2015-03-27，施行日 2015-06-01。

> 第二十七条　旅游宾馆、饭店、景区的用水、用电、用气，应当按照价格行政主管部门规定的优惠价格执行。

[第 27 条 · 优惠公用事业价格 · 查看 Lean 形式化](无锡市旅游业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优惠公用事业价格。列明的旅游经营场所的用水、用电、用气执行价格行政主管部门规定的优惠价格 -/
inductive TourismPremises where
  | touristHotel | touristRestaurant | scenicArea | other
inductive Utility where
  | water | electricity | gas | other

def appliesTourismPreferentialPrice : TourismPremises → Utility → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => true

theorem scenicAreaGasEligible :
    appliesTourismPreferentialPrice .scenicArea .gas = true := rfl

example : appliesTourismPreferentialPrice .touristHotel .electricity = true := rfl
example : appliesTourismPreferentialPrice .scenicArea .other = false := rfl
example : appliesTourismPreferentialPrice .other .water = false := rfl
```

</details>

> 第三十一条　机关、团体、企业、[事业单位](http://baike.baidu.com/view/65492.htm)等应当根据生产、工作的具体情况，并考虑职工本人意愿，统筹安排职工带薪年休假，为职工旅游休闲创造条件，促进旅游休闲消费。

[第 31 条 · 带薪年休假安排 · 查看 Lean 形式化](无锡市旅游业促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 带薪年休假安排。统筹安排应当兼顾生产工作具体情况及职工本人意愿 -/
def meetsCoordinatedLeaveRule
    (coordinated consideredWork consideredWorkerPreference : Bool) : Bool :=
  coordinated && consideredWork && consideredWorkerPreference

theorem leaveRequiresWorkerPreference (preference : Bool) :
    meetsCoordinatedLeaveRule true true preference = preference := rfl

example : meetsCoordinatedLeaveRule true true true = true := rfl
example : meetsCoordinatedLeaveRule true true false = false := rfl
```

</details>

### [无锡市旅游市场条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b)

索引公布日 2019-12-09，施行日 2020-05-19。

> 第十七条　旅游购物场所应当依法向旅游者提供有关商品的真实信息，明码标价，公平交易，不得销售假冒伪劣产品。

[第 17 条 · 旅游购物场所的商品交易 · 查看 Lean 形式化](无锡市旅游市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游购物场所的商品交易。核对真实信息、明码标价、公平交易和未销售假冒伪劣产品。 -/
def article17ShoppingComplies (truthful postedPrice fair counterfeitSale : Bool) : Bool :=
  truthful && postedPrice && fair && !counterfeitSale

theorem article17CounterfeitsDefeatCompliance (truthful postedPrice fair : Bool) :
    article17ShoppingComplies truthful postedPrice fair true = false := by
  simp [article17ShoppingComplies]

example : article17ShoppingComplies true true true false = true := by decide
example : article17ShoppingComplies true true true true = false := by decide
example : article17ShoppingComplies true false true false = false := by decide
```

</details>

> 第二十六条　旅行社、住宿、旅游交通以及高风险旅游项目的经营者应当根据国家有关规定投保相关责任保险，提示并协助旅游者购买相关人身意外保险。

[第 26 条 · 四类旅游经营者的保险义务 · 查看 Lean 形式化](无锡市旅游市场条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类旅游经营者的保险义务。旅行社、住宿、旅游交通和高风险旅游项目经营者按国家有关规定投保相关责任保险，并提示和协助旅游者购买有关人身意外保险。 -/
def article26InScope (agency lodging transport highRisk : Bool) : Bool :=
  agency || lodging || transport || highRisk

def article26InsuranceComplies (inScope liabilityInsured notified assisted : Bool) : Bool :=
  !inScope || (liabilityInsured && notified && assisted)

theorem article26AssistanceAlsoRequired :
    article26InsuranceComplies true true true false = false := by decide

example : article26InsuranceComplies (article26InScope false false true false)
    true true true = true := by decide
example : article26InsuranceComplies (article26InScope false false false true)
    false true true = false := by decide
```

</details>

### [无锡市档案管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab)

索引公布日 2011-05-25。

> 第二条　本条例所称档案，是指本市行政区域内过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、教育、科学、技术、文化、卫生、体育、宗教等活动直接形成的，对国家和社会有保存价值的各种文字、图表、声像、实物、电子文件等不同形式的历史记录。

[第 2 条 · 档案定义 · 查看 Lean 形式化](无锡市档案管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案定义。记录须在本市行政区域内由活动直接形成，具有国家和社会保存价值。载体形式不单独限制定义。 -/
def isArchive (withinCity directlyFormed preservationValue : Bool) : Bool :=
  withinCity && directlyFormed && preservationValue

theorem indirectRecordOutsideDefinition (withinCity preservationValue : Bool) :
    isArchive withinCity false preservationValue = false := by
  cases withinCity <;> rfl

example : isArchive true true true = true := rfl
example : isArchive true true false = false := rfl
example : isArchive false true true = false := rfl
```

</details>

> 第二十条　综合档案馆可以为无锡籍或者曾经在无锡工作过且具有一定影响的下列人员建立人物档案：
> （一）国际组织授予荣誉称号的；
> （二）获得国家级荣誉称号的；
> （三）在专业领域做出突出贡献的；
> （四）全国著名的社会各界杰出人士；
> （五）档案行政管理部门确定的其他人员。

[第 20 条 · 综合档案馆建立人物档案 · 查看 Lean 形式化](无锡市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合档案馆建立人物档案。无锡籍人员或者曾在无锡工作且有一定影响的人员，属于五类人员之一的，可以建立人物档案。 -/
def profileCategory (international national outstanding famous designated : Bool) : Bool :=
  international || national || outstanding || famous || designated

def mayCreateProfile (wuxiNative workedInWuxi influential international national outstanding famous designated : Bool) : Bool :=
  (wuxiNative || (workedInWuxi && influential)) &&
    profileCategory international national outstanding famous designated

theorem mayCreateProfile_of_connection_and_category
    (wuxiNative workedInWuxi influential international national outstanding famous designated : Bool)
    (connection : (wuxiNative || (workedInWuxi && influential)) = true)
    (category : profileCategory international national outstanding famous designated = true) :
    mayCreateProfile wuxiNative workedInWuxi influential international national outstanding famous designated = true := by
  simp [mayCreateProfile, connection, category]

example : mayCreateProfile false true true false false true false false = true := by decide
example : mayCreateProfile false true false false true false false false = false := by decide
example : mayCreateProfile true false false false false false false false = false := by decide
```

</details>

> 第三十二条　寄存在档案馆的档案，未经所有者同意，档案馆不得提供他人利用或者擅自公布；利用或者公布捐赠的档案，不得违反有关法律规定。

[第 32 条 · 档案馆提供他人利用或公布所寄存档案 · 查看 Lean 形式化](无锡市档案管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案馆提供他人利用或公布所寄存档案。寄存档案未经所有者同意，档案馆不得提供他人利用或者擅自公布。 -/
inductive DepositedArchiveAction where
  | provideToOthers
  | publish
  | preserve

def barsDepositedArchiveAction (ownerConsented : Bool) : DepositedArchiveAction → Bool
  | .provideToOthers => !ownerConsented
  | .publish => !ownerConsented
  | .preserve => false

theorem depositedArchive_bars_external_use_and_publication_without_consent :
    barsDepositedArchiveAction false .provideToOthers = true ∧
    barsDepositedArchiveAction false .publish = true := by decide

example : barsDepositedArchiveAction false .publish = true := by decide
example : barsDepositedArchiveAction true .provideToOthers = false := by decide
```

</details>

### [无锡市检察举报条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab)

施行日 1998-10-01。

> 第十五条　检察机关对于本机关管辖的举报，应当依法进行调查。
> 对不属检察机关管辖的举报，应当及时移送有关机关处理。凡有真实姓名举报的，应当将移送情况告知举报人。

[第 15 条 · 第二款实名举报移送告知 · 查看 Lean 形式化](无锡市检察举报条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款实名举报移送告知。对不属检察机关管辖的举报须及时移送，实名举报还须告知移送情况 -/
def transferNoticeRequired (outsideProcuratorialJurisdiction realName : Bool) : Bool :=
  outsideProcuratorialJurisdiction && realName

theorem transferNoticeRequired_iff (outsideProcuratorialJurisdiction realName : Bool) :
    transferNoticeRequired outsideProcuratorialJurisdiction realName = true ↔
      outsideProcuratorialJurisdiction = true ∧ realName = true := by
  cases outsideProcuratorialJurisdiction <;> cases realName <;> decide

example : transferNoticeRequired true true = true := by decide
example : transferNoticeRequired true false = false := by decide
example : transferNoticeRequired false true = false := by decide
```

</details>

> 第十七条　使用真实姓名的举报，检察机关在调查结束后，应当将调查结果或者处理情况在十五日内答复举报人。举报人对答复有异议的。可以向上级机关反映。

[第 17 条 · 调查结束后的实名举报答复期限 · 查看 Lean 形式化](无锡市检察举报条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查结束后的实名举报答复期限。检察机关应自调查结束起十五日内答复实名举报人，答复内容为调查结果或处理情况 -/
def replyCompliant (elapsedDays : Nat) (containsResult containsDisposition : Bool) : Bool :=
  decide (elapsedDays ≤ 15) && (containsResult || containsDisposition)

theorem replyCompliant_iff (elapsedDays : Nat) (containsResult containsDisposition : Bool) :
    replyCompliant elapsedDays containsResult containsDisposition = true ↔
      elapsedDays ≤ 15 ∧ (containsResult = true ∨ containsDisposition = true) := by
  simp [replyCompliant, Bool.and_eq_true, Bool.or_eq_true]

example : replyCompliant 15 false true = true := by decide
example : replyCompliant 16 true false = false := by decide
example : replyCompliant 15 false false = false := by decide
```

</details>

### [无锡市残疾人保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985)

索引公布日 2016-09-30，施行日 2017-01-01。

> 第三十六条　各级人民政府和有关部门应当将残疾人福利性单位和辅助性就业机构的产品或者服务纳入政府采购目录；在同等条件下，政府采购应当优先购买。

[第 36 条 · 同等条件下的政府采购 · 查看 Lean 形式化](无锡市残疾人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件下的政府采购。对残疾人福利性单位或辅助性就业机构的产品或服务，在同等条件下优先购买。 -/
def procurementPriority (welfareUnit supportedEmployment equalTerms : Bool) : Bool :=
  (welfareUnit || supportedEmployment) && equalTerms

theorem procurementPriority_iff (welfareUnit supportedEmployment equalTerms : Bool) :
    procurementPriority welfareUnit supportedEmployment equalTerms = true ↔
      (welfareUnit = true ∨ supportedEmployment = true) ∧ equalTerms = true := by
  cases welfareUnit <;> cases supportedEmployment <;> cases equalTerms <;> decide

example : procurementPriority false true true = true := by decide
example : procurementPriority true false false = false := by decide
```

</details>

> 第四十四条　市、县级市、区人民政府应当帮助和扶持残疾人参加社会保险。
> 参加居民养老保险的重度残疾人，其个人缴费按照最低档次缴费标准由政府给予全额补贴；参加居民基本医疗保险的重度残疾人，其个人缴费按照其对应的缴费标准由政府给予全额补贴。

[第 44 条 · 重度残疾人参加居民保险的个人缴费补贴 · 查看 Lean 形式化](无锡市残疾人保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重度残疾人参加居民保险的个人缴费补贴。重度残疾人参保时，居民养老保险按最低档、居民基本医疗保险按对应标准全额补贴。 -/
inductive ResidentInsurance where
  | pension
  | basicMedical

def fullSubsidy (severe enrolled : Bool) (insurance : ResidentInsurance)
    (minimum corresponding : Nat) : Nat :=
  if severe && enrolled then
    match insurance with
    | .pension => minimum
    | .basicMedical => corresponding
  else 0

theorem fullSubsidyRates (minimum corresponding : Nat) :
    fullSubsidy true true .pension minimum corresponding = minimum ∧
    fullSubsidy true true .basicMedical minimum corresponding = corresponding := by
  exact ⟨rfl, rfl⟩

example : fullSubsidy true true .basicMedical 100 250 = 250 := by decide
example : fullSubsidy true false .pension 100 250 = 0 := by decide
```

</details>

### [无锡市水土保持规定](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1)

索引公布日 2025-12-09，施行日 2026-03-01。

> 第四条　编制有关基础设施建设、土地开发利用、产业园区建设等涉及国土空间开发利用方面的规划，在实施过程中可能造成水土流失的，规划组织编制机关应当在规划中提出水土流失预防和治理对策措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
> 未提出水土流失预防和治理对策措施，或者提出的对策措施不符合要求，规划审批机关应当要求规划组织编制机关补充或者修改；未补充或者修改的，规划审批机关不予批准。

[第 4 条 · 国土空间开发利用规划的补充修改 · 查看 Lean 形式化](无锡市水土保持规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国土空间开发利用规划的补充修改。规划实施可能造成水土流失时，缺少对策或所列对策不合要求的须补充或者修改；未补充或者修改的不予批准。 -/
def refusePlanApproval (mayCauseLoss hasMeasures adequateMeasures remedied : Bool) : Bool :=
  mayCauseLoss && (!(hasMeasures && adequateMeasures)) && !remedied

theorem inadequateUnremediedPlanMustBeRefused (hasMeasures : Bool) :
    refusePlanApproval true hasMeasures false false = true := by
  cases hasMeasures <;> decide

example : refusePlanApproval true false false false = true := by decide
example : refusePlanApproval true false false true = false := by decide
example : refusePlanApproval false false false false = false := by decide
```

</details>

> 第八条　依法应当编制水土保持方案的生产建设项目投产使用前，生产建设单位应当按照规定的标准和要求组织验收水土保持设施，验收结果向社会公开并报审批水土保持方案的水行政主管部门备案。分期建设、分期投产使用的，其水土保持设施应当分期同步验收。
> 未经验收或者验收不合格的，生产建设项目不得投产使用。
> 水行政主管部门应当依法对水土保持设施验收情况开展核查。

[第 8 条 · 投产使用前水土保持设施验收 · 查看 Lean 形式化](无锡市水土保持规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投产使用前水土保持设施验收。依法应编制水土保持方案的项目，设施未经合格验收不得投产使用。分期项目按拟投产的相应期次判断。 -/
inductive FacilityAcceptance where
  | pending
  | failed
  | passed

def facilityAcceptanceBarsUse (requiresPlan : Bool) (status : FacilityAcceptance) : Bool :=
  requiresPlan && (match status with
    | .pending | .failed => true
    | .passed => false)

theorem incompleteOrFailedAcceptanceBarsUse (status : FacilityAcceptance)
    (h : status ≠ .passed) : facilityAcceptanceBarsUse true status = true := by
  cases status with
  | pending => decide
  | failed => decide
  | passed => exact False.elim (h rfl)

example : facilityAcceptanceBarsUse true .failed = true := by decide
example : facilityAcceptanceBarsUse true .passed = false := by decide
example : facilityAcceptanceBarsUse false .pending = false := by decide
```

</details>

### [无锡市水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十条　设置入河排污口，或者入河排污口位置、排放方式等需要调整的，应当依法经过生态环境部门批准。
> 市、县级市、区人民政府应当对本行政区域的入河排污口组织开展排查整治，明确责任主体，实施分类管理。
> 入河排污口的责任主体应当加强源头治理、排污通道巡查维护和入河排污口整治、规范化建设、维护管理等。

[第 20 条 · 第一款 · 查看 Lean 形式化](无锡市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。设置入河排污口或者需要调整其位置、排放方式的，须依法经生态环境部门批准 -/
def riverOutfallApprovalRequired (newOutlet moveOutlet changeDischargeMethod : Bool) : Bool :=
  newOutlet || moveOutlet || changeDischargeMethod

theorem riverOutfallApprovalTriggers :
    ∀ a b c, riverOutfallApprovalRequired a b c = true ↔
      a = true ∨ b = true ∨ c = true := by
  intro a b c
  cases a <;> cases b <;> cases c <;> decide

example : riverOutfallApprovalRequired false false true = true := by decide
example : riverOutfallApprovalRequired false false false = false := by decide
```

</details>

> 第四十三条　在地下水禁采区，除法律、法规规定的情形外，禁止任何单位和个人取用地下水。
> 市、县级市、区人民政府应当组织有关部门开展地下水状况调查评价，包括地下水资源调查评价、地下水污染调查评价和水文地质勘查评价等，并采取相应风险防范措施，保障地下水资源安全。地下水状况调查评价结论应当依法向社会公开。

[第 43 条 · 第一款 · 查看 Lean 形式化](无锡市水环境保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。禁采区内的地下水取用受禁止，法律、法规规定情形除外 -/
def groundwaterTakingProhibited (inProhibitedArea statutoryException : Bool) : Bool :=
  inProhibitedArea && !statutoryException

theorem groundwaterBanConditions :
    ∀ a b, groundwaterTakingProhibited a b = true ↔ a = true ∧ b = false := by
  intro a b
  cases a <;> cases b <;> decide

example : groundwaterTakingProhibited true false = true := by decide
example : groundwaterTakingProhibited true true = false := by decide
```

</details>

### [无锡市水资源节约利用条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a)

索引公布日 2026-10-20，施行日 2026-12-01。

> 第二十四条　规划用地面积二万平方米以上的新建建筑物，应当配套建设雨水净化、渗透和收集利用系统。
> 达到规定规划建筑面积的新建宾馆、饭店、学校、住宅区以及其他民用建筑，应当建设再生水或者雨水利用设施。

[第 24 条 · 新建建筑及新建民用建筑 · 查看 Lean 形式化](无锡市水资源节约利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建建筑及新建民用建筑。二万平方米用地门槛与规定建筑面积门槛各自触发相应配套义务。 -/
def rainwaterDuties (newBuilding civil meetsFloorThreshold : Bool) (siteArea : Nat) : Bool × Bool :=
  (newBuilding && decide (20000 ≤ siteArea), newBuilding && civil && meetsFloorThreshold)

theorem bothRainwaterDutiesAtThresholds (siteArea : Nat) (h : 20000 ≤ siteArea) :
    rainwaterDuties true true true siteArea = (true, true) := by
  simp [rainwaterDuties, h]

example : rainwaterDuties true true true 20000 = (true, true) := by decide
example : rainwaterDuties true true true 19999 = (false, true) := by decide
example : rainwaterDuties true false true 20000 = (true, false) := by decide
```

</details>

> 第二十五条　游泳池、水上娱乐设施以及达到规定日用水量的洗车、绿地用水项目，应当配套建设水循环或者雨水利用设施。

[第 25 条 · 游泳池、水上娱乐设施以及洗车、绿地用水项目 · 查看 Lean 形式化](无锡市水资源节约利用条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游泳池、水上娱乐设施以及洗车、绿地用水项目。游泳池和水上娱乐设施须配套建设水循环或雨水利用设施，洗车和绿地用水项目达到规定日用水量时也适用。 -/
inductive WaterProject where
  | pool | waterAmusement | carWash | greenSpace | other

def requiresReuseFacility (project : WaterProject) (dailyUse threshold : Nat) : Bool :=
  match project with
  | .pool | .waterAmusement => true
  | .carWash | .greenSpace => decide (threshold ≤ dailyUse)
  | .other => false

theorem qualifyingCarWashRequiresReuseFacility (dailyUse threshold : Nat)
    (h : threshold ≤ dailyUse) : requiresReuseFacility .carWash dailyUse threshold = true := by
  simp [requiresReuseFacility, h]

example : requiresReuseFacility .pool 1 10 = true := by decide
example : requiresReuseFacility .greenSpace 9 10 = false := by decide
example : requiresReuseFacility .greenSpace 10 10 = true := by decide
```

</details>

> 第三十八条　本条例自2026年12月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [无锡市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802)

索引公布日 2024-10-10，施行日 2024-12-01。

> 第三十一条　禁止围湖造地，禁止擅自围垦河道、圈圩养殖。
> 已经围湖造地，擅自围垦河道、圈圩养殖的，由水行政、农业农村、自然资源规划、生态环境等有关部门按照各自职责提出清退方案，报本级人民政府批准后实施。

[第 31 条 · 已实施的围湖造地、擅自围垦河道及擅自圈圩养殖 · 查看 Lean 形式化](无锡市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已实施的围湖造地、擅自围垦河道及擅自圈圩养殖。清退实施必须有职责部门提出的方案，并经本级政府批准。 -/
def removalProcedurePassed
    (lakeReclaimed riverReclaimedWithoutApproval enclosureFarmingWithoutApproval
      proposalByResponsibleDepartments approvedBySameLevelGovernment : Bool) : Bool :=
  (lakeReclaimed || riverReclaimedWithoutApproval || enclosureFarmingWithoutApproval) &&
    proposalByResponsibleDepartments && approvedBySameLevelGovernment
theorem removalBlockedWithoutApproval (lake river enclosure proposal : Bool) :
    removalProcedurePassed lake river enclosure proposal false = false := by
  simp [removalProcedurePassed]
example : removalProcedurePassed false true false true true = true := by decide
example : removalProcedurePassed true false false false true = false := by decide
example : removalProcedurePassed false false false true true = false := by decide
```

</details>

> 第三十六条　经依法批准的涉河建设与活动占用河道管理范围的，应当与水行政主管部门签订合同，明确占用范围和时间，并依法交纳资源使用费。具体办法由市水行政主管部门会同财政部门制定。

[第 36 条 · 依法批准且占用河道管理范围的涉河建设与活动 · 查看 Lean 形式化](无锡市河道管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准且占用河道管理范围的涉河建设与活动。触发义务后，须与水行政主管部门签订合同，明确占用范围和时间并依法交费。 -/
def occupancyRequirementsMet
    (lawfullyApproved occupiesManagedArea signedWithWaterAuthority
      scopeSpecified periodSpecified feePaidAsRequired : Bool) : Bool :=
  !(lawfullyApproved && occupiesManagedArea) ||
    (signedWithWaterAuthority && scopeSpecified && periodSpecified && feePaidAsRequired)
theorem missingOccupancyPeriodFails :
    occupancyRequirementsMet true true true true false true = false := by decide
example : occupancyRequirementsMet true true true true true true = true := by decide
example : occupancyRequirementsMet true true true true true false = false := by decide
example : occupancyRequirementsMet true false false false false false = true := by decide
```

</details>

### [无锡市测绘管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc)

索引公布日 2023-12-12，施行日 2023-12-12。

> 第十六条　从事测绘活动的单位应当依法取得测绘资质。市测绘主管部门受省测绘主管部门委托，审批相应等级测绘资质。

[第 16 条 · 市主管部门资质审批 · 查看 Lean 形式化](无锡市测绘管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市主管部门资质审批。将省主管部门委托与等级属于委托范围作为市主管部门审批的条件 -/
def cityMayApproveQualification (provincialDelegation coveredGrade : Bool) : Bool :=
  provincialDelegation && coveredGrade

theorem cityApprovalRequiresDelegationAndGrade (delegated covered : Bool) :
    cityMayApproveQualification delegated covered = true ↔
      delegated = true ∧ covered = true := by
  simp [cityMayApproveQualification]

example : cityMayApproveQualification true true = true := by decide
example : cityMayApproveQualification true false = false := by decide
example : cityMayApproveQualification false true = false := by decide
```

</details>

> 第四十一条　测绘单位违反本条例规定，情节严重的，测绘主管部门可以报请测绘资质审批机关依法降低其测绘资质等级或者吊销其测绘资质证书。

[第 41 条 · 严重违法的报请权限 · 查看 Lean 形式化](无锡市测绘管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重违法的报请权限。测绘单位违反本条例且情节严重时，测绘主管部门可以报请资质审批机关依法处理 -/
def qualificationReferralAllowed (violatedRegulation serious : Bool) : Bool :=
  violatedRegulation && serious

theorem seriousViolationEnablesReferral (violation serious : Bool) :
    qualificationReferralAllowed violation serious = true ↔
      violation = true ∧ serious = true := by
  simp [qualificationReferralAllowed]

example : qualificationReferralAllowed true true = true := by decide
example : qualificationReferralAllowed true false = false := by decide
example : qualificationReferralAllowed false true = false := by decide
```

</details>

### [无锡市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7)

索引公布日 2023-12-12，施行日 2024-02-01。

> 第十九条　实行施工图审查或者审批的建设项目，施工图审查机构或者专家评审委员会应当审查海绵城市设计专篇落实海绵城市建设管控指标的情况；其他建设项目，建设单位应当在施工图设计文件中落实海绵城市建设管控指标。

[第 19 条 · 建设项目施工图环节的海绵城市建设管控指标 · 查看 Lean 形式化](无锡市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目施工图环节的海绵城市建设管控指标。对实行施工图审查或审批的项目，由施工图审查机构或专家评审委员会审查设计专篇；其他项目由建设单位在施工图设计文件中落实指标。 -/
inductive IndicatorDuty where
  | reviewSpecialDesign
  | implementInConstructionDrawings
  deriving DecidableEq

def indicatorDuty (drawingReview drawingApproval : Bool) : IndicatorDuty :=
  if drawingReview || drawingApproval then .reviewSpecialDesign
  else .implementInConstructionDrawings

theorem approval_alone_requires_special_design_review :
    indicatorDuty false true = .reviewSpecialDesign := by decide

example : indicatorDuty true false = .reviewSpecialDesign := by decide
example : indicatorDuty false false = .implementInConstructionDrawings := by decide
```

</details>

> 第三十一条　禁止向海绵城市设施排放、倾倒易堵塞物以及易燃易爆、有毒有害、易腐蚀性物质等危害海绵城市设施的行为。

[第 31 条 · 设施排放倾倒禁令 · 查看 Lean 形式化](无锡市海绵城市建设管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施排放倾倒禁令。禁止向海绵城市设施排放、倾倒危害设施的所列及类似物质。 -/
def spongeCityDumpingBanned (spongeCityFacility dischargeOrDump harmfulSubstance : Bool) : Bool :=
  spongeCityFacility && dischargeOrDump && harmfulSubstance
theorem spongeCityDumpingBanIff (spongeCityFacility dischargeOrDump harmfulSubstance : Bool) :
    spongeCityDumpingBanned spongeCityFacility dischargeOrDump harmfulSubstance = true ↔
    spongeCityFacility = true ∧ dischargeOrDump = true ∧ harmfulSubstance = true := by
  simp [spongeCityDumpingBanned, Bool.and_eq_true, and_assoc]
example : spongeCityDumpingBanned true true true = true := by decide
example : spongeCityDumpingBanned true true false = false := by decide
```

</details>

> 第四十一条　违反本条例第二十四条第三款规定，未经验收或者验收不合格的海绵城市设施交付使用的，由住房城乡建设或者其他有关部门责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。

[第 41 条 · 未经验收或验收不合格即交付使用时的罚款幅度 · 查看 Lean 形式化](无锡市海绵城市建设管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经验收或验收不合格即交付使用时的罚款幅度。海绵城市设施已交付使用且未经或未通过验收时，罚款为工程合同价款的百分之二至百分之四，含上下限。以同一最小货币单位交叉相乘，不作金额取整。 -/
def fineAllowed (delivered accepted : Bool) (contractPrice fine : Nat) : Bool :=
  delivered && !accepted &&
    decide (2 * contractPrice ≤ 100 * fine) &&
    decide (100 * fine ≤ 4 * contractPrice)

theorem accepted_facility_excludes_article_fine (delivered : Bool) (price fine : Nat) :
    fineAllowed delivered true price fine = false := by
  cases delivered <;> simp [fineAllowed]

example : fineAllowed true false 10000 200 = true := by decide
example : fineAllowed true false 10000 400 = true := by decide
example : fineAllowed true false 10000 401 = false := by decide
example : fineAllowed false false 10000 300 = false := by decide
```

</details>

### [无锡市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53)

索引公布日 2024-08-09，施行日 2024-09-01。

> 第六条　维护消防安全是全社会的共同责任。任何单位和个人都有遵守消防法律法规、保护消防设施、学习消防知识、预防火灾和报告火警的义务。

[第 6 条 · 全文 · 查看 Lean 形式化](无锡市消防条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。单位和个人须履行守法、保护设施、学习、预防和报告义务。 -/
def fireDutiesMet6 (unit individual compliesLaw protectsFacilities learns prevents reports : Bool) : Bool := (unit || individual) && compliesLaw && protectsFacilities && learns && prevents && reports
theorem fireDutiesMet6Positive : fireDutiesMet6 false true true true true true true = true := rfl
example : fireDutiesMet6 false true true true true true true = true := rfl
example : fireDutiesMet6 true false true true true true false = false := rfl
```

</details>

> 第十三条　市、县级市、区公安机关应当履行下列消防工作职责：
> （一）查处职责范围内涉及消防安全的违法犯罪行为；
> （二）组织指导公安派出所按照分级分类监管要求开展日常消防监督检查和消防宣传教育活动；
> （三）协助维护火灾现场秩序，保护现场，参与火灾事故调查处理；
> （四）法律、法规、规章规定的其他消防工作职责。

[第 13 条 · 第（二）项的公安机关组织指导职责 · 查看 Lean 形式化](无锡市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项的公安机关组织指导职责。市、县级市、区公安机关应当组织指导公安派出所按分级分类监管要求开展日常消防监督检查和宣传教育。 -/
inductive PoliceOrganLevel where
  | city | countyCity | district | other

def mustOrganizeAndGuidePoliceStations : PoliceOrganLevel → Bool
  | .city | .countyCity | .district => true
  | .other => false

theorem policeGuidanceCoversCountyCityAndDistrict :
    mustOrganizeAndGuidePoliceStations .countyCity &&
      mustOrganizeAndGuidePoliceStations .district = true := by decide

example : mustOrganizeAndGuidePoliceStations .city = true := by decide
example : mustOrganizeAndGuidePoliceStations .other = false := by decide
```

</details>

> 第十五条　消防救援机构、住房城乡建设、公安机关、应急管理、市场监督管理以及其他有关部门和镇人民政府、街道办事处，应当依托全市统一的指挥调度平台，建立健全消防安全信息共享、执法协作、应急联合处置机制。
> 消防救援机构可以统筹调用镇人民政府、街道办事处的综合行政执法力量配合开展消防监督执法工作，建立联合执法、异地交叉执法检查机制。

[第 15 条 · 第一款的行政协作机制 · 查看 Lean 形式化](无锡市消防条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的行政协作机制。条文列举的部门和镇人民政府、街道办事处依托统一平台建立健全信息共享、执法协作和应急联合处置机制。 -/
def satisfiesCoordinationDuty
    (coveredBody usesCityPlatform sharesInformation cooperatesInEnforcement coordinatesResponse : Bool) :
    Bool :=
  !coveredBody ||
    (usesCityPlatform && sharesInformation && cooperatesInEnforcement && coordinatesResponse)

theorem missingEnforcementCooperationFails
    (platform information response : Bool) :
    satisfiesCoordinationDuty true platform information false response = false := by
  cases platform <;> cases information <;> cases response <;> rfl

example : satisfiesCoordinationDuty true true true true true = true := by decide
example : satisfiesCoordinationDuty true false true true true = false := by decide
```

</details>

### [无锡市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a)

索引公布日 2021-02-02，施行日 2021-05-01。

> 第十八条　未被认定为省级以上重要湿地，符合下列条件之一的，应当认定为市级重要湿地：
> （一）面积一百公顷以上的湖泊湿地、沼泽湿地和库塘湿地；
> （二）区位较为重要或者野生动植物分布较为集中的面积五十公顷以上的湖泊湿地、沼泽湿地和库塘湿地；
> （三）宽度十米以上、长度十千米以上的河流湿地；
> （四）重要水源涵养区、饮用或者备用水源保护区以及水土流失重点防治区等区域的湿地；
> （五）其他需要列入的重要湿地。

[第 18 条 · 市级重要湿地的认定 · 查看 Lean 形式化](无锡市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级重要湿地的认定。湖泊、沼泽和库塘适用面积条件，河流适用宽度和长度条件，特定区域和其他需要列入的情况作为独立分支，已获省级以上认定的情形排除 -/
inductive WetlandKind where
  | lakeMarshOrPond
  | river
  | other

def cityDesignationRequired (kind : WetlandKind) (areaHa widthM lengthKm : Rat)
    (provincialOrHigher importantLocation concentratedWildlife protectedArea otherNeed : Bool) :
    Bool :=
  !provincialOrHigher &&
    (protectedArea || otherNeed ||
      match kind with
      | .lakeMarshOrPond =>
          decide (100 ≤ areaHa) ||
            (decide (50 ≤ areaHa) && (importantLocation || concentratedWildlife))
      | .river => decide (10 ≤ widthM) && decide (10 ≤ lengthKm)
      | .other => false)

theorem provincialDesignationExcludesCityDesignation
    (kind : WetlandKind) (area width length : Rat)
    (location wildlife protectedArea otherNeed : Bool) :
    cityDesignationRequired kind area width length true location wildlife protectedArea otherNeed =
      false := by
  rfl

example : cityDesignationRequired .lakeMarshOrPond 50 0 0 false false true false false = true :=
  by decide
example : cityDesignationRequired .river 0 10 9 false false false false false = false :=
  by decide
```

</details>

> 第二十条　面积小于八公顷的湖泊湿地、沼泽湿地、库塘湿地，以及宽度十米以下、长度五千米以下的河流湿地，作为小微湿地管理。

[第 20 条 · 小微湿地标准 · 查看 Lean 形式化](无锡市湿地保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小微湿地标准。湖泊沼泽库塘面积应小于八公顷；河流宽度至十米、长度至五千米均含本数。面积用平方米，长宽用米。 -/
inductive WetlandType where
  | lake (area : Nat) | marsh (area : Nat) | reservoirOrPond (area : Nat) | river (width length : Nat)
def smallWetland : WetlandType → Bool
  | .lake area | .marsh area | .reservoirOrPond area => decide (area < 80000)
  | .river width length => decide (width ≤ 10 ∧ length ≤ 5000)
theorem riverSmallWetlandBounds (width length : Nat) :
    smallWetland (.river width length) = true ↔ width ≤ 10 ∧ length ≤ 5000 := by simp [smallWetland]
example : smallWetland (.river 10 5000) = true := by decide
example : smallWetland (.river 11 5000) = false := by decide
example : smallWetland (.lake 80000) = false := by decide
```

</details>

> 第三十四条　在确保湿地面积不减少、生态功能不受损、湿地资源再生能力不受影响，符合湿地保护规划的前提下，可以在湿地范围内开展湿地资源利用活动。

[第 34 条 · 湿地资源利用的四项前提 · 查看 Lean 形式化](无锡市湿地保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地资源利用的四项前提。面积、生态功能、资源再生能力及保护规划各构成一项前提 -/
def wetlandResourceUsePermitted (areaPreserved ecologyPreserved regenerationPreserved
    compliesWithPlan : Bool) : Bool :=
  areaPreserved && ecologyPreserved && regenerationPreserved && compliesWithPlan

theorem impairedRegenerationBlocksResourceUse (area ecology plan : Bool) :
    wetlandResourceUsePermitted area ecology false plan = false := by
  simp [wetlandResourceUsePermitted]

example : wetlandResourceUsePermitted true true true true = true := by decide
example : wetlandResourceUsePermitted true true false true = false := by decide
```

</details>

### [无锡市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139)

索引公布日 2023-08-09，施行日 2023-09-01。

> 第十一条　对燃气专项规划范围内的燃气设施建设工程，自然资源规划、行政审批等部门在依法核发建设项目用地预审与选址意见书时，应当就燃气设施建设是否符合燃气专项规划征求燃气主管部门意见；不需要核发建设项目用地预审与选址意见书的，自然资源规划、行政审批等部门在依法核发建设用地规划许可证或者乡村建设规划许可证时，应当就燃气设施建设是否符合燃气专项规划征求燃气主管部门意见。

[第 11 条 · 燃气专项规划范围内的建设工程征求意见 · 查看 Lean 形式化](无锡市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气专项规划范围内的建设工程征求意见。区分需核发用地预审与选址意见书和无需核发两种情形，识别自然资源规划、行政审批等部门征求燃气主管部门意见的节点。 -/
inductive GasPlanningDocument where
  | landPreselection | landPlanningPermit | ruralPlanningPermit

def gasPlanningConsultationDue (withinSpecialPlan needsPreselection : Bool)
    (document : GasPlanningDocument) : Bool :=
  withinSpecialPlan && (match document with
    | .landPreselection => needsPreselection
    | .landPlanningPermit | .ruralPlanningPermit => !needsPreselection)

theorem ruralPermitTriggersConsultationWithoutPreselection :
    gasPlanningConsultationDue true false .ruralPlanningPermit = true := rfl

example : gasPlanningConsultationDue true true .landPreselection = true := rfl
example : gasPlanningConsultationDue true true .landPlanningPermit = false := rfl
example : gasPlanningConsultationDue false false .ruralPlanningPermit = false := rfl
```

</details>

> 第十五条　燃气场站工程、市政中高压燃气管道工程的初步设计文件应当按照项目核准层级报本级燃气主管部门审查批准。

[第 15 条 · 初步设计文件的行政审查层级 · 查看 Lean 形式化](无锡市燃气管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初步设计文件的行政审查层级。燃气场站、市政中高压燃气管道两个工程类别的初步设计文件，按项目核准层级报本级燃气主管部门审查批准。 -/
inductive GasDesignProject where
  | station | municipalMediumHighPressurePipeline | other

def gasDesignReviewLevel {Level : Type} (project : GasDesignProject)
    (projectApprovalLevel : Level) : Option Level :=
  match project with
  | .station | .municipalMediumHighPressurePipeline => some projectApprovalLevel
  | .other => none

theorem pipelineReviewUsesProjectApprovalLevel {Level : Type} (level : Level) :
    gasDesignReviewLevel .municipalMediumHighPressurePipeline level = some level := rfl

example : gasDesignReviewLevel .station 2 = some 2 := rfl
example : gasDesignReviewLevel .other 2 = none := rfl
```

</details>

### [无锡市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d)

索引公布日 2021-10-09，施行日 2022-01-01。

> 第二十四条　新建物业项目明显分割成多个独立区域，并且配套设施设备、物业服务用房等各自独立配置的，可以确定为多个独立的物业管理区域。
> 已经投入使用但尚未划分物业管理区域的，由物业所在地的县级市、区物业管理行政主管部门会同街道办事处（镇人民政府）征求业主意见后确定物业管理区域，并予以公告。

[第 24 条 · 新建物业项目分区 · 查看 Lean 形式化](无锡市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建物业项目分区。新建项目明显分割成多个独立区域，且配套设施设备、物业服务用房等各自独立配置时，可以确定为多个独立的物业管理区域。 -/
def mayDesignateIndependentAreas (visiblySeparate facilitiesIndependent premisesIndependent : Bool) : Bool :=
  visiblySeparate && facilitiesIndependent && premisesIndependent

theorem servicePremisesRequiredForIndependentAreas (visiblySeparate facilitiesIndependent : Bool) :
    mayDesignateIndependentAreas visiblySeparate facilitiesIndependent false = false := by
  simp [mayDesignateIndependentAreas]

example : mayDesignateIndependentAreas true true true = true := by decide
example : mayDesignateIndependentAreas true true false = false := by decide
```

</details>

> 第二十五条　新建住宅以及用于销售的非住宅物业实行前期物业管理。
> 在业主、业主大会选聘物业服务企业之前，前期物业管理由建设单位负责。

[第 25 条 · 全文 · 查看 Lean 形式化](无锡市物业管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。新建住宅和供销售非住宅实行前期物业管理，业主选聘前由建设单位负责。 -/
def developerInitialPropertyDuty25 (newResidential nonResidentialForSale ownersSelectedService developer : Bool) : Bool := (newResidential || nonResidentialForSale) && !ownersSelectedService && developer
def initialPropertyManagementApplies25 (newResidential nonResidentialForSale : Bool) : Bool :=
  newResidential || nonResidentialForSale

example : initialPropertyManagementApplies25 true false = true := rfl
example : initialPropertyManagementApplies25 false false = false := rfl

theorem developerInitialPropertyDuty25Positive : developerInitialPropertyDuty25 false true false true = true := rfl
example : developerInitialPropertyDuty25 false true false true = true := rfl
example : developerInitialPropertyDuty25 false true true true = false := rfl
```

</details>

> 第三十六条　物业服务收费应当区分不同物业的性质和特点，遵循合理、公开、服务质量和价格相符原则。
> 未经业主大会同意，物业服务合同约定的服务标准和收费标准不得擅自调整。

[第 36 条 · 合同约定标准的调整 · 查看 Lean 形式化](无锡市物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合同约定标准的调整。未经业主大会同意，不得擅自调整物业服务合同约定的服务标准或收费标准。模型只识别本款所禁止的调整。 -/
def prohibitedContractAdjustment (serviceChanged feeChanged ownersAssemblyConsents : Bool) : Bool :=
  (serviceChanged || feeChanged) && !ownersAssemblyConsents

theorem feeAdjustmentAloneWithoutConsentForbidden :
    prohibitedContractAdjustment false true false = true := by decide

example : prohibitedContractAdjustment true false false = true := by decide
example : prohibitedContractAdjustment false true true = false := by decide
```

</details>

> 第五十二条　住宅专项维修资金的增值收益，除去业主房屋分户账滚存资金（利息）和必要管理费用外，剩余部分纳入住宅专项维修资金滚存使用。

[第 52 条 · 全文 · 查看 Lean 形式化](无锡市物业管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。维修资金增值收益扣除分户账滚存及必要管理费用，余额滚入维修资金。 -/
def maintenanceFundCarryover52 (gain householdCarry managementCost : Nat) : Nat :=
  gain - (householdCarry + managementCost)
theorem maintenanceFundBalance52 : maintenanceFundCarryover52 100 30 10 = 60 := by decide
example : maintenanceFundCarryover52 100 10 20 = 70 := by decide
example : maintenanceFundCarryover52 100 30 10 ≠ 70 := by decide
```

</details>

### [无锡市献血条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd)

索引公布日 2020-03-12，施行日 2020-06-14。

> 第九条　采血点布局按照固定采血点为主、流动采血点为补充的原则，综合考虑交通便利性、人流量等因素确定。

[第 9 条 · 全文 · 查看 Lean 形式化](无锡市献血条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。采血点布局须固定为主、流动补充，考虑交通和人流。 -/
def collectionSitePlan9 (fixedPrimary mobileSupplement transportConsidered footfallConsidered : Bool) : Bool := fixedPrimary && mobileSupplement && transportConsidered && footfallConsidered
theorem collectionSitePlan9Positive : collectionSitePlan9 true true true true = true := rfl
example : collectionSitePlan9 true true true true = true := rfl
example : collectionSitePlan9 false true true true = false := rfl
```

</details>

> 第十六条　报刊、广播、电视、网络等新闻媒体应当每年有计划地开展献血公益宣传，免费刊播献血公益广告。
> 车站、机场、码头、广场、公园、影剧院、商场、医院等公共场所和公交、地铁等公共交通工具的管理、运营单位，应当通过其设置或者管理的宣传栏、公共视听载体等设施，开展献血宣传。
> 鼓励其他具有广告发布资源的企业发布献血公益广告。

[第 16 条 · 第一款新闻媒体公益宣传 · 查看 Lean 形式化](无锡市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款新闻媒体公益宣传。新闻媒体每年应有计划地开展公益宣传，并免费刊播公益广告 -/
def newsMediaFulfillsPublicity (plannedAnnualPublicity freeAdvertisement : Bool) : Bool :=
  plannedAnnualPublicity && freeAdvertisement

theorem newsMediaPaidAdvertisementInsufficient (plannedAnnualPublicity : Bool) :
    newsMediaFulfillsPublicity plannedAnnualPublicity false = false := by
  cases plannedAnnualPublicity <;> decide

example : newsMediaFulfillsPublicity true true = true := by decide
example : newsMediaFulfillsPublicity false true = false := by decide
```

</details>

> 第十九条　血站应当按照规定向社会公布下列信息：
> （一）采血量、供血量和血液库存量；
> （二）医疗临床用血费用报销情况；
> （三）采血点的服务时间、地址和联系方式；
> （四）投诉举报受理方式及其程序。

[第 19 条 · 全文 · 查看 Lean 形式化](无锡市献血条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。血站须公布数量、报销、采血点服务信息和投诉举报方式及程序。 -/
def informationPublished19 (bloodStation quantities reimbursement contactScheduleAddress complaintMethodsAndProcess : Bool) : Bool := bloodStation && quantities && reimbursement && contactScheduleAddress && complaintMethodsAndProcess
theorem informationPublished19Positive : informationPublished19 true true true true true = true := rfl
example : informationPublished19 true true true true true = true := rfl
example : informationPublished19 true true true true false = false := rfl
```

</details>

> 第二十二条　献血者献全血的，每次可以选择献四百毫升、三百毫升或者二百毫升血液，献血间隔期不少于六个月。
> 献血者献成分血的，每次献血量及献血间隔期按照国家有关规定执行。

[第 22 条 · 第二款转引规则 · 查看 Lean 形式化](无锡市献血条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款转引规则。成分献血的献血量和间隔均按国家有关规定执行。 -/
def componentRuleApplies22 (componentDonation quantityFollowsNationalRules intervalFollowsNationalRules : Bool) : Bool := componentDonation && quantityFollowsNationalRules && intervalFollowsNationalRules
theorem componentRuleApplies22Positive : componentRuleApplies22 true true true = true := rfl
example : componentRuleApplies22 true true true = true := rfl
example : componentRuleApplies22 true true false = false := rfl
```

</details>

> 第三十条　提倡实施自体输血，鼓励医疗临床用血新技术的研究和推广。

[第 30 条 · 后半句 · 查看 Lean 形式化](无锡市献血条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 后半句。鼓励研究和推广医疗临床用血新技术。 -/
inductive PolicyActivity30 where
  | research | promotion | other

inductive PolicyObject30 where
  | newClinicalBloodUseTechnology | other

inductive NormativeForce30 where
  | encouragement | obligation
  deriving DecidableEq

def policyForce30 (activity : PolicyActivity30) (target : PolicyObject30) :
    Option NormativeForce30 :=
  match activity, target with
  | .research, .newClinicalBloodUseTechnology
  | .promotion, .newClinicalBloodUseTechnology => some .encouragement
  | _, _ => none

theorem clinicalPolicyEncouragesResearchAndPromotion30 :
    policyForce30 .research .newClinicalBloodUseTechnology = some .encouragement ∧
    policyForce30 .promotion .newClinicalBloodUseTechnology = some .encouragement :=
  ⟨rfl, rfl⟩

theorem clinicalPolicyDoesNotRequireActivity30 (activity : PolicyActivity30)
    (target : PolicyObject30) : policyForce30 activity target ≠ some .obligation := by
  cases activity <;> cases target <;> decide

example : policyForce30 .research .newClinicalBloodUseTechnology = some .encouragement := rfl
example : policyForce30 .research .other = none := rfl
example : policyForce30 .other .newClinicalBloodUseTechnology = none := rfl
```

</details>

> 第三十一条　对下列单位和个人，市、县级市、区人民政府和红十字会应当按照有关规定给予表扬和奖励：
> （一）无偿献血量累计一千毫升以上或者捐献造血干细胞的个人；
> （二）超额完成年度献血计划的单位；
> （三）在献血宣传、教育、组织、动员工作中成绩显著的单位和个人；
> （四）在采供血、医疗临床用血工作中成绩显著的单位和个人；
> （五）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
> （六）其他对献血事业作出特殊贡献的单位和个人。

[第 31 条 · 第二、三项对单位表扬和奖励 · 查看 Lean 形式化](无锡市献血条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三项对单位表扬和奖励。单位超额完成年度献血计划，或者在献血宣传、教育、组织、动员工作中成绩显著，满足所选项之一 -/
def unitQualifiesUnderItemsTwoOrThree (annualPlan actual : Nat)
    (outstandingPublicityEducationOrganizationOrMobilization : Bool) : Bool :=
  decide (annualPlan < actual) || outstandingPublicityEducationOrganizationOrMobilization

theorem unitExactlyMeetingPlanWithoutPublicityAchievement (annualPlan : Nat) :
    unitQualifiesUnderItemsTwoOrThree annualPlan annualPlan false = false := by
  simp [unitQualifiesUnderItemsTwoOrThree]

example : unitQualifiesUnderItemsTwoOrThree 10 11 false = true := by decide
example : unitQualifiesUnderItemsTwoOrThree 10 9 true = true := by decide
example : unitQualifiesUnderItemsTwoOrThree 10 10 false = false := by decide
```

</details>

> 第四十条　违反本条例规定，血站及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）采集、检测、制备、储存血液不符合国家规定的；
> （二）提供的医疗临床用血不符合国家规定标准的；
> （三）未按照规定管理、使用献血工作经费的；
> （四）泄露献血者个人信息的。

[第 40 条 · 第（三）、（四）项行政责任 · 查看 Lean 形式化](无锡市献血条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）、（四）项行政责任。血站或工作人员不合规管理使用经费或泄露个人信息时，直接责任人员依法受处分。 -/
def disciplinaryTrigger40 (stationOrStaff mishandledFunds disclosedPersonalInfo : Bool) : Bool := stationOrStaff && (mishandledFunds || disclosedPersonalInfo)
theorem disciplinaryTrigger40Positive : disciplinaryTrigger40 true false true = true := rfl
example : disciplinaryTrigger40 true false true = true := rfl
example : disciplinaryTrigger40 true false false = false := rfl
```

</details>

> 第四十一条　违反本条例规定，未经批准擅自拆除、迁移固定采血点的，由市、县级市人民政府责令改正。

[第 41 条 · 全文 · 查看 Lean 形式化](无锡市献血条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。未经批准拆迁固定采血点，由市或县级市人民政府责令改正。 -/
def correctionOrder41 (fixedPoint approved removed relocated cityGovernment countyCityGovernment : Bool) : Bool := fixedPoint && !approved && (removed || relocated) && (cityGovernment || countyCityGovernment)
theorem correctionOrder41Positive : correctionOrder41 true false false true false true = true := rfl
example : correctionOrder41 true false false true false true = true := rfl
example : correctionOrder41 true true true false true false = false := rfl
```

</details>

> 第四十四条　本条例所称血液，是指用于医疗临床的全血和成分血。
> 本条例所称亲属，包括献血者以及造血干细胞捐献者的配偶、父母、子女、兄弟姐妹、配偶的父母。
> 在本市献血的献血者以及造血干细胞捐献者的祖父母和外祖父母，享受本条例所称亲属的同等待遇。

[第 44 条 · 第二、三款 · 查看 Lean 形式化](无锡市献血条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款。法定亲属范围内享受待遇，在本市捐献者的祖辈享有同等待遇。 -/
def relativeTreatment44 (donor spouse parent child sibling spouseParent cityDonation grandparent : Bool) : Bool := donor && (spouse || parent || child || sibling || spouseParent || (cityDonation && grandparent))
theorem relativeTreatment44Positive : relativeTreatment44 true false false false false false true true = true := rfl
example : relativeTreatment44 true false false false false false true true = true := rfl
example : relativeTreatment44 true false false false false false false true = false := rfl
```

</details>

> 第四十五条　外省、市居民以及外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民在本市献血以及捐献造血干细胞的，享受同等待遇。

[第 45 条 · 全文 · 查看 Lean 形式化](无锡市献血条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举人员在本市献血或捐献造血干细胞享受同等待遇。 -/
def equalDonorTreatment45 (listedNonlocalGroup inCity donatedBlood donatedStemCells : Bool) : Bool := listedNonlocalGroup && inCity && (donatedBlood || donatedStemCells)
theorem equalDonorTreatment45Positive : equalDonorTreatment45 true true false true = true := rfl
example : equalDonorTreatment45 true true false true = true := rfl
example : equalDonorTreatment45 true false true false = false := rfl
```

</details>

### [无锡市生态补偿条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784)

索引公布日 2019-04-08，施行日 2019-06-01。

> 第六条　市、县级市、区人民政府应当将生态补偿与精准脱贫相结合，向经济薄弱的重点生态区域倾斜生态补偿资金，优先保障有劳动能力的贫困人口就地从事生态保护工作。

[第 6 条 · 补偿资金倾斜 · 查看 Lean 形式化](无锡市生态补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补偿资金倾斜。以经济薄弱和重点生态区域为本款所列资金倾斜条件 -/
def fundingPriority (economicallyWeak keyEcologicalArea : Bool) : Bool :=
  economicallyWeak && keyEcologicalArea

theorem fundingPriorityInKeyArea (economicallyWeak : Bool) :
    fundingPriority economicallyWeak true = economicallyWeak := by
  cases economicallyWeak <;> decide

example : fundingPriority true true = true := by decide
example : fundingPriority true false = false := by decide
```

</details>

> 第十三条　承担生态保护责任的下列组织和个人可以获得生态补偿：
> （一）镇人民政府、街道办事处以及县级市、区人民政府的其他派出机构；
> （二）集体经济组织或者村（居）民委员会；
> （三）集体经济组织成员；
> （四）市、县级市、区人民政府规定可以获得生态补偿的其他组织和个人。

[第 13 条 · 生态补偿对象 · 查看 Lean 形式化](无锡市生态补偿条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态补偿对象。列举四类对象，均须承担生态保护责任 -/
def compensationEligible
    (responsible publicBody collectiveBody collectiveMember governmentDesignated : Bool) :
    Bool :=
  responsible && (publicBody || collectiveBody || collectiveMember || governmentDesignated)

theorem noCompensationWithoutResponsibility
    (publicBody collectiveBody collectiveMember governmentDesignated : Bool) :
    compensationEligible false publicBody collectiveBody collectiveMember
      governmentDesignated = false := by
  rfl

example : compensationEligible true false false true false = true := by decide
example : compensationEligible true false false false false = false := by decide
example : compensationEligible false false false false true = false := by decide
```

</details>

### [无锡市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　生活垃圾分类管理遵循政府推动、全民参与、城乡统筹、属地管理、因地制宜、简便易行的原则，按照循序渐进、分步实施的步骤推进，提高生活垃圾减量化、资源化、无害化处理水平。

[第 3 条 · 垃圾分类管理原则、实施步骤和目标 · 查看 Lean 形式化](无锡市生活垃圾分类管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾分类管理原则、实施步骤和目标。分别登记政府推动等六项原则，循序渐进和分步实施两项步骤要求，以及减量化、资源化、无害化处理三项目标。 -/
inductive ClassificationPolicy where
  | governmentPromotion | universalParticipation | urbanRuralCoordination
  | territorialManagement | localAdaptation | simplicity
  | gradualProgress | phasedImplementation
  | wasteReduction | resourceRecovery | harmlessTreatment
  deriving DecidableEq

def classificationPrinciples : List ClassificationPolicy :=
  [.governmentPromotion, .universalParticipation, .urbanRuralCoordination,
   .territorialManagement, .localAdaptation, .simplicity]

def implementationSteps : List ClassificationPolicy :=
  [.gradualProgress, .phasedImplementation]

def treatmentGoals : List ClassificationPolicy :=
  [.wasteReduction, .resourceRecovery, .harmlessTreatment]

theorem localAdaptationAndPhasedImplementation :
    ClassificationPolicy.localAdaptation ∈ classificationPrinciples ∧
    ClassificationPolicy.phasedImplementation ∈ implementationSteps ∧
    ClassificationPolicy.harmlessTreatment ∈ treatmentGoals := by
  decide

example : ClassificationPolicy.resourceRecovery ∈ treatmentGoals := by decide
example : ClassificationPolicy.resourceRecovery ∉ implementationSteps := by decide
```

</details>

> 第二十四条　生活垃圾应当分类收集，禁止将已经分类投放的生活垃圾混合收集。
> 可回收物和有害垃圾应当定期收集；厨余垃圾和其他垃圾应当每天定时定点收集。

[第 24 条 · 生活垃圾分类收集 · 查看 Lean 形式化](无锡市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类收集。分别检验四类生活垃圾的收集安排，并禁止混合收集已经分类投放的垃圾。 -/
inductive CollectionCategory where
  | recyclable | hazardous | kitchen | other

def collectionScheduleMet (category : CollectionCategory)
    (regular daily fixedTime fixedPlace : Bool) : Bool :=
  match category with
  | .recyclable | .hazardous => regular
  | .kitchen | .other => daily && fixedTime && fixedPlace

def collectionMixingAllowed (sortedAtDisposal mixed : Bool) : Bool :=
  !(sortedAtDisposal && mixed)

theorem periodicRecyclingAndDailyKitchenWaste :
    collectionScheduleMet .recyclable true false false false = true ∧
    collectionScheduleMet .kitchen true false true true = false := by decide

example : collectionScheduleMet .other true true true true = true := by decide
example : collectionMixingAllowed true true = false := by decide
```

</details>

> 第二十七条　农村居民点生活垃圾纳入城市生活垃圾分类收集、运输系统。
> 人口分散的农村的生活垃圾无法纳入城市生活垃圾分类收集、运输系统的，在充分回收、合理利用基础上，可以因地制宜就近进行无害化处理。

[第 27 条 · 分散农村生活垃圾 · 查看 Lean 形式化](无锡市生活垃圾分类管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分散农村生活垃圾。农村居民点原则上纳入城市分类收运系统。人口分散且无法纳入时，充分回收、合理利用后可以因地制宜就近进行无害化处理。 -/
def nearbyTreatmentAllowed
    (dispersed urbanCollectionAvailable recovered reused suitable nearby harmless : Bool) : Bool :=
  dispersed && !urbanCollectionAvailable && recovered && reused && suitable && nearby && harmless

theorem availableUrbanCollectionBlocksLocalException :
    nearbyTreatmentAllowed true true true true true true true = false := by decide

example : nearbyTreatmentAllowed true false true true true true true = true := by decide
example : nearbyTreatmentAllowed true false true false true true true = false := by decide
```

</details>

### [无锡市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661)

索引公布日 2021-12-10，施行日 2022-02-01。

> 第十三条　在本市销售境外制造的电梯，制造单位没有在境内设立直销机构的，应当明确在境内注册的代理商，可以由代理商先行承担法律、法规规定的电梯制造单位的安全责任。

[第 13 条 · 在无锡销售境外制造电梯 · 查看 Lean 形式化](无锡市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在无锡销售境外制造电梯。未设境内直销机构时应明确在境内注册的代理商 -/
def agentDesignationMet (soldLocally madeOverseas domesticDirectOffice
    designatedDomesticAgent : Bool) : Bool :=
  !(soldLocally && madeOverseas && !domesticDirectOffice) || designatedDomesticAgent

theorem saleUnmetWithoutAgent :
    agentDesignationMet true true false false = false := by decide

example : agentDesignationMet true true false true = true := by decide
example : agentDesignationMet true true true false = true := by decide
example : agentDesignationMet false true false false = true := by decide
```

</details>

> 第十九条　电梯安装、改造、修理完成并经监督检验合格，电梯施工单位将钥匙、相关资料移交给电梯使用单位，即为交付使用。电梯施工单位应当在交付使用前采取措施保障电梯安全。

[第 19 条 · 电梯交付使用认定 · 查看 Lean 形式化](无锡市电梯安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯交付使用认定。施工完成并经监督检验合格后，钥匙及相关资料均须移交使用单位 -/
def elevatorDelivered (workFinished inspectionPassed keysTransferredToUser
    documentsTransferredToUser : Bool) : Bool :=
  workFinished && inspectionPassed && keysTransferredToUser && documentsTransferredToUser

theorem deliveryRequiresDocuments (finished inspected keys : Bool) :
    elevatorDelivered finished inspected keys false = false := by
  simp [elevatorDelivered]

example : elevatorDelivered true true true true = true := by decide
example : elevatorDelivered true false true true = false := by decide
```

</details>

> 第四十三条　除不可抗力外，电梯维护保养单位接到电梯困人故障报告后，应当在三十分钟内赶到现场实施救援，救援结束后应当及时做好记录，并对电梯进行检修，排除故障。

[第 43 条 · 电梯困人救援时限 · 查看 Lean 形式化](无锡市电梯安全管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯困人救援时限。不可抗力除外，接到报告后三十分钟内赶到现场救援，结束后及时记载、检修并排除故障。 -/
def elevatorRescueDeadline (forceMajeure : Bool) (reportToArrivalMinutes : Nat) : Bool :=
  forceMajeure || decide (reportToArrivalMinutes ≤ 30)
def elevatorRescueAftercare (timelyRecord repaired faultRemedied : Bool) : Bool :=
  timelyRecord && repaired && faultRemedied
theorem elevatorRescueDeadlineIff (reportToArrivalMinutes : Nat) :
    elevatorRescueDeadline false reportToArrivalMinutes = true ↔ reportToArrivalMinutes ≤ 30 := by
  simp [elevatorRescueDeadline]
example : elevatorRescueDeadline false 30 = true := by decide
example : elevatorRescueDeadline false 31 = false := by decide
example : elevatorRescueAftercare true true false = false := by decide
```

</details>

### [无锡市知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e)

索引公布日 2026-04-10，施行日 2026-04-26。

> 第十八条　鼓励单位和个人进行集成电路布图设计专有权、计算机软件著作权登记，支持集成电路企业和软件企业加强知识产权运用。对完成集成电路布图设计专有权、计算机软件著作权登记的单位和个人，可以按照规定给予奖励。

[第 18 条 · 知识产权登记奖励 · 查看 Lean 形式化](无锡市知识产权促进和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权登记奖励。单位或个人完成集成电路布图设计专有权登记或软件著作权登记后，可以依规定获奖励。 -/
def registrationRewardEligible (layout software applicableRules : Bool) : Bool :=
  (layout || software) && applicableRules

theorem registrationRewardCriteria (layout software applicableRules : Bool) :
    registrationRewardEligible layout software applicableRules = true ↔
      (layout = true ∨ software = true) ∧ applicableRules = true := by
  simp [registrationRewardEligible, Bool.and_eq_true, Bool.or_eq_true]

example : registrationRewardEligible false true true = true := by decide
example : registrationRewardEligible true false false = false := by decide
```

</details>

> 第四十一条　负有知识产权管理职责的部门依当事人申请，依照法律、法规规定对知识产权纠纷作出行政裁决。
> 优化行政裁决模式，对举证充分、事实清楚、权利义务关系明确的案件，可以依法简化处理程序，提升行政裁决案件办理效率。

[第 41 条 · 知识产权行政裁决简化处理 · 查看 Lean 形式化](无锡市知识产权促进和保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权行政裁决简化处理。举证充分、事实清楚、权利义务关系明确时，可以依法简化处理程序。 -/
def simplifiedHandlingConditions (evidenceSufficient factsClear relationsClear : Bool) : Bool :=
  evidenceSufficient && factsClear && relationsClear

theorem simplificationRequiresClearRecord (evidenceSufficient factsClear relationsClear : Bool)
    (h : simplifiedHandlingConditions evidenceSufficient factsClear relationsClear = true) :
    factsClear = true ∧ relationsClear = true := by
  simp [simplifiedHandlingConditions, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : simplifiedHandlingConditions true true true = true := by decide
example : simplifiedHandlingConditions true false true = false := by decide
```

</details>

### [无锡市社会医疗机构管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2)

索引公布日 2020-12-09，施行日 2021-01-01。

> 第二十条　社会医疗机构发生重大医疗纠纷，应当按照规定向所在地卫生健康部门报告，并采取封存、保留现场实物和资料等措施，不得伪造、涂改、销毁、隐匿证据及采取其他方式逃避责任。

[第 20 条 · 重大医疗纠纷的报告和证据保全 · 查看 Lean 形式化](无锡市社会医疗机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大医疗纠纷的报告和证据保全。发生重大医疗纠纷后，应依规向所在地卫生健康部门报告并采取规定的保全措施。 -/
def majorDisputeProceduresMet (major reportedLocally preserved : Bool) : Bool :=
  !major || (reportedLocally && preserved)

theorem majorDisputeMissingReport (preserved : Bool) :
    majorDisputeProceduresMet true false preserved = false := rfl

example : majorDisputeProceduresMet true true true = true := rfl
example : majorDisputeProceduresMet true true false = false := rfl
```

</details>

> 第二十五条　提供基本医疗卫生服务的非营利性社会医疗机构，在医学重点学科建设、临床重点专科建设、人才培养、等级晋升等方面享受公立医疗机构同等补助政策。
> 对受政府委托承担基本医疗、公共卫生服务和健康管理、突发公共事件应急处置任务及其他指令性任务的社会医疗机构，按照规定获得政府补偿。

[第 25 条 · 补助与政府补偿 · 查看 Lean 形式化](无锡市社会医疗机构管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补助与政府补偿。提供基本服务的非营利性社会医疗机构享同等补助；受政府委托承担所列任务的机构按规定获补偿。 -/
def socialMedicalInstitutionBenefits (nonprofit basicService entrustedForCoveredTask : Bool) : Bool × Bool :=
  (nonprofit && basicService, entrustedForCoveredTask)
theorem nonprofitBasicProviderSubsidy (nonprofit basicService entrustedForCoveredTask : Bool) :
    (socialMedicalInstitutionBenefits nonprofit basicService entrustedForCoveredTask).1 = true ↔
    nonprofit = true ∧ basicService = true := by
  simp [socialMedicalInstitutionBenefits, Bool.and_eq_true]
example : socialMedicalInstitutionBenefits true true false = (true, false) := by decide
example : socialMedicalInstitutionBenefits false true true = (false, true) := by decide
```

</details>

> 第二十六条　医疗保障、人力资源社会保障部门应当按照规定，将符合条件的社会医疗机构纳入基本医疗保险、生育保险、工伤保险定点医疗机构范围，并签订服务协议。

[第 26 条 · 定点纳入和协议签订 · 查看 Lean 形式化](无锡市社会医疗机构管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定点纳入和协议签订。有关部门应将符合条件的社会医疗机构按规定纳入定点医疗机构范围并签订服务协议。 -/
def designationDutiesMet (eligible designated agreementSigned : Bool) : Bool :=
  !eligible || (designated && agreementSigned)

theorem designationRequiresServiceAgreement (designated : Bool) :
    designationDutiesMet true designated false = false := by
  cases designated <;> rfl

example : designationDutiesMet true true true = true := rfl
example : designationDutiesMet true false true = false := rfl
```

</details>

### [无锡市社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第二十四条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治的原则，形成城乡统筹、线上线下融合、人防物防技防结合、打防管控一体的防控格局。

[第 24 条 · 社会治安防控原则 · 查看 Lean 形式化](无锡市社会治理促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会治安防控原则。坚持预防为主、打防并举、专群结合与群防群治，统筹城乡和线上线下，形成多方式一体化防控。 -/
def publicSafetyGovernance (preventionFirst preventionAndEnforcement professionalPublicPartnership communityParticipation urbanRuralCoordination onlineOfflineIntegration coordinatesPreventionMethods integratesEnforcementPreventionManagementAndControl : Bool) : Bool :=
  preventionFirst && preventionAndEnforcement && professionalPublicPartnership && communityParticipation && urbanRuralCoordination && onlineOfflineIntegration && coordinatesPreventionMethods && integratesEnforcementPreventionManagementAndControl

theorem publicSafetyGovernanceIff (preventionFirst preventionAndEnforcement professionalPublicPartnership communityParticipation urbanRuralCoordination onlineOfflineIntegration coordinatesPreventionMethods integratesEnforcementPreventionManagementAndControl : Bool) :
    publicSafetyGovernance preventionFirst preventionAndEnforcement professionalPublicPartnership communityParticipation urbanRuralCoordination onlineOfflineIntegration coordinatesPreventionMethods integratesEnforcementPreventionManagementAndControl = true ↔ preventionFirst = true ∧ preventionAndEnforcement = true ∧ professionalPublicPartnership = true ∧ communityParticipation = true ∧ urbanRuralCoordination = true ∧ onlineOfflineIntegration = true ∧ coordinatesPreventionMethods = true ∧ integratesEnforcementPreventionManagementAndControl = true := by
  simp [publicSafetyGovernance, Bool.and_eq_true, and_assoc]

example : publicSafetyGovernance true true true true true true true true = true := by decide
example : publicSafetyGovernance false true true true true true true true = false := by decide
example : publicSafetyGovernance true false true true true true true true = false := by decide
example : publicSafetyGovernance true true false true true true true true = false := by decide
example : publicSafetyGovernance true true true false true true true true = false := by decide
example : publicSafetyGovernance true true true true false true true true = false := by decide
example : publicSafetyGovernance true true true true true false true true = false := by decide
example : publicSafetyGovernance true true true true true true false true = false := by decide
example : publicSafetyGovernance true true true true true true true false = false := by decide
```

</details>

> 第二十六条　教育、公安、住房城乡建设、城市管理、交通运输、文广旅游、卫生健康等部门应当按照公共安全视频监控建设联网应用规范，运用物联网、大数据、人工智能等新技术，推进共享交换平台和联网共享体系建设，加强人员密集场所、重点单位、重要部位、住宅小区技防设施建设。

[第 26 条 · 部门协同与标准合规节选 · 查看 Lean 形式化](无锡市社会治理促进条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门协同与标准合规节选。相关部门依公共安全视频监控应用规范推进建设和联网共享，对所列场所履行安全建设行政职责。 -/
def publicVideoOversightGovernance (responsibleDepartmentsParticipate conformsToPublicSafetyStandards promotesSharingPlatform promotesJointSharingGovernance coversListedSiteCategories : Bool) : Bool :=
  responsibleDepartmentsParticipate && conformsToPublicSafetyStandards && promotesSharingPlatform && promotesJointSharingGovernance && coversListedSiteCategories

theorem publicVideoOversightGovernanceIff (responsibleDepartmentsParticipate conformsToPublicSafetyStandards promotesSharingPlatform promotesJointSharingGovernance coversListedSiteCategories : Bool) :
    publicVideoOversightGovernance responsibleDepartmentsParticipate conformsToPublicSafetyStandards promotesSharingPlatform promotesJointSharingGovernance coversListedSiteCategories = true ↔ responsibleDepartmentsParticipate = true ∧ conformsToPublicSafetyStandards = true ∧ promotesSharingPlatform = true ∧ promotesJointSharingGovernance = true ∧ coversListedSiteCategories = true := by
  simp [publicVideoOversightGovernance, Bool.and_eq_true, and_assoc]

example : publicVideoOversightGovernance true true true true true = true := by decide
example : publicVideoOversightGovernance false true true true true = false := by decide
example : publicVideoOversightGovernance true false true true true = false := by decide
example : publicVideoOversightGovernance true true false true true = false := by decide
example : publicVideoOversightGovernance true true true false true = false := by decide
example : publicVideoOversightGovernance true true true true false = false := by decide
```

</details>

> 第四十七条　村（居）民委员会应当依法召集村（居）民会议制定或者修改自治章程、村规民约、居民公约，落实村（居）务公开等民主管理制度，涉及村（居）民利益的社会治理重大事项应当由村（居）民会议或者村（居）民代表会议讨论决定。
> 加强村（居）民议事会、理事会、恳谈会等议事平台建设，完善议事规则，组织村（居）民开展民主协商。

[第 47 条 · 第一款重大事项议决 · 查看 Lean 形式化](无锡市社会治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款重大事项议决。涉及村（居）民利益的社会治理重大事项应由村（居）民会议或村（居）民代表会议讨论决定。 -/
inductive DeliberationForum where
  | residentsMeeting | representativesMeeting | other
  deriving DecidableEq

def majorMatterForumComplies (majorMatter affectsResidents : Bool)
    (forum : DeliberationForum) : Prop :=
  (majorMatter = true ∧ affectsResidents = true) →
    forum = .residentsMeeting ∨ forum = .representativesMeeting

theorem majorMatterForum (forum : DeliberationForum) :
    majorMatterForumComplies true true forum ↔
      forum = .residentsMeeting ∨ forum = .representativesMeeting := by
  simp [majorMatterForumComplies]

example : majorMatterForumComplies true true .representativesMeeting := by
  unfold majorMatterForumComplies
  decide

example : ¬ majorMatterForumComplies true true .other := by
  unfold majorMatterForumComplies
  decide
```

</details>

> 第六十条　人民法院、人民检察院应当运用司法建议、检察建议等形式，对平安建设、案件办理中发现的普遍性、倾向性、趋势性的社会治理重点难点热点问题提出建议，督促有关单位整改或者为社会治理科学决策提供参考，有关单位应当向司法机关反馈建议处理情况。

[第 60 条 · 处理司法建议或检察建议的反馈 · 查看 Lean 形式化](无锡市社会治理促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理司法建议或检察建议的反馈。有关单位处理司法机关建议后应反馈建议处理情况。 -/
def suggestionFeedbackComplies (relevantUnit receivedSuggestion feedbackSent : Bool) : Prop :=
  (relevantUnit = true ∧ receivedSuggestion = true) → feedbackSent = true

theorem missingFeedback (relevantUnit receivedSuggestion : Bool) :
    ¬ suggestionFeedbackComplies relevantUnit receivedSuggestion false ↔
      relevantUnit = true ∧ receivedSuggestion = true := by
  simp [suggestionFeedbackComplies]

example : suggestionFeedbackComplies true true true := by
  unfold suggestionFeedbackComplies
  decide

example : ¬ suggestionFeedbackComplies true true false := by
  unfold suggestionFeedbackComplies
  decide
```

</details>

### [无锡市社区戒毒康复条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b)

索引公布日 2015-07-31。

> 第九条　镇人民政府、街道办事处应当成立社区戒毒康复工作领导小组，确定社区戒毒康复工作机构和专职工作人员，并根据登记在册的吸毒人员数量，按照规定配备社区戒毒康复社会工作者。

[第 9 条 · 镇人民政府和街道办事处的组织及人员配置 · 查看 Lean 形式化](无锡市社区戒毒康复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇人民政府和街道办事处的组织及人员配置。成立领导小组；确定工作机构和专职人员；依登记人数及有关规定配备社会工作者 -/
def article9StaffingComplete (requiredByRegister : Nat → Nat → Bool)
    (registeredCount assignedWorkers : Nat)
    (leadershipGroup workOffice fullTimeStaff : Bool) : Bool :=
  leadershipGroup && workOffice && fullTimeStaff &&
    requiredByRegister registeredCount assignedWorkers

theorem staffingCompleteIffSocialWorkersComply
    (requiredByRegister : Nat → Nat → Bool) (registeredCount assignedWorkers : Nat) :
    article9StaffingComplete requiredByRegister registeredCount assignedWorkers
      true true true = true ↔ requiredByRegister registeredCount assignedWorkers = true := by
  simp [article9StaffingComplete]

example : article9StaffingComplete (fun registered workers => decide (registered ≤ workers))
    3 3 true true true = true := by decide

example : article9StaffingComplete (fun _ _ => true) 3 3 true false true = false := by decide
```

</details>

> 第三十一条　各级人民政府、街道办事处应当运用集中就业安置、分散就业安置、提供公益岗位、鼓励自主创业等方式，为社区戒毒康复人员提供就业机会，并根据社区戒毒康复人员情况进行就业培训。

[第 31 条 · 就业机会和就业培训 · 查看 Lean 形式化](无锡市社区戒毒康复条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就业机会和就业培训。以集中或分散安置、公益岗位、鼓励创业等方式提供就业机会，并根据人员情况开展培训 -/
def article31EmploymentServices
    (opportunitiesThroughSupport trainingSuitedToPerson : Bool) : Bool :=
  opportunitiesThroughSupport && trainingSuitedToPerson

theorem employmentServicesRequireTailoredTraining (trainingSuitedToPerson : Bool) :
    article31EmploymentServices true trainingSuitedToPerson = true ↔
      trainingSuitedToPerson = true := by
  simp [article31EmploymentServices]

example : article31EmploymentServices true true = true := by decide

example : article31EmploymentServices true false = false := by decide
```

</details>

### [无锡市禁止燃放烟花爆竹条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二条　本条例所称烟花爆竹，是指能产生烟、光、声响的各种烟花、鞭炮、礼花弹等。

[第 2 条 · 烟花爆竹定义 · 查看 Lean 形式化](无锡市禁止燃放烟花爆竹条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹定义。只形式化例示物品的行政分类。对未列举的物品保留是否符合原文定义这一待认定条件。 -/
inductive Product where
  | firework | firecracker | displayShell | other

def coveredProduct (product : Product) (otherMeetsDefinition : Bool) : Bool :=
  match product with
  | .other => otherMeetsDefinition
  | _ => true

theorem listedFirecrackerIncluded (otherMeetsDefinition : Bool) :
    coveredProduct .firecracker otherMeetsDefinition = true := rfl

example : coveredProduct .displayShell false = true := rfl
example : coveredProduct .other false = false := rfl
```

</details>

> 第五条　各级人民政府、各单位、各新闻宣传机构，应当开展禁止燃放烟花爆竹的宣传教育。
> 学校和家长有义务对青少年进行禁止燃放烟花爆竹的教育。

[第 5 条 · 宣传教育主体与对象 · 查看 Lean 形式化](无锡市禁止燃放烟花爆竹条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育主体与对象。各级人民政府、各单位、各新闻宣传机构负有宣传教育义务，学校和家长负有面向青少年的教育义务。 -/
def publicityEducationDue (government unit newsOrganization school parent youth : Bool) : Bool :=
  government || unit || newsOrganization || ((school || parent) && youth)

theorem youthEducationAppliesWithoutPublicityRole (school parent : Bool) :
    publicityEducationDue false false false school parent true = (school || parent) ∧
    publicityEducationDue false false false school parent false = false := by
  cases school <;> cases parent <;> decide

example : publicityEducationDue false false true false false false = true := by decide
example : publicityEducationDue false false false false true false = false := by decide
example : publicityEducationDue false false false false true true = true := by decide
```

</details>

> 第七条　禁止携带烟花爆竹进入商场、饭店、旅馆、娱乐等公共场所和乘坐公共交通工具。
> 禁止在托运、寄存和邮寄的行李、包裹、邮件中夹带烟花爆竹。

[第 7 条 · 携带和夹带禁令 · 查看 Lean 形式化](无锡市禁止燃放烟花爆竹条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携带和夹带禁令。禁止携带烟花爆竹进入公共场所或者乘坐公共交通工具，禁止在托运、寄存或邮寄的行李、包裹、邮件中夹带。 -/
def carryingProhibited (fireworks publicPlace publicTransport : Bool) : Bool :=
  fireworks && (publicPlace || publicTransport)

def concealmentProhibited
    (fireworks concealed checked deposited mailed : Bool) : Bool :=
  fireworks && concealed && (checked || deposited || mailed)

theorem transportCarryingProhibited (publicPlace : Bool) :
    carryingProhibited true publicPlace true = true := by
  cases publicPlace <;> rfl

theorem mailedConcealmentProhibited (checked deposited : Bool) :
    concealmentProhibited true true checked deposited true = true := by
  cases checked <;> cases deposited <;> rfl

example : carryingProhibited true true false = true := rfl
example : carryingProhibited true false false = false := rfl
example : concealmentProhibited true true false true false = true := rfl
example : concealmentProhibited true false true false false = false := rfl
```

</details>

> 第九条　从事婚丧喜庆服务的单位和个人，在禁止燃放烟花爆竹区域内不得提供代为购买、燃放烟花爆竹的相关服务。

[第 9 条 · 婚丧喜庆服务禁令 · 查看 Lean 形式化](无锡市禁止燃放烟花爆竹条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚丧喜庆服务禁令。在禁放区内，婚丧喜庆服务经营者不得提供代购或代放服务。 -/
def eventServiceProhibited
    (eventService inRestrictedZone buyingOnBehalf dischargeOnBehalf : Bool) : Bool :=
  eventService && inRestrictedZone && (buyingOnBehalf || dischargeOnBehalf)

theorem outsideZoneArticleDoesNotApply (eventService buying discharge : Bool) :
    eventServiceProhibited eventService false buying discharge = false := by
  cases eventService <;> rfl

example : eventServiceProhibited true true true false = true := rfl
example : eventServiceProhibited true true false true = true := rfl
example : eventServiceProhibited false true true true = false := rfl
```

</details>

### [无锡市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0)

索引公布日 2021-12-10，施行日 2022-02-01。

> 第二十二条　高等学校、科研院所等事业单位对其持有的科技成果，可以依法自主决定成果的实施、转让、许可或者作价投资等转化方式。科技成果转化所获得的收入全部留归单位，收益管理依照有关法律、法规规定执行。

[第 22 条 · 第二十二条第一句的列举方式 · 查看 Lean 形式化](无锡市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条第一句的列举方式。高等学校、科研院所等事业单位持有科技成果时，可以依法自主决定成果的实施、转让、许可或作价投资 -/
inductive ListedTransferMode where
  | implementation | transfer | license | investmentInKind
  deriving DecidableEq

def coveredAutonomousDecision (publicInstitution holdsResult actsLawfully : Bool)
    (_mode : ListedTransferMode) : Bool :=
  publicInstitution && holdsResult && actsLawfully

theorem lawfulInvestmentOfHeldResultIsCovered :
    coveredAutonomousDecision true true true .investmentInKind = true := rfl

example : coveredAutonomousDecision true true true .license = true := rfl
example : coveredAutonomousDecision true false true .transfer = false := rfl
example : coveredAutonomousDecision true true false .investmentInKind = false := rfl
```

</details>

> 第二十三条　高等学校、科研院所等利用财政性资金形成的职务科技成果，项目承担单位享有所有权的，鼓励按照权利与责任对等、贡献与回报匹配的原则，依法赋予科技成果完成人所有权和使用权，但不得影响国家安全、国家利益和重大社会公共利益。

[第 23 条 · 职务科技成果权利 · 查看 Lean 形式化](无锡市科技创新促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果权利。财政资金形成的职务科技成果在项目承担单位拥有所有权时，鼓励依法赋予完成者权利，须遵循贡献权责原则及国家安全等公共利益条件。 -/
def encouragesResearchRightsGrant (publicFunding institutionOwns lawful balancedRightsAndResponsibility
    contributionMatchesReward harmsNationalSecurity harmsNationalInterest harmsMajorPublicInterest : Bool) : Bool :=
  publicFunding && institutionOwns && lawful && balancedRightsAndResponsibility &&
  contributionMatchesReward && !harmsNationalSecurity && !harmsNationalInterest && !harmsMajorPublicInterest
theorem researchRightsPublicInterestLimit (publicFunding institutionOwns lawful balancedRightsAndResponsibility
    contributionMatchesReward harmsNationalInterest harmsMajorPublicInterest : Bool) :
    encouragesResearchRightsGrant publicFunding institutionOwns lawful balancedRightsAndResponsibility
      contributionMatchesReward true harmsNationalInterest harmsMajorPublicInterest = false := by
  simp [encouragesResearchRightsGrant]
example : encouragesResearchRightsGrant true true true true true false false false = true := by decide
example : encouragesResearchRightsGrant true true true true true false false true = false := by decide
```

</details>

> 第二十四条　高等学校、科研院所等单位应当推动科技成果转化，对于职务科技成果可以按照市场定价的原则，授权科技成果完成人以转让、许可或者入股等方式自主转化。
> 科技成果完成人在约定期限内没有转化，高等学校、科研院所依法授权他人进行转化的，科技成果完成人应当予以配合。

[第 24 条 · 第二十四条第二款 · 查看 Lean 形式化](无锡市科技创新促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第二款。成果完成人在约定期限内未转化，且高等学校、科研院所依法授权他人转化时，成果完成人应予配合 -/
def cooperationRequired (convertedWithinAgreement lawfulAuthorizationOfAnother : Bool) : Bool :=
  !convertedWithinAgreement && lawfulAuthorizationOfAnother

theorem timelyConversionExcludesCooperationTrigger (lawfulAuthorizationOfAnother : Bool) :
    cooperationRequired true lawfulAuthorizationOfAnother = false := rfl

example : cooperationRequired false true = true := rfl
example : cooperationRequired false false = false := rfl
```

</details>

### [无锡市精神卫生条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596)

索引公布日 2025-01-26，施行日 2025-03-01。

> 第二十九条　市、县级市、区人民政府及其有关部门应当为有劳动能力的精神障碍患者提供职业技能培训、就业指导等服务，为其从事力所能及的劳动创造条件，帮助其融入社会。
> 用人单位吸纳精神障碍患者就业，按照有关规定享受税收和就业创业扶持等优惠。

[第 29 条 · 第一款职业技能培训及就业指导服务对象 · 查看 Lean 形式化](无锡市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款职业技能培训及就业指导服务对象。对有劳动能力的精神障碍患者，市、县级市、区人民政府及其有关部门负有提供职业技能培训和就业指导等服务的义务。 -/
def employmentSupportApplies (mentalDisorderPatient ableToWork : Bool) : Bool :=
  mentalDisorderPatient && ableToWork

theorem workCapablePatientQualifies (mentalDisorderPatient : Bool) :
    employmentSupportApplies mentalDisorderPatient true = mentalDisorderPatient := by
  cases mentalDisorderPatient <;> rfl

example : employmentSupportApplies true true = true := rfl
example : employmentSupportApplies true false = false := rfl
```

</details>

> 第四十一条　市、县级市、区人民政府应当对家庭经济困难以及其他符合条件的严重精神障碍患者参加基本医疗保险的个人缴费部分，给予全额救助；对低保对象或者临时救助对象中的严重精神障碍患者，按照规定给予门诊和住院医疗费用救助。

[第 41 条 · 基本医疗保险个人缴费部分的全额救助 · 查看 Lean 形式化](无锡市精神卫生条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本医疗保险个人缴费部分的全额救助。严重精神障碍患者参加基本医疗保险，其家庭经济困难或者符合其他救助条件的，政府对个人缴费部分给予全额救助。 -/
def fullContributionAid
    (seriousMentalDisorder enrolled financiallyHardUp otherwiseEligible : Bool) : Bool :=
  seriousMentalDisorder && enrolled && (financiallyHardUp || otherwiseEligible)

theorem otherEligibilitySufficesForContributionAid (financiallyHardUp : Bool) :
    fullContributionAid true true financiallyHardUp true = true := by
  cases financiallyHardUp <;> rfl

example : fullContributionAid true true true false = true := rfl
example : fullContributionAid true false true true = false := rfl
```

</details>

### [无锡市职业教育条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9)

索引公布日 2025-04-09，施行日 2025-05-01。

> 第二十七条　教育、人力资源社会保障部门和职业学校应当建立健全“双师型”教师培养培训体系，加强具备理论教学和实践教学能力、具有相应专业技能以及行业组织、企业工作经历或者实践经验的“双师型”教师队伍建设。
> 对具有相关企业或者生产经营管理规定年限工作经历的专业课教师，在职务职称评聘和晋升、评优表彰等方面，同等条件下优先对待。

[第 27 条 · 第二款 · 查看 Lean 形式化](无锡市职业教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。具备规定年限的相关企业或者生产经营管理工作经历的专业课教师，在同等条件下享受规定事项优先对待。 -/
def experiencePriority (professionalCourse equalConditions enterpriseTenure managementTenure : Bool) : Bool :=
  professionalCourse && equalConditions && (enterpriseTenure || managementTenure)

theorem experience_priority (enterpriseTenure managementTenure : Bool) :
    experiencePriority true true enterpriseTenure managementTenure =
      (enterpriseTenure || managementTenure) := by rfl

example : experiencePriority true true false true = true := by decide
example : experiencePriority true false true true = false := by decide
```

</details>

> 第二十九条　职业学校教师在履行好岗位职责、完成本职工作的前提下，经所在学校同意，可以按照合作协议约定或者有关规定，在合作企业或者其他高校、科研机构、社会组织兼职，并直接取得合法报酬。

[第 29 条 · 全条 · 查看 Lean 形式化](无锡市职业教育条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。在履行岗位职责、完成本职工作且经所在学校同意的前提下，职业学校教师可以依据合作协议约定或者有关规定到列举的单位兼职并直接取得合法报酬。 -/
inductive PartTimeHost where
  | cooperatingEnterprise
  | otherUniversity
  | researchInstitution
  | socialOrganization
  | other

def PartTimeHost.listed : PartTimeHost → Bool
  | .cooperatingEnterprise | .otherUniversity | .researchInstitution | .socialOrganization => true
  | .other => false

def partTimePermission (dutiesPerformed workCompleted consent agreement rule : Bool)
    (host : PartTimeHost) : Bool :=
  dutiesPerformed && workCompleted && consent && (agreement || rule) && host.listed

theorem school_consent_required (dutiesPerformed workCompleted agreement rule : Bool)
    (host : PartTimeHost) :
    partTimePermission dutiesPerformed workCompleted false agreement rule host = false := by
  simp [partTimePermission]

example : partTimePermission true true true false true .researchInstitution = true := by decide
example : partTimePermission true true true true false .other = false := by decide
```

</details>

### [无锡市蔬菜基地条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65)

索引公布日 2011-07-16，施行日 2011-10-01。

> 第二十四条　蔬菜基地土地应当保持稳定。因公共利益确需征收的，按照有关法律、法规的规定，办理用地审批手续。

[第 24 条 · 蔬菜基地土地征收的用地审批 · 查看 Lean 形式化](无锡市蔬菜基地条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蔬菜基地土地征收的用地审批。因公共利益确需征收蔬菜基地土地的，应按有关法律、法规办理用地审批手续。 -/
def vegetableBaseApprovalRequired (vegetableBaseLand publicInterest necessaryTaking : Bool) : Bool :=
  vegetableBaseLand && publicInterest && necessaryTaking

theorem vegetableBaseExpropriationRequiresApproval :
    vegetableBaseApprovalRequired true true true = true := by decide

example : vegetableBaseApprovalRequired true true false = false := by decide
example : vegetableBaseApprovalRequired true false true = false := by decide
```

</details>

> 第二十八条　蔬菜基地的土地被征收后，用地单位自取得土地使用权一年以上不使用的，由市、县级市国土资源部门按照规定收取闲置费。连续二年以上不使用的，除收取闲置费外，按照法定权限和程序无偿收回、注销土地使用证，并将该幅土地交由原农村集体经济组织恢复蔬菜生产；原农村集体经济组织已不存在的，委托该幅土地所属的镇人民政府、街道办事处恢复蔬菜生产。

[第 28 条 · 征收后闲置土地的行政处置 · 查看 Lean 形式化](无锡市蔬菜基地条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收后闲置土地的行政处置。蔬菜基地土地被征收后，取得土地使用权一年以上不使用的，由市、县级市国土资源部门按规定收取闲置费。连续二年以上不使用的另触发无偿收回及注销手续，依法办理后按原农村集体经济组织是否存在确定恢复生产安排。 -/
def vegetableBaseIdleFee (expropriated : Bool) (continuousIdleYearsSinceAcquisition : Nat) : Bool :=
  expropriated && decide (1 ≤ continuousIdleYearsSinceAcquisition)

def vegetableBaseRecoveryRequired (expropriated : Bool) (continuousIdleYearsSinceAcquisition : Nat) : Bool :=
  expropriated && decide (2 ≤ continuousIdleYearsSinceAcquisition)

theorem twoYearsIdleAddsRecovery (years : Nat) (h : 2 ≤ years) :
    vegetableBaseIdleFee true years = true ∧ vegetableBaseRecoveryRequired true years = true := by
  have fee : 1 ≤ years := Nat.le_trans (by decide : 1 ≤ 2) h
  simp [vegetableBaseIdleFee, vegetableBaseRecoveryRequired, fee, h]

example : vegetableBaseIdleFee true 1 = true ∧ vegetableBaseRecoveryRequired true 1 = false := by decide
example : vegetableBaseIdleFee false 3 = false ∧ vegetableBaseRecoveryRequired false 3 = false := by decide
```

</details>

### [无锡市蠡湖景区条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4)

索引公布日 2018-09-21，施行日 2018-11-01。

> 第十八条　蠡湖景区内从事经营性活动的，应当与景区管理机构签订协议，并依法缴纳风景名胜资源有偿使用费，专项用于蠡湖景区保护和管理。
> 蠡湖景区水域内旅游项目的经营者，由景区管理机构通过公开竞争的方式确定。

[第 18 条 · 景区经营性活动 · 查看 Lean 形式化](无锡市蠡湖景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区经营性活动。景区内经营须签协议、缴费用；水域旅游经营者另须经公开竞争确定。 -/
def businessConditions (signed paid : Bool) : Prop := signed = true ∧ paid = true

def waterTourismConditions (signed paid publiclySelected : Bool) : Prop :=
  businessConditions signed paid ∧ publiclySelected = true

theorem waterTourismNeedsPublicSelection (signed paid publiclySelected : Bool)
    (conditions : waterTourismConditions signed paid publiclySelected) :
    publiclySelected = true := conditions.2

example : waterTourismConditions true true true := ⟨⟨rfl, rfl⟩, rfl⟩
example : ¬ waterTourismConditions true true false := by
  intro h
  cases h.2
```

</details>

> 第二十条　在蠡湖景区内从事下列活动，应当经景区管理机构审核，并依法报有关部门批准：
> （一）设置、张贴商业广告，设立指引标识；
> （二）砍伐、移植、修剪树木；
> （三）占用、挖掘道路或者绿地，埋设管线。

[第 20 条 · 景区内列举活动 · 查看 Lean 形式化](无锡市蠡湖景区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内列举活动。商业广告及指引标识、树木处置、占挖道路绿地及埋设管线均须经景区管理机构审核并依法报部门批准。 -/
inductive ReviewedActivity where
  | advertisementsOrSigns
  | treeWork
  | roadsGreenSpaceOrPipelines

def listedActivityClearance (_activity : ReviewedActivity) (reviewed approved : Bool) : Prop :=
  reviewed = true ∧ approved = true

theorem listedActivityNeedsDepartmentApproval (activity : ReviewedActivity) (reviewed : Bool) :
    ¬ listedActivityClearance activity reviewed false := by
  intro h
  cases h.2

example : listedActivityClearance .treeWork true true := ⟨rfl, rfl⟩
example : ¬ listedActivityClearance .advertisementsOrSigns false true := by
  intro h
  cases h.1
```

</details>

### [无锡市车联网发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7)

索引公布日 2023-01-31，施行日 2023-03-01。

> 第十五条　市场主体因特定应用场景需要，在现有公共基础设施上搭建车联网相关设备，依法提出申请的，相关公共基础设施管理部门应当给予支持。

[第 15 条 · 既有公共基础设施上的车联网设备申请 · 查看 Lean 形式化](无锡市车联网发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有公共基础设施上的车联网设备申请。市场主体为特定应用场景所需，在现有公共基础设施上搭建设备并依法申请的，相关管理部门应给予支持 -/
def infrastructureSupportRequired
    (marketActor specificNeed existingInfrastructure vehicleNetworkEquipment lawfulApplication : Bool) : Bool :=
  marketActor && specificNeed && existingInfrastructure && vehicleNetworkEquipment && lawfulApplication

theorem lawfulApplicationRequiresSupport :
    infrastructureSupportRequired true true true true true = true := rfl

example : infrastructureSupportRequired true true true true false = false := rfl
example : infrastructureSupportRequired true true false true true = false := rfl
```

</details>

> 第二十七条　鼓励和支持建设车联网领域重点实验室、产业创新中心、技术创新中心、制造业创新中心等创新载体。

[第 27 条 · 车联网创新载体支持 · 查看 Lean 形式化](无锡市车联网发展促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车联网创新载体支持。鼓励支持车联网重点实验室、产业、技术、制造业创新中心等载体。 -/
def vehicleNetworkInnovationSupport (networkedVehicleField listedOrSimilarInnovationBody : Bool) : Bool :=
  networkedVehicleField && listedOrSimilarInnovationBody
theorem vehicleNetworkInnovationSupportIff (networkedVehicleField listedOrSimilarInnovationBody : Bool) :
    vehicleNetworkInnovationSupport networkedVehicleField listedOrSimilarInnovationBody = true ↔
    networkedVehicleField = true ∧ listedOrSimilarInnovationBody = true := by
  simp [vehicleNetworkInnovationSupport, Bool.and_eq_true]
example : vehicleNetworkInnovationSupport true true = true := by decide
example : vehicleNetworkInnovationSupport false true = false := by decide
```

</details>

> 第四十三条　市、县级市、区人民政府及其有关部门应当创新政策措施，为车联网企业提供便捷化政务服务，营造稳定、公平、透明、可预期的营商环境。

[第 43 条 · 车联网企业政务服务的职责主体 · 查看 Lean 形式化](无锡市车联网发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车联网企业政务服务的职责主体。市、县级市、区人民政府及其有关部门应当为车联网企业提供便捷化政务服务 -/
inductive ServiceLevel where
  | city | countyLevelCity | district | other

inductive ServiceOffice where
  | government | relevantDepartment | other

def convenientServicesRequired (level : ServiceLevel) (office : ServiceOffice)
    (vehicleNetworkEnterprise : Bool) : Bool :=
  match level, office with
  | .other, _ | _, .other => false
  | _, _ => vehicleNetworkEnterprise

theorem coveredAuthoritiesProvideServices
    (level : ServiceLevel) (covered : level ≠ .other) :
    convenientServicesRequired level .government true = true ∧
    convenientServicesRequired level .relevantDepartment true = true := by
  cases level <;> simp_all [convenientServicesRequired]

example : convenientServicesRequired .countyLevelCity .relevantDepartment true = true := rfl
example : convenientServicesRequired .district .other true = false := rfl
example : convenientServicesRequired .city .government false = false := rfl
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

### [无锡市锡剧保护传承条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0)

索引公布日 2025-10-15，施行日 2025-11-01。

> 第四条　锡剧保护传承的对象包括下列具有历史、文学、美学、艺术价值的传统文化表现形式以及相关的实物、场所等：
> （一）锡剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等；
> （二）与锡剧相关的化妆技艺以及乐器、服装、道具、布景、头面等制作技艺；
> （三）与锡剧相关的历史档案、文献资料、影音资料、器具实物、场所设施等；
> （四）与锡剧相关的传统习俗；
> （五）与锡剧相关的其他需要保护传承的对象。

[第 4 条 · 保护传承对象 · 查看 Lean 形式化](无锡市锡剧保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护传承对象。在具有条文所列文化价值且与锡剧相关的前提下，前四项类别列入保护传承范围，第五项还要求有保护传承需要。 -/
inductive OperaObjectKind where
  | performance | craft | materialOrSite | custom | other

def coveredOperaObject (kind : OperaObjectKind)
    (related culturalValue preservationNeeded : Bool) : Bool :=
  related && culturalValue && (match kind with
    | .other => preservationNeeded
    | _ => true)

theorem otherObjectRequiresPreservationNeed (related culturalValue : Bool) :
    coveredOperaObject .other related culturalValue false = false := by
  cases related <;> cases culturalValue <;> decide

example : coveredOperaObject .craft true true false = true := by decide
example : coveredOperaObject .other true true false = false := by decide
example : coveredOperaObject .other true true true = true := by decide
```

</details>

> 第二十一条　加强与常州等锡剧流行区域的交流协作，推动锡剧保护传承区域合作，协同举办锡剧展演，协作开展锡剧剧目创排、锡剧人才培养等。

[第 21 条 · 锡剧区域协作 · 查看 Lean 形式化](无锡市锡剧保护传承条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 锡剧区域协作。与常州等锡剧流行地加强交流，协同展演、剧目创排及人员培养。 -/
def xijuRegionalCooperation (exchangesWithPopularRegions supportsJointPreservation jointPerformances jointCreationAndRehearsal jointTalentDevelopment : Bool) : Bool :=
  exchangesWithPopularRegions && supportsJointPreservation && jointPerformances && jointCreationAndRehearsal && jointTalentDevelopment

theorem xijuRegionalCooperationIff (exchangesWithPopularRegions supportsJointPreservation jointPerformances jointCreationAndRehearsal jointTalentDevelopment : Bool) :
    xijuRegionalCooperation exchangesWithPopularRegions supportsJointPreservation jointPerformances jointCreationAndRehearsal jointTalentDevelopment = true ↔ exchangesWithPopularRegions = true ∧ supportsJointPreservation = true ∧ jointPerformances = true ∧ jointCreationAndRehearsal = true ∧ jointTalentDevelopment = true := by
  simp [xijuRegionalCooperation, Bool.and_eq_true, and_assoc]

example : xijuRegionalCooperation true true true true true = true := by decide
example : xijuRegionalCooperation false true true true true = false := by decide
example : xijuRegionalCooperation true false true true true = false := by decide
example : xijuRegionalCooperation true true false true true = false := by decide
example : xijuRegionalCooperation true true true false true = false := by decide
example : xijuRegionalCooperation true true true true false = false := by decide
```

</details>

> 第二十三条　市、县级市、区人民政府对为锡剧保护传承作出重要贡献的单位和个人，按照有关规定给予奖励。

[第 23 条 · 重要贡献奖励 · 查看 Lean 形式化](无锡市锡剧保护传承条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要贡献奖励。市、县级市、区人民政府按照有关规定，对作出重要锡剧保护传承贡献的单位和个人给予奖励。 -/
inductive RewardRecipient where
  | organization | individual | other

def hasAwardDuty (competentGovernment importantContribution : Bool)
    (recipient : RewardRecipient) : Bool :=
  competentGovernment && importantContribution && (match recipient with
    | .organization | .individual => true
    | .other => false)

theorem bothRecipientKindsCovered :
    hasAwardDuty true true .organization = true ∧
    hasAwardDuty true true .individual = true := by decide

example : hasAwardDuty true true .individual = true := by decide
example : hasAwardDuty true false .organization = false := by decide
example : hasAwardDuty false true .organization = false := by decide
```

</details>

### [无锡市预防职务犯罪条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758)

施行日 2001-08-01。

> 第十七条　国家工作人员及其他公民有权对预防职务犯罪工作提出建议，有权对单位的制度不健全、管理混乱等现象提出批评意见。有关单位对建议或者批评意见应当研究处理。

[第 17 条 · 有关单位处理意见的义务 · 查看 Lean 形式化](无锡市预防职务犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关单位处理意见的义务。公民提出预防建议或针对制度管理问题提出批评的，有关单位应当研究处理 -/
def opinionHandlingRequired (concernedUnit preventionSuggestion managementCriticism : Bool) : Bool :=
  concernedUnit && (preventionSuggestion || managementCriticism)

theorem opinionTriggersHandling (suggestion criticism : Bool) :
    opinionHandlingRequired true suggestion criticism = true ↔
      suggestion = true ∨ criticism = true := by
  cases suggestion <;> cases criticism <;> decide

example : opinionHandlingRequired true false true = true := by decide
example : opinionHandlingRequired false true true = false := by decide
```

</details>

> 第二十三条　公民、法人或者其他组织发现涉嫌职务犯罪的行为，有权向检察机关举报。检察机关应当受理并调查处理。

[第 23 条 · 向检察机关举报的权利 · 查看 Lean 形式化](无锡市预防职务犯罪条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向检察机关举报的权利。发现涉嫌职务犯罪后，公民、法人或其他组织都有权向检察机关举报 -/
inductive OffenseReporter where
  | citizen | legalPerson | otherOrganization

def canReportSuspectedOffense (reporter : OffenseReporter)
    (discoveredSuspectedOffense toProcuratorate : Bool) : Bool :=
  match reporter with
  | .citizen | .legalPerson | .otherOrganization =>
    discoveredSuspectedOffense && toProcuratorate

theorem listedReportersUseSameReportConditions (reporter : OffenseReporter)
    (discoveredSuspectedOffense toProcuratorate : Bool) :
    canReportSuspectedOffense reporter discoveredSuspectedOffense toProcuratorate = true ↔
      discoveredSuspectedOffense = true ∧ toProcuratorate = true := by
  cases reporter <;> cases discoveredSuspectedOffense <;> cases toProcuratorate <;> decide

example : canReportSuspectedOffense .legalPerson true true = true := by decide
example : canReportSuspectedOffense .otherOrganization false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [无锡市不动产登记条例](原文/无锡市不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134) | 71 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列四项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L234) · [第 6 条 · 分句条件义务](条文补录601.lean#L14) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 选项和禁令分句分别核对](条文补录10301.lean#L12) · [第 9 条 · 列举情形之一](条文补录301.lean#L14) · [第 10 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [第 14 条 · 数量下限](条文补录101.lean#L13) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L238) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [22](无锡市不动产登记条例.lean#L11) · [第 23 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 选择分支的明文例外](条文补录11501.lean#L12) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 27 条 · 办理场合下的义务记录](条文补录12301.lean#L13) · [28](无锡市不动产登记条例.lean#L34) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 30 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 32 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 33 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 34 条 · 条件许可行为](条文补录901.lean#L12) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 36 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 37 条 · 条件许可行为](条文补录901.lean#L38) · [第 38 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 39 条 · 条件许可行为](条文补录901.lean#L51) · [第 40 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 41 条 · 条件义务](条文补录401.lean#L54) · [第 42 条 · 条件义务](条文补录401.lean#L67) · [第 43 条 · 列举情形之一](条文补录301.lean#L34) · [第 44 条 · 列举情形之一](条文补录301.lean#L55) · [第 45 条 · 条件许可行为](条文补录901.lean#L64) · [第 46 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 47 条 · 任一情形](条文补录001.lean#L14) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 49 条 · 分句条件义务](条文补录601.lean#L40) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 51 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 53 条 · 日数余量](条文补录001.lean#L32) · [第 54 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 55 条 · 阶段义务](条文补录501.lean#L15) · [第 56 条 · 义务](行为规范001.lean#L242) · [第 57 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 58 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 59 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 60 条 · 义务](行为规范001.lean#L246) · [第 61 条 · 同句分段核对义务与义务](条文补录14806.lean#L12) · [第 62 条 · 条件义务](条文补录401.lean#L80) · [第 63 条 · 条件义务](条文补录401.lean#L93) · [第 64 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 65 条 · 任一情形](条文补录001.lean#L47) · [第 66 条 · 工作日数余量](条文补录001.lean#L65) · [第 67 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 69 条 · 列举行为择一核对](条文补录4201.lean#L11) · [70](无锡市不动产登记条例.lean#L82) · [第 71 条 · 何时开始施行](条文补录14201.lean#L14) |
| [无锡市义务教育均衡发展条例](原文/无锡市义务教育均衡发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L77) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 条件义务](条文补录401.lean#L106) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 10 条 · 两项禁止](条文补录601.lean#L66) · [11](无锡市义务教育均衡发展条例.lean#L11) · [12](无锡市义务教育均衡发展条例.lean#L35) · [第 13 条 · 制定文件](条文补录1601.lean#L25) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 规定要求核对](条文补录1401.lean#L13) · [第 18 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 并列三项任务](条文补录1101.lean#L26) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 23 条 · 并列四项任务](条文补录1101.lean#L39) · [第 24 条 · 并列五项任务](条文补录1101.lean#L52) · [第 25 条 · 义务与禁止](条文补录601.lean#L79) · [第 26 条 · 加强工作](条文补录1701.lean#L25) · [第 27 条 · 并列三项任务](条文补录1101.lean#L65) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 29 条 · 加强工作](条文补录1701.lean#L38) · [第 30 条 · 推动职责核对](条文补录2801.lean#L13) · [第 31 条 · 并列义务](条文补录401.lean#L119) · [第 32 条 · 并列义务](条文补录401.lean#L132) · [第 33 条 · 制定文件](条文补录1601.lean#L38) · [第 34 条 · 并列义务](条文补录401.lean#L145) · [第 35 条 · 会同办理](条文补录1201.lean#L13) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 38 条 · 任一情形](条文补录001.lean#L78) · [第 39 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 40 条 · 条件义务](条文补录401.lean#L158) · [第 41 条 · 何时开始施行](条文补录001.lean#L95) |
| [无锡市产品质量监督管理条例](原文/无锡市产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 法律法规转致](条文补录1001.lean#L26) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 数量上限](条文补录101.lean#L33) · [第 7 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [10](无锡市产品质量监督管理条例.lean#L11) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L253) · [第 13 条 · 及时办理](条文补录1201.lean#L26) · [第 14 条 · 日数余量](条文补录001.lean#L108) · [第 15 条 · 义务](行为规范001.lean#L257) · [第 16 条 · 日数余量](条文补录001.lean#L122) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L261) · [第 19 条 · 条件权利行使](条文补录901.lean#L77) · [第 20 条 · 规定要求核对](条文补录1401.lean#L26) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [22](无锡市产品质量监督管理条例.lean#L26) · [第 23 条 · 附件内容核对](条文补录3001.lean#L12) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [25](无锡市产品质量监督管理条例.lean#L57) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 27 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 31 条 · 罚款区间](数值规则.lean#L25) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 33 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 34 条 · 同版引款前件](条文补录10201.lean#L12) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 36 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 37 条 · 罚款区间](条文补录001.lean#L136) · [第 38 条 · 办理管理主体](条文补录2201.lean#L12) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 40 条 · 条件许可行为](条文补录901.lean#L90) · [第 41 条 · 何时开始施行](条文补录14201.lean#L28) |
| [无锡市企业工资集体协商条例](原文/无锡市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L268) · [第 6 条 · 义务](行为规范001.lean#L272) · [第 7 条 · 清单义务适用](条文补录2001.lean#L13) · [8](无锡市企业工资集体协商条例.lean#L11) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 11 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [15](无锡市企业工资集体协商条例.lean#L28) · [第 16 条 · 分项义务](条文补录301.lean#L94) · [第 17 条 · 规定要求核对](条文补录1401.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L276) · [第 19 条 · 义务与禁止](条文补录601.lean#L105) · [第 20 条 · 日数余量](条文补录001.lean#L149) · [第 21 条 · 义务](行为规范001.lean#L280) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 工作日数余量](条文补录001.lean#L163) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 25 条 · 日数余量](条文补录001.lean#L179) · [第 26 条 · 期限余量](数值规则.lean#L38) · [第 27 条 · 禁止行为](条文补录001.lean#L192) · [第 28 条 · 周期办理](条文补录1201.lean#L39) · [第 29 条 · 数量上限](条文补录101.lean#L46) · [第 30 条 · 任一情形](条文补录001.lean#L210) · [第 31 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 组织实施主体](条文补录2201.lean#L25) · [第 33 条 · 日数余量](条文补录001.lean#L226) · [第 34 条 · 完整前件与禁止分支](条文补录13201.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L284) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 38 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 39 条 · 义务](行为规范001.lean#L288) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L241) · [第 42 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 43 条 · 责令事项核对](条文补录2601.lean#L12) · [第 44 条 · 罚款区间](条文补录001.lean#L255) · [第 45 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 48 条 · 分句条件义务](条文补录601.lean#L118) · [第 49 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 50 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 51 条 · 何时开始施行](条文补录001.lean#L270) |
| [无锡市优化营商环境条例](原文/无锡市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60) | 87 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 并列四项任务](条文补录1101.lean#L78) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 义务](行为规范001.lean#L295) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 10 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L299) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 14 条 · 义务与禁止](条文补录601.lean#L131) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 17 条 · 工作日数余量](条文补录001.lean#L283) · [第 18 条 · 并列三项任务](条文补录1101.lean#L91) · [第 19 条 · 义务与禁止](条文补录601.lean#L144) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 23 条 · 并列四项任务](条文补录1101.lean#L104) · [第 24 条 · 并列四项任务](条文补录1101.lean#L117) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 会同办理](条文补录1201.lean#L52) · [第 27 条 · 并列五项任务](条文补录1101.lean#L130) · [第 28 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 29 条 · 公示公开要求](条文补录2401.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L303) · [第 31 条 · 义务与禁止](条文补录601.lean#L157) · [第 32 条 · 层级履行核对](条文补录4701.lean#L58) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 34 条 · 并列五项任务](条文补录1101.lean#L143) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L307) · [37](无锡市优化营商环境条例.lean#L11) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 39 条 · 统筹推进职责核对](条文补录2801.lean#L26) · [40](无锡市优化营商环境条例.lean#L28) · [第 41 条 · 鼓励事项](条文补录1501.lean#L12) · [第 42 条 · 期限余量](数值规则.lean#L51) · [第 43 条 · 可选办理方式](条文补录3101.lean#L110) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 45 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 46 条 · 义务](行为规范001.lean#L311) · [第 47 条 · 义务](行为规范001.lean#L315) · [第 48 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 49 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 51 条 · 并列义务](条文补录401.lean#L171) · [第 52 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 55 条 · 并列义务](条文补录401.lean#L184) · [第 56 条 · 及时办理](条文补录1201.lean#L65) · [第 57 条 · 条件禁止](条文补录401.lean#L197) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 59 条 · 分句条件义务](条文补录601.lean#L170) · [第 60 条 · 加强工作](条文补录1701.lean#L64) · [第 61 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 62 条 · 推进职责核对](条文补录2801.lean#L39) · [第 63 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 64 条 · 层级履行核对](条文补录4701.lean#L73) · [第 65 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 66 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 67 条 · 并列五项任务](条文补录1101.lean#L156) · [第 68 条 · 并列四项任务](条文补录1101.lean#L169) · [第 69 条 · 层级履行核对](条文补录4701.lean#L88) · [第 70 条 · 加强工作](条文补录1701.lean#L77) · [第 71 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 72 条 · 权利行使逐份记录核对](条文补录9101.lean#L48) · [第 73 条 · 数量下限](条文补录101.lean#L58) · [第 74 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 75 条 · 并列三项任务](条文补录1101.lean#L182) · [第 76 条 · 并列两项任务](条文补录1101.lean#L195) · [第 77 条 · 并列三项任务](条文补录1101.lean#L208) · [第 78 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 79 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 80 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 81 条 · 办理程度核对](条文补录2501.lean#L65) · [第 82 条 · 义务](行为规范001.lean#L319) · [第 83 条 · 可选行为记录](条文补录9901.lean#L12) · [第 84 条 · 法律法规转致](条文补录1001.lean#L65) · [第 85 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 86 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 87 条 · 何时开始施行](条文补录14201.lean#L42) |
| [无锡市低空经济发展促进条例](原文/无锡市低空经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L326) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 加强工作](条文补录1701.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L330) · [第 9 条 · 义务](行为规范001.lean#L334) · [第 10 条 · 义务](行为规范001.lean#L338) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L342) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 15 条 · 义务](行为规范001.lean#L346) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L350) · [第 18 条 · 义务](行为规范001.lean#L354) · [第 19 条 · 义务](行为规范001.lean#L358) · [20](无锡市低空经济发展促进条例.lean#L11) · [21](无锡市低空经济发展促进条例.lean#L26) · [第 22 条 · 并列两项任务](条文补录1101.lean#L221) · [第 23 条 · 支持事项](条文补录1501.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L362) · [第 25 条 · 义务](行为规范001.lean#L366) · [第 26 条 · 并列三项任务](条文补录1101.lean#L234) · [第 27 条 · 并列两项任务](条文补录1101.lean#L247) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 义务](行为规范001.lean#L370) · [第 31 条 · 并列四项任务](条文补录1101.lean#L260) · [第 32 条 · 并列两项任务](条文补录1101.lean#L273) · [第 33 条 · 并列两项任务](条文补录1101.lean#L286) · [第 34 条 · 支持职责核对](条文补录2801.lean#L65) · [第 35 条 · 层级履行核对](条文补录4701.lean#L103) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 38 条 · 并列四项任务](条文补录1101.lean#L299) · [第 39 条 · 鼓励事项](条文补录1501.lean#L54) · [第 40 条 · 加强工作](条文补录1701.lean#L103) · [第 41 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 42 条 · 鼓励事项](条文补录1501.lean#L68) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 44 条 · 会同办理](条文补录1201.lean#L78) · [第 45 条 · 义务](行为规范001.lean#L374) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 47 条 · 鼓励事项](条文补录1501.lean#L96) · [第 48 条 · 条件许可行为](条文补录901.lean#L103) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 50 条 · 义务](行为规范001.lean#L378) · [第 51 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 52 条 · 立即办理](条文补录1201.lean#L91) · [第 53 条 · 法律法规转致](条文补录1001.lean#L78) · [第 54 条 · 何时开始施行](条文补录001.lean#L297) |
| [无锡市体育经营活动管理条例](原文/无锡市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L147) · [第 3 条 · 职责分工事项](条文补录801.lean#L101) · [第 4 条 · 全部条件](条文补录001.lean#L310) · [第 5 条 · 分项义务](条文补录301.lean#L164) · [第 6 条 · 并列行为核对](条文补录2301.lean#L54) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [8](无锡市体育经营活动管理条例.lean#L11) · [第 9 条 · 规定要求核对](条文补录1401.lean#L65) · [10](无锡市体育经营活动管理条例.lean#L30) · [第 11 条 · 期限余量](数值规则.lean#L65) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 13 条 · 分项义务](条文补录301.lean#L186) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L312) · [第 16 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 17 条 · 职责分工事项](条文补录801.lean#L116) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 20 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 21 条 · 协助职责核对](条文补录2801.lean#L78) · [第 22 条 · 层级履行核对](条文补录4701.lean#L118) · [第 23 条 · 层级履行核对](条文补录4701.lean#L133) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 25 条 · 何时开始施行](条文补录001.lean#L328) |
| [无锡市供水条例](原文/无锡市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 7 条 · 组织开展活动](条文补录1701.lean#L116) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 规划方案核对](条文补录1401.lean#L91) · [第 12 条 · 分句条件义务](条文补录601.lean#L196) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 15 条 · 条件义务](条文补录401.lean#L210) · [16](无锡市供水条例.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L223) · [第 18 条 · 义务](行为规范001.lean#L385) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 20 条 · 并列三项任务](条文补录1101.lean#L325) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L389) · [第 24 条 · 义务](行为规范001.lean#L393) · [第 25 条 · 规定要求核对](条文补录1401.lean#L104) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 27 条 · 对字限定与同案行为核对](条文补录14802.lean#L11) · [第 28 条 · 工作日数余量](条文补录001.lean#L341) · [第 29 条 · 及时办理](条文补录1201.lean#L104) · [第 30 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 32 条 · 条件义务](条文补录401.lean#L236) · [第 33 条 · 义务](行为规范001.lean#L397) · [第 34 条 · 条件义务](条文补录401.lean#L249) · [第 35 条 · 并列公开核对](条文补录2301.lean#L68) · [第 36 条 · 主体许可行为](条文补录901.lean#L116) · [第 37 条 · 条件许可行为](条文补录901.lean#L129) · [第 38 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L401) · [第 40 条 · 条件义务](条文补录401.lean#L262) · [第 41 条 · 提前量](条文补录101.lean#L70) · [第 42 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 45 条 · 条件义务](条文补录401.lean#L275) · [第 46 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 47 条 · 并列行为核对](条文补录2301.lean#L82) · [48](无锡市供水条例.lean#L29) · [第 49 条 · 义务](行为规范001.lean#L405) · [第 50 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 51 条 · 分句条件义务](条文补录601.lean#L222) · [第 52 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 54 条 · 义务](行为规范001.lean#L409) · [第 55 条 · 法律法规转致](条文补录1001.lean#L91) · [第 56 条 · 罚款区间](条文补录001.lean#L355) · [第 57 条 · 罚款区间](数值规则.lean#L79) · [第 58 条 · 罚款区间](条文补录001.lean#L371) · [第 59 条 · 罚款区间](条文补录001.lean#L384) · [第 60 条 · 罚款区间](条文补录001.lean#L397) · [第 61 条 · 罚款区间](条文补录001.lean#L410) · [第 62 条 · 罚款区间](条文补录001.lean#L423) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 64 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 65 条 · 何时开始施行](条文补录14201.lean#L56) |
| [无锡市促进中小企业转型发展条例](原文/无锡市促进中小企业转型发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L221) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 5 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 7 条 · 并列三项任务](条文补录1101.lean#L338) · [第 8 条 · 并列两项任务](条文补录1101.lean#L351) · [第 9 条 · 并列两项任务](条文补录1101.lean#L364) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 11 条 · 明示途径核对](条文补录2701.lean#L90) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 会同办理](条文补录1201.lean#L117) · [第 15 条 · 支持事项](条文补录1501.lean#L124) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 17 条 · 并列三项任务](条文补录1101.lean#L377) · [第 18 条 · 鼓励事项](条文补录1501.lean#L138) · [第 19 条 · 支持事项](条文补录1501.lean#L152) · [20](无锡市促进中小企业转型发展条例.lean#L11) · [第 21 条 · 鼓励事项](条文补录1501.lean#L166) · [第 22 条 · 鼓励事项](条文补录1501.lean#L180) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 25 条 · 支持事项](条文补录1501.lean#L208) · [第 26 条 · 鼓励事项](条文补录1501.lean#L222) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 28 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 29 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 30 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 33 条 · 层级履行核对](条文补录4701.lean#L148) · [第 34 条 · 鼓励事项](条文补录1501.lean#L236) · [第 35 条 · 支持事项](条文补录1501.lean#L250) · [36](无锡市促进中小企业转型发展条例.lean#L39) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 38 条 · 义务](行为规范001.lean#L416) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 41 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 42 条 · 义务](行为规范001.lean#L420) · [第 43 条 · 义务](行为规范001.lean#L424) · [第 44 条 · 义务](行为规范001.lean#L428) · [第 45 条 · 义务](行为规范001.lean#L432) · [第 46 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 47 条 · 并列行为核对](条文补录2301.lean#L96) · [第 48 条 · 期限余量](数值规则.lean#L92) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 50 条 · 何时开始施行](条文补录14201.lean#L70) |
| [无锡市促进行业协会发展条例](原文/无锡市促进行业协会发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 4 条 · 义务](行为规范001.lean#L439) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 义务](行为规范001.lean#L443) · [7](无锡市促进行业协会发展条例.lean#L11) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 主体许可行为](条文补录901.lean#L142) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 13 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L447) · [第 16 条 · 义务](行为规范001.lean#L451) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 18 条 · 义务](行为规范001.lean#L455) · [第 19 条 · 禁止行为](条文补录001.lean#L436) · [20](无锡市促进行业协会发展条例.lean#L30) · [第 21 条 · 条件许可行为](条文补录901.lean#L155) · [第 22 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 24 条 · 何时开始施行](条文补录14201.lean#L84) |
| [无锡市公共交通条例](原文/无锡市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L238) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L103) · [8](无锡市公共交通条例.lean#L11) · [第 9 条 · 并列原则核对](条文补录1401.lean#L130) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 分句条件义务](条文补录601.lean#L235) · [12](无锡市公共交通条例.lean#L36) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 14 条 · 通知告知要求](条文补录2401.lean#L24) · [第 15 条 · 禁止](行为规范001.lean#L462) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 17 条 · 义务](行为规范001.lean#L466) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 19 条 · 分项义务](条文补录301.lean#L255) · [第 20 条 · 规划方案核对](条文补录1401.lean#L143) · [第 21 条 · 分句条件义务](条文补录601.lean#L248) · [第 22 条 · 分句条件义务](条文补录601.lean#L261) · [第 23 条 · 义务](行为规范001.lean#L470) · [第 24 条 · 提前量](条文补录101.lean#L82) · [第 25 条 · 提前量](条文补录101.lean#L95) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 27 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 29 条 · 普遍禁止](条文补录701.lean#L27) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 32 条 · 周期办理](条文补录1201.lean#L143) · [第 33 条 · 禁止行为](条文补录001.lean#L454) · [第 34 条 · 义务](行为规范001.lean#L474) · [第 35 条 · 并列三项任务](条文补录1101.lean#L390) · [第 36 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 38 条 · 立即办理](条文补录1201.lean#L156) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 40 条 · 加强工作](条文补录1701.lean#L142) · [第 41 条 · 鼓励事项](条文补录1501.lean#L264) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 43 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 45 条 · 会同办理](条文补录1201.lean#L169) · [第 46 条 · 义务](行为规范001.lean#L478) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 48 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L482) · [第 50 条 · 并列四项任务](条文补录1101.lean#L403) · [第 51 条 · 推进职责核对](条文补录2801.lean#L117) · [第 52 条 · 义务](行为规范001.lean#L486) · [第 53 条 · 日数余量](条文补录001.lean#L471) · [第 54 条 · 任一情形](条文补录001.lean#L485) · [第 55 条 · 罚款区间](数值规则.lean#L106) · [第 56 条 · 罚款区间](条文补录001.lean#L502) · [第 57 条 · 罚款区间](条文补录001.lean#L515) · [第 58 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L28) · [第 59 条 · 罚款区间](条文补录001.lean#L528) · [第 60 条 · 罚款区间](条文补录001.lean#L541) · [第 61 条 · 任一情形](条文补录001.lean#L554) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 63 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 64 条 · 何时开始施行](条文补录14201.lean#L98) |
| [无锡市公路条例](原文/无锡市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [6](无锡市公路条例.lean#L11) · [第 7 条 · 办理管理主体](条文补录2201.lean#L38) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L493) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 12 条 · 并列两项任务](条文补录1101.lean#L416) · [第 13 条 · 办理管理主体](条文补录2201.lean#L51) · [第 14 条 · 办理程度核对](条文补录2501.lean#L117) · [第 15 条 · 直接负责事项](条文补录801.lean#L146) · [第 16 条 · 数量下限](条文补录101.lean#L107) · [17](无锡市公路条例.lean#L43) · [第 18 条 · 办理程度核对](条文补录2501.lean#L130) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 20 条 · 并列义务](条文补录401.lean#L288) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 并列义务](条文补录401.lean#L301) · [第 24 条 · 组织实施主体](条文补录2201.lean#L64) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 28 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 33 条 · 并列四项任务](条文补录1101.lean#L429) · [第 34 条 · 鼓励事项](条文补录1501.lean#L278) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 36 条 · 数量下限](条文补录101.lean#L121) · [第 37 条 · 数量下限](条文补录101.lean#L135) · [第 38 条 · 前件合读与禁止行为](条文补录15301.lean#L191) · [第 39 条 · 并列三项任务](条文补录1101.lean#L442) · [第 40 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [第 41 条 · 标准规范核对](条文补录1401.lean#L156) · [第 42 条 · 立即办理](条文补录1201.lean#L208) · [第 43 条 · 阶段义务](条文补录501.lean#L67) · [第 44 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 45 条 · 阶段禁止](条文补录501.lean#L80) · [46](无锡市公路条例.lean#L70) · [第 47 条 · 及时办理](条文补录1201.lean#L221) · [第 48 条 · 义务](行为规范001.lean#L497) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 50 条 · 并列三项任务](条文补录1101.lean#L455) · [第 51 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 52 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 53 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 54 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 55 条 · 分句条件义务](条文补录601.lean#L300) · [第 56 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 57 条 · 提前量](条文补录101.lean#L148) · [第 58 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 59 条 · 加强工作](条文补录1701.lean#L168) · [第 60 条 · 义务](行为规范001.lean#L501) · [第 61 条 · 法律法规转致](条文补录1001.lean#L143) · [第 62 条 · 罚款区间](数值规则.lean#L119) · [第 63 条 · 罚款区间](条文补录001.lean#L570) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 66 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 67 条 · 何时开始施行](条文补录14201.lean#L112) |
| [无锡市养犬管理条例](原文/无锡市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 并列两项任务](条文补录1101.lean#L468) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 8 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [9](无锡市养犬管理条例.lean#L11) · [第 10 条 · 全部条件](条文补录001.lean#L584) · [第 11 条 · 全部条件](条文补录001.lean#L600) · [第 12 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L50) · [第 13 条 · 条件义务](条文补录401.lean#L314) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 15 条 · 期限余量](数值规则.lean#L132) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L143) · [18](无锡市养犬管理条例.lean#L39) · [第 19 条 · 单项政策用词核对](条文补录14808.lean#L10) · [第 20 条 · 全部条件](条文补录001.lean#L616) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 22 条 · 明确适用的标准或规范](条文补录25501.lean#L25) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 26 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 28 条 · 日数余量](条文补录001.lean#L632) · [第 29 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 30 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 32 条 · 直接负责事项](条文补录801.lean#L176) · [33](无锡市养犬管理条例.lean#L79) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L508) · [第 37 条 · 罚款区间](条文补录001.lean#L648) · [第 38 条 · 明示不符合或违反情形的依据核验](条文补录31301.lean#L9) · [第 39 条 · 罚款区间](条文补录001.lean#L669) · [第 40 条 · 罚款区间](条文补录001.lean#L686) · [第 41 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 42 条 · 任一情形](条文补录001.lean#L699) · [第 43 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 45 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) |
| [无锡市出租汽车管理条例](原文/无锡市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 4 条 · 机构身份与职责记录](条文补录14805.lean#L10) · [第 5 条 · 并列原则核对](条文补录1401.lean#L169) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 义务](行为规范001.lean#L515) · [第 8 条 · 条件义务](条文补录401.lean#L327) · [第 9 条 · 制定编制主体](条文补录2201.lean#L77) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L33) · [第 11 条 · 全部条件](条文补录001.lean#L714) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 14 条 · 日数余量](条文补录001.lean#L733) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L156) · [16](无锡市出租汽车管理条例.lean#L11) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 18 条 · 分项义务](条文补录301.lean#L293) · [第 19 条 · 分项义务](条文补录301.lean#L314) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 任一情形](条文补录001.lean#L748) · [第 22 条 · 任一情形](条文补录001.lean#L766) · [第 23 条 · 任一情形](条文补录001.lean#L783) · [24](无锡市出租汽车管理条例.lean#L29) · [第 25 条 · 义务](行为规范001.lean#L519) · [第 26 条 · 逐项履行和适用性核对](条文补录7901.lean#L55) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L152) · [第 29 条 · 阶段义务](条文补录501.lean#L93) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 32 条 · 日数余量](条文补录001.lean#L799) · [第 33 条 · 分句条件义务](条文补录601.lean#L339) · [第 34 条 · 立即办理](条文补录1201.lean#L234) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 36 条 · 条件义务](条文补录401.lean#L340) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 38 条 · 罚款区间](条文补录001.lean#L812) · [第 39 条 · 罚款区间](条文补录001.lean#L826) · [第 40 条 · 罚款区间](数值规则.lean#L151) · [第 41 条 · 罚款区间](条文补录001.lean#L839) · [第 42 条 · 罚款区间](条文补录001.lean#L854) · [第 43 条 · 罚款区间](条文补录001.lean#L871) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 46 条 · 何时开始施行](条文补录14201.lean#L126) |
| [无锡市制定地方性法规条例](原文/无锡市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 7 条 · 分句条件义务](条文补录601.lean#L352) · [第 8 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 10 条 · 办理程度核对](条文补录2501.lean#L156) · [第 11 条 · 分句条件义务](条文补录601.lean#L365) · [第 12 条 · 日数余量](条文补录001.lean#L884) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 15 条 · 并列行为核对](条文补录2301.lean#L110) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 17 条 · 条件义务](条文补录401.lean#L353) · [第 18 条 · 数量下限](条文补录101.lean#L160) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 决定审批主体](条文补录2201.lean#L90) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 22 条 · 报告报送要求](条文补录2401.lean#L37) · [第 23 条 · 派员职责核对](条文补录2801.lean#L130) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L180) · [第 25 条 · 过半数](条文补录101.lean#L174) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 29 条 · 制定编制主体](条文补录2201.lean#L103) · [第 30 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 31 条 · 派员职责核对](条文补录2801.lean#L143) · [第 32 条 · 邀请职责核对](条文补录2801.lean#L156) · [第 33 条 · 数量下限](条文补录101.lean#L187) · [第 34 条 · 义务](行为规范001.lean#L526) · [第 35 条 · 报告报送要求](条文补录2401.lean#L50) · [第 36 条 · 可选行为记录](条文补录9901.lean#L31) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 38 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [39](无锡市制定地方性法规条例.lean#L11) · [第 40 条 · 前件和对应事项之事前办理](条文补录19501.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L379) · [第 42 条 · 报告报送要求](条文补录2401.lean#L63) · [第 43 条 · 过半数](条文补录101.lean#L198) · [第 44 条 · 可选决策程序](条文补录3101.lean#L222) · [第 45 条 · 可选决策程序](条文补录3101.lean#L236) · [第 46 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [47](无锡市制定地方性法规条例.lean#L29) · [第 48 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 49 条 · 日数余量](条文补录001.lean#L900) · [第 50 条 · 期限余量](数值规则.lean#L164) · [第 51 条 · 择一事由和适用性核对](条文补录7901.lean#L71) · [第 52 条 · 日数余量](条文补录001.lean#L913) · [第 53 条 · 阶段义务](条文补录501.lean#L106) · [第 54 条 · 数量下限](条文补录101.lean#L211) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 56 条 · 加强工作](条文补录1701.lean#L181) · [第 57 条 · 义务](行为规范001.lean#L530) · [第 58 条 · 条件义务](条文补录401.lean#L392) · [第 59 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 60 条 · 主体许可行为](条文补录901.lean#L168) · [第 61 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 62 条 · 及时办理](条文补录1201.lean#L247) · [第 63 条 · 何时开始施行](条文补录14201.lean#L140) |
| [无锡市发展规划条例](原文/无锡市发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L338) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 并列两项任务](条文补录1101.lean#L481) · [第 8 条 · 单独分句中的选择办理](条文补录16401.lean#L83) · [第 9 条 · 分句条件禁止](条文补录601.lean#L378) · [第 10 条 · 条件义务](条文补录401.lean#L405) · [第 11 条 · 条件义务](条文补录401.lean#L418) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 13 条 · 规定要求核对](条文补录1401.lean#L182) · [第 14 条 · 组织实施主体](条文补录2201.lean#L116) · [第 15 条 · 征求职责核对](条文补录2801.lean#L169) · [第 16 条 · 分句条件义务](条文补录601.lean#L391) · [第 17 条 · 条件禁止](条文补录401.lean#L431) · [第 18 条 · 分句条件义务](条文补录601.lean#L404) · [第 19 条 · 工作日数余量](条文补录001.lean#L929) · [20](无锡市发展规划条例.lean#L11) · [第 21 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 22 条 · 期限余量](数值规则.lean#L178) · [第 23 条 · 阶段义务](条文补录501.lean#L119) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 26 条 · 加强工作](条文补录1701.lean#L194) · [第 27 条 · 组织实施主体](条文补录2201.lean#L129) · [第 28 条 · 加强工作](条文补录1701.lean#L207) · [第 29 条 · 鼓励事项](条文补录1501.lean#L292) · [第 30 条 · 组织实施主体](条文补录2201.lean#L142) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 32 条 · 明确事项核对](条文补录3001.lean#L25) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L182) · [35](无锡市发展规划条例.lean#L37) · [第 36 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 39 条 · 何时开始施行](条文补录001.lean#L942) |
| [无锡市各级人民代表大会常务委员会监督司法工作条例](原文/无锡市各级人民代表大会常务委员会监督司法工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 5 条 · 决定审批主体](条文补录2201.lean#L155) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 7 条 · 并列行为核对](条文补录2301.lean#L124) · [第 8 条 · 条件许可行为](条文补录901.lean#L181) · [第 9 条 · 阶段义务](条文补录501.lean#L132) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L250) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 12 条 · 并列行为核对](条文补录2301.lean#L138) · [第 13 条 · 主体许可行为](条文补录901.lean#L194) · [第 14 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [15](无锡市各级人民代表大会常务委员会监督司法工作条例.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L444) · [第 17 条 · 及时办理](条文补录1201.lean#L260) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 19 条 · 报告报送要求](条文补录2401.lean#L76) · [第 20 条 · 报告报送要求](条文补录2401.lean#L89) · [第 21 条 · 可选决策程序](条文补录3101.lean#L264) · [22](无锡市各级人民代表大会常务委员会监督司法工作条例.lean#L35) · [第 23 条 · 司法机关追究分支](条文补录1001.lean#L195) · [第 24 条 · 何时开始施行](条文补录001.lean#L955) |
| [无锡市和美乡村条例](原文/无锡市和美乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L355) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 层级履行核对](条文补录4701.lean#L163) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L537) · [第 7 条 · 义务](行为规范001.lean#L541) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 10 条 · 期限余量](数值规则.lean#L192) · [第 11 条 · 义务](行为规范001.lean#L545) · [12](无锡市和美乡村条例.lean#L11) · [第 13 条 · 鼓励事项](条文补录1501.lean#L306) · [第 14 条 · 义务](行为规范001.lean#L549) · [第 15 条 · 组织活动](条文补录1701.lean#L220) · [第 16 条 · 义务](行为规范001.lean#L553) · [第 17 条 · 义务](行为规范001.lean#L557) · [第 18 条 · 义务](行为规范001.lean#L561) · [第 19 条 · 义务](行为规范001.lean#L565) · [第 20 条 · 并列两项任务](条文补录1101.lean#L494) · [第 21 条 · 分句条件义务](条文补录601.lean#L417) · [第 22 条 · 义务](行为规范001.lean#L569) · [23](无锡市和美乡村条例.lean#L39) · [第 24 条 · 阶段义务](条文补录501.lean#L145) · [第 25 条 · 加强工作](条文补录1701.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L573) · [第 27 条 · 义务](行为规范001.lean#L577) · [第 28 条 · 义务](行为规范001.lean#L581) · [第 29 条 · 义务](行为规范001.lean#L585) · [第 30 条 · 并列行为核对](条文补录2301.lean#L152) · [第 31 条 · 义务](行为规范001.lean#L589) · [第 32 条 · 层级履行核对](条文补录4701.lean#L178) · [第 33 条 · 并列三项任务](条文补录1101.lean#L507) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 35 条 · 义务](行为规范001.lean#L593) · [第 36 条 · 明示途径核对](条文补录2701.lean#L103) · [第 37 条 · 义务](行为规范001.lean#L597) · [第 38 条 · 义务](行为规范001.lean#L601) · [第 39 条 · 义务](行为规范001.lean#L605) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 41 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 43 条 · 义务](行为规范001.lean#L609) · [第 44 条 · 并列两项任务](条文补录1101.lean#L520) · [第 45 条 · 义务](行为规范001.lean#L613) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 47 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 48 条 · 义务](行为规范001.lean#L617) · [第 49 条 · 义务](行为规范001.lean#L621) · [第 50 条 · 义务](行为规范001.lean#L625) · [第 51 条 · 层级履行核对](条文补录4701.lean#L193) · [第 52 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 53 条 · 义务](行为规范001.lean#L629) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 56 条 · 比例下限](条文补录101.lean#L224) · [第 57 条 · 义务](行为规范001.lean#L633) · [第 58 条 · 并列三项任务](条文补录1101.lean#L533) · [第 59 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 60 条 · 并列两项任务](条文补录1101.lean#L546) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 62 条 · 义务](行为规范001.lean#L637) · [第 63 条 · 周期办理](条文补录1201.lean#L273) · [第 64 条 · 周期办理](条文补录1201.lean#L286) · [第 65 条 · 法律法规转致](条文补录1001.lean#L208) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 67 条 · 何时开始施行](条文补录001.lean#L968) |
| [无锡市地名管理条例](原文/无锡市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L371) · [8](无锡市地名管理条例.lean#L11) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 12 条 · 会同办理事项与权限核对](条文补录9801.lean#L30) · [第 13 条 · 分项义务](条文补录301.lean#L397) · [第 14 条 · 可选行为记录](条文补录9901.lean#L50) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 18 条 · 制定编制主体](条文补录2201.lean#L168) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 21 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 23 条 · 期限余量](数值规则.lean#L207) · [第 24 条 · 日数余量](条文补录001.lean#L981) · [第 25 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [26](无锡市地名管理条例.lean#L30) · [第 27 条 · 任一情形](条文补录001.lean#L994) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L221) · [31](无锡市地名管理条例.lean#L58) · [第 32 条 · 规定要求核对](条文补录1401.lean#L195) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 35 条 · 条件义务](条文补录401.lean#L457) · [第 36 条 · 义务](行为规范001.lean#L644) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 38 条 · 义务](行为规范001.lean#L648) · [第 39 条 · 可选组织及规划](条文补录3101.lean#L292) · [第 40 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 41 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 42 条 · 条件义务](条文补录401.lean#L470) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 44 条 · 标准规范核对](条文补录1401.lean#L208) · [第 45 条 · 任一情形](条文补录001.lean#L1013) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 47 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 48 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 49 条 · 义务](行为规范001.lean#L652) · [第 50 条 · 条件义务](条文补录401.lean#L483) · [第 51 条 · 分句条件义务](条文补录601.lean#L443) · [第 52 条 · 鼓励事项](条文补录1501.lean#L320) · [第 53 条 · 法律法规转致](条文补录1001.lean#L234) · [第 54 条 · 罚款区间](条文补录001.lean#L1032) · [第 55 条 · 限期指令核对](条文补录2601.lean#L26) · [第 56 条 · 罚款区间](条文补录001.lean#L1047) · [第 57 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 58 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 59 条 · 何时开始施行](条文补录14201.lean#L154) |
| [无锡市城市照明条例](原文/无锡市城市照明条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L659) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 13 条 · 分项义务](条文补录301.lean#L416) · [第 14 条 · 依法履行事项核对](条文补录5501.lean#L40) · [15](无锡市城市照明条例.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L496) · [第 17 条 · 义务](行为规范001.lean#L663) · [第 18 条 · 条件义务](条文补录401.lean#L509) · [第 19 条 · 条件禁止](条文补录401.lean#L522) · [第 20 条 · 义务](行为规范001.lean#L667) · [21](无锡市城市照明条例.lean#L34) · [第 22 条 · 制定编制主体](条文补录2201.lean#L181) · [第 23 条 · 义务](行为规范001.lean#L671) · [第 24 条 · 条件义务](条文补录401.lean#L535) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 26 条 · 分句条件义务](条文补录601.lean#L456) · [第 27 条 · 分句条件义务](条文补录601.lean#L469) · [第 28 条 · 禁止行为](条文补录001.lean#L1060) · [第 29 条 · 阶段义务](条文补录501.lean#L158) · [第 30 条 · 及时办理](条文补录1201.lean#L299) · [第 31 条 · 并列两项任务](条文补录1101.lean#L559) · [第 32 条 · 明示途径核对](条文补录2701.lean#L116) · [第 33 条 · 义务](行为规范001.lean#L675) · [第 34 条 · 义务](行为规范001.lean#L679) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 38 条 · 义务](行为规范001.lean#L683) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 40 条 · 义务](行为规范001.lean#L687) · [第 41 条 · 义务](行为规范001.lean#L691) · [第 42 条 · 罚款区间](条文补录001.lean#L1079) · [第 43 条 · 罚款区间](条文补录001.lean#L1092) · [第 44 条 · 罚款区间](条文补录001.lean#L1105) · [第 45 条 · 罚款区间](数值规则.lean#L221) · [第 46 条 · 罚款区间](条文补录001.lean#L1118) · [第 47 条 · 罚款区间](条文补录001.lean#L1131) · [第 48 条 · 罚款区间](条文补录001.lean#L1144) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 50 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 51 条 · 何时开始施行](条文补录001.lean#L1160) |
| [无锡市城市绿化管理条例](原文/无锡市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L266) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 义务](行为规范001.lean#L698) · [第 6 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 8 条 · 组织活动](条文补录1701.lean#L246) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L129) · [10](无锡市城市绿化管理条例.lean#L11) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 12 条 · 条件义务](条文补录401.lean#L548) · [第 13 条 · 数量上限](条文补录101.lean#L239) · [第 14 条 · 阶段义务](条文补录501.lean#L171) · [15](无锡市城市绿化管理条例.lean#L48) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 17 条 · 办理程度核对](条文补录2501.lean#L195) · [第 18 条 · 并列义务](条文补录401.lean#L561) · [第 19 条 · 并列三项任务](条文补录1101.lean#L572) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 21 条 · 条件义务](条文补录401.lean#L574) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 23 条 · 制定编制主体](条文补录2201.lean#L194) · [第 24 条 · 期限余量](数值规则.lean#L234) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L306) · [第 26 条 · 指导职责核对](条文补录2801.lean#L182) · [第 27 条 · 工作日数余量](条文补录001.lean#L1173) · [第 28 条 · 数量下限](条文补录101.lean#L253) · [第 29 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L131) · [第 30 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 31 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 32 条 · 并列义务](条文补录401.lean#L587) · [第 33 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 34 条 · 任一情形](条文补录001.lean#L1188) · [第 35 条 · 倍数罚款](条文补录101.lean#L267) · [第 36 条 · 分句条件义务](条文补录601.lean#L482) · [第 37 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 41 条 · 何时开始施行](条文补录14201.lean#L168) |
| [无锡市城市道路管理条例](原文/无锡市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 地域和事项](条文补录301.lean#L435) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 8 条 · 并列行为核对](条文补录2301.lean#L166) · [第 9 条 · 并列行为核对](条文补录2301.lean#L180) · [第 10 条 · 协调关系核对](条文补录2701.lean#L155) · [第 11 条 · 征求职责核对](条文补录2801.lean#L195) · [第 12 条 · 条件禁止](条文补录401.lean#L600) · [第 13 条 · 义务](行为规范001.lean#L705) · [14](无锡市城市道路管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L709) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 18 条 · 条件义务](条文补录401.lean#L613) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 20 条 · 并列义务](条文补录401.lean#L626) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 22 条 · 禁止行为](条文补录001.lean#L1206) · [第 23 条 · 期限余量](数值规则.lean#L247) · [第 24 条 · 条件义务](条文补录401.lean#L639) · [第 25 条 · 分句条件义务](条文补录601.lean#L495) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 28 条 · 条件下的两项禁止](条文补录601.lean#L508) · [第 29 条 · 数量上限](条文补录101.lean#L285) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 31 条 · 列举情形之一](条文补录301.lean#L451) · [第 32 条 · 条件义务](条文补录401.lean#L652) · [33](无锡市城市道路管理条例.lean#L29) · [第 34 条 · 分项义务](条文补录301.lean#L471) · [第 35 条 · 义务](行为规范001.lean#L713) · [第 36 条 · 前件合读与禁止行为](条文补录15301.lean#L317) · [第 37 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 38 条 · 分句条件义务](条文补录601.lean#L521) · [第 39 条 · 罚款区间](条文补录001.lean#L1224) · [第 40 条 · 罚款区间](条文补录001.lean#L1237) · [第 41 条 · 任一情形](条文补录001.lean#L1253) · [第 42 条 · 法律法规转致](条文补录1001.lean#L286) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 44 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 45 条 · 何时开始施行](条文补录14201.lean#L182) |
| [无锡市外送快餐卫生管理规定](原文/无锡市外送快餐卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 条件义务](条文补录401.lean#L665) · [5](无锡市外送快餐卫生管理规定.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 7 条 · 义务](行为规范001.lean#L720) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 9 条 · 分项义务](条文补录301.lean#L491) · [10](无锡市外送快餐卫生管理规定.lean#L56) · [第 11 条 · 分项义务](条文补录301.lean#L510) · [第 12 条 · 分项义务](条文补录301.lean#L528) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L260) · [15](无锡市外送快餐卫生管理规定.lean#L27) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 18 条 · 义务](行为规范001.lean#L724) · [第 19 条 · 义务](行为规范001.lean#L728) · [第 20 条 · 分项义务](条文补录301.lean#L547) · [第 21 条 · 条件权利行使](条文补录901.lean#L207) · [第 22 条 · 义务](行为规范001.lean#L732) · [第 23 条 · 罚款区间](数值规则.lean#L262) · [第 24 条 · 罚款区间](条文补录001.lean#L1268) · [第 25 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 26 条 · 何时开始施行](条文补录14201.lean#L196) |
| [无锡市大运河梁溪河滨水公共空间条例](原文/无锡市大运河梁溪河滨水公共空间条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L739) · [第 5 条 · 分项义务](条文补录301.lean#L571) · [第 6 条 · 义务](行为规范001.lean#L743) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L298) · [8](无锡市大运河梁溪河滨水公共空间条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L747) · [第 10 条 · 义务](行为规范001.lean#L751) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 12 条 · 阶段义务](条文补录501.lean#L184) · [第 13 条 · 义务](行为规范001.lean#L755) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 20 条 · 并列两项任务](条文补录1101.lean#L585) · [第 21 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 26 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 27 条 · 条件义务](条文补录401.lean#L678) · [第 28 条 · 鼓励事项](条文补录1501.lean#L334) · [29](无锡市大运河梁溪河滨水公共空间条例.lean#L53) · [第 30 条 · 条件义务](条文补录401.lean#L691) · [第 31 条 · 分句条件义务](条文补录601.lean#L534) · [第 32 条 · 禁止行为](条文补录001.lean#L1281) · [第 33 条 · 组织开展职责核对](条文补录2801.lean#L234) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 并列义务](条文补录401.lean#L704) · [36](无锡市大运河梁溪河滨水公共空间条例.lean#L26) · [第 37 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 39 条 · 义务](行为规范001.lean#L759) · [第 40 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 42 条 · 协调关系核对](条文补录2701.lean#L181) · [第 43 条 · 法律法规转致](条文补录1001.lean#L312) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 46 条 · 罚款区间](数值规则.lean#L281) · [第 47 条 · 责令事项核对](条文补录2601.lean#L40) · [第 48 条 · 责令事项核对](条文补录2601.lean#L54) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 50 条 · 何时开始施行](条文补录14201.lean#L210) |
| [无锡市奖励和保护见义勇为人员条例](原文/无锡市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L148) · [第 6 条 · 职责分工事项](条文补录801.lean#L311) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 9 条 · 鼓励事项](条文补录1501.lean#L348) · [第 10 条 · 免费办理](条文补录1201.lean#L338) · [第 11 条 · 义务限定核对·所涉对象](条文补录10001.lean#L33) · [第 12 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 13 条 · 任一情形](条文补录001.lean#L1306) · [第 14 条 · 条件义务](条文补录401.lean#L717) · [第 15 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 17 条 · 分句条件义务](条文补录601.lean#L547) · [第 18 条 · 期限余量](数值规则.lean#L294) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L335) · [第 20 条 · 条件许可行为](条文补录901.lean#L220) · [第 21 条 · 周期办理](条文补录1201.lean#L351) · [22](无锡市奖励和保护见义勇为人员条例.lean#L11) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 25 条 · 可选会同行为记录](条文补录9901.lean#L69) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [27](无锡市奖励和保护见义勇为人员条例.lean#L45) · [第 28 条 · 条件义务](条文补录401.lean#L730) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 30 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 32 条 · 分句条件义务](条文补录601.lean#L560) · [第 33 条 · 转引依据与办理记录](条文补录14804.lean#L10) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 35 条 · 逐年办理](条文补录1201.lean#L364) · [第 36 条 · 行动优先性核对](条文补录2501.lean#L208) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L221) · [第 39 条 · 条件义务](条文补录401.lean#L743) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 41 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 44 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 46 条 · 及时办理](条文补录1201.lean#L377) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 48 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 49 条 · 鼓励事项](条文补录1501.lean#L362) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 53 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L83) · [第 54 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L101) · [第 55 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 59 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 60 条 · 何时开始施行](条文补录14201.lean#L224) |
| [无锡市安全生产条例](原文/无锡市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L96) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 7 条 · 明确事项核对](条文补录3001.lean#L38) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 10 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 11 条 · 义务](行为规范001.lean#L766) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 13 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 14 条 · 分项义务](条文补录301.lean#L608) · [第 15 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 17 条 · 分项义务](条文补录301.lean#L631) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 19 条 · 义务](行为规范001.lean#L770) · [第 20 条 · 义务](行为规范001.lean#L774) · [第 21 条 · 分项义务](条文补录301.lean#L649) · [第 22 条 · 数量下限](条文补录101.lean#L298) · [第 23 条 · 义务](行为规范001.lean#L778) · [24](无锡市安全生产条例.lean#L68) · [25](无锡市安全生产条例.lean#L84) · [第 26 条 · 分句条件义务](条文补录601.lean#L586) · [第 27 条 · 分项义务](条文补录301.lean#L671) · [第 28 条 · 义务与禁止](条文补录601.lean#L599) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 31 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 32 条 · 禁止行为](条文补录001.lean#L1324) · [第 33 条 · 义务](行为规范001.lean#L782) · [第 34 条 · 数量下限](条文补录101.lean#L311) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 36 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 37 条 · 清单义务适用](条文补录2001.lean#L27) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 39 条 · 分项义务](条文补录301.lean#L692) · [第 40 条 · 义务](行为规范001.lean#L786) · [第 41 条 · 并列公开核对](条文补录2301.lean#L194) · [第 42 条 · 义务](行为规范001.lean#L790) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 45 条 · 统筹职责核对](条文补录2801.lean#L260) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 47 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 48 条 · 义务](行为规范001.lean#L794) · [第 49 条 · 义务](行为规范001.lean#L798) · [第 50 条 · 普遍禁止](条文补录701.lean#L40) · [51](无锡市安全生产条例.lean#L11) · [第 52 条 · 义务](行为规范001.lean#L802) · [53](无锡市安全生产条例.lean#L38) · [第 54 条 · 义务](行为规范001.lean#L806) · [第 55 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 56 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 57 条 · 村居委员会职责](条文补录701.lean#L53) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 59 条 · 义务](行为规范001.lean#L810) · [第 60 条 · 义务](行为规范001.lean#L814) · [第 61 条 · 鼓励事项](条文补录1501.lean#L376) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 63 条 · 鼓励事项](条文补录1501.lean#L390) · [第 64 条 · 条件许可行为](条文补录901.lean#L233) · [第 65 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 66 条 · 层级履行核对](条文补录4701.lean#L208) · [第 67 条 · 数量下限](条文补录101.lean#L327) · [第 68 条 · 义务](行为规范001.lean#L818) · [第 69 条 · 阶段义务](条文补录501.lean#L197) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 71 条 · 立即办理](条文补录1201.lean#L403) · [第 72 条 · 可选委托、授权及邀请](条文补录3101.lean#L320) · [第 73 条 · 并列公开核对](条文补录2301.lean#L208) · [第 74 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 75 条 · 普遍禁止](条文补录701.lean#L66) · [第 76 条 · 义务](行为规范001.lean#L822) · [第 77 条 · 法律法规转致](条文补录1001.lean#L377) · [第 78 条 · 罚款区间](数值规则.lean#L307) · [第 79 条 · 罚款区间](条文补录001.lean#L1345) · [第 80 条 · 罚款区间](条文补录001.lean#L1358) · [第 81 条 · 罚款区间](条文补录001.lean#L1371) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 83 条 · 法律法规转致](条文补录1001.lean#L403) · [第 84 条 · 何时开始施行](条文补录001.lean#L1384) |
| [无锡市宜兴紫砂保护条例](原文/无锡市宜兴紫砂保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 完整前件与应办分支](条文补录13201.lean#L79) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 加强工作](条文补录1701.lean#L259) · [第 5 条 · 并列两项任务](条文补录1101.lean#L598) · [第 6 条 · 并列两项任务](条文补录1101.lean#L611) · [第 7 条 · 义务](行为规范001.lean#L829) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L299) · [9](无锡市宜兴紫砂保护条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L756) · [第 11 条 · 义务](行为规范001.lean#L833) · [第 12 条 · 并列两项任务](条文补录1101.lean#L624) · [第 13 条 · 可选办理依据核对](条文补录6301.lean#L42) · [第 14 条 · 鼓励事项](条文补录1501.lean#L404) · [第 15 条 · 支持事项](条文补录1501.lean#L418) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 19 条 · 并列两项任务](条文补录1101.lean#L637) · [第 20 条 · 并列两项任务](条文补录1101.lean#L650) · [第 21 条 · 并列三项任务](条文补录1101.lean#L663) · [第 22 条 · 并列三项任务](条文补录1101.lean#L676) · [第 23 条 · 义务](行为规范001.lean#L837) · [第 24 条 · 禁止行为](条文补录001.lean#L1397) · [25](无锡市宜兴紫砂保护条例.lean#L27) · [第 26 条 · 并列三项任务](条文补录1101.lean#L689) · [第 27 条 · 法律法规转致](条文补录1001.lean#L416) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 29 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [第 30 条 · 何时开始施行](条文补录001.lean#L1416) |
| [无锡市实施《中华人民共和国集会游行示威法》办法](原文/无锡市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502) | 25 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 义务](行为规范001.lean#L844) · [4](无锡市实施《中华人民共和国集会游行示威法》办法.lean#L11) · [5](无锡市实施《中华人民共和国集会游行示威法》办法.lean#L35) · [第 6 条 · 分项义务](条文补录301.lean#L714) · [第 7 条 · 分句条件义务](条文补录601.lean#L638) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 9 条 · 列举情形之一](条文补录301.lean#L738) · [第 10 条 · 任一情形](条文补录001.lean#L1429) · [第 11 条 · 条件许可行为](条文补录901.lean#L246) · [第 12 条 · 及时办理](条文补录1201.lean#L416) · [第 13 条 · 禁止](行为规范001.lean#L848) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 15 条 · 登记备案要求](条文补录2401.lean#L102) · [第 16 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 18 条 · 任一情形](条文补录001.lean#L1446) · [第 19 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 20 条 · 任一情形](条文补录001.lean#L1463) · [第 21 条 · 前件合读与禁止行为](条文补录15301.lean#L443) · [第 22 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 23 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 24 条 · 办理管理主体](条文补录2201.lean#L207) · [第 25 条 · 何时开始施行](条文补录14201.lean#L238) |
| [无锡市居家养老服务条例](原文/无锡市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L759) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 5 条 · 支持事项](条文补录1501.lean#L446) · [第 6 条 · 村居委员会职责](条文补录701.lean#L79) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 8 条 · 层级履行核对](条文补录4701.lean#L223) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 10 条 · 分句条件义务](条文补录601.lean#L664) · [第 11 条 · 分句条件义务](条文补录601.lean#L677) · [12](无锡市居家养老服务条例.lean#L11) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [14](无锡市居家养老服务条例.lean#L30) · [第 15 条 · 阶段义务](条文补录501.lean#L210) · [第 16 条 · 禁止](行为规范001.lean#L855) · [第 17 条 · 义务](行为规范001.lean#L859) · [第 18 条 · 支持事项](条文补录1501.lean#L460) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 20 条 · 公示公开要求](条文补录2401.lean#L115) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 22 条 · 并列三项任务](条文补录1101.lean#L702) · [第 23 条 · 鼓励事项](条文补录1501.lean#L474) · [第 24 条 · 村居委员会职责](条文补录701.lean#L92) · [第 25 条 · 鼓励支持职责核对](条文补录2801.lean#L273) · [第 26 条 · 并列四项任务](条文补录1101.lean#L715) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 28 条 · 义务](行为规范001.lean#L863) · [第 29 条 · 支持职责核对](条文补录2801.lean#L286) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 35 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 36 条 · 并列两项任务](条文补录1101.lean#L728) · [第 37 条 · 组织开展活动](条文补录1701.lean#L272) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 41 条 · 标准规范核对](条文补录1401.lean#L234) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L488) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 44 条 · 义务](行为规范001.lean#L867) · [第 45 条 · 加强工作](条文补录1701.lean#L285) · [第 46 条 · 并列三项任务](条文补录1101.lean#L741) · [第 47 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 48 条 · 并列两项任务](条文补录1101.lean#L754) · [第 49 条 · 并列两项任务](条文补录1101.lean#L767) · [第 50 条 · 并列两项任务](条文补录1101.lean#L780) · [第 51 条 · 义务](行为规范001.lean#L871) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 53 条 · 法律法规转致](条文补录1001.lean#L442) · [第 54 条 · 罚款区间](条文补录001.lean#L1480) · [第 55 条 · 罚款区间](数值规则.lean#L320) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 58 条 · 何时开始施行](条文补录001.lean#L1494) |
| [无锡市工会劳动法律监督条例](原文/无锡市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L776) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 8 条 · 分项义务](条文补录301.lean#L792) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 10 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 12 条 · 参加职责核对](条文补录2801.lean#L299) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 14 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [15](无锡市工会劳动法律监督条例.lean#L11) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 17 条 · 及时办理](条文补录1201.lean#L429) · [第 18 条 · 两项禁止](条文补录601.lean#L690) · [第 19 条 · 数量下限](条文补录101.lean#L339) · [第 20 条 · 义务](行为规范001.lean#L878) · [第 21 条 · 条件许可行为](条文补录901.lean#L259) · [第 22 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [23](无锡市工会劳动法律监督条例.lean#L26) · [第 24 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L30) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 27 条 · 何时开始施行](条文补录001.lean#L1507) |
| [无锡市市容和环境卫生管理条例](原文/无锡市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 公告发布主体](条文补录2201.lean#L220) · [3](无锡市市容和环境卫生管理条例.lean#L62) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 普遍义务](条文补录701.lean#L105) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 11 条 · 分句条件义务](条文补录601.lean#L703) · [12](无锡市市容和环境卫生管理条例.lean#L11) · [第 13 条 · 规定要求核对](条文补录1401.lean#L247) · [第 14 条 · 两项禁止](条文补录601.lean#L716) · [第 15 条 · 规定要求核对](条文补录1401.lean#L260) · [16](无锡市市容和环境卫生管理条例.lean#L35) · [第 17 条 · 义务](行为规范001.lean#L885) · [第 18 条 · 禁止](行为规范001.lean#L889) · [第 19 条 · 义务](行为规范001.lean#L893) · [第 20 条 · 义务](行为规范001.lean#L897) · [第 21 条 · 鼓励事项](条文补录1501.lean#L502) · [第 22 条 · 义务](行为规范001.lean#L901) · [第 23 条 · 义务](行为规范001.lean#L905) · [第 24 条 · 规划方案核对](条文补录1401.lean#L273) · [第 25 条 · 条件义务](条文补录401.lean#L769) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 29 条 · 义务](行为规范001.lean#L909) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 31 条 · 免费办理](条文补录1201.lean#L442) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 34 条 · 明示途径核对](条文补录2701.lean#L220) · [第 35 条 · 义务](行为规范001.lean#L913) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 37 条 · 禁止行为](条文补录001.lean#L1520) · [第 38 条 · 并列行为核对](条文补录2301.lean#L222) · [第 39 条 · 加强工作](条文补录1701.lean#L298) · [第 40 条 · 义务](行为规范001.lean#L917) · [第 41 条 · 义务](行为规范001.lean#L921) · [第 42 条 · 义务](行为规范001.lean#L925) · [第 43 条 · 义务](行为规范001.lean#L929) · [第 44 条 · 条件许可行为](条文补录901.lean#L272) · [第 45 条 · 加强工作](条文补录1701.lean#L311) · [第 46 条 · 义务](行为规范001.lean#L933) · [第 47 条 · 法律法规转致](条文补录1001.lean#L468) · [第 48 条 · 罚款区间](条文补录001.lean#L1538) · [第 49 条 · 罚款区间](条文补录001.lean#L1552) · [第 50 条 · 罚款区间](条文补录001.lean#L1565) · [第 51 条 · 罚款区间](数值规则.lean#L334) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 53 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 54 条 · 何时开始施行](条文补录14201.lean#L255) |
| [无锡市建筑垃圾管理条例](原文/无锡市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L811) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 并列四项任务](条文补录1101.lean#L793) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 并列行为核对](条文补录2301.lean#L236) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 8 条 · 分句条件义务](条文补录601.lean#L729) · [第 9 条 · 阶段义务](条文补录501.lean#L223) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 11 条 · 规定要求核对](条文补录1401.lean#L286) · [12](无锡市建筑垃圾管理条例.lean#L11) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 14 条 · 义务](行为规范001.lean#L940) · [第 15 条 · 义务](行为规范001.lean#L944) · [16](无锡市建筑垃圾管理条例.lean#L31) · [第 17 条 · 条件义务](条文补录401.lean#L782) · [第 18 条 · 条件义务](条文补录401.lean#L795) · [第 19 条 · 义务](行为规范001.lean#L948) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L455) · [第 21 条 · 阶段义务](条文补录501.lean#L236) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 23 条 · 分项义务](条文补录301.lean#L827) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 25 条 · 条件义务](条文补录401.lean#L808) · [第 26 条 · 及时办理](条文补录1201.lean#L468) · [第 27 条 · 数量上限](条文补录101.lean#L353) · [第 28 条 · 分项义务](条文补录301.lean#L846) · [第 29 条 · 标准规范核对](条文补录1401.lean#L299) · [第 30 条 · 提前量](条文补录101.lean#L377) · [第 31 条 · 并列行为核对](条文补录2301.lean#L250) · [第 32 条 · 鼓励事项](条文补录1501.lean#L530) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 34 条 · 义务](行为规范001.lean#L952) · [第 35 条 · 加强工作](条文补录1701.lean#L324) · [第 36 条 · 义务](行为规范001.lean#L956) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 38 条 · 分句条件义务](条文补录601.lean#L742) · [第 39 条 · 法律法规转致](条文补录1001.lean#L494) · [第 40 条 · 罚款区间](数值规则.lean#L347) · [第 41 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 42 条 · 何时开始施行](条文补录14201.lean#L269) |
| [无锡市建设工程安全生产管理条例](原文/无锡市建设工程安全生产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 并列四项任务](条文补录1101.lean#L806) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [7](无锡市建设工程安全生产管理条例.lean#L11) · [第 8 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 10 条 · 义务](行为规范001.lean#L963) · [第 11 条 · 条件义务](条文补录401.lean#L821) · [12](无锡市建设工程安全生产管理条例.lean#L35) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L967) · [第 15 条 · 义务](行为规范001.lean#L971) · [第 16 条 · 义务](行为规范001.lean#L975) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 19 条 · 阶段义务](条文补录501.lean#L249) · [第 20 条 · 并列行为核对](条文补录2301.lean#L264) · [第 21 条 · 并列分句核对义务与禁止](条文补录16501.lean#L30) · [第 22 条 · 义务](行为规范001.lean#L979) · [第 23 条 · 并列三项任务](条文补录1101.lean#L819) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 25 条 · 义务](行为规范001.lean#L983) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 28 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 29 条 · 义务](行为规范001.lean#L987) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L991) · [第 32 条 · 提前量](条文补录101.lean#L389) · [第 33 条 · 义务](行为规范001.lean#L995) · [第 34 条 · 义务](行为规范001.lean#L999) · [第 35 条 · 义务](行为规范001.lean#L1003) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 37 条 · 阶段义务](条文补录501.lean#L262) · [第 38 条 · 义务](行为规范001.lean#L1007) · [第 39 条 · 完整引文语境下的行使权利](条文补录17801.lean#L83) · [第 40 条 · 义务](行为规范001.lean#L1011) · [第 41 条 · 义务](行为规范001.lean#L1015) · [第 42 条 · 并列两项任务](条文补录1101.lean#L832) · [第 43 条 · 义务](行为规范001.lean#L1019) · [第 44 条 · 义务](行为规范001.lean#L1023) · [第 45 条 · 并列义务](条文补录401.lean#L834) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 48 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 49 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 50 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 51 条 · 罚款区间](条文补录001.lean#L1579) · [第 52 条 · 罚款区间](数值规则.lean#L361) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 54 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 55 条 · 何时开始施行](条文补录14201.lean#L283) |
| [无锡市建设工程质量管理条例](原文/无锡市建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 3 条 · 加强工作](条文补录1701.lean#L337) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 主体许可行为](条文补录901.lean#L285) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 10 条 · 义务](行为规范001.lean#L1030) · [第 11 条 · 鼓励事项](条文补录1501.lean#L544) · [第 12 条 · 义务](行为规范001.lean#L1034) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 15 条 · 条件义务](条文补录401.lean#L847) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 17 条 · 并列义务](条文补录401.lean#L860) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [19](无锡市建设工程质量管理条例.lean#L11) · [第 20 条 · 并列行为核对](条文补录2301.lean#L278) · [第 21 条 · 并列行为核对](条文补录2301.lean#L292) · [第 22 条 · 签署事项核对](条文补录3001.lean#L51) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 24 条 · 并列行为核对](条文补录2301.lean#L306) · [第 25 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 26 条 · 义务](行为规范001.lean#L1038) · [第 27 条 · 义务](行为规范001.lean#L1042) · [第 28 条 · 条件义务](条文补录401.lean#L873) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 31 条 · 条件禁止](条文补录401.lean#L886) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 33 条 · 分句条件禁止](条文补录601.lean#L781) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 35 条 · 并列行为核对](条文补录2301.lean#L320) · [第 36 条 · 分句条件义务](条文补录601.lean#L794) · [37](无锡市建设工程质量管理条例.lean#L27) · [第 38 条 · 清单义务适用](条文补录2001.lean#L41) · [第 39 条 · 义务](行为规范001.lean#L1046) · [第 40 条 · 条件许可行为](条文补录901.lean#L298) · [第 41 条 · 分句条件义务](条文补录601.lean#L807) · [第 42 条 · 阶段义务](条文补录501.lean#L275) · [第 43 条 · 阶段义务](条文补录501.lean#L288) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 46 条 · 阶段义务](条文补录501.lean#L301) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 49 条 · 阶段义务](条文补录501.lean#L314) · [第 50 条 · 义务](行为规范001.lean#L1050) · [第 51 条 · 组织活动](条文补录1701.lean#L350) · [第 52 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 53 条 · 义务](行为规范001.lean#L1054) · [第 54 条 · 义务](行为规范001.lean#L1058) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 56 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 57 条 · 清单许可适用](条文补录2001.lean#L55) · [第 58 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 59 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L28) · [第 60 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 61 条 · 义务](行为规范001.lean#L1062) · [第 62 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 63 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 64 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 65 条 · 法律法规转致](条文补录1001.lean#L520) · [第 66 条 · 罚款区间](数值规则.lean#L374) · [第 67 条 · 罚款区间](条文补录001.lean#L1594) · [第 68 条 · 任一情形](条文补录001.lean#L1607) · [第 69 条 · 任一情形](条文补录001.lean#L1623) · [第 70 条 · 任一情形](条文补录001.lean#L1638) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 72 条 · 排除适用与事项核对](条文补录8501.lean#L67) · [第 73 条 · 何时开始施行](条文补录14201.lean#L297) |
| [无锡市开发区人大工作条例](原文/无锡市开发区人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 5 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 8 条 · 阶段义务](条文补录501.lean#L327) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 10 条 · 加强工作](条文补录1701.lean#L363) · [11](无锡市开发区人大工作条例.lean#L11) · [第 12 条 · 加强工作](条文补录1701.lean#L376) · [第 13 条 · 并列三项任务](条文补录1101.lean#L845) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 15 条 · 加强工作](条文补录1701.lean#L389) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 17 条 · 邀请职责核对](条文补录2801.lean#L312) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 19 条 · 逐年办理](条文补录1201.lean#L494) · [第 20 条 · 推动职责核对](条文补录2801.lean#L325) · [第 21 条 · 加强工作](条文补录1701.lean#L402) · [第 22 条 · 并列五项任务](条文补录1101.lean#L858) · [23](无锡市开发区人大工作条例.lean#L28) · [第 24 条 · 何时开始施行](条文补录001.lean#L1653) |
| [无锡市房屋安全管理条例](原文/无锡市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 加强工作](条文补录1701.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范001.lean#L1069) · [第 7 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [8](无锡市房屋安全管理条例.lean#L56) · [第 9 条 · 义务与禁止](条文补录601.lean#L820) · [第 10 条 · 条件义务](条文补录401.lean#L899) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 12 条 · 分句条件义务](条文补录601.lean#L833) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [14](无锡市房屋安全管理条例.lean#L11) · [第 15 条 · 禁止行为](条文补录001.lean#L1666) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L364) · [第 17 条 · 阶段义务](条文补录501.lean#L340) · [第 18 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 19 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L130) · [20](无锡市房屋安全管理条例.lean#L28) · [第 21 条 · 加强工作](条文补录1701.lean#L428) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 24 条 · 日数余量](条文补录001.lean#L1682) · [第 25 条 · 义务](行为规范001.lean#L1073) · [第 26 条 · 期限余量](数值规则.lean#L387) · [第 27 条 · 及时办理](条文补录1201.lean#L507) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L846) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 31 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 33 条 · 条件许可行为](条文补录901.lean#L311) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 35 条 · 并列三项任务](条文补录1101.lean#L871) · [第 36 条 · 鼓励事项](条文补录1501.lean#L558) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 39 条 · 义务](行为规范001.lean#L1077) · [第 40 条 · 分句条件义务](条文补录601.lean#L859) · [第 41 条 · 义务](行为规范001.lean#L1081) · [第 42 条 · 义务](行为规范001.lean#L1085) · [第 43 条 · 法律法规转致](条文补录1001.lean#L546) · [第 44 条 · 罚款区间](条文补录001.lean#L1696) · [第 45 条 · 罚款区间](条文补录001.lean#L1709) · [第 46 条 · 罚款区间](条文补录001.lean#L1722) · [第 47 条 · 罚款区间](条文补录001.lean#L1735) · [第 48 条 · 罚款区间](条文补录001.lean#L1748) · [第 49 条 · 罚款区间](条文补录001.lean#L1761) · [第 50 条 · 罚款区间](条文补录001.lean#L1774) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 53 条 · 何时开始施行](条文补录14201.lean#L311) |
| [无锡市排水管理条例](原文/无锡市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 适用范围的明文例外](条文补录11501.lean#L30) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 职责分工事项](条文补录801.lean#L401) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 6 条 · 义务](行为规范001.lean#L1092) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 义务](行为规范001.lean#L1096) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 12 条 · 加强工作](条文补录1701.lean#L441) · [第 13 条 · 分句条件义务](条文补录601.lean#L872) · [第 14 条 · 期限余量](数值规则.lean#L401) · [第 15 条 · 义务](行为规范001.lean#L1100) · [第 16 条 · 条件义务](条文补录401.lean#L912) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 19 条 · 条件义务](条文补录401.lean#L925) · [第 20 条 · 直接负责事项](条文补录801.lean#L416) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L520) · [22](无锡市排水管理条例.lean#L11) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 分句条件义务](条文补录601.lean#L885) · [25](无锡市排水管理条例.lean#L38) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 27 条 · 可选申请及提议](条文补录3101.lean#L334) · [第 28 条 · 条件义务](条文补录401.lean#L938) · [第 29 条 · 义务](行为规范001.lean#L1104) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 31 条 · 义务](行为规范001.lean#L1108) · [第 32 条 · 分项义务](条文补录301.lean#L866) · [第 33 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 34 条 · 阶段义务](条文补录501.lean#L353) · [第 35 条 · 立即办理](条文补录1201.lean#L533) · [第 36 条 · 条件义务](条文补录401.lean#L951) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L898) · [第 38 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 39 条 · 义务](行为规范001.lean#L1112) · [第 40 条 · 提前量](条文补录101.lean#L402) · [第 41 条 · 阶段义务](条文补录501.lean#L366) · [第 42 条 · 并列三项任务](条文补录1101.lean#L884) · [第 43 条 · 周期办理](条文补录1201.lean#L546) · [第 44 条 · 法律法规转致](条文补录1001.lean#L572) · [第 45 条 · 责令事项核对](条文补录2601.lean#L68) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 47 条 · 何时开始施行](条文补录14201.lean#L325) |
| [无锡市教育督导条例](原文/无锡市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L889) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 4 条 · 加强工作](条文补录1701.lean#L454) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 9 条 · 义务](行为规范001.lean#L1119) · [第 10 条 · 可选行为记录](条文补录9901.lean#L88) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 14 条 · 义务](行为规范001.lean#L1123) · [第 15 条 · 逐项职权核对](条文补录4301.lean#L76) · [第 16 条 · 条件义务](条文补录401.lean#L964) · [17](无锡市教育督导条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L1127) · [第 19 条 · 期限余量](数值规则.lean#L415) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 21 条 · 义务](行为规范001.lean#L1131) · [第 22 条 · 义务](行为规范001.lean#L1135) · [23](无锡市教育督导条例.lean#L41) · [第 24 条 · 层级履行核对](条文补录4701.lean#L238) · [第 25 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 26 条 · 义务](行为规范001.lean#L1139) · [第 27 条 · 分句条件义务](条文补录601.lean#L911) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 30 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 31 条 · 何时开始施行](条文补录001.lean#L1787) |
| [无锡市数字化转型促进条例](原文/无锡市数字化转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L1146) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 7 条 · 支持事项](条文补录1501.lean#L586) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 9 条 · 并列两项任务](条文补录1101.lean#L897) · [第 10 条 · 并列三项任务](条文补录1101.lean#L910) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 12 条 · 并列三项任务](条文补录1101.lean#L923) · [第 13 条 · 加强工作](条文补录1701.lean#L467) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 15 条 · 推进职责核对](条文补录2801.lean#L338) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 17 条 · 会同办理](条文补录1201.lean#L559) · [第 18 条 · 推进职责核对](条文补录2801.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L977) · [第 20 条 · 促进职责核对](条文补录2801.lean#L364) · [第 21 条 · 推动职责核对](条文补录2801.lean#L377) · [第 22 条 · 支持职责核对](条文补录2801.lean#L390) · [第 23 条 · 明示途径核对](条文补录2701.lean#L259) · [第 24 条 · 明示途径核对](条文补录2701.lean#L272) · [25](无锡市数字化转型促进条例.lean#L11) · [第 26 条 · 并列四项任务](条文补录1101.lean#L936) · [第 27 条 · 推动职责核对](条文补录2801.lean#L403) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 29 条 · 并列三项任务](条文补录1101.lean#L949) · [第 30 条 · 义务](行为规范001.lean#L1150) · [第 31 条 · 义务](行为规范001.lean#L1154) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 33 条 · 推动职责核对](条文补录2801.lean#L416) · [第 34 条 · 并列五项任务](条文补录1101.lean#L962) · [第 35 条 · 义务](行为规范001.lean#L1158) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 37 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 38 条 · 推动职责核对](条文补录2801.lean#L429) · [第 39 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 40 条 · 统筹职责核对](条文补录2801.lean#L442) · [第 41 条 · 并列两项任务](条文补录1101.lean#L975) · [第 42 条 · 义务](行为规范001.lean#L1162) · [第 43 条 · 会同办理](条文补录1201.lean#L572) · [第 44 条 · 制定文件](条文补录1601.lean#L506) · [第 45 条 · 并列两项任务](条文补录1101.lean#L988) · [第 46 条 · 并列四项任务](条文补录1101.lean#L1001) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 48 条 · 并列三项任务](条文补录1101.lean#L1027) · [第 49 条 · 并列四项任务](条文补录1101.lean#L1040) · [第 50 条 · 并列三项任务](条文补录1101.lean#L1053) · [51](无锡市数字化转型促进条例.lean#L29) · [第 52 条 · 周期办理](条文补录1201.lean#L585) · [第 53 条 · 法律法规转致](条文补录1001.lean#L598) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 55 条 · 何时开始施行](条文补录001.lean#L1800) |
| [无锡市数据条例](原文/无锡市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L906) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 办理程度核对](条文补录2501.lean#L234) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 9 条 · 并列五项任务](条文补录1101.lean#L1066) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 11 条 · 义务](行为规范002.lean#L12) · [第 12 条 · 义务](行为规范002.lean#L16) · [13](无锡市数据条例.lean#L11) · [第 14 条 · 义务](行为规范002.lean#L20) · [第 15 条 · 分句条件义务](条文补录601.lean#L924) · [第 16 条 · 阶段义务](条文补录501.lean#L379) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L573) · [19](无锡市数据条例.lean#L62) · [第 20 条 · 义务](行为规范002.lean#L24) · [第 21 条 · 及时办理](条文补录1201.lean#L598) · [第 22 条 · 义务](行为规范002.lean#L28) · [第 23 条 · 义务](行为规范002.lean#L32) · [第 24 条 · 鼓励事项](条文补录1501.lean#L614) · [第 25 条 · 义务](行为规范002.lean#L36) · [第 26 条 · 任一情形](条文补录001.lean#L1813) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 28 条 · 明示途径核对](条文补录2701.lean#L285) · [29](无锡市数据条例.lean#L82) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 32 条 · 并列五项任务](条文补录1101.lean#L1105) · [第 33 条 · 支持职责核对](条文补录2801.lean#L455) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 36 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 39 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 41 条 · 指定主体共同办理的核对](条文补录13901.lean#L146) · [第 42 条 · 鼓励事项](条文补录1501.lean#L628) · [43](无锡市数据条例.lean#L30) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 45 条 · 义务](行为规范002.lean#L40) · [第 46 条 · 条件许可行为](条文补录901.lean#L324) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 49 条 · 何时开始施行](条文补录001.lean#L1829) |
| [无锡市文明行为促进条例](原文/无锡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L922) · [第 3 条 · 健全或完善事项](条文补录1601.lean#L519) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 5 条 · 分项义务](条文补录301.lean#L939) · [第 6 条 · 并列义务](条文补录401.lean#L990) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 组织职责核对](条文补录2801.lean#L468) · [第 9 条 · 组织开展职责核对](条文补录2801.lean#L481) · [第 10 条 · 并列义务](条文补录401.lean#L1003) · [第 11 条 · 鼓励事项](条文补录1501.lean#L642) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 15 条 · 鼓励事项](条文补录1501.lean#L656) · [第 16 条 · 鼓励事项](条文补录1501.lean#L670) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 18 条 · 鼓励事项](条文补录1501.lean#L684) · [第 19 条 · 鼓励事项](条文补录1501.lean#L698) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 21 条 · 鼓励事项](条文补录1501.lean#L712) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 23 条 · 周期办理](条文补录1201.lean#L637) · [第 24 条 · 义务](行为规范001.lean#L16) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 26 条 · 条件权利行使](条文补录901.lean#L337) · [第 27 条 · 条件许可行为](条文补录901.lean#L350) · [第 28 条 · 公示公开要求](条文补录2401.lean#L128) · [第 29 条 · 义务](行为规范001.lean#L20) · [第 30 条 · 推进职责核对](条文补录2801.lean#L494) · [第 31 条 · 义务](行为规范001.lean#L24) · [第 32 条 · 义务](行为规范001.lean#L28) · [第 33 条 · 明示途径核对](条文补录2701.lean#L298) · [第 34 条 · 义务](行为规范001.lean#L32) · [第 35 条 · 义务](行为规范001.lean#L36) · [第 36 条 · 加强工作](条文补录1701.lean#L493) · [第 37 条 · 义务](行为规范001.lean#L40) · [第 38 条 · 义务](行为规范001.lean#L44) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 40 条 · 村居委员会职责](条文补录701.lean#L118) · [第 41 条 · 可选委托、授权及邀请](条文补录3101.lean#L348) · [第 42 条 · 义务](行为规范001.lean#L48) · [第 43 条 · 办理程度核对](条文补录2501.lean#L247) · [44](无锡市文明行为促进条例.lean#L11) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L558) · [第 46 条 · 义务](行为规范001.lean#L52) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 48 条 · 条件权利行使](条文补录901.lean#L363) · [第 49 条 · 条件许可行为](条文补录901.lean#L376) · [50](无锡市文明行为促进条例.lean#L26) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 52 条 · 何时开始施行](条文补录14201.lean#L339) |
| [无锡市旅游业促进条例](原文/无锡市旅游业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L961) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L506) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 7 条 · 层级履行核对](条文补录4701.lean#L253) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L129) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 11 条 · 条件义务](条文补录401.lean#L1016) · [第 12 条 · 规划方案核对](条文补录1401.lean#L312) · [第 13 条 · 推进职责核对](条文补录2801.lean#L507) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L520) · [第 15 条 · 鼓励事项](条文补录1501.lean#L726) · [第 16 条 · 支持职责核对](条文补录2801.lean#L533) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 18 条 · 推动职责核对](条文补录2801.lean#L546) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 21 条 · 义务](行为规范002.lean#L47) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 23 条 · 支持事项](条文补录1501.lean#L740) · [第 24 条 · 鼓励事项](条文补录1501.lean#L754) · [第 25 条 · 鼓励事项](条文补录1501.lean#L768) · [第 26 条 · 支持事项](条文补录1501.lean#L782) · [27](无锡市旅游业促进条例.lean#L11) · [第 28 条 · 义务](行为规范002.lean#L51) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1144) · [31](无锡市旅游业促进条例.lean#L33) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 33 条 · 义务](行为规范002.lean#L55) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 35 条 · 义务](行为规范002.lean#L59) · [第 36 条 · 义务](行为规范002.lean#L63) · [第 37 条 · 义务](行为规范002.lean#L67) · [第 38 条 · 义务](行为规范002.lean#L71) · [第 39 条 · 义务](行为规范002.lean#L75) · [第 40 条 · 义务](行为规范002.lean#L79) · [第 41 条 · 分句条件义务](条文补录601.lean#L937) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 43 条 · 义务](行为规范002.lean#L83) · [第 44 条 · 公示公开要求](条文补录2401.lean#L141) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L796) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 48 条 · 何时开始施行](条文补录001.lean#L1842) |
| [无锡市旅游市场条例](原文/无锡市旅游市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L978) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 5 条 · 加强工作](条文补录1701.lean#L519) · [第 6 条 · 分项义务](条文补录301.lean#L994) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 9 条 · 禁止行为](条文补录001.lean#L1855) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L950) · [第 12 条 · 分句条件义务](条文补录601.lean#L963) · [第 13 条 · 条件义务](条文补录401.lean#L1029) · [第 14 条 · 分句条件义务](条文补录601.lean#L976) · [第 15 条 · 社会公开](条文补录1201.lean#L650) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [17](无锡市旅游市场条例.lean#L11) · [第 18 条 · 禁止行为](条文补录001.lean#L1877) · [第 19 条 · 义务与禁止](条文补录601.lean#L989) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 21 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 23 条 · 直接负责事项](条文补录801.lean#L476) · [第 24 条 · 义务](行为规范002.lean#L90) · [第 25 条 · 义务](行为规范002.lean#L94) · [26](无锡市旅游市场条例.lean#L27) · [第 27 条 · 义务](行为规范002.lean#L98) · [第 28 条 · 并列义务](条文补录401.lean#L1042) · [第 29 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L10) · [第 30 条 · 制定文件](条文补录1601.lean#L584) · [第 31 条 · 直接负责事项](条文补录801.lean#L491) · [第 32 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L597) · [第 34 条 · 义务](行为规范002.lean#L102) · [第 35 条 · 分句条件禁止](条文补录601.lean#L1002) · [第 36 条 · 适用语境与选择办理](条文补录13801.lean#L249) · [第 37 条 · 法律法规转致](条文补录1001.lean#L650) · [第 38 条 · 罚款区间](数值规则.lean#L437) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 41 条 · 何时开始施行](条文补录14201.lean#L353) |
| [无锡市档案管理条例](原文/无锡市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [2](无锡市档案管理条例.lean#L71) · [第 3 条 · 地域和事项](条文补录301.lean#L1016) · [第 4 条 · 加强工作](条文补录1701.lean#L532) · [第 5 条 · 义务](行为规范002.lean#L109) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 7 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 8 条 · 并列行为核对](条文补录2301.lean#L334) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 11 条 · 正向行为及其限定核对](条文补录14809.lean#L12) · [第 12 条 · 义务](行为规范002.lean#L113) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 14 条 · 义务](行为规范002.lean#L117) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 17 条 · 义务](行为规范002.lean#L121) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 19 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [20](无锡市档案管理条例.lean#L11) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 22 条 · 并列分句核对义务与义务](条文补录16501.lean#L48) · [第 23 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 24 条 · 及时办理](条文补录1201.lean#L663) · [第 25 条 · 义务](行为规范002.lean#L125) · [第 26 条 · 鼓励事项](条文补录1501.lean#L810) · [第 27 条 · 并列义务](条文补录401.lean#L1055) · [第 28 条 · 义务](行为规范002.lean#L129) · [第 29 条 · 并列行为核对](条文补录2301.lean#L348) · [第 30 条 · 分句条件义务](条文补录601.lean#L1028) · [第 31 条 · 条件许可行为](条文补录901.lean#L389) · [32](无锡市档案管理条例.lean#L39) · [第 33 条 · 鼓励事项](条文补录1501.lean#L824) · [第 34 条 · 列举情形之一](条文补录301.lean#L1032) · [第 35 条 · 限期指令核对](条文补录2601.lean#L82) · [第 36 条 · 责令事项核对](条文补录2601.lean#L96) · [第 37 条 · 罚款区间](数值规则.lean#L450) · [第 38 条 · 法律法规转致](条文补录1001.lean#L676) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 40 条 · 何时开始施行](条文补录14201.lean#L367) |
| [无锡市检察举报条例](原文/无锡市检察举报条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 定义的列明主体择一核对](条文补录7301.lean#L56) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 4 条 · 义务](行为规范002.lean#L136) · [第 5 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 8 条 · 鼓励事项](条文补录1501.lean#L838) · [第 9 条 · 数量上限](条文补录101.lean#L413) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 11 条 · 如实提供](条文补录1201.lean#L676) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L316) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L58) · [15](无锡市检察举报条例.lean#L11) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L64) · [17](无锡市检察举报条例.lean#L29) · [第 18 条 · 数量上限](条文补录101.lean#L424) · [第 19 条 · 条件义务](条文补录401.lean#L1068) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L623) · [第 22 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 23 条 · 阶段禁止](条文补录501.lean#L392) · [第 24 条 · 条件与规范方向核对](条文补录14803.lean#L11) · [第 25 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L641) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 29 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L12) · [第 30 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 31 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 32 条 · 何时开始施行](条文补录001.lean#L1895) |
| [无锡市残疾人保护条例](原文/无锡市残疾人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 5 条 · 义务](行为规范002.lean#L143) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 7 条 · 义务](行为规范002.lean#L147) · [第 8 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 9 条 · 免费办理](条文补录1201.lean#L689) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 11 条 · 义务](行为规范002.lean#L151) · [第 12 条 · 义务](行为规范002.lean#L155) · [第 13 条 · 加强工作](条文补录1701.lean#L545) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 15 条 · 义务](行为规范002.lean#L159) · [第 16 条 · 义务](行为规范002.lean#L163) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 18 条 · 义务](行为规范002.lean#L167) · [第 19 条 · 组织职责核对](条文补录2801.lean#L559) · [第 20 条 · 义务](行为规范002.lean#L171) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 22 条 · 义务](行为规范002.lean#L175) · [第 23 条 · 鼓励事项](条文补录1501.lean#L852) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L572) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 27 条 · 逐年办理](条文补录1201.lean#L702) · [第 28 条 · 义务](行为规范002.lean#L179) · [第 29 条 · 义务](行为规范002.lean#L183) · [第 30 条 · 义务](行为规范002.lean#L187) · [第 31 条 · 分句条件义务](条文补录601.lean#L1041) · [第 32 条 · 义务](行为规范002.lean#L191) · [第 33 条 · 义务](行为规范002.lean#L195) · [第 34 条 · 义务](行为规范002.lean#L199) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [36](无锡市残疾人保护条例.lean#L11) · [第 37 条 · 逐年办理](条文补录1201.lean#L715) · [第 38 条 · 条件义务](条文补录401.lean#L1081) · [第 39 条 · 义务](行为规范002.lean#L203) · [第 40 条 · 义务](行为规范002.lean#L207) · [第 41 条 · 并列行为核对](条文补录2301.lean#L362) · [第 42 条 · 义务](行为规范002.lean#L211) · [第 43 条 · 并列行为核对](条文补录2301.lean#L376) · [44](无锡市残疾人保护条例.lean#L27) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 46 条 · 行动优先性核对](条文补录2501.lean#L273) · [第 47 条 · 明示途径核对](条文补录2701.lean#L311) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 49 条 · 义务](行为规范002.lean#L215) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L332) · [第 51 条 · 比例下限](条文补录101.lean#L435) · [第 52 条 · 层级履行核对](条文补录4701.lean#L268) · [第 53 条 · 阶段义务](条文补录501.lean#L405) · [第 54 条 · 周期办理](条文补录1201.lean#L728) · [第 55 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 56 条 · 禁止](行为规范002.lean#L219) · [第 57 条 · 任一情形](条文补录001.lean#L1908) · [第 58 条 · 任一情形](条文补录001.lean#L1927) · [第 59 条 · 责令事项核对](条文补录2601.lean#L110) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 61 条 · 何时开始施行](条文补录14201.lean#L381) |
| [无锡市水土保持规定](原文/无锡市水土保持规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 职责分工事项](条文补录801.lean#L506) · [4](无锡市水土保持规定.lean#L11) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 6 条 · 编制文件](条文补录1601.lean#L623) · [第 7 条 · 义务](行为规范002.lean#L226) · [8](无锡市水土保持规定.lean#L28) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 10 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L362) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 15 条 · 主体权利行使](条文补录901.lean#L402) · [第 16 条 · 罚款区间](条文补录001.lean#L1946) · [第 17 条 · 罚款区间](数值规则.lean#L466) · [第 18 条 · 何时开始施行](条文补录001.lean#L1960) |
| [无锡市水环境保护条例](原文/无锡市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1051) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 层级履行核对](条文补录4701.lean#L283) · [第 7 条 · 义务](行为规范002.lean#L233) · [第 8 条 · 义务](行为规范002.lean#L237) · [第 9 条 · 义务](行为规范002.lean#L241) · [第 10 条 · 义务](行为规范002.lean#L245) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 13 条 · 工作措施与目标分列核对](条文补录14807.lean#L12) · [第 14 条 · 规定要求核对](条文补录1401.lean#L325) · [第 15 条 · 义务](行为规范002.lean#L249) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 17 条 · 鼓励事项](条文补录1501.lean#L866) · [第 18 条 · 鼓励和支持措施的记录](条文补录21101.lean#L126) · [第 19 条 · 会同办理义务核对](条文补录4401.lean#L28) · [20](无锡市水环境保护条例.lean#L11) · [第 21 条 · 禁止](行为规范002.lean#L253) · [第 22 条 · 并列行为核对](条文补录2301.lean#L390) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 24 条 · 义务](行为规范002.lean#L257) · [第 25 条 · 义务](行为规范002.lean#L261) · [第 26 条 · 阶段义务](条文补录501.lean#L418) · [第 27 条 · 立即办理](条文补录1201.lean#L741) · [第 28 条 · 义务](行为规范002.lean#L265) · [第 29 条 · 鼓励事项](条文补录1501.lean#L880) · [第 30 条 · 分句条件义务](条文补录601.lean#L1054) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 34 条 · 并列义务](条文补录401.lean#L1094) · [第 35 条 · 层级履行核对](条文补录4701.lean#L298) · [第 36 条 · 并列行为核对](条文补录2301.lean#L404) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 38 条 · 会同办理](条文补录1201.lean#L754) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 41 条 · 分项义务](条文补录301.lean#L1067) · [第 42 条 · 并列时效核对](条文补录2301.lean#L418) · [43](无锡市水环境保护条例.lean#L30) · [第 44 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1235) · [第 46 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 48 条 · 组织活动](条文补录1701.lean#L558) · [第 49 条 · 层级履行核对](条文补录4701.lean#L313) · [第 50 条 · 并列四项任务](条文补录1101.lean#L1248) · [第 51 条 · 制定文件](条文补录1601.lean#L649) · [第 52 条 · 条件义务](条文补录401.lean#L1107) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L1067) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 55 条 · 并列义务](条文补录401.lean#L1120) · [第 56 条 · 义务](行为规范002.lean#L269) · [第 57 条 · 主体权利行使](条文补录901.lean#L415) · [第 58 条 · 直接负责事项](条文补录801.lean#L536) · [第 59 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 60 条 · 义务](行为规范002.lean#L273) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 62 条 · 法律法规转致](条文补录1001.lean#L702) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 64 条 · 罚款区间](数值规则.lean#L479) · [第 65 条 · 条件许可行为](条文补录901.lean#L428) · [第 66 条 · 何时开始施行](条文补录14201.lean#L395) |
| [无锡市水资源节约利用条例](原文/无锡市水资源节约利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1086) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 加强工作](条文补录1701.lean#L571) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L85) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 7 条 · 义务](行为规范002.lean#L280) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 10 条 · 工作日数余量](条文补录001.lean#L1973) · [第 11 条 · 条件义务](条文补录401.lean#L1133) · [第 12 条 · 阶段义务](条文补录501.lean#L431) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 14 条 · 条件禁止](条文补录401.lean#L1146) · [第 15 条 · 条件义务](条文补录401.lean#L1159) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 19 条 · 义务](行为规范002.lean#L284) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 21 条 · 加强工作](条文补录1701.lean#L584) · [第 22 条 · 主体许可行为](条文补录901.lean#L441) · [第 23 条 · 义务](行为规范002.lean#L288) · [24](无锡市水资源节约利用条例.lean#L11) · [25](无锡市水资源节约利用条例.lean#L28) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 27 条 · 条件义务](条文补录401.lean#L1172) · [第 28 条 · 明示途径核对](条文补录2701.lean#L324) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 30 条 · 并列行为核对](条文补录2301.lean#L432) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 32 条 · 周期办理](条文补录1201.lean#L767) · [第 33 条 · 日数余量](条文补录001.lean#L1987) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 35 条 · 法律法规转致](条文补录1001.lean#L728) · [第 36 条 · 罚款区间](条文补录001.lean#L2000) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L741) · [38](施行日期.lean#L1) |
| [无锡市河道管理条例](原文/无锡市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802) | 50 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 加强工作](条文补录1701.lean#L597) · [第 5 条 · 职责分工事项](条文补录801.lean#L551) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 8 条 · 主体权利行使](条文补录901.lean#L454) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L894) · [第 10 条 · 义务](行为规范002.lean#L295) · [第 11 条 · 分句条件义务](条文补录601.lean#L1080) · [第 12 条 · 义务](行为规范002.lean#L299) · [第 13 条 · 加强工作](条文补录1701.lean#L610) · [第 14 条 · 规划方案核对](条文补录1401.lean#L338) · [第 15 条 · 义务](行为规范002.lean#L303) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 17 条 · 组织实施主体](条文补录2201.lean#L233) · [第 18 条 · 义务](行为规范002.lean#L307) · [第 19 条 · 义务](行为规范002.lean#L311) · [第 20 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 23 条 · 统筹职责核对](条文补录2801.lean#L585) · [第 24 条 · 义务](行为规范002.lean#L315) · [第 25 条 · 并列义务](条文补录401.lean#L1185) · [第 26 条 · 组织实施主体](条文补录2201.lean#L246) · [第 27 条 · 义务](行为规范002.lean#L319) · [第 28 条 · 阶段义务](条文补录501.lean#L444) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 30 条 · 首项核对明列禁止](条文补录17501.lean#L75) · [31](无锡市河道管理条例.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L1198) · [第 33 条 · 条件义务](条文补录401.lean#L1211) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 35 条 · 标准规范核对](条文补录1401.lean#L351) · [36](无锡市河道管理条例.lean#L29) · [第 37 条 · 标准规范核对](条文补录1401.lean#L364) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 39 条 · 条件义务](条文补录401.lean#L1224) · [第 40 条 · 层级履行核对](条文补录4701.lean#L328) · [第 41 条 · 加强工作](条文补录1701.lean#L623) · [第 42 条 · 规划方案核对](条文补录1401.lean#L377) · [第 43 条 · 规定要求核对](条文补录1401.lean#L390) · [第 44 条 · 规划方案核对](条文补录1401.lean#L403) · [第 45 条 · 特定区域内外与界线核定](条文补录31601.lean#L26) · [第 46 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 47 条 · 罚款区间](条文补录001.lean#L2013) · [第 48 条 · 罚款区间](数值规则.lean#L492) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 50 条 · 何时开始施行](条文补录001.lean#L2027) |
| [无锡市测绘管理条例](原文/无锡市测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 3 条 · 加强工作](条文补录1701.lean#L636) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 7 条 · 直接负责事项](条文补录801.lean#L566) · [第 8 条 · 会同办理](条文补录1201.lean#L780) · [第 9 条 · 会同办理](条文补录1201.lean#L793) · [第 10 条 · 标准规范核对](条文补录1401.lean#L416) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 12 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 13 条 · 条件义务](条文补录401.lean#L1237) · [第 14 条 · 期限余量](数值规则.lean#L505) · [第 15 条 · 并列原则分项复核](条文补录5901.lean#L191) · [16](无锡市测绘管理条例.lean#L11) · [第 17 条 · 禁止](行为规范002.lean#L326) · [第 18 条 · 普遍禁止](条文补录701.lean#L131) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 20 条 · 义务](行为规范002.lean#L330) · [第 21 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 22 条 · 工作日数余量](条文补录001.lean#L2040) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 25 条 · 义务](行为规范002.lean#L334) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 27 条 · 义务](行为规范002.lean#L338) · [第 28 条 · 义务](行为规范002.lean#L342) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 30 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 31 条 · 义务](行为规范002.lean#L346) · [第 32 条 · 义务](行为规范002.lean#L350) · [第 33 条 · 列举情形之一](条文补录301.lean#L1104) · [第 34 条 · 职责分工事项](条文补录801.lean#L581) · [第 35 条 · 日数余量](条文补录001.lean#L2053) · [第 36 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 37 条 · 条件义务](条文补录401.lean#L1250) · [第 38 条 · 法律法规转致](条文补录1001.lean#L767) · [第 39 条 · 罚款区间](条文补录001.lean#L2068) · [第 40 条 · 罚款区间](条文补录001.lean#L2081) · [41](无锡市测绘管理条例.lean#L28) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 43 条 · 何时开始施行](条文补录14201.lean#L409) |
| [无锡市海绵城市建设管理条例](原文/无锡市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L1124) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L145) · [第 4 条 · 加强工作](条文补录1701.lean#L649) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1287) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 10 条 · 分句条件义务](条文补录601.lean#L1119) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 12 条 · 义务](行为规范002.lean#L357) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 14 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L457) · [第 16 条 · 阶段义务](条文补录501.lean#L470) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 18 条 · 阶段义务](条文补录501.lean#L483) · [19](无锡市海绵城市建设管理条例.lean#L11) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 21 条 · 两项禁止](条文补录601.lean#L1145) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 24 条 · 阶段义务](条文补录501.lean#L496) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L376) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 28 条 · 并列义务](条文补录401.lean#L1263) · [第 29 条 · 明确事项核对](条文补录3001.lean#L77) · [第 30 条 · 禁止](行为规范002.lean#L361) · [31](无锡市海绵城市建设管理条例.lean#L60) · [第 32 条 · 层级履行核对](条文补录4701.lean#L343) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 34 条 · 并列三项任务](条文补录1101.lean#L1313) · [第 35 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 39 条 · 法律法规转致](条文补录1001.lean#L793) · [第 40 条 · 罚款区间](数值规则.lean#L519) · [41](无锡市海绵城市建设管理条例.lean#L31) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 43 条 · 何时开始施行](条文补录001.lean#L2094) |
| [无锡市消防条例](原文/无锡市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1142) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L455) · [6](无锡市消防条例.lean#L64) · [第 7 条 · 义务](行为规范002.lean#L368) · [第 8 条 · 义务](行为规范002.lean#L372) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 11 条 · 分项义务](条文补录301.lean#L1158) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L232) · [13](无锡市消防条例.lean#L11) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L249) · [15](无锡市消防条例.lean#L34) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 17 条 · 并列六项任务](条文补录1101.lean#L1326) · [第 18 条 · 分项义务](条文补录301.lean#L1185) · [第 19 条 · 分项义务](条文补录301.lean#L1204) · [第 20 条 · 义务](行为规范002.lean#L376) · [第 21 条 · 分句条件义务](条文补录601.lean#L1158) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 23 条 · 条件义务](条文补录401.lean#L1276) · [第 24 条 · 鼓励事项](条文补录1501.lean#L908) · [第 25 条 · 两项禁止](条文补录601.lean#L1171) · [第 26 条 · 周期办理](条文补录1201.lean#L806) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 28 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 29 条 · 规定要求核对](条文补录1401.lean#L429) · [第 30 条 · 规定要求核对](条文补录1401.lean#L442) · [第 31 条 · 条件义务](条文补录401.lean#L1289) · [第 32 条 · 义务](行为规范002.lean#L380) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 35 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 37 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 39 条 · 可选办理方式](条文补录3101.lean#L390) · [第 40 条 · 并列义务](条文补录401.lean#L1302) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 42 条 · 数量下限](条文补录101.lean#L448) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 44 条 · 标准规范核对](条文补录1401.lean#L455) · [第 45 条 · 并列三项任务](条文补录1101.lean#L1352) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 47 条 · 义务](行为规范002.lean#L384) · [第 48 条 · 阶段义务](条文补录501.lean#L509) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L701) · [第 50 条 · 条件义务](条文补录401.lean#L1315) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 52 条 · 可选委托、授权及邀请](条文补录3101.lean#L404) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 54 条 · 法律法规转致](条文补录1001.lean#L819) · [第 55 条 · 罚款区间](条文补录001.lean#L2107) · [第 56 条 · 罚款区间](条文补录001.lean#L2120) · [第 57 条 · 罚款区间](数值规则.lean#L532) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 59 条 · 何时开始施行](条文补录001.lean#L2134) |
| [无锡市湿地保护条例](原文/无锡市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a) | 56 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1224) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 5 条 · 加强工作](条文补录1701.lean#L662) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 7 条 · 直接负责事项](条文补录801.lean#L611) · [第 8 条 · 义务](行为规范002.lean#L391) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1365) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 11 条 · 并列行为核对](条文补录2301.lean#L446) · [第 12 条 · 条件义务](条文补录401.lean#L1328) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L494) · [第 14 条 · 层级履行核对](条文补录4701.lean#L358) · [第 15 条 · 明确事项核对](条文补录3001.lean#L90) · [第 16 条 · 制度运行与推行核对](条文补录15002.lean#L11) · [第 17 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [18](无锡市湿地保护条例.lean#L11) · [第 19 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [20](无锡市湿地保护条例.lean#L76) · [第 21 条 · 办理程度核对](条文补录2501.lean#L351) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L749) · [第 24 条 · 制定编制主体](条文补录2201.lean#L259) · [第 25 条 · 义务](行为规范002.lean#L395) · [第 26 条 · 标准规范核对](条文补录1401.lean#L468) · [第 27 条 · 层级履行核对](条文补录4701.lean#L373) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1391) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 31 条 · 层级履行核对](条文补录4701.lean#L388) · [第 32 条 · 禁止行为](条文补录001.lean#L2147) · [第 33 条 · 禁止行为](条文补录001.lean#L2164) · [34](无锡市湿地保护条例.lean#L50) · [第 35 条 · 统筹协调职责核对](条文补录2801.lean#L598) · [第 36 条 · 条件义务](条文补录401.lean#L1341) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 38 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 39 条 · 阶段义务](条文补录501.lean#L522) · [第 40 条 · 工作日数余量](条文补录001.lean#L2185) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L714) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 43 条 · 职责分工事项](条文补录801.lean#L626) · [第 44 条 · 义务](行为规范002.lean#L399) · [第 45 条 · 义务](行为规范002.lean#L403) · [第 46 条 · 义务](行为规范002.lean#L407) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 48 条 · 并列义务](条文补录401.lean#L1354) · [第 49 条 · 法律法规转致](条文补录1001.lean#L845) · [第 50 条 · 罚款区间](条文补录001.lean#L2200) · [第 51 条 · 责令事项核对](条文补录2601.lean#L124) · [第 52 条 · 罚款区间](条文补录001.lean#L2213) · [第 53 条 · 罚款区间](数值规则.lean#L545) · [第 54 条 · 罚款区间](条文补录001.lean#L2226) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 56 条 · 何时开始施行](条文补录14201.lean#L423) |
| [无锡市燃气管理条例](原文/无锡市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L481) · [第 4 条 · 加强工作](条文补录1701.lean#L675) · [第 5 条 · 直接负责事项](条文补录801.lean#L641) · [第 6 条 · 义务](行为规范002.lean#L414) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L535) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L727) · [11](无锡市燃气管理条例.lean#L11) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L181) · [第 14 条 · 规定要求核对](条文补录1401.lean#L494) · [15](无锡市燃气管理条例.lean#L32) · [第 16 条 · 可选委托记录](条文补录9901.lean#L107) · [第 17 条 · 期限余量](数值规则.lean#L558) · [第 18 条 · 义务](行为规范002.lean#L418) · [第 19 条 · 办理管理主体](条文补录2201.lean#L272) · [第 20 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 21 条 · 全部条件](条文补录001.lean#L2239) · [第 22 条 · 清单义务适用](条文补录2001.lean#L69) · [第 23 条 · 义务](行为规范002.lean#L422) · [第 24 条 · 禁止行为](条文补录001.lean#L2257) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L318) · [第 28 条 · 条件义务](条文补录401.lean#L1367) · [第 29 条 · 义务](行为规范002.lean#L426) · [第 30 条 · 义务](行为规范002.lean#L430) · [第 31 条 · 鼓励事项](条文补录1501.lean#L922) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 34 条 · 禁止行为](条文补录001.lean#L2280) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 36 条 · 并列义务](条文补录401.lean#L1380) · [第 37 条 · 分项义务](条文补录301.lean#L1240) · [第 38 条 · 分句条件义务](条文补录601.lean#L1184) · [第 39 条 · 日数余量](条文补录001.lean#L2304) · [第 40 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 41 条 · 义务](行为规范002.lean#L434) · [第 42 条 · 工作日数余量](条文补录001.lean#L2318) · [第 43 条 · 阶段义务](条文补录501.lean#L548) · [第 44 条 · 协助职责核对](条文补录2801.lean#L611) · [第 45 条 · 并列行为核对](条文补录2301.lean#L460) · [第 46 条 · 义务](行为规范002.lean#L438) · [第 47 条 · 立即办理](条文补录1201.lean#L832) · [第 48 条 · 义务](行为规范002.lean#L442) · [第 49 条 · 义务](行为规范002.lean#L446) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1443) · [第 51 条 · 并列义务](条文补录401.lean#L1393) · [第 52 条 · 义务](行为规范002.lean#L450) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 55 条 · 义务](行为规范002.lean#L454) · [第 56 条 · 条件义务](条文补录401.lean#L1406) · [第 57 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 58 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 59 条 · 日数余量](条文补录001.lean#L2332) · [第 60 条 · 法律法规转致](条文补录1001.lean#L871) · [第 61 条 · 罚款区间](条文补录001.lean#L2346) · [第 62 条 · 罚款区间](条文补录001.lean#L2360) · [第 63 条 · 罚款区间](条文补录001.lean#L2377) · [第 64 条 · 罚款区间](条文补录001.lean#L2390) · [第 65 条 · 何时开始施行](条文补录001.lean#L2403) |
| [无锡市物业管理条例](原文/无锡市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1259) · [第 3 条 · 并列五项任务](条文补录1101.lean#L1456) · [第 4 条 · 职责分工事项](条文补录801.lean#L656) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1469) · [第 6 条 · 并列行为核对](条文补录2301.lean#L474) · [第 7 条 · 义务](行为规范002.lean#L461) · [第 8 条 · 日数余量](条文补录001.lean#L2416) · [第 9 条 · 分句条件义务](条文补录601.lean#L1197) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 11 条 · 期限余量](数值规则.lean#L571) · [第 12 条 · 义务](行为规范002.lean#L465) · [第 13 条 · 义务](行为规范002.lean#L469) · [第 14 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 15 条 · 书面方式](条文补录1201.lean#L845) · [第 16 条 · 日数余量](条文补录001.lean#L2431) · [第 17 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 19 条 · 比例下限](条文补录101.lean#L460) · [第 20 条 · 日数余量](条文补录001.lean#L2445) · [第 21 条 · 义务](行为规范002.lean#L473) · [第 22 条 · 数量上限](条文补录101.lean#L475) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [24](无锡市物业管理条例.lean#L11) · [25](无锡市物业管理条例.lean#L52) · [第 26 条 · 义务](行为规范002.lean#L477) · [第 27 条 · 阶段义务](条文补录501.lean#L561) · [第 28 条 · 阶段禁止](条文补录501.lean#L574) · [第 29 条 · 分句条件义务](条文补录601.lean#L1210) · [第 30 条 · 阶段义务](条文补录501.lean#L587) · [第 31 条 · 并列义务](条文补录401.lean#L1419) · [第 32 条 · 条件义务](条文补录401.lean#L1432) · [第 33 条 · 登记备案要求](条文补录2401.lean#L154) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L389) · [36](无锡市物业管理条例.lean#L27) · [第 37 条 · 日数余量](条文补录001.lean#L2459) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1223) · [第 39 条 · 条件义务](条文补录401.lean#L1445) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 41 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 42 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 43 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 44 条 · 义务](行为规范002.lean#L481) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L624) · [第 46 条 · 义务](行为规范002.lean#L485) · [第 47 条 · 擅自行为限制](条文补录1301.lean#L507) · [第 48 条 · 数量上限](条文补录101.lean#L487) · [第 49 条 · 单独分句中的选择办理](条文补录16401.lean#L209) · [第 50 条 · 直接负责事项](条文补录801.lean#L671) · [第 51 条 · 义务](行为规范002.lean#L489) · [52](无锡市物业管理条例.lean#L69) · [第 53 条 · 禁止行为与对象同案核对](条文补录7601.lean#L396) · [第 54 条 · 公示公开要求](条文补录2401.lean#L167) · [第 55 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 56 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 57 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L48) · [第 58 条 · 分句条件义务](条文补录601.lean#L1236) · [第 59 条 · 职责分工事项](条文补录801.lean#L686) · [第 60 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 62 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 64 条 · 组织实施主体](条文补录2201.lean#L285) · [第 65 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 66 条 · 罚款区间](条文补录001.lean#L2474) · [第 67 条 · 罚款区间](条文补录001.lean#L2487) · [第 68 条 · 罚款区间](条文补录001.lean#L2500) · [第 69 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L137) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 71 条 · 义务](行为规范002.lean#L493) · [第 72 条 · 何时开始施行](条文补录14201.lean#L437) |
| [无锡市献血条例](原文/无锡市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd) | 46 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1275) · [第 3 条 · 制度运行与推行核对](条文补录15002.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L688) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 6 条 · 鼓励事项](条文补录1501.lean#L936) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L364) · [第 8 条 · 阶段义务](条文补录501.lean#L600) · [9](无锡市献血条例.lean#L61) · [第 10 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 11 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 13 条 · 义务](行为规范001.lean#L59) · [第 14 条 · 义务](行为规范001.lean#L63) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [16](无锡市献血条例.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L950) · [第 18 条 · 分项义务](条文补录301.lean#L1291) · [19](无锡市献血条例.lean#L71) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 21 条 · 并列方式核对](条文补录2301.lean#L488) · [22](无锡市献血条例.lean#L85) · [第 23 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 25 条 · 及时办理](条文补录1201.lean#L858) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L161) · [第 28 条 · 并列原则核对](条文补录1401.lean#L507) · [第 29 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L51) · [30](无锡市献血条例.lean#L152) · [31](无锡市献血条例.lean#L28) · [第 32 条 · 鼓励事项](条文补录1501.lean#L964) · [第 33 条 · 同句分段核对义务与义务](条文补录15003.lean#L12) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 35 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 38 条 · 条件许可行为](条文补录901.lean#L467) · [第 39 条 · 法律法规转致](条文补录1001.lean#L897) · [40](无锡市献血条例.lean#L96) · [41](无锡市献血条例.lean#L110) · [第 42 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L910) · [44](无锡市献血条例.lean#L120) · [45](无锡市献血条例.lean#L132) · [第 46 条 · 何时开始施行](条文补录14201.lean#L451) |
| [无锡市生态补偿条例](原文/无锡市生态补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1312) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1495) · [第 5 条 · 直接负责事项](条文补录801.lean#L701) · [6](无锡市生态补偿条例.lean#L11) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 8 条 · 鼓励事项](条文补录1501.lean#L978) · [第 9 条 · 制定编制主体](条文补录2201.lean#L298) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 12 条 · 义务](行为规范002.lean#L500) · [13](无锡市生态补偿条例.lean#L26) · [第 14 条 · 义务](行为规范002.lean#L504) · [第 15 条 · 条件禁止](条文补录401.lean#L1458) · [第 16 条 · 期限余量](数值规则.lean#L585) · [第 17 条 · 工作日数余量](条文补录001.lean#L2515) · [第 18 条 · 义务与禁止](条文补录601.lean#L1249) · [第 19 条 · 义务](行为规范002.lean#L508) · [第 20 条 · 义务](行为规范002.lean#L512) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 22 条 · 并列义务](条文补录401.lean#L1471) · [第 23 条 · 分句条件义务](条文补录601.lean#L1262) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 26 条 · 何时开始施行](条文补录14201.lean#L465) |
| [无锡市生活垃圾分类管理条例](原文/无锡市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1329) · [3](无锡市生活垃圾分类管理条例.lean#L62) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L145) · [第 6 条 · 直接负责事项](条文补录801.lean#L716) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 8 条 · 许可条件与方式](条文补录2101.lean#L194) · [第 9 条 · 鼓励事项](条文补录1501.lean#L992) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 13 条 · 条件义务](条文补录401.lean#L1484) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L1275) · [第 15 条 · 两项禁止](条文补录601.lean#L1288) · [第 16 条 · 实际情况和需要核对](条文补录7401.lean#L206) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 18 条 · 义务](行为规范002.lean#L519) · [第 19 条 · 普遍义务](条文补录701.lean#L144) · [第 20 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L1347) · [第 22 条 · 各级职责](条文补录701.lean#L157) · [第 23 条 · 两条可选路径核对](条文补录5301.lean#L11) · [24](无锡市生活垃圾分类管理条例.lean#L11) · [第 25 条 · 义务和禁令分句分别核对](条文补录14810.lean#L12) · [第 26 条 · 依法履行事项核对](条文补录5501.lean#L96) · [27](无锡市生活垃圾分类管理条例.lean#L36) · [第 28 条 · 办理程度核对](条文补录2501.lean#L377) · [第 29 条 · 分项义务](条文补录301.lean#L1368) · [第 30 条 · 义务](行为规范002.lean#L523) · [第 31 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 32 条 · 义务](行为规范002.lean#L527) · [第 33 条 · 义务限定核对·实施方](条文补录10001.lean#L54) · [第 34 条 · 分句条件义务](条文补录601.lean#L1301) · [第 35 条 · 逐项履行和适用性核对](条文补录7901.lean#L87) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 37 条 · 义务](行为规范002.lean#L531) · [第 38 条 · 并列三项任务](条文补录1101.lean#L1508) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 40 条 · 办理程度核对](条文补录2501.lean#L390) · [第 41 条 · 义务](行为规范002.lean#L535) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 45 条 · 组织开展职责核对](条文补录2801.lean#L637) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L831) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 48 条 · 义务](行为规范002.lean#L539) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 50 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1534) · [第 52 条 · 并列义务](条文补录401.lean#L1497) · [第 53 条 · 义务](行为规范002.lean#L543) · [第 54 条 · 完整引文语境下的行使权利](条文补录17801.lean#L119) · [第 55 条 · 法律法规转致](条文补录1001.lean#L949) · [第 56 条 · 罚款区间](条文补录001.lean#L2529) · [第 57 条 · 罚款区间](条文补录002.lean#L14) · [第 58 条 · 罚款区间](数值规则.lean#L600) · [第 59 条 · 任一情形](条文补录002.lean#L29) · [第 60 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L62) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 62 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 63 条 · 何时开始施行](条文补录14201.lean#L479) |
| [无锡市电梯安全管理条例](原文/无锡市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录301.lean#L1390) · [第 3 条 · 加强工作](条文补录1701.lean#L701) · [第 4 条 · 直接负责事项](条文补录801.lean#L731) · [第 5 条 · 规定要求核对](条文补录1401.lean#L520) · [第 6 条 · 义务](行为规范002.lean#L550) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 9 条 · 义务](行为规范002.lean#L554) · [第 10 条 · 条件义务](条文补录401.lean#L1510) · [第 11 条 · 数量下限](条文补录101.lean#L501) · [第 12 条 · 清单义务适用](条文补录2001.lean#L83) · [13](无锡市电梯安全管理条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L613) · [第 15 条 · 阶段义务](条文补录501.lean#L626) · [第 16 条 · 数量下限](条文补录101.lean#L513) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [19](无锡市电梯安全管理条例.lean#L27) · [第 20 条 · 规定要求核对](条文补录1401.lean#L533) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 22 条 · 期限余量](数值规则.lean#L613) · [第 23 条 · 分句条件义务](条文补录601.lean#L1314) · [第 24 条 · 并列义务](条文补录401.lean#L1523) · [第 25 条 · 条件禁止](条文补录401.lean#L1536) · [第 26 条 · 列举情形之一](条文补录301.lean#L1407) · [第 27 条 · 日数余量](条文补录002.lean#L46) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 29 条 · 条件许可行为](条文补录901.lean#L480) · [第 30 条 · 前件合读与行使权利](条文补录15301.lean#L875) · [第 31 条 · 日数余量](条文补录002.lean#L60) · [第 32 条 · 数量下限](条文补录101.lean#L525) · [第 33 条 · 须事先取得同意](条文补录1301.lean#L520) · [第 34 条 · 任一情形](条文补录002.lean#L73) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 37 条 · 并列行为核对](条文补录2301.lean#L502) · [第 38 条 · 分句条件义务](条文补录601.lean#L1327) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 40 条 · 义务](行为规范002.lean#L558) · [第 41 条 · 制定文件](条文补录1601.lean#L857) · [第 42 条 · 义务](行为规范002.lean#L562) · [43](无锡市电梯安全管理条例.lean#L53) · [第 44 条 · 立即办理](条文补录1201.lean#L871) · [第 45 条 · 条件义务](条文补录401.lean#L1549) · [第 46 条 · 义务](行为规范002.lean#L566) · [第 47 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 48 条 · 义务](行为规范002.lean#L570) · [第 49 条 · 义务](行为规范002.lean#L574) · [第 50 条 · 并列三项任务](条文补录1101.lean#L1547) · [第 51 条 · 义务](行为规范002.lean#L578) · [第 52 条 · 前件合读与选择办理](条文补录15301.lean#L893) · [第 53 条 · 义务](行为规范002.lean#L582) · [第 54 条 · 法律法规转致](条文补录1001.lean#L975) · [第 55 条 · 罚款区间](条文补录002.lean#L90) · [第 56 条 · 罚款区间](条文补录002.lean#L103) · [第 57 条 · 罚款区间](条文补录002.lean#L116) · [第 58 条 · 罚款区间](条文补录002.lean#L129) · [第 59 条 · 罚款区间](条文补录002.lean#L143) · [第 60 条 · 罚款区间](条文补录002.lean#L156) · [第 61 条 · 罚款区间](条文补录002.lean#L169) · [第 62 条 · 罚款区间](条文补录002.lean#L182) · [第 63 条 · 罚款区间](条文补录002.lean#L195) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 65 条 · 何时开始施行](条文补录14201.lean#L493) |
| [无锡市知识产权促进和保护条例](原文/无锡市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1427) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 加强工作](条文补录1701.lean#L714) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 8 条 · 层级履行核对](条文补录4701.lean#L403) · [第 9 条 · 义务](行为规范002.lean#L589) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 11 条 · 层级履行核对](条文补录4701.lean#L418) · [第 12 条 · 义务](行为规范002.lean#L593) · [第 13 条 · 义务](行为规范002.lean#L597) · [第 14 条 · 义务](行为规范002.lean#L601) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1599) · [18](无锡市知识产权促进和保护条例.lean#L11) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1612) · [第 22 条 · 义务](行为规范002.lean#L605) · [第 23 条 · 义务](行为规范002.lean#L609) · [第 24 条 · 义务](行为规范002.lean#L613) · [第 25 条 · 义务](行为规范002.lean#L617) · [第 26 条 · 义务](行为规范002.lean#L621) · [第 27 条 · 直接负责事项](条文补录801.lean#L746) · [第 28 条 · 义务](行为规范002.lean#L625) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 30 条 · 义务](行为规范002.lean#L629) · [第 31 条 · 义务](行为规范002.lean#L633) · [第 32 条 · 层级履行核对](条文补录4701.lean#L433) · [第 33 条 · 义务](行为规范002.lean#L637) · [第 34 条 · 义务](行为规范002.lean#L641) · [第 35 条 · 义务](行为规范002.lean#L645) · [第 36 条 · 义务](行为规范002.lean#L649) · [第 37 条 · 义务](行为规范002.lean#L653) · [第 38 条 · 义务](行为规范002.lean#L657) · [第 39 条 · 义务](行为规范002.lean#L661) · [第 40 条 · 义务](行为规范002.lean#L665) · [41](无锡市知识产权促进和保护条例.lean#L27) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 43 条 · 义务](行为规范002.lean#L669) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 45 条 · 何时开始施行](条文补录002.lean#L208) |
| [无锡市社会医疗机构管理条例](原文/无锡市社会医疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 3 条 · 义务](行为规范001.lean#L70) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 6 条 · 并列义务](条文补录401.lean#L1562) · [第 7 条 · 义务](行为规范001.lean#L74) · [第 8 条 · 分项义务](条文补录301.lean#L1444) · [第 9 条 · 条件禁止](条文补录401.lean#L1575) · [第 10 条 · 条件义务](条文补录401.lean#L1588) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 14 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L72) · [第 15 条 · 禁止](行为规范001.lean#L78) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 17 条 · 义务](行为规范001.lean#L82) · [第 18 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 19 条 · 并列分句核对禁止与禁止](条文补录16501.lean#L66) · [20](无锡市社会医疗机构管理条例.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L86) · [第 22 条 · 列举情形之一](条文补录301.lean#L1465) · [第 23 条 · 义务](行为规范001.lean#L90) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1076) · [25](无锡市社会医疗机构管理条例.lean#L50) · [26](无锡市社会医疗机构管理条例.lean#L25) · [第 27 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 29 条 · 法律法规转致](条文补录1001.lean#L1001) · [第 30 条 · 倍数罚款](条文补录101.lean#L545) · [第 31 条 · 罚款上限](条文补录101.lean#L559) · [第 32 条 · 罚款上限](条文补录101.lean#L570) · [第 33 条 · 倍数罚款](条文补录101.lean#L581) · [第 34 条 · 责令事项核对](条文补录2601.lean#L138) · [第 35 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 37 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 38 条 · 何时开始施行](条文补录14401.lean#L14) |
| [无锡市社会治理促进条例](原文/无锡市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1488) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L883) · [第 5 条 · 职责分工事项](条文补录801.lean#L776) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 8 条 · 义务](行为规范001.lean#L97) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1638) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 13 条 · 组织活动](条文补录1701.lean#L727) · [第 14 条 · 义务](行为规范001.lean#L101) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 17 条 · 条件权利行使](条文补录901.lean#L493) · [第 18 条 · 义务](行为规范001.lean#L105) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 21 条 · 直接负责事项](条文补录801.lean#L791) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 23 条 · 两项禁止](条文补录601.lean#L1353) · [24](无锡市社会治理促进条例.lean#L70) · [第 25 条 · 义务](行为规范001.lean#L109) · [26](无锡市社会治理促进条例.lean#L92) · [第 27 条 · 义务](行为规范001.lean#L113) · [第 28 条 · 义务](行为规范001.lean#L117) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 30 条 · 并列义务](条文补录401.lean#L1601) · [第 31 条 · 会同办理](条文补录1201.lean#L884) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 34 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L121) · [第 36 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 37 条 · 听取职责核对](条文补录2801.lean#L650) · [第 38 条 · 义务](行为规范001.lean#L125) · [第 39 条 · 义务](行为规范001.lean#L129) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 41 条 · 义务](行为规范001.lean#L133) · [第 42 条 · 分句条件义务](条文补录601.lean#L1366) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 46 条 · 组织开展职责核对](条文补录2801.lean#L663) · [47](无锡市社会治理促进条例.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L1614) · [第 49 条 · 并列义务](条文补录401.lean#L1627) · [第 50 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 51 条 · 并列义务](条文补录401.lean#L1640) · [第 52 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 53 条 · 引导职责核对](条文补录2801.lean#L689) · [第 54 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 55 条 · 擅自行为限制](条文补录1301.lean#L546) · [第 56 条 · 并列两项任务](条文补录1101.lean#L1690) · [第 57 条 · 义务](行为规范001.lean#L137) · [第 58 条 · 层级履行核对](条文补录4701.lean#L448) · [第 59 条 · 义务](行为规范001.lean#L141) · [60](无锡市社会治理促进条例.lean#L39) · [第 61 条 · 义务](行为规范001.lean#L145) · [第 62 条 · 加强工作力度核对](条文补录2801.lean#L702) · [第 63 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 64 条 · 依指定依据办理](条文补录1201.lean#L897) · [第 65 条 · 两项措施逐项核对](条文补录15004.lean#L12) · [第 66 条 · 根据实际情况办理](条文补录1801.lean#L493) · [第 67 条 · 加强工作](条文补录1701.lean#L740) · [第 68 条 · 义务](行为规范001.lean#L149) · [第 69 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 70 条 · 义务](行为规范001.lean#L153) · [第 71 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 72 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 73 条 · 义务](行为规范001.lean#L157) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 75 条 · 何时开始施行](条文补录14201.lean#L507) |
| [无锡市社区戒毒康复条例](原文/无锡市社区戒毒康复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 4 条 · 办理程度核对](条文补录2501.lean#L442) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 8 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [9](无锡市社区戒毒康复条例.lean#L11) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 11 条 · 义务](行为规范002.lean#L676) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 13 条 · 首项明确行为的选择办理](条文补录18401.lean#L96) · [第 14 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 17 条 · 期限余量](数值规则.lean#L627) · [第 18 条 · 阶段义务](条文补录501.lean#L639) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 20 条 · 义务](行为规范002.lean#L680) · [第 21 条 · 义务](行为规范002.lean#L684) · [第 22 条 · 及时办理](条文补录1201.lean#L910) · [第 23 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 24 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 25 条 · 条件义务](条文补录401.lean#L1653) · [第 26 条 · 义务](行为规范002.lean#L688) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 30 条 · 并列行动分别核对](条文补录6001.lean#L175) · [31](无锡市社区戒毒康复条例.lean#L33) · [第 32 条 · 义务](行为规范002.lean#L692) · [第 33 条 · 义务](行为规范002.lean#L696) · [第 34 条 · 义务](行为规范002.lean#L700) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 36 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 37 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 38 条 · 任一情形](条文补录002.lean#L221) · [第 39 条 · 何时开始施行](条文补录14401.lean#L28) |
| [无锡市禁止燃放烟花爆竹条例](原文/无锡市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5) | 16 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [2](无锡市禁止燃放烟花爆竹条例.lean#L39) · [第 3 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 4 条 · 直接负责事项](条文补录801.lean#L821) · [5](无锡市禁止燃放烟花爆竹条例.lean#L11) · [第 6 条 · 明示的遵守事项与依据](条文补录25501.lean#L57) · [7](无锡市禁止燃放烟花爆竹条例.lean#L58) · [第 8 条 · 分项义务](条文补录301.lean#L1504) · [9](无锡市禁止燃放烟花爆竹条例.lean#L84) · [第 10 条 · 分句条件义务](条文补录601.lean#L1392) · [第 11 条 · 法律法规转致](条文补录1001.lean#L1040) · [第 12 条 · 罚款区间](数值规则.lean#L641) · [第 13 条 · 罚款区间](条文补录002.lean#L237) · [第 14 条 · 首项明确行为的行使权利](条文补录18401.lean#L113) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 16 条 · 何时开始施行](条文补录14401.lean#L42) |
| [无锡市科技创新促进条例](原文/无锡市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 4 条 · 并列四项任务](条文补录1101.lean#L1703) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 6 条 · 义务](行为规范001.lean#L164) · [第 7 条 · 直接负责事项](条文补录801.lean#L836) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 9 条 · 义务](行为规范001.lean#L168) · [第 10 条 · 基金或专项资金的设立记录](条文补录12001.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L922) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L935) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 18 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1716) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 21 条 · 义务](行为规范001.lean#L172) · [22](无锡市科技创新促进条例.lean#L11) · [23](无锡市科技创新促进条例.lean#L56) · [24](无锡市科技创新促进条例.lean#L31) · [第 25 条 · 主体许可行为](条文补录901.lean#L506) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1729) · [第 29 条 · 并列依据核对](条文补录2301.lean#L516) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1742) · [第 31 条 · 支持事项](条文补录1501.lean#L1118) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1755) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 36 条 · 阶段义务](条文补录501.lean#L652) · [第 37 条 · 支持事项](条文补录1501.lean#L1146) · [第 38 条 · 健全或完善事项](条文补录1601.lean#L948) · [第 39 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 40 条 · 并列三项任务](条文补录1101.lean#L1768) · [第 41 条 · 义务](行为规范001.lean#L176) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1781) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 44 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L259) · [第 45 条 · 加强工作](条文补录1701.lean#L753) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 47 条 · 支持事项](条文补录1501.lean#L1160) · [第 48 条 · 并列两项任务](条文补录1101.lean#L1794) · [第 49 条 · 并列三项任务](条文补录1101.lean#L1807) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 51 条 · 会同办理](条文补录1201.lean#L923) · [第 52 条 · 支持事项](条文补录1501.lean#L1174) · [第 53 条 · 支持事项](条文补录1501.lean#L1188) · [第 54 条 · 并列三项任务](条文补录1101.lean#L1820) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 56 条 · 并列五项任务](条文补录1102.lean#L13) · [第 57 条 · 层级履行核对](条文补录4701.lean#L463) · [第 58 条 · 并列三项任务](条文补录1102.lean#L26) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 60 条 · 根据实际情况办理](条文补录1801.lean#L519) · [第 61 条 · 支持事项](条文补录1501.lean#L1202) · [第 62 条 · 支持事项](条文补录1501.lean#L1216) · [第 63 条 · 层级履行核对](条文补录4701.lean#L478) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 65 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 66 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 67 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 68 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 69 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 70 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 71 条 · 层级履行核对](条文补录4701.lean#L493) · [第 72 条 · 义务](行为规范001.lean#L180) · [第 73 条 · 义务](行为规范001.lean#L184) · [第 74 条 · 何时开始施行](条文补录14201.lean#L521) |
| [无锡市精神卫生条例](原文/无锡市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录301.lean#L1524) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1000) · [第 5 条 · 职责分工事项](条文补录801.lean#L851) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L1013) · [第 8 条 · 组织开展活动](条文补录1701.lean#L766) · [第 9 条 · 层级履行核对](条文补录4701.lean#L508) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L72) · [第 11 条 · 层级履行核对](条文补录4701.lean#L523) · [第 12 条 · 义务](行为规范002.lean#L707) · [第 13 条 · 义务](行为规范002.lean#L711) · [第 14 条 · 义务](行为规范002.lean#L715) · [第 15 条 · 义务](行为规范002.lean#L719) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 17 条 · 义务](行为规范002.lean#L723) · [第 18 条 · 全部条件](条文补录002.lean#L250) · [第 19 条 · 分项义务](条文补录301.lean#L1540) · [第 20 条 · 义务](行为规范002.lean#L727) · [第 21 条 · 并列原则核对](条文补录1401.lean#L546) · [第 22 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 23 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 24 条 · 条件义务](条文补录401.lean#L1666) · [第 25 条 · 主体许可行为](条文补录901.lean#L519) · [第 26 条 · 条件义务](条文补录401.lean#L1679) · [第 27 条 · 义务](行为规范002.lean#L731) · [第 28 条 · 义务](行为规范002.lean#L735) · [29](无锡市精神卫生条例.lean#L11) · [第 30 条 · 并列三项任务](条文补录1102.lean#L39) · [第 31 条 · 义务](行为规范002.lean#L739) · [第 32 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L164) · [第 33 条 · 组织职责核对](条文补录2801.lean#L715) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L1026) · [第 36 条 · 并列三项任务](条文补录1102.lean#L52) · [第 37 条 · 并列四项任务](条文补录1102.lean#L65) · [第 38 条 · 层级履行核对](条文补录4701.lean#L538) · [第 39 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 40 条 · 前件合读与选择办理](条文补录15301.lean#L1073) · [41](无锡市精神卫生条例.lean#L27) · [第 42 条 · 法律法规转致](条文补录1001.lean#L1066) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 45 条 · 何时开始施行](条文补录002.lean#L267) |
| [无锡市职业教育条例](原文/无锡市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 6 条 · 直接负责事项](条文补录801.lean#L866) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L87) · [第 10 条 · 义务](行为规范002.lean#L746) · [第 11 条 · 支持事项](条文补录1501.lean#L1286) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 13 条 · 支持事项](条文补录1501.lean#L1300) · [第 14 条 · 可选行为记录](条文补录9901.lean#L126) · [第 15 条 · 义务](行为规范002.lean#L750) · [第 16 条 · 义务](行为规范002.lean#L754) · [第 17 条 · 支持事项](条文补录1501.lean#L1314) · [第 18 条 · 义务](行为规范002.lean#L758) · [第 19 条 · 并列两项任务](条文补录1102.lean#L78) · [第 20 条 · 加强工作](条文补录1701.lean#L779) · [第 21 条 · 义务](行为规范002.lean#L762) · [第 22 条 · 并列三项任务](条文补录1102.lean#L91) · [第 23 条 · 支持职责核对](条文补录2801.lean#L728) · [第 24 条 · 层级履行核对](条文补录4701.lean#L553) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [27](无锡市职业教育条例.lean#L11) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1328) · [29](无锡市职业教育条例.lean#L27) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 31 条 · 各级职责](条文补录701.lean#L170) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 33 条 · 义务](行为规范002.lean#L766) · [第 34 条 · 义务](行为规范002.lean#L770) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 38 条 · 并列义务](条文补录401.lean#L1692) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 43 条 · 层级履行核对](条文补录4701.lean#L568) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L1078) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 48 条 · 何时开始施行](条文补录002.lean#L280) |
| [无锡市蔬菜基地条例](原文/无锡市蔬菜基地条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 4 条 · 义务](行为规范002.lean#L777) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 7 条 · 义务](行为规范002.lean#L781) · [第 8 条 · 并列义务](条文补录401.lean#L1705) · [第 9 条 · 义务](行为规范002.lean#L785) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 11 条 · 义务](行为规范002.lean#L789) · [第 12 条 · 各级职责](条文补录701.lean#L183) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 14 条 · 义务](行为规范002.lean#L793) · [第 15 条 · 义务](行为规范002.lean#L797) · [第 16 条 · 义务](行为规范002.lean#L801) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 19 条 · 义务限定核对·实施方](条文补录10001.lean#L75) · [第 20 条 · 义务](行为规范002.lean#L805) · [第 21 条 · 明确事项核对](条文补录3001.lean#L103) · [第 22 条 · 禁止行为](条文补录002.lean#L293) · [第 23 条 · 禁止](行为规范002.lean#L809) · [24](无锡市蔬菜基地条例.lean#L11) · [第 25 条 · 办理程度核对](条文补录2501.lean#L455) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [28](无锡市蔬菜基地条例.lean#L25) · [第 29 条 · 并列义务](条文补录401.lean#L1718) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 31 条 · 罚款区间](条文补录002.lean#L311) · [第 32 条 · 罚款区间](条文补录002.lean#L324) · [第 33 条 · 罚款区间](条文补录002.lean#L337) · [第 34 条 · 罚款区间](数值规则.lean#L654) · [第 35 条 · 法律法规转致](条文补录1001.lean#L1118) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 37 条 · 何时开始施行](条文补录14201.lean#L535) |
| [无锡市蠡湖景区条例](原文/无锡市蠡湖景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 3 条 · 并列原则核对](条文补录1401.lean#L559) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 5 条 · 分项义务](条文补录301.lean#L1562) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 7 条 · 会同办理](条文补录1201.lean#L962) · [第 8 条 · 明确事项核对](条文补录3001.lean#L116) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 10 条 · 登记备案要求](条文补录2401.lean#L180) · [第 11 条 · 并列行为核对](条文补录2301.lean#L530) · [第 12 条 · 条件禁止](条文补录401.lean#L1731) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1405) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 15 条 · 义务](行为规范002.lean#L816) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 17 条 · 义务](行为规范002.lean#L820) · [18](无锡市蠡湖景区条例.lean#L11) · [第 19 条 · 义务](行为规范002.lean#L824) · [20](无锡市蠡湖景区条例.lean#L31) · [第 21 条 · 分项禁止](条文补录301.lean#L1584) · [第 22 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 23 条 · 义务](行为规范002.lean#L828) · [第 24 条 · 明示途径核对](条文补录2701.lean#L428) · [第 25 条 · 义务](行为规范002.lean#L832) · [第 26 条 · 及时办理](条文补录1201.lean#L975) · [第 27 条 · 义务](行为规范002.lean#L836) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 31 条 · 罚款区间](数值规则.lean#L667) · [第 32 条 · 任一情形](条文补录002.lean#L350) · [第 33 条 · 同版引款前件](条文补录10201.lean#L30) · [第 34 条 · 法律法规转致](条文补录1001.lean#L1144) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1157) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 37 条 · 何时开始施行](条文补录14201.lean#L549) |
| [无锡市车联网发展促进条例](原文/无锡市车联网发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L1609) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 义务](行为规范001.lean#L191) · [第 5 条 · 直接负责事项](条文补录801.lean#L881) · [第 6 条 · 义务](行为规范001.lean#L195) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 8 条 · 义务](行为规范001.lean#L199) · [第 9 条 · 义务](行为规范001.lean#L203) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L468) · [第 11 条 · 推进职责核对](条文补录2801.lean#L741) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1217) · [15](无锡市车联网发展促进条例.lean#L11) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 18 条 · 制定编制主体](条文补录2201.lean#L311) · [第 19 条 · 支持事项](条文补录1501.lean#L1370) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 21 条 · 并列三项任务](条文补录1102.lean#L104) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 24 条 · 并列三项任务](条文补录1102.lean#L117) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1398) · [27](无锡市车联网发展促进条例.lean#L63) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 29 条 · 并列三项任务](条文补录1102.lean#L130) · [第 30 条 · 义务](行为规范001.lean#L207) · [第 31 条 · 明确事项核对](条文补录3001.lean#L129) · [第 32 条 · 并列三项任务](条文补录1102.lean#L143) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 34 条 · 并列两项任务](条文补录1102.lean#L156) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 36 条 · 义务](行为规范001.lean#L211) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 40 条 · 义务](行为规范001.lean#L215) · [第 41 条 · 规定要求核对](条文补录1401.lean#L572) · [第 42 条 · 并列行为核对](条文补录2301.lean#L544) · [43](无锡市车联网发展促进条例.lean#L26) · [第 44 条 · 义务](行为规范001.lean#L219) · [第 45 条 · 并列三项任务](条文补录1102.lean#L169) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L754) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1426) · [第 48 条 · 义务](行为规范001.lean#L223) · [第 49 条 · 义务](行为规范001.lean#L227) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 52 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 53 条 · 两项措施逐项核对](条文补录10401.lean#L183) · [第 54 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 55 条 · 何时开始施行](条文补录14201.lean#L563) |
| [无锡市轨道交通条例](原文/无锡市轨道交通条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191547.shtml) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L43) · [第 2 条 · 地域和事项](条文补录48101.lean#L71) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录48101.lean#L98) · [第 4 条 · 并列原则核对](条文补录48101.lean#L128) · [第 5 条 · 直接负责事项](条文补录48101.lean#L151) · [第 6 条 · 职责主体与前置条件](条文补录48101.lean#L172) · [第 7 条 · 政策表述与事项](条文补录48101.lean#L206) · [第 8 条 · 普遍义务](条文补录48101.lean#L233) · [第 9 条 · 同案两步履行核对](条文补录48101.lean#L255) · [第 10 条 · 分句条件义务](条文补录48101.lean#L283) · [第 11 条 · 同一事项的主体范围与履行义务](条文补录48101.lean#L345) · [第 12 条 · 前件与履行记录](条文补录48101.lean#L373) · [第 13 条 · 纳入或列入事项](条文补录48101.lean#L402) · [第 14 条 · 规定要求核对](条文补录48101.lean#L427) · [第 15 条 · 同一记录办理事项核对](条文补录48101.lean#L450) · [第 16 条 · 触发事实下的义务记录](条文补录48101.lean#L478) · [第 17 条 · 前件合读与履行义务](条文补录48101.lean#L505) · [第 18 条 · 应为事项正反记录核对](条文补录48101.lean#L534) · [第 19 条 · 分项义务](条文补录48101.lean#L567) · [第 20 条 · 分句条件义务](条文补录48101.lean#L296) · [第 21 条 · 行动与明示依据核对](条文补录48101.lean#L622) · [第 22 条 · 分句条件义务](条文补录48101.lean#L309) · [第 23 条 · 事项及完整规范内容核对·履行义务](条文补录48101.lean#L645) · [第 24 条 · 首项核对办理要求](条文补录48101.lean#L674) · [第 25 条 · 分项核对（禁烧事项）](条文补录48101.lean#L701) · [第 26 条 · 单独分句中的履行义务](条文补录48101.lean#L732) · [第 27 条 · 指定事件之后的办理记录](条文补录48101.lean#L759) · [第 28 条 · 对字限定与同案行为核对](条文补录48101.lean#L785) · [第 29 条 · 条件义务](条文补录48101.lean#L814) · [第 30 条 · 会同办理](条文补录48101.lean#L891) · [第 31 条 · 分项义务](条文补录48101.lean#L586) · [第 32 条 · 条件义务](条文补录48101.lean#L827) · [第 33 条 · 分项核对（报告义务）](条文补录48101.lean#L910) · [第 34 条 · 分句条件义务](条文补录48101.lean#L322) · [第 35 条 · 义务限定核对·依据或标准](条文补录48101.lean#L940) · [第 36 条 · 分项禁止](条文补录48101.lean#L974) · [37](无锡市轨道交通条例.lean#L11) · [38](无锡市轨道交通条例.lean#L28) · [第 39 条 · 禁止行为](条文补录48101.lean#L1006) · [第 40 条 · 分项核对（乘车秩序）](条文补录48101.lean#L1052) · [第 41 条 · 禁止行为](条文补录48101.lean#L1026) · [第 42 条 · 单独分句中的禁止行为](条文补录48101.lean#L1079) · [第 43 条 · 条件下的义务与禁止](条文补录48101.lean#L1110) · [第 44 条 · 并列两项任务](条文补录48101.lean#L1135) · [第 45 条 · 条件义务](条文补录48101.lean#L840) · [第 46 条 · 前件合读与选择办理](条文补录48101.lean#L1158) · [第 47 条 · 立即办理](条文补录48101.lean#L1188) · [第 48 条 · 条件义务](条文补录48101.lean#L853) · [第 49 条 · 同案履行及禁止核对](条文补录48101.lean#L1210) · [第 50 条 · 条件义务](条文补录48101.lean#L866) · [第 51 条 · 法律法规转致](条文补录48101.lean#L1237) · [第 52 条 · 任一情形](条文补录48101.lean#L1262) · [第 53 条 · 任一情形](条文补录48101.lean#L1280) · [第 54 条 · 任一情形](条文补录48101.lean#L1296) · [第 55 条 · 罚款上限](条文补录48101.lean#L1344) · [第 56 条 · 任一情形](条文补录48101.lean#L1313) · [第 57 条 · 罚款区间](条文补录48101.lean#L1370) · [第 58 条 · 分句明示条件·完整前件与指定办理分支](条文补录48101.lean#L1412) · [第 59 条 · 条件权利行使](条文补录48101.lean#L1440) · [第 60 条 · 罚款区间](条文补录48101.lean#L1383) · [第 61 条 · 追责前提及认定核对](条文补录48101.lean#L1463) · [第 62 条 · 参照执行与事项核对](条文补录48101.lean#L1491) · [第 63 条 · 何时开始施行](条文补录48101.lean#L1517) |
| [无锡市锡剧保护传承条例](原文/无锡市锡剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录301.lean#L1625) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [4](无锡市锡剧保护传承条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L792) · [第 6 条 · 义务](行为规范002.lean#L843) · [第 7 条 · 并列原则分项复核](条文补录5901.lean#L281) · [第 8 条 · 义务](行为规范002.lean#L847) · [第 9 条 · 义务](行为规范002.lean#L851) · [第 10 条 · 义务](行为规范002.lean#L855) · [第 11 条 · 义务](行为规范002.lean#L859) · [第 12 条 · 并列两项任务](条文补录1102.lean#L182) · [第 13 条 · 并列三项任务](条文补录1102.lean#L195) · [第 14 条 · 支持职责核对](条文补录2801.lean#L767) · [第 15 条 · 义务](行为规范002.lean#L863) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L1104) · [第 17 条 · 并列六项任务](条文补录1102.lean#L208) · [第 18 条 · 层级履行核对](条文补录4701.lean#L583) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 20 条 · 加强工作](条文补录1701.lean#L805) · [21](无锡市锡剧保护传承条例.lean#L70) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1454) · [23](无锡市锡剧保护传承条例.lean#L38) · [第 24 条 · 义务](行为规范002.lean#L867) · [第 25 条 · 何时开始施行](条文补录002.lean#L366) |
| [无锡市预防职务犯罪条例](原文/无锡市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L86) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L205) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 9 条 · 义务](行为规范002.lean#L874) · [第 10 条 · 并列义务](条文补录401.lean#L1744) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 12 条 · 义务](行为规范002.lean#L878) · [第 13 条 · 义务](行为规范002.lean#L882) · [第 14 条 · 并列两项任务](条文补录1102.lean#L221) · [第 15 条 · 义务](行为规范002.lean#L886) · [第 16 条 · 禁止](行为规范002.lean#L890) · [17](无锡市预防职务犯罪条例.lean#L11) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L1143) · [第 19 条 · 义务](行为规范002.lean#L894) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 21 条 · 可选会同办理环节](条文补录7501.lean#L41) · [第 22 条 · 加强工作](条文补录1701.lean#L818) · [23](无锡市预防职务犯罪条例.lean#L27) · [第 24 条 · 义务](行为规范002.lean#L898) · [第 25 条 · 并列行为核对](条文补录2301.lean#L558) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L209) · [第 28 条 · 何时开始施行](条文补录002.lean#L379) |
| [无锡市养老机构条例](原文/无锡市养老机构条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b8ce7c006f) | 待核 | [原文第 27 行](原文/无锡市养老机构条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L8) |
| [无锡市历史文化遗产保护条例](原文/无锡市历史文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4416e0524) | 待核 | [原文第 46 行](原文/无锡市历史文化遗产保护条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L28) |
