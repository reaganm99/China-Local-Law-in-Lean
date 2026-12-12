# 宁夏回族自治区地方性法规

[返回宁夏回族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **194 件**。其中 181 件合计 **7,856 条**，13 件条数待核。已开始 17 件，含 114 条规则和 2 条施行日。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宁夏回族自治区专业技术人员继续教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5)

索引公布日 2001-07-20，施行日 2001-10-01。

> 第七条　专业技术人员接受继续教育，应当履行下列义务：
> （一）遵守继续教育有关法律、法规；
> （二）服从所在单位的安排，完成学习任务；
> （三）接受继续教育后应当返回原单位工作，但与单位另有约定的除外。

[第 7 条 · 专业技术人员接受继续教育期间及结束后的义务 · 查看 Lean 形式化](宁夏回族自治区专业技术人员继续教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业技术人员接受继续教育期间及结束后的义务。须遵守有关法律法规、服从单位安排并完成学习任务。结束后须回原单位工作，另有约定的除外。 -/
def article7Duties (obeysLaw followsArrangement completesStudy returned hasAgreement : Bool) : Bool :=
  obeysLaw && followsArrangement && completesStudy && (returned || hasAgreement)

theorem article7_agreement_exception (obeysLaw followsArrangement completesStudy returned : Bool) :
    article7Duties obeysLaw followsArrangement completesStudy returned true =
      (obeysLaw && followsArrangement && completesStudy) := by
  simp [article7Duties]

example : article7Duties true true true false true = true := by decide
example : article7Duties true true true false false = false := by decide
example : article7Duties true true false true true = false := by decide
```

</details>

> 第十三条　继续教育可以采取下列形式：
> （一）参加高等院校、科研院所、学术团体和继续教育培训机构、基地举办的进修班、研修班和培训班；
> （二）到教学、科研、生产单位学习；
> （三）参加国内外学术会议、学术讲座；
> （四）出国进修；
> （五）参加相近专业高一层次的学历教育或者第二学历教育；
> （六）有计划、有组织、有考核的自学；
> （七）其他形式的继续教育活动。

[第 13 条 · 继续教育可采用的形式 · 查看 Lean 形式化](宁夏回族自治区专业技术人员继续教育条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 继续教育可采用的形式。列举形式中的自学须有计划、有组织、有考核，另设其他继续教育活动的类别。 -/
inductive Article13Format where
  | organizedCourse
  | workplaceStudy
  | academicEvent
  | studyAbroad
  | degreeEducation
  | selfStudy (planned organized assessed : Bool)
  | otherContinuingEducation

def article13FormatAllowed : Article13Format → Bool
  | .selfStudy planned organized assessed => planned && organized && assessed
  | _ => true

theorem article13_self_study_requires_assessment (planned organized : Bool) :
    article13FormatAllowed (.selfStudy planned organized false) = false := by
  simp [article13FormatAllowed]

example : article13FormatAllowed (.selfStudy true true true) = true := by decide
example : article13FormatAllowed (.selfStudy false true true) = false := by decide
```

</details>

### [宁夏回族自治区人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24)

2021年11月30日第八次修正。

> 第三十八条　符合法律、法规规定，办理婚姻登记、生育子女的夫妻，享受下列福利待遇：
> （一）享受十天婚假，参加婚检的，增加三天婚假；
> （二）女方除享受国家规定的产假外，增加六十天产假；
> （三）男方享受二十五天护理假；
> （四）在子女零至三周岁期间，每年给予夫妻双方各十天育儿假。
> 婚假、产假、护理假和育儿假期间工资福利待遇不变。

[第 38 条 · 第一款第一项 · 查看 Lean 形式化](宁夏回族自治区人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def marriageDays (checked : Bool) : Nat :=
  10 + if checked then 3 else 0

theorem aboveTen (checked : Bool) :
    10 < marriageDays checked ↔ checked = true ∧ marriageDays checked = 13 := by
  cases checked <;> decide

example : marriageDays false = 10 := by decide
example : marriageDays true = 13 := by decide
```

</details>

### [宁夏回族自治区劳动合同条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93)

索引公布日 2005-03-25。

> 第十二条　订立劳动合同，用人单位的法定代表人、负责人或者其委托代理人应当与劳动者在劳动合同文本上签字或者盖章并注明日期，一式两份，用人单位和劳动者各执一份。
> 劳动合同当事人可以约定劳动合同的起始时间，未约定起始时间的，以当事人签字或者盖章的时间为准；当事人签字或者盖章时间不一致的，以最后一方签字或者盖章的时间为准。
> 劳动合同示范文本由自治区劳动保障行政部门制定，并向社会公布。

[第 12 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区劳动合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。有约定的按约定确定起始时间；无约定的按最后一方签字或者盖章的时间确定。 -/
def contractStartDate (agreed : Option Nat) (employerSigned workerSigned : Nat) : Nat :=
  agreed.getD (max employerSigned workerSigned)

theorem laterWorkerSignatureControls (employerSigned workerSigned : Nat)
    (later : employerSigned ≤ workerSigned) :
    contractStartDate none employerSigned workerSigned = workerSigned := by
  simpa [contractStartDate] using Nat.max_eq_right later

example : contractStartDate (some 15) 3 5 = 15 := by decide
example : contractStartDate none 3 5 ≠ 3 := by decide
```

</details>

> 第十七条　劳动合同当事人可以对由用人单位出资招用、培训或者提供其他特殊待遇的劳动者的服务期作出约定。但约定的服务期限不得超过劳动合同期。

[第 17 条 · 服务期约定 · 查看 Lean 形式化](宁夏回族自治区劳动合同条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务期约定。由用人单位出资招用、培训或者提供其他特殊待遇的劳动者可以约定服务期，约定服务期不得超过劳动合同期。 -/
def serviceTermPermitted (fundedRecruitment fundedTraining specialTreatment : Bool)
    (serviceTerm contractTerm : Nat) : Prop :=
  (fundedRecruitment = true ∨ fundedTraining = true ∨ specialTreatment = true) ∧
    serviceTerm ≤ contractTerm

theorem fundingDoesNotExtendContractTerm (serviceTerm contractTerm : Nat)
    (tooLong : contractTerm < serviceTerm) :
    ¬ serviceTermPermitted false true false serviceTerm contractTerm := by
  intro permitted
  exact Nat.not_le_of_lt tooLong permitted.2

example : serviceTermPermitted false true false 12 12 := by unfold serviceTermPermitted; decide
example : ¬ serviceTermPermitted false false false 6 12 := by unfold serviceTermPermitted; decide
```

</details>

### [宁夏回族自治区厂务公开条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b)

索引公布日 2006-07-21。

> 第九条　厂务公开的基本形式是职工大会或者职工代表大会。在职工大会或者职工代表大会闭会期间，可以通过职工代表团（组）长联席会、厂情发布会、情况通报会等形式公开。
> 企业应当设立固定的厂务公开栏，及时公布应当公开的事项，公布的时间不得少于十五日。
> 厂务公开的一般性和临时性事项可以通过内部信息网络、广播、电视、内部报刊、墙报等形式进行。

[第 9 条 · 企业在固定厂务公开栏公布应当公开的事项 · 查看 Lean 形式化](宁夏回族自治区厂务公开条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业在固定厂务公开栏公布应当公开的事项。企业须在固定厂务公开栏及时公布应当公开的事项，公布时间至少十五日。 -/
def noticeBoardPostingCompliant (fixedBoard timely : Bool) (days : Nat) : Prop :=
  fixedBoard = true ∧ timely = true ∧ 15 ≤ days

theorem noticeBoardCompliancePreservedByLongerPosting
    (fixedBoard timely : Bool) (days longer : Nat)
    (compliant : noticeBoardPostingCompliant fixedBoard timely days)
    (extended : days ≤ longer) :
    noticeBoardPostingCompliant fixedBoard timely longer :=
  ⟨compliant.1, compliant.2.1, Nat.le_trans compliant.2.2 extended⟩

example : noticeBoardPostingCompliant true true 15 := by
  unfold noticeBoardPostingCompliant
  decide
example : ¬ noticeBoardPostingCompliant true true 14 := by
  unfold noticeBoardPostingCompliant
  decide
```

</details>

> 第十条　企业的工会应当采取多种形式组织职工对本单位厂务公开工作情况进行经常性监督，并将职工的意见和建议及时反馈给单位厂务公开工作机构。
> 企业的厂务公开工作机构对工会反馈的意见和建议，应当在三十日内给予答复或者说明，对需要整改的事项提出整改措施。

[第 10 条 · 企业厂务公开工作机构处理工会反馈的意见和建议 · 查看 Lean 形式化](宁夏回族自治区厂务公开条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业厂务公开工作机构处理工会反馈的意见和建议。机构应在三十日内答复或者说明，对需要整改的事项提出整改措施。 -/
def unionFeedbackHandled (days : Nat) (answered explained needsRemediation proposedMeasures : Bool) : Prop :=
  days ≤ 30 ∧ (answered = true ∨ explained = true) ∧
    (needsRemediation = true → proposedMeasures = true)

theorem requiredRemediationCannotBeOmitted (days : Nat) (answered explained : Bool) :
    ¬ unionFeedbackHandled days answered explained true false := by
  intro handled
  have impossible : false = true := handled.2.2 rfl
  cases impossible

example : unionFeedbackHandled 30 false true true true := by
  unfold unionFeedbackHandled
  decide
example : ¬ unionFeedbackHandled 30 true false true false := by
  unfold unionFeedbackHandled
  decide
example : ¬ unionFeedbackHandled 31 true false false false := by
  unfold unionFeedbackHandled
  decide
```

</details>

### [宁夏回族自治区反不正当竞争条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a)

索引公布日 2012-03-29。

> 第八条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。
> 有下列情形之一的，不属于不正当竞争行为：
> （一）销售鲜活商品；
> （二）处理有效期限即将到期的商品或者其他积压的商品；
> （三）季节性降价；
> （四）因清偿债务、转产、歇业降价销售商品。

[第 8 条 · 全条 · 查看 Lean 形式化](宁夏回族自治区反不正当竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。以排挤竞争对手为目的且低于成本的销售，若不属于四项例外，即触发本条禁止。 -/
def belowCostSaleProhibited (price cost : Nat) (exclusionPurpose freshGoods
    nearExpiryOrBacklogged seasonal debtConversionOrClosure : Bool) : Prop :=
  price < cost ∧ exclusionPurpose = true ∧ freshGoods = false ∧
    nearExpiryOrBacklogged = false ∧ seasonal = false ∧ debtConversionOrClosure = false

theorem seasonalReductionException (price cost : Nat)
    (exclusionPurpose freshGoods nearExpiryOrBacklogged debtConversionOrClosure : Bool) :
    ¬ belowCostSaleProhibited price cost exclusionPurpose freshGoods
      nearExpiryOrBacklogged true debtConversionOrClosure := by
  simp [belowCostSaleProhibited]

example : belowCostSaleProhibited 9 10 true false false false false := by
  unfold belowCostSaleProhibited
  decide

example : ¬ belowCostSaleProhibited 10 10 true false false false false := by
  unfold belowCostSaleProhibited
  decide
```

</details>

> 第二十八条　监督检查部门工作人员在检查不正当竞争行为时，执法人员不得少于两人，并应当向当事人或者有关人员出示检查证件；经营者有商业秘密的，应当为其保密。

[第 28 条 · 全条 · 查看 Lean 形式化](宁夏回族自治区反不正当竞争条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。检查时执法人员至少两人，且应出示检查证件；存在商业秘密时还须保密。 -/
def inspectionCompliant (officers : Nat) (credentialsShown hasTradeSecret
    secrecyPreserved : Bool) : Prop :=
  2 ≤ officers ∧ credentialsShown = true ∧
    (hasTradeSecret = true → secrecyPreserved = true)

theorem oneOfficerInsufficient (credentialsShown hasTradeSecret secrecyPreserved : Bool) :
    ¬ inspectionCompliant 1 credentialsShown hasTradeSecret secrecyPreserved := by
  intro compliant
  have impossible : ¬ (2 ≤ (1 : Nat)) := by decide
  exact impossible compliant.1

example : inspectionCompliant 2 true false false := by
  unfold inspectionCompliant
  decide

example : ¬ inspectionCompliant 2 true true false := by
  unfold inspectionCompliant
  decide
```

</details>

### [宁夏回族自治区发展中医条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da)

索引公布日 2002-03-28，施行日 2002-09-01。

> 第六条　县级以上人民政府卫生行政部门主管本行政区域内的中医工作。
> 自治区、设区的市人民政府卫生行政部门内应当设置中医管理机构。县（市、市辖区）人民政府卫生行政部门应当配备中医专职管理人员。
> 县级以上人民政府计划、财政、人事、劳动和社会保障、教育、科技、药品监督管理等部门，按照职责分工共同做好发展中医工作。

[第 6 条 · 自治区、设区的市和县级人民政府卫生行政部门内部管理配置 · 查看 Lean 形式化](宁夏回族自治区发展中医条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区、设区的市和县级人民政府卫生行政部门内部管理配置。自治区、设区的市设置中医管理机构，县（市、市辖区）配备中医专职管理人员。 -/
inductive AdministrationLevel where
  | autonomousRegion
  | cityWithDistricts
  | countyLevel

def staffingCompliant (level : AdministrationLevel)
    (hasManagementOffice hasDedicatedStaff : Bool) : Bool :=
  match level with
  | .autonomousRegion | .cityWithDistricts => hasManagementOffice
  | .countyLevel => hasDedicatedStaff

theorem regionalAndCityInstitution (hasManagementOffice hasDedicatedStaff : Bool) :
    staffingCompliant .autonomousRegion hasManagementOffice hasDedicatedStaff =
      staffingCompliant .cityWithDistricts hasManagementOffice hasDedicatedStaff := by
  rfl

example : staffingCompliant .countyLevel false true = true := by decide
example : staffingCompliant .cityWithDistricts false true = false := by decide
```

</details>

> 第十三条　各级人民政府卫生行政部门和财政部门应当加强中医经费的管理。中医事业费和中医专项经费实行专款专用，不得挪用、克扣、截留。

[第 13 条 · 中医事业费与中医专项经费的用途管理 · 查看 Lean 形式化](宁夏回族自治区发展中医条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中医事业费与中医专项经费的用途管理。两类经费均须专款专用，并禁止挪用、克扣和截留。 -/
inductive TcmFunds where
  | operating
  | special

def fundsUseCompliant (_funds : TcmFunds)
    (earmarked diverted deducted withheld : Bool) : Bool :=
  earmarked && !diverted && !deducted && !withheld

theorem withholdingFailsEarmarking (funds : TcmFunds)
    (earmarked diverted deducted : Bool) :
    fundsUseCompliant funds earmarked diverted deducted true = false := by
  cases earmarked <;> cases diverted <;> cases deducted <;> rfl

example : fundsUseCompliant .operating true false false false = true := by decide
example : fundsUseCompliant .special true false true false = false := by decide
```

</details>

### [宁夏回族自治区司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4)

索引公布日 2023-09-23，施行日 2023-11-01。

> 第十三条　司法鉴定许可证件自颁发之日起五年内有效。有效期届满需要延续的，司法鉴定机构、司法鉴定人应当在届满三十日前提出延续申请。
> 司法鉴定许可证件的登记事项发生变化的，司法鉴定机构、司法鉴定人应当及时提出变更申请。
> 司法鉴定许可证件延续、变更的，执行本条例第九条、第十条、第十二条的规定。

[第 13 条 · 第一款续期申请期限、第二款登记事项变更 · 查看 Lean 形式化](宁夏回族自治区司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款续期申请期限、第二款登记事项变更。以申请日距有效期届满的天数表示续期申请期限；登记事项变化触发及时提出变更申请的要求。 -/
def article13ApplicationDuties
    (needsRenewal registrationChanged timelyChangeApplication : Bool)
    (daysBeforeExpiry : Nat) : Prop :=
  (needsRenewal = true → 30 ≤ daysBeforeExpiry) ∧
    (registrationChanged = true → timelyChangeApplication = true)

theorem article13_renewal_and_change (timelyChangeApplication : Bool)
    (daysBeforeExpiry : Nat) :
    article13ApplicationDuties true true timelyChangeApplication daysBeforeExpiry ↔
      30 ≤ daysBeforeExpiry ∧ timelyChangeApplication = true := by
  simp [article13ApplicationDuties]

example : article13ApplicationDuties true true true 30 := by
  unfold article13ApplicationDuties
  decide

example : ¬ article13ApplicationDuties true true true 29 := by
  unfold article13ApplicationDuties
  decide

example : ¬ article13ApplicationDuties false true false 0 := by
  unfold article13ApplicationDuties
  decide
```

</details>

> 第三十六条　自治区人民政府司法行政部门按年度编制司法鉴定机构、司法鉴定人名册并予以公告，名册实行动态管理。
> 对增加、依法注销或者撤销登记的司法鉴定机构、司法鉴定人，应当及时更新电子名册并向社会公告。

[第 36 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区司法鉴定管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。增加、依法注销或撤销登记时，及时更新电子名册并向社会公告。 -/
def article36RosterDuties
    (added lawfullyCancelled revoked timelyUpdated publiclyAnnounced : Bool) : Prop :=
  (added = true ∨ lawfullyCancelled = true ∨ revoked = true) →
    timelyUpdated = true ∧ publiclyAnnounced = true

theorem article36_cancellation_requires_update_and_notice
    (added revoked timelyUpdated publiclyAnnounced : Bool) :
    article36RosterDuties added true revoked timelyUpdated publiclyAnnounced ↔
      timelyUpdated = true ∧ publiclyAnnounced = true := by
  simp [article36RosterDuties]

example : article36RosterDuties true false false true true := by
  simp [article36RosterDuties]

example : ¬ article36RosterDuties false false true true false := by
  simp [article36RosterDuties]
```

</details>

### [宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第十三条　规范性文件应当自公布之日起三十日内报送备案。
> 报送备案时，应当一并报送纸质文本和电子文本。
> 制定机关应当将备案报告、政府令或者公告、有关修改或者废止的决定、规范性文件文本以及说明等有关文件（以下简称备案文件）的纸质文本装订成册，一式五份报送备案。
> 电子文本应当通过备案审查信息平台报送。报送的电子文本应当包括全部备案文件，并符合相关格式标准和要求。

[第 13 条 · 规范性文件报送备案 · 查看 Lean 形式化](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规范性文件报送备案。公布之日起三十日内一并报送装订成册的一式五份纸本及通过备案审查信息平台提交的完整合格式电子文本。 -/
def filingSubmissionCompliant (elapsedDays paperCopies : Nat)
    (submittedTogether boundPaperIncludesFilingDocuments
      electronicSentThroughPlatform electronicComplete electronicFormatValid : Prop) : Prop :=
  elapsedDays ≤ 30 ∧ paperCopies = 5 ∧ submittedTogether ∧
    boundPaperIncludesFilingDocuments ∧ electronicSentThroughPlatform ∧
    electronicComplete ∧ electronicFormatValid

theorem filingRequiresDeadlineAndCopyCount
    {elapsedDays paperCopies : Nat}
    {submittedTogether boundPaperIncludesFilingDocuments electronicSentThroughPlatform
      electronicComplete electronicFormatValid : Prop}
    (compliant : filingSubmissionCompliant elapsedDays paperCopies submittedTogether
      boundPaperIncludesFilingDocuments electronicSentThroughPlatform electronicComplete
      electronicFormatValid) :
    elapsedDays ≤ 30 ∧ paperCopies = 5 :=
  ⟨compliant.1, compliant.2.1⟩

example : filingSubmissionCompliant 30 5 True True True True True := by
  unfold filingSubmissionCompliant
  decide
example : ¬ filingSubmissionCompliant 31 5 True True True True True := by
  unfold filingSubmissionCompliant
  decide
example : ¬ filingSubmissionCompliant 30 4 True True True True True := by
  unfold filingSubmissionCompliant
  decide
```

</details>

> 第十四条　备案审查工作机构应当自收到备案文件之日起十日内进行形式审查，对符合法定范围、备案文件齐全、符合格式标准和要求的，予以备案登记并通过备案审查信息平台发送电子回执；对不符合法定范围、备案文件不齐全或者不符合格式标准和要求的，以电子指令形式予以退回并说明理由。
> 因备案文件不齐全或者不符合格式标准和要求被退回的，制定机关应当自收到电子指令之日起十日内重新报送备案。

[第 14 条 · 备案文件形式审查与退回后的重新报送 · 查看 Lean 形式化](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案文件形式审查与退回后的重新报送。法定范围、齐全性与格式要求均通过时予以登记。因文件不齐全或格式不合要求退回时，自收到电子指令起十日内重新报送。 -/
def registrableAfterFormalReview (inScope complete validFormat : Prop) : Prop :=
  inScope ∧ complete ∧ validFormat

def formalReviewResubmissionRequired
    (returnedForIncompleteDocuments returnedForInvalidFormat : Prop) : Prop :=
  returnedForIncompleteDocuments ∨ returnedForInvalidFormat

def resubmissionMeetsDeadline (daysAfterElectronicInstruction : Nat) : Prop :=
  daysAfterElectronicInstruction ≤ 10

theorem scopeOnlyReturnDoesNotTriggerResubmission :
    ¬ formalReviewResubmissionRequired False False := by
  unfold formalReviewResubmissionRequired
  decide

example : registrableAfterFormalReview True True True := by
  unfold registrableAfterFormalReview
  decide
example : ¬ registrableAfterFormalReview True True False := by
  unfold registrableAfterFormalReview
  decide
example : formalReviewResubmissionRequired False True := by
  unfold formalReviewResubmissionRequired
  decide
example : resubmissionMeetsDeadline 10 := by
  unfold resubmissionMeetsDeadline
  decide
example : ¬ resubmissionMeetsDeadline 11 := by
  unfold resubmissionMeetsDeadline
  decide
```

</details>

### [宁夏回族自治区固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第九条　任何单位和个人都有权对造成固体废物污染环境的单位和个人进行投诉、举报。
> 接到投诉、举报的部门应当及时处理并对举报人的相关信息予以保密；举报内容查证属实的，应当按照规定给予奖励。

[第 9 条 · 接报部门的处理、保密与奖励职责 · 查看 Lean 形式化](宁夏回族自治区固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接报部门的处理、保密与奖励职责。接报后应及时处理并保护举报人信息。举报查证属实的还应按规定奖励。 -/
def meetsReportDuties
    (verified timely confidential rewardedAsRequired : Bool) : Bool :=
  timely && confidential && (!verified || rewardedAsRequired)

theorem verifiedReportRequiresReward (timely confidential : Bool) :
    meetsReportDuties true timely confidential false = false := by
  simp [meetsReportDuties]

example : meetsReportDuties false true true false = true := by decide
example : meetsReportDuties true true true true = true := by decide
example : meetsReportDuties true true false true = false := by decide
```

</details>

> 第三十八条　县级以上人民政府应当按照产生者付费原则，建立生活垃圾处理收费制度。
> 县级以上人民政府制定生活垃圾处理收费标准，应当根据本地实际，结合生活垃圾分类情况，体现分类计价、计量收费等差别化管理，充分征求公众意见，并向社会公布。
> 鼓励创新生活垃圾处理收费模式，探索生活垃圾计量收费。

[第 38 条 · 生活垃圾处理收费标准制定要求 · 查看 Lean 形式化](宁夏回族自治区固体废物污染环境防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾处理收费标准制定要求。县级以上人民政府制定收费标准应依本地实际、结合分类、体现差别化管理、充分征求公众意见并公开。 -/
def meetsFeeStandardRequirements
    (reflectsLocalConditions considersSorting differentiatesFees consulted published : Bool) : Bool :=
  reflectsLocalConditions && considersSorting && differentiatesFees && consulted && published

theorem publicationWithoutConsultationFails (localConditions sorting differentiation : Bool) :
    meetsFeeStandardRequirements localConditions sorting differentiation false true = false := by
  simp [meetsFeeStandardRequirements]

example : meetsFeeStandardRequirements true true true true true = true := by decide
example : meetsFeeStandardRequirements true true true true false = false := by decide
```

</details>

### [宁夏回族自治区国土空间规划条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第十六条　国土空间规划报送审批前，组织编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
> 国土空间规划组织编制机关应当在国土空间规划批准后三十日内将国土空间规划向社会公布。法律、行政法规规定不得公开的内容除外。

[第 16 条 · 国土空间规划审批前征求意见和批准后公布 · 查看 Lean 形式化](宁夏回族自治区国土空间规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国土空间规划审批前征求意见和批准后公布。报批前公告规划草案并征求专家和公众意见，公告至少三十日。批准后三十日内向社会公布可公开内容。 -/
def planningPublicationComplies
    (draftAnnounced expertOpinionsSolicited publicOpinionsSolicited : Bool)
    (draftNoticeDays : Nat) (publicationDayForDisclosableContent : Option Nat) : Bool :=
  draftAnnounced && expertOpinionsSolicited && publicOpinionsSolicited &&
    decide (30 ≤ draftNoticeDays) &&
    match publicationDayForDisclosableContent with
    | some day => decide (day ≤ 30)
    | none => false

theorem planningPublication_compliesAtThirtyDays :
    planningPublicationComplies true true true 30 (some 30) = true := by decide

example : planningPublicationComplies true true true 31 (some 29) = true := by decide
example : planningPublicationComplies true true true 29 (some 30) = false := by decide
example : planningPublicationComplies true true true 30 (some 31) = false := by decide
```

</details>

> 第五十三条　建设工程竣工验收前，建设单位或者个人应当向设区的市、县（市、区）人民政府自然资源主管部门申请规划核实。设区的市、县（市、区）人民政府自然资源主管部门应当自受理申请之日起十日内对建设工程是否符合规划许可内容进行核实。
> 未经核实或者经核实不符合规划许可内容的，建设单位或者个人不得组织竣工验收。

[第 53 条 · 工程竣工验收前的规划核实 · 查看 Lean 形式化](宁夏回族自治区国土空间规划条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程竣工验收前的规划核实。主管部门应在受理后十日内核实是否符合规划许可。未经核实或者核实不符合许可内容的，建设单位或者个人不得组织竣工验收。 -/
def planningVerificationTimely (daysSinceAcceptance : Nat) : Bool :=
  decide (daysSinceAcceptance ≤ 10)

def completionAcceptanceProhibited (verificationResult : Option Bool) : Bool :=
  verificationResult != some true

theorem completionAcceptanceProhibited_withoutConformingVerification
    (result : Option Bool) (h : result ≠ some true) :
    completionAcceptanceProhibited result = true := by
  cases result with
  | none => decide
  | some conforms =>
    cases conforms with
    | false => decide
    | true => exact False.elim (h rfl)

example : completionAcceptanceProhibited none = true := by decide
example : completionAcceptanceProhibited (some true) = false := by decide
example : planningVerificationTimely 10 = true := by decide
example : planningVerificationTimely 11 = false := by decide
```

</details>

### [宁夏回族自治区土地管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd)

索引公布日 2022-11-04，施行日 2023-01-01。

> 第八条　经依法批准的国土空间规划应当严格执行，任何组织和个人不得擅自修改。因国家重大战略调整、重大项目建设或者行政区划调整等确需修改规划的，经原规划审批机关同意后，按照法定程序进行修改。

[第 8 条 · 经依法批准的国土空间规划的修改 · 查看 Lean 形式化](宁夏回族自治区土地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经依法批准的国土空间规划的修改。确需修改经依法批准的国土空间规划时，应先经原规划审批机关同意，再按法定程序修改。 -/
def article8AmendmentConditions (necessary priorOriginalConsent statutoryProcedure : Bool) : Bool :=
  necessary && priorOriginalConsent && statutoryProcedure

theorem amendment_requires_original_authority_consent (necessary statutoryProcedure : Bool) :
    article8AmendmentConditions necessary false statutoryProcedure = false := by
  simp [article8AmendmentConditions]

example : article8AmendmentConditions true true true = true := by decide
example : article8AmendmentConditions true true false = false := by decide
```

</details>

> 第三十七条　因公共利益需要依法对农民集体所有土地实施征收的，实施征收的人民政府应当发布拟征收土地预公告。
> 征收土地预公告应当包括征收范围、征收目的、开展土地现状调查以及相关工作安排等内容。征收土地预公告应当采用有利于社会公众知晓的方式，在拟征收土地所在的乡（镇）和村、村民小组范围内发布，预公告时间不少于十个工作日。
> 预公告发布后，任何单位和个人不得在拟征地范围内抢栽抢建。违反规定的，对抢栽抢建的部分不予补偿。

[第 37 条 · 集体土地征收预公告的期限、发布与内容 · 查看 Lean 形式化](宁夏回族自治区土地管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体土地征收预公告的期限、发布与内容。征收预公告应列明征收范围、目的、调查和相关安排，以便公众知晓的方式在相关乡镇、村、村民小组范围发布，且不少于十个工作日。 -/
def article37NoticeRequirements (workingDays : Nat)
    (hasRequiredContent publicAccessible township village villagersGroup : Bool) : Prop :=
  10 ≤ workingDays ∧ hasRequiredContent = true ∧ publicAccessible = true ∧
    township = true ∧ village = true ∧ villagersGroup = true

theorem notice_has_minimum_duration (days : Nat) (content access township village group : Bool)
    (h : article37NoticeRequirements days content access township village group) : 10 ≤ days :=
  h.1

example : article37NoticeRequirements 10 true true true true true := by
  unfold article37NoticeRequirements
  decide
example : ¬ article37NoticeRequirements 9 true true true true true := by
  unfold article37NoticeRequirements
  decide
```

</details>

### [宁夏回族自治区土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十二条　自治区人民政府对国家土壤污染风险管控标准中未作规定的项目，可以制定地方土壤污染风险管控标准；对国家土壤污染风险管控标准中已作规定的项目，可以制定严于国家土壤污染风险管控标准的地方土壤污染风险管控标准，并予以公布。

[第 12 条 · 自治区人民政府制定地方土壤污染风险管控标准的条件 · 查看 Lean 形式化](宁夏回族自治区土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区人民政府制定地方土壤污染风险管控标准的条件。国家标准未规定的项目可以制定地方标准，已有国家标准的项目须采用更严格的地方标准并予以公布。 -/
def localSoilStandardCompliant (nationallyRegulated stricterThanNational published : Bool) :
    Bool :=
  !nationallyRegulated || (stricterThanNational && published)

theorem existingNationalStandardRequiresStricterPublishedStandard
    {regulated stricter published : Bool} (national : regulated = true)
    (h : localSoilStandardCompliant regulated stricter published = true) :
    stricter = true ∧ published = true := by
  simpa [localSoilStandardCompliant, national, Bool.and_eq_true] using h

example : localSoilStandardCompliant true true true = true := by decide
example : localSoilStandardCompliant true true false = false := by decide
example : localSoilStandardCompliant true false true = false := by decide
example : localSoilStandardCompliant false false true = true := by decide
```

</details>

> 第十五条　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行环境影响评价。环境影响评价文件应当包括对土壤可能造成的不良影响以及应当采取的相应预防措施等内容。

[第 15 条 · 土地利用规划与可能造成土壤污染的建设项目的环境影响评价 · 查看 Lean 形式化](宁夏回族自治区土壤污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地利用规划与可能造成土壤污染的建设项目的环境影响评价。两类情形均须依法进行环境影响评价，文件应载明土壤可能受到的不良影响和相应预防措施等内容。 -/
def soilAssessmentCompliant (landUsePlan possiblyPollutingConstruction lawfulAssessment
    describesSoilImpacts describesPrevention : Bool) : Bool :=
  !(landUsePlan || possiblyPollutingConstruction) ||
    (lawfulAssessment && describesSoilImpacts && describesPrevention)

theorem triggeredAssessmentRequiresBothSoilDisclosures
    {plan construction assessed impacts prevention : Bool}
    (trigger : (plan || construction) = true)
    (h : soilAssessmentCompliant plan construction assessed impacts prevention = true) :
    assessed = true ∧ impacts = true ∧ prevention = true := by
  unfold soilAssessmentCompliant at h
  rw [trigger] at h
  simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : soilAssessmentCompliant true false true true true = true := by decide
example : soilAssessmentCompliant false true true true false = false := by decide
example : soilAssessmentCompliant false true false true true = false := by decide
```

</details>

### [宁夏回族自治区地方储备粮管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a)

索引公布日 2023-08-02，施行日 2023-10-01。

> 第十一条　自治区人民政府根据国家规定，结合自治区经济社会发展和人口变化情况，确定和调整自治区储备粮规模和品种。自治区发展改革、粮食和储备行政管理部门应当会同财政部门提出自治区储备粮规模、品种和总体布局方案，每三至五年核定一次，报自治区人民政府批准后实施。

[第 11 条 · 自治区储备粮规模、品种和总体布局方案核定实施 · 查看 Lean 形式化](宁夏回族自治区地方储备粮管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区储备粮规模、品种和总体布局方案核定实施。以整年表示核定间隔，三至五年核定一次，须经自治区人民政府批准后实施。 -/
def regionalPlanReview (years : Nat) (governmentApproved : Prop) : Prop :=
  3 ≤ years ∧ years ≤ 5 ∧ governmentApproved

theorem six_year_interval_outside_review_cycle (governmentApproved : Prop) :
    ¬ regionalPlanReview 6 governmentApproved :=
  fun h => (by decide : ¬ (6 ≤ 5)) h.2.1

example : regionalPlanReview 3 True := by simp [regionalPlanReview]

example : ¬ regionalPlanReview 5 False := by simp [regionalPlanReview]
```

</details>

> 第二十八条　储备粮原粮轮换出库后，轮换架空期不得超过四个月；因特殊情况超过四个月的，应当报请县级以上人民政府粮食和储备行政管理部门批准，最多可以延长二个月，延长期内承储主体不享受保管费用补贴。

[第 28 条 · 原粮轮换出库后的架空期及保管费用补贴 · 查看 Lean 形式化](宁夏回族自治区地方储备粮管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原粮轮换出库后的架空期及保管费用补贴。以整月表示架空期，通常不超过四个月。特殊情况经有权粮食和储备行政管理部门批准可延长至六个月，延长期内不享受保管费用补贴。 -/
def rotationVacancyRequirements (months : Nat)
    (special approved extensionSubsidized : Prop) : Prop :=
  months ≤ 4 ∨
    (4 < months ∧ months ≤ 6 ∧ special ∧ approved ∧ ¬ extensionSubsidized)

theorem extended_vacancy_conditions (months : Nat) (special approved extensionSubsidized : Prop)
    (extended : 4 < months)
    (h : rotationVacancyRequirements months special approved extensionSubsidized) :
    months ≤ 6 ∧ special ∧ approved ∧ ¬ extensionSubsidized :=
  h.elim (fun within => False.elim (Nat.not_le_of_gt extended within)) And.right

example : rotationVacancyRequirements 6 True True False := by
  simp [rotationVacancyRequirements]

example : ¬ rotationVacancyRequirements 6 True True True := by
  simp [rotationVacancyRequirements]

example : ¬ rotationVacancyRequirements 7 True True False := by
  simp [rotationVacancyRequirements]
```

</details>

### [宁夏回族自治区城市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第六条　设立房地产开发企业，除应当符合有关法律、行政法规规定的企业设立条件外，还应当具备下列条件：
> （一）有一百万元以上的注册资本；
> （二）有四名以上持有资格证书的房地产专业、建筑工程专业的专职技术人员，二名以上持有资格证书的专职会计人员。

[第 6 条 · 房地产开发企业设立条件 · 查看 Lean 形式化](宁夏回族自治区城市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地产开发企业设立条件。除一般法定设立条件外，注册资本至少一百万元，符合资格的专职技术人员至少四名，符合资格的专职会计人员至少二名。 -/
def article6Establishment (generalConditions : Prop)
    (registeredCapitalYuan qualifiedTechnicalStaff qualifiedAccountants : Nat) : Prop :=
  generalConditions ∧ 1000000 ≤ registeredCapitalYuan ∧
    4 ≤ qualifiedTechnicalStaff ∧ 2 ≤ qualifiedAccountants

theorem article6_minimum_requirements (generalConditions : Prop)
    (hGeneral : generalConditions) : article6Establishment generalConditions 1000000 4 2 :=
  ⟨hGeneral, Nat.le_refl _, Nat.le_refl _, Nat.le_refl _⟩

example : article6Establishment True 1000000 4 2 := by
  unfold article6Establishment
  decide

example : ¬ article6Establishment True 1000000 4 1 := by
  unfold article6Establishment
  decide
```

</details>

> 第十条　房地产开发企业资质按照企业条件分为一级资质、二级资质，承担相应规模的房地产开发项目：
> （一）一级资质的房地产开发企业承担的开发项目规模不受限制；
> （二）二级资质的房地产开发企业承担的开发项目建筑面积不得超过二十五万平方米；
> 房地产开发项目分期开发的，其建筑面积按总规模计算。
> 房地产开发企业不得越级承担开发项目。
> 房地产开发企业的资质等级核定标准，按照国家和自治区有关规定执行。

[第 10 条 · 房地产开发企业资质等级与项目建设规模 · 查看 Lean 形式化](宁夏回族自治区城市房地产开发经营管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地产开发企业资质等级与项目建设规模。一级资质无规模限制。二级资质的建筑面积上限为二十五万平方米，分期开发按各期合计计算。 -/
inductive Article10Grade where
  | first
  | second

def article10ProjectScale (grade : Article10Grade) (phaseAreasSquareMeters : List Nat) : Prop :=
  match grade with
  | .first => True
  | .second => phaseAreasSquareMeters.sum ≤ 250000

theorem article10_grade_two_over_limit (phaseAreasSquareMeters : List Nat)
    (hOver : 250000 < phaseAreasSquareMeters.sum) :
    ¬ article10ProjectScale .second phaseAreasSquareMeters :=
  Nat.not_le_of_lt hOver

example : article10ProjectScale .second [150000, 100000] := by
  unfold article10ProjectScale
  decide

example : ¬ article10ProjectScale .second [150000, 100001] := by
  unfold article10ProjectScale
  decide

example : article10ProjectScale .first [150000, 100001] := by
  unfold article10ProjectScale
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [宁夏回族自治区专业技术人员继续教育条例](原文/宁夏回族自治区专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5) | 24 | [7](宁夏回族自治区专业技术人员继续教育条例.lean#L11) · [13](宁夏回族自治区专业技术人员继续教育条例.lean#L31) |
| [宁夏回族自治区人口与计划生育条例](原文/宁夏回族自治区人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24) | 60 | [38](宁夏回族自治区人口与计划生育条例.lean#L16) |
| [宁夏回族自治区劳动合同条例](原文/宁夏回族自治区劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93) | 57 | [12](宁夏回族自治区劳动合同条例.lean#L11) · [17](宁夏回族自治区劳动合同条例.lean#L29) |
| [宁夏回族自治区厂务公开条例](原文/宁夏回族自治区厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b) | 15 | [9](宁夏回族自治区厂务公开条例.lean#L11) · [10](宁夏回族自治区厂务公开条例.lean#L35) |
| [宁夏回族自治区反不正当竞争条例](原文/宁夏回族自治区反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a) | 51 | [8](宁夏回族自治区反不正当竞争条例.lean#L11) · [28](宁夏回族自治区反不正当竞争条例.lean#L40) |
| [宁夏回族自治区发展中医条例](原文/宁夏回族自治区发展中医条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da) | 38 | [6](宁夏回族自治区发展中医条例.lean#L11) · [13](宁夏回族自治区发展中医条例.lean#L37) |
| [宁夏回族自治区司法鉴定管理条例](原文/宁夏回族自治区司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4) | 48 | [13](宁夏回族自治区司法鉴定管理条例.lean#L11) · [36](宁夏回族自治区司法鉴定管理条例.lean#L42) |
| [宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da) | 54 | [13](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [14](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L46) |
| [宁夏回族自治区固体废物污染环境防治条例](原文/宁夏回族自治区固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c) | 62 | [9](宁夏回族自治区固体废物污染环境防治条例.lean#L11) · [38](宁夏回族自治区固体废物污染环境防治条例.lean#L29) |
| [宁夏回族自治区国土空间规划条例](原文/宁夏回族自治区国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be) | 76 | [16](宁夏回族自治区国土空间规划条例.lean#L11) · [53](宁夏回族自治区国土空间规划条例.lean#L33) |
| [宁夏回族自治区土地管理条例](原文/宁夏回族自治区土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd) | 68 | [8](宁夏回族自治区土地管理条例.lean#L11) · [37](宁夏回族自治区土地管理条例.lean#L26) |
| [宁夏回族自治区土壤污染防治条例](原文/宁夏回族自治区土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a) | 51 | [12](宁夏回族自治区土壤污染防治条例.lean#L11) · [15](宁夏回族自治区土壤污染防治条例.lean#L31) |
| [宁夏回族自治区地方储备粮管理条例](原文/宁夏回族自治区地方储备粮管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a) | 48 | [11](宁夏回族自治区地方储备粮管理条例.lean#L11) · [28](宁夏回族自治区地方储备粮管理条例.lean#L27) |
| [宁夏回族自治区城市房地产开发经营管理条例](原文/宁夏回族自治区城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064) | 50 | [6](宁夏回族自治区城市房地产开发经营管理条例.lean#L11) · [10](宁夏回族自治区城市房地产开发经营管理条例.lean#L35) |
| [宁夏回族自治区人民代表大会议事规则](原文/宁夏回族自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d) | 70 | [第 3 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 比例下限](条文补录101.lean#L13) · [第 10 条 · 过半数](条文补录101.lean#L27) · [第 11 条 · 过半数](条文补录101.lean#L44) · [第 12 条 · 过半数](条文补录101.lean#L59) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 42 条 · 数量下限](条文补录101.lean#L73) · [第 54 条 · 条件义务](条文补录401.lean#L28) · [第 59 条 · 条件义务](条文补录401.lean#L41) · [第 60 条 · 义务](行为规范001.lean#L16) · [第 64 条 · 过半数](条文补录101.lean#L86) |
| [宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例](原文/宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca) | 80 | [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 20 条 · 义务](行为规范001.lean#L39) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L43) · [第 24 条 · 义务](行为规范001.lean#L47) · [第 25 条 · 义务](行为规范001.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L55) · [第 27 条 · 义务](行为规范001.lean#L59) · [第 28 条 · 义务](行为规范001.lean#L63) · [第 29 条 · 义务](行为规范001.lean#L67) · [第 30 条 · 义务](行为规范001.lean#L71) · [第 31 条 · 义务](行为规范001.lean#L75) · [第 32 条 · 义务](行为规范001.lean#L79) · [第 34 条 · 义务](行为规范001.lean#L83) · [第 35 条 · 义务](行为规范001.lean#L87) · [第 39 条 · 义务](行为规范001.lean#L91) · [第 40 条 · 义务](行为规范001.lean#L95) · [第 41 条 · 义务](行为规范001.lean#L99) · [第 42 条 · 义务](行为规范001.lean#L103) · [第 43 条 · 义务](行为规范001.lean#L107) · [第 44 条 · 义务](行为规范001.lean#L111) · [第 45 条 · 义务](行为规范001.lean#L115) · [第 46 条 · 义务](行为规范001.lean#L119) · [第 47 条 · 义务](行为规范001.lean#L123) · [第 49 条 · 义务](行为规范001.lean#L127) · [第 50 条 · 义务](行为规范001.lean#L131) · [第 51 条 · 义务](行为规范001.lean#L135) · [第 52 条 · 义务](行为规范001.lean#L139) · [第 54 条 · 义务](行为规范001.lean#L143) · [第 55 条 · 义务](行为规范001.lean#L147) · [第 59 条 · 义务](行为规范001.lean#L151) · [第 60 条 · 义务](行为规范001.lean#L155) · [第 61 条 · 义务](行为规范001.lean#L159) · [第 62 条 · 义务](行为规范001.lean#L163) · [第 63 条 · 义务](行为规范001.lean#L167) · [第 64 条 · 义务](行为规范001.lean#L171) · [第 65 条 · 义务](行为规范001.lean#L175) · [第 66 条 · 义务](行为规范001.lean#L179) · [第 67 条 · 义务](行为规范001.lean#L183) · [第 68 条 · 义务](行为规范001.lean#L187) · [第 69 条 · 义务](行为规范001.lean#L191) · [第 72 条 · 义务](行为规范001.lean#L195) · [第 75 条 · 义务](行为规范001.lean#L199) · [第 76 条 · 义务](行为规范001.lean#L203) · [第 79 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 80 条 · 施行日](条文补录001.lean#L14) |
| [宁夏回族自治区社会救助条例](原文/宁夏回族自治区社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935) | 82 | [第 5 条 · 义务](行为规范001.lean#L210) · [第 8 条 · 义务](行为规范001.lean#L214) · [第 10 条 · 义务](行为规范001.lean#L218) · [第 14 条 · 并列义务](条文补录401.lean#L67) · [第 16 条 · 条件许可行为](条文补录901.lean#L12) · [第 18 条 · 年满周岁](条文补录101.lean#L99) · [第 21 条 · 条件许可行为](条文补录901.lean#L25) · [第 22 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 义务](行为规范001.lean#L222) · [第 29 条 · 义务](行为规范001.lean#L226) · [第 46 条 · 县级以上职责](条文补录701.lean#L14) · [第 50 条 · 任一情形](条文补录001.lean#L27) · [第 53 条 · 阶段义务](条文补录501.lean#L15) · [第 55 条 · 义务](行为规范001.lean#L230) · [第 58 条 · 义务](行为规范001.lean#L234) · [第 59 条 · 义务](行为规范001.lean#L238) · [第 61 条 · 义务](行为规范001.lean#L242) · [第 63 条 · 义务](行为规范001.lean#L246) · [第 64 条 · 条件义务](条文补录401.lean#L80) · [第 65 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 67 条 · 条件义务](条文补录401.lean#L93) · [第 68 条 · 条件义务](条文补录401.lean#L106) · [第 69 条 · 义务](行为规范001.lean#L250) · [第 73 条 · 义务](行为规范001.lean#L254) · [第 75 条 · 义务](行为规范001.lean#L258) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 81 条 · 法律法规转致](条文补录1001.lean#L39) · [第 82 条 · 施行日](条文补录001.lean#L44) |
| [关于促进民族团结进步创建活动的决定](原文/关于促进民族团结进步创建活动的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a53c069c06c2) | 待核 | — |
| [宁夏回族自治区中医药条例](原文/宁夏回族自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad) | 57 | — |
| [宁夏回族自治区中小企业促进条例](原文/宁夏回族自治区中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f301806531c28065ac) | 待核 | — |
| [宁夏回族自治区乡、镇人民政府工作条例](原文/宁夏回族自治区乡、镇人民政府工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d) | 11 | — |
| [宁夏回族自治区乡村振兴促进条例](原文/宁夏回族自治区乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d) | 72 | — |
| [宁夏回族自治区乡镇人民代表大会工作条例](原文/宁夏回族自治区乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0) | 46 | — |
| [宁夏回族自治区交通运输综合行政执法条例](原文/宁夏回族自治区交通运输综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b) | 41 | — |
| [宁夏回族自治区产品质量监督管理条例](原文/宁夏回族自治区产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5) | 46 | — |
| [宁夏回族自治区人才市场条例](原文/宁夏回族自治区人才市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5) | 44 | — |
| [宁夏回族自治区人才资源开发条例](原文/宁夏回族自治区人才资源开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5) | 33 | — |
| [宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例](原文/宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49) | 45 | — |
| [宁夏回族自治区人民代表大会及其常务委员会立法程序规定](原文/宁夏回族自治区人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d) | 59 | — |
| [宁夏回族自治区人民代表大会常务委员会人事任免工作条例](原文/宁夏回族自治区人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd) | 41 | — |
| [宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定](原文/宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0) | 12 | — |
| [宁夏回族自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战建设美丽新宁夏的决议](原文/宁夏回族自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战建设美丽新宁夏的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a823ec180a07) | 待核 | — |
| [宁夏回族自治区人民代表大会常务委员会关于宁夏回族自治区耕地占用税适用税额的决定](原文/宁夏回族自治区人民代表大会常务委员会关于宁夏回族自治区耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1aa0d28c592a) | 待核 | — |
| [宁夏回族自治区人民代表大会常务委员会关于实施《中华人民共和国行政处罚法》行政罚款限额的规定](原文/宁夏回族自治区人民代表大会常务委员会关于实施《中华人民共和国行政处罚法》行政罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53fe1da786f) | 待核 | — |
| [宁夏回族自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区的地方性法规规定的行政机关职责调整问题的决定](原文/宁夏回族自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区的地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679744eb0b1db8) | 待核 | — |
| [宁夏回族自治区人民代表大会常务委员会立法听证条例](原文/宁夏回族自治区人民代表大会常务委员会立法听证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834) | 27 | — |
| [宁夏回族自治区人民代表大会常务委员会组成人员守则](原文/宁夏回族自治区人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c) | 25 | — |
| [宁夏回族自治区人民代表大会常务委员会议事规则](原文/宁夏回族自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a) | 46 | — |
| [宁夏回族自治区人民武装工作条例](原文/宁夏回族自治区人民武装工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c) | 46 | — |
| [宁夏回族自治区人民调解条例](原文/宁夏回族自治区人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424) | 40 | — |
| [宁夏回族自治区价格条例](原文/宁夏回族自治区价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee) | 39 | — |
| [宁夏回族自治区企业民主管理条例](原文/宁夏回族自治区企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e) | 43 | — |
| [宁夏回族自治区优化营商环境条例](原文/宁夏回族自治区优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f) | 70 | — |
| [宁夏回族自治区体育发展条例](原文/宁夏回族自治区体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83) | 60 | — |
| [宁夏回族自治区供热条例](原文/宁夏回族自治区供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c) | 63 | — |
| [宁夏回族自治区供用电条例](原文/宁夏回族自治区供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9) | 53 | — |
| [宁夏回族自治区促进科技成果转化条例](原文/宁夏回族自治区促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8) | 45 | — |
| [宁夏回族自治区保护消费者合法权益条例](原文/宁夏回族自治区保护消费者合法权益条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5) | 40 | — |
| [宁夏回族自治区全民阅读促进条例](原文/宁夏回族自治区全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877) | 33 | — |
| [宁夏回族自治区公共卫生服务促进条例](原文/宁夏回族自治区公共卫生服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345) | 39 | — |
| [宁夏回族自治区公共文化服务保障条例](原文/宁夏回族自治区公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23) | 54 | — |
| [宁夏回族自治区公安机关警务辅助人员条例](原文/宁夏回族自治区公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e) | 30 | — |
| [宁夏回族自治区公民举报保护条例](原文/宁夏回族自治区公民举报保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51) | 18 | — |
| [宁夏回族自治区公证条例](原文/宁夏回族自治区公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557) | 43 | — |
| [宁夏回族自治区公路路政管理条例](原文/宁夏回族自治区公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645) | 50 | — |
| [宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例](原文/宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba) | 19 | — |
| [宁夏回族自治区养老服务促进条例](原文/宁夏回族自治区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9) | 52 | — |
| [宁夏回族自治区农业机械化促进条例](原文/宁夏回族自治区农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0) | 40 | — |
| [宁夏回族自治区农业机械安全监督管理条例](原文/宁夏回族自治区农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9) | 38 | — |
| [宁夏回族自治区农村公路条例](原文/宁夏回族自治区农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03) | 39 | — |
| [宁夏回族自治区农村集体经济审计条例](原文/宁夏回族自治区农村集体经济审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016391134de43d25) | 待核 | — |
| [宁夏回族自治区农村集体经济承包合同管理条例](原文/宁夏回族自治区农村集体经济承包合同管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35) | 28 | — |
| [宁夏回族自治区农村集体资产管理条例](原文/宁夏回族自治区农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016391449125564d) | 待核 | — |
| [宁夏回族自治区刑事被害人困难救助条例](原文/宁夏回族自治区刑事被害人困难救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1) | 16 | — |
| [宁夏回族自治区创业与就业促进条例](原文/宁夏回族自治区创业与就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1) | 40 | — |
| [宁夏回族自治区动物防疫条例](原文/宁夏回族自治区动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c) | 48 | — |
| [宁夏回族自治区劳动保障监察条例](原文/宁夏回族自治区劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ef770522) | 待核 | — |
| [宁夏回族自治区商品交易市场管理条例](原文/宁夏回族自治区商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac3571442527) | 待核 | — |
| [宁夏回族自治区地名条例](原文/宁夏回族自治区地名条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537) | 38 | — |
| [宁夏回族自治区城市绿化管理条例](原文/宁夏回族自治区城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a) | 42 | — |
| [宁夏回族自治区城镇地下管线管理条例](原文/宁夏回族自治区城镇地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce) | 45 | — |
| [宁夏回族自治区基本农田保护条例](原文/宁夏回族自治区基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e) | 39 | — |
| [宁夏回族自治区大气污染防治条例](原文/宁夏回族自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc) | 47 | — |
| [宁夏回族自治区奶产业发展条例](原文/宁夏回族自治区奶产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5) | 58 | — |
| [宁夏回族自治区妇女权益保障条例](原文/宁夏回族自治区妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50) | 65 | — |
| [宁夏回族自治区安全生产条例](原文/宁夏回族自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3) | 67 | — |
| [宁夏回族自治区宗教事务条例](原文/宁夏回族自治区宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb) | 76 | — |
| [宁夏回族自治区实施《中华人民共和国人民防空法》办法](原文/宁夏回族自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8) | 43 | — |
| [宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则](原文/宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796) | 62 | — |
| [宁夏回族自治区实施《中华人民共和国农业技术推广法》办法](原文/宁夏回族自治区实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6) | 36 | — |
| [宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法](原文/宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f) | 45 | — |
| [宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59) | 57 | — |
| [宁夏回族自治区实施《中华人民共和国国防教育法》办法](原文/宁夏回族自治区实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a) | 21 | — |
| [宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法](原文/宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39) | 27 | — |
| [宁夏回族自治区实施《中华人民共和国工会法》办法](原文/宁夏回族自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713) | 53 | — |
| [宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364) | 32 | — |
| [宁夏回族自治区实施《中华人民共和国教师法》办法](原文/宁夏回族自治区实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf) | 25 | — |
| [宁夏回族自治区实施《中华人民共和国文物保护法》办法](原文/宁夏回族自治区实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d) | 37 | — |
| [宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定](原文/宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7) | 28 | — |
| [宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法](原文/宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b) | 34 | — |
| [宁夏回族自治区实施《中华人民共和国标准化法》办法](原文/宁夏回族自治区实施《中华人民共和国标准化法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47) | 34 | — |
| [宁夏回族自治区实施《中华人民共和国残疾人保障法》办法](原文/宁夏回族自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91) | 46 | — |
| [宁夏回族自治区实施《中华人民共和国水土保持法》办法](原文/宁夏回族自治区实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be) | 26 | — |
| [宁夏回族自治区实施《中华人民共和国水法》办法](原文/宁夏回族自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a) | 56 | — |
| [宁夏回族自治区实施《中华人民共和国消防法》办法](原文/宁夏回族自治区实施《中华人民共和国消防法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076) | 41 | — |
| [宁夏回族自治区实施《中华人民共和国渔业法》办法](原文/宁夏回族自治区实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ebccf7e37) | 待核 | — |
| [宁夏回族自治区实施《中华人民共和国矿山安全法》办法](原文/宁夏回族自治区实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588) | 47 | — |
| [宁夏回族自治区实施《中华人民共和国红十字会法》办法](原文/宁夏回族自治区实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565) | 24 | — |
| [宁夏回族自治区实施《中华人民共和国节约能源法》办法](原文/宁夏回族自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b) | 56 | — |
| [宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定](原文/宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce) | 32 | — |
| [宁夏回族自治区实施《中华人民共和国集会游行示威法》办法](原文/宁夏回族自治区实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec) | 23 | — |
| [宁夏回族自治区实施宪法宣誓制度办法](原文/宁夏回族自治区实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1) | 11 | — |
| [宁夏回族自治区审计监督条例](原文/宁夏回族自治区审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6) | 49 | — |
| [宁夏回族自治区家庭服务业条例](原文/宁夏回族自治区家庭服务业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00) | 48 | — |
| [宁夏回族自治区岩画保护条例](原文/宁夏回族自治区岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0) | 33 | — |
| [宁夏回族自治区市容环境卫生管理条例](原文/宁夏回族自治区市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641) | 49 | — |
| [宁夏回族自治区建筑管理条例](原文/宁夏回族自治区建筑管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674) | 67 | — |
| [宁夏回族自治区建设工程勘察设计管理条例](原文/宁夏回族自治区建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3) | 44 | — |
| [宁夏回族自治区建设工程造价管理条例](原文/宁夏回族自治区建设工程造价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e) | 43 | — |
| [宁夏回族自治区开发区高质量发展促进条例](原文/宁夏回族自治区开发区高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2) | 39 | — |
| [宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例](原文/宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d) | 29 | — |
| [宁夏回族自治区征兵工作条例](原文/宁夏回族自治区征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9) | 41 | — |
| [宁夏回族自治区志愿服务条例](原文/宁夏回族自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5) | 39 | — |
| [宁夏回族自治区慈善条例](原文/宁夏回族自治区慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add) | 58 | — |
| [宁夏回族自治区技术市场促进条例](原文/宁夏回族自治区技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffb3d07e28c0) | 待核 | — |
| [宁夏回族自治区技术市场管理条例](原文/宁夏回族自治区技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289) | 31 | — |
| [宁夏回族自治区抗旱防汛条例](原文/宁夏回族自治区抗旱防汛条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27) | 40 | — |
| [宁夏回族自治区收费公路管理条例](原文/宁夏回族自治区收费公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7) | 40 | — |
| [宁夏回族自治区政府非税收入管理条例](原文/宁夏回族自治区政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7) | 25 | — |
| [宁夏回族自治区教育督导条例](原文/宁夏回族自治区教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9) | 24 | — |
| [宁夏回族自治区散装水泥促进条例](原文/宁夏回族自治区散装水泥促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983) | 19 | — |
| [宁夏回族自治区数据条例](原文/宁夏回族自治区数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373) | 58 | — |
| [宁夏回族自治区旅游条例](原文/宁夏回族自治区旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa) | 51 | — |
| [宁夏回族自治区机动车和非道路移动机械排放污染防治条例](原文/宁夏回族自治区机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08) | 26 | — |
| [宁夏回族自治区村民委员会选举办法](原文/宁夏回族自治区村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d) | 52 | — |
| [宁夏回族自治区枸杞产业促进条例](原文/宁夏回族自治区枸杞产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493) | 55 | — |
| [宁夏回族自治区档案条例](原文/宁夏回族自治区档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129) | 51 | — |
| [宁夏回族自治区民族团结进步促进条例](原文/宁夏回族自治区民族团结进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a) | 56 | — |
| [宁夏回族自治区民营经济促进条例](原文/宁夏回族自治区民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e) | 54 | — |
| [宁夏回族自治区气象条例](原文/宁夏回族自治区气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6) | 32 | — |
| [宁夏回族自治区气象灾害防御条例](原文/宁夏回族自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc) | 37 | — |
| [宁夏回族自治区水工程管理条例](原文/宁夏回族自治区水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0) | 48 | — |
| [宁夏回族自治区水污染防治条例](原文/宁夏回族自治区水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4) | 52 | — |
| [宁夏回族自治区水资源管理条例](原文/宁夏回族自治区水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4) | 40 | — |
| [宁夏回族自治区污染物排放管理条例](原文/宁夏回族自治区污染物排放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8) | 30 | — |
| [宁夏回族自治区河湖管理保护条例](原文/宁夏回族自治区河湖管理保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8) | 28 | — |
| [宁夏回族自治区法制宣传教育条例](原文/宁夏回族自治区法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256) | 32 | — |
| [宁夏回族自治区法律援助条例](原文/宁夏回族自治区法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6) | 37 | — |
| [宁夏回族自治区法治宣传教育条例](原文/宁夏回族自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a) | 32 | — |
| [宁夏回族自治区测绘管理条例](原文/宁夏回族自治区测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6) | 43 | — |
| [宁夏回族自治区清真食品管理条例](原文/宁夏回族自治区清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0) | 48 | — |
| [宁夏回族自治区湿地保护条例](原文/宁夏回族自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e) | 39 | — |
| [宁夏回族自治区烟花爆竹安全管理条例](原文/宁夏回族自治区烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8) | 32 | — |
| [宁夏回族自治区燃气管理条例](原文/宁夏回族自治区燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea) | 57 | — |
| [宁夏回族自治区爱国卫生工作条例](原文/宁夏回族自治区爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b) | 52 | — |
| [宁夏回族自治区物业管理条例](原文/宁夏回族自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f) | 59 | — |
| [宁夏回族自治区生态保护红线管理条例](原文/宁夏回族自治区生态保护红线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9) | 31 | — |
| [宁夏回族自治区生态环境保护条例](原文/宁夏回族自治区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993) | 52 | — |
| [宁夏回族自治区生态环境教育条例](原文/宁夏回族自治区生态环境教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2) | 32 | — |
| [宁夏回族自治区生活饮用水卫生监督管理条例](原文/宁夏回族自治区生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25) | 44 | — |
| [宁夏回族自治区电力设施保护条例](原文/宁夏回族自治区电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f) | 50 | — |
| [宁夏回族自治区电动自行车管理规定](原文/宁夏回族自治区电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58) | 32 | — |
| [宁夏回族自治区畜禽屠宰管理条例](原文/宁夏回族自治区畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c) | 48 | — |
| [宁夏回族自治区眼角膜捐献条例](原文/宁夏回族自治区眼角膜捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b) | 21 | — |
| [宁夏回族自治区知识产权保护条例](原文/宁夏回族自治区知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85) | 60 | — |
| [宁夏回族自治区矿产资源管理条例](原文/宁夏回族自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae) | 38 | — |
| [宁夏回族自治区社会保障资金审计监督条例](原文/宁夏回族自治区社会保障资金审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b) | 30 | — |
| [宁夏回族自治区社会信用条例](原文/宁夏回族自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41) | 68 | — |
| [宁夏回族自治区社会治安综合治理条例](原文/宁夏回族自治区社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8) | 22 | — |
| [宁夏回族自治区社会科学普及条例](原文/宁夏回族自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906) | 25 | — |
| [宁夏回族自治区禁毒条例](原文/宁夏回族自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0) | 52 | — |
| [宁夏回族自治区禁牧封育条例](原文/宁夏回族自治区禁牧封育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797) | 27 | — |
| [宁夏回族自治区私营企业工会条例](原文/宁夏回族自治区私营企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140) | 23 | — |
| [宁夏回族自治区科学技术协会条例](原文/宁夏回族自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd) | 31 | — |
| [宁夏回族自治区科学技术普及条例](原文/宁夏回族自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf) | 49 | — |
| [宁夏回族自治区科学技术进步条例](原文/宁夏回族自治区科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07) | 66 | — |
| [宁夏回族自治区突发事件应对条例](原文/宁夏回族自治区突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82) | 42 | — |
| [宁夏回族自治区粮食安全保障条例](原文/宁夏回族自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200) | 35 | — |
| [宁夏回族自治区精神卫生条例](原文/宁夏回族自治区精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a) | 32 | — |
| [宁夏回族自治区结核病防治条例](原文/宁夏回族自治区结核病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442) | 37 | — |
| [宁夏回族自治区统计管理条例](原文/宁夏回族自治区统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc) | 28 | — |
| [宁夏回族自治区绿色建筑发展条例](原文/宁夏回族自治区绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a) | 46 | — |
| [宁夏回族自治区老年人权益保障条例](原文/宁夏回族自治区老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d) | 48 | — |
| [宁夏回族自治区节约用水条例](原文/宁夏回族自治区节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1) | 48 | — |
| [宁夏回族自治区草原管理条例](原文/宁夏回族自治区草原管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eef24f2891182) | 待核 | — |
| [宁夏回族自治区行政复议条例](原文/宁夏回族自治区行政复议条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f) | 68 | — |
| [宁夏回族自治区行政执法监督条例](原文/宁夏回族自治区行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38) | 30 | — |
| [宁夏回族自治区见义勇为人员奖励和保护条例](原文/宁夏回族自治区见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c) | 42 | — |
| [宁夏回族自治区计算机信息系统安全保护条例](原文/宁夏回族自治区计算机信息系统安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e) | 40 | — |
| [宁夏回族自治区财政监督条例](原文/宁夏回族自治区财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341) | 23 | — |
| [宁夏回族自治区贺兰山东麓葡萄酒产区保护条例](原文/宁夏回族自治区贺兰山东麓葡萄酒产区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece) | 55 | — |
| [宁夏回族自治区进出口商品检验监督管理条例](原文/宁夏回族自治区进出口商品检验监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3) | 45 | — |
| [宁夏回族自治区道路交通安全条例](原文/宁夏回族自治区道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf) | 105 | — |
| [宁夏回族自治区道路运输管理条例](原文/宁夏回族自治区道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d) | 53 | — |
| [宁夏回族自治区邮政条例](原文/宁夏回族自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa) | 55 | — |
| [宁夏回族自治区野生动物保护实施办法](原文/宁夏回族自治区野生动物保护实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932) | 34 | — |
| [宁夏回族自治区长城保护条例](原文/宁夏回族自治区长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991) | 40 | — |
| [宁夏回族自治区防沙治沙条例](原文/宁夏回族自治区防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3) | 44 | — |
| [宁夏回族自治区防震减灾条例](原文/宁夏回族自治区防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3) | 50 | — |
| [宁夏回族自治区非物质文化遗产保护条例](原文/宁夏回族自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323) | 54 | — |
| [宁夏回族自治区预算审查监督条例](原文/宁夏回族自治区预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2) | 44 | — |
| [宁夏回族自治区预防接种管理条例](原文/宁夏回族自治区预防接种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9) | 50 | — |
| [宁夏回族自治区预防未成年人犯罪条例](原文/宁夏回族自治区预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c) | 47 | — |
| [宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例](原文/宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912) | 43 | — |
