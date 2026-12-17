# 泉州市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 626 / 626 个可计条号，其中 611 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第十一条　市遗产保护机构每五年委托第三方专业机构，对泉州世界遗产保护管理规划实施效果进行阶段性评估。评估意见形成专项报告，作为规划继续实施或者调整、修改的重要依据。

[第 11 条 · 阶段性评估的周期、委托、成果及用途 · 查看 Lean 形式化](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阶段性评估的周期、委托、成果及用途。市遗产保护机构每五年委托第三方专业机构评估规划实施效果；评估意见形成专项报告，作为规划继续实施或者调整、修改的重要依据 -/
def stageReviewDue (elapsedYears : Nat) : Bool :=
  decide (0 < elapsedYears) && elapsedYears % 5 == 0

structure StageReview where
  commissionedByMunicipalHeritageBody : Bool
  evaluatedByProfessionalThirdParty : Bool
  assessesPlanImplementation : Bool
  opinionsFormSpecialReport : Bool

def satisfiesReviewRequirements (review : StageReview) : Bool :=
  review.commissionedByMunicipalHeritageBody &&
  review.evaluatedByProfessionalThirdParty &&
  review.assessesPlanImplementation && review.opinionsFormSpecialReport

inductive PlanDecision | continueImplementation | adjust | amend | unrelated

def specialReportIsImportantBasis : PlanDecision → Bool
  | .continueImplementation | .adjust | .amend => true
  | .unrelated => false

theorem fiveYearCycleAndReportUses (cycles : Nat) (positive : 0 < cycles) :
    stageReviewDue (cycles * 5) = true ∧
    specialReportIsImportantBasis .continueImplementation = true ∧
    specialReportIsImportantBasis .adjust = true ∧
    specialReportIsImportantBasis .amend = true := by
  have elapsedPositive : 0 < cycles * 5 := Nat.mul_pos positive (by decide)
  simp [stageReviewDue, elapsedPositive, specialReportIsImportantBasis]

example : stageReviewDue 5 = true ∧
    satisfiesReviewRequirements ⟨true, true, true, true⟩ = true := by decide
example : stageReviewDue 4 = false ∧
    satisfiesReviewRequirements ⟨true, false, true, true⟩ = false := by decide
```

</details>

> 第三十二条　违反本条例第十三条第一款、第二款规定，擅自进行建设工程或者爆破、钻探、挖掘等作业，对遗产或者其历史风貌、安全环境和视廊景观造成破坏的，属于其文物保护单位保护范围、建设控制地带以内的，由文物主管部门依照《中华人民共和国文物保护法》有关规定予以处罚：属于其文物保护单位保护范围、建设控制地带以外的，由有关主管部门按照各自职责依法追究责任。

[第 32 条 · 违法并造成破坏后的责任追究分工 · 查看 Lean 形式化](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法并造成破坏后的责任追究分工。违反第十三条第一款或第二款擅自作业，并造成条文所列任一破坏时，保护范围或建设控制地带以内由文物主管部门依文物保护法处罚，两者以外由有关主管部门依法依职责追责 -/
inductive EnforcementRoute
  | penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw
  | accountabilityByRelevantAuthoritiesWithinTheirDuties
  deriving DecidableEq, Repr

structure HeritageDamage where
  heritage : Bool
  historicalCharacter : Bool
  safetyEnvironment : Bool
  viewCorridor : Bool

def article32Route (violatesArticle13 : Bool)
    (unauthorizedCoveredWork : Bool) (damage : HeritageDamage)
    (inProtectedArea inConstructionControlZone : Bool) : Option EnforcementRoute :=
  if violatesArticle13 && unauthorizedCoveredWork &&
      (damage.heritage || damage.historicalCharacter || damage.safetyEnvironment ||
        damage.viewCorridor) then
    if inProtectedArea || inConstructionControlZone then
      some .penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw
    else
      some .accountabilityByRelevantAuthoritiesWithinTheirDuties
  else
    none

theorem controlZoneRoutesToRelicsAuthority
    (damage : HeritageDamage) (inProtectedArea : Bool)
    (damaged : (damage.heritage || damage.historicalCharacter ||
      damage.safetyEnvironment || damage.viewCorridor) = true) :
    article32Route true true damage inProtectedArea true =
      some .penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw := by
  simp [article32Route, damaged]

example : article32Route true true ⟨false, true, false, false⟩ false false =
    some .accountabilityByRelevantAuthoritiesWithinTheirDuties := by decide
example : article32Route true true ⟨false, false, false, true⟩ true false =
    some .penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw := by decide
example : article32Route true true ⟨false, false, false, false⟩ true false =
    none := by decide
```

</details>

> 第三十五条　违反本条例规定，破坏泉州世界遗产的，市、遗产点所在县（市、区）文物等有关主管部门给予行政处罚后，应当依法向社会公开行政处罚信息。

[第 35 条 · 破坏泉州世界遗产后的行政处罚信息公开 · 查看 Lean 形式化](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏泉州世界遗产后的行政处罚信息公开。违反条例破坏遗产，且市或遗产点所在地县级有关主管部门已经给予行政处罚的，依法向社会公开处罚信息。 -/
def mustDisclosePenalty (violation heritageDamage competentAuthorityImposedPenalty : Bool) : Bool :=
  violation && heritageDamage && competentAuthorityImposedPenalty

theorem disclosureRequiresPriorAdministrativePenalty (violation heritageDamage : Bool) :
    mustDisclosePenalty violation heritageDamage false = false := by
  simp [mustDisclosePenalty]

example : mustDisclosePenalty true true true = true := by decide
example : mustDisclosePenalty true false true = false := by decide
```

</details>

> 第三十七条　对违反本条例规定，破坏泉州世界遗产的行为，法律规定的机关和有关组织可以依法提起公益诉讼。

[第 37 条 · 破坏泉州世界遗产的公益诉讼 · 查看 Lean 形式化](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏泉州世界遗产的公益诉讼。对于违反条例并破坏泉州世界遗产的行为，法律规定的机关或有关组织可以依法提起公益诉讼。 -/
def mayBringAction (violation heritageDamage authorizedAgency authorizedOrganization : Bool) : Bool :=
  violation && heritageDamage && (authorizedAgency || authorizedOrganization)

theorem authorizedOrganizationMayBringPublicInterestAction (authorizedAgency : Bool) :
    mayBringAction true true authorizedAgency true = true := by
  simp [mayBringAction]

example : mayBringAction true true true false = true := by decide
example : mayBringAction true true false false = false := by decide
```

</details>

### [泉州市中山路骑楼建筑保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第十五条　骑楼建筑经鉴定为D级危险房屋且无法采取加固等抢救保护措施或者倒塌、烧毁，确需进行翻建的，所有权人应当按照保护图则的要求编制翻建设计方案，报市城乡规划等主管部门，依法办理相关手续，取得建设工程规划许可证等。
> 经鉴定为D级危险房屋且无法采取加固等抢救保护措施，危及公共安全，但所有权人不明确或者下落不明的，实际管理人可以向骑楼建筑所在街道办事处提出翻建申请；所有权人、实际管理人均不明确或者下落不明的，鲤城区人民政府指定的保护责任人可以向骑楼建筑所在街道办事处提出翻建申请。鲤城区人民政府指定有关部门或者街道办事处代为办理翻建手续，并做好公示和证据保全工作。翻建后骑楼建筑权属不变。

[第 15 条 · 符合条件的骑楼翻建申请主体 · 查看 Lean 形式化](泉州市中山路骑楼建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合条件的骑楼翻建申请主体。危及公共安全且属不可加固抢救的D级危险房屋时，所有权人不明或失联的，由实际管理人申请，后者也不明或失联时由指定保护责任人申请 -/
inductive SubstituteApplicant where
  | actualManager | designatedProtector
def mayApplyForReconstruction (qualifyingDanger ownerUnavailable managerUnavailable : Bool)
    (applicant : SubstituteApplicant) : Bool :=
  qualifyingDanger && ownerUnavailable &&
    (match applicant with
    | .actualManager => !managerUnavailable
    | .designatedProtector => managerUnavailable)
theorem managerTakesPriority (qualifyingDanger ownerUnavailable : Bool) :
    mayApplyForReconstruction qualifyingDanger ownerUnavailable false .designatedProtector = false := by
  simp [mayApplyForReconstruction]
example : mayApplyForReconstruction true true false .actualManager = true := by decide
example : mayApplyForReconstruction true true true .designatedProtector = true := by decide
example : mayApplyForReconstruction true false false .actualManager = false := by decide
```

</details>

### [泉州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357)

按索引 2024-12-06 公布版本，2024-12-06 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](泉州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [泉州市传承弘扬创新发展“晋江经验”条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc)

索引公布日 2026-05-29，施行日 2026-08-20。

> 第五十四条　市、县（市、区）人民政府及其有关部门应当建立容错纠错机制，对国家工作人员在探索创新中出现偏差、失误或者未能实现预期目标，但决策和实施程序未违反法律、法规规定，符合国家和省、市发展和改革方向，且勤勉尽责、未谋取私利、未恶意串通损害公共利益的，予以免除或者减轻责任。

[第 54 条 · 国家工作人员在探索创新中的容错纠错 · 查看 Lean 形式化](泉州市传承弘扬创新发展“晋江经验”条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家工作人员在探索创新中的容错纠错。将三种结果之一、程序合法、符合发展改革方向、勤勉尽责和两项消极条件合并，结论保留免除或减轻责任的选择。 -/
def responsibilityRelief (deviation mistake missedGoal lawful aligned diligent privateGain maliciousCollusionHarmingPublic : Bool) : Bool :=
  (deviation || mistake || missedGoal) && lawful && aligned && diligent &&
    !privateGain && !maliciousCollusionHarmingPublic

theorem missedGoalQualifiesForRelief (deviation mistake : Bool) :
    responsibilityRelief deviation mistake true true true true false false = true := by
  simp [responsibilityRelief]

example : responsibilityRelief false true false true true true false false = true := by decide
example : responsibilityRelief false false true true true true true false = false := by decide
```

</details>

> 第五十六条　本条例自2026年8月20日起施行。

[第 56 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260820 day

theorem boundary : ¬ started 20260819 ∧ started 20260820 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [泉州市华侨历史遗存保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6)

索引公布日 2024-10-10，施行日 2025-01-01。

> 第二十三条　市、县（市、区）华侨历史遗存管理部门对华侨历史遗存保护状况适时开展检查，发现问题及时督促整改。

[第 23 条 · 检查及及时督促整改 · 查看 Lean 形式化](泉州市华侨历史遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查及及时督促整改。市、县（市、区）华侨历史遗存管理部门适时检查保护状况，发现问题时增加及时督促整改义务 -/
inductive InspectionDuty where
  | inspectWhenAppropriate
  | urgePromptRectification
  deriving DecidableEq

def inspectionDuties (problemFound : Bool) : List InspectionDuty :=
  [.inspectWhenAppropriate] ++ (if problemFound then [.urgePromptRectification] else [])

theorem inspectionFindingRequiresPromptRectification (problemFound : Bool)
    (finding : problemFound = true) :
    InspectionDuty.inspectWhenAppropriate ∈ inspectionDuties problemFound ∧
    InspectionDuty.urgePromptRectification ∈ inspectionDuties problemFound := by
  subst problemFound
  decide

example : InspectionDuty.urgePromptRectification ∈ inspectionDuties true := by decide
example : InspectionDuty.urgePromptRectification ∉ inspectionDuties false := by decide
```

</details>

### [泉州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f)

索引公布日 2021-11-01，施行日 2022-01-01。

> 第二十二条　国有历史建筑，管理人为保护责任人；管理人不明确的，使用人为保护责任人；管理人不明确并且没有使用人的，由县（市、区）人民政府指定保护责任人。
> 非国有历史建筑，所有权人为保护责任人；所有权人下落不明或者房屋权属不清的，管理人或者使用人为保护责任人；所有权人与管理人或者使用人另有约定的，从其约定；所有权人、管理人、使用人均不明确或者下落不明的，由县（市、区）人民政府指定保护责任人并公示。
> 单位或者个人对指定的历史建筑保护责任人提出异议的，县（市、区）人民政府应当在收到异议的三十日内决定是否调整，并书面告知异议申请人、保护责任人，决定调整的应当重新公示。

[第 22 条 · 第三款的指定异议处理 · 查看 Lean 形式化](泉州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的指定异议处理。收到对指定保护责任人的异议后，县级人民政府须在三十日内作出决定，书面告知双方，决定调整时还须重新公示 -/
def objectionHandlingComplies (decisionDays : Nat)
    (notifiedApplicant notifiedResponsiblePerson adjusted publicizedAgain : Bool) : Prop :=
  decisionDays ≤ 30 ∧ notifiedApplicant = true ∧ notifiedResponsiblePerson = true ∧
    (adjusted = true → publicizedAgain = true)

theorem lateObjectionDecisionFails (days : Nat)
    (notifiedApplicant notifiedResponsiblePerson adjusted publicizedAgain : Bool)
    (late : 30 < days) :
    ¬ objectionHandlingComplies days notifiedApplicant notifiedResponsiblePerson adjusted publicizedAgain :=
  fun compliant => (Nat.not_le_of_gt late) compliant.1

example : objectionHandlingComplies 30 true true false false := by
  unfold objectionHandlingComplies
  decide

example : ¬ objectionHandlingComplies 30 true true true false := by
  unfold objectionHandlingComplies
  decide
```

</details>

### [泉州市孤独症儿童关爱服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69)

索引公布日 2026-03-31，施行日 2026-04-02。

> 第三十条　孤独症儿童权益遭受侵害或者孤独症儿童造成他人损害，需要法律援助或者司法救助的，法律援助机构或者公安机关、人民检察院、人民法院和司法行政部门应当给予帮助，依法为其提供法律援助或者司法救助。

[第 30 条 · 法律援助或司法救助的帮助义务 · 查看 Lean 形式化](泉州市孤独症儿童关爱服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助或司法救助的帮助义务。权益受侵害或造成他人损害的孤独症儿童有法律援助或司法救助需要时，有关机构应给予帮助 -/
def childAidHelpRequired (rightsInfringed harmedAnother needsLegalAid needsJudicialRelief : Bool) : Bool :=
  (rightsInfringed || harmedAnother) && (needsLegalAid || needsJudicialRelief)

theorem noAidDutyWithoutNeed (rightsInfringed harmedAnother : Bool) :
    childAidHelpRequired rightsInfringed harmedAnother false false = false := by
  simp [childAidHelpRequired]

example : childAidHelpRequired false true false true = true := by decide
example : childAidHelpRequired true false false false = false := by decide
```

</details>

### [泉州市市区内沟河保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第一条　为了加强市区内沟河管理，保护内沟河生态环境和传统风貌，发挥内沟河的防洪、排涝、景观等综合效益，发掘和保护城市历史文化，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国防洪法》《福建省河道保护管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的内沟河综合效益 · 查看 Lean 形式化](泉州市市区内沟河保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的内沟河综合效益。将列明的防洪、排涝和景观作为综合效益实例 -/
def coversListedBenefits (floodControl drainage landscape : Bool) : Bool :=
  floodControl && drainage && landscape
theorem missingLandscape (floodControl drainage : Bool) :
    coversListedBenefits floodControl drainage false = false := by
  simp [coversListedBenefits]
example : coversListedBenefits true true true = true := by decide
example : coversListedBenefits false true true = false := by decide
```

</details>

### [泉州市文化旅游发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad)

索引公布日 2022-12-02，施行日 2023-01-01。

> 第六条　文化旅游主管部门设立文化旅游专家智库，由国内法律、文化遗产、建筑园林、文化创意设计、酒店民宿、智慧旅游等方面的专家组成，为文化旅游发展的顶层设计、规划编制、招商选资、考核评估和法治保障等提供决策咨询和技术指导。

[第 6 条 · 专家智库设立与提供服务 · 查看 Lean 形式化](泉州市文化旅游发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家智库设立与提供服务。文化旅游主管部门设立智库并提供决策咨询和技术指导 -/
def coversExpertBankDuties (established consultation technicalGuidance : Bool) : Bool :=
  established && consultation && technicalGuidance
theorem consultationNeeded (established technicalGuidance : Bool) :
    coversExpertBankDuties established false technicalGuidance = false := by
  simp [coversExpertBankDuties]
example : coversExpertBankDuties true true true = true := by decide
example : coversExpertBankDuties false true true = false := by decide
```

</details>

> 第三十三条　市、县（市、区）人民政府应当完善旅游投诉统一受理与分类分级的办理机制。在主要交通枢纽、旅游景区、游客中心、酒店、购物广场等公共场所公布文化旅游投诉、举报的途径和方式。
> 支持有条件的地方根据需要依法设立文化旅游巡回审判点、警务室等，及时化解旅游纠纷矛盾，保障旅游者合法权益。
> 4.  法律责任

[第 33 条 · 旅游投诉机制与公开渠道 · 查看 Lean 形式化](泉州市文化旅游发展促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游投诉机制与公开渠道。统一受理并分类分级办理，同时公布投诉举报途径和方式 -/
def complaintMechanismComplete (unifiedIntake categorizedTieredHandling publishedChannels : Bool) : Bool :=
  unifiedIntake && categorizedTieredHandling && publishedChannels
theorem classificationNeeded (unifiedIntake publishedChannels : Bool) :
    complaintMechanismComplete unifiedIntake false publishedChannels = false := by
  simp [complaintMechanismComplete]
example : complaintMechanismComplete true true true = true := by decide
example : complaintMechanismComplete true true false = false := by decide
```

</details>

> 第三十六条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
> 5.  附 则

[第 36 条 · 已有法律责任规定的适用 · 查看 Lean 形式化](泉州市文化旅游发展促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有法律责任规定的适用。存在违反本条例的行为且法律法规已有责任规定时从其规定 -/
def refersToExistingLiability (violatesOrdinance existingLiability : Bool) : Bool :=
  violatesOrdinance && existingLiability
theorem violationNeeded (existingLiability : Bool) :
    refersToExistingLiability false existingLiability = false := by
  simp [refersToExistingLiability]
example : refersToExistingLiability true true = true := by decide
example : refersToExistingLiability true false = false := by decide
```

</details>

### [泉州市晋江洛阳江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第二条　本条例适用于本市行政区域内晋江、洛阳江流域的规划、保护和污染防治。法律、法规对流域水生态环境保护另有规定的，从其规定。
> 本条例所称晋江流域，系指晋江源头至虫寻埔枪城出海口所有干支流的集水范围，包含外引工程龙门滩水库流域；所称洛阳江流域，系指洛阳江源头至洛阳桥闸出海口所有干支流的集水范围。
> 本条例所称晋江流域上游地区，系指晋江金鸡拦河闸以上地区。

[第 2 条 · 本市行政区域内流域规划、保护及污染防治 · 查看 Lean 形式化](泉州市晋江洛阳江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内流域规划、保护及污染防治。市域内的晋江或洛阳江流域相关事项纳入适用范围，另有规定时优先适用 -/
inductive Catchment where
  | jinjiang | longmentan | luoyang | other
def localRuleApplies (inCity coveredActivity overridingRule : Bool) (area : Catchment) : Bool :=
  inCity && coveredActivity && !overridingRule &&
    (match area with | .other => false | _ => true)
theorem reservoirHasPriorityRule (inCity coveredActivity : Bool) :
    localRuleApplies inCity coveredActivity true .longmentan = false := by
  simp [localRuleApplies]
example : localRuleApplies true true false .longmentan = true := by decide
example : localRuleApplies true true false .other = false := by decide
```

</details>

> 第六条　晋江、洛阳江流域水生态环境保护实行河湖长制，健全市、县、乡三级河湖长责任体系，分级分段组织领导本行政区域内晋江、洛阳江流域的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。
> 健全河湖长巡河制度，定期开展河湖长巡河活动，协调解决涉河湖重大问题。

[第 6 条 · 河湖长责任体系与巡河制度 · 查看 Lean 形式化](泉州市晋江洛阳江流域水环境保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长责任体系与巡河制度。覆盖市、县、乡三级责任并安排定期巡河 -/
def completesRiverChiefSystem (city county township regularPatrol : Bool) : Bool :=
  city && county && township && regularPatrol
theorem townshipRequired (city county regularPatrol : Bool) :
    completesRiverChiefSystem city county false regularPatrol = false := by
  simp [completesRiverChiefSystem]
example : completesRiverChiefSystem true true true true = true := by decide
example : completesRiverChiefSystem true true true false = false := by decide
```

</details>

> 第十五条　在饮用水水源准保护区内禁止从事下列行为：
> （一）设置排污口；
> （二）破坏湿地、毁林开荒、损害植被等破坏水环境生态平衡的行为；
> （三）设置易溶性、有毒有害废弃物暂存和转运站；
> （四）新建、扩建其他对水体污染严重或者改建增加排污量的建设项目；
> （五）使用含磷洗涤剂、高残留农药，滥用化肥；
> （六）法律、法规禁止的其他行为。
> 在饮用水水源二级保护区内除准保护区规定的禁止行为外，还禁止从事下列行为：
> （一）新建、改建、扩建其他排放污染物的建设项目；
> （二）建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
> （三）设立装卸垃圾、粪便、油类和有毒有害物品的码头；
> （四）围垦河道、滩地或者在河道、水库等采石、采砂、取土、弃置砂石；
> （五）建设畜禽养殖场、养殖小区；
> （六）修建墓地；
> （七）法律、法规禁止的其他行为。
> 在饮用水水源一级保护区内除准保护区、二级保护区规定的禁止行为外，还禁止从事下列行为：
> （一）网箱养殖、旅游、游泳、垂钓、餐饮或者其他可能污染饮用水水体的活动；
> （二）新建、改建、扩建与供水设施和保护水源无关的建设项目；
> （三）堆置、存放和填埋工业废渣、城乡垃圾、粪便或者其他废弃物；
> （四）法律、法规禁止的其他行为。

[第 15 条 · 饮用水水源保护区禁止行为的累加 · 查看 Lean 形式化](泉州市晋江洛阳江流域水环境保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区禁止行为的累加。准保护区禁止设置排污口，二级追加修建墓地，一级追加游泳 -/
inductive WaterZone where
  | quasi | secondary | primary
inductive WaterActivity where
  | installOutlet | buildCemetery | swim
def selectedActivityProhibited : WaterZone → WaterActivity → Bool
  | _, .installOutlet => true
  | .secondary, .buildCemetery => true
  | .primary, _ => true
  | _, _ => false
theorem outletBannedInEveryZone (zone : WaterZone) :
    selectedActivityProhibited zone .installOutlet = true := by
  cases zone <;> rfl
example : selectedActivityProhibited .primary .buildCemetery = true := by decide
example : selectedActivityProhibited .secondary .swim = false := by decide
```

</details>

> 第三十条　本条例自2020年1月1日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](泉州市晋江洛阳江流域水环境保护条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码比较2020年1月1日施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterOriginalStart (year month day : Nat) : Bool :=
  decide (20200101 ≤ year * 10000 + month * 100 + day)
theorem startDateIncluded : onOrAfterOriginalStart 2020 1 1 = true := by decide
example : onOrAfterOriginalStart 2020 1 2 = true := by decide
example : onOrAfterOriginalStart 2019 12 31 = false := by decide
```

</details>

### [泉州市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30)

索引公布日 2021-04-16，施行日 2021-07-01。

> 第十四条　下列建筑未按照停车泊位配建标准和设计规范配建停车泊位，应当补建：
> （一）机场、火车站、码头、客运站、公共交通枢纽站；
> （二）医院、学校、公园、影剧院、体育场、博物馆、图书馆、海丝史迹、旅游集散中心、公务办公楼以及服务窗口单位的办公场所；
> （三）金融、商场、旅馆、餐饮、娱乐等大中型经营场所。

[第 14 条 · 列举建筑配建不足的补建义务 · 查看 Lean 形式化](泉州市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举建筑配建不足的补建义务。以列举建筑类别和未按停车泊位配建标准及设计规范配建为条件。 -/
inductive BuildingClass where
  | passengerTransport
  | listedPublicVenueOrOffice
  | mediumOrLargeCommercialVenue
  | other

def mustAddSpaces (building : BuildingClass) (compliant : Bool) : Bool :=
  match building with
  | .passengerTransport | .listedPublicVenueOrOffice | .mediumOrLargeCommercialVenue =>
      !compliant
  | .other => false

theorem listedBuildingsWithNoncompliantParkingMustAddSpaces
    (building : BuildingClass) (listed : building ≠ .other) :
    mustAddSpaces building false = true := by
  cases building <;> simp_all [mustAddSpaces]

example : mustAddSpaces .mediumOrLargeCommercialVenue false = true := by decide
example : mustAddSpaces .passengerTransport true = false := by decide
```

</details>

> 第十六条　道路红线外与建筑物之间的公共空间、待建土地、空闲厂区、边角空地、未投入使用的道路等场所，可以依法设置临时停车场。道路红线外与建筑物之间的公共空间，由公安机关交通管理部门会同城市管理主管部门组织设置，属于业主共有的，需经物业管理相关法律、法规规定的业主同意。其他临时停车场由城市管理主管部门组织设置。临时停车场设置和监督管理办法由市人民政府制定。

[第 16 条 · 道路红线外与建筑物之间公共空间的临时停车场 · 查看 Lean 形式化](泉州市机动车停车管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路红线外与建筑物之间公共空间的临时停车场。该类公共空间由交管部门会同城管部门组织设置，业主共有时还需依法取得业主同意。 -/
def publicSpaceParkingConditions (jointlyOrganized ownersShare lawfulOwnersConsent : Bool) : Bool :=
  jointlyOrganized && (!ownersShare || lawfulOwnersConsent)

theorem sharedPublicSpaceRequiresOwnersConsent (jointlyOrganized : Bool) :
    publicSpaceParkingConditions jointlyOrganized true false = false := by
  simp [publicSpaceParkingConditions]

example : publicSpaceParkingConditions true true true = true := by decide
example : publicSpaceParkingConditions false false false = false := by decide
```

</details>

> 第三十四条　任何单位和个人不得有下列行为：
> 损坏停车设备、设施，涂改停车泊位标志、标线；
> 擅自设置固定或者可移动障碍物，阻碍机动车停放、通行；
> 在未取得所有权或者专属使用权的停车泊位上设置地桩、地锁；
> 在停车场内随意丢弃生活垃圾或者其他废弃物；
> （五）其他影响停车场正常使用的行为。

[第 34 条 · 停车泊位地桩地锁 · 查看 Lean 形式化](泉州市机动车停车管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车泊位地桩地锁。第三项适用于设置地桩或地锁且未取得泊位所有权或专属使用权的情况。 -/
def parkingBarrierProhibited (post lock ownership exclusiveUse : Bool) : Bool :=
  (post || lock) && !(ownership || exclusiveUse)

theorem lockWithoutEitherRightIsProhibited (post : Bool) :
    parkingBarrierProhibited post true false false = true := by
  simp [parkingBarrierProhibited]

example : parkingBarrierProhibited true false false false = true := by decide
example : parkingBarrierProhibited false true false true = false := by decide
```

</details>

### [泉州市海上丝绸之路史迹保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8)

国家库快照版本 4028abcc61277793016127fb0fe63bf8。

> 第一条　为了加强对泉州市海上丝绸之路史迹（以下简称"海丝史迹"）的保护，促进海丝史迹的合理利用，继承优秀的历史文化遗产，根据《中华人民共和国文物保护法》、《福建省文物保护管理条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](泉州市海上丝绸之路史迹保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。本条列明加强海丝史迹保护、促进合理利用和继承优秀历史文化遗产三项目的，并另述制定依据及本市实际 -/
inductive LegislativeConsideration
  | protectMaritimeSilkRoadSites | promoteReasonableUse | inheritCulturalHeritage
  | nationalCulturalRelicsLaw | fujianCulturalRelicsRegulation | localCircumstances
  deriving DecidableEq, Repr

def isStatedPurpose : LegislativeConsideration → Bool
  | .protectMaritimeSilkRoadSites | .promoteReasonableUse | .inheritCulturalHeritage => true
  | _ => false

theorem protectionAndReasonableUseArePurposes :
    isStatedPurpose .protectMaritimeSilkRoadSites = true ∧
    isStatedPurpose .promoteReasonableUse = true := by decide

example : isStatedPurpose .inheritCulturalHeritage = true := by decide
example : isStatedPurpose .nationalCulturalRelicsLaw = false := by decide
```

</details>

> 第六条　市、县（市、区）人民政府根据实际需要，对列入文物保护单位的海丝史迹，设置专门机构或者指定机构、专人负责管理；对指定专人负责管理或者尚未核定公布为文物保护单位的海丝史迹，可以聘请文物保护员进行保护管理。

[第 6 条 · 海丝史迹聘请文物保护员 · 查看 Lean 形式化](泉州市海上丝绸之路史迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海丝史迹聘请文物保护员。对指定专人负责管理或尚未核定公布为文物保护单位的海丝史迹，可以聘请文物保护员。 -/
def mayHireConservationStaff (individualDesignated publishedProtectedSite : Bool) : Bool :=
  individualDesignated || !publishedProtectedSite

theorem designatedIndividualAllowsConservationStaff (publishedProtectedSite : Bool) :
    mayHireConservationStaff true publishedProtectedSite = true := by
  rfl

example : mayHireConservationStaff false false = true := by decide
example : mayHireConservationStaff false true = false := by decide
```

</details>

### [泉州市社会信用条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441)

索引公布日 2025-10-10，施行日 2026-01-01。

> 第十二条　社会信用服务机构、行业协会商会以及其他企业事业单位等可以依法记录自身在生产经营和提供服务过程中产生和获取的市场信用信息。
> 鼓励社会信用服务机构、行业协会商会以及其他企业事业单位等在不违反国家保密规定、不损害公共利益，并取得社会信用主体的书面授权后，依法向市公共信用信息平台共享市场信用信息。
> 提供市场信用信息应当对其合法性、真实性、准确性负责。

[第 12 条 · 第二款的共享鼓励条件 · 查看 Lean 形式化](泉州市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的共享鼓励条件。针对适用主体依法向市平台共享市场信用信息的情形，核对保密、公共利益和书面授权三项条件 -/
def sharingEncouraged (lawfulSharing compliesWithSecrecy protectsPublicInterest writtenAuthorization : Bool) : Bool :=
  lawfulSharing && compliesWithSecrecy && protectsPublicInterest && writtenAuthorization

theorem noEncouragementWithoutWrittenAuthorization (lawfulSharing compliesWithSecrecy protectsPublicInterest : Bool) :
    sharingEncouraged lawfulSharing compliesWithSecrecy protectsPublicInterest false = false := by
  simp [sharingEncouraged]

example : sharingEncouraged true true true true = true := by decide
example : sharingEncouraged true true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例](原文/“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [11](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L51) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 分项禁止](条文补录301.lean#L31) · [第 20 条 · 及时办理](条文补录1201.lean#L26) · [第 21 条 · 及时办理](条文补录1201.lean#L39) · [第 22 条 · 直接负责事项](条文补录801.lean#L11) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 25 条 · 统筹协调职责核对](条文补录2801.lean#L26) · [第 26 条 · 加强工作](条文补录1701.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L20) · [第 28 条 · 加强工作](条文补录1701.lean#L25) · [第 29 条 · 并列两项任务](条文补录1101.lean#L13) · [第 30 条 · 鼓励事项](条文补录1501.lean#L12) · [第 31 条 · 责任转致核对](条文补录3301.lean#L12) · [32](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L89) · [第 33 条 · 罚款区间](条文补录001.lean#L14) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [35](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L13) · [37](“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例.lean#L26) · [第 38 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L28) |
| [泉州市中山路骑楼建筑保护条例](原文/泉州市中山路骑楼建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 条件义务](条文补录401.lean#L28) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L27) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 并列两项任务](条文补录1101.lean#L26) · [第 7 条 · 周期办理](条文补录1201.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 义务](行为规范001.lean#L39) · [第 12 条 · 义务](行为规范001.lean#L43) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L14) · [15](泉州市中山路骑楼建筑保护条例.lean#L11) · [第 16 条 · 期限余量](数值规则.lean#L24) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 组织实施主体](条文补录2201.lean#L12) · [第 19 条 · 并列义务](条文补录401.lean#L41) · [第 20 条 · 禁止行为](条文补录001.lean#L41) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 23 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L47) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 27 条 · 普遍禁止](条文补录701.lean#L14) · [第 28 条 · 普遍禁止](条文补录701.lean#L27) · [第 29 条 · 法律法规转致](条文补录1001.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L63) · [第 31 条 · 罚款区间](条文补录001.lean#L76) · [第 32 条 · 分句条件义务](条文补录601.lean#L27) · [第 33 条 · 罚款区间](条文补录001.lean#L89) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 35 条 · 义务](行为规范001.lean#L51) · [第 36 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 37 条 · 何时开始施行](条文补录001.lean#L103) |
| [泉州市人民代表大会及其常务委员会立法条例](原文/泉州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L53) · [第 5 条 · 义务](行为规范001.lean#L58) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 8 条 · 主体许可行为](条文补录901.lean#L12) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 报告报送要求](条文补录2401.lean#L11) · [第 11 条 · 督促职责核对](条文补录2801.lean#L39) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L65) · [第 13 条 · 日数余量](条文补录001.lean#L116) · [第 14 条 · 义务](行为规范001.lean#L62) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L54) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 报告报送要求](条文补录2401.lean#L24) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L52) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 30 条 · 条件许可行为](条文补录901.lean#L25) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 阶段义务](条文补录501.lean#L15) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 34 条 · 条件义务](条文补录401.lean#L67) · [第 35 条 · 报告报送要求](条文补录2401.lean#L37) · [第 36 条 · 报告报送要求](条文补录2401.lean#L50) · [37](泉州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 40 条 · 可选决策程序](条文补录3101.lean#L68) · [第 41 条 · 过半数](条文补录101.lean#L26) · [第 42 条 · 可选决策程序](条文补录3101.lean#L82) · [第 43 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 44 条 · 日数余量](条文补录001.lean#L129) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 46 条 · 及时办理](条文补录1201.lean#L65) · [第 47 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 49 条 · 日数余量](条文补录001.lean#L142) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 地方解释的效力层级](条文补录18601.lean#L43) · [第 52 条 · 义务](行为规范001.lean#L66) · [第 53 条 · 日数余量](条文补录001.lean#L157) · [第 54 条 · 直接负责事项](条文补录801.lean#L26) · [第 55 条 · 任一情形](条文补录001.lean#L171) · [第 56 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 57 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 59 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 60 条 · 日数余量](条文补录001.lean#L188) · [第 61 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 62 条 · 通知告知要求](条文补录2401.lean#L63) · [第 63 条 · 条件义务](条文补录401.lean#L80) · [第 64 条 · 主体许可行为](条文补录901.lean#L38) · [第 65 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 66 条 · 何时开始施行](条文补录14201.lean#L14) |
| [泉州市传承弘扬创新发展“晋江经验”条例](原文/泉州市传承弘扬创新发展“晋江经验”条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14202.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 6 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 并列三项任务](条文补录1101.lean#L52) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 并列两项任务](条文补录1101.lean#L65) · [第 15 条 · 日数余量](条文补录001.lean#L201) · [第 16 条 · 推进职责核对](条文补录2801.lean#L65) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L81) · [第 21 条 · 义务](行为规范001.lean#L85) · [第 22 条 · 义务](行为规范001.lean#L89) · [第 23 条 · 并列三项任务](条文补录1101.lean#L78) · [第 24 条 · 并列四项任务](条文补录1101.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L93) · [第 26 条 · 并列两项任务](条文补录1101.lean#L104) · [第 27 条 · 支持职责核对](条文补录2801.lean#L78) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 29 条 · 义务](行为规范001.lean#L97) · [第 30 条 · 并列三项任务](条文补录1101.lean#L117) · [第 31 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 32 条 · 并列两项任务](条文补录1101.lean#L130) · [第 33 条 · 义务](行为规范001.lean#L101) · [第 34 条 · 义务](行为规范001.lean#L105) · [第 35 条 · 并列两项任务](条文补录1101.lean#L143) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 39 条 · 义务](行为规范001.lean#L109) · [第 40 条 · 义务](行为规范001.lean#L113) · [第 41 条 · 层级履行核对](条文补录4701.lean#L13) · [第 42 条 · 并列三项任务](条文补录1101.lean#L156) · [第 43 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 45 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 46 条 · 加强工作](条文补录1701.lean#L38) · [第 47 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 48 条 · 义务与禁止](条文补录601.lean#L40) · [第 49 条 · 义务](行为规范001.lean#L117) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 51 条 · 会同办理](条文补录1201.lean#L78) · [第 52 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L142) · [54](泉州市传承弘扬创新发展“晋江经验”条例.lean#L11) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L155) · [56](施行日期.lean#L1) |
| [泉州市华侨历史遗存保护条例](原文/泉州市华侨历史遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 8 条 · 专家库的设立记录](条文补录12001.lean#L12) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L93) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 12 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 13 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 14 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 15 条 · 并列两项任务](条文补录1101.lean#L169) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 适用语境与履行义务](条文补录14204.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 并列原则核对](条文补录1401.lean#L39) · [第 21 条 · 条件许可行为](条文补录901.lean#L51) · [第 22 条 · 鼓励事项](条文补录1501.lean#L40) · [23](泉州市华侨历史遗存保护条例.lean#L11) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L124) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 28 条 · 开展活动](条文补录1701.lean#L64) · [第 29 条 · 并列两项任务](条文补录1101.lean#L182) · [第 30 条 · 并列两项任务](条文补录1101.lean#L195) · [第 31 条 · 鼓励事项](条文补录1501.lean#L68) · [第 32 条 · 责任转致核对](条文补录3301.lean#L26) · [第 33 条 · 罚款区间](数值规则.lean#L37) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 36 条 · 何时开始施行](条文补录001.lean#L216) |
| [泉州市历史文化名城保护条例](原文/泉州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 9 条 · 条件义务](条文补录401.lean#L119) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 12 条 · 加强工作](条文补录1701.lean#L77) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 15 条 · 普遍禁止](条文补录701.lean#L40) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [22](泉州市历史文化名城保护条例.lean#L11) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 组织职责核对](条文补录2801.lean#L117) · [第 25 条 · 普遍禁止](条文补录701.lean#L53) · [第 26 条 · 组织实施主体](条文补录2201.lean#L25) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 28 条 · 规定要求核对](条文补录1401.lean#L65) · [第 29 条 · 条件义务](条文补录401.lean#L132) · [第 30 条 · 层级履行核对](条文补录4701.lean#L43) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 32 条 · 并列三项任务](条文补录1101.lean#L208) · [第 33 条 · 支持事项](条文补录1501.lean#L96) · [第 34 条 · 规定要求核对](条文补录1401.lean#L78) · [第 35 条 · 并列三项任务](条文补录1101.lean#L221) · [第 36 条 · 加强工作](条文补录1701.lean#L90) · [第 37 条 · 层级履行核对](条文补录4701.lean#L58) · [第 38 条 · 鼓励事项](条文补录1501.lean#L110) · [第 39 条 · 法律法规转致](条文补录1001.lean#L65) · [第 40 条 · 罚款区间](条文补录001.lean#L229) · [第 41 条 · 罚款区间](数值规则.lean#L52) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 43 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L246) |
| [泉州市孤独症儿童关爱服务促进条例](原文/泉州市孤独症儿童关爱服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 加强工作](条文补录1701.lean#L116) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 支持事项](条文补录1501.lean#L124) · [第 11 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 并列义务](条文补录401.lean#L158) · [第 20 条 · 鼓励事项](条文补录1501.lean#L138) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 25 条 · 支持事项](条文补录1501.lean#L152) · [第 26 条 · 支持事项](条文补录1501.lean#L166) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 28 条 · 可选办理方式](条文补录3101.lean#L110) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [30](泉州市孤独症儿童关爱服务促进条例.lean#L11) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 35 条 · 何时开始施行](条文补录001.lean#L259) |
| [泉州市市区内沟河保护管理条例](原文/泉州市市区内沟河保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a) | 37 | [1](泉州市市区内沟河保护管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列三项任务](条文补录1101.lean#L234) · [第 7 条 · 鼓励事项](条文补录1501.lean#L180) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L131) · [第 11 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 12 条 · 组织实施事项](条文补录1701.lean#L129) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 日数余量](条文补录001.lean#L272) · [第 15 条 · 分句条件义务](条文补录601.lean#L92) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [第 17 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 18 条 · 期限余量](数值规则.lean#L65) · [第 19 条 · 直接负责事项](条文补录801.lean#L101) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 21 条 · 会同办理](条文补录1201.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L135) · [第 23 条 · 普遍禁止](条文补录701.lean#L66) · [第 24 条 · 分项禁止](条文补录301.lean#L108) · [第 25 条 · 制定文件](条文补录1601.lean#L233) · [第 26 条 · 并列五项任务](条文补录1101.lean#L247) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 28 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 29 条 · 规划方案核对](条文补录1401.lean#L104) · [第 30 条 · 法律法规转致](条文补录1001.lean#L91) · [第 31 条 · 罚款区间](条文补录001.lean#L287) · [第 32 条 · 罚款区间](条文补录001.lean#L300) · [第 33 条 · 罚款区间](条文补录001.lean#L314) · [第 34 条 · 任一情形](条文补录001.lean#L333) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 37 条 · 何时开始施行](条文补录14201.lean#L31) |
| [泉州市文化旅游发展促进条例](原文/泉州市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L195) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [6](泉州市文化旅游发展促进条例.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 规划方案核对](条文补录1401.lean#L130) · [第 10 条 · 并列三项任务](条文补录1101.lean#L273) · [第 11 条 · 鼓励事项](条文补录1501.lean#L222) · [第 12 条 · 并列四项任务](条文补录1101.lean#L286) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 14 条 · 层级履行核对](条文补录4701.lean#L73) · [第 15 条 · 加强工作](条文补录1701.lean#L155) · [第 16 条 · 办理程度核对](条文补录2501.lean#L104) · [第 17 条 · 并列两项任务](条文补录1101.lean#L299) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 19 条 · 支持事项](条文补录1501.lean#L236) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 鼓励事项](条文补录1501.lean#L250) · [第 22 条 · 并列两项任务](条文补录1101.lean#L312) · [第 23 条 · 并列三项任务](条文补录1101.lean#L325) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 25 条 · 义务](行为规范001.lean#L173) · [第 26 条 · 并列两项任务](条文补录1101.lean#L338) · [第 27 条 · 并列三项任务](条文补录1101.lean#L351) · [第 28 条 · 鼓励事项](条文补录1501.lean#L264) · [第 29 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 32 条 · 义务](行为规范001.lean#L177) · [33](泉州市文化旅游发展促进条例.lean#L24) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [36](泉州市文化旅游发展促进条例.lean#L39) · [第 37 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 38 条 · 何时开始施行](条文补录001.lean#L519) |
| [泉州市晋江洛阳江流域水环境保护条例](原文/泉州市晋江洛阳江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](泉州市晋江洛阳江流域水环境保护条例.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [6](泉州市晋江洛阳江流域水环境保护条例.lean#L29) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 8 条 · 分句条件义务](条文补录601.lean#L183) · [第 9 条 · 办理程度核对](条文补录2501.lean#L130) · [第 10 条 · 并列两项任务](条文补录1101.lean#L364) · [第 11 条 · 并列四项任务](条文补录1101.lean#L377) · [第 12 条 · 办理程度核对](条文补录2501.lean#L143) · [第 13 条 · 并列四项任务](条文补录1101.lean#L390) · [第 14 条 · 并列义务](条文补录401.lean#L184) · [15](泉州市晋江洛阳江流域水环境保护条例.lean#L43) · [第 16 条 · 并列义务](条文补录401.lean#L197) · [第 17 条 · 普遍禁止](条文补录701.lean#L92) · [第 18 条 · 规定要求核对](条文补录1401.lean#L143) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 20 条 · 分句条件义务](条文补录601.lean#L196) · [第 21 条 · 组织活动](条文补录1701.lean#L168) · [第 22 条 · 层级履行核对](条文补录4701.lean#L88) · [第 23 条 · 并列两项任务](条文补录1101.lean#L403) · [第 24 条 · 加强工作](条文补录1701.lean#L181) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 26 条 · 法律法规转致](条文补录1001.lean#L143) · [第 27 条 · 罚款区间](数值规则.lean#L92) · [第 28 条 · 罚款区间](条文补录001.lean#L532) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [30](泉州市晋江洛阳江流域水环境保护条例.lean#L82) |
| [泉州市机动车停车管理条例](原文/泉州市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L184) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [第 13 条 · 分句条件义务](条文补录601.lean#L209) · [14](泉州市机动车停车管理条例.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L222) · [16](泉州市机动车停车管理条例.lean#L39) · [第 17 条 · 日数余量](条文补录001.lean#L546) · [第 18 条 · 层级履行核对](条文补录4701.lean#L103) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 20 条 · 义务](行为规范001.lean#L188) · [第 21 条 · 鼓励事项](条文补录1501.lean#L278) · [第 22 条 · 标准规范核对](条文补录1401.lean#L156) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 24 条 · 期限余量](数值规则.lean#L106) · [第 25 条 · 分项义务](条文补录301.lean#L211) · [第 26 条 · 禁止](行为规范001.lean#L192) · [第 27 条 · 制定编制主体](条文补录2201.lean#L51) · [第 28 条 · 直接负责事项](条文补录801.lean#L176) · [第 29 条 · 列举情形之一](条文补录301.lean#L234) · [第 30 条 · 可选办理方式](条文补录3101.lean#L124) · [第 31 条 · 条件禁止](条文补录401.lean#L236) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 33 条 · 分项义务](条文补录301.lean#L257) · [34](泉州市机动车停车管理条例.lean#L54) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 36 条 · 制定文件](条文补录1601.lean#L298) · [第 37 条 · 禁止](行为规范001.lean#L196) · [第 38 条 · 罚款区间](条文补录001.lean#L561) · [第 39 条 · 罚款区间](条文补录001.lean#L574) · [第 40 条 · 罚款区间](条文补录001.lean#L587) · [第 41 条 · 罚款区间](条文补录001.lean#L600) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 45 条 · 罚款区间](条文补录001.lean#L617) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 48 条 · 何时开始施行](条文补录001.lean#L630) |
| [泉州市海上丝绸之路史迹保护条例](原文/泉州市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8) | 35 | [1](泉州市海上丝绸之路史迹保护条例.lean#L36) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [6](泉州市海上丝绸之路史迹保护条例.lean#L11) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 鼓励事项](条文补录1501.lean#L292) · [第 9 条 · 直接负责事项](条文补录801.lean#L191) · [第 10 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L235) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 14 条 · 并列行为核对](条文补录2301.lean#L40) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 16 条 · 日数余量](条文补录001.lean#L643) · [第 17 条 · 分句条件义务](条文补录601.lean#L248) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 20 条 · 分项义务](条文补录301.lean#L279) · [第 21 条 · 分句条件义务](条文补录601.lean#L261) · [第 22 条 · 禁止行为](条文补录001.lean#L657) · [第 23 条 · 并列三项任务](条文补录1101.lean#L416) · [第 24 条 · 并列两项任务](条文补录1101.lean#L429) · [第 25 条 · 鼓励事项](条文补录1501.lean#L306) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 27 条 · 层级履行核对](条文补录4701.lean#L118) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 29 条 · 任一情形](条文补录001.lean#L676) · [第 30 条 · 罚款区间](条文补录001.lean#L695) · [第 31 条 · 罚款区间](数值规则.lean#L126) · [第 32 条 · 罚款区间](条文补录001.lean#L708) · [第 33 条 · 罚款区间](条文补录001.lean#L723) · [第 34 条 · 任一情形](条文补录001.lean#L738) · [第 35 条 · 何时开始施行](条文补录14201.lean#L45) |
| [泉州市社会信用条例](原文/泉州市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 法律法规转致](条文补录1001.lean#L221) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L218) · [第 7 条 · 加强工作](条文补录1701.lean#L194) · [第 8 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [第 10 条 · 分句条件义务](条文补录601.lean#L300) · [第 11 条 · 义务](行为规范001.lean#L222) · [12](泉州市社会信用条例.lean#L11) · [第 13 条 · 可选行为记录](条文补录9901.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L226) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 社会公开](条文补录1201.lean#L143) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 19 条 · 支持事项](条文补录1501.lean#L334) · [第 20 条 · 义务](行为规范001.lean#L230) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 22 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 23 条 · 期限余量](数值规则.lean#L158) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 26 条 · 并列两项任务](条文补录1101.lean#L455) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 29 条 · 义务](行为规范001.lean#L234) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 31 条 · 加强工作](条文补录1701.lean#L207) · [第 32 条 · 义务](行为规范001.lean#L238) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 34 条 · 条件权利行使](条文补录901.lean#L77) · [第 35 条 · 条件权利行使](条文补录901.lean#L90) · [第 36 条 · 工作日数余量](条文补录001.lean#L773) · [第 37 条 · 适用语境与行使权利](条文补录14204.lean#L28) · [第 38 条 · 条件许可行为](条文补录901.lean#L103) · [第 39 条 · 并列三项任务](条文补录1101.lean#L468) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 43 条 · 主体许可行为](条文补录901.lean#L116) · [第 44 条 · 法律法规转致](条文补录1001.lean#L234) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 46 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 47 条 · 何时开始施行](条文补录001.lean#L788) |
| [泉州市市容和环境卫生管理条例](原文/泉州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 分句条件义务](条文补录601.lean#L118) · [第 7 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 8 条 · 并列三项任务](条文补录1101.lean#L260) · [第 9 条 · 义务](行为规范001.lean#L142) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 11 条 · 决定审批主体](条文补录2201.lean#L38) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 分项义务](条文补录301.lean#L138) · [第 14 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 标准规范核对](条文补录1401.lean#L117) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 20 条 · 禁止](行为规范001.lean#L146) · [第 21 条 · 义务](行为规范001.lean#L150) · [第 22 条 · 分项义务](条文补录301.lean#L156) · [第 23 条 · 禁止](行为规范001.lean#L154) · [第 24 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 25 条 · 分项禁止](条文补录301.lean#L176) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 义务](行为规范001.lean#L158) · [第 28 条 · 直接负责事项](条文补录801.lean#L131) · [第 29 条 · 及时办理](条文补录1201.lean#L104) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 31 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 35 条 · 公示公开要求](条文补录2401.lean#L76) · [第 36 条 · 分句条件义务](条文补录601.lean#L157) · [第 37 条 · 义务](行为规范001.lean#L162) · [第 38 条 · 两项禁止](条文补录601.lean#L170) · [第 39 条 · 鼓励事项](条文补录1501.lean#L194) · [第 40 条 · 义务](行为规范001.lean#L166) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 42 条 · 法律法规转致](条文补录1001.lean#L117) · [第 43 条 · 罚款区间](条文补录001.lean#L351) · [第 44 条 · 罚款区间](条文补录001.lean#L364) · [第 45 条 · 罚款区间](条文补录001.lean#L378) · [第 46 条 · 罚款区间](条文补录001.lean#L395) · [第 47 条 · 责令事项核对](条文补录2601.lean#L12) · [第 48 条 · 罚款区间](条文补录001.lean#L409) · [第 49 条 · 罚款区间](条文补录001.lean#L425) · [第 50 条 · 罚款区间](条文补录001.lean#L444) · [第 51 条 · 罚款区间](条文补录001.lean#L457) · [第 52 条 · 罚款区间](条文补录001.lean#L472) · [第 53 条 · 罚款区间](条文补录001.lean#L487) · [第 54 条 · 罚款区间](数值规则.lean#L79) · [第 55 条 · 罚款区间](条文补录001.lean#L503) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 58 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 59 条 · 何时开始施行](条文补录14401.lean#L14) |
| [泉州市砂石资源管理规定](原文/泉州市砂石资源管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 并列四项任务](条文补录1101.lean#L442) · [第 5 条 · 会同办理](条文补录1201.lean#L130) · [第 6 条 · 主体权利行使](条文补录901.lean#L64) · [第 7 条 · 义务](行为规范001.lean#L203) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 9 条 · 义务](行为规范001.lean#L207) · [第 10 条 · 义务](行为规范001.lean#L211) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 12 条 · 组织实施主体](条文补录2201.lean#L64) · [第 13 条 · 两项禁止](条文补录601.lean#L287) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 罚款区间](数值规则.lean#L139) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 18 条 · 法律法规转致](条文补录1001.lean#L208) · [第 19 条 · 何时开始施行](条文补录001.lean#L760) |
| [泉州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/泉州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840dfccc16441b) | 待核 | [原文第 31 行](原文/泉州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md?plain=1#L31) · [节选 · 闽江流域协同保护的四项措施](条文节选.lean#L8) |
