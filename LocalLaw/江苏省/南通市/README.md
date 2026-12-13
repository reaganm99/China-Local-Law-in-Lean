# 南通市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,032 / 1,032 个可计条号，其中 1,008 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南通市义务教育优质均衡发展条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202012/t20201209_1191565.shtml)

2020年9月18日通过，2020年11月27日江苏省人大常委会批准。

> 第九条　县级教育主管部门应当将本行政区域内优质普通高中不低于百分之七十的招生计划数作为推荐指标，按照各初中学校应届毕业生总数进行等比例分配，逐步提高农村学校和薄弱学校学生升入优质普通高中的比例。推荐办法由县级教育主管部门制定。

[第 9 条 · 第一句（推荐指标下限） · 查看 Lean 形式化](南通市义务教育优质均衡发展条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def satisfies (seats quota : Nat) : Prop :=
  quota ≤ seats ∧ 70 * seats ≤ 100 * quota

def minimum (seats : Nat) : Nat := (7 * seats + 9) / 10

theorem least_quota (seats : Nat) :
    satisfies seats (minimum seats) ∧
      ∀ quota, satisfies seats quota → minimum seats ≤ quota := by
  unfold minimum satisfies
  constructor
  · omega
  · intro quota h
    omega

example : minimum 100 = 70 ∧ minimum 101 = 71 := by decide
example : ¬ satisfies 101 70 := by unfold satisfies; decide
```

</details>

### [南通市人才发展促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0)

索引公布日 2018-02-05，施行日 2018-08-01。

> 第二十条　对企业专业技术人员的职称评价，应当注重实绩。对应用型人才的职称评价，不将论文等作为限制性条件。
> 畅通海外人才（含外籍人才）职称评审渠道，在本市企业工作的海外人才，可以参照本地专业技术人才标准，按照实际工作经历直接申报相应职称。

[第 20 条 · 海外人才直接申报职称 · 查看 Lean 形式化](南通市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海外人才直接申报职称。在本市企业工作的海外人才（含外籍人才）可按实际工作经历直接申报相应职称，可参照本地专业技术人才标准 -/
def eligibleForOverseasDirectApplication
    (overseasTalent worksForLocalEnterprise appliesBasedOnActualExperience : Bool) : Bool :=
  overseasTalent && worksForLocalEnterprise && appliesBasedOnActualExperience

theorem overseasDirectApplication (overseasTalent worksForLocalEnterprise actualExperience : Bool) :
    eligibleForOverseasDirectApplication overseasTalent worksForLocalEnterprise actualExperience = true ↔
      overseasTalent = true ∧ worksForLocalEnterprise = true ∧ actualExperience = true := by
  simp [eligibleForOverseasDirectApplication, Bool.and_eq_true, and_assoc]

example : eligibleForOverseasDirectApplication true true true = true := by decide
example : eligibleForOverseasDirectApplication true false true = false := by decide
```

</details>

> 第二十二条　技工院校毕业生参加企事业单位招聘、确定工资起点标准、职称评定、职位晋升和参加专业技术资格考试，按照有关规定参照普通高等院校、中等职业学校同学历层次毕业生同等对待。

[第 22 条 · 技工院校毕业生同等对待 · 查看 Lean 形式化](南通市人才发展促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技工院校毕业生同等对待。在列明的五类事项中，按有关规定参照普通高等院校、中等职业学校同学历层次毕业生同等对待 -/
inductive GraduateMatter where
  | recruitment | startingWage | titleEvaluation | promotion | technicalQualificationExam | other
  deriving DecidableEq

def technicalSchoolEqualTreatment
    (technicalSchoolGraduate sameEducationLevel applicableProvisions : Bool)
    (matter : GraduateMatter) : Bool :=
  technicalSchoolGraduate && sameEducationLevel && applicableProvisions &&
    decide (matter ≠ .other)

theorem equalTreatmentForTitleEvaluation (graduate sameLevel provisions : Bool) :
    technicalSchoolEqualTreatment graduate sameLevel provisions .titleEvaluation = true ↔
      graduate = true ∧ sameLevel = true ∧ provisions = true := by
  simp [technicalSchoolEqualTreatment, Bool.and_eq_true, and_assoc]

example : technicalSchoolEqualTreatment true true true .promotion = true := by decide
example : technicalSchoolEqualTreatment true false true .recruitment = false := by decide
example : technicalSchoolEqualTreatment true true true .other = false := by decide
```

</details>

### [南通市人民代表大会代表议案处理办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964)

索引公布日 2026-04-14，施行日 2026-04-14。

> 第二条　代表依法提出议案是宪法、法律赋予代表参与管理地方国家事务的权利，是执行代表职务的重要形式。
> 本办法所称代表议案，是指十名以上代表联名，向市人民代表大会提出的属于市人民代表大会职权范围内的议事原案。

[第 2 条 · 代表议案的定义 · 查看 Lean 形式化](南通市人民代表大会代表议案处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案的定义。将十人联名门槛与原案、提交对象和职权范围合并判断 -/
def isRepresentativeMotion (signers : Nat) (originalMotion submittedToCityCongress
    inCityCongressJurisdiction : Bool) : Bool :=
  decide (10 ≤ signers) && originalMotion && submittedToCityCongress &&
    inCityCongressJurisdiction

theorem fewerThanTenFails (signers : Nat) (h : signers < 10)
    (originalMotion submittedToCityCongress inCityCongressJurisdiction : Bool) :
    isRepresentativeMotion signers originalMotion submittedToCityCongress
      inCityCongressJurisdiction = false := by
  simp [isRepresentativeMotion, Nat.not_le_of_gt h]

example : isRepresentativeMotion 10 true true true = true := by decide
example : isRepresentativeMotion 9 true true true = false := by decide
example : isRepresentativeMotion 12 true false true = false := by decide
```

</details>

> 第二十三条　市人民代表大会常务委员会审议通过的代表议案审议结果或者处理意见的报告、作出的决议或者决定，以及承办单位的办理情况报告，应当印发下次市人民代表大会会议；除依法不予公开的外，应当通过《南通市人民代表大会常务委员会公报》、南通人大网等向社会公开。

[第 23 条 · 会议印发及公开 · 查看 Lean 形式化](南通市人民代表大会代表议案处理办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议印发及公开。分开判断列举材料的下次会议印发义务和依法不予公开例外 -/
inductive MotionDocument where
  | approvedReviewReport | standingCommitteeDecision | handlingReport | other

def coveredDocument : MotionDocument → Bool
  | .approvedReviewReport | .standingCommitteeDecision | .handlingReport => true
  | .other => false

def motionPublicationDuties (document : MotionDocument) (legallyWithheld : Bool) :
    Bool × Bool :=
  (coveredDocument document, coveredDocument document && !legallyWithheld)

theorem withheldReportStillCirculates (document : MotionDocument)
    (covered : coveredDocument document = true) :
    motionPublicationDuties document true = (true, false) := by
  simp [motionPublicationDuties, covered]

example : motionPublicationDuties .approvedReviewReport false = (true, true) := by decide
example : motionPublicationDuties .handlingReport true = (true, false) := by decide
example : motionPublicationDuties .other false = (false, false) := by decide
```

</details>

### [南通市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88)

索引公布日 2023-12-11，施行日 2024-03-01。

> 第三十一条　在全市省级以上开发区和其他有条件的区域实行区域评估，对区域压覆重要矿产资源、地质灾害危险性、环境影响评价、文物资源、地震安全性、气候可行性等事项进行统一评估。区域评估的费用不得由市场主体承担。已经完成区域评估的，应当公布评估结果，不再对区域内的市场主体提出单独评估要求。法律、法规另有规定的除外。
> 探索产业园区入园建设项目环境影响评价等事项改革，简化建设项目编制内容，避免重复评价，缩短审批时间，提高审批效能。

[第 31 条 · 区域评估完成后的单独评估要求 · 查看 Lean 形式化](南通市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域评估完成后的单独评估要求。对区域内的市场主体，区域评估完成后，除法律、法规另有规定外，不再提出单独评估要求 -/
def individualAssessmentViolation
    (completed insideArea legalException individualRequired : Bool) : Bool :=
  completed && insideArea && !legalException && individualRequired

theorem individualAssessmentRestriction (completed insideArea legalException individualRequired : Bool) :
    individualAssessmentViolation completed insideArea legalException individualRequired = true ↔
      completed = true ∧ insideArea = true ∧ legalException = false ∧ individualRequired = true := by
  simp [individualAssessmentViolation, and_assoc]

example : individualAssessmentViolation true true false true = true := by decide
example : individualAssessmentViolation true true true true = false := by decide
example : individualAssessmentViolation false true false true = false := by decide
```

</details>

> 第五十七条　实行行政备案规范化、法治化。行政备案应当纳入政务服务中心集中办理，实行网上可办、一网通办。对行政备案事项，不得规定经行政机关审查同意，企业和群众方可从事相关特定活动。

[第 57 条 · 行政备案事项办理与审查同意限制 · 查看 Lean 形式化](南通市优化营商环境条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政备案事项办理与审查同意限制。行政备案事项集中纳入政务服务中心，实行网上可办和一网通办，不得规定经营活动须经行政机关审查同意 -/
def filingProcedureComplies
    (centralized onlineAvailable oneNetwork priorAdministrativeApproval : Bool) : Bool :=
  centralized && onlineAvailable && oneNetwork && !priorAdministrativeApproval

theorem priorApprovalDefeatsFilingCompliance (centralized onlineAvailable oneNetwork : Bool) :
    filingProcedureComplies centralized onlineAvailable oneNetwork true = false := by
  simp [filingProcedureComplies]

example : filingProcedureComplies true true true false = true := by decide
example : filingProcedureComplies true true true true = false := by decide
example : filingProcedureComplies true true false false = false := by decide
```

</details>

### [南通市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9)

索引公布日 2022-12-01，施行日 2022-12-01。

> 第十七条　业主委员会有下列情形之一的，县级物业管理主管部门应当责令限期改正；拒不改正的，由县级物业管理主管部门、街道办事处（镇人民政府）指导、协助业主召开业主大会会议，调整或者重新选举业主委员会：
> （一）不能正常开展工作的；
> （二）成员人数不足总数二分之一的；
> （三）不依法履行职责，严重影响住宅小区和谐稳定的。
> 实行差额选举的业主委员会成员出现缺员时，可以从候补成员中按照得票多少顺序依次递补。

[第 17 条 · 限期改正和拒不改正后的会议协助 · 查看 Lean 形式化](南通市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正和拒不改正后的会议协助。不能正常工作、成员不足总数一半、或不依法履职且严重影响小区和谐稳定时应责令限期改正，拒不改正还触发指导协助义务 -/
def a17CorrectionRequired (members seats : Nat)
    (cannotWork failsDuties seriouslyAffectsStability : Bool) : Bool :=
  cannotWork || decide (2 * members < seats) ||
    (failsDuties && seriouslyAffectsStability)

def a17MeetingAssistanceRequired (members seats : Nat)
    (cannotWork failsDuties seriouslyAffectsStability refusesCorrection : Bool) : Bool :=
  a17CorrectionRequired members seats cannotWork failsDuties seriouslyAffectsStability &&
    refusesCorrection

theorem assistAfterRefusingUnderstaffingCorrection (members seats : Nat)
    (underHalf : 2 * members < seats) :
    a17CorrectionRequired members seats false false false = true ∧
    a17MeetingAssistanceRequired members seats false false false true = true := by
  simp [a17MeetingAssistanceRequired, a17CorrectionRequired, underHalf]

example : a17MeetingAssistanceRequired 2 5 false false false true = true := by decide
example : a17MeetingAssistanceRequired 3 6 false true false true = false := by decide
example : a17MeetingAssistanceRequired 2 5 false false false false = false := by decide
```

</details>

> 第五十三条　无物业管理的老旧住宅小区可以依托居民委员会实行自治管理。

[第 53 条 · 无物业管理的老旧住宅小区自治 · 查看 Lean 形式化](南通市住宅物业管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无物业管理的老旧住宅小区自治。无物业管理且属于老旧住宅小区时，可依托居民委员会实行自治管理 -/
def a53MayManageThroughResidentsCommittee
    (oldResidentialCommunity hasPropertyManagement : Bool) : Bool :=
  oldResidentialCommunity && !hasPropertyManagement

theorem residentsCommitteeRouteCharacterization
    (oldResidentialCommunity hasPropertyManagement : Bool) :
    a53MayManageThroughResidentsCommittee oldResidentialCommunity hasPropertyManagement =
      true ↔ oldResidentialCommunity = true ∧ hasPropertyManagement = false := by
  cases oldResidentialCommunity <;> cases hasPropertyManagement <;> decide

example : a53MayManageThroughResidentsCommittee true false = true := by decide
example : a53MayManageThroughResidentsCommittee true true = false := by decide
example : a53MayManageThroughResidentsCommittee false false = false := by decide
```

</details>

### [南通市全域旅游促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939)

索引公布日 2026-04-14，施行日 2026-05-01。

> 第十三条　市、沿江县级人民政府应当做好长江生态环境保护，依托沿江地区自然生态、滨江风貌等资源，打造具有长江文化特色的旅游项目。

[第 13 条 · 长江文化旅游项目 · 查看 Lean 形式化](南通市全域旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长江文化旅游项目。市人民政府和沿江县级人民政府并行落实生态环境保护和沿江资源利用 -/
inductive YangtzeGovernment where
  | city
  | riversideCounty
  | otherCounty

def yangtzeDutiesSatisfied (government : YangtzeGovernment)
    (protectsEcology buildsCulturalProjectUsingRiverResources : Bool) : Bool :=
  match government with
  | .city | .riversideCounty => protectsEcology && buildsCulturalProjectUsingRiverResources
  | .otherCounty => true

theorem riversideCountyNeedsCulturalProject (protectsEcology : Bool) :
    yangtzeDutiesSatisfied .riversideCounty protectsEcology false = false := by
  cases protectsEcology <;> rfl

example : yangtzeDutiesSatisfied .city true true = true := rfl
example : yangtzeDutiesSatisfied .riversideCounty true false = false := rfl
example : yangtzeDutiesSatisfied .otherCounty false false = true := rfl
```

</details>

> 第十六条　市、县级人民政府应当依托南通历史文化名城优势，有效保护、合理利用和科学管理历史文化街区、名镇名村、历史建筑等资源，加强历史名人资源的挖掘和利用，推动开发具有地方特色和历史文化内涵的旅游项目。

[第 16 条 · 历史文化名城旅游 · 查看 Lean 形式化](南通市全域旅游促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化名城旅游。市、县级人民政府对历史文化资源实行保护、合理利用和科学管理，并发掘利用历史名人资源，推动地方历史文化旅游项目开发 -/
def historicTourismDutiesSatisfied
    (protectsResources usesResourcesReasonably managesResourcesScientifically
      developsHistoricalFigureResources promotesLocalHistoricTourism : Bool) : Bool :=
  protectsResources && usesResourcesReasonably && managesResourcesScientifically &&
    developsHistoricalFigureResources && promotesLocalHistoricTourism

theorem historicTourismNeedsScientificManagement
    (protects uses develops promotes : Bool) :
    historicTourismDutiesSatisfied protects uses false develops promotes = false := by
  simp [historicTourismDutiesSatisfied]

example : historicTourismDutiesSatisfied true true true true true = true := rfl
example : historicTourismDutiesSatisfied true true false true true = false := rfl
```

</details>

> 第五十五条　本条例自2026年5月1日起施行。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [南通市养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c)

索引公布日 2024-12-10，施行日 2025-03-01。

> 第十五条　本市为老年人提供老有所养、老有所依所必需，并与经济社会发展水平相适应的基础性、普惠性、兜底性基本养老服务。

[第 15 条 · 基本养老服务 · 查看 Lean 形式化](南通市养老服务条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本养老服务。本市向老年人提供养老所必需且与经济社会发展水平相适应的基础性、普惠性、兜底性服务。 -/
def basicEldercareProvision (forOlderPeople meetsEssentialCareAndSupportNeeds fitsSocioeconomicDevelopment foundational broadlyAccessible safetyNet : Bool) : Bool :=
  forOlderPeople && meetsEssentialCareAndSupportNeeds && fitsSocioeconomicDevelopment && foundational && broadlyAccessible && safetyNet

theorem basicEldercareProvisionIff (forOlderPeople meetsEssentialCareAndSupportNeeds fitsSocioeconomicDevelopment foundational broadlyAccessible safetyNet : Bool) :
    basicEldercareProvision forOlderPeople meetsEssentialCareAndSupportNeeds fitsSocioeconomicDevelopment foundational broadlyAccessible safetyNet = true ↔ forOlderPeople = true ∧ meetsEssentialCareAndSupportNeeds = true ∧ fitsSocioeconomicDevelopment = true ∧ foundational = true ∧ broadlyAccessible = true ∧ safetyNet = true := by
  simp [basicEldercareProvision, Bool.and_eq_true, and_assoc]

example : basicEldercareProvision true true true true true true = true := by decide
example : basicEldercareProvision false true true true true true = false := by decide
example : basicEldercareProvision true false true true true true = false := by decide
example : basicEldercareProvision true true false true true true = false := by decide
example : basicEldercareProvision true true true false true true = false := by decide
example : basicEldercareProvision true true true true false true = false := by decide
example : basicEldercareProvision true true true true true false = false := by decide
```

</details>

> 第十七条　本市实行统一的老年人能力综合评估制度，评估结果在全市范围内互联互通、互认互享，作为老年人享受福利待遇、接受基本养老服务的重要依据。
> 老年人能力综合评估可以委托专业评估组织实施，民政部门应当依法加强对专业评估组织的监督管理。

[第 17 条 · 首款评估结果互认范围 · 查看 Lean 形式化](南通市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款评估结果互认范围。本市统一评估结果在本市范围内互认 -/
def recognizesAssessment (unifiedAssessment receivingInCity : Bool) : Bool :=
  unifiedAssessment && receivingInCity

theorem recognition_requires_local_scope (unifiedAssessment : Bool) :
    recognizesAssessment unifiedAssessment false = false := by
  cases unifiedAssessment <;> decide

example : recognizesAssessment true true = true := by decide
example : recognizesAssessment false true = false := by decide
```

</details>

> 第二十三条　本市发展社区嵌入式养老服务，在社区内嵌入不同规模和功能的养老服务和设施，为老年人提供便利可及的养老服务。
> 镇人民政府、街道办事处应当至少建设一家社区服务综合体，整合日间照料、短期托养、老年助餐、医养康养结合、养老顾问、行业指导、技能培训、紧急呼叫救援、康复辅具租赁等养老服务资源，提供综合性养老服务支持。

[第 23 条 · 第二款综合体数量要求 · 查看 Lean 形式化](南通市养老服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款综合体数量要求。镇政府、街道办事处均至少建设一家社区服务综合体 -/
def meetsComplexMinimum (townGovernment subdistrictOffice : Bool)
    (complexCount : Nat) : Bool :=
  (townGovernment || subdistrictOffice) && decide (1 ≤ complexCount)

theorem one_or_more_meets_minimum (townGovernment subdistrictOffice : Bool)
    (extra : Nat) (responsible : (townGovernment || subdistrictOffice) = true) :
    meetsComplexMinimum townGovernment subdistrictOffice (extra + 1) = true := by
  simp [meetsComplexMinimum, responsible]

example : meetsComplexMinimum false true 1 = true := by decide
example : meetsComplexMinimum true false 0 = false := by decide
```

</details>

### [南通市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5)

索引公布日 2024-04-03，施行日 2024-04-15。

> 第二十一条　市人民代表大会代表十人以上联名，可以向市人民代表大会提出地方性法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再决定是否列入会议议程。

[第 21 条 · 联名提案 · 查看 Lean 形式化](南通市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联名提案。市人大代表达到十人联名门槛时可以提出法规案。 -/
def meetsJointProposalThreshold (representatives : Nat) : Prop :=
  10 ≤ representatives

theorem jointProposalThreshold (n extra : Nat) (h : meetsJointProposalThreshold n) :
    meetsJointProposalThreshold (n + extra) := by
  unfold meetsJointProposalThreshold at *
  exact Nat.le_trans h (Nat.le_add_right n extra)

example : meetsJointProposalThreshold 10 := by unfold meetsJointProposalThreshold; decide
example : ¬ meetsJointProposalThreshold 9 := by unfold meetsJointProposalThreshold; decide
```

</details>

> 第四十九条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。

[第 49 条 · 主任会议可以决定终止审议的事由 · 查看 Lean 形式化](南通市制定地方性法规条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任会议可以决定终止审议的事由。因重大问题意见分歧搁置审议满一年，或者暂不付表决满一年仍未再列入议程，构成终止审议事由。 -/
def mayDecideToEndReview (onStandingCommitteeAgenda : Bool)
    (shelvedForMajorDisagreementMonths deferredWithoutVoteMonths : Option Nat)
    (relistedForReview : Bool) : Bool :=
  onStandingCommitteeAgenda &&
    (shelvedForMajorDisagreementMonths.any (fun months => 12 ≤ months) ||
      (deferredWithoutVoteMonths.any (fun months => 12 ≤ months) && !relistedForReview))

theorem relistedBillLacksDeferredGround (months : Nat) :
    mayDecideToEndReview true none (some months) true = false := by
  simp [mayDecideToEndReview]

example : mayDecideToEndReview true (some 12) none false = true := by decide
example : mayDecideToEndReview true none (some 12) false = true := by decide
example : mayDecideToEndReview true none (some 11) false = false := by decide
```

</details>

### [南通市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb)

索引公布日 2026-10-20，施行日 2026-11-01。

> 第八条　建设单位应当承担建筑垃圾污染防治费用，按照规定将建筑垃圾污染防治费用列入工程造价。
> 建设工程的建设单位在工程招标或者发包时，应当明确施工单位对施工现场建筑垃圾排放和分类管理的具体要求，在施工合同中明确施工单位的建筑垃圾污染防治责任。
> 拆除工程的建设单位应当将拆除工程发包给具有相应资质的施工单位，并按照前款规定，督促施工单位落实建筑垃圾污染防治责任。

[第 8 条 · 第三款 · 查看 Lean 形式化](南通市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。拆除工程的发包对象须具备相应资质，建设单位须督促落实污染防治责任 -/
def DemolitionAwardComplies (contractorQualified oversightPerformed : Bool) : Prop :=
  contractorQualified = true ∧ oversightPerformed = true

theorem demolitionAwardRequirements {qualified oversight : Bool}
    (h : DemolitionAwardComplies qualified oversight) :
    qualified = true ∧ oversight = true := h

example : DemolitionAwardComplies true true := by
  unfold DemolitionAwardComplies
  decide
example : ¬ DemolitionAwardComplies true false := by
  unfold DemolitionAwardComplies
  decide
```

</details>

> 第十条　施工单位或者运输单位应当在依法设置的建筑垃圾贮存、利用、处置场所或者批准的受纳地点处理建筑垃圾，并签订消纳合同。

[第 10 条 · 施工单位或运输单位处理建筑垃圾 · 查看 Lean 形式化](南通市建筑垃圾管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工单位或运输单位处理建筑垃圾。依法设置的贮存、利用、处置场所与批准的受纳地点是可选地点，且须签订消纳合同 -/
def ConstructionWasteDisposalComplies
    (lawfullyEstablishedSite approvedReceivingSite disposalContract : Bool) : Prop :=
  (lawfullyEstablishedSite = true ∨ approvedReceivingSite = true) ∧ disposalContract = true

theorem disposalRequiresContract (established approved : Bool) :
    ¬ ConstructionWasteDisposalComplies established approved false := by
  intro h
  cases h.2

example : ConstructionWasteDisposalComplies false true true := by
  unfold ConstructionWasteDisposalComplies
  decide
example : ¬ ConstructionWasteDisposalComplies true false false := by
  unfold ConstructionWasteDisposalComplies
  decide
example : ¬ ConstructionWasteDisposalComplies false false true := by
  unfold ConstructionWasteDisposalComplies
  decide
```

</details>

### [南通市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211)

索引公布日 2022-12-01，施行日 2023-03-01。

> 第十条　房屋装饰装修涉及改建、扩建或者改变外立面，依法需要办理规划许可和施工许可手续的，应当依照有关法律、法规的规定办理。

[第 10 条 · 装饰装修许可手续 · 查看 Lean 形式化](南通市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装饰装修许可手续。将改建、扩建和改变外立面建模为三种事实，并将依法需要办理规划许可和施工许可手续作为外部条件。 -/
def mustProcessRenovationPermits (rebuild expand exterior legallyRequired : Bool) : Bool :=
  (rebuild || expand || exterior) && legallyRequired

theorem exterior_change_with_legal_requirement (rebuild expand : Bool) :
    mustProcessRenovationPermits rebuild expand true true = true := by
  cases rebuild <;> cases expand <;> decide

example : mustProcessRenovationPermits false true false true = true := by decide
example : mustProcessRenovationPermits true false false false = false := by decide
```

</details>

> 第十七条　进行地下设施、管线、桩基、深基坑、爆破以及降低地下水位等施工，可能对周边房屋造成损坏的，建设单位在工程建设开工前，应当委托开展施工对相邻房屋影响鉴定。

[第 17 条 · 开工前鉴定 · 查看 Lean 形式化](南通市房屋安全管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开工前鉴定。条文范围内施工可能损坏周边房屋时，建设单位须在工程开工前完成对相邻房屋影响鉴定的委托。 -/
def housingAssessmentCompliance (coveredWork mayDamageNeighbors : Bool)
    (commissionDate : Option Nat) (startDate : Nat) : Prop :=
  coveredWork = true → mayDamageNeighbors = true →
    match commissionDate with
    | some day => day < startDate
    | none => False

theorem housingAssessmentCommissionDeadline (day start : Nat) :
    housingAssessmentCompliance true true (some day) start ↔ day < start := by
  simp [housingAssessmentCompliance]

example : housingAssessmentCompliance true true (some 4) 5 := by
  unfold housingAssessmentCompliance
  decide
example : ¬ housingAssessmentCompliance true true (some 5) 5 := by
  unfold housingAssessmentCompliance
  decide
example : ¬ housingAssessmentCompliance true true none 5 := by
  unfold housingAssessmentCompliance
  decide
```

</details>

> 第十九条　经鉴定属于危险房屋的，鉴定单位应当在向委托人出具鉴定报告的同时报告县级住房和城乡建设部门，县级住房和城乡建设部门应当及时向房屋使用安全责任人发出危险房屋治理通知书，并会同房屋所在地镇人民政府（街道办事处）督促指导房屋使用安全责任人及时治理。

[第 19 条 · 危险房屋鉴定后的报告和治理督促 · 查看 Lean 形式化](南通市房屋安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险房屋鉴定后的报告和治理督促。将同时报告、及时发出通知和会同所在地镇政府或街道办事处督促指导分别建模为履行事实。 -/
def dangerousHouseFollowupSatisfied
    (assessedDangerous reportedConcurrently timelyNotice jointGuidance : Bool) : Bool :=
  !assessedDangerous || (reportedConcurrently && timelyNotice && jointGuidance)

theorem dangerous_house_requires_concurrent_report :
    dangerousHouseFollowupSatisfied true false true true = false := by decide

example : dangerousHouseFollowupSatisfied true true true true = true := by decide
example : dangerousHouseFollowupSatisfied true true false true = false := by decide
```

</details>

### [南通市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789)

索引公布日 2022-01-25，施行日 2022-06-01。

> 第十八条　厉行节约、反对浪费，鼓励按需适量点餐或者取餐，践行“光盘行动”。
> 推进文明健康用餐，拒食野味，使用公筷公勺，推行分餐制。
> 餐饮经营者应当在显著位置张贴节约、文明健康用餐提示，采取措施防止食品浪费，提供公筷公勺和打包服务。

[第 18 条 · 餐饮经营者 · 查看 Lean 形式化](南通市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮经营者。分开记录显著提示、防浪费措施、公筷公勺和打包服务四项要求 -/
def diningCompliance (notice prevention utensils takeaway : Bool) : Bool :=
  notice && prevention && utensils && takeaway

theorem diningCompliance_givenServices (notice : Bool) :
    diningCompliance notice true true true = notice := by
  cases notice <;> decide

example : diningCompliance true true true true = true := by decide
example : diningCompliance true true true false = false := by decide
```

</details>

> 第二十四条　市、县（市、区）人民政府及其有关部门应当建立健全不文明行为的投诉、举报制度，向社会公布投诉、举报电话以及其他监督方式，依法及时受理、查处不文明行为，并对举报人、投诉人的个人信息予以保密。

[第 24 条 · 投诉举报制度 · 查看 Lean 形式化](南通市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报制度。记录制度建立健全、监督渠道公开、及时受理查处及个人信息保密 -/
def complaintCompliance (system disclosure timelyHandling confidentiality : Bool) : Bool :=
  system && disclosure && timelyHandling && confidentiality

theorem complaintCompliance_givenProcedure (confidentiality : Bool) :
    complaintCompliance true true true confidentiality = confidentiality := by
  cases confidentiality <;> decide

example : complaintCompliance true true true true = true := by decide
example : complaintCompliance true true true false = false := by decide
```

</details>

### [南通市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd)

索引公布日 2022-10-10，施行日 2023-02-01。

> 第十七条　政府投资建设的公共停车场的建设经费，应当按照停车场专项规划和年度建设计划，列入本级财政预算。
> 单独新建公共停车场的，在不改变用地性质、不减少停车泊位的前提下，可以按照规定比例合理配建洗车店、便利店等便民设施。
> 推行林荫停车场建设。采用地面停车形式的停车场，除管理用房、停车辅助设施、停车位及通道外的场地应当实施绿化，停车位应当采用绿化渗水铺装。

[第 17 条 · 第二款单独新建公共停车场配建便民设施 · 查看 Lean 形式化](南通市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款单独新建公共停车场配建便民设施。按照规定比例合理配建时，还须维持用地性质且不减少泊位。 -/
def mayAddParkingAmenities (standaloneNewPublicLot zoningUnchanged spacesPreserved ratioMet : Bool) : Bool :=
  standaloneNewPublicLot && zoningUnchanged && spacesPreserved && ratioMet

theorem amenitiesDisallowedWhenSpacesReduced (ratioMet : Bool) :
    mayAddParkingAmenities true true false ratioMet = false := rfl

example : mayAddParkingAmenities true true true true = true := rfl
example : mayAddParkingAmenities true false true true = false := rfl
```

</details>

> 第四十二条　实行政府定价、政府指导价的停车场应当按照规定设置免费停放时间并向社会公示，机械式立体停车设备除外。

[第 42 条 · 停车场免费停放时间及公示 · 查看 Lean 形式化](南通市机动车停车条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场免费停放时间及公示。政府定价或政府指导价的停车场须设置并公示免费停放时间，机械式立体停车设备除外。 -/
def freeTimeAndDisclosureRequired (governmentFixed governmentGuided mechanical : Bool) : Bool :=
  (governmentFixed || governmentGuided) && !mechanical

theorem mechanicalParkingExemptFromFreeTime (governmentFixed governmentGuided : Bool) :
    freeTimeAndDisclosureRequired governmentFixed governmentGuided true = false := by
  cases governmentFixed <;> cases governmentGuided <;> rfl

example : freeTimeAndDisclosureRequired false true false = true := rfl
example : freeTimeAndDisclosureRequired false false false = false := rfl
```

</details>

### [南通市水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第十八条　本市中心城区、县（市）城区范围内建设项目占用水域造成水域减少的，应当根据所占用水域的面积、容量及其对水域功能的不利影响，由建设单位或者个人就近兴建等效替代水域工程。等效替代水域工程经水行政主管部门验收合格后方可投入使用。

[第 18 条 · 城区建设项目占用水域 · 查看 Lean 形式化](南通市水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区建设项目占用水域。城区建设占用水域并造成水域减少时须就近建等效替代工程，替代工程投用前应由水行政主管部门验收合格 -/
def nearbyEquivalentReplacementRequired (inUrbanArea occupiesWater reducesWater : Bool) : Bool :=
  inUrbanArea && occupiesWater && reducesWater

def article18UseConditionMet (replacementRequired acceptedByWaterAuthority : Bool) : Bool :=
  !replacementRequired || acceptedByWaterAuthority

theorem replacement_use_requires_acceptance (inUrbanArea occupiesWater reducesWater : Bool)
    (h : nearbyEquivalentReplacementRequired inUrbanArea occupiesWater reducesWater = true)
    (acceptedByWaterAuthority : Bool)
    (hUse : article18UseConditionMet
      (nearbyEquivalentReplacementRequired inUrbanArea occupiesWater reducesWater)
      acceptedByWaterAuthority = true) :
    acceptedByWaterAuthority = true := by
  simpa [article18UseConditionMet, h] using hUse

example : article18UseConditionMet
    (nearbyEquivalentReplacementRequired true true true) true = true := by decide
example : article18UseConditionMet
    (nearbyEquivalentReplacementRequired true true true) false = false := by decide
```

</details>

> 第二十五条　市、县（市、区）人民政府应当以水利工程为依托，根据其风景资源与环境条件，对可以开展观光、娱乐、休闲、度假或者科普、文化、教育等活动的区域，建设水利风景区，并加强管理。

[第 25 条 · 水利风景区建设和管理 · 查看 Lean 形式化](南通市水利工程管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利风景区建设和管理。以水利工程为依托，按资源和环境条件判断区域能否开展所列活动之一 -/
def scenicAreaRequired (basedOnWaterWorks leisureSuitable educationalSuitable : Bool) : Bool :=
  basedOnWaterWorks && (leisureSuitable || educationalSuitable)

theorem recreation_or_education_qualifies (leisureSuitable educationalSuitable : Bool)
    (h : leisureSuitable = true ∨ educationalSuitable = true) :
    scenicAreaRequired true leisureSuitable educationalSuitable = true := by
  rcases h with h | h <;> simp [scenicAreaRequired, h]

example : scenicAreaRequired true false true = true := by decide
example : scenicAreaRequired true false false = false := by decide
```

</details>

### [南通市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae)

索引公布日 2025-12-09，施行日 2026-03-01。

> 第十一条　有固定生产经营场所的餐饮、购物、住宿、娱乐、休闲健身、医疗、教学、生产加工等个体工商户，应当依法履行单位消防安全职责，明确专职或者兼职消防安全员，按照相关标准配置消防设施、器材，设置消防安全标志，并定期检验、维护，保持完好有效。
> 符合消防安全重点单位界定标准的个体工商户，应当依法履行消防安全重点单位的消防安全职责，承担单位法律责任。

[第 11 条 · 个体工商户消防职责 · 查看 Lean 形式化](南通市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个体工商户消防职责。区分固定场所个体工商户的安全员安排与符合重点单位标准者的额外消防职责。 -/
def mustDesignateOfficer (individualBusiness fixedSite : Bool) : Bool :=
  individualBusiness && fixedSite

def owesKeyUnitDuties (individualBusiness meetsKeyUnitStandard : Bool) : Bool :=
  individualBusiness && meetsKeyUnitStandard

theorem fixed_site_and_key_standard_trigger_both :
    mustDesignateOfficer true true = true ∧ owesKeyUnitDuties true true = true :=
  ⟨rfl, rfl⟩

example : mustDesignateOfficer true false = false := rfl
example : owesKeyUnitDuties true false = false := rfl
```

</details>

> 第二十九条　市、县级人民政府应当将智慧消防纳入智慧城市总体布局，统一规划、建设和管理。
> 推动大数据、物联网等现代信息技术在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用，加强信息共享，提升火灾预防、扑救和应急救援水平。
> 消防救援部门可以按照相关规定通过现代信息技术开展消防监督检查，对消防控制室值班、消防设施维护保养检测、消防设施运行、预案制定以及演练等消防管理情况进行非现场监管。

[第 29 条 · 智慧城市规划与消防治理 · 查看 Lean 形式化](南通市消防条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧城市规划与消防治理。提取市、县级人民政府将智慧消防纳入智慧城市总体布局并统一规划、建设、管理的义务。 -/
inductive SmartFireAuthority where
  | cityGovernment
  | countyLevelGovernment
  | other

def owesSmartFireIntegration : SmartFireAuthority → Bool
  | .cityGovernment | .countyLevelGovernment => true
  | .other => false

theorem city_and_county_owe_smart_fire_integration :
    owesSmartFireIntegration .cityGovernment = true ∧
      owesSmartFireIntegration .countyLevelGovernment = true :=
  ⟨rfl, rfl⟩

example : owesSmartFireIntegration .countyLevelGovernment = true := rfl
example : owesSmartFireIntegration .other = false := rfl
```

</details>

> 第四十条　电动轻便摩托车、电动摩托车、电动三轮车的消防安全管理及其法律责任，适用本条例关于电动自行车的相关规定。

[第 40 条 · 电动车消防条文适用 · 查看 Lean 形式化](南通市消防条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车消防条文适用。电动轻便摩托车、电动摩托车和电动三轮车适用电动自行车的消防安全管理和法律责任规定。 -/
inductive ElectricVehicleKind where
  | electricMoped | electricMotorcycle | electricTricycle | other
  deriving DecidableEq
def extendsBicycleFireRules (kind : ElectricVehicleKind) : Bool := kind != .other
theorem electricVehicleFireRulesApply (kind : ElectricVehicleKind) :
    extendsBicycleFireRules kind = true ↔ kind ≠ .other := by
  cases kind <;> decide
example : extendsBicycleFireRules .electricTricycle = true := by decide
example : extendsBicycleFireRules .other = false := by decide
```

</details>

### [南通市濠河风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02)

索引公布日 2022-06-08，施行日 2022-07-01。

> 第十七条　风景区内已经建设的各类建（构）筑物和设施，不符合规划要求的，应当按照有关法律、法规有计划地进行改造或者迁出；违法建设的建（构）筑物和设施应当依法予以拆除。

[第 17 条 · 风景区既有建（构）筑物和设施 · 查看 Lean 形式化](南通市濠河风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区既有建（构）筑物和设施。区内既有对象不符合规划要求时触发有计划改造或迁出的要求。违法建设依法拆除属于本款另外规定的义务。 -/
def planningRemedyRequired (inScenicArea alreadyBuilt compliesWithPlan : Bool) : Bool :=
  inScenicArea && alreadyBuilt && !compliesWithPlan

theorem compliantExistingNeedsNoPlanningRemedy :
    planningRemedyRequired true true true = false := by decide

example : planningRemedyRequired true true false = true := by decide
example : planningRemedyRequired false true false = false := by decide
example : planningRemedyRequired true false false = false := by decide
```

</details>

> 第十八条　风景区内的濠河水体、濠河两岸生态景观、古树名木、文物保护单位、历史文化街区、历史建（构）筑物、历史风貌建筑、历史遗址、历史地名、名人故居、宗教活动场所、文博场馆等自然、人文景观以及非物质文化遗产，均属于受保护的风景名胜资源。

[第 18 条 · 风景名胜资源 · 查看 Lean 形式化](南通市濠河风景名胜区条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜资源。在景区内，明列的自然、人文景观及非物质文化遗产均属保护资源。 -/
inductive HaoheResource where
  | waterBody | banksEcology | historicTrees | protectedRelics
  | historicDistrict | historicStructure | historicStyleBuilding | historicSite
  | historicPlaceName | notableResidence | religiousSite | culturalVenue
  | otherNaturalOrCulturalLandscape | intangibleHeritage | outsideListedResourceTypes
  deriving DecidableEq

def protectedHaoheResource (insideScenicArea : Bool) (resource : HaoheResource) : Bool :=
  insideScenicArea && (resource != .outsideListedResourceTypes)

theorem intangibleHeritageWithinScenicArea (insideScenicArea : Bool) :
    protectedHaoheResource insideScenicArea .intangibleHeritage = true ↔
      insideScenicArea = true := by
  cases insideScenicArea <;> decide

example : protectedHaoheResource true .historicDistrict = true := by decide
example : protectedHaoheResource false .historicDistrict = false := by decide
example : protectedHaoheResource true .outsideListedResourceTypes = false := by decide
```

</details>

> 第二十一条　风景区内具备条件的公园、名人故居、历史遗址、文博场馆、体育场馆等场所应当向公众开放。
> 风景区核心景区内的公共绿地、广场、道路等应当对公众开放，任何单位和个人不得擅自围圈、封堵。

[第 21 条 · 风景区场所向公众开放 · 查看 Lean 形式化](南通市濠河风景名胜区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区场所向公众开放。风景区内本条第一款所列类型且具备开放条件的场所应当向公众开放，核心景区内的公共绿地、广场、道路等亦应当开放。 -/
def publicOpeningRequired
    (inScenicArea listedVenue meetsOpeningConditions inCore publicSpace : Bool) : Bool :=
  inScenicArea && ((listedVenue && meetsOpeningConditions) || (inCore && publicSpace))

theorem corePublicSpaceRequiresOpening (listedVenue meetsOpeningConditions : Bool) :
    publicOpeningRequired true listedVenue meetsOpeningConditions true true = true := by
  cases listedVenue <;> cases meetsOpeningConditions <;> decide

example : publicOpeningRequired true true true false false = true := by decide
example : publicOpeningRequired true true false false false = false := by decide
example : publicOpeningRequired true false false true false = false := by decide
```

</details>

### [南通市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第四条　禁止在本市市区下列区域燃放烟花爆竹：
> （一）濠北路、濠东路、城山路、青年中路、跃龙路、濠西路形成的闭合区域；
> （二）滨江公园北边界、长江中路、跃龙南路、花园路、园林路、裤子港河、长江形成的闭合区域。
> 本市市区其他禁止燃放烟花爆竹的区域，由市人民政府根据实际情况确定，并向社会公布。
> 需要对本市市区禁止燃放烟花爆竹的区域和时间临时调整的，由市人民政府决定并向社会公布。

[第 4 条 · 市区禁放区域确定与临时调整的公告程序 · 查看 Lean 形式化](南通市烟花爆竹燃放管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区禁放区域确定与临时调整的公告程序。市政府根据实际情况确定市区其他禁放区域并向社会公布。市区禁放区域和时间需要临时调整的，由市政府决定并向社会公布。 -/
inductive MunicipalDecisionKind where
  | designateOtherArea
  | temporaryAdjustment

def municipalDecisionProcedure
    (kind : MunicipalDecisionKind) (actualConditions municipalDecision published : Bool) : Bool :=
  match kind with
  | .designateOtherArea => actualConditions && municipalDecision && published
  | .temporaryAdjustment => municipalDecision && published

theorem publication_required_for_either_decision
    (kind : MunicipalDecisionKind) (conditions decision : Bool) :
    municipalDecisionProcedure kind conditions decision false = false := by
  cases kind <;> simp [municipalDecisionProcedure]

example : municipalDecisionProcedure .designateOtherArea true true true = true := by decide
example : municipalDecisionProcedure .temporaryAdjustment true false true = false := by decide
```

</details>

> 第六条　禁止在下列时间燃放烟花爆竹：
> （一）中考、高考期间；
> （二）市人民政府发布的重污染天气预警期间；
> （三）市、县（市、区）人民政府发布的重大活动保障期间。

[第 6 条 · 行政发布主体 · 查看 Lean 形式化](南通市烟花爆竹燃放管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政发布主体。重污染天气预警的发布主体为市政府，重大活动保障期间的发布主体包括市政府及县级政府。 -/
inductive PublishedPeriodKind where
  | pollutionWarning
  | majorEvent

inductive PublishingAuthority where
  | municipal
  | countyLevel
  | other

def listedPeriodPublisher (kind : PublishedPeriodKind) (authority : PublishingAuthority) : Bool :=
  match kind, authority with
  | _, .municipal => true
  | .majorEvent, .countyLevel => true
  | _, _ => false

theorem county_authority_for_event_period :
    listedPeriodPublisher .majorEvent .countyLevel = true := by decide

example : listedPeriodPublisher .pollutionWarning .municipal = true := by decide
example : listedPeriodPublisher .pollutionWarning .countyLevel = false := by decide
```

</details>

> 第八条　县（市）人民政府可以根据实际情况，确定本行政区域内禁止燃放烟花爆竹的区域或者限制燃放烟花爆竹的区域、时间和种类，并向社会公布。

[第 8 条 · 县（市）人民政府确定燃放管理措施后的公布义务 · 查看 Lean 形式化](南通市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）人民政府确定燃放管理措施后的公布义务。县（市）人民政府确定禁放区域，或确定限放的区域、时间和种类后，应向社会公布。 -/
def publicationRequired08 (determinedProhibitedArea determinedRestrictions : Bool) : Bool :=
  determinedProhibitedArea || determinedRestrictions

theorem publication_required_after_restriction (b : Bool) :
    publicationRequired08 b true = true := by
  cases b <;> decide

example : publicationRequired08 true false = true := by decide
example : publicationRequired08 false false = false := by decide
```

</details>

> 第十一条　烟花爆竹批发企业应当建立并严格执行采购、销售流向登记制度，向生产企业采购符合质量标准的烟花爆竹，不得向限制燃放烟花爆竹区域的零售经营者供应禁止燃放种类的烟花爆竹。

[第 11 条 · 批发企业登记制度 · 查看 Lean 形式化](南通市烟花爆竹燃放管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发企业登记制度。批发企业应当建立并严格执行采购、销售流向登记制度。 -/
def wholesaleRegistrationCompliance (established strictlyEnforced : Bool) : Bool :=
  established && strictlyEnforced

theorem registration_requires_establishment_and_enforcement (established strictlyEnforced : Bool) :
    wholesaleRegistrationCompliance established strictlyEnforced = true ↔
      established = true ∧ strictlyEnforced = true := by
  cases established <;> cases strictlyEnforced <;> decide

example : wholesaleRegistrationCompliance true true = true := by decide
example : wholesaleRegistrationCompliance true false = false := by decide
```

</details>

> 第十三条　宾馆、饭店以及歌舞娱乐场所对在其市容环境卫生责任区内违法燃放烟花爆竹的行为，应当予以劝阻，并及时向公安部门报告。

[第 13 条 · 经营场所在环境卫生责任区内的劝阻与报告 · 查看 Lean 形式化](南通市烟花爆竹燃放管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所在环境卫生责任区内的劝阻与报告。宾馆、饭店和歌舞娱乐场所发现其市容环境卫生责任区内违法燃放时，应劝阻并及时向公安部门报告。 -/
def venueDuties13 (listedVenue inResponsibilityArea unlawfulDischarge : Bool) : Bool × Bool :=
  let triggered := listedVenue && inResponsibilityArea && unlawfulDischarge
  (triggered, triggered)

theorem duties_triggered_in_responsibility_area :
    venueDuties13 true true true = (true, true) := by decide

example : venueDuties13 true false true = (false, false) := by decide
example : venueDuties13 true true false = (false, false) := by decide
example : venueDuties13 false true true = (false, false) := by decide
```

</details>

### [南通市生态环境损害赔偿程序规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二条　本规定所称生态环境损害，是指因污染环境、破坏生态造成大气、地表水、地下水、土壤、森林等环境要素和植物、动物、微生物等生物要素的不利改变，以及上述要素构成的生态系统功能退化。

[第 2 条 · 生态环境损害的定义 · 查看 Lean 形式化](南通市生态环境损害赔偿程序规定.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境损害的定义。污染环境或者破坏生态造成环境要素或生物要素的不利改变，或者造成生态系统功能退化，构成本条所称损害。 -/
def ecologicalDamage (pollution destruction environmentalChange biologicalChange degradation : Bool) : Bool :=
  (pollution || destruction) && (environmentalChange || biologicalChange || degradation)

theorem damage_requires_cause_and_effect (p d e b g : Bool) :
    ecologicalDamage p d e b g = true ↔ (p = true ∨ d = true) ∧ (e = true ∨ b = true ∨ g = true) := by
  cases p <;> cases d <;> cases e <;> cases b <;> cases g <;> decide

example : ecologicalDamage false true false false true = true := by decide
example : ecologicalDamage false false true true true = false := by decide
```

</details>

> 第十条　存在下列情形之一的，赔偿权利人指定的部门或者机构可以不启动生态环境损害赔偿程序；已经启动的，可以终止程序：
> （一）赔偿权利人指定的部门或者机构认为损害后果显著轻微，不需要赔偿；
> （二）承担赔偿义务的法人终止、非法人组织解散或者自然人死亡，且无财产可供执行；
> （三）赔偿义务人已经履行赔偿义务，或者赔偿权利人的索赔请求被生效裁判文书涵盖；
> （四）其他依法可以不启动或者终止的情形。

[第 10 条 · 赔偿程序启动与终止的裁量 · 查看 Lean 形式化](南通市生态环境损害赔偿程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿程序启动与终止的裁量。四类例外择一成立，按程序是否已启动区分可不启动与可终止。 -/
def groundsForDiscretion (manifestlyMinor compensationUnneeded obligorCeased
    noExecutableAssets alreadyPerformed coveredByFinalJudgment otherLegalGround : Bool) : Bool :=
  (manifestlyMinor && compensationUnneeded) || (obligorCeased && noExecutableAssets) ||
    alreadyPerformed || coveredByFinalJudgment || otherLegalGround

def mayDeclineToStart (started grounds : Bool) : Bool := !started && grounds

def mayTerminate (started grounds : Bool) : Bool := started && grounds

theorem termination_of_no_executable_assets (minor unneeded performed covered other : Bool) :
    mayTerminate true (groundsForDiscretion minor unneeded true true performed covered other) = true := by
  cases minor <;> cases unneeded <;> rfl

example : mayTerminate true (groundsForDiscretion false false true false false false false) = false := rfl
example : mayDeclineToStart false (groundsForDiscretion false false false false false true false) = true := rfl
example : mayTerminate false (groundsForDiscretion false false false false false true false) = false := rfl
```

</details>

> 第十五条　在签订生态环境损害赔偿协议前，赔偿义务人要求先行开展生态环境修复，赔偿权利人指定的部门或者机构经审查认为损害事实清楚、修复方案合理的，可以同意其开展修复，并进行修复过程监督和效果评估。

[第 15 条 · 协议签订前的先行修复 · 查看 Lean 形式化](南通市生态环境损害赔偿程序规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协议签订前的先行修复。义务人提出请求，指定部门或机构经审查认为事实清楚、方案合理的，可以同意。开展修复时进行过程监督和效果评估。 -/
def mayApproveEarlyRestoration (beforeAgreement requested factsClear planReasonable : Bool) : Bool :=
  beforeAgreement && requested && factsClear && planReasonable

def restorationFollowUp (restorationUnderApproval processSupervised effectAssessed : Bool) : Bool :=
  !restorationUnderApproval || (processSupervised && effectAssessed)

theorem early_restoration_conditions {beforeAgreement requested factsClear planReasonable : Bool}
    (h : mayApproveEarlyRestoration beforeAgreement requested factsClear planReasonable = true) :
    beforeAgreement = true ∧ requested = true ∧ factsClear = true ∧ planReasonable = true := by
  cases beforeAgreement <;> cases requested <;> cases factsClear <;> cases planReasonable <;>
    simp_all [mayApproveEarlyRestoration]

example : mayApproveEarlyRestoration true true true true = true := rfl
example : mayApproveEarlyRestoration true true true false = false := rfl
example : restorationFollowUp true true false = false := rfl
```

</details>

### [南通市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第五条　村（居）民委员会可以推动制定有关畜禽养殖污染防治的村规民约，发现畜禽养殖污染行为的，应当及时制止并向镇人民政府（街道办事处）或者生态环境主管部门报告。

[第 5 条 · 村（居）民委员会发现污染行为后的行政协助 · 查看 Lean 形式化](南通市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会发现污染行为后的行政协助。发现所述污染行为时应及时制止并向法定对象之一报告 -/
def article5Response (discovered stopped reportedToTownOrStreet reportedToEnvironment : Bool) : Bool :=
  !discovered || (stopped && (reportedToTownOrStreet || reportedToEnvironment))

theorem article5_discovery_requires_intervention_and_report
    (stopped reportedToTownOrStreet reportedToEnvironment : Bool) :
    article5Response true stopped reportedToTownOrStreet reportedToEnvironment = true ↔
      stopped = true ∧ (reportedToTownOrStreet = true ∨ reportedToEnvironment = true) := by
  simp [article5Response]

example : article5Response true true false true = true := rfl
example : article5Response true true false false = false := rfl
example : article5Response true false true false = false := rfl
```

</details>

> 第七条　县级人民政府应当依法组织划定畜禽禁止养殖区域、限制养殖区域，并向社会公布。
> 畜禽养殖专业户不得在畜禽禁止养殖区域内从事畜禽养殖活动。
> 畜禽限制养殖区域内不得新增畜禽养殖专业户，已有的畜禽养殖专业户不得扩大养殖规模。
> 畜禽禁止养殖区域内已有的畜禽养殖专业户，由县级人民政府依法组织关闭，致使其遭受经济损失的，依法予以补偿。

[第 7 条 · 第一款县级人民政府的区域划定和公开职责 · 查看 Lean 形式化](南通市畜禽养殖污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款县级人民政府的区域划定和公开职责。县级人民政府应依法组织划定禁止和限制区域，并向社会公布 -/
def article7GovernmentDuty (lawfullyDelimitedProhibited lawfullyDelimitedRestricted publiclyAnnounced : Bool) : Bool :=
  lawfullyDelimitedProhibited && lawfullyDelimitedRestricted && publiclyAnnounced

theorem article7_delimitation_without_publication_incomplete
    (lawfullyDelimitedProhibited lawfullyDelimitedRestricted : Bool) :
    article7GovernmentDuty lawfullyDelimitedProhibited lawfullyDelimitedRestricted false = false := by
  simp [article7GovernmentDuty]

example : article7GovernmentDuty true true true = true := rfl
example : article7GovernmentDuty true true false = false := rfl
example : article7GovernmentDuty true false true = false := rfl
```

</details>

> 第十三条　对染疫畜禽及其粪便、尸体等废弃物，应当依法进行无害化处理，不得随意处置。

[第 13 条 · 法定处置义务 · 查看 Lean 形式化](南通市畜禽养殖污染防治条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定处置义务。染疫畜禽及其粪便、尸体等废弃物须依法无害化处理并禁止随意处置。 -/
def animalWasteHandlingComplies (covered lawfulHarmlessTreatment arbitraryDisposal : Bool) : Bool :=
  !covered || (lawfulHarmlessTreatment && !arbitraryDisposal)

theorem coveredAnimalWasteRequiresLawfulDisposal (lawfulHarmlessTreatment arbitraryDisposal : Bool) :
    animalWasteHandlingComplies true lawfulHarmlessTreatment arbitraryDisposal = true ↔
      lawfulHarmlessTreatment = true ∧ arbitraryDisposal = false := by
  cases lawfulHarmlessTreatment <;> cases arbitraryDisposal <;> decide

example : animalWasteHandlingComplies true true false = true := by decide
example : animalWasteHandlingComplies true true true = false := by decide
example : animalWasteHandlingComplies true false false = false := by decide
```

</details>

### [南通市知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa)

索引公布日 2024-12-09，施行日 2025-04-26。

> 第二十六条　市场监督管理（知识产权）部门、公安机关等可以依托高等学校、科研院所、知识产权鉴定机构等组织，组建商业秘密保护智库；指导和支持市场主体建立符合行业特点和自身技术要求的商业秘密保护管理制度。

[第 26 条 · 商业秘密保护管理制度 · 查看 Lean 形式化](南通市知识产权促进和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业秘密保护管理制度。就本条所称管理制度，分别考查行业特点和市场主体自身技术要求 -/
def secretManagementFit (industryFit ownTechnicalFit : Bool) : Bool :=
  industryFit && ownTechnicalFit

theorem secretSystemRequiresOwnTechnicalFit :
    secretManagementFit true false = false := by decide

example : secretManagementFit true true = true := by decide
example : secretManagementFit false true = false := by decide
```

</details>

> 第三十一条　负有知识产权管理职责的部门、人民法院、人民检察院、公安机关等可以选聘技术调查员，提出技术调查意见，为认定技术事实提供参考。

[第 31 条 · 技术调查意见的参考用途 · 查看 Lean 形式化](南通市知识产权促进和保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术调查意见的参考用途。以本条列举机关选聘技术调查员并提出意见为背景，考查意见用于认定技术事实时的参考角色 -/
inductive TechnicalOpinionUse
  | technicalFactReference
  | substitutesForFactFinding
  deriving DecidableEq

def isArticle31Use (appointedTechnicalInvestigator : Bool) (use : TechnicalOpinionUse) : Bool :=
  appointedTechnicalInvestigator && decide (use = .technicalFactReference)

theorem courtTechnicalOpinionForReference :
    isArticle31Use true .technicalFactReference = true := by decide

example : isArticle31Use false .technicalFactReference = false := by decide
example : isArticle31Use true .substitutesForFactFinding = false := by decide
```

</details>

### [南通市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47)

索引公布日 2023-12-11，施行日 2024-01-01。

> 第八条　支持企业建设应用基础研究实验室，与科研机构、高等学校等开展应用基础研究合作、联合申报自然科学基金项目，以应用研究带动基础研究，促进基础研究与应用研究、成果转化融通发展。

[第 8 条 · 企业应用基础研究支持 · 查看 Lean 形式化](南通市科技创新促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业应用基础研究支持。以企业为支持对象，列举建设应用基础研究实验室、与科研机构或高校等开展应用基础研究合作、联合申报自然科学基金项目。 -/
def listedResearchSupport (enterprise lab cooperation jointFundApplication : Bool) : Bool :=
  enterprise && (lab || cooperation || jointFundApplication)

theorem joint_application_is_supported (lab cooperation : Bool) :
    listedResearchSupport true lab cooperation true = true := by
  cases lab <;> cases cooperation <;> decide

example : listedResearchSupport true false true false = true := by decide
example : listedResearchSupport true false false false = false := by decide
```

</details>

> 第四十九条　市、县（市、区）人民政府应当对在科技创新活动中做出突出贡献的单位和个人，按照规定给予奖励。
> 鼓励国内外的组织和个人设立科学技术奖项，对科技创新活动予以奖励。

[第 49 条 · 第一款依规定奖励 · 查看 Lean 形式化](南通市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款依规定奖励。科技创新活动中的突出贡献与规定条件共同作为奖励判断的输入。 -/
def innovationReward (outstandingContribution prescribedConditionsMet : Bool) : Bool :=
  outstandingContribution && prescribedConditionsMet

theorem rewardConditions (outstandingContribution prescribedConditionsMet : Bool) :
    innovationReward outstandingContribution prescribedConditionsMet = true ↔
      outstandingContribution = true ∧ prescribedConditionsMet = true := by
  cases outstandingContribution <;> cases prescribedConditionsMet <;> decide

example : innovationReward true true = true := by decide
example : innovationReward false true = false := by decide
example : innovationReward true false = false := by decide
```

</details>

> 第五十三条　利用财政性资金设立的科研机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但尽到合理注意义务和监督管理职责，未牟取非法利益的，不作负面评价，免除其决策责任。

[第 53 条 · 科研创新探索中的决策责任 · 查看 Lean 形式化](南通市科技创新促进条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研创新探索中的决策责任。财政性资金设立的科研机构、高校和企业的相关负责人，在规定活动中创新探索发生决策失误或偏差，已尽合理注意义务和监督管理职责并未牟取非法利益的，不作负面评价并免除决策责任。 -/
def innovationDecisionProtections
    (coveredInstitution coveredActivity exploration error deviation dueCare supervision illegalBenefit : Bool) :
    Bool × Bool :=
  let qualifies := coveredInstitution && coveredActivity && exploration && (error || deviation) &&
    dueCare && supervision && !illegalBenefit
  (qualifies, qualifies)

theorem illegal_benefit_excludes_protections
    (institution activity exploration error deviation care supervision : Bool) :
    innovationDecisionProtections institution activity exploration error deviation care supervision true =
      (false, false) := by
  simp [innovationDecisionProtections]

example : innovationDecisionProtections true true true false true true true false =
    (true, true) := by decide
example : innovationDecisionProtections true true true true false true false false =
    (false, false) := by decide
```

</details>

> 第五十四条　科学技术人员在承担探索性强、风险度高的科技创新活动中依法履职、勤勉尽责，但由于客观原因未达到预期目标的，经立项部门组织认定，可以按照规定免除相关责任，不影响其绩效考核、评先评优、职务职级晋升、职称评聘和表彰奖励。

[第 54 条 · 探索性、高风险科技创新活动的责任豁免 · 查看 Lean 形式化](南通市科技创新促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探索性、高风险科技创新活动的责任豁免。以科技人员为适用主体，判断依法履职、勤勉尽责、因客观原因未达预期目标及立项部门组织认定等条件。 -/
def eligibleForInnovationExemption
    (exploratory highRisk lawful diligent objectivelyMissedTarget recognizedByInitiatingDepartment : Bool) : Bool :=
  exploratory && highRisk && lawful && diligent &&
    objectivelyMissedTarget && recognizedByInitiatingDepartment

theorem recognitionRequired (exploratory highRisk lawful diligent objectivelyMissedTarget : Bool) :
    eligibleForInnovationExemption exploratory highRisk lawful diligent objectivelyMissedTarget false = false := by
  simp [eligibleForInnovationExemption]

example : eligibleForInnovationExemption true true true true true true = true := by decide
example : eligibleForInnovationExemption true true true true true false = false := by decide
example : eligibleForInnovationExemption true true true true false true = false := by decide
```

</details>

### [南通市网络餐饮服务食品安全监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8)

索引公布日 2024-12-10，施行日 2025-03-01。

> 第八条　入网餐饮服务提供者的经营场所应当具备相对独立的分餐打包区域和外卖取餐区域。

[第 8 条 · 入网餐饮服务提供者经营场所 · 查看 Lean 形式化](南通市网络餐饮服务食品安全监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入网餐饮服务提供者经营场所。同时具备相对独立的分餐打包区域和外卖取餐区域。 -/
def requiredAreas (packingArea pickupArea : Bool) : Bool :=
  packingArea && pickupArea

theorem missingPickupArea (packingArea : Bool) :
    requiredAreas packingArea false = false := by
  cases packingArea <;> rfl

example : requiredAreas true true = true := rfl
example : requiredAreas false true = false := rfl
```

</details>

> 第九条　入网餐饮服务提供者应当使用开启后无法复原的封签或者具备封签功能的食品包装物对配送的食品予以封口。未封口或者封签损坏的，配送人员有权拒绝配送，消费者有权拒绝接收。

[第 9 条 · 入网餐饮配送的食品封口和拒绝权 · 查看 Lean 形式化](南通市网络餐饮服务食品安全监督管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入网餐饮配送的食品封口和拒绝权。使用开启后无法复原的封签或具备封签功能的包装物封口。未封口或封签损坏时，配送人员可拒绝配送，消费者可拒绝接收。 -/
def packagingMeetsSealingRequirement (sealed tamperEvidentSeal sealingPackage : Bool) : Bool :=
  sealed && (tamperEvidentSeal || sealingPackage)

def foodDeliveryRefusalRights (sealed damagedSeal : Bool) : Bool × Bool :=
  let canRefuse := !sealed || damagedSeal
  (canRefuse, canRefuse)

theorem damagedSealAllowsBothRefusals (sealed : Bool) :
    foodDeliveryRefusalRights sealed true = (true, true) := by
  cases sealed <;> rfl

example : foodDeliveryRefusalRights false false = (true, true) := rfl
example : foodDeliveryRefusalRights true false = (false, false) := rfl
example : packagingMeetsSealingRequirement true false true = true := rfl
example : packagingMeetsSealingRequirement false true false = false := rfl
```

</details>

### [南通市质量促进条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603)

索引公布日 2021-06-07，施行日 2021-09-01。

> 第十八条　加强城市轨道交通等公共交通基础设施建设，优化线路、站点。扩大公交专用道规模，提高公交优先通行交叉口设置比例。
> 优化公交场站设施建设，新建、改建的城市主干道应当设置港湾式公交站台，推广设置电子站牌。

[第 18 条 · 第二款港湾式公交站台义务 · 查看 Lean 形式化](南通市质量促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款港湾式公交站台义务。城市主干道在新建或改建时应当设置港湾式公交站台。 -/
def busBayRequired (arterial newConstruction reconstruction : Bool) : Bool :=
  arterial && (newConstruction || reconstruction)

theorem reconstructionRequiresBusBay (newConstruction : Bool) :
    busBayRequired true newConstruction true = true := by
  cases newConstruction <;> rfl

example : busBayRequired true true false = true := rfl
example : busBayRequired false true true = false := rfl
example : busBayRequired true false false = false := rfl
```

</details>

> 第二十五条　建立计量工作联席会议制度，构建协调统一的计量工作体系。
> 加强现代测量体系建设，建立符合产业结构的计量科技基础服务、产业计量测试体系、区域计量支撑体系，计量标准和量传溯源体系覆盖率应当不低于省有关标准。
> 完善贸易结算、安全防护、医疗卫生、环境监测等领域社会公用计量标准，重点管理计量器具受检率应当不低于省有关标准。

[第 25 条 · 第二、三款两项省级标准 · 查看 Lean 形式化](南通市质量促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款两项省级标准。计量标准和量传溯源体系覆盖率、重点管理计量器具受检率分别不得低于相应省级标准。 -/
def metrologyRatesMeetStandards
    (coverage inspection coverageStandard inspectionStandard : Nat) : Prop :=
  coverageStandard ≤ coverage ∧ inspectionStandard ≤ inspection

theorem inspectionShortfallPreventsJointCompliance
    {coverage inspection coverageStandard inspectionStandard : Nat}
    (shortfall : inspection < inspectionStandard) :
    ¬ metrologyRatesMeetStandards coverage inspection coverageStandard inspectionStandard :=
  fun compliance => Nat.not_lt_of_ge compliance.2 shortfall

example : metrologyRatesMeetStandards 95 90 95 90 := by
  unfold metrologyRatesMeetStandards
  decide
example : ¬ metrologyRatesMeetStandards 100 89 95 90 := by
  unfold metrologyRatesMeetStandards
  decide
```

</details>

> 第二十八条　建设质量基础设施一站式服务平台，为企业质量促进提供检验检测、标准化、计量检定、认证认可、质量管理等服务。

[第 28 条 · 一站式质量服务 · 查看 Lean 形式化](南通市质量促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一站式质量服务。建设一站式质量基础设施平台，向企业提供检验检测、标准化、计量检定、认证认可、质量管理等服务。 -/
def qualityServicePlatform (oneStopPlatform servesEnterpriseQuality inspectionTesting standardization metrologyVerification certificationAndAccreditation qualityManagement : Bool) : Bool :=
  oneStopPlatform && servesEnterpriseQuality && inspectionTesting && standardization && metrologyVerification && certificationAndAccreditation && qualityManagement

theorem qualityServicePlatformIff (oneStopPlatform servesEnterpriseQuality inspectionTesting standardization metrologyVerification certificationAndAccreditation qualityManagement : Bool) :
    qualityServicePlatform oneStopPlatform servesEnterpriseQuality inspectionTesting standardization metrologyVerification certificationAndAccreditation qualityManagement = true ↔ oneStopPlatform = true ∧ servesEnterpriseQuality = true ∧ inspectionTesting = true ∧ standardization = true ∧ metrologyVerification = true ∧ certificationAndAccreditation = true ∧ qualityManagement = true := by
  simp [qualityServicePlatform, Bool.and_eq_true, and_assoc]

example : qualityServicePlatform true true true true true true true = true := by decide
example : qualityServicePlatform false true true true true true true = false := by decide
example : qualityServicePlatform true false true true true true true = false := by decide
example : qualityServicePlatform true true false true true true true = false := by decide
example : qualityServicePlatform true true true false true true true = false := by decide
example : qualityServicePlatform true true true true false true true = false := by decide
example : qualityServicePlatform true true true true true false true = false := by decide
example : qualityServicePlatform true true true true true true false = false := by decide
```

</details>

### [南通市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a)

索引公布日 2021-12-14，施行日 2022-02-01。

> 第十五条　轨道交通建设需要使用地表、地上或者地下空间的，相邻建（构）筑物和土地的所有权人、使用权人应当提供必要的便利。
> 轨道交通建设使用地表、地上或者地下空间的，不得危及相邻不动产的安全，应当尽量避免对相邻的不动产权利人造成损害。
> 通道、出入口、通风亭和冷却塔等轨道交通设施需要与周边物业结合建设的，由轨道交通经营单位与周边物业所有权人或者使用权人协商解决。需要经有关主管部门批准的，依法办理批准手续。

[第 15 条 · 第三款结合周边物业建设的手续 · 查看 Lean 形式化](南通市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款结合周边物业建设的手续。需要结合周边物业建设的设施由经营单位与周边物业权利人协商，需要主管部门批准时还须办理批准手续。 -/
def JointBuildProcedures (needsJointBuild needsApproval negotiated approved : Bool) : Prop :=
  needsJointBuild = true → negotiated = true ∧ (needsApproval = true → approved = true)

theorem jointBuildRequiresNegotiationAndApproval (negotiated approved : Bool) :
    JointBuildProcedures true true negotiated approved ↔ negotiated = true ∧ approved = true := by
  simp [JointBuildProcedures]

example : JointBuildProcedures true false true false := by
  simp [JointBuildProcedures]

example : ¬ JointBuildProcedures true true true false := by
  simp [JointBuildProcedures]
```

</details>

> 第十九条　轨道交通工程建设涉及供电、供水、排水、供热、供气、通信等管线和建（构）筑物以及其他相关设施的，有关部门和产权单位应当根据轨道交通工程建设需要，及时、如实向轨道交通经营单位提供档案资料，并现场技术交底，配合勘察、施工，避免造成损坏。
> 建（构）筑物需要与轨道交通站点连通的，其所有权人应当征得轨道交通经营单位同意，依法办理相关手续，并承担相关费用。

[第 19 条 · 第二款建构筑物接通站点 · 查看 Lean 形式化](南通市轨道交通条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款建构筑物接通站点。建构筑物需要与站点连通时，所有权人须征得经营单位同意、依法办理相关手续并承担相关费用。 -/
def StationConnectionDuties (needsConnection consent procedures costs : Bool) : Prop :=
  needsConnection = true → consent = true ∧ procedures = true ∧ costs = true

theorem stationConnectionCannotOmitConsent (procedures costs : Bool) :
    ¬ StationConnectionDuties true false procedures costs := by
  simp [StationConnectionDuties]

example : StationConnectionDuties true true true true := by
  simp [StationConnectionDuties]

example : ¬ StationConnectionDuties true true true false := by
  simp [StationConnectionDuties]
```

</details>

### [江苏南通狼山国家森林公园管理条例](https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8)

索引公布日 2022-06-08，施行日 2022-07-01。

> 第十七条　在森林公园内开展经营、影视拍摄、文体、科研、教学、标本采集等活动的，应当经森林公园管理机构同意，服从管理，并遵守以下规定：
> （一）在指定区域内开展活动；
> （二）不得破坏景观、绿化、设施；
> （三）不得污染环境；
> （四）活动结束后及时清理现场、恢复原状。
> 在森林公园内开展活动，需要经有关行政主管部门批准的，依法办理批准手续。

[第 17 条 · 森林公园内开展经营、影视拍摄等活动 · 查看 Lean 形式化](江苏南通狼山国家森林公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园内开展经营、影视拍摄等活动。取得管理机构同意，服从管理，在指定区域活动，保护景观绿化设施和环境，活动后及时清理并恢复；依法需要行政批准时还应办理 -/
def activityRequirements (consent followsManagement designated protectsPark
    noPollution restored approvalRequired approved : Bool) : Bool :=
  consent && followsManagement && designated && protectsPark && noPollution && restored &&
    (!approvalRequired || approved)

theorem missing_required_activity_approval (consent followsManagement designated
    protectsPark noPollution restored : Bool) :
    activityRequirements consent followsManagement designated protectsPark noPollution
      restored true false = false := by
  simp [activityRequirements]

example : activityRequirements true true true true true true false false = true := by decide
example : activityRequirements true true true true true true true false = false := by decide
```

</details>

> 第二十四条　违反本条例规定的行为，有关法律、法规已有处理规定的，从其规定。
> 对森林公园内的违法行为，有关行政管理部门可以依法委托森林公园管理机构实施行政处罚。

[第 24 条 · 森林公园内违法行为的处理 · 查看 Lean 形式化](江苏南通狼山国家森林公园管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园内违法行为的处理。已有法律法规规定时从其规定；公园管理机构可依有关部门依法作出的委托实施行政处罚 -/
def appliesExistingHandling (existingProvision violation : Bool) : Bool :=
  existingProvision && violation

def delegatedPenalty (parkViolation lawfulDelegation : Bool) : Bool :=
  parkViolation && lawfulDelegation

theorem no_delegated_penalty_without_delegation (parkViolation : Bool) :
    delegatedPenalty parkViolation false = false := by
  simp [delegatedPenalty]

example : (appliesExistingHandling true true, delegatedPenalty true true) = (true, true) := by decide
example : (appliesExistingHandling true true, delegatedPenalty true false) = (true, false) := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [南通市义务教育优质均衡发展条例](原文/南通市义务教育优质均衡发展条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202012/t20201209_1191565.shtml) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L36) · [第 2 条 · 地域和事项](条文补录48101.lean#L64) · [第 3 条 · 纳入或列入事项](条文补录48101.lean#L91) · [第 4 条 · 直接负责事项](条文补录48101.lean#L114) · [第 5 条 · 同一记录办理事项核对](条文补录48101.lean#L139) · [第 6 条 · 并列公开核对](条文补录48101.lean#L166) · [第 7 条 · 禁止行为](条文补录48101.lean#L206) · [第 8 条 · 正向行为及其限定核对](条文补录48101.lean#L255) · [9](南通市义务教育优质均衡发展条例.lean#L16) · [第 10 条 · 逐年办理](条文补录48101.lean#L299) · [第 11 条 · 会同办理义务核对](条文补录48101.lean#L323) · [第 12 条 · 并列公开核对](条文补录48101.lean#L180) · [第 13 条 · 义务与禁止](条文补录48101.lean#L352) · [第 14 条 · 可选行为逐份记录核对](条文补录48101.lean#L389) · [第 15 条 · 依明示要求办理](条文补录48101.lean#L418) · [第 16 条 · 正向行为及其限定核对](条文补录48101.lean#L271) · [第 17 条 · 清单义务适用](条文补录48101.lean#L443) · [第 18 条 · 数量上限](条文补录48101.lean#L469) · [第 19 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L496) · [第 20 条 · 比例下限](条文补录48101.lean#L526) · [第 21 条 · 义务履行逐份记录核对](条文补录48101.lean#L578) · [第 22 条 · 制定编制主体](条文补录48101.lean#L607) · [第 23 条 · 比例下限](条文补录48101.lean#L545) · [第 24 条 · 层级履行核对](条文补录48101.lean#L632) · [第 25 条 · 分项禁止](条文补录48101.lean#L660) · [第 26 条 · 义务与禁止](条文补录48101.lean#L365) · [第 27 条 · 应为事项正反记录核对](条文补录48101.lean#L693) · [第 28 条 · 数量下限](条文补录48101.lean#L725) · [第 29 条 · 直接禁止行为](条文补录48101.lean#L754) · [第 30 条 · 禁止行为](条文补录48101.lean#L224) · [第 31 条 · 组织开展活动](条文补录48101.lean#L778) · [第 32 条 · 分项义务](条文补录48101.lean#L804) · [第 33 条 · 行动合法性核对](条文补录48101.lean#L836) · [第 34 条 · 周期办理](条文补录48101.lean#L861) · [第 35 条 · 法律法规转致](条文补录48101.lean#L886) · [第 36 条 · 转引依据与办理记录](条文补录48101.lean#L908) · [第 37 条 · 转引依据与办理记录](条文补录48101.lean#L924) · [第 38 条 · 按明文援引核对办理](条文补录48101.lean#L951) · [第 39 条 · 按明文援引核对办理](条文补录48101.lean#L970) · [第 40 条 · 何时开始施行](条文补录48101.lean#L1001) |
| [南通市人才发展促进条例](原文/南通市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 鼓励事项](条文补录1501.lean#L12) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L20) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [20](南通市人才发展促进条例.lean#L11) · [第 21 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [22](南通市人才发展促进条例.lean#L29) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 27 条 · 并列两项任务](条文补录1101.lean#L13) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 并列两项任务](条文补录1101.lean#L26) · [第 30 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 31 条 · 办理管理主体](条文补录2201.lean#L12) · [第 32 条 · 主体许可行为](条文补录901.lean#L12) · [第 33 条 · 层级履行核对](条文补录4701.lean#L13) · [第 34 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 35 条 · 并列行为核对](条文补录2301.lean#L12) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 37 条 · 并列两项任务](条文补录1101.lean#L39) · [第 38 条 · 义务](行为规范001.lean#L24) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 41 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 42 条 · 何时开始施行](条文补录14201.lean#L14) |
| [南通市人民代表大会代表议案处理办法](原文/南通市人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](南通市人民代表大会代表议案处理办法.lean#L11) · [第 3 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 4 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 6 条 · 分句条件义务](条文补录601.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 并列行为核对](条文补录2301.lean#L26) · [第 9 条 · 条件许可行为](条文补录901.lean#L25) · [第 10 条 · 条件许可行为](条文补录901.lean#L38) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 16 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 17 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 制定文件](条文补录1601.lean#L51) · [第 20 条 · 决定审批主体](条文补录2201.lean#L25) · [第 21 条 · 督促职责核对](条文补录2801.lean#L13) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [23](南通市人民代表大会代表议案处理办法.lean#L32) · [第 24 条 · 何时开始施行](条文补录14201.lean#L28) |
| [南通市优化营商环境条例](原文/南通市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 并列行为核对](条文补录2301.lean#L40) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 15 条 · 义务与禁止](条文补录601.lean#L27) · [第 16 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 19 条 · 两项禁止](条文补录601.lean#L40) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L45) · [第 22 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 25 条 · 义务](行为规范001.lean#L49) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 30 条 · 依法办理主体核对](条文补录5501.lean#L12) · [31](南通市优化营商环境条例.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L53) · [第 33 条 · 义务](行为规范001.lean#L57) · [第 34 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 35 条 · 并列三项任务](条文补录1101.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L61) · [第 37 条 · 并列两项任务](条文补录1101.lean#L65) · [第 38 条 · 并列两项任务](条文补录1101.lean#L78) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 41 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 42 条 · 义务](行为规范001.lean#L65) · [第 43 条 · 加强工作](条文补录1701.lean#L51) · [第 44 条 · 加强工作](条文补录1701.lean#L64) · [第 45 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 47 条 · 指导职责核对](条文补录2801.lean#L39) · [第 48 条 · 并列三项任务](条文补录1101.lean#L91) · [第 49 条 · 层级履行核对](条文补录4701.lean#L28) · [第 50 条 · 办理程度核对](条文补录2501.lean#L13) · [第 51 条 · 并列三项任务](条文补录1101.lean#L104) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 53 条 · 完整前件与排除分支](条文补录13201.lean#L11) · [第 54 条 · 加强工作](条文补录1701.lean#L77) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 56 条 · 并列三项任务](条文补录1101.lean#L117) · [57](南通市优化营商环境条例.lean#L30) · [第 58 条 · 条件义务](条文补录401.lean#L15) · [第 59 条 · 义务](行为规范001.lean#L69) · [第 60 条 · 及时办理](条文补录1201.lean#L13) · [第 61 条 · 并列四项任务](条文补录1101.lean#L130) · [第 62 条 · 阶段禁止](条文补录501.lean#L41) · [第 63 条 · 并列三项任务](条文补录1101.lean#L143) · [第 64 条 · 并列三项任务](条文补录1101.lean#L156) · [第 65 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 66 条 · 周期办理](条文补录1201.lean#L26) · [第 67 条 · 义务](行为规范001.lean#L73) · [第 68 条 · 何时开始施行](条文补录001.lean#L14) |
| [南通市住宅物业管理条例](原文/南通市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 义务](行为规范001.lean#L80) · [第 7 条 · 义务](行为规范001.lean#L84) · [第 8 条 · 制定编制主体](条文补录2201.lean#L38) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 11 条 · 日数余量](条文补录001.lean#L27) · [第 12 条 · 制定编制主体](条文补录2201.lean#L51) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L88) · [第 15 条 · 分项禁止](条文补录301.lean#L47) · [第 16 条 · 数量下限](条文补录101.lean#L13) · [17](南通市住宅物业管理条例.lean#L11) · [第 18 条 · 书面方式](条文补录1201.lean#L39) · [第 19 条 · 日数余量](条文补录001.lean#L44) · [第 20 条 · 列举情形之一](条文补录301.lean#L73) · [第 21 条 · 比例下限](条文补录101.lean#L29) · [第 22 条 · 日数余量](条文补录001.lean#L58) · [第 23 条 · 日数余量](条文补录001.lean#L72) · [第 24 条 · 日数余量](条文补录001.lean#L85) · [第 25 条 · 日数余量](条文补录001.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L92) · [第 27 条 · 日数余量](条文补录001.lean#L118) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 任一情形](条文补录001.lean#L134) · [第 30 条 · 义务](行为规范001.lean#L96) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 办理管理主体](条文补录2201.lean#L64) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 35 条 · 分句条件义务](条文补录601.lean#L53) · [第 36 条 · 义务](行为规范001.lean#L100) · [第 37 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 38 条 · 数量下限](条文补录101.lean#L43) · [第 39 条 · 义务](行为规范001.lean#L104) · [第 40 条 · 期限余量](数值规则.lean#L25) · [第 41 条 · 配合职责核对](条文补录2801.lean#L52) · [第 42 条 · 数量下限](条文补录101.lean#L59) · [第 43 条 · 条件义务](条文补录401.lean#L41) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 45 条 · 义务](行为规范001.lean#L108) · [第 46 条 · 办理场合下的义务记录](条文补录12301.lean#L13) · [第 47 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 48 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 49 条 · 义务](行为规范001.lean#L112) · [第 50 条 · 决定审批主体](条文补录2201.lean#L77) · [第 51 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 52 条 · 并列两项任务](条文补录1101.lean#L169) · [53](南通市住宅物业管理条例.lean#L40) · [第 54 条 · 法律法规转致](条文补录1001.lean#L26) · [第 55 条 · 罚款区间](条文补录001.lean#L151) · [第 56 条 · 罚款区间](条文补录001.lean#L167) · [第 57 条 · 限期指令核对](条文补录2601.lean#L12) · [第 58 条 · 罚款区间](条文补录001.lean#L184) · [第 59 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 60 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 61 条 · 何时开始施行](条文补录14201.lean#L45) |
| [南通市全域旅游促进条例](原文/南通市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 推动职责核对](条文补录2801.lean#L65) · [第 5 条 · 并列三项任务](条文补录1101.lean#L182) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 义务](行为规范001.lean#L119) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 会同办理](条文补录1201.lean#L52) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L65) · [13](南通市全域旅游促进条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L123) · [第 15 条 · 义务](行为规范001.lean#L127) · [16](南通市全域旅游促进条例.lean#L35) · [第 17 条 · 加强工作](条文补录1701.lean#L103) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 加强工作](条文补录1701.lean#L116) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 21 条 · 层级履行核对](条文补录4701.lean#L58) · [第 22 条 · 推进职责核对](条文补录2801.lean#L91) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 24 条 · 鼓励支持职责核对](条文补录2801.lean#L104) · [第 25 条 · 并列四项任务](条文补录1101.lean#L195) · [第 26 条 · 层级履行核对](条文补录4701.lean#L73) · [第 27 条 · 鼓励支持职责核对](条文补录2801.lean#L117) · [第 28 条 · 鼓励职责核对](条文补录2801.lean#L130) · [第 29 条 · 会同办理](条文补录1201.lean#L78) · [第 30 条 · 鼓励支持职责核对](条文补录2801.lean#L143) · [第 31 条 · 鼓励支持职责核对](条文补录2801.lean#L156) · [第 32 条 · 政策表述与资格](条文补录1901.lean#L125) · [第 33 条 · 鼓励支持职责核对](条文补录2801.lean#L169) · [第 34 条 · 并列四项任务](条文补录1101.lean#L208) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 36 条 · 并列五项任务](条文补录1101.lean#L221) · [第 37 条 · 推动职责核对](条文补录2801.lean#L182) · [第 38 条 · 并列两项任务](条文补录1101.lean#L234) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 42 条 · 并列三项任务](条文补录1101.lean#L247) · [第 43 条 · 层级履行核对](条文补录4701.lean#L88) · [第 44 条 · 并列两项任务](条文补录1101.lean#L260) · [第 45 条 · 义务](行为规范001.lean#L131) · [第 46 条 · 分项禁止](条文补录301.lean#L109) · [第 47 条 · 并列三项任务](条文补录1101.lean#L273) · [第 48 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 49 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 51 条 · 鼓励事项](条文补录1501.lean#L54) · [第 52 条 · 法律法规转致](条文补录1001.lean#L39) · [第 53 条 · 罚款区间](条文补录001.lean#L202) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L52) · [55](施行日期.lean#L1) |
| [南通市养老服务条例](原文/南通市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L131) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 7 条 · 并列三项任务](条文补录1101.lean#L286) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 主体许可行为](条文补录901.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L54) · [第 12 条 · 义务](行为规范001.lean#L138) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 14 条 · 推进职责核对](条文补录2801.lean#L195) · [15](南通市养老服务条例.lean#L55) · [第 16 条 · 并列三项任务](条文补录1101.lean#L299) · [17](南通市养老服务条例.lean#L11) · [第 18 条 · 并列两项任务](条文补录1101.lean#L312) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 21 条 · 数量下限](条文补录101.lean#L79) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [23](南通市养老服务条例.lean#L27) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 27 条 · 阶段义务](条文补录501.lean#L54) · [第 28 条 · 数量下限](条文补录101.lean#L92) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 30 条 · 期限余量](数值规则.lean#L39) · [第 31 条 · 提前量](条文补录101.lean#L110) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 34 条 · 分句条件义务](条文补录601.lean#L79) · [第 35 条 · 并列三项任务](条文补录1101.lean#L325) · [第 36 条 · 鼓励事项](条文补录1501.lean#L68) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 38 条 · 政策表述与资格](条文补录1901.lean#L223) · [第 39 条 · 鼓励事项](条文补录1501.lean#L82) · [第 40 条 · 主体许可行为](条文补录901.lean#L64) · [第 41 条 · 会同办理](条文补录1201.lean#L91) · [第 42 条 · 推动职责核对](条文补录2801.lean#L208) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 44 条 · 并列行为核对](条文补录2301.lean#L82) · [第 45 条 · 层级履行核对](条文补录4701.lean#L103) · [第 46 条 · 并列五项任务](条文补录1101.lean#L338) · [第 47 条 · 并列两项任务](条文补录1101.lean#L351) · [第 48 条 · 义务](行为规范001.lean#L142) · [第 49 条 · 义务](行为规范001.lean#L146) · [第 50 条 · 义务](行为规范001.lean#L150) · [第 51 条 · 法律法规转致](条文补录1001.lean#L65) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 54 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 55 条 · 何时开始施行](条文补录001.lean#L217) |
| [南通市制定地方性法规条例](原文/南通市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 9 条 · 办理程度核对](条文补录2501.lean#L39) · [第 10 条 · 报告报送要求](条文补录2401.lean#L11) · [第 11 条 · 决定审批主体](条文补录2201.lean#L90) · [第 12 条 · 协调关系核对](条文补录2701.lean#L25) · [第 13 条 · 日数余量](条文补录001.lean#L230) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 报告报送要求](条文补录2401.lean#L24) · [第 18 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 19 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 20 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [21](南通市制定地方性法规条例.lean#L11) · [第 22 条 · 数量下限](条文补录101.lean#L122) · [第 23 条 · 听取职责核对](条文补录2801.lean#L221) · [第 24 条 · 派员职责核对](条文补录2801.lean#L234) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 27 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 29 条 · 过半数](条文补录101.lean#L135) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 31 条 · 条件许可行为](条文补录901.lean#L77) · [第 32 条 · 条件义务](条文补录401.lean#L67) · [第 33 条 · 决定审批主体](条文补录2201.lean#L103) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 35 条 · 邀请职责核对](条文补录2801.lean#L247) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 37 条 · 制定编制主体](条文补录2201.lean#L116) · [第 38 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 39 条 · 派员职责核对](条文补录2801.lean#L260) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 41 条 · 条件义务](条文补录401.lean#L80) · [第 42 条 · 报告报送要求](条文补录2401.lean#L37) · [第 43 条 · 条件义务](条文补录401.lean#L93) · [第 44 条 · 数量下限](条文补录101.lean#L148) · [第 45 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 47 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 48 条 · 过半数](条文补录101.lean#L160) · [49](南通市制定地方性法规条例.lean#L27) · [第 50 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 52 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 53 条 · 期限余量](数值规则.lean#L54) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 55 条 · 可选程序对象核对](条文补录14202.lean#L12) · [第 56 条 · 过半数](条文补录101.lean#L173) · [第 57 条 · 日数余量](条文补录001.lean#L245) · [第 58 条 · 数量下限](条文补录101.lean#L188) · [第 59 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 60 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 61 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 62 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 63 条 · 并列两项任务](条文补录1101.lean#L364) · [第 64 条 · 条件义务](条文补录401.lean#L106) · [第 65 条 · 报告报送要求](条文补录2401.lean#L50) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 67 条 · 主体许可行为](条文补录901.lean#L90) · [第 68 条 · 及时办理](条文补录1201.lean#L104) · [第 69 条 · 何时开始施行](条文补录14201.lean#L59) |
| [南通市建筑垃圾管理条例](原文/南通市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L148) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 4 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 推动职责核对](条文补录2801.lean#L273) · [第 7 条 · 分句条件义务](条文补录601.lean#L92) · [8](南通市建筑垃圾管理条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L157) · [10](南通市建筑垃圾管理条例.lean#L32) · [第 11 条 · 条件禁止](条文补录401.lean#L119) · [第 12 条 · 义务](行为规范001.lean#L161) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 14 条 · 日数余量](条文补录001.lean#L258) · [第 15 条 · 加强工作](条文补录1701.lean#L129) · [第 16 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 17 条 · 条件禁止](条文补录401.lean#L132) · [第 18 条 · 分项义务](条文补录301.lean#L166) · [第 19 条 · 分项义务](条文补录301.lean#L184) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 22 条 · 普遍禁止](条文补录701.lean#L40) · [第 23 条 · 分项义务](条文补录301.lean#L205) · [第 24 条 · 分项义务](条文补录301.lean#L226) · [第 25 条 · 分项义务](条文补录301.lean#L244) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 27 条 · 明示途径核对](条文补录2701.lean#L38) · [第 28 条 · 通知告知要求](条文补录2401.lean#L63) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 职责分工事项](条文补录801.lean#L56) · [第 31 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 32 条 · 工作日数余量](条文补录001.lean#L278) · [第 33 条 · 日数余量](条文补录001.lean#L292) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 35 条 · 并列三项任务](条文补录1101.lean#L377) · [第 36 条 · 立即办理](条文补录1201.lean#L130) · [第 37 条 · 义务](行为规范001.lean#L165) · [第 38 条 · 罚款区间](条文补录001.lean#L305) · [第 39 条 · 罚款区间](条文补录001.lean#L325) · [第 40 条 · 罚款区间](条文补录001.lean#L343) · [第 41 条 · 条件义务](条文补录401.lean#L145) · [第 42 条 · 罚款区间](条文补录001.lean#L361) · [第 43 条 · 罚款区间](数值规则.lean#L69) · [第 44 条 · 法律法规转致](条文补录1001.lean#L104) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 46 条 · 何时开始施行](条文补录14201.lean#L73) |
| [南通市房屋安全管理条例](原文/南通市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L172) · [第 6 条 · 并列三项任务](条文补录1101.lean#L390) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 8 条 · 分项义务](条文补录301.lean#L266) · [第 9 条 · 分项禁止](条文补录301.lean#L287) · [10](南通市房屋安全管理条例.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L305) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 13 条 · 分句条件义务](条文补录601.lean#L131) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 16 条 · 列举情形之一](条文补录301.lean#L326) · [17](南通市房屋安全管理条例.lean#L51) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [19](南通市房屋安全管理条例.lean#L26) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 条件许可行为](条文补录901.lean#L103) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 24 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 25 条 · 罚款区间](数值规则.lean#L82) · [第 26 条 · 罚款区间](条文补录001.lean#L374) · [第 27 条 · 罚款区间](条文补录001.lean#L388) · [第 28 条 · 罚款区间](条文补录001.lean#L401) · [第 29 条 · 罚款区间](条文补录001.lean#L414) · [第 30 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 31 条 · 何时开始施行](条文补录14201.lean#L87) |
| [南通市文明行为促进条例](原文/南通市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L350) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L118) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L53) · [第 7 条 · 义务](行为规范001.lean#L179) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 12 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L88) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 14 条 · 并列三项任务](条文补录1101.lean#L403) · [第 15 条 · 鼓励事项](条文补录1501.lean#L124) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L279) · [18](南通市文明行为促进条例.lean#L11) · [第 19 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 21 条 · 义务](行为规范001.lean#L183) · [第 22 条 · 分项禁止](条文补录301.lean#L367) · [第 23 条 · 周期办理](条文补录1201.lean#L156) · [24](南通市文明行为促进条例.lean#L28) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 并列四项任务](条文补录1101.lean#L416) · [第 27 条 · 开展活动](条文补录1701.lean#L142) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 29 条 · 加强工作](条文补录1701.lean#L155) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 31 条 · 鼓励事项](条文补录1501.lean#L138) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 33 条 · 义务](行为规范001.lean#L187) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 36 条 · 办理程度核对](条文补录2501.lean#L65) · [第 37 条 · 法律法规转致](条文补录1001.lean#L130) · [第 38 条 · 罚款区间](数值规则.lean#L95) · [第 39 条 · 罚款区间](条文补录001.lean#L427) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 41 条 · 何时开始施行](条文补录14201.lean#L101) |
| [南通市机动车停车条例](原文/南通市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd) | 68 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录15001.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L194) · [第 9 条 · 义务](行为规范001.lean#L198) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 11 条 · 并列两项任务](条文补录1101.lean#L429) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L184) · [第 15 条 · 标准规范核对](条文补录1401.lean#L26) · [第 16 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [17](南通市机动车停车条例.lean#L11) · [第 18 条 · 单项政策用词核对](条文补录14804.lean#L10) · [第 19 条 · 层级履行核对](条文补录4701.lean#L133) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 23 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 24 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 25 条 · 分项义务](条文补录301.lean#L390) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 28 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 29 条 · 列举情形之一](条文补录301.lean#L411) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 31 条 · 禁止](行为规范001.lean#L202) · [第 32 条 · 义务](行为规范001.lean#L206) · [第 33 条 · 义务](行为规范001.lean#L210) · [第 34 条 · 期限余量](数值规则.lean#L108) · [第 35 条 · 义务与禁止](条文补录601.lean#L157) · [第 36 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 37 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 38 条 · 层级履行核对](条文补录4701.lean#L148) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 40 条 · 鼓励事项](条文补录1501.lean#L152) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [42](南通市机动车停车条例.lean#L27) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 44 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 46 条 · 及时办理](条文补录1201.lean#L169) · [第 47 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 48 条 · 分项义务](条文补录301.lean#L433) · [第 49 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 50 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 51 条 · 办理场合下的禁令记录](条文补录14801.lean#L13) · [第 52 条 · 数量上限](条文补录101.lean#L201) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 54 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 55 条 · 法律法规转致](条文补录1001.lean#L143) · [第 56 条 · 同版引款前件](条文补录10201.lean#L12) · [第 57 条 · 罚款区间](条文补录001.lean#L446) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 59 条 · 罚款区间](条文补录001.lean#L459) · [第 60 条 · 罚款区间](条文补录001.lean#L472) · [第 61 条 · 罚款区间](条文补录001.lean#L485) · [第 62 条 · 罚款区间](条文补录001.lean#L499) · [第 63 条 · 任一情形](条文补录001.lean#L512) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 65 条 · 罚款区间](条文补录001.lean#L528) · [第 66 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L45) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 68 条 · 何时开始施行](条文补录14201.lean#L115) |
| [南通市水利工程管理条例](原文/南通市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L455) · [第 3 条 · 加强工作](条文补录1701.lean#L181) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 普遍禁止](条文补录701.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L217) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 义务](行为规范001.lean#L221) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 15 条 · 标准规范核对](条文补录1401.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L225) · [第 17 条 · 阶段义务](条文补录501.lean#L67) · [18](南通市水利工程管理条例.lean#L11) · [第 19 条 · 义务与禁止](条文补录601.lean#L170) · [第 20 条 · 条件义务](条文补录401.lean#L197) · [第 21 条 · 并列原则核对](条文补录1401.lean#L52) · [第 22 条 · 首项明确行为的禁止行为](条文补录18401.lean#L45) · [第 23 条 · 组织实施事项](条文补录1701.lean#L194) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [25](南通市水利工程管理条例.lean#L36) · [第 26 条 · 层级履行核对](条文补录4701.lean#L163) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 29 条 · 罚款区间](数值规则.lean#L129) · [第 30 条 · 罚款区间](条文补录001.lean#L542) · [第 31 条 · 罚款区间](条文补录001.lean#L556) · [第 32 条 · 罚款区间](条文补录001.lean#L569) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 35 条 · 何时开始施行](条文补录14201.lean#L129) |
| [南通市消防条例](原文/南通市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 层级职责核对](条文补录4701.lean#L178) · [第 4 条 · 分项义务](条文补录301.lean#L472) · [第 5 条 · 清单义务适用](条文补录2001.lean#L13) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L63) · [第 7 条 · 加强工作](条文补录1701.lean#L207) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 9 条 · 并列六项任务](条文补录1101.lean#L442) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [11](南通市消防条例.lean#L11) · [第 12 条 · 义务与禁止](条文补录601.lean#L196) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 并列三项任务](条文补录1101.lean#L455) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 19 条 · 规划方案核对](条文补录1401.lean#L65) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 25 条 · 加强工作](条文补录1701.lean#L220) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 义务](行为规范001.lean#L232) · [29](南通市消防条例.lean#L30) · [第 30 条 · 条件义务](条文补录401.lean#L210) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 32 条 · 日数余量](条文补录001.lean#L582) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L272) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 35 条 · 法律法规转致](条文补录1001.lean#L182) · [第 36 条 · 罚款区间](条文补录001.lean#L596) · [第 37 条 · 罚款区间](条文补录001.lean#L609) · [第 38 条 · 罚款区间](数值规则.lean#L142) · [第 39 条 · 罚款区间](条文补录001.lean#L625) · [40](南通市消防条例.lean#L64) · [第 41 条 · 何时开始施行](条文补录001.lean#L638) |
| [南通市濠河风景名胜区条例](原文/南通市濠河风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 公告发布主体](条文补录2201.lean#L129) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 9 条 · 阶段义务](条文补录501.lean#L106) · [第 10 条 · 规划方案核对](条文补录1401.lean#L78) · [第 11 条 · 义务](行为规范001.lean#L239) · [第 12 条 · 规划方案核对](条文补录1401.lean#L91) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 15 条 · 规划方案核对](条文补录1401.lean#L104) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [17](南通市濠河风景名胜区条例.lean#L11) · [18](南通市濠河风景名胜区条例.lean#L54) · [第 19 条 · 义务](行为规范001.lean#L243) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L195) · [21](南通市濠河风景名胜区条例.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L247) · [第 23 条 · 义务](行为规范001.lean#L251) · [第 24 条 · 会同办理](条文补录1201.lean#L208) · [第 25 条 · 义务](行为规范001.lean#L255) · [第 26 条 · 义务](行为规范001.lean#L259) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 分项禁止](条文补录301.lean#L493) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 30 条 · 义务](行为规范001.lean#L263) · [第 31 条 · 义务](行为规范001.lean#L267) · [第 32 条 · 义务](行为规范001.lean#L271) · [第 33 条 · 指定主体共同办理的核对](条文补录13901.lean#L61) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 35 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 36 条 · 义务](行为规范001.lean#L275) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 38 条 · 罚款区间](条文补录001.lean#L651) · [第 39 条 · 罚款区间](数值规则.lean#L155) · [第 40 条 · 罚款区间](条文补录001.lean#L664) · [第 41 条 · 罚款区间](条文补录001.lean#L677) · [第 42 条 · 罚款区间](条文补录001.lean#L699) · [第 43 条 · 罚款区间](条文补录001.lean#L712) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 45 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 46 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L62) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 48 条 · 何时开始施行](条文补录14201.lean#L143) |
| [南通市烟花爆竹燃放管理条例](原文/南通市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc) | 20 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L520) · [第 3 条 · 职责分工事项](条文补录801.lean#L101) · [4](南通市烟花爆竹燃放管理条例.lean#L52) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [6](南通市烟花爆竹燃放管理条例.lean#L79) · [第 7 条 · 分项义务](条文补录301.lean#L536) · [8](南通市烟花爆竹燃放管理条例.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L555) · [第 10 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [11](南通市烟花爆竹燃放管理条例.lean#L108) · [第 12 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L41) · [13](南通市烟花爆竹燃放管理条例.lean#L26) · [第 14 条 · 条件许可行为](条文补录901.lean#L116) · [第 15 条 · 罚款区间](条文补录001.lean#L725) · [第 16 条 · 罚款区间](条文补录001.lean#L742) · [第 17 条 · 罚款区间](数值规则.lean#L168) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 20 条 · 何时开始施行](条文补录14401.lean#L14) |
| [南通市生态环境损害赔偿程序规定](原文/南通市生态环境损害赔偿程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [2](南通市生态环境损害赔偿程序规定.lean#L68) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 日数余量](条文补录001.lean#L756) · [第 5 条 · 分项义务](条文补录301.lean#L576) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 7 条 · 条件许可行为](条文补录901.lean#L129) · [第 8 条 · 期限余量](数值规则.lean#L181) · [第 9 条 · 列举情形之一](条文补录301.lean#L597) · [10](南通市生态环境损害赔偿程序规定.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L617) · [第 12 条 · 分句条件义务](条文补录601.lean#L222) · [第 13 条 · 条件义务](条文补录401.lean#L223) · [第 14 条 · 任一情形](条文补录001.lean#L770) · [15](南通市生态环境损害赔偿程序规定.lean#L37) · [第 16 条 · 条件许可行为](条文补录901.lean#L142) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 何时开始施行](条文补录14201.lean#L157) |
| [南通市畜禽养殖污染防治条例](原文/南通市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 公告发布主体](条文补录2201.lean#L142) · [第 3 条 · 并列两项任务](条文补录1101.lean#L468) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [5](南通市畜禽养殖污染防治条例.lean#L11) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L104) · [7](南通市畜禽养殖污染防治条例.lean#L29) · [第 8 条 · 分项义务](条文补录301.lean#L637) · [第 9 条 · 并列行为核对](条文补录2301.lean#L96) · [第 10 条 · 及时办理](条文补录1201.lean#L221) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 12 条 · 义务](行为规范001.lean#L282) · [13](南通市畜禽养殖污染防治条例.lean#L59) · [第 14 条 · 法律法规转致](条文补录1001.lean#L234) · [第 15 条 · 罚款区间](条文补录001.lean#L785) · [第 16 条 · 罚款区间](数值规则.lean#L196) · [第 17 条 · 罚款区间](条文补录001.lean#L799) · [第 18 条 · 何时开始施行](条文补录14201.lean#L171) |
| [南通市知识产权促进和保护条例](原文/南通市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L233) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 并列四项任务](条文补录1101.lean#L481) · [第 7 条 · 加强工作](条文补录1701.lean#L246) · [第 8 条 · 明示途径核对](条文补录2701.lean#L64) · [第 9 条 · 推动职责核对](条文补录2801.lean#L299) · [第 10 条 · 支持职责核对](条文补录2801.lean#L312) · [第 11 条 · 义务](行为规范001.lean#L289) · [第 12 条 · 并列四项任务](条文补录1101.lean#L494) · [第 13 条 · 并列三项任务](条文补录1101.lean#L507) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 16 条 · 义务](行为规范001.lean#L293) · [第 17 条 · 义务](行为规范001.lean#L297) · [第 18 条 · 并列三项任务](条文补录1101.lean#L520) · [第 19 条 · 并列两项任务](条文补录1101.lean#L533) · [第 20 条 · 并列四项任务](条文补录1101.lean#L546) · [第 21 条 · 并列三项任务](条文补录1101.lean#L559) · [第 22 条 · 并列四项任务](条文补录1101.lean#L572) · [第 23 条 · 并列两项任务](条文补录1101.lean#L585) · [第 24 条 · 义务](行为规范001.lean#L301) · [第 25 条 · 义务](行为规范001.lean#L305) · [26](南通市知识产权促进和保护条例.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L309) · [第 28 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 29 条 · 并列三项任务](条文补录1101.lean#L598) · [第 30 条 · 义务](行为规范001.lean#L313) · [31](南通市知识产权促进和保护条例.lean#L25) · [第 32 条 · 明示途径核对](条文补录2701.lean#L77) · [第 33 条 · 义务](行为规范001.lean#L317) · [第 34 条 · 条件许可行为](条文补录901.lean#L155) · [第 35 条 · 义务](行为规范001.lean#L321) · [第 36 条 · 并列两项任务](条文补录1101.lean#L611) · [第 37 条 · 并列两项任务](条文补录1101.lean#L624) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 40 条 · 并列四项任务](条文补录1101.lean#L637) · [第 41 条 · 并列三项任务](条文补录1101.lean#L650) · [第 42 条 · 促进职责核对](条文补录2801.lean#L325) · [第 43 条 · 义务](行为规范001.lean#L325) · [第 44 条 · 直接负责事项](条文补录801.lean#L161) · [第 45 条 · 义务](行为规范001.lean#L329) · [第 46 条 · 义务](行为规范001.lean#L333) · [第 47 条 · 健全或完善事项](条文补录1601.lean#L298) · [第 48 条 · 义务](行为规范001.lean#L337) · [第 49 条 · 法律法规转致](条文补录1001.lean#L247) · [第 50 条 · 罚款区间](数值规则.lean#L209) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 52 条 · 何时开始施行](条文补录001.lean#L812) |
| [南通市科技创新促进条例](原文/南通市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L657) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 并列六项任务](条文补录1101.lean#L663) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L391) · [8](南通市科技创新促进条例.lean#L57) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 10 条 · 义务](行为规范001.lean#L344) · [第 11 条 · 并列三项任务](条文补录1101.lean#L676) · [第 12 条 · 层级履行核对](条文补录4701.lean#L193) · [第 13 条 · 并列两项任务](条文补录1101.lean#L689) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 15 条 · 层级履行核对](条文补录4701.lean#L208) · [第 16 条 · 并列两项任务](条文补录1101.lean#L702) · [第 17 条 · 支持职责核对](条文补录2801.lean#L338) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 19 条 · 比例下限](条文补录101.lean#L214) · [第 20 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 21 条 · 支持事项](条文补录1501.lean#L180) · [第 22 条 · 加强工作](条文补录1701.lean#L259) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 26 条 · 加强工作](条文补录1701.lean#L272) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 32 条 · 加强工作](条文补录1701.lean#L285) · [第 33 条 · 并列两项任务](条文补录1101.lean#L715) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 35 条 · 义务](行为规范001.lean#L348) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 39 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 40 条 · 推动职责核对](条文补录2801.lean#L351) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 44 条 · 并列三项任务](条文补录1101.lean#L728) · [第 45 条 · 会同办理](条文补录1201.lean#L234) · [第 46 条 · 层级履行核对](条文补录4701.lean#L223) · [第 47 条 · 支持事项](条文补录1501.lean#L194) · [第 48 条 · 并列两项任务](条文补录1101.lean#L741) · [49](南通市科技创新促进条例.lean#L11) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 51 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 52 条 · 会同办理](条文补录1201.lean#L247) · [53](南通市科技创新促进条例.lean#L72) · [54](南通市科技创新促进条例.lean#L29) · [第 55 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 56 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 58 条 · 何时开始施行](条文补录001.lean#L825) |
| [南通市网络餐饮服务食品安全监督管理条例](原文/南通市网络餐饮服务食品安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8) | 17 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L673) · [第 3 条 · 直接负责事项](条文补录801.lean#L191) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 5 条 · 明示途径核对](条文补录2701.lean#L90) · [第 6 条 · 工作日数余量](条文补录001.lean#L838) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [8](南通市网络餐饮服务食品安全监督管理条例.lean#L11) · [9](南通市网络餐饮服务食品安全监督管理条例.lean#L26) · [第 10 条 · 周期办理](条文补录1201.lean#L260) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 工作日数余量](条文补录001.lean#L852) · [第 13 条 · 主体许可行为](条文补录901.lean#L168) · [第 14 条 · 法律法规转致](条文补录1001.lean#L286) · [第 15 条 · 罚款区间](条文补录001.lean#L865) · [第 16 条 · 罚款区间](数值规则.lean#L227) · [第 17 条 · 何时开始施行](条文补录001.lean#L879) |
| [南通市质量促进条例](原文/南通市质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 5 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 8 条 · 支持事项](条文补录1501.lean#L222) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 10 条 · 鼓励事项](条文补录1501.lean#L236) · [第 11 条 · 实施事项](条文补录1701.lean#L298) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 13 条 · 义务](行为规范001.lean#L38) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [18](南通市质量促进条例.lean#L11) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 24 条 · 支持事项](条文补录1501.lean#L250) · [25](南通市质量促进条例.lean#L28) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [28](南通市质量促进条例.lean#L62) · [第 29 条 · 制定编制主体](条文补录2201.lean#L155) · [第 30 条 · 鼓励事项](条文补录1501.lean#L264) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 32 条 · 制定编制主体](条文补录2201.lean#L168) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 36 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 38 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 39 条 · 何时开始施行](条文补录14201.lean#L185) |
| [南通市轨道交通条例](原文/南通市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 义务](行为规范001.lean#L355) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 10 条 · 分句条件义务](条文补录601.lean#L248) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L359) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [15](南通市轨道交通条例.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L261) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 18 条 · 及时办理](条文补录1201.lean#L273) · [19](南通市轨道交通条例.lean#L31) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 阶段义务](条文补录501.lean#L145) · [第 23 条 · 条件义务](条文补录401.lean#L249) · [第 24 条 · 工作日数余量](条文补录001.lean#L892) · [第 25 条 · 制定文件](条文补录1601.lean#L350) · [第 26 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 27 条 · 义务](行为规范001.lean#L363) · [第 28 条 · 义务](行为规范001.lean#L367) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 30 条 · 分项义务](条文补录301.lean#L689) · [第 31 条 · 义务](行为规范001.lean#L371) · [第 32 条 · 并列义务](条文补录401.lean#L262) · [第 33 条 · 条件义务](条文补录401.lean#L275) · [第 34 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 35 条 · 前件合读与行使权利](条文补录15301.lean#L245) · [第 36 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 37 条 · 工作日数余量](条文补录001.lean#L912) · [第 38 条 · 义务](行为规范001.lean#L375) · [第 39 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 40 条 · 并列两项任务](条文补录1101.lean#L754) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 42 条 · 义务](行为规范001.lean#L379) · [第 43 条 · 禁止行为](条文补录001.lean#L927) · [第 44 条 · 禁止行为](条文补录001.lean#L946) · [第 45 条 · 条件义务](条文补录401.lean#L288) · [第 46 条 · 条件义务](条文补录401.lean#L301) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 48 条 · 义务](行为规范001.lean#L383) · [第 49 条 · 立即办理](条文补录1201.lean#L299) · [第 50 条 · 法律法规转致](条文补录1001.lean#L299) · [第 51 条 · 罚款区间](条文补录001.lean#L969) · [第 52 条 · 任一情形](条文补录001.lean#L982) · [第 53 条 · 罚款区间](数值规则.lean#L240) · [第 54 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 55 条 · 罚款区间](条文补录001.lean#L1002) · [第 56 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 57 条 · 罚款区间](条文补录001.lean#L1020) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 60 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L62) · [第 61 条 · 何时开始施行](条文补录14201.lean#L199) |
| [江苏南通狼山国家森林公园管理条例](原文/江苏南通狼山国家森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 公告发布主体](条文补录2201.lean#L181) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L390) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 并列公开核对](条文补录2301.lean#L110) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L394) · [第 11 条 · 分项禁止](条文补录301.lean#L715) · [第 12 条 · 义务](行为规范001.lean#L398) · [第 13 条 · 义务](行为规范001.lean#L402) · [第 14 条 · 并列两项任务](条文补录1101.lean#L767) · [第 15 条 · 义务](行为规范001.lean#L406) · [第 16 条 · 义务](行为规范001.lean#L410) · [17](江苏南通狼山国家森林公园管理条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L414) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 20 条 · 义务](行为规范001.lean#L418) · [第 21 条 · 义务](行为规范001.lean#L422) · [第 22 条 · 罚款区间](条文补录001.lean#L1033) · [第 23 条 · 罚款区间](数值规则.lean#L256) · [24](江苏南通狼山国家森林公园管理条例.lean#L35) · [第 25 条 · 何时开始施行](条文补录14201.lean#L213) |
