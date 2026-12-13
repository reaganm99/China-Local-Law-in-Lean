# 宣城市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 481 / 481 个可计条号，其中 468 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宣城市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112)

施行日 2016-05-01。

> 第二十条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应当在全体会议上全文宣读。

[第 20 条 · 第二十条 · 查看 Lean 形式化](宣城市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条。分组审议时全文宣读草案或修改文本，表决稿在表决前于全体会议全文宣读 -/
def legislativeReadingCompliant
    (groupReview groupReadFull submittedToVote voteDraftReadFull plenary beforeVote : Bool) : Prop :=
  (groupReview = true → groupReadFull = true) ∧
  (submittedToVote = true → voteDraftReadFull = true ∧ plenary = true ∧ beforeVote = true)

theorem submittedVoteNeedsFullReadingInPlenaryBeforeVote
    (groupReview groupReadFull submittedToVote voteDraftReadFull plenary beforeVote : Bool)
    (h : legislativeReadingCompliant groupReview groupReadFull submittedToVote
      voteDraftReadFull plenary beforeVote)
    (submitted : submittedToVote = true) :
    voteDraftReadFull = true ∧ plenary = true ∧ beforeVote = true :=
  h.2 submitted

example : legislativeReadingCompliant true true true true true true := by
  unfold legislativeReadingCompliant
  decide

example : ¬ legislativeReadingCompliant true true true true false true := by
  unfold legislativeReadingCompliant
  decide
```

</details>

### [宣城市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef)

索引公布日 2020-12-04，施行日 2021-05-01。

> 第十七条　核心保护范围内应当遵守下列规定：
> （一）不得进行新建、扩建活动，符合规划要求的基础设施和公共服务设施建设除外；
> （二）重建、改建房屋，外装修、外装饰和修缮建筑物、构筑物，设置标识、户外广告等，应当符合传统村落保护发展规划要求，与传统村落整体风貌相协调，并依法办理审批手续;
> （三）已经存在的严重影响传统村落整体风貌的建筑，应当进行整治改造。

[第 17 条 · 传统村落核心保护范围内的新建、扩建 · 查看 Lean 形式化](宣城市传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落核心保护范围内的新建、扩建。核心保护范围内禁止新建、扩建，符合规划要求的基础设施或公共服务设施建设除外。 -/
def art17ConstructionProhibited
    (coreArea newOrExpanded facility conformsToPlan : Bool) : Bool :=
  coreArea && newOrExpanded && !(facility && conformsToPlan)

theorem core_facilities_exception_depends_on_plan (conformsToPlan : Bool) :
    art17ConstructionProhibited true true true conformsToPlan = !conformsToPlan := by
  cases conformsToPlan <;> rfl

example : art17ConstructionProhibited true true true true = false := rfl
example : art17ConstructionProhibited true true false true = true := rfl
```

</details>

> 第二十条　传统建筑的维护和修缮，由所有权人负责；所有权人与使用权人另有约定的，从其约定；所有权人不明的，可以由传统建筑所在地村民委员会负责。
> 传统建筑的所有权人、使用权人或者村民委员会自筹资金修缮传统建筑的，县（市、区）人民政府可以给予财政补助。

[第 20 条 · 传统建筑的维护与修缮责任 · 查看 Lean 形式化](宣城市传统村落保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统建筑的维护与修缮责任。已知所有权人且无另有约定时，由所有权人负责；另有约定从其约定，所有权人不明时村委会可以负责。 -/
inductive Art20Responsibility where
  | owner
  | agreement
  | committeeMayAssume
  deriving DecidableEq

def art20Responsibility (ownerKnown separateAgreement : Bool) : Art20Responsibility :=
  if !ownerKnown then .committeeMayAssume
  else if separateAgreement then .agreement
  else .owner

theorem known_owner_responsibility_tracks_agreement (separateAgreement : Bool) :
    art20Responsibility true separateAgreement = .agreement ↔ separateAgreement = true := by
  cases separateAgreement <;> decide

example : art20Responsibility true false = .owner := rfl
example : art20Responsibility false false = .committeeMayAssume := rfl
```

</details>

### [宣城市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151)

索引公布日 2019-06-10，施行日 2019-10-01。

> 第十条　房屋所有权人为业主。
> 业主身份的确认，以不动产登记簿或者法律、行政法规规定的其他有效证明为依据。

[第 10 条 · 全条 · 查看 Lean 形式化](宣城市住宅小区物业管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。以所有权确定业主资格，以不动产登记簿或法律、行政法规规定的其他有效证明作为确认依据 -/
def hasOwnerIdentificationBasis (landRegisterProof otherStatutoryProof : Bool) : Bool :=
  landRegisterProof || otherStatutoryProof

def canConfirmOwner (holdsOwnership landRegisterProof otherStatutoryProof : Bool) : Bool :=
  holdsOwnership &&
    hasOwnerIdentificationBasis landRegisterProof otherStatutoryProof

theorem propertyConfirmationCriterion (owner register alternative : Bool) :
    canConfirmOwner owner register alternative = true ↔
    owner = true ∧ (register = true ∨ alternative = true) := by
  simp [canConfirmOwner, hasOwnerIdentificationBasis]

theorem ownerCanBeIdentifiedByOtherStatutoryProof :
    canConfirmOwner true false true = true := by decide

example : canConfirmOwner true true false = true := by decide
example : canConfirmOwner true false false = false := by decide
example : canConfirmOwner false false true = false := by decide
```

</details>

> 第二十八条　物业服务用房按照下列要求配置：
> （一）物业服务用房应当在地面以上。其中，物业服务大厅一般在地面一层根据实际需要设置，并配备无障碍设施等；
> （二）物业服务用房应当进行简单装修，具备采光、通风、水、电、通信等正常使用功能；
> （三）因规划调整导致总建筑面积发生变动的，应当对物业服务用房的配置作相应调整。

[第 28 条 · 规划调整后的物业服务用房配置 · 查看 Lean 形式化](宣城市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划调整后的物业服务用房配置。规划调整导致总建筑面积发生变动的，应对物业服务用房的配置作相应调整。 -/
def art28ConfigurationAdjustment (planAdjusted areaChangeFromAdjustment : Bool) : Bool :=
  planAdjusted && areaChangeFromAdjustment

theorem service_space_adjustment_requires_area_change (areaChangeFromAdjustment : Bool) :
    art28ConfigurationAdjustment true areaChangeFromAdjustment = areaChangeFromAdjustment := by
  rfl

example : art28ConfigurationAdjustment true true = true := rfl
example : art28ConfigurationAdjustment true false = false := rfl
```

</details>

> 第四十二条　物业出租的，业主或者物业使用人应当在签订物业租赁合同后，及时将物业承租人、出租期限、物业服务费用交纳的约定等情况告知业主委员会、物业服务企业。

[第 42 条 · 物业租赁合同签订后的告知 · 查看 Lean 形式化](宣城市住宅小区物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业租赁合同签订后的告知。出租物业并签订租赁合同后，业主或物业使用人应及时向业主委员会和物业服务企业告知租赁有关情况。 -/
def art42NoticeCompliant
    (leased contractSigned timelyCommitteeNotice timelyProviderNotice : Bool) : Bool :=
  !(leased && contractSigned) || (timelyCommitteeNotice && timelyProviderNotice)

theorem lease_notice_requires_service_provider (timelyProviderNotice : Bool) :
    art42NoticeCompliant true true true timelyProviderNotice = timelyProviderNotice := by
  rfl

example : art42NoticeCompliant true true true true = true := rfl
example : art42NoticeCompliant true true true false = false := rfl
```

</details>

### [宣城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7)

索引公布日 2023-11-30，施行日 2024-03-01。

> 第九条　任何单位和个人有权对违法养犬行为进行劝阻，并可以通过12345、110电话和数字城管等渠道投诉、举报，相关部门应当及时处理，并告知处理结果。

[第 9 条 · 第九条后半句 · 查看 Lean 形式化](宣城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条后半句。有关部门对违法养犬投诉、举报应及时处理并告知处理结果 -/
def reportHandlingCompliant (complaint report timely notified : Bool) : Prop :=
  (complaint = true ∨ report = true) → timely = true ∧ notified = true

theorem reportNeedsTimelyHandlingAndNotice (complaint report timely notified : Bool)
    (h : reportHandlingCompliant complaint report timely notified)
    (trigger : complaint = true ∨ report = true) :
    timely = true ∧ notified = true :=
  h trigger

example : reportHandlingCompliant false true true true := by
  unfold reportHandlingCompliant
  decide

example : ¬ reportHandlingCompliant true false true false := by
  unfold reportHandlingCompliant
  decide
```

</details>

> 第十条　个人养犬的，每户限养一只。
> 禁止饲养烈性犬、大型犬，单位因文物保护、重要仓储护卫等确需饲养的除外。
> 烈性犬、大型犬名录由市公安机关会同市农业农村部门确定，并向社会公布。

[第 10 条 · 第十条第一款 · 查看 Lean 形式化](宣城市养犬管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第一款。个人养犬每户限一只 -/
def householdDogLimitCompliant (personalKeeping : Bool) (dogCount : Nat) : Prop :=
  personalKeeping = true → dogCount ≤ 1

theorem twoDogsExceedPersonalHouseholdLimit (dogCount : Nat)
    (h : 2 ≤ dogCount) : ¬ householdDogLimitCompliant true dogCount := by
  intro compliant
  have limit := compliant rfl
  omega

example : householdDogLimitCompliant true 1 := by
  unfold householdDogLimitCompliant
  decide

example : ¬ householdDogLimitCompliant true 2 := by
  unfold householdDogLimitCompliant
  decide
```

</details>

> 第十二条　养犬依法实行狂犬病免疫制度，狂犬病疫苗接种费用由养犬人承担。

[第 12 条 · 费用承担句 · 查看 Lean 形式化](宣城市养犬管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用承担句。养犬人承担所养犬只的狂犬病疫苗接种费用 -/
inductive DogRelatedCost where
  | rabiesVaccination
  | other
  deriving DecidableEq

def bearsFeeUnderArticle12 (isDogKeeper : Bool) (cost : DogRelatedCost) : Bool :=
  isDogKeeper && decide (cost = .rabiesVaccination)

theorem dogKeeperPaysRabiesVaccinationFee :
    bearsFeeUnderArticle12 true .rabiesVaccination = true := by decide

example : bearsFeeUnderArticle12 true .rabiesVaccination = true := by decide
example : bearsFeeUnderArticle12 false .rabiesVaccination = false := by decide
example : bearsFeeUnderArticle12 true .other = false := by decide
```

</details>

### [宣城市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61)

索引公布日 2022-11-30，施行日 2023-03-01。

> 第三条　居家养老服务坚持政府主导、家庭尽责、社会参与，坚持城乡统筹、保障基本、适度普惠。

[第 3 条 · 居家养老服务原则 · 查看 Lean 形式化](宣城市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家养老服务原则。政府主导和社会参与均属于居家养老服务原则。 -/
def governmentAndSociety (governmentLeadership socialParticipation : Bool) : Bool := governmentLeadership && socialParticipation
theorem governmentAndSociety_rule (governmentLeadership socialParticipation : Bool) : governmentAndSociety governmentLeadership socialParticipation = true ↔ governmentLeadership = true ∧ socialParticipation = true := by simp [governmentAndSociety]
example : governmentAndSociety true true = true := by decide
example : governmentAndSociety true false = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府负责做好下列工作：
> （一）将居家养老服务工作纳入本区域国民经济和社会发展规划、政府年度工作计划；
> （二）建立与人口老龄化和经济社会发展水平相适应的居家养老财政保障机制；
> （三）将居家养老服务纳入政府购买服务指导性目录，制定并公布居家养老服务清单；
> （四）统筹规划并按标准配建居家养老服务设施；
> （五）完善扶持政策，培育养老服务产业，引导支持社会力量参与居家养老服务；
> （六）建立居家老年人特别是特殊困难老年人居家养老服务保障动态监测体系；
> （七）引导和支持企事业单位、社会组织和个人参与居家养老服务，支持养老机构开展嵌入式居家养老服务；
> （八）法律、法规规定的其他居家养老服务工作。
> 建立健全居家养老服务工作协调机制，研究解决居家养老服务重大问题。

[第 4 条 · 服务清单职责 · 查看 Lean 形式化](宣城市居家养老服务条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务清单职责。市县政府应制定并公布居家养老服务清单。 -/
def serviceListCompleted (listPrepared listPublished : Bool) : Bool := listPrepared && listPublished
theorem serviceListCompleted_rule (listPrepared listPublished : Bool) : serviceListCompleted listPrepared listPublished = true ↔ listPrepared = true ∧ listPublished = true := by simp [serviceListCompleted]
example : serviceListCompleted true true = true := by decide
example : serviceListCompleted true false = false := by decide
```

</details>

> 第二十六条　在老年人失能或者患病住院治疗期间，鼓励用人单位给予老年人子女以及其他依法负有赡养、扶养义务的人，一定的护理照料时间或者采取弹性工时、线上工作等方式，为照料老年人提供便利。

[第 26 条 · 用人单位提供照料便利 · 查看 Lean 形式化](宣城市居家养老服务条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位提供照料便利。在老年人失能或住院期间，鼓励用人单位为适格照料人员提供便利。 -/
def employerAccommodationEncouraged (qualifyingPeriod eligibleCaregiver : Bool) : Bool := qualifyingPeriod && eligibleCaregiver
theorem employerAccommodationEncouraged_rule (qualifyingPeriod eligibleCaregiver : Bool) : employerAccommodationEncouraged qualifyingPeriod eligibleCaregiver = true ↔ qualifyingPeriod = true ∧ eligibleCaregiver = true := by simp [employerAccommodationEncouraged]
example : employerAccommodationEncouraged true true = true := by decide
example : employerAccommodationEncouraged true false = false := by decide
```

</details>

### [宣城市敬亭山风景名胜区条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b)

索引公布日 2018-06-29，施行日 2018-06-29。

> 第三十八条　违反本条例第十一条第一款、第二十二条、第二十六条第（二）（五）（十）（十一）（十二）（十三）项规定的，依照有关法律法规规定处罚。
> 违反本条例规定的行为，有关部门已经依法予以处罚的，风景区管理机构不再处罚。

[第 38 条 · 第三十八条第二款 · 查看 Lean 形式化](宣城市敬亭山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十八条第二款。违反本条例的行为已经由有关部门依法处罚的，风景区管理机构不再处罚 -/
def repeatPenaltyCompliant (ordinanceViolation priorLawfulPenalty scenicAgencyPenalty : Bool) : Prop :=
  ordinanceViolation = true ∧ priorLawfulPenalty = true → scenicAgencyPenalty = false

theorem lawfulPriorPenaltyBarsScenicAgencyPenalty
    (ordinanceViolation priorLawfulPenalty : Bool)
    (violation : ordinanceViolation = true) (prior : priorLawfulPenalty = true) :
    ¬ repeatPenaltyCompliant ordinanceViolation priorLawfulPenalty true := by
  intro compliant
  cases compliant ⟨violation, prior⟩

example : repeatPenaltyCompliant true true false := by
  unfold repeatPenaltyCompliant
  decide

example : ¬ repeatPenaltyCompliant true true true := by
  unfold repeatPenaltyCompliant
  decide
```

</details>

### [宣城市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2)

索引公布日 2018-10-19，施行日 2019-01-01。

> 第十八条　增强国防意识，保护军事设施。关怀、尊重军人及其家属，自觉遵守、执行军人及其家属优待规定。
> 第3章  鼓励与促进

[第 18 条 · 第二句关怀、尊重及优待规定 · 查看 Lean 形式化](宣城市文明行为促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句关怀、尊重及优待规定。关怀和尊重军人及其家属，并自觉遵守、执行适用的优待规定 -/
inductive Article18Person where
  | serviceMember
  | familyMember
  | other
  deriving DecidableEq

def requiresCareAndRespect : Article18Person → Bool
  | .serviceMember | .familyMember => true
  | .other => false

def requiresFollowingAndApplyingPreferenceRules
    (person : Article18Person) (hasApplicablePreferenceRule : Bool) : Bool :=
  requiresCareAndRespect person && hasApplicablePreferenceRule

theorem familyIsRespectedWithoutApplicablePreferenceRule :
    requiresCareAndRespect .familyMember = true ∧
      requiresFollowingAndApplyingPreferenceRules .familyMember false = false := by decide

example : requiresFollowingAndApplyingPreferenceRules .serviceMember true = true := by decide
example : requiresFollowingAndApplyingPreferenceRules .familyMember true = true := by decide
example : requiresFollowingAndApplyingPreferenceRules .other true = false := by decide
```

</details>

> 第二十四条　鼓励无偿献血和自愿捐献造血干细胞、遗体、组织及器官；无偿献血者及其配偶、直系亲属可以在临床需要用血时，依法获得优先、优惠待遇。

[第 24 条 · 无偿献血待遇分句 · 查看 Lean 形式化](宣城市文明行为促进条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血待遇分句。无偿献血者本人、配偶、直系亲属在临床需要用血时可以依法获得优先、优惠待遇 -/
inductive BloodDonorRelationship where
  | donor
  | spouse
  | directRelative
  | other
  deriving DecidableEq

def eligibleForBloodUseBenefits (relationship : BloodDonorRelationship)
    (donatedWithoutCompensation clinicalNeed statutoryConditionsMet : Bool) : Bool :=
  decide (relationship ≠ .other) &&
    donatedWithoutCompensation && clinicalNeed && statutoryConditionsMet

theorem directRelativeEligibleForBenefits :
    eligibleForBloodUseBenefits .directRelative true true true = true := by decide

example : eligibleForBloodUseBenefits .spouse true true true = true := by decide
example : eligibleForBloodUseBenefits .other true true true = false := by decide
example : eligibleForBloodUseBenefits .donor true false true = false := by decide
example : eligibleForBloodUseBenefits .donor true true false = false := by decide
```

</details>

> 第三十七条　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作提出意见和建议，对违反本条例的不文明行为和相关部门、单位不履行文明行为促进工作职责予以投诉、举报。负责处理投诉、举报的部门应当依法及时处理、答复，并为投诉、举报人保密。

[第 37 条 · 投诉、举报的处理和保密 · 查看 Lean 形式化](宣城市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉、举报的处理和保密。负责处理投诉、举报的部门应依法及时处理、答复并保护投诉、举报人身份。 -/
def art37Compliant (responsible timelyHandled timelyReplied confidential : Bool) : Bool :=
  !responsible || (timelyHandled && timelyReplied && confidential)

theorem responsible_response_requires_confidentiality (confidential : Bool) :
    art37Compliant true true true confidential = confidential := by
  rfl

example : art37Compliant true true true true = true := rfl
example : art37Compliant true true true false = false := rfl
```

</details>

> 第四十二条　行政执法部门应当将违反本条例规定，造成恶劣社会影响、拒不履行行政处罚决定的行为，按照国家规定录入公共信用信息平台。

[第 42 条 · 违法行为的公共信用信息录入 · 查看 Lean 形式化](宣城市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为的公共信用信息录入。违反条例、造成恶劣社会影响且拒不履行行政处罚决定时，行政执法部门应按国家规定录入。 -/
def art42CreditEntry (violates seriousImpact refusesDecision : Bool) : Bool :=
  violates && seriousImpact && refusesDecision

theorem credit_entry_under_serious_impact (refusesDecision : Bool) :
    art42CreditEntry true true refusesDecision = refusesDecision := by
  rfl

example : art42CreditEntry true true true = true := rfl
example : art42CreditEntry true false true = false := rfl
```

</details>

### [宣城市民宿促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0)

索引公布日 2024-12-03，施行日 2025-03-01。

> 第十三条　市、县（市、区）有关主管部门应当优化民宿开办流程，提高办事效率，除国家和省有关规定外，不得增设开办民宿限制性条件。

[第 13 条 · 开办限制性条件的增设 · 查看 Lean 形式化](宣城市民宿促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开办限制性条件的增设。国家和省有关规定以外的民宿开办限制性条件不得增设。 -/
def newRestrictionProhibited (added nationalBasis provincialBasis : Bool) : Bool := added && !nationalBasis && !provincialBasis
theorem newRestrictionProhibited_rule (added nationalBasis provincialBasis : Bool) : newRestrictionProhibited added nationalBasis provincialBasis = true ↔ (added = true ∧ nationalBasis = false) ∧ provincialBasis = false := by simp [newRestrictionProhibited]
example : newRestrictionProhibited true false false = true := by decide
example : newRestrictionProhibited true false true = false := by decide
```

</details>

### [宣城市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93)

索引公布日 2022-01-05，施行日 2022-05-01。

> 第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产安全，减少环境污染，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。所选目的同时包括保障安全与减少环境污染。 -/
def purpose (protectSafety reducePollution : Bool) : Bool := protectSafety && reducePollution
theorem purpose_rule (protectSafety reducePollution : Bool) : purpose protectSafety reducePollution = true ↔ protectSafety = true ∧ reducePollution = true := by simp [purpose]
example : purpose true true = true := by decide
example : purpose true false = false := by decide
```

</details>

> 第三条　市、县（市、区）城市建成区内禁止燃放烟花爆竹，具体范围由市、县（市、区）人民政府划定并公告。
> 市、县（市、区）人民政府根据需要，可以划定其他禁止燃放烟花爆竹的区域并公告。

[第 3 条 · 其他禁放区域划定程序 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他禁放区域划定程序。市县政府划定的其他禁放区域应当公告。 -/
def designatedAndAnnounced (designated announced : Bool) : Bool := designated && announced
theorem designatedAndAnnounced_rule (designated announced : Bool) : designatedAndAnnounced designated announced = true ↔ designated = true ∧ announced = true := by simp [designatedAndAnnounced]
example : designatedAndAnnounced true true = true := by decide
example : designatedAndAnnounced true false = false := by decide
```

</details>

> 第四条　在禁止燃放区域外，下列地点禁止燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头、机场等交通枢纽及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存、经营单位；
> （四）输变电设施安全保护区内；
> （五）托育机构、幼儿园、学校及其他教育机构、医疗机构、养老机构；
> （六）殡仪馆、经营性公墓、公益性公墓；
> （七）文化馆、博物馆、图书馆、体育馆等公共文体活动场所；
> （八）风景名胜区、山林等重点防火区；
> （九）军事设施安全保护区；
> （十）法律、法规以及县级以上人民政府规定的禁止燃放烟花爆竹的其他地点。
> 禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放警示标识，做好安全提示和防范工作。

[第 4 条 · 警示标识设置责任 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识设置责任。禁止地点的所有权人、使用权人或管理单位须设置警示标识。 -/
def mustPostWarning (prohibitedLocation responsibleParty : Bool) : Bool := prohibitedLocation && responsibleParty
theorem mustPostWarning_rule (prohibitedLocation responsibleParty : Bool) : mustPostWarning prohibitedLocation responsibleParty = true ↔ prohibitedLocation = true ∧ responsibleParty = true := by simp [mustPostWarning]
example : mustPostWarning true true = true := by decide
example : mustPostWarning true false = false := by decide
```

</details>

> 第五条　在禁止燃放烟花爆竹的区域和地点，不得销售烟花爆竹。

[第 5 条 · 销售限制 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售限制。在禁止区域或者禁止地点不得销售。 -/
def saleProhibited (area location : Bool) : Bool := area || location
theorem saleProhibited_rule (area location : Bool) : saleProhibited area location = true ↔ area = true ∨ location = true := by simp [saleProhibited]
example : saleProhibited false true = true := by decide
example : saleProhibited false false = false := by decide
```

</details>

> 第六条　重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。
> 市人民政府应当通过新闻媒体等及时向社会发布重污染天气预警信息和禁止燃放烟花爆竹公告。

[第 6 条 · 市政府公告内容 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府公告内容。重污染天气公告义务包括发布预警信息和禁放公告。 -/
def bothNoticesPublished (warningPublished banPublished : Bool) : Bool := warningPublished && banPublished
theorem bothNoticesPublished_rule (warningPublished banPublished : Bool) : bothNoticesPublished warningPublished banPublished = true ↔ warningPublished = true ∧ banPublished = true := by simp [bothNoticesPublished]
example : bothNoticesPublished true true = true := by decide
example : bothNoticesPublished true false = false := by decide
```

</details>

> 第八条　在禁止燃放烟花爆竹的区域、地点外，不得采取危害公共安全和人身、财产安全的方式燃放烟花爆竹；倡导少放或者不放烟花爆竹。

[第 8 条 · 禁止地点外的安全约束 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止地点外的安全约束。处于禁止区域和地点外且行为危害安全时适用本条禁止。 -/
def outsideSafetyProhibition (outsideProhibitedSites endangersSafety : Bool) : Bool := outsideProhibitedSites && endangersSafety
theorem outsideSafetyProhibition_rule (outsideProhibitedSites endangersSafety : Bool) : outsideSafetyProhibition outsideProhibitedSites endangersSafety = true ↔ outsideProhibitedSites = true ∧ endangersSafety = true := by simp [outsideSafetyProhibition]
example : outsideSafetyProhibition true true = true := by decide
example : outsideSafetyProhibition true false = false := by decide
```

</details>

> 第十一条　村民委员会、居民委员会、业主委员会、物业服务企业应当配合有关部门、乡镇人民政府、街道办事处做好日常宣传、引导和监督工作，及时劝阻、报告违反规定燃放烟花爆竹行为。
> 鼓励村民委员会、居民委员会、业主委员会依法将燃放烟花爆竹的相关内容纳入村规民约、居民公约、业主管理规约。

[第 11 条 · 社区组织及物业服务企业职责 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区组织及物业服务企业职责。列举主体应及时劝阻和报告违法燃放。 -/
def communityResponseRequired (coveredBody violationObserved : Bool) : Bool := coveredBody && violationObserved
theorem communityResponseRequired_rule (coveredBody violationObserved : Bool) : communityResponseRequired coveredBody violationObserved = true ↔ coveredBody = true ∧ violationObserved = true := by simp [communityResponseRequired]
example : communityResponseRequired true true = true := by decide
example : communityResponseRequired true false = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹的区域内，庆典、婚庆、殡仪等服务经营者和物业服务企业、酒店、宾馆等单位，应当严格遵守禁止燃放烟花爆竹的规定，不得向服务对象提供代为购买、燃放烟花爆竹的服务，告知服务对象禁止燃放烟花爆竹，对违法燃放烟花爆竹的行为予以劝阻，劝阻无效的应当及时向公安机关报告。

[第 14 条 · 向公安机关报告 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向公安机关报告。禁放区内列举服务单位劝阻无效时须及时报告。 -/
def mustReportAfterWarning (coveredProviderInArea warningFailed : Bool) : Bool := coveredProviderInArea && warningFailed
theorem mustReportAfterWarning_rule (coveredProviderInArea warningFailed : Bool) : mustReportAfterWarning coveredProviderInArea warningFailed = true ↔ coveredProviderInArea = true ∧ warningFailed = true := by simp [mustReportAfterWarning]
example : mustReportAfterWarning true true = true := by decide
example : mustReportAfterWarning true false = false := by decide
```

</details>

> 第十五条　违反本条例规定，在禁止燃放烟花爆竹的区域和地点燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
> 违反本条例规定，在禁止燃放烟花爆竹的区域内，庆典、婚庆、殡仪等服务经营者和物业服务企业、酒店、宾馆等单位对违法燃放烟花爆竹的行为不劝阻或者劝阻无效后不报告的，由公安机关给予二百元以上五百元以下的罚款。

[第 15 条 · 罚款幅度 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款幅度。罚款数额为二百元以上五百元以下。 -/
def fineInRange (yuan : Nat) : Bool := decide (200 ≤ yuan ∧ yuan ≤ 500)
theorem fineInRange_rule (yuan : Nat) : fineInRange yuan = true ↔ 200 ≤ yuan ∧ yuan ≤ 500 := by simp [fineInRange]
example : fineInRange 200 = true := by decide
example : fineInRange 501 = false := by decide
```

</details>

> 第十六条　在禁止燃放烟花爆竹的区域和地点，施放混合气体礼炮、电子鞭炮、电子礼炮，危害公共安全或者造成环境噪声污染的，依照有关法律、法规予以处罚。

[第 16 条 · 环境噪声污染的处罚转致 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境噪声污染的处罚转致。本条所列行为在禁止区位造成环境噪声污染时，依有关法律法规处罚。 -/
def noiseSanctionReferral (listedConductInProhibitedSite noisePollution : Bool) : Bool := listedConductInProhibitedSite && noisePollution
theorem noiseSanctionReferral_rule (listedConductInProhibitedSite noisePollution : Bool) : noiseSanctionReferral listedConductInProhibitedSite noisePollution = true ↔ listedConductInProhibitedSite = true ∧ noisePollution = true := by simp [noiseSanctionReferral]
example : noiseSanctionReferral true true = true := by decide
example : noiseSanctionReferral true false = false := by decide
```

</details>

> 第十七条　负有燃放烟花爆竹管理职责的部门及其工作人员在燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 17 条 · 处分责任 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分责任。存在所列管理失职违法情形时，对直接责任人员依法给予处分。 -/
def disciplinaryActionRequired (directlyResponsible coveredMisconduct : Bool) : Bool := directlyResponsible && coveredMisconduct
theorem disciplinaryActionRequired_rule (directlyResponsible coveredMisconduct : Bool) : disciplinaryActionRequired directlyResponsible coveredMisconduct = true ↔ directlyResponsible = true ∧ coveredMisconduct = true := by simp [disciplinaryActionRequired]
example : disciplinaryActionRequired true true = true := by decide
example : disciplinaryActionRequired true false = false := by decide
```

</details>

> 第十九条　本条例自2022年5月1日起施行。
> PAGE
> — 6 —

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](宣城市燃放烟花爆竹管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。所查日期须在原文施行日或之后。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20220501 ≤ date)
theorem effectiveFrom_rule (date : Nat) : effectiveFrom date = true ↔ 20220501 ≤ date := by simp [effectiveFrom]
example : effectiveFrom 20220501 = true := by decide
example : effectiveFrom 20220430 = false := by decide
```

</details>

### [宣城市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed)

国家库镜像公布日 2025-12-10，施行日 2026-03-01。

> 第十五条　电梯维护保养单位应当履行下列义务：
> （一）按照安全技术规范以及电梯产品安装使用维护说明书的要求编制电梯维护保养方案；
> （二）按照安全技术规范的要求，指派具有相应资格的人员定期对电梯进行维护保养，落实安全防护措施，保证作业安全；
> （三）制定应急措施和救援预案，每半年至少针对本单位维保的不同类别（类型）电梯进行一次应急演练；
> （四）定期组织对电梯维护保养人员进行安全教育和技能培训，培训记录存档备查；
> （五）对电梯故障等情况及时详细记录；
> （六）及时排除故障，暂时难以排除的，告知电梯使用单位在故障排除前停用电梯，将解决方案书面告知电梯使用单位；
> （七）建立二十四小时应急救援制度，保证应急救援电话畅通，接到电梯困人故障或者事故通知后，维护保养人员应当立即赶赴现场实施救援，城市建成区抵达时间不超过三十分钟，其他区域一般不超过一小时；
> （八）依托统一的电梯应急救援平台，将维护保养记录实时录入电梯安全信息化监管系统；
> （九）法律法规和安全技术规范规定的其他义务。
> 电梯维护保养单位不得通过更改软件程序、变动硬件设施、设置密码等手段设置技术障碍，影响电梯正常运行、修理、维护保养、检验、检测。

[第 15 条 · 维护保养人员到场时限 · 查看 Lean 形式化](宣城市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide
```

</details>

> 第二十三条　本条例自2026年3月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [宣城市青弋江灌区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347)

索引公布日 2017-08-17，施行日 2018-01-01。

> 第一条　为了加强青弋江灌区的建设、管理和保护，合理配置和高效利用水资源，发挥水利工程的社会效益和经济效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等有关法律、行政法规，结合青弋江灌区实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](宣城市青弋江灌区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。所选目的包括加强灌区建设管理保护和合理高效利用水资源。 -/
def irrigationAndWaterObjectives (strengthenDistrictStewardship rationalEfficientWaterUse : Bool) : Bool := strengthenDistrictStewardship && rationalEfficientWaterUse
theorem irrigationAndWaterObjectives_rule (strengthenDistrictStewardship rationalEfficientWaterUse : Bool) : irrigationAndWaterObjectives strengthenDistrictStewardship rationalEfficientWaterUse = true ↔ strengthenDistrictStewardship = true ∧ rationalEfficientWaterUse = true := by simp [irrigationAndWaterObjectives]
example : irrigationAndWaterObjectives true true = true := by decide
example : irrigationAndWaterObjectives true false = false := by decide
```

</details>

> 第十七条　禁止在灌区水利工程管理范围内从事下列活动：
> （一）在河道、渠道、水库内设置影响行洪和输水的物体或者种植林木及高秆作物或者在堤身种树；
> （二）倾倒、堆放、排放影响水利工程安全运行或者污染水体的废弃物；
> （三）在堤身、护堤地和水库大坝、渠道、水闸、电站管理范围内建房、放牧、开渠、打井、爆破、挖窖、挖塘、葬坟、采石、取土、扒口、开采地下资源以及开展集市贸易；
> （四）向水库倾倒垃圾或者渣土，在水库内筑坝拦汊或者填占水库；
> （五）损毁、破坏水利工程设施及其附属设施和设备；
> （六）其他影响水利工程效益发挥、有碍水利工程安全运行的活动。
> 在灌区水利工程保护范围内，不得从事影响水利工程运行和危害水利工程安全的爆破、打井、采石、取土等活动。

[第 17 条 · 水库垃圾倾倒 · 查看 Lean 形式化](宣城市青弋江灌区管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库垃圾倾倒。管理范围内向水库倾倒垃圾属于禁止情形。 -/
def reservoirDumpingProhibited (inManagementScope dumpingGarbageIntoReservoir : Bool) : Bool := inManagementScope && dumpingGarbageIntoReservoir
theorem reservoirDumpingProhibited_rule (inManagementScope dumpingGarbageIntoReservoir : Bool) : reservoirDumpingProhibited inManagementScope dumpingGarbageIntoReservoir = true ↔ inManagementScope = true ∧ dumpingGarbageIntoReservoir = true := by simp [reservoirDumpingProhibited]
example : reservoirDumpingProhibited true true = true := by decide
example : reservoirDumpingProhibited true false = false := by decide
```

</details>

> 第三十三条　本条例自2018年1月1日起施行。
> PAGE
> — 10 —

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](宣城市青弋江灌区管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。所查日期须在原文施行日或之后。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20180101 ≤ date)
theorem effectiveFrom_rule (date : Nat) : effectiveFrom date = true ↔ 20180101 ≤ date := by simp [effectiveFrom]
example : effectiveFrom 20180101 = true := by decide
example : effectiveFrom 20171231 = false := by decide
```

</details>

### [宣纸保护和发展条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8)

索引公布日 2018-04-20，施行日 2018-10-01。

> 第四十二条　违反本条例第三十五条规定，有下列行为之一的，由产品质量监督部门按照下列规定处罚：
> （一）以假充真，以次充好的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额百分之五十以上三倍以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销营业执照。
> （二）冒用或者伪造地理标志产品专用标志；伪造产地，伪造或者冒用他人的厂名、厂址的，责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销营业执照。

[第 42 条 · 第四十二条第（一）项及第（二）项的罚款金额 · 查看 Lean 形式化](宣纸保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十二条第（一）项及第（二）项的罚款金额。以假充真、以次充好的罚款为货值金额的百分之五十至三倍，冒用或伪造相关标志、产地、厂名或厂址的罚款至多等于货值金额 -/
def inferiorOrFakeGoodsFineAmountCompliant (goodsValue fine : Nat) : Prop :=
  goodsValue ≤ 2 * fine ∧ fine ≤ 3 * goodsValue

def falseMarkOrOriginFineAmountCompliant (goodsValue fine : Nat) : Prop :=
  fine ≤ goodsValue

theorem aboveValueFineFailsSecondRange (goodsValue fine : Nat)
    (h : fine > goodsValue) :
    ¬ falseMarkOrOriginFineAmountCompliant goodsValue fine :=
  Nat.not_le_of_gt h

example : inferiorOrFakeGoodsFineAmountCompliant 100 50 ∧
    inferiorOrFakeGoodsFineAmountCompliant 100 300 ∧
    falseMarkOrOriginFineAmountCompliant 100 100 := by
  unfold inferiorOrFakeGoodsFineAmountCompliant falseMarkOrOriginFineAmountCompliant
  decide

example : ¬ inferiorOrFakeGoodsFineAmountCompliant 100 49 ∧
    ¬ inferiorOrFakeGoodsFineAmountCompliant 100 301 ∧
    ¬ falseMarkOrOriginFineAmountCompliant 100 101 := by
  unfold inferiorOrFakeGoodsFineAmountCompliant falseMarkOrOriginFineAmountCompliant
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [宣城市人民代表大会及其常务委员会立法程序规定](原文/宣城市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 决定审批主体](条文补录2201.lean#L25) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [20](宣城市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 日数余量](条文补录001.lean#L14) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L38) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L42) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L28) |
| [宣城市传统村落保护条例](原文/宣城市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 12 条 · 期限余量](数值规则.lean#L24) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 普遍禁止](条文补录701.lean#L14) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [17](宣城市传统村落保护条例.lean#L11) · [第 18 条 · 分项义务](条文补录301.lean#L31) · [第 19 条 · 禁止行为](条文补录001.lean#L41) · [20](宣城市传统村落保护条例.lean#L30) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 并列行为核对](条文补录2301.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L27) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 条件义务](条文补录401.lean#L41) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L31) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 32 条 · 罚款区间](条文补录001.lean#L62) · [第 33 条 · 罚款区间](条文补录001.lean#L75) · [第 34 条 · 罚款区间](条文补录001.lean#L88) · [第 35 条 · 任一情形](条文补录001.lean#L102) · [第 36 条 · 条件义务](条文补录401.lean#L54) · [第 37 条 · 本法规术语与完整定义的双向比对](条文补录14202.lean#L12) · [第 38 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宣城市住宅小区物业管理条例](原文/宣城市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L48) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L39) · [第 5 条 · 分项义务](条文补录301.lean#L64) · [第 6 条 · 分项义务](条文补录301.lean#L85) · [第 7 条 · 职责分工事项](条文补录801.lean#L26) · [第 8 条 · 分项义务](条文补录301.lean#L107) · [第 9 条 · 并列五项任务](条文补录1101.lean#L52) · [10](宣城市住宅小区物业管理条例.lean#L55) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 14 条 · 办理管理主体](条文补录2201.lean#L51) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 17 条 · 全部条件](条文补录001.lean#L119) · [第 18 条 · 期限余量](数值规则.lean#L41) · [第 19 条 · 义务](行为规范001.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L42) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 24 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 25 条 · 工作日数余量](条文补录001.lean#L138) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [28](宣城市住宅小区物业管理条例.lean#L11) · [第 29 条 · 组织实施主体](条文补录2201.lean#L64) · [第 30 条 · 义务](行为规范001.lean#L46) · [第 31 条 · 义务](行为规范001.lean#L50) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 书面方式](条文补录1201.lean#L13) · [第 34 条 · 登记备案要求](条文补录2401.lean#L24) · [第 35 条 · 禁止行为](条文补录001.lean#L152) · [第 36 条 · 数量下限](条文补录101.lean#L55) · [第 37 条 · 条件义务](条文补录401.lean#L80) · [第 38 条 · 条件许可行为](条文补录901.lean#L25) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 40 条 · 条件义务](条文补录401.lean#L93) · [第 41 条 · 义务](行为规范001.lean#L54) · [42](宣城市住宅小区物业管理条例.lean#L29) · [第 43 条 · 阶段义务](条文补录501.lean#L41) · [第 44 条 · 条件义务](条文补录401.lean#L106) · [第 45 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 46 条 · 数量上限](条文补录101.lean#L67) · [第 47 条 · 条件义务](条文补录401.lean#L119) · [第 48 条 · 义务](行为规范001.lean#L58) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 50 条 · 数量下限](条文补录101.lean#L80) · [第 51 条 · 及时办理](条文补录1201.lean#L26) · [第 52 条 · 可选办理方式](条文补录3101.lean#L26) · [第 53 条 · 工作日数余量](条文补录001.lean#L173) · [第 54 条 · 并列两项任务](条文补录1101.lean#L65) · [第 55 条 · 工作日数余量](条文补录001.lean#L196) · [第 56 条 · 罚款区间](条文补录001.lean#L211) · [第 57 条 · 罚款区间](条文补录001.lean#L224) · [第 58 条 · 罚款区间](条文补录001.lean#L237) · [第 59 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 60 条 · 罚款区间](条文补录001.lean#L250) · [第 61 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 63 条 · 何时开始施行](条文补录001.lean#L263) |
| [宣城市养犬管理条例](原文/宣城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 4 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 协助职责核对](条文补录2801.lean#L13) · [第 8 条 · 明示途径核对](条文补录2701.lean#L12) · [9](宣城市养犬管理条例.lean#L11) · [10](宣城市养犬管理条例.lean#L33) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [12](宣城市养犬管理条例.lean#L67) · [第 13 条 · 日数余量](条文补录001.lean#L276) · [第 14 条 · 期限余量](数值规则.lean#L61) · [第 15 条 · 分项义务](条文补录301.lean#L128) · [第 16 条 · 条件义务](条文补录401.lean#L132) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 18 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 任一情形](条文补录001.lean#L292) · [第 20 条 · 任一情形](条文补录001.lean#L309) · [第 21 条 · 法律法规转致](条文补录1001.lean#L39) · [第 22 条 · 日数余量](条文补录001.lean#L326) · [第 23 条 · 何时开始施行](条文补录001.lean#L340) |
| [宣城市居家养老服务条例](原文/宣城市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L372) · [3](宣城市居家养老服务条例.lean#L11) · [4](宣城市居家养老服务条例.lean#L21) · [第 5 条 · 未满周岁](条文补录101.lean#L93) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 9 条 · 义务](行为规范001.lean#L96) · [第 10 条 · 条件许可行为](条文补录901.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L100) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 15 条 · 规定要求核对](条文补录1401.lean#L26) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 支持事项](条文补录1501.lean#L12) · [第 18 条 · 并列两项任务](条文补录1101.lean#L78) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [第 20 条 · 鼓励事项](条文补录1501.lean#L40) · [第 21 条 · 鼓励事项](条文补录1501.lean#L54) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 清单权利适用](条文补录2001.lean#L41) · [26](宣城市居家养老服务条例.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L104) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 何时开始施行](条文补录001.lean#L494) |
| [宣城市敬亭山风景名胜区条例](原文/宣城市敬亭山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L111) · [第 6 条 · 分项义务](条文补录301.lean#L396) · [第 7 条 · 义务](行为规范001.lean#L115) · [第 8 条 · 制定编制主体](条文补录2201.lean#L77) · [第 9 条 · 分句条件义务](条文补录601.lean#L40) · [第 10 条 · 阶段义务](条文补录501.lean#L67) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L119) · [第 16 条 · 普遍禁止](条文补录701.lean#L79) · [第 17 条 · 义务](行为规范001.lean#L123) · [第 18 条 · 义务](行为规范001.lean#L127) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 21 条 · 转引依据与办理记录](条文补录14203.lean#L10) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 24 条 · 义务](行为规范001.lean#L131) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 26 条 · 分项禁止](条文补录301.lean#L420) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 分句条件义务](条文补录601.lean#L66) · [第 29 条 · 罚款区间](条文补录001.lean#L507) · [第 30 条 · 任一情形](条文补录001.lean#L520) · [第 31 条 · 罚款区间](数值规则.lean#L91) · [第 32 条 · 罚款区间](条文补录001.lean#L535) · [第 33 条 · 罚款区间](条文补录001.lean#L548) · [第 34 条 · 罚款区间](条文补录001.lean#L564) · [第 35 条 · 罚款区间](条文补录001.lean#L581) · [第 36 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L25) · [38](宣城市敬亭山风景名胜区条例.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
| [宣城市文明行为促进条例](原文/宣城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L448) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L138) · [18](宣城市文明行为促进条例.lean#L51) · [第 19 条 · 鼓励事项](条文补录1501.lean#L82) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 22 条 · 条件义务](条文补录401.lean#L210) · [第 23 条 · 鼓励事项](条文补录1501.lean#L96) · [24](宣城市文明行为促进条例.lean#L79) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 26 条 · 鼓励事项](条文补录1501.lean#L124) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [37](宣城市文明行为促进条例.lean#L11) · [第 38 条 · 并列三项任务](条文补录1101.lean#L91) · [第 39 条 · 罚款区间](条文补录001.lean#L594) · [第 40 条 · 罚款区间](数值规则.lean#L104) · [第 41 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [42](宣城市文明行为促进条例.lean#L26) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 46 条 · 何时开始施行](条文补录14201.lean#L42) |
| [宣城市民宿促进条例](原文/宣城市民宿促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0) | 22 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L464) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 加强工作](条文补录1701.lean#L12) · [第 11 条 · 主体许可行为](条文补录901.lean#L90) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L129) · [13](宣城市民宿促进条例.lean#L11) · [第 14 条 · 主体许可行为](条文补录901.lean#L103) · [第 15 条 · 并列两项任务](条文补录1101.lean#L104) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 17 条 · 并列三项任务](条文补录1101.lean#L117) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 规定要求核对](条文补录1401.lean#L39) · [第 20 条 · 分项义务](条文补录301.lean#L480) · [第 21 条 · 法律法规转致](条文补录1001.lean#L91) · [第 22 条 · 何时开始施行](条文补录001.lean#L609) |
| [宣城市燃放烟花爆竹管理条例](原文/宣城市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93) | 19 | [1](宣城市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L502) · [3](宣城市燃放烟花爆竹管理条例.lean#L21) · [4](宣城市燃放烟花爆竹管理条例.lean#L32) · [5](宣城市燃放烟花爆竹管理条例.lean#L53) · [6](宣城市燃放烟花爆竹管理条例.lean#L63) · [第 7 条 · 条件义务](条文补录401.lean#L223) · [8](宣城市燃放烟花爆竹管理条例.lean#L74) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 10 条 · 直接负责事项](条文补录801.lean#L116) · [11](宣城市燃放烟花爆竹管理条例.lean#L84) · [第 12 条 · 并列义务](条文补录401.lean#L236) · [第 13 条 · 义务](行为规范001.lean#L12) · [14](宣城市燃放烟花爆竹管理条例.lean#L95) · [15](宣城市燃放烟花爆竹管理条例.lean#L105) · [16](宣城市燃放烟花爆竹管理条例.lean#L116) · [17](宣城市燃放烟花爆竹管理条例.lean#L126) · [第 18 条 · 法律法规转致](条文补录1001.lean#L104) · [19](宣城市燃放烟花爆竹管理条例.lean#L136) |
| [宣城市电梯安全管理条例](原文/宣城市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L518) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 并列两项任务](条文补录1101.lean#L130) · [第 7 条 · 数量下限](条文补录101.lean#L114) · [第 8 条 · 义务](行为规范001.lean#L145) · [第 9 条 · 数量下限](条文补录101.lean#L131) · [第 10 条 · 数量下限](条文补录101.lean#L148) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L82) · [15](宣城市电梯安全管理条例.lean#L13) · [第 16 条 · 条件许可行为](条文补录901.lean#L116) · [第 17 条 · 分项义务](条文补录301.lean#L535) · [第 18 条 · 分项禁止](条文补录301.lean#L555) · [第 19 条 · 罚款区间](条文补录001.lean#L622) · [第 20 条 · 罚款区间](条文补录001.lean#L635) · [第 21 条 · 罚款区间](条文补录001.lean#L648) · [第 22 条 · 责任转致核对](条文补录3301.lean#L12) · [23](施行日期.lean#L1) |
| [宣城市青弋江灌区管理条例](原文/宣城市青弋江灌区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347) | 33 | [1](宣城市青弋江灌区管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 明确事项核对](条文补录3001.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 义务](行为规范001.lean#L152) · [第 6 条 · 义务](行为规范001.lean#L156) · [第 7 条 · 义务](行为规范001.lean#L160) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 分句条件义务](条文补录601.lean#L79) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L262) · [第 12 条 · 办理管理主体](条文补录2201.lean#L90) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 条件义务](条文补录401.lean#L275) · [第 15 条 · 义务](行为规范001.lean#L164) · [第 16 条 · 义务](行为规范001.lean#L168) · [17](宣城市青弋江灌区管理条例.lean#L21) · [第 18 条 · 禁止行为](条文补录001.lean#L661) · [第 19 条 · 禁止](行为规范001.lean#L172) · [第 20 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 21 条 · 条件义务](条文补录401.lean#L288) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 23 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 分句条件义务](条文补录601.lean#L92) · [第 25 条 · 阶段禁止](条文补录501.lean#L80) · [第 26 条 · 罚款区间](数值规则.lean#L117) · [第 27 条 · 罚款区间](条文补录001.lean#L677) · [第 28 条 · 罚款区间](条文补录001.lean#L690) · [第 29 条 · 罚款区间](条文补录001.lean#L704) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [33](宣城市青弋江灌区管理条例.lean#L38) |
| [宣纸保护和发展条例](原文/宣纸保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L179) · [第 5 条 · 义务](行为规范001.lean#L183) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L187) · [第 9 条 · 直接负责事项](条文补录801.lean#L161) · [第 10 条 · 分项义务](条文补录301.lean#L580) · [第 11 条 · 义务](行为规范001.lean#L191) · [第 12 条 · 分项义务](条文补录301.lean#L599) · [第 13 条 · 义务](行为规范001.lean#L195) · [第 14 条 · 义务](行为规范001.lean#L199) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 禁止行为](条文补录001.lean#L717) · [第 17 条 · 义务](行为规范001.lean#L203) · [第 18 条 · 主体许可行为](条文补录901.lean#L129) · [第 19 条 · 分项义务](条文补录301.lean#L618) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 21 条 · 并列两项任务](条文补录1101.lean#L143) · [第 22 条 · 义务](行为规范001.lean#L207) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 24 条 · 义务](行为规范001.lean#L211) · [第 25 条 · 义务](行为规范001.lean#L215) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 29 条 · 并列两项任务](条文补录1101.lean#L156) · [第 30 条 · 义务](行为规范001.lean#L219) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 32 条 · 义务](行为规范001.lean#L223) · [第 33 条 · 义务](行为规范001.lean#L227) · [第 34 条 · 任一情形](条文补录001.lean#L736) · [第 35 条 · 禁止行为](条文补录001.lean#L754) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 37 条 · 工作日数余量](条文补录001.lean#L772) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 40 条 · 罚款区间](数值规则.lean#L130) · [第 41 条 · 责令改正事项核对](条文补录8901.lean#L26) · [42](宣纸保护和发展条例.lean#L11) · [第 43 条 · 任一情形](条文补录001.lean#L785) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 45 条 · 何时开始施行](条文补录14201.lean#L56) |
| [宣城市城市管理条例](原文/宣城市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 并列义务](条文补录401.lean#L158) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 义务](行为规范001.lean#L77) · [第 13 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 14 条 · 分项义务](条文补录301.lean#L152) · [第 15 条 · 分项义务](条文补录301.lean#L170) · [第 16 条 · 普遍禁止](条文补录701.lean#L53) · [第 17 条 · 分项义务](条文补录301.lean#L189) · [第 18 条 · 分项禁止](条文补录301.lean#L211) · [第 19 条 · 规划方案核对](条文补录1401.lean#L13) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 21 条 · 分项义务](条文补录301.lean#L230) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 23 条 · 禁止](行为规范001.lean#L81) · [第 24 条 · 分项禁止](条文补录301.lean#L249) · [第 25 条 · 分项义务](条文补录301.lean#L270) · [第 26 条 · 分项义务](条文补录301.lean#L290) · [第 27 条 · 分项义务](条文补录301.lean#L309) · [第 28 条 · 分项义务](条文补录301.lean#L329) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 30 条 · 分项义务](条文补录301.lean#L348) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 32 条 · 会同办理](条文补录1201.lean#L39) · [第 33 条 · 直接负责事项](条文补录801.lean#L41) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 35 条 · 分句条件义务](条文补录601.lean#L27) · [第 36 条 · 直接负责事项](条文补录801.lean#L56) · [第 37 条 · 条件义务](条文补录401.lean#L171) · [第 38 条 · 各级职责](条文补录701.lean#L66) · [第 39 条 · 义务](行为规范001.lean#L85) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 42 条 · 并列义务](条文补录401.lean#L184) · [第 43 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 44 条 · 主体许可行为](条文补录901.lean#L38) · [第 45 条 · 条件许可行为](条文补录901.lean#L51) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 47 条 · 期限余量](数值规则.lean#L75) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 49 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 50 条 · 义务](行为规范001.lean#L89) · [第 51 条 · 条件权利行使](条文补录901.lean#L64) · [第 52 条 · 罚款区间](条文补录001.lean#L353) · [第 53 条 · 罚款区间](条文补录001.lean#L366) · [第 54 条 · 责令事项核对](条文补录2601.lean#L12) · [第 55 条 · 罚款区间](条文补录001.lean#L380) · [第 56 条 · 罚款区间](条文补录001.lean#L394) · [第 57 条 · 罚款区间](条文补录001.lean#L407) · [第 58 条 · 罚款区间](条文补录001.lean#L420) · [第 59 条 · 任一情形](条文补录001.lean#L433) · [第 60 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 61 条 · 罚款区间](条文补录001.lean#L451) · [第 62 条 · 罚款区间](条文补录001.lean#L466) · [第 63 条 · 罚款区间](条文补录001.lean#L480) · [第 64 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 65 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 66 条 · 法律法规转致](条文补录1001.lean#L52) · [第 67 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 68 条 · 何时开始施行](条文补录14401.lean#L14) |
