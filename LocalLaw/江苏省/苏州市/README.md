# 苏州市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 71 件**　共归档 71 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,856 / 2,856 个可计条号，其中 2,788 条涉及具体规则，另有 68 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [苏州园林保护和管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e)

索引公布日 2016-05-26。

> 第十七条　苏州园林及遗址的保护管理经费应当纳入各级人民政府的财政预算。园林和各有关部门应当积极筹集维修资金，经批准，可向社会募集，还可接受海内外团体和个人的捐赠和资助。园林收入应用于园林的保护和管理。

[第 17 条 · 第十七条第二句 · 查看 Lean 形式化](苏州园林保护和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第二句。园林和有关部门筹集维修资金时，经批准可以向社会募集。 -/
def mayRaiseMaintenanceFundsFromPublic
    (isGardenOrConcernedDepartment forMaintenance approved : Bool) : Bool :=
  isGardenOrConcernedDepartment && forMaintenance && approved

theorem publicFundraisingWithApproval
    (isGardenOrConcernedDepartment forMaintenance : Bool) :
    mayRaiseMaintenanceFundsFromPublic isGardenOrConcernedDepartment forMaintenance true =
      (isGardenOrConcernedDepartment && forMaintenance) := by
  cases isGardenOrConcernedDepartment <;> cases forMaintenance <;> rfl

example : mayRaiseMaintenanceFundsFromPublic true true true = true := by decide
example : mayRaiseMaintenanceFundsFromPublic true true false = false := by decide
example : mayRaiseMaintenanceFundsFromPublic true false true = false := by decide
```

</details>

> 第二十一条　违反本条例第十三条第（一）、（二）项规定的，由园林主管部门责令其立即停止，恢复原状，追究有关责任人的责任，并对有关责任人处以三万元以下二千元以上的罚款。
> 违反第（三）、（四）项规定的，责令限期改正，并对责任人处以一万元以下二千元以上的罚款。
> 违反第（五）项规定的，责令限期拆除，恢复原状；造成损失的，对直接责任人处以损失金额一至三倍的罚款。

[第 21 条 · 第二十一条罚款金额 · 查看 Lean 形式化](苏州园林保护和管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条罚款金额。金额以整元计。按第十三条所违反项次判断罚款金额范围。第五项须造成正金额损失，金额按损失额一至三倍计算；none 表示未造成损失。 -/
inductive GardenViolationCategory where
  | firstOrSecond
  | thirdOrFourth
  | fifth

def gardenFineWithinRange (category : GardenViolationCategory)
    (lossAmount : Option Nat) (fineAmount : Nat) : Prop :=
  match category with
  | .firstOrSecond => 2000 ≤ fineAmount ∧ fineAmount ≤ 30000
  | .thirdOrFourth => 2000 ≤ fineAmount ∧ fineAmount ≤ 10000
  | .fifth =>
    match lossAmount with
    | none => False
    | some loss => 0 < loss ∧ loss ≤ fineAmount ∧ fineAmount ≤ 3 * loss

theorem fifthViolationLossIsWithinFineRange (loss : Nat) (positive : 0 < loss) :
    gardenFineWithinRange .fifth (some loss) loss := by
  unfold gardenFineWithinRange
  omega

example : ¬ gardenFineWithinRange .fifth (some 0) 0 := by
  unfold gardenFineWithinRange
  decide
example : gardenFineWithinRange .fifth (some 2000) 6000 := by
  unfold gardenFineWithinRange
  decide
example : ¬ gardenFineWithinRange .fifth (some 2000) 6001 := by
  unfold gardenFineWithinRange
  decide
example : gardenFineWithinRange .firstOrSecond none 30000 := by
  unfold gardenFineWithinRange
  decide
example : ¬ gardenFineWithinRange .thirdOrFourth none 10001 := by
  unfold gardenFineWithinRange
  decide
example : ¬ gardenFineWithinRange .fifth none 2000 := by
  unfold gardenFineWithinRange
  decide
```

</details>

### [苏州国家历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312)

索引公布日 2017-12-15，施行日 2018-03-01。

> 第十二条　任何单位和个人都有保护苏州国家历史文化名城的义务，有权对破坏苏州国家历史文化名城保护的各类违法行为进行劝阻、举报和控告。
> 对在苏州国家历史文化名城保护工作中做出突出贡献的单位和个人，市、姑苏区人民政府应当予以表彰、奖励。

[第 12 条 · 第二款表彰奖励 · 查看 Lean 形式化](苏州国家历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款表彰奖励。保护工作中作出突出贡献的单位或个人，由市和姑苏区人民政府予以表彰、奖励 -/
inductive HeritageGovernment where
  | municipal | gusuDistrict | other
  deriving DecidableEq

inductive Contributor where
  | organization | individual | other
  deriving DecidableEq

def owesHeritageAward (government : HeritageGovernment) (contributor : Contributor)
    (inProtectionWork outstandingContribution : Bool) : Bool :=
  (government == .municipal || government == .gusuDistrict) &&
    (contributor == .organization || contributor == .individual) &&
    inProtectionWork && outstandingContribution

theorem bothGovernmentsAwardContributingIndividuals :
    owesHeritageAward .municipal .individual true true = true ∧
      owesHeritageAward .gusuDistrict .individual true true = true := by decide

example : owesHeritageAward .gusuDistrict .organization true true = true := by decide
example : owesHeritageAward .municipal .organization true false = false := by decide
example : owesHeritageAward .other .individual true true = false := by decide
```

</details>

> 第二十八条　法律、法规对各类保护对象的保护责任人及其保护责任已有规定的，从其规定。
> 传统民居的保护责任人为所有权人。所有权人下落不明或者权属不清的，由实际使用人或者管理人承担保护责任。所有权人可以与实际使用人或者管理人约定保护责任，但不得以此为由免除各自的保护责任。
> 传统民居的实际使用人应当合法、安全使用传统民居，并配合所有权人对传统民居进行安全检查和修缮。

[第 28 条 · 第一、二款传统民居的法定保护责任 · 查看 Lean 形式化](苏州国家历史文化名城保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款传统民居的法定保护责任。优先适用已有法律法规。无既有规定时通常由所有权人承担，所有权人下落不明或权属不清时由实际使用人或者管理人承担。责任约定不能免除各自依法承担的责任 -/
inductive HeritageDuty where
  | governedElsewhere | owner | userOrManager
  deriving DecidableEq

def traditionalResidenceDuty (existingRule ownerMissing unclearTitle
    _hasAllocationAgreement : Bool) : HeritageDuty :=
  if existingRule then .governedElsewhere
  else if ownerMissing || unclearTitle then .userOrManager
  else .owner

theorem agreementDoesNotReleaseActualUserWithUnclearTitle (ownerMissing : Bool) :
    traditionalResidenceDuty false ownerMissing true true = .userOrManager := by
  cases ownerMissing <;> decide

example : traditionalResidenceDuty false true false false = .userOrManager := by decide
example : traditionalResidenceDuty false false false true = .owner := by decide
example : traditionalResidenceDuty true true true true = .governedElsewhere := by decide
```

</details>

### [苏州市专业技术人员继续教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597)

国家库快照版本 4028abcc61277793016127c4c1ca0597。

> 第九条　继续教育实行登记制度。专业技术人员所在单位应当在江苏省人事行政主管部门统一印制的《专业技术人员继续教育证书》中，连续记载专业技术人员接受继续教育的基本情况，作为专业技术人员考核、评聘、晋升、流动的依据之一。

[第 9 条 · 接受继续教育基本情况登记 · 查看 Lean 形式化](苏州市专业技术人员继续教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接受继续教育基本情况登记。以人员所在单位、统一印制的证书、连续记载和基本情况四项检验证书登记。 -/
def registration (employer unifiedCertificate continuous basicDetails : Bool) : Bool :=
  employer && unifiedCertificate && continuous && basicDetails

theorem unifiedCertificateRequired :
    registration true false true true = false := by decide

example : registration true true true true = true := by decide
example : registration true true false true = false := by decide
```

</details>

> 第十条　继续教育管理工作所需经费和对本地区紧缺人才的继续教育经费，由人事行政主管部门提出专项申请，经批准后专款专用。
> 企业、事业单位和其他组织的继续教育经费从职工教育经费中列支。
> 专业技术人员经单位批准脱产学习的，脱产期间的工资和福利待遇不受影响，其学习费用根据单位条件可以由单位全部负担，也可以由单位和专业技术人员合理分担。

[第 10 条 · 经单位批准脱产学习期间的工资福利与学费分担 · 查看 Lean 形式化](苏州市专业技术人员继续教育条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经单位批准脱产学习期间的工资福利与学费分担。在单位批准且确为脱产学习的情形，检查工资福利不受影响，且根据单位条件由单位全额负担或由单位与专业技术人员合理分担。 -/
inductive CostAllocation where
  | employerPays | sharedReasonably | workerPaysAlone
  deriving DecidableEq

def fullTimeStudyTerms (approved fullTime wagesUnaffected benefitsUnaffected : Bool)
    (costs : CostAllocation) : Bool :=
  approved && fullTime && wagesUnaffected && benefitsUnaffected &&
    (decide (costs = .employerPays) || decide (costs = .sharedReasonably))

theorem wagesUnaffectedRequired :
    fullTimeStudyTerms true true false true .employerPays = false := by decide

example : fullTimeStudyTerms true true true true .sharedReasonably = true := by decide
example : fullTimeStudyTerms true true true true .workerPaysAlone = false := by decide
```

</details>

### [苏州市中小学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17)

索引公布日 2004-08-27，施行日 2005-01-01。

> 第二十三条　学生伤害事故发生后，当事人可以自愿协商处理，也可以向学校所在地的教育行政主管部门及有关部门申请调解，或者依法直接提起诉讼。

[第 23 条 · 学生伤害事故的处理途径 · 查看 Lean 形式化](苏州市中小学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生伤害事故的处理途径。事故发生后，当事人可自愿协商、向规定机关申请调解或依法直接起诉。 -/
inductive Article23Route where
  | negotiation
  | mediation
  | directAction

def article23Available (accidentOccurred : Bool) (route : Article23Route)
    (voluntary locationAuthority statutoryAction : Bool) : Bool :=
  accidentOccurred &&
    match route with
    | .negotiation => voluntary
    | .mediation => locationAuthority
    | .directAction => statutoryAction

theorem article23_direct_action (occurred voluntary locationAuthority lawful : Bool) :
    article23Available occurred .directAction voluntary locationAuthority lawful =
      (occurred && lawful) := rfl

example : article23Available true .directAction false false true = true := rfl
example : article23Available true .mediation true false true = false := rfl
example : article23Available false .negotiation true true true = false := rfl
```

</details>

> 第三十条　学生伤害事故的赔偿，应当根据当事人的协议或者人民法院生效的法律文书执行。

[第 30 条 · 学生伤害事故赔偿的执行依据 · 查看 Lean 形式化](苏州市中小学生人身伤害事故预防与处理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生伤害事故赔偿的执行依据。赔偿根据当事人的协议或者人民法院生效的法律文书执行。 -/
def article30HasBasis (partyAgreement courtInstrument instrumentEffective : Bool) : Bool :=
  partyAgreement || (courtInstrument && instrumentEffective)

theorem article30_compensation_basis (courtInstrument effective : Bool) :
    article30HasBasis false courtInstrument effective =
      (courtInstrument && effective) := rfl

example : article30HasBasis true false false = true := rfl
example : article30HasBasis false true true = true := rfl
example : article30HasBasis false true false = false := rfl
```

</details>

### [苏州市中小学生心理健康促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853)

索引公布日 2026-01-29，施行日 2026-05-01。

> 第十三条　妇女联合会应当通过家庭教育指导机构、社区家长学校、文明家庭建设等多种渠道组织开展家庭教育实践活动，加强家庭教育志愿者队伍建设，增进家庭与学校的有效沟通，为学生心理健康等家庭教育提供指导服务。

[第 13 条 · 妇联组织家庭教育实践和志愿者队伍建设 · 查看 Lean 形式化](苏州市中小学生心理健康促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妇联组织家庭教育实践和志愿者队伍建设。通过多种渠道开展家庭教育实践活动，并加强家庭教育志愿者队伍建设。 -/
def familyEducationOrganization (practiceThroughMultipleChannels volunteerDevelopment : Bool) : Bool :=
  practiceThroughMultipleChannels && volunteerDevelopment

theorem practiceAndVolunteerWorkRequired (practice volunteers : Bool) :
    familyEducationOrganization practice volunteers = true ↔
      practice = true ∧ volunteers = true := by
  cases practice <;> cases volunteers <;> decide

example : familyEducationOrganization true true = true := by decide
example : familyEducationOrganization true false = false := by decide
```

</details>

> 第二十八条　未经学校允许，学生不得将手机等智能终端产品带入课堂，带入学校的应当统一管理。
> 学校应当在公共区域设置公用电话供学生应急联系父母或者其他监护人。

[第 28 条 · 校园智能终端进入课堂与带入学校管理 · 查看 Lean 形式化](苏州市中小学生心理健康促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校园智能终端进入课堂与带入学校管理。未经学校允许不得将智能终端带入课堂；设备带入学校即应统一管理。 -/
def schoolDeviceRules (entersClassroom schoolPermission entersSchool centrallyManaged : Bool) : Bool :=
  (!entersClassroom || schoolPermission) && (!entersSchool || centrallyManaged)

theorem classroomPermissionDoesNotWaiveManagement (centrallyManaged : Bool) :
    schoolDeviceRules true true true centrallyManaged = centrallyManaged := by
  rfl

example : schoolDeviceRules true true true true = true := by decide
example : schoolDeviceRules true false true true = false := by decide
example : schoolDeviceRules false false true false = false := by decide
```

</details>

### [苏州市乡村建设条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0)

索引公布日 2024-01-26，施行日 2024-05-01。

> 第二条　本市行政区域内城镇开发边界以外的乡村建设活动及其管理，适用本条例。
> 本条例所称乡村建设活动，包括村庄规划和乡村设计、乡村风貌提升、基础设施和公共服务设施建设、农村宅基地上的住房（以下简称农村住房）建设以及其他相关建设活动。

[第 2 条 · 直接适用范围 · 查看 Lean 形式化](苏州市乡村建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接适用范围。本市城镇开发边界外的乡村建设活动及其管理适用条例。 -/
def ruralConstructionDirectlyCovered (inCity outsideBoundary coveredActivity : Bool) : Bool :=
  inCity && outsideBoundary && coveredActivity

theorem directApplicationRequiresAll (inCity outsideBoundary coveredActivity : Bool) :
    ruralConstructionDirectlyCovered inCity outsideBoundary coveredActivity = true ↔
      inCity = true ∧ outsideBoundary = true ∧ coveredActivity = true := by
  simp [ruralConstructionDirectlyCovered, Bool.and_eq_true, and_assoc]

example : ruralConstructionDirectlyCovered true true true = true := by decide
example : ruralConstructionDirectlyCovered true false true = false := by decide
```

</details>

> 第六十一条　城镇开发边界内的村庄住房建设可以参照本条例有关规定执行。

[第 61 条 · 界内村庄住房建设 · 查看 Lean 形式化](苏州市乡村建设条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 界内村庄住房建设。城镇开发边界内的村庄住房建设可以参照条例有关规定执行。 -/
def mayApplyByReference (insideBoundary villageHousingConstruction : Bool) : Bool :=
  insideBoundary && villageHousingConstruction

theorem referenceApplicationRequiresVillageHousing (insideBoundary villageHousingConstruction : Bool) :
    mayApplyByReference insideBoundary villageHousingConstruction = true ↔
      insideBoundary = true ∧ villageHousingConstruction = true := by
  simp [mayApplyByReference, Bool.and_eq_true]

example : mayApplyByReference true true = true := by decide
example : mayApplyByReference true false = false := by decide
```

</details>

### [苏州市人工智能产业发展和应用促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40)

索引公布日 2026-10-16，施行日 2026-12-01。

> 第六条　市、县级市（区）人民政府应当设立由企业、高等学校、科研机构和其他组织的专家组成的人工智能专家智库，为人工智能产业发展和创新应用提供研究、论证、咨询等服务。

[第 6 条 · 人工智能专家智库 · 查看 Lean 形式化](苏州市人工智能产业发展和应用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人工智能专家智库。市、县级市（区）人民政府应设立专家智库，成员来源包括企业、高校、科研机构和其他组织 -/
inductive ThinkTankGovernment where
  | city | countyLevelCityOrDistrict | other

def thinkTankDuty : ThinkTankGovernment → Bool
  | .city | .countyLevelCityOrDistrict => true
  | .other => false

def meetsThinkTankComposition (enterprise university researchInstitute otherOrganization : Bool) : Bool :=
  enterprise && university && researchInstitute && otherOrganization

theorem coveredGovernmentsMustEstablishExpertThinkTank :
    thinkTankDuty .city = true ∧ thinkTankDuty .countyLevelCityOrDistrict = true ∧
    (∀ e u r o, meetsThinkTankComposition e u r o = true ↔
      e = true ∧ u = true ∧ r = true ∧ o = true) := by
  refine ⟨rfl, rfl, ?_⟩
  intro e u r o
  cases e <;> cases u <;> cases r <;> cases o <;> decide

example : meetsThinkTankComposition true true true true = true := rfl
example : meetsThinkTankComposition true true true false = false := rfl
```

</details>

> 第四十条　推进基层诊疗智能辅助、临床专科专病诊疗智能辅助决策和患者就诊智能服务等在医疗卫生机构的应用，拓展人工智能在中医药、公共卫生、科研教学、行业治理、健康产业等医疗健康领域的应用。

[第 40 条 · 中性应用领域 · 查看 Lean 形式化](苏州市人工智能产业发展和应用促进条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中性应用领域。拓展人工智能在医疗健康领域科研教学和行业治理中的应用。 -/
def healthAiApplicationScope40 (healthAi researchTeaching healthIndustryGovernance : Bool) : Bool := healthAi && (researchTeaching || healthIndustryGovernance)
theorem healthAiApplicationScope40Positive : healthAiApplicationScope40 true false true = true := rfl
example : healthAiApplicationScope40 true false true = true := rfl
example : healthAiApplicationScope40 false false true = false := rfl
```

</details>

> 第五十八条　对于公共决策领域以及涉及公共利益的商业领域的算法，提供者应当以适当方式公示算法推荐服务的基本原理、目的意图和主要运行机制等。

[第 58 条 · 算法推荐服务公示 · 查看 Lean 形式化](苏州市人工智能产业发展和应用促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 算法推荐服务公示。公共决策领域或涉及公共利益的商业领域中的算法提供者应以适当方式公示有关事项 -/
def algorithmDisclosureRequired (publicDecision commercial affectsPublicInterest : Bool) : Bool :=
  publicDecision || (commercial && affectsPublicInterest)

theorem publicDecisionOrPublicInterestCommerceRequiresDisclosure
    (publicDecision commercial affectsPublicInterest : Bool) :
    algorithmDisclosureRequired publicDecision commercial affectsPublicInterest = true ↔
      publicDecision = true ∨ (commercial = true ∧ affectsPublicInterest = true) := by
  cases publicDecision <;> cases commercial <;> cases affectsPublicInterest <;> decide

example : algorithmDisclosureRequired false true true = true := rfl
example : algorithmDisclosureRequired false true false = false := rfl
```

</details>

### [苏州市人民代表大会代表议案工作条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4)

索引公布日 2026-04-10，施行日 2026-07-01。

> 第九条　代表议案一般在市人民代表大会会议期间提出，也可以在大会闭会期间提出。
> 在会议期间提出的代表议案，由各代表团记录、核对后，在市人民代表大会主席团（以下简称主席团）决定的代表议案截止时间前送交大会秘书处。
> 在闭会期间提出的代表议案，经县级市（区）人民代表大会常务委员会代表议案工作机构记录、核对后送交，或者由代表直接送交市人民代表大会常务委员会代表议案工作机构。

[第 9 条 · 代表议案送交流程 · 查看 Lean 形式化](苏州市人民代表大会代表议案工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案送交流程。会议期间由代表团记录、核对并在截止前交大会秘书处，闭会期间经县级市（区）常委会议案机构记录、核对后送交，或由代表直接送交市常委会议案机构 -/
inductive MotionSubmissionRoute where
  | delegationToSecretariat
  | districtOfficeForwarding
  | representativeToMunicipalOffice

def followsSubmissionRoute (inSession recorded checked beforeDeadline : Bool)
    (route : MotionSubmissionRoute) : Bool :=
  match route with
  | .delegationToSecretariat => inSession && recorded && checked && beforeDeadline
  | .districtOfficeForwarding => !inSession && recorded && checked
  | .representativeToMunicipalOffice => !inSession

theorem directRecessSubmission (recorded checked beforeDeadline : Bool) :
    followsSubmissionRoute false recorded checked beforeDeadline
      .representativeToMunicipalOffice = true := rfl

example : followsSubmissionRoute true true true false .delegationToSecretariat = false := by decide
example : followsSubmissionRoute false true true false .districtOfficeForwarding = true := by decide
example : followsSubmissionRoute false true false false .districtOfficeForwarding = false := by decide
```

</details>

> 第十六条　列入大会会议议程的代表议案，在交付全体会议表决或者决定前，提出议案的领衔代表书面要求撤回的或者部分附议代表要求撤回导致联名提出该议案代表不足十人的，经主席团同意，会议对该议案的审议即行终止。
> 未列入大会会议议程的代表议案，提出议案的领衔代表书面要求撤回的或者部分附议代表要求撤回导致联名提出该议案代表不足十人的，对该议案的处理即行终止。

[第 16 条 · 撤回引起的议案审议或处理终止 · 查看 Lean 形式化](苏州市人民代表大会代表议案工作条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤回引起的议案审议或处理终止。领衔代表书面请求撤回，或者附议代表撤回请求使联名代表不足十人时，未列入议程的议案终止处理，已列入议程的议案须在交付全体会议表决或决定前且经主席团同意才终止审议 -/
def endsOnWithdrawal (onAgenda beforePlenary presidiumConsents leadWritten
    cosignerWithdrawal : Bool) (remainingJointSponsors : Nat) : Bool :=
  let withdrawalGround := leadWritten || (cosignerWithdrawal && decide (remainingJointSponsors < 10))
  withdrawalGround && (!onAgenda || (beforePlenary && presidiumConsents))

theorem agendaWithdrawalNeedsConsent (beforePlenary leadWritten cosignerWithdrawal : Bool)
    (remainingJointSponsors : Nat) :
    endsOnWithdrawal true beforePlenary false leadWritten cosignerWithdrawal
      remainingJointSponsors = false := by
  simp [endsOnWithdrawal]

example : endsOnWithdrawal true true true false true 9 = true := by decide
example : endsOnWithdrawal false false false false true 10 = false := by decide
example : endsOnWithdrawal false false false true false 12 = true := by decide
example : endsOnWithdrawal true false true true false 12 = false := by decide
```

</details>

### [苏州市人民代表大会常务委员会关于执法检查的规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778)

施行日 2007-07-01。

> 第四条　执法检查的对象主要是本行政区域内法律、法规实施机关，重点是本级人民政府及其工作部门和本级人民法院、人民检察院。

[第 4 条 · 检查对象与重点 · 查看 Lean 形式化](苏州市人民代表大会常务委员会关于执法检查的规定.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查对象与重点。执法检查主要针对辖区的法律法规实施机关，重点为本级政府、政府工作部门、法院和检察院。 -/
inductive ImplementationBody where
  | government | governmentDepartment | court | procuratorate | other
  deriving DecidableEq

def isPrincipalInspectionObject (inJurisdiction implementsLaw : Bool) : Bool :=
  inJurisdiction && implementsLaw

def hasInspectionPriority (inJurisdiction implementsLaw sameLevel : Bool) (body : ImplementationBody) : Bool :=
  isPrincipalInspectionObject inJurisdiction implementsLaw && sameLevel && (body != .other)

theorem sameLevelCourtInspectionPriority (inJurisdiction implementsLaw : Bool) :
    hasInspectionPriority inJurisdiction implementsLaw true .court = true ↔
    inJurisdiction = true ∧ implementsLaw = true := by
  simp [hasInspectionPriority, isPrincipalInspectionObject, Bool.and_eq_true]

example : hasInspectionPriority true true true .governmentDepartment = true := by decide
example : hasInspectionPriority true true false .court = false := by decide
example : hasInspectionPriority false true true .court = false := by decide
```

</details>

> 第七条　执法检查工作由本级人民代表大会有关专门委员会或者常务委员会有关工作机构具体组织实施。
> 有关专门委员会或者工作机构根据执法检查计划，负责制定实施方案，报主任会议审定。实施方案包括检查的组织、范围、重点内容、方法步骤、日程安排和要求等。
> 常务委员会办事机构应当在执法检查的七日前，书面通知被检查的法律、法规实施机关。

[第 7 条 · 第三款，执法检查通知 · 查看 Lean 形式化](苏州市人民代表大会常务委员会关于执法检查的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款，执法检查通知。本级常务委员会办事机构应当在执法检查的七日前书面通知被检查的法律、法规实施机关。 -/
def noticeMeetsArticle7 (fromStandingCommitteeOffice toInspectedAgency written : Bool)
    (daysBefore : Nat) : Prop :=
  fromStandingCommitteeOffice = true ∧ toInspectedAgency = true ∧
  written = true ∧ 7 ≤ daysBefore

theorem written_notice_at_least_seven_days (daysBefore : Nat) :
    noticeMeetsArticle7 true true true daysBefore ↔ 7 ≤ daysBefore := by
  simp [noticeMeetsArticle7]

example : noticeMeetsArticle7 true true true 7 := by
  unfold noticeMeetsArticle7
  decide

example : ¬ noticeMeetsArticle7 true true true 6 := by
  unfold noticeMeetsArticle7
  decide

example : ¬ noticeMeetsArticle7 true false true 8 := by
  unfold noticeMeetsArticle7
  decide
```

</details>

> 第十五条　执法检查中发现本级人民政府及其工作部门制定的规章或者其他规范性文件与法律、法规相抵触的，常务委员会可以依法予以撤销，或者建议有关机关依法予以改变或者撤销。

[第 15 条 · 常委会处理相抵触的规章或其他规范性文件 · 查看 Lean 形式化](苏州市人民代表大会常务委员会关于执法检查的规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会处理相抵触的规章或其他规范性文件。执法检查发现本级人民政府及其工作部门制定的规章或其他规范性文件与法律、法规相抵触时，常委会可以依法撤销，或者建议有关机关依法改变或撤销。 -/
inductive InspectingResponse where
  | revoke
  | recommendAmendment
  | recommendRevocation
  | amendDirectly
  deriving DecidableEq

def responsePermitted (foundInInspection sameLevelIssuer coveredInstrument
    conflictsWithLaw lawful : Bool) (response : InspectingResponse) : Prop :=
  foundInInspection = true ∧ sameLevelIssuer = true ∧ coveredInstrument = true ∧
  conflictsWithLaw = true ∧ lawful = true ∧ response ≠ .amendDirectly

theorem three_responses_for_conflicting_instruments :
    responsePermitted true true true true true .revoke ∧
    responsePermitted true true true true true .recommendAmendment ∧
    responsePermitted true true true true true .recommendRevocation := by
  unfold responsePermitted
  decide

example : responsePermitted true true true true true .recommendAmendment := by
  unfold responsePermitted
  decide

example : ¬ responsePermitted true false true true true .revoke := by
  unfold responsePermitted
  decide

example : ¬ responsePermitted true true true true true .amendDirectly := by
  unfold responsePermitted
  decide
```

</details>

### [苏州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03)

索引公布日 2025-04-09，施行日 2025-04-09。

> 第十五条　推进市场主体年度报告涉及市场监管、税务、社会保险、海关等事项的多报合一制度。市场主体提交的年度报告涉及政府有关部门已有的信息，有关部门应当共享，不得要求市场主体重复提交。

[第 15 条 · 市场主体已提交的年度报告所涉及的信息 · 查看 Lean 形式化](苏州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场主体已提交的年度报告所涉及的信息。已经由政府有关部门掌握的年报信息应共享，且不得要求重复提交。 -/
def annualReportReuse (reportSubmitted informationInReport alreadyHeld : Bool) : Bool × Bool :=
  let applies := reportSubmitted && informationInReport && alreadyHeld
  (applies, applies)

theorem annualReportReuseOfHeldInformation
    (reportSubmitted informationInReport alreadyHeld : Bool)
    (hSubmitted : reportSubmitted = true) (hInReport : informationInReport = true) :
    annualReportReuse reportSubmitted informationInReport alreadyHeld = (alreadyHeld, alreadyHeld) := by
  simp [annualReportReuse, hSubmitted, hInReport]

example : annualReportReuse true true true = (true, true) := by decide
example : annualReportReuse true false true = (false, false) := by decide
example : annualReportReuse true true false = (false, false) := by decide
```

</details>

> 第三十八条　在本市省级以上开发区、自由贸易试验区和其他有条件的区域实行区域评估，区域管理机构应当统筹组织对区域压覆重要矿产资源、地质灾害危险性、环境影响评价、文物资源等事项进行统一评估。区域评估费用由实施评估的区域管理机构承担。
> 已经实施区域评估的，评估结果应当向社会公开，由区域内市场主体免费共享，不再对市场主体提出单独评估要求，但是法律、法规另有规定的除外。

[第 38 条 · 已实施区域评估后的市场主体单独评估要求 · 查看 Lean 形式化](苏州市优化营商环境条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已实施区域评估后的市场主体单独评估要求。区域内市场主体免费共享已实施的区域评估结果，不再提出单独评估要求，但法律法规另有规定的除外。 -/
def regionalAssessmentTreatment
    (assessed subjectInRegion statutoryException : Bool) : Bool × Bool :=
  let covered := assessed && subjectInRegion
  (covered, covered && !statutoryException)

theorem regionalAssessmentSeparateRequirementException (exception : Bool) :
    regionalAssessmentTreatment true true exception = (true, !exception) := by
  simp [regionalAssessmentTreatment]

example : regionalAssessmentTreatment true true false = (true, true) := by decide
example : regionalAssessmentTreatment true true true = (true, false) := by decide
example : regionalAssessmentTreatment true false false = (false, false) := by decide
```

</details>

### [苏州市低空经济促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f)

索引公布日 2025-08-06，施行日 2025-10-01。

> 第十五条　发展和改革、科技、工业和信息化等部门应当推动低空经济领域新型研发机构、重点实验室、技术创新中心、产业创新中心、企业技术中心等创新载体建设，推进共性技术研发。

[第 15 条 · 推动低空经济创新载体建设与共性技术研发 · 查看 Lean 形式化](苏州市低空经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推动低空经济创新载体建设与共性技术研发。发展改革、科技、工业和信息化等部门承担推动创新载体建设和推进共性技术研发两项职责。 -/
def fulfillsInnovationDuties (promotesCarriers advancesSharedResearch : Bool) : Bool :=
  promotesCarriers && advancesSharedResearch

theorem innovationDutiesIffBoth (carriers research : Bool) :
    fulfillsInnovationDuties carriers research = true ↔ carriers = true ∧ research = true := by
  cases carriers <;> cases research <;> decide

example : fulfillsInnovationDuties true true = true := by decide
example : fulfillsInnovationDuties true false = false := by decide
```

</details>

> 第四十一条　市、县级市（区）人民政府及其有关部门应当综合运用财政、金融、土地、科技、人才、知识产权等措施，制定推动低空经济发展的政策，并进行定期评估、动态调整。

[第 41 条 · 低空经济促进政策的制定、定期评估和动态调整 · 查看 Lean 形式化](苏州市低空经济促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低空经济促进政策的制定、定期评估和动态调整。市、县级市（区）人民政府及其有关部门应综合运用相关措施制定促进政策，并定期评估、动态调整。 -/
def fulfillsPolicyDuties (usesCombinedMeasures formulatesPolicy reviewsPeriodically adjustsDynamically : Bool) :
    Bool :=
  usesCombinedMeasures && formulatesPolicy && reviewsPeriodically && adjustsDynamically

theorem policyReviewDoesNotReplaceAdjustment :
    fulfillsPolicyDuties true true true false = false := by decide

example : fulfillsPolicyDuties true true true true = true := by decide
example : fulfillsPolicyDuties true true false true = false := by decide
```

</details>

### [苏州市住宅区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d)

索引公布日 2021-12-10，施行日 2022-03-01。

> 第五十八条　业主与物业使用人约定由物业使用人支付物业费的，从其约定。物业使用人拒不支付物业费的，由业主承担。
> 物业所有权发生转移时，业主应当与物业服务人结清物业费。

[第 58 条 · 第一款物业费约定及拒付 · 查看 Lean 形式化](苏州市住宅区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款物业费约定及拒付。业主与物业使用人约定由物业使用人支付物业费的，依其约定。物业使用人拒不支付的，由业主承担。 -/
def ownerBearsUnderUserPaymentAgreement (userPaymentAgreed userRefuses : Bool) : Bool :=
  userPaymentAgreed && userRefuses

theorem ownerBearsAfterUserRefusal (userPaymentAgreed userRefuses : Bool)
    (agreement : userPaymentAgreed = true) (refusal : userRefuses = true) :
    ownerBearsUnderUserPaymentAgreement userPaymentAgreed userRefuses = true := by
  simp [ownerBearsUnderUserPaymentAgreement, agreement, refusal]

example : ownerBearsUnderUserPaymentAgreement true true = true := by decide
example : ownerBearsUnderUserPaymentAgreement true false = false := by decide
example : ownerBearsUnderUserPaymentAgreement false true = false := by decide
```

</details>

> 第六十二条　保障性住房的改造和基本物业服务，参照本条例第六十条、第六十一条规定执行。
> 集中建设的保障性住房应当配置物业服务经营性用房，收益用于补充物业费。具体配置标准由市人民政府制定。

[第 62 条 · 第二款保障性住房物业服务经营性用房和收益用途 · 查看 Lean 形式化](苏州市住宅区物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款保障性住房物业服务经营性用房和收益用途。集中建设的保障性住房应当配置物业服务经营性用房，收益用于补充物业费。 -/
def compliesWithServicePremisesRequirements
    (centralized premisesProvided proceedsSupplementFees : Bool) : Bool :=
  !centralized || (premisesProvided && proceedsSupplementFees)

theorem centralizedHousingMeetsBothRequirements
    (premisesProvided proceedsSupplementFees : Bool) :
    compliesWithServicePremisesRequirements true premisesProvided proceedsSupplementFees = true ↔
      premisesProvided = true ∧ proceedsSupplementFees = true := by
  simp [compliesWithServicePremisesRequirements]

example : compliesWithServicePremisesRequirements true true true = true := by decide
example : compliesWithServicePremisesRequirements true true false = false := by decide
example : compliesWithServicePremisesRequirements true false true = false := by decide
```

</details>

### [苏州市供水条例](https://www.suzhou.gov.cn/szsrmzf/gbdfxfg/202101/beb8ccb375834edf8729e9df73e0b140.shtml)

2020年10月28日市人大常委会通过，11月27日省人大常委会批准，2021年3月22日起施行。

> 第二十四条　供水设施的保护范围为：
> （一）直径一千毫米以上的供水管（含原水管）中心线两侧各五米；
> （二）直径五百毫米以上不足一千毫米的供水管中心线两侧各二米；
> （三）直径一百毫米以上不足五百毫米的供水管中心线两侧各一米；
> （四）直径一百毫米以下的供水管中心线两侧各五百毫米；
> （五）窨井、阀门、消火栓、伸缩器、计量仪表（箱）外一米；
> （六）结算水表、排水阀、排气阀等其他管线附属设施四周五百毫米。
> 公共管廊（管井）内供水设施的保护范围另有规定的，从其规定。
> 在保护范围内，任何单位和个人不得从事法律、法规禁止的危害供水设施安全的活动。

[第 24 条 · 第一款第三、四项 · 查看 Lean 形式化](苏州市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第一款第三、四项。只看普通供水管，假定没有适用第二款的
公共管廊（管井）特别规定。直径、到中心线的距离均用精确整毫米表示。
将“以上”“以下”及保护距离的边界按包含端点处理，未选择哪一项优先。 -/
def third (diameter : Nat) : Prop := 100 ≤ diameter ∧ diameter < 500
def fourth (diameter : Nat) : Prop := diameter ≤ 100

theorem sharedDiameter (diameter : Nat) :
    (third diameter ∧ fourth diameter) ↔ diameter = 100 := by
  unfold third fourth
  omega

/-- 两个管径条件同时满足，但两种保护距离得出不同判断。 -/
def different (diameter distance : Nat) : Prop :=
  third diameter ∧ fourth diameter ∧ ¬ (distance ≤ 1000 ↔ distance ≤ 500)

theorem differentCoverage (d r : Nat) :
    different d r ↔ d = 100 ∧ 500 < r ∧ r ≤ 1000 := by
  unfold different third fourth
  omega

example : different 100 750 := by simp [different, third, fourth]
example : ¬ different 100 500 := by simp [different]
```

</details>

> 第三十二条　用户或者供水企业对结算水表计量有异议，提出由计量部门进行检定的，另一方应当予以配合。送检期间，供水企业应当提供替换水表。
> 送检水表经计量部门检定，符合国家标准的，检验和更换费用由提出异议方承担；不符合国家标准的，由供水企业承担并负责更换水表。对发生异议前最近一个抄表周期的用水量，由供水企业根据检定结果计算用水量后追收或者退还水费。
> 插卡式水表、远传表的读数与其机械表不一致的，以机械表读数为准核定水量并结算水费。

[第 32 条 · 第二款前半段 · 查看 Lean 形式化](苏州市供水条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条第二款。异议方为用户或供水企业之一，水表已经计量部门检定。
仅分配检验和更换费用，未涉及检定后追收或退还的水费。 -/
inductive Party where
  | customer
  | supplier
  deriving DecidableEq

def costs (objector : Party) (meetsStandard : Bool) : Party :=
  if meetsStandard then objector else .supplier

theorem supplierAlwaysPays (objector : Party) :
    (∀ result, costs objector result = .supplier) ↔ objector = .supplier := by
  constructor
  · intro h
    exact h true
  · rintro rfl result
    cases result <;> rfl

example : costs .customer false = .supplier := rfl
```

</details>

### [苏州市公共汽车客运管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b)

索引公布日 2023-10-09，施行日 2023-12-01。

> 第九条　市、县级市（区）交通运输主管部门会同自然资源和规划、住房和城乡建设、公安、城市管理等部门组织编制公共交通规划，报本级人民政府批准后组织实施。
> 县级市（区）公共交通规划应当报市交通运输主管部门备案。
> 公共汽车客运规划是公共交通规划的重要组成部分，包含公共汽车线网规划、客运服务设施规划、车辆发展规划和公交专用道规划等内容。

[第 9 条 · 公共交通规划的批准和备案 · 查看 Lean 形式化](苏州市公共汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通规划的批准和备案。公共交通规划须经本级政府批准后组织实施，县级市或区的规划还须向市交通运输主管部门备案。 -/
def transitPlanChecks (countyOrDistrict approved filedWithCity : Bool) : Bool :=
  approved && (!countyOrDistrict || filedWithCity)

theorem countyPlanChecksRequireApprovalAndFiling (approved filedWithCity : Bool) :
    transitPlanChecks true approved filedWithCity = (approved && filedWithCity) := by
  rfl

example : transitPlanChecks true true true = true := by decide
example : transitPlanChecks true true false = false := by decide
example : transitPlanChecks false false true = false := by decide
```

</details>

> 第十二条　新建、改建、扩建城市道路等市政设施以及规模居住区、交通枢纽、商业中心、学校、医院、大型公共活动场所等建设项目，应当按照国家、省有关规定和公共交通规划以及配套建设规范配建公共汽车客运服务设施，并由自然资源和规划部门在规划条件中明确。
> 公共汽车客运服务设施配套建设规范由市交通运输主管部门会同自然资源和规划等部门制定。

[第 12 条 · 公共汽车客运服务设施配建及规划条件 · 查看 Lean 形式化](苏州市公共汽车客运管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共汽车客运服务设施配建及规划条件。属于条文所列类别的新建、改建或扩建项目，须按规定配建设施，并在规划条件中明确。 -/
def transitFacilityChecks (coveredProject buildChangeOrExpansion
    providedAccordingToRules statedInPlanningConditions : Bool) : Bool :=
  !(coveredProject && buildChangeOrExpansion) ||
    (providedAccordingToRules && statedInPlanningConditions)

theorem coveredProjectChecksRequireBoth (provided stated : Bool) :
    transitFacilityChecks true true provided stated = (provided && stated) := by
  rfl

example : transitFacilityChecks true true true true = true := by decide
example : transitFacilityChecks true true true false = false := by decide
example : transitFacilityChecks true false false false = true := by decide
```

</details>

### [苏州市公路条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4)

索引公布日 2012-12-06。

> 第六条　市域公路网规划应当根据国道、省道规划和本地实际，由市交通运输主管部门会同规划等行政管理部门编制，报市人民政府批准，并报省交通运输主管部门备案。
> 县道规划由县级市（区）交通运输主管部门会同规划等行政管理部门编制，经县级市（区）人民政府审定后报市人民政府批准，并报省交通运输主管部门备案。
> 乡道、村道规划由镇人民政府编制，经县级市（区）人民政府批准后报市交通运输主管部门备案。

[第 6 条 · 乡道、村道规划的编制、批准和备案 · 查看 Lean 形式化](苏州市公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡道、村道规划的编制、批准和备案。由镇人民政府编制，经县级市（区）人民政府批准后，报市交通运输主管部门备案。 -/
def localRoadPlanComplete (townPrepared countyApproved cityTransportFiled : Bool) : Bool :=
  townPrepared && countyApproved && cityTransportFiled

theorem localRoadPlanRequiresCountyApproval (countyApproved : Bool) :
    localRoadPlanComplete true countyApproved true = countyApproved := by
  cases countyApproved <;> rfl

example : localRoadPlanComplete true true true = true := by decide
example : localRoadPlanComplete true false true = false := by decide
```

</details>

> 第三十条　公路管理机构、收费公路经营管理者，应当通过电台、网站、移动通信、可变情报板、可变限速标志、收费出入口告示牌等设施及时告示运行信息。

[第 30 条 · 公路运行信息的及时告示 · 查看 Lean 形式化](苏州市公路条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路运行信息的及时告示。公路管理机构和收费公路经营管理者均应当通过适当设施及时告示运行信息。 -/
def roadInformationDutyMet (roadAuthority tollOperator suitableFacility timely : Bool) : Bool :=
  !(roadAuthority || tollOperator) || (suitableFacility && timely)

theorem roadInformationDutyRequiresTimelyNotice (tollOperator timely : Bool) :
    roadInformationDutyMet true tollOperator true timely = timely := by
  cases timely <;> rfl

example : roadInformationDutyMet false true true true = true := by decide
example : roadInformationDutyMet false true true false = false := by decide
```

</details>

### [苏州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634)

索引公布日 2022-08-08，施行日 2022-10-01。

> 第三十九条　违反本条例规定，养犬人受到三次以上行政处罚或者具有违法饲养大型犬只、烈性犬只并伤害他人情形的，公安机关对养犬人终生不予办理养犬登记。相关处罚信息纳入公共信用信息系统；违法行为人为流动人口的，相关处罚信息一并纳入流动人口积分管理。

[第 39 条 · 终生不予办理养犬登记 · 查看 Lean 形式化](苏州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 终生不予办理养犬登记。养犬人因违反本条例受到三次以上行政处罚，或者违法饲养大型犬只、烈性犬只并伤害他人的，公安机关终生不予办理养犬登记。 -/
def lifetimeDogRegistrationBar (ordinancePenalties : Nat)
    (illegallyKeptLargeDog illegallyKeptFierceDog injuredAnother : Bool) : Bool :=
  decide (3 ≤ ordinancePenalties) ||
    ((illegallyKeptLargeDog || illegallyKeptFierceDog) && injuredAnother)

theorem dogRegistrationBarForInjury (n : Nat) (large fierce : Bool) :
    lifetimeDogRegistrationBar n large fierce true =
      (decide (3 ≤ n) || large || fierce) := by
  cases large <;> cases fierce <;> simp [lifetimeDogRegistrationBar]

example : lifetimeDogRegistrationBar 3 false false false = true := by decide
example : lifetimeDogRegistrationBar 2 false true true = true := by decide
example : lifetimeDogRegistrationBar 2 true true false = false := by decide
```

</details>

> 第四十一条　本条例规定由公安机关作出行政处罚决定的，其中警告、五百元以下罚款的行政处罚可以由公安派出所决定。

[第 41 条 · 公安派出所行政处罚决定权限 · 查看 Lean 形式化](苏州市养犬管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安派出所行政处罚决定权限。本条例规定由公安机关决定的行政处罚中，公安派出所可以决定警告或者五百元以下罚款。 -/
inductive DogPenaltyKind where
  | warning
  | fine (yuan : Nat)
  | other

def policeStationCanDecide (assignedToPublicSecurity : Bool)
    (penalty : DogPenaltyKind) : Bool :=
  assignedToPublicSecurity && (match penalty with
    | .warning => true
    | .fine yuan => decide (yuan ≤ 500)
    | .other => false)

theorem policeStationFineAuthorityIff (yuan : Nat) :
    policeStationCanDecide true (.fine yuan) = true ↔ yuan ≤ 500 := by
  simp [policeStationCanDecide]

example : policeStationCanDecide true (.fine 500) = true := by decide
example : policeStationCanDecide true (.fine 501) = false := by decide
example : policeStationCanDecide false .warning = false := by decide
```

</details>

### [苏州市内河交通安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2)

索引公布日 2018-01-24，施行日 2018-03-01。

> 第十三条　船舶载运货物应当保证船舶稳性，不得影响驾驶视线。未经地方海事管理机构核定并采取必要安全措施的，船舶载运的货物，甲板以上高度不得超过船舶型深的二分之一，积载宽度不得超出舷外各五十厘米，长度不得超出船身。
> 船舶拖带、顶推应当采取单排一列编队方式，不得使用长缆、独缆、绑拖等拖带方式。使用偏缆不得超过拖船宽度的二分之一。

[第 13 条 · 船舶载运货物的甲板以上高度、两侧外伸宽度和长度 · 查看 Lean 形式化](苏州市内河交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶载运货物的甲板以上高度、两侧外伸宽度和长度。船舶型深与各尺寸均以厘米计；地方海事管理机构核定且已采取必要安全措施的，免于本项尺寸限制。 -/
def cargoDimensions (approved precautions : Bool)
    (depth height port starboard hull cargoLength : Nat) : Prop :=
  (approved = true ∧ precautions = true) ∨
    (2 * height ≤ depth ∧ port ≤ 50 ∧ starboard ≤ 50 ∧ cargoLength ≤ hull)

theorem approval_alone_retains_cargo_limits
    {depth height port starboard hull cargoLength : Nat}
    (h : cargoDimensions true false depth height port starboard hull cargoLength) :
    2 * height ≤ depth ∧ port ≤ 50 ∧ starboard ≤ 50 ∧ cargoLength ≤ hull := by
  rcases h with exception | limits
  · cases exception.2
  · exact limits

example : cargoDimensions true false 201 100 50 50 300 300 := by unfold cargoDimensions; decide
example : ¬ cargoDimensions true false 201 101 50 50 300 300 := by unfold cargoDimensions; decide
example : cargoDimensions true true 201 101 51 50 300 300 := by unfold cargoDimensions; decide
```

</details>

> 第二十七条　快速船、游客自行操作的旅游船艇的活动范围，应当与浴场、游泳区边界线以及相邻航道保持十五米以上的安全距离。
> 快速船航行离岸距离不得超过五公里（有航线签注的除外）。

[第 27 条 · 快速船与游客自行操作的旅游船艇活动范围 · 查看 Lean 形式化](苏州市内河交通安全管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 快速船与游客自行操作的旅游船艇活动范围。距浴场、游泳区边界线及相邻航道均应至少十五米；快速船另须满足离岸五千米上限，有航线签注的免于离岸上限。距离以米计。 -/
def vesselActivityDistances (fast endorsed : Bool)
    (bathing swimming channel offshore : Nat) : Prop :=
  15 ≤ bathing ∧ 15 ≤ swimming ∧ 15 ≤ channel ∧
    (fast = false ∨ endorsed = true ∨ offshore ≤ 5000)

theorem route_endorsement_preserves_channel_distance {bathing swimming channel offshore : Nat}
    (h : vesselActivityDistances true true bathing swimming channel offshore) :
    15 ≤ channel :=
  h.2.2.1

example : vesselActivityDistances true false 15 15 15 5000 := by unfold vesselActivityDistances; decide
example : ¬ vesselActivityDistances true false 15 15 15 5001 := by unfold vesselActivityDistances; decide
example : vesselActivityDistances true true 15 15 15 5001 := by unfold vesselActivityDistances; decide
example : ¬ vesselActivityDistances true true 15 15 14 5001 := by unfold vesselActivityDistances; decide
```

</details>

### [苏州市出租房屋居住安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f)

索引公布日 2019-01-20，施行日 2019-05-01。

> 第二条　本市行政区域内出租用于居住的房屋的租赁、治安、消防等安全管理适用本条例。
> 出租用于居住的房屋的结构安全管理，法律、法规另有规定的，从其规定。
> 宿舍和以标准租金租赁的公有房屋的居住安全管理，按照国家、省、市有关规定执行。以标准租金租赁的公有房屋的承租人转租房屋的，按照本条例规定执行。

[第 2 条 · 本市公有房屋标准租金情形 · 查看 Lean 形式化](苏州市出租房屋居住安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市公有房屋标准租金情形。以标准租金租赁的公有房屋原则上按有关规定执行，承租人转租时适用本条例 -/
def article2AppliesToStandardRentHousing
    (inCity residentialRental publicHousing standardRent tenantSublets : Bool) : Bool :=
  inCity && residentialRental && publicHousing && standardRent && tenantSublets

theorem standardRentSubleaseApplies (inCity residentialRental publicHousing standardRent : Bool) :
    article2AppliesToStandardRentHousing inCity residentialRental publicHousing standardRent true =
      (inCity && residentialRental && publicHousing && standardRent) := by
  simp [article2AppliesToStandardRentHousing]

example : article2AppliesToStandardRentHousing true true true true true = true := rfl
example : article2AppliesToStandardRentHousing true true true true false = false := rfl
```

</details>

> 第二十七条　违反本条例第十四条、第十七条规定未办理住房租赁备案的，由住房城乡建设部门责令限期办理。

[第 27 条 · 住房城乡建设部门限期办理命令 · 查看 Lean 形式化](苏州市出租房屋居住安全管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住房城乡建设部门限期办理命令。第十四条或第十七条规定被违反且住房租赁未备案时，责令限期办理 -/
def article27RequiresFilingOrder (violatesArticle14 violatesArticle17 filed : Bool) : Bool :=
  (violatesArticle14 || violatesArticle17) && !filed

theorem filedDoesNotTriggerOrder (violatesArticle14 violatesArticle17 : Bool) :
    article27RequiresFilingOrder violatesArticle14 violatesArticle17 true = false := by
  simp [article27RequiresFilingOrder]

example : article27RequiresFilingOrder false true false = true := rfl
example : article27RequiresFilingOrder false false false = false := rfl
```

</details>

### [苏州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5)

索引公布日 2024-04-07，施行日 2024-04-15。

> 第三十六条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前将地方性法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
> 常务委员会组成人员应当在常务委员会会议前，对地方性法规案进行研究，准备审议意见，并可以要求参加有关立法调研活动。

[第 36 条 · 常务委员会会议材料送达 · 查看 Lean 形式化](苏州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会会议材料送达。列入议程且无特殊情况时，办公室须提前至少七日向组成人员发送草案、说明和必要参阅资料 -/
def draftPacketDuty (onAgenda special : Bool) : Bool := onAgenda && !special

def draftPacketSatisfies (daysBefore : Nat) (draft explanation references : Bool) : Bool :=
  decide (7 ≤ daysBefore) && draft && explanation && references

theorem timelyDraftPacketSatisfiesDuty (daysBefore : Nat) (h : 7 ≤ daysBefore) :
    draftPacketSatisfies daysBefore true true true = true := by
  simp [draftPacketSatisfies, h]

example : draftPacketDuty true false = true ∧ draftPacketSatisfies 7 true true true = true := by decide
example : draftPacketDuty true true = false ∧ draftPacketSatisfies 6 true true true = false := by decide
example : draftPacketSatisfies 8 true false true = false := by decide
```

</details>

> 第五十五条　修改地方性法规的，应当公布新的地方性法规文本。废止地方性法规的，除由其他地方性法规规定废止的以外，常务委员会应当予以公告。

[第 55 条 · 法规修改、废止后的公示 · 查看 Lean 形式化](苏州市制定地方性法规条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规修改、废止后的公示。修改时应公布新文本；废止时若未由其他地方性法规规定废止，常务委员会须公告 -/
inductive RegulatoryChange where
  | amendment
  | repeal (byAnotherRegulation : Bool)

def publishNewText : RegulatoryChange → Bool
  | .amendment => true
  | .repeal _ => false

def announceRepeal : RegulatoryChange → Bool
  | .amendment => false
  | .repeal byAnotherRegulation => !byAnotherRegulation

theorem otherRegulationRepealExemptsAnnouncement :
    announceRepeal (.repeal true) = false := rfl

example : publishNewText .amendment = true ∧ announceRepeal .amendment = false := by decide
example : publishNewText (.repeal false) = false ∧ announceRepeal (.repeal false) = true := by decide
```

</details>

### [苏州市古城墙保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310)

索引公布日 2017-12-05，施行日 2018-03-01。

> 第十四条　除省级以上文物保护单位之外，古城墙的维修、保护性设施建设等工程项目由古城墙保护管理责任人报姑苏区文化（文物）主管部门批准，并由姑苏区文化（文物）主管部门报市文化（文物）主管部门备案。

[第 14 条 · 古城墙工程项目报批与备案 · 查看 Lean 形式化](苏州市古城墙保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城墙工程项目报批与备案。对不属于省级及以上文物保护单位的古城墙维修及保护性设施建设等工程，保护管理责任人报姑苏区主管部门批准，区主管部门向市主管部门备案。 -/
def localWallProjectProcedure (coveredProject provincialOrHigher : Bool) : Bool :=
  coveredProject && !provincialOrHigher

def wallProjectProcedureComplete (coveredProject provincialOrHigher districtApproved cityFiled : Bool) : Bool :=
  localWallProjectProcedure coveredProject provincialOrHigher &&
    districtApproved && cityFiled

theorem wallProjectNeedsCityFiling (coveredProject provincialOrHigher districtApproved cityFiled : Bool)
    (h : wallProjectProcedureComplete coveredProject provincialOrHigher districtApproved cityFiled = true) :
    cityFiled = true := by
  cases cityFiled <;> simp [wallProjectProcedureComplete] at h ⊢

example : wallProjectProcedureComplete true false true true = true := by decide
example : wallProjectProcedureComplete true false true false = false := by decide
example : wallProjectProcedureComplete true true true true = false := by decide
```

</details>

> 第十五条　砖石城墙的维修应当保留原有构件，采用原样式，最大限度使用原工艺，保持历史风貌。
> 土城墙的保护应当遵循少干预原则，采取必要的隔离保护措施。
> 古城墙遗址应当实行遗址保护。

[第 15 条 · 按古城墙类型采取措施 · 查看 Lean 形式化](苏州市古城墙保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按古城墙类型采取措施。砖石墙维修保留构件、采用原样式、最大限度使用原工艺并保持风貌，土城墙遵循少干预并采取必要隔离，遗址实行遗址保护。 -/
inductive HistoricWallForm where
  | masonry
  | earth
  | ruins

def wallProtectionComplies (form : HistoricWallForm)
    (components style craft appearance minimalIntervention isolation siteProtection : Bool) : Bool :=
  match form with
  | .masonry => components && style && craft && appearance
  | .earth => minimalIntervention && isolation
  | .ruins => siteProtection

theorem masonryRepairRetainsComponents (components style craft appearance minimalIntervention isolation siteProtection : Bool)
    (h : wallProtectionComplies .masonry components style craft appearance minimalIntervention isolation siteProtection = true) :
    components = true := by
  cases components <;> simp [wallProtectionComplies] at h ⊢

example : wallProtectionComplies .masonry true true true true false false false = true := by decide
example : wallProtectionComplies .masonry true true false true false false false = false := by decide
example : wallProtectionComplies .earth false false false false true false true = false := by decide
example : wallProtectionComplies .ruins false false false false false false true = true := by decide
```

</details>

### [苏州市古建筑保护条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905)

索引公布日 2022-10-12，施行日 2023-01-01。

> 第三条　本条例所称古建筑，是指尚未公布为文物保护单位的不可移动文物中的下列建筑物、构筑物：
> （一）建于1911年以前，具有历史、科学、艺术价值的民居、寺庙、祠堂、义庄、会馆、牌坊、桥梁、驳岸、城墙、古井等建筑物、构筑物；
> （二）建于1949年以前，具有重要纪念意义、教育意义的优秀建筑和名人故居。
> 古建筑由文物行政主管部门组织专家鉴定、确认，报市或者县级市人民政府核定公布，列为控制保护建筑，并设立保护标志。

[第 3 条 · 第一款的古建筑材料条件 · 查看 Lean 形式化](苏州市古建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的古建筑材料条件。在尚未公布为文物保护单位的不可移动文物中，分别核验建成年份、建筑类别与相应价值条件 -/
def ancientBuildingCandidate (unlistedImmovable : Bool) (year : Nat)
    (firstCategory historicScientificArtistic secondCategory commemorative educational : Bool) : Bool :=
  unlistedImmovable &&
    ((decide (year < 1911) && firstCategory && historicScientificArtistic) ||
     (decide (year < 1949) && secondCategory && commemorative && educational))

theorem residence1930NeedsBothSignificances (firstCategory historicScientificArtistic commemorative educational : Bool) :
    ancientBuildingCandidate true 1930 firstCategory historicScientificArtistic true commemorative educational =
      (commemorative && educational) := rfl

example : ancientBuildingCandidate true 1930 true true true true true = true := by decide
example : ancientBuildingCandidate true 1930 true true true true false = false := by decide
example : ancientBuildingCandidate true 1949 false false true true true = false := by decide
example : ancientBuildingCandidate false 1910 true true true true true = false := by decide
```

</details>

> 第十三条　修缮古建筑应当遵守不改变原状原则，不得任意改变和破坏原有建筑的布局、结构，不得任意改建、扩建。
> 除经常性保养维护和抢险加固工程外，古建筑的重点修缮，局部复原，建造保护性建筑物、构筑物等工程，应当经文物行政主管部门批准。

[第 13 条 · 第二款列举工程的批准条件 · 查看 Lean 形式化](苏州市古建筑保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列举工程的批准条件。对古建筑重点修缮、局部复原或建造保护性建筑物、构筑物，排除经常性保养维护和抢险加固工程后，须经文物行政主管部门批准 -/
def listedWorksNeedApproval (majorRepair partialRestoration protectiveConstruction
    routineMaintenance emergencyReinforcement : Bool) : Bool :=
  (majorRepair || partialRestoration || protectiveConstruction) &&
    !(routineMaintenance || emergencyReinforcement)

theorem urgentRestorationOutsideApprovalRule (majorRepair protectiveConstruction routineMaintenance : Bool) :
    listedWorksNeedApproval majorRepair true protectiveConstruction routineMaintenance true = false := by
  cases majorRepair <;> cases routineMaintenance <;> rfl

example : listedWorksNeedApproval false true false false false = true := by decide
example : listedWorksNeedApproval false true false false true = false := by decide
example : listedWorksNeedApproval true false false true false = false := by decide
```

</details>

### [苏州市古村落保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b)

索引公布日 2013-12-02。

> 第十条　对符合本条例第三条第二款规定条件的村落，镇人民政府未申报的，市规划部门应当提出申报建议；市规划部门提出申报建议后，镇人民政府仍不申报的，市规划部门会同文化、建设部门直接组织专家评估论证后，报市人民政府批准并公布为苏州市古村落。

[第 10 条 · 符合认定条件且镇政府未申报的村落 · 查看 Lean 形式化](苏州市古村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合认定条件且镇政府未申报的村落。市规划部门应提出申报建议，建议后仍不申报则转入会同有关部门组织专家评估的程序 -/
def suggestionRequired (eligible initiallyFiled : Bool) : Bool :=
  eligible && !initiallyFiled

def evaluationRequired (eligible initiallyFiled suggested laterFiled : Bool) : Bool :=
  suggestionRequired eligible initiallyFiled && suggested && !laterFiled

theorem jointEvaluationRequired :
    evaluationRequired true false true false = true := by decide

example : evaluationRequired true false true true = false := by decide
example : evaluationRequired true false false false = false := by decide
```

</details>

> 第十七条　经规划等有关部门批准，在古村落风貌协调区内新建、翻建、改建、扩建房屋的，其色调、体量、高度、形式等应当符合整体风貌要求，并保证古村落重点保护区轮廓线和主要视线走廊不受影响。

[第 17 条 · 经批准在古村落风貌协调区施工的房屋 · 查看 Lean 形式化](苏州市古村落保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准在古村落风貌协调区施工的房屋。整体风貌应当符合要求，且重点保护区轮廓线和主要视线走廊均不得受影响 -/
def appearanceRequirementsMet
    (overallStylePreserved silhouettePreserved corridorsPreserved : Bool) : Bool :=
  overallStylePreserved && silhouettePreserved && corridorsPreserved

theorem obstructedCorridorFails :
    appearanceRequirementsMet true true false = false := by decide

example : appearanceRequirementsMet true true true = true := by decide
example : appearanceRequirementsMet true false true = false := by decide
```

</details>

### [苏州市古树名木保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54)

索引公布日 2001-12-31。

> 第九条　古树名木主管部门负责古树名木的专业养护、管理，对一级古树名木每季组织检查一次；二级古树名木每半年组织检查一次。列入世界文化遗产名录的单位或者场所以及苏州园林、名居古宅内的二级古树名木，按照一级古树名木的要求进行检查、管理。
> 古树名木主管部门应当选定有资质的专业队伍，从事古树名木的专业养护和治理、复壮工作。

[第 9 条 · 古树名木组织检查周期 · 查看 Lean 形式化](苏州市古树名木保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木组织检查周期。一级按季检查，世界文化遗产名录内的单位或场所及指定园林、古宅内二级树木从同一周期。 -/
def CheckIntervalMonths (gradeOne heritage garden historicHome : Bool) : Nat :=
  if gradeOne || heritage || garden || historicHome then 3 else 6

theorem semiannual_iff_grade_two_outside_listed_sites
    (gradeOne heritage garden historicHome : Bool) :
    CheckIntervalMonths gradeOne heritage garden historicHome = 6 ↔
      gradeOne = false ∧ heritage = false ∧ garden = false ∧ historicHome = false := by
  cases gradeOne <;> cases heritage <;> cases garden <;> cases historicHome <;> decide

example : CheckIntervalMonths false false false false = 6 := by decide
example : CheckIntervalMonths false false true false ≠ 6 := by decide
```

</details>

> 第十一条　古树名木死亡，古树名木的日常管护责任单位、责任人应当报古树名木主管部门确认，查明原因，明确责任，经注销登记后方可处理。

[第 11 条 · 死亡古树名木的处理前置程序 · 查看 Lean 形式化](苏州市古树名木保护管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 死亡古树名木的处理前置程序。日常管护责任方报主管部门确认，并在查明原因、明确责任、注销登记后方可处理。 -/
def DisposalPreconditions (reported confirmed causeKnown responsibilityClear deregistered : Bool) :
    Bool :=
  reported && confirmed && causeKnown && responsibilityClear && deregistered

theorem disposal_preconditions_iff
    (reported confirmed causeKnown responsibilityClear deregistered : Bool) :
    DisposalPreconditions reported confirmed causeKnown responsibilityClear deregistered = true ↔
      reported = true ∧ confirmed = true ∧ causeKnown = true ∧
        responsibilityClear = true ∧ deregistered = true := by
  simp [DisposalPreconditions, Bool.and_eq_true, and_assoc]

example : DisposalPreconditions true true true true true = true := by decide
example : DisposalPreconditions true true true true false = false := by decide
```

</details>

### [苏州市地名管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac)

索引公布日 2012-01-30。

> 第十一条　下列重大地名的命名、更名，在命名、更名前，市、县级市地名主管部门应当予以公示，并组织论证或者听证：
> （一）在国内、省内、市内有较大影响的；
> （二）在本市市区或者同一县级市内具有重大影响的；
> （三）涉及吴文化地名保护名录的；
> （四）历史文化名镇、名村；
> （五）风景名胜区、文物保护单位；
> （六）其他重大地名。

[第 11 条 · 重大地名命名或更名前的公众参与 · 查看 Lean 形式化](苏州市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大地名命名或更名前的公众参与。涵盖六类重大地名。命名或更名前应公示，并在论证和听证中至少采取一项。 -/
def majorName (wide cityImpact wuCulture historic scenicOrHeritage other : Bool) : Bool :=
  wide || cityImpact || wuCulture || historic || scenicOrHeritage || other

def namingProcedureMet (namingOrRenaming major notice review hearing : Bool) : Bool :=
  !(namingOrRenaming && major) || (notice && (review || hearing))

theorem protectedRenameNeedsNotice (review hearing : Bool) :
    namingProcedureMet true (majorName false false true false false false) false review hearing = false := rfl

example : namingProcedureMet true (majorName false false false true false false) true false true = true := rfl
example : namingProcedureMet true (majorName false true false false false false) true false false = false := rfl
```

</details>

> 第十五条　符合地名管理规定，并经批准的地名为标准地名。
> 本条例实施前经地名主管部门普查认定，仍在使用的地名，视为标准地名。

[第 15 条 · 全文 · 查看 Lean 形式化](苏州市地名管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。批准的合规地名或施行前主管部门普查认定且仍使用的地名为标准地名。 -/
def standardPlaceName15 (compliant approved predatesOrdinance recognizedByAuthority stillUsed : Bool) : Bool := (compliant && approved) || (predatesOrdinance && recognizedByAuthority && stillUsed)
theorem standardPlaceName15Positive : standardPlaceName15 false false true true true = true := rfl
example : standardPlaceName15 false false true true true = true := rfl
example : standardPlaceName15 false false true true false = false := rfl
```

</details>

> 第十六条　机关、部队、团体、社会组织、企业、事业单位和媒体的公告、文件、证件、新闻用语、广告、牌匾、地图、地名出版物，以及地名标志和公共场所、公共设施的地名标识等，应当使用标准地名。
> 在标准地名批准前，有关行政主管部门在办理相关行政审批事项时，应当使用土地地块编号作为暂用名称。没有土地地块编号的，使用项目名称作为暂用名称。
> 禁止任何单位和个人公开宣传、使用未经批准的地名。

[第 16 条 · 标准地名批准前行政审批事项的暂用名称 · 查看 Lean 形式化](苏州市地名管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准地名批准前行政审批事项的暂用名称。有土地地块编号时以该编号为暂用名称，没有编号时以项目名称为暂用名称。 -/
def preApprovalTemporaryName (parcelNumber : Option String) (projectName : String) : String :=
  match parcelNumber with
  | some number => number
  | none => projectName

theorem temporaryNameWithoutParcelNumber (projectName : String) :
    preApprovalTemporaryName none projectName = projectName := rfl

example : preApprovalTemporaryName (some "B12") "公园项目" = "B12" := rfl
example : preApprovalTemporaryName (some "B12") "公园项目" ≠ "公园项目" := by decide
```

</details>

### [苏州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682)

索引公布日 2023-12-11，施行日 2024-05-01。

> 第三条　市容环卫管理工作坚持以人民为中心，遵循统一领导、分级负责、属地管理、公众参与、社会监督相结合的原则。

[第 3 条 · 市容环卫管理原则 · 查看 Lean 形式化](苏州市城市市容和环境卫生管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环卫管理原则。以人民为中心，并结合统一领导、分级负责、属地管理、公众参与和社会监督 -/
def followsManagementPrinciples
    (peopleCentered unifiedLeadership tieredResponsibility territorialManagement
      publicParticipation socialOversight : Bool) : Bool :=
  peopleCentered && unifiedLeadership && tieredResponsibility &&
    territorialManagement && publicParticipation && socialOversight

theorem all_principles_satisfy_management_rule :
    followsManagementPrinciples true true true true true true = true := rfl

example : followsManagementPrinciples true true true true true true = true := rfl
example : followsManagementPrinciples true true true true false true = false := rfl
```

</details>

> 第十七条　沿街和公共广场周围建（构）筑物内的经营者不得违反市容环卫、道路通行等规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品。
> 县级市（区）人民政府、镇人民政府、街道办事处可以根据需要，确定并公布允许超出门窗、外墙进行店外经营、作业或者展示商品的区域范围、时段、业态，明确经营者的市容环卫责任等管理要求。

[第 17 条 · 第一款 · 查看 Lean 形式化](苏州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。沿街或公共广场周围经营者，违反有关规定并擅自超出门窗、外墙进行店外占道经营、作业或展示商品的，属于本款禁止情形 -/
def unauthorizedStreetUseProhibited
    (inCoveredBuilding violatesRules unauthorizedBeyondBoundary
      occupiesRoadForBusinessWorkOrDisplay : Bool) : Bool :=
  inCoveredBuilding && violatesRules && unauthorizedBeyondBoundary &&
    occupiesRoadForBusinessWorkOrDisplay

theorem streetDisplayTriggersProhibition :
    unauthorizedStreetUseProhibited true true true true = true := by decide

example : unauthorizedStreetUseProhibited true true true true = true := by decide
example : unauthorizedStreetUseProhibited true true false true = false := by decide
```

</details>

> 第二十五条　户外广告设施应当按照相关专项规划和规定的要求、期限设置，保持安全、整洁、完好。出现损毁、污染、内容显示不完整等影响市容情形以及存在安全隐患的，所有人或者管理人应当及时修复、更换、清洗或者拆除。
> 户外广告设施设置期满的，所有人或者管理人应当拆除并恢复设置载体原状。

[第 25 条 · 第二款 · 查看 Lean 形式化](苏州市城市市容和环境卫生管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。户外广告设施设置期满后，所有人或者管理人应当拆除并恢复设置载体原状 -/
def expiryDutiesMet (expired removed restored : Bool) : Bool :=
  !expired || (removed && restored)

theorem removalAloneInsufficientAfterExpiry (removed : Bool) :
    expiryDutiesMet true removed false = false := by
  cases removed <;> decide

example : expiryDutiesMet true true true = true := by decide
example : expiryDutiesMet true true false = false := by decide
```

</details>

### [苏州市城市更新条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c)

索引公布日 2025-04-09，施行日 2025-06-01。

> 第二十八条　城市更新项目涉及公有房屋的，经市、县级市（区）人民政府同意，符合条件的实施主体可以归集公有房屋承租权。
> 公有房屋所有权人可以通过回购承租权、房屋置换等方式，归集公有房屋承租权，实施城市更新。

[第 28 条 · 涉及公有房屋的城市更新项目 · 查看 Lean 形式化](苏州市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及公有房屋的城市更新项目。符合条件的实施主体须经相应人民政府同意，方可适用首款的承租权归集许可。 -/
def mayCollectPublicTenancies (publicHousing eligibleImplementer governmentConsent : Bool) : Bool :=
  publicHousing && eligibleImplementer && governmentConsent

theorem collection_denied_without_consent (publicHousing eligibleImplementer : Bool) :
    mayCollectPublicTenancies publicHousing eligibleImplementer false = false := by
  cases publicHousing <;> cases eligibleImplementer <;> decide

example : mayCollectPublicTenancies true true true = true := by decide
example : mayCollectPublicTenancies true false true = false := by decide
```

</details>

> 第三十五条　涉及低效产业用地的城市更新项目，土地使用权人满足自身需要后有节余土地且具备独立分宗条件的，在符合规划、安全、生态环境保护等要求的前提下，经依法批准后，可以对节余土地进行分割转让。

[第 35 条 · 低效产业用地城市更新项目中的节余土地 · 查看 Lean 形式化](苏州市城市更新条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低效产业用地城市更新项目中的节余土地。满足自身需要后存在节余土地、具备独立分宗条件、符合相关要求且依法获批的，适用分割转让许可。 -/
def mayTransferSurplusIndustrialLand
    (lowEfficiencyUpdate surplusAfterOwnNeeds independentlyDivisible planningCompliant
      safetyCompliant environmentalCompliant otherRequirementsMet lawfullyApproved : Bool) : Bool :=
  lowEfficiencyUpdate && surplusAfterOwnNeeds && independentlyDivisible &&
    planningCompliant && safetyCompliant && environmentalCompliant &&
    otherRequirementsMet && lawfullyApproved

theorem surplus_transfer_requires_independent_parcel
    (divisible : Bool) :
    mayTransferSurplusIndustrialLand true true divisible true true true true true = divisible := by
  cases divisible <;> decide

example : mayTransferSurplusIndustrialLand true true true true true true true true = true := by decide
example : mayTransferSurplusIndustrialLand true true true true true true true false = false := by decide
```

</details>

> 第三十六条　涉及低效工业用地的城市更新项目，在符合国土空间详细规划、不改变土地用途的前提下，增加容积率和增建结建式地下空间不增收土地价款。

[第 36 条 · 全文 · 查看 Lean 形式化](苏州市城市更新条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。低效工业用地更新符合规划且不改用途的，增容及增建所列地下空间不增收地价。 -/
def landPriceExemption36 (lowEfficiencyIndustrialRenewal conformsDetailedPlan useUnchanged increasedRatio integratedUndergroundAddition : Bool) : Bool := lowEfficiencyIndustrialRenewal && conformsDetailedPlan && useUnchanged && (increasedRatio || integratedUndergroundAddition)
theorem landPriceExemption36Positive : landPriceExemption36 true true true false true = true := rfl
example : landPriceExemption36 true true true false true = true := rfl
example : landPriceExemption36 true true false false true = false := rfl
```

</details>

### [苏州市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e)

索引公布日 2022-12-06，施行日 2023-03-12。

> 第十六条　建设工程项目的附属绿化工程，应当与主体工程同时规划、同时建设、同时完成。附属绿化工程确因季节原因或者其他不可抗力因素不能同时完成的，完成绿化的时间不得迟于主体工程建成后的第一个绿化季节。

[第 16 条 · 建设工程项目的附属绿化工程 · 查看 Lean 形式化](苏州市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程项目的附属绿化工程。应当同步规划、建设和完成；确因季节或其他不可抗力无法同步完成的，最迟在主体工程建成后的第一个绿化季节完成。 -/
def greeningScheduleCompliant (plannedTogether builtTogether completedTogether
    seasonalObstacle otherForceMajeure completedByFirstGreeningSeason : Bool) : Bool :=
  plannedTogether && builtTogether &&
    (completedTogether ||
      ((seasonalObstacle || otherForceMajeure) && completedByFirstGreeningSeason))

theorem late_completion_fails_even_with_exception (plannedTogether builtTogether
    seasonalObstacle otherForceMajeure : Bool) :
    greeningScheduleCompliant plannedTogether builtTogether false seasonalObstacle
      otherForceMajeure false = false := by
  simp [greeningScheduleCompliant]

example : greeningScheduleCompliant true true false true false true = true := by decide
example : greeningScheduleCompliant true true false false false true = false := by decide
```

</details>

> 第三十七条　违反本条例第十六条规定，附属绿化工程未按期完成的，由城市绿化行政主管部门责令限期完成；逾期不完成的，按照未完成建设的绿地建设预算费用的一倍以上三倍以下处以罚款。

[第 37 条 · 附属绿化工程违反第十六条未按期完成 · 查看 Lean 形式化](苏州市城市绿化条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 附属绿化工程违反第十六条未按期完成。先由城市绿化行政主管部门责令限期完成，责令期限届满仍不完成的，处未完成建设的绿地建设预算费用一倍以上三倍以下罚款。 -/
def greeningFinePermitted (originalDeadlineMissed orderOverdueAndIncomplete : Bool)
    (unfinishedBudget fine : Nat) : Prop :=
  originalDeadlineMissed = true ∧ orderOverdueAndIncomplete = true ∧
    unfinishedBudget ≤ fine ∧ fine ≤ 3 * unfinishedBudget

theorem no_fine_before_order_is_overdue (unfinishedBudget fine : Nat) :
    ¬ greeningFinePermitted true false unfinishedBudget fine := by
  simp [greeningFinePermitted]

example : greeningFinePermitted true true 100 300 := by
  unfold greeningFinePermitted
  decide
example : ¬ greeningFinePermitted true true 100 301 := by
  unfold greeningFinePermitted
  decide
```

</details>

### [苏州市基层法治建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75)

索引公布日 2025-04-09，施行日 2025-07-01。

> 第七条　县级市、区人民政府及其工作部门，以及镇人民政府、街道办事处应当实行权责清单制度，优化动态调整流程，实现权责清单统一、规范、高效管理。

[第 7 条 · 权责清单管理的两项要求 · 查看 Lean 形式化](苏州市基层法治建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 权责清单管理的两项要求。对条列政府、部门和街道办事处，实行权责清单制度并优化动态调整流程。 -/
def listsImplemented (usesList improvesUpdates : Bool) : Bool :=
  usesList && improvesUpdates

theorem listImplementationRequirements (usesList improvesUpdates : Bool) :
    listsImplemented usesList improvesUpdates = true ↔
      usesList = true ∧ improvesUpdates = true := by
  cases usesList <;> cases improvesUpdates <;> decide

example : listsImplemented true true = true := by decide
example : listsImplemented true false = false := by decide
```

</details>

> 第十二条　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当规范行政执法工作，落实行政执法公示、执法全过程记录和重大执法决定法制审核等制度，规范行使行政裁量权。
> 严格执行行政执法人员资格管理和持证上岗制度。加强行政执法证件的申领、核发、使用和管理工作。健全行政执法人员退出机制。
> 行政执法中应当推广运用说服教育、劝导示范、行政指导等非强制性手段。推广运用远程监管、移动监管、预警防控等非现场监管方式。

[第 12 条 · 行政执法三项制度的落实 · 查看 Lean 形式化](苏州市基层法治建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法三项制度的落实。第十二条首款列明行政执法公示、执法全过程记录和重大执法决定法制审核制度。 -/
def enforcementSystemsImplemented (publication fullRecord majorDecisionReview : Bool) :
    Bool :=
  publication && fullRecord && majorDecisionReview

theorem namedEnforcementSystems (publication fullRecord majorDecisionReview : Bool) :
    enforcementSystemsImplemented publication fullRecord majorDecisionReview = true ↔
      publication = true ∧ fullRecord = true ∧ majorDecisionReview = true := by
  cases publication <;> cases fullRecord <;> cases majorDecisionReview <;> decide

example : enforcementSystemsImplemented true true true = true := by decide
example : enforcementSystemsImplemented true false true = false := by decide
```

</details>

### [苏州市大运河文化保护传承利用条例](https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff)

索引公布日 2023-01-31，施行日 2023-05-01。

> 第十七条　大运河苏州段世界文化遗产的保护范围和要求以申报世界遗产文本《中国大运河》为准。
> 列入全国重点文物保护单位的大运河文化遗产的保护范围、建设控制地带以省人民政府划定、批准的为准。

[第 17 条 · 全文 · 查看 Lean 形式化](苏州市大运河文化保护传承利用条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。世界遗产范围要求按申报文本，全国重点保护文物按省政府划定批准范围。 -/
def canalHeritageBoundary17 (worldHeritage worldHeritageDossier nationalKeyMonument provincialDesignation : Bool) : Bool := (worldHeritage && worldHeritageDossier) || (nationalKeyMonument && provincialDesignation)
theorem canalHeritageBoundary17Positive : canalHeritageBoundary17 false false true true = true := rfl
example : canalHeritageBoundary17 false false true true = true := rfl
example : canalHeritageBoundary17 false false true false = false := rfl
```

</details>

> 第二十二条　禁止涂污、损坏、擅自移动或者拆除大运河文化遗产保护标识、界桩，或者大运河国家文化公园标识。

[第 22 条 · 大运河保护标识、界桩和国家文化公园标识 · 查看 Lean 形式化](苏州市大运河文化保护传承利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大运河保护标识、界桩和国家文化公园标识。对受保护对象涂污、损坏、擅自移动或者擅自拆除属于禁止行为。 -/
def markerActionForbidden (coveredMarker soiled damaged moved removed authorized : Bool) : Bool :=
  coveredMarker && (soiled || damaged || ((moved || removed) && !authorized))

theorem unauthorizedMoveOfProtectedMarkerForbidden (soiled damaged removed : Bool) :
    markerActionForbidden true soiled damaged true removed false = true := by
  cases soiled <;> cases damaged <;> rfl

example : markerActionForbidden true false true false false true = true := rfl
example : markerActionForbidden true false false true false true = false := rfl
```

</details>

> 第四十条　对破坏大运河文化遗产、违反国家规定污染大运河生态环境等损害国家利益或者社会公共利益的行为，国家规定的机关和法律规定的组织可以依法提起公益诉讼。

[第 40 条 · 第四十条规定的公益诉讼资格 · 查看 Lean 形式化](苏州市大运河文化保护传承利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十条规定的公益诉讼资格。对损害国家利益或社会公共利益的相关行为，国家规定的机关或法律规定的组织可以依法提起公益诉讼。 -/
def mayBringCanalPublicInterestSuit
    (relevantConduct harmsState harmsPublic designatedAgency designatedOrganization : Bool) : Bool :=
  relevantConduct && (harmsState || harmsPublic) && (designatedAgency || designatedOrganization)

theorem noPublicInterestSuitWithoutProtectedInterestHarm
    (relevantConduct designatedOrganization : Bool) :
    mayBringCanalPublicInterestSuit relevantConduct false false true designatedOrganization = false := by
  cases relevantConduct <;> rfl

example : mayBringCanalPublicInterestSuit true false true false true = true := rfl
example : mayBringCanalPublicInterestSuit true true true false false = false := rfl
```

</details>

### [苏州市太湖生态岛条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6)

索引公布日 2021-06-04，施行日 2021-08-01。

> 第八条　新建、改建、扩建的建（构）筑物，应当严格按照法定规划控制高度，其体量、色彩、形式、空间尺度等要素，应当与环境和自然景观相协调，体现江南文化特色和水乡韵味。

[第 8 条 · 太湖生态岛新建、改建、扩建建（构）筑物的高度与风貌 · 查看 Lean 形式化](苏州市太湖生态岛条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 太湖生态岛新建、改建、扩建建（构）筑物的高度与风貌。在适用工程中，高度须符合法定规划，风貌要素须与环境和自然景观相协调，并体现江南文化特色和水乡韵味。 -/
def buildingMeetsArticle8 (newBuild renovation expansion plannedHeight
    environmentalHarmony landscapeHarmony jiangnanCharacter watersideCharacter : Bool) : Bool :=
  !(newBuild || renovation || expansion) ||
    (plannedHeight && environmentalHarmony && landscapeHarmony &&
      jiangnanCharacter && watersideCharacter)

theorem applicableBuildingMeetsEachRequirement (n r x h e l j w : Bool)
    (applicable : (n || r || x) = true) :
    buildingMeetsArticle8 n r x h e l j w = true ↔
      h = true ∧ e = true ∧ l = true ∧ j = true ∧ w = true := by
  simp [buildingMeetsArticle8, applicable, Bool.and_eq_true, and_assoc]

example : buildingMeetsArticle8 true false false true true true true true = true := by decide
example : buildingMeetsArticle8 false false true false true true true true = false := by decide
example : buildingMeetsArticle8 false true false true true false true true = false := by decide
```

</details>

> 第十一条　太湖生态岛应当按照《江苏省太湖水污染防治条例》确定的一级保护区的要求进行水污染防治，逐步优化全域水质。
> 太湖生态岛内污水应当经处理达标后方可排放。全面提升污水收集、厂网运行、尾水处理能力，逐步达到太湖流域污水处理的领先水平。

[第 11 条 · 太湖生态岛内污水排放的前置条件 · 查看 Lean 形式化](苏州市太湖生态岛条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 太湖生态岛内污水排放的前置条件。岛内污水排放前，须已处理并达到排放标准。 -/
def passesIslandDischargePrecondition (onIsland discharge treated meetsStandard : Bool) : Bool :=
  !(onIsland && discharge) || (treated && meetsStandard)

theorem islandDischargeRequiresTreatmentAndCompliance (treated meetsStandard : Bool) :
    passesIslandDischargePrecondition true true treated meetsStandard = true ↔
      treated = true ∧ meetsStandard = true := by
  simp [passesIslandDischargePrecondition, Bool.and_eq_true]

example : passesIslandDischargePrecondition true true true true = true := by decide
example : passesIslandDischargePrecondition true true true false = false := by decide
example : passesIslandDischargePrecondition true true false true = false := by decide
```

</details>

### [苏州市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150)

索引公布日 2020-08-10，施行日 2020-10-01。

> 第二条　依法保障妇女在政治、经济、文化、教育、社会、人身、婚姻家庭等方面的权益是全社会的共同责任。

[第 2 条 · 共同责任 · 查看 Lean 形式化](苏州市妇女权益保障条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同责任。依法保障妇女权益是各社会主体的共同责任，覆盖条文列举领域 -/
inductive RightsField where
  | political | economic | cultural | educational | social | personal | marriageFamily | other
  deriving DecidableEq

def sharedProtectionDuty (isSocietyMember : Bool) (hasLegalBasis : Bool)
    (_ : RightsField) : Bool :=
  isSocietyMember && hasLegalBasis

theorem members_share_protection_duty (f : RightsField) :
    sharedProtectionDuty true true f = true := rfl

example : sharedProtectionDuty true true .educational = true := rfl
example : sharedProtectionDuty true false .marriageFamily = false := rfl
```

</details>

> 第十八条　女方产假期满，家庭照护一周岁以内婴儿确有困难的，经男方本人申请、用人单位批准，男方可以享受育婴假。育婴假时长、期间工资福利待遇由男方和其用人单位约定。

[第 18 条 · 男方育婴假 · 查看 Lean 形式化](苏州市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 男方育婴假。女方产假期满、家庭照护一周岁以内婴儿确有困难，且男方本人申请经单位批准后，可以享受育婴假。 -/
def infantCareLeave (maternityLeaveEnded infantWithinOneYear careDifficulty personalApplication employerApproval : Bool) : Bool :=
  maternityLeaveEnded && infantWithinOneYear && careDifficulty && personalApplication && employerApproval

theorem infantCareLeaveWithoutApproval (ended age difficulty applied : Bool) :
    infantCareLeave ended age difficulty applied false = false := by
  simp [infantCareLeave]

example : infantCareLeave true true true true true = true := by decide
example : infantCareLeave true true false true true = false := by decide
```

</details>

> 第三十五条　公共场所母乳哺育设施的运行维护应当由所有权人负责，但所有权人、管理人和使用人之间对于维护责任另有约定的，从其约定。
> 已建成投入使用的公共场所母乳哺育设施不得擅自拆除、迁移、改变用途或者无故停止向社会公众开放。
> 任何单位和个人不得损坏、违法占用公共场所母乳哺育设施。

[第 35 条 · 公共场所母乳哺育设施维护 · 查看 Lean 形式化](苏州市妇女权益保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所母乳哺育设施维护。原则上由所有权人负责运行维护，所有权人、管理人和使用人之间对维护责任另有约定时适用约定。 -/
inductive FacilityMaintenanceBasis where
  | owner
  | agreement
  deriving DecidableEq

def facilityMaintenanceBasis (separateAgreement : Bool) : FacilityMaintenanceBasis :=
  if separateAgreement then .agreement else .owner

theorem facilityMaintenanceAgreementGoverns :
    facilityMaintenanceBasis true = .agreement := rfl

example : facilityMaintenanceBasis false = .owner := by decide
example : facilityMaintenanceBasis true ≠ .owner := by decide
```

</details>

### [苏州市安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524)

索引公布日 2025-02-05，施行日 2025-06-01。

> 第六条　市、县级市（区）人民政府的安全生产委员会负责研究部署、统筹协调、推动解决本行政区域安全生产工作的重大事项和重大问题，研究各成员单位的职责分工。安全生产委员会办公室设在同级应急管理部门，承担安全生产委员会日常工作，依法履行指导协调、监督检查、巡查考核等职责。

[第 6 条 · 同级机构设置及职责 · 查看 Lean 形式化](苏州市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级机构设置及职责。市、县级市和区的安全生产委员会办公室设在同级应急管理部门，并承担委员会日常工作及指导协调、监督检查和巡查考核 -/
inductive AdministrativeLevel where
  | city | countyLevelCity | district
  deriving DecidableEq

inductive OfficeTask where
  | dailyWork | guidanceAndCoordination | supervisionAndInspection | patrolAndAssessment
  deriving DecidableEq

def officeTasks (committeeLevel emergencyDepartmentLevel : AdministrativeLevel) : List OfficeTask :=
  if committeeLevel = emergencyDepartmentLevel then
    [.dailyWork, .guidanceAndCoordination, .supervisionAndInspection, .patrolAndAssessment]
  else []

theorem officeTasksAtSameLevel (level : AdministrativeLevel) (task : OfficeTask) :
    task ∈ officeTasks level level := by
  cases task <;> simp [officeTasks]

example : OfficeTask.dailyWork ∈ officeTasks .district .district := by decide
example : OfficeTask.patrolAndAssessment ∉ officeTasks .city .district := by decide
```

</details>

> 第四十五条　市、县级市（区）人民政府及其负有安全生产监督管理职责的部门应当建立健全生产安全事故警示教育工作机制，对行业、领域的典型事故、重特大事故或者有较大社会影响的事故开展警示教育，通过安全提示、全面排查、专项整治等措施，防止发生类似事故。

[第 45 条 · 事故警示教育启动条件 · 查看 Lean 形式化](苏州市安全生产条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故警示教育启动条件。市、县级市（区）政府及其有关监督管理部门对行业、领域典型事故、重特大事故或者有较大社会影响的事故开展警示教育 -/
def requiresWarningEducation (typical majorOrEspeciallyMajor substantialSocialImpact : Bool) : Bool :=
  typical || majorOrEspeciallyMajor || substantialSocialImpact

theorem socialImpactSufficesForWarningEducation (typical majorOrEspeciallyMajor : Bool) :
    requiresWarningEducation typical majorOrEspeciallyMajor true = true := by
  simp [requiresWarningEducation]

example : requiresWarningEducation false true false = true := by decide
example : requiresWarningEducation false false false = false := by decide
```

</details>

### [苏州市实施《中华人民共和国文物保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60)

索引公布日 2016-05-31。

> 第八条　建设工程选址，应当避开文物保护单位；因特殊情况不能避开的，应当实施原址保护；无法实施原址保护、必须进行迁移或者拆除的，应当依照有关法律、法规的规定执行。

[第 8 条 · 建设工程选址与原址保护 · 查看 Lean 形式化](苏州市实施《中华人民共和国文物保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程选址与原址保护。特殊情况导致无法避开时要求原址保护，确实无法实施原址保护的情形另行处理 -/
def onsiteProtectionRequired (specialCircumstances canAvoid canProtectOnsite : Bool) : Bool :=
  specialCircumstances && !canAvoid && canProtectOnsite

theorem onsiteProtectionCases (canAvoid : Bool) :
    onsiteProtectionRequired true canAvoid true = !canAvoid := by
  cases canAvoid <;> rfl

example : onsiteProtectionRequired true false true = true := rfl
example : onsiteProtectionRequired true true true = false := rfl
example : onsiteProtectionRequired true false false = false := rfl
```

</details>

> 第二十条　文物收藏单位以外的单位或者个人可以收藏通过合法方式取得的文物，其收藏的文物可以依法流通，但法律、行政法规禁止流通的除外。
> 鼓励文物收藏者将其收藏的文物捐赠、出借给国有文物收藏单位。

[第 20 条 · 第一款中文物收藏和流通 · 查看 Lean 形式化](苏州市实施《中华人民共和国文物保护法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中文物收藏和流通。模型限于文物收藏单位以外的单位和个人，结合合法取得与法定禁止流通例外 -/
def outsideCollectionCirculationAllowed
    (outsideCollectingInstitution lawfullyAcquired otherwiseLawful prohibited : Bool) : Bool :=
  outsideCollectingInstitution && lawfullyAcquired && otherwiseLawful && !prohibited

theorem circulationExclusion (prohibited : Bool) :
    outsideCollectionCirculationAllowed true true true prohibited = !prohibited := rfl

example : outsideCollectionCirculationAllowed true true true false = true := rfl
example : outsideCollectionCirculationAllowed true true true true = false := rfl
example : outsideCollectionCirculationAllowed true false true false = false := rfl
```

</details>

### [苏州市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d)

索引公布日 2026-01-29，施行日 2026-07-01。

> 第十一条　巡游车车辆经营权实行无偿、有期限使用制度。
> 新增车辆经营权由交通运输部门根据综合交通运输发展规划、客运出租汽车市场供需状况，依法按照公开、公平、公正的原则配置。

[第 11 条 · 第二款新增经营权配置 · 查看 Lean 形式化](苏州市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款新增经营权配置。交通运输部门依据发展规划和供需状况配置新增经营权，并遵循公开、公平、公正原则 -/
def newTaxiAllocationMeetsListedRequirements (transportDepartment followsPlan considersDemand
    openProcess fair impartial : Bool) : Bool :=
  transportDepartment && followsPlan && considersDemand && openProcess && fair && impartial

theorem newTaxiAllocationRequiresImpartiality (impartial : Bool) :
    newTaxiAllocationMeetsListedRequirements true true true true true impartial = impartial := by
  cases impartial <;> rfl

example : newTaxiAllocationMeetsListedRequirements true true true true true true = true := rfl
example : newTaxiAllocationMeetsListedRequirements true false true true true true = false := rfl
```

</details>

> 第三十五条　市场监督管理部门依法查处客运出租汽车经营中的不正当竞争、消费欺诈、价格违法、广告违法以及非法改装、破坏或者使用未经检定合格的计程计价设备等违法行为。
> 税务部门依法查处不按照规定开具发票等违法行为。
> 公安机关依法查处客运出租汽车行业治安和道路交通安全等违法行为，做好驾驶员的核查和车辆管理工作。

[第 35 条 · 第一、二款所列市场违法和开票违法的查处机关 · 查看 Lean 形式化](苏州市客运出租汽车管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款所列市场违法和开票违法的查处机关。市场监督管理部门负责不正当竞争、消费欺诈、价格违法和广告违法，税务部门负责未按规定开具发票 -/
inductive ListedTaxiCommercialViolation where
  | unfairCompetition | consumerFraud | unlawfulPricing | unlawfulAdvertising
  | noncompliantInvoicing
  deriving DecidableEq

inductive TaxiCommercialEnforcementDepartment where
  | marketRegulation | tax
  deriving DecidableEq

def listedTaxiCommercialEnforcementDepartment :
    ListedTaxiCommercialViolation → TaxiCommercialEnforcementDepartment
  | .noncompliantInvoicing => .tax
  | .unfairCompetition | .consumerFraud | .unlawfulPricing | .unlawfulAdvertising =>
      .marketRegulation

theorem taxEnforcementForInvoiceViolation (violation : ListedTaxiCommercialViolation) :
    listedTaxiCommercialEnforcementDepartment violation = .tax ↔
      violation = .noncompliantInvoicing := by
  cases violation <;> decide

example : listedTaxiCommercialEnforcementDepartment .unlawfulPricing = .marketRegulation := rfl
example : listedTaxiCommercialEnforcementDepartment .noncompliantInvoicing ≠ .marketRegulation := by decide
```

</details>

### [苏州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3)

国家库快照版本 4028abcc61277793016127c8cb4b09a3。

> 第三条　本条例所称居家养老服务，是指由政府及其有关部门、企业事业单位、基层群众性自治组织、社会组织和个人协助家庭，为六十周岁以上居家老年人提供的服务。
> 本条例所称居家养老服务设施包括日间照料中心、助餐点、助浴点、虚拟养老院等用于居家养老服务的房屋及其附属设施。

[第 3 条 · 第一款服务定义 · 查看 Lean 形式化](苏州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款服务定义。以年满六十周岁、居家及协助家庭提供服务为条件 -/
def homeCareService (age : Nat) (livesAtHome assistsFamily : Bool) : Bool :=
  decide (60 ≤ age) && livesAtHome && assistsFamily

theorem homeCareAgeThreshold (age : Nat) :
    homeCareService age true true = true ↔ 60 ≤ age := by
  simp [homeCareService]

example : homeCareService 60 true true = true := by decide
example : homeCareService 59 true true = false := by decide
example : homeCareService 65 false true = false := by decide
```

</details>

> 第八条　市和县级市（区）民政部门（以下简称民政部门）是本行政区域居家养老服务工作的主管部门，负责居家养老服务指导、规范、监督管理工作。
> 发展改革、教育、公安、财政、人力资源社会保障、国土资源、住房城乡建设、规划、商务、工商、文化、卫生计生、食品药品监管、体育、环保、审计、价格等部门，应当按照各自职责做好居家养老服务工作。

[第 8 条 · 第一款民政主管职责 · 查看 Lean 形式化](苏州市居家养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款民政主管职责。市及县级市、区民政部门在各自行政区域负责指导、规范、监督管理 -/
inductive CivilAffairsLevel where
  | city | countyLevelCity | district | township
  deriving DecidableEq

def civilAffairsSupervisoryRemit
    (level : CivilAffairsLevel) (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction && match level with
  | .city | .countyLevelCity | .district => true
  | .township => false

theorem districtCivilAffairsJurisdiction (withinJurisdiction : Bool) :
    civilAffairsSupervisoryRemit .district withinJurisdiction = withinJurisdiction := by
  cases withinJurisdiction <;> rfl

example : civilAffairsSupervisoryRemit .countyLevelCity true = true := by decide
example : civilAffairsSupervisoryRemit .district false = false := by decide
example : civilAffairsSupervisoryRemit .township true = false := by decide
```

</details>

### [苏州市市政设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d)

索引公布日 2016-05-31，施行日 2016-07-01。

> 第二十一条　需要依附于城市道路设置设施的，应当报经市政设施行政主管部门和公安机关交通管理部门批准并缴纳城市道路占用费后方可实施。
> 设置交通安全、治安岗亭、公交场站、环卫等社会公益性设施，经批准，可以免收城市道路占用费。

[第 21 条 · 道路附属设施设置 · 查看 Lean 形式化](苏州市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路附属设施设置。设置时须取得两部门批准，缴纳占用费，或者属社会公益性设施且获准免缴。 -/
def roadFacilityMayProceed (municipalApproval trafficApproval paid publicFacility waiverApproved : Bool) : Bool :=
  municipalApproval && trafficApproval && (paid || (publicFacility && waiverApproved))

theorem publicFacilityWaiverRetainsDualApproval (municipalApproval trafficApproval : Bool) :
    roadFacilityMayProceed municipalApproval trafficApproval false true true =
      (municipalApproval && trafficApproval) := by
  simp [roadFacilityMayProceed]

example : roadFacilityMayProceed true true false true true = true := by decide
example : roadFacilityMayProceed true false false true true = false := by decide
example : roadFacilityMayProceed true true false false true = false := by decide
```

</details>

> 第二十八条　城市桥涵应当按照规定用途使用和管理，任何单位或者个人不得擅自占用。确需占用的，应当向市政设施行政主管部门申请，经审批同意，签订临时占用及设施保护协议后，按照规定临时占用。影响道路通行的，还应当征得公安机关交通管理部门的同意。

[第 28 条 · 城市桥涵临时占用 · 查看 Lean 形式化](苏州市市政设施管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市桥涵临时占用。确需临时占用时须经市政设施主管部门同意、签订协议并按规定占用。影响道路通行时还须取得交管同意。 -/
def temporaryBridgeOccupation (needed municipalApproval signedAgreement complies affectsTraffic trafficConsent : Bool) : Bool :=
  needed && municipalApproval && signedAgreement && complies && (!affectsTraffic || trafficConsent)

theorem trafficImpactRequiresTrafficConsent (trafficConsent : Bool) :
    temporaryBridgeOccupation true true true true true trafficConsent = trafficConsent := by
  simp [temporaryBridgeOccupation]

example : temporaryBridgeOccupation true true true true false false = true := by decide
example : temporaryBridgeOccupation true true true true true false = false := by decide
example : temporaryBridgeOccupation true true false true true true = false := by decide
```

</details>

> 第三十六条　城市照明是指由功能照明和景观照明构成的城市户外照明，包括城市道路、桥涵、免费开放公园、公共绿地、住宅区以及其他建（构）筑物等功能照明和景观照明。
> 城市照明设施是指用于城市照明供配电系统、照明配光系统、控制管理系统的配电室、变压器、配电箱、控制箱、监控器、灯杆、支架、管线、灯具总成、工作井及照明附属设备等。

[第 36 条 · 城市照明定义 · 查看 Lean 形式化](苏州市市政设施管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市照明定义。城市照明是所列地点的城市户外功能或景观照明，设施包括供配电、配光、控制管理系统设备。 -/
def urbanLightingDefinition36 (urbanOutdoor functionalLighting landscapeLighting listedLocation : Bool) : Bool := urbanOutdoor && (functionalLighting || landscapeLighting) && listedLocation
theorem urbanLightingDefinition36Positive : urbanLightingDefinition36 true false true true = true := rfl
example : urbanLightingDefinition36 true false true true = true := rfl
example : urbanLightingDefinition36 false false true true = false := rfl
```

</details>

### [苏州市市民体育健身条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0)

索引公布日 2016-05-31，施行日 2002-03-01。

> 第十条　街道、镇和村公共体育健身设施的建设、维护和更新经费，除了由各级人民政府财政支出外，可以从体育彩票公益金中安排一定经费予以保证。
> 新建或者改建、扩建住宅区，按照规划建设公共体育健身设施的经费由建设单位负责，其维护和管理由物业管理企业负责。
> 鼓励企业、事业单位、其他组织和个人向公共体育健身事业捐赠资金或者设施。受赠单位或者使用人应当负责设施的维护和管理。

[第 10 条 · 住宅区公共体育健身设施 · 查看 Lean 形式化](苏州市市民体育健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区公共体育健身设施。按照规划建设公共体育健身设施的新建、改建或扩建住宅区，建设单位负担经费，物业管理企业负责维护和管理。 -/
inductive HousingProject where
  | newBuild | renovation | expansion | existing
  deriving DecidableEq

inductive FacilityResponsibleParty where
  | developer | propertyManager
  deriving DecidableEq

def residentialFacilityResponsibilities (project : HousingProject) (planned : Bool) :
    Option (FacilityResponsibleParty × FacilityResponsibleParty) :=
  if planned && decide (project ≠ .existing) then
    some (.developer, .propertyManager)
  else none

theorem expanded_planned_facility_responsibility :
    residentialFacilityResponsibilities .expansion true = some (.developer, .propertyManager) := rfl

example : residentialFacilityResponsibilities .newBuild true = some (.developer, .propertyManager) := rfl
example : residentialFacilityResponsibilities .renovation false = none := rfl
example : residentialFacilityResponsibilities .existing true = none := rfl
```

</details>

> 第十七条　提倡单位的体育场馆向市民开放。
> 在不影响教学的情况下，学校的体育场馆应当向市民开放。

[第 17 条 · 学校体育场馆向市民开放 · 查看 Lean 形式化](苏州市市民体育健身条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校体育场馆向市民开放。体育场馆属于学校且向市民开放不影响教学时，适用本条的开放义务。 -/
def mandatoryVenueOpening (schoolVenue affectsTeaching : Bool) : Bool :=
  schoolVenue && !affectsTeaching

theorem mandatory_opening_preserves_teaching (schoolVenue affectsTeaching : Bool)
    (required : mandatoryVenueOpening schoolVenue affectsTeaching = true) :
    affectsTeaching = false := by
  cases affectsTeaching <;> simp_all [mandatoryVenueOpening]

example : mandatoryVenueOpening true false = true := rfl
example : mandatoryVenueOpening true true = false := rfl
example : mandatoryVenueOpening false false = false := rfl
```

</details>

### [苏州市平安建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4)

索引公布日 2025-04-09，施行日 2025-04-09。

> 第四十二条　健全完善有事好商量等多方议事协商机制，开展基层援法议事等活动，广泛听取意见建议并及时反馈采纳情况。

[第 42 条 · 基层议事的意见办理 · 查看 Lean 形式化](苏州市平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层议事的意见办理。多方议事协商工作包括广泛听取意见建议及及时反馈其采纳情况 -/
def handlesConsultationOpinions (heardBroadly reportedAdoptionPromptly : Bool) : Bool :=
  heardBroadly && reportedAdoptionPromptly

theorem consultationRequiresTimelyFeedback (heardBroadly reportedAdoptionPromptly : Bool)
    (complies : handlesConsultationOpinions heardBroadly reportedAdoptionPromptly = true) :
    reportedAdoptionPromptly = true := by
  exact (Bool.and_eq_true_iff.mp complies).2

example : handlesConsultationOpinions true true = true := by decide
example : handlesConsultationOpinions true false = false := by decide
```

</details>

> 第四十六条　深化公共法律服务体系建设，整合律师、公证、司法鉴定、仲裁、人民调解、法律援助等法律服务资源，通过公共法律服务中心提供综合性、一站式公共法律服务，为平安建设提供法律服务保障。

[第 46 条 · 公共法律服务体系建设 · 查看 Lean 形式化](苏州市平安建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共法律服务体系建设。整合法律服务资源，并通过公共法律服务中心提供综合性、一站式公共法律服务 -/
def deliversIntegratedPublicLegalService
    (resourcesIntegrated centerProvidesComprehensiveOneStopService : Bool) : Bool :=
  resourcesIntegrated && centerProvidesComprehensiveOneStopService

theorem integratedResourcesStillRequireCenterService (centerService : Bool) :
    deliversIntegratedPublicLegalService true centerService = centerService := by
  rfl

example : deliversIntegratedPublicLegalService true true = true := by decide
example : deliversIntegratedPublicLegalService true false = false := by decide
```

</details>

### [苏州市慈善促进条例](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f)

索引公布日 2024-06-13，施行日 2024-09-01。

> 第二十三条　广播、电视、报刊、互联网等媒体应当安排一定的时段或者版面，播放或者刊登慈善公益广告，普及慈善知识，宣传慈善事迹，弘扬慈善文化，营造有利于慈善事业发展的良好氛围。

[第 23 条 · 媒体慈善公益广告投放 · 查看 Lean 形式化](苏州市慈善促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体慈善公益广告投放。以至少安排时段或版面并实际播放或刊登公益广告来表示投放部分的落实 -/
def charityAdPlacement (airtime space broadcast publish : Bool) : Bool :=
  (airtime || space) && (broadcast || publish)

theorem charityAdPlacement_iff (airtime space broadcast publish : Bool) :
    charityAdPlacement airtime space broadcast publish = true ↔
      (airtime = true ∨ space = true) ∧ (broadcast = true ∨ publish = true) := by
  cases airtime <;> cases space <;> cases broadcast <;> cases publish <;>
    simp [charityAdPlacement]

example : charityAdPlacement false true false true = true := by decide
example : charityAdPlacement true false false false = false := by decide
```

</details>

> 第二十五条　慈善组织及其取得的收入依法享受税收优惠。
> 自然人、法人和非法人组织捐赠财产用于慈善活动的，依法享受税收优惠。

[第 25 条 · 捐赠人税收优惠 · 查看 Lean 形式化](苏州市慈善促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐赠人税收优惠。仅建模财产捐赠用于慈善活动且符合法定优惠条件时的捐赠人优惠 -/
def donorRelief (donatedProperty charitableUse satisfiesTaxLaw : Bool) : Bool :=
  donatedProperty && charitableUse && satisfiesTaxLaw

theorem donorRelief_requiresCharitableUse (donatedProperty charitableUse satisfiesTaxLaw : Bool)
    (h : donorRelief donatedProperty charitableUse satisfiesTaxLaw = true) :
    charitableUse = true := by
  cases charitableUse <;> simp_all [donorRelief]

example : donorRelief true true true = true := by decide
example : donorRelief true false true = false := by decide
```

</details>

### [苏州市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90)

索引公布日 2018-08-06，施行日 2019-01-01。

> 第十三条　建设单位应当按照有关法律、法规的规定以及合同的约定，承担保修期间房屋质量缺陷的保修和治理责任，但因使用不当、不可抗力、第三方侵权行为造成的损坏除外。
> 房屋的勘察、设计、施工、监理等单位应当按照有关法律、法规的规定以及与建设单位所签订合同的约定承担相应责任。

[第 13 条 · 保修期间房屋质量缺陷的建设单位责任 · 查看 Lean 形式化](苏州市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保修期间房屋质量缺陷的建设单位责任。保修期间的房屋质量缺陷原则上由建设单位依规定和约定保修、治理，使用不当、不可抗力或第三方侵权造成的损坏除外。 -/
def developerWarrantyRequired (inWarranty qualityDefect misuse forceMajeure thirdPartyTort : Bool) : Bool :=
  inWarranty && qualityDefect && !(misuse || forceMajeure || thirdPartyTort)

theorem warrantyExcludedWhenDamageHasExceptedCause (inWarranty qualityDefect misuse forceMajeure thirdPartyTort : Bool)
    (excepted : (misuse || forceMajeure || thirdPartyTort) = true) :
    developerWarrantyRequired inWarranty qualityDefect misuse forceMajeure thirdPartyTort = false := by
  simp [developerWarrantyRequired, excepted]

example : developerWarrantyRequired true true false false false = true := by decide
example : developerWarrantyRequired true true false false true = false := by decide
example : developerWarrantyRequired false true false false false = false := by decide
```

</details>

> 第十五条　不需要申领建筑工程施工许可证的房屋结构改造，禁止拆改房屋的基础、墙、柱、主梁及屋架等主要承重构件，或者超过房屋原设计承载力增加荷载。

[第 15 条 · 无需施工许可证的房屋结构改造 · 查看 Lean 形式化](苏州市房屋使用安全管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无需施工许可证的房屋结构改造。无需申领施工许可证的房屋结构改造禁止拆改主要承重构件或超过原设计承载力增加荷载。 -/
def permitExemptAlterationProhibited (permitExempt changesPrimaryLoadBearingPart exceedsOriginalCapacity : Bool) : Bool :=
  permitExempt && (changesPrimaryLoadBearingPart || exceedsOriginalCapacity)

theorem unlicensedPermitExemptAlterationProhibitedForStructuralRisk (changesPrimaryLoadBearingPart exceedsOriginalCapacity : Bool)
    (risk : (changesPrimaryLoadBearingPart || exceedsOriginalCapacity) = true) :
    permitExemptAlterationProhibited true changesPrimaryLoadBearingPart exceedsOriginalCapacity = true := by
  simp [permitExemptAlterationProhibited, risk]

example : permitExemptAlterationProhibited true true false = true := by decide
example : permitExemptAlterationProhibited true false true = true := by decide
example : permitExemptAlterationProhibited true false false = false := by decide
```

</details>

> 第二十四条　使用建筑幕墙或者外墙外保温系统的房屋，房屋使用安全责任人应当加强对建筑幕墙或者外墙外保温系统的安全检查和维修、养护，发现建筑幕墙或者外墙外保温系统存在破损、脱落等安全隐患的，应当采取相应防护措施。

[第 24 条 · 全文 · 查看 Lean 形式化](苏州市房屋使用安全管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。责任人检查维修养护幕墙外保温，发现隐患采取防护措施。 -/
def exteriorBuildingDuty24 (responsiblePerson curtainWall externalInsulation inspectsMaintains hazardsFound protectionTaken : Bool) : Bool := responsiblePerson && (curtainWall || externalInsulation) && (inspectsMaintains && (!hazardsFound || protectionTaken))
theorem exteriorBuildingDuty24Positive : exteriorBuildingDuty24 true false true true true true = true := rfl
example : exteriorBuildingDuty24 true false true true true true = true := rfl
example : exteriorBuildingDuty24 true false true true true false = false := rfl
```

</details>

### [苏州市排水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728)

索引公布日 2014-02-05。

> 第十七条　在汛期或者发生特殊情况时，排水单位和个人应当服从防汛指挥机构和排水行政主管部门的统一调度，按照要求排水。

[第 17 条 · 统一调度排水 · 查看 Lean 形式化](苏州市排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一调度排水。排水单位或个人在汛期或特殊情况时应服从统一调度并按要求排水 -/
def coordinatedDrainageDuty (drainageUnitOrPerson floodPeriod exceptionalSituation : Bool) : Bool :=
  drainageUnitOrPerson && (floodPeriod || exceptionalSituation)

theorem floodPeriodTriggersCoordinatedDrainage (exceptionalSituation : Bool) :
    coordinatedDrainageDuty true true exceptionalSituation = true := rfl

example : coordinatedDrainageDuty true false true = true := by decide
example : coordinatedDrainageDuty true false false = false := by decide
example : coordinatedDrainageDuty false true true = false := by decide
```

</details>

### [苏州市教育督导条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b)

索引公布日 2023-08-08，施行日 2023-10-01。

> 第八条　市和县级市、区人民政府设立总督学和副总督学。总督学由教育行政部门主要负责人担任。
> 市和县级市、区人民政府根据教育督导工作需要，任命专职督学，聘任兼职督学，向督学颁发督学证。兼职督学的任期为三年，可以连续任职，连续任职不得超过三个任期。兼职督学在开展教育督导工作时与专职督学享有同等职权。
> 督学的取消任命或者解聘按照相关规定执行。
> 兼职督学因参加教育督导工作产生的交通、食宿、劳务等费用，按照规定纳入教育督导经费列支。

[第 8 条 · 第二款兼职督学连续任职期限 · 查看 Lean 形式化](苏州市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款兼职督学连续任职期限。兼职督学每任期三年，连续任职至多三个任期。 -/
def partTimeTermYears : Nat := 3

def partTimeConsecutiveTermLimit (terms : Nat) : Prop :=
  terms ≤ 3

theorem threeConsecutiveTermsSpanNineYears :
    partTimeConsecutiveTermLimit 3 ∧ 3 * partTimeTermYears = 9 := by
  unfold partTimeConsecutiveTermLimit partTimeTermYears
  decide

example : partTimeConsecutiveTermLimit 2 := by
  unfold partTimeConsecutiveTermLimit
  decide
example : ¬ partTimeConsecutiveTermLimit 4 := by
  unfold partTimeConsecutiveTermLimit
  decide
```

</details>

> 第十条　市和县级市、区人民政府应当按照督学与学校数不少于一比五的比例配备督学，其中专职督学按照每八百到一千名专任教师配备一名，并根据本行政区域内教育规模、学校数量或者在校学生数的比例，合理划分教育督导责任区。

[第 10 条 · 督学人数与学校数量的最低配备比例 · 查看 Lean 形式化](苏州市教育督导条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督学人数与学校数量的最低配备比例。每五所学校至少配备一名督学；以五倍督学人数覆盖学校数量表示最低配备比例。 -/
def inspectorRatioMet (inspectors schools : Nat) : Prop :=
  schools ≤ 5 * inspectors

theorem oneMoreSchoolRequiresAnotherInspector (inspectors : Nat) :
    ¬ inspectorRatioMet inspectors (5 * inspectors + 1) ∧
      inspectorRatioMet (inspectors + 1) (5 * inspectors + 1) := by
  unfold inspectorRatioMet
  omega

example : inspectorRatioMet 2 10 := by
  unfold inspectorRatioMet
  decide
example : ¬ inspectorRatioMet 2 11 := by
  unfold inspectorRatioMet
  decide
```

</details>

### [苏州市数据条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b)

索引公布日 2022-12-06，施行日 2023-03-01。

> 第八条　本市按照国家和省统一部署，建立健全公共数据资源体系。
> 大数据主管部门负责公共数据管理的统筹、指导、协调和监督工作，负责指导公共管理和服务机构建立透明化、可审计、可追溯的公共数据管理机制。
> 公共管理和服务机构是本行业、本领域公共数据管理的责任主体，应当建立与履行法定职责、提供公共服务相匹配的本行业、本领域的公共数据资源体系。
> 公共数据管理涉及多个部门或者责任不明确的，由同级大数据主管部门报本级人民政府确定。

[第 8 条 · 公共数据管理职责确定的报请情形 · 查看 Lean 形式化](苏州市数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共数据管理职责确定的报请情形。公共数据管理涉及多个部门或者责任不明确时，由同级大数据主管部门报本级政府确定。 -/
def referPublicDataResponsibilities (multipleDepartments unclearResponsibility : Bool) : Bool :=
  multipleDepartments || unclearResponsibility

theorem multipleDepartmentsRequireReferral (unclear : Bool) :
    referPublicDataResponsibilities true unclear = true := by
  rfl

example : referPublicDataResponsibilities false true = true := by decide
example : referPublicDataResponsibilities false false = false := by decide
```

</details>

> 第十二条　公共管理和服务机构应当向公共数据平台归集公共数据，并确保归集数据的科学性、准确性、时效性、完整性。
> 市大数据主管部门负责推动公共数据按照逻辑集中、物理分散、一体管理的方式实施归集。但是，国家和省规定必须按照物理集中方式归集的公共数据除外。
> 公共数据应当在本市政务云统一存储、备份保护。

[第 12 条 · 公共数据归集方式的一般要求及例外 · 查看 Lean 形式化](苏州市数据条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共数据归集方式的一般要求及例外。市大数据主管部门推动逻辑集中、物理分散、一体管理；属于国家和省规定必须物理集中的数据适用例外。 -/
def publicDataAggregationAligned
    (physicalCentralizationRequired physicallyCentralized logicallyCentralized
      physicallyDistributed unifiedManagement : Bool) : Bool :=
  if physicalCentralizationRequired then physicallyCentralized
  else logicallyCentralized && physicallyDistributed && unifiedManagement

theorem physicalAggregationOverride (centralized logical distributed unified : Bool) :
    publicDataAggregationAligned true centralized logical distributed unified = centralized := by
  rfl

example : publicDataAggregationAligned true true false false false = true := by decide
example : publicDataAggregationAligned true false true true true = false := by decide
example : publicDataAggregationAligned false false true true true = true := by decide
example : publicDataAggregationAligned false false true true false = false := by decide
```

</details>

### [苏州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590)

索引公布日 2022-01-24，施行日 2022-05-01。

> 第二十二条　本市实行不文明行为重点治理清单制度。
> 市、县级市（区）精神文明建设指导委员会办公室应当根据本行政区域内文明行为促进工作的现状和目标，结合需要重点治理的不文明行为，制定重点治理清单和年度工作方案，定期向社会公开治理情况。

[第 22 条 · 不文明行为重点治理清单及年度方案 · 查看 Lean 形式化](苏州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为重点治理清单及年度方案。市、县级市（区）精神文明建设指导委员会办公室须制定重点治理清单和年度工作方案，考虑辖区现状、目标和需要重点治理的行为，并定期向社会公开治理情况。 -/
def priorityListDutyMet
    (responsibleOffice usedLocalStatusAndGoals consideredPriorityConduct
      madeList madeAnnualPlan publishedRegularly : Bool) : Bool :=
  !responsibleOffice ||
    (usedLocalStatusAndGoals && consideredPriorityConduct && madeList &&
      madeAnnualPlan && publishedRegularly)

theorem priorityListRequiresPriorityConduct :
    priorityListDutyMet true true false true true true = false := by
  decide

example : priorityListDutyMet true true true true true true = true := by decide
example : priorityListDutyMet true true true true true false = false := by decide
```

</details>

> 第四十条　建立健全见义勇为人员权益保护和优抚制度。市、县级市（区）人民政府及其有关部门、见义勇为基金会应当按照规定对见义勇为人员给予奖励和保护。
> 对无偿献血、捐献造血干细胞、捐献人体器官（组织）、捐献遗体的志愿者，市、县级市（区）人民政府及其有关部门、红十字会应当按照规定给予捐献者或者近亲属表彰和奖励。

[第 40 条 · 人民政府及其有关部门对见义勇为人员的奖励和保护 · 查看 Lean 形式化](苏州市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民政府及其有关部门对见义勇为人员的奖励和保护。市、县级市（区）人民政府及其有关部门应当按照规定对见义勇为人员给予奖励和保护。本模型限于第一款的行政主体和个案给付、保护义务。 -/
def braveryDutyMet
    (responsibleAuthority recognizedBravery prescribedAward prescribedProtection : Bool) : Bool :=
  !(responsibleAuthority && recognizedBravery) ||
    (prescribedAward && prescribedProtection)

theorem braveryAwardStillRequiresProtection :
    braveryDutyMet true true true false = false := by
  decide

example : braveryDutyMet true true true true = true := by decide
example : braveryDutyMet true true false true = false := by decide
```

</details>

### [苏州市旅游条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b)

索引公布日 2018-11-28，施行日 2019-03-01。

> 第二十五条　旅行社组织、接待旅游者，不得指定具体购物场所，不得诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目。

[第 25 条 · 旅行社组织、接待旅游者 · 查看 Lean 形式化](苏州市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅行社组织、接待旅游者。旅行社在组织或接待旅游者时不得指定具体购物场所，也不得用诱导、欺骗、强迫或变相强迫方式使旅游者购物或参加另行付费旅游项目 -/
inductive TouristActivity where
  | shopping | separatelyPaidTourism | other

inductive TouristInfluence where
  | inducement | deception | coercion | disguisedCoercion | other

def travelAgencyConductProhibited (organizingOrReceiving specifiedShop : Bool)
    (activity : TouristActivity) (influence : TouristInfluence) : Bool :=
  organizingOrReceiving &&
    (specifiedShop ||
      ((match activity with
        | .shopping | .separatelyPaidTourism => true
        | .other => false) &&
       (match influence with
        | .inducement | .deception | .coercion | .disguisedCoercion => true
        | .other => false)))

theorem specifiedShopTriggersProhibition (activity : TouristActivity) (influence : TouristInfluence) :
    travelAgencyConductProhibited true true activity influence = true := rfl

example : travelAgencyConductProhibited true false .separatelyPaidTourism .deception = true := rfl
example : travelAgencyConductProhibited true false .shopping .other = false := rfl
```

</details>

> 第二十八条　未取得旅行社业务经营许可的单位和个人，不得利用网络社交工具、行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅游经营业务。

[第 28 条 · 无经营许可利用列举形式经营 · 查看 Lean 形式化](苏州市旅游条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无经营许可利用列举形式经营。未取得旅行社业务经营许可的单位和个人不得利用条文列举等形式从事旅游经营业务 -/
inductive TourismBusinessChannel where
  | socialNetworkingTool | industryOrganization | academicSociety | motoristsClub
  | hikingClub | club | otherComparableForm

def unlicensedTourismBusinessProhibited (hasLicense conductsTourismBusiness : Bool)
    (channel : Option TourismBusinessChannel) : Bool :=
  !hasLicense && conductsTourismBusiness && channel.isSome

theorem unlicensedSocialNetworkTourism_iff (licensed operating : Bool) :
    unlicensedTourismBusinessProhibited licensed operating (some .socialNetworkingTool) = true ↔
      licensed = false ∧ operating = true := by
  cases licensed <;> cases operating <;> decide

example : unlicensedTourismBusinessProhibited false true (some .hikingClub) = true := rfl
example : unlicensedTourismBusinessProhibited true true (some .club) = false := rfl
example : unlicensedTourismBusinessProhibited false false (some .socialNetworkingTool) = false := rfl
```

</details>

### [苏州市昆曲保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba)

索引公布日 2006-08-02。

> 第二条　在本市行政区域内，下列对象受本条例保护：
> （一）昆曲传统场上艺术；
> （二）昆曲传统表演技艺；
> （三）与昆曲相关的传统习俗、艺术样式和制作技艺；
> （四）与昆曲相关的、具有代表性的原始资料、实物、场所和设施；
> （五）与昆曲相关的其他需要保护的对象。

[第 2 条 · 行政区域内的代表性原始资料、实物、场所和设施 · 查看 Lean 形式化](苏州市昆曲保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域内的代表性原始资料、实物、场所和设施。该项保护范围同时要求对象在本市行政区域内、与昆曲相关并具有代表性 -/
def itemFourProtected (withinCity relatedToKunqu representative : Bool) : Bool :=
  withinCity && relatedToKunqu && representative

theorem itemFourOutsideCity (relatedToKunqu representative : Bool) :
    itemFourProtected false relatedToKunqu representative = false := rfl

example : itemFourProtected true true true = true := rfl
example : itemFourProtected true true false = false := rfl
```

</details>

> 第十四条　违反本条例规定，侵占、破坏昆曲珍贵资料、实物、场所和设施的，由文化行政主管部门依照有关法律、法规的规定处罚；造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
> 有关单位及其工作人员违反本条例规定，致使昆曲珍贵资料、实物、场所和设施受到破坏、损毁、灭失，或者导致现存的昆曲代表性剧目、折子戏以及相关技艺失传的，由文化行政主管部门依照有关法律、法规的规定处罚；构成犯罪的，依法追究刑事责任。

[第 14 条 · 侵占或者破坏昆曲珍贵资料等对象造成损失的民事责任 · 查看 Lean 形式化](苏州市昆曲保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侵占或者破坏昆曲珍贵资料等对象造成损失的民事责任。第一款规定，违反条例侵占或破坏所列对象并造成损失的，依法承担民事责任 -/
def firstParagraphCivilLiability (coveredViolation causedLoss : Bool) : Bool :=
  coveredViolation && causedLoss

theorem noCivilLiabilityTriggerWithoutLoss (coveredViolation : Bool) :
    firstParagraphCivilLiability coveredViolation false = false := by
  cases coveredViolation <;> rfl

example : firstParagraphCivilLiability true true = true := rfl
example : firstParagraphCivilLiability true false = false := rfl
```

</details>

### [苏州市智能车联网发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef)

索引公布日 2023-10-09，施行日 2023-12-01。

> 第二十五条　智能车联网相关主体可以根据特定应用场景需要，向公安、交通运输、城市管理等部门申请在其管理的公用基础设施上搭建车联网相关设施设备，相关部门应当依法予以支持。

[第 25 条 · 相关部门的依法支持职责 · 查看 Lean 形式化](苏州市智能车联网发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关部门的依法支持职责。相关主体因特定应用场景需要提出在相关部门管理的公用基础设施上搭建设施设备的申请，相关部门应依法支持 -/
def requiresLawfulSupport (relevantApplicant specificScenario applied managedPublicSite : Bool) :
    Bool :=
  relevantApplicant && specificScenario && applied && managedPublicSite

theorem applicationRequiredForSupportDuty (relevantApplicant specificScenario managedPublicSite : Bool) :
    requiresLawfulSupport relevantApplicant specificScenario false managedPublicSite = false := by
  simp [requiresLawfulSupport]

example : requiresLawfulSupport true true true true = true := by decide
example : requiresLawfulSupport true true true false = false := by decide
```

</details>

> 第四十三条　智能网联汽车在道路测试、示范应用、商业化应用过程中发生道路交通安全违法行为的，由公安机关交通管理部门依照有关法律、法规进行处理。

[第 43 条 · 道路交通违法行为处理职责 · 查看 Lean 形式化](苏州市智能车联网发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路交通违法行为处理职责。在道路测试、示范应用或商业化应用过程中发生道路交通安全违法行为的，公安机关交通管理部门依法处理 -/
inductive ApplicationStage where
  | roadTesting | demonstration | commercial | other

def trafficAuthorityMustHandle (stage : ApplicationStage) (trafficViolation : Bool) : Bool :=
  match stage with
  | .roadTesting | .demonstration | .commercial => trafficViolation
  | .other => false

theorem commercialViolationRequiresHandling :
    trafficAuthorityMustHandle .commercial true = true := by decide

example : trafficAuthorityMustHandle .roadTesting true = true := by decide
example : trafficAuthorityMustHandle .demonstration false = false := by decide
example : trafficAuthorityMustHandle .other true = false := by decide
```

</details>

### [苏州市档案条例](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff)

索引公布日 2018-01-24，施行日 2018-03-01。

> 第二条　本条例所称档案，是指国家机构、社会团体、企业事业单位和其他组织以及个人从事政治、军事、经济、教育、科学、技术、文化、卫生、宗教等活动直接形成的，对国家和社会有保存价值的各种文字、图表、声像、电子文件、实物等不同形式的历史记录。

[第 2 条 · 档案定义 · 查看 Lean 形式化](苏州市档案条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案定义。列举主体的活动直接形成且对国家和社会有保存价值的历史记录属于本条例所称档案，形式不限于纸质 -/
inductive RecordMedium where
  | text | chart | audiovisual | electronic | physicalObject | other

def isArchive (coveredOrigin directFormation preservationValue historicalRecord : Bool)
    (_ : RecordMedium) : Bool :=
  coveredOrigin && directFormation && preservationValue && historicalRecord

theorem qualifying_electronic_records_are_archives :
    isArchive true true true true .electronic = true := rfl

example : isArchive true true true true .physicalObject = true := rfl
example : isArchive true false true true .electronic = false := rfl
example : isArchive true true false true .text = false := rfl
```

</details>

> 第九条　国家机构、社会团体、企业事业单位和其他组织的档案机构或者档案工作人员集中统一管理本单位的档案工作，并对所属机构的档案工作进行监督和指导。

[第 9 条 · 单位档案职责 · 查看 Lean 形式化](苏州市档案条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位档案职责。单位档案机构或档案工作人员统一管理本单位档案工作，并监督、指导所属机构档案工作 -/
inductive UnitRelationship where
  | ownUnit | subordinate | unrelated

inductive ArchivesDuty where
  | centralizedManagement | supervision | guidance

def hasArchivesDuty (isArchivesOffice isArchivesStaff : Bool)
    (relation : UnitRelationship) (duty : ArchivesDuty) : Bool :=
  (isArchivesOffice || isArchivesStaff) &&
    match relation, duty with
    | .ownUnit, .centralizedManagement => true
    | .subordinate, .supervision => true
    | .subordinate, .guidance => true
    | _, _ => false

theorem archives_roles_have_unit_duties (office staff : Bool)
    (responsible : office = true ∨ staff = true) :
    hasArchivesDuty office staff .ownUnit .centralizedManagement = true ∧
    hasArchivesDuty office staff .subordinate .supervision = true ∧
    hasArchivesDuty office staff .subordinate .guidance = true := by
  rcases responsible with h | h
  · simp [hasArchivesDuty, h]
  · simp [hasArchivesDuty, h]

example : hasArchivesDuty false true .subordinate .guidance = true := rfl
example : hasArchivesDuty true false .unrelated .supervision = false := rfl
```

</details>

> 第十四条　国家机构、社会团体、企业事业单位和其他组织的工作人员在职务活动中形成的列入归档范围的材料，应当收集齐全并整理，定期向本单位档案机构或者档案工作人员移交，集中管理，不得拒绝归档或者据为己有。

[第 14 条 · 职务活动形成的归档材料 · 查看 Lean 形式化](苏州市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务活动形成的归档材料。对工作人员在职务活动中形成并列入归档范围的材料，应当收集齐全并整理，定期向本单位档案机构或档案工作人员移交，集中管理，且不得拒绝归档或据为己有。 -/
def filingDutyCompliant
    (officialActivity withinScope collected arranged periodicInternalTransfer
     centrallyManaged refused privatelyRetained : Bool) : Bool :=
  !(officialActivity && withinScope) ||
    (collected && arranged && periodicInternalTransfer && centrallyManaged &&
      !refused && !privatelyRetained)

theorem privateRetentionViolatesFilingDuty
    (collected arranged periodicInternalTransfer centrallyManaged refused : Bool) :
    filingDutyCompliant true true collected arranged periodicInternalTransfer
      centrallyManaged refused true = false := by
  simp [filingDutyCompliant]

example : filingDutyCompliant true true true true true true false false = true := by decide
example : filingDutyCompliant true true true true false true false false = false := by decide
```

</details>

> 第十九条　重大事项承办、处置单位在制定实施计划时，应当同时制定档案工作方案，确定专门人员负责相关材料的收集、整理、归档和保管工作。

[第 19 条 · 重大事项实施计划与档案工作安排 · 查看 Lean 形式化](苏州市档案条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项实施计划与档案工作安排。重大事项承办、处置单位制定实施计划时，应当同步制定档案工作方案，并明确由专门人员负责材料收集、整理、归档和保管。 -/
def majorEventArchivePlanningCompliant
    (makingImplementationPlan concurrentArchivePlan assignedCollection
     assignedArrangement assignedFiling assignedCustody : Bool) : Bool :=
  !makingImplementationPlan ||
    (concurrentArchivePlan && assignedCollection && assignedArrangement &&
      assignedFiling && assignedCustody)

theorem staffingCannotReplaceConcurrentPlan :
    majorEventArchivePlanningCompliant true false true true true true = false := by decide

example : majorEventArchivePlanningCompliant true true true true true true = true := by decide
example : majorEventArchivePlanningCompliant true true true true true false = false := by decide
```

</details>

### [苏州市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十九条　编制或者修改其他专业规划应当注重规划区内原有河道的保护和新河道的建设。
> 合理利用河道岸线资源，岸线利用的具体控制指标应当在相应规划中明确。

[第 19 条 · 其他专业规划编制或修改的两款要求 · 查看 Lean 形式化](苏州市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他专业规划编制或修改的两款要求。在编制或修改其他专业规划时，须注重保护原有河道和建设新河道，合理利用岸线资源并明确具体控制指标 -/
def specializedPlanRequirements (protectsExistingChannels attendsNewChannels
    usesBanksReasonably specifiesBankControls : Bool) : Bool :=
  protectsExistingChannels && attendsNewChannels && usesBanksReasonably && specifiesBankControls

theorem specializedPlanRequiresExplicitBankControls
    (protectsExistingChannels attendsNewChannels usesBanksReasonably : Bool) :
    specializedPlanRequirements protectsExistingChannels attendsNewChannels usesBanksReasonably false =
      false := by
  simp [specializedPlanRequirements]

example : specializedPlanRequirements true true true true = true := by decide
example : specializedPlanRequirements true true true false = false := by decide
```

</details>

> 第二十二条　河道整治应当符合河道保护规划要求，注重河道历史传承和水生态的保护、恢复，改善河道的防洪、灌溉、航运等综合功能，保护河势稳定，维持河道的自然形态，不得任意截弯取直或者改变河道岸线。

[第 22 条 · 河道整治与自然形态维护 · 查看 Lean 形式化](苏州市河道管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道整治与自然形态维护。整治须符合河道保护规划，注重历史传承和水生态保护恢复，改善综合功能，保护河势稳定并维持自然形态，同时禁止任意截弯取直或改变岸线 -/
def rectificationRequirements (followsProtectionPlan attendsHeritage attendsEcology
    improvesFunctions stabilizesChannel preservesNaturalForm
    arbitraryStraightening arbitraryBankChange : Bool) : Bool :=
  followsProtectionPlan && attendsHeritage && attendsEcology && improvesFunctions &&
    stabilizesChannel && preservesNaturalForm && !(arbitraryStraightening || arbitraryBankChange)

theorem rectificationRejectsArbitraryChannelChanges (arbitraryStraightening arbitraryBankChange : Bool)
    (h : arbitraryStraightening = true ∨ arbitraryBankChange = true) :
    rectificationRequirements true true true true true true arbitraryStraightening
      arbitraryBankChange = false := by
  rcases h with h | h <;> simp [rectificationRequirements, h]

example : rectificationRequirements true true true true true true false false = true := by decide
example : rectificationRequirements true true true true true true true false = false := by decide
example : rectificationRequirements true true true true true true false true = false := by decide
```

</details>

### [苏州市洞庭山碧螺春茶保护条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023)

索引公布日 2024-01-26，施行日 2024-09-01。

> 第十一条　洞庭山碧螺春茶实行地理标志证明商标、地理标志产品、农产品地理标志以及洞庭山碧螺春茶专用标识的品牌保护机制。地理标志证明商标、地理标志产品、农产品地理标志的使用和管理，依照法律、法规和有关规定执行。
> 洞庭山碧螺春茶专用标识实行统一标识、分类编码、数量管控，实现洞庭山碧螺春茶鲜叶来源地、茶树品种和鲜叶采摘、加工等过程可追溯管理。洞庭山碧螺春茶专用标识管理办法由市农业农村主管部门会同市市场监督管理部门另行制定。
> 洞庭山碧螺春茶包装销售的，应当在包装显著位置加贴由吴中区人民政府无偿提供的洞庭山碧螺春茶专用标识，禁止转让、赠与、借用洞庭山碧螺春茶专用标识。
> 禁止伪造、销售伪造的洞庭山碧螺春茶专用标识，或者为伪造洞庭山碧螺春茶专用标识提供帮助。

[第 11 条 · 包装销售时加贴专用标识的要求 · 查看 Lean 形式化](苏州市洞庭山碧螺春茶保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 包装销售时加贴专用标识的要求。包装销售洞庭山碧螺春茶时，应在包装显著位置加贴由吴中区人民政府无偿提供的洞庭山碧螺春茶专用标识 -/
def packageLabelRequirementSatisfied
    (soldInPackaging labelProminentlyAffixed suppliedByDistrictGovernment suppliedFree : Bool) :
    Bool :=
  !soldInPackaging || (labelProminentlyAffixed && suppliedByDistrictGovernment && suppliedFree)

theorem visible_label_must_be_supplied_free_by_district :
    packageLabelRequirementSatisfied true true false true = false ∧
    packageLabelRequirementSatisfied true true true false = false :=
  ⟨rfl, rfl⟩

example : packageLabelRequirementSatisfied true true true true = true := rfl
example : packageLabelRequirementSatisfied true false true true = false := rfl
```

</details>

> 第十三条　茶叶集中交易市场内的经营者销售碧螺春茶的，应当在经营场所明显位置如实标明茶叶的产地、生产者等信息，不得伪造产地，假冒洞庭山碧螺春茶销售。
> 茶叶集中交易市场开办者应当查验经营者的进货凭证，督促经营者建立洞庭山碧螺春茶进货查验和销售记录制度，发现有假冒洞庭山碧螺春茶的，应当及时制止并立即报告所在地市场监督管理、农业农村部门。

[第 13 条 · 茶叶集中交易市场开办者发现假冒后的处置 · 查看 Lean 形式化](苏州市洞庭山碧螺春茶保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 茶叶集中交易市场开办者发现假冒后的处置。市场开办者发现假冒洞庭山碧螺春茶，应及时制止，并立即同时向所在地市场监督管理部门和农业农村部门报告 -/
def counterfeitResponseSatisfied
    (counterfeitFound stoppedTimely notifiedMarketImmediately notifiedAgricultureImmediately :
      Bool) : Bool :=
  !counterfeitFound ||
    (stoppedTimely && notifiedMarketImmediately && notifiedAgricultureImmediately)

theorem counterfeit_response_requires_agriculture_report :
    counterfeitResponseSatisfied true true true false = false := rfl

example : counterfeitResponseSatisfied true true true true = true := rfl
example : counterfeitResponseSatisfied true true false true = false := rfl
```

</details>

### [苏州市消防条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef)

索引公布日 2012-01-30。

> 第十四条　市、县级市（区）人民政府应当逐步建立城乡消防安全远程管理系统，完善火灾防范和预警机制。
> 设有自动消防设施的单位，应当将实时监控信号接入城乡消防安全远程管理系统，接受消防安全远程监管。

[第 14 条 · 城乡消防管理的政府职责 · 查看 Lean 形式化](苏州市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡消防管理的政府职责。市、县级市（区）人民政府应当逐步建立城乡消防安全远程管理系统，完善火灾防范和预警机制。定义只检验第一款列出的职责事项。 -/
def municipalFireManagementMeasures
    (gradualSystemEstablishment preventionImprovement warningImprovement : Bool) : Bool :=
  gradualSystemEstablishment && preventionImprovement && warningImprovement

theorem municipalFireManagementMeasures_iff (system prevention warning : Bool) :
    municipalFireManagementMeasures system prevention warning = true ↔
      system = true ∧ prevention = true ∧ warning = true := by
  cases system <;> cases prevention <;> cases warning <;> decide

example : municipalFireManagementMeasures true true true = true := rfl
example : municipalFireManagementMeasures true true false = false := rfl
```

</details>

> 第十五条　建筑消防设施检测、维修、保养，电气消防安全检测，消防安全监测、评估，灭火器材维修等消防技术服务机构及其执业人员，应当依法取得相应的资质、资格。
> 在本市行政区域内从事消防技术服务的机构，应当持资质证书及其执业人员资格证书等有关资料向市公安机关消防机构备案。

[第 15 条 · 消防技术服务机构备案资料 · 查看 Lean 形式化](苏州市消防条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防技术服务机构备案资料。在苏州市行政区域内从事消防技术服务的机构应当向市公安机关消防机构备案。定义检验第二款明列的机构资质证书和执业人员资格证书，条文还提及其他有关资料。 -/
def fireServiceFilingListedDocuments
    (servesInCity institutionCertificate personnelCertificates : Bool) : Bool :=
  !servesInCity || (institutionCertificate && personnelCertificates)

theorem fireServiceFilingListedDocuments_iff (institution personnel : Bool) :
    fireServiceFilingListedDocuments true institution personnel = true ↔
      institution = true ∧ personnel = true := by
  cases institution <;> cases personnel <;> decide

example : fireServiceFilingListedDocuments true true true = true := rfl
example : fireServiceFilingListedDocuments true true false = false := rfl
example : fireServiceFilingListedDocuments false false false = true := rfl
```

</details>

### [苏州市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814)

索引公布日 2025-12-10，施行日 2026-02-02。

> 第十六条　除重要湿地外，符合下列条件之一的湿地，应当列入市级一般湿地名录：
> （一）面积五十公顷以上的湿地；
> （二）生物多样性丰富、野生动植物资源集中的湿地；
> （三）饮用水水源地、水源涵养区、水土流失重点预防区等区域的湿地；
> （四）具有代表性、稀有性或者独特性的湿地。
> 除重要湿地和市级一般湿地外，面积超过八公顷且具有显著生态功能的湿地应当列入县级一般湿地名录。

[第 16 条 · 第十六条市级、县级一般湿地名录 · 查看 Lean 形式化](苏州市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条市级、县级一般湿地名录。非重要湿地满足四类市级条件之一应列入市级名录；排除重要湿地和市级一般湿地后，面积超过八公顷且具有显著生态功能的应列入县级名录。 -/
def mustListMunicipalWetland (important : Bool) (areaSquareMetres : Nat)
    (richBiodiversity concentratedWildlife inProtectedArea representativeRareOrDistinctive : Bool) :
    Bool :=
  !important &&
    (decide (500000 ≤ areaSquareMetres) || (richBiodiversity && concentratedWildlife) ||
      inProtectedArea || representativeRareOrDistinctive)

def mustListCountyWetland (important municipalGeneral : Bool) (areaSquareMetres : Nat)
    (significantEcologicalFunction : Bool) : Bool :=
  !important && !municipalGeneral && decide (80000 < areaSquareMetres) &&
    significantEcologicalFunction

theorem importantWetlandExcludedFromGeneralLists
    (area : Nat) (rich concentrated protectedArea distinctive municipal significant : Bool) :
    mustListMunicipalWetland true area rich concentrated protectedArea distinctive = false ∧
      mustListCountyWetland true municipal area significant = false := by
  constructor <;> rfl

example : mustListMunicipalWetland false 500000 false false false false = true := by decide
example : mustListMunicipalWetland false 499999 true false false false = false := by decide
example : mustListCountyWetland false false 80001 true = true := by decide
example : mustListCountyWetland false false 80000 true = false := by decide
example : mustListCountyWetland false true 80001 true = false := by decide
```

</details>

> 第十九条　除因防洪、航道、港口或者其他水工程占用河道管理范围内的湿地外，经依法批准占用市级一般湿地、县级一般湿地的单位应当根据当地自然条件编制湿地保护方案，按照先补后占、占补平衡的原则，恢复或者重建与所占用湿地面积和质量相当的湿地。

[第 19 条 · 第十九条占用一般湿地的保护与占补义务 · 查看 Lean 形式化](苏州市湿地保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条占用一般湿地的保护与占补义务。经依法批准占用市级或县级一般湿地的单位承担编制湿地保护方案和占补义务，但因防洪、航道、港口或其他水工程占用河道管理范围内湿地的除外。 -/
def wetlandProtectionAndCompensationRequired
    (approved cityOrCountyGeneral riverManagementArea specifiedWaterProject : Bool) : Bool :=
  approved && cityOrCountyGeneral && !(riverManagementArea && specifiedWaterProject)

theorem approvedGeneralWetlandOutsideRiverAreaRequiresCompensation (waterProject : Bool) :
    wetlandProtectionAndCompensationRequired true true false waterProject = true := by
  rfl

example : wetlandProtectionAndCompensationRequired true true true false = true := by decide
example : wetlandProtectionAndCompensationRequired true true true true = false := by decide
example : wetlandProtectionAndCompensationRequired false true false false = false := by decide
```

</details>

### [苏州市献血条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060)

索引公布日 2020-03-11，施行日 2020-05-01。

> 第二条　本市行政区域内的献血、采血、供血、用血及其监督管理活动，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](苏州市献血条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本市行政区域内的献血、采血、供血、用血及其监督管理活动适用条例 -/
inductive BloodActivity where
  | donation | collection | supply | use | oversight | unrelated

def ordinanceApplies (withinCity : Bool) : BloodActivity → Bool
  | .donation | .collection | .supply | .use | .oversight => withinCity
  | .unrelated => false

theorem local_oversight_is_covered : ordinanceApplies true .oversight = true := rfl

example : ordinanceApplies true .donation = true := rfl
example : ordinanceApplies false .oversight = false := rfl
example : ordinanceApplies true .unrelated = false := rfl
```

</details>

> 第十一条　报刊、广播、电视和网络等媒体单位应当每年有计划地开展献血公益宣传，免费刊播献血公益广告，普及献血科学知识和献血法律、法规，宣传献血先进事迹、典型人物。

[第 11 条 · 媒体单位的年度公益宣传职责 · 查看 Lean 形式化](苏州市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体单位的年度公益宣传职责。媒体单位每年有计划地组织公益宣传，免费刊播公益广告，普及科学知识和法律法规，并宣传先进事迹和典型人物 -/
structure DonationMediaReport where
  annualPlanImplemented : Bool
  freePublicAdsPublished : Bool
  sciencePublicized : Bool
  lawPublicized : Bool
  achievementsPublicized : Bool
  exemplaryPeoplePublicized : Bool

def fulfillsDonationMediaDuty (report : DonationMediaReport) : Bool :=
  report.annualPlanImplemented && report.freePublicAdsPublished &&
    report.sciencePublicized && report.lawPublicized &&
    report.achievementsPublicized && report.exemplaryPeoplePublicized

theorem paidAdvertisingDoesNotSatisfyMediaDuty :
    fulfillsDonationMediaDuty ⟨true, false, true, true, true, true⟩ = false := by decide

example : fulfillsDonationMediaDuty ⟨true, true, true, true, true, true⟩ = true := by decide
example : fulfillsDonationMediaDuty ⟨false, true, true, true, true, true⟩ = false := by decide
```

</details>

> 第十二条　车站、码头、广场、公园、医院等公共场所和公共交通工具的管理、运营单位，应当通过其设置或者管理的宣传栏、公共视听载体等设施，开展献血宣传。

[第 12 条 · 公共场所和公共交通工具运营管理单位的宣传职责 · 查看 Lean 形式化](苏州市献血条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所和公共交通工具运营管理单位的宣传职责。公共场所或公共交通工具的管理、运营单位，应通过其设置或管理的宣传设施开展宣传 -/
def owesDonationPublicity (publicPlace publicTransport manages operates : Bool) : Bool :=
  (publicPlace || publicTransport) && (manages || operates)

def fulfillsDonationPublicityDuty (publicPlace publicTransport manages operates
    setUpFacility managesFacility publicizedThroughFacility : Bool) : Bool :=
  !owesDonationPublicity publicPlace publicTransport manages operates ||
    ((setUpFacility || managesFacility) && publicizedThroughFacility)

theorem operatorMayUseManagedPublicityFacility :
    fulfillsDonationPublicityDuty false true false true false true true = true := by decide

example : fulfillsDonationPublicityDuty true false true false true false true = true := by decide
example : fulfillsDonationPublicityDuty true false true false false false true = false := by decide
example : fulfillsDonationPublicityDuty false true false true true false false = false := by decide
```

</details>

> 第二十三条　献血者献全血的，每次可以选择献四百毫升、三百毫升或者二百毫升血液，献血间隔期不少于六个月。
> 献血者献成分血的，每次献血量及献血间隔期按照国家有关规定执行。
> 禁止对献血者超量、频繁采血。

[第 23 条 · 合规义务 · 查看 Lean 形式化](苏州市献血条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合规义务。保留成分献血适用国家规定以及禁止超量和频繁采血的规则，不建模具体操作参数 -/
def componentDonationObeysNationalRules (quantityCompliant intervalCompliant : Bool) :
    Bool :=
  quantityCompliant && intervalCompliant

def collectionProhibited (exceedsLimit tooFrequent : Bool) : Bool :=
  exceedsLimit || tooFrequent

theorem excess_or_frequency_triggers_prohibition (excess frequent : Bool)
    (violation : excess = true ∨ frequent = true) :
    collectionProhibited excess frequent = true := by
  cases violation with
  | inl h => simp [collectionProhibited, h]
  | inr h => simp [collectionProhibited, h]

example : collectionProhibited false true = true := rfl
example : collectionProhibited false false = false := rfl
example : componentDonationObeysNationalRules true false = false := rfl
```

</details>

> 第二十四条　血站采血时应当由具备采血资格的医务人员按照采血技术规范和操作规程进行，并使用符合国家标准的一次性采血器材。
> 血站采血后，应当按照《献血者健康检查要求》对采集的血液进行检测。未经检测或者检测不合格的血液，不得向医疗机构提供。对血液的分离、包装、储存、运输，以及检测不合格或者报废的血液处置，应当符合国家规定的标准和要求。

[第 24 条 · 供给限制 · 查看 Lean 形式化](苏州市献血条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供给限制。抽象建模人员资格及机构合规职责，以及供给医疗机构的检测合规前提 -/
def facilityCompliesWithCollectionDuties
    (qualifiedPersonnel collectionStandards equipmentStandards testingStandards
      handlingStandards : Bool) : Bool :=
  qualifiedPersonnel && collectionStandards && equipmentStandards &&
    testingStandards && handlingStandards

theorem unqualified_personnel_breach_collection_duty
    (collection equipment testing handling : Bool) :
    facilityCompliesWithCollectionDuties false collection equipment testing handling =
      false := rfl

example : facilityCompliesWithCollectionDuties true true true true true = true := rfl
example : facilityCompliesWithCollectionDuties true true false true true = false := rfl

def institutionalSupplyProhibited (tested passed : Bool) : Bool :=
  !tested || !passed

theorem untested_or_failed_supply_is_prohibited (tested passed : Bool)
    (defect : tested = false ∨ passed = false) :
    institutionalSupplyProhibited tested passed = true := by
  cases defect with
  | inl h => simp [institutionalSupplyProhibited, h]
  | inr h => simp [institutionalSupplyProhibited, h]

example : institutionalSupplyProhibited false true = true := rfl
example : institutionalSupplyProhibited true false = true := rfl
example : institutionalSupplyProhibited true true = false := rfl
```

</details>

> 第二十七条　无偿献血的血液应当用于临床，不得买卖。

[第 27 条 · 用途及交易限制 · 查看 Lean 形式化](苏州市献血条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用途及交易限制。无偿献血所得血液应供临床使用并禁止买卖 -/
def meetsDonatedBloodRestrictions (unpaidDonation clinicalUse traded : Bool) : Bool :=
  !unpaidDonation || (clinicalUse && !traded)

theorem clinical_use_does_not_allow_sale :
    meetsDonatedBloodRestrictions true true true = false := rfl

example : meetsDonatedBloodRestrictions true true false = true := rfl
example : meetsDonatedBloodRestrictions true false false = false := rfl
```

</details>

### [苏州市生态补偿条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c)

索引公布日 2014-06-05。

> 第九条　承担生态环境保护责任的下列组织和个人作为补偿对象，可以获得生态补偿：
> （一）镇人民政府，街道办事处和县级市（区）人民政府其他派出机构（以下简称"镇人民政府（街道办事处）"）；
> （二）村（居）民委员会；
> （三）集体经济组织成员；
> （四）县级市（区）人民政府批准可以获得生态补偿的其他组织（以下简称"其他组织"）。

[第 9 条 · 承担生态环境保护责任的生态补偿对象 · 查看 Lean 形式化](苏州市生态补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承担生态环境保护责任的生态补偿对象。按列举主体及其他组织所需的县级市（区）人民政府批准，结合承担生态环境保护责任这一前提判断资格。 -/
inductive Recipient where
  | townshipGovernment | streetOffice | otherLocalGovernmentAgency
  | residentsCommittee | collectiveMember | otherOrganization
  deriving DecidableEq

def eligibleRecipient (protectsEnvironment localGovernmentApproval : Bool)
    (recipient : Recipient) : Bool :=
  protectsEnvironment && (decide (recipient ≠ .otherOrganization) || localGovernmentApproval)

theorem otherOrganizationNeedsApproval :
    eligibleRecipient true false .otherOrganization = false := by decide

example : eligibleRecipient true false .collectiveMember = true := by decide
example : eligibleRecipient false true .otherOrganization = false := by decide
```

</details>

> 第十九条　市、县级市（区）人民政府应当定期对本条例的实施情况进行检查，并向同级人民代表大会常务委员会报告，接受监督。

[第 19 条 · 生态补偿条例实施情况的定期检查、报告和监督 · 查看 Lean 形式化](苏州市生态补偿条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态补偿条例实施情况的定期检查、报告和监督。检查市、县级市（区）人民政府是否定期检查、向同级人大常委会报告并接受监督。 -/
def implementationOversight (regularInspection sameLevelStandingCommitteeReport
    acceptsSupervision : Bool) : Bool :=
  regularInspection && sameLevelStandingCommitteeReport && acceptsSupervision

theorem reportToStandingCommitteeRequired :
    implementationOversight true false true = false := by decide

example : implementationOversight true true true = true := by decide
example : implementationOversight false true true = false := by decide
```

</details>

### [苏州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6)

索引公布日 2022-08-08，施行日 2022-10-01。

> 第三十四条　机关、国有企事业单位和使用财政资金的其他组织应当实行绿色办公，使用有利于环境保护的设施、设备和产品，提高再生纸的使用比例，减少使用一次性办公用品，内部办公场所禁止使用一次性杯具。
> 政府采购应当按照规定优先采购可循环利用的产品。
> 鼓励其他企业、社会组织实行绿色办公，节约使用和重复利用办公用品，减少使用一次性杯具。

[第 34 条 · 绿色办公和政府采购 · 查看 Lean 形式化](苏州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色办公和政府采购。机关、国有企事业单位和使用财政资金的其他组织实行绿色办公，内部办公场所禁止使用一次性杯具；政府采购按规定优先采购可循环利用的产品。 -/
def article34GreenOfficeRequired (agency stateOwned otherFiscalFunded : Bool) : Bool :=
  agency || stateOwned || otherFiscalFunded

def article34CupUseProhibited (agency stateOwned otherFiscalFunded internalOffice disposableCup : Bool) : Bool :=
  article34GreenOfficeRequired agency stateOwned otherFiscalFunded &&
    internalOffice && disposableCup

def article34RecyclablePurchasePriority (governmentPurchase : Bool) : Bool :=
  governmentPurchase

theorem article34_office_cup_ban (agency stateOwned otherFiscalFunded disposableCup : Bool) :
    article34CupUseProhibited agency stateOwned otherFiscalFunded true disposableCup =
      (article34GreenOfficeRequired agency stateOwned otherFiscalFunded && disposableCup) := by
  simp [article34CupUseProhibited]

example : article34CupUseProhibited false false true true true = true := rfl
example : article34CupUseProhibited true false false false true = false := rfl
example : article34RecyclablePurchasePriority true = true := rfl
```

</details>

> 第四十一条　市、县级市环境卫生主管部门应当会同商务等部门，编制低值可回收物目录、制定推动低值可回收物资源化利用优惠政策，报同级人民政府批准后组织实施。

[第 41 条 · 低值可回收物目录和优惠政策的制定实施程序 · 查看 Lean 形式化](苏州市生活垃圾分类管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低值可回收物目录和优惠政策的制定实施程序。市、县级市环境卫生主管部门应会同商务等部门编制目录和制定优惠政策，报同级人民政府批准后组织实施。 -/
def article41ImplementationReady
    (competentSanitationAuthority coordinated directoryPrepared policyFormulated
      submittedToSameLevel sameLevelApproval : Bool) : Bool :=
  competentSanitationAuthority && coordinated && directoryPrepared &&
    policyFormulated && submittedToSameLevel && sameLevelApproval

theorem article41_approval_required (authority coordinated directory policy submitted : Bool) :
    article41ImplementationReady authority coordinated directory policy submitted false = false := by
  simp [article41ImplementationReady]

example : article41ImplementationReady true true true true true true = true := rfl
example : article41ImplementationReady true true true true true false = false := by
  decide
example : article41ImplementationReady true true false true true true = false := by
  decide
```

</details>

### [苏州市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0)

索引公布日 2021-10-09，施行日 2022-01-01。

> 第二十八条　在本市从事电梯检验、检测的机构应当在首次开展业务前，报告市特种设备安全监督管理部门。

[第 28 条 · 电梯检验、检测机构首次在本市开展业务的报告程序 · 查看 Lean 形式化](苏州市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯检验、检测机构首次在本市开展业务的报告程序。首次在本市开展检验或检测业务前须向市特种设备安全监督管理部门报告。 -/
def firstInspectionBusinessProcedure
    (startsLocalBusiness reportsToCityAuthority : Bool) (reportedAt startsAt : Nat) : Prop :=
  startsLocalBusiness = true → reportsToCityAuthority = true ∧ reportedAt < startsAt

theorem sameTimeReportFailsFirstBusinessProcedure (time : Nat) :
    ¬ firstInspectionBusinessProcedure true true time time := by
  intro procedure
  exact (Nat.lt_irrefl time) (procedure rfl).2

example : firstInspectionBusinessProcedure true true 2 3 := by
  unfold firstInspectionBusinessProcedure
  decide

example : ¬ firstInspectionBusinessProcedure true false 2 3 := by
  unfold firstInspectionBusinessProcedure
  decide
```

</details>

> 第三十二条　特种设备安全监督管理部门应当完善电梯安全公共服务平台，汇集电梯运行监测、维护保养、检验、检测、应急处置等数据，实现电梯基础信息查询、运行状态监测、故障预警、数据统计分析等功能。
> 电梯生产、使用、维护保养单位和检验、检测机构，应当按照特种设备安全监督管理部门要求提供相关数据。
> 除法律、法规另有规定外，特种设备安全监督管理部门和电梯使用、维护保养单位不得向其他任何单位或者个人提供电梯乘用人的个人信息。

[第 32 条 · 特种设备安全监督管理部门及电梯使用、维护保养单位向外提供乘用人个人信息 · 查看 Lean 形式化](苏州市电梯安全条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特种设备安全监督管理部门及电梯使用、维护保养单位向外提供乘用人个人信息。有关主体不得向其他单位或个人提供乘用人个人信息，法律、法规另有规定时除外。 -/
def passengerDataDisclosureProhibited
    (coveredEntity externalPassengerDataDisclosure statutoryException : Bool) : Bool :=
  coveredEntity && externalPassengerDataDisclosure && !statutoryException

theorem coveredDisclosureNeedsStatutoryException (statutoryException : Bool) :
    passengerDataDisclosureProhibited true true statutoryException = !statutoryException := by
  rfl

example : passengerDataDisclosureProhibited true true false = true := by decide
example : passengerDataDisclosureProhibited true true true = false := by decide
example : passengerDataDisclosureProhibited true false false = false := by decide
```

</details>

### [苏州市知识产权保护与促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a)

索引公布日 2024-10-09，施行日 2025-01-01。

> 第十二条　市场监管（知识产权）部门受理专利侵权纠纷行政裁决请求后，对于事实清楚、证据确凿、权利义务关系明确的纠纷应当在口头审理结束后即时作出行政裁决。
> 在实用新型、外观设计专利侵权纠纷行政裁决过程中，市场监管（知识产权）部门可以主动对涉案专利的稳定性进行评估，对专利权稳定、基本事实清楚的案件应当适用简易程序，进行快速审理。

[第 12 条 · 专利侵权行政裁决快速审理 · 查看 Lean 形式化](苏州市知识产权保护与促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利侵权行政裁决快速审理。实用新型或外观设计专利侵权行政裁决案件中，专利权稳定且基本事实清楚时应适用简易程序。 -/
def summaryProcedureRequired (eligiblePatentDispute stablePatent clearBasicFacts : Bool) : Bool :=
  eligiblePatentDispute && stablePatent && clearBasicFacts

theorem summaryProcedureRequiresStabilityAndClarity
    (eligiblePatentDispute stablePatent clearBasicFacts : Bool) :
    summaryProcedureRequired eligiblePatentDispute stablePatent clearBasicFacts = true ↔
      eligiblePatentDispute = true ∧ stablePatent = true ∧ clearBasicFacts = true := by
  simp [summaryProcedureRequired, Bool.and_eq_true, and_assoc]

example : summaryProcedureRequired true true true = true := by decide
example : summaryProcedureRequired true false true = false := by decide
```

</details>

> 第二十条　负有知识产权管理职责的部门、人民法院、人民检察院和公安机关等单位可以通过购买服务等方式，从国家知识产权局专利局专利审查协作江苏中心、高等学校、科研院所、企业、社会组织等相关单位中选聘技术调查员，为知识产权执法、司法、仲裁、调解等工作提供技术支持。

[第 20 条 · 知识产权技术调查员选聘 · 查看 Lean 形式化](苏州市知识产权保护与促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权技术调查员选聘。相关单位可从相关来源单位选聘技术调查员，为知识产权执法、司法、仲裁、调解等工作提供技术支持。 -/
def technicalInvestigatorAppointmentAuthorized
    (eligibleAuthority relevantSource technicalSupportPurpose : Bool) : Bool :=
  eligibleAuthority && relevantSource && technicalSupportPurpose

theorem technicalInvestigatorAppointmentNeedsEligibleScope
    (eligibleAuthority relevantSource technicalSupportPurpose : Bool) :
    technicalInvestigatorAppointmentAuthorized eligibleAuthority relevantSource technicalSupportPurpose = true ↔
      eligibleAuthority = true ∧ relevantSource = true ∧ technicalSupportPurpose = true := by
  simp [technicalInvestigatorAppointmentAuthorized, Bool.and_eq_true, and_assoc]

example : technicalInvestigatorAppointmentAuthorized true true true = true := by decide
example : technicalInvestigatorAppointmentAuthorized true true false = false := by decide
```

</details>

### [苏州市禁止开山采石条例](https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786)

索引公布日 2022-10-12，施行日 2023-01-01。

> 第四条　在本市行政区域内的山体必须严加保护，禁止非法开山采石，非经省人民政府同意，不得新建开山采石企业和宕口。

[第 4 条 · 开山采石新建限制 · 查看 Lean 形式化](苏州市禁止开山采石条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开山采石新建限制。在本市行政区域内，新建开山采石企业或宕口须经省人民政府同意 -/
def newQuarryProhibition (withinCity newEnterprise newQuarry provincialConsent : Bool) : Bool :=
  withinCity && (newEnterprise || newQuarry) && !provincialConsent

theorem newQuarryEstablishmentForbiddenWithoutProvincialConsent
    (withinCity newEnterprise newQuarry provincialConsent : Bool) :
    newQuarryProhibition withinCity newEnterprise newQuarry provincialConsent = true ↔
      withinCity = true ∧ (newEnterprise = true ∨ newQuarry = true) ∧
        provincialConsent = false := by
  cases withinCity <;> cases newEnterprise <;> cases newQuarry <;> cases provincialConsent <;> decide

example : newQuarryProhibition true false true false = true := rfl
example : newQuarryProhibition true true false true = false := rfl
```

</details>

> 第十二条　依照本条例第九条、第十条第二款规定应当给予行政处罚而不给予行政处罚的，上级自然资源主管部门有权责令改正或者直接给予行政处罚。

[第 12 条 · 上级自然资源主管部门处罚监督 · 查看 Lean 形式化](苏州市禁止开山采石条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上级自然资源主管部门处罚监督。应依第九条或第十条第二款处罚而未处罚时，上级自然资源主管部门可责令改正或直接处罚 -/
def superiorPenaltyIntervention (requiredByArticle9 requiredByArticle10Paragraph2 imposed : Bool) :
    Bool :=
  (requiredByArticle9 || requiredByArticle10Paragraph2) && !imposed

theorem omittedRequiredPenaltyEnablesSuperiorIntervention
    (requiredByArticle9 requiredByArticle10Paragraph2 imposed : Bool) :
    superiorPenaltyIntervention requiredByArticle9 requiredByArticle10Paragraph2 imposed = true ↔
      (requiredByArticle9 = true ∨ requiredByArticle10Paragraph2 = true) ∧ imposed = false := by
  cases requiredByArticle9 <;> cases requiredByArticle10Paragraph2 <;> cases imposed <;> decide

example : superiorPenaltyIntervention false true false = true := rfl
example : superiorPenaltyIntervention true false true = false := rfl
```

</details>

### [苏州市禁止燃放烟花爆竹条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9)

索引公布日 2017-06-07，施行日 2017-08-01。

> 第四条　在禁止燃放烟花爆竹区域、地点，任何单位和个人不得燃放烟花爆竹。
> 在禁止燃放烟花爆竹区域、地点，任何单位和个人不得销售烟花爆竹。
> 本市行政区域内禁止生产烟花爆竹。
> 烟花爆竹的储存、运输，依照国务院《烟花爆竹安全管理条例》执行。

[第 4 条 · 禁止范围及储运合规 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止范围及储运合规。禁放地点禁燃放、禁销售，全市禁止生产，储存运输依国务院条例。 -/
inductive FireworksActivity where
  | discharge | sale | manufacture | storage | transport
  deriving DecidableEq

def municipalFireworksProhibited (inCity bannedSite : Bool) : FireworksActivity → Bool
  | .discharge | .sale => bannedSite
  | .manufacture => inCity
  | .storage | .transport => false

def followsNationalStorageTransportRule (activity : FireworksActivity) (compliesWithNationalRegulation : Bool) : Bool :=
  match activity with
  | .storage | .transport => compliesWithNationalRegulation
  | _ => true

theorem prohibitionAtDesignatedSite (inCity bannedSite : Bool) :
    (municipalFireworksProhibited inCity bannedSite .discharge = true ∧
      municipalFireworksProhibited inCity bannedSite .sale = true) ↔ bannedSite = true := by
  simp [municipalFireworksProhibited]

example : municipalFireworksProhibited true false .manufacture = true := by decide
example : municipalFireworksProhibited true false .sale = false := by decide
example : followsNationalStorageTransportRule .transport false = false := by decide
```

</details>

> 第五条　在重污染天气预警期间，本市行政区域全面禁止燃放烟花爆竹。
> 重污染天气预警信息由市人民政府按照规定程序向社会发布。

[第 5 条 · 重污染天气预警 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气预警。重污染天气预警期间全市禁放，预警信息由市政府按程序向社会发布。 -/
def citywideWarningBan (inCity duringHeavyPollutionWarning : Bool) : Bool :=
  inCity && duringHeavyPollutionWarning

def heavyPollutionWarningPublication (publishedByMunicipalGovernment followedProcedure publiclyPublished : Bool) : Bool :=
  publishedByMunicipalGovernment && followedProcedure && publiclyPublished

theorem citywideWarningBanIff (inCity duringHeavyPollutionWarning : Bool) :
    citywideWarningBan inCity duringHeavyPollutionWarning = true ↔
    inCity = true ∧ duringHeavyPollutionWarning = true := by
  simp [citywideWarningBan, Bool.and_eq_true]

example : citywideWarningBan true true = true := by decide
example : citywideWarningBan true false = false := by decide
example : heavyPollutionWarningPublication true false true = false := by decide
```

</details>

> 第六条　市、县级市（区）人民政府应当加强对禁止燃放烟花爆竹工作的组织领导，建立议事协调机构，统筹协调禁止燃放烟花爆竹工作中的重大事项。
> 镇人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理范围，加强组织协调和指导监督。
> 本市各级人民政府应当将禁止燃放烟花爆竹的相关经费列入本级财政预算。

[第 6 条 · 政府组织协调及预算职责 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织协调及预算职责。市、县级市（区）政府负责设立议事协调机构和统筹重大事项，镇政府与街道办事处负责纳入基层综合治理和加强组织协调、指导监督，本市各级政府还须列入本级预算 -/
inductive CoordinationAuthority where
  | municipalGovernment
  | districtGovernment
  | townGovernment
  | subdistrictOffice

def fulfillsCoordinationDuties (authority : CoordinationAuthority)
    (coordinationBody majorIssues grassrootsGovernance guidanceAndSupervision
      ownBudget : Bool) : Bool :=
  match authority with
  | .municipalGovernment | .districtGovernment => coordinationBody && majorIssues && ownBudget
  | .townGovernment => grassrootsGovernance && guidanceAndSupervision && ownBudget
  | .subdistrictOffice => grassrootsGovernance && guidanceAndSupervision

theorem townshipBudgetRequired (body major grassroots supervision : Bool) :
    fulfillsCoordinationDuties .townGovernment body major grassroots supervision false = false := by
  simp [fulfillsCoordinationDuties]

example : fulfillsCoordinationDuties .districtGovernment true false true true true = false := by decide
example : fulfillsCoordinationDuties .townGovernment false false true true true = true := by decide
example : fulfillsCoordinationDuties .subdistrictOffice false false true true false = true := by decide
```

</details>

> 第八条　本市各级人民政府及其有关部门、派出机构应当定期组织开展禁止燃放烟花爆竹的宣传，并在重大节日期间加大宣传力度。
> 有关部门在办理工商注册登记、婚姻登记、户籍登记、产权登记等业务时，应当通过发放告知书、设立告知牌等形式，开展禁止燃放烟花爆竹的宣传。
> 市容市政（城市管理）部门应当将禁止燃放烟花爆竹要求纳入市容环境卫生责任书的内容。
> 环境保护、气象部门在重污染天气预警期间向社会发布空气质量、气象信息时，应当进行全面禁止燃放烟花爆竹提示。

[第 8 条 · 第一款政府及其部门、派出机构的定期宣传和节日宣传 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府及其部门、派出机构的定期宣传和节日宣传。各级政府及其有关部门、派出机构应定期开展宣传，重大节日期间还应加大宣传力度 -/
def meetsPublicityDuties (majorFestival periodicPublicity increasedEffort : Bool) : Bool :=
  periodicPublicity && (!majorFestival || increasedEffort)

theorem festivalPublicityNeedsExtraEffort (periodicPublicity : Bool) :
    meetsPublicityDuties true periodicPublicity false = false := by
  simp [meetsPublicityDuties]

example : meetsPublicityDuties false true false = true := by decide
example : meetsPublicityDuties true true true = true := by decide
example : meetsPublicityDuties true false true = false := by decide
```

</details>

> 第十条　在本市行政区域内不得新增烟花爆竹批发企业和零售网点，现有的烟花爆竹批发企业和零售网点应当逐步减少。
> 在禁止燃放烟花爆竹区域内，本条例施行前已经核发、尚在有效期内的《烟花爆竹经营（批发）许可证》、《烟花爆竹经营（零售）许可证》，烟花爆竹批发企业和零售经营者主动上交、提前终止经营的，由原发证的安全生产监督管理部门依法补偿并给予奖励；烟花爆竹批发企业和零售经营者未主动上交的，由原发证的安全生产监督管理部门依法撤回，给烟花爆竹批发企业和零售经营者造成财产损失的，依法给予补偿。
> 在禁止燃放烟花爆竹区域内，当地人民政府应当组织公安机关等部门设立烟花爆竹临时回收点，并向社会公布。鼓励持有人将尚未燃放的烟花爆竹上交到临时回收点，并给予物质奖励或者适当补偿。
> 对临时回收点回收的烟花爆竹，公安机关应当按照规定组织销毁、处置，其他单位和个人不得擅自处置。

[第 10 条 · 网点、许可证及回收行政程序 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网点、许可证及回收行政程序。全市禁新增批发企业及零售网点并逐步减少现有网点；禁放区施行前有效许可证区分自愿交回提前终止和未自愿交回，后者撤回所致财产损失应补偿；政府组织设点和公告，鼓励交回并奖励或补偿，回收物由公安机关依法组织处置。 -/
inductive PermitDisposition where
  | outsideSpecialProcedure | compensateAndReward | withdrawAndCompensate | withdraw | voluntaryEarlyTerminationNotEstablished
  deriving DecidableEq

def fireworksPermitDisposition (bannedZone issuedBeforeEffective stillValid voluntarilyReturned
    terminatedEarly propertyLoss : Bool) : PermitDisposition :=
  if bannedZone && issuedBeforeEffective && stillValid then
    if voluntarilyReturned then
      if terminatedEarly then .compensateAndReward else .voluntaryEarlyTerminationNotEstablished
    else if propertyLoss then .withdrawAndCompensate else .withdraw
  else .outsideSpecialProcedure

def fireworksOutletPlan (inCity addsWholesaleBusiness addsRetailOutlet reducesExisting : Bool) : Bool :=
  !inCity || (!addsWholesaleBusiness && !addsRetailOutlet && reducesExisting)

def fireworksRecoveryArrangement (bannedZone governmentEstablishes publiclyAnnounced
    encouragesHoldersToReturn materialReward appropriateCompensation policeOrganizesLawfully
    unauthorizedDisposal : Bool) : Bool :=
  !bannedZone || (governmentEstablishes && publiclyAnnounced && encouragesHoldersToReturn &&
    (materialReward || appropriateCompensation) && policeOrganizesLawfully && !unauthorizedDisposal)

theorem voluntaryPermitReturnRelief (propertyLoss : Bool) :
    fireworksPermitDisposition true true true true true propertyLoss = .compensateAndReward := by
  rfl

example : fireworksPermitDisposition true true true false false true = .withdrawAndCompensate := by decide
example : fireworksPermitDisposition true true false true true false = .outsideSpecialProcedure := by decide
example : fireworksOutletPlan true false false true = true := by decide
example : fireworksOutletPlan true false true true = false := by decide
example : fireworksRecoveryArrangement true true true true true false true false = true := by decide
example : fireworksRecoveryArrangement true true false true true false true false = false := by decide
```

</details>

> 第十二条　从事婚丧喜庆服务的单位和个人，在禁止燃放烟花爆竹区域内不得提供代为购买、燃放烟花爆竹的相关服务。
> 从事婚丧喜庆服务的单位和个人应当告知服务对象禁止燃放烟花爆竹的相关规定。

[第 12 条 · 婚丧喜庆服务 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚丧喜庆服务。相关服务提供者应告知服务对象禁放规定，禁放区内不得代购或代放。 -/
def ceremonialServicesCompliance (bannedZone informsCustomers buysOnBehalf dischargesOnBehalf : Bool) : Bool :=
  informsCustomers && (!bannedZone || (!buysOnBehalf && !dischargesOnBehalf))

theorem ceremonialServicesInBannedZone (informsCustomers buysOnBehalf dischargesOnBehalf : Bool) :
    ceremonialServicesCompliance true informsCustomers buysOnBehalf dischargesOnBehalf = true ↔
    informsCustomers = true ∧ buysOnBehalf = false ∧ dischargesOnBehalf = false := by
  cases buysOnBehalf <;> cases dischargesOnBehalf <;> simp [ceremonialServicesCompliance]

example : ceremonialServicesCompliance true true false false = true := by decide
example : ceremonialServicesCompliance true true true false = false := by decide
example : ceremonialServicesCompliance false false false false = false := by decide
```

</details>

> 第十四条　有关部门在日常巡查、执法检查中发现违法燃放、销售烟花爆竹的，应当及时进行劝阻，对不听劝阻的，应当依法查处或者及时告知公安机关、安全生产监督管理部门。
> 物业服务企业在日常巡查中发现违法燃放、销售烟花爆竹的，应当及时进行劝阻，对不听劝阻的，应当及时向公安机关、安全生产监督管理部门报告。

[第 14 条 · 劝阻和后续报告程序 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻和后续报告程序。部门与物业在所述场合发现违法燃放、销售须及时劝阻，拒不听从时部门依法查处或及时告知主管机关，物业须及时报告。 -/
def fireworksEnforcementResponse (isPropertyCompany discoversViolation ignoresWarning warnedPromptly
    lawfullyInvestigates notifiedOrReportedPromptly : Bool) : Bool :=
  !discoversViolation || (warnedPromptly && (!ignoresWarning ||
    notifiedOrReportedPromptly || (!isPropertyCompany && lawfullyInvestigates)))

theorem propertyCompanyMustDisclose (warnedPromptly lawfullyInvestigates notifiedOrReportedPromptly : Bool) :
    fireworksEnforcementResponse true true true warnedPromptly lawfullyInvestigates notifiedOrReportedPromptly = true ↔
    warnedPromptly = true ∧ notifiedOrReportedPromptly = true := by
  simp [fireworksEnforcementResponse, Bool.and_eq_true]

example : fireworksEnforcementResponse false true true true true false = true := by decide
example : fireworksEnforcementResponse true true true true true false = false := by decide
```

</details>

> 第二十一条　公安机关、安全生产监督管理等部门及其工作人员违反本条例规定，有违法实施行政许可，未依法查处违法生产、销售、燃放烟花爆竹等玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分。

[第 21 条 · 依法处分 · 查看 Lean 形式化](苏州市禁止燃放烟花爆竹条例.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法处分。相关部门及工作人员违规，发生违法许可、未依法查处等失职、滥权或徇私舞弊行为的依法处分。 -/
def fireworksDisciplineRequired (coveredActor violatesRegulation unlawfulLicense
    failureToEnforce otherNeglect abuseOfPower favoritism : Bool) : Bool :=
  coveredActor && violatesRegulation &&
    (unlawfulLicense || failureToEnforce || otherNeglect || abuseOfPower || favoritism)

theorem unlawfulPermitTriggersDiscipline (failureToEnforce otherNeglect abuseOfPower favoritism : Bool) :
    fireworksDisciplineRequired true true true failureToEnforce otherNeglect abuseOfPower favoritism = true := by
  simp [fireworksDisciplineRequired]

example : fireworksDisciplineRequired true true false true false false false = true := by decide
example : fireworksDisciplineRequired true true false false false false false = false := by decide
```

</details>

### [苏州市禁止猎捕陆生野生动物条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5)

索引公布日 2020-09-30，施行日 2020-11-01。

> 第三条　市和县级市、区人民政府应当加强对禁止猎捕陆生野生动物工作的领导，组织开展保护陆生野生动物的宣传教育，提高全体公民对陆生野生动物的保护意识，保证本条例的实施。

[第 3 条 · 人民政府职责，宣传教育和实施保障 · 查看 Lean 形式化](苏州市禁止猎捕陆生野生动物条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民政府职责，宣传教育和实施保障。市和县级市、区人民政府均应组织开展陆生野生动物保护宣传教育，并保证条例的实施。 -/
inductive GovernmentLevel where
  | municipality
  | countyLevelCity
  | district
  | township
  deriving DecidableEq

inductive GovernmentDuty where
  | organizeConservationEducation
  | ensureImplementation

def coveredGovernment (level : GovernmentLevel) : Prop :=
  level = .municipality ∨ level = .countyLevelCity ∨ level = .district

def hasArticle3Duty (level : GovernmentLevel) (duty : GovernmentDuty) : Prop :=
  match duty with
  | .organizeConservationEducation => coveredGovernment level
  | .ensureImplementation => coveredGovernment level

theorem education_and_implementation_at_three_levels (level : GovernmentLevel)
    (covered : coveredGovernment level) :
    hasArticle3Duty level .organizeConservationEducation ∧
    hasArticle3Duty level .ensureImplementation :=
  ⟨covered, covered⟩

example : hasArticle3Duty .district .organizeConservationEducation := by
  unfold hasArticle3Duty coveredGovernment
  decide

example : ¬ hasArticle3Duty .township .ensureImplementation := by
  unfold hasArticle3Duty coveredGovernment
  decide
```

</details>

> 第七条　在本市行政区域内，全面禁止以食用为目的猎捕、交易、运输在野外环境自然生长繁殖的陆生野生动物。

[第 7 条 · 禁止范围 · 查看 Lean 形式化](苏州市禁止猎捕陆生野生动物条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止范围。本市禁以食用为目的猎捕、交易、运输在野外自然生长繁殖的陆生野生动物。 -/
inductive WildlifeActivity where
  | capture | trade | transport | other
  deriving DecidableEq

def wildlifeFoodUseProhibited (inCity forConsumption naturallyWildTerrestrialAnimal : Bool)
    (activity : WildlifeActivity) : Bool :=
  inCity && forConsumption && naturallyWildTerrestrialAnimal && (activity != .other)

theorem transportProhibitionIff (inCity forConsumption naturallyWildTerrestrialAnimal : Bool) :
    wildlifeFoodUseProhibited inCity forConsumption naturallyWildTerrestrialAnimal .transport = true ↔
    inCity = true ∧ forConsumption = true ∧ naturallyWildTerrestrialAnimal = true := by
  simp [wildlifeFoodUseProhibited, Bool.and_eq_true, and_assoc]

example : wildlifeFoodUseProhibited true true true .trade = true := by decide
example : wildlifeFoodUseProhibited true false true .trade = false := by decide
```

</details>

> 第九条　在本市行政区域内，从事第八条第一款规定的陆生野生动物及其制品出售、购买、利用活动的单位和个人，应当依法办理审批或者备案手续。
> 运输、携带、邮寄第八条第一款规定的陆生野生动物及其制品出县级市、区境的单位和个人，应当持有法律、法规规定的审批、备案证明材料和检疫证明。

[第 9 条 · 第一款，审批或者备案手续 · 查看 Lean 形式化](苏州市禁止猎捕陆生野生动物条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，审批或者备案手续。在本市行政区域内从事第八条第一款所指出售、购买、利用活动的单位和个人，应依法办理审批或者备案手续。 -/
inductive RegulatedParty where
  | organization
  | individual
  deriving DecidableEq

def formalitiesRequired (inCity coveredByArticle8FirstParagraph : Bool)
    (party : RegulatedParty) : Prop :=
  match party with
  | .organization => inCity = true ∧ coveredByArticle8FirstParagraph = true
  | .individual => inCity = true ∧ coveredByArticle8FirstParagraph = true

theorem in_city_covered_activity_requires_formalities (party : RegulatedParty) :
    formalitiesRequired true true party := by
  cases party <;> simp [formalitiesRequired]

example : formalitiesRequired true true .individual := by
  unfold formalitiesRequired
  decide

example : ¬ formalitiesRequired true false .organization := by
  unfold formalitiesRequired
  decide

example : ¬ formalitiesRequired false true .organization := by
  unfold formalitiesRequired
  decide
```

</details>

### [苏州市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7)

索引公布日 2025-04-09，施行日 2025-04-09。

> 第十一条　本市加强卫生健康、生物医药领域科技攻关能力建设，强化科技协同，优化医药研发、临床试验、生产制造、应用示范布局，支持创新药品和医疗器械进入医疗机构使用。建设以国家临床医学研究中心等为龙头，以市域内医院临床研究中心为骨干，医疗卫生机构和生物医药企业共同参与、医工紧密结合的临床研究体系，推进医教研产协同创新，推动卫生健康事业和生物医药产业高质量发展。

[第 11 条 · 研究体系组织 · 查看 Lean 形式化](苏州市科技创新促进条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研究体系组织。临床研究体系按国家中心引领、市医院中心骨干、医疗机构和企业参加的结构建设。 -/
def clinicalResearchStructure11 (nationalClinicalLead municipalHospitalCenters healthcareParticipants biomedicalEnterpriseParticipants clinicalEngineeringCollaboration : Bool) : Bool := nationalClinicalLead && municipalHospitalCenters && healthcareParticipants && biomedicalEnterpriseParticipants && clinicalEngineeringCollaboration
theorem clinicalResearchStructure11Positive : clinicalResearchStructure11 true true true true true = true := rfl
example : clinicalResearchStructure11 true true true true true = true := rfl
example : clinicalResearchStructure11 true false true true true = false := rfl
```

</details>

> 第十九条　利用财政性资金设立的高等学校和科研机构接受企业、其他社会组织委托的项目所形成的职务科技成果，双方可以自主约定成果归属、使用、收益分配等事项。合同约定科技成果归属高等学校和科研机构所有的，在不损害国家安全、国家利益和重大社会公共利益的前提下，按照国家有关规定赋予职务成果完成人（团队）科技成果所有权或者长期使用权。

[第 19 条 · 财政性资金设立的高校、科研机构承担委托项目形成的职务科技成果 · 查看 Lean 形式化](苏州市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性资金设立的高校、科研机构承担委托项目形成的职务科技成果。受企业或其他社会组织委托的项目形成职务科技成果时，符合机构及资金条件的双方可自主约定归属、使用和收益分配。 -/
inductive ResultCommissioner where
  | enterprise
  | otherSocialOrganization
  | other

def commissionedAgreementAllowed
    (publicFundsInstitution universityOrResearchInstitute serviceResult : Bool)
    (commissioner : ResultCommissioner) : Bool :=
  let coveredCommissioner :=
    match commissioner with
    | .enterprise | .otherSocialOrganization => true
    | .other => false
  publicFundsInstitution && universityOrResearchInstitute && serviceResult && coveredCommissioner

theorem commissionedServiceResultAgreement
    (publicFundsInstitution universityOrResearchInstitute serviceResult : Bool) :
    commissionedAgreementAllowed publicFundsInstitution universityOrResearchInstitute serviceResult .enterprise =
      commissionedAgreementAllowed publicFundsInstitution universityOrResearchInstitute serviceResult
        .otherSocialOrganization := by
  rfl

example : commissionedAgreementAllowed true true true .otherSocialOrganization = true := by decide
example : commissionedAgreementAllowed false true true .enterprise = false := by decide
example : commissionedAgreementAllowed true true true .other = false := by decide
```

</details>

> 第三十九条　市、县级市（区）人民政府应当对有突出贡献的科技人才给予优厚待遇和荣誉激励。
> 高等学校、科研机构等事业单位和国有企业按照国家和省有关规定，可以采用年薪制、协议工资制和项目工资制等分配方式，为科技人才及其团队合理确定薪酬，并可以采取股权、期权、分红等方式激励科技人才。

[第 39 条 · 事业单位和国有企业为科技人才及其团队确定薪酬或采取激励措施 · 查看 Lean 形式化](苏州市科技创新促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事业单位和国有企业为科技人才及其团队确定薪酬或采取激励措施。符合国家和省规定时，高校、科研机构等事业单位和国有企业可采用条文明列的工资分配方式，以及股权、期权、分红等激励方式。 -/
inductive TalentEmployer where
  | publicInstitution
  | stateOwnedEnterprise
  | other

inductive ListedTalentMeasure where
  | annualSalary
  | negotiatedSalary
  | projectSalary
  | equity
  | options
  | profitSharing

def talentMeasureAllowed (employer : TalentEmployer) (nationalRules provincialRules : Bool)
    (_measure : ListedTalentMeasure) : Bool :=
  match employer with
  | .publicInstitution | .stateOwnedEnterprise => nationalRules && provincialRules
  | .other => false

theorem talentPayAndIncentivesForCoveredEmployer (measure : ListedTalentMeasure) :
    talentMeasureAllowed .publicInstitution true true measure = true ∧
    talentMeasureAllowed .stateOwnedEnterprise true true measure = true := by
  constructor <;> rfl

example : talentMeasureAllowed .stateOwnedEnterprise true true .options = true := by decide
example : talentMeasureAllowed .publicInstitution true false .projectSalary = false := by decide
example : talentMeasureAllowed .other true true .equity = false := by decide
```

</details>

### [苏州市精神卫生条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f)

索引公布日 2020-01-19，施行日 2020-05-01。

> 第十一条　本市建立健全以精神卫生专科医疗机构和精神卫生防治技术管理机构为主体，设置精神科门诊或者心理门诊的综合性医疗机构为辅助，社区卫生服务机构、社区康复机构、托养服务机构和心理咨询机构等为依托的精神卫生服务体系。

[第 11 条 · 全文 · 查看 Lean 形式化](苏州市精神卫生条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。精神卫生服务体系设专业主体、综合医疗辅助及基层服务依托。 -/
def mentalHealthSystem11 (specialistAndTechnicalCore outpatientAuxiliary communityAndCounselingSupport : Bool) : Bool := specialistAndTechnicalCore && outpatientAuxiliary && communityAndCounselingSupport
theorem mentalHealthSystem11Positive : mentalHealthSystem11 true true true = true := rfl
example : mentalHealthSystem11 true true true = true := rfl
example : mentalHealthSystem11 true true false = false := rfl
```

</details>

> 第十三条　市、县级市（区）人民政府应当根据精神卫生服务资源、人口数量等因素，设置公立精神卫生专科医疗机构。

[第 13 条 · 公立精神卫生专科医疗机构的设置依据 · 查看 Lean 形式化](苏州市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公立精神卫生专科医疗机构的设置依据。市、县级市（区）人民政府设置公立精神卫生专科医疗机构时应考虑精神卫生服务资源、人口数量等因素。 -/
def considersStatedPlanningFactors (considersResources considersPopulation : Bool) : Bool :=
  considersResources && considersPopulation

theorem planningRequiresBothStatedFactors (resources population : Bool) :
    considersStatedPlanningFactors resources population = true →
      resources = true ∧ population = true := by
  cases resources <;> cases population <;> decide

example : considersStatedPlanningFactors true true = true := by decide
example : considersStatedPlanningFactors false true = false := by decide
```

</details>

> 第二十四条　镇人民政府、街道办事处和有条件的村民委员会、居民委员会应当提供符合心理健康服务要求的场所，配备心理辅导人员或者社会工作者，协调组织志愿者，为有需求的居民提供心理健康宣传教育、心理咨询等服务。

[第 24 条 · 基层向有需求居民提供心理健康公共服务 · 查看 Lean 形式化](苏州市精神卫生条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层向有需求居民提供心理健康公共服务。镇政府、街道办事处及有条件的村民委员会、居民委员会负责提供场所、配备心理辅导人员或者社会工作者、协调志愿者并提供相关服务。 -/
def providesResidentServices (hasSuitableVenue hasCounselor hasSocialWorker
    coordinatesVolunteers servesResidentsInNeed : Bool) : Bool :=
  hasSuitableVenue && (hasCounselor || hasSocialWorker) &&
    coordinatesVolunteers && servesResidentsInNeed

theorem staffAlternativesForResidentServices (counselor socialWorker : Bool) :
    providesResidentServices true counselor socialWorker true true = true ↔
      counselor = true ∨ socialWorker = true := by
  cases counselor <;> cases socialWorker <;> decide

example : providesResidentServices true false true true true = true := by decide
example : providesResidentServices true false false true true = false := by decide
```

</details>

> 第三十二条　精神卫生医疗机构不得违背本人意志进行确定其是否患有精神障碍的医学检查，但法律另有规定的除外。
> 精神卫生医疗机构对精神障碍进行诊断，应当以精神健康状况为依据，由精神科执业医师进行诊断。

[第 32 条 · 权益及人员资格 · 查看 Lean 形式化](苏州市精神卫生条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 权益及人员资格。除法律另有规定，禁止违背意志进行精神障碍认定检查，诊断须由精神科执业医师作出。 -/
def involuntaryAssessmentBan32 (mentalHealthInstitution evaluationForMentalDisorder againstWill legalException : Bool) : Bool := mentalHealthInstitution && evaluationForMentalDisorder && againstWill && !legalException
theorem involuntaryAssessmentBan32Positive : involuntaryAssessmentBan32 true true true false = true := rfl
example : involuntaryAssessmentBan32 true true true false = true := rfl
example : involuntaryAssessmentBan32 true true true true = false := rfl
```

</details>

> 第三十六条　精神障碍患者为《中华人民共和国传染病防治法》规定的传染病病人、病原携带者和疑似传染病病人的，精神卫生医疗机构应当会同具备相应救治能力的医疗机构，根据患者精神症状、传染病病情等进行综合救治。必要时，转诊至具备相应救治能力的医疗机构诊治。

[第 36 条 · 转诊行政条件 · 查看 Lean 形式化](苏州市精神卫生条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转诊行政条件。符合传染病法定条件且有必要的精神障碍患者转至具备能力机构。 -/
def qualifiedReferral36 (statutoryInfectiousCase mentalHealthPatient clinicallyNecessary qualifiedReceivingInstitution : Bool) : Bool := statutoryInfectiousCase && mentalHealthPatient && clinicallyNecessary && qualifiedReceivingInstitution
theorem qualifiedReferral36Positive : qualifiedReferral36 true true true true = true := rfl
example : qualifiedReferral36 true true true true = true := rfl
example : qualifiedReferral36 true true true false = false := rfl
```

</details>

### [苏州市终身学习促进条例](https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8)

索引公布日 2023-01-31，施行日 2023-06-01。

> 第二十七条　各级各类学校在教育教学中，应当培养学生终身学习的理念、兴趣、习惯、方法，提升自主学习能力。
> 各级各类学校应当发挥师资、科研、课程开发、场地、教学设备等方面的优势，在不影响正常教育教学和学校安全的情况下，为开展终身学习提供服务。

[第 27 条 · 第二款学校提供终身学习服务 · 查看 Lean 形式化](苏州市终身学习促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款学校提供终身学习服务。各级各类学校在不影响正常教育教学和学校安全的情况下，为开展终身学习提供服务。 -/
def schoolServiceDutyApplies (disruptsTeaching affectsSafety : Bool) : Bool :=
  !disruptsTeaching && !affectsSafety

theorem disruptionDefeatsSchoolServiceCondition (disruptsTeaching affectsSafety : Bool)
    (impact : disruptsTeaching = true ∨ affectsSafety = true) :
    schoolServiceDutyApplies disruptsTeaching affectsSafety = false := by
  rcases impact with teaching | safety
  · simp [schoolServiceDutyApplies, teaching]
  · simp [schoolServiceDutyApplies, safety]

example : schoolServiceDutyApplies false false = true := by decide
example : schoolServiceDutyApplies true false = false := by decide
example : schoolServiceDutyApplies false true = false := by decide
```

</details>

> 第二十九条　机关、人民团体、企业事业单位和社会组织应当根据自身特点和条件，设立相应的图书馆、阅览室或者图书报刊架等，提供多种学习载体，开展经常性学习活动。
> 新建、改建和扩建住宅区配套建设的公共文化设施中应当设置公共阅读服务场所，为市民终身学习提供便利。

[第 29 条 · 第二款住宅区配套设施中的公共阅读空间 · 查看 Lean 形式化](苏州市终身学习促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款住宅区配套设施中的公共阅读空间。新建、改建和扩建住宅区配套建设的公共文化设施中应当设置公共阅读服务场所。 -/
def readingSpaceRequired
    (newBuild reconstruction expansion supportingPublicCultureFacility : Bool) : Bool :=
  (newBuild || reconstruction || expansion) && supportingPublicCultureFacility

theorem residentialProjectRequiresReadingSpace
    (newBuild reconstruction expansion supportingPublicCultureFacility : Bool) :
    readingSpaceRequired newBuild reconstruction expansion supportingPublicCultureFacility = true ↔
      (newBuild = true ∨ reconstruction = true ∨ expansion = true) ∧
        supportingPublicCultureFacility = true := by
  simp [readingSpaceRequired, or_assoc]

example : readingSpaceRequired false true false true = true := by decide
example : readingSpaceRequired false false true false = false := by decide
example : readingSpaceRequired false false false true = false := by decide
```

</details>

### [苏州市节约用水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十条　节约用水实行居民生活用水和单位用水分类管理。
> 直接取用地下水、地表水和年使用公共供水一万立方米以上的单位（以下简称计划用水单位），实行计划用水管理；其他使用公共供水的单位和居民生活用水，实行定额用水管理。
> 本条例所称居民生活用水是指居民因日常生活需要在居住场所发生的用水，单位用水是指机关、团体、部队、企业和事业等单位在生产、经营、科研、教学、管理等过程中发生的用水。

[第 10 条 · 单位计划用水管理的适用范围 · 查看 Lean 形式化](苏州市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位计划用水管理的适用范围。直接取用地下水或地表水，或者年使用公共供水达到一万立方米的单位，实行计划用水管理。 -/
def waterPlanManagement (directGroundwater directSurfaceWater : Bool)
    (annualPublicCubicMetres : Nat) : Bool :=
  directGroundwater || directSurfaceWater || decide (10000 ≤ annualPublicCubicMetres)

theorem directSurfaceWaterTriggersPlanManagement (groundwater : Bool) (amount : Nat) :
    waterPlanManagement groundwater true amount = true := by
  cases groundwater <;> rfl

example : waterPlanManagement false false 10000 = true := by decide
example : waterPlanManagement false false 9999 = false := by decide
example : waterPlanManagement true false 0 = true := by decide
```

</details>

> 第二十条　本市建立用水审计制度。市、县级市（区）水行政主管部门应当对重点计划用水单位定期进行用水审计。超计划用水百分之三十以上的计划用水单位，应当接受水行政主管部门的用水审计，并根据审计结果采取提高用水效率的措施。

[第 20 条 · 计划用水单位超计划用水的审计及整改 · 查看 Lean 形式化](苏州市节约用水条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划用水单位超计划用水的审计及整改。实际用水超计划达到百分之三十的计划用水单位，应接受审计并根据结果采取节水增效措施。以正的计划用水量计算超额比例。 -/
def overPlanAudit (plannedUnit : Bool) (planned actual : Nat) : Bool :=
  plannedUnit && decide (0 < planned) && decide (130 * planned ≤ 100 * actual)

theorem overPlanAuditRequiresPlannedUnit (planned actual : Nat) :
    overPlanAudit false planned actual = false := by
  rfl

example : overPlanAudit true 100 130 = true := by decide
example : overPlanAudit true 100 129 = false := by decide
example : overPlanAudit false 100 131 = false := by decide
```

</details>

### [苏州市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907)

索引公布日 2022-10-12，施行日 2023-01-01。

> 第六条　市、县级市（区）人民政府确定的轨道交通经营单位具体实施轨道交通的建设、运营及其相关的综合开发工作，并按照本条例的授权实施行政处罚。

[第 6 条 · 单位职责和处罚权限 · 查看 Lean 形式化](苏州市轨道交通条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位职责和处罚权限。市、县级市区政府确定的经营单位具体实施轨道交通建设、运营及相关综合开发，行政处罚依条例授权实施。 -/
def railOperatorMandate (governmentDesignated carriesOutConstruction operates developsRelatedProjects : Bool) : Bool :=
  governmentDesignated && carriesOutConstruction && operates && developsRelatedProjects

def railOperatorPenaltyAuthority (governmentDesignated authorizedByRegulation : Bool) : Bool :=
  governmentDesignated && authorizedByRegulation

theorem railOperatorPenaltyAuthorityIff (governmentDesignated authorizedByRegulation : Bool) :
    railOperatorPenaltyAuthority governmentDesignated authorizedByRegulation = true ↔
    governmentDesignated = true ∧ authorizedByRegulation = true := by
  simp [railOperatorPenaltyAuthority, Bool.and_eq_true]

example : railOperatorPenaltyAuthority true true = true := by decide
example : railOperatorPenaltyAuthority true false = false := by decide
example : railOperatorMandate true true false true = false := by decide
```

</details>

> 第二十一条　因地质条件或者其他特殊情况，需要增加或者减少轨道交通控制保护区范围的，自然资源和规划主管部门应当会同轨道交通经营单位制订调整方案，报同级人民政府批准。

[第 21 条 · 轨道交通控制保护区范围调整 · 查看 Lean 形式化](苏州市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轨道交通控制保护区范围调整。因地质条件或其他特殊情况需要增减保护区范围时，由自然资源和规划主管部门会同经营单位制订调整方案并报同级人民政府批准。 -/
def protectionZoneAdjustmentCompliant
    (geologicalCondition otherSpecialCondition rangeChangeNeeded jointPlan sameLevelApproval : Bool) :
    Bool :=
  !((geologicalCondition || otherSpecialCondition) && rangeChangeNeeded) ||
    (jointPlan && sameLevelApproval)

theorem protectionZoneAdjustmentRequiresApproval (approved : Bool) :
    protectionZoneAdjustmentCompliant false true true true approved = approved := by
  cases approved <;> rfl

example : protectionZoneAdjustmentCompliant true false true true true = true := by decide
example : protectionZoneAdjustmentCompliant true false true true false = false := by decide
```

</details>

> 第四十四条　在轨道交通沿线举办大型群众性活动，可能引起轨道交通客流量激增或者影响轨道交通出入口正常通行的，公安机关应当对安全工作方案中有关交通疏导措施等内容征求交通运输主管部门、轨道交通经营单位的意见。

[第 44 条 · 沿线大型群众性活动交通疏导措施征求意见 · 查看 Lean 形式化](苏州市轨道交通条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿线大型群众性活动交通疏导措施征求意见。沿线举办大型群众性活动，可能引起客流量激增或影响出入口正常通行时，公安机关须就安全工作方案相关内容征求交通运输主管部门和轨道交通经营单位意见。 -/
def eventTrafficConsultationComplete
    (largeEventAlongLine surgePossible accessImpactPossible transportConsulted operatorConsulted : Bool) :
    Bool :=
  !(largeEventAlongLine && (surgePossible || accessImpactPossible)) ||
    (transportConsulted && operatorConsulted)

theorem eventTrafficPlanRequiresOperatorConsultation (operatorConsulted : Bool) :
    eventTrafficConsultationComplete true false true true operatorConsulted = operatorConsulted := by
  cases operatorConsulted <;> rfl

example : eventTrafficConsultationComplete true true false true true = true := by decide
example : eventTrafficConsultationComplete true true false true false = false := by decide
```

</details>

### [苏州市道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604)

索引公布日 2022-08-08，施行日 2022-10-01。

> 第二十三条　对电动车实行分类注册登记管理，未经登记的电动车不得上道路行驶。
> 符合强制性国家标准且获得强制性产品认证的电动自行车，按照有关规定实行非机动车登记管理。
> 电动轻便摩托车、电动摩托车、电动汽车等电动机动车，按照有关规定实行机动车登记管理。
> 电动车销售者应当在销售场所张贴电动机动车、电动自行车的产品认证信息及注册登记、驾驶资格要求等相关规定。

[第 23 条 · 电动自行车非机动车登记分类 · 查看 Lean 形式化](苏州市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车非机动车登记分类。符合强制性国家标准且获得强制性产品认证的电动自行车，按照有关规定实行非机动车登记管理。 -/
def meetsElectricBicycleRegistrationConditions
    (meetsMandatoryNationalStandard hasMandatoryProductCertification : Bool) : Bool :=
  meetsMandatoryNationalStandard && hasMandatoryProductCertification

theorem electricBicycleRegistrationConditionsIff (standard certified : Bool) :
    meetsElectricBicycleRegistrationConditions standard certified = true ↔
      standard = true ∧ certified = true := by
  cases standard <;> cases certified <;> decide

example : meetsElectricBicycleRegistrationConditions true true = true := by decide
example : meetsElectricBicycleRegistrationConditions true false = false := by decide
example : meetsElectricBicycleRegistrationConditions false true = false := by decide
```

</details>

> 第三十一条　从事经营性客运活动的车辆应当符合国家规定。
> 不得使用摩托车、非机动车（经批准的人力客运三轮车除外）和国家规定禁止载客的其他车辆从事经营性客运活动。

[第 31 条 · 经营性客运车辆禁用范围 · 查看 Lean 形式化](苏州市道路交通安全条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性客运车辆禁用范围。摩托车、非机动车和国家规定禁止载客的其他车辆不得用于经营性客运。经批准的人力客运三轮车适用非机动车类别的例外。 -/
inductive CommercialPassengerVehicle where
  | motorcycle
  | pedalPassengerTricycle (approved : Bool)
  | otherNonMotorVehicle
  | otherVehicle (nationallyProhibitedForPassengers : Bool)

def prohibitedForCommercialPassengerService (vehicle : CommercialPassengerVehicle) : Bool :=
  match vehicle with
  | .motorcycle | .otherNonMotorVehicle => true
  | .pedalPassengerTricycle approved => !approved
  | .otherVehicle prohibited => prohibited

theorem pedalPassengerTricycleProhibitedIff (approved : Bool) :
    prohibitedForCommercialPassengerService (.pedalPassengerTricycle approved) = true ↔
      approved = false := by
  cases approved <;> decide

example : prohibitedForCommercialPassengerService (.pedalPassengerTricycle true) = false := by decide
example : prohibitedForCommercialPassengerService (.pedalPassengerTricycle false) = true := by decide
example : prohibitedForCommercialPassengerService .motorcycle = true := by decide
```

</details>

### [苏州市道路运输条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9)

索引公布日 2018-02-02，施行日 2018-03-01。

> 第十六条　新增或者更新客运车辆，从事高速公路客运、省际和市际包车的，其技术等级应当达到一级，类型等级应当达到高级；从事县际和县内包车的，其技术等级应当达到三级以上，类型等级应当达到中级以上。

[第 16 条 · 新增或者更新客运车辆的技术与类型等级 · 查看 Lean 形式化](苏州市道路运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增或者更新客运车辆的技术与类型等级。高速公路客运、省际及市际包车须达到技术一级和类型高级，县际及县内包车须达到技术三级及以上、类型中级及以上。技术等级数字越小越高，类型等级用是否达到中级和高级表示。 -/
def passengerVehicleGrades (higherRequirement : Bool)
    (technicalGrade : Nat) (atLeastIntermediate atLeastAdvanced : Bool) : Prop :=
  if higherRequirement then
    technicalGrade = 1 ∧ atLeastAdvanced = true
  else
    1 ≤ technicalGrade ∧ technicalGrade ≤ 3 ∧
      (atLeastIntermediate = true ∨ atLeastAdvanced = true)

theorem technical_grade_two_fails_higher_requirement (atLeastIntermediate : Bool) :
    ¬ passengerVehicleGrades true 2 atLeastIntermediate true := by
  intro eligible
  have grade : (2 : Nat) = 1 := eligible.1
  cases grade

example : passengerVehicleGrades false 3 true false := by unfold passengerVehicleGrades; decide
example : ¬ passengerVehicleGrades false 3 false false := by unfold passengerVehicleGrades; decide
example : passengerVehicleGrades true 1 true true := by unfold passengerVehicleGrades; decide
example : ¬ passengerVehicleGrades true 2 true true := by unfold passengerVehicleGrades; decide
```

</details>

> 第二十一条　从事货运交易市场经营的货运站（场）经营者，应当具有合法的不少于一万平方米的封闭、硬化停车场和五千平方米以上的库房。
> 从事仓储理货经营的货运站（场）经营者，应当具有合法的不少于二千平方米的库房或者五千平方米的场地。但进入货运交易市场经营的，其经营场所面积可以按照市场设施条件核定。

[第 21 条 · 货运站场交易市场与仓储理货的经营场所 · 查看 Lean 形式化](苏州市道路运输条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 货运站场交易市场与仓储理货的经营场所。交易市场须同时满足合法封闭硬化停车场一万平方米和合法库房五千平方米的下限。仓储理货适用库房二千平方米或场地五千平方米的下限，进入交易市场经营时可适用按设施条件核定的面积。 -/
def freightMarketPremises (lawfulEnclosedPavedParking lawfulWarehouse : Bool)
    (parkingArea warehouseArea : Nat) : Prop :=
  lawfulEnclosedPavedParking = true ∧ 10000 ≤ parkingArea ∧
    lawfulWarehouse = true ∧ 5000 ≤ warehouseArea

def warehousingPremises (lawfulWarehouse lawfulYard inFreightMarket approvedArea : Bool)
    (warehouseArea yardArea : Nat) : Prop :=
  (lawfulWarehouse = true ∧ 2000 ≤ warehouseArea) ∨
    (lawfulYard = true ∧ 5000 ≤ yardArea) ∨
    (inFreightMarket = true ∧ approvedArea = true)

theorem freight_market_requires_minimum_parking
    {parking warehouse : Bool} {parkingArea warehouseArea : Nat}
    (h : freightMarketPremises parking warehouse parkingArea warehouseArea) :
    10000 ≤ parkingArea :=
  h.2.1

example : freightMarketPremises true true 10000 5000 := by unfold freightMarketPremises; decide
example : ¬ freightMarketPremises true true 9999 10000 := by unfold freightMarketPremises; decide
example : warehousingPremises true false false false 2000 0 := by unfold warehousingPremises; decide
example : ¬ warehousingPremises true true false true 1999 4999 := by unfold warehousingPremises; decide
example : warehousingPremises true true true true 1999 4999 := by unfold warehousingPremises; decide
```

</details>

### [苏州市长江防洪工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4)

索引公布日 2023-08-08，施行日 2023-10-01。

> 第六条　市人民政府水行政主管部门是本市行政区域内防洪工程的主管机关，对防洪工程实施统一管理和监督。
> 沿江各县级市人民政府水行政主管部门按照分级管理的权限及上级主管部门的统一规划和技术要求，负责本行政区域内防洪工程的管理，开展水下地形观测，监测河势变化趋势，采取防范措施排除险情，维护堤防安全和河势稳定。

[第 6 条 · 水行政主管部门职责分工 · 查看 Lean 形式化](苏州市长江防洪工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水行政主管部门职责分工。市级部门统一管理监督，沿江县级市部门管理本行政区域内防洪工程并观测水下地形和监测河势 -/
inductive Article6Authority where
  | municipalWaterDepartment
  | riversideCountyCityWaterDepartment
  | other
  deriving DecidableEq

def article6UnifiedManagementAndSupervision (authority : Article6Authority)
    (withinSuzhou : Bool) : Bool :=
  match authority with
  | .municipalWaterDepartment => withinSuzhou
  | _ => false

def article6UnderwaterObservationAndRiverMonitoring
    (authority : Article6Authority) (withinOwnJurisdiction : Bool) : Bool :=
  match authority with
  | .riversideCountyCityWaterDepartment => withinOwnJurisdiction
  | _ => false

theorem countyObservationRequiresLocalJurisdiction (authority : Article6Authority)
    (withinOwnJurisdiction : Bool)
    (assigned : article6UnderwaterObservationAndRiverMonitoring authority withinOwnJurisdiction = true) :
    authority = .riversideCountyCityWaterDepartment ∧ withinOwnJurisdiction = true := by
  cases authority <;> simp_all [article6UnderwaterObservationAndRiverMonitoring]

example : article6UnderwaterObservationAndRiverMonitoring
    .riversideCountyCityWaterDepartment true = true := rfl
example : article6UnderwaterObservationAndRiverMonitoring
    .riversideCountyCityWaterDepartment false = false := rfl
```

</details>

> 第十四条　政府投资的防洪工程的建设、管理、维修和养护等所需经费，按照事权和财权相统一的原则，实行分级负担，并纳入各级政府财政年度预算安排。
> 单位自建的防洪工程，应当按照长江防洪标准和工程管理要求自行维修养护和除险加固。

[第 14 条 · 政府投资项目所需经费 · 查看 Lean 形式化](苏州市长江防洪工程管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资项目所需经费。政府投资的工程建设、管理、维修和养护经费实行分级负担，并纳入各级政府财政年度预算安排 -/
def article14GovernmentFundingSatisfied (governmentInvested coveredExpense
    tieredByResponsibilitiesAndFinancialAuthority includedInAnnualBudgets : Bool) : Bool :=
  !(governmentInvested && coveredExpense) ||
    (tieredByResponsibilitiesAndFinancialAuthority && includedInAnnualBudgets)

theorem floodFundingRequiresAnnualBudget (tieredByResponsibilitiesAndFinancialAuthority : Bool) :
    article14GovernmentFundingSatisfied true true tieredByResponsibilitiesAndFinancialAuthority false =
      false := by
  simp [article14GovernmentFundingSatisfied]

example : article14GovernmentFundingSatisfied true true true true = true := rfl
example : article14GovernmentFundingSatisfied true true false true = false := rfl
```

</details>

### [苏州市阳澄湖水源水质保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95)

索引公布日 2026-10-16，施行日 2026-12-01。

> 第十条　一级保护区：以阳澄湖集中式供水取水口为中心、半径五百米范围内的水域和陆域；傀儡湖、野尤泾水域以及傀儡湖沿岸至顺堤河外侧范围内的水域和陆域。

[第 10 条 · 全文 · 查看 Lean 形式化](苏州市阳澄湖水源水质保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。取水口半径500米范围及其他明确水陆域纳入一级区。 -/
def primaryZone10 (distanceMeters : Nat) (kuilaiOrYeyouWater kuilaiRiparianExtent : Bool) : Bool :=
  decide (distanceMeters ≤ 500) || kuilaiOrYeyouWater || kuilaiRiparianExtent
theorem intakeRadiusBoundary10 : primaryZone10 500 false false = true := by decide
example : primaryZone10 501 true false = true := by decide
example : primaryZone10 501 false false = false := by decide
```

</details>

> 第十一条　二级保护区：阳澄湖、傀儡湖以及沿岸纵深一千米的水域和陆域；上述范围内已划为一级保护区的除外。

[第 11 条 · 全文 · 查看 Lean 形式化](苏州市阳澄湖水源水质保护条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。阳澄湖、傀儡湖及沿岸纵深1000米适用二级保护，排除一级区。 -/
def secondaryZone11 (inNamedWater adjacentLandOrWater primaryZone : Bool) (depth : Nat) : Bool :=
  !primaryZone && (inNamedWater || (adjacentLandOrWater && decide (depth ≤ 1000)))
theorem secondaryDepthBoundary11 : secondaryZone11 false true false 1000 = true := by decide
example : secondaryZone11 false true false 1001 = false := by decide
example : secondaryZone11 true true true 1000 = false := by decide
```

</details>

> 第十二条　三级保护区：西至元和塘，东至张家港河（自张家港河与元和塘交接处往张家港河至昆山西仓基河与娄江交接处止），南到娄江（自市区外城河齐门始，经娄门沿娄江至昆山西仓基河与娄江交接处止），上述水域及其所围绕的三角地区已划为一、二级保护区的除外；市区外城河齐门至糖坊湾桥向南纵深二千米以及自娄门沿娄江至昆山西仓基河止向南纵深五百米范围内的水域和陆域；张家港河（下浜至西湖泾桥段）、张家港河下浜处折向厍浜至沙家浜镇小河与尤泾塘所包围的水域和陆域。

[第 12 条 · 全文 · 查看 Lean 形式化](苏州市阳澄湖水源水质保护条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。三角区扣除一二级，齐门至糖坊湾桥南侧2000米，娄门至西仓基河南侧500米及其余所列河段包围范围属于三级。 -/
def tertiaryZone12
    (triangle higherZone qimenSouth loumenSouth otherNamedWaterOrEnclosure : Bool)
    (depth : Nat) : Bool :=
  (triangle && !higherZone) || (qimenSouth && decide (depth ≤ 2000)) ||
  (loumenSouth && decide (depth ≤ 500)) || otherNamedWaterOrEnclosure
theorem tertiaryDepthBoundary12 : tertiaryZone12 false false true false false 2000 = true := by decide
example : tertiaryZone12 false false false true false 500 = true := by decide
example : tertiaryZone12 false false false true false 501 = false := by decide
example : tertiaryZone12 true true false false false 0 = false := by decide
```

</details>

> 第二十六条　禁止将保护区内的土地、建筑物、构筑物以及其他设施出租给单位或者个人，从事违反本条例的开发建设、生产经营或者其他活动。

[第 26 条 · 保护区内设施及用地出租 · 查看 Lean 形式化](苏州市阳澄湖水源水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区内设施及用地出租。不得将保护区内土地、建筑物、构筑物或其他设施出租给单位或个人用于违反本条例的活动 -/
def protectedAreaLeaseProhibited (inArea leased forViolatingActivity : Bool) : Bool :=
  inArea && leased && forViolatingActivity

theorem violatingProtectedAreaLeaseIsProhibited :
    protectedAreaLeaseProhibited true true true = true := rfl

example : protectedAreaLeaseProhibited true true true = true := by decide
example : protectedAreaLeaseProhibited true true false = false := by decide
example : protectedAreaLeaseProhibited false true true = false := by decide
```

</details>

> 第二十九条　保护区内的池塘养殖尾水排放执行国家、省有关标准。
> 建立和实行规模以上池塘养殖尾水排放、清塘污泥备案制度。

[第 29 条 · 池塘养殖尾水排放和清塘污泥备案 · 查看 Lean 形式化](苏州市阳澄湖水源水质保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 池塘养殖尾水排放和清塘污泥备案。保护区内池塘养殖尾水排放适用国家及省有关标准，并对规模以上池塘养殖尾水排放和清塘污泥实行备案 -/
inductive PondActivity where
  | tailwaterDischarge
  | pondCleaningSludge

def tailwaterStandardsApply (inArea : Bool) : PondActivity → Bool
  | .tailwaterDischarge => inArea
  | .pondCleaningSludge => false

def pondFilingApplies (inArea meetsScale : Bool) (_ : PondActivity) : Bool :=
  inArea && meetsScale

theorem smallPondTailwaterRemainsSubjectToStandards :
    tailwaterStandardsApply true .tailwaterDischarge = true ∧
    pondFilingApplies true false .tailwaterDischarge = false := by decide

example : pondFilingApplies true true .pondCleaningSludge = true := by decide
example : pondFilingApplies true false .pondCleaningSludge = false := by decide
example : tailwaterStandardsApply false .tailwaterDischarge = false := by decide
```

</details>

> 第三十六条　本条例自2026年12月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [苏州市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a)

索引公布日 2013-09-30。

> 第四条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，处理好政府和社会、事业和产业、保护和利用的关系。

[第 4 条 · 非物质文化遗产保护工作的方针 · 查看 Lean 形式化](苏州市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产保护工作的方针。保护工作贯彻保护为主、抢救第一、合理利用、传承发展，并处理好政府和社会、事业和产业、保护和利用三组关系。 -/
def heritageProtectionWork (protectionFirst rescueFirst reasonableUse transmission
    governmentSociety publicServiceIndustry protectionUse : Bool) : Bool :=
  protectionFirst && rescueFirst && reasonableUse && transmission &&
    governmentSociety && publicServiceIndustry && protectionUse

theorem heritageWorkRequiresRescueAndBalance
    (protectionFirst rescueFirst reasonableUse transmission governmentSociety publicServiceIndustry protectionUse : Bool)
    (h : heritageProtectionWork protectionFirst rescueFirst reasonableUse transmission
      governmentSociety publicServiceIndustry protectionUse = true) :
    rescueFirst = true ∧ protectionUse = true := by
  cases rescueFirst <;> cases protectionUse <;> simp [heritageProtectionWork] at h ⊢

example : heritageProtectionWork true true true true true true true = true := by decide
example : heritageProtectionWork true false true true true true true = false := by decide
example : heritageProtectionWork true true true true true true false = false := by decide
```

</details>

> 第二十三条　在有效保护的基础上，公民、法人和其他组织可以合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品、服务和旅游项目。
> 市、县级市（区）和镇人民政府应当对符合本地文化传统特色的民俗节庆加强保护，鼓励、支持单位和个人结合民俗节庆开展非物质文化遗产代表性项目的展示、展演等活动。

[第 23 条 · 非遗资源合理利用和民俗节庆保护 · 查看 Lean 形式化](苏州市非物质文化遗产保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非遗资源合理利用和民俗节庆保护。公民、法人和其他组织可在有效保护基础上合理利用非遗资源，开发具地方特色的传统文化产品、服务和旅游项目。市、县级市（区）和镇政府应加强保护具有本地传统特色的民俗节庆，并鼓励支持结合节庆展示、展演代表性项目。 -/
def heritageDevelopmentPermitted
    (eligibleDeveloper effectiveProtection reasonableUse localTraditionalProject : Bool) : Bool :=
  eligibleDeveloper && effectiveProtection && reasonableUse && localTraditionalProject

def folkFestivalProtectionApplies (coveredLocalGovernment localTraditionalFestival : Bool) : Bool :=
  coveredLocalGovernment && localTraditionalFestival

theorem heritageDevelopmentRequiresProtection
    (eligibleDeveloper effectiveProtection reasonableUse localTraditionalProject : Bool)
    (h : heritageDevelopmentPermitted eligibleDeveloper effectiveProtection reasonableUse localTraditionalProject = true) :
    effectiveProtection = true := by
  cases effectiveProtection <;> simp [heritageDevelopmentPermitted] at h ⊢

example : heritageDevelopmentPermitted true true true true = true := by decide
example : heritageDevelopmentPermitted true false true true = false := by decide
example : folkFestivalProtectionApplies true true = true := by decide
example : folkFestivalProtectionApplies true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [苏州园林保护和管理条例](原文/苏州园林保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L14) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 6 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L341) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 9 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L30) · [第 14 条 · 分项义务](条文补录301.lean#L50) · [第 15 条 · 分项义务](条文补录301.lean#L72) · [第 16 条 · 分项义务](条文补录301.lean#L91) · [17](苏州园林保护和管理条例.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 禁止行为](条文补录001.lean#L14) · [21](苏州园林保护和管理条例.lean#L30) · [第 22 条 · 同版引条前件](条文补录10201.lean#L12) · [第 23 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 26 条 · 罚款上限](条文补录101.lean#L13) · [第 27 条 · 条件许可行为](条文补录901.lean#L12) · [第 28 条 · 司法机关追究分支](条文补录1001.lean#L13) · [第 29 条 · 何时开始施行](条文补录14202.lean#L14) |
| [苏州国家历史文化名城保护条例](原文/苏州国家历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 清单职责适用](条文补录2001.lean#L13) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L348) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 11 条 · 加强工作](条文补录1701.lean#L12) · [12](苏州国家历史文化名城保护条例.lean#L11) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L352) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 16 条 · 期限余量](数值规则.lean#L24) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 义务](行为规范001.lean#L356) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 25 条 · 支持职责核对](条文补录2801.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L360) · [第 27 条 · 义务](行为规范001.lean#L364) · [28](苏州国家历史文化名城保护条例.lean#L39) · [第 29 条 · 分项禁止](条文补录301.lean#L109) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 31 条 · 义务](行为规范001.lean#L368) · [第 32 条 · 义务](行为规范001.lean#L372) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 34 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L376) · [第 36 条 · 规划方案核对](条文补录1401.lean#L26) · [第 37 条 · 并列行为核对](条文补录2301.lean#L12) · [第 38 条 · 并列行为核对](条文补录2301.lean#L26) · [第 39 条 · 义务](行为规范001.lean#L380) · [第 40 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L384) · [第 42 条 · 法律法规转致](条文补录1001.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L32) · [第 44 条 · 罚款区间](条文补录001.lean#L46) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 47 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 48 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 49 条 · 何时开始施行](条文补录14202.lean#L28) |
| [苏州市专业技术人员继续教育条例](原文/苏州市专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L131) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 5 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 6 条 · 条件许可行为](条文补录901.lean#L25) · [第 7 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L12) · [9](苏州市专业技术人员继续教育条例.lean#L11) · [10](苏州市专业技术人员继续教育条例.lean#L25) · [第 11 条 · 条件义务](条文补录401.lean#L28) · [第 12 条 · 分项义务](条文补录301.lean#L147) · [第 13 条 · 分项义务](条文补录301.lean#L166) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 16 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 17 条 · 内部条款的不符合或违反条件](条文补录32201.lean#L8) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 19 条 · 何时开始施行](条文补录14202.lean#L42) |
| [苏州市中小学生人身伤害事故预防与处理条例](原文/苏州市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 并列原则核对](条文补录1401.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L391) · [第 7 条 · 义务](行为规范001.lean#L395) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 10 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 12 条 · 及时办理](条文补录1201.lean#L13) · [第 13 条 · 标准规范核对](条文补录1401.lean#L52) · [第 14 条 · 法律法规转致](条文补录1001.lean#L65) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 17 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 19 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 20 条 · 立即办理](条文补录1201.lean#L26) · [第 21 条 · 立即办理](条文补录1201.lean#L39) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [23](苏州市中小学生人身伤害事故预防与处理条例.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L37) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 27 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 28 条 · 条件许可行为](条文补录901.lean#L38) · [第 29 条 · 事后授权分支核对](条文补录3701.lean#L26) · [30](苏州市中小学生人身伤害事故预防与处理条例.lean#L37) · [第 31 条 · 义务](行为规范001.lean#L399) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 33 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 37 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 38 条 · 何时开始施行](条文补录001.lean#L60) |
| [苏州市中小学生心理健康促进条例](原文/苏州市中小学生心理健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L201) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 11 条 · 义务](行为规范001.lean#L406) · [第 12 条 · 义务](行为规范001.lean#L410) · [13](苏州市中小学生心理健康促进条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L414) · [第 15 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L418) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 18 条 · 义务](行为规范001.lean#L422) · [第 19 条 · 义务](行为规范001.lean#L426) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L430) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L434) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 25 条 · 条件许可行为](条文补录901.lean#L51) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L438) · [28](苏州市中小学生心理健康促进条例.lean#L27) · [第 29 条 · 义务](行为规范001.lean#L442) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 32 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 33 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 34 条 · 及时办理](条文补录1201.lean#L52) · [第 35 条 · 条件义务](条文补录401.lean#L41) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 39 条 · 条件义务](条文补录401.lean#L54) · [第 40 条 · 周期办理](条文补录1201.lean#L65) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 42 条 · 法律法规转致](条文补录1001.lean#L104) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 45 条 · 何时开始施行](条文补录001.lean#L73) |
| [苏州市乡村建设条例](原文/苏州市乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](苏州市乡村建设条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 各级职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 分项义务](条文补录301.lean#L218) · [第 7 条 · 义务](行为规范001.lean#L449) · [第 8 条 · 义务与禁止](条文补录601.lean#L53) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L453) · [第 11 条 · 义务](行为规范001.lean#L457) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 13 条 · 日数余量](条文补录001.lean#L86) · [第 14 条 · 听取职责核对](条文补录2801.lean#L39) · [第 15 条 · 办理依据核对](条文补录3801.lean#L12) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 义务](行为规范001.lean#L461) · [第 18 条 · 各级职责](条文补录701.lean#L27) · [第 19 条 · 两项禁止](条文补录601.lean#L66) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 21 条 · 并列两项任务](条文补录1101.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L465) · [第 23 条 · 各级职责](条文补录701.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L469) · [第 25 条 · 义务](行为规范001.lean#L473) · [第 26 条 · 义务](行为规范001.lean#L477) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 28 条 · 义务](行为规范001.lean#L481) · [第 29 条 · 规定要求核对](条文补录1401.lean#L65) · [第 30 条 · 并列两项任务](条文补录1101.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L485) · [第 32 条 · 并列两项任务](条文补录1101.lean#L39) · [第 33 条 · 义务](行为规范001.lean#L489) · [第 34 条 · 义务](行为规范001.lean#L493) · [第 35 条 · 条件许可行为](条文补录901.lean#L64) · [第 36 条 · 义务](行为规范001.lean#L497) · [第 37 条 · 并列行为核对](条文补录2301.lean#L40) · [第 38 条 · 工作日数余量](条文补录001.lean#L100) · [第 39 条 · 工作日数余量](条文补录001.lean#L114) · [第 40 条 · 分句条件义务](条文补录601.lean#L79) · [第 41 条 · 工作日数余量](条文补录001.lean#L130) · [第 42 条 · 义务](行为规范001.lean#L501) · [第 43 条 · 义务](行为规范001.lean#L505) · [第 44 条 · 标准规范核对](条文补录1401.lean#L78) · [第 45 条 · 期限余量](数值规则.lean#L52) · [第 46 条 · 义务](行为规范001.lean#L509) · [第 47 条 · 鼓励事项](条文补录1501.lean#L12) · [第 48 条 · 义务](行为规范001.lean#L513) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 50 条 · 并列三项任务](条文补录1101.lean#L52) · [第 51 条 · 鼓励事项](条文补录1501.lean#L26) · [第 52 条 · 义务](行为规范001.lean#L517) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 54 条 · 鼓励事项](条文补录1501.lean#L40) · [第 55 条 · 法律法规转致](条文补录1001.lean#L117) · [第 56 条 · 罚款区间](条文补录001.lean#L143) · [第 57 条 · 罚款区间](条文补录001.lean#L156) · [第 58 条 · 罚款区间](条文补录001.lean#L169) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 60 条 · 另有规定例外核对](条文补录8001.lean#L11) · [61](苏州市乡村建设条例.lean#L28) · [第 62 条 · 何时开始施行](条文补录001.lean#L182) |
| [苏州市人工智能产业发展和应用促进条例](原文/苏州市人工智能产业发展和应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40) | 61 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](苏州市人工智能产业发展和应用促进条例.lean#L11) · [第 7 条 · 并列四项任务](条文补录1101.lean#L65) · [第 8 条 · 并列四项任务](条文补录1101.lean#L78) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 并列两项任务](条文补录1101.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L524) · [第 12 条 · 支持事项](条文补录1501.lean#L54) · [第 13 条 · 并列两项任务](条文补录1101.lean#L104) · [第 14 条 · 支持事项](条文补录1501.lean#L68) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 并列两项任务](条文补录1101.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L528) · [第 18 条 · 并列两项任务](条文补录1101.lean#L130) · [第 19 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 22 条 · 义务](行为规范001.lean#L532) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 27 条 · 并列两项任务](条文补录1101.lean#L143) · [第 28 条 · 支持事项](条文补录1501.lean#L96) · [第 29 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 30 条 · 义务](行为规范001.lean#L536) · [第 31 条 · 工作措施与目标分列核对](条文补录15003.lean#L12) · [第 32 条 · 政策表述与事项](条文补录15004.lean#L13) · [第 33 条 · 鼓励事项](条文补录1501.lean#L110) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 35 条 · 工作措施与目标分列核对](条文补录15003.lean#L31) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 37 条 · 支持事项](条文补录1501.lean#L124) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [40](苏州市人工智能产业发展和应用促进条例.lean#L64) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 44 条 · 支持事项](条文补录1501.lean#L138) · [第 45 条 · 并列两项任务](条文补录1101.lean#L156) · [第 46 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 47 条 · 并列两项任务](条文补录1101.lean#L169) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 49 条 · 并列四项任务](条文补录1101.lean#L182) · [第 50 条 · 会同办理](条文补录1201.lean#L91) · [第 51 条 · 义务](行为规范001.lean#L540) · [第 52 条 · 义务](行为规范001.lean#L544) · [第 53 条 · 鼓励事项](条文补录1501.lean#L152) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 56 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 57 条 · 规定要求核对](条文补录1401.lean#L91) · [58](苏州市人工智能产业发展和应用促进条例.lean#L37) · [第 59 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 60 条 · 法律法规转致](条文补录1001.lean#L143) · [第 61 条 · 何时开始施行](条文补录001.lean#L195) |
| [苏州市人民代表大会代表议案工作条例](原文/苏州市人民代表大会代表议案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L551) · [第 5 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L105) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L40) · [9](苏州市人民代表大会代表议案工作条例.lean#L11) · [第 10 条 · 条件许可行为](条文补录901.lean#L77) · [第 11 条 · 过半数](条文补录101.lean#L24) · [第 12 条 · 条件许可行为](条文补录901.lean#L90) · [第 13 条 · 过半数](条文补录101.lean#L39) · [第 14 条 · 文件送达要求](条文补录2401.lean#L11) · [第 15 条 · 过半数](条文补录101.lean#L58) · [16](苏州市人民代表大会代表议案工作条例.lean#L38) · [第 17 条 · 分句条件义务](条文补录601.lean#L118) · [第 18 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 期限余量](数值规则.lean#L66) · [第 21 条 · 制定文件](条文补录1601.lean#L77) · [第 22 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 23 条 · 办理要求中的列举方式核对](条文补录9001.lean#L41) · [第 24 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 25 条 · 义务](行为规范001.lean#L555) · [第 26 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L208) |
| [苏州市人民代表大会常务委员会关于执法检查的规定](原文/苏州市人民代表大会常务委员会关于执法检查的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [4](苏州市人民代表大会常务委员会关于执法检查的规定.lean#L85) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 6 条 · 义务](行为规范001.lean#L562) · [7](苏州市人民代表大会常务委员会关于执法检查的规定.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L566) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 11 条 · 及时办理](条文补录1201.lean#L117) · [第 12 条 · 主体许可行为](条文补录901.lean#L103) · [第 13 条 · 组织实施主体](条文补录2201.lean#L12) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L26) · [15](苏州市人民代表大会常务委员会关于执法检查的规定.lean#L39) · [第 16 条 · 列举情形之一](条文补录301.lean#L257) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 18 条 · 何时开始施行](条文补录001.lean#L221) |
| [苏州市优化营商环境条例](原文/苏州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03) | 63 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L278) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L573) · [第 5 条 · 义务](行为规范001.lean#L577) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 8 条 · 各级职责](条文补录701.lean#L53) · [第 9 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 13 条 · 公示公开要求](条文补录2401.lean#L24) · [第 14 条 · 期限余量](数值规则.lean#L79) · [15](苏州市优化营商环境条例.lean#L11) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 支持事项](条文补录1501.lean#L166) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 27 条 · 工作日数余量](条文补录001.lean#L234) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 29 条 · 并列三项任务](条文补录1101.lean#L195) · [第 30 条 · 并列义务](条文补录401.lean#L80) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 33 条 · 加强工作](条文补录1701.lean#L51) · [第 34 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 35 条 · 并列两项任务](条文补录1101.lean#L208) · [第 36 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 37 条 · 工作日数余量](条文补录001.lean#L249) · [38](苏州市优化营商环境条例.lean#L30) · [第 39 条 · 数量上限](条文补录101.lean#L73) · [第 40 条 · 义务](行为规范001.lean#L581) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 42 条 · 义务](行为规范001.lean#L585) · [第 43 条 · 义务](行为规范001.lean#L589) · [第 44 条 · 加强工作](条文补录1701.lean#L64) · [第 45 条 · 义务](行为规范001.lean#L593) · [第 46 条 · 义务](行为规范001.lean#L597) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 48 条 · 鼓励事项](条文补录1501.lean#L180) · [第 49 条 · 及时办理](条文补录1201.lean#L130) · [第 50 条 · 机构身份与应办事项记录](条文补录14806.lean#L10) · [第 51 条 · 鼓励事项](条文补录1501.lean#L194) · [第 52 条 · 组织实施主体](条文补录2201.lean#L25) · [第 53 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 54 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 55 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 56 条 · 并列三项任务](条文补录1101.lean#L221) · [第 57 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 58 条 · 义务](行为规范001.lean#L601) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 60 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 61 条 · 义务](行为规范001.lean#L605) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 63 条 · 何时开始施行](条文补录14202.lean#L56) |
| [苏州市低空经济促进条例](原文/苏州市低空经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 7 条 · 并列三项任务](条文补录1101.lean#L234) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 10 条 · 并列义务](条文补录401.lean#L93) · [第 11 条 · 义务](行为规范001.lean#L612) · [第 12 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 13 条 · 并列三项任务](条文补录1101.lean#L247) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L293) · [15](苏州市低空经济促进条例.lean#L11) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 17 条 · 推动职责核对](条文补录2801.lean#L52) · [第 18 条 · 鼓励事项](条文补录1501.lean#L208) · [第 19 条 · 义务](行为规范001.lean#L616) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 会同办理](条文补录1201.lean#L143) · [第 23 条 · 主体许可行为](条文补录901.lean#L116) · [第 24 条 · 义务](行为规范001.lean#L620) · [第 25 条 · 义务](行为规范001.lean#L624) · [第 26 条 · 义务](行为规范001.lean#L628) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 28 条 · 并列义务](条文补录401.lean#L106) · [第 29 条 · 阶段义务](条文补录501.lean#L41) · [第 30 条 · 公示公开要求](条文补录2401.lean#L37) · [第 31 条 · 义务](行为规范001.lean#L632) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 并列三项任务](条文补录1101.lean#L260) · [第 35 条 · 推动职责核对](条文补录2801.lean#L65) · [第 36 条 · 并列三项任务](条文补录1101.lean#L273) · [第 37 条 · 义务](行为规范001.lean#L636) · [第 38 条 · 支持事项](条文补录1501.lean#L222) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 40 条 · 义务](行为规范001.lean#L640) · [41](苏州市低空经济促进条例.lean#L26) · [第 42 条 · 义务](行为规范001.lean#L644) · [第 43 条 · 支持事项](条文补录1501.lean#L236) · [第 44 条 · 并列六项任务](条文补录1101.lean#L286) · [第 45 条 · 义务](行为规范001.lean#L648) · [第 46 条 · 并列两项任务](条文补录1101.lean#L299) · [第 47 条 · 并列两项任务](条文补录1101.lean#L312) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 49 条 · 鼓励事项](条文补录1501.lean#L250) · [第 50 条 · 条件许可行为](条文补录901.lean#L129) · [第 51 条 · 立即办理](条文补录1201.lean#L156) · [第 52 条 · 义务](行为规范001.lean#L652) · [第 53 条 · 并列主体的禁止行为](条文补录13101.lean#L11) · [第 54 条 · 条件许可行为](条文补录901.lean#L142) · [第 55 条 · 法律法规转致](条文补录1001.lean#L169) · [第 56 条 · 何时开始施行](条文补录001.lean#L264) |
| [苏州市住宅区物业管理条例](原文/苏州市住宅区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 分项义务](条文补录301.lean#L311) · [第 6 条 · 分项义务](条文补录301.lean#L335) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 9 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 11 条 · 数量下限](条文补录101.lean#L88) · [第 12 条 · 日数余量](条文补录001.lean#L277) · [第 13 条 · 日数余量](条文补录001.lean#L291) · [第 14 条 · 办理管理主体](条文补录2201.lean#L38) · [第 15 条 · 日数余量](条文补录001.lean#L305) · [第 16 条 · 日数余量](条文补录001.lean#L328) · [第 17 条 · 条件许可行为](条文补录901.lean#L155) · [第 18 条 · 分项义务](条文补录301.lean#L360) · [第 19 条 · 义务](行为规范001.lean#L659) · [第 20 条 · 组织职责核对](条文补录2801.lean#L78) · [第 21 条 · 办理管理主体](条文补录2201.lean#L51) · [第 22 条 · 日数余量](条文补录001.lean#L347) · [第 23 条 · 比例下限](条文补录101.lean#L100) · [第 24 条 · 主体许可行为](条文补录901.lean#L168) · [第 25 条 · 分项禁止](条文补录301.lean#L386) · [第 26 条 · 任一情形](条文补录001.lean#L368) · [第 27 条 · 阶段禁止](条文补录501.lean#L54) · [第 28 条 · 日数余量](条文补录001.lean#L385) · [第 29 条 · 列举情形之一](条文补录301.lean#L409) · [第 30 条 · 义务](行为规范001.lean#L663) · [第 31 条 · 制定编制主体](条文补录2201.lean#L64) · [第 32 条 · 阶段义务](条文补录501.lean#L67) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 34 条 · 义务](行为规范001.lean#L667) · [第 35 条 · 并列义务](条文补录401.lean#L119) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 37 条 · 条件义务](条文补录401.lean#L132) · [第 38 条 · 阶段义务](条文补录501.lean#L80) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 40 条 · 日数余量](条文补录001.lean#L400) · [第 41 条 · 日数余量](条文补录001.lean#L422) · [第 42 条 · 鼓励事项](条文补录1501.lean#L264) · [第 43 条 · 条件义务](条文补录401.lean#L145) · [第 44 条 · 主体许可行为](条文补录901.lean#L181) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 46 条 · 分项禁止](条文补录301.lean#L429) · [第 47 条 · 期限余量](数值规则.lean#L94) · [第 48 条 · 提前量](条文补录101.lean#L113) · [第 49 条 · 提前量](条文补录101.lean#L125) · [第 50 条 · 会同办理](条文补录1201.lean#L169) · [第 51 条 · 数量上限](条文补录101.lean#L139) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 53 条 · 条件义务](条文补录401.lean#L158) · [第 54 条 · 比例下限](条文补录101.lean#L153) · [第 55 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 56 条 · 条件义务](条文补录401.lean#L171) · [第 57 条 · 条件禁止](条文补录401.lean#L184) · [58](苏州市住宅区物业管理条例.lean#L11) · [第 59 条 · 日数余量](条文补录001.lean#L436) · [第 60 条 · 制定文件](条文补录1601.lean#L155) · [第 61 条 · 制定编制主体](条文补录2201.lean#L77) · [62](苏州市住宅区物业管理条例.lean#L29) · [第 63 条 · 业主参与及四分之三同意](条文补录201.lean#L40) · [第 64 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 65 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 66 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 67 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 68 条 · 并列行为核对](条文补录2301.lean#L54) · [第 69 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 70 条 · 数量上限](条文补录101.lean#L169) · [第 71 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 72 条 · 条件义务](条文补录401.lean#L197) · [第 73 条 · 阶段义务](条文补录501.lean#L93) · [第 74 条 · 禁止](行为规范001.lean#L671) · [第 75 条 · 分句条件义务](条文补录601.lean#L183) · [第 76 条 · 指定事件之后的办理记录](条文补录14803.lean#L10) · [第 77 条 · 法律法规转致](条文补录1001.lean#L182) · [第 78 条 · 条件义务](条文补录401.lean#L210) · [第 79 条 · 条件许可行为](条文补录901.lean#L194) · [第 80 条 · 罚款区间](条文补录001.lean#L459) · [第 81 条 · 罚款区间](条文补录001.lean#L474) · [第 82 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 84 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 85 条 · 数量下限](条文补录101.lean#L185) · [第 86 条 · 何时开始施行](条文补录14202.lean#L70) |
| [苏州市供水条例](原文/苏州市供水条例.md) | [法源](https://www.suzhou.gov.cn/szsrmzf/gbdfxfg/202101/beb8ccb375834edf8729e9df73e0b140.shtml) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L38) · [第 2 条 · 地域和事项](条文补录48101.lean#L66) · [第 3 条 · 并列原则核对](条文补录48101.lean#L94) · [第 4 条 · 纳入或列入事项](条文补录48101.lean#L118) · [第 5 条 · 直接负责事项](条文补录48101.lean#L141) · [第 6 条 · 加强工作力度核对](条文补录48101.lean#L168) · [第 7 条 · 工作措施与目标分列核对](条文补录48101.lean#L192) · [第 8 条 · 明确事项核对](条文补录48101.lean#L222) · [第 9 条 · 加强工作](条文补录48101.lean#L246) · [第 10 条 · 周期办理](条文补录48101.lean#L284) · [第 11 条 · 并列行为核对](条文补录48101.lean#L308) · [第 12 条 · 条件义务](条文补录48101.lean#L336) · [第 13 条 · 应为事项正反记录核对](条文补录48101.lean#L386) · [第 14 条 · 办理管理主体](条文补录48101.lean#L417) · [第 15 条 · 直接禁止行为](条文补录48101.lean#L442) · [第 16 条 · 鼓励事项](条文补录48101.lean#L466) · [第 17 条 · 加强工作](条文补录48101.lean#L259) · [第 18 条 · 并列两项任务](条文补录48101.lean#L492) · [第 19 条 · 建立与健全事项](条文补录48101.lean#L516) · [第 20 条 · 健全或完善事项](条文补录48101.lean#L540) · [第 21 条 · 清单义务适用](条文补录48101.lean#L565) · [第 22 条 · 事项与原文指定办理方](条文补录48101.lean#L589) · [第 23 条 · 条件义务](条文补录48101.lean#L349) · [24](苏州市供水条例.lean#L11) · [第 25 条 · 分句条件义务](条文补录48101.lean#L619) · [第 26 条 · 普遍禁止](条文补录48101.lean#L658) · [第 27 条 · 条件义务](条文补录48101.lean#L362) · [第 28 条 · 并列义务](条文补录48101.lean#L685) · [第 29 条 · 原则适用核对](条文补录48101.lean#L709) · [第 30 条 · 分句条件义务](条文补录48101.lean#L632) · [第 31 条 · 列举情形之一](条文补录48101.lean#L736) · [32](苏州市供水条例.lean#L46) · [第 33 条 · 提前量](条文补录48101.lean#L768) · [第 34 条 · 工作日数余量](条文补录48101.lean#L793) · [第 35 条 · 连续编号分项核对·列举禁令的行为命中](条文补录48101.lean#L818) · [第 36 条 · 阶段义务](条文补录48101.lean#L849) · [第 37 条 · 法律法规转致](条文补录48101.lean#L874) · [第 38 条 · 罚款区间](条文补录48101.lean#L899) · [第 39 条 · 罚款区间](条文补录48101.lean#L912) · [第 40 条 · 罚款区间](条文补录48101.lean#L926) · [第 41 条 · 罚款区间](条文补录48101.lean#L939) · [第 42 条 · 完整前件与适用依据分支](条文补录48101.lean#L962) · [第 43 条 · 术语与末尾属类同一对象核对](条文补录48101.lean#L989) · [第 44 条 · 何时开始施行](条文补录48101.lean#L1016) |
| [苏州市公共汽车客运管理条例](原文/苏州市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L455) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 促进职责核对](条文补录2801.lean#L91) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 8 条 · 制定编制主体](条文补录2201.lean#L90) · [9](苏州市公共汽车客运管理条例.lean#L11) · [第 10 条 · 并列原则核对](条文补录1401.lean#L130) · [第 11 条 · 结合情形核对](条文补录2701.lean#L12) · [12](苏州市公共汽车客运管理条例.lean#L29) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 14 条 · 机构身份与应办事项记录](条文补录14806.lean#L28) · [第 15 条 · 并列行为核对](条文补录2301.lean#L68) · [第 16 条 · 分项义务](条文补录301.lean#L473) · [第 17 条 · 义务](行为规范001.lean#L678) · [第 18 条 · 条件许可行为](条文补录901.lean#L207) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 20 条 · 数量上限](条文补录101.lean#L196) · [第 21 条 · 直接负责事项](条文补录801.lean#L101) · [第 22 条 · 机构身份与应办事项记录](条文补录14806.lean#L46) · [第 23 条 · 周期办理](条文补录1201.lean#L182) · [第 24 条 · 提前量](条文补录101.lean#L209) · [第 25 条 · 提前量](条文补录101.lean#L221) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 28 条 · 义务](行为规范001.lean#L682) · [第 29 条 · 并列行为核对](条文补录2301.lean#L82) · [第 30 条 · 任一情形](条文补录001.lean#L493) · [第 31 条 · 分项义务](条文补录301.lean#L492) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 34 条 · 分句条件义务](条文补录601.lean#L209) · [第 35 条 · 列举情形之一](条文补录301.lean#L515) · [第 36 条 · 清单义务适用](条文补录2001.lean#L27) · [第 37 条 · 制定编制主体](条文补录2201.lean#L103) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 40 条 · 加强工作](条文补录1701.lean#L129) · [第 41 条 · 周期办理](条文补录1201.lean#L195) · [第 42 条 · 分句条件义务](条文补录601.lean#L222) · [第 43 条 · 分项禁止](条文补录301.lean#L537) · [第 44 条 · 义务](行为规范001.lean#L686) · [第 45 条 · 健全或完善事项](条文补录1601.lean#L168) · [第 46 条 · 普遍禁止](条文补录701.lean#L66) · [第 47 条 · 鼓励事项](条文补录1501.lean#L278) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 50 条 · 义务](行为规范001.lean#L690) · [第 51 条 · 日数余量](条文补录001.lean#L510) · [第 52 条 · 法律法规转致](条文补录1001.lean#L208) · [第 53 条 · 罚款区间](条文补录001.lean#L523) · [第 54 条 · 罚款区间](数值规则.lean#L107) · [第 55 条 · 罚款区间](条文补录001.lean#L536) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 57 条 · 何时开始施行](条文补录001.lean#L549) |
| [苏州市公路条例](原文/苏州市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L562) · [第 3 条 · 义务](行为规范001.lean#L697) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 制定文件](条文补录1601.lean#L181) · [6](苏州市公路条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L223) · [第 8 条 · 标准规范核对](条文补录1401.lean#L143) · [第 9 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 10 条 · 条件禁止](条文补录401.lean#L236) · [第 11 条 · 直接负责事项](条文补录801.lean#L116) · [第 12 条 · 制定文件](条文补录1601.lean#L194) · [第 13 条 · 加强工作](条文补录1701.lean#L142) · [第 14 条 · 条件义务](条文补录401.lean#L249) · [第 15 条 · 并列两项任务](条文补录1101.lean#L325) · [第 16 条 · 条件义务](条文补录401.lean#L262) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 18 条 · 办理管理主体](条文补录2201.lean#L116) · [第 19 条 · 数量下限](条文补录101.lean#L233) · [第 20 条 · 阶段义务](条文补录501.lean#L106) · [第 21 条 · 条件义务](条文补录401.lean#L275) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 分句条件义务](条文补录601.lean#L235) · [第 24 条 · 规定要求核对](条文补录1401.lean#L156) · [第 25 条 · 阶段义务](条文补录501.lean#L119) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 27 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 28 条 · 直接禁止行为](条文补录14808.lean#L13) · [第 29 条 · 及时办理](条文补录1201.lean#L208) · [30](苏州市公路条例.lean#L28) · [第 31 条 · 规定要求核对](条文补录1401.lean#L169) · [第 32 条 · 两项禁止](条文补录601.lean#L248) · [第 33 条 · 条件义务](条文补录401.lean#L301) · [第 34 条 · 义务](行为规范001.lean#L701) · [第 35 条 · 义务](行为规范001.lean#L705) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 37 条 · 条件许可行为](条文补录901.lean#L220) · [第 38 条 · 罚款区间](条文补录001.lean#L562) · [第 39 条 · 罚款区间](条文补录001.lean#L575) · [第 40 条 · 罚款区间](数值规则.lean#L120) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 43 条 · 何时开始施行](条文补录14202.lean#L84) |
| [苏州市养犬管理条例](原文/苏州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634) | 42 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 各级职责](条文补录701.lean#L79) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L712) · [第 8 条 · 鼓励事项](条文补录1501.lean#L292) · [第 9 条 · 并列义务](条文补录401.lean#L314) · [第 10 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 11 条 · 社会公开](条文补录1201.lean#L221) · [第 12 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 13 条 · 禁止](行为规范001.lean#L716) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 16 条 · 期限余量](数值规则.lean#L133) · [第 17 条 · 日数余量](条文补录001.lean#L589) · [第 18 条 · 义务](行为规范001.lean#L720) · [第 19 条 · 及时办理](条文补录1201.lean#L234) · [第 20 条 · 分项义务](条文补录301.lean#L580) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 22 条 · 条件义务](条文补录401.lean#L327) · [第 23 条 · 日数余量](条文补录001.lean#L606) · [第 24 条 · 条件义务](条文补录401.lean#L340) · [第 25 条 · 并列义务](条文补录401.lean#L353) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 27 条 · 日数余量](条文补录001.lean#L622) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 30 条 · 法律法规转致](条文补录1001.lean#L247) · [第 31 条 · 罚款区间](条文补录001.lean#L636) · [第 32 条 · 罚款区间](条文补录001.lean#L649) · [第 33 条 · 罚款区间](条文补录001.lean#L663) · [第 34 条 · 罚款区间](条文补录001.lean#L676) · [第 35 条 · 罚款区间](条文补录001.lean#L689) · [第 36 条 · 罚款区间](条文补录001.lean#L707) · [第 37 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 38 条 · 罚款区间](条文补录001.lean#L720) · [39](苏州市养犬管理条例.lean#L11) · [第 40 条 · 首项核对列明范围](条文补录17501.lean#L33) · [41](苏州市养犬管理条例.lean#L30) · [第 42 条 · 何时开始施行](条文补录14202.lean#L98) |
| [苏州市内河交通安全管理条例](原文/苏州市内河交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 3 条 · 并列两项任务](条文补录1101.lean#L338) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 7 条 · 及时办理](条文补录1201.lean#L260) · [第 8 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 9 条 · 义务](行为规范001.lean#L727) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 12 条 · 主体许可行为](条文补录901.lean#L233) · [13](苏州市内河交通安全管理条例.lean#L11) · [第 14 条 · 禁止行为](条文补录001.lean#L735) · [第 15 条 · 义务](行为规范001.lean#L731) · [第 16 条 · 并列义务](条文补录401.lean#L366) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 19 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 20 条 · 并列义务](条文补录401.lean#L379) · [第 21 条 · 组织实施主体](条文补录2201.lean#L129) · [第 22 条 · 义务](行为规范001.lean#L735) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L739) · [第 25 条 · 分项义务](条文补录301.lean#L602) · [第 26 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [27](苏州市内河交通安全管理条例.lean#L34) · [第 28 条 · 清单义务适用](条文补录2001.lean#L41) · [第 29 条 · 分句条件禁止](条文补录601.lean#L274) · [第 30 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 32 条 · 义务](行为规范001.lean#L743) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 34 条 · 并列六项任务](条文补录1101.lean#L351) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 36 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 37 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L30) · [第 38 条 · 条件许可行为](条文补录901.lean#L246) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 41 条 · 罚款区间](条文补录001.lean#L755) · [第 42 条 · 罚款区间](条文补录001.lean#L768) · [第 43 条 · 罚款区间](数值规则.lean#L146) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 45 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 46 条 · 何时开始施行](条文补录14202.lean#L112) |
| [苏州市出租房屋居住安全管理条例](原文/苏州市出租房屋居住安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f) | 31 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](苏州市出租房屋居住安全管理条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 7 条 · 及时办理](条文补录1201.lean#L273) · [第 8 条 · 义务](行为规范001.lean#L750) · [第 9 条 · 阶段义务](条文补录501.lean#L145) · [第 10 条 · 任一情形](条文补录001.lean#L786) · [第 11 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 12 条 · 数量上限](条文补录101.lean#L248) · [第 13 条 · 并列义务](条文补录401.lean#L392) · [第 14 条 · 日数余量](条文补录001.lean#L805) · [第 15 条 · 未满周岁](条文补录101.lean#L260) · [第 16 条 · 分句条件义务](条文补录601.lean#L287) · [第 17 条 · 分句条件禁止](条文补录601.lean#L300) · [第 18 条 · 通知告知要求](条文补录2401.lean#L50) · [第 19 条 · 两项禁止](条文补录601.lean#L313) · [第 20 条 · 条件义务](条文补录401.lean#L405) · [第 21 条 · 两项禁止](条文补录601.lean#L326) · [第 22 条 · 分句条件义务](条文补录601.lean#L339) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 24 条 · 法律法规转致](条文补录1001.lean#L273) · [第 25 条 · 罚款区间](条文补录001.lean#L818) · [第 26 条 · 罚款区间](条文补录001.lean#L833) · [27](苏州市出租房屋居住安全管理条例.lean#L30) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L161) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 31 条 · 何时开始施行](条文补录14202.lean#L126) |
| [苏州市制定地方性法规条例](原文/苏州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 9 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 10 条 · 推动职责核对](条文补录2801.lean#L130) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 12 条 · 法律转致](条文补录1001.lean#L299) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 14 条 · 可选行为记录](条文补录9901.lean#L31) · [第 15 条 · 协调关系核对](条文补录2701.lean#L25) · [第 16 条 · 分句条件义务](条文补录601.lean#L352) · [第 17 条 · 公示公开要求](条文补录2401.lean#L63) · [第 18 条 · 日数余量](条文补录001.lean#L847) · [第 19 条 · 会同职责核对](条文补录2801.lean#L143) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L757) · [第 22 条 · 分句条件义务](条文补录601.lean#L365) · [第 23 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 24 条 · 明示办理机关与程序步骤](条文补录29201.lean#L8) · [第 25 条 · 办理程度核对](条文补录2501.lean#L39) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 27 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 28 条 · 条件许可行为](条文补录901.lean#L259) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 32 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 33 条 · 过半数](条文补录101.lean#L283) · [第 34 条 · 条件许可行为](条文补录901.lean#L272) · [第 35 条 · 条件义务](条文补录401.lean#L418) · [36](苏州市制定地方性法规条例.lean#L11) · [第 37 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 39 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 40 条 · 派员职责核对](条文补录2801.lean#L156) · [第 41 条 · 邀请职责核对](条文补录2801.lean#L169) · [第 42 条 · 条件义务](条文补录401.lean#L431) · [第 43 条 · 数量下限](条文补录101.lean#L296) · [第 44 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 45 条 · 义务](行为规范001.lean#L761) · [第 46 条 · 条件义务](条文补录401.lean#L444) · [第 47 条 · 决定审批主体](条文补录2201.lean#L142) · [第 48 条 · 过半数](条文补录101.lean#L308) · [第 49 条 · 可选决策程序](条文补录3101.lean#L82) · [第 50 条 · 可选办理方式](条文补录3101.lean#L96) · [第 51 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 52 条 · 期限余量](数值规则.lean#L174) · [第 53 条 · 日数余量](条文补录001.lean#L863) · [第 54 条 · 日数余量](条文补录001.lean#L876) · [55](苏州市制定地方性法规条例.lean#L30) · [第 56 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 57 条 · 日数余量](条文补录001.lean#L891) · [第 58 条 · 日数余量](条文补录001.lean#L907) · [第 59 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 60 条 · 报告报送要求](条文补录2401.lean#L76) · [第 61 条 · 阶段义务](条文补录501.lean#L158) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 63 条 · 义务](行为规范001.lean#L765) · [第 64 条 · 条件义务](条文补录401.lean#L457) · [第 65 条 · 条件义务](条文补录401.lean#L470) · [第 66 条 · 义务](行为规范001.lean#L769) · [第 67 条 · 及时办理](条文补录1201.lean#L286) · [第 68 条 · 义务](行为规范001.lean#L773) · [第 69 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 70 条 · 可选行为记录](条文补录9901.lean#L50) · [第 71 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 72 条 · 何时开始施行](条文补录14202.lean#L140) |
| [苏州市古城墙保护条例](原文/苏州市古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范001.lean#L780) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 分项义务](条文补录301.lean#L622) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 9 条 · 任一情形](条文补录001.lean#L922) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L784) · [第 12 条 · 禁止行为](条文补录001.lean#L941) · [第 13 条 · 阶段义务](条文补录501.lean#L171) · [14](苏州市古城墙保护条例.lean#L11) · [15](苏州市古城墙保护条例.lean#L32) · [第 16 条 · 工作日数余量](条文补录001.lean#L962) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L788) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 20 条 · 义务](行为规范001.lean#L792) · [第 21 条 · 法律法规转致](条文补录1001.lean#L312) · [第 22 条 · 罚款区间](数值规则.lean#L187) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 25 条 · 何时开始施行](条文补录14202.lean#L154) |
| [苏州市古建筑保护条例](原文/苏州市古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L68) · [3](苏州市古建筑保护条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L799) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 7 条 · 阶段义务](条文补录501.lean#L184) · [第 8 条 · 分项义务](条文补录301.lean#L644) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 10 条 · 会同办理](条文补录1201.lean#L299) · [第 11 条 · 分句条件义务](条文补录601.lean#L378) · [第 12 条 · 立即办理](条文补录1201.lean#L312) · [13](苏州市古建筑保护条例.lean#L34) · [第 14 条 · 分句条件义务](条文补录601.lean#L391) · [第 15 条 · 条件义务](条文补录401.lean#L483) · [第 16 条 · 及时办理](条文补录1201.lean#L325) · [第 17 条 · 义务](行为规范001.lean#L803) · [第 18 条 · 鼓励事项](条文补录1501.lean#L306) · [第 19 条 · 罚款区间](数值规则.lean#L201) · [第 20 条 · 任一情形](条文补录001.lean#L977) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 23 条 · 何时开始施行](条文补录14202.lean#L168) |
| [苏州市古村落保护条例](原文/苏州市古村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 全部条件](条文补录001.lean#L994) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 6 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 7 条 · 清单职责适用](条文补录2001.lean#L55) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 9 条 · 清单义务适用](条文补录2001.lean#L69) · [10](苏州市古村落保护条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L810) · [第 12 条 · 清单义务适用](条文补录2001.lean#L83) · [第 13 条 · 分句条件义务](条文补录601.lean#L404) · [第 14 条 · 期限余量](数值规则.lean#L218) · [第 15 条 · 规划方案核对](条文补录1401.lean#L195) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [17](苏州市古村落保护条例.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L814) · [第 19 条 · 并列义务](条文补录401.lean#L496) · [第 20 条 · 主体许可行为](条文补录901.lean#L285) · [第 21 条 · 义务](行为规范001.lean#L818) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 23 条 · 主体许可行为](条文补录901.lean#L298) · [第 24 条 · 事后授权分支核对](条文补录3701.lean#L138) · [第 25 条 · 义务](行为规范001.lean#L822) · [第 26 条 · 义务](行为规范001.lean#L826) · [第 27 条 · 可选行为记录](条文补录9901.lean#L69) · [第 28 条 · 义务](行为规范001.lean#L830) · [第 29 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 30 条 · 逐年办理](条文补录1201.lean#L338) · [第 31 条 · 任一情形](条文补录001.lean#L1012) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 34 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) |
| [苏州市古树名木保护管理条例](原文/苏州市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L662) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 阶段义务](条文补录501.lean#L197) · [第 8 条 · 期限余量](数值规则.lean#L231) · [9](苏州市古树名木保护管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L837) · [11](苏州市古树名木保护管理条例.lean#L29) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 13 条 · 日数余量](条文补录001.lean#L1030) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 15 条 · 禁止行为](条文补录001.lean#L1045) · [第 16 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 17 条 · 罚款区间](条文补录001.lean#L1064) · [第 18 条 · 制定编制主体](条文补录2201.lean#L155) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 20 条 · 何时开始施行](条文补录14202.lean#L182) |
| [苏州市地名管理条例](原文/苏州市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L678) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 5 条 · 决定审批主体](条文补录2201.lean#L168) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L509) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 10 条 · 日数余量](条文补录001.lean#L1082) · [11](苏州市地名管理条例.lean#L11) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 13 条 · 条件义务](条文补录401.lean#L522) · [第 14 条 · 期限余量](数值规则.lean#L246) · [15](苏州市地名管理条例.lean#L62) · [16](苏州市地名管理条例.lean#L34) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 18 条 · 条件许可行为](条文补录901.lean#L311) · [第 19 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 20 条 · 并列义务](条文补录401.lean#L535) · [第 21 条 · 日数余量](条文补录001.lean#L1101) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 23 条 · 任一情形](条文补录001.lean#L1115) · [第 24 条 · 义务](行为规范001.lean#L844) · [第 25 条 · 义务](行为规范001.lean#L848) · [第 26 条 · 义务](行为规范001.lean#L852) · [第 27 条 · 义务](行为规范001.lean#L856) · [第 28 条 · 加强工作](条文补录1701.lean#L155) · [第 29 条 · 并列义务](条文补录401.lean#L548) · [第 30 条 · 义务](行为规范001.lean#L860) · [第 31 条 · 条件义务](条文补录401.lean#L561) · [第 32 条 · 条件义务](条文补录401.lean#L574) · [第 33 条 · 法律法规转致](条文补录1001.lean#L377) · [第 34 条 · 罚款区间](条文补录001.lean#L1132) · [第 35 条 · 罚款区间](条文补录001.lean#L1145) · [第 36 条 · 罚款区间](条文补录001.lean#L1158) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 38 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 39 条 · 何时开始施行](条文补录14202.lean#L196) |
| [苏州市城市市容和环境卫生管理条例](原文/苏州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 公告发布主体](条文补录2201.lean#L181) · [3](苏州市城市市容和环境卫生管理条例.lean#L55) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 各级职责](条文补录701.lean#L105) · [第 7 条 · 普遍义务](条文补录701.lean#L118) · [第 8 条 · 义务](行为规范001.lean#L867) · [第 9 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L210) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [17](苏州市城市市容和环境卫生管理条例.lean#L11) · [第 18 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 19 条 · 鼓励事项](条文补录1501.lean#L320) · [第 20 条 · 立即办理](条文补录1201.lean#L351) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 22 条 · 义务](行为规范001.lean#L871) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 24 条 · 两项义务分句核对](条文补录4901.lean#L46) · [25](苏州市城市市容和环境卫生管理条例.lean#L29) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 27 条 · 条件义务](条文补录401.lean#L587) · [第 28 条 · 鼓励事项](条文补录1501.lean#L334) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 30 条 · 义务](行为规范001.lean#L875) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 32 条 · 禁止行为](条文补录001.lean#L1171) · [第 33 条 · 政策表述与资格](条文补录1901.lean#L349) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 35 条 · 普遍禁止](条文补录701.lean#L131) · [第 36 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 38 条 · 及时办理](条文补录1201.lean#L377) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 40 条 · 加强工作](条文补录1701.lean#L181) · [第 41 条 · 义务](行为规范001.lean#L879) · [第 42 条 · 义务](行为规范001.lean#L883) · [第 43 条 · 办理管理主体](条文补录2201.lean#L194) · [第 44 条 · 义务](行为规范001.lean#L887) · [第 45 条 · 法律法规转致](条文补录1001.lean#L403) · [第 46 条 · 罚款区间](条文补录001.lean#L1190) · [第 47 条 · 罚款区间](数值规则.lean#L259) · [第 48 条 · 罚款区间](条文补录001.lean#L1203) · [第 49 条 · 任一情形](条文补录001.lean#L1216) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 51 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 52 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 53 条 · 何时开始施行](条文补录001.lean#L1231) |
| [苏州市城市更新条例](原文/苏州市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L694) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 4 条 · 加强工作](条文补录1701.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 7 条 · 鼓励事项](条文补录1501.lean#L348) · [第 8 条 · 支持事项](条文补录1501.lean#L362) · [第 9 条 · 义务](行为规范001.lean#L894) · [第 10 条 · 组织职责核对](条文补录2801.lean#L182) · [第 11 条 · 义务](行为规范001.lean#L898) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L902) · [第 14 条 · 义务](行为规范001.lean#L906) · [第 15 条 · 分项义务](条文补录301.lean#L719) · [第 16 条 · 阶段义务](条文补录501.lean#L223) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 19 条 · 并列三项任务](条文补录1101.lean#L364) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 25 条 · 会同职责核对](条文补录2801.lean#L208) · [第 26 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 27 条 · 义务](行为规范001.lean#L910) · [28](苏州市城市更新条例.lean#L11) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 30 条 · 条件义务](条文补录401.lean#L600) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 32 条 · 鼓励事项](条文补录1501.lean#L376) · [第 33 条 · 鼓励事项](条文补录1501.lean#L390) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [35](苏州市城市更新条例.lean#L27) · [36](苏州市城市更新条例.lean#L57) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 38 条 · 规划方案核对](条文补录1401.lean#L208) · [第 39 条 · 并列两项任务](条文补录1101.lean#L377) · [第 40 条 · 可选手段及所属事项核对](条文补录9001.lean#L56) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 44 条 · 加强工作](条文补录1701.lean#L207) · [第 45 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 46 条 · 办理程度核对](条文补录2501.lean#L91) · [第 47 条 · 法律法规转致](条文补录1001.lean#L429) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 49 条 · 何时开始施行](条文补录001.lean#L1244) |
| [苏州市城市绿化条例](原文/苏州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e) | 42 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 办理程度核对](条文补录2501.lean#L104) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 12 条 · 办理程度核对](条文补录2501.lean#L117) · [第 13 条 · 并列时效核对](条文补录2301.lean#L96) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 15 条 · 阶段义务](条文补录501.lean#L236) · [16](苏州市城市绿化条例.lean#L11) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 18 条 · 义务](行为规范001.lean#L917) · [第 19 条 · 阶段义务](条文补录501.lean#L249) · [第 20 条 · 规定要求核对](条文补录1401.lean#L221) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 22 条 · 明确事项核对](条文补录3001.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L613) · [第 24 条 · 分句条件义务](条文补录601.lean#L469) · [第 25 条 · 数量上限](条文补录101.lean#L321) · [第 26 条 · 义务](行为规范001.lean#L921) · [第 27 条 · 办理管理主体](条文补录2201.lean#L207) · [第 28 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 29 条 · 工作日数余量](条文补录001.lean#L1257) · [第 30 条 · 数量上限](条文补录101.lean#L335) · [第 31 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [第 32 条 · 事前履责分支核对](条文补录3701.lean#L222) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 34 条 · 义务](行为规范001.lean#L925) · [第 35 条 · 义务](行为规范001.lean#L929) · [第 36 条 · 责任转致核对](条文补录3301.lean#L82) · [37](苏州市城市绿化条例.lean#L31) · [第 38 条 · 罚款区间](条文补录001.lean#L1280) · [第 39 条 · 罚款区间](数值规则.lean#L272) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 41 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 42 条 · 何时开始施行](条文补录14202.lean#L210) |
| [苏州市基层法治建设条例](原文/苏州市基层法治建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 法律法规转致](条文补录1001.lean#L468) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L298) · [第 5 条 · 分项义务](条文补录301.lean#L748) · [第 6 条 · 办理程度核对](条文补录2501.lean#L130) · [7](苏州市基层法治建设条例.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L626) · [第 9 条 · 并列原则核对](条文补录1401.lean#L234) · [第 10 条 · 并列行为核对](条文补录2301.lean#L110) · [第 11 条 · 条件禁止](条文补录401.lean#L639) · [12](苏州市基层法治建设条例.lean#L27) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 14 条 · 按项核对择一事由](条文补录9301.lean#L114) · [第 15 条 · 义务](行为规范001.lean#L936) · [第 16 条 · 公示公开要求](条文补录2401.lean#L89) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 18 条 · 并列义务](条文补录401.lean#L652) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 21 条 · 指导职责核对](条文补录2801.lean#L221) · [第 22 条 · 推进职责核对](条文补录2801.lean#L234) · [第 23 条 · 鼓励事项](条文补录1501.lean#L404) · [第 24 条 · 并列两项任务](条文补录1101.lean#L390) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L311) · [第 26 条 · 阶段义务](条文补录501.lean#L262) · [第 27 条 · 并列义务](条文补录401.lean#L665) · [第 28 条 · 并列两项任务](条文补录1101.lean#L403) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L324) · [第 31 条 · 义务](行为规范001.lean#L940) · [第 32 条 · 加强工作](条文补录1701.lean#L220) · [第 33 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 34 条 · 推动职责核对](条文补录2801.lean#L247) · [第 35 条 · 支持事项](条文补录1501.lean#L418) · [第 36 条 · 鼓励事项](条文补录1501.lean#L432) · [第 37 条 · 健全或完善事项](条文补录1601.lean#L337) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 39 条 · 并列三项任务](条文补录1101.lean#L416) · [第 40 条 · 明示途径核对](条文补录2701.lean#L51) · [第 41 条 · 并列三项任务](条文补录1101.lean#L429) · [第 42 条 · 何时开始施行](条文补录001.lean#L1294) |
| [苏州市大运河文化保护传承利用条例](原文/苏州市大运河文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L233) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列三项任务](条文补录1101.lean#L442) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L947) · [第 12 条 · 义务](行为规范001.lean#L951) · [第 13 条 · 义务](行为规范001.lean#L955) · [第 14 条 · 义务](行为规范001.lean#L959) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [17](苏州市大运河文化保护传承利用条例.lean#L53) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 19 条 · 并列三项任务](条文补录1101.lean#L455) · [第 20 条 · 期限余量](数值规则.lean#L285) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L168) · [22](苏州市大运河文化保护传承利用条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L963) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 规划方案核对](条文补录1401.lean#L247) · [第 26 条 · 并列三项任务](条文补录1101.lean#L468) · [第 27 条 · 加强工作](条文补录1701.lean#L246) · [第 28 条 · 层级履行核对](条文补录4701.lean#L73) · [第 29 条 · 并列两项任务](条文补录1101.lean#L481) · [第 30 条 · 加强工作](条文补录1701.lean#L259) · [第 31 条 · 并列四项任务](条文补录1101.lean#L494) · [第 32 条 · 并列两项任务](条文补录1101.lean#L507) · [第 33 条 · 加强工作](条文补录1701.lean#L272) · [第 34 条 · 组织开展职责核对](条文补录2801.lean#L260) · [第 35 条 · 鼓励事项](条文补录1501.lean#L446) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 37 条 · 法律法规转致](条文补录1001.lean#L481) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L236) · [第 39 条 · 罚款区间](条文补录001.lean#L1307) · [40](苏州市大运河文化保护传承利用条例.lean#L26) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 42 条 · 何时开始施行](条文补录14202.lean#L224) |
| [苏州市太湖生态岛条例](原文/苏州市太湖生态岛条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 4 条 · 义务](行为规范001.lean#L19) · [第 5 条 · 活动期间的办理记录](条文补录13601.lean#L26) · [第 6 条 · 并列依据核对](条文补录2301.lean#L124) · [第 7 条 · 规划方案核对](条文补录1401.lean#L260) · [8](苏州市太湖生态岛条例.lean#L11) · [第 9 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 10 条 · 转引依据与办理记录](条文补录15001.lean#L10) · [11](苏州市太湖生态岛条例.lean#L32) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 16 条 · 条件义务](条文补录401.lean#L678) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 18 条 · 结合情形核对](条文补录2701.lean#L64) · [第 19 条 · 组织活动](条文补录1701.lean#L285) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 23 条 · 并列行为核对](条文补录2301.lean#L138) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 25 条 · 并列义务](条文补录401.lean#L691) · [第 26 条 · 主体许可行为](条文补录901.lean#L324) · [第 27 条 · 义务](行为规范001.lean#L23) · [第 28 条 · 加强工作](条文补录1701.lean#L298) · [第 29 条 · 并列两项任务](条文补录1101.lean#L520) · [第 30 条 · 法律法规转致](条文补录1001.lean#L507) · [第 31 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 35 条 · 何时开始施行](条文补录14202.lean#L238) |
| [苏州市妇女权益保障条例](原文/苏州市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [2](苏州市妇女权益保障条例.lean#L57) · [第 3 条 · 并列行为核对](条文补录2301.lean#L152) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 6 条 · 村居委员会职责](条文补录701.lean#L144) · [第 7 条 · 并列义务](条文补录401.lean#L704) · [第 8 条 · 鼓励事项](条文补录1501.lean#L460) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 10 条 · 义务](行为规范001.lean#L30) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 13 条 · 适应关系核对](条文补录2701.lean#L90) · [第 14 条 · 阶段义务](条文补录501.lean#L275) · [第 15 条 · 义务](行为规范001.lean#L34) · [第 16 条 · 禁止](行为规范001.lean#L38) · [第 17 条 · 数量上限](条文补录101.lean#L349) · [18](苏州市妇女权益保障条例.lean#L11) · [第 19 条 · 条件许可行为](条文补录901.lean#L337) · [第 20 条 · 明示途径核对](条文补录2701.lean#L103) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 22 条 · 义务](行为规范001.lean#L42) · [第 23 条 · 开展活动](条文补录1701.lean#L311) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 25 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 26 条 · 并列两项任务](条文补录1101.lean#L533) · [第 27 条 · 可选办理方式](条文补录3101.lean#L166) · [第 28 条 · 义务](行为规范001.lean#L46) · [第 29 条 · 及时办理](条文补录1201.lean#L416) · [第 30 条 · 阶段义务](条文补录501.lean#L288) · [第 31 条 · 明示途径核对](条文补录2701.lean#L116) · [第 32 条 · 明示途径核对](条文补录2701.lean#L129) · [第 33 条 · 分句条件义务](条文补录601.lean#L495) · [第 34 条 · 鼓励事项](条文补录1501.lean#L474) · [35](苏州市妇女权益保障条例.lean#L26) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 38 条 · 条件义务](条文补录401.lean#L717) · [第 39 条 · 法律法规转致](条文补录1001.lean#L533) · [第 40 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 41 条 · 公示公开要求](条文补录2401.lean#L102) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 43 条 · 何时开始施行](条文补录14202.lean#L252) |
| [苏州市安全生产条例](原文/苏州市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 4 条 · 并列两项任务](条文补录1101.lean#L546) · [第 5 条 · 各级职责](条文补录701.lean#L157) · [6](苏州市安全生产条例.lean#L11) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 8 条 · 及时办理](条文补录1201.lean#L429) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 10 条 · 各级职责](条文补录701.lean#L170) · [第 11 条 · 主体许可行为](条文补录901.lean#L350) · [第 12 条 · 义务](行为规范001.lean#L970) · [第 13 条 · 义务](行为规范001.lean#L974) · [第 14 条 · 义务](行为规范001.lean#L978) · [第 15 条 · 条件禁止](条文补录401.lean#L730) · [第 16 条 · 工作措施与目标分列核对](条文补录14807.lean#L12) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 19 条 · 义务](行为规范001.lean#L982) · [第 20 条 · 义务](行为规范001.lean#L986) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 22 条 · 义务](行为规范001.lean#L990) · [第 23 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 24 条 · 条件义务](条文补录401.lean#L743) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 26 条 · 禁止行为](条文补录001.lean#L1320) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 28 条 · 并列两项任务](条文补录1101.lean#L559) · [第 29 条 · 分项义务](条文补录301.lean#L771) · [第 30 条 · 并列两项任务](条文补录1101.lean#L572) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 32 条 · 鼓励事项](条文补录1501.lean#L488) · [第 33 条 · 统筹推进职责核对](条文补录2801.lean#L286) · [第 34 条 · 任一情形](条文补录001.lean#L1337) · [第 35 条 · 义务](行为规范001.lean#L994) · [第 36 条 · 并列三项任务](条文补录1101.lean#L585) · [第 37 条 · 条件义务](条文补录401.lean#L756) · [第 38 条 · 并列两项任务](条文补录1101.lean#L598) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L389) · [第 40 条 · 加强工作](条文补录1701.lean#L324) · [第 41 条 · 义务](行为规范001.lean#L998) · [第 42 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 43 条 · 阶段义务](条文补录501.lean#L301) · [第 44 条 · 工作日数余量](条文补录001.lean#L1355) · [45](苏州市安全生产条例.lean#L36) · [第 46 条 · 法律法规转致](条文补录1001.lean#L559) · [第 47 条 · 罚款区间](数值规则.lean#L300) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 50 条 · 何时开始施行](条文补录001.lean#L1378) |
| [苏州市实施《中华人民共和国文物保护法》办法](原文/苏州市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 职责分工事项](条文补录801.lean#L221) · [第 3 条 · 义务](行为规范001.lean#L1005) · [第 4 条 · 义务](行为规范001.lean#L1009) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 6 条 · 事后履责分支核对](条文补录3701.lean#L250) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L117) · [8](苏州市实施《中华人民共和国文物保护法》办法.lean#L11) · [第 9 条 · 期限余量](数值规则.lean#L313) · [第 10 条 · 条件义务](条文补录401.lean#L769) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 12 条 · 并列行为核对](条文补录2301.lean#L166) · [第 13 条 · 并列行为核对](条文补录2301.lean#L180) · [第 14 条 · 日数余量](条文补录001.lean#L1391) · [第 15 条 · 阶段义务](条文补录501.lean#L314) · [第 16 条 · 登记备案要求](条文补录2401.lean#L115) · [第 17 条 · 义务](行为规范001.lean#L1013) · [第 18 条 · 义务](行为规范001.lean#L1017) · [第 19 条 · 条件义务](条文补录401.lean#L782) · [20](苏州市实施《中华人民共和国文物保护法》办法.lean#L27) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 22 条 · 另有规定分支的适用入口](条文补录30501.lean#L8) · [第 23 条 · 如实提供](条文补录1201.lean#L455) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 26 条 · 罚款区间](条文补录001.lean#L1406) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 28 条 · 指定主体实际经办的核对](条文补录14203.lean#L27) |
| [苏州市客运出租汽车管理条例](原文/苏州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L792) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L337) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 7 条 · 鼓励事项](条文补录1501.lean#L502) · [第 8 条 · 鼓励事项](条文补录1501.lean#L516) · [第 9 条 · 义务](行为规范001.lean#L1024) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L534) · [11](苏州市客运出租汽车管理条例.lean#L11) · [第 12 条 · 任一情形](条文补录001.lean#L1419) · [第 13 条 · 分项义务](条文补录301.lean#L809) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 15 条 · 分项义务](条文补录301.lean#L829) · [第 16 条 · 全部条件](条文补录001.lean#L1436) · [第 17 条 · 提前量](条文补录101.lean#L361) · [第 18 条 · 条件义务](条文补录401.lean#L795) · [第 19 条 · 鼓励事项](条文补录1501.lean#L530) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L48) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L68) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L227) · [第 24 条 · 分项义务](条文补录301.lean#L849) · [第 25 条 · 任一情形](条文补录001.lean#L1455) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 27 条 · 义务](行为规范001.lean#L1028) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L1032) · [第 30 条 · 支持事项](条文补录1501.lean#L544) · [第 31 条 · 阶段义务](条文补录501.lean#L327) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 33 条 · 义务](行为规范001.lean#L1036) · [第 34 条 · 义务](行为规范001.lean#L1040) · [35](苏州市客运出租汽车管理条例.lean#L28) · [第 36 条 · 阶段义务](条文补录501.lean#L340) · [第 37 条 · 法律法规转致](条文补录1001.lean#L598) · [第 38 条 · 限期指令核对](条文补录2601.lean#L26) · [第 39 条 · 限期指令核对](条文补录2601.lean#L40) · [第 40 条 · 罚款区间](数值规则.lean#L330) · [第 41 条 · 罚款区间](条文补录001.lean#L1471) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 44 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 45 条 · 何时开始施行](条文补录001.lean#L1484) |
| [苏州市居家养老服务条例](原文/苏州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L871) · [3](苏州市居家养老服务条例.lean#L11) · [第 4 条 · 两项措施逐项核对](条文补录10401.lean#L145) · [第 5 条 · 数量下限](条文补录101.lean#L373) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 7 条 · 分项义务](条文补录301.lean#L887) · [8](苏州市居家养老服务条例.lean#L28) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 10 条 · 主体许可行为](条文补录901.lean#L363) · [第 11 条 · 义务](行为规范001.lean#L1047) · [第 12 条 · 条件义务](条文补录401.lean#L808) · [第 13 条 · 条件义务](条文补录401.lean#L821) · [第 14 条 · 义务](行为规范001.lean#L1051) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 16 条 · 义务](行为规范001.lean#L1055) · [第 17 条 · 义务](行为规范001.lean#L1059) · [第 18 条 · 义务](行为规范001.lean#L1063) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 20 条 · 义务](行为规范001.lean#L1067) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L415) · [第 22 条 · 义务](行为规范001.lean#L1071) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 24 条 · 罚款区间](条文补录001.lean#L1497) · [第 25 条 · 罚款区间](数值规则.lean#L343) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 27 条 · 义务](行为规范001.lean#L1075) · [第 28 条 · 何时开始施行](条文补录14202.lean#L266) |
| [苏州市市政设施管理条例](原文/苏州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L908) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 4 条 · 义务](行为规范001.lean#L1082) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 义务](行为规范001.lean#L1086) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L1090) · [第 9 条 · 规定要求核对](条文补录1401.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L834) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 12 条 · 协调关系核对](条文补录2701.lean#L142) · [第 13 条 · 阶段义务](条文补录501.lean#L353) · [第 14 条 · 及时办理](条文补录1201.lean#L468) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 17 条 · 禁止行为](条文补录001.lean#L1510) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 19 条 · 数量上限](条文补录101.lean#L391) · [第 20 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [21](苏州市市政设施管理条例.lean#L11) · [第 22 条 · 触发事实下的义务记录](条文补录14802.lean#L13) · [第 23 条 · 分项义务](条文补录301.lean#L924) · [第 24 条 · 阶段义务](条文补录501.lean#L366) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 26 条 · 分项义务](条文补录301.lean#L949) · [第 27 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [28](苏州市市政设施管理条例.lean#L29) · [第 29 条 · 并列原则核对](条文补录1401.lean#L286) · [第 30 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 31 条 · 并列原则核对](条文补录1401.lean#L299) · [第 32 条 · 义务](行为规范001.lean#L1094) · [第 33 条 · 直接负责事项](条文补录801.lean#L266) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [36](苏州市市政设施管理条例.lean#L55) · [第 37 条 · 规定要求核对](条文补录1401.lean#L312) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 39 条 · 禁止行为](条文补录001.lean#L1533) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 42 条 · 工作日数余量](条文补录001.lean#L1551) · [第 43 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 44 条 · 直接负责事项](条文补录801.lean#L281) · [第 45 条 · 行动优先性核对](条文补录2501.lean#L156) · [第 46 条 · 工作日数余量](条文补录001.lean#L1565) · [第 47 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 48 条 · 义务](行为规范001.lean#L1098) · [第 49 条 · 法律法规转致](条文补录1001.lean#L637) · [第 50 条 · 罚款区间](条文补录001.lean#L1579) · [第 51 条 · 罚款区间](条文补录001.lean#L1595) · [第 52 条 · 罚款区间](数值规则.lean#L356) · [第 53 条 · 罚款区间](条文补录001.lean#L1608) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 56 条 · 何时开始施行](条文补录14202.lean#L280) |
| [苏州市市民体育健身条例](原文/苏州市市民体育健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L968) · [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 5 条 · 义务](行为规范001.lean#L1105) · [第 6 条 · 义务](行为规范001.lean#L1109) · [第 7 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L1113) · [第 9 条 · 义务](行为规范001.lean#L1117) · [10](苏州市市民体育健身条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L1121) · [第 12 条 · 义务](行为规范001.lean#L1125) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 14 条 · 义务](行为规范001.lean#L1129) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 16 条 · 并列行为核对](条文补录2301.lean#L194) · [17](苏州市市民体育健身条例.lean#L39) · [第 18 条 · 清单义务适用](条文补录2001.lean#L97) · [第 19 条 · 义务](行为规范001.lean#L1133) · [第 20 条 · 规定要求核对](条文补录1401.lean#L325) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 22 条 · 倍数罚款](条文补录101.lean#L403) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 25 条 · 何时开始施行](条文补录001.lean#L1621) |
| [苏州市平安建设条例](原文/苏州市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L984) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L198) · [第 5 条 · 村居委员会职责](条文补录701.lean#L183) · [第 6 条 · 分项义务](条文补录301.lean#L1000) · [第 7 条 · 义务](行为规范001.lean#L53) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 9 条 · 义务](行为规范001.lean#L57) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 11 条 · 义务](行为规范001.lean#L61) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 13 条 · 义务](行为规范001.lean#L65) · [第 14 条 · 并列两项任务](条文补录1101.lean#L611) · [第 15 条 · 并列两项任务](条文补录1101.lean#L624) · [第 16 条 · 鼓励事项](条文补录1501.lean#L558) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L428) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L441) · [第 20 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 22 条 · 并列六项任务](条文补录1101.lean#L637) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 25 条 · 义务](行为规范001.lean#L69) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 27 条 · 加强工作](条文补录1701.lean#L350) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 30 条 · 条件义务](条文补录401.lean#L847) · [第 31 条 · 义务](行为规范001.lean#L73) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 34 条 · 义务](行为规范001.lean#L77) · [第 35 条 · 并列两项任务](条文补录1101.lean#L650) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 38 条 · 义务](行为规范001.lean#L81) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L586) · [42](苏州市平安建设条例.lean#L11) · [第 43 条 · 义务](行为规范001.lean#L85) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 45 条 · 义务](行为规范001.lean#L89) · [46](苏州市平安建设条例.lean#L27) · [第 47 条 · 义务](行为规范001.lean#L93) · [第 48 条 · 义务](行为规范001.lean#L97) · [第 49 条 · 列举情形之一](条文补录301.lean#L1023) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 51 条 · 何时开始施行](条文补录14202.lean#L294) |
| [苏州市慈善促进条例](原文/苏州市慈善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L1044) · [第 3 条 · 并列行为核对](条文补录2301.lean#L208) · [第 4 条 · 条件义务](条文补录401.lean#L860) · [第 5 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L316) · [第 6 条 · 主体许可行为](条文补录901.lean#L376) · [第 7 条 · 义务](行为规范001.lean#L1140) · [第 8 条 · 义务](行为规范001.lean#L1144) · [第 9 条 · 义务](行为规范001.lean#L1148) · [第 10 条 · 鼓励事项](条文补录1501.lean#L600) · [第 11 条 · 主体许可行为](条文补录901.lean#L389) · [第 12 条 · 鼓励事项](条文补录1501.lean#L614) · [第 13 条 · 鼓励事项](条文补录1501.lean#L628) · [第 14 条 · 鼓励事项](条文补录1501.lean#L642) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 17 条 · 支持事项](条文补录1501.lean#L656) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 20 条 · 加强工作](条文补录1701.lean#L363) · [第 21 条 · 鼓励事项](条文补录1501.lean#L670) · [第 22 条 · 鼓励事项](条文补录1501.lean#L684) · [23](苏州市慈善促进条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L1152) · [25](苏州市慈善促进条例.lean#L28) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L155) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 29 条 · 义务](行为规范001.lean#L1156) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 31 条 · 何时开始施行](条文补录001.lean#L1634) |
| [苏州市房屋使用安全管理条例](原文/苏州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L132) · [第 10 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 11 条 · 配合职责核对](条文补录2801.lean#L299) · [第 12 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [13](苏州市房屋使用安全管理条例.lean#L11) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [15](苏州市房屋使用安全管理条例.lean#L29) · [第 16 条 · 分项义务](条文补录301.lean#L1060) · [第 17 条 · 依规办理核对](条文补录3801.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L1163) · [第 19 条 · 阶段义务](条文补录501.lean#L379) · [第 20 条 · 阶段义务](条文补录501.lean#L392) · [第 21 条 · 条件义务](条文补录401.lean#L873) · [第 22 条 · 义务](行为规范001.lean#L1167) · [第 23 条 · 数量下限](条文补录101.lean#L417) · [24](苏州市房屋使用安全管理条例.lean#L56) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 26 条 · 义务](行为规范001.lean#L1171) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 29 条 · 列举情形之一](条文补录301.lean#L1083) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 32 条 · 工作日数余量](条文补录001.lean#L1647) · [第 33 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L79) · [第 34 条 · 前件合读与禁止行为](条文补录15301.lean#L371) · [第 35 条 · 期限余量](数值规则.lean#L369) · [第 36 条 · 条件许可行为](条文补录901.lean#L402) · [第 37 条 · 条件许可行为](条文补录901.lean#L415) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 39 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 41 条 · 法律法规转致](条文补录1001.lean#L702) · [第 42 条 · 罚款区间](条文补录001.lean#L1664) · [第 43 条 · 罚款区间](条文补录001.lean#L1677) · [第 44 条 · 罚款区间](条文补录001.lean#L1690) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 48 条 · 何时开始施行](条文补录14202.lean#L308) |
| [苏州市排水管理条例](原文/苏州市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 并列义务](条文补录401.lean#L886) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 条件义务](条文补录401.lean#L899) · [第 8 条 · 并列行为核对](条文补录2301.lean#L222) · [第 9 条 · 条件义务](条文补录401.lean#L912) · [第 10 条 · 义务](行为规范002.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L405) · [第 12 条 · 工作日数余量](条文补录001.lean#L1703) · [第 13 条 · 期限余量](数值规则.lean#L383) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 15 条 · 条件义务](条文补录401.lean#L925) · [第 16 条 · 义务](行为规范002.lean#L16) · [17](苏州市排水管理条例.lean#L11) · [第 18 条 · 义务](行为规范002.lean#L20) · [第 19 条 · 义务](行为规范002.lean#L24) · [第 20 条 · 义务](行为规范002.lean#L28) · [第 21 条 · 义务](行为规范002.lean#L32) · [第 22 条 · 条件权利行使](条文补录901.lean#L428) · [第 23 条 · 义务](行为规范002.lean#L36) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 25 条 · 法律法规转致](条文补录1001.lean#L728) · [第 26 条 · 罚款区间](条文补录001.lean#L1717) · [第 27 条 · 责令事项核对](条文补录2601.lean#L54) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 29 条 · 何时开始施行](条文补录18101.lean#L14) |
| [苏州市教育督导条例](原文/苏州市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1109) · [第 3 条 · 并列原则核对](条文补录1401.lean#L338) · [第 4 条 · 加强工作](条文补录1701.lean#L376) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 6 条 · 义务](行为规范002.lean#L43) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [8](苏州市教育督导条例.lean#L11) · [第 9 条 · 全部条件](条文补录001.lean#L1730) · [10](苏州市教育督导条例.lean#L36) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 14 条 · 阶段禁止](条文补录501.lean#L418) · [第 15 条 · 列举情形之一](条文补录301.lean#L1126) · [第 16 条 · 数量下限](条文补录101.lean#L429) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 18 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 19 条 · 期限余量](数值规则.lean#L397) · [第 20 条 · 并列两项任务](条文补录1101.lean#L663) · [第 21 条 · 列举情形择一核对](条文补录14201.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 23 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 24 条 · 何时开始施行](条文补录14202.lean#L322) |
| [苏州市数据条例](原文/苏州市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L1147) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L101) · [第 4 条 · 各级职责](条文补录701.lean#L196) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [8](苏州市数据条例.lean#L11) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 10 条 · 直接负责事项](条文补录801.lean#L356) · [第 11 条 · 分句条件义务](条文补录601.lean#L586) · [12](苏州市数据条例.lean#L29) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 14 条 · 及时办理](条文补录1201.lean#L481) · [第 15 条 · 并列两项任务](条文补录1101.lean#L676) · [第 16 条 · 义务](行为规范001.lean#L104) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 18 条 · 义务](行为规范001.lean#L108) · [第 19 条 · 义务](行为规范001.lean#L112) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 21 条 · 并列三项任务](条文补录1101.lean#L689) · [第 22 条 · 义务](行为规范001.lean#L116) · [第 23 条 · 义务](行为规范001.lean#L120) · [第 24 条 · 促进职责核对](条文补录2801.lean#L312) · [第 25 条 · 义务](行为规范001.lean#L124) · [第 26 条 · 促进职责核对](条文补录2801.lean#L325) · [第 27 条 · 义务](行为规范001.lean#L128) · [第 28 条 · 鼓励事项](条文补录1501.lean#L698) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 30 条 · 支持事项](条文补录1501.lean#L712) · [第 31 条 · 条件下的义务与禁止](条文补录601.lean#L599) · [第 32 条 · 鼓励事项](条文补录1501.lean#L726) · [第 33 条 · 义务](行为规范001.lean#L132) · [第 34 条 · 工作措施与目标分列核对](条文补录14807.lean#L31) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 37 条 · 组织职责核对](条文补录2801.lean#L338) · [第 38 条 · 并列两项任务](条文补录1101.lean#L702) · [第 39 条 · 条件许可行为](条文补录901.lean#L441) · [第 40 条 · 义务](行为规范001.lean#L136) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 43 条 · 并列三项任务](条文补录1101.lean#L715) · [第 44 条 · 并列三项任务](条文补录1101.lean#L728) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 46 条 · 鼓励事项](条文补录1501.lean#L740) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 48 条 · 支持事项](条文补录1501.lean#L754) · [第 49 条 · 义务](行为规范001.lean#L140) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 51 条 · 义务](行为规范001.lean#L144) · [第 52 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 53 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 54 条 · 按引导语核对前两项义务](条文补录16301.lean#L249) · [第 55 条 · 条件义务](条文补录401.lean#L938) · [第 56 条 · 并列行为核对](条文补录2301.lean#L236) · [第 57 条 · 并列两项任务](条文补录1101.lean#L741) · [第 58 条 · 义务](行为规范001.lean#L148) · [第 59 条 · 义务](行为规范001.lean#L152) · [第 60 条 · 条件权利行使](条文补录901.lean#L454) · [第 61 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 62 条 · 法律法规转致](条文补录1001.lean#L767) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 64 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 65 条 · 法律法规转致](条文补录1001.lean#L780) · [第 66 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 67 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [第 68 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 69 条 · 法律法规转致](条文补录1001.lean#L793) · [第 70 条 · 何时开始施行](条文补录14202.lean#L336) |
| [苏州市文明行为促进条例](原文/苏州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L1163) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 6 条 · 分项义务](条文补录301.lean#L1180) · [第 7 条 · 村居委员会职责](条文补录701.lean#L209) · [第 8 条 · 主体权利行使](条文补录901.lean#L467) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 11 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 12 条 · 分项义务](条文补录301.lean#L1204) · [第 13 条 · 分项义务](条文补录301.lean#L1228) · [第 14 条 · 分项义务](条文补录301.lean#L1250) · [第 15 条 · 分项义务](条文补录301.lean#L1271) · [第 16 条 · 分项义务](条文补录301.lean#L1291) · [第 17 条 · 分项义务](条文补录301.lean#L1313) · [第 18 条 · 分项义务](条文补录301.lean#L1333) · [第 19 条 · 分项义务](条文补录301.lean#L1355) · [第 20 条 · 分项义务](条文补录301.lean#L1376) · [第 21 条 · 分项义务](条文补录301.lean#L1398) · [22](苏州市文明行为促进条例.lean#L11) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 29 条 · 推进职责核对](条文补录2801.lean#L351) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 31 条 · 推动职责核对](条文补录2801.lean#L364) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 33 条 · 义务](行为规范002.lean#L50) · [第 34 条 · 义务](行为规范002.lean#L54) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 36 条 · 义务](行为规范002.lean#L58) · [第 37 条 · 并列义务](条文补录401.lean#L951) · [第 38 条 · 义务](行为规范002.lean#L62) · [第 39 条 · 周期办理](条文补录1201.lean#L494) · [40](苏州市文明行为促进条例.lean#L31) · [第 41 条 · 条件义务](条文补录401.lean#L964) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 43 条 · 罚款区间](数值规则.lean#L411) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 45 条 · 何时开始施行](条文补录14202.lean#L350) |
| [苏州市旅游条例](原文/苏州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1417) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 义务](行为规范002.lean#L69) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 义务](行为规范002.lean#L73) · [第 7 条 · 奖励适用对象核对](条文补录4801.lean#L147) · [第 8 条 · 义务](行为规范002.lean#L77) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 13 条 · 规定要求核对](条文补录1401.lean#L351) · [第 14 条 · 并列六项任务](条文补录1101.lean#L754) · [第 15 条 · 义务](行为规范002.lean#L81) · [第 16 条 · 并列原则核对](条文补录1401.lean#L364) · [第 17 条 · 政策表述与资格](条文补录1901.lean#L657) · [第 18 条 · 并列四项任务](条文补录1101.lean#L767) · [第 19 条 · 义务](行为规范002.lean#L85) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 协同职责核对](条文补录2801.lean#L377) · [第 22 条 · 义务](行为规范002.lean#L89) · [第 23 条 · 条件义务](条文补录401.lean#L977) · [第 24 条 · 鼓励事项](条文补录1501.lean#L768) · [25](苏州市旅游条例.lean#L11) · [第 26 条 · 同句分段核对权利与权利](条文补录13001.lean#L12) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [28](苏州市旅游条例.lean#L39) · [第 29 条 · 义务](行为规范002.lean#L93) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 31 条 · 义务](行为规范002.lean#L97) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 33 条 · 义务](行为规范002.lean#L101) · [第 34 条 · 义务](行为规范002.lean#L105) · [第 35 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 37 条 · 并列行为核对](条文补录2301.lean#L250) · [第 38 条 · 义务](行为规范002.lean#L109) · [第 39 条 · 并列三项任务](条文补录1101.lean#L780) · [第 40 条 · 法律法规转致](条文补录1001.lean#L819) · [第 41 条 · 罚款区间](条文补录001.lean#L1748) · [第 42 条 · 罚款区间](数值规则.lean#L424) · [第 43 条 · 罚款区间](条文补录001.lean#L1761) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 45 条 · 何时开始施行](条文补录14202.lean#L364) |
| [苏州市昆曲保护条例](原文/苏州市昆曲保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [2](苏州市昆曲保护条例.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 4 条 · 并列义务](条文补录401.lean#L990) · [第 5 条 · 职责分工事项](条文补录801.lean#L386) · [第 6 条 · 并列行为核对](条文补录2301.lean#L264) · [第 7 条 · 组织活动](条文补录1701.lean#L389) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 9 条 · 并列义务](条文补录401.lean#L1003) · [第 10 条 · 义务](行为规范001.lean#L159) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L782) · [第 12 条 · 鼓励事项](条文补录1501.lean#L796) · [第 13 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [14](苏州市昆曲保护条例.lean#L30) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 16 条 · 何时开始施行](条文补录14202.lean#L378) |
| [苏州市智能车联网发展促进条例](原文/苏州市智能车联网发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 5 条 · 义务](行为规范002.lean#L116) · [第 6 条 · 直接负责事项](条文补录801.lean#L401) · [第 7 条 · 义务](行为规范002.lean#L120) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L810) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 10 条 · 制定文件](条文补录1601.lean#L636) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 12 条 · 并列四项任务](条文补录1101.lean#L793) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 16 条 · 会同办理](条文补录1201.lean#L507) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 18 条 · 并列两项任务](条文补录1101.lean#L806) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 20 条 · 义务](行为规范002.lean#L124) · [第 21 条 · 并列义务](条文补录401.lean#L1016) · [第 22 条 · 义务](行为规范002.lean#L128) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 24 条 · 推进职责核对](条文补录2801.lean#L390) · [25](苏州市智能车联网发展促进条例.lean#L11) · [第 26 条 · 可选办理方式](条文补录3101.lean#L180) · [第 27 条 · 义务](行为规范002.lean#L132) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L520) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 33 条 · 社会公开](条文补录1201.lean#L533) · [第 34 条 · 支持事项](条文补录1501.lean#L824) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 36 条 · 鼓励事项](条文补录1501.lean#L838) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 39 条 · 并列义务](条文补录401.lean#L1029) · [第 40 条 · 立即办理](条文补录1201.lean#L546) · [第 41 条 · 并列行为核对](条文补录2301.lean#L278) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L741) · [43](苏州市智能车联网发展促进条例.lean#L27) · [第 44 条 · 何时开始施行](条文补录001.lean#L1774) |
| [苏州市档案条例](原文/苏州市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [2](苏州市档案条例.lean#L60) · [第 3 条 · 地域和事项](条文补录301.lean#L1433) · [第 4 条 · 义务](行为规范001.lean#L166) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 7 条 · 村居委员会职责](条文补录701.lean#L222) · [第 8 条 · 并列行为核对](条文补录2301.lean#L292) · [9](苏州市档案条例.lean#L79) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 11 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 12 条 · 义务](行为规范001.lean#L170) · [第 13 条 · 义务](行为规范001.lean#L174) · [14](苏州市档案条例.lean#L11) · [第 15 条 · 登记备案要求](条文补录2401.lean#L128) · [第 16 条 · 阶段义务](条文补录501.lean#L431) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [19](苏州市档案条例.lean#L32) · [第 20 条 · 义务](行为规范001.lean#L178) · [第 21 条 · 义务](行为规范001.lean#L182) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 23 条 · 并列行为核对](条文补录2301.lean#L306) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 25 条 · 办理程度核对](条文补录2501.lean#L182) · [第 26 条 · 周期办理](条文补录1201.lean#L559) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 28 条 · 鼓励事项](条文补录1501.lean#L852) · [第 29 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 33 条 · 规定要求核对](条文补录1401.lean#L377) · [第 34 条 · 条件权利行使](条文补录901.lean#L480) · [第 35 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 36 条 · 可选办理方式](条文补录3101.lean#L194) · [第 37 条 · 并列行为核对](条文补录2301.lean#L320) · [第 38 条 · 并列行为核对](条文补录2301.lean#L334) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 40 条 · 法律法规转致](条文补录1001.lean#L858) · [第 41 条 · 限期指令核对](条文补录2601.lean#L68) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 44 条 · 何时开始施行](条文补录14202.lean#L392) |
| [苏州市河道管理条例](原文/苏州市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 加强工作](条文补录1701.lean#L402) · [第 5 条 · 职责分工事项](条文补录801.lean#L416) · [第 6 条 · 义务](行为规范002.lean#L139) · [第 7 条 · 鼓励事项](条文补录1501.lean#L866) · [第 8 条 · 主体权利行使](条文补录901.lean#L493) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 10 条 · 公示公开要求](条文补录2401.lean#L141) · [第 11 条 · 推动职责核对](条文补录2801.lean#L416) · [第 12 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 13 条 · 分项义务](条文补录301.lean#L1449) · [第 14 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 15 条 · 义务](行为规范002.lean#L143) · [第 16 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 17 条 · 制定编制主体](条文补录2201.lean#L220) · [第 18 条 · 义务](行为规范002.lean#L147) · [19](苏州市河道管理条例.lean#L11) · [第 20 条 · 并列两项任务](条文补录1101.lean#L819) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L169) · [22](苏州市河道管理条例.lean#L30) · [第 23 条 · 条件义务](条文补录401.lean#L1042) · [第 24 条 · 办理程度核对](条文补录2501.lean#L195) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 27 条 · 条件义务](条文补录401.lean#L1055) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 29 条 · 规定要求核对](条文补录1401.lean#L390) · [第 30 条 · 并列三项任务](条文补录1101.lean#L832) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 32 条 · 义务](行为规范002.lean#L151) · [第 33 条 · 报告报送要求](条文补录2401.lean#L154) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 35 条 · 清单禁止适用](条文补录2001.lean#L111) · [第 36 条 · 法律法规转致](条文补录1001.lean#L884) · [第 37 条 · 罚款区间](数值规则.lean#L437) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 39 条 · 何时开始施行](条文补录14202.lean#L406) |
| [苏州市洞庭山碧螺春茶保护条例](原文/苏州市洞庭山碧螺春茶保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1468) · [第 3 条 · 义务](行为规范002.lean#L158) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 义务](行为规范002.lean#L162) · [第 6 条 · 开展活动](条文补录1701.lean#L415) · [第 7 条 · 义务](行为规范002.lean#L166) · [第 8 条 · 加强工作](条文补录1701.lean#L428) · [第 9 条 · 并列两项任务](条文补录1101.lean#L845) · [第 10 条 · 并列四项任务](条文补录1101.lean#L858) · [11](苏州市洞庭山碧螺春茶保护条例.lean#L11) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [13](苏州市洞庭山碧螺春茶保护条例.lean#L32) · [第 14 条 · 义务](行为规范002.lean#L170) · [第 15 条 · 鼓励事项](条文补录1501.lean#L880) · [第 16 条 · 规定要求核对](条文补录1401.lean#L403) · [第 17 条 · 支持事项](条文补录1501.lean#L894) · [第 18 条 · 分句条件义务](条文补录601.lean#L625) · [第 19 条 · 支持职责核对](条文补录2801.lean#L429) · [第 20 条 · 各级职责](条文补录701.lean#L235) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 24 条 · 法律法规转致](条文补录1001.lean#L910) · [第 25 条 · 罚款区间](数值规则.lean#L454) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 27 条 · 何时开始施行](条文补录001.lean#L1787) |
| [苏州市消防条例](原文/苏州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 4 条 · 各级职责](条文补录701.lean#L248) · [第 5 条 · 职责分工事项](条文补录801.lean#L446) · [第 6 条 · 并列三项任务](条文补录1101.lean#L871) · [第 7 条 · 并列义务](条文补录401.lean#L1068) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L908) · [第 9 条 · 义务](行为规范002.lean#L177) · [第 10 条 · 义务](行为规范002.lean#L181) · [第 11 条 · 分句条件义务](条文补录601.lean#L638) · [第 12 条 · 周期办理](条文补录1201.lean#L572) · [第 13 条 · 并列时效核对](条文补录2301.lean#L348) · [14](苏州市消防条例.lean#L11) · [15](苏州市消防条例.lean#L29) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 17 条 · 义务与禁止](条文补录601.lean#L651) · [第 18 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 19 条 · 期限余量](数值规则.lean#L468) · [第 20 条 · 义务](行为规范002.lean#L185) · [第 21 条 · 会同办理](条文补录1201.lean#L585) · [第 22 条 · 条件禁止](条文补录401.lean#L1081) · [第 23 条 · 规定要求核对](条文补录1401.lean#L416) · [第 24 条 · 分句条件义务](条文补录601.lean#L664) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 26 条 · 周期办理](条文补录1201.lean#L598) · [第 27 条 · 禁止](行为规范002.lean#L189) · [第 28 条 · 直接禁止行为](条文补录14808.lean#L26) · [第 29 条 · 并列义务](条文补录401.lean#L1094) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 31 条 · 阶段义务](条文补录501.lean#L444) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 33 条 · 义务](行为规范002.lean#L193) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 35 条 · 条件义务](条文补录401.lean#L1107) · [第 36 条 · 工作日数余量](条文补录001.lean#L1800) · [第 37 条 · 及时办理](条文补录1201.lean#L624) · [第 38 条 · 阶段义务](条文补录501.lean#L457) · [第 39 条 · 及时办理](条文补录1201.lean#L637) · [第 40 条 · 法律法规转致](条文补录1001.lean#L936) · [第 41 条 · 罚款区间](条文补录001.lean#L1817) · [第 42 条 · 罚款区间](条文补录001.lean#L1830) · [第 43 条 · 罚款区间](条文补录001.lean#L1843) · [第 44 条 · 罚款区间](条文补录001.lean#L1856) · [第 45 条 · 罚款区间](条文补录001.lean#L1870) · [第 46 条 · 罚款区间](条文补录001.lean#L1883) · [第 47 条 · 罚款区间](条文补录001.lean#L1897) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 49 条 · 何时开始施行](条文补录14401.lean#L14) |
| [苏州市湿地保护条例](原文/苏州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 4 条 · 并列义务](条文补录401.lean#L1120) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 7 条 · 加强工作](条文补录1701.lean#L441) · [第 8 条 · 义务](行为规范002.lean#L200) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 10 条 · 义务](行为规范002.lean#L204) · [第 11 条 · 义务](行为规范002.lean#L208) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 13 条 · 义务](行为规范002.lean#L212) · [第 14 条 · 清单义务适用](条文补录2001.lean#L125) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [16](苏州市湿地保护条例.lean#L11) · [第 17 条 · 登记备案要求](条文补录2401.lean#L167) · [第 18 条 · 工作日数余量](条文补录001.lean#L1910) · [19](苏州市湿地保护条例.lean#L45) · [第 20 条 · 数量上限](条文补录101.lean#L444) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 22 条 · 义务](行为规范002.lean#L216) · [第 23 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 24 条 · 义务](行为规范002.lean#L220) · [第 25 条 · 各级职责](条文补录701.lean#L261) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L233) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 29 条 · 加强工作](条文补录1701.lean#L454) · [第 30 条 · 可选办理方式](条文补录3101.lean#L208) · [第 31 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 32 条 · 并列两项任务](条文补录1101.lean#L884) · [第 33 条 · 许可条件与方式](条文补录2101.lean#L168) · [第 34 条 · 法律法规转致](条文补录1001.lean#L962) · [第 35 条 · 罚款区间](条文补录001.lean#L1927) · [第 36 条 · 罚款区间](数值规则.lean#L483) · [第 37 条 · 同版引条前件](条文补录10201.lean#L30) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 39 条 · 何时开始施行](条文补录001.lean#L1940) |
| [苏州市献血条例](原文/苏州市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060) | 38 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [2](苏州市献血条例.lean#L65) · [第 3 条 · 可选决策程序](条文补录3101.lean#L222) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 7 条 · 鼓励事项](条文补录1501.lean#L922) · [第 8 条 · 义务](行为规范002.lean#L227) · [第 9 条 · 义务](行为规范002.lean#L231) · [第 10 条 · 村居委员会职责](条文补录701.lean#L274) · [11](苏州市献血条例.lean#L11) · [12](苏州市献血条例.lean#L35) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 15 条 · 义务](行为规范002.lean#L235) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 17 条 · 鼓励事项](条文补录1501.lean#L936) · [第 18 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 21 条 · 义务](行为规范002.lean#L239) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [23](苏州市献血条例.lean#L83) · [24](苏州市献血条例.lean#L108) · [第 25 条 · 义务](行为规范002.lean#L243) · [第 26 条 · 义务](行为规范002.lean#L247) · [27](苏州市献血条例.lean#L142) · [第 28 条 · 制度运行与推行核对](条文补录14805.lean#L11) · [第 29 条 · 并列义务](条文补录401.lean#L1133) · [第 30 条 · 转引依据与办理记录](条文补录14804.lean#L10) · [第 31 条 · 分句条件义务](条文补录601.lean#L677) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 33 条 · 任一情形](条文补录001.lean#L1953) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 35 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 36 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 37 条 · 前件合读与选择办理](条文补录15301.lean#L551) · [第 38 条 · 何时开始施行](条文补录14202.lean#L420) |
| [苏州市生态补偿条例](原文/苏州市生态补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1486) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 规划方案核对](条文补录1401.lean#L429) · [第 6 条 · 并列两项任务](条文补录1101.lean#L897) · [第 7 条 · 直接负责事项](条文补录801.lean#L461) · [第 8 条 · 另有规定转致核对](条文补录3301.lean#L180) · [9](苏州市生态补偿条例.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L254) · [第 11 条 · 阶段义务](条文补录501.lean#L470) · [第 12 条 · 条件义务](条文补录401.lean#L1146) · [第 13 条 · 会同分工核对](条文补录4401.lean#L28) · [第 14 条 · 期限余量](数值规则.lean#L496) · [第 15 条 · 日数余量](条文补录001.lean#L1972) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 17 条 · 义务](行为规范002.lean#L258) · [第 18 条 · 并列义务](条文补录401.lean#L1159) · [19](苏州市生态补偿条例.lean#L35) · [第 20 条 · 分句条件义务](条文补录601.lean#L690) · [第 21 条 · 列举行为择一核对](条文补录14201.lean#L25) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 23 条 · 义务](行为规范002.lean#L262) · [第 24 条 · 何时开始施行](条文补录14202.lean#L434) |
| [苏州市生活垃圾分类管理条例](原文/苏州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 适用语境与选择办理](条文补录15005.lean#L11) · [第 5 条 · 原则适用核对](条文补录3801.lean#L82) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 7 条 · 直接负责事项](条文补录801.lean#L476) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 9 条 · 义务](行为规范002.lean#L269) · [第 10 条 · 鼓励事项](条文补录1501.lean#L950) · [第 11 条 · 制定编制主体](条文补录2201.lean#L233) · [第 12 条 · 义务](行为规范002.lean#L273) · [第 13 条 · 义务](行为规范002.lean#L277) · [第 14 条 · 义务](行为规范002.lean#L281) · [第 15 条 · 禁止](行为规范002.lean#L285) · [第 16 条 · 义务](行为规范002.lean#L289) · [第 17 条 · 可选行为记录](条文补录9901.lean#L88) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 19 条 · 条件禁止](条文补录401.lean#L1172) · [第 20 条 · 条件许可行为](条文补录901.lean#L506) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 22 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L1185) · [第 24 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 25 条 · 义务](行为规范002.lean#L293) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 27 条 · 条件义务](条文补录401.lean#L1198) · [第 28 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 29 条 · 提前量](条文补录101.lean#L456) · [第 30 条 · 义务](行为规范002.lean#L297) · [第 31 条 · 并列义务](条文补录401.lean#L1211) · [第 32 条 · 并列依据核对](条文补录2301.lean#L362) · [第 33 条 · 义务与禁止](条文补录601.lean#L703) · [34](苏州市生活垃圾分类管理条例.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L1224) · [第 36 条 · 义务](行为规范002.lean#L301) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 38 条 · 义务](行为规范002.lean#L305) · [第 39 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 40 条 · 明示途径核对](条文补录2701.lean#L168) · [41](苏州市生活垃圾分类管理条例.lean#L37) · [第 42 条 · 条件义务](条文补录401.lean#L1237) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 45 条 · 义务](行为规范002.lean#L309) · [第 46 条 · 单位及个人监督权核对](条文补录14204.lean#L11) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 48 条 · 法律法规转致](条文补录1001.lean#L1001) · [第 49 条 · 罚款区间](条文补录001.lean#L1987) · [第 50 条 · 罚款区间](条文补录001.lean#L2000) · [第 51 条 · 罚款区间](条文补录001.lean#L2013) · [第 52 条 · 罚款区间](数值规则.lean#L512) · [第 53 条 · 任一情形](条文补录001.lean#L2027) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 55 条 · 何时开始施行](条文补录14202.lean#L448) |
| [苏州市电梯安全条例](原文/苏州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1502) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 加强工作](条文补录1701.lean#L467) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 义务](行为规范002.lean#L316) · [第 7 条 · 明示途径核对](条文补录2701.lean#L181) · [第 8 条 · 会同办理](条文补录1201.lean#L650) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 10 条 · 并列两项任务](条文补录1101.lean#L910) · [第 11 条 · 数量下限](条文补录101.lean#L467) · [第 12 条 · 标准规范核对](条文补录1401.lean#L442) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 14 条 · 阶段义务](条文补录501.lean#L483) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 16 条 · 数量下限](条文补录101.lean#L479) · [第 17 条 · 禁止事项正反记录核对](条文补录9701.lean#L312) · [第 18 条 · 分句条件义务](条文补录601.lean#L729) · [第 19 条 · 条件许可行为](条文补录901.lean#L519) · [第 20 条 · 数量下限](条文补录101.lean#L491) · [第 21 条 · 分项义务](条文补录301.lean#L1519) · [第 22 条 · 义务](行为规范002.lean#L320) · [第 23 条 · 条件许可行为](条文补录901.lean#L532) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 25 条 · 日数余量](条文补录001.lean#L2043) · [第 26 条 · 许可条件与依据](条文补录2101.lean#L181) · [第 27 条 · 任一情形](条文补录001.lean#L2058) · [28](苏州市电梯安全条例.lean#L11) · [第 29 条 · 期限余量](数值规则.lean#L525) · [第 30 条 · 条件义务](条文补录401.lean#L1250) · [第 31 条 · 工作日数余量](条文补录001.lean#L2076) · [32](苏州市电梯安全条例.lean#L33) · [第 33 条 · 义务](行为规范002.lean#L324) · [第 34 条 · 义务](行为规范002.lean#L328) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 36 条 · 义务](行为规范002.lean#L332) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L306) · [第 38 条 · 日数余量](条文补录001.lean#L2097) · [第 39 条 · 法律法规转致](条文补录1001.lean#L1027) · [第 40 条 · 罚款区间](条文补录001.lean#L2111) · [第 41 条 · 罚款区间](条文补录001.lean#L2124) · [第 42 条 · 罚款区间](条文补录001.lean#L2137) · [第 43 条 · 罚款区间](条文补录001.lean#L2150) · [第 44 条 · 罚款区间](条文补录001.lean#L2163) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 46 条 · 何时开始施行](条文补录14202.lean#L462) |
| [苏州市知识产权保护与促进条例](原文/苏州市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 加强工作](条文补录1701.lean#L480) · [第 4 条 · 职责分工事项](条文补录801.lean#L506) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 6 条 · 加强工作](条文补录1701.lean#L493) · [第 7 条 · 鼓励事项](条文补录1501.lean#L964) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L189) · [第 10 条 · 义务](行为规范001.lean#L193) · [第 11 条 · 义务](行为规范001.lean#L197) · [12](苏州市知识产权保护与促进条例.lean#L11) · [第 13 条 · 并列三项任务](条文补录1101.lean#L923) · [第 14 条 · 义务](行为规范001.lean#L201) · [第 15 条 · 义务](行为规范001.lean#L205) · [第 16 条 · 义务](行为规范001.lean#L209) · [第 17 条 · 义务](行为规范001.lean#L213) · [第 18 条 · 会同职责核对](条文补录2801.lean#L455) · [第 19 条 · 会同办理](条文补录1201.lean#L663) · [20](苏州市知识产权保护与促进条例.lean#L29) · [第 21 条 · 并列两项任务](条文补录1101.lean#L936) · [第 22 条 · 义务](行为规范001.lean#L217) · [第 23 条 · 义务](行为规范001.lean#L221) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 25 条 · 义务](行为规范001.lean#L225) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 28 条 · 加强工作](条文补录1701.lean#L506) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 31 条 · 并列两项任务](条文补录1101.lean#L949) · [第 32 条 · 鼓励事项](条文补录1501.lean#L978) · [第 33 条 · 义务](行为规范001.lean#L229) · [第 34 条 · 义务](行为规范001.lean#L233) · [第 35 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 36 条 · 义务](行为规范001.lean#L237) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 38 条 · 何时开始施行](条文补录14202.lean#L476) |
| [苏州市禁止开山采石条例](原文/苏州市禁止开山采石条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786) | 14 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L1537) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L260) · [4](苏州市禁止开山采石条例.lean#L11) · [第 5 条 · 主体权利行使](条文补录901.lean#L545) · [第 6 条 · 逐年办理](条文补录1201.lean#L676) · [第 7 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 8 条 · 并列义务](条文补录401.lean#L1263) · [第 9 条 · 罚款区间](条文补录001.lean#L2176) · [第 10 条 · 罚款区间](条文补录001.lean#L2190) · [第 11 条 · 罚款区间](数值规则.lean#L540) · [12](苏州市禁止开山采石条例.lean#L29) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 14 条 · 何时开始施行](条文补录14202.lean#L490) |
| [苏州市禁止燃放烟花爆竹条例](原文/苏州市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9) | 22 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1553) · [第 3 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [4](苏州市禁止燃放烟花爆竹条例.lean#L69) · [5](苏州市禁止燃放烟花爆竹条例.lean#L100) · [6](苏州市禁止燃放烟花爆竹条例.lean#L11) · [第 7 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L41) · [8](苏州市禁止燃放烟花爆竹条例.lean#L40) · [第 9 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [10](苏州市禁止燃放烟花爆竹条例.lean#L121) · [第 11 条 · 并列两项任务](条文补录1101.lean#L962) · [12](苏州市禁止燃放烟花爆竹条例.lean#L161) · [第 13 条 · 分句条件义务](条文补录601.lean#L755) · [14](苏州市禁止燃放烟花爆竹条例.lean#L179) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 16 条 · 法律法规转致](条文补录1001.lean#L1066) · [第 17 条 · 罚款区间](条文补录001.lean#L2204) · [第 18 条 · 罚款区间](数值规则.lean#L553) · [第 19 条 · 罚款区间](条文补录001.lean#L2218) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [21](苏州市禁止燃放烟花爆竹条例.lean#L198) · [第 22 条 · 何时开始施行](条文补录14401.lean#L28) |
| [苏州市禁止猎捕陆生野生动物条例](原文/苏州市禁止猎捕陆生野生动物条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [3](苏州市禁止猎捕陆生野生动物条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 5 条 · 县级以上职责](条文补录701.lean#L287) · [第 6 条 · 义务](行为规范002.lean#L339) · [7](苏州市禁止猎捕陆生野生动物条例.lean#L92) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [9](苏州市禁止猎捕陆生野生动物条例.lean#L49) · [第 10 条 · 法律法规转致](条文补录1001.lean#L1079) · [第 11 条 · 罚款区间](数值规则.lean#L566) · [第 12 条 · 何时开始施行](条文补录14401.lean#L42) |
| [苏州市科技创新促进条例](原文/苏州市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1570) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 4 条 · 加强工作](条文补录1701.lean#L519) · [第 5 条 · 加强工作](条文补录1701.lean#L532) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 7 条 · 办理程度核对](条文补录2501.lean#L221) · [第 8 条 · 义务](行为规范001.lean#L244) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L350) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [11](苏州市科技创新促进条例.lean#L85) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 15 条 · 鼓励事项](条文补录1501.lean#L992) · [第 16 条 · 支持事项](条文补录1501.lean#L1006) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 18 条 · 可选办理方式](条文补录3101.lean#L236) · [19](苏州市科技创新促进条例.lean#L11) · [第 20 条 · 比例下限](条文补录101.lean#L516) · [第 21 条 · 并列三项任务](条文补录1101.lean#L975) · [第 22 条 · 并列三项任务](条文补录1101.lean#L988) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 24 条 · 两项措施逐项核对](条文补录15003.lean#L50) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 27 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 28 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 30 条 · 明示途径核对](条文补录2701.lean#L194) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 32 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 33 条 · 义务](行为规范001.lean#L248) · [第 34 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L26) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [39](苏州市科技创新促进条例.lean#L41) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 42 条 · 推进职责核对](条文补录2801.lean#L481) · [第 43 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 46 条 · 支持事项](条文补录1501.lean#L1034) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 51 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 53 条 · 并列四项任务](条文补录1101.lean#L1014) · [第 54 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 55 条 · 加强工作](条文补录1701.lean#L545) · [第 56 条 · 支持事项](条文补录1501.lean#L1048) · [第 57 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 58 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 59 条 · 并列三项任务](条文补录1101.lean#L1027) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 61 条 · 义务](行为规范001.lean#L252) · [第 62 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 64 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 65 条 · 义务](行为规范001.lean#L256) · [第 66 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 67 条 · 法律法规转致](条文补录1001.lean#L1092) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 70 条 · 何时开始施行](条文补录14202.lean#L504) |
| [苏州市精神卫生条例](原文/苏州市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1586) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 普遍禁止](条文补录701.lean#L300) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 7 条 · 各级职责](条文补录701.lean#L313) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 9 条 · 义务](行为规范001.lean#L263) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1053) · [11](苏州市精神卫生条例.lean#L55) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [13](苏州市精神卫生条例.lean#L11) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 17 条 · 义务](行为规范001.lean#L267) · [第 18 条 · 主体许可行为](条文补录901.lean#L558) · [第 19 条 · 义务](行为规范001.lean#L271) · [第 20 条 · 分项义务](条文补录301.lean#L1602) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 22 条 · 义务](行为规范001.lean#L275) · [第 23 条 · 义务](行为规范001.lean#L279) · [24](苏州市精神卫生条例.lean#L27) · [第 25 条 · 制定文件](条文补录1601.lean#L844) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L250) · [第 27 条 · 及时办理](条文补录1201.lean#L702) · [第 28 条 · 义务](行为规范001.lean#L283) · [第 29 条 · 分项义务](条文补录301.lean#L1624) · [第 30 条 · 义务](行为规范001.lean#L287) · [第 31 条 · 义务](行为规范001.lean#L291) · [32](苏州市精神卫生条例.lean#L65) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 35 条 · 会同办理](条文补录1201.lean#L715) · [36](苏州市精神卫生条例.lean#L76) · [第 37 条 · 义务](行为规范001.lean#L295) · [第 38 条 · 组织职责核对](条文补录2801.lean#L494) · [第 39 条 · 义务](行为规范001.lean#L299) · [第 40 条 · 条件义务](条文补录401.lean#L1276) · [第 41 条 · 义务](行为规范001.lean#L303) · [第 42 条 · 义务](行为规范001.lean#L307) · [第 43 条 · 法律法规转致](条文补录1001.lean#L1131) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 45 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 46 条 · 分句条件义务](条文补录601.lean#L768) · [第 47 条 · 何时开始施行](条文补录14202.lean#L518) |
| [苏州市终身学习促进条例](原文/苏州市终身学习促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 加强工作](条文补录1701.lean#L558) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 逐年活动指定周核对](条文补录11301.lean#L41) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 8 条 · 适用语境与行使权利](条文补录13801.lean#L283) · [第 9 条 · 行使条件与完整事项](条文补录2101.lean#L220) · [第 10 条 · 各级职责](条文补录701.lean#L326) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L857) · [第 13 条 · 义务](行为规范001.lean#L314) · [第 14 条 · 义务](行为规范001.lean#L318) · [第 15 条 · 义务](行为规范001.lean#L322) · [第 16 条 · 义务](行为规范001.lean#L326) · [第 17 条 · 义务](行为规范001.lean#L330) · [第 18 条 · 推动职责核对](条文补录2801.lean#L507) · [第 19 条 · 加强工作](条文补录1701.lean#L571) · [第 20 条 · 义务](行为规范001.lean#L334) · [第 21 条 · 组织开展职责核对](条文补录2801.lean#L520) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 25 条 · 村居委员会职责](条文补录701.lean#L339) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [27](苏州市终身学习促进条例.lean#L11) · [第 28 条 · 两项义务分句核对](条文补录4901.lean#L80) · [29](苏州市终身学习促进条例.lean#L31) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 37 条 · 办理程度核对](条文补录2501.lean#L234) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 39 条 · 制定文件](条文补录1601.lean#L870) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L883) · [第 41 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L162) · [第 42 条 · 职责分工事项](条文补录801.lean#L521) · [第 43 条 · 何时开始施行](条文补录14202.lean#L532) |
| [苏州市节约用水条例](原文/苏州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1646) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 加强工作](条文补录1701.lean#L584) · [第 5 条 · 职责分工事项](条文补录801.lean#L536) · [第 6 条 · 义务](行为规范002.lean#L346) · [第 7 条 · 条件义务](条文补录401.lean#L1289) · [第 8 条 · 义务](行为规范002.lean#L350) · [第 9 条 · 义务](行为规范002.lean#L354) · [10](苏州市节约用水条例.lean#L11) · [第 11 条 · 任一情形](条文补录001.lean#L2231) · [第 12 条 · 会同分工核对](条文补录4401.lean#L44) · [第 13 条 · 办理管理主体](条文补录2201.lean#L246) · [第 14 条 · 日数余量](条文补录001.lean#L2250) · [第 15 条 · 制定文件](条文补录1601.lean#L896) · [第 16 条 · 条件禁止](条文补录401.lean#L1302) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L320) · [第 18 条 · 条件义务](条文补录401.lean#L1315) · [第 19 条 · 条件义务](条文补录401.lean#L1328) · [20](苏州市节约用水条例.lean#L30) · [第 21 条 · 义务](行为规范002.lean#L358) · [第 22 条 · 各级职责](条文补录701.lean#L352) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 24 条 · 各级职责](条文补录701.lean#L365) · [第 25 条 · 义务](行为规范002.lean#L362) · [第 26 条 · 义务](行为规范002.lean#L366) · [第 27 条 · 义务](行为规范002.lean#L370) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L533) · [第 29 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 31 条 · 义务](行为规范002.lean#L374) · [第 32 条 · 法律法规转致](条文补录1001.lean#L1157) · [第 33 条 · 罚款区间](数值规则.lean#L579) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 35 条 · 何时开始施行](条文补录14202.lean#L546) |
| [苏州市轨道交通条例](原文/苏州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 义务](行为规范002.lean#L381) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [6](苏州市轨道交通条例.lean#L57) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 8 条 · 规定要求核对](条文补录1401.lean#L455) · [第 9 条 · 规定要求核对](条文补录1401.lean#L468) · [第 10 条 · 条件义务](条文补录401.lean#L1341) · [第 11 条 · 义务](行为规范002.lean#L385) · [第 12 条 · 条件义务](条文补录401.lean#L1354) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 16 条 · 条件义务](条文补录401.lean#L1367) · [第 17 条 · 数量下限](条文补录101.lean#L530) · [第 18 条 · 阶段义务](条文补录501.lean#L496) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 20 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [21](苏州市轨道交通条例.lean#L11) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L641) · [第 23 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L250) · [第 24 条 · 条件义务](条文补录401.lean#L1380) · [第 25 条 · 义务](行为规范002.lean#L389) · [第 26 条 · 条件义务](条文补录401.lean#L1393) · [第 27 条 · 义务](行为规范002.lean#L393) · [第 28 条 · 条件义务](条文补录401.lean#L1406) · [第 29 条 · 并列义务](条文补录401.lean#L1419) · [第 30 条 · 分项禁止](条文补录301.lean#L1662) · [第 31 条 · 规定要求核对](条文补录1401.lean#L481) · [第 32 条 · 义务](行为规范002.lean#L397) · [第 33 条 · 期限余量](数值规则.lean#L592) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 35 条 · 并列义务](条文补录401.lean#L1432) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 38 条 · 分句条件义务](条文补录601.lean#L794) · [第 39 条 · 义务](行为规范002.lean#L401) · [第 40 条 · 禁止行为](条文补录001.lean#L2265) · [第 41 条 · 禁止行为](条文补录001.lean#L2284) · [第 42 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 43 条 · 义务](行为规范002.lean#L405) · [44](苏州市轨道交通条例.lean#L29) · [第 45 条 · 条件义务](条文补录401.lean#L1445) · [第 46 条 · 并列义务](条文补录401.lean#L1458) · [第 47 条 · 义务](行为规范002.lean#L409) · [第 48 条 · 规定要求核对](条文补录1401.lean#L494) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 51 条 · 法律法规转致](条文补录1001.lean#L1183) · [第 52 条 · 罚款区间](条文补录001.lean#L2307) · [第 53 条 · 罚款区间](条文补录001.lean#L2326) · [第 54 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 55 条 · 罚款区间](条文补录001.lean#L2339) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 58 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 59 条 · 何时开始施行](条文补录14202.lean#L560) |
| [苏州市道路交通安全条例](原文/苏州市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 4 条 · 义务](行为规范002.lean#L416) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 6 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 义务](行为规范002.lean#L420) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L807) · [第 9 条 · 义务](行为规范002.lean#L424) · [第 10 条 · 义务](行为规范002.lean#L428) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 13 条 · 条件义务](条文补录401.lean#L1471) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 15 条 · 禁止](行为规范002.lean#L432) · [第 16 条 · 条件义务](条文补录401.lean#L1484) · [第 17 条 · 工作措施与目标分列核对](条文补录14807.lean#L50) · [第 18 条 · 条件义务](条文补录401.lean#L1497) · [第 19 条 · 阶段义务](条文补录501.lean#L509) · [第 20 条 · 并列义务](条文补录401.lean#L1510) · [第 21 条 · 义务](行为规范002.lean#L436) · [第 22 条 · 条件禁止](条文补录401.lean#L1523) · [23](苏州市道路交通安全条例.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L607) · [第 25 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 26 条 · 分项义务](条文补录301.lean#L1687) · [第 27 条 · 及时办理](条文补录1201.lean#L728) · [第 28 条 · 条件义务](条文补录401.lean#L1536) · [第 29 条 · 分项义务](条文补录301.lean#L1712) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [31](苏州市道路交通安全条例.lean#L32) · [第 32 条 · 分项义务](条文补录301.lean#L1735) · [第 33 条 · 分项义务](条文补录301.lean#L1756) · [第 34 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 35 条 · 未满周岁](条文补录101.lean#L542) · [第 36 条 · 分项义务](条文补录301.lean#L1776) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 38 条 · 数量下限](条文补录101.lean#L566) · [第 39 条 · 立即办理](条文补录1201.lean#L741) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 41 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [第 42 条 · 义务](行为规范002.lean#L440) · [第 43 条 · 义务](行为规范002.lean#L444) · [第 44 条 · 义务](行为规范002.lean#L448) · [第 45 条 · 明示选择分句的行使与保留](条文补录30201.lean#L32) · [第 46 条 · 列举情形之一](条文补录301.lean#L1799) · [第 47 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 48 条 · 法律法规转致](条文补录1001.lean#L1222) · [第 49 条 · 任一情形](条文补录001.lean#L2353) · [第 50 条 · 任一情形](条文补录001.lean#L2369) · [第 51 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L284) · [第 52 条 · 罚款区间](条文补录001.lean#L2385) · [第 53 条 · 罚款区间](条文补录001.lean#L2403) · [第 54 条 · 罚款区间](条文补录001.lean#L2416) · [第 55 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 57 条 · 何时开始施行](条文补录14202.lean#L574) |
| [苏州市道路运输条例](原文/苏州市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 3 条 · 直接负责事项](条文补录801.lean#L581) · [第 4 条 · 义务](行为规范002.lean#L455) · [第 5 条 · 义务](行为规范002.lean#L459) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 7 条 · 义务](行为规范002.lean#L463) · [第 8 条 · 义务](行为规范002.lean#L467) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 10 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 11 条 · 组织活动](条文补录1701.lean#L597) · [第 12 条 · 分句条件义务](条文补录601.lean#L846) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [16](苏州市道路运输条例.lean#L11) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 18 条 · 义务](行为规范002.lean#L471) · [第 19 条 · 义务](行为规范002.lean#L475) · [第 20 条 · 并列义务](条文补录401.lean#L1549) · [21](苏州市道路运输条例.lean#L35) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L368) · [第 23 条 · 义务](行为规范002.lean#L479) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 26 条 · 并列义务](条文补录401.lean#L1562) · [第 27 条 · 规定要求核对](条文补录1401.lean#L507) · [第 28 条 · 按引导语核对前两项义务](条文补录16301.lean#L385) · [第 29 条 · 义务](行为规范002.lean#L483) · [第 30 条 · 阶段禁止](条文补录501.lean#L522) · [第 31 条 · 立即办理](条文补录1201.lean#L754) · [第 32 条 · 义务](行为规范002.lean#L487) · [第 33 条 · 条件义务](条文补录401.lean#L1575) · [第 34 条 · 法律法规转致](条文补录1001.lean#L1248) · [第 35 条 · 任一情形](条文补录001.lean#L2429) · [第 36 条 · 罚款区间](条文补录001.lean#L2446) · [第 37 条 · 罚款区间](条文补录001.lean#L2459) · [第 38 条 · 罚款区间](条文补录001.lean#L2473) · [第 39 条 · 罚款区间](条文补录001.lean#L2490) · [第 40 条 · 罚款区间](条文补录001.lean#L2506) · [第 41 条 · 罚款区间](条文补录001.lean#L2519) · [第 42 条 · 罚款区间](数值规则.lean#L626) · [第 43 条 · 阶段义务](条文补录501.lean#L535) · [第 44 条 · 履职行为行政处分核对](条文补录3401.lean#L82) · [第 45 条 · 何时开始施行](条文补录14202.lean#L588) |
| [苏州市长江防洪工程管理条例](原文/苏州市长江防洪工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4) | 18 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1820) · [第 3 条 · 加强工作](条文补录1701.lean#L610) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L177) · [6](苏州市长江防洪工程管理条例.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L1588) · [第 8 条 · 清单职责适用](条文补录2001.lean#L139) · [第 9 条 · 义务](行为规范002.lean#L494) · [第 10 条 · 并列行为核对](条文补录2301.lean#L376) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 12 条 · 并列义务](条文补录401.lean#L1601) · [第 13 条 · 规定要求核对](条文补录1401.lean#L520) · [14](苏州市长江防洪工程管理条例.lean#L46) · [第 15 条 · 法律法规转致](条文补录1001.lean#L1261) · [第 16 条 · 罚款区间](数值规则.lean#L639) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 18 条 · 何时开始施行](条文补录14202.lean#L602) |
| [苏州市阳澄湖水源水质保护条例](原文/苏州市阳澄湖水源水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 5 条 · 义务](行为规范002.lean#L501) · [第 6 条 · 职责分工事项](条文补录801.lean#L596) · [第 7 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L53) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [10](苏州市阳澄湖水源水质保护条例.lean#L61) · [11](苏州市阳澄湖水源水质保护条例.lean#L72) · [12](苏州市阳澄湖水源水质保护条例.lean#L83) · [第 13 条 · 分项义务](条文补录301.lean#L1837) · [第 14 条 · 分项义务](条文补录301.lean#L1860) · [第 15 条 · 分项义务](条文补录301.lean#L1882) · [第 16 条 · 分项义务](条文补录301.lean#L1901) · [第 17 条 · 分项义务](条文补录301.lean#L1927) · [第 18 条 · 直接负责事项](条文补录801.lean#L611) · [第 19 条 · 义务](行为规范002.lean#L505) · [第 20 条 · 条件义务](条文补录401.lean#L1614) · [第 21 条 · 规定要求核对](条文补录1401.lean#L533) · [第 22 条 · 禁止行为](条文补录001.lean#L2532) · [第 23 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 24 条 · 分项禁止](条文补录301.lean#L1948) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L325) · [26](苏州市阳澄湖水源水质保护条例.lean#L11) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 28 条 · 分项义务](条文补录301.lean#L1970) · [29](苏州市阳澄湖水源水质保护条例.lean#L26) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 31 条 · 明示公共机构与工作事项核对](条文补录15002.lean#L10) · [第 32 条 · 组织职责核对](条文补录2801.lean#L546) · [第 33 条 · 法律法规转致](条文补录1001.lean#L1287) · [第 34 条 · 罚款区间](条文补录001.lean#L2549) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1300) · [36](施行日期.lean#L1) |
| [苏州市非物质文化遗产保护条例](原文/苏州市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [4](苏州市非物质文化遗产保护条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 6 条 · 直接负责事项](条文补录801.lean#L626) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 8 条 · 并列义务](条文补录401.lean#L1627) · [第 9 条 · 义务](行为规范002.lean#L512) · [第 10 条 · 条件义务](条文补录401.lean#L1640) · [第 11 条 · 阶段义务](条文补录501.lean#L548) · [第 12 条 · 条件义务](条文补录401.lean#L1653) · [第 13 条 · 可选办理方式](条文补录3101.lean#L264) · [第 14 条 · 并列义务](条文补录401.lean#L1666) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 16 条 · 加强工作](条文补录1701.lean#L623) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L859) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L559) · [第 19 条 · 会同办理](条文补录1201.lean#L767) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 21 条 · 义务](行为规范002.lean#L516) · [第 22 条 · 义务](行为规范002.lean#L520) · [23](苏州市非物质文化遗产保护条例.lean#L32) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 25 条 · 条件禁止](条文补录401.lean#L1679) · [第 26 条 · 法律法规转致](条文补录1001.lean#L1313) · [第 27 条 · 罚款区间](数值规则.lean#L652) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 29 条 · 何时开始施行](条文补录14202.lean#L616) |
| [苏州市城乡规划条例](原文/苏州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf1c8b390fff) | 待核 | [原文第 35 行](原文/苏州市城乡规划条例.md?plain=1#L35) · [节选 · 行为要求](条文节选.lean#L8) |
